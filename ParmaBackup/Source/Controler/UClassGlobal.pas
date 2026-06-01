unit UClassGlobal;

interface

uses UDMBase, System.SysUtils, System.IniFiles, Vcl.Forms, ShellApi, System.Zip,
  Winapi.Windows, Registry, FireDAC.Comp.Client, Vcl.Dialogs, System.DateUtils, Winapi.WinInet,
  FireDAC.UI.Intf, IdIcmpClient, Vcl.Controls, Data.DB, ACBrValidador;

type

  TParametro = record
    pInteger01: Integer;
    pInteger02: Integer;
    pInteger03: Integer;
    pInteger04: Integer;
    pInteger05: Integer;
    pInteger06: Integer;
    pInteger07: Integer;
    pInteger08: Integer;
    pInteger09: Integer;
    pInteger10: Integer;
    pString01: string;
    pString02: string;
    pString03: string;
    pString04: string;
    pString05: string;
    pString06: string;
    pString07: string;
    pString08: string;
    pString09: string;
    pString10: string;
    pData01: TDate;
    pData02: TDate;
    pData03: TDate;
    pData04: TDate;
    pData05: TDate;
    pCurrency01: Currency;
    pCurrency02: Currency;
    pCurrency03: Currency;
    pCurrency04: Currency;
    pCurrency05: Currency;
    pTransacao: TFDTransaction;
  end;

  TPermissao = record
    pNomeAcao: string;
    pCaptionAcao: string;
    pIncluir: string;
    pExcluir: string;
    pAlterar: string;
    pCancelar: string;
  end;

  TGlobal = Class
  Protected
    FProtocolo        : string;
    FUserName         : string;
    FPassword         : string;
    FDatabase         : string;
    FBackup           : string;
    FUltimoBackup     : string;
    FIniWindows       : Boolean;
    FContaAmazon      : Boolean;
    FBucket           : string;
    FBucketPasta      : string;
    FValidade         : Integer;
    FEmail1           : string;
    FEmail2           : string;
    FEmail3           : string;
    FVersao           : string;
    FPorta            : string;
    FDll              : string;
    FServer           : string;
    FRemetente        : string;

    FAgendaTipo       : String;
    FAgendaHora       : TTime;
    FAgendaSemana     : Integer;

    FEmpId                     : Integer;
    FEmpTipoEmpresa            : string;
    FEmpRazao_social           : string;
    FEmpFantasia               : string;
    FEmpCnpj                   : string;
    FEmpCrt                    : Integer;
    FEmpIe                     : string;
    FEmpIeST                   : string;
    FEmpEndereco               : string;
    FEmpComplemento            : string;
    FEmpNumero                 : string;
    FEmpBairro                 : string;
    FEmpCidade                 : integer;
    FEmpCep                    : string;
    FEmpTelefone               : string;
    FEmpFax                    : string;
    FEmpCelular                : string;
    FEmpEmail                  : string;
    FEmpContato                : string;
    FEmpCPFResponsavel         : string;
    FEmpDt_instituicao         : TDate;
    FEmpObservacao             : string;
    FCidNome                   : string;
    FCidCodigoMunicipio        : string;
    FEstSigla                  : string;
    FUsuarioParmasoft          : Boolean;

    FEmpValidarLicenca         : string;
    FEmpSerial                 : string;
    FStatusLicenca             : string;
    FValidadeLicenca           : TDate;
    FEmpRevendaLicenca         : Integer;

  Published

    property EmpId                 : Integer read FEmpId            write FEmpId            ;
    property EmpTipoEmpresa        : string read FEmpTipoEmpresa    write FEmpTipoEmpresa   ;
    property EmpRazao_social       : string read FEmpRazao_social   write FEmpRazao_social  ;
    property EmpFantasia           : string read FEmpFantasia       write FEmpFantasia      ;
    property EmpCnpj               : string read FEmpCnpj           write FEmpCnpj          ;
    property EmpCrt                : integer read FEmpCrt           write FEmpCrt           ;
    property EmpIe                 : string read FEmpIe             write FEmpIe            ;
    property EmpIeST               : string read FEmpIeST           write FEmpIeST          ;
    property EmpEndereco           : string read FEmpEndereco       write FEmpEndereco      ;
    property EmpComplemento        : string read FEmpComplemento    write FEmpComplemento   ;
    property EmpNumero             : string read FEmpNumero         write FEmpNumero        ;
    property EmpBairro             : string read FEmpBairro         write FEmpBairro        ;
    property EmpCidade             : Integer read FEmpCidade        write FEmpCidade        ;
    property EmpCep                : string read FEmpCep            write FEmpCep           ;
    property EmpTelefone           : string read FEmpTelefone       write FEmpTelefone      ;
    property EmpFax                : string read FEmpFax            write FEmpFax           ;
    property EmpCelular            : string read FEmpCelular        write FEmpCelular       ;
    property EmpEmail              : string read FEmpEmail          write FEmpEmail         ;
    property EmpContato            : string read FEmpContato        write FEmpContato       ;
    property EmpCPFResponsavel     : string read FEmpCPFResponsavel write FEmpCPFResponsavel ;
    property EmpDt_instituicao     : TDate read FEmpDt_instituicao  write FEmpDt_instituicao;
    property EmpObservacao         : string read FEmpObservacao     write FEmpObservacao    ;
    property CidNome               : string read FCidNome                  write FCidNome   ;
    property CidCodigoMunicipio    : string read FCidCodigoMunicipio       write FCidCodigoMunicipio ;
    property EstSigla              : string read FEstSigla                 write FEstSigla        ;
    property UsuarioParmasoft      : Boolean read FUsuarioParmasoft        write FUsuarioParmasoft ;

    property EmpValidarLicenca     : string read FEmpValidarLicenca        write FEmpValidarLicenca    ;
    property EmpSerial             : string read FEmpSerial                write FEmpSerial    ;
    property StatusLicenca         : string read FStatusLicenca            write FStatusLicenca ;
    property ValidadeLicenca       : TDate read FValidadeLicenca           write FValidadeLicenca ;
    property EmpRevendaLicenca     : Integer read FEmpRevendaLicenca       write FEmpRevendaLicenca;

    property TProtocolo        : string   read FProtocolo       write FProtocolo;
    property TUserName         : string   read FUserName        write FUserName;
    property TPassword         : string   read FPassword        write FPassword;
    property TDatabase         : string   read FDatabase        write FDatabase;
    property TBackup           : string   read FBackup          write FBackup;
    property TUltimoBackup     : string   read FUltimoBackup    write FUltimoBackup;
    property TIniWindows       : Boolean  read FIniWindows      write FIniWindows;
    property TContaAmazon      : Boolean  read FContaAmazon     write FContaAmazon;
    property TBucket           : string   read FBucket          write FBucket;
    property TBucketPasta      : string   read FBucketPasta     write FBucketPasta;
    property TValidade         : Integer  read FValidade        write FValidade;
    property TPorta            : string   read FPorta           write FPorta;
    property TDll              : string   read FDll             write FDll;
    property TServer           : string   read FServer          write FServer;

    property TAgendaTipo       : string  read FAgendaTipo       write FAgendaTipo;
    property TAgendaHora       : TTime   read FAgendaHora       write FAgendaHora;
    property TAgendaSemana     : Integer read FAgendaSemana     write FAgendaSemana;

    property TRemetente        : string   read FRemetente       write FRemetente;
    property TEmail1           : string   read FEmail1          write FEmail1;
    property TEmail2           : string   read FEmail2          write FEmail2;
    property TEmail3           : string   read FEmail3          write FEmail3;

    property TVersao           : string   read FVersao          write FVersao;

    class var FInstance: TGlobal;
    class function GetInstance: TGlobal;

    procedure GravarUltimoBackup(pUltimoBackup: string);
    procedure GravarAgendamento(pTipo, pHora: string; pSemana: Integer);
    procedure GravarRegistroWindows(pRaiz: HKEY; pChave, pValor, pEndereco: string; pIncluir: Boolean);
    function ShellExecuteAndWait(Operation, FileName, Parameter, Directory: String; Show: Word; bWait: Boolean): Longint;
    function RetornaDiaSemana(pData: TDate): integer;
    function RetornaDiaSemanaExtenso(pData: TDate): string;
    function HabilitarFuncoesForm(pNomeAcao:String): TPermissao;

    procedure DeletarArquivosVencidos();

    function ValidarCampos(var Msg: string; pCampo, pValorCampo: string): Boolean;
    function RetornarCorpoSql(objeto: TObject): String;
    function iif(Condicao: Boolean; RetornaTrue, RetornaFalse: Variant): Variant;
    function getConexaoInternet: Boolean;
    function VersaoExe: String;
    function MensagemAviso(const Msg: string; const Tempo: Cardinal): THintWindow;

    //funcao que retorno o código ASCII dos caracteres
    function AsciiToInt(Caracter: Char): Integer;
    function StringToHex(S: String): string;
    function HexToString(H: String): String;
    Function Criptografa(texto: string; chave: integer): String;
    Function DesCriptografa(texto: string; chave: integer): String;

    function TraduzirErro(Msg: string; DataSet: TObject): string;
    procedure CarregarParametrosSistema();
    function FormatarCampo(TipoCampo, ValorCampo: string; vUF: string = ''): string;
    function SubstituirCaracterEspecial(aTexto : string; aLimExt : boolean) : string;
    function VerificarCaracterNumerais(key: char): Boolean;
    function VerificarCaracterEspecial(key: char): Boolean;
    function RemoveMascara(texto: string): string;
    function ValidarDocumento(var Msg: string;TipoCampo,Complemento, Valor: string):boolean;


  private
    PermissoesUsuario: Array [0..500] of TPermissao;

  public
    vDiaSemana : array[1..7] of string;

  End;

  function getDate(): TDate;
  function getNow(): TDateTime;
  function PingIp(host : String): Boolean;

