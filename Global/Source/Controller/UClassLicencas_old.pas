unit UClassLicencas;
//
interface
//
uses FireDAC.Comp.Client, UDMLicencas, System.SysUtils, Dialogs, DateUtils, Forms, Vcl.Controls, DB;

Type
  TLicenca = Class
    CliStatus: String;
    CliNome: String;
    CliCnpjCpf: string;
    CliDtLancamento: TDateTime;
    CliValidade: TDate;
    CliUltimoAcesso: TDateTime;
    CliEndereco: string;
    CliNumero: string;
    CliIe: string;
    CliBairro: string;
    CliCidade: string;
    CliUf: string;
    CliCep: string;
    CliTelefone: string;
    CliCelular: string;
    CliEmail: string;
    CliCrt: Integer;
    CliTipo: string;
    CliContato: string;
    CliSistema: string;
    CliVersao: string;
    CliFantasia: string;
    CliRevenda: integer;
  End;

  TMsgSistema = Class
    MsgId: Integer;
    MsgStatus: string;
    MsgTipo: string;
    MsgDtInicial : TDate;
    MsgDtFinal: TDate;
    MsgDescricao: string;
  End;

  TRevenda = class
  Protected
    PRevId: Integer;
    PRevNome: string;

  Published
    property RevId               : Integer  read PRevId                 write PRevId;
    property RevNome             : string   read PRevNome               write PRevNome;
  end;

  //
  function ConectarBDSeriais(): Boolean;
  procedure IncluirLicenca(pLicenca: TLicenca);
  procedure AlterarLicenca(pLicenca: TLicenca);
  function RetornarLicenca(pCNPJ: String): TLicenca;
  function ValidarLicencaWEB(var mensagem: string; pCNPJ: string): Boolean;
  function ValidarSerial(var mensagem: string; pSerial: string): Boolean;
  function ValidarLicenca(var vMensagem: String): Boolean;

  procedure AbrirListaLicencas();
  procedure VerificarSelecao();
  procedure ExcluirLicencasSelecionadas();
  procedure AlterarSelecaoLicencas(pValor: string);
  procedure DesmarcarTodasLicencas();
  procedure AlterarStatusLicencas(pStatus: string; pData: TDate = 0);

  //MSG_SISTEMA
  procedure AbrirListaMsgSistema();
  procedure VerificarSelecaoMsgSistema();
  procedure ExcluirMsgSistemaSelecionadas();
  procedure AlterarSelecaoMsgSistema(pValor: string);
  procedure DesmarcarTodasMsgSistema();
  procedure MostrarMsgSistemaUsuario(pTipoSistema: string);

  //REVENDAS
  procedure AbrirListaRevenda();
  procedure VerificarSelecaoRevenda();
  procedure ExcluirRevendasSelecionadas();
  procedure AlterarSelecaoRevenda(pValor: string);
  procedure DesmarcarTodasRevendas();

  function RetornarDadosRevenda(pRevenda: Integer): TRevenda;
  function RetornaQueryPesquisaRevenda: TFDQuery;

implementation
//
uses UClassGlobal, UClassEmpresa , UManUsuarioMsgSistema;

function ConectarBDSeriais(): Boolean;
begin
  try
    DMLicencas.fdconBaseLicencas.Connected := False;
    DMLicencas.fdconBaseLicencas.Params.Values['Server']    := 'mysql.parmatech.com.br';
    DMLicencas.fdconBaseLicencas.Params.Values['User_Name'] := 'parmatech';
    DMLicencas.fdconBaseLicencas.Params.Values['Password']  := 'parmaseriais';
    DMLicencas.fdlinkLicencas.VendorLib  := ExtractFilePath(Application.ExeName) + 'libmysql.dll';
    DMLicencas.fdconBaseLicencas.Connected := True;
    Result := True;
  except
    on E:Exception do
    begin
      MessageDlg('Erro ao conectar ao Servidor de Licenças.' + e.message, mtInformation, [mbOk], 0);
      Result := False;
    end;
  end;
end;

procedure AlterarLicenca(pLicenca: TLicenca);
var
  Query: TFDQuery;
