unit UClassPedidoCompraNovoCusto;

interface

uses UClassGlobal, UClassProduto, {UClassProdutoCompPreco,} UDMBase,
     UDMPedidoCompraNovo, StrUtils, SysUtils, Classes, FireDAC.Comp.Client, DB,
     cxGridDBTableView, Variants, Forms, Controls, Dialogs;
// Lançar Custo
  procedure AbrirQueryListaCusto(pPedido: integer);
  procedure FecharQueryListaCusto();
  procedure IncluirCustosProdutos();
  procedure ExcluirCustoProduto(pNotaFiscal: integer);
  procedure CalcularValorCustoTotal();
  procedure CalcularAlterarPrecoVenda();
  procedure CalcularAlterarMarkup();
  procedure CalcularValorCustoAdicional();
  procedure RatearCustoAdicional();
  procedure CalcularPrecoVendaProduto();
  procedure CalcularLucroNovo;
  procedure CalcularCustonovo();
  procedure AtualizarStatus;
  procedure AtualizarCustoProdutos();
  function EnviarProdutosGondola(pRegistros: TCxGridDBTableView): integer;
  procedure AplicarPrecoSugerido(pRegistros: TCxGridDBTableView);

implementation

uses UDMProduto, UClassGondola, UClassProdutoCusto, UDMProdutoComposicaoPreco,
  UClassProdutoPreco;


