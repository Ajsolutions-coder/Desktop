unit UClassPedidoCompraCusto;

interface

uses UClassGlobal, UClassProduto, UClassProdutoCompPreco, UDMBase,
     UDMPedidoCompra, StrUtils, SysUtils, Classes, FireDAC.Comp.Client, DB,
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
  UEstadoCadController, UClassProdutoPreco, UClassPessoa, UPessoaModel, UEstadoModel, UProdutoModel;


procedure AbrirQueryListaCusto(pPedido: integer);
begin
  DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.Close;
  DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.ParamByName('prdc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.ParamByName('prdc_origem').AsString := 'COMPRA';
  DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.ParamByName('prdc_origem_id').AsInteger := pPedido;
  DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.Open();
end;

procedure FecharQueryListaCusto();
begin
  DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.Close;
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
  vPorcentagem := ((DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_CUSTO_ADICIONAL.AsCurrency * 100) /
  (DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_VALOR_RECEBIDO.AsCurrency));

  if (vPorcentagem < 0) then vPorcentagem := 0;

  UClassPedidoCompraCusto.ExcluirCustoProduto(DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger);

  // Percorre Itens para lançar movimentação
  DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.Refresh;
  DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.DisableControls;
  try
    DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.First;
    while not(DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.Eof) do
    begin
      if not(DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_QTDE_ESTOQUE.AsFloat > 0) then
      begin
        DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.Next;
        continue;
      end;
      vProduto := UClassProduto.RetornarDadosProduto(DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_PRODUTO.AsInteger);
      CasasDecimais := vProduto.PrdCasasDecimaisPreco;
      if CasasDecimais = null  then
         CasasDecimais := 4;

      // Incluir Produto Custo
      objProdutCusto := TProdutoCusto.Create;
      try
        objProdutCusto.PrdcEmpresa          := DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_EMPRESA.AsInteger;
        objProdutCusto.PrdcProduto          := DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_PRODUTO.AsInteger;
        objProdutCusto.PrdcDtMovimento      := DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_DT_RECEBIMENTO.AsDateTime;
        objProdutCusto.PrdcFornecedor       := DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_FORNECEDOR.AsInteger;
        objProdutCusto.PrdcPrecoCusto       := vProduto.PrdPrecoCusto;
        objProdutCusto.PrdcOrigem           := 'COMPRA';
        objProdutCusto.PrdcOrigemID         := DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger;
        objProdutCusto.PrdcOrigemItem       := DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_SEQUENCIA.AsInteger;
        objProdutCusto.PrdcLucro            := vProduto.PrdLucro;
        objProdutCusto.PrdcPrecoVenda       := vProduto.PrdPrecoVenda;
        objProdutCusto.PrdcMoeda            := DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPRD_MOEDA.AsInteger;
        objProdutCusto.PrdcUNCompra         := DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_UNIDADE.AsString;
        objProdutCusto.PrdcAlterarVenda     := iif(DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPRD_USAR_LIGACAO.AsString = 'S', 'L', 'N');
        objProdutCusto.PrdcVariacao         := DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VARIACAO.AsInteger;
        objProdutCusto.PrdcSelecionado      := 'N';


        vFornecedor := UClassPessoa.RetornarDadosPessoa(DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_FORNECEDOR.AsInteger);
        if (vFornecedor.PesCidade.CidUF <> EmptyStr) then
        begin
          objProdutCusto.PrdcUFCompra     := vFornecedor.PesCidade.CidUF;
          objProdutCusto.PrdcEstadoCompra :=  vFornecedor.PesCidade.CidEstado;
        end;
        // Custo da unidade medida principal = Total do item / qtde estoque
        vCustoUN := TGlobal.GetInstance.Arredondar(DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_RECEBIDO.AsCurrency /
                                                   DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_QUANTIDADE.AsCurrency, CasasDecimais);

        // Valor unitario da compra da unidade medida comprada
        objProdutCusto.PrdcPrecoCustoCompra := DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_UNITARIO.AsCurrency;

        // custo total da compra da unidade medida comprada
        objProdutCusto.PrdcPrecoCustoLiq    := TGlobal.GetInstance.Arredondar(DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_RECEBIDO.AsCurrency /
                                                                                DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_QTDE_ESTOQUE.AsCurrency,
                                                                                CasasDecimais);

        objProdutCusto.PrdcCustoAdicional   := TGlobal.GetInstance.Arredondar((objProdutCusto.PrdcPrecoCustoCompra * vPorcentagem / 100), 4);
        objProdutCusto.PrdcVariacao         := DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VARIACAO.AsInteger;

        if (DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_FATOR_CONVERSAO.AsString = 'M') then
        begin
          objProdutCusto.PrdcPrecoCompra := TGlobal.GetInstance.Arredondar(DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_UNITARIO.AsCurrency /
                                                   DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_QTDE_CONVERSAO.AsCurrency, CasasDecimais);
        end
        else if (DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_FATOR_CONVERSAO.AsString = 'D') then
        begin
          objProdutCusto.PrdcPrecoCompra := TGlobal.GetInstance.Arredondar(DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_UNITARIO.AsCurrency *
                                                   DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_QTDE_CONVERSAO.AsCurrency, CasasDecimais);
        end
        else
        begin
          objProdutCusto.PrdcPrecoCompra := DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_UNITARIO.AsCurrency;
        end;


        objProdutComposicaoPreco := TProdutoComposicaoPreco.RetornarComposicaoPrecoProduto(objProdutCusto.PrdcProduto, objProdutCusto.PrdcEmpresa);
        objProdutCusto.PrdcComposicaoPreco := objProdutComposicaoPreco;
        objProdutCusto.CarregarComposicaoCusto();

        if (objProdutComposicaoPreco.PrdpProduto > 0) then
        begin
          if (objProdutCusto.PrdcBaseCusto = 'T') then
            objProdutCusto.PrdcBaseCustoValor := TGlobal.GetInstance.Arredondar(DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_RECEBIDO.AsCurrency /
                                                                                          DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_QTDE_ESTOQUE.AsCurrency,
                                                                                          objProdutCusto.PrdcCasasDecimais)
          else
          if (objProdutCusto.PrdcBaseCusto = 'V') then
            objProdutCusto.PrdcBaseCustoValor := objProdutCusto.PrdcPrecoCompra;

          if (objProdutCusto.PrdcTipoStCusto = 'E') and (DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_ST.AsCurrency > 0) then
          begin
            objProdutCusto.PrdcIcmsSTCusto := TGlobal.GetInstance.Arredondar(DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_ST.AsCurrency /
                                                                                       DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_QTDE_ESTOQUE.AsCurrency,
                                                                                       objProdutCusto.PrdcCasasDecimais);
          end;


          if (objProdutCusto.PrdcTipoIPICusto = 'E') and (DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_IPI.AsCurrency > 0) then
          begin
//            objProdutCusto.PrdcIpiCusto := DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_IPI_ALIQ.AsCurrency;
            objProdutCusto.PrdcIpiCustoValor := TGlobal.GetInstance.Arredondar(DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_IPI.AsCurrency /
                                                                                    DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_QTDE_ESTOQUE.AsCurrency,
                                                                                    objProdutCusto.PrdcCasasDecimais);
          end;


          objProdutCusto.PrdcCustoUN          := TGlobal.GetInstance.Arredondar((vCustoUN + (vCustoUN * vPorcentagem / 100)), 4);
          objProdutCusto.PrdcPrecoVendaNovo   := UClassProduto.ArredondarPreco(vProduto.PrdPrecoVenda);
          objProdutCusto.PrdcLucroNovo        := UClassProduto.ArredondarPreco(TGlobal.GetInstance.Arredondar(TProdutoPreco.CalcularLucro(objProdutCusto.PrdcMoeda, objProdutCusto.PrdcPrecoCustoNovo, objProdutCusto.PrdcPrecoVendaNovo), 2));


          objProdutCusto.CalcularCusto(DMPedidoCompra.fdtrnsPedidoCompra, true);
        end
        else
        begin
          objProdutCusto.PrdcPrecoCustoNovo   := TGlobal.GetInstance.Arredondar((objProdutCusto.PrdcPrecoCustoCompra + objProdutCusto.PrdcCustoAdicional), 4);
          objProdutCusto.PrdcCustoUN          := TGlobal.GetInstance.Arredondar((vCustoUN + (vCustoUN * vPorcentagem / 100)), 4);
          objProdutCusto.PrdcPrecoVendaNovo   := UClassProduto.ArredondarPreco(vProduto.PrdPrecoVenda);
          objProdutCusto.PrdcLucroNovo        := TGlobal.GetInstance.Arredondar(TProdutoPreco.CalcularLucro(objProdutCusto.PrdcMoeda, objProdutCusto.PrdcPrecoCustoNovo, objProdutCusto.PrdcPrecoVendaNovo), 2);
          objProdutCusto.PrdcPrecoVendaSug    := TGlobal.GetInstance.Arredondar(TProdutoPreco.CalcularPrecoVenda(objProdutCusto.PrdcPrecoCustoNovo, objProdutCusto.PrdcLucro), CasasDecimais);
        end;
        objProdutCusto.IncluirProdutoCusto(DMPedidoCompra.fdtrnsPedidoCompra);
      finally
        FreeAndNil(objProdutCusto);
        FreeAndNil(vProduto);
      end;
      DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.Next;
    end;
  finally
    DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.EnableControls;
  end;
//  vPorcentagem := ((DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_CUSTO_ADICIONAL.AsCurrency * 100) /
//  (DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_VALOR_RECEBIDO.AsCurrency));
//  UClassPedidoCompraCusto.ExcluirCustoProduto(DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger);
//  // Percorre Itens para lançar movimentação
//  DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.Refresh;
//  DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.DisableControls;
//  try
//    DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.First;
//    while not(DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.Eof) do
//    begin
//      // Incluir Produto Custo
//      if (DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_QTDE_RECEBIDA.AsFloat > 0) then
//      begin
//        vProduto := uClassProduto.RetornarDadosProduto(DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_PRODUTO.AsInteger);
//        CasasDecimais := vProduto.PrdCasasDecimaisPreco;
//        if CasasDecimais = null then
//           CasasDecimais := 4;
//
//        objProdutCusto := TProdutoCusto.Create;
//        try
//          objProdutCusto.PrdcProduto          := DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_PRODUTO.AsInteger;
//          objProdutCusto.PrdcDtMovimento      := DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_DT_RECEBIMENTO.AsDateTime;
//          objProdutCusto.PrdcFornecedor       := DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_FORNECEDOR.AsInteger;
//          objProdutCusto.PrdcPrecoCusto       := DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPRD_PRECO_CUSTO.AsCurrency;
//          objProdutCusto.PrdcOrigem           := 'COMPRA';
//          objProdutCusto.PrdcOrigemID         := DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger;
//          objProdutCusto.PrdcOrigemItem       := DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_SEQUENCIA.AsInteger;
//          objProdutCusto.PrdcLucro            := DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPRD_LUCRO.AsCurrency;
//          objProdutCusto.PrdcPrecoVenda       := DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPRD_PRECO_VENDA.AsCurrency;
//          objProdutCusto.PrdcMoeda            := DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPRD_MOEDA.AsInteger;
//          objProdutCusto.PrdcUNCompra         := DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_UNIDADE.AsString;
//          objProdutCusto.PrdcAlterarVenda     := iif(DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPRD_USAR_LIGACAO.AsString = 'S', 'L', 'N');
//          objProdutCusto.PrdcVariacao         := DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VARIACAO.AsInteger;
//          objProdutCusto.PrdcSelecionado      := 'N';
//          vCustoUN := TGlobal.GetInstance.Arredondar(DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_RECEBIDO.AsCurrency / DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_QTDE_RECEBIDA.AsCurrency, 4);
//          objProdutCusto.PrdcPrecoCustoCompra := TGlobal.GetInstance.Arredondar(DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_RECEBIDO.AsCurrency / DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_QTDE_ESTOQUE.AsCurrency, 4);
//          if (vPorcentagem > 0) then
//            objProdutCusto.PrdcCustoAdicional   := TGlobal.GetInstance.Arredondar((objProdutCusto.PrdcPrecoCustoCompra * vPorcentagem / 100), 4)
//          else
//            objProdutCusto.PrdcCustoAdicional   := 0;
//          objProdutComposicaoPreco := TProdutoComposicaoPreco.RetornarComposicaoPrecoProduto(objProdutCusto.PrdcProduto, objProdutCusto.PrdcEmpresa);
//          if (objProdutComposicaoPreco.PrdpProduto > 0) then
//          begin
//            if (objProdutComposicaoPreco.PrdpBaseCusto = 'T') then
//              objProdutComposicaoPreco.PrdpBaseCustoValor := TGlobal.GetInstance.Arredondar(DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_RECEBIDO.AsCurrency / DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_QTDE_ESTOQUE.AsCurrency, objProdutComposicaoPreco.PrdpCasasDecimais)
//            else
//            if (objProdutComposicaoPreco.PrdpBaseCusto = 'V') then
//              objProdutComposicaoPreco.PrdpBaseCustoValor := DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_UNITARIO.AsCurrency;
//
//  //          if (objProdutComposicaoPreco.PrdpTipoDescCusto = 'E') and (DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_DESCONTO.AsCurrency > 0) then
//  //            objProdutComposicaoPreco.PrdpDescontoCusto := TGlobal.GetInstance.Arredondar(DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_DESCONTO.AsCurrency / DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_QTDE_ESTOQUE.AsCurrency, objProdutComposicaoPreco.PrdpCasasDecimais);
//  //
//  //          if (objProdutComposicaoPreco.PrdpTipoDespCusto = 'E') and (DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_DESPESAS.AsCurrency > 0) then
//  //            objProdutComposicaoPreco.PrdpDespesasCusto := TGlobal.GetInstance.Arredondar(DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_DESPESAS.AsCurrency / DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_QTDE_ESTOQUE.AsCurrency, objProdutComposicaoPreco.PrdpCasasDecimais);
//  //
//            if (objProdutComposicaoPreco.PrdpTipoStCusto = 'E') and (DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_ST.AsCurrency > 0) then
//              objProdutComposicaoPreco.PrdpIcmsSTCusto := TGlobal.GetInstance.Arredondar(DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_ST.AsCurrency / DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_QTDE_ESTOQUE.AsCurrency, objProdutComposicaoPreco.PrdpCasasDecimais);
//
//            if (objProdutComposicaoPreco.PrdpTipoIPICusto = 'E') and (DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_IPI.AsCurrency > 0) then
//              objProdutComposicaoPreco.PrdpIpiCusto := TGlobal.GetInstance.Arredondar(DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_IPI.AsCurrency / DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_QTDE_ESTOQUE.AsCurrency, objProdutComposicaoPreco.PrdpCasasDecimais);
//
//  //          if (objProdutComposicaoPreco.PrdpTipoFCPCusto = 'E') and (DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_FCP_ST_RET_VALOR.AsCurrency > 0) then
//  //            objProdutComposicaoPreco.PrdpFcpSTCusto := TGlobal.GetInstance.Arredondar(DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_FCP_ST_RET_VALOR.AsCurrency / DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_QTDE_ESTOQUE.AsCurrency, objProdutComposicaoPreco.PrdpCasasDecimais);
//
//            objProdutComposicaoPreco.PrdpMarkup := DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPRD_LUCRO.AsCurrency;
//            objProdutComposicaoPreco := TProdutoComposicaoPreco.CalcularMargemValorAgregado(objProdutComposicaoPreco);
//            objProdutCusto.PrdcComposicaoPreco := objProdutComposicaoPreco;
//            objProdutCusto.PrdcCustoAdicional   := objProdutComposicaoPreco.PrdpCustoAdicional;
//            objProdutCusto.PrdcPrecoCustoNovo   := objProdutComposicaoPreco.PrdpPrecoCusto;
//            objProdutCusto.PrdcPrecoCustoLiq    := DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_UNITARIO.AsCurrency;
//            objProdutCusto.PrdcCustoUN          := TGlobal.GetInstance.Arredondar((vCustoUN + (vCustoUN * vPorcentagem / 100)), 4);
//            objProdutCusto.PrdcPrecoVendaNovo   := DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPRD_PRECO_VENDA.AsCurrency;
//            objProdutCusto.PrdcLucroNovo        := TGlobal.GetInstance.Arredondar(TProdutoPreco.CalcularLucro(objProdutCusto.PrdcMoeda, objProdutCusto.PrdcPrecoCustoNovo, objProdutCusto.PrdcPrecoVendaNovo), 2);
//            objProdutCusto.PrdcPrecoVendaSug    := TGlobal.GetInstance.Arredondar(objProdutComposicaoPreco.PrdpPrecoVenda, CasasDecimais);
//            objProdutCusto.PrdcFornecedor       := DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_FORNECEDOR.AsInteger;
//          end
//          else
//          begin
//            objProdutCusto.PrdcPrecoCustoNovo   := TGlobal.GetInstance.Arredondar((objProdutCusto.PrdcPrecoCustoCompra + objProdutCusto.PrdcCustoAdicional), 4);
//            objProdutCusto.PrdcPrecoCustoLiq    := DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_UNITARIO.AsCurrency;
//            objProdutCusto.PrdcCustoUN          := TGlobal.GetInstance.Arredondar((vCustoUN + (vCustoUN * vPorcentagem / 100)), 4);
//            objProdutCusto.PrdcPrecoVendaNovo   := DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPRD_PRECO_VENDA.AsCurrency;
//            objProdutCusto.PrdcLucroNovo        := TGlobal.GetInstance.Arredondar(TProdutoPreco.CalcularLucro(objProdutCusto.PrdcMoeda, objProdutCusto.PrdcPrecoCustoNovo, objProdutCusto.PrdcPrecoVendaNovo), 2);
//            objProdutCusto.PrdcPrecoVendaSug    := TGlobal.GetInstance.Arredondar(TProdutoPreco.CalcularPrecoVenda(objProdutCusto.PrdcPrecoCustoNovo, objProdutCusto.PrdcLucro), CasasDecimais);
//            objProdutCusto.PrdcFornecedor       := DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_FORNECEDOR.AsInteger;
//          end;
//          objProdutCusto.IncluirProdutoCusto(DMPedidoCompra.fdtrnsPedidoCompra);
//        finally
//          FreeAndNil(objProdutCusto);
//          FreeAndNil(vProduto);
//
//        end;
//      end;
//      DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.Next;
//    end;
//  finally
//    DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.EnableControls;
//  end;
end;

procedure ExcluirCustoProduto(pNotaFiscal: integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMPedidoCompra.fdtrnsPedidoCompra;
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
  DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_CUSTO_TOTAL.AsCurrency := DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_VALOR_RECEBIDO.AsCurrency +
                                                                       DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_CUSTO_ADICIONAL.AsCurrency;
end;

procedure CalcularAlterarPrecoVenda();
begin
  if (DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.State in [dsEdit]) then
    DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.Post;

  DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.Edit;
  if (DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPRD_USAR_LIGACAO.asString = 'S') then
  begin
    DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_VENDA_NOVO.asCurrency := DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_VENDA.AsCurrency;
    UClassPedidoCompraCusto.CalcularLucroNovo;
    MessageDlg('Produtos ligados não podem ter preço de venda alterados.' + sLineBreak + 'Altere o preço de ligação no Subgrupo.', mtInformation, [mbOk], 0);
  end
  else
  begin
    UClassPedidoCompraCusto.CalcularLucroNovo;
    UClassPedidoCompraCusto.AtualizarStatus;
  end;
  DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.Post;
end;

procedure CalcularAlterarMarkup();
begin
  if (DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.State in [dsEdit]) then
    DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.Post;

  DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.Edit;
  if (DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPRD_USAR_LIGACAO.asString = 'S') then
  begin
    DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_VENDA_NOVO.asCurrency := DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_VENDA.AsCurrency;
    UClassPedidoCompraCusto.CalcularLucroNovo;
    MessageDlg('Produtos ligados não podem ter preço de venda alterados.' + sLineBreak + 'Altere o preço de ligação no Subgrupo.', mtInformation, [mbOk], 0);
  end
  else
  begin
    UClassPedidoCompraCusto.CalcularPrecoVendaProduto;
    UClassPedidoCompraCusto.AtualizarStatus;
  end;
  DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.Post;
end;

procedure CalcularValorCustoAdicional();
var
  vRegistro: TBookmark;
  vCustoAdicional: Currency;
begin
  vCustoAdicional := 0;
  DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.DisableControls;
  vRegistro := DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.Bookmark;
  try
    DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.First;
    while not(DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.Eof) do
    begin
      vCustoAdicional := vCustoAdicional + DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_CUSTO_ADICIONAL.AsCurrency;
      DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.Next;
    end;
  finally
    if (vRegistro <> nil) and (DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.RecordCount > 0) then
    begin
      DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.GotoBookmark(vRegistro);
      DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.FreeBookmark(vRegistro);
    end;
    DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.EnableControls;
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_CUSTO_ADICIONAL.asCurrency := vCustoAdicional;
    UClassPedidoCompraCusto.CalcularValorCustoTotal;
  end;
end;

procedure RatearCustoAdicional();
var
  vRegistro: TBookmark;
  vPorcentagem, vCustoUN: Currency;
begin
  vPorcentagem := ((DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_CUSTO_ADICIONAL.AsCurrency * 100) /
                   (DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_VALOR_RECEBIDO.AsCurrency));

  if (vPorcentagem < 0) then vPorcentagem := 0;

  DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.DisableControls;
  vRegistro := DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.Bookmark;
  try
    DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.First;
    while not(DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.Eof) do
    begin
      DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.Edit;
      vCustoUN := TGlobal.GetInstance.Arredondar(DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPDCI_VALOR_RECEBIDO.AsCurrency / DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPDCI_QTDE_ESTOQUE.AsCurrency, 4);
      DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_CUSTO_ADICIONAL.AsCurrency := TGlobal.GetInstance.Arredondar((vCustoUN * vPorcentagem / 100), 4);
      DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_CUSTO_UN.AsCurrency          := TGlobal.GetInstance.Arredondar((vCustoUN + (vCustoUN * vPorcentagem / 100)), 4);
      UClassPedidoCompraCusto.CalcularCustonovo;
      UClassPedidoCompraCusto.CalcularLucroNovo;

      DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.Next;
    end;
  finally
    if (vRegistro <> nil) and (DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.RecordCount > 0) then
    begin
      DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.GotoBookmark(vRegistro);
      DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.FreeBookmark(vRegistro);
    end;
    DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.EnableControls;
    UClassPedidoCompraCusto.CalcularValorCustoTotal;
  end;
  end;

procedure CalcularPrecoVendaProduto();
var vProduto: TProduto;
CasasDecimais : Integer;
begin
  try
    vProduto := UClassProduto.RetornarDadosProduto(DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_PRODUTO.asinteger);
    CasasDecimais := vProduto.PrdCasasDecimaisPreco;
    if CasasDecimais = null then
       CasasDecimais := 4;

    DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_VENDA_NOVO.AsCurrency :=  TGlobal.GetInstance.Arredondar(TProdutoPreco.CalcularPrecoVenda(DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_CUSTO_NOVO.AsCurrency,
    DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_LUCRO_NOVO.AsCurrency), CasasDecimais);
  finally
    FreeAndNil(vProduto);
  end;
end;

procedure CalcularLucroNovo;
begin
  DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_LUCRO_NOVO.AsCurrency :=
  TGlobal.GetInstance.Arredondar(TProdutoPreco.CalcularLucro(DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_MOEDA.AsInteger,
                                                             DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_CUSTO_NOVO.AsCurrency,
                                                             DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_VENDA_NOVO.AsCurrency), 2);
end;

procedure CalcularCustonovo();
begin
  DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_CUSTO_NOVO.AsCurrency := (DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_CUSTO_COMPRA.AsCurrency
                                                                            + DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_CUSTO_ADICIONAL.AsCurrency);
  DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_VENDA_SUG.AsCurrency :=  TProdutoPreco.CalcularPrecoVenda(DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_CUSTO_NOVO.AsCurrency,
                                                                                                              DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_LUCRO.AsCurrency);
end;

procedure AtualizarStatus;
begin
  if (DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_VENDA_NOVO.asCurrency = DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_VENDA.AsCurrency) then
  begin
    if (DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPRD_USAR_LIGACAO.asString = 'S') then
      DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_ALTERAR_PRECO.AsString := 'L'
    else
      DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_ALTERAR_PRECO.AsString := 'N';
  end
  else
  if (DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_VENDA_NOVO.asCurrency = DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_VENDA_SUG.AsCurrency) then
    DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_ALTERAR_PRECO.AsString := 'G'
  else
    DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_ALTERAR_PRECO.AsString := 'S';
end;

procedure AtualizarCustoProdutos();
var
  objProdutCusto: TProdutoCusto;
begin
  if not(DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.Active) then
  exit;
  if not(DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.RecordCount > 0) then
    exit;
  DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.FetchAll;
  DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.First;
  DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.DisableControls;
  try
    while not(DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.Eof) do
    begin
      // Incluir Produto Custo
      objProdutCusto := TProdutoCusto.Create;
      try
        objProdutCusto.PrdcProduto          := DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_PRODUTO.AsInteger;
        objProdutCusto.PrdcPrecoCustoCompra := DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_CUSTO_COMPRA.AsCurrency;
        objProdutCusto.PrdcPrecoCustoNovo   := DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_CUSTO_NOVO.AsCurrency;
        objProdutCusto.PrdcPrecoCustoLiq    := DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_CUSTO_LIQ.AsCurrency;
        objProdutCusto.PrdcCustoAquisicao   := DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_CUSTO_AQUISICAO.AsCurrency;
        objProdutCusto.PrdcCustoContabil    := DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_CUSTO_CONTABIL.AsCurrency;
        objProdutCusto.PrdcPrecoCompra      := DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_COMPRA.AsCurrency;
        objProdutCusto.PrdcPrecoVendaNovo   := DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_VENDA_NOVO.AsCurrency;
        objProdutCusto.PrdcLucroNovo        := DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_LUCRO_NOVO.AsCurrency;
        objProdutCusto.PrdcUNCompra         := DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_UN_COMPRA.AsString;
        objProdutCusto.PrdcCustoUN          := DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_CUSTO_UN.AsCurrency;
        objProdutCusto.PrdcAlterarVenda     := DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_ALTERAR_PRECO.AsString;
        objProdutCusto.PrdcFornecedor       := DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_FORNECEDOR.AsInteger;
        objProdutCusto.PrdcDtMovimento      := DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_DT_MOVIMENTO.AsDateTime;

        objProdutCusto.AtualizarCustoVenda(DMPedidoCompra.fdtrnsPedidoCompra);
        TProdutoCusto.AtualizarCustoComposicao(DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_PRODUTO.AsInteger, DMPedidoCompra.fdtrnsPedidoCompra);
      finally
        FreeAndNil(objProdutCusto);
      end;
      DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.Next;
    end;
  finally
    DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.EnableControls;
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
  DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.DisableControls;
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

        UClassGondola.IncluirProdutoGondola(objGondola, DMPedidoCompra.fdtrnsPedidoCompra);
        Inc(vQtde);
      finally
        FreeAndNil(objGondola);
      end;
    end;
  finally
    DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.EnableControls;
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
  DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.DisableControls;
  vRegistro := DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.Bookmark;
  try
    for I := 0 to pRegistros.Controller.SelectedRecordCount - 1 do
    begin
      if (I mod 10 = 0) then
        Application.ProcessMessages;
      vItem := pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex, pRegistros.GetColumnByFieldName('PRDC_ORIGEM_ITEM').Index];
      DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.Locate('prdc_origem_item', vItem);
      if not(DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPRD_USAR_LIGACAO.asString = 'S') then
      begin
        DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.Edit;
        DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_VENDA_NOVO.AsCurrency := DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_VENDA_SUG.AsCurrency;
        UClassPedidoCompraCusto.AtualizarStatus;
        UClassPedidoCompraCusto.CalcularLucroNovo;
        DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.Post;
      end;
    end;
  finally
    if (vRegistro <> nil) and (DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.RecordCount > 0) then
    begin
      DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.GotoBookmark(vRegistro);
      DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.FreeBookmark(vRegistro);
    end;
    DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.EnableControls;
  end;
end;

end.
