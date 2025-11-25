unit UClassGerenciamento;

interface

uses FireDAC.Comp.Client, SysUtils, System.DateUtils, Vcl.Forms;

  Type
    TResumoNF = Class
    Protected
      FValorProdutos: Currency;
      FValorDescontos: Currency;
      FValorDespesas: Currency;
      FValorTotal: Currency;
      FBcIcms: Currency;
      FValorICMS: Currency;
      FValorBCST: Currency;
      FValorST: Currency;
      FValorIPI: Currency;

    Published
      property ValorProdutos : Currency read FValorProdutos write FValorProdutos;
      property ValorDescontos : Currency read FValorDescontos write FValorDescontos;
      property ValorDespesas : Currency read FValorDespesas write FValorDespesas;
      property ValorTotal : Currency read FValorTotal write FValorTotal;
      property BcIcms : Currency read FBcIcms write FBcIcms;
      property ValorICMS : Currency read FValorICMS write FValorICMS;
      property ValorBCST : Currency read FValorBCST write FValorBCST;
      property ValorST : Currency read FValorST write FValorST;
      property ValorIPI : Currency read FValorIPI write FValorIPI;

    End;

  procedure IniciarGerenciamento(pDataInicio, pDataFim: TDate);
  procedure FecharGerenciamento();

  // Recebimentos
  procedure AbrirQueryRecebimentos(pDataInicio, pDataFim: TDate);
  function RetornarTotalRecebimentosAbertos(pStatus: string; pDataInicio, pDataFim: TDate): Currency;

  // Recebimentos Baixados
  procedure AbrirQueryRecebimentosBx(pDataInicio, pDataFim: TDate);
  function RetornarTotalRecebimentosBaixados(pStatus: string; pDataInicio, pDataFim: TDate): Currency;

  // Cheques Recebidos
  procedure AbrirQueryChequesRecebidos(pDataInicio, pDataFim: TDate);
  function RetornarTotalChequeRecebido(pSituacao: string; pDataInicio, pDataFim: TDate): Currency;

  // Pagamentos
  procedure AbrirQueryPagamentos(pDataInicio, pDataFim: TDate);
  function RetornarTotalPagamentos(pStatus: string; pDataInicio, pDataFim: TDate): Currency;

  // Pagamentos Baixados
  procedure AbrirQueryPagamentosBx(pDataInicio, pDataFim: TDate);
  function RetornarTotalPagamentosBaixados(pStatus: string; pDataInicio, pDataFim: TDate): Currency;

  // Cheques Emitidos
  procedure AbrirQueryChequesEmitidos(pDataInicio, pDataFim: TDate);
  function RetornarTotalChequeEmitido(pSituacao: string; pDataInicio, pDataFim: TDate): Currency;

  // Boletos
  procedure AbrirQueryBoletos(pDataInicio, pDataFim: TDate);
  function RetornarTotalBoletos(pSituacao: string; pDataInicio, pDataFim: TDate): Currency;

  // Conta Caixa
  procedure AbrirQueryContaCaixa(pDataInicio, pDataFim: TDate);

  // Conta bancaria
  procedure AbrirQueryContaBancaria(pDataInicio, pDataFim: TDate);
  function RetornarTotalContaBancaria(pTipo, pSituacao: string; pDataInicio, pDataFim: TDate): Currency;

  // Vendas
  procedure AbrirQueryPedidoVenda(pDataInicio, pDataFim: TDate);
  function RetornarTotalPedidoVenda(pSituacao: string; pDataInicio, pDataFim: TDate): Currency;

  // Plano de Contas
  procedure AbrirQueryPlanoContas(pDataInicio, pDataFim: TDate);

  // Analise Vendedor
  procedure AbrirQueryAnaliseVendedor(pDataInicio, pDataFim: TDate);
  // Comparativo Mensal
  procedure AbrirQueryComparativoMensal(pDataBase: TDate);

  //Relatórios
  function RelBuscarValorReceberAberto(pStatus, pSistema, pTipoData, pBoletos, pCartao: string; pDataBase, pDataInicial, pDataFinal: TDate) : Currency;
  function RelBuscarValorPagarAberto(pStatus, pSistema, pTipoData: string; pDataBase, pDataInicial, pDataFinal: TDate) : Currency;
  function RelBuscarValorCheque(pStatus, pSistema, pSituacao, pTipoData: string; pDataBase, pDataInicial, pDataFinal: TDate) : Currency;
  function RelBuscarValorNF(pTipoRel, pTipoNF, pEntradaSaida, pStatus, pTipoData: string; pDataBase, pEmissaoInicial, pEmissaoFinal: TDate) : TResumoNF;


implementation

uses UDMGerenciamento, UClassGlobal, UDMBase;

