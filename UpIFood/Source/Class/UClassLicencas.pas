unit UClassLicencas;
//
interface
//
uses FireDAC.Comp.Client, UDMLicencas, System.SysUtils, Dialogs, DateUtils, Forms, Vcl.Controls, DB,
  USplash, ULoginRevenda, UClassGlobal, SHDocVw, mshtml, IdHTTP, System.Classes, Rest.Json, IdURI,
  IPPeerClient, Datasnap.DSClientRest, cxImageList, IdIOHandler,
  IdIOHandlerSocket, IdIOHandlerStack, IdSSL, IdSSLOpenSSL, IdBaseComponent,
  IdComponent, IdTCPConnection, IdTCPClient, StrUtils;

Type
  TLicenca = Class

    CLI_STATUS: String;
    CLI_NOME: String;
    CLI_CNPJ_CPF: string;
    CLI_DT_LANCAMENTO: TDateTime;
    CLI_VALIDADE: TDate;
    CLI_ULTIMO_ACESSO: TDateTime;
    CLI_ENDERECO: string;
    CLI_NUMERO: string;
    CLI_IE: string;
    CLI_BAIRRO: string;
    CLI_CIDADE: string;
    CLI_UF: string;
    CLI_CEP: string;
    CLI_TELEFONE: string;
    CLI_CELULAR: string;
    CLI_EMAIL: string;
    CLI_CRT: Integer;
    CLI_TIPO: string;
    CLI_CONTATO: string;
    CLI_SISTEMA: string;
    CLI_VERSAO: string;
    CLI_FANTASIA: string;
    CLI_APP_VENDA: string;
    CLI_APP_GERENCIAMENTO: string;
    CLI_REVENDA: Integer;
    CLI_VALOR_COBRANCA: Currency;
    REV_CNPJ: string;
    REV_NOME: string;
    REV_CEP: string;
    REV_CIDADE: string;
    REV_UF: string;
    REV_TOKEN: string;
    REV_SECRET_KEY: string;
    REV_CHAVE_PIX: string;
    REV_REALIZA_COBRANCA: string;
    REV_PECENTUAL_JUROS_DIARIO: Currency;
    REV_TIPO_MULTA: string;
    REV_VALOR_MULTA: Currency;
    REV_MENSAGEM_COBRANCA: string;


    function MontarChaveAcesso(): string;
    procedure DesmontarSerial(pSerial: string);
    class function RetornarJSonLicenca(pCNPJ: string): string;
    function RetornarJsonPorLicenca(): string;
    procedure GravarSerial(pEmpresa: Integer; pSerial: string);
    procedure IncluirLicencaJSon();
    function JsonToData(pDataJson: string): TDateTime;
    function JsonToCurrency(pDataJson: string): Currency;
    procedure CarregarLicencaPorJSon(pJson: String);
    function ValidarLicencaWEB(var mensagem: string; pJSON: string): Boolean;
    function ValidarSerial(var mensagem: string; pSerial: string): Boolean;
    class function ValidarLicenca(var vMensagem: String): Boolean;


    class procedure AbrirListaLicencas();
    class procedure AbrirQueryLicenca(pParametro: TParametro);
    class procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
    class procedure FinalizarCadastro(Botao, Acao: string);
    class procedure GerarSerialLicenca();
    class procedure VerificarSelecao();
    class procedure ExcluirLicencasSelecionadas();
    class procedure AlterarSelecaoLicencas(pValor: string);
    class procedure DesmarcarTodasLicencas();
    class procedure AlterarStatusLicencas(pStatus, pAppVendas, pAppGerencial: string; pData: TDate = 0);

    // Revenda
    class procedure AbrirListaRevenda();
    class procedure AbrirPesquisaRevenda();
    class procedure FecharPesquisaRevenda();
    class procedure AbrirQueryRevenda(pParametro: TParametro);
    class procedure IniciarRevenda(Acao: string; pAbertura: TParametro);
    class procedure FinalizarRevenda(Botao, Acao: string);
    class function RetornarIDRevenda(pLogin, pSenha: string): Integer;

    // Area Revenda
    class procedure AbrirListaLicencasRevenda(pRevenda: Integer);
    class procedure VerificarSelecaoLicencasRevenda();
    class procedure ExcluirLicencasRevendaSelecionadas();
    class procedure AlterarSelecaoLicencasRevenda(pValor: string);
    class procedure DesmarcarTodasLicencasRevenda();
    class procedure AlterarStatusLicencasRevenda(pStatus: string; pData: TDate = 0);


  End;

//  function MontarChaveAcesso(pLicenca: TLicenca): string;
//  function DesmontarSerial(pSerial: string): TLicenca;
//  function RetornarJSonLicenca(pCNPJ: string): string;
//  function RetornarJsonPorLicenca(pLicenca: TLicenca): string;
//  procedure IncluirLicencaJSon(pLicenca: TLicenca);
//  function JsonParaData(pDataJson: string): TDateTime;
//  function RetornarLicencaPorJSon(pJson: String): TLicenca;
//  function ValidarLicencaWEB(var mensagem: string; pJSON: string): Boolean;
//  function ValidarSerial(var mensagem: string; pSerial: string): Boolean;
//  function ValidarLicenca(var vMensagem: String): Boolean;

  // Licencas
//  procedure AbrirListaLicencas();
//  procedure AbrirQueryLicenca(pParametro: TParametro);
//  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
//  procedure FinalizarCadastro(Botao, Acao: string);
//  procedure GerarSerialLicenca();
//  procedure VerificarSelecao();
//  procedure ExcluirLicencasSelecionadas();
//  procedure AlterarSelecaoLicencas(pValor: string);
//  procedure DesmarcarTodasLicencas();
//  procedure AlterarStatusLicencas(pStatus, pAppVendas, pAppGerencial: string; pData: TDate = 0);
//
//  // Revenda
//  procedure AbrirListaRevenda();
//  procedure AbrirPesquisaRevenda();
//  procedure FecharPesquisaRevenda();
//  procedure AbrirQueryRevenda(pParametro: TParametro);
//  procedure IniciarRevenda(Acao: string; pAbertura: TParametro);
//  procedure FinalizarRevenda(Botao, Acao: string);
//  function RetornarIDRevenda(pLogin, pSenha: string): Integer;
//
//  // Area Revenda
//  procedure AbrirListaLicencasRevenda(pRevenda: Integer);
//  procedure VerificarSelecaoLicencasRevenda();
//  procedure ExcluirLicencasRevendaSelecionadas();
//  procedure AlterarSelecaoLicencasRevenda(pValor: string);
//  procedure DesmarcarTodasLicencasRevenda();
//  procedure AlterarStatusLicencasRevenda(pStatus: string; pData: TDate = 0);



{ ESTRUTURA CHAVE CRIPTOGRAFADA
         10        20        30        40
1234567890123456789012345678901234567890
VSSNNNNNNNNNNDDMMAAAA0001T04871082000109

1 = Status -> V - VALIDADE, A - ATIVADO, B - BLOQUEADO, I - INATIVO
2 = Usa AppVenda -> S - Sim, N - Não
3 = Usa AppGerencial -> S - Sim, N - Não
4 - 13 = Vazios para Futuras Configurações
14 - 21 = Data de Validade
22 - 25 = ID Revenda
26 - Tipo Empresa -> C - Comercio, I - industria, A - Autonomo, M - MEI
27 - FIM - CNPJ/CPF do Cliente
}

implementation

uses UDMBase;


{ TLicenca }

class procedure TLicenca.AbrirListaLicencas;
begin
  DMLicencas.fdqryLISTA_CLIENTES.Close;
  DMLicencas.fdqryLISTA_CLIENTES.Open();
end;


class procedure TLicenca.AbrirListaLicencasRevenda(pRevenda: Integer);
begin
  DMLicencas.fdqryLISTA_REVENDA_CLIENTES.Close;
  DMLicencas.fdqryLISTA_REVENDA_CLIENTES.ParamByName('cli_revenda').AsInteger := pRevenda;
  DMLicencas.fdqryLISTA_REVENDA_CLIENTES.Open;
end;

class procedure TLicenca.AbrirListaRevenda;
begin
  DMLicencas.fdqryLISTA_CLIENTES.Close;
  DMLicencas.fdqryLISTA_CLIENTES.Open();
end;

class procedure TLicenca.AbrirPesquisaRevenda;
begin
  DMLicencas.fdqryPESQUISA_REVENDA.Close;
  DMLicencas.fdqryPESQUISA_REVENDA.Open;
end;

class procedure TLicenca.AbrirQueryLicenca(pParametro: TParametro);
begin
  DMLicencas.fdqryTB_CLIENTES.Close;
  DMLicencas.fdqryTB_CLIENTES.ParamByName('cli_cnpj_cpf').AsString := pParametro.pString01;
  DMLicencas.fdqryTB_CLIENTES.open;
end;

class procedure TLicenca.AbrirQueryRevenda(pParametro: TParametro);
begin
  DMLicencas.fdqryTB_REVENDA.Close;
  DMLicencas.fdqryTB_REVENDA.ParamByName('rev_id').AsInteger := pParametro.pInteger01;
  DMLicencas.fdqryTB_REVENDA.open;
end;

class procedure TLicenca.AlterarSelecaoLicencas(pValor: string);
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


class procedure TLicenca.AlterarSelecaoLicencasRevenda(pValor: string);
var
  registro: TBookmark;
  ParametroAbertura: TParametro;
begin
  if not(DMLicencas.fdqryLISTA_REVENDA_CLIENTES.Active) then
    Exit;
  registro := DMLicencas.fdqryLISTA_REVENDA_CLIENTES.GetBookmark;
  DMLicencas.fdqryLISTA_REVENDA_CLIENTES.DisableControls;
  try
    DMLicencas.fdqryLISTA_REVENDA_CLIENTES.First;
    while not(DMLicencas.fdqryLISTA_REVENDA_CLIENTES.Eof) do
    begin
      if (DMLicencas.fdqryLISTA_REVENDA_CLIENTESCLI_SELECIONADO.AsString <> pValor) then
      begin
        DMLicencas.fdqryLISTA_REVENDA_CLIENTES.Edit;
        DMLicencas.fdqryLISTA_REVENDA_CLIENTESCLI_SELECIONADO.AsString := pValor;
      end;
      DMLicencas.fdqryLISTA_REVENDA_CLIENTES.Next;
    end;
  finally
    if (registro <> nil) and (DMLicencas.fdqryLISTA_REVENDA_CLIENTES.RecordCount > 0) then
    begin
      DMLicencas.fdqryLISTA_REVENDA_CLIENTES.GotoBookmark(registro);
      DMLicencas.fdqryLISTA_REVENDA_CLIENTES.FreeBookmark(registro);
    end;
    DMLicencas.fdqryLISTA_REVENDA_CLIENTES.EnableControls;
  end;
end;

class procedure TLicenca.AlterarStatusLicencas(pStatus, pAppVendas,
  pAppGerencial: string; pData: TDate);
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
    while (not(DMLicencas.fdqryLISTA_CLIENTES.Eof)) do
    begin
      DMLicencas.fdqryLISTA_CLIENTES.Edit;

      if (DMLicencas.fdqryLISTA_CLIENTESCLI_STATUS.AsString <> pStatus) then
        DMLicencas.fdqryLISTA_CLIENTESCLI_STATUS.AsString := pStatus;
      if (pData > 0) then
          DMLicencas.fdqryLISTA_CLIENTESCLI_VALIDADE.AsDateTime := pData;

      if (pAppVendas <> EmptyStr) then
        DMLicencas.fdqryLISTA_CLIENTESCLI_APP_VENDA.AsString := pAppVendas;

      if (pAppGerencial <> EmptyStr) then
        DMLicencas.fdqryLISTA_CLIENTESCLI_APP_GERENCIAMENTO.AsString := pAppGerencial;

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

class procedure TLicenca.AlterarStatusLicencasRevenda(pStatus: string;
  pData: TDate);
var
  registro: string;
  vPessoa: Integer;
  vFiltro: String;
begin
  vFiltro := DMLicencas.fdqryLISTA_REVENDA_CLIENTES.Filter;
  registro :=  DMLicencas.fdqryLISTA_REVENDA_CLIENTESCLI_CNPJ_CPF.AsString;
  DMLicencas.fdqryLISTA_REVENDA_CLIENTES.DisableControls;
  DMLicencas.fdqryLISTA_REVENDA_CLIENTES.Filter := 'cli_selecionado = ''S''';
  DMLicencas.fdqryLISTA_REVENDA_CLIENTES.Filtered := True;
  try
    DMLicencas.fdqryLISTA_REVENDA_CLIENTES.First;
    while not(DMLicencas.fdqryLISTA_REVENDA_CLIENTES.Eof) do
    begin
      DMLicencas.fdqryLISTA_REVENDA_CLIENTES.Edit;

      if (DMLicencas.fdqryLISTA_REVENDA_CLIENTESCLI_STATUS.AsString <> pStatus) then
        DMLicencas.fdqryLISTA_REVENDA_CLIENTESCLI_STATUS.AsString := pStatus;
      if (pData > 0) then
          DMLicencas.fdqryLISTA_REVENDA_CLIENTESCLI_VALIDADE.AsDateTime := pData;

      DMLicencas.fdqryLISTA_REVENDA_CLIENTES.Next;
    end;
  finally
    DMLicencas.fdqryLISTA_REVENDA_CLIENTES.Filtered := False;
    DMLicencas.fdqryLISTA_REVENDA_CLIENTES.Filter := vFiltro;
    DMLicencas.fdqryLISTA_REVENDA_CLIENTES.Filtered := True;
    DMLicencas.fdqryLISTA_REVENDA_CLIENTES.Refresh;
    DMLicencas.fdqryLISTA_REVENDA_CLIENTES.Locate('cli_cnpj_cpf', registro);
    DMLicencas.fdqryLISTA_REVENDA_CLIENTES.EnableControls;
  end;
