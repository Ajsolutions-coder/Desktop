unit UClassTabelaPreco;

interface

uses UClassGlobal, UDMTabelaPreco, DB, FireDAC.Comp.Client, UDMBase, SysUtils;

Type
  TTabelaPreco = Class
  Protected
    FTbpId       : Integer;
    FTbpStatus   : string;
    FTbpDescricao: string;
    FTbpTipo     : string;
    FTbpValor    : Currency;

  Published
    property TbpId        : Integer  read FTbpId        write FTbpId;
    property TbpDescricao : string   read FTbpDescricao write FTbpDescricao;
    property TbpStatus    : string   read FTbpStatus    write FTbpStatus;
    property TbpTipo      : string   read FTbpTipo      write FTbpTipo;
    property TbpValor     : Currency read FTbpValor     write FTbpValor;
  End;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure AbrirQueryPesquisa();
  procedure FecharQueryPesquisa();
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  function RetornaDadosTabelaPreco(pTabelaPreco: Integer): TTabelaPreco;
  function RetornarQueryPesquisa(): TFDQuery;

  // Exportar
  procedure ExportarTabelaEmpresasHeranca();
  procedure ExcluirTabelaEmpresaHeranca();
  var
    QryAnterior, QryNovo: TFDQuery;

implementation

uses UClassAuditoria, UClassEmpresa, UDMEmpresa, UClassExportarCadastro;