begin
  if not(ConectarBDSeriais) then
    exit;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMLicencas.fdconBaseLicencas;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update clientes                                          ');
    Query.SQL.Add(' set                                                      ');
    Query.SQL.Add(' 		clientes.CLI_DT_LANCAMENTO = :CLI_DT_LANCAMENTO,     ');
    Query.SQL.Add(' 		clientes.CLI_ULTIMO_ACESSO = :CLI_ULTIMO_ACESSO,     ');
    Query.SQL.Add(' 		clientes.CLI_ENDERECO      = :CLI_ENDERECO,          ');
    Query.SQL.Add('     clientes.CLI_NUMERO        = :CLI_NUMERO,            ');
    Query.SQL.Add(' 		clientes.CLI_IE            = :CLI_IE,                ');
    Query.SQL.Add(' 		clientes.CLI_BAIRRO        = :CLI_BAIRRO,            ');
    Query.SQL.Add('     clientes.CLI_CIDADE        = :CLI_CIDADE,            ');
    Query.SQL.Add(' 		clientes.CLI_UF            = :CLI_UF,                ');
    Query.SQL.Add(' 		clientes.CLI_CEP           = :CLI_CEP,               ');
    Query.SQL.Add(' 		clientes.CLI_TELEFONE      = :CLI_TELEFONE,          ');
    Query.SQL.Add(' 		clientes.CLI_CELULAR       = :CLI_CELULAR,           ');
    Query.SQL.Add(' 		clientes.CLI_EMAIL         = :CLI_EMAIL,             ');
    Query.SQL.Add(' 		clientes.CLI_CRT           = :CLI_CRT,               ');
    Query.SQL.Add(' 		clientes.CLI_TIPO          = :CLI_TIPO,              ');
    Query.SQL.Add(' 		clientes.CLI_CONTATO       = :CLI_CONTATO,           ');
    Query.SQL.Add(' 		clientes.CLI_SISTEMA       = :CLI_SISTEMA,           ');
    Query.SQL.Add(' 		clientes.CLI_VERSAO        = :CLI_VERSAO,            ');
    Query.SQL.Add(' 		clientes.CLI_NOME          = :CLI_NOME,              ');
    Query.SQL.Add(' 		clientes.CLI_TIPO_CLIENTE  = :CLI_TIPO_CLIENTE,      ');
    Query.SQL.Add(' 		clientes.CLI_FANTASIA      = :CLI_FANTASIA           ');
    Query.SQL.Add(' where                                                    ');
    Query.SQL.Add('     (CLI_CNPJ_CPF = :CLI_CNPJ_CPF)                       ');
    Query.SQL.Add('     and (CLI_TIPO_CLIENTE = ''B'')                       ');

    Query.ParamByName('CLI_DT_LANCAMENTO').AsDateTime := pLicenca.CliDtLancamento;
    Query.ParamByName('CLI_ULTIMO_ACESSO').AsDateTime := pLicenca.CliUltimoAcesso;
    Query.ParamByName('CLI_ENDERECO').AsString      := pLicenca.CliEndereco;
    Query.ParamByName('CLI_NUMERO').AsString        := pLicenca.CliNumero;
    Query.ParamByName('CLI_IE').AsString            := pLicenca.CliIe;
    Query.ParamByName('CLI_BAIRRO').AsString        := pLicenca.CliBairro;
    Query.ParamByName('CLI_CIDADE').AsString        := pLicenca.CliCidade;
    Query.ParamByName('CLI_UF').AsString            := pLicenca.CliUF;
    Query.ParamByName('CLI_CEP').AsString           := pLicenca.CliCEP;
    Query.ParamByName('CLI_TELEFONE').AsString      := pLicenca.CliTelefone;
    Query.ParamByName('CLI_CELULAR').AsString       := pLicenca.CliCelular;
    Query.ParamByName('CLI_EMAIL').AsString         := pLicenca.CliEmail;
    Query.ParamByName('CLI_CRT').AsInteger          := pLicenca.CliCRT;
    Query.ParamByName('CLI_TIPO').AsString          := pLicenca.CliTipo;
    Query.ParamByName('CLI_CONTATO').AsString       := pLicenca.CliContato;
    Query.ParamByName('CLI_SISTEMA').AsString       := pLicenca.CliSistema;
    Query.ParamByName('CLI_VERSAO').AsString        := pLicenca.CliVersao;
    Query.ParamByName('CLI_NOME').AsString          := pLicenca.CliNome;
    Query.ParamByName('CLI_FANTASIA').AsString      := pLicenca.CliFantasia;
    Query.ParamByName('CLI_TIPO_CLIENTE').AsString  := 'B';

    Query.ParamByName('CLI_CNPJ_CPF').AsString      := pLicenca.CliCnpjCpf;
    Query.ExecSQL;
    if DMLicencas.fdtrnsBase.Active then
      DMLicencas.fdtrnsBase.Commit;
  finally
    FreeAndNil(Query);
    DMLicencas.fdconBaseLicencas.Connected := False;
  end;
end;

procedure IncluirLicenca(pLicenca: TLicenca);
var
  Query: TFDQuery;
