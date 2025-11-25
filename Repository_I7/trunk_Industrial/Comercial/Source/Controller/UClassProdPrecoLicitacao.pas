unit UClassProdPrecoLicitacao;

interface

  uses UClassGlobal, UDMProdPrecoLigacao, FireDAC.Comp.Client, DB, SysUtils;

type
  TProdPrecoLigacao = Class
  Protected
    FPrdEmpresa    : Integer;
    FPrdId         : Integer;
    FPrdStatus     : string;
    FPrdDescricao  : string;
    FPrdPrecoVenda : Currency;
  Published
    property PrdEmpresa    : integer  read FPrdEmpresa    write FPrdEmpresa;
    property PrdId         : integer  read FPrdId         write FPrdId;
    property PrdStatus     : string   read FPrdStatus     write FPrdStatus;
    property PrdDescricao  : string   read FPrdDescricao  write FPrdDescricao;
    property PrdPrecoVenda : Currency read FPrdPrecoVenda write FPrdPrecoVenda;
  End;

  procedure IniciarCadastroProdPrecoLicitacao(Acao: String; pAbertura: TParametro);
  procedure FinalizarCadastroProdPrecoLicitacao(Botao, Acao: string);
  procedure AbrirQueryProdPrecoLicitacao(pAbertura : TParametro);
  procedure FecharQueryProdPrecoLicitacao;
  function SequencialProdutoPrecoLicitacao(pCliente: integer; pTransacao: TFDTransaction): Integer;
  function RetornarQueryPesquisa(): TFDQuery;
  procedure FecharQueryPesquisa();
  function RetornarDadosProdPrecoLigacao(pProduto: integer): TProdPrecoLigacao;
  procedure AbrirQueryListaProdPrecoLicitacao(pCliente : integer);
  procedure FecharQueryListaProdPrecoLicitacao;

  var
    QryProdPrecoLicitacaoAnterior, QryProdPrecoLicitacaoNovo : TFDQuery;

implementation

uses UDMBase, UClassAuditoria, UDMCliente;