procedure IniciarGerenciamento(pDataInicio, pDataFim: TDate);
begin
  UClassGerenciamento.FecharGerenciamento;

  // Abrir Query Saldo Caixa
  DMGerenciamento.fdqrySALDO_CAIXAS.Close;
  DMGerenciamento.fdqrySALDO_CAIXAS.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMGerenciamento.fdqrySALDO_CAIXAS.Open;

  // Abrir Query Saldo Conta Bancaria
  DMGerenciamento.fdqrySALDO_CONTA_BANCARIA.Close;
  DMGerenciamento.fdqrySALDO_CONTA_BANCARIA.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMGerenciamento.fdqrySALDO_CONTA_BANCARIA.Open;

  // Abrir Query Contas a Receber
  DMGerenciamento.fdqryVALOR_CONTAS_RECEBER.Close;
  DMGerenciamento.fdqryVALOR_CONTAS_RECEBER.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMGerenciamento.fdqryVALOR_CONTAS_RECEBER.ParamByName('dt_inicio').AsDate := pDataInicio;
  DMGerenciamento.fdqryVALOR_CONTAS_RECEBER.ParamByName('dt_fim').AsDate := pDataFim;
  DMGerenciamento.fdqryVALOR_CONTAS_RECEBER.Open;

  // Abrir Query Cheques a Receber
  DMGerenciamento.fdqryVALOR_CHEQUES_RECEBER.Close;
  DMGerenciamento.fdqryVALOR_CHEQUES_RECEBER.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMGerenciamento.fdqryVALOR_CHEQUES_RECEBER.ParamByName('dt_inicio').AsDate := pDataInicio;
  DMGerenciamento.fdqryVALOR_CHEQUES_RECEBER.ParamByName('dt_fim').AsDate := pDataFim;
  DMGerenciamento.fdqryVALOR_CHEQUES_RECEBER.Open;

  // Abrir Query Contas a Pagar
  DMGerenciamento.fdqryVALOR_CONTAS_PAGAR.Close;
  DMGerenciamento.fdqryVALOR_CONTAS_PAGAR.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMGerenciamento.fdqryVALOR_CONTAS_PAGAR.ParamByName('dt_inicio').AsDate := pDataInicio;
  DMGerenciamento.fdqryVALOR_CONTAS_PAGAR.ParamByName('dt_fim').AsDate := pDataFim;
  DMGerenciamento.fdqryVALOR_CONTAS_PAGAR.Open;

  // Abrir Query Cheques a Pagar
  DMGerenciamento.fdqryVALOR_CHEQUES_PAGAR.Close;
  DMGerenciamento.fdqryVALOR_CHEQUES_PAGAR.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMGerenciamento.fdqryVALOR_CHEQUES_PAGAR.ParamByName('dt_inicio').AsDate := pDataInicio;
  DMGerenciamento.fdqryVALOR_CHEQUES_PAGAR.ParamByName('dt_fim').AsDate := pDataFim;
  DMGerenciamento.fdqryVALOR_CHEQUES_PAGAR.Open;

  DMGerenciamento.fdmtbGerenciamento.Close;
  DMGerenciamento.fdmtbGerenciamento.Open;
  DMGerenciamento.fdmtbGerenciamento.EmptyDataSet;
  DMGerenciamento.fdmtbGerenciamento.Insert;
  DMGerenciamento.fdmtbGerenciamentoSALDO_CAIXA.AsCurrency     := DMGerenciamento.fdqrySALDO_CAIXASSALDO_CAIXA.AsCurrency;
  DMGerenciamento.fdmtbGerenciamentoSALDO_BANCARIO.AsCurrency  := DMGerenciamento.fdqrySALDO_CONTA_BANCARIAVALOR_SALDO.AsCurrency;
  DMGerenciamento.fdmtbGerenciamentoSALDO_TOTAL.AsCurrency     := DMGerenciamento.fdmtbGerenciamentoSALDO_BANCARIO.AsCurrency + DMGerenciamento.fdmtbGerenciamentoSALDO_CAIXA.AsCurrency;
  DMGerenciamento.fdmtbGerenciamentoCONTAS_RECEBER.AsCurrency  := DMGerenciamento.fdqryVALOR_CONTAS_RECEBERVALOR_ABERTO.AsCurrency;
  DMGerenciamento.fdmtbGerenciamentoCHEQUES_RECEBER.AsCurrency := DMGerenciamento.fdqryVALOR_CHEQUES_RECEBERCHEQUE_RECEBER.AsCurrency;
  DMGerenciamento.fdmtbGerenciamentoTOTAL_RECEBER.AsCurrency   := DMGerenciamento.fdmtbGerenciamentoCONTAS_RECEBER.AsCurrency + DMGerenciamento.fdmtbGerenciamentoCHEQUES_RECEBER.AsCurrency;
  DMGerenciamento.fdmtbGerenciamentoCONTAS_PAGAR.AsCurrency    := DMGerenciamento.fdqryVALOR_CONTAS_PAGARVALOR_ABERTO.AsCurrency;
  DMGerenciamento.fdmtbGerenciamentoCHEQUES_PAGAR.AsCurrency   := DMGerenciamento.fdqryVALOR_CHEQUES_PAGARCHEQUE_PAGAR.AsCurrency;
  DMGerenciamento.fdmtbGerenciamentoTOTAL_PAGAR.AsCurrency     := DMGerenciamento.fdmtbGerenciamentoCONTAS_PAGAR.AsCurrency + DMGerenciamento.fdmtbGerenciamentoCHEQUES_PAGAR.AsCurrency;
  DMGerenciamento.fdmtbGerenciamentoSALDO_PERIODO.AsCurrency   := DMGerenciamento.fdmtbGerenciamentoSALDO_TOTAL.AsCurrency + DMGerenciamento.fdmtbGerenciamentoTOTAL_RECEBER.AsCurrency - DMGerenciamento.fdmtbGerenciamentoTOTAL_PAGAR.AsCurrency;

  // Faturamento
  // Abrir Query Pedido Venda Aberto
  DMGerenciamento.fdqryVALOR_PEDIDO_VENDA.Close;
  DMGerenciamento.fdqryVALOR_PEDIDO_VENDA.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMGerenciamento.fdqryVALOR_PEDIDO_VENDA.ParamByName('status').AsString := 'A';
  DMGerenciamento.fdqryVALOR_PEDIDO_VENDA.ParamByName('dt_inicio').AsDate := pDataInicio;
  DMGerenciamento.fdqryVALOR_PEDIDO_VENDA.ParamByName('dt_final').AsDate := pDataFim;
  DMGerenciamento.fdqryVALOR_PEDIDO_VENDA.Open;
  DMGerenciamento.fdmtbGerenciamentoPEDIDO_AB_QTDE.AsInteger        := DMGerenciamento.fdqryVALOR_PEDIDO_VENDAQTDE_PEDIDO.AsInteger;
  DMGerenciamento.fdmtbGerenciamentoPEDIDO_AB_VALOR.AsCurrency      := DMGerenciamento.fdqryVALOR_PEDIDO_VENDAPEV_VALOR_TOTAL.AsCurrency;
  DMGerenciamento.fdmtbGerenciamentoPEDIDO_AB_VALOR_COM.AsCurrency  := DMGerenciamento.fdqryVALOR_PEDIDO_VENDAPEV_VALOR_COMISSAO.AsCurrency;
  DMGerenciamento.fdmtbGerenciamentoPEDIDO_AB_VALOR_DESC.AsCurrency := DMGerenciamento.fdqryVALOR_PEDIDO_VENDAPEV_VALOR_DESCONTO.AsCurrency;
  if (DMGerenciamento.fdqryVALOR_PEDIDO_VENDAPEV_VALOR_COMISSAO.AsCurrency > 0) and (DMGerenciamento.fdqryVALOR_PEDIDO_VENDAPEV_VALOR_TOTAL.AsCurrency > 0) then
    DMGerenciamento.fdmtbGerenciamentoPEDIDO_AB_COM.AsCurrency := (DMGerenciamento.fdqryVALOR_PEDIDO_VENDAPEV_VALOR_COMISSAO.AsCurrency * 100 / DMGerenciamento.fdqryVALOR_PEDIDO_VENDAPEV_VALOR_TOTAL.AsCurrency)
  else
    DMGerenciamento.fdmtbGerenciamentoPEDIDO_AB_COM.AsCurrency := 0;
  if (DMGerenciamento.fdqryVALOR_PEDIDO_VENDAPEV_VALOR_DESCONTO.AsCurrency > 0) and (DMGerenciamento.fdqryVALOR_PEDIDO_VENDAPEV_SUB_TOTAL.AsCurrency > 0) then
    DMGerenciamento.fdmtbGerenciamentoPEDIDO_AB_DESC.AsCurrency := (DMGerenciamento.fdqryVALOR_PEDIDO_VENDAPEV_VALOR_DESCONTO.AsCurrency * 100 / DMGerenciamento.fdqryVALOR_PEDIDO_VENDAPEV_SUB_TOTAL.AsCurrency)
  else
    DMGerenciamento.fdmtbGerenciamentoPEDIDO_AB_DESC.AsCurrency := 0;

  // Abrir Query Pedido Venda Faturado
  DMGerenciamento.fdqryVALOR_PEDIDO_VENDA.Close;
  DMGerenciamento.fdqryVALOR_PEDIDO_VENDA.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMGerenciamento.fdqryVALOR_PEDIDO_VENDA.ParamByName('status').AsString := 'F';
  DMGerenciamento.fdqryVALOR_PEDIDO_VENDA.ParamByName('dt_inicio').AsDate := pDataInicio;
  DMGerenciamento.fdqryVALOR_PEDIDO_VENDA.ParamByName('dt_final').AsDate := pDataFim;
  DMGerenciamento.fdqryVALOR_PEDIDO_VENDA.Open;
  DMGerenciamento.fdmtbGerenciamentoPEDIDO_FAT_QTDE.AsInteger        := DMGerenciamento.fdqryVALOR_PEDIDO_VENDAQTDE_PEDIDO.AsInteger;
  DMGerenciamento.fdmtbGerenciamentoPEDIDO_FAT_VALOR.AsCurrency      := DMGerenciamento.fdqryVALOR_PEDIDO_VENDAPEV_VALOR_TOTAL.AsCurrency;
  DMGerenciamento.fdmtbGerenciamentoPEDIDO_FAT_VALOR_COM.AsCurrency  := DMGerenciamento.fdqryVALOR_PEDIDO_VENDAPEV_VALOR_COMISSAO.AsCurrency;
  DMGerenciamento.fdmtbGerenciamentoPEDIDO_FAT_VALOR_DESC.AsCurrency := DMGerenciamento.fdqryVALOR_PEDIDO_VENDAPEV_VALOR_DESCONTO.AsCurrency;
  if (DMGerenciamento.fdqryVALOR_PEDIDO_VENDAPEV_VALOR_COMISSAO.AsCurrency > 0) and (DMGerenciamento.fdqryVALOR_PEDIDO_VENDAPEV_VALOR_TOTAL.AsCurrency > 0) then
    DMGerenciamento.fdmtbGerenciamentoPEDIDO_FAT_COM.AsCurrency := (DMGerenciamento.fdqryVALOR_PEDIDO_VENDAPEV_VALOR_COMISSAO.AsCurrency * 100 / DMGerenciamento.fdqryVALOR_PEDIDO_VENDAPEV_VALOR_TOTAL.AsCurrency)
  else
    DMGerenciamento.fdmtbGerenciamentoPEDIDO_FAT_COM.AsCurrency := 0;
  if (DMGerenciamento.fdqryVALOR_PEDIDO_VENDAPEV_VALOR_DESCONTO.AsCurrency > 0) and (DMGerenciamento.fdqryVALOR_PEDIDO_VENDAPEV_SUB_TOTAL.AsCurrency > 0) then
    DMGerenciamento.fdmtbGerenciamentoPEDIDO_FAT_DESC.AsCurrency := (DMGerenciamento.fdqryVALOR_PEDIDO_VENDAPEV_VALOR_DESCONTO.AsCurrency * 100 / DMGerenciamento.fdqryVALOR_PEDIDO_VENDAPEV_SUB_TOTAL.AsCurrency)
  else
    DMGerenciamento.fdmtbGerenciamentoPEDIDO_FAT_DESC.AsCurrency := 0;

  // Abrir Query Pedido Venda Bloqueado
  DMGerenciamento.fdqryVALOR_PEDIDO_VENDA.Close;
  DMGerenciamento.fdqryVALOR_PEDIDO_VENDA.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMGerenciamento.fdqryVALOR_PEDIDO_VENDA.ParamByName('status').AsString := 'B';
  DMGerenciamento.fdqryVALOR_PEDIDO_VENDA.ParamByName('dt_inicio').AsDate := pDataInicio;
  DMGerenciamento.fdqryVALOR_PEDIDO_VENDA.ParamByName('dt_final').AsDate := pDataFim;
  DMGerenciamento.fdqryVALOR_PEDIDO_VENDA.Open;
  DMGerenciamento.fdmtbGerenciamentoPEDIDO_BLOQ_QTDE.AsInteger        := DMGerenciamento.fdqryVALOR_PEDIDO_VENDAQTDE_PEDIDO.AsInteger;
  DMGerenciamento.fdmtbGerenciamentoPEDIDO_BLOQ_VALOR.AsCurrency      := DMGerenciamento.fdqryVALOR_PEDIDO_VENDAPEV_VALOR_TOTAL.AsCurrency;
  DMGerenciamento.fdmtbGerenciamentoPEDIDO_BLOQ_VALOR_COM.AsCurrency  := DMGerenciamento.fdqryVALOR_PEDIDO_VENDAPEV_VALOR_COMISSAO.AsCurrency;
  DMGerenciamento.fdmtbGerenciamentoPEDIDO_BLOQ_VALOR_DESC.AsCurrency := DMGerenciamento.fdqryVALOR_PEDIDO_VENDAPEV_VALOR_DESCONTO.AsCurrency;
  if (DMGerenciamento.fdqryVALOR_PEDIDO_VENDAPEV_VALOR_COMISSAO.AsCurrency > 0) and (DMGerenciamento.fdqryVALOR_PEDIDO_VENDAPEV_VALOR_TOTAL.AsCurrency > 0) then
    DMGerenciamento.fdmtbGerenciamentoPEDIDO_BLOQ_COM.AsCurrency := (DMGerenciamento.fdqryVALOR_PEDIDO_VENDAPEV_VALOR_COMISSAO.AsCurrency * 100 / DMGerenciamento.fdqryVALOR_PEDIDO_VENDAPEV_VALOR_TOTAL.AsCurrency)
  else
    DMGerenciamento.fdmtbGerenciamentoPEDIDO_BLOQ_COM.AsCurrency := 0;
  if (DMGerenciamento.fdqryVALOR_PEDIDO_VENDAPEV_VALOR_DESCONTO.AsCurrency > 0) and (DMGerenciamento.fdqryVALOR_PEDIDO_VENDAPEV_SUB_TOTAL.AsCurrency > 0) then
    DMGerenciamento.fdmtbGerenciamentoPEDIDO_BLOQ_DESC.AsCurrency := (DMGerenciamento.fdqryVALOR_PEDIDO_VENDAPEV_VALOR_DESCONTO.AsCurrency * 100 / DMGerenciamento.fdqryVALOR_PEDIDO_VENDAPEV_SUB_TOTAL.AsCurrency)
  else
    DMGerenciamento.fdmtbGerenciamentoPEDIDO_BLOQ_DESC.AsCurrency := 0;

  // Abrir Query Pedido Venda Cancelado
  DMGerenciamento.fdqryVALOR_PEDIDO_VENDA.Close;
  DMGerenciamento.fdqryVALOR_PEDIDO_VENDA.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMGerenciamento.fdqryVALOR_PEDIDO_VENDA.ParamByName('status').AsString := 'C';
  DMGerenciamento.fdqryVALOR_PEDIDO_VENDA.ParamByName('dt_inicio').AsDate := pDataInicio;
  DMGerenciamento.fdqryVALOR_PEDIDO_VENDA.ParamByName('dt_final').AsDate := pDataFim;
  DMGerenciamento.fdqryVALOR_PEDIDO_VENDA.Open;
  DMGerenciamento.fdmtbGerenciamentoPEDIDO_CANC_QTDE.AsInteger        := DMGerenciamento.fdqryVALOR_PEDIDO_VENDAQTDE_PEDIDO.AsInteger;
  DMGerenciamento.fdmtbGerenciamentoPEDIDO_CANC_VALOR.AsCurrency      := DMGerenciamento.fdqryVALOR_PEDIDO_VENDAPEV_VALOR_TOTAL.AsCurrency;

  // Abrir Query Pedido Venda Brinde e Bonificação
  DMGerenciamento.fdqryVALOR_PEDIDO_VENDA.Close;
  DMGerenciamento.fdqryVALOR_PEDIDO_VENDA.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMGerenciamento.fdqryVALOR_PEDIDO_VENDA.ParamByName('status').AsString := 'N';
  DMGerenciamento.fdqryVALOR_PEDIDO_VENDA.ParamByName('dt_inicio').AsDate := pDataInicio;
  DMGerenciamento.fdqryVALOR_PEDIDO_VENDA.ParamByName('dt_final').AsDate := pDataFim;
  DMGerenciamento.fdqryVALOR_PEDIDO_VENDA.Open;
  DMGerenciamento.fdmtbGerenciamentoBRINDE_QTDE.AsInteger        := DMGerenciamento.fdqryVALOR_PEDIDO_VENDAQTDE_PEDIDO.AsInteger;
  DMGerenciamento.fdmtbGerenciamentoBRINDE_VALOR.AsCurrency      := DMGerenciamento.fdqryVALOR_PEDIDO_VENDAPEV_VALOR_TOTAL.AsCurrency;

  // Abrir Query Pedido Venda Brinde e Bonificação
  DMGerenciamento.fdqryVALOR_DEVOLUCAO.Close;
  DMGerenciamento.fdqryVALOR_DEVOLUCAO.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMGerenciamento.fdqryVALOR_DEVOLUCAO.ParamByName('dt_inicial').AsDate := pDataInicio;
  DMGerenciamento.fdqryVALOR_DEVOLUCAO.ParamByName('dt_final').AsDate := pDataFim;
  DMGerenciamento.fdqryVALOR_DEVOLUCAO.Open;
  DMGerenciamento.fdmtbGerenciamentoDEV_QTDE.AsInteger        := DMGerenciamento.fdqryVALOR_DEVOLUCAOQTDE.AsInteger;
  DMGerenciamento.fdmtbGerenciamentoDEV_VALOR.AsCurrency      := DMGerenciamento.fdqryVALOR_DEVOLUCAODEV_TOTAL_DEVOLUCAO.AsCurrency;

  DMGerenciamento.fdmtbGerenciamento.Post;