begin
  if not(ConectarBDSeriais) then
    exit;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMLicencas.fdconBaseLicencas;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' insert into clientes (clientes.CLI_CNPJ_CPF,             ');
    Query.SQL.Add(' 											clientes.CLI_STATUS,               ');
    Query.SQL.Add(' 											clientes.CLI_DT_LANCAMENTO,        ');
    Query.SQL.Add(' 											clientes.CLI_VALIDADE,             ');
    Query.SQL.Add(' 											clientes.CLI_ULTIMO_ACESSO,        ');
    Query.SQL.Add(' 											clientes.CLI_ENDERECO,             ');
    Query.SQL.Add(' 											clientes.CLI_NUMERO,               ');
    Query.SQL.Add(' 											clientes.CLI_IE,                   ');
    Query.SQL.Add(' 											clientes.CLI_BAIRRO,               ');
    Query.SQL.Add(' 											clientes.CLI_CIDADE,               ');
    Query.SQL.Add(' 											clientes.CLI_UF,                   ');
    Query.SQL.Add(' 											clientes.CLI_CEP,                  ');
    Query.SQL.Add(' 											clientes.CLI_TELEFONE,             ');
    Query.SQL.Add(' 											clientes.CLI_CELULAR,              ');
    Query.SQL.Add(' 											clientes.CLI_EMAIL,                ');
    Query.SQL.Add(' 											clientes.CLI_CRT,                  ');
    Query.SQL.Add(' 											clientes.CLI_TIPO,                 ');
    Query.SQL.Add(' 											clientes.CLI_CONTATO,              ');
    Query.SQL.Add(' 											clientes.CLI_SISTEMA,              ');
    Query.SQL.Add(' 											clientes.CLI_VERSAO,               ');
    Query.SQL.Add(' 											clientes.CLI_NOME,                 ');
    Query.SQL.Add(' 											clientes.CLI_TIPO_CLIENTE,         ');
    Query.SQL.Add(' 											clientes.CLI_FANTASIA)             ');
    Query.SQL.Add('               values (:CLI_CNPJ_CPF,                     ');
    Query.SQL.Add('                       :CLI_STATUS,                       ');
    Query.SQL.Add('                       :CLI_DT_LANCAMENTO,                ');
    Query.SQL.Add('                       :CLI_VALIDADE,                     ');
    Query.SQL.Add('                       :CLI_ULTIMO_ACESSO,                ');
    Query.SQL.Add('                       :CLI_ENDERECO,                     ');
    Query.SQL.Add('                       :CLI_NUMERO,                       ');
    Query.SQL.Add('                       :CLI_IE,                           ');
    Query.SQL.Add('                       :CLI_BAIRRO,                       ');
    Query.SQL.Add('                       :CLI_CIDADE,                       ');
    Query.SQL.Add('                       :CLI_UF,                           ');
    Query.SQL.Add('                       :CLI_CEP,                          ');
    Query.SQL.Add('                       :CLI_TELEFONE,                     ');
    Query.SQL.Add('                       :CLI_CELULAR,                      ');
    Query.SQL.Add('                       :CLI_EMAIL,                        ');
    Query.SQL.Add('                       :CLI_CRT,                          ');
    Query.SQL.Add('                       :CLI_TIPO,                         ');
    Query.SQL.Add('                       :CLI_CONTATO,                      ');
    Query.SQL.Add('                       :CLI_SISTEMA,                      ');
    Query.SQL.Add('                       :CLI_VERSAO,                       ');
    Query.SQL.Add('                       :CLI_NOME,                         ');
    Query.SQL.Add(' 											:CLI_TIPO_CLIENTE,                 ');
    Query.SQL.Add('                       :CLI_FANTASIA)                     ');

    Query.ParamByName('CLI_CNPJ_CPF').AsString      := pLicenca.CliCnpjCpf;
    Query.ParamByName('CLI_STATUS').AsString        := pLicenca.CliStatus;
    Query.ParamByName('CLI_DT_LANCAMENTO').AsDateTime := pLicenca.CliDtLancamento;
    Query.ParamByName('CLI_VALIDADE').AsDate        := pLicenca.CliValidade;
    Query.ParamByName('CLI_ULTIMO_ACESSO').AsDateTime   := pLicenca.CliUltimoAcesso;
    Query.ParamByName('CLI_ENDERECO').AsString      := pLicenca.CliEndereco;
    Query.ParamByName('CLI_NUMERO').AsString        := pLicenca.CliNumero;
    Query.ParamByName('CLI_IE').AsString            := pLicenca.CliIe;
    Query.ParamByName('CLI_BAIRRO').AsString        := pLicenca.CliBairro;
    Query.ParamByName('CLI_CIDADE').AsString        := pLicenca.CliCidade;
    Query.ParamByName('CLI_UF').AsString            := pLicenca.CliUF;
    Query.ParamByName('CLI_CEP').AsString           := pLicenca.CliCEP;
    Query.ParamByName('CLI_TELEFONE').AsString      := pLicenca.CliTelefone;
    Query.ParamByName('CLI_CELULAR').AsString       := pLicenca.CliCelular;
    Query.ParamByName('CLI_EMAIL').AsString         := pLicenca.CliEmail;
    Query.ParamByName('CLI_CRT').AsInteger          := pLicenca.CliCRT;
    Query.ParamByName('CLI_TIPO').AsString          := pLicenca.CliTipo;
    Query.ParamByName('CLI_CONTATO').AsString       := pLicenca.CliContato;
    Query.ParamByName('CLI_SISTEMA').AsString       := pLicenca.CliSistema;
    Query.ParamByName('CLI_VERSAO').AsString        := pLicenca.CliVersao;
    Query.ParamByName('CLI_NOME').AsString          := pLicenca.CliNome;
    Query.ParamByName('CLI_FANTASIA').AsString      := pLicenca.CliFantasia;
    Query.ParamByName('CLI_TIPO_CLIENTE').AsString  := 'B';
    Query.ExecSQL;
    if DMLicencas.fdtrnsBase.Active then
      DMLicencas.fdtrnsBase.Commit;
  finally
    FreeAndNil(Query);
    DMLicencas.fdconBaseLicencas.Connected := False;
  end;
end;

function RetornarLicenca(pCNPJ: String): TLicenca;
var
  Query: TFDQuery;
  vLicenca: TLicenca;
begin
  if not(ConectarBDSeriais) then
    exit;
  vLicenca := TLicenca.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMLicencas.fdconBaseLicencas;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select CLI_STATUS, CLI_NOME, CLI_CNPJ_CPF, CLI_DT_LANCAMENTO, CLI_VALIDADE, CLI_ULTIMO_ACESSO, CLI_REVENDA ');
    Query.SQL.Add(' FROM clientes                                                                                              ');
    Query.SQL.Add(' where                                                                                                      ');
    Query.SQL.Add('     (clientes.CLI_CNPJ_CPF = :CLI_CNPJ_CPF)                                                                ');
    Query.SQL.Add('     and (clientes.CLI_TIPO_CLIENTE = ''B'')                                                                ');
    Query.ParamByName('CLI_CNPJ_CPF').AsString        := pCNPJ;
    Query.Open();
    vLicenca.CliStatus       := Query.FieldByName('CLI_STATUS').AsString;
    vLicenca.CliNome         := Query.FieldByName('CLI_NOME').AsString;
    vLicenca.CliCnpjCpf      := Query.FieldByName('CLI_CNPJ_CPF').AsString;
    vLicenca.CliDtLancamento := Query.FieldByName('CLI_DT_LANCAMENTO').AsDateTime;
    vLicenca.CliValidade     := Query.FieldByName('CLI_VALIDADE').AsDateTime;
    vLicenca.CliUltimoAcesso := Query.FieldByName('CLI_ULTIMO_ACESSO').AsDateTime;
    TGlobal.GetInstance.EmpRevendaLicenca  := Query.FieldByName('CLI_REVENDA').AsInteger;
    Result := vLicenca;
  finally
    FreeAndNil(Query);
    DMLicencas.fdconBaseLicencas.Connected := False;
  end;
end;

function ValidarLicencaWEB(var mensagem: string; pCNPJ: string): Boolean;
var
  vLicenca: TLicenca;
  vQtdeDias: Integer;
