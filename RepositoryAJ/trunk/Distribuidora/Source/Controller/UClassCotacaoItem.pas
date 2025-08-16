unit UClassCotacaoItem;

interface

uses UClassGlobal, UDMBase, SysUtils, Classes, StrUtils, db, FireDAC.Comp.Client, Controls, Forms;

type
  TCotacaoItem = Class

  Protected
    FCotiId: Integer;
    FCotiCodigo: String;
    FCotiCotacao: Integer;
    FCotiEmpresa: Integer;
    FCotiProduto: Integer;
    FCotiDescricao: String;
    FCotiUn: String;
    FCotiQuantidade: Double;
    FCotiValorUnitarioAtual: Currency;
    FCotiValorTotalAtual: Currency;
    FCotiStatus: String;
    FCotiDtLimite: TDate;
    FCotiUnitarioMax: Currency;
    FCotiFornecedor: Integer;
    FCotiUnitarioVencedor: Currency;
    FCotiQuantidadeVenc: Double;
    FCotiTotalVenc: Currency;
    FCotiDtEntrega: TDate;
    FCotiObservacao: String;
    FCotiEstoque: Double;
  Published
    property CotiId                 : Integer   read FCotiId                 write FCotiId                ;
    property CotiCodigo             : String    read FCotiCodigo             write FCotiCodigo            ;
    property CotiCotacao            : Integer   read FCotiCotacao            write FCotiCotacao           ;
    property CotiEmpresa            : Integer   read FCotiEmpresa            write FCotiEmpresa           ;
    property CotiProduto            : Integer   read FCotiProduto            write FCotiProduto           ;
    property CotiDescricao          : String    read FCotiDescricao          write FCotiDescricao         ;
    property CotiUn                 : String    read FCotiUn                 write FCotiUn                ;
    property CotiQuantidade         : Double    read FCotiQuantidade         write FCotiQuantidade        ;
    property CotiValorUnitarioAtual : Currency  read FCotiValorUnitarioAtual write FCotiValorUnitarioAtual;
    property CotiValorTotalAtual    : Currency  read FCotiValorTotalAtual    write FCotiValorTotalAtual   ;
    property CotiStatus             : String    read FCotiStatus             write FCotiStatus            ;
    property CotiDtLimite           : TDate     read FCotiDtLimite           write FCotiDtLimite          ;
    property CotiUnitarioMax        : Currency  read FCotiUnitarioMax        write FCotiUnitarioMax       ;
    property CotiFornecedor         : Integer   read FCotiFornecedor         write FCotiFornecedor        ;
    property CotiUnitarioVencedor   : Currency  read FCotiUnitarioVencedor   write FCotiUnitarioVencedor  ;
    property CotiQuantidadeVenc     : Double    read FCotiQuantidadeVenc     write FCotiQuantidadeVenc    ;
    property CotiTotalVenc          : Currency  read FCotiTotalVenc          write FCotiTotalVenc         ;
    property CotiDtEntrega          : TDate     read FCotiDtEntrega          write FCotiDtEntrega         ;
    property CotiObservacao         : String    read FCotiObservacao         write FCotiObservacao        ;
    property CotiEstoque            : Double    read FCotiEstoque            write FCotiEstoque           ;

    class procedure AbrirQueryLista(pAbertura: TParametro);
    class procedure FecharQueryLista();
    class procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
    class procedure FinalizarCadastro(Botao, Acao: string);
    class procedure AbrirQuery(pAbertura: TParametro);
    class procedure AbrirQueryLookups(pAcao: String);
    class procedure FecharQueryLookups();
    class procedure CalcularValor(Acao: string);
    class function AbrirManutencao(AOwner: TComponent; pAcao: String; pAbertura: TParametro): integer;
    class function VerificaExistenciaProduto(pCotacao, pProduto, pID: Integer): Integer;
    class function RetornarDadosCotacaoItem(pCotacao, pID: Integer): TCotacaoItem;
    class procedure ImportarProdutos(pGrupo, pMarca, pTipoEstoque, pOpcaoEstoque, pOpcaoQtde: Integer; pAcimaMinimo: Currency);
    class procedure ImportarProdutosSugestao(pGrupo, pMarca, pTipoEstoque, pOpcaoEstoque, pOpcaoQtde, pDias: Integer);
    class procedure GerarPedidoCompraSugestao();
    class procedure ExcluirCotacaoItem(pCotacao: Integer);
    class procedure AtualizarDadosVencedor(pCotacao, pID, pFornecedor: Integer; pQtde, pUnitario, pTotal: Double);

  End;
  var
    QryAnteriorItem, QryNovoItem: TFDQuery;

implementation

{ TCotacaoItem }
uses UDMCotacao, UManCotacaoItem, UClassProduto, UClassAuditoria, UClassCotacao,
  UDMProduto, USplash, UClassCotacaoProposta;

class function TCotacaoItem.AbrirManutencao(AOwner: TComponent; pAcao: String;
  pAbertura: TParametro): integer;
begin
  result := 0;
  try
    FrmManCotacaoItem := TFrmManCotacaoItem.Create(AOwner, pAcao, pAbertura);
    if (FrmManCotacaoItem.ShowModal = mrOk) then
      result := FrmManCotacaoItem.ParametroAbertura.pInteger01
    else
      result := 0;
  finally
    FreeAndNil(FrmManCotacaoItem);
  end;