procedure AbrirQueryProdPrecoLicitacao(pAbertura : TParametro);
begin
  DMProdPrecoLicitacao.fdqryTB_PRECO_LICITACAO.Close;
  DMProdPrecoLicitacao.fdqryTB_PRECO_LICITACAO.ParamByName('prpl_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMProdPrecoLicitacao.fdqryTB_PRECO_LICITACAO.ParamByName('prpl_cliente').AsInteger := pAbertura.pInteger01;
  DMProdPrecoLicitacao.fdqryTB_PRECO_LICITACAO.ParamByName('prpl_id').AsInteger := pAbertura.pInteger02;
  DMProdPrecoLicitacao.fdqryTB_PRECO_LICITACAO.Open;
end;

procedure FecharQueryProdPrecoLicitacao;
begin
  DMProdPrecoLicitacao.fdqryTB_PRECO_LICITACAO.Close;
  if (DMProdPrecoLicitacao.fdtrnsProdPrecoLicitacao.Active) then
    DMProdPrecoLicitacao.fdtrnsProdPrecoLicitacao.Commit;
end;

procedure AbrirQueryListaProdPrecoLicitacao(pCliente : integer);
begin
  DMProdPrecoLicitacao.fdqryLISTA_PRECO_LICITACAO.Close;
  DMProdPrecoLicitacao.fdqryLISTA_PRECO_LICITACAO.ParamByName('prpl_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMProdPrecoLicitacao.fdqryLISTA_PRECO_LICITACAO.ParamByName('prpl_cliente').AsInteger := pCliente;
  DMProdPrecoLicitacao.fdqryLISTA_PRECO_LICITACAO.Open();
end;

procedure FecharQueryListaProdPrecoLicitacao;
begin
  DMProdPrecoLicitacao.fdqryLISTA_PRECO_LICITACAO.Close;
  if (DMProdPrecoLicitacao.fdtrnsProdPrecoLicitacao.Active) then
    DMProdPrecoLicitacao.fdtrnsProdPrecoLicitacao.Commit;
end;


procedure IniciarCadastroProdPrecoLicitacao(Acao: String; pAbertura: TParametro);
begin
  DMProdPrecoLicitacao.fdqryTB_PRECO_LICITACAO.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger02 := 0;
    AbrirQueryProdPrecoLicitacao(pAbertura);

    // 2 - Incluir o novo registro
    DMProdPrecoLicitacao.fdqryTB_PRECO_LICITACAO.Insert;

    // 3 - Buscar o ultimo sequencial
    DMProdPrecoLicitacao.fdqryTB_PRECO_LICITACAOPRPL_ID.AsInteger := UClassProdPrecoLicitacao.SequencialProdutoPrecoLicitacao(DMProdPrecoLicitacao.fdqryTB_PRECO_LICITACAOPRPL_CLIENTE.AsInteger, DMProdPrecoLicitacao.fdtrnsProdPrecoLicitacao);
    DMProdPrecoLicitacao.fdqryTB_PRECO_LICITACAOPRPL_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMProdPrecoLicitacao.fdqryTB_PRECO_LICITACAOPRPL_CLIENTE.AsInteger := pAbertura.pInteger01;
    DMProdPrecoLicitacao.fdqryTB_PRECO_LICITACAOPRPL_DATA_INICIO.AsDateTime := UClassGlobal.getDate;
    DMProdPrecoLicitacao.fdqryTB_PRECO_LICITACAOPRPL_DATA_TERMINO.AsDateTime := UClassGlobal.getDate;
  end;
  if (Acao = 'A') or (Acao = 'B') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryProdPrecoLicitacao(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMProdPrecoLicitacao.fdqryTB_PRECO_LICITACAO.Edit;

    // Copiar Query para Auditar
    QryProdPrecoLicitacaoAnterior := TFDQuery.Create(nil);
    QryProdPrecoLicitacaoAnterior.Connection := DMBase.fdconBase;
    QryProdPrecoLicitacaoAnterior.Transaction := DMProdPrecoLicitacao.fdtrnsProdPrecoLicitacao;
    QryProdPrecoLicitacaoAnterior.Close;
    QryProdPrecoLicitacaoAnterior.SQL.Clear;
    QryProdPrecoLicitacaoAnterior.SQL.Text := DMProdPrecoLicitacao.fdqryTB_PRECO_LICITACAO.SQL.Text;
    QryProdPrecoLicitacaoAnterior.ParamByName('prpl_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryProdPrecoLicitacaoAnterior.ParamByName('prpl_cliente').AsInteger := pAbertura.pInteger01;
    QryProdPrecoLicitacaoAnterior.ParamByName('prpl_id').AsInteger  := pAbertura.pInteger02;
    QryProdPrecoLicitacaoAnterior.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryProdPrecoLicitacao(pAbertura);
  end;
end;

procedure FinalizarCadastroProdPrecoLicitacao(Botao, Acao: string);
var
  vPreco : string;
begin
  vPreco := DMProdPrecoLicitacao.fdqryTB_PRECO_LICITACAOPRPL_PRECO_VENDA.AsString;
  if (Botao = 'CON') then
  begin
    if (Acao = 'I') then
    begin
      if (DMProdPrecoLicitacao.fdqryTB_PRECO_LICITACAO.State in [dsInsert, dsEdit]) then
        DMProdPrecoLicitacao.fdqryTB_PRECO_LICITACAO.Post;
    end
    else
    if (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMProdPrecoLicitacao.fdqryTB_PRECO_LICITACAO.State in [dsInsert, dsEdit]) then
        DMProdPrecoLicitacao.fdqryTB_PRECO_LICITACAO.Post;
    end
    else
    if (Acao = 'E') then
    begin
      if (DMProdPrecoLicitacao.fdqryTB_PRECO_LICITACAO.Active) then
        DMProdPrecoLicitacao.fdqryTB_PRECO_LICITACAO.Delete;
    end;
    //Fechar e abrir a query lista
    FecharQueryListaProdPrecoLicitacao;
    AbrirQueryListaProdPrecoLicitacao(DMCliente.fdqryTB_CLIENTECLI_ID.AsInteger);

     if (Acao <> 'V') then
    begin
      QryProdPrecoLicitacaoNovo := DMProdPrecoLicitacao.fdqryTB_PRECO_LICITACAO;
      UClassAuditoria.AuditarQuery('TB_PROD_PRECO_LICITACAO', 'PRECO ESPECIAL LICITACAO', DMProdPrecoLicitacao.fdqryTB_PRECO_LICITACAOPRPL_ID.AsString, vPreco, Acao, getNow, QryProdPrecoLicitacaoAnterior, QryProdPrecoLicitacaoNovo, DMProdPrecoLicitacao.fdtrnsProdPrecoLicitacao, TGlobal.GetInstance.UsuId);
    end;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMProdPrecoLicitacao.fdqryTB_PRECO_LICITACAO.State in [dsEdit, dsInsert]) then
      DMProdPrecoLicitacao.fdqryTB_PRECO_LICITACAO.Cancel;
  end;
  DMProdPrecoLicitacao.fdqryTB_PRECO_LICITACAO.Close;
end;

function SequencialProdutoPrecoLicitacao(pCliente: integer; pTransacao: TFDTransaction): Integer;
var
  Query: TFDQuery;
  proximo_id: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_prod_preco_licitacao.prpl_id), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_prod_preco_licitacao                                            ');
    Query.SQL.Add('where                                                                   ');
    Query.SQL.Add('  (tb_prod_preco_licitacao.prpl_empresa = :prpl_empresa)                ');
    //Query.SQL.Add('  (tb_prod_preco_licitacao.prpl_cliente = :prpl_cliente)                ');
    Query.ParamByName('prpl_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    //Query.ParamByName('prpl_cliente').AsInteger := pCliente;
    Query.Open;
    proximo_id := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := proximo_id;
end;

function RetornarQueryPesquisa(): TFDQuery;
begin
  DMProdPrecoLicitacao.fdqryPESQUISA_PRECO_LICITACAO.Close;
  DMProdPrecoLicitacao.fdqryPESQUISA_PRECO_LICITACAO.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  Result := DMProdPrecoLicitacao.fdqryPESQUISA_PRECO_LICITACAO;
end;

procedure FecharQueryPesquisa();
begin
  DMProdPrecoLicitacao.fdqryPESQUISA_PRECO_LICITACAO.Filtered := False;
  DMProdPrecoLicitacao.fdqryPESQUISA_PRECO_LICITACAO.Close;
  if (DMProdPrecoLicitacao.fdtrnsProdPrecoLicitacao.Active) then
    DMProdPrecoLicitacao.fdtrnsProdPrecoLicitacao.Commit;
end;


function RetornarDadosProdPrecoLigacao(pProduto: integer): TProdPrecoLigacao;
var
  Query: TFDQuery;
  vProdPrecoLigacao: TProdPrecoLigacao;
begin
  vProdPrecoLigacao := TProdPrecoLigacao.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProdPrecoLicitacao.fdtrnsProdPrecoLicitacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                        ');
    Query.SQL.Add('    tb_produto.prd_empresa,                   ');
    Query.SQL.Add('    tb_produto.prd_id,                        ');
    Query.SQL.Add('    tb_produto.prd_status,                    ');
    Query.SQL.Add('    tb_produto.prd_descricao,                 ');
    Query.SQL.Add('    tb_produto.prd_preco_venda                ');
    Query.SQL.Add('from tb_produto                               ');
    Query.SQL.Add('where                                         ');
    Query.SQL.Add('   (                                          ');
    Query.SQL.Add('      (tb_produto.prd_empresa = :prd_empresa) ');
    Query.SQL.Add('   and                                        ');
    Query.SQL.Add('   (tb_produto.prd_id = :prd_id)              ');
    Query.SQL.Add('   )                                          ');
    Query.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('prd_id').AsInteger := pProduto;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vProdPrecoLigacao.PrdId         := Query.FieldByName('prd_id').AsInteger;
      vProdPrecoLigacao.PrdStatus     := Query.FieldByName('prd_status').AsString;
      vProdPrecoLigacao.PrdDescricao  := Query.FieldByName('prd_descricao').AsString;
      vProdPrecoLigacao.PrdPrecoVenda := Query.FieldByName('prd_preco_venda').AsCurrency;
    end
    else
      vProdPrecoLigacao.PrdId := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vProdPrecoLigacao;
end;

end.