begin
  Result := True;
  vLicenca := UClassLicencas.RetornarLicenca(pCNPJ);
  try
    // se não existe incluir licenca
    if (trim(vLicenca.CliCnpjCpf) = EmptyStr) then
    begin
      vLicenca.CliStatus       := 'V';
      vLicenca.CliDtLancamento := getNow;
      vLicenca.CliValidade     := getDate + 30;
      vLicenca.CliUltimoAcesso := getnow;
      vLicenca.CliNome         := TGlobal.GetInstance.EmpRazao_social;
      vLicenca.CliFantasia     := TGlobal.GetInstance.EmpFantasia;
      vLicenca.CliCnpjCpf      := TGlobal.GetInstance.EmpCnpj;
      vLicenca.CliEndereco     := TGlobal.GetInstance.EmpEndereco;
      vLicenca.CliNumero       := TGlobal.GetInstance.EmpNumero;
      vLicenca.CliIe           := TGlobal.GetInstance.EmpIe;
      vLicenca.CliBairro       := TGlobal.GetInstance.EmpBairro;
      vLicenca.CliCidade       := TGlobal.GetInstance.CidNome;
      vLicenca.CliUf           := TGlobal.GetInstance.EstSigla;
      vLicenca.CliCep          := TGlobal.GetInstance.EmpCep;
      vLicenca.CliTelefone     := TGlobal.GetInstance.EmpTelefone;
      vLicenca.CliCelular      := TGlobal.GetInstance.EmpCelular;
      vLicenca.CliEmail        := TGlobal.GetInstance.EmpEmail;
      vLicenca.CliContato      := TGlobal.GetInstance.EmpContato;
      vLicenca.CliCrt          := TGlobal.GetInstance.EmpCrt;
      vLicenca.CliTipo         := TGlobal.GetInstance.EmpTipoEmpresa;
      vLicenca.CliSistema      := ExtractFileName(Application.ExeName);
      vLicenca.CliVersao       := TGlobal.GetInstance.VersaoExe;

      UclassLicencas.IncluirLicenca(vLicenca);
      Result := True;
      Exit;
    end
    else
    begin
      // Ativo
      if (vLicenca.CliStatus = 'A') then
      begin
        // Gravar Serial
        UClassEmpresa.GravarSerial(TGlobal.GetInstance.EmpId, TGlobal.GetInstance.Criptografa(TGlobal.GetInstance.EmpCnpj, 7));
        TGlobal.GetInstance.StatusLicenca   := 'A';

        vLicenca.CliUltimoAcesso := getNow;
        vLicenca.CliNome         := TGlobal.GetInstance.EmpRazao_social;
        vLicenca.CliFantasia     := TGlobal.GetInstance.EmpFantasia;
        vLicenca.CliCnpjCpf      := TGlobal.GetInstance.EmpCnpj;
        vLicenca.CliEndereco     := TGlobal.GetInstance.EmpEndereco;
        vLicenca.CliNumero       := TGlobal.GetInstance.EmpNumero;
        vLicenca.CliIe           := TGlobal.GetInstance.EmpIe;
        vLicenca.CliBairro       := TGlobal.GetInstance.EmpBairro;
        vLicenca.CliCidade       := TGlobal.GetInstance.CidNome;
        vLicenca.CliUf           := TGlobal.GetInstance.EstSigla;
        vLicenca.CliCep          := TGlobal.GetInstance.EmpCep;
        vLicenca.CliTelefone     := TGlobal.GetInstance.EmpTelefone;
        vLicenca.CliCelular      := TGlobal.GetInstance.EmpCelular;
        vLicenca.CliEmail        := TGlobal.GetInstance.EmpEmail;
        vLicenca.CliContato      := TGlobal.GetInstance.EmpContato;
        vLicenca.CliCrt          := TGlobal.GetInstance.EmpCrt;
        vLicenca.CliTipo         := TGlobal.GetInstance.EmpTipoEmpresa;
        vLicenca.CliSistema      := ExtractFileName(Application.ExeName);
        vLicenca.CliVersao       := TGlobal.GetInstance.VersaoExe;

        UclassLicencas.AlterarLicenca(vLicenca);

        Result := True;
        Exit;
      end // Bloqueado
      else
      if (vLicenca.CliStatus = 'B') then
      begin
        // Bloquear Sistema
        UClassEmpresa.GravarSerial(TGlobal.GetInstance.EmpId, TGlobal.GetInstance.Criptografa('BLOQUEADO', 7));
        TGlobal.GetInstance.StatusLicenca := 'B';
        mensagem := 'Não é possível acessar o sistema, contacte o administrador do sistema.';
        Result := False;
        Exit;
      end
      else
      if (vLicenca.CliStatus = 'I') then
      begin
        // Bloquear Sistema
        UClassEmpresa.GravarSerial(TGlobal.GetInstance.EmpId, TGlobal.GetInstance.Criptografa('INATIVO', 7));
        TGlobal.GetInstance.StatusLicenca := 'B';
        mensagem := 'Não é possível acessar o sistema, contacte o administrador do sistema.';
        Result := False;
        Exit;
      end
      else  // /vencido
      if (vLicenca.CliStatus = 'V') then
      begin
        UClassEmpresa.GravarSerial(TGlobal.GetInstance.EmpId, TGlobal.GetInstance.Criptografa('VALIDADE' + FormatDateTime('dd/mm/yyyy', vLicenca.CliValidade), 7));
        TGlobal.GetInstance.StatusLicenca   := 'V';
        TGlobal.GetInstance.ValidadeLicenca := vLicenca.CliValidade;
        if (vLicenca.CliValidade < getDate) then
        begin
          mensagem := 'A licença expirou dia ' + FormatDateTime('dd/mm/yyyy', vLicenca.CliValidade) + ', contacte um fornecedor do sistema.';
          Result := False;
          Exit;
        end
        else
        if ((vLicenca.CliValidade - getDate) < 10) then
        begin
          vQtdeDias := DaysBetween(getDate, vLicenca.CliValidade);
          mensagem := 'Faltam ' + IntToStr(vQtdeDias) + ' dias para o sistema expirar, contacte o administrador do sistema.';
        end;
      end;
    end;
    Result := True;
  finally
    FreeAndNil(vLicenca);
  end;
