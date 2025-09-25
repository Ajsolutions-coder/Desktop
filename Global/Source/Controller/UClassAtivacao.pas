unit UClassAtivacao;

interface

uses
  SysUtils, Classes,DateUtils, IniFiles, Windows, StrUtils, Forms, Vcl.Dialogs;

type
  TChaveAtivacao = Record
    Chave               : String;    //CNPJ criptogragado a ser gravado na primeira para comparar com o cnpj do cliente
    Cliente             : String;    //CJPJ do cliente
    Estacao             : String;    //Serial HD
    TipoLicenca         : String;    //Comprada ou alugada
    Execucoes           : Integer;   //Número de execuções do sistema
    DataUltimaExecucao  : TDateTime; //Data ultima execução
    DataInicio          : TDateTime; //Data Inicio licença
    DataTermino         : TDateTime; //Data termino licença
    Dias                : Integer;   //Dias de uso
    MensagemErro        : String;    //Mensagem de erro que será retornada
  end;

  function Crypt(Opcao : String; Dados : String): String;
  function Crypt2(Action, Src: String): String;
  function SysHDSerialNumber(FDrive: String): String;
  function GeraCodigoAtivacao(pCliente, pEstacao, pTipoLicenca: String; pDataInicio, pDataTermino: TDateTime; pDias : Integer): String;
  function LerCodigoAtivacao(pChave : String) : TChaveAtivacao;
  function GravaChave(Tchave : TChaveAtivacao) : Boolean;
  function CarregaChave : TChaveAtivacao;
  function ValidaChave() : Boolean;
  function Zeros(aNumero:String; aTamanho:Integer) : String;
  function Preenche(cString: String; iTamanho: Integer; cCaracter: String): String;
  function EnDecryptString(StrValue : String; Chave: Word) : String;
  function CalculaTermino(dDataInicio : TDateTime; iDias : Integer) : TDateTime;

  function EncryptSTR(const InString: string; StartKey, MultKey, AddKey: Integer): string;
  function DecryptSTR(const InString: string; StartKey, MultKey, AddKey: Integer): string;

implementation

uses
  UClassGlobal;

function Crypt(Opcao : String; Dados : String): String;
var
  I : Integer;
  Key : Word;
  Res : String;
const
  C1    = 33598;
  C2    = 24219;
  Chave = 16854;
begin
  Key := Chave;
  for I := 1 to length(Dados) do
  begin
    Res := Res + Char(Byte(Dados[I]) xor (Key shr 8));
    if Opcao = 'CRYPT' then
      Key := (Byte(Res[I]) + Chave) * C1 + C2;
    if Opcao = 'DECRYPT' then
      Key := (Byte(Dados[I]) + Chave) * C1 + C2;
  end;
  Result := Res;
end;

{Retorna uma strin contendo o Serial do HD}
function SysHDSerialNumber(FDrive: String): String;
var
  Serial:DWord;
  DirLen,Flags: DWord;
  DLabel : Array[0..11] of Char;
