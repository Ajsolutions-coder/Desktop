unit UClassExportarCadastro;

interface

uses FireDAC.Comp.Client, System.SysUtils, db, Vcl.Controls, UClassGlobal;

procedure ExportarCadastro(pQueryIncluir, pQueryCopiar: TFDQuery; pFieldEmpresa: string; pEmpresa: Integer);
procedure ExcluirCadastro(pQueryExcluir: TFDQuery; pEmpresa, pCodigoRegistro: integer);

procedure AtualizarEstoqueProdutosHeranca(pEmpresa, pProduto: Integer);
function RetornarEstoqueProduto(pEmpresa, pProdutoId: Integer; pTransacao: TFDTransaction = nil): Currency;
function RetornarEstoqueProdutoNF(pEmpresa, pProdutoId: Integer; pTransacao: TFDTransaction = nil): Currency;

implementation

uses
  UDMBase, UDMProduto, UClassProduto;

procedure ExportarCadastro(pQueryIncluir, pQueryCopiar: TFDQuery; pFieldEmpresa: string; pEmpresa: Integer);
var
  i: Integer;
begin
  // Alimenta Parametro da empresa
  pQueryIncluir.ParamByName(pFieldEmpresa).AsInteger := pEmpresa;
  // Percorrer Filds e alimentar parametros
  // Varre Query antes das Alterações
  for i := 0 to pQueryCopiar.Fields.Count - 1 do
  begin
    if (pQueryCopiar.Fields[i].FieldName <> pFieldEmpresa) and not(pQueryCopiar.Fields[i].ReadOnly) then
      pQueryIncluir.ParamByName(pQueryCopiar.Fields[i].FieldName).Value := pQueryCopiar.Fields[i].Value;
  end;
  pQueryIncluir.ExecSQL;
end;

procedure ExcluirCadastro(pQueryExcluir: TFDQuery; pEmpresa, pCodigoRegistro: integer);
begin
  pQueryExcluir.ParamByName('empresa').AsInteger := pEmpresa;
  pQueryExcluir.ParamByName('codigo').AsInteger := pCodigoRegistro;
  pQueryExcluir.ExecSQL;
end;


procedure AtualizarEstoqueProdutosHeranca(pEmpresa, pProduto: Integer);
var
  vAberturaPedido: TParametro;
  pQuery, pQueryEstoque: TFDQuery;
begin
  try
    pQuery := TFDQuery.Create(nil);
    pQuery.Connection := DMBase.fdconBase;
    pQuery.Transaction := DMProduto.fdtrnsProduto;

    pQueryEstoque := TFDQuery.Create(nil);
    pQueryEstoque.Transaction := DMProduto.fdtrnsProduto;
    pQueryEstoque.Connection := DMBase.fdconBase;

    pQuery.Close;
    pQuery.SQL.Clear;
    pQuery.SQL.Add(' select * from tb_produto                   ');
    pQuery.SQL.Add(' where (tb_produto.prd_empresa = :pempresa) ');
    pQuery.SQL.Add('   and (tb_produto.prd_id = :prd_id)        ');
    pQuery.ParamByName('pempresa').AsInteger := pEmpresa;
    pQuery.ParamByName('prd_id').AsInteger := pProduto;
    pQuery.Open();
    pQuery.First;
    while not(pQuery.Eof) do
    begin
      pQueryEstoque.Close;
      pQueryEstoque.SQL.Clear;
      pQueryEstoque.SQL.Add(' update TB_PRODUTO set PRD_ESTOQUE = :pEstoque,                 ');
      pQueryEstoque.SQL.Add('                       PRD_ESTOQUE_NF = :pEstoqueNF             ');
      pQueryEstoque.SQL.Add(' where (tb_produto.prd_empresa = :pempresa)                     ');
      pQueryEstoque.SQL.Add('   and (tb_produto.prd_id = :prd_id)                            ');
      pQueryEstoque.ParamByName('pempresa').AsInteger := pEmpresa;
      pQueryEstoque.ParamByName('prd_id').AsInteger := pProduto;
      pQueryEstoque.ParamByName('pEstoque').AsCurrency := RetornarEstoqueProduto(pEmpresa, pProduto);
      pQueryEstoque.ParamByName('pEstoqueNF').AsCurrency := RetornarEstoqueProdutoNF(pEmpresa, pProduto);
      pQueryEstoque.ExecSQL;;
      pQueryEstoque.Close;
      pQuery.Next;
    end;
  finally
    pQuery.Close;
    FreeAndNil(pQuery);
  end;
end;

function RetornarEstoqueProduto(pEmpresa, pProdutoId: Integer; pTransacao: TFDTransaction = nil): Currency;
var
  Query: TFDQuery;
  vEstoque: Currency;
begin
  Result := 0;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    if (pTransacao <> nil) then
      Query.Transaction := pTransacao
    else
      Query.Transaction := DMBase.fdtrnsBase;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                    ');
    Query.SQL.Add(' (select coalesce (produto_estoque, 0) from sp_produto_estoque (tb_produto.prd_empresa, tb_produto.prd_id, current_date) ) as estoque_produto ');
    Query.SQL.Add('from tb_produto                                           ');
    Query.SQL.Add('where                                                     ');
    Query.SQL.Add('      (tb_produto.prd_empresa = :prd_empresa)             ');
    Query.SQL.Add('   and (tb_produto.prd_id = :prd_id) ');
    Query.ParamByName('prd_empresa').AsInteger := pEmpresa;
    Query.ParamByName('prd_id').AsInteger := pProdutoId;
    Query.Open;
    vEstoque := Query.FieldByName('estoque_produto').AsCurrency;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vEstoque;
end;

function RetornarEstoqueProdutoNF(pEmpresa, pProdutoId: Integer; pTransacao: TFDTransaction = nil): Currency;
var
  Query: TFDQuery;
  vEstoque: Currency;
begin
  Result := 0;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    if (pTransacao <> nil) then
      Query.Transaction := pTransacao
    else
      Query.Transaction := DMBase.fdtrnsBase;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                    ');
    Query.SQL.Add(' (select coalesce (produto_estoque, 0) from sp_produto_estoque_nf (tb_produto.prd_empresa, tb_produto.prd_id, current_date) ) as estoque_produto ');
    Query.SQL.Add('from tb_produto                                           ');
    Query.SQL.Add('where                                                     ');
    Query.SQL.Add('      (tb_produto.prd_empresa = :prd_empresa)             ');
    Query.SQL.Add('   and (tb_produto.prd_id = :prd_id) ');
    Query.ParamByName('prd_empresa').AsInteger := pEmpresa;
    Query.ParamByName('prd_id').AsInteger := pProdutoId;
    Query.Open;
    vEstoque := Query.FieldByName('estoque_produto').AsCurrency;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vEstoque;
end;

end.