end;

class procedure TCotacaoItem.AbrirQuery(pAbertura: TParametro);
begin
  DMCotacao.fdqryTB_COTACAO_ITEM.Close;
  DMCotacao.fdqryTB_COTACAO_ITEM.ParamByName('coti_empresa').Asinteger := TGlobal.GetInstance.EmpId;
  DMCotacao.fdqryTB_COTACAO_ITEM.ParamByName('coti_cotacao').Asinteger := pAbertura.pInteger01;
  DMCotacao.fdqryTB_COTACAO_ITEM.ParamByName('coti_id').Asinteger := pAbertura.pInteger02;
  DMCotacao.fdqryTB_COTACAO_ITEM.Open;
end;

class procedure TCotacaoItem.AbrirQueryLista(pAbertura: TParametro);
begin
  DMCotacao.fdqryLISTA_COTACAO_ITEM.Close;
  DMCotacao.fdqryLISTA_COTACAO_ITEM.ParamByName('coti_empresa').Asinteger := TGlobal.GetInstance.EmpId;
  DMCotacao.fdqryLISTA_COTACAO_ITEM.ParamByName('coti_cotacao').Asinteger := pAbertura.pInteger01;
  DMCotacao.fdqryLISTA_COTACAO_ITEM.Open;
end;

class procedure TCotacaoItem.AbrirQueryLookups(pAcao: String);
begin

end;

class procedure TCotacaoItem.AtualizarDadosVencedor(pCotacao, pID,
  pFornecedor: Integer; pQtde, pUnitario, pTotal: Double);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCotacao.fdtrnsCotacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_COTACAO_ITEM                                 ');
    Query.SQL.Add(' set                                                    ');
    Query.SQL.Add('     COTI_FORNECEDOR = :COTI_FORNECEDOR,                ');
    Query.SQL.Add('     COTI_UNITARIO_VENCEDOR = :COTI_UNITARIO_VENCEDOR,  ');
    Query.SQL.Add('     COTI_QUANTIDADE_VENC = :COTI_QUANTIDADE_VENC,      ');
    Query.SQL.Add('     COTI_TOTAL_VENC = :COTI_TOTAL_VENC                 ');
    Query.SQL.Add(' where                                                  ');
    Query.SQL.Add('   (COTI_COTACAO = :COTI_COTACAO)                       ');
    Query.SQL.Add(' and                                                    ');
    Query.SQL.Add('   (COTI_ID = :COTI_ID)                                 ');

    Query.ParamByName('COTI_COTACAO').AsInteger         := pCotacao;
    Query.ParamByName('COTI_ID').AsInteger              := pID;
    Query.ParamByName('COTI_FORNECEDOR').AsInteger      := pFornecedor;
    Query.ParamByName('COTI_UNITARIO_VENCEDOR').AsFloat := pUnitario;
    Query.ParamByName('COTI_QUANTIDADE_VENC').AsFloat   := pQtde;
    Query.ParamByName('COTI_TOTAL_VENC').AsFloat        := pTotal;
    Query.ExecSQL;

  finally
    FreeAndNil(Query);
  end;
end;

class procedure TCotacaoItem.CalcularValor(Acao: string);
begin
  if ((Acao = 'I') or (Acao = 'A')) then
  begin
    // Calcular Valor Produtos ou SubTotal (Qtde * Unitário)
    DMCotacao.fdqryTB_COTACAO_ITEMCOTI_VALOR_TOTAL_ATUAL.AsCurrency := TGlobal.GetInstance.Arredondar((DMCotacao.fdqryTB_COTACAO_ITEMCOTI_QUANTIDADE.AsFloat
                                                                                                   * DMCotacao.fdqryTB_COTACAO_ITEMCOTI_VALOR_UNITARIO_ATUAL.AsFloat), 2);

  end;
end;

class procedure TCotacaoItem.ExcluirCotacaoItem(pCotacao: Integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCotacao.fdtrnsCotacao;

    Query.Close;
    // Exclui todos os itens
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_cotacao_item          ');
    Query.SQL.Add(' where                                ');
    Query.SQL.Add('      (coti_cotacao = :coti_cotacao)  ');
    Query.ParamByName('coti_cotacao').AsInteger := pCotacao;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

class procedure TCotacaoItem.FecharQueryLista;
begin
  DMCotacao.fdqryLISTA_COTACAO_ITEM.Close;
end;

class procedure TCotacaoItem.FecharQueryLookups;
begin

end;

class procedure TCotacaoItem.FinalizarCadastro(Botao, Acao: string);
var
  mensagem: string;
  vPedidoID, vDescPedido: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vPedidoID   := DMCotacao.fdqryTB_COTACAO_ITEMCOTI_COTACAO.AsString;
    vDescPedido := Copy('Item: ' + DMCotacao.fdqryTB_COTACAO_ITEMCOTI_PRODUTO.AsString + ' - ' + UClassProduto.RetornarDadosProduto(DMCotacao.fdqryTB_COTACAO_ITEMCOTI_PRODUTO.AsInteger).PrdDescricao,01,100);
    if (Acao = 'I') or (Acao = 'V') or (Acao = 'A')then
    begin
      Self.CalcularValor(Acao);

      // Gravar Pedido
      if (DMCotacao.fdqryTB_COTACAO_ITEM.State in [dsEdit, dsInsert]) then
        DMCotacao.fdqryTB_COTACAO_ITEM.Post;
    end
    else
    if (Acao = 'E') then
    begin
      TCotacaoProposta.ExcluirCotacaoPropostas(DMCotacao.fdqryTB_COTACAO_ITEMCOTI_COTACAO.AsInteger,
                                               DMCotacao.fdqryTB_COTACAO_ITEMCOTI_ID.AsInteger);
      // Excluir item pedido
      DMCotacao.fdqryTB_COTACAO_ITEM.Delete;
    end;
    // Auditar se Estiver Alterando Pedido e Ação do Item for diferente de Visualizar
    if (vAcaoManutencao = 'A') and (Acao <> 'V') then
    begin
      QryNovoItem := DMCotacao.fdqryTB_COTACAO_ITEM;
      UClassAuditoria.AuditarQuery('TB_COTACAO', 'COTACAO ITEM', vPedidoID, vDescPedido, Acao, getNow, QryAnteriorItem, QryNovoItem, DMCotacao.fdtrnsCotacao, TGlobal.GetInstance.UsuId);
    end;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMCotacao.fdqryTB_COTACAO_ITEM.State in [dsEdit, dsInsert]) then
      DMCotacao.fdqryTB_COTACAO_ITEM.Cancel;
  end;
  DMCotacao.fdqryTB_COTACAO_ITEM.Close;