end;

function ValidarSerial(var mensagem: string; pSerial: string): Boolean;
var
  vDataValidade: TDate;
begin
  if (pSerial = 'BLOQUEADO') then
  begin
    TGlobal.GetInstance.StatusLicenca   := 'B';
    mensagem := 'Não é possível acessar o sistema, contacte o fornecedor do sistema.';
    Result := False;
    exit;
  end
  else
  if (pSerial = 'INATIVO') then
  begin
    TGlobal.GetInstance.StatusLicenca   := 'I';
    mensagem := 'Não é possível acessar o sistema, contacte o fornecedor do sistema.';
    Result := False;
    exit;
  end
  else
  if (Copy(pSerial, 0, 8) = 'VALIDADE') then
  begin
    vDataValidade := StrToDate(Copy(pSerial, 9, Length(pSerial)));
    TGlobal.GetInstance.StatusLicenca   := 'V';
    TGlobal.GetInstance.ValidadeLicenca := vDataValidade;
    if (vDataValidade < getDate) then
    begin
      mensagem := 'A licença expirou dia ' + FormatDateTime('dd/mm/yyyy', vDataValidade) + ', contacte um fornecedor do sistema.';
      Result := False;
      exit;
    end;
  end
  else
  if (pSerial <> TGlobal.GetInstance.EmpCnpj) then
  begin
    mensagem := 'Serial inválido, contacte um fornecedor do sistema.';
    Result := False;
    exit;
  end
  else
    TGlobal.GetInstance.StatusLicenca   := 'A';

  Result := True;
end;

function ValidarLicenca(var vMensagem: String): Boolean;
var
  vHint: THintWindow;
  vSerial: string;
begin
  vHint := Tglobal.GetInstance.MensagemAviso('Validando Licença', 0);
  try
    if (TGlobal.GetInstance.getConexaoInternet) then
    begin
      Result := UClassLicencas.ValidarLicencaWEB(vMensagem, TGlobal.GetInstance.EmpCnpj);
      Application.ProcessMessages;
    end
    else
    begin
      vSerial := TGlobal.GetInstance.DesCriptografa(Trim(TGlobal.GetInstance.EmpSerial), 7);
      Result := UClassLicencas.ValidarSerial(vMensagem, vSerial);
    end;
  finally
    FreeAndNil(vHint);
  end;

  //Mostra Avisos da Parmasoft
  UClassLicencas.MostrarMsgSistemaUsuario(ExtractFileName(Application.ExeName));
end;

procedure AbrirListaLicencas();
begin
  DMLicencas.fdqryLISTA_CLIENTES.Open();
  DMLicencas.fdqryLISTA_REVENDA.Open();
end;

procedure VerificarSelecao();
var
  registro: string;
  vPessoa: Integer;
  vFiltro: String;
begin
  vFiltro := DMLicencas.fdqryLISTA_CLIENTES.Filter;
  registro :=  DMLicencas.fdqryLISTA_CLIENTESCLI_CNPJ_CPF.AsString;
  try
    DMLicencas.fdqryLISTA_CLIENTES.DisableControls;
    DMLicencas.fdqryLISTA_CLIENTES.Filter := 'cli_selecionado = ''S''';
    DMLicencas.fdqryLISTA_CLIENTES.Filtered := True;
    if not(DMLicencas.fdqryLISTA_CLIENTES.RecordCount > 0) then
      raise Exception.Create('Nenhuma Licença foi selecionada.');

  finally
    DMLicencas.fdqryLISTA_CLIENTES.Filtered := False;
    DMLicencas.fdqryLISTA_CLIENTES.Filter := vFiltro;
    DMLicencas.fdqryLISTA_CLIENTES.Filtered := True;
    DMLicencas.fdqryLISTA_CLIENTES.Refresh;
    DMLicencas.fdqryLISTA_CLIENTES.Locate('cli_cnpj_cpf', registro);
    DMLicencas.fdqryLISTA_CLIENTES.EnableControls;
  end;
end;

procedure ExcluirLicencasSelecionadas();
var
  registro: string;
  vPessoa: Integer;
  vFiltro: String;
begin
  vFiltro := DMLicencas.fdqryLISTA_CLIENTES.Filter;
  registro :=  DMLicencas.fdqryLISTA_CLIENTESCLI_CNPJ_CPF.AsString;
  try
    DMLicencas.fdqryLISTA_CLIENTES.DisableControls;
    DMLicencas.fdqryLISTA_CLIENTES.Filter := 'cli_selecionado = ''S''';
    DMLicencas.fdqryLISTA_CLIENTES.Filtered := True;
    DMLicencas.fdqryLISTA_CLIENTES.First;
    while not(DMLicencas.fdqryLISTA_CLIENTES.Eof) do
    begin
      DMLicencas.fdqryLISTA_CLIENTES.Delete;
    end;
    if DMLicencas.fdtrnsBase.Active then
      DMLicencas.fdtrnsBase.Commit;
  finally
    DMLicencas.fdqryLISTA_CLIENTES.Filtered := False;
    DMLicencas.fdqryLISTA_CLIENTES.Filter := vFiltro;
    DMLicencas.fdqryLISTA_CLIENTES.Filtered := True;
    DMLicencas.fdqryLISTA_CLIENTES.Refresh;
    DMLicencas.fdqryLISTA_CLIENTES.Locate('cli_cnpj_cpf', registro);
    DMLicencas.fdqryLISTA_CLIENTES.EnableControls;
  end;
end;

procedure AlterarSelecaoLicencas(pValor: string);
var
  registro: TBookmark;
  ParametroAbertura: TParametro;