end;

procedure FecharGerenciamento();
begin
  DMGerenciamento.fdqrySALDO_CAIXAS.Close;
  DMGerenciamento.fdqrySALDO_CONTA_BANCARIA.Close;
  DMGerenciamento.fdqryVALOR_CONTAS_RECEBER.Close;
  DMGerenciamento.fdqryVALOR_CONTAS_PAGAR.Close;
  DMGerenciamento.fdqryVALOR_CHEQUES_PAGAR.Close;
  DMGerenciamento.fdqryVALOR_PEDIDO_VENDA.Close;
  DMGerenciamento.fdqryVALOR_DEVOLUCAO.Close;

  DMGerenciamento.fdqryLISTA_RECEBIMENTO_AB.Close;
  DMGerenciamento.fdqryLISTA_RECEBIMENTO_BX.Close;
  DMGerenciamento.fdqryLISTA_CHEQUE_RECEBIDO.Close;
  DMGerenciamento.fdqryLISTA_PAGAMENTO_AB.Close;
  DMGerenciamento.fdqryLISTA_PAGAMENTO_BX.Close;
  DMGerenciamento.fdqryLISTA_CHEQUE_EMITIDO.Close;
  DMGerenciamento.fdqryLISTA_BOLETO.Close;
  DMGerenciamento.fdqryLISTA_CAIXA.Close;
  DMGerenciamento.fdqryLISTA_MOVIMENTO_CAIXA.Close;
  DMGerenciamento.fdqryLISTA_CONTA_BANCARIA.Close;
  DMGerenciamento.fdqryLISTA_CONTA_BANCARIA_MOV.Close;
  DMGerenciamento.fdqryLISTA_PEDIDO_VENDA.Close;
  DMGerenciamento.fdqryLISTA_PLANO_CONTAS.Close;
  DMGerenciamento.fdqryANALISE_VENDEDOR.Close;
  DMGerenciamento.fdqryANALISE_VENDEDOR_CIDADE.Close;
  DMGerenciamento.fdqryCOMPARATIVO_MENSAL.Close;
  DMGerenciamento.fdqryCOMPARATIVO_MENSAL_CIDADE.Close;
  DMGerenciamento.fdmtbGerenciamento.Close;
end;

// Recebimentos
procedure AbrirQueryRecebimentos(pDataInicio, pDataFim: TDate);
begin
  DMGerenciamento.fdqryLISTA_RECEBIMENTO_AB.Close;
  DMGerenciamento.fdqryLISTA_RECEBIMENTO_AB.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMGerenciamento.fdqryLISTA_RECEBIMENTO_AB.ParamByName('dt_inicial').AsDate     := pDataInicio;
  DMGerenciamento.fdqryLISTA_RECEBIMENTO_AB.ParamByName('dt_final').AsDate       := pDataFim;
  DMGerenciamento.fdqryLISTA_RECEBIMENTO_AB.Open;
end;

function RetornarTotalRecebimentosAbertos(pStatus: string; pDataInicio, pDataFim: TDate): Currency;
var
  Query: TFDQuery;
  vValorTotal: Currency;
  function RetornarValorJurosDebitos(): Currency;
  var
    QryJuros: TFDQuery;
  begin
    QryJuros := TFDQuery.Create(nil);
    try
      QryJuros.Connection := DMBase.fdconBase;
      QryJuros.Transaction := DMGerenciamento.fdtrnsGerenciamento;
      QryJuros.Close;
      QryJuros.SQL.Clear;
      QryJuros.SQL.Add('select ');
      QryJuros.SQL.Add(' sum((select coalesce(valor_juros, 0) from sp_rec_juros_aberto(tb_recebimento.rec_empresa, tb_recebimento.rec_id, current_date)) + coalesce(tb_recebimento.rec_valor_multa, 0)) as VALOR_TOTAL ');
      QryJuros.SQL.Add('from tb_recebimento ');
      QryJuros.SQL.Add('where ');
      QryJuros.SQL.Add('  (tb_recebimento.rec_empresa = :rec_empresa) and ');
      QryJuros.SQL.Add('  (current_date > tb_recebimento.rec_dt_vencimento) and ');
      QryJuros.SQL.Add('  (tb_recebimento.rec_cobrar_juros = ''S'') and ');
      QryJuros.SQL.Add('  (tb_recebimento.rec_aberto = ''S'') and ');
      QryJuros.SQL.Add('  (tb_recebimento.rec_status <> ''CN'') ');
      QryJuros.SQL.Add(' and (tb_recebimento.rec_dt_vencimento between :dt_inicial and :dt_final) ');

      QryJuros.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
      QryJuros.ParamByName('dt_inicial').AsDate := pDataInicio;
      QryJuros.ParamByName('dt_final').AsDate := pDataFim;
      QryJuros.Open;
      Result := QryJuros.FieldByName('VALOR_TOTAL').AsCurrency;
      QryJuros.Close;
    finally
      FreeAndNil(QryJuros);
    end;
  end;