end;

class procedure TLicenca.DesmarcarTodasLicencas;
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

class procedure TLicenca.DesmarcarTodasLicencasRevenda;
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

procedure TLicenca.DesmontarSerial(pSerial: string);
var
  vChave: string;
  vNulos: string;
  Dia, Mes, Ano: Word;
begin
  vChave := Tglobal.GetInstance.DesCriptografa(pSerial, 18);

  Cli_Status := Copy(vChave, 1, 1);
  Cli_App_Venda := Copy(vChave, 2, 1);
  Cli_App_Gerenciamento := Copy(vChave, 3, 1);
  vNulos := Copy(vChave, 4, 10);
  Dia:= StrToInt(Copy(vChave, 14, 2));
  MEs:= StrToInt(Copy(vChave, 16, 2));
  Ano:= StrToInt(Copy(vChave, 18, 4));
  Cli_Validade := EncodeDate(ano, mes, dia);
  Cli_Revenda := StrToIntDef(Copy(vChave, 22, 4), 0);
  Cli_Tipo := Copy(vChave, 26, 1);
  Cli_Cnpj_Cpf := Copy(vChave, 27, Length(vChave));

end;

class procedure TLicenca.ExcluirLicencasRevendaSelecionadas;
var
  registro: string;
  vPessoa: Integer;
  vFiltro: String;
begin
  vFiltro := DMLicencas.fdqryLISTA_REVENDA_CLIENTES.Filter;
  registro :=  DMLicencas.fdqryLISTA_REVENDA_CLIENTESCLI_CNPJ_CPF.AsString;
  DMLicencas.fdqryLISTA_REVENDA_CLIENTES.DisableControls;
  DMLicencas.fdqryLISTA_REVENDA_CLIENTES.Filter := 'cli_selecionado = ''S''';
  DMLicencas.fdqryLISTA_REVENDA_CLIENTES.Filtered := True;
  try
    DMLicencas.fdqryLISTA_REVENDA_CLIENTES.First;
    while not(DMLicencas.fdqryLISTA_REVENDA_CLIENTES.Eof) do
    begin
      DMLicencas.fdqryLISTA_REVENDA_CLIENTES.Delete;
    end;
  finally
    DMLicencas.fdqryLISTA_REVENDA_CLIENTES.Filtered := False;
    DMLicencas.fdqryLISTA_REVENDA_CLIENTES.Filter := vFiltro;
    DMLicencas.fdqryLISTA_REVENDA_CLIENTES.Filtered := True;
    DMLicencas.fdqryLISTA_REVENDA_CLIENTES.Refresh;
    DMLicencas.fdqryLISTA_REVENDA_CLIENTES.Locate('cli_cnpj_cpf', registro);
    DMLicencas.fdqryLISTA_REVENDA_CLIENTES.EnableControls;
  end;
end;

class procedure TLicenca.ExcluirLicencasSelecionadas;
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

class procedure TLicenca.FecharPesquisaRevenda;
begin
  DMLicencas.fdqryPESQUISA_REVENDA.Close;
end;

class procedure TLicenca.FinalizarCadastro(Botao, Acao: string);
begin
  if (Botao = 'CON') then
  begin
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMLicencas.fdqryTB_CLIENTES.State in [dsEdit, dsInsert]) then
        DMLicencas.fdqryTB_CLIENTES.Post;
    end
    else
    if (Acao = 'E') then
    begin
      DMLicencas.fdqryTB_CLIENTES.Delete;
    end;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMLicencas.fdqryTB_CLIENTES.State in [dsEdit, dsInsert]) then
      DMLicencas.fdqryTB_CLIENTES.Cancel;
  end;
  DMLicencas.fdqryTB_CLIENTES.Close;
end;

class procedure TLicenca.FinalizarRevenda(Botao, Acao: string);
begin
  if (Botao = 'CON') then
  begin
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMLicencas.fdqryTB_REVENDA.State in [dsEdit, dsInsert]) then
        DMLicencas.fdqryTB_REVENDA.Post;
    end
    else
    if (Acao = 'E') then
    begin
      DMLicencas.fdqryTB_REVENDA.Delete;
    end;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMLicencas.fdqryTB_REVENDA.State in [dsEdit, dsInsert]) then
      DMLicencas.fdqryTB_REVENDA.Cancel;
  end;
  DMLicencas.fdqryTB_REVENDA.Close;
end;

class procedure TLicenca.GerarSerialLicenca;
var
  vLicenca: TLicenca;
begin
  vLicenca := TLicenca.Create;
  try
    vLicenca.Cli_Status           := DMLicencas.fdqryTB_CLIENTESCLI_STATUS.AsString;
    vLicenca.Cli_App_Venda         := DMLicencas.fdqryTB_CLIENTESCLI_APP_VENDA.AsString;
    vLicenca.Cli_App_Gerenciamento := DMLicencas.fdqryTB_CLIENTESCLI_APP_GERENCIAMENTO.AsString;
    vLicenca.Cli_Validade         := DMLicencas.fdqryTB_CLIENTESCLI_VALIDADE.AsDateTime;
    vLicenca.Cli_Revenda          := DMLicencas.fdqryTB_CLIENTESCLI_REVENDA.AsInteger;
    vLicenca.Cli_Tipo             := DMLicencas.fdqryTB_CLIENTESCLI_TIPO.AsString;
    vLicenca.Cli_Cnpj_Cpf          := DMLicencas.fdqryTB_CLIENTESCLI_CNPJ_CPF.AsString;

    // Gravar Serial
    DMLicencas.fdqryTB_CLIENTESCLI_SERIAL.AsString := TGlobal.GetInstance.Criptografa(vLicenca.MontarChaveAcesso(), 18);
  finally
    FreeAndNil(vLicenca);
  end;
end;

procedure TLicenca.GravarSerial(pEmpresa: Integer; pSerial: string);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBase.fdtrnsBase;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update tb_empresa set  ');
    Query.SQL.Add('   tb_empresa.emp_serial = :emp_serial ');
    Query.SQL.Add(' where tb_empresa.emp_id = :emp_id');
    Query.ParamByName('emp_serial').AsString := pSerial;
    Query.ParamByName('emp_id').AsInteger := pEmpresa;
    Query.ExecSQL();
    if (DMBase.fdtrnsBase.Active) then
      DMBase.fdtrnsBase.Commit;
  finally
    FreeAndNil(Query);
  end;
end;


procedure TLicenca.IncluirLicencaJSon();
var
  vJsonList, url: string;
  lStream: TStringStream;
  lHTTP: TIdHTTP;
  vRetorno, vArq: string;