end;

class procedure TCotacaoItem.GerarPedidoCompraSugestao;
var
  vParametroAbertura: TParametro;
begin

  vParametroAbertura.pInteger01 := DMCotacao.fdqryTB_COTACAOCOT_ID.AsInteger;

  DMProduto.fdqryLISTA_PRODUTO_ANALISE.Filtered := False;
  DMProduto.fdqryLISTA_PRODUTO_ANALISE.Filter := 'prd_selecionado = ''S''';
  DMProduto.fdqryLISTA_PRODUTO_ANALISE.Filtered := True;
  try
    DMProduto.fdqryLISTA_PRODUTO_ANALISE.First;
    while not(DMProduto.fdqryLISTA_PRODUTO_ANALISE.Eof) do
    begin
      if (DMProduto.fdqryLISTA_PRODUTO_ANALISEFC_QTDE_COMPRAR.AsCurrency > 0) or (DMProduto.fdqryLISTA_PRODUTO_ANALISEFC_QTDE_DIGITADA.AsCurrency > 0) then
      begin
        IniciarCadastro('I', vParametroAbertura);
        DMCotacao.fdqryTB_COTACAO_ITEMCOTI_PRODUTO.AsInteger               := DMProduto.fdqryLISTA_PRODUTO_ANALISEPRD_ID.AsInteger;
        DMCotacao.fdqryTB_COTACAO_ITEMCOTI_DESCRICAO.AsString              := DMProduto.fdqryLISTA_PRODUTO_ANALISEPRD_DESCRICAO.AsString ;
        DMCotacao.fdqryTB_COTACAO_ITEMCOTI_VALOR_UNITARIO_ATUAL.AsCurrency := DMProduto.fdqryLISTA_PRODUTO_ANALISEPRD_PRECO_CUSTO_LIQ.AsCurrency;
        DMCotacao.fdqryTB_COTACAO_ITEMCOTI_UN.AsString                     := DMProduto.fdqryLISTA_PRODUTO_ANALISEPRD_UN_VENDA.AsString;
        DMCotacao.fdqryTB_COTACAO_ITEMCOTI_QUANTIDADE.AsFloat              := iif((DMProduto.fdqryLISTA_PRODUTO_ANALISEFC_QTDE_DIGITADA.AsCurrency > 0), DMProduto.fdqryLISTA_PRODUTO_ANALISEFC_QTDE_DIGITADA.AsCurrency, DMProduto.fdqryLISTA_PRODUTO_ANALISEFC_QTDE_COMPRAR.AsCurrency);

        FinalizarCadastro('CON', 'I');
      end;
      DMProduto.fdqryLISTA_PRODUTO_ANALISE.Next;
    end;
  finally
    DMProduto.fdqryLISTA_PRODUTO_ANALISE.Filtered := False;
  end;

end;

class procedure TCotacaoItem.ImportarProdutos(pGrupo, pMarca, pTipoEstoque,
  pOpcaoEstoque, pOpcaoQtde: Integer; pAcimaMinimo: Currency);
var
  vParametroAbertura: TParametro;
  vQtde: Currency;
  Query: TFDQuery;
  vAcao: String;
  function RetornarQuantidadeCompra(pEstoque, pEstoqueMinimo: Currency): Integer;
  begin
    vQtde := 0;
    // 0 - QTDE ZERADA  1 - ATENDER AO MINIMO  2 - ZERAR O ESTOQUE
    if (pOpcaoEstoque = 2) then
      pEstoqueMinimo := 0;

    if (pOpcaoQtde > 0) then
    begin
      vQtde := Round(((pEstoqueMinimo - pEstoque)
                 + (pEstoqueMinimo * (pAcimaMinimo / 100)))) ;
    end;
    if (vQtde < 0) then
      vQtde := 0;

    Result := Round(vQtde);
  end;