implementation

uses
  UClassBackup;

function TGlobal.MensagemAviso(const Msg: string; const Tempo: Cardinal): THintWindow;
var
  R: TRect;
  X: integer;
  Hint: THintWindow;
begin
  Hint := THintWindow.Create(Application);
  with  Hint  do
  begin
    { Calcula o retângulo }
    R := CalcHintRect(Screen.Width, Msg, nil);
    { Centraliza horizontalmente }
    X := R.Right - R.Left + 1;
    R.Left := (Screen.Width - X) div 2;
    R.Right := R.Left + X;
    { Centraliza verticalmente }
    X := R.Bottom - R.Top + 1;
    R.Top := (Screen.Height - X) div 2;
    R.Bottom := R.Top + X;
    { Mostra }
    ActivateHint(R, Msg);
    Update;
    { Aguarda }
    Sleep(Tempo);
  end;
  Result := Hint;
end;

function TGlobal.RemoveMascara(texto: string): string;
{Função que serve para nao aceitar caracteres especiais tipo .-(),;/}
const
  Remove = '|.-(),;/&';
var
  x: Integer;
begin
  result := '';
  for x := 1 to Length(texto) do
  if Pos(texto[x], Remove) <> 0 then

  else
    result := result + texto[x];
end;

function TGlobal.RetornaDiaSemana(pData: TDate): integer;
begin
  Result := DayOfWeek(pData);