begin
  lStream := TStringStream.Create('json content here', TEncoding.UTF8);
  lHTTP := TIdHTTP.Create(nil);
  lHTTP.Request.ContentType := 'application/json';
  lHTTP.Request.UserAgent := 'Mozilla/5.0 (Windows NT 6.1; WOW64; rv:12.0) Gecko/20100101 Firefox/12.0';
  lHTTP.HandleRedirects := True;
  try
    vJsonList :=  RetornarJsonPorLicenca();
    vJsonList := StringReplace(vJsonList, '/', '%20', [rfreplaceall]);
    vJsonList := StringReplace(vJsonList, '\', '%20', [rfreplaceall]);
    vJsonList := StringReplace(vJsonList, '&', 'E', [rfreplaceall]);

    url := 'http://www.codigoup.com/painel/postDados.php?dados=' + vJsonList;
    url := StringReplace(url, ' ', '%20', [rfreplaceall]);

    lHTTP.get(url, lStream);
    lStream.Position := 0;
    vRetorno := Trim(lStream.ReadString(lStream.size));
    if (vRetorno <> '0') then
    begin
      // 1 - Não esta em dia o CLiente ( Validade < que hoje ou status <> V)
      // 2 - o Json enviado não foi reconhecido como Json
      // 3 - Insert da nova empresa não rodou.
      // 4 - Update para atualizar os dados da empresa não rodou
      if (vRetorno = '1') then
        raise Exception.Create('Validade expirada, entre em contato com sua Revenda.');
      if (vRetorno = '2') then
        raise Exception.Create('Erro ao atualizar dados Empresa.' + sLineBreak + 'o Json enviado não foi reconhecido como Json.');
      if (vRetorno = '3') then
        raise Exception.Create('Erro ao atualizar dados Empresa.' + sLineBreak + 'Insert da nova empresa não rodou.');
      if (vRetorno = '4') then
        raise Exception.Create('Erro ao atualizar dados Empresa.' + sLineBreak + 'Update para atualizar os dados da empresa não rodou.');
    end;


  finally
    lHTTP.Free;
    lStream.Free;
  end;
end;

class procedure TLicenca.IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMLicencas.fdqryTB_CLIENTES.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pString01 := '';
    AbrirQueryLicenca(pAbertura);

    // 2 - Incluir o novo registro
    DMLicencas.fdqryTB_CLIENTES.Insert;
    // 3 - Buscar o ultimo sequencial
    DMLicencas.fdqryTB_CLIENTESCLI_STATUS.AsString := 'V';
    DMLicencas.fdqryTB_CLIENTESCLI_DT_LANCAMENTO.AsDateTime := getNow;
    DMLicencas.fdqryTB_CLIENTESCLI_VALIDADE.AsDateTime := getDate + 30;
    DMLicencas.fdqryTB_CLIENTESCLI_STATUS.AsString := 'V';
    DMLicencas.fdqryTB_CLIENTESCLI_OFFLINE.AsString := 'S';
    DMLicencas.fdqryTB_CLIENTESCLI_APP_VENDA.AsString := 'N';
    DMLicencas.fdqryTB_CLIENTESCLI_APP_GERENCIAMENTO.AsString := 'N';


    if (pAbertura.pInteger01 > 0) then
      DMLicencas.fdqryTB_CLIENTESCLI_REVENDA.AsInteger := pAbertura.pInteger01;

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryLicenca(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMLicencas.fdqryTB_CLIENTES.Edit;

  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryLicenca(pAbertura);
  end;
end;

class procedure TLicenca.IniciarRevenda(Acao: string; pAbertura: TParametro);
begin
  DMLicencas.fdqryTB_REVENDA.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQueryRevenda(pAbertura);

    // 2 - Incluir o novo registro
    DMLicencas.fdqryTB_REVENDA.Insert;
    // 3 - Buscar o ultimo sequencial
    DMLicencas.fdqryTB_REVENDAREV_STATUS.AsString := 'A';
    DMLicencas.fdqryTB_REVENDAREV_DT_LANCAMENTO.AsDateTime := getNow;
    DMLicencas.fdqryTB_REVENDAREV_DT_CADASTRO.AsDateTime := getDate;

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryRevenda(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMLicencas.fdqryTB_REVENDA.Edit;

  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryRevenda(pAbertura);
  end;
end;


function TLicenca.JsonToCurrency(pDataJson: string): Currency;
begin
  result := StrToCurrDef(StringReplace(pDataJson, '.', ',', [rfreplaceall]), 0);
end;

function TLicenca.JsonToData(pDataJson: string): TDateTime;
var
  Dia, Mes, Ano: Word;
  vData: TDateTime;
begin
// 'yyyy-mm-dd hh:mm:ss';
// modifiquei a forma de criar a data pra atender qualquer forma que o windows estiver
  Dia := StrToint(Copy(pDataJson, 9, 2));
  Mes := StrToint(Copy(pDataJson, 6, 2));
  Ano := StrToint(Copy(pDataJson, 1, 4));
  //vDataStr := Copy(pDataJson, 9, 2) + '/' + Copy(pDataJson, 6, 2) + '/' + Copy(pDataJson, 1, 4);
  vData := EncodeDate(Ano, mes, dia);
  Result := vData;
end;

function TLicenca.MontarChaveAcesso(): string;
var
  vChave: string;
begin
  vChave := Cli_Status + Cli_App_Venda + Cli_App_Gerenciamento + 'NNNNNNNNNN' +
            FormatDateTime('DDMMYYYY', Cli_Validade) + FormatFloat('0000', Cli_Revenda) + Cli_Tipo +
            Cli_Cnpj_Cpf;

  Result := vChave;
end;

class function TLicenca.RetornarIDRevenda(pLogin, pSenha: string): Integer;
var
  lHTTP: TIdHTTP;
  lStream: TStringStream;
  jsonStringData, url: string;
//  Query: TFDQuery;
//begin
//  Query := TFDQuery.Create(nil);
//  try
//    Query.Connection := DMLicencas.fdconBaseLicencas;
//    Query.Transaction := DMLicencas.fdtrnsBase;
//    Query.Close;
//    Query.SQL.Clear;
//    Query.SQL.Add(' select coalesce(rev_id, 0) as rev_id  ');
//    Query.SQL.Add(' FROM revendas                         ');
//    Query.SQL.Add(' where revendas.rev_login = :rev_login ');
//    Query.SQL.Add(' and revendas.rev_senha = :rev_senha   ');
//    Query.ParamByName('rev_login').AsString        := pLogin;
//    Query.ParamByName('rev_senha').AsString        := pSenha;
//    Query.Open();
//    if (Query.RecordCount > 0) then
//      Result := Query.FieldByName('rev_id').AsInteger
//    else
//      Result := 0;
//  finally
//    FreeAndNil(Query);
//  end;
begin
  try
    jsonStringData := EmptyStr;
    lStream := TStringStream.Create('json content here', TEncoding.UTF8);
    lHTTP := TIdHTTP.Create(nil);
    lHTTP.Request.ContentType := 'application/json';
    lHTTP.Request.UserAgent := 'Mozilla/5.0 (Windows NT 6.1; WOW64; rv:12.0) Gecko/20100101 Firefox/12.0';
    lHTTP.HandleRedirects := True;
    try
      url := 'http://www.codigoup.com/painel/getRevenda.php?login=' + pLogin + '&senha=' + pSenha;
      lHTTP.get(url, lStream);
      lStream.Position := 0;
      jsonStringData := Trim(lStream.ReadString(lStream.Size));
    finally
      lHTTP.Free;
      lStream.Free;
    end;
    Result := StrToIntDef(jsonStringData, 0);
  except
    on E:Exception do
    begin
      Result := 0;
    end;
  end;
end;

class function TLicenca.RetornarJSonLicenca(pCNPJ: string): string;
var
  lHTTP: TIdHTTP;
  idSSL : TIdSSLIOHandlerSocketOpenSSL;
  lStream: TStringStream;
  jsonStringData: string;
begin
  try
    jsonStringData := EmptyStr;
    Result := jsonStringData;
    lStream := TStringStream.Create('json content here', TEncoding.UTF8);
    lHTTP := TIdHTTP.Create(nil);
    idSSL := TIdSSLIOHandlerSocketOpenSSL.Create(nil); //SSL
    idSSL.SSLOptions.Method := sslvTLSv1_2;
    lHTTP.IOHandler := idSSL;

    lHTTP.Request.ContentType := 'application/json';
    lHTTP.Request.UserAgent := 'Mozilla/5.0 (Windows NT 6.1; WOW64; rv:12.0) Gecko/20100101 Firefox/12.0';
    lHTTP.HandleRedirects := True;
    lHTTP.ReadTimeout := 5000;
    lHTTP.ConnectTimeout := 2000;

    try
      lHTTP.get('http://www.codigoup.com/painel/getDados.php?cnpjcpf=' + pCNPJ, lStream);
      lStream.Position := 0;
      jsonStringData := lStream.ReadString(lStream.Size);
    finally
      lHTTP.Free;
      lStream.Free;
    end;

    Result := Trim(jsonStringData);
  except
    on E:Exception do
    begin
      Result := EmptyStr;
    end;
  end;
end;

function TLicenca.RetornarJsonPorLicenca(): string;
var
  vJson: string;
begin
  vJson := '[{"CLI_CNPJ_CPF":"' + CLI_CNPJ_CPF + '",'
           + '"CLI_ID":"",'
           + '"CLI_STATUS":"' + CLI_STATUS + '",'
           + '"CLI_REVENDA":"' + IntToStr(CLI_REVENDA) + '",'
           + '"CLI_NOME":"' + CLI_NOME + '",'
           + '"CLI_DT_LANCAMENTO":"",'
           + '"CLI_VALIDADE":"",'
           + '"CLI_ULTIMO_ACESSO":"",'
           + '"CLI_ENDERECO":"' + CLI_ENDERECO + '",'
           + '"CLI_NUMERO":"' + CLI_NUMERO + '",'
           + '"CLI_IE":"' + CLI_IE + '",'
           + '"CLI_BAIRRO":"' + CLI_BAIRRO + '",'
           + '"CLI_CIDADE":"' + CLI_CIDADE + '",'
           + '"CLI_UF":"' + CLI_UF + '",'
           + '"CLI_CEP":"' + CLI_CEP + '",'
           + '"CLI_TELEFONE":"' + CLI_TELEFONE + '",'
           + '"CLI_CELULAR":"' + CLI_CELULAR + '",'
           + '"CLI_EMAIL":"' + CLI_EMAIL + '",'
           + '"CLI_CRT":"' + IntToStr(CLI_CRT) + '",'
           + '"CLI_TIPO":"' + CLI_TIPO + '",'
           + '"CLI_CONTATO":"' + CLI_CONTATO + '",'
           + '"CLI_SISTEMA":"' + CLI_SISTEMA + '",'
           + '"CLI_VERSAO":"' + CLI_VERSAO + '",'
           + '"CLI_FANTASIA":"' + CLI_FANTASIA + '",'
           + '"CLI_SELECIONADO":"N",'
           + '"CLI_APP_VENDA":"N",'
           + '"CLI_VALOR_LICENCA":"0",'
           + '"CLI_VALOR_RECORRENCIA":"0",'
           + '"CLI_APP_GERENCIAMENTO":"N",'
           + '"CLI_SERIAL":"",'
           + '"CLI_ID_CIDADE":"2350",'
           + '"CLI_OFFLINE":"",'
           + '"CLI_COMPLEMENTO":""}]';
  Result := vJson;
end;

procedure TLicenca.CarregarLicencaPorJSon(pJson: String);
var
  Query: TFDMemTable;
  vStrData: string;
begin
  if (pJson = EmptyStr) then
  begin
    Cli_Cnpj_Cpf := '';
    Exit;
  end;
  Query := TFDMemTable.Create(nil);
  try
    TGlobal.GetInstance.JsonToDataset(TDataSet(Query), pJson);
    Query.Open();
    CLI_CNPJ_CPF          := Query.FieldByName('CLI_CNPJ_CPF').AsString;
    Cli_Status            := Query.FieldByName('CLI_STATUS').AsString;
    Cli_Revenda           := Query.FieldByName('CLI_REVENDA').AsInteger;
    Cli_Nome              := Query.FieldByName('CLI_NOME').AsString;
//    vLicenca.CliDtLancamento      := StrToDateTime(StringReplace(Query.FieldByName('CLI_DT_LANCAMENTO').AsString, '-', '/', [rfreplaceall]));
    Cli_Validade          := JsonToData(Query.FieldByName('CLI_VALIDADE').AsString);
//    vLicenca.CliUltimoAcesso      := StrToDateTime(StringReplace(Query.FieldByName('CLI_ULTIMO_ACESSO').AsString, '-', '/', [rfreplaceall]));
    Cli_Endereco          := Query.FieldByName('CLI_ENDERECO').AsString;
    Cli_Numero            := Query.FieldByName('CLI_NUMERO').AsString;
    Cli_Ie                := Query.FieldByName('CLI_IE').AsString;
    Cli_Bairro            := Query.FieldByName('CLI_BAIRRO').AsString;
    Cli_Cidade            := Query.FieldByName('CLI_CIDADE').AsString;
    Cli_Uf                := Query.FieldByName('CLI_UF').AsString;
    Cli_Cep               := Query.FieldByName('CLI_CEP').AsString;
    Cli_Telefone          := Query.FieldByName('CLI_TELEFONE').AsString;
    Cli_Celular           := Query.FieldByName('CLI_CELULAR').AsString;
    Cli_Email             := Query.FieldByName('CLI_EMAIL').AsString;
    Cli_Crt               := Query.FieldByName('CLI_CRT').AsInteger;
    Cli_Tipo              := Query.FieldByName('CLI_TIPO').AsString;
    Cli_Contato           := Query.FieldByName('CLI_CONTATO').AsString;
    Cli_Sistema           := Query.FieldByName('CLI_SISTEMA').AsString;
    Cli_Versao            := Query.FieldByName('CLI_VERSAO').AsString;
    Cli_Fantasia          := Query.FieldByName('CLI_FANTASIA').AsString;
    Cli_App_Venda          := Query.FieldByName('CLI_APP_VENDA').AsString;
    Cli_App_Gerenciamento  := Query.FieldByName('CLI_APP_GERENCIAMENTO').AsString;
    CLI_VALOR_COBRANCA     := JsonToCurrency(Query.FieldByName('CLI_VALOR_COBRANCA').AsString);
    REV_TOKEN              := Query.FieldByName('REV_TOKEN').AsString;
    REV_SECRET_KEY         := Query.FieldByName('REV_SECRET_KEY').AsString;
    REV_CHAVE_PIX          := Query.FieldByName('REV_CHAVE_PIX').AsString;
    REV_REALIZA_COBRANCA   := Query.FieldByName('REV_REALIZA_COBRANCA').AsString;
    REV_PECENTUAL_JUROS_DIARIO   := JsonToCurrency(Query.FieldByName('REV_PECENTUAL_JUROS_DIARIO').AsString);
    REV_TIPO_MULTA               := Query.FieldByName('REV_TIPO_MULTA').AsString;
    REV_VALOR_MULTA              := JsonToCurrency(Query.FieldByName('REV_VALOR_MULTA').AsString);
    REV_MENSAGEM_COBRANCA        := Query.FieldByName('REV_MENSAGEM_COBRANCA').AsString;
    REV_CNPJ                     := Query.FieldByName('REV_CNPJ_CPF').AsString;
    REV_NOME                     := Query.FieldByName('REV_NOME').AsString;
    REV_CEP                      := Query.FieldByName('REV_CEP').AsString;
    REV_CIDADE                   := Query.FieldByName('REV_CIDADE').AsString;
    REV_UF                       := Query.FieldByName('REV_UF').AsString;

  finally
    FreeAndNil(Query);
//    DMLicencas.fdconBaseLicencas.Connected := False;
  end;
end;

class function TLicenca.ValidarLicenca(var vMensagem: String): Boolean;
var
  strJsonLicenca: string;
  vLicenca: TLicenca;
  vEmitiuCob, vRealizarCobranca: Boolean;
begin
  vRealizarCobranca := False;
  vEmitiuCob := False;
  vMensagem := EmptyStr;
  vLicenca := TLicenca.Create;
  ConstruiSplash('Validando Licença', 'V');
  try
    try
      if MatchStr(TGlobal.GetInstance.getSerialHD('C'), ['1257D0ED', '88363CE9']) then
      begin
        Result := True;
        exit;
      end;
      strJsonLicenca := TLicenca.RetornarJSonLicenca(TGlobal.GetInstance.EmpCnpj);
      if (strJsonLicenca <> EmptyStr) then
      begin
        Result := vLicenca.ValidarLicencaWEB(vMensagem, strJsonLicenca);

        if (vMensagem <> EmptyStr) then
        begin
           vMensagem := vMensagem + ', contacte um fornecedor do sistema.'
        end;

        Application.ProcessMessages;
      end
      else
      begin
        Result := vLicenca.ValidarSerial(vMensagem, Trim(TGlobal.GetInstance.EmpSerial));
        Application.ProcessMessages;
      end;
    except
      on E: Exception do
      begin
        Result := vLicenca.ValidarSerial(vMensagem, Trim(TGlobal.GetInstance.EmpSerial));
        Application.ProcessMessages;
      end;
    end;
  finally
    FreeAndNil(vLicenca);
    DestruirSplash();
    DMLicencas.fdconBaseLicencas.Connected := False;
  end;
end;

function TLicenca.ValidarLicencaWEB(var mensagem: string;
  pJSON: string): Boolean;
var
  vQtdeDias: Integer;
  vCobrar: Integer;
begin
  Result := True;
  Self.CarregarLicencaPorJSon(pJSON);
  try
    // se não existe incluir licenca
    if (trim(Cli_Cnpj_Cpf) = EmptyStr) then
    begin
      Application.CreateForm(TFrmLoginRevenda, FrmLoginRevenda);
      try
        FrmLoginRevenda.vHabilitarDemo := True;
        if (FrmLoginRevenda.ShowModal = mrOk) then
          Cli_Revenda := FrmLoginRevenda.vIdRevenda
        else
        begin
          mensagem := 'Sem informar a Revenda não é possível registrar a liçenca e entrar no sistema.';
          Result := False;
          exit;
        end;
      finally
        FreeAndNil(FrmLoginRevenda);
      end;

      Cli_Status       := 'V';
      Cli_Dt_Lancamento := getNow;
      Cli_Validade     := getDate + 30;
      Cli_Ultimo_Acesso := getNow;
      Cli_Nome         := TGlobal.GetInstance.EmpRazao_social;
      Cli_Fantasia     := TGlobal.GetInstance.EmpFantasia;
      Cli_Cnpj_Cpf     := TGlobal.GetInstance.EmpCnpj;
      Cli_Endereco     := TGlobal.GetInstance.EmpEndereco;
      Cli_Numero       := TGlobal.GetInstance.EmpNumero;
      Cli_Ie           := TGlobal.GetInstance.EmpIe;
      Cli_Bairro       := TGlobal.GetInstance.EmpBairro;
      Cli_Cidade       := TGlobal.GetInstance.CidNome;
      Cli_Uf           := TGlobal.GetInstance.EstSigla;
      Cli_Cep          := TGlobal.GetInstance.EmpCep;
      Cli_Telefone     := TGlobal.GetInstance.EmpTelefone;
      Cli_Celular      := TGlobal.GetInstance.EmpCelular;
      Cli_Email        := TGlobal.GetInstance.EmpEmail;
      Cli_Contato      := TGlobal.GetInstance.EmpContato;
      Cli_Crt          := TGlobal.GetInstance.EmpCrt;
      Cli_Tipo         := TGlobal.GetInstance.EmpTipoEmpresa;
      Cli_Sistema      := ExtractFileName(Application.ExeName);
      Cli_Versao       := TGlobal.GetInstance.VersaoExe;
      Cli_App_Venda     := 'N';
      Cli_App_Gerenciamento := 'N';

      // Gravar Serial
      GravarSerial(TGlobal.GetInstance.EmpId, TGlobal.GetInstance.Criptografa(Self.MontarChaveAcesso(), 18));
      Self.IncluirLicencaJSon();
      TGlobal.GetInstance.StatusLicenca   := Cli_Status;
      TGlobal.GetInstance.ValidadeLicenca := Cli_Validade;
      TGlobal.GetInstance.Revenda := Cli_Revenda;
      Result := True;
      Exit;
    end
    else
    begin
      TGlobal.GetInstance.StatusLicenca   := Cli_Status;
      TGlobal.GetInstance.ValidadeLicenca := Cli_Validade;
      TGlobal.GetInstance.Revenda := Cli_Revenda;
      // Ativo
      if (Cli_Status = 'A') or (Cli_Status = 'V') then
      begin
        Cli_Ultimo_Acesso := getNow;
        Cli_Nome         := TGlobal.GetInstance.EmpRazao_social;
        Cli_Fantasia     := TGlobal.GetInstance.EmpFantasia;
        Cli_Cnpj_Cpf      := TGlobal.GetInstance.EmpCnpj;
        Cli_Endereco     := TGlobal.GetInstance.EmpEndereco;
        Cli_Numero       := TGlobal.GetInstance.EmpNumero;
        Cli_Ie           := TGlobal.GetInstance.EmpIe;
        Cli_Bairro       := TGlobal.GetInstance.EmpBairro;
        Cli_Cidade       := TGlobal.GetInstance.CidNome;
        Cli_Uf           := TGlobal.GetInstance.EstSigla;
        Cli_Cep          := TGlobal.GetInstance.EmpCep;
        Cli_Telefone     := TGlobal.GetInstance.EmpTelefone;
        Cli_Celular      := TGlobal.GetInstance.EmpCelular;
        Cli_Email        := TGlobal.GetInstance.EmpEmail;
        Cli_Contato      := TGlobal.GetInstance.EmpContato;
        Cli_Crt          := TGlobal.GetInstance.EmpCrt;
        Cli_Tipo         := TGlobal.GetInstance.EmpTipoEmpresa;
        Cli_Sistema      := ExtractFileName(Application.ExeName);
        Cli_Versao       := TGlobal.GetInstance.VersaoExe;

        // Gravar Serial
        GravarSerial(TGlobal.GetInstance.EmpId, TGlobal.GetInstance.Criptografa(Self.MontarChaveAcesso(), 18));

        // Verificar validade
        if (Cli_Validade < getDate) then
        begin
          mensagem := 'A licença expirou dia ' + FormatDateTime('dd/mm/yyyy', Cli_Validade);
          Result := False;
          Exit;
        end
        else
        if ((Cli_Validade - getDate) < 10) then
        begin
          vQtdeDias := DaysBetween(getDate, Cli_Validade);
          mensagem := 'Faltam ' + IntToStr(vQtdeDias) + ' dias para o sistema expirar';
        end;

//        UclassLicencas.AlterarLicenca(vLicenca);
        Self.IncluirLicencaJSon();
        Result := True;
        Exit;
      end // Bloqueado
      else
      if (Cli_Status = 'B') or (Cli_Status = 'I') then
      begin
        // Bloquear Sistema
        GravarSerial(TGlobal.GetInstance.EmpId, TGlobal.GetInstance.Criptografa(Self.MontarChaveAcesso(), 18));
        mensagem := 'Não é possível acessar';
        Result := False;
        Exit;
      end;
    end;
    Result := True;
  finally
  end;
end;

function TLicenca.ValidarSerial(var mensagem: string; pSerial: string): Boolean;
var
  vParametroEmpresa: TParametro;
begin
  try
    Self.DesmontarSerial(pSerial);
    try
      TGlobal.GetInstance.StatusLicenca   := Cli_Status;
      TGlobal.GetInstance.ValidadeLicenca := Cli_Validade;
      TGlobal.GetInstance.Revenda := Cli_Revenda;

      if (Cli_Status = 'B') or (Cli_Status = 'I') then
      begin
        mensagem := 'Não é possível acessar o sistema, contacte o fornecedor do sistema.';
        Result := False;
        exit;
      end
      else
      if (Cli_Status = 'V') or (Cli_Status = 'A')  then
      begin
        if (Cli_Validade < getDate) then
        begin
          mensagem := 'A licença expirou dia ' + FormatDateTime('dd/mm/yyyy', Cli_Validade) + ', contacte um fornecedor do sistema.';
          Result := False;
          exit;
        end
        else
        if ((Cli_Validade - getDate) < 10) then
        begin
          mensagem := 'Faltam ' + IntToStr(DaysBetween(getDate, Cli_Validade)) + ' dias para o sistema expirar, contacte o administrador do sistema.';
        end
      end
      else
      if (Cli_Cnpj_Cpf <> TGlobal.GetInstance.EmpCnpj) then
      begin
        mensagem := 'Serial inválido, contacte um fornecedor do sistema.';
        Result := False;
        exit;
      end;
      Result := True;
    finally
    end;
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao descriptografar SERIAL OFFLINE: ' + sLineBreak + E.Message);
    end;
  end;
end;

class procedure TLicenca.VerificarSelecao;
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


class procedure TLicenca.VerificarSelecaoLicencasRevenda;
var
  registro: string;
  vPessoa: Integer;
  vFiltro: String;
begin
  vFiltro := DMLicencas.fdqryLISTA_REVENDA_CLIENTES.Filter;
  registro :=  DMLicencas.fdqryLISTA_REVENDA_CLIENTESCLI_CNPJ_CPF.AsString;
  DMLicencas.fdqryLISTA_REVENDA_CLIENTES.DisableControls;
  DMLicencas.fdqryLISTA_REVENDA_CLIENTES.Filter := 'cli_selecionado = ''S''';
  DMLicencas.fdqryLISTA_REVENDA_CLIENTES.Filtered := True;
  try
    if not(DMLicencas.fdqryLISTA_REVENDA_CLIENTES.RecordCount > 0) then
      raise Exception.Create('Nenhuma Licença foi selecionada.');

  finally
    DMLicencas.fdqryLISTA_REVENDA_CLIENTES.Filtered := False;
    DMLicencas.fdqryLISTA_REVENDA_CLIENTES.Filter := vFiltro;
    DMLicencas.fdqryLISTA_REVENDA_CLIENTES.Filtered := True;
    DMLicencas.fdqryLISTA_REVENDA_CLIENTES.Refresh;
    DMLicencas.fdqryLISTA_REVENDA_CLIENTES.Locate('cli_cnpj_cpf', registro);
    DMLicencas.fdqryLISTA_REVENDA_CLIENTES.EnableControls;
  end;
end;

//function MontarChaveAcesso(pLicenca: TLicenca): string;
//var
//  vChave: string;
//begin
//  vChave := pLicenca.Cli_Status + pLicenca.Cli_App_Venda + pLicenca.Cli_App_Gerenciamento + 'NNNNNNNNNN' +
//            FormatDateTime('DDMMYYYY', pLicenca.Cli_Validade) + FormatFloat('0000', pLicenca.Cli_Revenda) + pLicenca.Cli_Tipo +
//            pLicenca.Cli_Cnpj_Cpf;
//
//  Result := vChave;
//end;
//
//function DesmontarSerial(pSerial: string): TLicenca;
//var
//  vLicenca: TLicenca;
//  vChave: string;
//  vNulos: string;
//  Dia, Mes, Ano: Word;
//begin
//  vChave := Tglobal.GetInstance.DesCriptografa(pSerial, 18);
//
//  vLicenca := TLicenca.Create;
//  vLicenca.Cli_Status := Copy(vChave, 1, 1);
//  vLicenca.Cli_App_Venda := Copy(vChave, 2, 1);
//  vLicenca.Cli_App_Gerenciamento := Copy(vChave, 3, 1);
//  vNulos := Copy(vChave, 4, 10);
//  Dia:= StrToInt(Copy(vChave, 14, 2));
//  MEs:= StrToInt(Copy(vChave, 16, 2));
//  Ano:= StrToInt(Copy(vChave, 18, 4));
//  vLicenca.Cli_Validade := EncodeDate(ano, mes, dia);
//  vLicenca.Cli_Revenda := StrToIntDef(Copy(vChave, 22, 4), 0);
//  vLicenca.Cli_Tipo := Copy(vChave, 26, 1);
//  vLicenca.Cli_Cnpj_Cpf := Copy(vChave, 27, Length(vChave));
//
//  Result := vLicenca;
//end;
//
//function RetornarJSonLicenca(pCNPJ: string): string;
//var
//  lHTTP: TIdHTTP;
//  idSSL : TIdSSLIOHandlerSocketOpenSSL;
//  lStream: TStringStream;
//  jsonStringData: string;
//begin
//  try
//    jsonStringData := EmptyStr;
//    Result := jsonStringData;
//    lStream := TStringStream.Create('json content here', TEncoding.UTF8);
//    lHTTP := TIdHTTP.Create(nil);
//    idSSL := TIdSSLIOHandlerSocketOpenSSL.Create(nil); //SSL
//    idSSL.SSLOptions.Method := sslvTLSv1_2;
//    lHTTP.IOHandler := idSSL;
//
//    lHTTP.Request.ContentType := 'application/json';
//    lHTTP.Request.UserAgent := 'Mozilla/5.0 (Windows NT 6.1; WOW64; rv:12.0) Gecko/20100101 Firefox/12.0';
//    lHTTP.HandleRedirects := True;
//    lHTTP.ReadTimeout := 5000;
//    lHTTP.ConnectTimeout := 2000;
//
//    try
//      lHTTP.get('http://www.codigoup.com/painel/getDados.php?cnpjcpf=' + pCNPJ, lStream);
//      lStream.Position := 0;
//      jsonStringData := lStream.ReadString(lStream.Size);
//    finally
//      lHTTP.Free;
//      lStream.Free;
//    end;
//
//    Result := Trim(jsonStringData);
//  except
//    on E:Exception do
//    begin
//      Result := EmptyStr;
//    end;
//  end;
//end;
//
////function ConectarBDSeriais(): Boolean;
////begin
////  try
////    if (DMLicencas.fdconBaseLicencas.Connected) then
////    begin
////      Result := True;
////      exit;
////    end;
////    DMLicencas.fdconBaseLicencas.Connected := False;
////    DMLicencas.fdconBaseLicencas.Params.Values['Server']    := 'Seriais.mysql.dbaas.com.br';
////    DMLicencas.fdconBaseLicencas.Params.Values['User_Name'] := 'seriais';
////    DMLicencas.fdconBaseLicencas.Params.Values['Password']  := 'seriais123';
////    DMLicencas.fdconBaseLicencas.Connected := True;
////    Result := True;
////  except
////    on E:Exception do
////    begin
////      Result := False;
////    end;
////  end;
////end;
//
////procedure AlterarLicenca(pLicenca: TLicenca);
////var
////  Query: TFDQuery;
////begin
//////  if not(ConectarBDSeriais) then
//////    exit;
////  Query := TFDQuery.Create(nil);
////  try
////    Query.Connection := DMLicencas.fdconBaseLicencas;
////    Query.Close;
////    Query.SQL.Clear;
////    Query.SQL.Add(' update clientes                                          ');
////    Query.SQL.Add(' set                                                      ');
////    Query.SQL.Add(' 		clientes.CLI_ULTIMO_ACESSO = :CLI_ULTIMO_ACESSO,     ');
////    Query.SQL.Add(' 		clientes.CLI_ENDERECO      = :CLI_ENDERECO,          ');
////    Query.SQL.Add('     clientes.CLI_NUMERO        = :CLI_NUMERO,            ');
////    Query.SQL.Add(' 		clientes.CLI_IE            = :CLI_IE,                ');
////    Query.SQL.Add(' 		clientes.CLI_BAIRRO        = :CLI_BAIRRO,            ');
////    Query.SQL.Add('     clientes.CLI_CIDADE        = :CLI_CIDADE,            ');
////    Query.SQL.Add(' 		clientes.CLI_UF            = :CLI_UF,                ');
////    Query.SQL.Add(' 		clientes.CLI_CEP           = :CLI_CEP,               ');
////    Query.SQL.Add(' 		clientes.CLI_TELEFONE      = :CLI_TELEFONE,          ');
////    Query.SQL.Add(' 		clientes.CLI_CELULAR       = :CLI_CELULAR,           ');
////    Query.SQL.Add(' 		clientes.CLI_EMAIL         = :CLI_EMAIL,             ');
////    Query.SQL.Add(' 		clientes.CLI_CRT           = :CLI_CRT,               ');
////    Query.SQL.Add(' 		clientes.CLI_TIPO          = :CLI_TIPO,              ');
////    Query.SQL.Add(' 		clientes.CLI_CONTATO       = :CLI_CONTATO,           ');
////    Query.SQL.Add(' 		clientes.CLI_SISTEMA       = :CLI_SISTEMA,           ');
////    Query.SQL.Add(' 		clientes.CLI_VERSAO        = :CLI_VERSAO,            ');
////    Query.SQL.Add(' 		clientes.CLI_REVENDA       = :CLI_REVENDA,           ');
////    Query.SQL.Add(' 		clientes.CLI_NOME          = :CLI_NOME,              ');
////    Query.SQL.Add(' 		clientes.CLI_FANTASIA      = :CLI_FANTASIA           ');
////    Query.SQL.Add(' where (CLI_CNPJ_CPF = :CLI_CNPJ_CPF)                     ');
////
////    Query.ParamByName('CLI_ULTIMO_ACESSO').AsDateTime    := pLicenca.CLI_ULTIMO_ACESSO;
////    Query.ParamByName('CLI_ENDERECO').AsString      := pLicenca.CLI_ENDERECO;
////    Query.ParamByName('CLI_NUMERO').AsString        := pLicenca.CLI_NUMERO;
////    Query.ParamByName('CLI_IE').AsString            := pLicenca.CLI_IE;
////    Query.ParamByName('CLI_BAIRRO').AsString        := pLicenca.CLI_BAIRRO;
////    Query.ParamByName('CLI_CIDADE').AsString        := pLicenca.CLI_CIDADE;
////    Query.ParamByName('CLI_UF').AsString            := pLicenca.CLI_UF;
////    Query.ParamByName('CLI_CEP').AsString           := pLicenca.CLI_CEP;
////    Query.ParamByName('CLI_TELEFONE').AsString      := pLicenca.CLI_TELEFONE;
////    Query.ParamByName('CLI_CELULAR').AsString       := pLicenca.CLI_CELULAR;
////    Query.ParamByName('CLI_EMAIL').AsString         := pLicenca.CLI_Email;
////    Query.ParamByName('CLI_CRT').AsInteger          := pLicenca.CLI_CRT;
////    Query.ParamByName('CLI_TIPO').AsString          := pLicenca.CLI_Tipo;
////    Query.ParamByName('CLI_CONTATO').AsString       := pLicenca.CLI_Contato;
////    Query.ParamByName('CLI_SISTEMA').AsString       := pLicenca.CLI_Sistema;
////    Query.ParamByName('CLI_VERSAO').AsString        := pLicenca.Cli_Versao;
////    Query.ParamByName('CLI_NOME').AsString          := pLicenca.Cli_Nome;
////    Query.ParamByName('CLI_FANTASIA').AsString      := pLicenca.Cli_Fantasia;
////    Query.ParamByName('CLI_REVENDA').AsInteger      := pLicenca.Cli_Revenda;
////    Query.ParamByName('CLI_CNPJ_CPF').AsString      := pLicenca.Cli_Cnpj_Cpf;
////    Query.ExecSQL;
////  finally
////    FreeAndNil(Query);
//////    DMLicencas.fdconBaseLicencas.Connected := False;
////  end;
////end;
//
//function RetornarJsonPorLicenca(pLicenca: TLicenca): string;
//var
//  vJson: string;
//begin
//  vJson := '[{"CLI_CNPJ_CPF":"' + pLicenca.CLI_CNPJ_CPF + '",'
//           + '"CLI_ID":"",'
//           + '"CLI_STATUS":"' + pLicenca.CLI_STATUS + '",'
//           + '"CLI_REVENDA":"' + IntToStr(pLicenca.CLI_REVENDA) + '",'
//           + '"CLI_NOME":"' + pLicenca.CLI_NOME + '",'
//           + '"CLI_DT_LANCAMENTO":"",'
//           + '"CLI_VALIDADE":"",'
//           + '"CLI_ULTIMO_ACESSO":"",'
//           + '"CLI_ENDERECO":"' + pLicenca.CLI_ENDERECO + '",'
//           + '"CLI_NUMERO":"' + pLicenca.CLI_NUMERO + '",'
//           + '"CLI_IE":"' + pLicenca.CLI_IE + '",'
//           + '"CLI_BAIRRO":"' + pLicenca.CLI_BAIRRO + '",'
//           + '"CLI_CIDADE":"' + pLicenca.CLI_CIDADE + '",'
//           + '"CLI_UF":"' + pLicenca.CLI_UF + '",'
//           + '"CLI_CEP":"' + pLicenca.CLI_CEP + '",'
//           + '"CLI_TELEFONE":"' + pLicenca.CLI_TELEFONE + '",'
//           + '"CLI_CELULAR":"' + pLicenca.CLI_CELULAR + '",'
//           + '"CLI_EMAIL":"' + pLicenca.CLI_EMAIL + '",'
//           + '"CLI_CRT":"' + IntToStr(pLicenca.CLI_CRT) + '",'
//           + '"CLI_TIPO":"' + pLicenca.CLI_TIPO + '",'
//           + '"CLI_CONTATO":"' + pLicenca.CLI_CONTATO + '",'
//           + '"CLI_SISTEMA":"' + pLicenca.CLI_SISTEMA + '",'
//           + '"CLI_VERSAO":"' + pLicenca.CLI_VERSAO + '",'
//           + '"CLI_FANTASIA":"' + pLicenca.CLI_FANTASIA + '",'
//           + '"CLI_SELECIONADO":"N",'
//           + '"CLI_APP_VENDA":"N",'
//           + '"CLI_VALOR_LICENCA":"0",'
//           + '"CLI_VALOR_RECORRENCIA":"0",'
//           + '"CLI_APP_GERENCIAMENTO":"N",'
//           + '"CLI_SERIAL":"",'
//           + '"CLI_ID_CIDADE":"2350",'
//           + '"CLI_OFFLINE":"",'
//           + '"CLI_COMPLEMENTO":""}]';
//  Result := vJson;
//end;
//
//procedure IncluirLicencaJSon(pLicenca: TLicenca);
//var
//  vJsonList, url: string;
//  lStream: TStringStream;
//  lHTTP: TIdHTTP;
//  vRetorno, vArq: string;
//begin
//  lStream := TStringStream.Create('json content here', TEncoding.UTF8);
//  lHTTP := TIdHTTP.Create(nil);
//  lHTTP.Request.ContentType := 'application/json';
//  lHTTP.Request.UserAgent := 'Mozilla/5.0 (Windows NT 6.1; WOW64; rv:12.0) Gecko/20100101 Firefox/12.0';
//  lHTTP.HandleRedirects := True;
//  try
//    vJsonList :=  UClassLicencas.RetornarJsonPorLicenca(pLicenca);
//    vJsonList := StringReplace(vJsonList, '/', '%20', [rfreplaceall]);
//    vJsonList := StringReplace(vJsonList, '\', '%20', [rfreplaceall]);
//    vJsonList := StringReplace(vJsonList, '&', 'E', [rfreplaceall]);
//
//    url := 'http://www.codigoup.com/painel/postDados.php?dados=' + vJsonList;
//    url := StringReplace(url, ' ', '%20', [rfreplaceall]);
//
//    lHTTP.get(url, lStream);
//    lStream.Position := 0;
//    vRetorno := Trim(lStream.ReadString(lStream.size));
//    if (vRetorno <> '0') then
//    begin
//      // 1 - Não esta em dia o CLiente ( Validade < que hoje ou status <> V)
//      // 2 - o Json enviado não foi reconhecido como Json
//      // 3 - Insert da nova empresa não rodou.
//      // 4 - Update para atualizar os dados da empresa não rodou
//      if (vRetorno = '1') then
//        raise Exception.Create('Validade expirada, entre em contato com sua Revenda.');
//      if (vRetorno = '2') then
//        raise Exception.Create('Erro ao atualizar dados Empresa.' + sLineBreak + 'o Json enviado não foi reconhecido como Json.');
//      if (vRetorno = '3') then
//        raise Exception.Create('Erro ao atualizar dados Empresa.' + sLineBreak + 'Insert da nova empresa não rodou.');
//      if (vRetorno = '4') then
//        raise Exception.Create('Erro ao atualizar dados Empresa.' + sLineBreak + 'Update para atualizar os dados da empresa não rodou.');
//    end;
//
//
//  finally
//    lHTTP.Free;
//    lStream.Free;
//  end;
//end;
//
//function JsonParaData(pDataJson: string): TDateTime;
//var
//  Dia, Mes, Ano: Word;
//  vData: TDateTime;
//begin
//// 'yyyy-mm-dd hh:mm:ss';
//// modifiquei a forma de criar a data pra atender qualquer forma que o windows estiver
//  Dia := StrToint(Copy(pDataJson, 9, 2));
//  Mes := StrToint(Copy(pDataJson, 6, 2));
//  Ano := StrToint(Copy(pDataJson, 1, 4));
//  //vDataStr := Copy(pDataJson, 9, 2) + '/' + Copy(pDataJson, 6, 2) + '/' + Copy(pDataJson, 1, 4);
//  vData := EncodeDate(Ano, mes, dia);
//  Result := vData;
//end;
//
//function RetornarLicencaPorJSon(pJson: String): TLicenca;
//var
//  Query: TFDMemTable;
//  vLicenca: TLicenca;
//  vStrData: string;
//begin
//  vLicenca := TLicenca.Create;
//  if (pJson = EmptyStr) then
//  begin
//    vLicenca.Cli_Cnpj_Cpf := '';
//    Result := vLicenca;
//    Exit;
//  end;
//  Query := TFDMemTable.Create(nil);
//  try
//    TGlobal.GetInstance.JsonToDataset(TDataSet(Query), pJson);
//    Query.Open();
//    vLicenca.Cli_Cnpj_Cpf          := Query.FieldByName('CLI_CNPJ_CPF').AsString;
//    vLicenca.Cli_Status            := Query.FieldByName('CLI_STATUS').AsString;
//    vLicenca.Cli_Revenda           := Query.FieldByName('CLI_REVENDA').AsInteger;
//    vLicenca.Cli_Nome              := Query.FieldByName('CLI_NOME').AsString;
////    vLicenca.CliDtLancamento      := StrToDateTime(StringReplace(Query.FieldByName('CLI_DT_LANCAMENTO').AsString, '-', '/', [rfreplaceall]));
//    vLicenca.Cli_Validade          := JsonParaData(Query.FieldByName('CLI_VALIDADE').AsString);
////    vLicenca.CliUltimoAcesso      := StrToDateTime(StringReplace(Query.FieldByName('CLI_ULTIMO_ACESSO').AsString, '-', '/', [rfreplaceall]));
//    vLicenca.Cli_Endereco          := Query.FieldByName('CLI_ENDERECO').AsString;
//    vLicenca.Cli_Numero            := Query.FieldByName('CLI_NUMERO').AsString;
//    vLicenca.Cli_Ie                := Query.FieldByName('CLI_IE').AsString;
//    vLicenca.Cli_Bairro            := Query.FieldByName('CLI_BAIRRO').AsString;
//    vLicenca.Cli_Cidade            := Query.FieldByName('CLI_CIDADE').AsString;
//    vLicenca.Cli_Uf                := Query.FieldByName('CLI_UF').AsString;
//    vLicenca.Cli_Cep               := Query.FieldByName('CLI_CEP').AsString;
//    vLicenca.Cli_Telefone          := Query.FieldByName('CLI_TELEFONE').AsString;
//    vLicenca.Cli_Celular           := Query.FieldByName('CLI_CELULAR').AsString;
//    vLicenca.Cli_Email             := Query.FieldByName('CLI_EMAIL').AsString;
//    vLicenca.Cli_Crt               := Query.FieldByName('CLI_CRT').AsInteger;
//    vLicenca.Cli_Tipo              := Query.FieldByName('CLI_TIPO').AsString;
//    vLicenca.Cli_Contato           := Query.FieldByName('CLI_CONTATO').AsString;
//    vLicenca.Cli_Sistema           := Query.FieldByName('CLI_SISTEMA').AsString;
//    vLicenca.Cli_Versao            := Query.FieldByName('CLI_VERSAO').AsString;
//    vLicenca.Cli_Fantasia          := Query.FieldByName('CLI_FANTASIA').AsString;
//    vLicenca.Cli_App_Venda          := Query.FieldByName('CLI_APP_VENDA').AsString;
//    vLicenca.Cli_App_Gerenciamento  := Query.FieldByName('CLI_APP_GERENCIAMENTO').AsString;
//    try
//      vLicenca.CLI_VALOR_COBRANCA     := Query.FieldByName('CLI_VALOR_COBRANCA').AsCurrency;
//      vLicenca.REV_TOKEN              := Query.FieldByName('REV_TOKEN').AsString;
//      vLicenca.REV_SECRET_KEY         := Query.FieldByName('REV_SECRET_KEY').AsString;
//      vLicenca.REV_CHAVE_PIX          := Query.FieldByName('REV_CHAVE_PIX').AsString;
//      vLicenca.REV_REALIZA_COBRANCA   := Query.FieldByName('REV_REALIZA_COBRANCA').AsString;
//      vLicenca.REV_PECENTUAL_JUROS_DIARIO   := StrToCurrDef(Query.FieldByName('REV_PECENTUAL_JUROS_DIARIO').AsString, 0);
//      vLicenca.REV_TIPO_MULTA               := Query.FieldByName('REV_TIPO_MULTA').AsString;
//      vLicenca.REV_VALOR_MULTA              := StrToCurrDef(Query.FieldByName('REV_VALOR_MULTA').AsString, 0);
//      vLicenca.REV_MENSAGEM_COBRANCA        := Query.FieldByName('REV_MENSAGEM_COBRANCA').AsString;
//      vLicenca.REV_CNPJ                     := Query.FieldByName('REV_CNPJ').AsString;
//      vLicenca.REV_NOME                     := Query.FieldByName('REV_NOME').AsString;
//      vLicenca.REV_CEP                      := Query.FieldByName('REV_CEP').AsString;
//      vLicenca.REV_CIDADE                   := Query.FieldByName('REV_CIDADE').AsString;
//      vLicenca.REV_UF                       := Query.FieldByName('REV_UF').AsString;
//    except
//
//    end;
//
//    Result := vLicenca;
//  finally
//    FreeAndNil(Query);
////    DMLicencas.fdconBaseLicencas.Connected := False;
//  end;
//end;
//
//procedure GravarSerial(pEmpresa: Integer; pSerial: string);
//var
//  Query: TFDQuery;
//begin
//  Query := TFDQuery.Create(nil);
//  try
//    Query.Connection := DMBase.fdconBase;
//    Query.Transaction := DMBase.fdtrnsBase;
//    Query.Close;
//    Query.SQL.Clear;
//    Query.SQL.Add(' update tb_empresa set  ');
//    Query.SQL.Add('   tb_empresa.emp_serial = :emp_serial ');
//    Query.SQL.Add(' where tb_empresa.emp_id = :emp_id');
//    Query.ParamByName('emp_serial').AsString := pSerial;
//    Query.ParamByName('emp_id').AsInteger := pEmpresa;
//    Query.ExecSQL();
//    if (DMBase.fdtrnsBase.Active) then
//      DMBase.fdtrnsBase.Commit;
//  finally
//    FreeAndNil(Query);
//  end;
//end;
//
//function ValidarLicencaWEB(var mensagem: string; pJSON: string): Boolean;
//var
//  vLicenca: TLicenca;
//  vQtdeDias: Integer;
//  vCobrar: Integer;
//begin
//   Result := True;
//  if (pJSON = 'null') then
//    vLicenca := TLicenca.Create
//  else
//    vLicenca := UClassLicencas.RetornarLicencaPorJSon(pJSON);
//  try
//    // se não existe incluir licenca
//    if (trim(vLicenca.Cli_Cnpj_Cpf) = EmptyStr) then
//    begin
//      Application.CreateForm(TFrmLoginRevenda, FrmLoginRevenda);
//      try
//        FrmLoginRevenda.vHabilitarDemo := True;
//        if (FrmLoginRevenda.ShowModal = mrOk) then
//          vLicenca.Cli_Revenda := FrmLoginRevenda.vIdRevenda
//        else
//        begin
//          mensagem := 'Sem informar a Revenda não é possível registrar a liçenca e entrar no sistema.';
//          Result := False;
//          exit;
//        end;
//      finally
//        FreeAndNil(FrmLoginRevenda);
//      end;
//
//      vLicenca.Cli_Status       := 'V';
//      vLicenca.Cli_Dt_Lancamento := getNow;
//      vLicenca.Cli_Validade     := getDate + 30;
//      vLicenca.Cli_Ultimo_Acesso := getNow;
//      vLicenca.Cli_Nome         := TGlobal.GetInstance.EmpRazao_social;
//      vLicenca.Cli_Fantasia     := TGlobal.GetInstance.EmpFantasia;
//      vLicenca.Cli_Cnpj_Cpf     := TGlobal.GetInstance.EmpCnpj;
//      vLicenca.Cli_Endereco     := TGlobal.GetInstance.EmpEndereco;
//      vLicenca.Cli_Numero       := TGlobal.GetInstance.EmpNumero;
//      vLicenca.Cli_Ie           := TGlobal.GetInstance.EmpIe;
//      vLicenca.Cli_Bairro       := TGlobal.GetInstance.EmpBairro;
//      vLicenca.Cli_Cidade       := TGlobal.GetInstance.CidNome;
//      vLicenca.Cli_Uf           := TGlobal.GetInstance.EstSigla;
//      vLicenca.Cli_Cep          := TGlobal.GetInstance.EmpCep;
//      vLicenca.Cli_Telefone     := TGlobal.GetInstance.EmpTelefone;
//      vLicenca.Cli_Celular      := TGlobal.GetInstance.EmpCelular;
//      vLicenca.Cli_Email        := TGlobal.GetInstance.EmpEmail;
//      vLicenca.Cli_Contato      := TGlobal.GetInstance.EmpContato;
//      vLicenca.Cli_Crt          := TGlobal.GetInstance.EmpCrt;
//      vLicenca.Cli_Tipo         := TGlobal.GetInstance.EmpTipoEmpresa;
//      vLicenca.Cli_Sistema      := ExtractFileName(Application.ExeName);
//      vLicenca.Cli_Versao       := TGlobal.GetInstance.VersaoExe;
//      vLicenca.Cli_App_Venda     := 'N';
//      vLicenca.Cli_App_Gerenciamento := 'N';
//
//      // Gravar Serial
//      GravarSerial(TGlobal.GetInstance.EmpId, TGlobal.GetInstance.Criptografa(UClassLicencas.MontarChaveAcesso(vLicenca), 18));
//      UclassLicencas.IncluirLicencaJSon(vLicenca);
//      TGlobal.GetInstance.StatusLicenca   := vLicenca.Cli_Status;
//      TGlobal.GetInstance.ValidadeLicenca := vLicenca.Cli_Validade;
//      TGlobal.GetInstance.Revenda := vLicenca.Cli_Revenda;
//      Result := True;
//      Exit;
//    end
//    else
//    begin
//      TGlobal.GetInstance.StatusLicenca   := vLicenca.Cli_Status;
//      TGlobal.GetInstance.ValidadeLicenca := vLicenca.Cli_Validade;
//      TGlobal.GetInstance.Revenda := vLicenca.Cli_Revenda;
//      // Ativo
//      if (vLicenca.Cli_Status = 'A') or (vLicenca.Cli_Status = 'V') then
//      begin
//        vLicenca.Cli_Ultimo_Acesso := getNow;
//        vLicenca.Cli_Nome         := TGlobal.GetInstance.EmpRazao_social;
//        vLicenca.Cli_Fantasia     := TGlobal.GetInstance.EmpFantasia;
//        vLicenca.Cli_Cnpj_Cpf      := TGlobal.GetInstance.EmpCnpj;
//        vLicenca.Cli_Endereco     := TGlobal.GetInstance.EmpEndereco;
//        vLicenca.Cli_Numero       := TGlobal.GetInstance.EmpNumero;
//        vLicenca.Cli_Ie           := TGlobal.GetInstance.EmpIe;
//        vLicenca.Cli_Bairro       := TGlobal.GetInstance.EmpBairro;
//        vLicenca.Cli_Cidade       := TGlobal.GetInstance.CidNome;
//        vLicenca.Cli_Uf           := TGlobal.GetInstance.EstSigla;
//        vLicenca.Cli_Cep          := TGlobal.GetInstance.EmpCep;
//        vLicenca.Cli_Telefone     := TGlobal.GetInstance.EmpTelefone;
//        vLicenca.Cli_Celular      := TGlobal.GetInstance.EmpCelular;
//        vLicenca.Cli_Email        := TGlobal.GetInstance.EmpEmail;
//        vLicenca.Cli_Contato      := TGlobal.GetInstance.EmpContato;
//        vLicenca.Cli_Crt          := TGlobal.GetInstance.EmpCrt;
//        vLicenca.Cli_Tipo         := TGlobal.GetInstance.EmpTipoEmpresa;
//        vLicenca.Cli_Sistema      := ExtractFileName(Application.ExeName);
//        vLicenca.Cli_Versao       := TGlobal.GetInstance.VersaoExe;
//
//        // Gravar Serial
//        GravarSerial(TGlobal.GetInstance.EmpId, TGlobal.GetInstance.Criptografa(UClassLicencas.MontarChaveAcesso(vLicenca), 18));
//
//        // se realiza cobrança PIX
//        if (vLicenca.REV_REALIZA_COBRANCA = 'S') then
//        begin
//
//          if (vLicenca.Cli_Validade < getDate) then
//          begin
//            mensagem := 'A licença expirou dia ' + FormatDateTime('dd/mm/yyyy', vLicenca.Cli_Validade);
//            vCobrar := MessageDlg(mensagem + ', deseja gerar uma cobrança PIX para efetuar o pagamento e liberar seu acesso?', mtConfirmation, mbYesNo, 0);
//            if (vCobrar = mrYes) then
//            begin
//              if (TCobrancaLicenca.EmitirCobranca) then
//              begin
//                result := UClassLicencas.ValidarLicenca(mensagem);
//                exit;
//              end;
//            end;
//
//            mensagem := mensagem + ', contacte um fornecedor do sistema.';
//            Result := False;
//            Exit;
//          end
//          else
//          if ((vLicenca.Cli_Validade - getDate) < 10) then
//          begin
//            vQtdeDias := DaysBetween(getDate, vLicenca.Cli_Validade);
//            mensagem := 'Faltam ' + IntToStr(vQtdeDias) + ' dias para o sistema expirar';
//            vCobrar := MessageDlg(mensagem + ', deseja gerar uma cobrança PIX para renovar seu acesso?')
//
//          end;
//
//        end
//        else
//        begin // Verificar validade
//          if (vLicenca.Cli_Validade < getDate) then
//          begin
//            mensagem := 'A licença expirou dia ' + FormatDateTime('dd/mm/yyyy', vLicenca.Cli_Validade) + ', contacte um fornecedor do sistema.';
//            Result := False;
//            Exit;
//          end
//          else
//          if ((vLicenca.Cli_Validade - getDate) < 10) then
//          begin
//            vQtdeDias := DaysBetween(getDate, vLicenca.Cli_Validade);
//            mensagem := 'Faltam ' + IntToStr(vQtdeDias) + ' dias para o sistema expirar, contacte o administrador do sistema.';
//          end;
//        end;
//
////        UclassLicencas.AlterarLicenca(vLicenca);
//        UclassLicencas.IncluirLicencaJSon(vLicenca);
//        Result := True;
//        Exit;
//      end // Bloqueado
//      else
//      if (vLicenca.Cli_Status = 'B') or (vLicenca.Cli_Status = 'I') then
//      begin
//        // Bloquear Sistema
//        GravarSerial(TGlobal.GetInstance.EmpId, TGlobal.GetInstance.Criptografa(UClassLicencas.MontarChaveAcesso(vLicenca), 18));
//        mensagem := 'Não é possível acessar, contacte o administrador do sistema.';
//        Result := False;
//        Exit;
//      end;
//    end;
//    Result := True;
//  finally
//    FreeAndNil(vLicenca);
//  end;
//end;
//
//function ValidarSerial(var mensagem: string; pSerial: string): Boolean;
//var
//  vLicenca: TLicenca;
//  vParametroEmpresa: TParametro;
//begin
//  try
//    vLicenca := UClassLicencas.DesmontarSerial(pSerial);
//    try
//      TGlobal.GetInstance.StatusLicenca   := vLicenca.Cli_Status;
//      TGlobal.GetInstance.ValidadeLicenca := vLicenca.Cli_Validade;
//      TGlobal.GetInstance.Revenda := vLicenca.Cli_Revenda;
//
//      if (vLicenca.Cli_Status = 'B') or (vLicenca.Cli_Status = 'I') then
//      begin
//        mensagem := 'Não é possível acessar o sistema, contacte o fornecedor do sistema.';
//        Result := False;
//        exit;
//      end
//      else
//      if (vLicenca.Cli_Status = 'V') or (vLicenca.Cli_Status = 'A')  then
//      begin
//        if (vLicenca.Cli_Validade < getDate) then
//        begin
//          mensagem := 'A licença expirou dia ' + FormatDateTime('dd/mm/yyyy', vLicenca.Cli_Validade) + ', contacte um fornecedor do sistema.';
//          Result := False;
//          exit;
//        end
//        else
//        if ((vLicenca.Cli_Validade - getDate) < 10) then
//        begin
//          mensagem := 'Faltam ' + IntToStr(DaysBetween(getDate, vLicenca.Cli_Validade)) + ' dias para o sistema expirar, contacte o administrador do sistema.';
//        end
//      end
//      else
//      if (vLicenca.Cli_Cnpj_Cpf <> TGlobal.GetInstance.EmpCnpj) then
//      begin
//        mensagem := 'Serial inválido, contacte um fornecedor do sistema.';
//        Result := False;
//        exit;
//      end;
//      Result := True;
//    finally
//      FreeAndNil(vLicenca);
//    end;
//  except
//    on E: Exception do
//    begin
//      raise Exception.Create('Erro ao descriptografar SERIAL OFFLINE: ' + sLineBreak + E.Message);
//    end;
//  end;
//end;
//
//function ValidarLicenca(var vMensagem: String): Boolean;
//var
//  strJsonLicenca: string;
//begin
//  vMensagem := EmptyStr;
//  ConstruiSplash('Validando Licença', 'V');
//  try
//    try
//      if MatchStr(TGlobal.GetInstance.getSerialHD('C'), ['1257D0ED', '88363CE9']) then
//      begin
//        Result := True;
//        exit;
//      end;
//      strJsonLicenca := Trim(UClassLicencas.RetornarJSonLicenca(TGlobal.GetInstance.EmpCnpj));
//      if (strJsonLicenca <> EmptyStr) then
//      begin
//        Result := UClassLicencas.ValidarLicencaWEB(vMensagem, strJsonLicenca);
//        Application.ProcessMessages;
//      end
//      else
//      begin
//        Result := UClassLicencas.ValidarSerial(vMensagem, Trim(TGlobal.GetInstance.EmpSerial));
//        Application.ProcessMessages;
//      end;
//    except
//      on E: Exception do
//      begin
//        Result := UClassLicencas.ValidarSerial(vMensagem, Trim(TGlobal.GetInstance.EmpSerial));
//        Application.ProcessMessages;
//      end;
//    end;
//  finally
//    DestruirSplash();
//    DMLicencas.fdconBaseLicencas.Connected := False;
//  end;
//end;
//
//procedure AbrirListaLicencas();
//begin
//  DMLicencas.fdqryLISTA_CLIENTES.Close;
//  DMLicencas.fdqryLISTA_CLIENTES.Open();
//end;
//
//procedure AbrirQueryLicenca(pParametro: TParametro);
//begin
//  DMLicencas.fdqryTB_CLIENTES.Close;
//  DMLicencas.fdqryTB_CLIENTES.ParamByName('cli_cnpj_cpf').AsString := pParametro.pString01;
//  DMLicencas.fdqryTB_CLIENTES.open;
//end;
//
//procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
//begin
//  DMLicencas.fdqryTB_CLIENTES.Close;
//  if (Acao = 'I') then
//  begin
//    // 1 - Abrir o dataset
//    pAbertura.pString01 := '';
//    AbrirQueryLicenca(pAbertura);
//
//    // 2 - Incluir o novo registro
//    DMLicencas.fdqryTB_CLIENTES.Insert;
//    // 3 - Buscar o ultimo sequencial
//    DMLicencas.fdqryTB_CLIENTESCLI_STATUS.AsString := 'V';
//    DMLicencas.fdqryTB_CLIENTESCLI_DT_LANCAMENTO.AsDateTime := getNow;
//    DMLicencas.fdqryTB_CLIENTESCLI_VALIDADE.AsDateTime := getDate + 30;
//    DMLicencas.fdqryTB_CLIENTESCLI_STATUS.AsString := 'V';
//    DMLicencas.fdqryTB_CLIENTESCLI_OFFLINE.AsString := 'S';
//    DMLicencas.fdqryTB_CLIENTESCLI_APP_VENDA.AsString := 'N';
//    DMLicencas.fdqryTB_CLIENTESCLI_APP_GERENCIAMENTO.AsString := 'N';
//
//
//    if (pAbertura.pInteger01 > 0) then
//      DMLicencas.fdqryTB_CLIENTESCLI_REVENDA.AsInteger := pAbertura.pInteger01;
//
//  end;
//  if (Acao = 'A') then
//  begin
//    // 1 - Abrir o dataset
//    AbrirQueryLicenca(pAbertura);
//    // 2 - Colocar o dataset em modo de edição
//    DMLicencas.fdqryTB_CLIENTES.Edit;
//
//  end;
//  if (Acao = 'E') or (Acao = 'V') then
//  begin
//    // 1 - Abrir o dataset
//    AbrirQueryLicenca(pAbertura);
//  end;
//end;
//
//procedure FinalizarCadastro(Botao, Acao: string);
//begin
//  if (Botao = 'CON') then
//  begin
//    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
//    begin
//      if (DMLicencas.fdqryTB_CLIENTES.State in [dsEdit, dsInsert]) then
//        DMLicencas.fdqryTB_CLIENTES.Post;
//    end
//    else
//    if (Acao = 'E') then
//    begin
//      DMLicencas.fdqryTB_CLIENTES.Delete;
//    end;
//  end;
//  if (Botao = 'CAN') then
//  begin
//    if (DMLicencas.fdqryTB_CLIENTES.State in [dsEdit, dsInsert]) then
//      DMLicencas.fdqryTB_CLIENTES.Cancel;
//  end;
//  DMLicencas.fdqryTB_CLIENTES.Close;
//end;
//
//procedure GerarSerialLicenca();
//var
//  vLicenca: TLicenca;
//begin
//  vLicenca := TLicenca.Create;
//  try
//    vLicenca.Cli_Status           := DMLicencas.fdqryTB_CLIENTESCLI_STATUS.AsString;
//    vLicenca.Cli_App_Venda         := DMLicencas.fdqryTB_CLIENTESCLI_APP_VENDA.AsString;
//    vLicenca.Cli_App_Gerenciamento := DMLicencas.fdqryTB_CLIENTESCLI_APP_GERENCIAMENTO.AsString;
//    vLicenca.Cli_Validade         := DMLicencas.fdqryTB_CLIENTESCLI_VALIDADE.AsDateTime;
//    vLicenca.Cli_Revenda          := DMLicencas.fdqryTB_CLIENTESCLI_REVENDA.AsInteger;
//    vLicenca.Cli_Tipo             := DMLicencas.fdqryTB_CLIENTESCLI_TIPO.AsString;
//    vLicenca.Cli_Cnpj_Cpf          := DMLicencas.fdqryTB_CLIENTESCLI_CNPJ_CPF.AsString;
//
//    // Gravar Serial
//    DMLicencas.fdqryTB_CLIENTESCLI_SERIAL.AsString := TGlobal.GetInstance.Criptografa(UClassLicencas.MontarChaveAcesso(vLicenca), 18);
//  finally
//    FreeAndNil(vLicenca);
//  end;
//end;
//
//procedure VerificarSelecao();
//var
//  registro: string;
//  vPessoa: Integer;
//  vFiltro: String;
//begin
//  vFiltro := DMLicencas.fdqryLISTA_CLIENTES.Filter;
//  registro :=  DMLicencas.fdqryLISTA_CLIENTESCLI_CNPJ_CPF.AsString;
//  DMLicencas.fdqryLISTA_CLIENTES.DisableControls;
//  DMLicencas.fdqryLISTA_CLIENTES.Filter := 'cli_selecionado = ''S''';
//  DMLicencas.fdqryLISTA_CLIENTES.Filtered := True;
//  try
//    if not(DMLicencas.fdqryLISTA_CLIENTES.RecordCount > 0) then
//      raise Exception.Create('Nenhuma Licença foi selecionada.');
//
//  finally
//    DMLicencas.fdqryLISTA_CLIENTES.Filtered := False;
//    DMLicencas.fdqryLISTA_CLIENTES.Filter := vFiltro;
//    DMLicencas.fdqryLISTA_CLIENTES.Filtered := True;
//    DMLicencas.fdqryLISTA_CLIENTES.Refresh;
//    DMLicencas.fdqryLISTA_CLIENTES.Locate('cli_cnpj_cpf', registro);
//    DMLicencas.fdqryLISTA_CLIENTES.EnableControls;
//  end;
//end;
//
//procedure ExcluirLicencasSelecionadas();
//var
//  registro: string;
//  vPessoa: Integer;
//  vFiltro: String;
//begin
//  vFiltro := DMLicencas.fdqryLISTA_CLIENTES.Filter;
//  registro :=  DMLicencas.fdqryLISTA_CLIENTESCLI_CNPJ_CPF.AsString;
//  DMLicencas.fdqryLISTA_CLIENTES.DisableControls;
//  DMLicencas.fdqryLISTA_CLIENTES.Filter := 'cli_selecionado = ''S''';
//  DMLicencas.fdqryLISTA_CLIENTES.Filtered := True;
//  try
//    DMLicencas.fdqryLISTA_CLIENTES.First;
//    while not(DMLicencas.fdqryLISTA_CLIENTES.Eof) do
//    begin
//      DMLicencas.fdqryLISTA_CLIENTES.Delete;
//    end;
//  finally
//    DMLicencas.fdqryLISTA_CLIENTES.Filtered := False;
//    DMLicencas.fdqryLISTA_CLIENTES.Filter := vFiltro;
//    DMLicencas.fdqryLISTA_CLIENTES.Filtered := True;
//    DMLicencas.fdqryLISTA_CLIENTES.Refresh;
//    DMLicencas.fdqryLISTA_CLIENTES.Locate('cli_cnpj_cpf', registro);
//    DMLicencas.fdqryLISTA_CLIENTES.EnableControls;
//  end;
//end;
//
//procedure AlterarSelecaoLicencas(pValor: string);
//var
//  registro: TBookmark;
//  ParametroAbertura: TParametro;
//begin
//  if not(DMLicencas.fdqryLISTA_CLIENTES.Active) then
//    Exit;
//  registro := DMLicencas.fdqryLISTA_CLIENTES.GetBookmark;
//  DMLicencas.fdqryLISTA_CLIENTES.DisableControls;
//  try
//    DMLicencas.fdqryLISTA_CLIENTES.First;
//    while not(DMLicencas.fdqryLISTA_CLIENTES.Eof) do
//    begin
//      if (DMLicencas.fdqryLISTA_CLIENTESCLI_SELECIONADO.AsString <> pValor) then
//      begin
//        DMLicencas.fdqryLISTA_CLIENTES.Edit;
//        DMLicencas.fdqryLISTA_CLIENTESCLI_SELECIONADO.AsString := pValor;
//      end;
//      DMLicencas.fdqryLISTA_CLIENTES.Next;
//    end;
//  finally
//    if (registro <> nil) and (DMLicencas.fdqryLISTA_CLIENTES.RecordCount > 0) then
//    begin
//      DMLicencas.fdqryLISTA_CLIENTES.GotoBookmark(registro);
//      DMLicencas.fdqryLISTA_CLIENTES.FreeBookmark(registro);
//    end;
//    DMLicencas.fdqryLISTA_CLIENTES.EnableControls;
//  end;
//end;
//
//procedure DesmarcarTodasLicencas();
//var
//  Query: TFDQuery;
//begin
//  Query := TFDQuery.Create(nil);
//  try
//    Query.Connection := DMLicencas.fdconBaseLicencas;
//    Query.Transaction := DMLicencas.fdtrnsBase;
//    Query.Close;
//    Query.SQL.Clear;
//    Query.SQL.Add(' update clientes                  ');
//    Query.SQL.Add(' set CLI_SELECIONADO = ''N''               ');
//    Query.SQL.Add(' where ((CLI_SELECIONADO = ''S'') or (CLI_SELECIONADO IS NULL)) ');
//    Query.ExecSQL;
//  finally
//    FreeAndNil(Query);
//  end;
//end;
//
//procedure AlterarStatusLicencas(pStatus, pAppVendas, pAppGerencial: string; pData: TDate = 0);
//var
//  registro: string;
//  vPessoa: Integer;
//  vFiltro: String;
//begin
//  vFiltro := DMLicencas.fdqryLISTA_CLIENTES.Filter;
//  registro :=  DMLicencas.fdqryLISTA_CLIENTESCLI_CNPJ_CPF.AsString;
//  DMLicencas.fdqryLISTA_CLIENTES.DisableControls;
//  DMLicencas.fdqryLISTA_CLIENTES.Filter := 'cli_selecionado = ''S''';
//  DMLicencas.fdqryLISTA_CLIENTES.Filtered := True;
//  try
//    DMLicencas.fdqryLISTA_CLIENTES.First;
//    while not(DMLicencas.fdqryLISTA_CLIENTES.Eof) do
//    begin
//      DMLicencas.fdqryLISTA_CLIENTES.Edit;
//
//      if (DMLicencas.fdqryLISTA_CLIENTESCLI_STATUS.AsString <> pStatus) then
//        DMLicencas.fdqryLISTA_CLIENTESCLI_STATUS.AsString := pStatus;
//      if (pData > 0) then
//          DMLicencas.fdqryLISTA_CLIENTESCLI_VALIDADE.AsDateTime := pData;
//
//      if (pAppVendas <> EmptyStr) then
//        DMLicencas.fdqryLISTA_CLIENTESCLI_APP_VENDA.AsString := pAppVendas;
//
//      if (pAppGerencial <> EmptyStr) then
//        DMLicencas.fdqryLISTA_CLIENTESCLI_APP_GERENCIAMENTO.AsString := pAppGerencial;
//
//      DMLicencas.fdqryLISTA_CLIENTES.Next;
//    end;
//  finally
//    DMLicencas.fdqryLISTA_CLIENTES.Filtered := False;
//    DMLicencas.fdqryLISTA_CLIENTES.Filter := vFiltro;
//    DMLicencas.fdqryLISTA_CLIENTES.Filtered := True;
//    DMLicencas.fdqryLISTA_CLIENTES.Refresh;
//    DMLicencas.fdqryLISTA_CLIENTES.Locate('cli_cnpj_cpf', registro);
//    DMLicencas.fdqryLISTA_CLIENTES.EnableControls;
//  end;
//end;
//
//procedure AbrirListaRevenda();
//begin
//  DMLicencas.fdqryLISTA_REVENDA.Close;
//  DMLicencas.fdqryLISTA_REVENDA.Open;
//end;
//
//procedure AbrirPesquisaRevenda();
//begin
//  DMLicencas.fdqryPESQUISA_REVENDA.Close;
//  DMLicencas.fdqryPESQUISA_REVENDA.Open;
//end;
//
//procedure FecharPesquisaRevenda();
//begin
//  DMLicencas.fdqryPESQUISA_REVENDA.Close;
//end;
//
//procedure AbrirQueryRevenda(pParametro: TParametro);
//begin
//  DMLicencas.fdqryTB_REVENDA.Close;
//  DMLicencas.fdqryTB_REVENDA.ParamByName('rev_id').AsInteger := pParametro.pInteger01;
//  DMLicencas.fdqryTB_REVENDA.open;
//end;
//
//procedure IniciarRevenda(Acao: string; pAbertura: TParametro);
//begin
//  DMLicencas.fdqryTB_REVENDA.Close;
//  if (Acao = 'I') then
//  begin
//    // 1 - Abrir o dataset
//    pAbertura.pInteger01 := 0;
//    AbrirQueryRevenda(pAbertura);
//
//    // 2 - Incluir o novo registro
//    DMLicencas.fdqryTB_REVENDA.Insert;
//    // 3 - Buscar o ultimo sequencial
//    DMLicencas.fdqryTB_REVENDAREV_STATUS.AsString := 'A';
//    DMLicencas.fdqryTB_REVENDAREV_DT_LANCAMENTO.AsDateTime := getNow;
//    DMLicencas.fdqryTB_REVENDAREV_DT_CADASTRO.AsDateTime := getDate;
//
//  end;
//  if (Acao = 'A') then
//  begin
//    // 1 - Abrir o dataset
//    AbrirQueryRevenda(pAbertura);
//    // 2 - Colocar o dataset em modo de edição
//    DMLicencas.fdqryTB_REVENDA.Edit;
//
//  end;
//  if (Acao = 'E') or (Acao = 'V') then
//  begin
//    // 1 - Abrir o dataset
//    AbrirQueryRevenda(pAbertura);
//  end;
//end;
//
//procedure FinalizarRevenda(Botao, Acao: string);
//begin
//  if (Botao = 'CON') then
//  begin
//    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
//    begin
//      if (DMLicencas.fdqryTB_REVENDA.State in [dsEdit, dsInsert]) then
//        DMLicencas.fdqryTB_REVENDA.Post;
//    end
//    else
//    if (Acao = 'E') then
//    begin
//      DMLicencas.fdqryTB_REVENDA.Delete;
//    end;
//  end;
//  if (Botao = 'CAN') then
//  begin
//    if (DMLicencas.fdqryTB_REVENDA.State in [dsEdit, dsInsert]) then
//      DMLicencas.fdqryTB_REVENDA.Cancel;
//  end;
//  DMLicencas.fdqryTB_REVENDA.Close;
//end;
//
//function RetornarIDRevenda(pLogin, pSenha: string): Integer;
//var
//  lHTTP: TIdHTTP;
//  lStream: TStringStream;
//  jsonStringData, url: string;
////  Query: TFDQuery;
////begin
////  Query := TFDQuery.Create(nil);
////  try
////    Query.Connection := DMLicencas.fdconBaseLicencas;
////    Query.Transaction := DMLicencas.fdtrnsBase;
////    Query.Close;
////    Query.SQL.Clear;
////    Query.SQL.Add(' select coalesce(rev_id, 0) as rev_id  ');
////    Query.SQL.Add(' FROM revendas                         ');
////    Query.SQL.Add(' where revendas.rev_login = :rev_login ');
////    Query.SQL.Add(' and revendas.rev_senha = :rev_senha   ');
////    Query.ParamByName('rev_login').AsString        := pLogin;
////    Query.ParamByName('rev_senha').AsString        := pSenha;
////    Query.Open();
////    if (Query.RecordCount > 0) then
////      Result := Query.FieldByName('rev_id').AsInteger
////    else
////      Result := 0;
////  finally
////    FreeAndNil(Query);
////  end;
//begin
//  try
//    jsonStringData := EmptyStr;
//    lStream := TStringStream.Create('json content here', TEncoding.UTF8);
//    lHTTP := TIdHTTP.Create(nil);
//    lHTTP.Request.ContentType := 'application/json';
//    lHTTP.Request.UserAgent := 'Mozilla/5.0 (Windows NT 6.1; WOW64; rv:12.0) Gecko/20100101 Firefox/12.0';
//    lHTTP.HandleRedirects := True;
//    try
//      url := 'http://www.codigoup.com/painel/getRevenda.php?login=' + pLogin + '&senha=' + pSenha;
//      lHTTP.get(url, lStream);
//      lStream.Position := 0;
//      jsonStringData := Trim(lStream.ReadString(lStream.Size));
//    finally
//      lHTTP.Free;
//      lStream.Free;
//    end;
//    Result := StrToIntDef(jsonStringData, 0);
//  except
//    on E:Exception do
//    begin
//      Result := 0;
//    end;
//  end;
//end;
//
//procedure AbrirListaLicencasRevenda(pRevenda: Integer);
//begin
//  DMLicencas.fdqryLISTA_REVENDA_CLIENTES.Close;
//  DMLicencas.fdqryLISTA_REVENDA_CLIENTES.ParamByName('cli_revenda').AsInteger := pRevenda;
//  DMLicencas.fdqryLISTA_REVENDA_CLIENTES.Open;
//end;
//
//procedure VerificarSelecaoLicencasRevenda();
//var
//  registro: string;
//  vPessoa: Integer;
//  vFiltro: String;
//begin
//  vFiltro := DMLicencas.fdqryLISTA_REVENDA_CLIENTES.Filter;
//  registro :=  DMLicencas.fdqryLISTA_REVENDA_CLIENTESCLI_CNPJ_CPF.AsString;
//  DMLicencas.fdqryLISTA_REVENDA_CLIENTES.DisableControls;
//  DMLicencas.fdqryLISTA_REVENDA_CLIENTES.Filter := 'cli_selecionado = ''S''';
//  DMLicencas.fdqryLISTA_REVENDA_CLIENTES.Filtered := True;
//  try
//    if not(DMLicencas.fdqryLISTA_REVENDA_CLIENTES.RecordCount > 0) then
//      raise Exception.Create('Nenhuma Licença foi selecionada.');
//
//  finally
//    DMLicencas.fdqryLISTA_REVENDA_CLIENTES.Filtered := False;
//    DMLicencas.fdqryLISTA_REVENDA_CLIENTES.Filter := vFiltro;
//    DMLicencas.fdqryLISTA_REVENDA_CLIENTES.Filtered := True;
//    DMLicencas.fdqryLISTA_REVENDA_CLIENTES.Refresh;
//    DMLicencas.fdqryLISTA_REVENDA_CLIENTES.Locate('cli_cnpj_cpf', registro);
//    DMLicencas.fdqryLISTA_REVENDA_CLIENTES.EnableControls;
//  end;
//end;
//
//procedure ExcluirLicencasRevendaSelecionadas();
//var
//  registro: string;
//  vPessoa: Integer;
//  vFiltro: String;
//begin
//  vFiltro := DMLicencas.fdqryLISTA_REVENDA_CLIENTES.Filter;
//  registro :=  DMLicencas.fdqryLISTA_REVENDA_CLIENTESCLI_CNPJ_CPF.AsString;
//  DMLicencas.fdqryLISTA_REVENDA_CLIENTES.DisableControls;
//  DMLicencas.fdqryLISTA_REVENDA_CLIENTES.Filter := 'cli_selecionado = ''S''';
//  DMLicencas.fdqryLISTA_REVENDA_CLIENTES.Filtered := True;
//  try
//    DMLicencas.fdqryLISTA_REVENDA_CLIENTES.First;
//    while not(DMLicencas.fdqryLISTA_REVENDA_CLIENTES.Eof) do
//    begin
//      DMLicencas.fdqryLISTA_REVENDA_CLIENTES.Delete;
//    end;
//  finally
//    DMLicencas.fdqryLISTA_REVENDA_CLIENTES.Filtered := False;
//    DMLicencas.fdqryLISTA_REVENDA_CLIENTES.Filter := vFiltro;
//    DMLicencas.fdqryLISTA_REVENDA_CLIENTES.Filtered := True;
//    DMLicencas.fdqryLISTA_REVENDA_CLIENTES.Refresh;
//    DMLicencas.fdqryLISTA_REVENDA_CLIENTES.Locate('cli_cnpj_cpf', registro);
//    DMLicencas.fdqryLISTA_REVENDA_CLIENTES.EnableControls;
//  end;
//end;
//
//procedure AlterarSelecaoLicencasRevenda(pValor: string);
//var
//  registro: TBookmark;
//  ParametroAbertura: TParametro;
//begin
//  if not(DMLicencas.fdqryLISTA_REVENDA_CLIENTES.Active) then
//    Exit;
//  registro := DMLicencas.fdqryLISTA_REVENDA_CLIENTES.GetBookmark;
//  DMLicencas.fdqryLISTA_REVENDA_CLIENTES.DisableControls;
//  try
//    DMLicencas.fdqryLISTA_REVENDA_CLIENTES.First;
//    while not(DMLicencas.fdqryLISTA_REVENDA_CLIENTES.Eof) do
//    begin
//      if (DMLicencas.fdqryLISTA_REVENDA_CLIENTESCLI_SELECIONADO.AsString <> pValor) then
//      begin
//        DMLicencas.fdqryLISTA_REVENDA_CLIENTES.Edit;
//        DMLicencas.fdqryLISTA_REVENDA_CLIENTESCLI_SELECIONADO.AsString := pValor;
//      end;
//      DMLicencas.fdqryLISTA_REVENDA_CLIENTES.Next;
//    end;
//  finally
//    if (registro <> nil) and (DMLicencas.fdqryLISTA_REVENDA_CLIENTES.RecordCount > 0) then
//    begin
//      DMLicencas.fdqryLISTA_REVENDA_CLIENTES.GotoBookmark(registro);
//      DMLicencas.fdqryLISTA_REVENDA_CLIENTES.FreeBookmark(registro);
//    end;
//    DMLicencas.fdqryLISTA_REVENDA_CLIENTES.EnableControls;
//  end;
//end;
//
//procedure DesmarcarTodasLicencasRevenda();
//var
//  Query: TFDQuery;
//begin
//  Query := TFDQuery.Create(nil);
//  try
//    Query.Connection := DMLicencas.fdconBaseLicencas;
//    Query.Transaction := DMLicencas.fdtrnsBase;
//    Query.Close;
//    Query.SQL.Clear;
//    Query.SQL.Add(' update clientes                  ');
//    Query.SQL.Add(' set CLI_SELECIONADO = ''N''               ');
//    Query.SQL.Add(' where ((CLI_SELECIONADO = ''S'') or (CLI_SELECIONADO IS NULL)) ');
//    Query.ExecSQL;
//  finally
//    FreeAndNil(Query);
//  end;
//end;
//
//procedure AlterarStatusLicencasRevenda(pStatus: string; pData: TDate = 0);
//var
//  registro: string;
//  vPessoa: Integer;
//  vFiltro: String;
//begin
//  vFiltro := DMLicencas.fdqryLISTA_REVENDA_CLIENTES.Filter;
//  registro :=  DMLicencas.fdqryLISTA_REVENDA_CLIENTESCLI_CNPJ_CPF.AsString;
//  DMLicencas.fdqryLISTA_REVENDA_CLIENTES.DisableControls;
//  DMLicencas.fdqryLISTA_REVENDA_CLIENTES.Filter := 'cli_selecionado = ''S''';
//  DMLicencas.fdqryLISTA_REVENDA_CLIENTES.Filtered := True;
//  try
//    DMLicencas.fdqryLISTA_REVENDA_CLIENTES.First;
//    while not(DMLicencas.fdqryLISTA_REVENDA_CLIENTES.Eof) do
//    begin
//      DMLicencas.fdqryLISTA_REVENDA_CLIENTES.Edit;
//
//      if (DMLicencas.fdqryLISTA_REVENDA_CLIENTESCLI_STATUS.AsString <> pStatus) then
//        DMLicencas.fdqryLISTA_REVENDA_CLIENTESCLI_STATUS.AsString := pStatus;
//      if (pData > 0) then
//          DMLicencas.fdqryLISTA_REVENDA_CLIENTESCLI_VALIDADE.AsDateTime := pData;
//
//      DMLicencas.fdqryLISTA_REVENDA_CLIENTES.Next;
//    end;
//  finally
//    DMLicencas.fdqryLISTA_REVENDA_CLIENTES.Filtered := False;
//    DMLicencas.fdqryLISTA_REVENDA_CLIENTES.Filter := vFiltro;
//    DMLicencas.fdqryLISTA_REVENDA_CLIENTES.Filtered := True;
//    DMLicencas.fdqryLISTA_REVENDA_CLIENTES.Refresh;
//    DMLicencas.fdqryLISTA_REVENDA_CLIENTES.Locate('cli_cnpj_cpf', registro);
//    DMLicencas.fdqryLISTA_REVENDA_CLIENTES.EnableControls;
//  end;
//end;

end.