begin
  ConstruiSplash('Importando Produtos', 'V', True);
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCotacao.fdtrnsCotacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                  ');
    Query.SQL.Add('     tb_produto.prd_id,                                  ');
    Query.SQL.Add('     tb_produto.prd_tipo_produto,                        ');
    Query.SQL.Add('     tb_produto.prd_descricao,                           ');
    Query.SQL.Add('     tb_produto.prd_referencia,                          ');
    Query.SQL.Add('     tb_produto.prd_un_venda,                           ');
    Query.SQL.Add('     tb_produto.prd_preco_custo,                         ');
    Query.SQL.Add('     tb_produto.prd_preco_custo_liq,                     ');
    Query.SQL.Add('     tb_produto.prd_referencia,                          ');
    Query.SQL.Add('     coalesce(tb_produto.prd_estoque_minimo_nf, 0) as prd_estoque_minimo_nf, ');
    Query.SQL.Add('     coalesce(tb_produto.prd_estoque_minimo, 0) as prd_estoque_minimo,        ');
    Query.SQL.Add('     (select coalesce (produto_estoque, 0) from sp_produto_estoque (:prd_empresa, tb_produto.prd_id, current_date) ) as estoque_produto,      ');
    Query.SQL.Add('     (select coalesce (produto_estoque, 0) from sp_produto_estoque_nf (:prd_empresa, tb_produto.prd_id, current_date) ) as estoque_produto_nf ');
    Query.SQL.Add(' from tb_produto                                        ');
    Query.SQL.Add(' where                                                  ');
    Query.SQL.Add('       ( (coalesce(tb_produto.prd_empresa, 0) = 0) or (tb_produto.prd_empresa = :prd_empresa))  and                                                 ');
    Query.SQL.Add('       (tb_produto.prd_status <> ''I'')  and                                                 ');
    Query.SQL.Add('       (tb_produto.prd_tipo_produto <> ''S'') and (tb_produto.prd_tipo_produto <> ''U'') and (tb_produto.prd_tipo_produto <> ''M'') ');
    if (pGrupo > 0) then
      Query.SQL.Add('       and (tb_produto.prd_grupo = ' + IntToStr(pGrupo) + ')');
    if (pMarca > 0) then
      Query.SQL.Add('       and (tb_produto.prd_marca = ' + IntToStr(pMarca) + ')');

    if (pOpcaoEstoque =1) then  // 0 - Todos  1 - Abaixo do minimo 2 - Estoque negativo
    begin
      if (pTipoEstoque = 0) then // 0 - LOJA  1 - DEPOSITO
        Query.SQL.Add('       and ((select coalesce (produto_estoque, 0) from sp_produto_estoque (:prd_empresa, tb_produto.prd_id, current_date) ) < tb_produto.prd_estoque_minimo) ')
      else
        Query.SQL.Add('       and ((select coalesce (produto_estoque, 0) from sp_produto_estoque_nf (:prd_empresa, tb_produto.prd_id, current_date) ) < tb_produto.prd_estoque_minimo_nf) ');
    end
    else
    if (pOpcaoEstoque = 2) then  // 0 - Todos  1 - Abaixo do minimo 2 - Estoque negativo
    begin
      if (pTipoEstoque = 0) then // 0 - LOJA  1 - DEPOSITO
        Query.SQL.Add('       and ((select coalesce (produto_estoque, 0) from sp_produto_estoque (:prd_empresa, tb_produto.prd_id, current_date) ) < 0) ')
      else
        Query.SQL.Add('       and ((select coalesce (produto_estoque, 0) from sp_produto_estoque_nf (:prd_empresa, tb_produto.prd_id, current_date) ) < 0) ');
    end;
    Query.SQL.Add(' order by prd_descricao ');
    Query.ParamByName('prd_empresa').Asinteger := Tglobal.GetInstance.EmpId;
    Query.Open();

    Query.FetchAll;
    if (Query.RecordCount = 0) then
      raise Exception.Create('Nenhum produto importado');

    FrmSplash.pbProgresso.Position := 0;
    FrmSplash.pbProgresso.Properties.Min := 1;
    FrmSplash.pbProgresso.Properties.Max := Query.RecordCount;
    // Preencher Parametro Abertura para Abrir Query Item
    vParametroAbertura.pInteger01 := DMCotacao.fdqryTB_COTACAOCOT_ID.AsInteger;
    vParametroAbertura.pData01    := DMCotacao.fdqryTB_COTACAOCOT_DT_LIMITE.AsDateTime;
    Query.First;
    while not(Query.Eof) do
    begin
      vParametroAbertura.pInteger02 := Self.VerificaExistenciaProduto(DMCotacao.fdqryTB_COTACAOCOT_ID.AsInteger,
                                                                      Query.FieldByName('prd_id').AsInteger, 0);
      vAcao := iif((vParametroAbertura.pInteger02 > 0), 'A', 'I');

      FrmSplash.pbProgresso.Position := Query.Recno;
      FrmSplash.pbProgresso.Refresh;
      if (Query.Recno mod 10 = 0) then
        Application.ProcessMessages;

      // Incluir Item Pedido de Compra
      IniciarCadastro(vAcao, vParametroAbertura);
      DMCotacao.fdqryTB_COTACAO_ITEMCOTI_PRODUTO.AsInteger         := Query.FieldByName('prd_id').AsInteger;
      DMCotacao.fdqryTB_COTACAO_ITEMCOTI_DESCRICAO.AsString        := Query.FieldByName('prd_descricao').AsString;
      DMCotacao.fdqryTB_COTACAO_ITEMCOTI_VALOR_UNITARIO_ATUAL.AsCurrency := Query.FieldByName('prd_preco_custo_liq').AsCurrency;
      DMCotacao.fdqryTB_COTACAO_ITEMCOTI_UN.AsString          := Query.FieldByName('prd_un_venda').AsString;

      if (pTipoEstoque = 0) then // 0 - LOJA  1 - DEPOSITO
        DMCotacao.fdqryTB_COTACAO_ITEMCOTI_QUANTIDADE.AsFloat        := RetornarQuantidadeCompra(Query.FieldByName('estoque_produto').AsCurrency, Query.FieldByName('prd_estoque_minimo').AsCurrency)
      else
        DMCotacao.fdqryTB_COTACAO_ITEMCOTI_QUANTIDADE.AsFloat        := RetornarQuantidadeCompra(Query.FieldByName('estoque_produto_nf').AsCurrency, Query.FieldByName('prd_estoque_minimo_nf').AsCurrency);
      FinalizarCadastro('CON', vAcao);

      Query.Next;
    end;
  finally
    FreeAndNil(Query);
    DestruirSplash();
  end;