end;

function TGlobal.RetornaDiaSemanaExtenso(pData: TDate): string;
const
  vSemana : array[1..7] of string = ('DOMINGO',
                                     'SEGUNDA-FEIRA',
                                     'TERCA-FEIRA',
                                     'QUARTA-FEIRA',
                                     'QUINTA-FEIRA',
                                     'SEXTA-FEIRA',
                                     'SABADO');
var
  vDiaSemana: string;
begin
  Result := vSemana[DayOfWeek(pData)];
end;

function TGlobal.RetornarCorpoSql(objeto: TObject): String;
var
	posicaoFinal: Integer;
	corpoSQL: String;
	sqlComponente: String;
begin
  if(objeto.ClassName = 'TFDQuery')then
    sqlComponente := TFDQuery(objeto).SQL.Text;
	// -------------------------
	// RETORNANDO SQL INFORMADO
	// -------------------------
	posicaoFinal := 0;
	posicaoFinal := POS('WHERE', UpperCase(sqlComponente)) - 1;
  if (posicaoFinal <= 0) then
    posicaoFinal := POS('ORDER', UpperCase(sqlComponente)) - 1;

  if (posicaoFinal <= 0) then
    posicaoFinal := length(sqlComponente);

	corpoSQL := Copy(sqlComponente, 1, posicaoFinal) + ' ' ;
	Result   := (corpoSQL);
end;

function TGlobal.AsciiToInt(Caracter: Char): Integer;
var
  i: Integer;
begin
  i := 32;
  while i < 255 do
  begin
    if Chr(i) = Caracter then
      Break;
    i := i + 1;
  end;
  Result := i;
end;