begin
  if not(DMLicencas.fdqryLISTA_CLIENTES.Active) then
    Exit;
  registro := DMLicencas.fdqryLISTA_CLIENTES.GetBookmark;
  DMLicencas.fdqryLISTA_CLIENTES.DisableControls;
  try
    DMLicencas.fdqryLISTA_CLIENTES.First;
    while not(DMLicencas.fdqryLISTA_CLIENTES.Eof) do
    begin
      if (DMLicencas.fdqryLISTA_CLIENTESCLI_SELECIONADO.AsString <> pValor) then
      begin
        DMLicencas.fdqryLISTA_CLIENTES.Edit;
        DMLicencas.fdqryLISTA_CLIENTESCLI_SELECIONADO.AsString := pValor;
      end;
      DMLicencas.fdqryLISTA_CLIENTES.Next;
    end;
  finally
    if (registro <> nil) and (DMLicencas.fdqryLISTA_CLIENTES.RecordCount > 0) then
    begin
      DMLicencas.fdqryLISTA_CLIENTES.GotoBookmark(registro);
      DMLicencas.fdqryLISTA_CLIENTES.FreeBookmark(registro);
    end;
    DMLicencas.fdqryLISTA_CLIENTES.EnableControls;
  end;
end;

procedure DesmarcarTodasLicencas();
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMLicencas.fdconBaseLicencas;
    Query.Transaction := DMLicencas.fdtrnsBase;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update clientes                  ');
    Query.SQL.Add(' set CLI_SELECIONADO = ''N''               ');
    Query.SQL.Add(' where ((CLI_SELECIONADO = ''S'') or (CLI_SELECIONADO IS NULL)) ');
    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AlterarStatusLicencas(pStatus: string; pData: TDate = 0);
var
  registro: string;
  vPessoa: Integer;
  vFiltro: String;
begin
  vFiltro := DMLicencas.fdqryLISTA_CLIENTES.Filter;
  registro :=  DMLicencas.fdqryLISTA_CLIENTESCLI_CNPJ_CPF.AsString;
  DMLicencas.fdqryLISTA_CLIENTES.DisableControls;
  DMLicencas.fdqryLISTA_CLIENTES.Filter := 'cli_selecionado = ''S''';
  DMLicencas.fdqryLISTA_CLIENTES.Filtered := True;
  try
    DMLicencas.fdqryLISTA_CLIENTES.First;
    while not(DMLicencas.fdqryLISTA_CLIENTES.Eof) do
    begin
      DMLicencas.fdqryLISTA_CLIENTES.Edit;

      if (DMLicencas.fdqryLISTA_CLIENTESCLI_STATUS.AsString <> pStatus) then
        DMLicencas.fdqryLISTA_CLIENTESCLI_STATUS.AsString := pStatus;
      if (pData > 0) then
          DMLicencas.fdqryLISTA_CLIENTESCLI_VALIDADE.AsDateTime := pData;

      DMLicencas.fdqryLISTA_CLIENTES.Next;
    end;
  finally
    DMLicencas.fdqryLISTA_CLIENTES.Filtered := False;
    DMLicencas.fdqryLISTA_CLIENTES.Filter := vFiltro;
    DMLicencas.fdqryLISTA_CLIENTES.Filtered := True;
    DMLicencas.fdqryLISTA_CLIENTES.Refresh;
    DMLicencas.fdqryLISTA_CLIENTES.Locate('cli_cnpj_cpf', registro);
    DMLicencas.fdqryLISTA_CLIENTES.EnableControls;
  end;
end;

//************************************** MSG SISTEMA
procedure AbrirListaMsgSistema();
begin
  DMLicencas.fdqryLISTA_MSG_SISTEMA.Open();
  DMLicencas.fdqryLISTA_REVENDA.Open();
end;

procedure VerificarSelecaoMsgSistema();
var
  registro: string;
  vPessoa: Integer;
  vFiltro: String;
begin
  vFiltro := DMLicencas.fdqryLISTA_MSG_SISTEMA.Filter;
  registro :=  DMLicencas.fdqryLISTA_MSG_SISTEMAMSG_ID.AsString;
  try
    DMLicencas.fdqryLISTA_MSG_SISTEMA.DisableControls;
    DMLicencas.fdqryLISTA_MSG_SISTEMA.Filter := 'msg_selecionado = ''S''';
    DMLicencas.fdqryLISTA_MSG_SISTEMA.Filtered := True;

    if not(DMLicencas.fdqryLISTA_MSG_SISTEMA.RecordCount > 0) then
      raise Exception.Create('Nenhuma Mensagem foi selecionada.');

  finally
    DMLicencas.fdqryLISTA_MSG_SISTEMA.Filtered := False;
    DMLicencas.fdqryLISTA_MSG_SISTEMA.Filter := vFiltro;
    DMLicencas.fdqryLISTA_MSG_SISTEMA.Filtered := True;
    DMLicencas.fdqryLISTA_MSG_SISTEMA.Refresh;
    DMLicencas.fdqryLISTA_MSG_SISTEMA.Locate('msg_id', registro);
    DMLicencas.fdqryLISTA_MSG_SISTEMA.EnableControls;
  end;
end;

procedure ExcluirMsgSistemaSelecionadas();
var
  registro: string;
  vPessoa: Integer;
  vFiltro: String;
begin
  vFiltro := DMLicencas.fdqryLISTA_MSG_SISTEMA.Filter;
  registro :=  DMLicencas.fdqryLISTA_MSG_SISTEMAMSG_ID.AsString;
  try
    DMLicencas.fdqryLISTA_MSG_SISTEMA.DisableControls;
    DMLicencas.fdqryLISTA_MSG_SISTEMA.Filter := 'msg_selecionado = ''S''';
    DMLicencas.fdqryLISTA_MSG_SISTEMA.Filtered := True;
    DMLicencas.fdqryLISTA_MSG_SISTEMA.First;
    while not(DMLicencas.fdqryLISTA_MSG_SISTEMA.Eof) do
    begin
      DMLicencas.fdqryLISTA_MSG_SISTEMA.Delete;
    end;
    if DMLicencas.fdtrnsBase.Active then
      DMLicencas.fdtrnsBase.Commit;
  finally
    DMLicencas.fdqryLISTA_MSG_SISTEMA.Filtered := False;
    DMLicencas.fdqryLISTA_MSG_SISTEMA.Filter := vFiltro;
    DMLicencas.fdqryLISTA_MSG_SISTEMA.Filtered := True;
    DMLicencas.fdqryLISTA_MSG_SISTEMA.Refresh;
    DMLicencas.fdqryLISTA_MSG_SISTEMA.Locate('msg_id', registro);
    DMLicencas.fdqryLISTA_MSG_SISTEMA.EnableControls;
  end;
