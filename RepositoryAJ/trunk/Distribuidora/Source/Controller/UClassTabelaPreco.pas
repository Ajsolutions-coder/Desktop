unit UClassTabelaPreco;

interface

uses UClassGlobal, UDMTabelaPreco, DB, FireDAC.Comp.Client, UDMBase, SysUtils,
  UClassProduto;

Type
  TTabelaPreco = Class
  Protected
    FTbpId       : Integer;
    FTbpStatus   : string;
    FTbpDescricao: string;
    FTbpTipo     : string;
    FTbpValor    : Currency;
    FTbpFormaPagto: Integer;
    FTbpAlteraFormaPagto: String;
    FTbpComissao: Currency;
    FTbpComissaosUP: Currency;
    FTbpExcedente: Currency;

  Published
    property TbpId        : Integer  read FTbpId        write FTbpId;
    property TbpDescricao : string   read FTbpDescricao write FTbpDescricao;
    property TbpStatus    : string   read FTbpStatus    write FTbpStatus;
    property TbpTipo      : string   read FTbpTipo      write FTbpTipo;
    property TbpValor     : Currency read FTbpValor     write FTbpValor;
    property TbpFormaPagto         : Integer     read FTbpFormaPagto           write FTbpFormaPagto;
    property TbpAlteraFormaPagto   : string      read FTbpAlteraFormaPagto           write FTbpAlteraFormaPagto;
    property TbpComissao  : Currency read FTbpComissao write FTbpComissao;
    property TbpComissaoSup  : Currency read FTbpComissaoSup write FTbpComissaoSup;
    property TbpExcedente  : Currency read FTbpExcedente write FTbpExcedente;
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
  function RetornarValorProdutoTabela(pTabelaPreco, pProduto: integer): Currency;

  // Produtos com preços diferenciados
  procedure AbrirQueryListaItem(pAbertura: TParametro);
  procedure FecharQueryListaItem();
  procedure AbrirQueryItem(pAbertura: TParametro);
  procedure ExcluirProdutosTabela(pTabela: Integer);
  function SequencialTabelaItens(pTabela: Integer): Integer;
  procedure FinalizarCadastroItem(Botao, Acao: string);
  procedure IniciarCadastroItem(Acao: string; pAbertura: TParametro);

  // Exportar
  procedure ExportarTabelaEmpresasHeranca();
  procedure ExcluirTabelaEmpresaHeranca();
  var
    QryAnterior, QryNovo: TFDQuery;
    QryItemAnterior, QryItemNovo: TFDQuery;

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

  UClassTabelaPreco.AbrirQueryListaItem(pAbertura);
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
      UClassTabelaPreco.ExcluirProdutosTabela(DMTabelaPreco.fdqryTB_TABELA_PRECOTBP_ID.AsInteger);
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
  DMTabelaPreco.fdqryLISTA_TABELA_PRECO_ITEM.Close;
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
    pAbertura.pInteger01 := DMTabelaPreco.fdqryTB_TABELA_PRECOTBP_ID.AsInteger;

    // 4 - Preecher os campos chave
    DMTabelaPreco.fdqryTB_TABELA_PRECOTBP_STATUS.AsString := 'A';

    DMTabelaPreco.fdqryTB_TABELA_PRECO.Post;

    UClassTabelaPreco.AbrirQuery(pAbertura);
    DMTabelaPreco.fdqryTB_TABELA_PRECO.Edit;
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
    Query.SQL.Add('    tb_tabela_preco.tbp_desconto_acrescimo,               ');
    Query.SQL.Add('    tb_tabela_preco.tbp_forma_pagto,                      ');
    Query.SQL.Add('    tb_tabela_preco.tbp_altera_forma_pagto,               ');
    Query.SQL.Add('    tb_tabela_preco.tbp_comissao,                         ');
    Query.SQL.Add('    tb_tabela_preco.tbp_comissao_supervisor,              ');
    Query.SQL.Add('    tb_tabela_preco.tbp_valor_excedente                   ');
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
      vTabelaPreco.TbpFormaPagto := Query.FieldByName('tbp_forma_pagto').AsInteger;
      vTabelaPreco.TbpAlteraFormaPagto := Query.FieldByName('tbp_altera_forma_pagto').AsString;
      vTabelaPreco.TbpComissao  := Query.FieldByName('tbp_comissao').AsCurrency;
      vTabelaPreco.TbpComissaoSup := Query.FieldByName('tbp_comissao_supervisor').AsCurrency;
      vTabelaPreco.TbpExcedente  := Query.FieldByName('tbp_valor_excedente').AsCurrency;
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
  DMTabelaPreco.fdqryPESQUISA_TABELA_PRECO.Close;
  DMTabelaPreco.fdqryPESQUISA_TABELA_PRECO.ParamByName('tbp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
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

function RetornarValorProdutoTabela(pTabelaPreco, pProduto: integer): Currency;
var
  Query: TFDQuery;
  vPreco: Currency;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMTabelaPreco.fdtrnsctnTABELA_PRECO;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                                  ');
    Query.SQL.Add('    coalesce(tb_tabela_preco_item.tbp_preco_venda, 0) as tbp_preco_venda ');
    Query.SQL.Add('from tb_tabela_preco_item                                                ');
    Query.SQL.Add('where                                                                    ');
    Query.SQL.Add('    (tb_tabela_preco_item.tbp_empresa = :tbp_empresa)                    ');
    Query.SQL.Add(' and                                                                     ');
    Query.SQL.Add('    (tb_tabela_preco_item.tbp_tabela_preco = :tbp_tabela_preco)          ');
    Query.SQL.Add(' and                                                                     ');
    Query.SQL.Add('    (tb_tabela_preco_item.tbp_produto = :tbp_produto)                    ');
    Query.ParamByName('tbp_empresa').AsInteger  := TGlobal.GetInstance.EmpId;
    Query.ParamByName('tbp_tabela_preco').AsInteger  := pTabelaPreco;
    Query.ParamByName('tbp_produto').AsInteger := pProduto;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vPreco := Query.FieldByName('tbp_preco_venda').AsCurrency;
    end
    else
      vPreco := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vPreco;
end;

// Produtos com preços diferenciados
procedure AbrirQueryListaItem(pAbertura: TParametro);
begin
  DMTabelaPreco.fdqryLISTA_TABELA_PRECO_ITEM.Close;
  DMTabelaPreco.fdqryLISTA_TABELA_PRECO_ITEM.ParamByName('tbp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMTabelaPreco.fdqryLISTA_TABELA_PRECO_ITEM.ParamByName('tbp_tabela_preco').AsInteger := pAbertura.pInteger01;
  DMTabelaPreco.fdqryLISTA_TABELA_PRECO_ITEM.Open();
end;

procedure FecharQueryListaItem;
begin
  DMTabelaPreco.fdqryLISTA_TABELA_PRECO_ITEM.Close;
end;

procedure AbrirQueryItem(pAbertura: TParametro);
begin
  DMTabelaPreco.fdqryTB_TABELA_PRECO_ITEM.Close;
  DMTabelaPreco.fdqryTB_TABELA_PRECO_ITEM.ParamByName('tbp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMTabelaPreco.fdqryTB_TABELA_PRECO_ITEM.ParamByName('tbp_tabela_preco').AsInteger := pAbertura.pInteger01;
  DMTabelaPreco.fdqryTB_TABELA_PRECO_ITEM.ParamByName('tbp_sequencia').AsInteger := pAbertura.pInteger02;
  DMTabelaPreco.fdqryTB_TABELA_PRECO_ITEM.Open;
end;

procedure ExcluirProdutosTabela(pTabela: Integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMTabelaPreco.fdtrnsctnTABELA_PRECO;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_tabela_preco_item                              ');
    Query.SQL.Add('where                                                          ');
    Query.SQL.Add('  (tb_tabela_preco_item.tbp_empresa = :tbp_empresa) and        ');
    Query.SQL.Add('  (tb_tabela_preco_item.tbp_tabela_preco = :tbp_tabela_preco)  ');
    Query.ParamByName('tbp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('tbp_tabela_preco').AsInteger := pTabela;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

function SequencialTabelaItens(pTabela: Integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMTabelaPreco.fdtrnsctnTABELA_PRECO;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_tabela_preco_item.tbp_sequencia), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_tabela_preco_item                                                  ');
    Query.SQL.Add('where                                                                      ');
    Query.SQL.Add('  (tb_tabela_preco_item.tbp_empresa = :tbp_empresa) and                ');
    Query.SQL.Add('  (tb_tabela_preco_item.tbp_tabela_preco = :tbp_tabela_preco)              ');
    Query.ParamByName('tbp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('tbp_tabela_preco').AsInteger := pTabela;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

procedure FinalizarCadastroItem(Botao, Acao: string);
var
  vTabID, vTabDescricao: string; // Variavel para armazenar ID e Nome para Auditoria
  vProd: TProduto;
begin
  if (Botao = 'CON') then
  begin
    vTabID := DMTabelaPreco.fdqryTB_TABELA_PRECOTBP_ID.AsString;
    vProd := UclassProduto.RetornarDadosProduto(DMTabelaPreco.fdqryTB_TABELA_PRECO_ITEMTBP_PRODUTO.AsInteger);
    try
      vTabDescricao := IntToStr(vProd.PrdID) + ' - ' + vProd.PrdDescricao;
    finally
      FreeAndNil(vProd);
    end;

    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMTabelaPreco.fdqryTB_TABELA_PRECO_ITEM.State in [dsEdit, dsInsert]) then
        DMTabelaPreco.fdqryTB_TABELA_PRECO_ITEM.Post;
    end
    else
    if (Acao = 'E') then
    begin
      DMTabelaPreco.fdqryTB_TABELA_PRECO_ITEM.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryItemNovo := DMTabelaPreco.fdqryTB_TABELA_PRECO_ITEM;
      UClassAuditoria.AuditarQuery('TB_TABELA_PRECO', 'TABELA DE PREÇO ITEM', vTabID, vTabDescricao, Acao, getNow, QryItemAnterior, QryItemNovo, DMTabelaPreco.fdtrnsctnTABELA_PRECO, TGlobal.GetInstance.UsuId);
    end;

  end;
  if (Botao = 'CAN') then
  begin
    if (DMTabelaPreco.fdqryTB_TABELA_PRECO_ITEM.State in [dsEdit]) then
      DMTabelaPreco.fdqryTB_TABELA_PRECO_ITEM.Cancel;
  end;
  DMTabelaPreco.fdqryTB_TABELA_PRECO_ITEM.Close;
end;

procedure IniciarCadastroItem(Acao: string; pAbertura: TParametro);
begin
  DMTabelaPreco.fdqryTB_TABELA_PRECO_ITEM.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger02 := 0;
    AbrirQueryItem(pAbertura);

    // 2 - Incluir o novo registro
    DMTabelaPreco.fdqryTB_TABELA_PRECO_ITEM.Insert;
    DMTabelaPreco.fdqryTB_TABELA_PRECO_ITEMTBP_EMPRESA.AsInteger := TGLobal.GetInstance.EmpId;
    DMTabelaPreco.fdqryTB_TABELA_PRECO_ITEMTBP_TABELA_PRECO.AsInteger := pAbertura.pInteger01;
    // 3 - Buscar o ultimo sequencial
    DMTabelaPreco.fdqryTB_TABELA_PRECO_ITEMTBP_SEQUENCIA.AsInteger := SequencialTabelaItens(pAbertura.pInteger01);

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryItem(pAbertura);

    // Copiar Query para Auditar
    QryItemAnterior := TFDQuery.Create(nil);
    QryItemAnterior.Connection := DMBase.fdconBase;
    QryItemAnterior.Transaction := DMTabelaPreco.fdtrnsctnTABELA_PRECO;
    QryItemAnterior.Close;
    QryItemAnterior.SQL.Clear;
    QryItemAnterior.SQL.Text := DMTabelaPreco.fdqryTB_TABELA_PRECO_ITEM.SQL.Text;
    QryItemAnterior.ParamByName('tbp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryItemAnterior.ParamByName('tbp_tabela_preco').AsInteger := pAbertura.pInteger01;
    QryItemAnterior.ParamByName('tbp_sequencia').AsInteger := pAbertura.pInteger02;
    QryItemAnterior.Open;

    // 2 - Colocar o dataset em modo de edição
    DMTabelaPreco.fdqryTB_TABELA_PRECO_ITEM.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryItem(pAbertura);
  end;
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

    Query.SQL.Add(' update or insert into TB_TABELA_PRECO (TBP_EMPRESA,              ');
    Query.SQL.Add('                                        TBP_ID,                   ');
    Query.SQL.Add('                                        TBP_STATUS,               ');
    Query.SQL.Add('                                        TBP_DESCRICAO,            ');
    Query.SQL.Add('                                        TBP_TIPO,                 ');
    Query.SQL.Add('                                        TBP_DESCONTO_ACRESCIMO,   ');
    Query.SQL.Add('                                        TBP_FORMA_PAGTO,          ');
    Query.SQL.Add('                                        TBP_ALTERA_FORMA_PAGTO,   ');
    Query.SQL.Add('                                        TBP_COMISSAO,             ');
    Query.SQL.Add('                                        TBP_VALOR_EXCEDENTE,      ');
    Query.SQL.Add('                                        TBP_COMISSAO_SUPERVISOR)  ');
    Query.SQL.Add('                                values (:TBP_EMPRESA,             ');
    Query.SQL.Add('                                        :TBP_ID,                  ');
    Query.SQL.Add('                                        :TBP_STATUS,              ');
    Query.SQL.Add('                                        :TBP_DESCRICAO,           ');
    Query.SQL.Add('                                        :TBP_TIPO,                ');
    Query.SQL.Add('                                        :TBP_DESCONTO_ACRESCIMO,  ');
    Query.SQL.Add('                                        :TBP_FORMA_PAGTO,         ');
    Query.SQL.Add('                                        :TBP_ALTERA_FORMA_PAGTO,  ');
    Query.SQL.Add('                                        :TBP_COMISSAO,            ');
    Query.SQL.Add('                                        :TBP_VALOR_EXCEDENTE,     ');
    Query.SQL.Add('                                        :TBP_COMISSAO_SUPERVISOR) ');
    Query.SQL.Add('  matching (TBP_EMPRESA, TBP_ID)                                  ');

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
        UClassExportarCadastro.ExportarCadastro(Query,
                                                DMTabelaPreco.fdqryTB_TABELA_PRECO,
                                                'TBP_EMPRESA',
                                                DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_EMPRESA.AsInteger);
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

