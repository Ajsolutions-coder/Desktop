
unit UClassGlobal;

interface
uses db, SysUtils, FireDAC.Comp.Client, ACBrValidador, ActnMan, ActnList, Vcl.Controls, System.Types, Vcl.Forms, Math,
    IdIOHandlerSocket, IdIOHandlerStack, IdSSL, IdSSLOpenSSL, IdSMTP, IdMessage, IdIPWatch, FireDAC.FMXUI.Wait,
    IdExplicitTLSClientServerBase, System.Classes, IdAttachmentFile, windows,
    FireDAC.Phys, FireDAC.Comp.UI, FireDAC.Phys.FB,
    FireDAC.Stan.Option, FireDAC.Stan.Error, FireDAC.UI.Intf, IdICMPClient,
    FireDAC.Stan.Def, FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.VCLUI.Wait, Dialogs, Printers, WinSpool,
    Messages, Winapi.WinInet, System.IniFiles, ACBRMail, IdFTP;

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

  TEspecieMoeda = record
    EspMoeda : String;
    EspValor : Currency;
  End;

  TGlobal = Class
  Protected
    FUsuId                     : Integer;
    FUsuNome                   : string;
    FUsuLogin                  : string;
    FUsuSenha                  : string;
    FUsuAuditor                : string;
    FUsuSistema                : string;
    FUsuAdministrador          : string;
    FEmpId                     : Integer;
    FEmpTipoEmpresa            : string;
    FEmpRazao_social           : string;
    FEmpFantasia               : string;
    FEmpCnpj                   : string;
    FEmpIe                     : string;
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
    FEmpDt_instituicao         : TDate;
    FEmpObservacao             : string;
    FCidNome                   : string;
    FCidCodigoMunicipio        : string;
    FEstSigla                  : string;
    FUsuarioGerencial          : Boolean;
    FDemo                      : Boolean;

    FEmpSerial                 : string;
    FStatusLicenca             : string;
    FValidadeLicenca           : TDate;
    FUsulID                    : integer; // Variavel que recebe ID do Login do usuário - importante para finalizar login

  Published
    property UsuId                 : Integer read FUsuId            write FUsuId            ;
    property UsuNome               : string read FUsuNome           write FUsuNome          ;
    property UsuLogin              : string read FUsuLogin          write FUsuLogin         ;
    property UsuSenha              : string read FUsuSenha          write FUsuSenha         ;
    property UsuAuditor            : string read FUsuAuditor        write FUsuAuditor       ;
    property UsuSistema            : string read FUsuSistema        write FUsuSistema       ;
    property UsuAdministrador      : string read FUsuAdministrador  write FUsuAdministrador ;
    property EmpId                 : Integer read FEmpId            write FEmpId            ;
    property EmpTipoEmpresa        : string read FEmpTipoEmpresa    write FEmpTipoEmpresa   ;
    property EmpRazao_social       : string read FEmpRazao_social   write FEmpRazao_social  ;
    property EmpFantasia           : string read FEmpFantasia       write FEmpFantasia      ;
    property EmpCnpj               : string read FEmpCnpj           write FEmpCnpj          ;
    property EmpIe                 : string read FEmpIe             write FEmpIe            ;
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
    property EmpDt_instituicao     : TDate read FEmpDt_instituicao  write FEmpDt_instituicao;
    property EmpObservacao         : string read FEmpObservacao     write FEmpObservacao    ;
    property CidNome               : string read FCidNome                  write FCidNome   ;
    property CidCodigoMunicipio    : string read FCidCodigoMunicipio       write FCidCodigoMunicipio ;
    property EstSigla              : string read FEstSigla                 write FEstSigla        ;
    property UsuarioGerencial      : Boolean read FUsuarioGerencial        write FUsuarioGerencial ;
    property Demo                  : Boolean read FDemo                    write FDemo;

    property EmpSerial             : string read FEmpSerial         write FEmpSerial    ;
    property StatusLicenca         : string read FStatusLicenca        write FStatusLicenca ;
    property ValidadeLicenca       : TDate read FValidadeLicenca        write FValidadeLicenca ;

    property  UsulID                     : integer read FUsulID                 write FUsulID    ;

    class var FInstance: TGlobal;
    class function GetInstance: TGlobal;
    function TraduzirErro(Msg: string; DataSet: TObject): string;
    function valorPorExtenso(Vlr: Real): string;
    function MostraHora(): string;
    function MostraData(): string;
    function RetornaMesPorExtenso(Mes: Integer): string;
    function ValidarCampos(var Msg: string; pCampo, pValorCampo: string): Boolean;
    function VerificarCaracterEspecial(key: char): Boolean;
    function RemoveMascara(texto: string): string;
    function VerificarCaracterNumerais(key: char): Boolean;
    function proximoID(PTabela: string; pMultiEmpresa: Boolean = True): Integer;
    function UltimoSequencial(pTabela: string): Integer;
    procedure AtualizarSequencia(PTabela: String; PSequencia: Integer; pMultiEmpresa: Boolean);
    function RetornarCorpoSql(objeto: TObject): String;
    function iif(Condicao: Boolean; RetornaTrue, RetornaFalse: Variant): Variant;
    function ValidarDocumento(var Msg: string;TipoCampo,Complemento, Valor: string):boolean;
    function FormatarCampo(TipoCampo, ValorCampo: string):string;
    function Logar(empresa, login, senha: string; var msg: string): Boolean;
    procedure CarregarParametrosSistema(id_empresa, id_usuario: Integer);
    function DeletarID(PTabela: string; pID: Integer; pMultiEmpresa: Boolean = True): Integer;
    procedure CarregarPermissoesUsuario(pAcoes: TActionManager);
    function HabilitarFuncoesForm(pNomeAcao:String): TPermissao;
    function DataSQL(data: TDateTime): String;
    function MensagemAviso(const Msg: string; const Tempo: Cardinal): THintWindow;
    function Arredondar(Value: Extended; Decimals: integer): Extended;
    function RemovePalavra(origem: string; apagar: string): String;
    function EnviarEmail(Host, Email, Senha, Assunto, Corpo: String; Porta, Timeout: Integer; Anexos, ListaDestinatarios: TStringList): Boolean;
    function EnviarEmail2(Host, Email, Senha, Assunto, Corpo: String; Porta, Timeout: Integer; Anexos, ListaDestinatarios: TStringList): Boolean;

    function RetornaDataExtenso(data : TDate) : string;
    function IsNumerico(S : String) : Boolean;
    function FormataTelefone(sTelefone: String): String;
    function VersaoExe: String;
    function ZerosEsquerda(Texto:String; Quant:Integer): String;
    function ZerosDireita(Texto:String; Quant:Integer): String;
    function PreencherEspacoDireita(S: string; Ch: Char; Len: Integer): string;
    function PreencherEspacoEsquerda(S: string; Ch: Char; Len: Integer): string;

    function getSerialHD(FDrive:String) :String;
    function getNomePC(): string;
    function getIPLocal(): string;
    function getImpressora: THandle;
    function getConexaoInternet: Boolean;
    procedure EnviarComandoImpressora(pComando: string);
    function RetornaNumerosString(fField : String): String;
    function SubstituirCaracterEspecial(aTexto : string; aLimExt : boolean) : string;
    function VerificaConexaoInternet(): Boolean;

    procedure VerificarRegistrosDemo(pNomeTabela, pCampo: String);
    procedure DuplicarQuery(pQuery: TFDQuery; pCampoID: String; pID: Integer; pTransacao: TFDTransaction);

    //Configurações Comandos PosPrinter AcBr
    procedure PosPrinterGravarImpPadrao(pModelo: Integer; pImpressora: string);
    function PosPrinterCentralizar(pTexto: string; pTamanho: Integer): string;

    //funcao que retorno o código ASCII dos caracteres
    function AsciiToInt(Caracter: Char): Integer;
    function StringToHex(S: String): string;
    function HexToString(H: String): String;
    Function Criptografa(texto: string; chave: integer): String;
    Function DesCriptografa(texto: string; chave: integer): String;
    function BaixarArquivoFTP(pHOST, pUserName, pPassword, pOrigemFTP, pDestino: string; pPort: integer): Boolean;

  private
    PermissoesUsuario: Array [0..500] of TPermissao;

  End;

  function getDate(): TDate;
  function getNow(): TDateTime;
  function PingIp(host : String): Boolean;
  procedure ArredondarComponente(Componente: TWinControl; const Radius: SmallInt);

