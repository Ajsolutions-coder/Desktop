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
  End;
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
//
implementation
//
uses UClassGlobal, UClassEmpresa;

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
    Query.SQL.Add(' 		clientes.CLI_FANTASIA      = :CLI_FANTASIA           ');
    Query.SQL.Add(' where (CLI_CNPJ_CPF = :CLI_CNPJ_CPF)                     ');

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

    Query.ParamByName('CLI_CNPJ_CPF').AsString      := pLicenca.CliCnpjCpf;
    Query.ExecSQL;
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
    Query.ExecSQL;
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
    Query.SQL.Add(' select CLI_STATUS, CLI_NOME, CLI_CNPJ_CPF, CLI_DT_LANCAMENTO, CLI_VALIDADE, CLI_ULTIMO_ACESSO ');
    Query.SQL.Add(' FROM clientes                                                                                 ');
    Query.SQL.Add(' where clientes.CLI_CNPJ_CPF = :CLI_CNPJ_CPF ');
    Query.ParamByName('CLI_CNPJ_CPF').AsString        := pCNPJ;
    Query.Open();
    vLicenca.CliStatus       := Query.FieldByName('CLI_STATUS').AsString;
    vLicenca.CliNome         := Query.FieldByName('CLI_NOME').AsString;
    vLicenca.CliCnpjCpf      := Query.FieldByName('CLI_CNPJ_CPF').AsString;
    vLicenca.CliDtLancamento := Query.FieldByName('CLI_DT_LANCAMENTO').AsDateTime;
    vLicenca.CliValidade     := Query.FieldByName('CLI_VALIDADE').AsDateTime;
    vLicenca.CliUltimoAcesso := Query.FieldByName('CLI_ULTIMO_ACESSO').AsDateTime;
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
end;

procedure AbrirListaLicencas();
begin
  DMLicencas.fdqryLISTA_CLIENTES.Open();
end;

procedure VerificarSelecao();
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
  DMLicencas.fdqryLISTA_CLIENTES.DisableControls;
  DMLicencas.fdqryLISTA_CLIENTES.Filter := 'cli_selecionado = ''S''';
  DMLicencas.fdqryLISTA_CLIENTES.Filtered := True;
  try
    DMLicencas.fdqryLISTA_CLIENTES.First;
    while not(DMLicencas.fdqryLISTA_CLIENTES.Eof) do
    begin
      DMLicencas.fdqryLISTA_CLIENTES.Delete;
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

end.