end;

class procedure TCotacaoItem.ImportarProdutosSugestao(pGrupo, pMarca,
  pTipoEstoque, pOpcaoEstoque, pOpcaoQtde, pDias: Integer);
var
  vParametroAbertura: TParametro;
  vQtde: Currency;
  Query: TFDQuery;
  Incluir, vAcao: String;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCotacao.fdtrnsCotacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select ');
    Query.SQL.Add('prd_empresa, ');
    Query.SQL.Add('prd_id, ');
    Query.SQL.Add('prd_codigo, ');
    Query.SQL.Add('prd_referencia, ');
    Query.SQL.Add('prd_tipo_produto, ');
    Query.SQL.Add('prd_descricao, ');
    Query.SQL.Add('prd_un_venda, ');
    Query.SQL.Add('prd_preco_custo, ');
    Query.SQL.Add('prd_preco_custo_liq, ');
    Query.SQL.Add('prd_preco_venda, ');
    Query.SQL.Add('total_vendido_inventariado,' );
    Query.SQL.Add('estoque_inventariado_atual  , ');
    Query.SQL.Add('(estoque_inventariado_atual - coalesce(total_vendido_inventariado, 0)) * -1  a_comprar_inventariado, ');
    Query.SQL.Add('prd_preco_custo * ((estoque_inventariado_atual - coalesce(total_vendido_inventariado, 0)) * -1) total_custo_inventariado,  ');
    Query.SQL.Add('total_vendido_contabil, ');
    Query.SQL.Add('estoque_contabil_atual, ');
    Query.SQL.Add('(estoque_contabil_atual - coalesce(total_vendido_contabil, 0)) * -1  a_comprar_contabil,  ');
    Query.SQL.Add('prd_preco_custo * ( (estoque_contabil_atual - coalesce(total_vendido_contabil, 0)) * -1) total_custo_contabil  ');
    Query.SQL.Add('from (  ');
    Query.SQL.Add('with vendas_inventario as (  ');
    Query.SQL.Add('select  ');
    Query.SQL.Add('p.prd_empresa,  ');
    Query.SQL.Add('p.prd_id, ');
    Query.SQL.Add('p.prd_codigo, ');
    Query.SQL.Add('p.prd_referencia, ');
    Query.SQL.Add('p.prd_tipo_produto, ');
    Query.SQL.Add('p.prd_descricao, ');
    Query.SQL.Add('p.prd_un_venda, ');
    Query.SQL.Add('p.prd_preco_custo, ');
    Query.SQL.Add('p.prd_preco_venda, ');
    Query.SQL.Add('sum(pvi.pevi_qtde_estoque) as total_vendido ');
    Query.SQL.Add(' from tb_produto p ');
    Query.SQL.Add(' inner join tb_produto_custo on p.prd_id = tb_produto_custo.prdc_produto  ');
    Query.SQL.Add(' left join tb_pedido_venda_item pvi on pvi.pevi_produto = p.prd_id  and :prd_empresa = pvi.pevi_empresa ');
    Query.SQL.Add(' left join tb_pedido_venda pv on pv.pev_empresa = pvi.pevi_empresa and pv.pev_id = pvi.pevi_pedido_venda ');
    Query.SQL.Add(' where pv.pev_dt_faturamento between current_date - cast(:dias as int) and current_date ');
    Query.SQL.Add(' group by 1,2,3,4, 5, 6, 7, 8, 9, 10), ');
    Query.SQL.Add('vendas_contabil as ( ');
    Query.SQL.Add('select ');
    Query.SQL.Add('pp.prd_empresa, ');
    Query.SQL.Add('pp.prd_id, ');
    Query.SQL.Add('pp.prd_codigo, ');
    Query.SQL.Add('pp.prd_referencia, ');
    Query.SQL.Add('pp.prd_tipo_produto, ');
    Query.SQL.Add('pp.prd_descricao, ');
    Query.SQL.Add('pp.prd_un_venda, ');
    Query.SQL.Add('pp.prd_preco_custo, ');
    Query.SQL.Add('pp.prd_preco_venda, ');
    Query.SQL.Add('sum(nfi.nfi_qtde_estoque) as total_vendido ');
    Query.SQL.Add(' from tb_produto pp ');
    Query.SQL.Add(' inner join tb_produto_custo on pp.prd_id = tb_produto_custo.prdc_produto ');
    Query.SQL.Add(' left join tb_nota_fiscal_item nfi on nfi.nfi_produto = pp.prd_id  and :prd_empresa = nfi.nfi_empresa ');
    Query.SQL.Add(' left join tb_nota_fiscal nf on nf.nf_empresa = nfi.nfi_empresa and nf.nf_id = nfi.nfi_nota_fiscal ');
    Query.SQL.Add(' where nf.nf_entrada_saida = ''S'' and nf.nf_dt_emissao between current_date - cast(:dias as int) and current_date ');
    Query.SQL.Add(' group by 1,2,3,4, 5, 6, 7, 8,9, 10) ');
    Query.SQL.Add(' select ');
    Query.SQL.Add(' pro.prd_empresa, ');
    Query.SQL.Add(' pro.prd_id, ');
    Query.SQL.Add(' pro.prd_codigo, ');
    Query.SQL.Add(' pro.prd_referencia, ');
    Query.SQL.Add(' pro.prd_tipo_produto, ');
    Query.SQL.Add(' pro.prd_descricao, ');
    Query.SQL.Add(' pro.prd_un_venda, ');
    Query.SQL.Add(' pro.prd_preco_custo, ');
    Query.SQL.Add(' pro.prd_preco_venda, ');
    Query.SQL.Add(' vendas_inventario.total_vendido as total_vendido_inventariado, ');
    Query.SQL.Add(' vendas_contabil.total_vendido as total_vendido_contabil , ');
    Query.SQL.Add(' (select PRODUTO_ESTOQUE from sp_produto_estoque(:prd_empresa, pro.prd_id, current_date)) as estoque_inventariado_atual, ');
    Query.SQL.Add(' (select PRODUTO_ESTOQUE from sp_produto_estoque_nf(:prd_empresa, pro.prd_id, current_date)) as estoque_contabil_atual ');
    Query.SQL.Add(' from tb_produto pro ');
    Query.SQL.Add(' inner join vendas_inventario on vendas_inventario.prd_id = pro.prd_id ');
    Query.SQL.Add(' left join vendas_contabil on vendas_contabil.prd_id = pro.prd_id  ');
    Query.SQL.Add(' where                                                               ');
    Query.SQL.Add('                 (                                                         ');
    Query.SQL.Add('                   ((coalesce(:grupo, 0) > 0) and (pro.prd_grupo = :grupo)) ');
    Query.SQL.Add('                   or ');
    Query.SQL.Add('                   ((coalesce(:grupo, 0) = 0) and (coalesce(pro.prd_grupo, 0) >= 0)) ');
    Query.SQL.Add('                 )  ');
    Query.SQL.Add('  and ');
    Query.SQL.Add('                 (                                                         ');
    Query.SQL.Add('                   ((coalesce(:subgrupo, 0) > 0) and (pro.prd_subgrupo = :subgrupo)) ');
    Query.SQL.Add('                   or ');
    Query.SQL.Add('                   ((coalesce(:subgrupo, 0) = 0) and (coalesce(pro.prd_subgrupo, 0) >= 0)) ');
    Query.SQL.Add('                 ) ');
    Query.SQL.Add('     and ');
    Query.SQL.Add('                 (                                                         ');
    Query.SQL.Add('                   ((coalesce(:marca, 0) > 0) and (pro.prd_marca = :marca)) ');
    Query.SQL.Add('                   or ');
    Query.SQL.Add('                   ((coalesce(:marca, 0) = 0) and (coalesce(pro.prd_marca, 0) >= 0)) ');
    Query.SQL.Add('                 ) ');
    Query.SQL.Add(' ) ');
    Query.SQL.Add(' where  (estoque_inventariado_atual - coalesce(total_vendido_inventariado, 0)) < 0  or ');
    Query.SQL.Add(' (estoque_contabil_atual - coalesce(total_vendido_contabil, 0)) < 0 ');

    Query.ParamByName('prd_empresa').Asinteger := Tglobal.GetInstance.EmpId;
    Query.ParamByName('dias').value := pDias;
    Query.ParamByName('grupo').value := pGrupo;
    Query.ParamByName('subgrupo').value := 0;
    Query.ParamByName('marca').value := pMarca;

    Query.Open();

    // Preencher Parametro Abertura para Abrir Query Item
    vParametroAbertura.pInteger01 := DMCotacao.fdqryTB_COTACAOCOT_ID.AsInteger;
    vParametroAbertura.pData01    := DMCotacao.fdqryTB_COTACAOCOT_DT_LIMITE.AsDateTime;
    Query.First;
    while not(Query.Eof) do
    begin
      // Incluir Item Pedido de Compra
      incluir := 'S';

      if (pTipoEstoque = 0) and (Query.FieldByName('a_comprar_inventariado').asFloat <= 0) then
      Incluir:= 'N';

      if (pTipoEstoque = 1) and (Query.FieldByName('a_comprar_contabil').asFloat <= 0) then
      Incluir:= 'N';

      if incluir = 'S' then
      begin
        vParametroAbertura.pInteger02 := Self.VerificaExistenciaProduto(DMCotacao.fdqryTB_COTACAOCOT_ID.AsInteger,
                                                                      Query.FieldByName('prd_id').AsInteger, 0);
        vAcao := iif((vParametroAbertura.pInteger02 > 0), 'A', 'I');
        IniciarCadastro(vAcao, vParametroAbertura);
        DMCotacao.fdqryTB_COTACAO_ITEMCOTI_PRODUTO.AsInteger         := Query.FieldByName('prd_id').AsInteger;
        DMCotacao.fdqryTB_COTACAO_ITEMCOTI_VALOR_UNITARIO_ATUAL.AsCurrency := Query.FieldByName('prd_preco_custo_liq').AsCurrency;
        DMCotacao.fdqryTB_COTACAO_ITEMCOTI_UN.AsString          := Query.FieldByName('prd_un_venda').AsString;

        if (pTipoEstoque = 0) then // 0 - LOJA  1 - DEPOSITO
        begin
          DMCotacao.fdqryTB_COTACAO_ITEMCOTI_QUANTIDADE.AsFloat        := Query.FieldByName('a_comprar_inventariado').asFloat  ;
          DMCotacao.fdqryTB_COTACAO_ITEMCOTI_DESCRICAO.AsString        := Query.FieldByName('prd_descricao').AsString + ' (' + Query.FieldByName('a_comprar_inventariado').AsString + ')' ;
        end
        else
        begin
          DMCotacao.fdqryTB_COTACAO_ITEMCOTI_QUANTIDADE.AsFloat        := Query.FieldByName('a_comprar_contabil').asFloat;
          DMCotacao.fdqryTB_COTACAO_ITEMCOTI_DESCRICAO.AsString        := Query.FieldByName('prd_descricao').AsString + ' (' + Query.FieldByName('a_comprar_contabil').AsString + ')' ;
        end;

        FinalizarCadastro('CON', vAcao);
      end;
      Query.Next;
    end;
  finally
    FreeAndNil(Query);
  end;