implementation

{ TGlobal }

uses UDMBase, UClassUsuario;


function TGlobal.StringToHex(S: String): string;
var I: Integer;
begin
  Result:= '';
  for I := 1 to length (S) do
    Result:= Result+IntToHex(ord(S[i]),2);
end;

function TGlobal.SubstituirCaracterEspecial(aTexto : string; aLimExt : boolean) : string;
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

function TGlobal.AsciiToInt(Caracter: Char): Integer;
var
  i: Integer;
begin
  i := 32;
  while i < 255 do begin
    if Chr(i) = Caracter then
      Break;
    i := i + 1;
  end;
  Result := i;
end;

procedure TGlobal.AtualizarSequencia(PTabela: String; PSequencia: Integer; pMultiEmpresa: Boolean);
var
  fdQuery: TFDQuery;
begin
  fdQuery := TFDQuery.Create(nil);
  try
    fdQuery.Connection := DMBase.fdconBase;
    fdQuery.Transaction := DMBase.fdtrnsBase;
    fdQuery.Close;
    fdQuery.SQL.Clear;
    fdQuery.SQL.Add(' update or insert into tb_sequencial(seq_empresa, seq_tabela, seq_sequencial) ');
    fdQuery.SQL.Add(' values (:seq_empresa, :seq_tabela, :seq_sequencial) ');
    fdQuery.SQL.Add(' matching (seq_empresa, seq_tabela) ');

    fdQuery.ParamByName('seq_sequencial').AsInteger := PSequencia;
    if (pMultiEmpresa) then
      fdQuery.ParamByName('seq_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    fdQuery.ParamByName('seq_tabela').AsString := PTabela;
    fdQuery.ExecSQL;
    if (DMBase.fdtrnsBase.Active) then
      DMBase.fdtrnsBase.Commit;
    fdQuery.Close;
  finally
    FreeAndNil(fdQuery);
  end;
end;

procedure TGlobal.CarregarParametrosSistema(id_empresa, id_usuario: Integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DmBase.fdtrnsBase;

    // USUÁRIO
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                     ');
    Query.SQL.Add('  tb_usuario.usu_id,                       ');
    Query.SQL.Add('  tb_usuario.usu_nome,                     ');
    Query.SQL.Add('  tb_usuario.usu_login,                    ');
    Query.SQL.Add('  tb_usuario.usu_senha,                    ');
    Query.SQL.Add('  tb_usuario.usu_privilegio_administrador  ');
    Query.SQL.Add('from tb_usuario                            ');
    Query.SQL.Add('where                                      ');
    Query.SQL.Add('  (tb_usuario.usu_id = :usu_id)            ');
    Query.ParamByName('usu_id').AsInteger := id_usuario;
    Query.Open;
    UsuId                 := Query.FieldByName('usu_id').AsInteger;
    UsuNome               := Query.FieldByName('usu_nome').AsString;
    UsuLogin              := Query.FieldByName('usu_login').AsString;
    UsuSenha              := Query.FieldByName('usu_senha').AsString;
    UsuAdministrador      := Query.FieldByName('usu_privilegio_administrador').AsString;

    // EMPRESA
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                                                        ');
    Query.SQL.Add('    tb_empresa.emp_id,                                                                        ');
    Query.SQL.Add('    tb_empresa.emp_tipo_empresa,                                                              ');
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
    Query.SQL.Add('    tb_empresa.emp_dt_instituicao,                                                            ');
    Query.SQL.Add('    tb_empresa.emp_observacao,                                                                ');
    Query.SQL.Add('    tb_empresa.emp_serial,                                                                    ');
    Query.SQL.Add('    tb_cidade.cid_codigo_municipio,                                                           ');
    Query.SQL.Add('    tb_cidade.cid_nome,                                                                       ');
    Query.SQL.Add('    tb_estado.est_sigla,                                                                      ');
    Query.SQL.Add('    tb_pais.pai_sigla,                                                                        ');
    Query.SQL.Add('    tb_pais.pai_codigo                                                                        ');
    Query.SQL.Add('from tb_empresa                                                                               ');
    Query.SQL.Add('   left outer join tb_cidade on (tb_empresa.emp_cidade = tb_cidade.cid_id)                    ');
    Query.SQL.Add('   left outer join tb_estado on (tb_cidade.cid_estado = tb_estado.est_id)                     ');
    Query.SQL.Add('   left outer join tb_pais on (tb_estado.est_pais = tb_pais.pai_id)                           ');
    Query.SQL.Add('where                                                                                        ');
    Query.SQL.Add('  (tb_empresa.emp_id = :emp_id)                                                              ');
    Query.ParamByName('emp_id').AsInteger := id_empresa;

    Query.Open;
    EmpId                     := Query.FieldByName('emp_id').AsInteger;
    EmpTipoEmpresa            := Query.FieldByName('emp_tipo_empresa').AsString;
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
    EmpDt_instituicao         := Query.FieldByName('emp_dt_instituicao').AsDateTime;
    EmpObservacao             := Query.FieldByName('emp_observacao').AsString;
    EmpSerial                 := Query.FieldByName('emp_serial').AsString;
    CidNome                   := Query.FieldByName('cid_nome').AsString;
    EstSigla                  := Query.FieldByName('est_sigla').AsString;
    CidCodigoMunicipio        := Query.FieldByName('cid_codigo_municipio').AsString;

    if (DMBase.fdtrnsBase.Active) then
      DMBase.fdtrnsBase.Commit;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure TGlobal.CarregarPermissoesUsuario(pAcoes: TActionManager);
var
  Query: TFDQuery;
  i, j: Integer;
begin
  // Se Usuario e Empresa forem igual a Zero não carrega Parametros Usuário
  // Usuário Parmasoft
  if (TGlobal.GetInstance.UsuarioGerencial) then
    exit;

  if (TGlobal.GetInstance.Demo) then
    exit;

  Query := TFDQuery.Create(nil);
  try
    // Varre Action do sistema e desabilita todas Ações
    for i := 0 to Pred(PAcoes.ActionCount) do
    begin
      if not((PAcoes.Actions[i].Name = 'act_Sis_Sair') or (PAcoes.Actions[i].Name = 'act_Sis_Logoff')) then
      begin
        TAction(PAcoes.Actions[i]).Visible := false;
        TAction(PAcoes.Actions[i]).Enabled := false;
      end;
    end;
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBase.fdtrnsBase;
    Query.SQL.Add('select                                 ');
    Query.SQL.Add('    tb_usu_permissoes.uper_incluir,    ');
    Query.SQL.Add('    tb_usu_permissoes.uper_excluir,    ');
    Query.SQL.Add('    tb_usu_permissoes.uper_alterar,    ');
    Query.SQL.Add('    tb_usu_permissoes.uper_cancelar,   ');
    Query.SQL.Add('    tb_formulario.form_acao,           ');
    Query.SQL.Add('    tb_formulario.form_descricao,      ');
    Query.SQL.Add('    tb_formulario.form_id              ');
    Query.SQL.Add('from tb_usu_permissoes                 ');
    Query.SQL.Add('   left outer join tb_formulario on (tb_usu_permissoes.uper_formulario = tb_formulario.form_id) ');
    Query.SQL.Add('where                                     ');
    Query.SQL.Add('   (tb_usu_permissoes.uper_usuario = :uper_usuario) and     ');
    Query.SQL.Add('   (tb_usu_permissoes.uper_empresa = :uper_empresa) ');
    Query.ParamByName('uper_usuario').AsInteger := UsuId;
    Query.ParamByName('uper_empresa').AsInteger := EmpId;
    Query.Open;
    Query.First;
    j := 0;
    // Varre Query
    while (not (Query.Eof)) do
    begin
      //  Alimenta Array PermissoesUsuario com dados para controlar acesso
      // aos botões de inclui, excluir e deletar registros
      PermissoesUsuario[j].pNomeAcao    := Query.FieldByName('form_acao').AsString;
      PermissoesUsuario[j].pCaptionAcao := Query.FieldByName('form_descricao').AsString;
      PermissoesUsuario[j].pIncluir     := Query.FieldByName('uper_incluir').AsString;
      PermissoesUsuario[j].pExcluir     := Query.FieldByName('uper_excluir').AsString;
      PermissoesUsuario[j].pAlterar     := Query.FieldByName('uper_alterar').AsString;
      PermissoesUsuario[j].pCancelar    := Query.FieldByName('uper_cancelar').AsString;
      for i := 0 to Pred(PAcoes.ActionCount) do // Varre Action do sistema
      begin
        // Habilita a Action se ela estiver dentro da Query
        if TAction(PAcoes.Actions[i]).Name = PermissoesUsuario[j].pNomeAcao  then
        begin
          TAction(PAcoes.Actions[i]).Visible := True;
          TAction(PAcoes.Actions[i]).Enabled := True;
          break;
        end
      end;
      Inc(j);
      Query.Next;
    end;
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

function TGlobal.DataSQL(data: TDateTime): String;
begin
   Result := QuotedStr(FormatDateTime('MM/DD/YYYY', data));
end;


function TGlobal.DeletarID(PTabela: string; pID: Integer; pMultiEmpresa: Boolean = True): Integer;
var
  Query: TFDQuery;
  proximo_id: Integer;
begin
  proximo_id := 1;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBase.fdtrnsBase;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select first 1 tb_sequencial.seq_sequencial ');
    Query.SQL.Add('from tb_sequencial                  ');
    Query.SQL.Add('where (tb_sequencial.seq_tabela = :seq_tabela)');
    if (pMultiEmpresa) then
      Query.SQL.Add('and  (tb_sequencial.seq_empresa = :seq_empresa) ');

    Query.SQL.Add(' order by tb_sequencial.seq_sequencial desc ');
    if (pMultiEmpresa) then
      Query.ParamByName('seq_empresa').AsInteger := TGlobal.GetInstance.EmpId;

    Query.ParamByName('seq_tabela').AsString := PTabela;
    Query.Open;
    if (Query.RecordCount > 0) and (Query.FieldByName('seq_sequencial').AsInteger = pID) then
    begin
      proximo_id := Query.FieldByName('seq_sequencial').AsInteger - 1;
      // Atualizar a sequencia
      TGlobal.GetInstance.AtualizarSequencia(PTabela, proximo_id, pMultiEmpresa);
    end;
    if (DMBase.fdtrnsBase.Active) then
      DMBase.fdtrnsBase.Commit;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := proximo_id;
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

procedure TGlobal.DuplicarQuery(pQuery: TFDQuery; pCampoID: String; pID: Integer; pTransacao: TFDTransaction);
var
  NovaQuery: TFDQuery;
  i, j: integer;
begin
  NovaQuery := TFDQuery.Create(nil);
  try
    NovaQuery.Connection := DMBase.fdconBase;
    NovaQuery.Transaction := pTransacao;
    NovaQuery.Close;
    NovaQuery.SQL.Clear;
    NovaQuery.SQL.Text := pQuery.SQL.Text;
    NovaQuery.Open;

    NovaQuery.Insert;

    NovaQuery.FieldByName(pCampoID).AsInteger := pID;
    for i := 0 to NovaQuery.Fields.Count - 1 do
    begin
      if not(NovaQuery.Fields[i].FieldName = pCampoID) and not(NovaQuery.Fields[i].ReadOnly) then
        NovaQuery.Fields[i].Value := pQuery.FieldByName(NovaQuery.Fields[i].FieldName).Value;
    end;
    NovaQuery.Post;
  finally
    FreeAndNil(NovaQuery);
  end;
end;

function TGlobal.FormatarCampo(TipoCampo, ValorCampo: string): string;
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
    DMBase.acbrvldrValidar.TipoDocto := docCEP;
  DMBase.acbrvldrValidar.Documento := ValorCampo;
  Result := DMBase.acbrvldrValidar.Formatar;
end;

class function TGlobal.GetInstance: TGlobal;
begin
  if not Assigned(FInstance) then
    Finstance := TGlobal.Create;
  Result := Finstance;
end;

function TGlobal.getIPLocal: string;
var
  IP: TIdIPWatch;
begin
  IP := TIdIPWatch.Create;
  try
    Result := IP.LocalIP;
  finally
    FreeAndNil(IP);
  end;
end;

function TGlobal.getNomePC: string;
var ipbuffer : string;
      nsize : dword;
begin
   nsize := 50;
   SetLength(ipbuffer,nsize);
   if GetComputerName(pchar(ipbuffer),nsize) then
      result := ipbuffer;
end;

function TGlobal.getConexaoInternet: Boolean;
begin
  Result :=  InternetCheckConnection('http://www.google.com/',  1,  0);
end;

function TGlobal.getImpressora: THandle;
var
    Device, Driver, Port: array[0..255] of Char;
    Mode: THandle;
begin
  Printer.GetPrinter(Device, Driver, Port, Mode);
  if not OpenPrinter(@Device, Result, nil) then
    RaiseLastWin32Error;
end;

procedure TGlobal.EnviarComandoImpressora(pComando: string);
var
  vBuffer: ansiString;
  vTexto : TextFile;
  Buffer: array of Char;
  Size: DWORD;
  H: THandle;
begin
  H := GetImpressora;
  try
    GetPrinter(H, 2, nil, 0, @Size);
    SetLength(Buffer, Size);
    try
      GetPrinter(H, 2, @Buffer[0], Size, @Size);

      if (pComando = 'G') then
      begin
        vBuffer := #27+#112;
      end
      else
      if (pComando = 'C') then
      begin
        vBuffer := #27+#109;
      end;

      AssignFile(vTexto, PPrinterInfo2(@Buffer[0])^.pPortName);
      Rewrite(vTexto);
      WriteLn(vTexto, vBuffer);
      WriteLn(vTexto);
      CloseFile(vTexto);

    finally
      Buffer := nil;
    end;
  finally
    ClosePrinter(H);
  end;

  H := GetImpressora;
  try
    GetPrinter(H, 2, nil, 0, @Size);
    SetLength(Buffer, Size);
    try
      GetPrinter(H, 2, @Buffer[0], Size, @Size);

      if (pComando = 'G') then
      begin
        vBuffer := #27+#118;
      end
      else
      if (pComando = 'C') then
      begin
        vBuffer := #27+#109;
      end;

      AssignFile(vTexto, PPrinterInfo2(@Buffer[0])^.pPortName);
      Rewrite(vTexto);
      WriteLn(vTexto, vBuffer);
      WriteLn(vTexto);
      CloseFile(vTexto);

    finally
      Buffer := nil;
    end;
  finally
    ClosePrinter(H);
  end;
end;

function TGlobal.getSerialHD(FDrive: String): String;
Var
  Serial:DWord;
  DirLen,Flags: DWord;
  DLabel : Array[0..11] of Char;
begin
  Try
    GetVolumeInformation(PChar(FDrive+':\'),dLabel,12,@Serial,DirLen,Flags,nil,0);
    Result := IntTohex(Serial,8);
  Except Result :='';
  end;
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
var I: Integer;
begin
  Result:= '';
  for I := 1 to length (H) div 2 do
    Result:= Result+Char(StrToInt('$'+Copy(H,(I-1)*2+1,2)));
end;

function TGlobal.iif(Condicao: Boolean; RetornaTrue,
  RetornaFalse: Variant): Variant;
begin
  if (Condicao) then
    Result := RetornaTrue
  else
    Result := RetornaFalse;
end;

function TGlobal.MostraData: string;
var
  DtHoje: TDatetime;
  DiaSemana: integer;
  StrDiaSemana: string;
begin
  DtHoje := Date;
  DiaSemana := DayOfWeek(DtHoje);
  case DiaSemana of
    1: StrDiaSemana := 'Domingo';
    2: StrDiaSemana := 'Segunda-feira';
    3: StrDiaSemana := 'Terça-feira';
    4: StrDiaSemana := 'Quarta-feira';
    5: StrDiaSemana := 'Quinta-feira';
    6: StrDiaSemana := 'Sexta-feira';
    7: StrDiaSemana := 'Sábado';
  end;
  MostraData := StrDiaSemana + ' ' + DateToStr(DtHoje);
end;

function TGlobal.MostraHora: string;
begin
  MostraHora := TimeToStr(Time);
end;

function TGlobal.proximoID(PTabela: string; pMultiEmpresa: Boolean = True): Integer;
var
  Query: TFDQuery;
  proximo_id: Integer;
begin
  proximo_id := 1;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBase.fdtrnsBase;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select first 1 tb_sequencial.seq_sequencial ');
    Query.SQL.Add('from tb_sequencial                  ');
    Query.SQL.Add('where (tb_sequencial.seq_tabela = :seq_tabela)');

    if (pMultiEmpresa) then
      Query.SQL.Add('and  (tb_sequencial.seq_empresa = :seq_empresa) ');
    Query.SQL.Add(' order by tb_sequencial.seq_sequencial desc ');
    if (pMultiEmpresa) then
      Query.ParamByName('seq_empresa').AsInteger := TGlobal.GetInstance.EmpId;

    Query.ParamByName('seq_tabela').AsString := PTabela;
    Query.Open;
    if (Query.RecordCount > 0) then
      proximo_id := Query.FieldByName('seq_sequencial').AsInteger + 1;
    // Atualizar a sequencia
    TGlobal.GetInstance.AtualizarSequencia(PTabela, proximo_id, pMultiEmpresa);
    if (DMBase.fdtrnsBase.Active) then
      DMBase.fdtrnsBase.Commit;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := proximo_id;
end;

function TGlobal.RetornaMesPorExtenso(Mes: Integer): string;
var
  StrMes: string;
begin
  case Mes of
    1: StrMes := 'JANEIRO';
    2: StrMes := 'FEVEREIRO';
    3: StrMes := 'MARCO';
    4: StrMes := 'ABRIL';
    5: StrMes := 'MAIO';
    6: StrMes := 'JUNHO';
    7: StrMes := 'JULHO';
    8: StrMes := 'AGOSTO';
    9: StrMes := 'SETEMBRO';
    10: StrMes := 'OUTUBRO';
    11: StrMes := 'NOVEMBRO';
    12: StrMes := 'DEZEMBRO';
  end;
  Result := Trim(StrMes);
end;

function TGlobal.RetornaDataExtenso(data : TDate) : string;
var
  formatada: string;
begin
//  formatada := FormatDateTime('dddd, dd "de" mmmm "de" yyyy', data);
  formatada := FormatDateTime('dd "de" mmmm "de" yyyy', data);
  Result := formatada;
{Aqui a data será exibida em um formato semelhante à "sexta-feira, 22 de outubro de 2008", ou seja, o formato de data longa do Windows.

Para tirar o máximo proveito da função FormatDateTime(), é importante conhecer os caracteres de formatação permitidos na função. Veja:

c - Exibe a data usando o formato dado pela variável global ShortDateFormat, seguida pelas horas usando o formato dado pelo variável global LongTimeFormat. As horas não serão exibidas se o valor das horas indicarem meia-noite.

d - Exibe o dia como um número não precedido de zero (1-31).

dd - Exibe o dia como um número precedido de zero (01-31).

ddd - Exibe o dia como uma abreviação (Dom-Sáb) usando as strings fornecidas pela variável global ShortDayNames.

dddd - Exibe o dia com o nome completo (Domingo-Sábado) usando as strings dadas pela variável global LongDayNames.

ddddd - Exibe a data usando o formato dado pela variável global ShortDateFormat.

dddddd - Exibe a data usando o formato dado pela variável global LongDateFormat.

e - (Windows somente) - Exibe o ano na era/período atual como um número não precedido por zero (somente os locales Japanese, Korean e Taiwanese).

ee - (Windows somente) - Exibe o ano na era/período atual como um número precedido por zero (somente os locales Japanese, Korean e Taiwanese).

g - (Windows somente) - Exibe a era/período atual como uma abreviação (somente os locales Japanese e Taiwanese).

gg - (Windows somente) - Exibe a era/período atual com um nome completo (somente os locales Japanese e Taiwanese).

m - Exibe o mês como um número não precedido por zero (1-12). Se o especificador m seguir imediatamente um especificador h ou hh, os minutos, e não é mês, são exibidos.

mm - Exibe o mês como um número precedido por zero (01-12). Se o especificador m seguir imediatamente um especificador h ou hh, os minutos, e não é mês, são exibidos.

mmm - Exibe o mês como uma abreviação (Jan-Dez) usando as string dadas pela variável global ShortMonthNames.

mmmm - Exibe o mês com um nome completo (Janeiro-Dezembro) usando as strings dadas pela variável global LongMonthNames.

yy - Exibe o ano com dois dígitos (00-99).

yyyy - Exibe o ano com quatro dígitos (0000-9999).

h - Exibe a hora não precedida por zero (0-23).

hh - Exibe a hora precedida por zero (00-23).

n - Exibe os minutos não precedidos por zero (0-59).

nn - Exibe os minutos precedidos por zero (00-59).

s - Exibe os segundos não precedidos por zero (0-59).

ss - Exibe os segundos precedidos por zero (00-59).

z - Exibe os milisegundos não precedidos por zero (0-999).

zzz - Exibe os milisegundos precedidos por zero (000-999).

t - Exibe as horas usando o formato dado pela variável global ShortTimeFormat.

tt - Exibe as horas usando o formato dado pela variável global LongTimeFormat.

am/pm - Usa o relógio de 12 horas para os especificadores h ou h precedentes e exibe "am" para as horas antes do meio-dia e "pm" para as horas depois do meio-dia. O especificador am/pm pode ser em letras minúsculas, maiúsculas ou uma combinação destas.

a/p - Usa o relógio de 12 horas para os especificadores h ou h precedentes e exibe "a" para as horas antes do meio-dia e "p" para as horas depois do meio-dia. O especificador a/p pode ser em letras minúsculas, maiúsculas ou uma combinação destas.

ampm - Usa o relógio de 12 horas para os especificadores h ou hh e exibe o conteúdo da variável global TimeAMString para qualquer hora antes do meio-dia e o conteúdo de TimePMString para as horas depois do meio-dia.

/ - Exibe o caractere de separador de datas dado pela variável global DateSeparator.

: - Exibe o caractere de separador de horas dado pela variável global TimeSeparator.

'xx'/"xx" - Caracteres em aspas simples ou duplas não são formatados.}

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

function TGlobal.UltimoSequencial(pTabela: string): Integer;
var
  Query: TFDQuery;
  proximo_id: Integer;
begin
  proximo_id := 1;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBase.fdtrnsBase;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select first 1 tb_sequencial.seq_sequencial ');
    Query.SQL.Add('from tb_sequencial                  ');
    Query.SQL.Add('where (tb_sequencial.seq_tabela = :seq_tabela)');
    Query.SQL.Add('and  (tb_sequencial.seq_empresa = :seq_empresa) ');
    Query.SQL.Add(' order by tb_sequencial.seq_sequencial desc ');
    Query.ParamByName('seq_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('seq_tabela').AsString := PTabela;
    Query.Open;
    if (Query.RecordCount > 0) then
      proximo_id := Query.FieldByName('seq_sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := proximo_id;
end;

function TGlobal.ValidarCampos(var Msg: string; pCampo,
  pValorCampo: string): Boolean;
begin
  if (Trim(pValorCampo) = EmptyStr) then
  begin
    Msg := ' O campo obrigatório ' + pCampo + ' está em branco! - VERIFIQUE';
    Result := False;
    Exit;
  end;
  Result := True;
end;

function TGlobal.ValidarDocumento(var Msg: string; TipoCampo, Complemento,
  Valor: string): boolean;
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

function TGlobal.valorPorExtenso(Vlr: Real): string;
const
  unidade: array[1..19] of string = ('UM', 'DOIS', 'TRÊS', 'QUATRO', 'CINCO',
             'SEIS', 'SETE', 'OITO', 'NOVE', 'DEZ', 'ONZE',
             'DOZE', 'TREZE', 'QUATORZE', 'QUINZE', 'DEZESSEIS',
             'DEZESSETE', 'DEZOITO', 'dezenove');
  centena: array[1..9] of string = ('CENTO', 'DUZENTOS', 'TREZENTOS',
             'QUATROCENTOS', 'QUINHENTOS', 'SEISCENTOS',
             'SETECENTOS', 'OITOCENTOS', 'NOVECENTOS');
  dezena: array[2..9] of string = ('VINTE', 'TRINTA', 'QUARENTA', 'CINQUENTA',
             'SESSENTA', 'SETENTA', 'OITENTA', 'NOVENTA');
  qualificaS: array[0..4] of string = ('', 'MIL', 'MILHÃO', 'BILHÃO', 'TRILHÃO');
  qualificaP: array[0..4] of string = ('', 'MIL', 'MILHÕES', 'BILHÕES', 'TRILHÕES');
var
                        inteiro: Int64;
                          resto: real;
  vlrS, s, saux, vlrP, centavos: string;
     n, unid, dez, cent, tam, i: integer;
                    umReal, tem: boolean;
begin
  if (vlr = 0) then
  begin
    valorPorExtenso := 'zero';
    exit;
  end;

  inteiro := trunc(vlr); // parte inteira do valor
  resto := vlr - inteiro; // parte fracionária do valor
  vlrS := inttostr(inteiro);
  if (length(vlrS) > 15) then
  begin
    valorPorExtenso := 'Erro: valor superior a 999 trilhões.';
    exit;
  end;

  s := '';
  centavos := inttostr(round(resto * 100));

// definindo o extenso da parte inteira do valor
  i := 0;
  umReal := false; tem := false;
  while (vlrS <> '0') do
  begin
    tam := length(vlrS);
  // retira do valor a 1a. parte, 2a. parte, por exemplo, para 123456789:
  // 1a. parte = 789 (centena)
  // 2a. parte = 456 (mil)
  // 3a. parte = 123 (milhões)
    if (tam > 3)then
    begin
      vlrP := copy(vlrS, tam-2, tam);
      vlrS := copy(vlrS, 1, tam-3);
    end
    else
    begin // última parte do valor
      vlrP := vlrS;
      vlrS := '0';
    end;
    if (vlrP <> '000')then
    begin
      saux := '';
      if (vlrP = '100')then
        saux := 'CEM'
      else
      begin
        n := strtoint(vlrP);        // para n = 371, tem-se:
        cent := n div 100;          // cent = 3 (centena trezentos)
        dez := (n mod 100) div 10;  // dez  = 7 (dezena setenta)
        unid := (n mod 100) mod 10; // unid = 1 (unidade um)
        if (cent <> 0)then
          saux := centena[cent];
        if ((dez <> 0) or (unid <> 0))then
        begin
          if ((n mod 100) <= 19)then
          begin
            if (length(saux) <> 0)then
              saux := saux + ' e ' + unidade[n mod 100]
            else saux := unidade[n mod 100];
          end
          else
          begin
            if (length(saux) <> 0)then
              saux := saux + ' e ' + dezena[dez]
            else saux := dezena[dez];
            if (unid <> 0)then
              if (length(saux) <> 0)then
                saux := saux + ' e ' + unidade[unid]
              else saux := unidade[unid];
          end;
        end;
      end;
      if ((vlrP = '1') or (vlrP = '001'))then
      begin
        if (i = 0) then // 1a. parte do valor (um real)
          umReal := true
        else
          saux := saux + ' ' + qualificaS[i];
      end
      else if (i <> 0)then
        saux := saux + ' ' + qualificaP[i];
      if (length(s) <> 0)then
        s := saux + ', ' + s
      else
        s := saux;
    end;
    if (((i = 0) or (i = 1)) and (length(s) <> 0))then
      tem := true; // tem centena ou mil no valor
      i := i + 1; // próximo qualificador: 1- mil, 2- milhão, 3- bilhão, ...
  end;

  if (length(s) <> 0)then
  begin
    if (umReal)then
      s := s + ' REAL'
    else
    if (tem)then
      s := s + ' REAIS'
    else
      s := s + ' DE REAIS';
  end;
  // definindo o extenso dos centavos do valor
  if (centavos <> '0') then // valor com centavos
  begin
    if (length(s) <> 0) then // se não é valor somente com centavos
      s := s + ' e ';
    if (centavos = '1')then
      s := s + 'UM CENTAVO'
    else
    begin
      n := strtoint(centavos);
      if (n <= 19)then
        s := s + unidade[n]
      else
      begin                 // para n = 37, tem-se:
        unid := n mod 10;   // unid = 37 % 10 = 7 (unidade sete)
        dez := n div 10;    // dez  = 37 / 10 = 3 (dezena trinta)
        s := s + dezena[dez];
        if (unid <> 0) then
          s := s + ' e ' + unidade[unid];
      end;
      s := s + ' CENTAVOS';
    end;
  end;
  valorPorExtenso := s;
end;

function TGlobal.VerificaConexaoInternet: Boolean;
begin
  Result := False;
  if InternetCheckConnection('http://www.google.com/', 1, 0) then
    Result := True
  else
    Result := False;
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

function TGlobal.RemoveMascara(texto: string): string;
{Função que serve para nao aceitar caracteres especiais tipo .-(),;/}
const
  Remove = '.-(),;/& ';
var
  x: Integer;
begin
  result := '';
  for x := 1 to Length(texto) do
  if Pos(texto[x], Remove) <> 0 then

  else
    result := result + texto[x];
end;

function TGlobal.RemovePalavra(origem: string; apagar: string): String;
var
  InicioPalavra, TamanhoPalavra : Integer;
begin
  InicioPalavra := pos(apagar,origem);
  TamanhoPalavra := length(apagar);
  if InicioPalavra > 0 then
  Delete(origem,InicioPalavra,TamanhoPalavra);
  Result := origem;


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

procedure TGlobal.VerificarRegistrosDemo(pNomeTabela, pCampo: String);
var
  Query: TFDQuery;
begin
  // VERIFICAR SE ESTA USANDO DEMONSTRAÇÃO, SE ESTIVER LIMITAR 10 REGISTROS NA TABELA
  if not(TGlobal.GetInstance.Demo) then
    Exit;

  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBase.fdtrnsBase;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select count(*) as qtde ');
    Query.SQL.Add(' from  ' + pNomeTabela);
    if (pCampo <> EmptyStr) then
    begin
      Query.SQL.Add(' where ');
      Query.SQL.Add('  (' + pCampo + ' = :empresa) ');
      Query.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
    end;
    Query.Open;
    if (Query.FieldByName('qtde').AsInteger >= 10) then
    begin
      raise Exception.Create('Demonstração só permite inclusão de 10 registros.');
    end;;
  finally
    Query.Close;
    FreeAndNil(Query);
  end;
end;

function TGlobal.BaixarArquivoFTP(pHOST, pUserName, pPassword, pOrigemFTP, pDestino: string;
  pPort: integer): Boolean;
var
  ftp: TIdFTP;
  ms: TMemoryStream;
begin
  ftp := TIdFTP.Create(Application);
  ms := TMemoryStream.Create;
  Result := False;
  try
    ftp.host := pHOST; // Endereço do servidor FTP
    ftp.port := pPort;
    ftp.username := pUserName;
    ftp.password := pPassword;
    ftp.Connect();
    AssErt(ftp.Connected);
    ftp.ChangeDir('/'); // Definir a pasta no servidor
    ftp.Get(pOrigemFtp, pDestino, False); // Receber o arquivo do servidor
    Result := True;
  finally
    ms.Free;
    ftp.Free;
  end;
end;

function TGlobal.Logar(empresa, login, senha: string; var msg: string): Boolean;
var
  logou: Boolean;
  vEmpresa, vUsuario: Integer;
  vDataUltLogin: TUsuarioLogin;
  Query: TFDQuery;
begin
  logou := False;
  vEmpresa := 0;
  vUsuario := 0;

  if ((Login = 'CONFIGURA') and (Senha = 'ADMIN')) then
  begin
    TGlobal.GetInstance.UsuarioGerencial := True;
    logou := True;
    Result := Logou;
    Exit;
  end;

  if (Trim(empresa) = '') then
  begin
    msg := ' EMPRESA NÃO INFORMADA ';
    Result := logou;
    Exit;
  end;

  if (Trim(login) = '') then
  begin
    msg := ' USUÁRIO NÃO INFORMADO ';
    Result := logou;
    Exit;
  end;

  if (Trim(senha) = '') then
  begin
    msg := ' SENHA NÃO INFORMADA ';
    Result := logou;
    Exit;
  end;

  // VERIFICAR SE EXISTE A EMPRESA
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBase.fdtrnsBase;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select tb_empresa.emp_id, tb_empresa.emp_fantasia ');
    Query.SQL.Add('from tb_empresa ');
    Query.SQL.Add('where ');
    Query.SQL.Add('  (tb_empresa.emp_fantasia = :empresa) ');
    Query.ParamByName('empresa').AsString := empresa;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vEmpresa := Query.FieldByName('emp_id').AsInteger;
    end
    else
    begin
      msg := ' EMPRESA NÃO ENCONTRADA ';
      Result := logou;
      Exit;
    end;

    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select tb_usuario.usu_login ');
    Query.SQL.Add('from tb_usuario ');
    Query.SQL.Add('where ');
    Query.SQL.Add('  tb_usuario.usu_login = :usu_login ');
    Query.ParamByName('usu_login').AsString := login;
    Query.Open;
    if (not(Query.RecordCount > 0)) then
    begin
      msg := ' USUÁRIO NÃO ENCONTRADO';
      result := logou;
      Exit;
    end;

  // Verificar a senha do usuário
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select tb_usuario.usu_id ');
    Query.SQL.Add('from tb_usuario ');
    Query.SQL.Add('where ');
    Query.SQL.Add('  (tb_usuario.usu_login = :usu_login) and ');
    Query.SQL.Add('  (tb_usuario.usu_senha = :usu_senha) ');
    Query.ParamByName('usu_login').AsString := login;
    Query.ParamByName('usu_senha').AsString := senha;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vUsuario := Query.FieldByName('usu_id').AsInteger;
    end
    else
    begin
      msg := ' SENHA NÃO CONFERE ';
      result := logou;
      Exit;
    end;

  // Verificar se usuário tem acesso à empresa
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select count(tb_usu_permissoes.uper_empresa) permissao from tb_usu_permissoes ');
    Query.SQL.Add('where ');
    Query.SQL.Add('  (tb_usu_permissoes.uper_empresa = :uper_empresa)  and ');
    Query.SQL.Add('  (tb_usu_permissoes.uper_usuario = :uper_usuario) ');
    Query.ParamByName('uper_empresa').AsInteger := vEmpresa;
    Query.ParamByName('uper_usuario').AsInteger := vUsuario;
    Query.Open;
    if (Query.FieldByName('permissao').AsInteger = 0) then
    begin
      msg := ' USUÁRIO NÃO TEM PERMISSÃO PARA ACESSAR EMPRESA';
      result := logou;
      Exit;
    end;

    TGlobal.GetInstance.UsuarioGerencial := False;
    logou := True;

  finally
    if (DMBase.fdtrnsBase.Active) then
      DMBase.fdtrnsBase.Commit;
    Query.Close;
    FreeAndNil(Query);
  end;

  // CARREGAR PARÂMETROS DO SISTEMA
  TGlobal.GetInstance.CarregarParametrosSistema(vEmpresa, vUsuario);

  // Incluir registro controle de Login
  UsulID := TGlobal.GetInstance.proximoID('TB_USU_LOGIN');
  UClassUsuario.IncluirUsuarioLogin(UsulID);

  Result := logou;
end;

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

function TGlobal.Arredondar(Value: Extended; Decimals: integer): Extended;
var
  Factor, Fraction: Extended;
begin
  Factor := IntPower(10, Decimals);
  { A conversão para string e depois para float evita erros de arredondamentos indesejáveis.}
  Value := StrToFloat(FloatToStr(Value * Factor));
  Result := Int(Value);
  Fraction := Frac(Value);
  if Fraction >= 0.5 then
    Result := Result + 1
  else if Fraction <= -0.5 then
    Result := Result - 1;
  Result := Result / Factor;
end;

function TGlobal.EnviarEmail(Host, Email, Senha, Assunto, Corpo: String; Porta, Timeout: Integer; Anexos, ListaDestinatarios: TStringList): Boolean;
Var
  i: integer;
  SMTP: TIdSMTP;
  Msg: TIdMessage;
  SSL: TIdSSLIOHandlerSocketOpenSSL;
begin
  Result := False;
  DMBase.ACBrMail.Clear;
  DMBase.ACBrMail.Host := Host;
  DMBase.ACBrMail.Port := IntToStr(Porta);
  DMBase.ACBrMail.Username := Email;
  DMBase.ACBrMail.Password := Senha;
  DMBase.ACBrMail.From := 'adriano@parmasoft.com.br';
  DMBase.ACBrMail.SetSSL := True; // SSL - ConexÃ£o Segura
  DMBase.ACBrMail.SetTLS := True; // Auto TLS
  DMBase.ACBrMail.ReadingConfirmation := False; //Pede confirmaÃ§Ã£o de leitura do email
  DMBase.ACBrMail.UseThread := False;           //Aguarda Envio do Email(nÃ£o usa thread)
  DMBase.ACBrMail.Subject := Assunto;
  DMBase.ACBrMail.AltBody.Text := Corpo;
  DMBase.ACBrMail.Body.Text := Corpo;

  for i := 0 to ListaDestinatarios.Count -1 do
  begin
    DMBase.ACBrMail.AddAddress(ListaDestinatarios[i]);
  end;

  // Anexos
  if Assigned(Anexos) then
  begin
    for i := 0 to Anexos.Count - 1 do
    begin
      DMBase.ACBrMail.AddAttachment(Anexos[i]);
    end;
  end;
  DMBase.ACBrMail.Send(false);

end;

function TGlobal.EnviarEmail2(Host, Email, Senha, Assunto, Corpo: String; Porta, Timeout: Integer; Anexos, ListaDestinatarios: TStringList): Boolean;
Var
  i: integer;
  SMTP: TIdSMTP;
  Msg: TIdMessage;
  SSL: TIdSSLIOHandlerSocketOpenSSL;
begin
  Result := False;
  SMTP:= TIdSMTP.Create(nil);
  SSL := TIdSSLIOHandlerSocketOpenSSL.Create(nil);
  Msg := TIdMessage.Create(nil);
  try
    // Configurando componentes de envio
    SMTP.Host      := Host;
    SMTP.IOHandler := SSL;
    SMTP.Username  := Email;
    SMTP.Password  := Senha;
    SMTP.Port      := Porta;
    SMTP.UseTLS    := utUseImplicitTLS;
    SMTP.AuthType  := satDefault;
    SMTP.ConnectTimeout := Timeout;
//    SMTP.ReadTimeout   := 10000;
    SSL.SSLOptions.Method := sslvSSLv23;
    SSL.SSLOptions.Mode   := sslmUnassigned;
    Msg.From.Name := TGlobal.GetInstance.EmpFantasia;
    Msg.From.Address := Email;
    // Assunto da Msg
    Msg.Subject := Assunto;
    // Destinatários
    Msg.Recipients.Clear;
    for i := 0 to ListaDestinatarios.Count - 1 do
    begin
      Msg.Recipients.Add;
      Msg.Recipients.Items[Msg.Recipients.Count - 1].Address := ListaDestinatarios[i];
    end;
    // Anexos
    for i := 0 to Anexos.Count - 1 do
    begin
      TIdAttachmentFile.Create(msg.MessageParts,Anexos[i]);
    end;
    // Counteúdo
    Msg.Body.Text := Corpo;
   // Conectando e enviando
    SMTP.Connect;
    SMTP.Authenticate;
    if SMTP.Connected then
    begin
      SMTP.Send(Msg);
      SMTP.Disconnect;
      Result := True;
    end;
  finally
    // Destruindo Variaveis
    FreeAndNil(SMTP);
    FreeAndNil(SSL);
    FreeAndNil(Msg);
  end;
end;

function TGlobal.IsNumerico(S : String) : Boolean;
var
  i: integer;
begin
  Result := TryStrToInt(S, i);
end;

function TGlobal.FormataTelefone(sTelefone: String): String;
//Formata o numero do telefone passado como parametro de acordo
//com o tamanho da string
// Nilcemar Ferreira - Out/2011
var
  vTelefone: string;
  vTamanho: Integer;
begin
  vTelefone  := Trim(sTelefone);
  vTamanho   := Length(vTelefone);

  case vTamanho of
    8: //Ex: 37212121
      begin
        Result:= Copy(vTelefone,1,4)+'-'+Copy(vTelefone,5,4);
      end;
    10: //Ex: 3237212121 = (32)3721-2121
      begin
        Result:= '('+Copy(vTelefone,1,2)+')'+Copy(vTelefone,3,4)+'-'+Copy(vTelefone,7,4);
      end;
    11: //Ex: 13237212121 = +1(32)3721-2121
      begin
        Result:= '+'+Copy(vTelefone,1,1)+'('+Copy(vTelefone,2,2)+')'+Copy(vTelefone,4,4)+'-'+Copy(vTelefone,8,4);
      end;
    12: //Ex: 553237212121 = +55(32)3721-2121
      begin
        Result:= '+'+Copy(vTelefone,1,2)+'('+Copy(vTelefone,3,2)+')'+Copy(vTelefone,5,4)+'-'+Copy(vTelefone,9,4);
      end;
    else
      Result:= vTelefone;
  end;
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

//função que irá formatar com zeros a esquerda.
function TGlobal.ZerosEsquerda(Texto:String ; Quant:Integer): String;
var
  I, Tamanho : Integer;
  Auxiliar: string;
begin
  Auxiliar := '';
  Tamanho := Length(Texto);
  for I := Tamanho to (Quant - 1) do
    Auxiliar := Auxiliar +'0';
  Result := Auxiliar + Texto;
end;

//função que irá formatar com zeros a direita.
function TGlobal.ZerosDireita(Texto:String ; Quant:Integer): String;
var
  I, Tamanho : Integer; Auxiliar: string;
begin
  Auxiliar := '';
  Tamanho := Length(Texto);
  for I := Tamanho to (Quant - 1) do
    Auxiliar := Auxiliar +'0';
  Result := Texto + Auxiliar;
end;

//função que acrescenta espaço a direita da string
function TGlobal.PreencherEspacoDireita(S: string; Ch: Char; Len: Integer): string;
var   RestLen: Integer;
begin   Result  := S;
  RestLen := Len - Length(s);
  if RestLen < 1 then Exit;
  Result := S + StringOfChar(Ch, RestLen);
end;

//função que acrescenta espaço a esquerda da string
function TGlobal.PreencherEspacoEsquerda(S: string; Ch: Char; Len: Integer): string;
var   RestLen: Integer;
begin   Result  := S;
  RestLen := Len - Length(s);
  if RestLen < 1 then Exit;
  Result := StringOfChar(Ch, RestLen) + S;
end;

function getDate(): TDate;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  DMBase.fdwcrsrBase.ScreenCursor := gcrNone;
  try

    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBase.fdtrnsBase;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select current_date from rdb$database ');
    Query.Open;
    Result := Query.FieldByName('current_date').AsDateTime;
    Query.Close;
  finally
    DMBase.fdwcrsrBase.ScreenCursor := gcrSQLWait;
    FreeAndNil(Query);
  end;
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

function TGlobal.RetornaNumerosString(fField : String): String;
var
  I : Byte;
begin
   Result := '';
   for I := 1 To Length(fField) do
       if fField [I] In ['0'..'9'] Then
            Result := Result + fField [I];
end;

//function PreencherEspacoVazio(Descricao: String; NumEsp: Integer): String;
//var
//  I : Integer;
//  Esp: String;
//begin
//  Esp := StringOfChar(' ', NumEsp);
//  Result := '';
//  for I := 1 to Length(Descricao) do
//    Result := Result + Descricao[I] + Esp;
//end;

procedure ArredondarComponente(Componente: TWinControl; const Radius: SmallInt);
var
  R : TRect;
  Rgn : HRGN;
begin
  with Componente do
  begin
    R := ClientRect;
    rgn := CreateRoundRectRgn(R.Left, R.Top, R.Right, R.Bottom, 20, 20);
    Perform(EM_GETRECT, 0, lParam(@r));
    InflateRect(r, - 5, - 5);
    Perform(EM_SETRECTNP, 0, lParam(@r));
    SetWindowRgn(Handle, rgn, True);
    Invalidate;
  end;
end;

procedure TGlobal.PosPrinterGravarImpPadrao(pModelo: Integer; pImpressora: string);
Var
  ArqINI : String ;
  vINI : TIniFile ;
begin
  ArqINI := ExtractFilePath(Application.ExeName) + 'PosPrinter.ini';
  vINI := TIniFile.Create(ArqINI);
  try
     vINI.WriteInteger('PosPrinter', 'Modelo', pModelo);
     vINI.WriteString('PosPrinter', 'Impressora', pImpressora);
  finally
     vINI.Free ;
  end ;
end;

function TGlobal.PosPrinterCentralizar(pTexto: string; pTamanho: Integer): string;
var
  i: Integer;
  vCentralizado: String;
begin
  if (pTamanho > Length(pTexto)) then
    begin
      i := trunc((pTamanho - Length(pTexto)) / 2);
      vCentralizado := stringOfchar(' ', i) + pTexto;
    end
  else
    vCentralizado := pTexto;
  Result := vCentralizado;
end;

end.