procedure AbrirQueryLista;
begin
  DMTabelaPreco.fdqryLISTA_TABELA_PRECO.ParamByName('tbp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMTabelaPreco.fdqryLISTA_TABELA_PRECO.Open();
end;

procedure FecharQueryLista;
begin
  DMTabelaPreco.fdqryLISTA_TABELA_PRECO.Close;
  if (DMTabelaPreco.fdtrnsctnTABELA_PRECO.Active) then
    DMTabelaPreco.fdtrnsctnTABELA_PRECO.Commit;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMTabelaPreco.fdqryLISTA_TABELA_PRECO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMTabelaPreco.fdqryLISTA_TABELA_PRECO);
  DMTabelaPreco.fdqryLISTA_TABELA_PRECO.SQL.Clear;
  DMTabelaPreco.fdqryLISTA_TABELA_PRECO.SQL.Add(SqlPadrao);
  DMTabelaPreco.fdqryLISTA_TABELA_PRECO.SQL.Add(' where ( tb_tabela_preco.tbp_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');
  if (pValor <> EmptyStr) then
    DMTabelaPreco.fdqryLISTA_TABELA_PRECO.SQL.Add(' and (UPPER(' + pCampo + ') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%' + pValor, pValor))+ '%') + ')');
  DMTabelaPreco.fdqryLISTA_TABELA_PRECO.SQL.Add(' order by tb_tabela_preco.tbp_id desc');
  DMTabelaPreco.fdqryLISTA_TABELA_PRECO.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMTabelaPreco.fdqryTB_TABELA_PRECO.Close;
  DMTabelaPreco.fdqryTB_TABELA_PRECO.ParamByName('tbp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMTabelaPreco.fdqryTB_TABELA_PRECO.ParamByName('tbp_id').AsInteger := pAbertura.pInteger01;
  DMTabelaPreco.fdqryTB_TABELA_PRECO.Open;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vTabID, vTabDescricao: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vTabID := DMTabelaPreco.fdqryTB_TABELA_PRECOTBP_ID.AsString;
    vTabDescricao := DMTabelaPreco.fdqryTB_TABELA_PRECOTBP_DESCRICAO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMTabelaPreco.fdqryTB_TABELA_PRECO.State in [dsEdit, dsInsert]) then
        DMTabelaPreco.fdqryTB_TABELA_PRECO.Post;

      // Exportar cliente para empresas que herdam dessa
      if (Acao = 'I') or (Acao = 'A') then
        UClassTabelaPreco.ExportarTabelaEmpresasHeranca();
    end
    else
    if (Acao = 'E') then
    begin
      UClassTabelaPreco.ExcluirTabelaEmpresaHeranca();
      DMTabelaPreco.fdqryTB_TABELA_PRECO.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMTabelaPreco.fdqryTB_TABELA_PRECO;
      UClassAuditoria.AuditarQuery('TB_TABELA_PRECO', 'TABELA DE PREÇOS', vTabID, vTabDescricao, Acao, getNow, QryAnterior, QryNovo, DMTabelaPreco.fdtrnsctnTABELA_PRECO, TGlobal.GetInstance.UsuId);
    end;
    if (DMTabelaPreco.fdtrnsctnTABELA_PRECO.Active) then
      DMTabelaPreco.fdtrnsctnTABELA_PRECO.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMTabelaPreco.fdqryTB_TABELA_PRECO.State in [dsEdit]) then
      DMTabelaPreco.fdqryTB_TABELA_PRECO.Cancel;
    if (DMTabelaPreco.fdtrnsctnTABELA_PRECO.Active) then
      DMTabelaPreco.fdtrnsctnTABELA_PRECO.Rollback;
  end;
  DMTabelaPreco.fdqryTB_TABELA_PRECO.Close;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMTabelaPreco.fdtrnsctnTABELA_PRECO.StartTransaction;
  DMTabelaPreco.fdqryTB_TABELA_PRECO.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMTabelaPreco.fdqryTB_TABELA_PRECO.Insert;

    // 3 - Buscar o ultimo sequencial
    DMTabelaPreco.fdqryTB_TABELA_PRECOTBP_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMTabelaPreco.fdqryTB_TABELA_PRECOTBP_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_TABELA_PRECO');

    // 4 - Preecher os campos chave
    DMTabelaPreco.fdqryTB_TABELA_PRECOTBP_STATUS.AsString := 'A';

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMTabelaPreco.fdtrnsctnTABELA_PRECO;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMTabelaPreco.fdqryTB_TABELA_PRECO.SQL.Text;
    QryAnterior.ParamByName('tbp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('tbp_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

    // 2 - Colocar o dataset em modo de edição
    DMTabelaPreco.fdqryTB_TABELA_PRECO.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

function RetornaDadosTabelaPreco(pTabelaPreco: Integer): TTabelaPreco;
var
  Query: TFDQuery;
  vTabelaPreco: TTabelaPreco;
begin
  vTabelaPreco := TTabelaPreco.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMTabelaPreco.fdtrnsctnTABELA_PRECO;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                   ');
    Query.SQL.Add('    tb_tabela_preco.tbp_id,                               ');
    Query.SQL.Add('    tb_tabela_preco.tbp_status,                           ');
    Query.SQL.Add('    tb_tabela_preco.tbp_descricao,                        ');
    Query.SQL.Add('    tb_tabela_preco.tbp_tipo,                             ');
    Query.SQL.Add('    tb_tabela_preco.tbp_desconto_acrescimo                ');
    Query.SQL.Add('from tb_tabela_preco                                      ');
    Query.SQL.Add('where                                                     ');
    Query.SQL.Add('    (tb_tabela_preco.tbp_empresa  = :tbp_empresa)         ');
    Query.SQL.Add('    and                                                   ');
    Query.SQL.Add('    (tb_tabela_preco.tbp_id = :tbp_id)                    ');
    Query.ParamByName('tbp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('tbp_id').AsInteger      := pTabelaPreco;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vTabelaPreco.TbpId        := Query.FieldByName('tbp_id').AsInteger;
      vTabelaPreco.TbpDescricao := Query.FieldByName('tbp_descricao').AsString;
      vTabelaPreco.TbpStatus    := Query.FieldByName('tbp_status').AsString;
      vTabelaPreco.TbpTipo      := Query.FieldByName('tbp_tipo').AsString;
      vTabelaPreco.TbpValor     := Query.FieldByName('tbp_desconto_acrescimo').AsCurrency;
    end
    else
      vTabelaPreco.TbpId := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vTabelaPreco;
end;

procedure AbrirQueryPesquisa;
begin
  DMTabelaPreco.fdqryPESQUISA_TABELA_PRECO.ParamByName('vdr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMTabelaPreco.fdqryPESQUISA_TABELA_PRECO.Open();
end;

procedure FecharQueryPesquisa;
begin
  DMTabelaPreco.fdqryPESQUISA_TABELA_PRECO.Close;
  if (DMTabelaPreco.fdtrnsctnTABELA_PRECO.Active) then
    DMTabelaPreco.fdtrnsctnTABELA_PRECO.Commit;
end;

function RetornarQueryPesquisa(): TFDQuery;
begin
  DMTabelaPreco.fdqryPESQUISA_TABELA_PRECO.ParamByName('tbp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  Result := DMTabelaPreco.fdqryPESQUISA_TABELA_PRECO;
end;

// Exportar
procedure ExportarTabelaEmpresasHeranca();
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMTabelaPreco.fdtrnsctnTABELA_PRECO;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' update or insert into TB_TABELA_PRECO (TBP_EMPRESA, TBP_ID, TBP_STATUS, TBP_DESCRICAO, TBP_TIPO, TBP_DESCONTO_ACRESCIMO)       ');
    Query.SQL.Add('                                values (:TBP_EMPRESA, :TBP_ID, :TBP_STATUS, :TBP_DESCRICAO, :TBP_TIPO, :TBP_DESCONTO_ACRESCIMO) ');
    Query.SQL.Add('  matching (TBP_EMPRESA, TBP_ID)                                                                                                ');

    // Abrir Query de empresas que herdam dessa
    UClassEmpresa.AbrirQueryEmpresaHeranca(TGlobal.GetInstance.EmpId);
    // Verificar se existem empresas que herdam
    if not(DMEmpresa.fdqryEMPRESAS_HERANCA.RecordCount > 0) then
      Exit;
    // Percorre Empresas
    DMEmpresa.fdqryEMPRESAS_HERANCA.First;
    while not(DMEmpresa.fdqryEMPRESAS_HERANCA.Eof) do
    begin
      if (DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_HERDA_TABELA.AsString = 'S') then
        UClassExportarCadastro.ExportarCadastro(Query, DMTabelaPreco.fdqryTB_TABELA_PRECO, 'TBP_EMPRESA', DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_EMPRESA.AsInteger);
      DMEmpresa.fdqryEMPRESAS_HERANCA.Next;
    end;
  finally
    FreeAndNil(Query);
  end;
end;

procedure ExcluirTabelaEmpresaHeranca();
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMTabelaPreco.fdtrnsctnTABELA_PRECO;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' delete from TB_TABELA_PRECO               ');
    Query.SQL.Add(' where (TBP_EMPRESA = :empresa) and   ');
    Query.SQL.Add('       (TBP_ID = :codigo)             ');

    // Abrir Query de empresas que herdam dessa
    UClassEmpresa.AbrirQueryEmpresaHeranca(TGlobal.GetInstance.EmpId);
    // Verificar se existem empresas que herdam
    if not(DMEmpresa.fdqryEMPRESAS_HERANCA.RecordCount > 0) then
      Exit;
    // Percorre Empresas
    DMEmpresa.fdqryEMPRESAS_HERANCA.First;
    while not(DMEmpresa.fdqryEMPRESAS_HERANCA.Eof) do
    begin
      if (DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_HERDA_TABELA.AsString = 'S') then
        UClassExportarCadastro.ExcluirCadastro(Query, DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_EMPRESA.AsInteger, DMTabelaPreco.fdqryTB_TABELA_PRECOTBP_ID.AsInteger);
      DMEmpresa.fdqryEMPRESAS_HERANCA.Next;
    end;
    UClassEmpresa.FecharQueryEmpresaHeranca();
  finally
    FreeAndNil(Query);
  end;
end;

end.