procedure AbrirQueryListaCusto(pPedido: integer);
begin
  DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTO.Close;
  DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTO.ParamByName('prdc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTO.ParamByName('prdc_origem').AsString := 'COMPRA';
  DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTO.ParamByName('prdc_origem_id').AsInteger := pPedido;
  DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTO.Open();
end;

procedure FecharQueryListaCusto();
begin
  DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTO.Close;
end;

procedure IncluirCustosProdutos();
var
  objProdutCusto: TProdutoCusto;
  vProduto: TProduto;
  objProdutComposicaoPreco: TProdutoComposicaoPreco;
  vPorcentagem, vCustoUN: Currency;
  CasasDecimais: Integer;
  vEstado: TEstado;
  vFornecedor: TPessoa;
begin
  vPorcentagem := ((DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_CUSTO_ADICIONAL.AsCurrency * 100) /
  (DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_VALOR_RECEBIDO.AsCurrency));

  if (vPorcentagem < 0) then vPorcentagem := 0;

  UClassPedidoCompraNovoCusto.ExcluirCustoProduto(DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger);

  // Percorre Itens para lançar movimentação
  DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEM.Refresh;
  DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEM.DisableControls;
  try
    DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEM.First;
    while not(DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEM.Eof) do
    begin
      if not(DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_QTDE_ESTOQUE.AsFloat > 0) then
      begin
        DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEM.Next;
        continue;
      end;
      vProduto := UClassProduto.RetornarDadosProduto(DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_PRODUTO.AsInteger);
      CasasDecimais := vProduto.PrdCasasDecimaisPreco;
      if CasasDecimais = null  then
         CasasDecimais := 4;

      // Incluir Produto Custo
      objProdutCusto := TProdutoCusto.Create;
      try
        objProdutCusto.PrdcEmpresa          := DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_EMPRESA.AsInteger;
        objProdutCusto.PrdcProduto          := DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_PRODUTO.AsInteger;
        objProdutCusto.PrdcDtMovimento      := DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_DT_RECEBIMENTO.AsDateTime;
        objProdutCusto.PrdcFornecedor       := DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_FORNECEDOR.AsInteger;
        objProdutCusto.PrdcPrecoCusto       := vProduto.PrdPrecoCusto;
        objProdutCusto.PrdcOrigem           := 'COMPRA';
        objProdutCusto.PrdcOrigemID         := DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger;
        objProdutCusto.PrdcOrigemItem       := DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_SEQUENCIA.AsInteger;
        objProdutCusto.PrdcLucro            := vProduto.PrdLucro;
        objProdutCusto.PrdcPrecoVenda       := vProduto.PrdPrecoVenda;
        objProdutCusto.PrdcMoeda            := DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPRD_MOEDA.AsInteger;
        objProdutCusto.PrdcUNCompra         := DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_UNIDADE.AsString;
        objProdutCusto.PrdcAlterarVenda     := iif(DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPRD_USAR_LIGACAO.AsString = 'S', 'L', 'N');
        objProdutCusto.PrdcVariacao         := DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VARIACAO.AsInteger;
        objProdutCusto.PrdcSelecionado      := 'N';


        vFornecedor := UClassPessoa.RetornarDadosPessoa(DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_FORNECEDOR.AsInteger);
        if (vFornecedor.PesCidade.CidUF <> EmptyStr) then
        begin
          objProdutCusto.PrdcUFCompra     := vFornecedor.PesCidade.CidUF;
          objProdutCusto.PrdcEstadoCompra :=  vFornecedor.PesCidade.CidEstado;
        end;
        // Custo da unidade medida principal = Total do item / qtde estoque
        vCustoUN := TGlobal.GetInstance.Arredondar(DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_RECEBIDO.AsCurrency /
                                                   DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_QUANTIDADE.AsCurrency, CasasDecimais);

        // Valor unitario da compra da unidade medida comprada
        objProdutCusto.PrdcPrecoCustoCompra := DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_UNITARIO.AsCurrency;

        // custo total da compra da unidade medida comprada
        objProdutCusto.PrdcPrecoCustoLiq    := TGlobal.GetInstance.Arredondar(DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_RECEBIDO.AsCurrency /
                                                                                DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_QTDE_ESTOQUE.AsCurrency,
                                                                                CasasDecimais);

        objProdutCusto.PrdcCustoAdicional   := TGlobal.GetInstance.Arredondar((objProdutCusto.PrdcPrecoCustoCompra * vPorcentagem / 100), 4);
        objProdutCusto.PrdcVariacao         := DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VARIACAO.AsInteger;

        if (DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_FATOR_CONVERSAO.AsString = 'M') then
        begin
          objProdutCusto.PrdcPrecoCompra := TGlobal.GetInstance.Arredondar(DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_UNITARIO.AsCurrency /
                                                   DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_QTDE_CONVERSAO.AsCurrency, CasasDecimais);
        end
        else if (DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_FATOR_CONVERSAO.AsString = 'D') then
        begin
          objProdutCusto.PrdcPrecoCompra := TGlobal.GetInstance.Arredondar(DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_UNITARIO.AsCurrency *
                                                   DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_QTDE_CONVERSAO.AsCurrency, CasasDecimais);
        end
        else
        begin
          objProdutCusto.PrdcPrecoCompra := DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_UNITARIO.AsCurrency;
        end;


        objProdutComposicaoPreco := TProdutoComposicaoPreco.RetornarComposicaoPrecoProduto(objProdutCusto.PrdcProduto, objProdutCusto.PrdcEmpresa);
        objProdutCusto.PrdcComposicaoPreco := objProdutComposicaoPreco;
        objProdutCusto.CarregarComposicaoCusto();

        if (objProdutComposicaoPreco.PrdpProduto > 0) then
        begin
          if (objProdutCusto.PrdcBaseCusto = 'T') then
            objProdutCusto.PrdcBaseCustoValor := TGlobal.GetInstance.Arredondar(DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_RECEBIDO.AsCurrency /
                                                                                          DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_QTDE_ESTOQUE.AsCurrency,
                                                                                          objProdutCusto.PrdcCasasDecimais)
          else
          if (objProdutCusto.PrdcBaseCusto = 'V') then
            objProdutCusto.PrdcBaseCustoValor := objProdutCusto.PrdcPrecoCompra;

          if (objProdutCusto.PrdcTipoStCusto = 'E') and (DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_ST.AsCurrency > 0) then
          begin
            objProdutCusto.PrdcIcmsSTCusto := TGlobal.GetInstance.Arredondar(DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_ST.AsCurrency /
                                                                                       DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_QTDE_ESTOQUE.AsCurrency,
                                                                                       objProdutCusto.PrdcCasasDecimais);
          end;


          if (objProdutCusto.PrdcTipoIPICusto = 'E') and (DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_IPI.AsCurrency > 0) then
          begin
//            objProdutCusto.PrdcIpiCusto := DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_IPI_ALIQ.AsCurrency;
            objProdutCusto.PrdcIpiCustoValor := TGlobal.GetInstance.Arredondar(DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_IPI.AsCurrency /
                                                                                    DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_QTDE_ESTOQUE.AsCurrency,
                                                                                    objProdutCusto.PrdcCasasDecimais);
          end;


          objProdutCusto.PrdcCustoUN          := TGlobal.GetInstance.Arredondar((vCustoUN + (vCustoUN * vPorcentagem / 100)), 4);
          objProdutCusto.PrdcPrecoVendaNovo   := UClassProduto.ArredondarPreco(vProduto.PrdPrecoVenda);
          objProdutCusto.PrdcLucroNovo        := UClassProduto.ArredondarPreco(TGlobal.GetInstance.Arredondar(TProdutoPreco.CalcularLucro(objProdutCusto.PrdcMoeda, objProdutCusto.PrdcPrecoCustoNovo, objProdutCusto.PrdcPrecoVendaNovo), 2));


          objProdutCusto.CalcularCusto(DMPedidoCompraNovo.fdtrnsPedidoCompra, true);
        end
        else
        begin
          objProdutCusto.PrdcPrecoCustoNovo   := TGlobal.GetInstance.Arredondar((objProdutCusto.PrdcPrecoCustoCompra + objProdutCusto.PrdcCustoAdicional), 4);
          objProdutCusto.PrdcCustoUN          := TGlobal.GetInstance.Arredondar((vCustoUN + (vCustoUN * vPorcentagem / 100)), 4);
          objProdutCusto.PrdcPrecoVendaNovo   := UClassProduto.ArredondarPreco(vProduto.PrdPrecoVenda);
          objProdutCusto.PrdcLucroNovo        := TGlobal.GetInstance.Arredondar(TProdutoPreco.CalcularLucro(objProdutCusto.PrdcMoeda, objProdutCusto.PrdcPrecoCustoNovo, objProdutCusto.PrdcPrecoVendaNovo), 2);
          objProdutCusto.PrdcPrecoVendaSug    := TGlobal.GetInstance.Arredondar(TProdutoPreco.CalcularPrecoVenda(objProdutCusto.PrdcPrecoCustoNovo, objProdutCusto.PrdcLucro), CasasDecimais);
        end;
        objProdutCusto.IncluirProdutoCusto(DMPedidoCompraNovo.fdtrnsPedidoCompra);
      finally
        FreeAndNil(objProdutCusto);
        FreeAndNil(vProduto);
      end;
      DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEM.Next;
    end;
  finally
    DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEM.EnableControls;
  end;
//  vPorcentagem := ((DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_CUSTO_ADICIONAL.AsCurrency * 100) /
//  (DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_VALOR_RECEBIDO.AsCurrency));
//  UClassPedidoCompraNovoCusto.ExcluirCustoProduto(DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger);
//  // Percorre Itens para lançar movimentação
//  DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEM.Refresh;
//  DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEM.DisableControls;
//  try
//    DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEM.First;
//    while not(DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEM.Eof) do
//    begin
//      // Incluir Produto Custo
//      if (DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_QTDE_RECEBIDA.AsFloat > 0) then
//      begin
//        vProduto := uClassProduto.RetornarDadosProduto(DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_PRODUTO.AsInteger);
//        CasasDecimais := vProduto.PrdCasasDecimaisPreco;
//        if CasasDecimais = null then
//           CasasDecimais := 4;
//
//        objProdutCusto := TProdutoCusto.Create;
//        try
//          objProdutCusto.PrdcProduto          := DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_PRODUTO.AsInteger;
//          objProdutCusto.PrdcDtMovimento      := DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_DT_RECEBIMENTO.AsDateTime;
//          objProdutCusto.PrdcFornecedor       := DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_FORNECEDOR.AsInteger;
//          objProdutCusto.PrdcPrecoCusto       := DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPRD_PRECO_CUSTO.AsCurrency;
//          objProdutCusto.PrdcOrigem           := 'COMPRA';
//          objProdutCusto.PrdcOrigemID         := DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger;
//          objProdutCusto.PrdcOrigemItem       := DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_SEQUENCIA.AsInteger;
//          objProdutCusto.PrdcLucro            := DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPRD_LUCRO.AsCurrency;
//          objProdutCusto.PrdcPrecoVenda       := DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPRD_PRECO_VENDA.AsCurrency;
//          objProdutCusto.PrdcMoeda            := DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPRD_MOEDA.AsInteger;
//          objProdutCusto.PrdcUNCompra         := DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_UNIDADE.AsString;
//          objProdutCusto.PrdcAlterarVenda     := iif(DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPRD_USAR_LIGACAO.AsString = 'S', 'L', 'N');
//          objProdutCusto.PrdcVariacao         := DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VARIACAO.AsInteger;
//          objProdutCusto.PrdcSelecionado      := 'N';
//          vCustoUN := TGlobal.GetInstance.Arredondar(DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_RECEBIDO.AsCurrency / DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_QTDE_RECEBIDA.AsCurrency, 4);
//          objProdutCusto.PrdcPrecoCustoCompra := TGlobal.GetInstance.Arredondar(DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_RECEBIDO.AsCurrency / DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_QTDE_ESTOQUE.AsCurrency, 4);
//          if (vPorcentagem > 0) then
//            objProdutCusto.PrdcCustoAdicional   := TGlobal.GetInstance.Arredondar((objProdutCusto.PrdcPrecoCustoCompra * vPorcentagem / 100), 4)
//          else
//            objProdutCusto.PrdcCustoAdicional   := 0;
//          objProdutComposicaoPreco := TProdutoComposicaoPreco.RetornarComposicaoPrecoProduto(objProdutCusto.PrdcProduto, objProdutCusto.PrdcEmpresa);
//          if (objProdutComposicaoPreco.PrdpProduto > 0) then
//          begin
//            if (objProdutComposicaoPreco.PrdpBaseCusto = 'T') then
//              objProdutComposicaoPreco.PrdpBaseCustoValor := TGlobal.GetInstance.Arredondar(DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_RECEBIDO.AsCurrency / DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_QTDE_ESTOQUE.AsCurrency, objProdutComposicaoPreco.PrdpCasasDecimais)
//            else
//            if (objProdutComposicaoPreco.PrdpBaseCusto = 'V') then
//              objProdutComposicaoPreco.PrdpBaseCustoValor := DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_UNITARIO.AsCurrency;
//
//  //          if (objProdutComposicaoPreco.PrdpTipoDescCusto = 'E') and (DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_DESCONTO.AsCurrency > 0) then
//  //            objProdutComposicaoPreco.PrdpDescontoCusto := TGlobal.GetInstance.Arredondar(DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_DESCONTO.AsCurrency / DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_QTDE_ESTOQUE.AsCurrency, objProdutComposicaoPreco.PrdpCasasDecimais);
//  //
//  //          if (objProdutComposicaoPreco.PrdpTipoDespCusto = 'E') and (DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_DESPESAS.AsCurrency > 0) then
//  //            objProdutComposicaoPreco.PrdpDespesasCusto := TGlobal.GetInstance.Arredondar(DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_DESPESAS.AsCurrency / DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_QTDE_ESTOQUE.AsCurrency, objProdutComposicaoPreco.PrdpCasasDecimais);
//  //
//            if (objProdutComposicaoPreco.PrdpTipoStCusto = 'E') and (DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_ST.AsCurrency > 0) then
//              objProdutComposicaoPreco.PrdpIcmsSTCusto := TGlobal.GetInstance.Arredondar(DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_ST.AsCurrency / DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_QTDE_ESTOQUE.AsCurrency, objProdutComposicaoPreco.PrdpCasasDecimais);
//
//            if (objProdutComposicaoPreco.PrdpTipoIPICusto = 'E') and (DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_IPI.AsCurrency > 0) then
//              objProdutComposicaoPreco.PrdpIpiCusto := TGlobal.GetInstance.Arredondar(DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_IPI.AsCurrency / DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_QTDE_ESTOQUE.AsCurrency, objProdutComposicaoPreco.PrdpCasasDecimais);
//
//  //          if (objProdutComposicaoPreco.PrdpTipoFCPCusto = 'E') and (DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_FCP_ST_RET_VALOR.AsCurrency > 0) then
//  //            objProdutComposicaoPreco.PrdpFcpSTCusto := TGlobal.GetInstance.Arredondar(DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_FCP_ST_RET_VALOR.AsCurrency / DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_QTDE_ESTOQUE.AsCurrency, objProdutComposicaoPreco.PrdpCasasDecimais);
//
//            objProdutComposicaoPreco.PrdpMarkup := DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPRD_LUCRO.AsCurrency;
//            objProdutComposicaoPreco := TProdutoComposicaoPreco.CalcularMargemValorAgregado(objProdutComposicaoPreco);
//            objProdutCusto.PrdcComposicaoPreco := objProdutComposicaoPreco;
//            objProdutCusto.PrdcCustoAdicional   := objProdutComposicaoPreco.PrdpCustoAdicional;
//            objProdutCusto.PrdcPrecoCustoNovo   := objProdutComposicaoPreco.PrdpPrecoCusto;
//            objProdutCusto.PrdcPrecoCustoLiq    := DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_UNITARIO.AsCurrency;
//            objProdutCusto.PrdcCustoUN          := TGlobal.GetInstance.Arredondar((vCustoUN + (vCustoUN * vPorcentagem / 100)), 4);
//            objProdutCusto.PrdcPrecoVendaNovo   := DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPRD_PRECO_VENDA.AsCurrency;
//            objProdutCusto.PrdcLucroNovo        := TGlobal.GetInstance.Arredondar(TProdutoPreco.CalcularLucro(objProdutCusto.PrdcMoeda, objProdutCusto.PrdcPrecoCustoNovo, objProdutCusto.PrdcPrecoVendaNovo), 2);
//            objProdutCusto.PrdcPrecoVendaSug    := TGlobal.GetInstance.Arredondar(objProdutComposicaoPreco.PrdpPrecoVenda, CasasDecimais);
//            objProdutCusto.PrdcFornecedor       := DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_FORNECEDOR.AsInteger;
//          end
//          else
//          begin
//            objProdutCusto.PrdcPrecoCustoNovo   := TGlobal.GetInstance.Arredondar((objProdutCusto.PrdcPrecoCustoCompra + objProdutCusto.PrdcCustoAdicional), 4);
//            objProdutCusto.PrdcPrecoCustoLiq    := DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_UNITARIO.AsCurrency;
//            objProdutCusto.PrdcCustoUN          := TGlobal.GetInstance.Arredondar((vCustoUN + (vCustoUN * vPorcentagem / 100)), 4);
//            objProdutCusto.PrdcPrecoVendaNovo   := DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPRD_PRECO_VENDA.AsCurrency;
//            objProdutCusto.PrdcLucroNovo        := TGlobal.GetInstance.Arredondar(TProdutoPreco.CalcularLucro(objProdutCusto.PrdcMoeda, objProdutCusto.PrdcPrecoCustoNovo, objProdutCusto.PrdcPrecoVendaNovo), 2);
//            objProdutCusto.PrdcPrecoVendaSug    := TGlobal.GetInstance.Arredondar(TProdutoPreco.CalcularPrecoVenda(objProdutCusto.PrdcPrecoCustoNovo, objProdutCusto.PrdcLucro), CasasDecimais);
//            objProdutCusto.PrdcFornecedor       := DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_FORNECEDOR.AsInteger;
//          end;
//          objProdutCusto.IncluirProdutoCusto(DMPedidoCompraNovo.fdtrnsPedidoCompra);
//        finally
//          FreeAndNil(objProdutCusto);
//          FreeAndNil(vProduto);
//
//        end;
//      end;
//      DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEM.Next;
//    end;
//  finally
//    DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEM.EnableControls;
//  end;
end;

procedure ExcluirCustoProduto(pNotaFiscal: integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMPedidoCompraNovo.fdtrnsPedidoCompra;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from TB_PRODUTO_CUSTO                              ');
    Query.SQL.Add(' where (PRDC_EMPRESA = :PRDC_EMPRESA) and                  ');
    Query.SQL.Add('       (PRDC_ORIGEM = :PRDC_ORIGEM) and                    ');
    Query.SQL.Add('       (PRDC_ORIGEM_ID = :PRDC_ORIGEM_ID)                  ');
    Query.ParamByName('PRDC_EMPRESA').AsInteger   := TGlobal.GetInstance.EmpId;
    Query.ParamByName('PRDC_ORIGEM').AsString     := 'COMPRA';
    Query.ParamByName('PRDC_ORIGEM_ID').AsInteger := pNotaFiscal;
    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

procedure CalcularValorCustoTotal();
begin
  DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_CUSTO_TOTAL.AsCurrency := DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_VALOR_RECEBIDO.AsCurrency +
                                                                       DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_CUSTO_ADICIONAL.AsCurrency;
end;

procedure CalcularAlterarPrecoVenda();
begin
  if (DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTO.State in [dsEdit]) then
    DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTO.Post;

  DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTO.Edit;
  if (DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTOPRD_USAR_LIGACAO.asString = 'S') then
  begin
    DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_VENDA_NOVO.asCurrency := DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_VENDA.AsCurrency;
    UClassPedidoCompraNovoCusto.CalcularLucroNovo;
    MessageDlg('Produtos ligados não podem ter preço de venda alterados.' + sLineBreak + 'Altere o preço de ligação no Subgrupo.', mtInformation, [mbOk], 0);
  end
  else
  begin
    UClassPedidoCompraNovoCusto.CalcularLucroNovo;
    UClassPedidoCompraNovoCusto.AtualizarStatus;
  end;
  DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTO.Post;
end;

procedure CalcularAlterarMarkup();
begin
  if (DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTO.State in [dsEdit]) then
    DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTO.Post;

  DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTO.Edit;
  if (DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTOPRD_USAR_LIGACAO.asString = 'S') then
  begin
    DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_VENDA_NOVO.asCurrency := DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_VENDA.AsCurrency;
    UClassPedidoCompraNovoCusto.CalcularLucroNovo;
    MessageDlg('Produtos ligados não podem ter preço de venda alterados.' + sLineBreak + 'Altere o preço de ligação no Subgrupo.', mtInformation, [mbOk], 0);
  end
  else
  begin
    UClassPedidoCompraNovoCusto.CalcularPrecoVendaProduto;
    UClassPedidoCompraNovoCusto.AtualizarStatus;
  end;
  DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTO.Post;
end;

procedure CalcularValorCustoAdicional();
var
  vRegistro: TBookmark;
  vCustoAdicional: Currency;
begin
  vCustoAdicional := 0;
  DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTO.DisableControls;
  vRegistro := DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTO.Bookmark;
  try
    DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTO.First;
    while not(DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTO.Eof) do
    begin
      vCustoAdicional := vCustoAdicional + DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTOPRDC_CUSTO_ADICIONAL.AsCurrency;
      DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTO.Next;
    end;
  finally
    if (vRegistro <> nil) and (DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTO.RecordCount > 0) then
    begin
      DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTO.GotoBookmark(vRegistro);
      DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTO.FreeBookmark(vRegistro);
    end;
    DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTO.EnableControls;
    DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_CUSTO_ADICIONAL.asCurrency := vCustoAdicional;
    UClassPedidoCompraNovoCusto.CalcularValorCustoTotal;
  end;
end;

procedure RatearCustoAdicional();
var
  vRegistro: TBookmark;
  vPorcentagem, vCustoUN: Currency;
begin
  vPorcentagem := ((DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_CUSTO_ADICIONAL.AsCurrency * 100) /
                   (DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_VALOR_RECEBIDO.AsCurrency));

  if (vPorcentagem < 0) then vPorcentagem := 0;

  DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTO.DisableControls;
  vRegistro := DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTO.Bookmark;
  try
    DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTO.First;
    while not(DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTO.Eof) do
    begin
      DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTO.Edit;
      vCustoUN := TGlobal.GetInstance.Arredondar(DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTOPDCI_VALOR_RECEBIDO.AsCurrency / DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTOPDCI_QTDE_ESTOQUE.AsCurrency, 4);
      DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTOPRDC_CUSTO_ADICIONAL.AsCurrency := TGlobal.GetInstance.Arredondar((vCustoUN * vPorcentagem / 100), 4);
      DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTOPRDC_CUSTO_UN.AsCurrency          := TGlobal.GetInstance.Arredondar((vCustoUN + (vCustoUN * vPorcentagem / 100)), 4);
      UClassPedidoCompraNovoCusto.CalcularCustonovo;
      UClassPedidoCompraNovoCusto.CalcularLucroNovo;

      DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTO.Next;
    end;
  finally
    if (vRegistro <> nil) and (DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTO.RecordCount > 0) then
    begin
      DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTO.GotoBookmark(vRegistro);
      DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTO.FreeBookmark(vRegistro);
    end;
    DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTO.EnableControls;
    UClassPedidoCompraNovoCusto.CalcularValorCustoTotal;
  end;
  end;

procedure CalcularPrecoVendaProduto();
var vProduto: TProduto;
CasasDecimais : Integer;
begin
  try
    vProduto := UClassProduto.RetornarDadosProduto(DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTOPRDC_PRODUTO.asinteger);
    CasasDecimais := vProduto.PrdCasasDecimaisPreco;
    if CasasDecimais = null then
       CasasDecimais := 4;

    DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_VENDA_NOVO.AsCurrency :=  TGlobal.GetInstance.Arredondar(TProdutoPreco.CalcularPrecoVenda(DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_CUSTO_NOVO.AsCurrency,
    DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTOPRDC_LUCRO_NOVO.AsCurrency), CasasDecimais);
  finally
    FreeAndNil(vProduto);
  end;
end;

procedure CalcularLucroNovo;
begin
  DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTOPRDC_LUCRO_NOVO.AsCurrency :=
  TGlobal.GetInstance.Arredondar(TProdutoPreco.CalcularLucro(DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTOPRDC_MOEDA.AsInteger,
                                                             DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_CUSTO_NOVO.AsCurrency,
                                                             DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_VENDA_NOVO.AsCurrency), 2);
end;

procedure CalcularCustonovo();
begin
  DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_CUSTO_NOVO.AsCurrency := (DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_CUSTO_COMPRA.AsCurrency
                                                                            + DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTOPRDC_CUSTO_ADICIONAL.AsCurrency);
  DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_VENDA_SUG.AsCurrency :=  TProdutoPreco.CalcularPrecoVenda(DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_CUSTO_NOVO.AsCurrency,
                                                                                                              DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTOPRDC_LUCRO.AsCurrency);
end;

procedure AtualizarStatus;
begin
  if (DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_VENDA_NOVO.asCurrency = DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_VENDA.AsCurrency) then
  begin
    if (DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTOPRD_USAR_LIGACAO.asString = 'S') then
      DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTOPRDC_ALTERAR_PRECO.AsString := 'L'
    else
      DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTOPRDC_ALTERAR_PRECO.AsString := 'N';
  end
  else
  if (DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_VENDA_NOVO.asCurrency = DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_VENDA_SUG.AsCurrency) then
    DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTOPRDC_ALTERAR_PRECO.AsString := 'G'
  else
    DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTOPRDC_ALTERAR_PRECO.AsString := 'S';
end;

procedure AtualizarCustoProdutos();
var
  objProdutCusto: TProdutoCusto;
begin
  if not(DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTO.Active) then
  exit;
  if not(DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTO.RecordCount > 0) then
    exit;
  DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTO.FetchAll;
  DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTO.First;
  DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTO.DisableControls;
  try
    while not(DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTO.Eof) do
    begin
      // Incluir Produto Custo
      objProdutCusto := TProdutoCusto.Create;
      try
        objProdutCusto.PrdcProduto          := DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTOPRDC_PRODUTO.AsInteger;
        objProdutCusto.PrdcPrecoCustoCompra := DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_CUSTO_COMPRA.AsCurrency;
        objProdutCusto.PrdcPrecoCustoNovo   := DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_CUSTO_NOVO.AsCurrency;
        objProdutCusto.PrdcPrecoCustoLiq    := DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_CUSTO_LIQ.AsCurrency;
        objProdutCusto.PrdcCustoAquisicao   := DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTOPRDC_CUSTO_AQUISICAO.AsCurrency;
        objProdutCusto.PrdcCustoContabil    := DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTOPRDC_CUSTO_CONTABIL.AsCurrency;
        objProdutCusto.PrdcPrecoCompra      := DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_COMPRA.AsCurrency;
        objProdutCusto.PrdcPrecoVendaNovo   := DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_VENDA_NOVO.AsCurrency;
        objProdutCusto.PrdcLucroNovo        := DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTOPRDC_LUCRO_NOVO.AsCurrency;
        objProdutCusto.PrdcUNCompra         := DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTOPRDC_UN_COMPRA.AsString;
        objProdutCusto.PrdcCustoUN          := DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTOPRDC_CUSTO_UN.AsCurrency;
        objProdutCusto.PrdcAlterarVenda     := DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTOPRDC_ALTERAR_PRECO.AsString;
        objProdutCusto.PrdcFornecedor       := DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTOPRDC_FORNECEDOR.AsInteger;
        objProdutCusto.PrdcDtMovimento      := DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTOPRDC_DT_MOVIMENTO.AsDateTime;

        objProdutCusto.AtualizarCustoVenda(DMPedidoCompraNovo.fdtrnsPedidoCompra);
        TProdutoCusto.AtualizarCustoComposicao(DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTOPRDC_PRODUTO.AsInteger, DMPedidoCompraNovo.fdtrnsPedidoCompra);
      finally
        FreeAndNil(objProdutCusto);
      end;
      DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTO.Next;
    end;
  finally
    DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTO.EnableControls;
  end;
end;

function EnviarProdutosGondola(pRegistros: TCxGridDBTableView): integer;
var
  vRegistro: TBookmark;
  objGondola: TGondola;
  I, vQtde, vProduto, vQtdeGondola, vVariacao: Integer;
  vUnCusto, vUnProd, vUnGondola: String;
  vProdUnidade: TProdutoUnidade;
begin
  vQtde := 0;
  DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTO.DisableControls;
  try
    for I := 0 to pRegistros.Controller.SelectedRecordCount - 1 do
    begin
      if (I mod 10 = 0) then
        Application.ProcessMessages;
      // Incluir Produto Custo
      objGondola := TGondola.Create;
      try
        vProduto := Integer(pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex, pRegistros.GetColumnByFieldName('PRDC_PRODUTO').Index]);
        vUnCusto := VarToStrDef(pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex, pRegistros.GetColumnByFieldName('PRDC_UN_COMPRA').Index], '');
        vUnProd := VarToStrDef(pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex, pRegistros.GetColumnByFieldName('PRD_UN_VENDA').Index], '');
        vQtdeGondola := Integer(pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex, pRegistros.GetColumnByFieldName('PDCI_QTDE_RECEBIDA').Index]);
        try
          vVariacao := Integer(pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex, pRegistros.GetColumnByFieldName('PRDC_VARIACAO').Index]);
        except
        end;
        vUnGondola := vUnCusto;
        if (vUnCusto <> vUnProd) then
        begin
          vProdUnidade := UclassProduto.RetornarDadosProdutoUnidade(vProduto, vUnGondola, 'V');
          try
            if (vProdUnidade.PrduUtilizarVenda <> 'S') then
            begin
              vUnGondola := vUnProd;
              vQtdeGondola := Integer(pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex, pRegistros.GetColumnByFieldName('PDCI_QTDE_ESTOQUE').Index]);
            end;
          finally
            FreeAndNil(vProdUnidade);
          end;
        end;

        objGondola.GdlProduto := vProduto;
        objGondola.GdlQuantidade := vQtdeGondola;
        objGondola.GdlUN         := vUnGondola;
        objGondola.GdlDescricao  := VarToStrDef(pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex, pRegistros.GetColumnByFieldName('PRD_DESCRICAO').Index], '');
        objGondola.GdlVariacao   := vVariacao;

        UClassGondola.IncluirProdutoGondola(objGondola, DMPedidoCompraNovo.fdtrnsPedidoCompra);
        Inc(vQtde);
      finally
        FreeAndNil(objGondola);
      end;
    end;
  finally
    DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTO.EnableControls;
    Result := vQtde;
  end;