end;

class procedure TCotacaoItem.IniciarCadastro(Acao: string;
  pAbertura: TParametro);
begin
  DMCotacao.fdqryTB_COTACAO_ITEM.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger02 := 0;
    Self.AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMCotacao.fdqryTB_COTACAO_ITEM.Insert;

    // 3 - Buscar o ultimo sequencial
    DMCotacao.fdqryTB_COTACAO_ITEMCOTI_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMCotacao.fdqryTB_COTACAO_ITEMCOTI_COTACAO.AsInteger := pAbertura.pInteger01;
    DMCotacao.fdqryTB_COTACAO_ITEMCOTI_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_COTACAO_ITEM', False);

    // 4 - Preecher os campos chave
    DMCotacao.fdqryTB_COTACAO_ITEMCOTI_STATUS.AsString := 'A';
    DMCotacao.fdqryTB_COTACAO_ITEMCOTI_VALOR_UNITARIO_ATUAL.AsCurrency := 0;
    DMCotacao.fdqryTB_COTACAO_ITEMCOTI_VALOR_TOTAL_ATUAL.AsCurrency := 0;
    DMCotacao.fdqryTB_COTACAO_ITEMCOTI_DT_LIMITE.AsDateTime := pAbertura.pData01;

  end;
  if (Acao = 'A') or (Acao = 'R') or (Acao = 'N') then
  begin
    // 1 - Abrir o dataset
    Self.AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMCotacao.fdqryTB_COTACAO_ITEM.Edit;

    // Copiar Query para Auditar
    QryAnteriorItem := TFDQuery.Create(nil);
    QryAnteriorItem.Connection := DMBase.fdconBase;
    QryAnteriorItem.Transaction := DMCotacao.fdtrnsCotacao;
    QryAnteriorItem.Close;
    QryAnteriorItem.SQL.Clear;
    QryAnteriorItem.SQL.Text := DMCotacao.fdqryTB_COTACAO_ITEM.SQL.Text;
    QryAnteriorItem.ParamByName('coti_id').AsInteger := pAbertura.pInteger02;
    QryAnteriorItem.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C') then
  begin
    // 1 - Abrir o dataset
    Self.AbrirQuery(pAbertura);
  end;