end;

procedure AlterarSelecaoMsgSistema(pValor: string);
var
  registro: TBookmark;
  ParametroAbertura: TParametro;
begin
  if not(DMLicencas.fdqryLISTA_MSG_SISTEMA.Active) then
    Exit;
  registro := DMLicencas.fdqryLISTA_MSG_SISTEMA.GetBookmark;
  DMLicencas.fdqryLISTA_MSG_SISTEMA.DisableControls;
  try
    DMLicencas.fdqryLISTA_MSG_SISTEMA.First;
    while not(DMLicencas.fdqryLISTA_MSG_SISTEMA.Eof) do
    begin
      if (DMLicencas.fdqryLISTA_MSG_SISTEMAMSG_SELECIONADO.AsString <> pValor) then
      begin
        DMLicencas.fdqryLISTA_MSG_SISTEMA.Edit;
        DMLicencas.fdqryLISTA_MSG_SISTEMAMSG_SELECIONADO.AsString := pValor;
      end;
      DMLicencas.fdqryLISTA_MSG_SISTEMA.Next;
    end;
  finally
    if (registro <> nil) and (DMLicencas.fdqryLISTA_MSG_SISTEMA.RecordCount > 0) then
    begin
      DMLicencas.fdqryLISTA_MSG_SISTEMA.GotoBookmark(registro);
      DMLicencas.fdqryLISTA_MSG_SISTEMA.FreeBookmark(registro);
    end;
    DMLicencas.fdqryLISTA_MSG_SISTEMA.EnableControls;
  end;
end;

procedure DesmarcarTodasMsgSistema();
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMLicencas.fdconBaseLicencas;
    Query.Transaction := DMLicencas.fdtrnsBase;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update msg_sistema               ');
    Query.SQL.Add(' set MSG_SELECIONADO = ''N''               ');
    Query.SQL.Add(' where ((MSG_SELECIONADO = ''S'') or (MSG_SELECIONADO IS NULL)) ');
    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

procedure MostrarMsgSistemaUsuario(pTipoSistema: string);
var
  Query: TFDQuery;
  vTipoSistema: string;
  vLicenca: TLicenca;
begin
  if not(ConectarBDSeriais) then
    exit;

  if (TGlobal.GetInstance.getConexaoInternet) then
  begin

    if (pTipoSistema = 'ParmaComercial.exe') then
      vTipoSistema := 'C'
    else
    if (pTipoSistema = 'ParmaGestor.exe') then
      vTipoSistema := 'D'
    else
    if (pTipoSistema = 'ParmaIndustrial.exe') then
      vTipoSistema := 'I'
    else
    if (pTipoSistema = 'ParmaHotel.exe') then
      vTipoSistema := 'H';

    Query := TFDQuery.Create(nil);
    try
      Query.Connection := DMLicencas.fdconBaseLicencas;
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add(' select                                                ');
      Query.SQL.Add('     msg_dt_inicial,                                   ');
      Query.SQL.Add('     msg_dt_final,                                     ');
      Query.SQL.Add('     msg_descricao                                     ');
      Query.SQL.Add(' from msg_sistema                                      ');
      Query.SQL.Add(' where                                                 ');
      Query.SQL.Add('   (msg_sistema.msg_status = ''A'')                    ');
      Query.SQL.Add(' and                                                   ');
      Query.SQL.Add('   ((msg_sistema.msg_tipo_sistema = ''T'')             ');
      Query.SQL.Add(' or                                                    ');
      Query.SQL.Add('   (msg_sistema.msg_tipo_sistema = :pTipo))            ');
      Query.SQL.Add(' and                                                   ');
      Query.SQL.Add('   ((COALESCE(msg_sistema.msg_revenda, 0) = 0)         ');
      Query.SQL.Add(' or                                                    ');
      Query.SQL.Add('   (COALESCE(msg_sistema.msg_revenda, 0) = :pRevenda)) ');
      Query.SQL.Add(' and                                                   ');
      Query.SQL.Add('   (msg_sistema.msg_dt_inicial <= :pData)              ');
      Query.SQL.Add(' and                                                   ');
      Query.SQL.Add('   (msg_sistema.msg_dt_final >= :pData)                ');
      Query.SQL.Add(' order by msg_sistema.msg_dt_inicial                   ');
      Query.ParamByName('pTipo').AsString := vTipoSistema;
      Query.ParamByName('pRevenda').AsInteger := TGlobal.GetInstance.EmpRevendaLicenca;
      Query.ParamByName('pData').AsDate := getDate;
      Query.Open();
      if (Query.RecordCount > 0) then
      begin
        Query.First;
        while not(Query.Eof) do
        begin

          Application.CreateForm(TfrmManUsuarioMsgSistema, frmManUsuarioMsgSistema);
          try
            frmManUsuarioMsgSistema.edtDescricao.Text := Query.FieldByName('msg_descricao').AsString;
            frmManUsuarioMsgSistema.ShowModal
          finally
            FreeAndNil(frmManUsuarioMsgSistema);
          end;

          Query.Next
        end;
      end;

      if DMLicencas.fdtrnsBase.Active then
        DMLicencas.fdtrnsBase.Commit;
    finally
      FreeAndNil(Query);
      DMLicencas.fdconBaseLicencas.Connected := False;
    end;
  end;