begin
  // Verifica qual o status atual do recebimento comparando seu valor em aberto com o valor total do recebimento
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMGerenciamento.fdtrnsGerenciamento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select ');
    Query.SQL.Add(' sum((select coalesce(valor_aberto, 0) from sp_rec_aberto(tb_recebimento.rec_empresa, tb_recebimento.rec_id, current_date))) as VALOR_TOTAL ');
    Query.SQL.Add('from tb_recebimento ');
    Query.SQL.Add('where ');
    Query.SQL.Add('  (tb_recebimento.rec_empresa = :rec_empresa)  ');
    if (pStatus = 'AB') then
    begin
      Query.SQL.Add(' and (tb_recebimento.rec_tipo = ''DP'') and (tb_recebimento.rec_status in (''AB'', ''PB'')) ');
    end;
    if (pStatus = 'BL') then
    begin
      Query.SQL.Add(' and (tb_recebimento.rec_status = ''BL'') ');
    end;
    if (pStatus = 'PC') then
    begin
      Query.SQL.Add(' and (tb_recebimento.rec_status = ''PC'') ');
    end;
    if (pStatus = 'CR') then
    begin
      Query.SQL.Add(' and (tb_recebimento.rec_tipo = ''CR'') and (tb_recebimento.rec_status = ''AB'') ');
    end;
    if (pStatus = 'JR') then
    begin
      Query.SQL.Add(' and (tb_recebimento.rec_tipo = ''JR'') and (tb_recebimento.rec_status in (''AB'', ''PB'')) ');
    end;
    Query.SQL.Add(' and (tb_recebimento.rec_dt_vencimento between :dt_inicial and :dt_final) ');

    Query.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('dt_inicial').AsDate := pDataInicio;
    Query.ParamByName('dt_final').AsDate := pDataFim;
    Query.Open;
    vValorTotal := Query.FieldByName('VALOR_TOTAL').AsCurrency;
    if (pStatus = 'JR') then
      vValorTotal := vValorTotal + RetornarValorJurosDebitos;

    Result := vValorTotal;

  finally
    Query.Close;
    FreeAndNil(Query);
  end;
end;

function RetornarTotalRecebimentosBaixados(pStatus: string; pDataInicio, pDataFim: TDate): Currency;
var
  Query: TFDQuery;
  vValorTotal: Currency;