begin
  try
    GetVolumeInformation(PChar(FDrive+'\'),dLabel,12,@Serial,DirLen,Flags,nil,0);
    Result := IntToHex(Serial,8);
  except
    Result :='';
  end;
end;

function Crypt2(Action, Src: String): String;
Label Fim;
var KeyLen : Integer;
  KeyPos : Integer;
  OffSet : Integer;
  Dest, Key : String;
  SrcPos : Integer;
  SrcAsc : Integer;
  TmpSrcAsc : Integer;
  Range : Integer;
begin
  if (Src = '') Then
  begin
    Result:= '';
    Goto Fim;
  end;
//  Key := 'YUQL23KL23DF90WI5E1JAS467NMCXXL6JAOAUWWMCL0AOMM4A4VZYW9KHJUI2347EJHJKDF3424SKL K3LAKDJSL9RTIKJ';
  Key := 'K3LAKDJSL9RTIKJ';
  Dest := '';
  KeyLen := Length(Key);
  KeyPos := 0;
  SrcPos := 0;
  SrcAsc := 0;
  Range := 256;
  if (UpperCase(Action) = 'C') then
  begin
    Randomize;
    OffSet := Random(Range);
    Dest := Format('%1.2x',[OffSet]);
    for SrcPos := 1 to Length(Src) do
    begin
      Application.ProcessMessages;
      SrcAsc := (Ord(Src[SrcPos]) + OffSet) Mod 255;
      if KeyPos < KeyLen then KeyPos := KeyPos + 1 else KeyPos := 1;
      SrcAsc := SrcAsc Xor Ord(Key[KeyPos]);
      Dest := Dest + Format('%1.2x',[SrcAsc]);
      OffSet := SrcAsc;
    end;
  end
  Else if (UpperCase(Action) = 'D') then
  begin
    OffSet := StrToInt('$'+ copy(Src,1,2));
    SrcPos := 3;
  repeat
    SrcAsc := StrToInt('$'+ copy(Src,SrcPos,2));
    if (KeyPos < KeyLen) Then KeyPos := KeyPos + 1 else KeyPos := 1;
    TmpSrcAsc := SrcAsc Xor Ord(Key[KeyPos]);
    if TmpSrcAsc <= OffSet then TmpSrcAsc := 255 + TmpSrcAsc - OffSet
    else TmpSrcAsc := TmpSrcAsc - OffSet;
    Dest := Dest + Chr(TmpSrcAsc);
    OffSet := SrcAsc;
    SrcPos := SrcPos + 2;
  until (SrcPos >= Length(Src));
  end;
  Result:= Dest;
  Fim:
end;

function GeraCodigoAtivacao(pCliente, pEstacao, pTipoLicenca: String; pDataInicio, pDataTermino: TDateTime; pDias : Integer): String;
var
  iDia, iMes, iAno : Word;
  vDias, vDataHoje, vDataTermino: String;
begin
  vDias        := Zeros(IntToStr(pDias), 3);
  vDataHoje    := DateToStr(pDataInicio);
  vDataTermino := DateToStr(pDataTermino);

  { Composição da Chave
    Cliente(14) + Estação(15) + Tipo de Licenca(1) + Data de Hoje(8) + NrDias(3) + Data Término(8)
    Obs: Chave é o cnpj do cliente criptografado para posterior comparação                          }

  Result := Crypt2('C', Zeros(pCliente, 14)                +  {14 posições}
                        Preenche(pEstacao, 15, ' ')        +  {15 posições}
                        pTipoLicenca                       +  {1 posição}
                        vDataHoje                          +  {8 posições}
                        vDias                              +  {3 posições}
                        vDataTermino                       ); {8 posições}

  {Criar aqui uma conexão com o banco de dados para gravar as chaves no banco, a fim de controlar as chaves dos cliente.}
end;

function LerCodigoAtivacao(pChave : String) : TChaveAtivacao;
var
  iDia, iMes, iAno : Word;
  dDataInicio, dDataTermino : TDateTime;
  vChave : String;
begin
  { Cliente(14) + Estação(15) + Tipo de Licenca(1) + Data de Hoje(8) + NrDias(3) + Data Término(8) }
  vChave := Crypt2('D', pChave);

  result.Cliente     := Copy(vChave, 1, 14);
  result.Estacao     := Copy(vChave, 15, 15);
  result.TipoLicenca := Copy(vChave, 30, 1);
  Result.DataInicio  := StrToDate(Copy(vChave, 31, 10));
  Result.Dias        := StrToInt(Copy(vChave, 41, 3));
  Result.DataTermino := StrToDate(Copy(vChave, 44, 10));
  result.DataUltimaExecucao := Date; {Hoje}
end;

function GravaChave(Tchave : TChaveAtivacao) : Boolean;
var
  cArquivo : string;
  ini : TIniFile;
begin
  cArquivo := ExtractFilePath(Application.ExeName) + 'Ativacao.ini';
  try
    try
      Ini := TIniFile.Create(cArquivo);

      Ini.WriteString('ATIVACAO', 'CLIENTE', Crypt2('C', Tchave.Cliente));
      Ini.WriteString('ATIVACAO', 'ESTACAO', Crypt2('C', Tchave.Estacao));
      Ini.WriteString('ATIVACAO', 'TIPOLICENCA', Crypt2('C', Tchave.TipoLicenca));
      Ini.WriteString('ATIVACAO', 'EXECUCOES', Crypt2('C', '0'));
      Ini.WriteString('ATIVACAO', 'ULTIMAEXECUCAO', Crypt2('C', DateToStr(Date)));
      Ini.WriteString('ATIVACAO', 'INICIO', Crypt2('C', DateToStr(Tchave.DataInicio)));
      Ini.WriteString('ATIVACAO', 'TERMINO', Crypt2('C', DateToStr(Tchave.DataTermino)));
      Ini.WriteString('ATIVACAO', 'DIAS', Crypt2('C', IntToStr(Tchave.Dias)));
      Ini.WriteString('ATIVACAO', 'CHAVE', Crypt2('C', Tchave.Chave));
    finally
      Ini.Free;
      Result := True;
    end;
  except
    Result := False;
  end;
end;

{Lê a chave gravada no arquivo de ativação e carrega para ser validada}
function CarregaChave : TChaveAtivacao;
var
  cArquivo : String;
  ini : TIniFile;
begin
  cArquivo := ExtractFilePath(Application.ExeName) + 'Ativacao.ini';

  Result.MensagemErro := '';

  if not FileExists(cArquivo) then
  begin
    Result.MensagemErro := 'LICENÇA DE USO DO SISTEMA NÃO ENCONTRADA!';
    Exit;
  end;

  try
    Ini := TIniFile.Create(cArquivo);

    Result.Cliente            := Crypt2('D', Ini.ReadString('ATIVACAO', 'CLIENTE', ''));
    Result.Estacao            := Trim(Crypt2('D', Ini.ReadString('ATIVACAO', 'ESTACAO', '')));
    Result.TipoLicenca        := Trim(Crypt2('D', Ini.ReadString('ATIVACAO', 'TIPOLICENCA', '')));
    Result.Execucoes          := StrToInt(Crypt2('D', Ini.ReadString('ATIVACAO', 'EXECUCOES', '')));
    Result.DataUltimaExecucao := StrToDate(Crypt2('D', Ini.ReadString('ATIVACAO', 'ULTIMAEXECUCAO', '')));
    Result.DataInicio         := StrToDate(Crypt2('D', Ini.ReadString('ATIVACAO', 'INICIO', '')));
    Result.DataTermino        := StrToDate(Crypt2('D', Ini.ReadString('ATIVACAO', 'TERMINO', '')));
    Result.Dias               := StrToInt(Crypt2('D', Ini.ReadString('ATIVACAO', 'DIAS', '')));
    Result.Chave              := Crypt2('D', Ini.ReadString('ATIVACAO', 'CHAVE', ''));
  finally
    Ini.Free;
  end;
end;

{Valida chave de ativação}
function ValidaChave() : Boolean;
var
  ini  : TIniFile;
  ChaveAtv : TChaveAtivacao;
  iDias : Word;
  cSerialHD, cArquivo : String;
begin
  try
    {Busca pela chave de ativação}
    ChaveAtv := CarregaChave;
    ChaveAtv.MensagemErro := EmptyStr;

    {Verifica término para a licença}
    iDias := DaysBetween(Date, ChaveAtv.DataTermino);
    if (iDias <= 7) then
    begin
      ShowMessage('FALTAM ' + IntToStr(iDias) + ' PARA A LICENÇA DE USO VENCER. ADQUIRA NOVA LICENÇA!');
      Result := True;
    end;

    {Verifica o CNPJ do cliente}
    if (ChaveAtv.Chave <> ChaveAtv.Cliente) then
      ChaveAtv.MensagemErro := 'LICENÇA DE CLIENTE ALTERADA. - REGULZARIZE SUA SITUAÇÃO!';

    {Verifica se Serial do HD da máquina corresponde à licenca ativada}
    cSerialHD := SysHDSerialNumber('C:');
    if (cSerialHD <> ChaveAtv.Estacao) then
      ChaveAtv.MensagemErro := 'LICENÇA INVÁLIDA PARA ESTA ESTAÇÃO: ' + #13 + '[' + cSerialHD + '] # [' + ChaveAtv.Estacao + ']' + ' ENTRE EM CONTATO COM O SUPORTE TÉCNICO!';

  //  if (ChaveAtv.TipoLicenca = 'A') then
  //  begin
      {Verifica se a data de hoje é menor que a data da última execução}
      if (Date < ChaveAtv.DataUltimaExecucao) then
        ChaveAtv.MensagemErro := 'CALENDÁRIO ALTERADO - REGULARIZE SUA SITUAÇÃO!';

      {Licença fora do prazo}
      if ((Date < ChaveAtv.DataInicio) or (Date > ChaveAtv.DataTermino)) then
        ChaveAtv.MensagemErro := 'LICENÇA DE USO FORA DE VALIDADE. SOLICITE NOVA ATIVAÇÃO!';
  //  end;

    Tglobal.GetInstance.ValidadeLicenca := ChaveAtv.DataTermino;

    if (ChaveAtv.MensagemErro <> EmptyStr) then
    begin
      ShowMessage(ChaveAtv.MensagemErro);
      Result := False;
      Application.Terminate;
    end;

    {Se o calendário não tiver sido alterado, atualizo a data da última execução do programa.}
    if not (Date < ChaveAtv.DataUltimaExecucao) then
    begin
      cArquivo := ExtractFilePath(Application.ExeName) + 'Ativacao.ini';
      try
        ini := TIniFile.Create(cArquivo);
        Ini.WriteString('ATIVACAO', 'ULTIMAEXECUCAO', Crypt2('C', DateToStr(Date)));
      finally
        Ini.Free;
        Result := True;
      end;
    end;
  except
    begin
      ShowMessage('LICENÇA DE USO INVÁLIDA - SOLICITE NOVA LICENÇA DE USO.');
      Result := False;
      Application.Terminate;
    end;
  end;
end;

{Preenche com Zeros, espaços ou qualquer caracter à esquerda}
function Zeros(aNumero:String; aTamanho:Integer) : String;
var
  I: Integer;
  vZeros : String;
begin
  vZeros := '';
  for I := 1 to (aTamanho-Length(aNumero)) do
  begin
    vZeros := vZeros + '0';
  end;
  Result := vZeros + Trim(aNumero);
end;

{Completa uma string com um determinado caracter}
function Preenche(cString: String; iTamanho: Integer; cCaracter: String): String;
var
  I         : Integer;
  cPreenche : String;
  cRetorno  : String;
begin
  cPreenche := '';

  {Se a String passada por maior que o tamanho especificado, corta a string}
  if (Length(cString) >= iTamanho) then
  begin
    {Se for caracter, pega da esquerda pra direita}
    if cCaracter = ' ' then
    begin
      cRetorno := LeftStr(cString, iTamanho);
      Result   := cRetorno;
    end
    else
    begin
      {Se for número, pega da direita pra esquerda}
      cRetorno := RightStr(cString, iTamanho);
      Result   := cRetorno;
    end;
  end
  else
  begin
    for I:=1 to (iTamanho - Length(cString)) do
    begin
      cPreenche := cPreenche + cCaracter;
    end;

    if cCaracter = ' ' then
    begin
      Result := (cString + cPreenche);
    end
    else
    begin
      Result := (cPreenche + cString);
    end;
  end;
end;

function EnDecryptString(StrValue : String; Chave: Word) : String;
var
I: Integer;
OutValue : String;
begin
  OutValue := '';
  for I := 1 to Length(StrValue) do
  OutValue := OutValue + char(Not(ord(StrValue[I])-Chave));
  Result := OutValue;
end;

{$R-} {$Q-}
function EncryptSTR(const InString: string; StartKey, MultKey, AddKey: Integer): string;
var I : Byte;
begin
  Result := '';
  for I := 1 to Length(InString) do
  begin
    Result := Result + CHAR(Byte(InString[I]) xor (StartKey shr 8));
    StartKey := (Byte(Result[I]) + StartKey) * MultKey + AddKey;
  end;
end;

function DecryptSTR(const InString: string; StartKey, MultKey, AddKey: Integer): string;
var I : Byte;
begin
  Result := '';
  for I := 1 to Length(InString) do
  begin
    Result := Result + CHAR(Byte(InString[I]) xor (StartKey shr 8));
    StartKey := (Byte(InString[I]) + StartKey) * MultKey + AddKey;
  end;
end;
{$R+} {$Q+}

function CalculaTermino(dDataInicio : TDateTime; iDias : Integer) : TDateTime;
var
  dDataTermino : TDateTime;
begin
  dDataTermino := IncDay(dDataInicio, iDias);
  Result := dDataTermino;
end;
end.