end;

//REVENDAS
procedure AbrirListaRevenda();
begin
  DMLicencas.fdqryLISTA_REVENDA.Open();
end;

procedure AlterarSelecaoRevenda(pValor: string);
var
  registro: TBookmark;
  ParametroAbertura: TParametro;
begin
  if not(DMLicencas.fdqryLISTA_REVENDA.Active) then
    Exit;
  registro := DMLicencas.fdqryLISTA_REVENDA.GetBookmark;
  DMLicencas.fdqryLISTA_REVENDA.DisableControls;
  try
    DMLicencas.fdqryLISTA_REVENDA.First;
    while not(DMLicencas.fdqryLISTA_REVENDA.Eof) do
    begin
      if (DMLicencas.fdqryLISTA_REVENDAREV_SELECIONADO.AsString <> pValor) then
      begin
        DMLicencas.fdqryLISTA_REVENDA.Edit;
        DMLicencas.fdqryLISTA_REVENDAREV_SELECIONADO.AsString := pValor;
      end;
      DMLicencas.fdqryLISTA_REVENDA.Next;
    end;
  finally
    if (registro <> nil) and (DMLicencas.fdqryLISTA_REVENDA.RecordCount > 0) then
    begin
      DMLicencas.fdqryLISTA_REVENDA.GotoBookmark(registro);
      DMLicencas.fdqryLISTA_REVENDA.FreeBookmark(registro);
    end;
    DMLicencas.fdqryLISTA_REVENDA.EnableControls;
  end;
end;

procedure DesmarcarTodasRevendas();
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMLicencas.fdconBaseLicencas;
    Query.Transaction := DMLicencas.fdtrnsBase;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update revendas                  ');
    Query.SQL.Add(' set REV_SELECIONADO = ''N''               ');
    Query.SQL.Add(' where ((REV_SELECIONADO = ''S'') or (REV_SELECIONADO IS NULL)) ');
    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

procedure VerificarSelecaoRevenda();
var
  registro: string;
  vPessoa: Integer;
  vFiltro: String;
begin
  vFiltro := DMLicencas.fdqryLISTA_REVENDA.Filter;
  registro :=  DMLicencas.fdqryLISTA_REVENDAREV_ID.AsString;
  try
    DMLicencas.fdqryLISTA_REVENDA.DisableControls;
    DMLicencas.fdqryLISTA_REVENDA.Filter := 'rev_selecionado = ''S''';
    DMLicencas.fdqryLISTA_REVENDA.Filtered := True;
    if not(DMLicencas.fdqryLISTA_REVENDA.RecordCount > 0) then
      raise Exception.Create('Nenhuma Revenda foi selecionada.');

  finally
    DMLicencas.fdqryLISTA_REVENDA.Filtered := False;
    DMLicencas.fdqryLISTA_REVENDA.Filter := vFiltro;
    DMLicencas.fdqryLISTA_REVENDA.Filtered := True;
    DMLicencas.fdqryLISTA_REVENDA.Refresh;
    DMLicencas.fdqryLISTA_REVENDA.Locate('rev_id', registro);
    DMLicencas.fdqryLISTA_REVENDA.EnableControls;
  end;
end;

procedure ExcluirRevendasSelecionadas();
var
  registro: string;
  vPessoa: Integer;
  vFiltro: String;
begin
  vFiltro := DMLicencas.fdqryLISTA_REVENDA.Filter;
  registro :=  DMLicencas.fdqryLISTA_REVENDAREV_ID.AsString;
  try
    DMLicencas.fdqryLISTA_REVENDA.DisableControls;
    DMLicencas.fdqryLISTA_REVENDA.Filter := 'rev_selecionado = ''S''';
    DMLicencas.fdqryLISTA_REVENDA.Filtered := True;
    DMLicencas.fdqryLISTA_REVENDA.First;
    while not(DMLicencas.fdqryLISTA_REVENDA.Eof) do
    begin
      DMLicencas.fdqryLISTA_REVENDA.Delete;
    end;
    if DMLicencas.fdtrnsBase.Active then
      DMLicencas.fdtrnsBase.Commit;
  finally
    DMLicencas.fdqryLISTA_REVENDA.Filtered := False;
    DMLicencas.fdqryLISTA_REVENDA.Filter := vFiltro;
    DMLicencas.fdqryLISTA_REVENDA.Filtered := True;
    DMLicencas.fdqryLISTA_REVENDA.Refresh;
    DMLicencas.fdqryLISTA_REVENDA.Locate('rev_id', registro);
    DMLicencas.fdqryLISTA_REVENDA.EnableControls;
  end;
end;

function RetornarDadosRevenda(pRevenda: Integer): TRevenda;
var
  Query: TFDQuery;
  vRevenda: TRevenda;
begin
  vRevenda := TRevenda.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMLicencas.fdconBaseLicencas;
    Query.Transaction := DMLicencas.fdtrnsBase;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' SELECT                        ');
    Query.SQL.Add('   revenda.REV_ID,             ');
    Query.SQL.Add('   revenda.REV_NOME            ');
    Query.SQL.Add(' FROM                          ');
    Query.SQL.Add('   revenda                     ');
    Query.SQL.Add(' WHERE                         ');
    Query.SQL.Add('   (revenda.REV_ID = :rev_id)  ');
    Query.ParamByName('rev_id').AsInteger := pRevenda;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vRevenda.RevId   := Query.FieldByName('REV_ID').AsInteger;
      vRevenda.RevNome := Trim(Query.FieldByName('REV_NOME').AsString);
      Query.Next
    end
    else
      vRevenda.RevId := 0;
  finally
    FreeAndNil(Query);
  end;
  Result := vRevenda;
end;

function RetornaQueryPesquisaRevenda: TFDQuery;
begin
  Result := DMLicencas.fdqryPESQUISA_REVENDA;
end;

end.