begin
  // Verifica qual o status atual do recebimento comparando seu valor em aberto com o valor total do recebimento
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMGerenciamento.fdtrnsGerenciamento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                                     ');
    Query.SQL.Add('   sum(coalesce(tb_recebimento_item.rit_valor, 0)) as rit_valor             ');
    Query.SQL.Add(' from tb_recebimento_item                                                   ');
    Query.SQL.Add(' left outer join tb_recebimento on  (tb_recebimento_item.rit_empresa = tb_recebimento.rec_empresa) and (tb_recebimento_item.rit_recebimento = tb_recebimento.rec_id) ');
    Query.SQL.Add(' where                                                                      ');
    Query.SQL.Add('    (                                                                       ');
    Query.SQL.Add('       (tb_recebimento_item.rit_empresa = :rit_empresa)                     ');
    Query.SQL.Add('    and                                                                     ');
    Query.SQL.Add('       (tb_recebimento_item.rit_acao = ''RC'')                              ');
    Query.SQL.Add('    and                                                                     ');
    Query.SQL.Add('       (tb_recebimento.rec_status <> ''CN'')                                ');
    Query.SQL.Add('    and                                                                     ');
    Query.SQL.Add('       (tb_recebimento_item.rit_especie_moeda = :EspMoeda)                  ');
    Query.SQL.Add('    and                                                                     ');
    Query.SQL.Add('       (tb_recebimento_item.rit_dt_acao between :dt_inicial and :dt_final)  ');
    Query.SQL.Add('    )                                                                       ');

    Query.ParamByName('rit_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('EspMoeda').AsString     := pStatus;
    Query.ParamByName('dt_inicial').AsDate     := pDataInicio;
    Query.ParamByName('dt_final').AsDate       := pDataFim;
    Query.Open;
    vValorTotal := Query.FieldByName('rit_valor').AsCurrency;

    Result := vValorTotal;

  finally
    Query.Close;
    FreeAndNil(Query);
  end;
end;

// Recebimentos Baixados
procedure AbrirQueryRecebimentosBx(pDataInicio, pDataFim: TDate);
begin
  DMGerenciamento.fdqryLISTA_RECEBIMENTO_BX.Close;
  DMGerenciamento.fdqryLISTA_RECEBIMENTO_BX.ParamByName('rit_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMGerenciamento.fdqryLISTA_RECEBIMENTO_BX.ParamByName('dt_inicial').AsDate     := pDataInicio;
  DMGerenciamento.fdqryLISTA_RECEBIMENTO_BX.ParamByName('dt_final').AsDate       := pDataFim;
  DMGerenciamento.fdqryLISTA_RECEBIMENTO_BX.Open;
end;

  // Cheques Recebidos
procedure AbrirQueryChequesRecebidos(pDataInicio, pDataFim: TDate);
begin
  DMGerenciamento.fdqryLISTA_CHEQUE_RECEBIDO.Close;
  DMGerenciamento.fdqryLISTA_CHEQUE_RECEBIDO.ParamByName('chr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMGerenciamento.fdqryLISTA_CHEQUE_RECEBIDO.ParamByName('dt_inicial').AsDate     := pDataInicio;
  DMGerenciamento.fdqryLISTA_CHEQUE_RECEBIDO.ParamByName('dt_final').AsDate       := pDataFim;
  DMGerenciamento.fdqryLISTA_CHEQUE_RECEBIDO.Open;
end;

function RetornarTotalChequeRecebido(pSituacao: string; pDataInicio, pDataFim: TDate): Currency;
var
  Query: TFDQuery;
  vValorTotal: Currency;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMGerenciamento.fdtrnsGerenciamento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                                         ');
    Query.SQL.Add('   sum(coalesce(tb_cheque_recebido.chr_valor_cheque, 0)) as Valor_Cheque       ');
    Query.SQL.Add('from tb_cheque_recebido                                                        ');
    Query.SQL.Add('where                                                                          ');
    Query.SQL.Add('   (                                                                           ');
    Query.SQL.Add('      (tb_cheque_recebido.chr_empresa = :chr_empresa)                          ');
    Query.SQL.Add('   and                                                                         ');
    Query.SQL.Add('      (tb_cheque_recebido.chr_situacao = :chr_situacao)                        ');
    Query.SQL.Add('   and                                                                         ');
    if (pSituacao = 'CR') or (pSituacao = 'C1') or (pSituacao = 'C2') then
      Query.SQL.Add(' (tb_cheque_recebido.chr_status = ''AB'') and (tb_cheque_recebido.chr_dt_vencimento between :dt_inicial and :dt_final) ')
    else
    begin
      Query.SQL.Add(' ((tb_cheque_recebido.chr_status = ''BX'') and (  (select first 1                                                                                   ');
      Query.SQL.Add('                                                                     tb_cheque_recebido_item.chri_dt_acao                                           ');
      Query.SQL.Add('                                                                 from tb_cheque_recebido_item                                                       ');
      Query.SQL.Add('                                                                 where                                                                              ');
      Query.SQL.Add('                                                                    (                                                                               ');
      Query.SQL.Add('                                                                       (tb_cheque_recebido_item.chri_empresa = :chr_empresa)                        ');
      Query.SQL.Add('                                                                    and                                                                             ');
      Query.SQL.Add('                                                                        not(tb_cheque_recebido_item.chri_acao in (''CN'', ''FC'', ''IN''))          ');
      Query.SQL.Add('                                                                    and                                                                             ');
      Query.SQL.Add('                                                                                                                                                    ');
      Query.SQL.Add('                                                                       (tb_cheque_recebido_item.chri_cheque_recebido = tb_cheque_recebido.chr_id)   ');
      Query.SQL.Add('                                                                    )                                                                               ');
      Query.SQL.Add('                                                                    order by tb_cheque_recebido_item.chri_sequencial desc                           ');
      Query.SQL.Add('                                                         )  >= :dt_inicial                                                                          ');
      Query.SQL.Add('                                                      )                                                                                             ');
      Query.SQL.Add('                                                 and (  (select first 1                                                                             ');
      Query.SQL.Add('                                                                     tb_cheque_recebido_item.chri_dt_acao                                           ');
      Query.SQL.Add('                                                                 from tb_cheque_recebido_item                                                       ');
      Query.SQL.Add('                                                                 where                                                                              ');
      Query.SQL.Add('                                                                    (                                                                               ');
      Query.SQL.Add('                                                                       (tb_cheque_recebido_item.chri_empresa = :chr_empresa)                        ');
      Query.SQL.Add('                                                                    and                                                                             ');
      Query.SQL.Add('                                                                        not(tb_cheque_recebido_item.chri_acao in (''CN'', ''FC'', ''IN''))          ');
      Query.SQL.Add('                                                                    and                                                                             ');
      Query.SQL.Add('                                                                       (tb_cheque_recebido_item.chri_cheque_recebido = tb_cheque_recebido.chr_id)   ');
      Query.SQL.Add('                                                                    )                                                                               ');
      Query.SQL.Add('                                                                    order by tb_cheque_recebido_item.chri_sequencial desc                           ');
      Query.SQL.Add('                                                         )  <= :dt_final                                                                            ');
      Query.SQL.Add('                                                      )                                                                                             ');
      Query.SQL.Add('        )                                                                                                                                           ');
    end;
    Query.SQL.Add('   )                                                                           ');

    Query.ParamByName('chr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('chr_situacao').AsString := pSituacao;
    Query.ParamByName('dt_inicial').AsDate := pDataInicio;
    Query.ParamByName('dt_final').AsDate := pDataFim;
    Query.Open;
    vValorTotal := Query.FieldByName('Valor_Cheque').AsCurrency;
    Result := vValorTotal;
  finally
    Query.Close;
    FreeAndNil(Query);
  end;
end;

// Pagamentos
procedure AbrirQueryPagamentos(pDataInicio, pDataFim: TDate);
begin
  DMGerenciamento.fdqryLISTA_PAGAMENTO_AB.Close;
  DMGerenciamento.fdqryLISTA_PAGAMENTO_AB.ParamByName('pag_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMGerenciamento.fdqryLISTA_PAGAMENTO_AB.ParamByName('dt_inicial').AsDate     := pDataInicio;
  DMGerenciamento.fdqryLISTA_PAGAMENTO_AB.ParamByName('dt_final').AsDate       := pDataFim;
  DMGerenciamento.fdqryLISTA_PAGAMENTO_AB.Open;
end;

function RetornarTotalPagamentos(pStatus: string; pDataInicio, pDataFim: TDate): Currency;
var
  Query: TFDQuery;
  vValorTotal: Currency;
begin
  vValorTotal := 0;
  // Verifica qual o status atual do recebimento comparando seu valor em aberto com o valor total do recebimento
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMGerenciamento.fdtrnsGerenciamento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select ');
    Query.SQL.Add(' sum((select coalesce(valor_aberto, 0) from sp_pagamento_aberto(tb_pagamento.pag_empresa, tb_pagamento.pag_id, current_date))) as VALOR_ABERTO                ');
    Query.SQL.Add('from tb_pagamento ');
    Query.SQL.Add('where ');
    Query.SQL.Add(' (tb_pagamento.pag_empresa = :pag_empresa)  ');
    Query.SQL.Add(' and (tb_pagamento.pag_status <> ''CN'') ');
    if (pStatus = 'AB') then
    begin
      Query.SQL.Add(' and (tb_pagamento.pag_tipo = ''DP'') and (tb_pagamento.pag_status in (''AB'', ''PB'')) ');
    end;
    if (pStatus = 'BL') then
    begin
      Query.SQL.Add(' and (tb_pagamento.pag_status = ''BL'') ');
    end;
    if (pStatus = 'PC') then
    begin
      Query.SQL.Add(' and (tb_pagamento.pag_status = ''PC'') ');
    end;
    if (pStatus = 'CR') then
    begin
      Query.SQL.Add(' and (tb_pagamento.pag_tipo = ''CR'') and (tb_pagamento.pag_status = ''AB'') ');
    end;
    if (pStatus = 'JR') then
    begin
      Query.SQL.Add(' and (tb_pagamento.pag_tipo = ''JR'') and (tb_pagamento.pag_status in (''AB'', ''PB'')) ');
    end;

    Query.SQL.Add(' and (tb_pagamento.pag_dt_vencimento between :dt_inicial and :dt_final) ');

    Query.ParamByName('pag_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('dt_inicial').AsDate := pDataInicio;
    Query.ParamByName('dt_final').AsDate := pDataFim;
    Query.Open;
    vValorTotal := Query.FieldByName('VALOR_ABERTO').AsCurrency;

    Result := vValorTotal;

  finally
    Query.Close;
    FreeAndNil(Query);
  end;

end;

// Pagamentos Baixados
procedure AbrirQueryPagamentosBx(pDataInicio, pDataFim: TDate);
begin
  DMGerenciamento.fdqryLISTA_PAGAMENTO_BX.Close;
  DMGerenciamento.fdqryLISTA_PAGAMENTO_BX.ParamByName('pit_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMGerenciamento.fdqryLISTA_PAGAMENTO_BX.ParamByName('dt_inicial').AsDate     := pDataInicio;
  DMGerenciamento.fdqryLISTA_PAGAMENTO_BX.ParamByName('dt_final').AsDate       := pDataFim;
  DMGerenciamento.fdqryLISTA_PAGAMENTO_BX.Open;
end;

function RetornarTotalPagamentosBaixados(pStatus: string; pDataInicio, pDataFim: TDate): Currency;
var
  Query: TFDQuery;
  vValorTotal: Currency;
begin
  // Verifica qual o status atual do recebimento comparando seu valor em aberto com o valor total do recebimento
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMGerenciamento.fdtrnsGerenciamento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                                     ');
    Query.SQL.Add('   sum(coalesce(tb_pagamento_item.pit_valor, 0)) as pit_valor             ');
    Query.SQL.Add(' from tb_pagamento_item                                                   ');
    Query.SQL.Add(' left outer join tb_pagamento on  (tb_pagamento_item.pit_empresa = tb_pagamento.pag_empresa) and (tb_pagamento_item.pit_pagamento = tb_pagamento.pag_id) ');
    Query.SQL.Add(' where                                                                      ');
    Query.SQL.Add('    (                                                                       ');
    Query.SQL.Add('       (tb_pagamento_item.pit_empresa = :pit_empresa)                     ');
    Query.SQL.Add('    and                                                                     ');
    Query.SQL.Add('       (tb_pagamento_item.pit_acao = ''PG'')                              ');
    Query.SQL.Add('    and                                                                     ');
    Query.SQL.Add('       (tb_pagamento.pag_status <> ''CN'')                                ');
    Query.SQL.Add('    and                                                                     ');
    Query.SQL.Add('       (tb_pagamento_item.pit_especie_moeda = :EspMoeda)                  ');
    Query.SQL.Add('    and                                                                     ');
    Query.SQL.Add('       (tb_pagamento_item.pit_dt_acao between :dt_inicial and :dt_final)  ');
    Query.SQL.Add('    )                                                                       ');

    Query.ParamByName('pit_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('EspMoeda').AsString     := pStatus;
    Query.ParamByName('dt_inicial').AsDate     := pDataInicio;
    Query.ParamByName('dt_final').AsDate       := pDataFim;
    Query.Open;
    vValorTotal := Query.FieldByName('pit_valor').AsCurrency;

    Result := vValorTotal;

  finally
    Query.Close;
    FreeAndNil(Query);
  end;
end;

  // Cheques Emitidos
procedure AbrirQueryChequesEmitidos(pDataInicio, pDataFim: TDate);
begin
  DMGerenciamento.fdqryLISTA_CHEQUE_EMITIDO.Close;
  DMGerenciamento.fdqryLISTA_CHEQUE_EMITIDO.ParamByName('che_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMGerenciamento.fdqryLISTA_CHEQUE_EMITIDO.ParamByName('dt_inicial').AsDate     := pDataInicio;
  DMGerenciamento.fdqryLISTA_CHEQUE_EMITIDO.ParamByName('dt_final').AsDate       := pDataFim;
  DMGerenciamento.fdqryLISTA_CHEQUE_EMITIDO.Open;
end;

function RetornarTotalChequeEmitido(pSituacao: string; pDataInicio, pDataFim: TDate): Currency;
var
  Query: TFDQuery;
  vValorTotal: Currency;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMGerenciamento.fdtrnsGerenciamento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                                         ');
    Query.SQL.Add('   sum(coalesce(tb_cheque_emitido.che_valor_cheque, 0)) as Valor_Cheque       ');
    Query.SQL.Add('from tb_cheque_emitido                                                        ');
    Query.SQL.Add('where                                                                          ');
    Query.SQL.Add('   (                                                                           ');
    Query.SQL.Add('      (tb_cheque_emitido.che_empresa = :che_empresa)                          ');
    Query.SQL.Add('   and                                                                         ');
    Query.SQL.Add('      (tb_cheque_emitido.che_status = :che_status)                        ');
    Query.SQL.Add('   and                                                                         ');
    if (pSituacao = 'AB') then
      Query.SQL.Add('      (tb_cheque_emitido.che_dt_vencimento between :dt_inicial and :dt_final) ')
    else
    if (pSituacao = 'CP') then
      Query.SQL.Add('      (tb_cheque_emitido.che_dt_compesacao between :dt_inicial and :dt_final) ');
    Query.SQL.Add('   )                                                                           ');

    Query.ParamByName('che_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('che_status').AsString := pSituacao;
    Query.ParamByName('dt_inicial').AsDate := pDataInicio;
    Query.ParamByName('dt_final').AsDate := pDataFim;
    Query.Open;
    vValorTotal := Query.FieldByName('Valor_Cheque').AsCurrency;
    Result := vValorTotal;
  finally
    Query.Close;
    FreeAndNil(Query);
  end;
end;

// Boletos
procedure AbrirQueryBoletos(pDataInicio, pDataFim: TDate);
begin
  DMGerenciamento.fdqryLISTA_BOLETO.Close;
  DMGerenciamento.fdqryLISTA_BOLETO.ParamByName('bol_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMGerenciamento.fdqryLISTA_BOLETO.ParamByName('dt_inicial').AsDate     := pDataInicio;
  DMGerenciamento.fdqryLISTA_BOLETO.ParamByName('dt_final').AsDate       := pDataFim;
  DMGerenciamento.fdqryLISTA_BOLETO.Open;
end;

function RetornarTotalBoletos(pSituacao: string; pDataInicio, pDataFim: TDate): Currency;
var
  Query: TFDQuery;
  vValorTotal: Currency;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMGerenciamento.fdtrnsGerenciamento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                                ');
    Query.SQL.Add('   sum(coalesce(tb_boleto.bol_valor_documento, 0)) as Valor_Boleto    ');
    Query.SQL.Add('from tb_boleto                                                        ');
    Query.SQL.Add('where                                                                 ');
    Query.SQL.Add('   (                                                                  ');
    Query.SQL.Add('      (tb_boleto.bol_empresa = :bol_empresa)                          ');
    if (pSituacao = 'A') or (pSituacao = 'E') then
      Query.SQL.Add('   and (tb_boleto.bol_status in (''A'', ''E'')) and (tb_boleto.bol_dt_vencimento between :dt_inicial and :dt_final) ')
    else
    if (pSituacao = 'B') then
      Query.SQL.Add('   and (tb_boleto.bol_status = ''B'') and (tb_boleto.bol_dt_baixa between :dt_inicial and :dt_final) ')
    else
    if (pSituacao = 'T') then
      Query.SQL.Add('   and (tb_boleto.bol_status = ''T'') and (tb_boleto.bol_dt_antecipacao between :dt_inicial and :dt_final) ');
    Query.SQL.Add('   )                                                                  ');

    Query.ParamByName('bol_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('dt_inicial').AsDate := pDataInicio;
    Query.ParamByName('dt_final').AsDate := pDataFim;
    Query.Open;
    vValorTotal := Query.FieldByName('Valor_Boleto').AsCurrency;
    Result := vValorTotal;
  finally
    Query.Close;
    FreeAndNil(Query);
  end;
end;

// Conta Caixa
procedure AbrirQueryContaCaixa(pDataInicio, pDataFim: TDate);
begin
  DMGerenciamento.fdqryLISTA_CAIXA.Close;
  DMGerenciamento.fdqryLISTA_CAIXA.Open;

  DMGerenciamento.fdqryLISTA_MOVIMENTO_CAIXA.Close;
  DMGerenciamento.fdqryLISTA_MOVIMENTO_CAIXA.ParamByName('mov_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMGerenciamento.fdqryLISTA_MOVIMENTO_CAIXA.ParamByName('dt_inicial').AsDate     := pDataInicio;
  DMGerenciamento.fdqryLISTA_MOVIMENTO_CAIXA.ParamByName('dt_final').AsDate       := pDataFim;
  DMGerenciamento.fdqryLISTA_MOVIMENTO_CAIXA.Open;
end;

// Conta bancaria
procedure AbrirQueryContaBancaria(pDataInicio, pDataFim: TDate);
begin
  DMGerenciamento.fdqryLISTA_CONTA_BANCARIA.Close;
  DMGerenciamento.fdqryLISTA_CONTA_BANCARIA.Open;

  DMGerenciamento.fdqryLISTA_CONTA_BANCARIA_MOV.Close;
  DMGerenciamento.fdqryLISTA_CONTA_BANCARIA_MOV.ParamByName('cbcm_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMGerenciamento.fdqryLISTA_CONTA_BANCARIA_MOV.ParamByName('dt_inicial').AsDate     := pDataInicio;
  DMGerenciamento.fdqryLISTA_CONTA_BANCARIA_MOV.ParamByName('dt_final').AsDate       := pDataFim;
  DMGerenciamento.fdqryLISTA_CONTA_BANCARIA_MOV.Open;
end;

function RetornarTotalContaBancaria(pTipo, pSituacao: string; pDataInicio, pDataFim: TDate): Currency;
var
  Query: TFDQuery;
  vValorTotal: Currency;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMGerenciamento.fdtrnsGerenciamento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                                                     ');
    Query.SQL.Add('        sum(coalesce(tb_conta_bancaria_mov.cbcm_valor, 0)) as Valor_Mov                     ');
    Query.SQL.Add(' from tb_conta_bancaria_mov                                                                 ');
    Query.SQL.Add(' where                                                                                      ');
    Query.SQL.Add('    (                                                                                       ');
    Query.SQL.Add('       (tb_conta_bancaria_mov.cbcm_empresa = :cbcm_empresa)                                 ');
    Query.SQL.Add('    and                                                                                     ');
    Query.SQL.Add('       (tb_conta_bancaria_mov.cbcm_debito_credito = :cbcm_debito_credito)                   ');
    Query.SQL.Add('    and                                                                                     ');
    Query.SQL.Add('       (tb_conta_bancaria_mov.cbcm_dt_emissao between :dt_inicial and :dt_final)            ');
    Query.SQL.Add('    and                                                                                                                            ');
    Query.SQL.Add('     (                                                                                                                             ');
    if (pSituacao = 'P') then
      Query.SQL.Add('      ((tb_conta_bancaria_mov.cbcm_status = ''P'') and (tb_conta_bancaria_mov.cbcm_dt_compensado between :dt_inicial and :dt_final)) ')
    else
    if (pSituacao = 'A') then
      Query.SQL.Add('      ((tb_conta_bancaria_mov.cbcm_status = ''A'') and (tb_conta_bancaria_mov.cbcm_dt_agendado between :dt_inicial and :dt_final))   ');
    Query.SQL.Add('     )                                                                                                                             ');
    Query.SQL.Add('    )                                                                                       ');
    Query.ParamByName('cbcm_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('cbcm_debito_credito').AsString := pTipo;
    Query.ParamByName('dt_inicial').AsDate := pDataInicio;
    Query.ParamByName('dt_final').AsDate := pDataFim;
    Query.Open;
    vValorTotal := Query.FieldByName('Valor_Mov').AsCurrency;
    Result := vValorTotal;
  finally
    Query.Close;
    FreeAndNil(Query);
  end;
end;

// Vendas
procedure AbrirQueryPedidoVenda(pDataInicio, pDataFim: TDate);
begin
  DMGerenciamento.fdqryLISTA_PEDIDO_VENDA.Close;
  DMGerenciamento.fdqryLISTA_PEDIDO_VENDA.ParamByName('pev_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMGerenciamento.fdqryLISTA_PEDIDO_VENDA.ParamByName('dt_inicial').AsDate     := pDataInicio;
  DMGerenciamento.fdqryLISTA_PEDIDO_VENDA.ParamByName('dt_final').AsDate       := pDataFim;
  DMGerenciamento.fdqryLISTA_PEDIDO_VENDA.Open;
end;

function RetornarTotalPedidoVenda(pSituacao: string; pDataInicio, pDataFim: TDate): Currency;
var
  Query: TFDQuery;
  vValorTotal: Currency;
begin
  // Verifica qual o status atual do recebimento comparando seu valor em aberto com o valor total do recebimento
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMGerenciamento.fdtrnsGerenciamento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                                   ');
    if (pSituacao = 'D') then
      Query.SQL.Add('     sum(coalesce(tb_pedido_venda.pev_valor_desconto,0)) as valor_Total ')
    else
      Query.SQL.Add('     sum(coalesce(tb_pedido_venda.pev_valor_total,0)) as valor_Total    ');
    Query.SQL.Add(' from tb_pedido_venda                                                     ');
    Query.SQL.Add(' where                                                                    ');
    Query.SQL.Add('    (                                                                     ');
    Query.SQL.Add('       (tb_pedido_venda.pev_empresa = :pev_empresa)                       ');
    Query.SQL.Add('    and                                                                   ');
    Query.SQL.Add('       (                                                                  ');
    if (pSituacao = 'A') then
      Query.SQL.Add('         ((tb_pedido_venda.pev_status = ''A'') and (tb_pedido_venda.pev_dt_emissao between :dt_inicial and :dt_final)) ')
    else
    if (pSituacao = 'G') then
      Query.SQL.Add('         ((tb_pedido_venda.pev_status = ''G'') and (tb_pedido_venda.pev_dt_emissao between :dt_inicial and :dt_final)) ')
    else
    if (pSituacao = 'B') then
      Query.SQL.Add('         ((tb_pedido_venda.pev_status = ''B'') and (tb_pedido_venda.pev_dt_emissao between :dt_inicial and :dt_final)) ');
    if (pSituacao = 'F') then
      Query.SQL.Add('         ((tb_pedido_venda.pev_status = ''F'') and (tb_pedido_venda.pev_dt_faturamento between :dt_inicial and :dt_final)) ')
    else
    if (pSituacao = 'C') then
      Query.SQL.Add('         ((tb_pedido_venda.pev_status = ''C'') and (tb_pedido_venda.pev_dt_cancelamento between :dt_inicial and :dt_final)) ')
    else
    if (pSituacao = 'D') then
    begin
      Query.SQL.Add('         ((tb_pedido_venda.pev_status in (''A'', ''G'', ''B'')) and (tb_pedido_venda.pev_dt_emissao between :dt_inicial and :dt_final)) ');
      Query.SQL.Add('        or                                                                                                                              ');
      Query.SQL.Add('         ((tb_pedido_venda.pev_status = ''F'') and (tb_pedido_venda.pev_dt_faturamento between :dt_inicial and :dt_final))              ');
    end;
    Query.SQL.Add('       )                                                                                                                          ');
    Query.SQL.Add('    )                                                                                                                             ');

    Query.ParamByName('pev_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('dt_inicial').AsDate     := pDataInicio;
    Query.ParamByName('dt_final').AsDate       := pDataFim;
    Query.Open;
    vValorTotal := Query.FieldByName('valor_Total').AsCurrency;

    Result := vValorTotal;

  finally
    Query.Close;
    FreeAndNil(Query);
  end;
end;

// Plano de Contas
procedure AbrirQueryPlanoContas(pDataInicio, pDataFim: TDate);
begin
  DMGerenciamento.fdqryLISTA_PLANO_CONTAS.Close;
  DMGerenciamento.fdqryLISTA_PLANO_CONTAS.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMGerenciamento.fdqryLISTA_PLANO_CONTAS.ParamByName('dt_inicial').AsDate := pDataInicio;
  DMGerenciamento.fdqryLISTA_PLANO_CONTAS.ParamByName('dt_final').AsDate   := pDataFim;
  DMGerenciamento.fdqryLISTA_PLANO_CONTAS.Open;
end;

// Analise Vendedor
procedure AbrirQueryAnaliseVendedor(pDataInicio, pDataFim: TDate);
begin
  DMGerenciamento.fdqryANALISE_VENDEDOR.Close;
  DMGerenciamento.fdqryANALISE_VENDEDOR.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMGerenciamento.fdqryANALISE_VENDEDOR.ParamByName('dt_inicial').AsDate := pDataInicio;
  DMGerenciamento.fdqryANALISE_VENDEDOR.ParamByName('dt_final').AsDate   := pDataFim;
  DMGerenciamento.fdqryANALISE_VENDEDOR.Open;

  DMGerenciamento.fdqryANALISE_VENDEDOR_CIDADE.Close;
  DMGerenciamento.fdqryANALISE_VENDEDOR_CIDADE.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMGerenciamento.fdqryANALISE_VENDEDOR_CIDADE.ParamByName('dt_inicial').AsDate := pDataInicio;
  DMGerenciamento.fdqryANALISE_VENDEDOR_CIDADE.ParamByName('dt_final').AsDate   := pDataFim;
  DMGerenciamento.fdqryANALISE_VENDEDOR_CIDADE.Open;
end;

// Comparativo Mensal
procedure AbrirQueryComparativoMensal(pDataBase: TDate);
begin
  DMGerenciamento.fdqryCOMPARATIVO_MENSAL.Close;
  DMGerenciamento.fdqryCOMPARATIVO_MENSAL.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMGerenciamento.fdqryCOMPARATIVO_MENSAL.ParamByName('dt_base').AsDate   := pDataBase;
  DMGerenciamento.fdqryCOMPARATIVO_MENSAL.Open;

  DMGerenciamento.fdqryCOMPARATIVO_MENSAL_CIDADE.Close;
  DMGerenciamento.fdqryCOMPARATIVO_MENSAL_CIDADE.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMGerenciamento.fdqryCOMPARATIVO_MENSAL_CIDADE.ParamByName('dt_base').AsDate   := pDataBase;
  DMGerenciamento.fdqryCOMPARATIVO_MENSAL_CIDADE.Open;
end;

function RelBuscarValorReceberAberto(pStatus, pSistema, pTipoData, pBoletos, pCartao: string; pDataBase, pDataInicial, pDataFinal: TDate) : Currency;
var
  Query: TFDQuery;
  vValorTotal: Currency;
begin
  Result := 0;
  Query := TFDQuery.Create(nil);
  Query.Connection := DMBase.fdconBase;
  Query.Transaction := DMGerenciamento.fdtrnsGerenciamento;

  try
    with Query do
    begin
      Close;
      SQL.Clear;
      SQL.Add(' select                                                                                                                                                               ');
      SQL.Add('     sum(coalesce(tb_recebimento.rec_valor, 0)) as rec_valor,                                                                                                         ');
      SQL.Add('     sum(coalesce(tb_recebimento.rec_valor, 0) -                                                                                                                      ');
      SQL.Add('         coalesce(tb_recebimento.rec_valor_desc_cartao, 0) -                                                                                                          ');
      SQL.Add('         coalesce(tb_recebimento.rec_valor_desconto, 0) +                                                                                                             ');
      SQL.Add('         coalesce(tb_recebimento.rec_valor_acrescimo, 0) +                                                                                                            ');
      SQL.Add('         coalesce(iif(tb_recebimento.rec_cobrar_juros = ''S'' and :DataBase > tb_recebimento.rec_dt_vencimento, coalesce(tb_recebimento.rec_valor_multa, 0) +           ');
      SQL.Add('                       (select coalesce(valor_juros, 0) from sp_rec_juros_aberto(tb_recebimento.rec_empresa, tb_recebimento.rec_id, :DataBase)) , 0), 0)              ');
      SQL.Add('       +  (coalesce(tb_recebimento.rec_valor_juros, 0) )                                                                                                              ');
      SQL.Add('     )as VALOR_DOCUMENTO,                                                                                                                                             ');
      SQL.Add('     sum((select coalesce(valor_aberto, 0) from sp_recebimento_aberto(tb_recebimento.rec_empresa, tb_recebimento.rec_id, :DataBase))) as VALOR_ABERTO,                ');
      SQL.Add('     sum((select                                                                                                                                                      ');
      SQL.Add('         SUM(COALESCE(tb_rec_item.rit_valor, 0)) VALOR                                                                                                                ');
      SQL.Add('     from tb_recebimento_item tb_rec_item                                                                                                                             ');
      SQL.Add('     where                                                                                                                                                            ');
      SQL.Add('        (                                                                                                                                                             ');
      SQL.Add('           (tb_rec_item.rit_empresa = :rec_empresa)                                                                                                                   ');
      SQL.Add('        and                                                                                                                                                           ');
      SQL.Add('           (tb_rec_item.rit_recebimento = tb_recebimento.rec_id)                                                                                                      ');
      SQL.Add('        and                                                                                                                                                           ');
      SQL.Add('          (tb_rec_item.rit_acao = ''RC'')                                                                                                                               ');
      SQL.Add('        ))) as VALOR_PAGO                                                                                                                                             ');
      SQL.Add('  from tb_recebimento                                                                                                                                                 ');
      SQL.Add('    left outer join tb_cliente on (tb_recebimento.rec_cliente = tb_cliente.cli_id)                                                                                    ');
      SQL.Add('    left outer join tb_vendedor on (tb_cliente.cli_vendedor = tb_vendedor.vdr_id)                                                                                     ');
      SQL.Add('    left outer join tb_regiao on (tb_cliente.cli_regiao = tb_regiao.reg_id)                                                                                           ');
      SQL.Add('    left outer join tb_cliente_grupo on (tb_cliente.cli_grupo = tb_cliente_grupo.clig_id)                                                                             ');
      SQL.Add('  where (tb_recebimento.rec_empresa = :rec_empresa) ');
      SQL.Add('  and (tb_recebimento.rec_dt_emissao <= :DataBase)  ');
      SQL.Add('  and (tb_recebimento.rec_status <> ''CN'')         ');
      SQL.Add('  and (tb_recebimento.rec_tipo <> ''CR'')           ');

      //SQL.Add('  and (coalesce(tb_recebimento.rec_boleto, ''N'') <> ''S'') ');

      if (pSistema = 'S') then
        SQL.Add(' and (tb_recebimento.rec_sistema = ''S'') ')
      else
      if (pSistema = 'N') then
        SQL.Add(' and (coalesce(tb_recebimento.rec_sistema, ''N'') <> ''S'') ');

      SQL.Add(' and (tb_recebimento.rec_dt_vencimento between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );

      ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
      ParamByName('DataBase').AsDate := pDataBase;

//      SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqlresumoreceber.txt');

      Open();

      if (FieldByName('VALOR_ABERTO').AsCurrency > 0) then
        Result := FieldByName('VALOR_ABERTO').AsCurrency;
    end;
  finally
    Query.Close;
    FreeAndNil(Query);
  end;
end;

function RelBuscarValorPagarAberto(pStatus, pSistema, pTipoData: string; pDataBase, pDataInicial, pDataFinal: TDate) : Currency;
var
  Query: TFDQuery;
  vValorTotal: Currency;
begin
  Result := 0;
  Query := TFDQuery.Create(nil);
  Query.Connection := DMBase.fdconBase;
  Query.Transaction := DMGerenciamento.fdtrnsGerenciamento;
  try
    with Query do
    begin
      Close;
      SQL.Clear;
      SQL.Add('select');
      SQL.Add('    sum((select coalesce(valor_aberto, 0) from sp_pagamento_aberto(tb_pagamento.pag_empresa, tb_pagamento.pag_id, :DataBase))) as VALOR_ABERTO');
      SQL.Add('from tb_pagamento');
      SQL.Add(' where (tb_pagamento.pag_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');
      SQL.Add(' and (tb_pagamento.pag_dt_emissao <= :DataBase                                 )');

      if (pStatus <> EmptyStr) and (pStatus = 'A')then  // Abertos
      begin
        if (pDataBase = getDate) then
          SQL.Add(' and (tb_pagamento.pag_status in (''AB'', ''PB'', ''PC'')) ')
        else
          SQL.Add(' and ((select coalesce(valor_aberto, 0) from sp_pagamento_aberto(tb_pagamento.pag_empresa, tb_pagamento.pag_id, :DataBase)) > 0) ')
      end
      else
      if (pStatus <> EmptyStr) and (pStatus = 'B')then  // Baixados
        SQL.Add(' and (tb_pagamento.pag_status in (''BX'', ''PB'')) ')
      else
        SQL.Add(' and (tb_pagamento.pag_status <> ''CN'') ');

      SQL.Add(' and (tb_pagamento.pag_tipo <> ''CR'') ');

      if (pSistema <> EmptyStr) then
      begin
        if (pSistema = 'S') then
          SQL.Add(' and (tb_pagamento.pag_sistema = ''S'')' )
        else
          SQL.Add(' and ((tb_pagamento.pag_sistema <> ''S'') or (tb_pagamento.pag_sistema is Null))  ');
      end;

      if (pTipoData = 'E') then
        SQL.Add(' and (tb_pagamento.pag_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );

      if (pTipoData = 'V') then
        SQL.Add(' and (tb_pagamento.pag_dt_vencimento between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );

      if (pTipoData = 'P') then
      begin
        SQL.Add('   and                                                                                                                                                                      ' );
        SQL.Add('   (tb_pagamento.pag_id in (select                                                                                                                                          ' );
        SQL.Add('                                tb_pagamento_item.pit_pagamento                                                                                                             ' );
        SQL.Add('                            from tb_pagamento_item                                                                                                                          ' );
        SQL.Add('                            where                                                                                                                                           ' );
        SQL.Add('                               (tb_pagamento_item.pit_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) +                                                                 ' )');
        SQL.Add('                               and                                                                                                                                          ' );
        SQL.Add('                               (tb_pagamento_item.pit_dt_acao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );
        SQL.Add('                               and                                                                                                                                          ' );
        SQL.Add('                               (tb_pagamento_item.pit_acao = ''PG'')                                                                                                        ' );
        SQL.Add('                               and                                                                                                                                          ' );
        SQL.Add('                               (tb_pagamento_item.pit_pagamento = tb_pagamento.pag_id)                                                                                      ' );
        SQL.Add('                           )                                                                                                                                                ' );
        SQL.Add('   )                                                                                                                                                                        ' );
      end;

      ParamByName('DataBase').AsDate := pDataBase;
      //raise Exception.Create(SQL.text);
      Open();

      if (FieldByName('VALOR_ABERTO').AsCurrency > 0) then
        Result := FieldByName('VALOR_ABERTO').AsCurrency;
    end;
  finally
    Query.Close;
    FreeAndNil(Query);
  end;
end;

function RelBuscarValorCheque(pStatus, pSistema, pSituacao, pTipoData: string; pDataBase, pDataInicial, pDataFinal: TDate) : Currency;
var
  Query: TFDQuery;
  vValorTotal: Currency;
begin
  Result := 0;
  Query := TFDQuery.Create(nil);
  Query.Connection := DMBase.fdconBase;
  Query.Transaction := DMGerenciamento.fdtrnsGerenciamento;
  try
    with Query do
    begin
      Close;
      SQL.Clear;
      SQL.Add('   select                                                                                                                                                ');
      SQL.Add('   sum(tb_cheque_recebido.chr_valor_cheque) as VALOR_ABERTO  ');

      SQL.Add(' from tb_cheque_recebido                                                                                                                                 ');
      SQL.Add(' where (tb_cheque_recebido.chr_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');

      if (pSistema <> EmptyStr) then
      begin
        if (pSistema = 'N') then
          SQL.Add(' and (tb_cheque_recebido.chr_sistema <>  ''S'')')
        else
          SQL.Add(' and (tb_cheque_recebido.chr_sistema = ' + QuotedStr(pSistema) + ')');
      end;

      if (pStatus <> EmptyStr) then
        SQL.Add(' and (tb_cheque_recebido.chr_status = ''AB'') or (tb_cheque_recebido.chr_status = ''C1'') or (tb_cheque_recebido.chr_status = ''C2'') ')
      else
        SQL.Add(' and (tb_cheque_recebido.chr_status <> ''CN'') ');

      if (pSituacao <> EmptyStr) then
        SQL.Add(' and (tb_cheque_recebido.chr_situacao = ' + QuotedStr(pSituacao) + ')')
      else
        SQL.Add(' and (tb_cheque_recebido.chr_situacao <> ''CC'') ');

      if (pTipoData = 'E') then
      begin
        SQL.Add(' and (tb_cheque_recebido.chr_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );
        //SQL.Add(' order by tb_cheque_recebido.chr_dt_emissao');
      end
      else
      if (pTipoData = 'V') then
      begin
        SQL.Add(' and (tb_cheque_recebido.chr_dt_vencimento between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );
        //SQL.Add(' order by tb_cheque_recebido.chr_dt_vencimento');
      end
      else
      begin
        SQL.Add('and  (tb_cheque_recebido.chr_id in (select  first 1                                                                     ');
        SQL.Add('                                        tb_cheque_recebido_item.chri_cheque_recebido                                    ');
        SQL.Add('                                    from tb_cheque_recebido_item                                                        ');
        SQL.Add('                                    where                                                                               ');
        SQL.Add('                                       (                                                                                ');
        SQL.Add('                                          (tb_cheque_recebido_item.chri_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')');
        SQL.Add('                                       and                                                                              ');
        SQL.Add('                                          (tb_cheque_recebido_item.chri_cheque_recebido = tb_cheque_recebido.chr_id)    ');
        SQL.Add('                                       and (tb_cheque_recebido_item.chri_acao = ' + QuotedStr(pTipoData) + ')                             ');
        SQL.Add('                                       and (tb_cheque_recebido_item.chri_dt_acao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ') ');
        SQL.Add('                                                                                                                        ');
        SQL.Add('                                     )                                                                                  ');
        SQL.Add('                                    order by tb_cheque_recebido_item.chri_dt_acao desc )                                ');
        SQL.Add('      )                                                                                                                 ');
        SQL.Add(' order by data_ultimo_processamento');
      end;

      //raise Exception.Create(SQL.text);
      Open();

      if (FieldByName('VALOR_ABERTO').AsCurrency > 0) then
        Result := FieldByName('VALOR_ABERTO').AsCurrency;
    end;
  finally
    Query.Close;
    FreeAndNil(Query);
  end;
end;

function RelBuscarValorNF(pTipoRel, pTipoNF, pEntradaSaida, pStatus, pTipoData: string; pDataBase, pEmissaoInicial, pEmissaoFinal: TDate) : TResumoNF;
var
  Query: TFDQuery;
  vValorTotal: Currency;
  objNF : TResumoNF;
  vDtIni, vDtFim: TDate;
begin
  //Seto a data
  vDtIni := StartOfTheMonth(pDataBase);
  vDtFim := pDataBase;

  Query := TFDQuery.Create(nil);
  Query.Connection := DMBase.fdconBase;
  Query.Transaction := DMGerenciamento.fdtrnsGerenciamento;

  objNF := TResumoNF.Create();

  objNF.ValorProdutos  := 0;
  objNF.ValorDescontos := 0;
  objNF.ValorDespesas  := 0;
  objNF.ValorTotal     := 0;
  objNF.BcIcms         := 0;
  objNF.ValorICMS      := 0;
  objNF.ValorBCST      := 0;
  objNF.ValorST        := 0;
  objNF.ValorIPI       := 0;

  try
    with Query do
    begin
      Close;
      SQL.Clear;
      SQL.Add('select                                                                                   ');
      SQL.Add('     sum(coalesce(tb_nota_fiscal.nf_valor_produtos, 0)) as VALOR_PRODUTOS,               ');
      SQL.Add('     sum(coalesce(tb_nota_fiscal.nf_valor_desconto, 0)) as VALOR_DESCONTO,               ');
      SQL.Add('     sum(coalesce(tb_nota_fiscal.nf_valor_despesas, 0)) as VALOR_DESPESAS,               ');
      SQL.Add('     sum(coalesce(tb_nota_fiscal.nf_valor_total, 0)) as VALOR_TOTAL,                     ');
      SQL.Add('     sum(coalesce(tb_nota_fiscal.nf_valor_bc_icms, 0)) as BC_ICMS,                       ');
      SQL.Add('     sum(coalesce(tb_nota_fiscal.nf_valor_icms, 0)) as VALOR_ICMS,                       ');
      SQL.Add('     sum(coalesce(tb_nota_fiscal.nf_valor_bc_st, 0)) as VALOR_BC_ST,                     ');
      SQL.Add('     sum(coalesce(tb_nota_fiscal.nf_valor_st, 0)) as VALOR_ST,                           ');
      SQL.Add('     sum(coalesce(tb_nota_fiscal.nf_valor_ipi, 0)) as VALOR_IPI                          ');
      SQL.Add(' from tb_nota_fiscal                                                                     ');
      SQL.Add(' where (tb_nota_fiscal.nf_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');

      if (pEntradaSaida <> EmptyStr) then
        SQL.Add(' and (tb_nota_fiscal.nf_entrada_saida = ' + QuotedStr(pEntradaSaida) + ')' );

      if (pStatus <> EmptyStr) then
      begin
        if (pStatus = 'T') then // Se status igual a TRANSMITIDA,  Selecionar tb as NF com Status TRANSMITIDA E ENVIADA POR EMAIL
          SQL.Add(' and ((tb_nota_fiscal.nf_status = ''T'') or (tb_nota_fiscal.nf_status = ''E'')) ' )
        else // CANCELADAS
          SQL.Add(' and (tb_nota_fiscal.nf_status = ''C'') ' )
      end;

      if ((vDtIni  > 0) and (vDtFim >= vDtIni)) then
        SQL.Add(' and (tb_nota_fiscal.nf_dt_emissao between ' + TGlobal.GetInstance.DataSQL(vDtIni) + ' and ' + TGlobal.GetInstance.DataSQL(vDtFim) + ')' );

      //raise Exception.Create(SQL.text);
      Open();

      if (Query.RecordCount > 0) then
      begin
        objNF.ValorProdutos  := FieldByName('VALOR_PRODUTOS').AsCurrency;
        objNF.ValorDescontos := FieldByName('VALOR_DESCONTO').AsCurrency;
        objNF.ValorDespesas  := FieldByName('VALOR_DESPESAS').AsCurrency;
        objNF.ValorTotal     := FieldByName('VALOR_TOTAL').AsCurrency;
        objNF.BcIcms         := FieldByName('BC_ICMS').AsCurrency;
        objNF.ValorICMS      := FieldByName('VALOR_ICMS').AsCurrency;
        objNF.ValorBCST      := FieldByName('VALOR_BC_ST').AsCurrency;
        objNF.ValorST        := FieldByName('VALOR_ST').AsCurrency;
        objNF.ValorIPI       := FieldByName('VALOR_IPI').AsCurrency;
      end;
      Result := objNF;
    end;
  finally
    Query.Close;
    FreeAndNil(Query);
    //FreeAndNil(objNF);
  end;
end;

end.