end;

procedure AplicarPrecoSugerido(pRegistros: TCxGridDBTableView);
var
  vRegistro: TBookmark;
  objGondola: TGondola;
  I, vQtde: Integer;
  vItem: Variant;
begin
  vQtde := 0;
  DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTO.DisableControls;
  vRegistro := DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTO.Bookmark;
  try
    for I := 0 to pRegistros.Controller.SelectedRecordCount - 1 do
    begin
      if (I mod 10 = 0) then
        Application.ProcessMessages;
      vItem := pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex, pRegistros.GetColumnByFieldName('PRDC_ORIGEM_ITEM').Index];
      DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTO.Locate('prdc_origem_item', vItem);
      if not(DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTOPRD_USAR_LIGACAO.asString = 'S') then
      begin
        DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTO.Edit;
        DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_VENDA_NOVO.AsCurrency := DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_VENDA_SUG.AsCurrency;
        UClassPedidoCompraNovoCusto.AtualizarStatus;
        UClassPedidoCompraNovoCusto.CalcularLucroNovo;
        DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTO.Post;
      end;
    end;
  finally
    if (vRegistro <> nil) and (DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTO.RecordCount > 0) then
    begin
      DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTO.GotoBookmark(vRegistro);
      DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTO.FreeBookmark(vRegistro);
    end;
    DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTO.EnableControls;
  end;
end;

end.