end;

class function TCotacaoItem.RetornarDadosCotacaoItem(pCotacao,
  pID: Integer): TCotacaoItem;
var
  Query: TFDQuery;
  vItem: TCotacaoItem;
begin
  vItem := TCotacaoItem.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCotacao.fdtrnsCotacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                                                           ');
    Query.SQL.Add('     cast(tb_produto.prd_id as varchar(20)) as prd_codigo,                                        ');
    Query.SQL.Add('     tb_cotacao_item.coti_id,                                                                     ');
    Query.SQL.Add('     tb_cotacao_item.coti_empresa,                                                                ');
    Query.SQL.Add('     tb_cotacao_item.coti_cotacao,                                                                ');
    Query.SQL.Add('     tb_cotacao_item.coti_produto,                                                                ');
    Query.SQL.Add('     tb_cotacao_item.coti_descricao,                                                              ');
    Query.SQL.Add('     tb_cotacao_item.coti_un,                                                                     ');
    Query.SQL.Add('     tb_cotacao_item.coti_quantidade,                                                             ');
    Query.SQL.Add('     tb_cotacao_item.coti_valor_unitario_atual,                                                   ');
    Query.SQL.Add('     tb_cotacao_item.coti_valor_total_atual,                                                      ');
    Query.SQL.Add('     tb_cotacao_item.coti_status,                                                                 ');
    Query.SQL.Add('     tb_cotacao_item.coti_dt_limite,                                                              ');
    Query.SQL.Add('     tb_cotacao_item.coti_unitario_max,                                                           ');
    Query.SQL.Add('     tb_cotacao_item.coti_fornecedor,                                                             ');
    Query.SQL.Add('     tb_cotacao_item.coti_unitario_vencedor,                                                      ');
    Query.SQL.Add('     tb_cotacao_item.coti_quantidade_venc,                                                        ');
    Query.SQL.Add('     tb_cotacao_item.coti_total_venc,                                                             ');
    Query.SQL.Add('     tb_cotacao_item.coti_dt_entrega,                                                             ');
    Query.SQL.Add('     tb_cotacao_item.coti_observacao,                                                             ');
    Query.SQL.Add('     tb_cotacao_item.coti_estoque                                                                 ');
    Query.SQL.Add(' from tb_cotacao_item                                                                             ');
    Query.SQL.Add('       left outer join tb_produto on (tb_cotacao_item.coti_empresa = tb_produto.prd_empresa) and  ');
    Query.SQL.Add('                                     (tb_cotacao_item.coti_produto = tb_produto.prd_id)           ');
    Query.SQL.Add(' where                                                                                            ');
    Query.SQL.Add('    (                                                                                             ');
    Query.SQL.Add('       (tb_cotacao_item.coti_empresa = :coti_empresa)                                             ');
    Query.SQL.Add('    and                                                                                           ');
    Query.SQL.Add('       (tb_cotacao_item.coti_cotacao = :coti_cotacao)                                             ');
    Query.SQL.Add('    and                                                                                           ');
    Query.SQL.Add('       (tb_cotacao_item.coti_id = :coti_id)                                                       ');
    Query.SQL.Add('    )                                                                                             ');
    Query.ParamByName('coti_empresa').AsInteger      := TGlobal.GetInstance.EmpId;
    Query.ParamByName('coti_cotacao').AsInteger      := pCotacao;
    Query.ParamByName('coti_id').AsInteger      := pId;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vItem.CotiId          := Query.FieldByName('coti_id').AsInteger;
      vItem.CotiCodigo      := Query.FieldByName('prd_codigo').AsString;
      vItem.CotiEmpresa     := Query.FieldByName('coti_empresa').AsInteger;
      vItem.CotiCotacao     := Query.FieldByName('coti_cotacao').AsInteger;
      vItem.CotiProduto     := Query.FieldByName('coti_produto').AsInteger;
      vItem.CotiDescricao   := Query.FieldByName('coti_descricao').AsString;
      vItem.CotiUn          := Query.FieldByName('coti_un').AsString;
      vItem.CotiQuantidade  := Query.FieldByName('coti_quantidade').AsFloat;
      vItem.CotiValorUnitarioAtual := Query.FieldByName('coti_valor_unitario_atual').AsCurrency;
      vItem.CotiValorTotalAtual := Query.FieldByName('coti_valor_total_atual').AsCurrency;
      vItem.CotiStatus      := Query.FieldByName('coti_status').AsString;
      vItem.CotiDtLimite    := Query.FieldByName('coti_dt_limite').AsDateTime;
      vItem.CotiUnitarioMax := Query.FieldByName('coti_unitario_max').AsCurrency;
      vItem.CotiFornecedor  := Query.FieldByName('coti_fornecedor').AsInteger;
      vItem.CotiUnitarioVencedor := Query.FieldByName('coti_unitario_vencedor').AsCurrency;
      vItem.CotiQuantidadeVenc := Query.FieldByName('coti_quantidade_venc').AsFloat;
      vItem.CotiTotalVenc   := Query.FieldByName('coti_total_venc').AsCurrency;
      vItem.CotiDtEntrega   := Query.FieldByName('coti_dt_entrega').AsDateTime;
      vItem.CotiObservacao  := Query.FieldByName('coti_observacao').AsString;
      vItem.CotiEstoque     := Query.FieldByName('coti_estoque').AsFloat;
    end
    else
    begin
      vItem.CotiId := 0;
    end;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vItem;
end;

class function TCotacaoItem.VerificaExistenciaProduto(pCotacao, pProduto,
  pID: Integer): Integer;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCotacao.fdtrnsCotacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                ');
    Query.SQL.Add('     coalesce(tb_cotacao_item.coti_id, 0) as coti_id   ');
    Query.SQL.Add(' from tb_cotacao_item                                  ');
    Query.SQL.Add(' where                                                 ');
    Query.SQL.Add('       (tb_cotacao_item.coti_cotacao = :coti_cotacao)  ');
    Query.SQL.Add('      and                                              ');
    Query.SQL.Add('       (tb_cotacao_item.coti_produto = :coti_produto)  ');
    Query.SQL.Add('      and                                              ');
    Query.SQL.Add('       (tb_cotacao_item.coti_id <> :coti_id)           ');

    Query.ParamByName('coti_cotacao').AsInteger  := pCotacao;
    Query.ParamByName('coti_produto').AsInteger := pProduto;
    Query.ParamByName('coti_id').AsInteger   := pId;
    Query.Open;

    Result := Query.FieldByName('coti_id').Asinteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

end.