procedure TGlobal.CarregarParametrosSistema();
var
  Query: TFDQuery;
  ArquivoINI : TIniFile;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DmBase.fdtrnsBase;

    // EMPRESA
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                                                        ');
    Query.SQL.Add('    tb_empresa.emp_id,                                                                        ');
    Query.SQL.Add('    tb_empresa.emp_fantasia,                                                                  ');
    Query.SQL.Add('    tb_empresa.emp_razao_social,                                                              ');
    Query.SQL.Add('    tb_empresa.emp_cnpj,                                                                      ');
    Query.SQL.Add('    tb_empresa.emp_ie,                                                                        ');
    Query.SQL.Add('    tb_empresa.emp_endereco,                                                                  ');
    Query.SQL.Add('    tb_empresa.emp_complemento,                                                               ');
    Query.SQL.Add('    tb_empresa.emp_numero,                                                                    ');
    Query.SQL.Add('    tb_empresa.emp_bairro,                                                                    ');
    Query.SQL.Add('    tb_empresa.emp_cidade,                                                                    ');
    Query.SQL.Add('    tb_empresa.emp_cep,                                                                       ');
    Query.SQL.Add('    tb_empresa.emp_telefone,                                                                  ');
    Query.SQL.Add('    tb_empresa.emp_fax,                                                                       ');
    Query.SQL.Add('    tb_empresa.emp_celular,                                                                   ');
    Query.SQL.Add('    tb_empresa.emp_email,                                                                     ');
    Query.SQL.Add('    tb_empresa.emp_contato,                                                                   ');
    Query.SQL.Add('    tb_empresa.emp_cpf_responsavel,                                                           ');
    Query.SQL.Add('    tb_empresa.emp_dt_instituicao,                                                            ');
    Query.SQL.Add('    tb_empresa.emp_observacao,                                                                ');
    Query.SQL.Add('    tb_empresa.emp_serial,                                                                    ');
    Query.SQL.Add('    coalesce(tb_empresa.emp_validar_licenca, ''N'') as emp_validar_licenca,                   ');
    Query.SQL.Add('    tb_cidade.cid_codigo_municipio,                                                           ');
    Query.SQL.Add('    tb_cidade.cid_nome,                                                                       ');
    Query.SQL.Add('    tb_estado.est_sigla,                                                                      ');
    Query.SQL.Add('    tb_pais.pai_sigla,                                                                        ');
    Query.SQL.Add('    tb_pais.pai_codigo                                                                        ');
    Query.SQL.Add('from tb_empresa                                                                               ');
    Query.SQL.Add('   left outer join tb_cidade on (tb_empresa.emp_cidade = tb_cidade.cid_id)                    ');
    Query.SQL.Add('   left outer join tb_estado on (tb_cidade.cid_estado = tb_estado.est_id)                     ');
    Query.SQL.Add('   left outer join tb_pais on (tb_estado.est_pais = tb_pais.pai_id)                           ');
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      EmpId                     := Query.FieldByName('emp_id').AsInteger;
      EmpFantasia               := Query.FieldByName('emp_fantasia').AsString;
      EmpRazao_social           := Query.FieldByName('emp_razao_social').AsString;
      EmpCnpj                   := Query.FieldByName('emp_cnpj').AsString;
      EmpIe                     := Query.FieldByName('emp_ie').AsString;
      EmpEndereco               := Query.FieldByName('emp_endereco').AsString;
      EmpComplemento            := Query.FieldByName('emp_complemento').AsString;
      EmpNumero                 := Query.FieldByName('emp_numero').AsString;
      EmpBairro                 := Query.FieldByName('emp_bairro').AsString;
      EmpCidade                 := Query.FieldByName('emp_cidade').AsInteger;
      EmpCep                    := Query.FieldByName('emp_cep').AsString;
      EmpTelefone               := Query.FieldByName('emp_telefone').AsString;
      EmpFax                    := Query.FieldByName('emp_fax').AsString;
      EmpCelular                := Query.FieldByName('emp_celular').AsString;
      EmpEmail                  := Query.FieldByName('emp_email').AsString;
      EmpContato                := Query.FieldByName('emp_contato').AsString;
      EmpCpfResponsavel         := Query.FieldByName('emp_cpf_responsavel').AsString;
      EmpDt_instituicao         := Query.FieldByName('emp_dt_instituicao').AsDateTime;
      EmpObservacao             := Query.FieldByName('emp_observacao').AsString;
      EmpSerial                 := Query.FieldByName('emp_serial').AsString;
      CidNome                   := Query.FieldByName('cid_nome').AsString;
      EstSigla                  := Query.FieldByName('est_sigla').AsString;
      CidCodigoMunicipio        := Query.FieldByName('cid_codigo_municipio').AsString;
      EmpValidarLicenca         := Query.FieldByName('emp_validar_licenca').AsString;
    end;

    // CONFIGURACAO
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select *                                         ');
    Query.SQL.Add(' from tb_configuracao                             ');
    Query.SQL.Add(' where                                            ');
    Query.SQL.Add('     (tb_configuracao.con_empresa = :con_empresa) ');
    Query.ParamByName('con_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      TIniWindows   := iif(Query.FieldByName('con_iniciar_windows').AsString = 'S', True, False);
      TContaAmazon  := iif(Query.FieldByName('con_cloud').AsString = 'S', True, False);

      TServer       := Query.FieldByName('con_server').AsString;
      TUserName     := Query.FieldByName('con_user_name').AsString;
      TPassword     := Query.FieldByName('con_password').AsString;
      TDatabase     := Query.FieldByName('con_database').AsString;
      TBackup       := Query.FieldByName('con_backup').AsString;
      TUltimoBackup := Query.FieldByName('con_ultimo_backup').AsString;
      TValidade     := Query.FieldByName('con_dias_armazenar').AsInteger;
      TPorta        := Query.FieldByName('con_porta').AsString;
      TDll          := Query.FieldByName('con_dll').AsString;

      TBucket       := Query.FieldByName('con_bucket').AsString;
      TBucketPasta  := Query.FieldByName('con_bucket_pasta').AsString;
    end;

    if (TGlobal.GetInstance.EmpId > 0) then
    begin
      // AGENDAMENTO
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add(' select *                                         ');
      Query.SQL.Add(' from tb_agendamento                              ');
      Query.SQL.Add(' where                                            ');
      Query.SQL.Add('     (tb_agendamento.age_empresa = :age_empresa)  ');
      Query.ParamByName('age_empresa').AsInteger := TGlobal.GetInstance.EmpId;
      Query.Open;
      if (Query.RecordCount > 0) then
      begin
        vDiaSemana[1] := Query.FieldByName('AGE_DOMINGO').AsString;
        vDiaSemana[2] := Query.FieldByName('AGE_SEGUNDA').AsString;
        vDiaSemana[3] := Query.FieldByName('AGE_TERCA').AsString;
        vDiaSemana[4] := Query.FieldByName('AGE_QUARTA').AsString;
        vDiaSemana[5] := Query.FieldByName('AGE_QUINTA').AsString;
        vDiaSemana[6] := Query.FieldByName('AGE_SEXTA').AsString;
        vDiaSemana[7] := Query.FieldByName('AGE_SABADO').AsString;

        //Abrir agenda
        UClassBackup.AbrirQueryListaAgenda;
        //Abrir auditoria
        UClassBackup.AbrirQueryListaAuditoria;
      end;

      //E-MAIL
      UClassBackup.AbrirQueryListaEMail;
    end;

    if (DMBase.fdtrnsBase.Active) then
      DMBase.fdtrnsBase.Commit;

    Query.Close;

  finally
    FreeAndNil(Query);
  end;
end;

function TGlobal.Criptografa(texto: string; chave: integer): String;
var
  cont:integer;
  retorno:string;
begin
  if (trim(texto)=EmptyStr) or (chave=0) then
  begin
    result:=texto;
  end
  else
  begin
    retorno:='';
    for cont:=1 to length(texto) do
    begin
      retorno:=retorno+chr(asciitoint(texto[cont])+chave);
    end;
    result:=StringToHex(retorno);
  end;
end;

procedure TGlobal.DeletarArquivosVencidos;
var
  SR: TSearchRec;
  I, vDias: integer;
  vDataBackup: TDateTime;
  vCaminho: string;
begin
  I := FindFirst(TGlobal.GetInstance.TBackup + '\COPIA_SEGURANCA\*.zip', faAnyFile, SR);
  while I = 0 do
  begin
    //Quebro o nome do arquivo para pegar a data do backup
    vDataBackup :=  StrToDateTime(FormatDateTime('DD/MM/YYYY', StrToDateTime(Copy(sr.Name,8,2) + '/' +
                                                                             Copy(sr.Name,10,2) + '/' +
                                                                             Copy(sr.Name,12,4))));

    //Monto o caminho do arquivo
    vCaminho := TGlobal.GetInstance.TBackup + '\COPIA_SEGURANCA\' + sr.Name;

    //Dias passados
    vDias := DaysBetween(vDataBackup, now);

    if (vDias > TGlobal.GetInstance.TValidade) then
    begin
      if FileExists(vCaminho) then
        DeleteFile(PChar(vCaminho));
    end;

    I := FindNext(SR);
  end;
end;

function TGlobal.DesCriptografa(texto: string; chave: integer): String;
var
  cont:integer;
  retorno:string;
begin
  texto := HexToString(texto);
  if (trim(texto)=EmptyStr) or (chave=0) then
  begin
    result:=texto;
  end
  else
  begin
    retorno:='';
    for cont:=1 to length(texto) do
    begin
      retorno:=retorno+chr(asciitoint(texto[cont])-chave);
    end;
    result := retorno;
  end;
end;

function TGlobal.FormatarCampo(TipoCampo, ValorCampo, vUF: string): string;
begin
  if ValorCampo = EmptyStr then
  begin
    Result := EmptyStr;
    Exit;
  end;
  if TipoCampo = 'CPF' then
    DMBase.acbrvldrValidar.TipoDocto := docCPF
  else
  if TipoCampo = 'CNPJ' then
    DMBase.acbrvldrValidar.TipoDocto := docCNPJ
  else
  if TipoCampo = 'CEP' then
    DMBase.acbrvldrValidar.TipoDocto := docCEP
  else
  if TipoCampo = 'IE' then
  begin
    DMBase.acbrvldrValidar.TipoDocto := docInscEst;
    DMBase.acbrvldrValidar.Complemento := vUF;
  end;

  DMBase.acbrvldrValidar.Documento := ValorCampo;

  Result := DMBase.acbrvldrValidar.Formatar;
end;

function TGlobal.getConexaoInternet: Boolean;
begin
  Result := InternetCheckConnection('http://www.google.com/',  1,  0);
end;

class function TGlobal.GetInstance: TGlobal;
begin
  if not Assigned(FInstance) then
    Finstance := TGlobal.Create;
  Result := Finstance;
end;

procedure TGlobal.GravarRegistroWindows(pRaiz: HKEY; pChave, pValor, pEndereco: string; pIncluir: Boolean);
var
  Registro: TRegistry;
begin
  Registro := TRegistry.Create(KEY_WRITE); // Chama o construtor do objeto
  Registro.RootKey := pRaiz; //Define a chave raiz
  Registro.OpenKey(pChave, True); //Cria a chave
  if (pIncluir) then
    Registro.WriteString(pValor, '"' + pEndereco + '"') //Grava o endereço da sua aplicação no Registro
  else
    Registro.DeleteValue(pValor);
  Registro.CloseKey; // Fecha a chave e o objeto
  Registro.Free;
end;

procedure TGlobal.GravarUltimoBackup(pUltimoBackup: string);
Var
  ArqINI : String ;
  vINI : TIniFile ;
begin
  ArqINI := ExtractFilePath(Application.ExeName) + 'Backup.ini';
  vINI := TIniFile.Create(ArqINI);
  try
     vINI.WriteString('BACKUP', 'Ultimo Backup', pUltimoBackup);
  finally
     vINI.Free ;
  end ;
end;

procedure TGlobal.GravarAgendamento(pTipo, pHora: string; pSemana: Integer);
Var
  ArqINI : String ;
  vINI : TIniFile ;
begin
  ArqINI := ExtractFilePath(Application.ExeName) + 'Backup.ini';
  vINI := TIniFile.Create(ArqINI);
  try
     vINI.WriteString('AGENDAMENTO', 'Tipo', pTipo);
     vINI.WriteString('AGENDAMENTO', 'Hora', pHora);
     vINI.WriteInteger('AGENDAMENTO', 'Semana', pSemana);
  finally
     vINI.Free ;
  end ;
end;

function TGlobal.ShellExecuteAndWait(Operation, FileName, Parameter, Directory: String; Show: Word; bWait: Boolean): Longint;
var
  bOK: Boolean;
  Info: TShellExecuteInfo;
begin
  FillChar(Info, SizeOf(Info), Chr(0));
  Info.cbSize := SizeOf(Info);
  Info.fMask := SEE_MASK_NOCLOSEPROCESS;
  Info.lpVerb := PChar(Operation);
  Info.lpFile := PChar(FileName);
  Info.lpParameters := PChar(Parameter);
  Info.lpDirectory := PChar(Directory);
  Info.nShow := Show;
  bOK := Boolean(ShellExecuteEx(@Info));
  if bOK then
  begin
    if bWait then
    begin
      while WaitForSingleObject(Info.hProcess, 100) = WAIT_TIMEOUT do
        Application.ProcessMessages;
      bOK := GetExitCodeProcess(Info.hProcess, DWORD(Result));
    end
    else
      Result := 0;
  end;
  if not bOK then
    Result := -1;
end;

function TGlobal.StringToHex(S: String): string;
var
  I: Integer;
begin
  Result:= '';
  for I := 1 to length (S) do
    Result:= Result+IntToHex(ord(S[i]),2);
end;

function TGlobal.SubstituirCaracterEspecial(aTexto: string; aLimExt: boolean): string;
const
  //Lista de caracteres especiais
  xCarEsp: array[1..38] of String = ('á', 'à', 'ã', 'â', 'ä','Á', 'À', 'Ã', 'Â', 'Ä',
                                     'é', 'è','É', 'È','í', 'ì','Í', 'Ì',
                                     'ó', 'ò', 'ö','õ', 'ô','Ó', 'Ò', 'Ö', 'Õ', 'Ô',
                                     'ú', 'ù', 'ü','Ú','Ù', 'Ü','ç','Ç','ñ','Ñ');
  //Lista de caracteres para troca
  xCarTro: array[1..38] of String = ('a', 'a', 'a', 'a', 'a','A', 'A', 'A', 'A', 'A',
                                     'e', 'e','E', 'E','i', 'i','I', 'I',
                                     'o', 'o', 'o','o', 'o','O', 'O', 'O', 'O', 'O',
                                     'u', 'u', 'u','u','u', 'u','c','C','n', 'N');
  //Lista de Caracteres Extras
  xCarExt: array[1..48] of string = ('<','>','!','@','#','$','%','¨','&','*',
                                     '(',')','_','+','=','{','}','[',']','?',
                                     ';',':',',','|','*','"','~','^','´','`',
                                     '¨','æ','Æ','ø','£','Ø','ƒ','ª','º','¿',
                                     '®','½','¼','ß','µ','þ','ý','Ý');
var
  xTexto : string;
  i : Integer;
begin
   xTexto := aTexto;
   for i:=1 to 38 do
     xTexto := StringReplace(xTexto, xCarEsp[i], xCarTro[i], [rfreplaceall]);
   //De acordo com o parâmetro aLimExt, elimina caracteres extras.
   if (aLimExt) then
     for i:=1 to 48 do
       xTexto := StringReplace(xTexto, xCarExt[i], '', [rfreplaceall]);
   Result := xTexto;
end;

function TGlobal.TraduzirErro(Msg: string; DataSet: TObject): string;
var
  { campo onde ocorreu o erro }
  Campo: string;
  { tabela onde ocorreu o erro }
  Tabela: string;
  { variável onde ficará armazenada as informações do campo do dataset }
  Field: TFieldDef;
  mensagemTraduzida: string;
begin
  { erro ainda não tratado }
  mensagemTraduzida := Msg;

  { violação de chave primária }
  if (Pos('violation of PRIMARY or UNIQUE KEY', Msg) > 0) then
  begin
    Campo := Copy(Msg, (Pos('constraint', Msg) + 12), ((Pos('on table', Msg) - 2) - (Pos('constraint', Msg) + 12)));
    Delete(Campo, Pos('"', Campo), 1);
    Delete(Campo, Pos('"', Campo), 1);
    Delete(Campo, Pos('UNQ_TB_', Campo), 7);
    Delete(Campo, Pos('PK_TB_', Campo), 6);
    mensagemTraduzida := Format('O registro não pode ser gravado, existe duplicidade na chave %s', [Campo]);
  end;

  { se o erro for de um campo NOT NULL com valor nulo }
  if (Pos('validation error for column', Msg) > 0) and (Pos('*** null ***', Msg) > 0) then
  begin
    { Pega o nome do campo na mensagem de erro }
    Campo := Copy(Msg, 29, Pos(',', Msg) - 29);
    { Localiza o campo nas definições do DataSet }
    Field := TDataSet(DataSet).FieldDefs.Find(Campo);
    { se o campo for localizado }
    if (Field <> nil) then
      mensagemTraduzida := Format('O registro não pode ser gravado, o campo ''%s'' precisa ter um valor', [TDataSet(DataSet).FieldByName(campo).DisplayName])
    { se o campo não foi encontrado }
    else
      mensagemTraduzida := Format('O registro não pode ser gravado, o campo ''%s'' precisa ter um valor', [Campo]);
  end;

  { se o erro for de violação de chave estrangeira }
  if (Pos('violation of FOREIGN KEY constraint', Msg) > 0) then
  begin
    Tabela := Copy(Msg, (Pos('on table', Msg) + 9), ((Pos('Foreign key', Msg) - 2) - (Pos('on table', Msg) + 9)));
    Delete(Tabela, Pos('TB_', Tabela), 3);
    Delete(Tabela, Pos('"', Tabela), 1);
    Delete(Tabela, Pos('"', Tabela), 1);
    mensagemTraduzida := Format('O registro possui ligação com %s, verifique!'  + #13#10 + Msg, [Tabela]);
  end;
  Result := 'ATENÇÃO !!!' + #13#10 + #13#10 + mensagemTraduzida;
end;

function TGlobal.ValidarCampos(var Msg: string; pCampo, pValorCampo: string): Boolean;
begin
  if (Trim(pValorCampo) = EmptyStr) then
  begin
    Msg := ' O campo obrigatório ' + pCampo + ' está em branco! - VERIFIQUE';
    Result := False;
    Exit;
  end;
  Result := True;
end;

function TGlobal.ValidarDocumento(var Msg: string; TipoCampo, Complemento, Valor: string): boolean;
begin
  DMBase.acbrvldrValidar.PermiteVazio := False;
  if (TipoCampo = 'CPF') then
    DMBase.acbrvldrValidar.TipoDocto := docCPF
  else
  if (TipoCampo = 'CNPJ') then
    DMBase.acbrvldrValidar.TipoDocto := docCNPJ
  else
  if (TipoCampo = 'CEP') then
  begin
    DMBase.acbrvldrValidar.PermiteVazio := True;
    DMBase.acbrvldrValidar.TipoDocto := docCEP;
  end
  else
  if (TipoCampo = 'IE') then
    DMBase.acbrvldrValidar.TipoDocto := docInscEst;
  DMBase.acbrvldrValidar.Complemento := Complemento;
  DMBase.acbrvldrValidar.Documento := Valor;
  if (not(DMBase.acbrvldrValidar.Validar)) then
  begin
    Msg := DMBase.acbrvldrValidar.MsgErro;
    Result := False;
    Exit;
  end;
  Result := true;
  Exit;
end;

function TGlobal.VerificarCaracterEspecial(key: char): Boolean;
Const
  especiais = '¹²³º¢¬§¤Ö╔!@#$%Å▓×▓ŸÐ─├Ä█¨&*+=?*"~^´`¨âÂàÀãÃéÉêÊèÈíÍîÎìÌæÆôòûùø£ØƒáÁóúñÑªº¿®½¼ÓßÔÒõÕµþÚÛÙýÝçÇ';//caracteres especiais que sql não aceita
begin
  inherited;
  if (Pos(key,especiais) <> 0) or (key = '''') Then
  begin
    result := true;
  end
  else
    result := false;
end;

function TGlobal.VerificarCaracterNumerais(key: char): Boolean;
Const
  numeros = '0123456789';//caracteres numerais
begin
  inherited;
  if (Pos(key,numeros) <> 0) or (key = '''') or (key = #8) Then
  begin
    result := true;
  end
  else
    result := false;
end;

function TGlobal.VersaoExe: String;
type
  PFFI = ^vs_FixedFileInfo;
var
  F : PFFI;
  Handle : Dword;
  Len : Longint;
  Data : Pchar;
  Buffer : Pointer;
  Tamanho : Dword;
  Parquivo: Pchar;
  Arquivo : String;
begin
  Arquivo := Application.ExeName;
  Parquivo := StrAlloc(Length(Arquivo) + 1);
  StrPcopy(Parquivo, Arquivo);
  Len := GetFileVersionInfoSize(Parquivo, Handle);
  Result := '';
  if Len > 0 then
  begin
    Data:=StrAlloc(Len+1);
    if GetFileVersionInfo(Parquivo,Handle,Len,Data) then
    begin
      VerQueryValue(Data, '\',Buffer,Tamanho);
      F := PFFI(Buffer);
      Result := Format('%d.%d.%d.%d',
      [HiWord(F^.dwFileVersionMs),
      LoWord(F^.dwFileVersionMs),
      HiWord(F^.dwFileVersionLs),
      Loword(F^.dwFileVersionLs)]
      );
    end;
    StrDispose(Data);
  end;
  StrDispose(Parquivo);
end;

function TGlobal.HabilitarFuncoesForm(pNomeAcao: String): TPermissao;
var
  i: Integer;
begin
  //  Varre o Array PermissoesUsuario e retorna se no formulário que
  // correspondente a ação passada por parametro pode incluir, excluir ou alterar;
  for I := 0 to Pred(Length(TGlobal.GetInstance.PermissoesUsuario)) do
  begin
    if (TGlobal.GetInstance.PermissoesUsuario[i].pNomeAcao = pNomeAcao) then
    begin
      Result := TGlobal.GetInstance.PermissoesUsuario[i];
      Break;
    end;
  end;
end;

function TGlobal.HexToString(H: String): String;
var
  I: Integer;
begin
  Result:= '';
  for I := 1 to length (H) div 2 do
    Result:= Result+Char(StrToInt('$'+Copy(H,(I-1)*2+1,2)));
end;

function TGlobal.iif(Condicao: Boolean; RetornaTrue, RetornaFalse: Variant): Variant;
begin
  if (Condicao) then
    Result := RetornaTrue
  else
    Result := RetornaFalse;
end;

function getDate(): TDate;
begin
  Result := Date;
end;

function getNow(): TDateTime;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    DMBase.fdwcrsrBase.ScreenCursor := gcrNone;
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBase.fdtrnsBase;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select current_timestamp from rdb$database ');
    Query.Open;
    Result := Query.FieldByName('current_timestamp').AsDateTime;
    Query.Close;
    DMBase.fdwcrsrBase.ScreenCursor := gcrSQLWait;
  finally
    FreeAndNil(Query);
  end;
end;

function PingIp(host : String): Boolean;
var
  ICMP: TIdICMPClient;
begin
  try
    ICMP := TIdICMPClient.Create(nil);
    with ICMP do
    begin
      PacketSize := 32;
      Host := host;
      ReceiveTimeout := 500;
      Ping;
    end;
    result := (ICMP.ReplyStatus.BytesReceived > 0);
  finally
    ICMP.Free;
  end
end;



end.

