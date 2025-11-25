unit UClassPedidoVenda;

interface

uses UClassGlobal, Forms, UDMPedidoVenda, System.SysUtils, FireDAC.Comp.Client, UDMBase, DB, UClassAuditoria, Vcl.Controls, RDPrint, UClassProduto,
     UClassCliente, UClassRecebimento, UClassNaturezaOperacao, UDMNotaFiscalEmitida, UClassNotaFiscalEmitida, UClassBoleto, UDMConferePedidoTablet,
     Vcl.Dialogs, UClassGrade, UDMProduto, UClassNCMGrupo, UClassEstado,
     UClassCidade, System.Math, UClassPlanoContas, UDMPlanoContas,
  UClassMovContaRealizado, UClassTabelaPreco, UClassCarga, UDMCarga, StrUtils, Classes, ACBrDFeUtil;

type
  TProdutoPedidoVenda = Class
  Protected
    FPpvEmpresa          : Integer;
    FPpvIdPedido         : Integer;
    FPpvSequencia        : Integer;
    FPpvProduto          : Integer;
    FPpvUNVenda          : string;
    FPpvValorUnitario    : Currency;
    FPpvValorDesconto    : Currency;
    FPpvValorTotal       : Currency;
    FPpvValorAcrescimo   : currency;
    FPpvValorFrete       : Currency;
    FPpvQtdFrete         : Currency;
    FPpvGrade            : Integer;
    FPpvSubTotal         : Currency;
    FPpvValorComissao    : Currency;
    FPpvDescricao        : String;
    FPpvDesconto         : Currency;
    FPpvAcrescimo        : Currency;
    FPpvComissao         : Currency;
    FPpvFrete            : Currency;
    FPpvFatorConversao   : String;
    FPpvQtdConversao     : Currency;
    FPpvTipoProduto      : String;
    FPpvValorUnitarioNF  : Currency;
    FPpvValorTotalNF     : Currency;
    FPpvSelecionado      : string;
    FPpvDescontoRateado  : Currency;
    FPpvAcrescimoRateado : Currency;
    FPpvTipoDesconto     : string;
    FPpvTipoAcrescimo    : string;
    FPpvMetragem         : Currency;
    FPpvPesoBruto        : Currency;
    FPpvPesoLiquido      : Currency;
    FPpvTabelaPreco      : Integer;
    FPpvTipoTabelaPreco  : string;
    FPpvTabPrecoDescAcre : Currency;


  Published
    property PpvEmpresa          : Integer   read FPpvEmpresa            write FPpvEmpresa             ;
    property PpvIdPedido         : Integer   read FPpvIdPedido           write FPpvIdPedido            ;
    property PpvSequencia        : Integer   read FPpvSequencia          write FPpvSequencia           ;
    property PpvProduto          : Integer   read FPpvProduto            write FPpvProduto             ;
    property PpvUNVenda          : string    read FPpvUNVenda            write FPpvUNVenda             ;
    property PpvValorUnitario    : Currency  read FPpvValorUnitario      write FPpvValorUnitario       ;
    property PpvValorDesconto    : Currency  read FPpvValorDesconto      write FPpvValorDesconto       ;
    property PpvValorTotal       : Currency  read FPpvValorTotal         write FPpvValorTotal          ;
    property PpvValorAcrescimo   : currency  read FPpvValorAcrescimo     write FPpvValorAcrescimo      ;
    property PpvValorFrete       : Currency  read FPpvValorFrete         write FPpvValorFrete          ;
    property PpvQtdFrete         : Currency  read FPpvQtdFrete           write FPpvQtdFrete            ;
    property PpvGrade            : Integer   read FPpvGrade              write FPpvGrade               ;
    property PpvSubTotal         : Currency  read FPpvSubTotal           write FPpvSubTotal            ;
    property PpvValorComissao    : Currency  read FPpvValorComissao      write FPpvValorComissao       ;
    property PpvDescricao        : String    read FPpvDescricao          write FPpvDescricao           ;
    property PpvDesconto         : Currency  read FPpvDesconto           write FPpvDesconto            ;
    property PpvAcrescimo        : Currency  read FPpvAcrescimo          write FPpvAcrescimo           ;
    property PpvComissao         : Currency  read FPpvComissao           write FPpvComissao            ;
    property PpvFrete            : Currency  read FPpvFrete              write FPpvFrete               ;
    property PpvFatorConversao   : string    read FPpvFatorConversao     write FPpvFatorConversao      ;
    property PpvQtdConversao     : currency  read FPpvQtdConversao       write FPpvQtdConversao        ;
    property PpvTipoProduto      : string    read FPpvTipoProduto        write FPpvTipoProduto         ;
    property PpvValorUnitarioNF  : Currency  read FPpvValorUnitarioNF    write FPpvValorUnitarioNF     ;
    property PpvValorTotalNF     : Currency  read FPpvValorTotalNF       write FPpvValorTotalNF        ;
    property PpvSelecionado      : String    read FPpvSelecionado        write FPpvSelecionado         ;
    property PpvDescontoRateado  : Currency  read FPpvDescontoRateado    write FPpvDescontoRateado     ;
    property PpvAcrescimoRateado : Currency  read FPpvAcrescimoRateado   write FPpvAcrescimoRateado    ;
    property PpvTipoDesconto     : string    read FPpvTipoDesconto       write FPpvTipoDesconto        ;
    property PpvTipoAcrescimo    : string    read FPpvTipoAcrescimo      write FPpvTipoAcrescimo       ;
    property PpvMetragem         : Currency  read FPpvMetragem           write FPpvMetragem            ;
    property PpvPesoBruto        : currency  read FPpvPesoBruto          write FPpvPesoBruto           ;
    property PpvPesoLiquido      : Currency  read FPpvPesoLiquido        write FPpvPesoLiquido         ;
    property PpvTabelaPreco      : Integer   read FPpvTabelaPreco        write FPpvTabelaPreco         ;
    property PpvTipoTabelaPreco  : string    read FPpvTipoTabelaPreco    write FPpvTipoTabelaPreco     ;
    property PpvTabPrecoDescAcre : Currency  read FPpvTabPrecoDescAcre   write FPpvTabPrecoDescAcre    ;

  End;

  TPedidoItemGrade = Class
  Protected
    FPevgEmpresa: Integer;
    FPevgPedido: Integer;
    FPevgPedidoItem: Integer;
    FPevgGrade: TGrade;
    FPevgQuantidade: Currency;
    FPevgPrecoVenda: Currency;
    FPevgObs: String;
  Published
    property PevgEmpresa      : Integer  read FPevgEmpresa    write FPevgEmpresa;
    property PevgPedido       : Integer  read FPevgPedido     write FPevgPedido;
    property PevgPedidoItem   : Integer  read FPevgPedidoItem write FPevgPedidoItem;
    property PevgGrade        : TGrade   read FPevgGrade      write FPevgGrade;
    property PevgQuantidade   : Currency read FPevgQuantidade write FPevgQuantidade;
    property PevgPrecoVenda   : Currency read FPevgPrecoVenda write FPevgPrecoVenda;
    property PevgObs          : String   read FPevgObs        write FPevgObs;
  End;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure AbrirQuery(pAbertura: TParametro);

  procedure FiltrarQueryPedidoVenda(pStatus, pTipoData, pPedidoCliente, pPedidoVendedor, pCodigoPedido, pCliente, pVendedor, pNatOp, pFormaPagto, pTipoFrete, pTransportador, pProduto: string; pDataInicial, pDataFinal: TDate);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure CalcularValorPedidoVenda(Acao: string);
  procedure CalcularValorRecebido();
  procedure AtualizaStatusRecepcaoPedido(pIdRecepcao, pIdVendedor : integer; pStatus: string; pTransacao : TFDTransaction);
  function ExisteMovimentacaoRecebimentoCriado(var msg: string): Boolean;
  procedure AtualizarDadosPedidoDuplicado(pPedido: integer);
  function DuplicarPedidoVenda(pIdPedido: Integer): Integer;
  procedure LimparDadosLiberacao(pPedido: integer);
  procedure LimparDadosCarga(pPedido: integer);
  procedure VerificarLimiteCredito();

  // movimentação de Caixa
  procedure LancarMovimentacaoCaixa();
  procedure AbrirQueryImpressao(pCarga, pCodInicio, pCodFim: integer; pAjuste: currency = -1);
  procedure FecharQueryImpressao;
  procedure AbrirQueryImpressaoItens(pPedido: integer);
  procedure FecharQueryImpressaoItens;
  procedure ImprimirPedido(pCarga, pCodInicio, pCodFim: integer; pAjuste: Currency = -1);
  procedure ImprimirOrdemProducao(pPedido: integer);
  procedure CalcularDescontoPedido(pTipo: string; pValor: Currency);
  procedure CalcularAcrescimoPedido(pTipo: string; pValor: Currency);
  procedure RatearDescontoPedidoItem(pPedido: Integer; pValor: Currency);
  procedure RatearAcrescimoPedidoItem(pPedido: Integer; pValor: Currency);
  procedure RetornarDadosPesquisaPedidoVenda(pPedido: integer);
  procedure AtualizarCargaPedido(pPedido, pTransportador, pTipoFrete, pCarga, pOrdem: Integer; pStatus, pPlaca, pPlacaUF, pRNTRC: string; pDtSaida: TDate; pTransacao: TFDTransaction);

  //Itens
  procedure AbrirQueryItem(pAbertura: TParametro);
  procedure IniciarCadastroItem(Acao: string; pAbertura: TParametro);
  function VerificaExistenciaProduto(pPedido, pProduto: integer; pUN: String): Boolean;
  procedure AbrirQueryListaItens(pAberturaItem : TParametro);
  procedure AtualizarQueryListaItens(pAberturaItem : TParametro);
  function VerificarItemEstoqueZerado(pPDV: integer): Boolean;
  procedure ExcluirPedidoVendaItem(pPedido: integer);
  procedure RecalcularItensPedido(pFormaPagto: Boolean);
  procedure RecalcularComissao(pComissao: Currency);
  procedure RecalcularComissaoSupervisor(pComissao: Currency);
  procedure RecalcularItensPedidoNF(pAjuste: Currency = -1);
  function RetornarPedidosCliente(pPedido: integer): string;
  function RetornarPedidosVendedor(pPedido: integer): string;

  procedure FiltrarQueryItem(pCodBarras: String; NrVenda : Integer);
  procedure LimparFiltroItem(sqlPadrao : string);
  function CancelaItem : Boolean;
  procedure GuardaSQLPadrao;
  //Método para inclusão do item no pedido pela CONFERÊNCIA.
  procedure IncluirItem(Qtd_Digitada : Currency; pObjProduto: TProdutoPedidoVenda);
  procedure RatearOutrasDespesasAcessorias();  //Rateia o valor de outras despesas da capa para os itens sem somar no total do item.
  procedure CalculaDespesaAcessoria();

  //procedure AtualizarQueryListaItens(pAberturaItem: TParametro);
  procedure FecharQueryListaItens();
  procedure FinalizarCadastroItem(Botao, Acao: string);
  function SequencialPedidoItens(pPedido: Integer): Integer;
  function SequencialPedidoItensEntrega(pPedido, pSeqProduto: Integer): Integer;
  procedure CalcularValorPedidoItem(Acao: string);
  procedure CalcularSaldoFlexItem(Acao: string);
  function RetornarQueryPesquisaPedidoVenda(): TFDQuery;
  procedure FecharQueryPesquisaPedidoVenda();
  procedure CarregarDadosFormaPagtoItem();

  // Item NF
  procedure AbrirQueryItemNF(pAbertura: TParametro);
  procedure IniciarCadastroItemNF(Acao: string; pAbertura: TParametro);
  procedure FinalizarCadastroItemNF(Botao, Acao: string);
  procedure TributosComercio(pNatOp: TNaturezaOperacao; pProduto: TProduto; pUFDest, pRegime: String);
  procedure TributosIndustria(pObjNCMTributacao: TNCMTributo; pProduto: TProduto; pRegime: String);
  procedure CarregarTributacao(pAcao: string; pProduto: TProduto);

  procedure CalcularICMSItem();
  procedure CalcularSTItem();
  procedure CalcularPIS;
  procedure CalcularCOFINS;
  procedure CalcularPartilhaICMS;
  procedure CalcularValorNotaFiscalItem(Acao: string);

  // Grade
  procedure AbrirQueryListaGradesItem(pAberturaItem : TParametro);
  procedure FecharQueryListaGradesItem();
  procedure AbrirQueryListaGrades(pAbertura: TParametro);
  procedure FecharQueryListaGrades();
  procedure AbrirPesquisaGrades();
  procedure FecharPesquisaGrades();
  function SequencialPedidoItensGrade(pPedido, pItem: Integer): Integer;
  function RetornaQtdeGrade(pPedido, pItem, pGrade: Integer): Currency;
  function RetornarItemGrade(pPedido, pItem, pGrade: Integer): TPedidoItemGrade;
  procedure ExcluirGradesPedido(pPedido: Integer; pItem: Integer = 0);
  procedure IncluirGradesItemPedido();
  procedure CalcularValorItemGrade(pAcao: String);


  // Faturamento
  procedure AlterarSelecaoItens(pPDV: Integer; pSelecionar: string);
  procedure CalcularValorNotaFiscal(pPedido: Integer; pAjuste: Currency; pDestacaDescAcresc: string);
  procedure MovimentarEstoque(pAcao : string);

  // Lançar Movimentação Plano de Contas
  procedure MovimentarPlanoContasRealizado(pMovConta, pPlanoContas: integer; pValorMov: Currency);
  procedure MovimentarConta(pHistorico: String; pContaDebito, pContaCredito: Integer; pValor: Currency; pGerarRealizado: Boolean = False);
  procedure LancarMovimentacaoPlanoContas();
  procedure LancarMovimentacaoPlanoContasEstoque(pGeraFinanceiro: string);

  // Gerar Nota Fiscal
  procedure GerarNotaFiscal();
  procedure ExcluirNotaFiscal(pNotaFiscal: Integer);
  procedure IncluirItemGradeNotaFiscal(pAbertura: TParametro);
  procedure IncluirItemNotaFiscal(pAbertura: TParametro);
  procedure GerarItensNotaFiscal();

  // Financeiro
  procedure AbrirQueryListaRecebimentos(pPDV: integer);
  procedure AtualizarQueryListaRecebimentos(pPDV: integer);
  procedure FecharQueryListaRecebimentos();
  procedure GerarRecebimentos(pFormaPagto, pIdOrigem, pCliente, pVendedor: integer; pOrigem, pDocumento, pObservacao, pSistema: string; pObjEspecieMoeda: array of TEspecieMoeda; pValorTotal, pValorImposto, pValorEntrada, pPercComissao: Currency; pTransacao: TFDTransaction; pContaDebito: Integer = 0; pContaCredito: Integer = 0; pSupervisor: Integer = 0; pPercComissaoSup: Currency = 0);
  procedure GerarFinanceiro();
  procedure ExcluiFinanceiro(pCancelarExcluir: String);
  procedure GerarBoletos(pBoletoConf: integer; pImprimirBoleto: Boolean = True);
  // Parcelas
  procedure AbrirQueryListaParcelas(pPedidoVenda: Integer);
  procedure FecharQueryListaParcelas();
  function SequencialPedidoParcelas(pPedido: Integer): Integer;
  procedure IncluirParcela(pPedido, pDias: Integer; pEspecieMoeda: String);
  procedure ExcluirParcelas(pPedido: integer);
  procedure GerarParcelas(pPedido, pNrParcelas, pIntervaloDias: integer);
  procedure RecalcularParcelasS(pRecebimento: integer);
  procedure RecalcularParcelasN(pRecebimento: integer);
  function RetornarDescricaoParcelas(pPedido: Integer): string;

  // Abrir Query Mov. Contas
  procedure AbrirQueryMovPlanoContas();
  procedure FecharQueryMovPlanoContas();

  //Relatórios
  procedure AbrirQueryRelatorioPedido(pTipoData, pStatus, pQuebra, pClassificacao: String; pDataInicial, pDataFinal : TDate; pFormaPgto, pVendedor, pCliente, pNatOperacao, pGrupoCliente: integer);
  procedure AbrirQueryRelatorioPedidoItem(pTipoData, pStatus, pQuebra, pClassificacao: String; pDataInicial, pDataFinal : TDate; pFormaPgto, pVendedor, pCliente, pNatOperacao, pGrupoCliente: integer);
  procedure AbrirQueryRelVendasProdutos(pSistema, pLocalVenda, pStatus, pFiltro, pGrupo, pMarca, pProduto, pCliente, pVendedor, pCidade, pEstado, pNatOp, pClassificacao, pOrdem: string; pDataInicial, pDataFinal: TDate);
  procedure AbrirQueryRelatorioVendaGrupoCliente(pCliente, pGrupoCliente: string; pDataInicial, pDataFinal : TDate);
  procedure AbrirQueryEtqPedido(pPedido: integer);
  procedure AbrirQueryRelProdutosVendidos(pSistema, pLocalVenda, pStatus, pFiltro, pGrupo, pMarca, pProduto, pCliente, pVendedor, pCidade, pEstado, pNatOp, pClassificacao, pOrdem: string; pDataInicial, pDataFinal: TDate);
  procedure FecharQueryRelatorioPedido;
  procedure FecharQueryRelVendasProdutos;
  procedure FecharQueryRelVendasProdutositens;
  procedure FecharQueryRelatorioVendaGrupoCliente;
  procedure FecharQueryEtqPedido();
  procedure FecharQueryRelProdutosVendidos;
  procedure PrepararRelatorioItens();

  // Importação do Pedido de Compra de outra empresa
  procedure AbrirQueryImportarCompra(pEmpresa, pCompra: Integer);
  procedure AbrirQueryImportarCompraItem(pEmpresa, pCompra: Integer);
  procedure FecharQueryImportarCompra();
  procedure CarregarItensPedido();
  procedure ImportarItensCompra(pParametroAbertura: TParametro);
  procedure CarregarDadosProduto();

  // Relatorio Separação de Pedidos
  procedure AlterarSelecaoPedidosRelSeparacao(pValor: string);
  procedure AbrirQueryPedidoVendaSel(pStatus: string; pRegiao, pVendedor, pCidade: Integer; pDataInicial, pDataFinal: TDate);
  procedure FecharQueryRelSeparacaoPedidoSel();
  procedure AbrirQueryRelResumoItensImprimir();
  procedure FecharQueryRelResumoItensImprimir();
  // Resumo Produtos Carga
  procedure ImprimirResumoItensPedidos();

  procedure AbrirQueryRelResumoSemGradeImprimir();
  procedure FecharQueryRelResumoSemGradeImprimir();
  procedure ImprimirResumoSemGrade();


  //Configuraçãoes padrão do pedido de venda
  procedure AbrirQueryConf();
  procedure FecharQueryConf();
  procedure IniciarCadastroConf();
  procedure FinalizarCadastroConf(Botao: string);

  //Desconto
  function RetornarValorAplicarDesc(pPedido: Integer): Currency;

  // Ordens de Produção
  procedure AbrirQueryOP(pPedidoVenda: Integer);
  procedure FecharQueryOP();
  procedure GerarOrdensProducao();
  procedure IncluirOrdemProducao();
  procedure ImprimePedidoFast(pPedido_Inicial, pPedido_Final: integer; pCarga: integer; pAjuste: Currency = -1);
  procedure ImprimePedidoCarregamento(pPedido_Inicial, pPedido_Final: integer; pCarga: integer; pAjuste: Currency = -1);
  procedure ImprimePedidoRomaneio(pPedido_Inicial, pPedido_Final: integer; pCarga: integer; pAjuste: Currency = -1);

  procedure AbrirQueryImpressaoPedidoMestreFast(pPedido_Inicial, pPedido_Final: Integer; pCarga: Integer; pAjuste: Currency = -1);
  procedure AbrirQueryImpressaoPedidoDetalheFast(pPedido: Integer);
  procedure AbrirQueryImpressaoPedidoFinanceiroFast(pPedido: Integer);
  procedure FecharQueryImpressaoPedidoMestreFast;
  procedure FecharQueryImpressaoPedidoDetalheFast;
  procedure FecharQueryImpressaoPedidoFinanceiroFast;

  //Localização Geográfica
  procedure AbrirQueryLocalizacaoGeografica(pIdPedidoVenda, pIdVendedor : integer);
  procedure FecharQueryLocalizacaoGeografica;

  //Etiquetas
  procedure AbrirQueryListaItensEtiquetas(pPedido: integer);
  procedure AbrirQueryPedidoVendaEtiquetas(pPedInicial, pPedFinal: Integer; pPedidos: string = '');
  procedure AtualizarQuantidadeItemEtiqueta(pPedido: integer);
  procedure AtualizarQuantidadeItemEtiquetaCX(pPedido: integer);
  procedure FecharQueryListaItensEtiquetas();
  procedure FecharQueryPedidoVendaEtiquetas();

  //Selecionar Pedidos
  procedure AbrirQuerySelecionarPedidos(pDataInicial, pDataFinal: TDate);
  procedure AbrirQuerySelecionarItensPedidos(pDataInicial, pDataFinal: TDate);
  procedure FecharQuerySelecionarPedidos();
  procedure FecharQuerySelecionarItensPedidos();
  procedure AlterarSelecaoPedidos(pValor: string);
  procedure AbrirQueryPedidosSelecionados();
  procedure DesmarcarTodosPedidosSelecionados(pTransacao: TFDTransaction; pEmpresa: integer = 0);

  //Alimenta a tabela temporaria
  procedure PreencherDadosTabela(pPedido_Inicial, pPedido_Final: integer; pCarga: integer; pAjuste: Currency = -1);

  // Juntar Pedidos de Venda
  procedure AbrirQueryJuntarPedidos(pCliente, pCarga: Integer);
  procedure AbrirQueryJuntarItens(pPedido: integer);
  procedure AbrirQueryJuntarItemNF(pPedido, pItem: Integer);
  procedure AbrirQueryJuntarGradesItem(pPedido, pItem: Integer);
  procedure FecharQueryJuntarPedidos;
  procedure PreencherDadosParcelas;
  procedure PreencherDadosCapaPedido();
  procedure AtualizarPedidosUnidos(pNovoPedido: integer);
  procedure IncluirItensJuntarPedidos();
  procedure IncluirPedidoCarga(pCarga, pPedido, pOrdem: Integer);
  function IncluirCapaJuntarPedido(pAcao: string): Integer;
  procedure GerarParcelasJuntarPedidos(pNrParcelas, pIntervaloDias: integer);
  function JuntarPedidos(pAcao: string = ''): Integer;

  procedure MontarImpressao(pPedido: Integer);
  function ExportarRelPDF(pPedido: Integer; pImprimir: string = 'N'): string;
  procedure EnviarPedidoEmail(pAssunto, pMensagem: string; pListaDestinatarios, pListaAnexos: TStringList);
  function BuscaValorDolarPedido(pPedido: Integer): string;

  //Espelho pedido de venda
  procedure AbrirQueryEspelhoPedioVenda(pPedInicial, pPedFinal: Integer);

  var
  // Querys para Lançar a Auditoria
    vValorAplicavel: Currency;
    sqlPadraoLista, vSqlPadraoPesquisaProduto : string;
    QryAnterior, QryNovo: TFDQuery;
    vHint: THintWindow;
    vNotaFiscal: Integer;
    QryItemAnterior, QryItemNovo: TFDQuery;
    QryItemNFAnterior, QryItemNFNovo: TFDQuery;
    vAcaoManutencao: string; // Variavel que vai controlar a Ação do formulario de Manutenção
                             // Importante para verificar se Manutenção Abriu como Edição grava Auditoria dos Itens
implementation

uses UDMBoleto, UClassNCM, UClassCFOP, UDMEmpresa, UManNotaFiscalEmitida,
  UClassCaixa, UClassMovimentoCaixa, UClassOrdemProducao,
  UDMOrdemProducao, UClassMovimentoConta, UClassFormaPagto, UClassCotacao;


procedure AbrirQueryConf();
begin
  DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIG.Close;
  DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIG.ParamByName('pvc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIG.Open;
end;

procedure FecharQueryConf();
begin
  DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIG.Close;
end;

procedure IniciarCadastroConf();
begin
  // Abrir Query Configuração
  UClassPedidoVenda.AbrirQueryConf;
  // Se não encontrar registro inclui um registro de configuração
  if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIG.RecordCount = 0) then
  begin
    vAcaoConf := 'I';
    DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIG.Insert;
    DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_PEDIDO_VENDA_CONFIG');
  end
  else // Se encontrar coloca em edição
  begin
    DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIG.Edit;
    vAcaoConf := 'A';
    // Copiar Query para Auditar
    QryAnteriorConf := TFDQuery.Create(nil);
    QryAnteriorConf.Connection := DMBase.fdconBase;
    QryAnteriorConf.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
    QryAnteriorConf.Close;
    QryAnteriorConf.SQL.Clear;
    QryAnteriorConf.SQL.Text := DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIG.SQL.Text;
    QryAnteriorConf.ParamByName('pvc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnteriorConf.Open;
  end;
end;

procedure FinalizarCadastroConf(Botao: string);
begin
  if (Botao = 'CON') then
  begin
    // Gravar Auditoria
    QryNovoConf := DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIG;
    UClassAuditoria.AuditarQuery('TB_PEDIDO_VENDA_CONFIG', 'PEDIDO VENDA CONFIG', DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_EMPRESA.AsString, 'CONFIGURACAO PEDIDO COMPRA', vAcaoConf, getNow, QryAnteriorConf, QryNovoConf, DMPedidoVenda.fdtrnsPedidoVenda, TGlobal.GetInstance.UsuId);
    // Gravar configuração
    if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIG.State in [dsEdit, dsInsert]) then
    DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIG.Post;
    // Comitar e fechar Transação
    if (DMPedidoVenda.fdtrnsPedidoVenda.Active) then
      DMPedidoVenda.fdtrnsPedidoVenda.Commit;
  end
  else
  if (Botao = 'CAN') then
  begin
    if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIG.State in [dsEdit]) then
      DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIG.Cancel;
    if (DMPedidoVenda.fdtrnsPedidoVenda.Active) then
      DMPedidoVenda.fdtrnsPedidoVenda.Rollback;
  end;
  DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIG.Close;
  UClassAuditoria.FecharQueryAuditoriaRegistro;
end;

procedure AbrirQueryLista();
var
  SqlPadrao: String;
begin
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.Close;

  if (TGlobal.GetInstance.UsuSimularTablet = 'S') then
  begin
    SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA);
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Clear;
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add(SqlPadrao);
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add(' where (tb_pedido_venda.pev_empresa = :pev_empresa) and    ');
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('       (tb_pedido_venda.pev_status in (''A'', ''O'')) and  ');
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('       (tb_pedido_venda.pev_vendedor = :pev_vendedor)      ');
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add(' order by tb_pedido_venda.pev_id desc                      ');
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.ParamByName('pev_vendedor').AsInteger := TGlobal.GetInstance.UsuVendedor;
  end;

  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.ParamByName('pev_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.Open();
end;

procedure FecharQueryLista();
begin
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.Close;
  if (DMPedidoVenda.fdtrnsPedidoVenda.Active) then
    DMPedidoVenda.fdtrnsPedidoVenda.Commit;
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  // Abrir Query Lista Itens
  UClassPedidoVenda.AbrirQueryListaItens(pAbertura);

  UClassPedidoVenda.AbrirQueryListaGrades(pAbertura);

  // Abrir Query Recebimentos
  UClassPedidoVenda.AbrirQueryListaRecebimentos(pAbertura.pInteger01);

  //Abrur a Query de Configuração
  UclassPedidoVenda.AbrirQueryConf;

  // Abrir Query para manutenção da Pedido
  DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Close;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDA.ParamByName('pev_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDA.ParamByName('pev_id').AsInteger := pAbertura.pInteger01;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Open;

  // Parcelas
  UClassPedidoVenda.AbrirQueryListaParcelas(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger);

  // Abrir Query Lista OPs
  UClassPedidoVenda.AbrirQueryOP(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger);

  //Abrir Query Localização Geográfica.
  UclassPedidoVenda.ABrirQueryLocalizacaoGeografica(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_RECEPCAO_PEDIDO.AsInteger, DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VENDEDOR.AsInteger);
end;

procedure AbrirQueryListaItens(pAberturaItem : TParametro);
begin
  // Abrir Query Pedido Itens
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Close;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.ParamByName('pevi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.ParamByName('pevi_pedido_venda').AsInteger := pAberturaItem.pInteger01;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Open();
  // Abrir Query Pedido Itens Entregues
  DMPedidoVenda.fdqryLISTA_PED_VENDA_ITEM_ENTREGUE.Close;
  DMPedidoVenda.fdqryLISTA_PED_VENDA_ITEM_ENTREGUE.ParamByName('peve_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryLISTA_PED_VENDA_ITEM_ENTREGUE.ParamByName('peve_pedido_venda').AsInteger := pAberturaItem.pInteger01;
  DMPedidoVenda.fdqryLISTA_PED_VENDA_ITEM_ENTREGUE.Open();
end;

procedure AtualizarQueryListaItens(pAberturaItem : TParametro);
begin
  // Abrir Query Pedido Itens
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.ParamByName('pevi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.ParamByName('pevi_pedido_venda').AsInteger := pAberturaItem.pInteger01;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Refresh();
  // Abrir Query Pedido Itens Entregues
  DMPedidoVenda.fdqryLISTA_PED_VENDA_ITEM_ENTREGUE.ParamByName('peve_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryLISTA_PED_VENDA_ITEM_ENTREGUE.ParamByName('peve_pedido_venda').AsInteger := pAberturaItem.pInteger01;
  DMPedidoVenda.fdqryLISTA_PED_VENDA_ITEM_ENTREGUE.Refresh();
end;

procedure FecharQueryListaItens();
begin
  // Fechar Query Pedido Itens
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Close;
  // Fechar Query Pedido Itens Entregue
  DMPedidoVenda.fdqryLISTA_PED_VENDA_ITEM_ENTREGUE.Close;
end;

procedure FiltrarQueryPedidoVenda(pStatus, pTipoData, pPedidoCliente, pPedidoVendedor, pCodigoPedido, pCliente, pVendedor, pNatOp, pFormaPagto, pTipoFrete, pTransportador, pProduto: string; pDataInicial, pDataFinal: TDate);
var
  SqlPadrao: String;
begin
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA);
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Clear;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add(SqlPadrao);
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add(' where (tb_pedido_venda.pev_empresa = :pev_empresa )');
  //Status venda
  if (pStatus <> EmptyStr) then
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add(' and (tb_pedido_venda.pev_status = ' + QuotedStr(pStatus) + ')' );
  //Código pedido do cliente
  if (pPedidoCliente <> EmptyStr) then
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add(' and (tb_pedido_venda.pev_cod_ped_cliente = ' + QuotedStr(pPedidoCliente) + ')' );
  //Código pedido do vendedor
  if (pPedidoVendedor <> EmptyStr) then
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add(' and (tb_pedido_venda.pev_cod_ped_vendedor = ' + QuotedStr(pPedidoVendedor) + ')' );
  //Código pedido de venda
  if (pCodigoPedido <> EmptyStr) then
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add(' and (tb_pedido_venda.pev_id = ' + QuotedStr(pCodigoPedido) + ')' );
  //Data Emissao
  if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial)) and (pTipoData = 'EMISSAO') then
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add(' and (tb_pedido_venda.pev_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );
  //Data Faturamento
  if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial)) and (pTipoData = 'FATURAMENTO') then
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add(' and (tb_pedido_venda.pev_dt_faturamento between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );
  //Data Entrega
  if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial)) and (pTipoData = 'ENTREGA') then
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add(' and (tb_pedido_venda.pev_dt_entrega between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );
  //Cliente
  if (pCliente <> EmptyStr) then
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add(' and (tb_pedido_venda.pev_cliente = ' + QuotedStr(pCliente) + ')' );
  //Vendedor
  if (pVendedor <> EmptyStr) then
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add(' and (tb_pedido_venda.pev_vendedor = ' + QuotedStr(pVendedor) + ')' );
  //Natureza de operação
  if (pNatOp <> EmptyStr) then
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add(' and (tb_pedido_venda.pev_natureza_operacao = ' + QuotedStr(pNatOp) + ')' );
  //Forma de pagamento
  if (pFormaPagto <> EmptyStr) then
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add(' and (tb_pedido_venda.pev_forma_pagamento = ' + QuotedStr(pFormaPagto) + ')' );
  //Tipo de frete
  if (pTipoFrete <> EmptyStr) then
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add(' and (tb_pedido_venda.pev_tipo_frete = ' + QuotedStr(pTipoFrete) + ')' );
  //Transportador
  if (pTransportador <> EmptyStr) then
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add(' and (tb_pedido_venda.pev_transportador = ' + QuotedStr(pTransportador) + ')' );
  //Produto
  if (pProduto <> EmptyStr) then
  begin
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add(' and (tb_pedido_venda.pev_id in (select tb_pedido_venda_item.pevi_pedido_venda                                               ');
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('                                   from tb_pedido_venda_item                                                                 ');
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('                                   where                                                                                     ');
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('                                     (tb_pedido_venda_item.pevi_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')       ');
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('                                     and                                                                                     ');
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('                                     (tb_pedido_venda_item.pevi_produto = ' + pProduto + ')                                  ');
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('                                )                                                                                            ');
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('     )                                                                                                                       ');
  end;

  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add(' order by tb_pedido_venda.pev_id desc');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.ParamByName('pev_empresa').AsInteger := TGlobal.FInstance.GetInstance.EmpId;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.Open();
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
var
  vobjCaixa: TCaixa;
begin
  if (DMPedidoVenda.fdtrnsPedidoVenda.Active) then
    DMPedidoVenda.fdtrnsPedidoVenda.Commit;

  DMPedidoVenda.fdtrnsPedidoVenda.StartTransaction;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Close;
  vAcaoManutencao := Acao;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    pAbertura.pInteger02 := 0;
    UClassPedidoVenda.AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Insert;

    // 3 - Buscar o ultimo sequencial
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_PEDIDO_VENDA');
    pAbertura.pInteger01 := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger;

    // 4 - Preecher os campos chave
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_USUARIO.asinteger := TGlobal.GetInstance.UsuId;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString := 'A';
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ACRESC_DESC_NF.AsString := DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_ENVIA_DESCONTO_NOTA.AsString;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TIPO_DESCONTO.AsString := 'R';
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DT_EMISSAO.AsDateTime := getDate;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TIPO_DOLLAR_NET.AsString := 'U';
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DT_COTACAO.AsDateTime := getDate;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ALTERAR_VOLUME.AsString := 'N';
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TIPO_DOLLAR_NET.AsString := 'S';

    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TIPO_FRETE.AsString := DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_TIPO_FRETE.AsString;

    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DESTACAR_TRANSP.AsString := DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_DESTACA_TRANSPORTADOR_NF.AsString;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_SUB_TOTAL.AsFloat := 0;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_ACRESCIMO.AsFloat := 0;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_SALDO_FLEX.AsFloat := 0;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DESCONTO.AsFloat := 0;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_DESCONTO.AsFloat := 0;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_TOTAL.AsFloat := 0;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DESPESAS_FRETE.AsFloat := 0;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_DESP_FRETE.AsFloat := 0;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_AJUSTE.AsFloat := DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_PERCENTUAL_AJUSTE.AsFloat;

    if (TGlobal.GetInstance.UsuSimularTablet = 'S') then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VENDEDOR.AsInteger := TGlobal.GetInstance.UsuVendedor;

    // 5 - Aplicar um commit não cíclico
    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA.State in [dsEdit, dsInsert]) then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Post;
    if (DMPedidoVenda.fdtrnsPedidoVenda.Active) then
      DMPedidoVenda.fdtrnsPedidoVenda.CommitRetaining;

    UClassPedidoVenda.AbrirQuery(pAbertura);
    // 6 - Colocar o dataset em modo de edição
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Edit;

    // Abrir Novamente as Querys
  end;

  if (Acao = 'A') or (Acao = 'F') or (Acao = 'FC') or (Acao = 'DP') then  // FC = FATURAR CARGA DO - Duplicar Pedido
  begin
    // 1 - Abrir o dataset
    UClassPedidoVenda.AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Edit;

    // Se CAlcular DollarNet e For Flutuante = U e tiver itens no pedido
    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CALCULO_DOLLAR_NET.AsString = 'S') and
       (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TIPO_DOLLAR_NET.AsString = 'U') and
       (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.RecordCount > 0)
    then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DT_COTACAO.AsDateTime := getDate;
      UClassPedidoVenda.RecalcularItensPedido(False); // Recalcular itens com novo ajuste
    end;

    if (Acao = 'F') or (Acao = 'FC') then
    begin
      // Buscar Caxa Padrão
      if (TGlobal.GetInstance.EmpcCaixaPadrao > 0) then
        DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CAIXA.AsInteger := TGlobal.GetInstance.EmpcCaixaPadrao;
      // Buscar Caixa vinculado a Usuario
      vobjCaixa := UClassCaixa.RetornaDadosCaixa(0, DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_USUARIO.AsInteger);
      try
        if (vobjCaixa.PCaxId > 0) then
          DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CAIXA.AsInteger := vobjCaixa.PCaxId;
      finally
        FreeAndNil(vobjCaixa);
      end;

      UClassPedidoVenda.AlterarSelecaoItens(pAbertura.pInteger01, 'S');
      DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Refresh;
    end
    else
    if (Acao = 'DP') then
    begin
      // Se estiver duplicando muda Status Pedido
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString := 'A';
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DT_FATURAMENTO.Clear;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NOTA_FISCAL.Clear;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_PEDIDO_TABLET.Clear;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CARGA.Clear;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CARGA_ORDEM.Clear;
    end;

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMPedidoVenda.fdqryTB_PEDIDO_VENDA.SQL.Text;
    QryAnterior.ParamByName('pev_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('pev_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C')  then
  begin
    // 1 - Abrir o dataset
    UClassPedidoVenda.AbrirQuery(pAbertura);
  end;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  mensagem: string;
  vStatusNF, vAcaoAud: string;
  ParametroAberturaNFe: TParametro;
  vAudID, vAudDescricao: string; // Variavel para armazenar ID e Nome para Auditoria
  vValorPrazo: Currency;
  vId: Integer;
  vCliente: TCliente;
begin
  vId := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger;
  if (Botao = 'CON') then
  begin
    vAudID   := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsString;
    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CLIENTE.AsInteger > 0) then
    begin
      vCliente := UClassCliente.RetornarDadosCliente(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CLIENTE.AsInteger);
      try
        vAudDescricao := 'PEDIDO : ' + DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsString +' - '+  vCliente.CliRSocialNome;
      finally
        FreeAndNil(vCliente);
      end;
    end
    else
      vAudDescricao := 'PEDIDO : ' + DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsString;
    if (Acao = 'V')  then
    begin
      // Gravar Pedido de Venda
      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA.State in [dsEdit, dsInsert]) then
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Post;
    end;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'DP') then
    begin
      //Rateando outras despesas acessórias para os itens do pedido.
      RatearOutrasDespesasAcessorias;
      // Calcular totais
      DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Refresh;
      UClassPedidoVenda.CalcularValorPedidoVenda(Acao);

      // Gravar Pedido de Venda
      if (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_PARCELAS.State in [dsEdit, dsInsert]) then
        DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_PARCELAS.Post;

      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NR_PARCELAS.AsInteger := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_PARCELAS.RecordCount;

      // Gravar Pedido de Venda
      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA.State in [dsEdit, dsInsert]) then
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Post;
    end
    else
    if (Acao = 'F') or (Acao = 'FC')  then    // FC = FATURAR CARGA
    begin
      // Calcular totais
      UClassPedidoVenda.CalcularValorPedidoVenda(Acao);
      // movimentar Estoque
      UClassPedidoVenda.MovimentarEstoque('F');

      vHint := TGlobal.GetInstance.MensagemAviso('FINALIZANDO FATURAMENTO...', 0);
      try
        if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CREDITO.AsCurrency > 0) then
          UClassRecebimento.BaixarCreditosCliente(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CLIENTE.AsInteger,
                                                  DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger,
                                                  DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CREDITO.AsCurrency,
                                                  'VENDA',
                                                  DMPedidoVenda.fdtrnsPedidoVenda);

        // Lançar Movimentação do Caixa
        if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CAIXA.AsInteger > 0) then
        begin
          UClassPedidoVenda.LancarMovimentacaoCaixa;
        end;

        // Lançar Movimento Plano de Contas
        UClassPedidoVenda.LancarMovimentacaoPlanoContas;

        DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString := 'F';
        DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DT_FATURAMENTO.AsDateTime :=  Date;

        // Verificar se tem pedido da Recepção de Pedidos e Mudar Status
        if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_PEDIDO_TABLET.AsInteger > 0) then
          UClassPedidoVenda.AtualizaStatusRecepcaoPedido(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_PEDIDO_TABLET.AsInteger,
                                                         DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VENDEDOR.AsInteger,
                                                         'F', DMPedidoVenda.fdtrnsPedidoVenda);


        // Gravar Nota Fiscal
        if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA.State in [dsEdit, dsInsert]) then
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Post;
      finally
        FreeAndNil(vHint);
      end;
    end
    else
    if (Acao = 'C') then
    begin
      // Se estiver Cancelando Pedido
      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString = 'A') then
      begin
        // Verificar se tem pedido da Recepção de Pedidos e Mudar Status
        if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_PEDIDO_TABLET.AsInteger > 0) then
          UClassPedidoVenda.AtualizaStatusRecepcaoPedido(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_PEDIDO_TABLET.AsInteger,
                                                         DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VENDEDOR.AsInteger,
                                                         'C', DMPedidoVenda.fdtrnsPedidoVenda);
        // Cancelando o pedido
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Edit;
        DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString := 'C';
        DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DT_CANCELAMENTO.AsDateTime := getDate;
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Post;
      end
      else // Se estiver cancelando Faturamento
      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString = 'F') then
      begin
        // Verificar se recebimentos criados tem movimentações
        if (ExisteMovimentacaoRecebimentoCriado(mensagem)) then
          raise Exception.Create(mensagem);


        vHint := TGlobal.GetInstance.MensagemAviso('EXCLUÍNDO FINANCEIRO...', 0);
        try
          // Limpar Financeiro
          UClassPedidoVenda.ExcluiFinanceiro('C');
        finally
          FreeAndNil(vHint);
        end;

        // Excluir Nota Fiscal Só se ainda não foi transmitida
        vStatusNF := UClassNotaFiscalEmitida.RetornarStatuNotaFiscal(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NOTA_FISCAL.AsInteger, DMPedidoVenda.fdtrnsPedidoVenda);
        if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NOTA_FISCAL.AsInteger > 0) and (vStatusNF = 'D') or (vStatusNF = 'G') then
        begin
          vHint := TGlobal.GetInstance.MensagemAviso('EXCLUÍNDO NOTA FISCAL...', 0);
          try
            UClassPedidoVenda.ExcluirNotaFiscal(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NOTA_FISCAL.AsInteger);
          finally
            FreeAndNil(vHint);
          end;
        end;

        vHint := TGlobal.GetInstance.MensagemAviso('EXCLUÍNDO ESTOQUE...', 0);
        try
          // ENTRADA REFERENTE CANCELAMENTO
          UClassPedidoVenda.MovimentarEstoque(Acao);
        finally
          FreeAndNil(vHint);
        end;


        vHint := TGlobal.GetInstance.MensagemAviso('CANCELANDO FATURAMENTO...', 0);
        try

          if (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Active) then
            UClassPedidoVenda.AlterarSelecaoItens(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger, 'N');

          // Voltar Status para 'A'
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Edit;
          if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CARGA.AsInteger > 0) then
            DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString := 'G'
          else
            DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString := 'A';
          DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NOTA_FISCAL.Clear;
          DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DT_FATURAMENTO.Clear;

          // Verificar se tem pedido da Recepção de Pedidos e Mudar Status
          if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_PEDIDO_TABLET.AsInteger > 0) then
            UClassPedidoVenda.AtualizaStatusRecepcaoPedido(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_PEDIDO_TABLET.AsInteger,
                                                           DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VENDEDOR.AsInteger,
                                                           'T', DMPedidoVenda.fdtrnsPedidoVenda);

          DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Post;
        finally
          FreeAndNil(vHint);
        end;
      end;
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir Pedido de venda
      UClassPedidoVenda.ExcluirParcelas(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger);
      UClassPedidoVenda.ExcluirGradesPedido(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger);
      UClassPedidoVenda.ExcluirPedidoVendaItem(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger);
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      if (Acao = 'F') or (Acao = 'FC') or (Acao = 'DP')   then vAcaoAud := 'A' else vAcaoAud := Acao;
      QryNovo := DMPedidoVenda.fdqryTB_PEDIDO_VENDA;
      UClassAuditoria.AuditarQuery('TB_PEDIDO_VENDA', 'PEDIDO DE VENDA', vAudID, vAudDescricao, vAcaoAud, getNow, QryAnterior, QryNovo, DMPedidoVenda.fdtrnsPedidoVenda, TGlobal.GetInstance.UsuId);
    end;
    // Comitar e fechar Transação
    if (DMPedidoVenda.fdtrnsPedidoVenda.Active) then
      DMPedidoVenda.fdtrnsPedidoVenda.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (Acao = 'I') or (Acao = 'DP') then
    begin
      if (not(DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Active)) then
        Exit;
      // Excluir Pedido de venda
      UClassPedidoVenda.ExcluirParcelas(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger);
      UClassPedidoVenda.ExcluirGradesPedido(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger);
      UClassPedidoVenda.ExcluirPedidoVendaItem(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger);
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Delete;
      if (DMPedidoVenda.fdtrnsPedidoVenda.Active) then
        DMPedidoVenda.fdtrnsPedidoVenda.Commit;

      TGlobal.GetInstance.DeletarID('TB_PEDIDO_VENDA', vId);
    end
    else
    if (Acao = 'F') or (Acao = 'FC') then         // VERIFICAR: Diego
    begin
      // Limpar Financeiro
      UClassPedidoVenda.ExcluiFinanceiro('E');
      UClassPedidoVenda.ExcluirNotaFiscal(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NOTA_FISCAL.AsInteger);
      UClassProduto.ExcluirMovimentacaoEstoque('VENDA', DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger, 0, DMPedidoVenda.fdtrnsPedidoVenda);
      UClassMovimentoConta.ExcluirMovimentacaoConta('VENDA', DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger, DMPedidoVenda.fdtrnsPedidoVenda);
      // Excluir Nota Fiscal
      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Active) then
      begin
        DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NOTA_FISCAL.Clear;
        UClassPedidoVenda.CalcularValorNotaFiscal(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger, 0, DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ACRESC_DESC_NF.AsString);
        UClassPedidoVenda.AlterarSelecaoItens(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger, 'N');
      end;
      // Comitar
      if (DMPedidoVenda.fdtrnsPedidoVenda.Active) then
        DMPedidoVenda.fdtrnsPedidoVenda.Commit;
    end
    else
    begin
      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA.State in [dsEdit]) then
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Cancel;
      if (DMPedidoVenda.fdtrnsPedidoVenda.Active) then
        DMPedidoVenda.fdtrnsPedidoVenda.Rollback;
    end;
  end;
  // Chamar tela de transmissão de nota fiscal
  if (Botao = 'CON') and (Acao = 'F') and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NOTA_FISCAL.AsInteger > 0) then
  begin
    try
      ParametroAberturaNFe.pInteger01 := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NOTA_FISCAL.AsInteger;
      FrmManNotaFiscalEmitida := TFrmManNotaFiscalEmitida.Create(nil, 'NFE', ParametroAberturaNFe);
      FrmManNotaFiscalEmitida.ShowModal;
    finally
      FrmManNotaFiscalEmitida.Release;
    end;
  end;
  // Fechar Query Manutenção Nota Fiscal
  DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Close;
  // Fechar Query Lista Recebimentos
  UClassPedidoVenda.FecharQueryListaRecebimentos();
  // Fechar Query Lista Recebimentos
  UClassPedidoVenda.FecharQueryListaRecebimentos();
  // Fechar Query Parcelas
  UClassPedidoVenda.FecharQueryListaParcelas();
  // Fechar Query Lista Itens
  UClassPedidoVenda.FecharQueryListaItens;
  // Fechar Query Lista Grade
  UClassPedidoVenda.FecharQueryListaGradesItem;
  // Fehar Query que mostra auditoria do registro
  UClassAuditoria.FecharQueryAuditoriaRegistro;
  // Fechar Movimento Plano Contas
  UClassPedidoVenda.FecharQueryMovPlanoContas;
  // Fechar Localização Geográfica do Pedido
  UClassPedidoVenda.FecharQueryLocalizacaoGeografica;

  // Comitar e fechar Transação
  if (DMPedidoVenda.fdtrnsPedidoVenda.Active) then
    DMPedidoVenda.fdtrnsPedidoVenda.Commit;
end;

procedure RatearOutrasDespesasAcessorias(); //Rateia o valor de outras despesas da capa para os itens sem somar no total do item.
var
  Query: TFDQuery;
  vValorDespAcessoria, vValorDiferencaDespesa, vValorDiferencaAplicar : Currency;
begin
  vValorDespAcessoria := 0;
  vValorDiferencaDespesa := 0;
  vValorDiferencaAplicar := 0;

  if (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.RecordCount > 0) then
  begin
    vValorDespAcessoria := TGlobal.GetInstance.Arredondar((DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DESP_ACESSORIA.AsCurrency / DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.RecordCount), 2);
    Query := TFDQuery.Create(nil);
    try
      Query.Connection := DMBase.fdconBase;
      Query.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add('  update TB_PEDIDO_VENDA_ITEM set                                               ');
      Query.SQL.Add('    TB_PEDIDO_VENDA_ITEM.pevi_desp_acessoria = cast(:Valor as numeric(15, 4))   ');
      Query.SQL.Add('  where                                                                         ');
      Query.SQL.Add('       (TB_PEDIDO_VENDA_ITEM.PEVI_EMPRESA = :PEVI_EMPRESA) and                  ');
      Query.SQL.Add('       (TB_PEDIDO_VENDA_ITEM.PEVI_PEDIDO_VENDA = :PEVI_PEDIDO_VENDA)            ');
      Query.ParamByName('Valor').AsCurrency            := vValorDespAcessoria;
      Query.ParamByName('PEVI_EMPRESA').AsInteger      := TGlobal.GetInstance.EmpId;
      Query.ParamByName('PEVI_PEDIDO_VENDA').AsInteger := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger;
      Query.ExecSQL;
      Query.Close;

      vValorDiferencaDespesa := (vValorDespAcessoria * DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.RecordCount) - DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DESP_ACESSORIA.AsCurrency;

      if (vValorDiferencaDespesa <> 0) then   //Se houver diferença retiro num dos itens.
      begin
//          if (vValorDiferencaDespesa > 0) then
//            vValorDiferencaAplicar := vValorDespAcessoria - vValorDiferencaDespesa
//          else
          vValorDiferencaAplicar := vValorDespAcessoria - vValorDiferencaDespesa;

        Query.Close;
        Query.SQL.Clear;
        Query.SQL.Add('update TB_PEDIDO_VENDA_ITEM                           ');
        Query.SQL.Add('set PEVI_DESP_ACESSORIA = :PEVI_DESP_ACESSORIA        ');
        Query.SQL.Add('where (PEVI_EMPRESA = :PEVI_EMPRESA) and              ');
        Query.SQL.Add('      (PEVI_PEDIDO_VENDA = :PEVI_PEDIDO_VENDA) and    ');
        Query.SQL.Add('      (PEVI_SEQUENCIA = :PEVI_SEQUENCIA)              ');
        Query.ParamByName('PEVI_DESP_ACESSORIA').AsCurrency := vValorDiferencaAplicar;
        Query.ParamByName('PEVI_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
        Query.ParamByName('PEVI_PEDIDO_VENDA').AsInteger := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger;
        Query.ParamByName('PEVI_SEQUENCIA').AsInteger := 1;
        Query.ExecSQL;
      end;
    finally
      FreeAndNil(Query);
    end;
  end;
end;

procedure CalcularValorPedidoVenda(Acao: string);
begin
  if ((Acao = 'I') or (Acao = 'A') or (Acao = 'DP')) then
  begin
    // Calcular Valor total do pedido.
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA.OnCalcFields(DMPedidoVenda.fdqryTB_PEDIDO_VENDA);
    // Total
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_SUB_TOTAL.AsCurrency       := TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_PEDIDO_SUBTOTAL.AsCurrency, 2);
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_ACRESCIMO.AsCurrency := TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_PEDIDO_ACRESCIMO.AsCurrency + DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_VALOR_ACRES_RAT.AsCurrency, 2);
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_DESCONTO.AsCurrency  := TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_PEDIDO_DESCONTO.AsCurrency + DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_VALOR_DESC_RAT.AsCurrency, 2);
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_TOTAL.AsCurrency     := TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_VALOR_TOTAL.AsCurrency, 2);
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_DESP_FRETE.AsCurrency := TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_TOTAL.AsCurrency
                                                                         * DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DESPESAS_FRETE.AsCurrency / 100, 2);
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_COMISSAO.AsCurrency  := TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_PEDIDO_COMISSAO.AsCurrency, 2);
    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_TOTAL.AsCurrency > 0) then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_COMISSAO.AsCurrency        := TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_COMISSAO.AsCurrency * 100 / DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_TOTAL.AsCurrency, 2);
    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DESPESAS_FRETE.AsCurrency > 0) then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_COMISSAO.AsCurrency  := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_COMISSAO.AsCurrency -
                                                                          TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_COMISSAO.AsCurrency * DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DESPESAS_FRETE.AsCurrency/ 100, 2);

    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_COMISSAO_SUPERVISOR.AsCurrency  := TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_PEDIDO_COMISSAO_SUPERVISOR.AsCurrency, 2);
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_IPI.AsCurrency       := TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_VALOR_IPI.AsCurrency, 2);
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_ST.AsCurrency        := TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_VALOR_ST.AsCurrency, 2);
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TOTAL_GERAL.AsCurrency     := TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_TOTAL_GERAL.AsCurrency, 2);
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TOTAL_NOTA.AsCurrency      := TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_TOTAL_NOTA.AsCurrency, 2);
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_SALDO_FLEX.AsCurrency      := TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_SALDO_FLEX.AsCurrency, 2);

    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ALTERAR_VOLUME.AsString <> 'S') then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_PESO_BRUTO.AsCurrency     := TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_PESO_BRUTO.AsCurrency, 2);
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_PESO_LIQUIDO.AsCurrency    := TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_PESO_LIQUIDO.AsCurrency, 2);
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_METRAGEM_CUBICA.AsCurrency := TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_METRAGEM_CUBICA.AsCurrency, 2);
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VOLUME.AsCurrency          := TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_VOLUME.AsCurrency, 2);
    end;
  end;
end;

procedure CalcularValorRecebido();
begin
  // Calcular Valor Financeiro
  DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_TOTAL_RECEBIDO.AsCurrency := TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_DINHEIRO.AsCurrency, 2)
                                                              + TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CARTAO.AsCurrency, 2)
                                                              + TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CHEQUE.AsCurrency, 2)
                                                              + TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CREDITO.AsCurrency, 2);

  DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_VALOR_RECEBER_RESTANTE.AsCurrency := TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TOTAL_GERAL.AsCurrency, 2)
                                                                           - TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_TOTAL_RECEBIDO.AsCurrency, 2);

  if (TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBER_AVISTA.AsCurrency, 2) < 0) then
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBER_AVISTA.AsCurrency := 0;

end;

procedure AtualizaStatusRecepcaoPedido(pIdRecepcao, pIdVendedor : integer; pStatus: string; pTransacao : TFDTransaction);
var
   Query : TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  Query.Connection := DMBase.fdconBase;
  Query.Transaction := pTransacao;
  try
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('update TB_RECEPCAO_PEDIDO set RECP_STATUS = :RECP_STATUS where (RECP_EMPRESA = :RECP_EMPRESA) and (RECP_ID = :RECP_ID)');
    Query.SQL.Add('       and (RECP_VENDEDOR = :RECP_VENDEDOR)');
    Query.ParamByName('RECP_EMPRESA').AsInteger := tglobal.GetInstance.EmpId;
    Query.ParamByName('RECP_ID').AsInteger  := pIdRecepcao;
    Query.ParamByName('RECP_VENDEDOR').AsInteger  := pIdVendedor;
    Query.ParamByName('RECP_STATUS').AsString := pStatus;
    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

function ExisteMovimentacaoRecebimentoCriado(var msg: string): Boolean;
var
  ExisteMovimentacao: Boolean;
  Registros: Integer;
  Query: TFDQuery;
begin
  // OBS: Borderô de Recebimento somente pode criar documentos de CR -> Crédito ou JR -> Juros
  ExisteMovimentacao := False;
  Registros := 1;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select count(*) as registros from tb_recebimento_item ');
    Query.SQL.Add('where ');
    Query.SQL.Add('  (tb_recebimento_item.rit_empresa = :empresa) and ');
    Query.SQL.Add('  ((tb_recebimento_item.rit_origem_movimento <> ''VENDA'') and ');
    Query.SQL.Add('  (tb_recebimento_item.rit_origem_numero <> :pedido)) and ');
    Query.SQL.Add('  (tb_recebimento_item.rit_recebimento in  (select tb_recebimento.rec_id from tb_recebimento ');
    Query.SQL.Add('                                            where ');
    Query.SQL.Add('                                              (tb_recebimento.rec_empresa = tb_recebimento_item.rit_empresa) and ');
    Query.SQL.Add('                                              (tb_recebimento.rec_tipo = ''DP'') and ');
    Query.SQL.Add('                                              (tb_recebimento.rec_status <> ''CN'') and ');
    Query.SQL.Add('                                              (tb_recebimento.rec_origem = ''VENDA'') and ');
    Query.SQL.Add('                                              (tb_recebimento.rec_id_origem = :pedido) )) ');
    Query.SQL.Add('  and (tb_recebimento_item.rit_acao <> ''IN'')  ');
    Query.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pedido').AsInteger := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger;
    Query.Open;
    Query.FetchAll;
    if (Query.RecordCount > 0) then
      Registros := Query.FieldByName('registros').AsInteger;
    if (Registros > 0) then
    begin
      msg := 'Não podemos cancelar o Faturamento, existe movimentação para Recebimento gerado ';
      ExisteMovimentacao := True;
    end;

    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := ExisteMovimentacao;
end;

procedure AtualizarDadosPedidoDuplicado(pPedido: integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
    // Exclui todos os itens
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_PEDIDO_VENDA                              ');
    Query.SQL.Add(' set PEV_USUARIO_LIBERACAO = NULL,                   ');
    Query.SQL.Add('     PEV_DT_LIBERACAO = NULL,                        ');
    Query.SQL.Add('     PEV_SENHA_LIBERACAO = NULL,                     ');
    Query.SQL.Add('     PEV_CARGA = NULL,                               ');
    Query.SQL.Add('     PEV_CARGA_ORDEM = NULL,                         ');
    Query.SQL.Add('     PEV_PEDIDO_TABLET = NULL,                       ');
    Query.SQL.Add('     PEV_PEDIDO_UNIFICADO = NULL,                    ');
    Query.SQL.Add('     PEV_DT_ENTREGA = NULL,                          ');
    Query.SQL.Add('     PEV_MENSAGEM_ALERTA = NULL,                     ');
    Query.SQL.Add('     PEV_LIMITE_CREDITO = NULL,                      ');
    Query.SQL.Add('     PEV_LIMITE_DISPONIVEL = NULL,                   ');
    Query.SQL.Add('     PEV_LIMITE_UTILIZADO = NULL,                    ');
    Query.SQL.Add('     PEV_DT_SAIDA = NULL,                            ');
    Query.SQL.Add('     PEV_TOTAL_NOTA = NULL,                          ');
    Query.SQL.Add('     PEV_NOTA_FISCAL = NULL,                         ');
    Query.SQL.Add('     PEV_RECEPCAO_PEDIDO = NULL,                     ');
    Query.SQL.Add('     PEV_DT_EMISSAO = :PEV_DT_EMISSAO,               ');
    Query.SQL.Add('     PEV_DT_FATURAMENTO = NULL,                      ');
    Query.SQL.Add('     PEV_STATUS = :PEV_STATUS,                       ');
    Query.SQL.Add('     PEV_USUARIO = :PEV_USUARIO                      ');
    Query.SQL.Add(' where (PEV_EMPRESA = :PEV_EMPRESA) and              ');
    Query.SQL.Add('       (PEV_ID = :PEV_ID)                            ');
    Query.ParamByName('pev_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pev_id').AsInteger := pPedido;
    Query.ParamByName('pev_dt_emissao').AsDate := getDate;
    Query.ParamByName('pev_status').AsString   := 'A';
    Query.ParamByName('pev_usuario').AsInteger := TGlobal.GetInstance.UsuId;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

function DuplicarPedidoVenda(pIdPedido: Integer): Integer;
  var
  vParametro: TParametro;
  vIDPedidoVenda: Integer;
  objProdutoMov: TProdutoItem;
begin
  DMPedidoVenda.fdtrnsPedidoVenda.StartTransaction;
  try
    vParametro.pInteger01 := pIdPedido;
    UClassPedidoVenda.AbrirQuery(vParametro);
    vIDPedidoVenda := Tglobal.GetInstance.proximoID('TB_PEDIDO_VENDA');
    try
      // Duplicar Pedido
      TGlobal.GetInstance.DuplicarQuery(DMPedidoVenda.fdqryTB_PEDIDO_VENDA,
                                        'PEV_ID',
                                        vIDPedidoVenda,
                                        DMPedidoVenda.fdtrnsPedidoVenda);

      UClassPedidoVenda.AtualizarDadosPedidoDuplicado(vIDPedidoVenda);

      // Duplicar Itens Pedido
      DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.First;
      while not(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Eof) do
      begin
        vParametro.pInteger01 := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_PEDIDO_VENDA.AsInteger;
        vParametro.pInteger02 := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_SEQUENCIA.AsInteger;
        UClassPedidoVenda.AbrirQueryItem(vParametro);
        try
          TGlobal.GetInstance.DuplicarQuery(DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM,
                                            'PEVI_PEDIDO_VENDA',
                                            vIDPedidoVenda,
                                            DMPedidoVenda.fdtrnsPedidoVenda);
        finally
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.Close;
        end;
        // Duplicar Itens NF Pedido
        UClassPedidoVenda.AbrirQueryItemNF(vParametro);
        try
          TGlobal.GetInstance.DuplicarQuery(DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NF,
                                            'PVNF_PEDIDO_VENDA',
                                            vIDPedidoVenda,
                                            DMPedidoVenda.fdtrnsPedidoVenda);
        finally
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NF.Close;
        end;

        UClassPedidoVenda.AbrirQueryListaGradesItem(vParametro);
        try
          DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADE.First;
          while not(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADE.Eof) do
          begin
            TGlobal.GetInstance.DuplicarQuery(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADE,
                                              'PEVG_PEDIDO_VENDA',
                                              vIDPedidoVenda,
                                              DMPedidoVenda.fdtrnsPedidoVenda);

            DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADE.Next;
          end;

        finally
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.Close;
        end;

        DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Next;
      end;

      DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_PARCELAS.First;
      while not(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_PARCELAS.Eof) do
      begin
        UClassPedidoVenda.IncluirParcela(vIDPedidoVenda,
                                         DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_PARCELASPEVP_DIAS.AsInteger,
                                         DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_PARCELASPEVP_ESPECIE_MOEDA.AsString);
        DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_PARCELAS.Next;
      end;
    finally
      UClassProduto.FecharQuery;
    end;

    UClassAuditoria.AuditarQuery('TB_PEDIDO VENDA', 'PEDIDO VENDA', IntToStr(vIDPedidoVenda), 'INCLUSAO POR DUPLICACAO DO PEDIDO : ' + IntToStr(pIdPedido), 'I', getNow, QryAnterior, QryNovo, DMPedidoVenda.fdtrnsPedidoVenda, TGlobal.GetInstance.UsuId);
    DMPedidoVenda.fdtrnsPedidoVenda.Commit;
    Result := vIDPedidoVenda;
  except
    on E : Exception do
    begin
      DMPedidoVenda.fdtrnsPedidoVenda.Rollback;
      raise Exception.Create(e.Message);
    end;
  end;
end;

procedure LimparDadosLiberacao(pPedido: integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
    // Exclui todos os itens
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_PEDIDO_VENDA                              ');
    Query.SQL.Add(' set PEV_USUARIO_LIBERACAO = NULL,                   ');
    Query.SQL.Add('     PEV_DT_LIBERACAO = NULL,                        ');
    Query.SQL.Add('     PEV_SENHA_LIBERACAO = NULL                      ');
    Query.SQL.Add(' where (PEV_EMPRESA = :PEV_EMPRESA) and              ');
    Query.SQL.Add('       (PEV_ID = :PEV_ID)                            ');
    Query.ParamByName('pev_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pev_id').AsInteger := pPedido;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure LimparDadosCarga(pPedido: integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
    // Exclui todos os itens
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_PEDIDO_VENDA                  ');
    Query.SQL.Add(' set PEV_CARGA = NULL,                   ');
    Query.SQL.Add('     PEV_CARGA_ORDEM = NULL              ');
    Query.SQL.Add(' where (PEV_EMPRESA = :PEV_EMPRESA) and  ');
    Query.SQL.Add('       (PEV_ID = :PEV_ID)                ');
    Query.ParamByName('pev_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pev_id').AsInteger := pPedido;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure VerificarLimiteCredito();
begin
  if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_TOTAL.AsCurrency > 0) then
  begin
    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_LIMITE_DISPONIVEL.AsCurrency > 0)
    and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_TOTAL.AsCurrency > DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_LIMITE_DISPONIVEL.AsCurrency) then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_MENSAGEM_ALERTA.AsString := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_MENSAGEM_ALERTA.AsString + sLineBreak
                                                                      + 'VALOR VENDA MAIOR QUE LIMITE DISPONIVEL.' + sLineBreak
                                                                      + 'VENDA: ' + FormatCurr(',0.00', DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_TOTAL.AsCurrency) + sLineBreak
                                                                      + 'LIMITE: ' + FormatCurr(',0.00', DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_LIMITE_DISPONIVEL.AsCurrency);

  end;
end;

procedure CalcularAcrescimoPedido(pTipo: string; pValor: Currency); //NÃO CALCULO ACRÉSCIMO PARA TIPO TOTAL.
var
  vPorcentagem, vValorAcrescimo, vValorDiferencaAcrescimo: Currency;

  procedure AplicarDiferencaAcrescimo(pValorAcresc: Currency);
  var
    Query: TFDQuery;
  begin
    Query := TFDQuery.Create(nil);
    try
      Query.Connection := DMBase.fdconBase;
      Query.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add('  update TB_PEDIDO_VENDA_ITEM set                                                                                                         ');
      Query.SQL.Add('    TB_PEDIDO_VENDA_ITEM.pevi_acresc_rateado = (coalesce(TB_PEDIDO_VENDA_ITEM.pevi_acresc_rateado, 0) + cast(:Valor as numeric(15, 4))),  ');
      Query.SQL.Add('    TB_PEDIDO_VENDA_ITEM.pevi_valor_total = (TB_PEDIDO_VENDA_ITEM.pevi_valor_total + cast(:Valor as numeric(15, 4)))                      ');
      Query.SQL.Add('  where                                                                                                                                   ');
      Query.SQL.Add('       (TB_PEDIDO_VENDA_ITEM.PEVI_EMPRESA = :PEVI_EMPRESA) and                                                                            ');
      Query.SQL.Add('       (TB_PEDIDO_VENDA_ITEM.PEVI_PEDIDO_VENDA = :PEVI_PEDIDO_VENDA) and                                                                  ');
      Query.SQL.Add('       (TB_PEDIDO_VENDA_ITEM.pevi_sequencia in (select first 1 MAIOR_ITEM.pevi_sequencia FROM tb_pedido_venda_item MAIOR_ITEM             ');
      Query.SQL.Add('                                                where                                                                                     ');
      Query.SQL.Add('                                                  (MAIOR_ITEM.PEVI_EMPRESA = :PEVI_EMPRESA) and                                           ');
      Query.SQL.Add('                                                  (MAIOR_ITEM.PEVI_PEDIDO_VENDA = :PEVI_PEDIDO_VENDA)                                     ');
      Query.SQL.Add('                                                   order by MAIOR_ITEM.pevi_sub_total desc ))                                             ');
      Query.ParamByName('Valor').AsCurrency            := pValorAcresc;
      Query.ParamByName('PEVI_EMPRESA').AsInteger      := TGlobal.GetInstance.EmpId;
      Query.ParamByName('PEVI_PEDIDO_VENDA').AsInteger := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger;
      Query.ExecSQL;
      Query.Close;
    finally
      FreeAndNil(Query);
    end;
  end;
begin
  // Toda vez antes de Calcular Acrescimo deve calcular primeiro com ZERO para zerar os descontos
  UClassPedidoVenda.RatearAcrescimoPedidoItem(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger, 0);
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Refresh;
  UClassPedidoVenda.CalcularValorPedidoVenda('A');

  if (pTipo = 'V') then
  begin
     vValorAcrescimo := pValor;
     // Encontrar porcentagem equivalente ao valor de acrescimo informado
     // pValor       esta para  Porcentagem Acrescimo assim como
     // TotalPedido  esta para  100%
     vPorcentagem := ((pValor * 100) / (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_SUB_TOTAL.AsCurrency));
  end
  else
  if (pTipo = 'P') then
  begin
    if (pValor > 100) then
      raise Exception.Create('Valor do ACRÉSCIMO inválido - Acréscimo não pode ser maior que 100%.');
    // Variavel que armazena porcentagem recebe valor que veio por parametro
    //vValorAcrescimo := ((pValor * 100) / (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_TOTAL.AsCurrency));
    vPorcentagem := pValor;
  end;

  // Calcular Total Pedido
  UClassPedidoVenda.RatearAcrescimoPedidoItem(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger, vPorcentagem);

  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Refresh;
  UClassPedidoVenda.CalcularValorPedidoVenda('A');

  vValorDiferencaAcrescimo := 0;

  // Se acrescimo em valor e não deu o valor esperado calcula a diferença e coloca no item de maior valor
  if (pTipo = 'T') or (pTipo = 'V') then
  begin
    // Diferenca é a diferença do Acréscimo Desejável do Acréscimo total que foi calculado pelo sistema
    vValorDiferencaAcrescimo := (vValorAcrescimo - DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_VALOR_ACRES_RAT.AsCurrency);
  end;

  // Se a diferença for maior que zero soma no desconto do maior item
  if (vValorDiferencaAcrescimo <> 0) then
  begin
    AplicarDiferencaAcrescimo(vValorDiferencaAcrescimo);
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Refresh;
    UClassPedidoVenda.CalcularValorPedidoVenda('A');
  end;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TIPO_ACRESCIMO.AsString := pTipo;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ACRESCIMO.AsCurrency := pValor;

  // Racalcular Itens do pedido
  UClassPedidoVenda.RecalcularItensPedido(False);
end;

procedure RatearAcrescimoPedidoItem(pPedido: Integer; pValor: Currency);
var
  Qry: TFDQuery;
begin
  Qry := TFDQuery.Create(nil);
  try
    Qry.Connection := DMBase.fdconBase;
    Qry.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
    Qry.Close;
    Qry.SQL.Clear;
    Qry.SQL.Add('update TB_PEDIDO_VENDA_ITEM set                                                                                                                                                         ');
    Qry.SQL.Add('pevi_acresc_rateado = ((pevi_sub_total - coalesce(pevi_valor_desconto, 0) - coalesce(pevi_desc_rateado, 0) + coalesce(pevi_valor_acrescimo, 0)) *  cast(:Acresc as numeric(15, 4))),    ');
    Qry.SQL.Add('pevi_valor_total =    (pevi_sub_total - coalesce(pevi_valor_desconto, 0) - coalesce(pevi_desc_rateado, 0) + coalesce(pevi_valor_acrescimo, 0)) +                                        ');
    Qry.SQL.Add('                         ((pevi_sub_total - coalesce(pevi_valor_desconto, 0) - coalesce(pevi_desc_rateado, 0) + coalesce(pevi_valor_acrescimo, 0)) *  cast(:Acresc as numeric(15, 4)))  ');
    Qry.SQL.Add('where (PEVI_EMPRESA = :PEVI_EMPRESA) and                                                                                                                                                ');
    Qry.SQL.Add('      (PEVI_PEDIDO_VENDA = :PEVI_PEDIDO_VENDA)                                                                                                                                          ');
    Qry.ParamByName('Acresc').AsCurrency           := (pValor / 100);
    Qry.ParamByName('PEVI_EMPRESA').AsInteger      := TGlobal.GetInstance.EmpId;
    Qry.ParamByName('PEVI_PEDIDO_VENDA').AsInteger := pPedido;
    Qry.ExecSQL;
    Qry.Close;
  finally
    FreeAndNil(Qry);
  end;
end;

// movimentação de Caixa
procedure LancarMovimentacaoCaixa();
  procedure MovimentarCaixa(pMoeda: string; pValor: Currency);
  var
    ObjMovCaixa : TMovimentoCaixa;
    vDescMoeda: string;
  begin
    if (pMoeda = 'DN') then
      vDescMoeda := 'DINHEIRO'
    else
    if (pMoeda = 'CC') then
      vDescMoeda := 'CARTAO';

    ObjMovCaixa := TMovimentoCaixa.Create;
    try
      // Alimentar Objeto para passar por parametro
      ObjMovCaixa.MovCaixa         := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CAIXA.AsInteger;
      ObjMovCaixa.MovDebitoCredito := 'C';
      ObjMovCaixa.MovDtEmissao     := getDate;
      ObjMovCaixa.MovValor         := pValor;
      ObjMovCaixa.MovCompensado    := 'S';
      ObjMovCaixa.MovStatus        := 'P';
      ObjMovCaixa.MovDtCompensado  := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DT_EMISSAO.AsDateTime;
      ObjMovCaixa.MovDtAgendado    := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DT_EMISSAO.AsDateTime;
      ObjMovCaixa.MovUsuario       := TGlobal.GetInstance.UsuId;
      ObjMovCaixa.MovDtLancamento  := getNow;
      ObjMovCaixa.MovHistorico     := 'CREDITO REF ' + vDescMoeda + ' VENDA: ' + DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsString;
      ObjMovCaixa.MovObservacao    := EmptyStr;
      ObjMovCaixa.MovOrigem        := 'VENDA';
      ObjMovCaixa.MovEspecieMoeda  := pMoeda;
      ObjMovCaixa.MovIdOrigem      := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger;
      ObjMovCaixa.MovCliente       := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CLIENTE.AsInteger;

      // Lançar movimentação conta bancária
      UClassMovimentoCaixa.IncluirMovimentacaoCaixa(ObjMovCaixa, DMPedidoVenda.fdtrnsPedidoVenda);
    finally
      FreeAndnil(ObjMovCaixa);
    end;
  end;
begin
  // Dinheiro
  if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_DINHEIRO.AsCurrency > 0) then
    MovimentarCaixa('DN', DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_DINHEIRO.AsCurrency);
   // Cartao
  if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CARTAO.AsCurrency > 0) then
    MovimentarCaixa('CC', DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CARTAO.AsCurrency);
end;

procedure AbrirQueryImpressao(pCarga, pCodInicio, pCodFim: integer; pAjuste: currency = -1);
var
  SqlPadrao: String;
begin
  DMPedidoVenda.fdqryIMPRIME_PEDIDO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMPedidoVenda.fdqryIMPRIME_PEDIDO);
  DMPedidoVenda.fdqryIMPRIME_PEDIDO.SQL.Clear;
  DMPedidoVenda.fdqryIMPRIME_PEDIDO.SQL.Add(SqlPadrao);
  DMPedidoVenda.fdqryIMPRIME_PEDIDO.SQL.Add(' where (tb_pedido_venda.pev_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');

  if (pCodInicio > 0) then
    DMPedidoVenda.fdqryIMPRIME_PEDIDO.SQL.Add('    and (tb_pedido_venda.pev_id between ' + IntToStr(pCodInicio) + ' and ' + IntToStr(pCodFim) + ') ');

  if (pCarga > 0) then
    DMPedidoVenda.fdqryIMPRIME_PEDIDO.SQL.Add('    and (tb_pedido_venda.pev_carga = ' + IntToStr(pCarga) + ') ');

  if (pAjuste > -1) then
    DMPedidoVenda.fdqryIMPRIME_PEDIDO.SQL.Add('    and (tb_pedido_venda.pev_ajuste = ' + CurrToStr(pAjuste) + ') ');

  DMPedidoVenda.fdqryIMPRIME_PEDIDO.SQL.Add(' order by tb_pedido_venda.pev_carga_ordem, tb_pedido_venda.pev_id  ');

  DMPedidoVenda.fdqryIMPRIME_PEDIDO.Open;
end;

procedure FecharQueryImpressao;
begin
  DMPedidoVenda.fdqryIMPRIME_PEDIDO.Close;
  if (DMPedidoVenda.fdtrnsPedidoVenda.Active) then
    DMPedidoVenda.fdtrnsPedidoVenda.Commit;
end;

procedure AbrirQueryImpressaoItens(pPedido: integer);
begin
  // Abrir Query para manutenção da Pedido
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.Close;
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.ParamByName('pevi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.ParamByName('pevi_pedido_venda').AsInteger := pPedido;
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.Open;
end;

procedure FecharQueryImpressaoItens;
begin
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.Close;
end;

procedure ImprimirPedido(pCarga, pCodInicio, pCodFim: integer; pAjuste: Currency = -1);
var
  vProporcaoGrade: Currency;
  procedure IncrementaLinha();
  begin
    if (DMPedidoVenda.Linha = 31) then
    begin
//      DMPedidoVenda.rdprntPedido.Imp(DMPedidoVenda.Linha, 1, '|');
//      DMPedidoVenda.rdprntPedido.Imp(DMPedidoVenda.Linha, 95, '|');
//      DMPedidoVenda.rdprntPedido.Imp(DMPedidoVenda.Linha + 1, 1, '|');
//      DMPedidoVenda.rdprntPedido.Imp(DMPedidoVenda.Linha + 1, 95, '|');
//      DMPedidoVenda.rdprntPedido.Imp(DMPedidoVenda.Linha + 2, 1, '|');
//      DMPedidoVenda.rdprntPedido.Imp(DMPedidoVenda.Linha + 2, 83, 'CONTINUA -> ');
//      DMPedidoVenda.rdprntPedido.Imp(DMPedidoVenda.Linha + 2, 95, '|');
//      DMPedidoVenda.rdprntPedido.Imp(DMPedidoVenda.Linha + 3, 1, '+---------------------------------------------------------------------------------------------+');

        DMPedidoVenda.rdprntPedido.Novapagina;
    end
    else
      DMPedidoVenda.Linha := DMPedidoVenda.Linha + 1;
  end;
begin
  vHint := TGlobal.GetInstance.MensagemAviso('AGUARDE... GERANDO IMPRESSÃO...', 0);
  try
    AbrirQueryImpressao(pCarga, pCodInicio, pCodFim, pAjuste);

    if not(DMPedidoVenda.fdqryIMPRIME_PEDIDO.RecordCount > 0) then
      raise Exception.Create('Não existe pedido a ser impresso no intervalo informado');

    DMPedidoVenda.rdprntPedido.Abrir;

    DMPedidoVenda.fdqryIMPRIME_PEDIDO.First;
    while not (DMPedidoVenda.fdqryIMPRIME_PEDIDO.Eof) do
    begin
      if not(DMPedidoVenda.fdqryIMPRIME_PEDIDO.Bof) then
        DMPedidoVenda.rdprntPedido.Novapagina;

//      DMPedidoVenda.rdprntPedido.Imp(1, 1, '+---------------------------------------------------------------------------------------------+');
//      DMPedidoVenda.rdprntPedido.LinhaH(1, 01, 96, 0, false); //Imprime linha separando
//      DMPedidoVenda.rdprntPedido.Imp(2, 1, '|');
//      DMPedidoVenda.rdprntPedido.Imp(2, 95, '|');
      DMPedidoVenda.rdprntPedido.Impf(2, Round(48 - (Length(TGlobal.GetInstance.EmpFantasia)/2)), TGlobal.GetInstance.EmpFantasia, [comp12, negrito]);
      DMPedidoVenda.rdprntPedido.Impf(3, Round(48 - (Length('FONE: ' + UClassGlobal.TGlobal.GetInstance.EmpTelefone)/2)), 'FONE: ' + UClassGlobal.TGlobal.GetInstance.EmpTelefone, []);
//      DMPedidoVenda.rdprntPedido.Imp(3, 1, '|');
//      DMPedidoVenda.rdprntPedido.Imp(3, 95, '|');
      DMPedidoVenda.rdprntPedido.Imp(3, 78, FormatDateTime('DD/MM/YYYY HH:MM', getNow));
      DMPedidoVenda.rdprntPedido.LinhaH(4, 01, 96, 0, false);
//      DMPedidoVenda.rdprntPedido.Imp(4, 1, '|---------------------------------------------------------------------------------------------|');
      DMPedidoVenda.Linha := 5;
      if (DMPedidoVenda.fdqryIMPRIME_PEDIDOPEV_STATUS.AsString = 'O') then
        DMPedidoVenda.rdprntPedido.Impf(5, 1, ' ORCAMENTO: ' + FormatFloat('000000', DMPedidoVenda.fdqryIMPRIME_PEDIDOPEV_ID.AsInteger), [negrito])
      else
      begin
        DMPedidoVenda.rdprntPedido.Impf(5, 1, ' PEDIDO: ' + FormatFloat('000000', DMPedidoVenda.fdqryIMPRIME_PEDIDOPEV_ID.AsInteger), [negrito]);
        DMPedidoVenda.rdprntPedido.Imp(5, 17, 'OP: ' + Copy(DMPedidoVenda.fdqryIMPRIME_PEDIDONOP_DESCRICAO.AsString, 01, 16) );
      end;
      DMPedidoVenda.rdprntPedido.Imp(5, 38, 'VENDEDOR: ' + Copy(DMPedidoVenda.fdqryIMPRIME_PEDIDOVDR_RSOCIAL_NOME.AsString, 01, 16) );
      DMPedidoVenda.rdprntPedido.Imp(5, 65, 'EMISSAO: ' + FormatDateTime('DD/MM/YY', DMPedidoVenda.fdqryIMPRIME_PEDIDOPEV_DT_EMISSAO.AsDateTime));
      DMPedidoVenda.rdprntPedido.Imp(5, 83, 'HORA: ' + FormatDateTime('HH:MM', DMPedidoVenda.fdqryIMPRIME_PEDIDOPEV_DT_LANCAMENTO.AsDateTime));
//      DMPedidoVenda.rdprntPedido.Imp(5, 87, 'PAG: ' + FormatFloat('00', Pagina)); // aqui é método de contagem de páginas
//      DMPedidoVenda.rdprntPedido.Imp(5, 95, '|');

      DMPedidoVenda.rdprntPedido.Imp(6, 1, copy(' CLIENTE: ' + FormatFloat('00000', DMPedidoVenda.fdqryIMPRIME_PEDIDOPEV_CLIENTE.AsInteger) + ' - ' + DMPedidoVenda.fdqryIMPRIME_PEDIDOCLI_RSOCIAL_NOME.AsString, 1, 58));
      DMPedidoVenda.rdprntPedido.Imp(7, 1, copy(' FANTASIA: ' + DMPedidoVenda.fdqryIMPRIME_PEDIDOCLI_FANTASIA_APELIDO.AsString, 01, 69) );
      DMPedidoVenda.rdprntPedido.Imp(7, 70, 'CNPJ: ' + TGlobal.GetInstance.FormatarCampo('CNPJ', DMPedidoVenda.fdqryIMPRIME_PEDIDOCLI_CNPJ_CPF.AsString));
//      DMPedidoVenda.rdprntPedido.Imp(7, 95, '|');
      DMPedidoVenda.rdprntPedido.Imp(6, 60, Copy('FORMA PAGTO: ' + DMPedidoVenda.fdqryIMPRIME_PEDIDOFPG_DESCRICAO.AsString, 01, 34));
//      DMPedidoVenda.rdprntPedido.Imp(6, 95, '|');

      DMPedidoVenda.rdprntPedido.Imp(8, 01, ' ENDERECO: ' + copy(DMPedidoVenda.fdqryIMPRIME_PEDIDOCLI_ENDERECO.AsString, 1 ,69) + ', ' + copy(DMPedidoVenda.fdqryIMPRIME_PEDIDOCLI_NUMERO.AsString, 1, 8));
      DMPedidoVenda.rdprntPedido.Imp(8, 79, ' CEP: ' +copy(TGlobal.GetInstance.FormatarCampo('CEP', DMPedidoVenda.fdqryIMPRIME_PEDIDOCLI_CEP.AsString),1 ,9));
//      DMPedidoVenda.rdprntPedido.Imp(8, 95, '|');

      DMPedidoVenda.rdprntPedido.Imp(9, 1, ' BAIRRO: ' + copy(DMPedidoVenda.fdqryIMPRIME_PEDIDOCLI_BAIRRO.AsString,1 ,28));
      DMPedidoVenda.rdprntPedido.Imp(9, 39, 'CIDADE: ' + copy(DMPedidoVenda.fdqryIMPRIME_PEDIDOCID_NOME.AsString, 1, 24) + ' - ' + copy(DMPedidoVenda.fdqryIMPRIME_PEDIDOEST_SIGLA.AsString, 1, 2));

      DMPedidoVenda.rdprntPedido.Imp(9, 76, 'TEL: ' + copy(DMPedidoVenda.fdqryIMPRIME_PEDIDOCLI_TELEFONE.AsString, 1, 13));
//      DMPedidoVenda.rdprntPedido.Imp(9, 95, '|');


//      DMPedidoVenda.rdprntPedido.Imp(10, 1, '|---------------------------------------------------------------------------------------------|');
      DMPedidoVenda.rdprntPedido.LinhaH(10, 01, 96, 0, false);
      DMPedidoVenda.rdprntPedido.ImpF(11, 1, ' QUANTIDADE DESCRICAO MERCADORIA                        CODIGO   MARCA        UNIT      TOTAL  ', [negrito]);
      DMPedidoVenda.rdprntPedido.LinhaH(12, 01, 96, 0, false);
//      DMPedidoVenda.rdprntPedido.Imp(12, 1, '|---------------------------------------------------------------------------------------------|');
      DMPedidoVenda.Linha := 13;


      AbrirQueryImpressaoItens(DMPedidoVenda.fdqryIMPRIME_PEDIDOPEV_ID.AsInteger);

      if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_ORDEM_ITENS_IMP.AsString = 'GRUPO') then
        DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.IndexFieldNames := 'PGRU_DESCRICAO; PEVI_DESCRICAO'
      else
      if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_ORDEM_ITENS_IMP.AsString = 'SEQUENCIA') then
        DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.IndexFieldNames := 'PEVI_SEQUENCIA'
      else
        DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.IndexFieldNames := 'PRD_DESCRICAO';

      DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.First;
      while not (DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.Eof) do
      begin
        with DMPedidoVenda.rdprntPedido do
        begin
          if (DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEMPEVI_UTILIZAR_GRADE.AsString = 'S') then
          begin
            vProporcaoGrade := (((DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEMPEVG_QUANTIDADE.AsFloat
                                  * DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEMPEVG_PRECO_VENDA.AsCurrency) * 100) /
                                    DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEMPEVI_SUB_TOTAL.AsFloat);

            ImpVal(DMPedidoVenda.Linha, 02, '##,###.###', DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEMPEVG_QUANTIDADE.AsCurrency, []);
            Impf(DMPedidoVenda.Linha, 13, copy(DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEMPEVI_DESCRICAO.AsString + ' - ' + DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEMGRA_DESCRICAO.AsString, 1, 70), [comp20], 0);
            Impf(DMPedidoVenda.Linha, 57, DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEMPEVI_PRODUTO.AsString + '.' + DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEMPEVG_GRADE.AsString, []);
            Imp(DMPedidoVenda.Linha, 66, copy(DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEMPMAR_DESCRICAO.AsString, 1, 11)); // Descrição da marca do produto.
            ImpVal(DMPedidoVenda.Linha, 76, '#,##0.00', ((DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEMPEVI_VALOR_TOTAL.AsCurrency  * vProporcaoGrade / 100) / DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEMPEVG_QUANTIDADE.AsCurrency), []);
            ImpVal(DMPedidoVenda.Linha, 86, '##,##0.00', DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEMPEVI_VALOR_TOTAL.AsCurrency  * vProporcaoGrade / 100, []);
            if (DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEMPEVG_OBS.AsString <> EmptyStr) then
            begin
              IncrementaLinha();
              DMPedidoVenda.rdprntPedido.Impf(DMPedidoVenda.Linha, 13, 'OBS: ', [comp20]);
              DMPedidoVenda.rdprntPedido.Impf(DMPedidoVenda.Linha, 16, Copy(DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEMPEVG_OBS.AsString, 01, 75), [comp20]);
            end;
          end
          else
          begin
            ImpVal(DMPedidoVenda.Linha, 02, '##,###.###', DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEMPEVI_QUANTIDADE.AsCurrency, []);
            Impf(DMPedidoVenda.Linha, 13, copy(DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEMPEVI_DESCRICAO.AsString, 1, 70), [comp20], 0);
            Impf(DMPedidoVenda.Linha, 57, DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEMPEVI_PRODUTO.AsString, []);
            Imp(DMPedidoVenda.Linha, 66, copy(DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEMPMAR_DESCRICAO.AsString, 1, 11)); // Descrição da marca do produto.
            ImpVal(DMPedidoVenda.Linha, 76, '#,##0.00', DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEMPEVI_VALOR_UNITARIO.AsCurrency
                                                        - (DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEMPEVI_VALOR_DESCONTO.AsCurrency / DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEMPEVI_QUANTIDADE.AsCurrency)
                                                        + (DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEMPEVI_VALOR_ACRESCIMO.AsCurrency / DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEMPEVI_QUANTIDADE.AsCurrency) , []);
            ImpVal(DMPedidoVenda.Linha, 86, '##,##0.00', DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEMPEVI_VALOR_TOTAL.AsCurrency, []);
            if (DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEMPEVI_OBSERVACAO.AsString <> EmptyStr) then
            begin
              IncrementaLinha();
              DMPedidoVenda.rdprntPedido.Impf(DMPedidoVenda.Linha, 1, 'OBS: ', [comp20]);
              DMPedidoVenda.rdprntPedido.Impf(DMPedidoVenda.Linha, 6, Copy(DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEMPEVI_OBSERVACAO.AsString, 01, 85), [comp20]);
              IncrementaLinha();
              DMPedidoVenda.rdprntPedido.Impf(DMPedidoVenda.Linha, 6, Copy(DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEMPEVI_OBSERVACAO.AsString, 86, 85), [comp20]);
              IncrementaLinha();
              DMPedidoVenda.rdprntPedido.Impf(DMPedidoVenda.Linha, 6, Copy(DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEMPEVI_OBSERVACAO.AsString, 171, 85), [comp20]);
            end;
          end;
          IncrementaLinha();
        end;

        DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.Next;
      end;
      FecharQueryImpressaoItens;

//      DMPedidoVenda.rdprntPedido.Imp(DMPedidoVenda.Linha, 1, '|---------------------------------------------------------------------------------------------|');
      DMPedidoVenda.rdprntPedido.LinhaH(DMPedidoVenda.Linha, 01, 96, 0, false);
      IncrementaLinha();
//      DMPedidoVenda.rdprntPedido.Imp(DMPedidoVenda.Linha, 1, '|');
      DMPedidoVenda.rdprntPedido.Imp(DMPedidoVenda.Linha, 3, '  SUB TOTAL: ');
      DMPedidoVenda.rdprntPedido.ImpVal(DMPedidoVenda.Linha, 14, '###,##0.00', (DMPedidoVenda.fdqryIMPRIME_PEDIDOPEV_SUB_TOTAL.AsCurrency + DMPedidoVenda.fdqryIMPRIME_PEDIDOPEV_VALOR_ACRESCIMO.AsCurrency), []);
  //    DMPedidoVenda.rdprntPedido.Imp(DMPedidoVenda.Linha, 29, '  ACRESCIMO: ');
  //    DMPedidoVenda.rdprntPedido.ImpVal(DMPedidoVenda.Linha, 40, '###,##0.00', DMPedidoVenda.fdqryIMPRIME_PEDIDOPEV_VALOR_DESCONTO.AsCurrency, []);
      DMPedidoVenda.rdprntPedido.Imp(DMPedidoVenda.Linha, 40, '  DESCONTO: ');
      DMPedidoVenda.rdprntPedido.ImpVal(DMPedidoVenda.Linha, 50, '###,##0.00', DMPedidoVenda.fdqryIMPRIME_PEDIDOPEV_VALOR_DESCONTO.AsCurrency, []);
      DMPedidoVenda.rdprntPedido.Imp(DMPedidoVenda.Linha, 75, '  VALOR: ');
      DMPedidoVenda.rdprntPedido.ImpVal(DMPedidoVenda.Linha, 84, '###,##0.00', DMPedidoVenda.fdqryIMPRIME_PEDIDOPEV_VALOR_TOTAL.AsCurrency, []);
//      DMPedidoVenda.rdprntPedido.Imp(DMPedidoVenda.Linha, 95, '|');
      IncrementaLinha();
      DMPedidoVenda.rdprntPedido.LinhaH(DMPedidoVenda.Linha, 01, 96, 0, false);
      if (DMPedidoVenda.fdqryIMPRIME_PEDIDOPEV_OBSERVACAO.AsString <> EmptyStr) then
      begin
  //      DMPedidoVenda.rdprntPedido.Imp(DMPedidoVenda.Linha, 1, '|---------------------------------------------------------------------------------------------|');
        IncrementaLinha();
        DMPedidoVenda.rdprntPedido.Imp(DMPedidoVenda.Linha, 1, '  OBSERVACAO: ');
  //      DMPedidoVenda.rdprntPedido.Imp(DMPedidoVenda.Linha, 95, '|');
        IncrementaLinha();
        DMPedidoVenda.rdprntPedido.Imp(DMPedidoVenda.Linha, 1, '  ' + Copy(DMPedidoVenda.fdqryIMPRIME_PEDIDOPEV_OBSERVACAO.AsString, 01, 90));
  //      DMPedidoVenda.rdprntPedido.Imp(DMPedidoVenda.Linha, 95, '|');
        IncrementaLinha();
        DMPedidoVenda.rdprntPedido.Imp(DMPedidoVenda.Linha, 1, '  ' + Copy(DMPedidoVenda.fdqryIMPRIME_PEDIDOPEV_OBSERVACAO.AsString, 91, 90));
  //      DMPedidoVenda.rdprntPedido.Imp(DMPedidoVenda.Linha, 95, '|');
        IncrementaLinha();
        DMPedidoVenda.rdprntPedido.Imp(DMPedidoVenda.Linha, 1, '  ' + Copy(DMPedidoVenda.fdqryIMPRIME_PEDIDOPEV_OBSERVACAO.AsString, 181, 90));
  //      DMPedidoVenda.rdprntPedido.Imp(DMPedidoVenda.Linha, 95, '|');
        IncrementaLinha();
        DMPedidoVenda.rdprntPedido.LinhaH(DMPedidoVenda.Linha, 01, 96, 0, false);
  //      DMPedidoVenda.rdprntPedido.Imp(DMPedidoVenda.Linha, 1, '+---------------------------------------------------------------------------------------------+');
        IncrementaLinha();
      end;
      DMPedidoVenda.fdqryIMPRIME_PEDIDO.Next;
    end;
  finally
    FreeAndNil(vHint);
    DMPedidoVenda.rdprntPedido.Fechar;
    FecharQueryImpressao;
  end;
end;

procedure ImprimirOrdemProducao(pPedido: integer);
var
  vRegistroOP: TBookmark;
  vRegistroOPItem: TBookmark;
  procedure IncrementaLinha();
  begin
    if (DMPedidoVenda.Linha = 65) then
      DMPedidoVenda.rdprtOrdemProducao.Novapagina
    else
      DMPedidoVenda.Linha := DMPedidoVenda.Linha + 1;
  end;
begin
  vHint := TGlobal.GetInstance.MensagemAviso('AGUARDE... GERANDO IMPRESSÃO...', 0);
  AbrirQueryImpressao(0, pPedido, pPedido);
  UClassOrdemProducao.AbrirQueryImpressao('PED.VENDA', pPedido);
  try
    if not(DMPedidoVenda.fdqryLISTA_ORDEM_PRODUCAO.RecordCount > 0) then
      raise Exception.Create('Não existe Ordem de Produção a ser impressa no Pedido');
    DMPedidoVenda.rdprtOrdemProducao.Abrir;
    DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAO.First;
    while not(DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAO.Eof) do
    begin
      DMPedidoVenda.rdprtOrdemProducao.ImpVal(DMPedidoVenda.Linha, 02, '00000000', DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAOOP_ID.AsInteger, []);
      DMPedidoVenda.rdprtOrdemProducao.ImpVal(DMPedidoVenda.Linha, 14, '######0', DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAOOP_PRODUTO.AsInteger, []);
      DMPedidoVenda.rdprtOrdemProducao.ImpF(DMPedidoVenda.Linha, 23, Copy(DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAOPRD_DESCRICAO.AsString, 01, 30), []);
      DMPedidoVenda.rdprtOrdemProducao.ImpF(DMPedidoVenda.Linha, 54, DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAOOP_UNIDADE.AsString, []);
      DMPedidoVenda.rdprtOrdemProducao.ImpF(DMPedidoVenda.Linha, 57, DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAOTIPO_PRODUTO.AsString, []);
      DMPedidoVenda.rdprtOrdemProducao.ImpVal(DMPedidoVenda.Linha, 71, ',0.###', DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAOOP_QUANTIDADE.AsCurrency, []);
      DMPedidoVenda.rdprtOrdemProducao.ImpF(DMPedidoVenda.Linha, 80, Copy(DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAOCOL_NOME.AsString, 01, 15), []);
      IncrementaLinha();
      UClassOrdemProducao.AbrirQueryImpressaoItens(DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAOOP_ID.AsInteger);
      if (DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEM.RecordCount > 0) then
      begin
        try
          DMPedidoVenda.rdprtOrdemProducao.LinhaH(DMPedidoVenda.Linha, 01, 96, 0, false);
          IncrementaLinha();
          DMPedidoVenda.rdprtOrdemProducao.ImpF(DMPedidoVenda.Linha, 09, 'PROD/SERV  DESCRICAO                                          UN  QUANTIDADE ' , [negrito]);
          IncrementaLinha;
          DMPedidoVenda.rdprtOrdemProducao.LinhaH(DMPedidoVenda.Linha, 09, 84, 0, false);
          IncrementaLinha;
          DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEM.First;
          while not(DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEM.Eof) do
          begin
            DMPedidoVenda.rdprtOrdemProducao.ImpVal(DMPedidoVenda.Linha, 11, '0000000', DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEMOPI_PRODUTO.AsInteger, []);
            DMPedidoVenda.rdprtOrdemProducao.ImpF(DMPedidoVenda.Linha, 20, Copy(DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEMPRD_DESCRICAO.AsString, 01, 45), []);
            DMPedidoVenda.rdprtOrdemProducao.ImpF(DMPedidoVenda.Linha, 71, DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEMOPI_UNIDADE.AsString, []);
            DMPedidoVenda.rdprtOrdemProducao.ImpVal(DMPedidoVenda.Linha, 75, '##,##0.000', DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEMOPI_QUANTIDADE.AsCurrency, []);
            IncrementaLinha();
            DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEM.Next;
          end;
        finally
          UClassOrdemProducao.FecharQueryImpressaoItens;
        end;
      end;
      if (DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAOOP_OBSERVACAO.AsString <> EmptyStr) then
      begin
        DMPedidoVenda.rdprtOrdemProducao.Impf(DMPedidoVenda.Linha, 1, '  OBSERVACAO: ', [negrito]);
        IncrementaLinha();
        DMPedidoVenda.rdprtOrdemProducao.Imp(DMPedidoVenda.Linha, 1, '  ' + Copy(DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAOOP_OBSERVACAO.AsString, 01, 90));
        IncrementaLinha();
        DMPedidoVenda.rdprtOrdemProducao.Imp(DMPedidoVenda.Linha, 1, '  ' + Copy(DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAOOP_OBSERVACAO.AsString, 91, 180));
        IncrementaLinha();
        DMPedidoVenda.rdprtOrdemProducao.Imp(DMPedidoVenda.Linha, 1, '  ' + Copy(DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAOOP_OBSERVACAO.AsString, 181, 271));
        IncrementaLinha();
      end;
      DMPedidoVenda.rdprtOrdemProducao.LinhaH(DMPedidoVenda.Linha, 01, 96, 0, false);
      IncrementaLinha();
      DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAO.Next;
    end;
    IncrementaLinha();
    IncrementaLinha();
    DMPedidoVenda.rdprtOrdemProducao.Impf(DMPedidoVenda.Linha, 30, '_________________________________________ ', []);
    IncrementaLinha();
    DMPedidoVenda.rdprtOrdemProducao.Impf(DMPedidoVenda.Linha, 40, 'ASSINATURA RESPONSAVEL ', [negrito]);
  finally
    DMPedidoVenda.fdqryLISTA_ORDEM_PRODUCAO.EnableControls;
    FreeAndNil(vHint);
    DMPedidoVenda.rdprtOrdemProducao.Fechar;
    FecharQueryImpressao;
  end;
end;

procedure CalcularDescontoPedido(pTipo: string; pValor: Currency);
var
  vPorcentagem: Currency; // guarda desconto em porcentagem para aplicar nos itens
  vValorDesconto: Currency; // Armazenar Valor total de desconto que deve ser aplicado;
  vValorDiferencaDesconto: Currency; //Vai receber a diferença entre o desconto solicitado e o que o sistema calculou

  procedure AplicarDiferencaDesconto(pValorDesc: Currency);
  var
    Query: TFDQuery;
  begin
    // Calcular Itens
    Query := TFDQuery.Create(nil);
    try
      Query.Connection := DMBase.fdconBase;
      Query.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
      // Exclui todos os itens
      Query.Close;
      Query.SQL.Clear;

      Query.SQL.Add('  update TB_PEDIDO_VENDA_ITEM set                                                                                                     ');
      Query.SQL.Add('    TB_PEDIDO_VENDA_ITEM.pevi_desc_rateado = (coalesce(TB_PEDIDO_VENDA_ITEM.pevi_desc_rateado,0) + cast(:Valor as numeric(15, 2))),   ');
      Query.SQL.Add('    TB_PEDIDO_VENDA_ITEM.pevi_valor_total = (TB_PEDIDO_VENDA_ITEM.pevi_valor_total - cast(:Valor as numeric(15, 2)))                  ');
      Query.SQL.Add('  where                                                                                                                               ');
      Query.SQL.Add('       (TB_PEDIDO_VENDA_ITEM.PEVI_EMPRESA = :PEVI_EMPRESA) and                                                                        ');
      Query.SQL.Add('       (TB_PEDIDO_VENDA_ITEM.PEVI_PEDIDO_VENDA = :PEVI_PEDIDO_VENDA) and                                                              ');
      Query.SQL.Add('       (TB_PEDIDO_VENDA_ITEM.PEVI_APLICA_DESCONTO <> ''N'') and                                                                       ');
      Query.SQL.Add('       (TB_PEDIDO_VENDA_ITEM.pevi_sequencia in (select first 1 MAIOR_ITEM.pevi_sequencia FROM tb_pedido_venda_item MAIOR_ITEM         ');
      Query.SQL.Add('                                                where                                                                                 ');
      Query.SQL.Add('                                                  (MAIOR_ITEM.PEVI_EMPRESA = :PEVI_EMPRESA) and                                       ');
      Query.SQL.Add('                                                  (MAIOR_ITEM.PEVI_PEDIDO_VENDA = :PEVI_PEDIDO_VENDA) and                             ');
      Query.SQL.Add('                                                  (MAIOR_ITEM.PEVI_APLICA_DESCONTO <> ''N'')                                          ');
      Query.SQL.Add('                                                   order by MAIOR_ITEM.pevi_sub_total desc ))                                         ');

      Query.ParamByName('Valor').AsCurrency            := pValorDesc;
      Query.ParamByName('PEVI_EMPRESA').AsInteger      := TGlobal.GetInstance.EmpId;
      Query.ParamByName('PEVI_PEDIDO_VENDA').AsInteger := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger;
      Query.ExecSQL;
      Query.Close;
    finally
      FreeAndNil(Query);
    end;
  end;
begin
  // Toda vez antes de Calcular Desconto deve calcular primeiro com ZERO para zerar os descontos
  UClassPedidoVenda.RatearDescontoPedidoItem(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger, 0);
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Refresh;
  UClassPedidoVenda.CalcularValorPedidoVenda('A');
  vValorAplicavel := 0;
  vValorAplicavel := UClassPedidoVenda.RetornarValorAplicarDesc(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger);

  if (pTipo = 'V') then
  begin
     vValorDesconto := pValor;
     if (vValorAplicavel < vValorDesconto) then
       raise Exception.Create('Valor do DESCONTO inválido.');
     // Encontrar porcentagem equivalente ao valor de desconto informado
     // pValor       esta para  PorcentagemDescnonto  assim como
     // TotalPedido  esta para  100%
     vPorcentagem := ((pValor * 100) / (vValorAplicavel));
  end
  else
  if (pTipo = 'P') then
  begin
    if (pValor > 100) then
      raise Exception.Create('Valor do DESCONTO inválido.');
    // Variavel que armazena porcentagem recebe valor que veio por parametro
    //    vValorDesconto := ((pValor * 100) / (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_TOTAL.AsCurrency));
    vPorcentagem := pValor;
  end
  else
  if (pTipo = 'T') then
  begin
    // Calcular Valor de desconto = Valor Total do pedido - Desconto dos itens - Valor que pedido deve apresentar
    vValorDesconto := (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_TOTAL.AsCurrency - pValor);
    if (vValorDesconto > vValorAplicavel) then
      raise Exception.Create('Valor do DESCONTO inválido.');
    // Encontrar porcentagem equivalente ao valor de desconto informado
     // pValor       esta para  PorcentagemDescnonto  assim como
     // TotalPedido  esta para  100%
     vPorcentagem := ((vValorDesconto * 100) / vValorAplicavel);
  end;

  // Calcular Total Pedido
  UClassPedidoVenda.RatearDescontoPedidoItem(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger, vPorcentagem);

  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Refresh;
  UClassPedidoVenda.CalcularValorPedidoVenda('A');

  vValorDiferencaDesconto := 0;

  // Se desconto em valor e não deu o valor esperado calcula a diferença e coloca no item de maior valor
  if (pTipo = 'T') or (pTipo = 'V') then
  begin
    // Diferenca é Desconto Desejável do Desconto total que foi calculado pelo sistema
    vValorDiferencaDesconto := (vValorDesconto - DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_VALOR_DESC_RAT.AsCurrency);
  end;

  // Se a diferença for maior que zero soma no desconto do maior item
  if (vValorDiferencaDesconto <> 0) then
  begin
    AplicarDiferencaDesconto(vValorDiferencaDesconto);
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Refresh;
    UClassPedidoVenda.CalcularValorPedidoVenda('A');
  end;

  DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TIPO_DESCONTO.AsString := pTipo;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DESCONTO.AsCurrency    := pValor;

  // Racalcular Itens do pedido
  UClassPedidoVenda.RecalcularItensPedido(False);

end;

procedure RatearDescontoPedidoItem(pPedido: Integer; pValor: Currency);
var
  QueryCalcular: TFDQuery;
begin
  // Calcular Itens
  QueryCalcular := TFDQuery.Create(nil);
  try
    QueryCalcular.Connection := DMBase.fdconBase;
    QueryCalcular.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
    // Exclui todos os itens
    QueryCalcular.Close;
    QueryCalcular.SQL.Clear;

    QueryCalcular.SQL.Add('  update TB_PEDIDO_VENDA_ITEM set                                                                                                                                     ');
    QueryCalcular.SQL.Add('  pevi_desc_rateado = round(((pevi_sub_total - coalesce(pevi_valor_desconto, 0) + coalesce(pevi_valor_acrescimo, 0)) *  cast(:Desc as numeric(15, 4))), 2) ,          ');
    QueryCalcular.SQL.Add('  pevi_valor_total = ((pevi_sub_total - coalesce(pevi_valor_desconto, 0) + coalesce(pevi_acresc_rateado, 0) + coalesce(pevi_valor_acrescimo, 0)) -                    ');
    QueryCalcular.SQL.Add('                       round(((pevi_sub_total - coalesce(pevi_valor_desconto, 0) + coalesce(pevi_valor_acrescimo, 0)) *  cast(:Desc as numeric(15, 4))), 2))          ');
    QueryCalcular.SQL.Add('  where (PEVI_EMPRESA = :PEVI_EMPRESA) and                                                                                                                            ');
    QueryCalcular.SQL.Add('        (PEVI_PEDIDO_VENDA = :PEVI_PEDIDO_VENDA) and                                                                                                                  ');
    QueryCalcular.SQL.Add('        ((PEVI_APLICA_DESCONTO <> ''N'') or (PEVI_APLICA_DESCONTO is null))                                                                                           ');

    QueryCalcular.ParamByName('Desc').AsCurrency             := (pValor / 100);
    QueryCalcular.ParamByName('PEVI_EMPRESA').AsInteger      := TGlobal.GetInstance.EmpId;
    QueryCalcular.ParamByName('PEVI_PEDIDO_VENDA').AsInteger := pPedido;

    QueryCalcular.ExecSQL;
    QueryCalcular.Close;
  finally
    FreeAndNil(QueryCalcular);
  end;
end;

//Itens do pedido
procedure AbrirQueryItem(pAbertura: TParametro);
begin
  // Abrir Query para manutenção do Item do Pedido
  DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.Close;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.ParamByName('pevi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.ParamByName('pevi_pedido_venda').AsInteger := pAbertura.pInteger01;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.ParamByName('pevi_sequencia').AsInteger := pAbertura.pInteger02;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.Open;

  UClassPedidoVenda.AbrirQueryListaGradesItem(pAbertura);
end;

procedure IniciarCadastroItem(Acao: string; pAbertura: TParametro);
begin
  DMPedidoVenda.fdtrnsPedidoVenda.StartTransaction;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger02 := 0;
    AbrirQueryItem(pAbertura);

    // 2 - Incluir o novo registro
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.Insert;

    // 3 - Buscar o ultimo sequencial
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PEDIDO_VENDA.AsInteger := pAbertura.pInteger01;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_SEQUENCIA.AsInteger := SequencialPedidoItens(pAbertura.pInteger01);
    pAbertura.pInteger02 := DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_SEQUENCIA.AsInteger;

    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_APLICA_DESCONTO.AsString := 'S';

    if (pAbertura.pString01 <> EmptyStr) then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_APLICA_DESCONTO.AsString := pAbertura.pString01;

    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCONTO.AsCurrency      := 0;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_ACRESCIMO.AsCurrency     := 0;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_ACRESC_RATEADO.AsCurrency := 0;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESC_RATEADO.AsCurrency := 0;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_ACRESCIMO.AsCurrency     := 0;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_DESCONTO.AsString   := 'V';
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_ACRESCIMO.AsString  := 'V';

    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO.AsCurrency  := 0;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_DESCONTO.AsCurrency  := 0;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_ACRESCIMO.AsCurrency := 0;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_FRETE.AsCurrency     := 0;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_COMISSAO.AsCurrency  := 0;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_TOTAL.AsCurrency     := 0;

    // 4 - Preecher os campos chave
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_COMISSAO.AsFloat := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_COMISSAO.AsFloat;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_COMISSAO_SUPERVISOR.AsFloat := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_COMISSAO_SUPERVISOR.AsFloat;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_AJUSTE.AsFloat := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_AJUSTE.AsFloat;

    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PEDIDO_ORIGEM.AsInteger  := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PEDIDO_CLIENTE.AsString  := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_COD_PED_CLIENTE.AsString;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PEDIDO_VENDEDOR.AsString := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_COD_PED_VENDEDOR.AsString;

    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TABELA_PRECO.AsInteger > 0) then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TABELA_PRECO.AsInteger := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TABELA_PRECO.AsInteger;

    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.Post;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.Edit;

    UClassPedidoVenda.AbrirQueryListaGradesItem(pAbertura);
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryItem(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.Edit;

    // Copiar Query para Auditar
    QryItemAnterior := TFDQuery.Create(nil);
    QryItemAnterior.Connection := DMBase.fdconBase;
    QryItemAnterior.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
    QryItemAnterior.Close;
    QryItemAnterior.SQL.Clear;
    QryItemAnterior.SQL.Text := DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.SQL.Text;
    QryItemAnterior.ParamByName('pevi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryItemAnterior.ParamByName('pevi_pedido_venda').AsInteger := pAbertura.pInteger01;
    QryItemAnterior.ParamByName('pevi_sequencia').AsInteger := pAbertura.pInteger02;
    QryItemAnterior.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C')  then
  begin
    // 1 - Abrir o dataset
    AbrirQueryItem(pAbertura);
  end;

  IniciarCadastroItemNF(Acao, pAbertura);
end;

procedure FinalizarCadastroItem(Botao, Acao: string);
var
  mensagem: string;
  vPedidoID, vDescPedido: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vPedidoID   := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsString;
    vDescPedido := Copy('Item: ' + DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PRODUTO.AsString + ' - ' + UClassProduto.RetornarDadosProduto(DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PRODUTO.AsInteger).PrdDescricao,01,100);
    if (Acao = 'I') or (Acao = 'V') or (Acao = 'A')then
    begin
      if (Acao <> 'V') then
      begin
        if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_UTILIZAR_GRADE.AsString = 'S') then
          CalcularValorItemGrade(Acao)
        else
          CalcularValorPedidoItem(Acao);
      end;

      UClassPedidoVenda.FinalizarCadastroItemNF(Botao, Acao);
      // Gravar Pedido
      if (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADE.State in [dsEdit, dsInsert]) then
        DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADE.Post;

      // Gravar Pedido
      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.State in [dsEdit, dsInsert]) then
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.Post;
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir item pedido
      UClassPedidoVenda.FinalizarCadastroItemNF(Botao, Acao);
      UClassPedidoVenda.ExcluirGradesPedido(DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PEDIDO_VENDA.AsInteger, DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_SEQUENCIA.AsInteger);
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.Delete;
    end;
    // Auditar se Estiver Alterando Pedido e Ação do Item for diferente de Visualizar
    if (vAcaoManutencao = 'A') and (Acao <> 'V') then
    begin
      QryItemNovo := DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM;
      UClassAuditoria.AuditarQuery('TB_PEDIDO_VENDA', 'PEDIDO VENDA ITEM', vPedidoID, vDescPedido, Acao, getNow, QryItemAnterior, QryItemNovo, DMPedidoVenda.fdtrnsPedidoVenda, TGlobal.GetInstance.UsuId);
    end;
    if (DMPedidoVenda.fdtrnsPedidoVenda.Active) then
      DMPedidoVenda.fdtrnsPedidoVenda.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    // Excluir item pedido
    if (Acao = 'I') then
    begin
      UClassPedidoVenda.ExcluirGradesPedido(DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PEDIDO_VENDA.AsInteger,
                                            DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_SEQUENCIA.AsInteger);

      UClassPedidoVenda.FinalizarCadastroItemNF(Botao, Acao);
      if (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADE.State in [dsEdit, dsInsert]) then
        DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADE.Cancel;

      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.Delete;
      if (DMPedidoVenda.fdtrnsPedidoVenda.Active) then
        DMPedidoVenda.fdtrnsPedidoVenda.Commit;
    end
    else
    begin
      UClassPedidoVenda.FinalizarCadastroItemNF(Botao, Acao);
      if (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADE.State in [dsEdit, dsInsert]) then
        DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADE.Cancel;
      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.State in [dsEdit, dsInsert]) then
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.Cancel;
      if (DMPedidoVenda.fdtrnsPedidoVenda.Active) then
        DMPedidoVenda.fdtrnsPedidoVenda.Rollback;
    end;
  end;
  UClassPedidoVenda.FecharQueryListaGradesItem();
  DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.Close;
end;

function SequencialPedidoItens(pPedido: Integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_pedido_venda_item.pevi_sequencia), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_pedido_venda_item                                                   ');
    Query.SQL.Add('where                                                                       ');
    Query.SQL.Add('  (tb_pedido_venda_item.pevi_empresa = :pevi_empresa) and                   ');
    Query.SQL.Add('  (tb_pedido_venda_item.pevi_pedido_venda = :pevi_pedido_venda)             ');
    Query.ParamByName('pevi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pevi_pedido_venda').AsInteger := pPedido;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

function SequencialPedidoItensEntrega(pPedido, pSeqProduto: Integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_pedido_venda_item_entregue.peve_sequencia), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_pedido_venda_item_entregue                                                   ');
    Query.SQL.Add('where                                                                                ');
    Query.SQL.Add('  (tb_pedido_venda_item_entregue.peve_empresa = :peve_empresa) and                   ');
    Query.SQL.Add('  (tb_pedido_venda_item_entregue.peve_pedido_venda = :peve_pedido_venda) and         ');
    Query.SQL.Add('  (tb_pedido_venda_item_entregue.peve_sequencia_produto = :peve_sequencia_produto)   ');
    Query.ParamByName('peve_empresa').AsInteger           := TGlobal.GetInstance.EmpId;
    Query.ParamByName('peve_pedido_venda').AsInteger      := pPedido;
    Query.ParamByName('peve_sequencia_produto').AsInteger := pSeqProduto;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

function VerificaExistenciaProduto(pPedido, pProduto: integer; pUN: String): Boolean;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add('select first 1 tb_pedido_venda_item.pevi_produto                              ');
    Query.SQL.Add('from tb_pedido_venda_item                                                     ');
    Query.SQL.Add('where                                                                         ');
    Query.SQL.Add('       (tb_pedido_venda_item.pevi_empresa =         :pevi_empresa)            ');
    Query.SQL.Add('   and (tb_pedido_venda_item.pevi_pedido_venda =    :pevi_pedido_venda)       ');
    Query.SQL.Add('   and (tb_pedido_venda_item.pevi_produto =         :pevi_produto)            ');
    Query.SQL.Add('   and (tb_pedido_venda_item.pevi_un_venda =         :pevi_un_venda)            ');

    Query.ParamByName('pevi_empresa').AsInteger  := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pevi_pedido_venda').AsInteger := pPedido;
    Query.ParamByName('pevi_produto').AsInteger  := pProduto;
    Query.ParamByName('pevi_un_venda').AsString  := pUN;
    Query.Open;

    if (Query.RecordCount > 0) then
      Result := True
    else
      Result := False;

    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

function VerificarItemEstoqueZerado(pPDV: integer): Boolean;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
    // Exclui todos os itens
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('  select first 1 tb_pedido_venda_item.pevi_sequencia                    ');
    Query.SQL.Add('  from tb_pedido_venda_item                                             ');
    Query.SQL.Add('  where                                                                 ');
    Query.SQL.Add('       (tb_pedido_venda_item.pevi_empresa = :pevi_empresa)              ');
    Query.SQL.Add('     and                                                                ');
    Query.SQL.Add('       (tb_pedido_venda_item.pevi_pedido_venda = :pevi_pedido_venda)    ');
    Query.SQL.Add('     and                                                                ');
    Query.SQL.Add('       ((select coalesce (produto_estoque, 0) from sp_produto_estoque_nf (tb_pedido_venda_item.pevi_empresa, tb_pedido_venda_item.pevi_produto, current_date)) <= 0) ');

    Query.ParamByName('pevi_empresa').AsInteger    := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pevi_pedido_venda').AsInteger   := pPDV;
    Query.Open;
    if (Query.RecordCount > 0) then
      Result := True
    else
      Result := False;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure ExcluirPedidoVendaItem(pPedido: integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
    // Exclui todos os itens
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_pedido_venda_item_nf               ');
    Query.SQL.Add(' where (pvnf_empresa = :pvnf_empresa) and       ');
    Query.SQL.Add('      (pvnf_pedido_venda = :pvnf_pedido_venda)  ');
    Query.ParamByName('pvnf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pvnf_pedido_venda').AsInteger := pPedido;
    Query.ExecSQL;
    Query.Close;

    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
    // Exclui todos os itens
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_pedido_venda_item               ');
    Query.SQL.Add(' where (pevi_empresa = :pevi_empresa) and       ');
    Query.SQL.Add('      (pevi_pedido_venda = :pevi_pedido_venda)  ');
    Query.ParamByName('pevi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pevi_pedido_venda').AsInteger := pPedido;
    Query.ExecSQL;
    Query.Close;


  finally
    FreeAndNil(Query);
  end;
end;

procedure RecalcularItensPedido(pFormaPagto: Boolean);
var
  vAberturaItem: TParametro;
  vCliente: TCliente;
  vEstado: TEstado;
  vProduto: TProduto;
  vDollarNet: string;
begin
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.DisableControls;
  try
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.First;
    while not(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Eof) do
    begin
      vAberturaItem.pInteger01 := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger;
      vAberturaItem.pInteger02 := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_SEQUENCIA.AsInteger;
      UClassPedidoVenda.IniciarCadastroItem('A', vAberturaItem);
      vProduto := UClassProduto.RetornarDadosProduto(DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PRODUTO.AsInteger);
      try
        if (pFormaPagto) then
          UClassPedidoVenda.CarregarDadosFormaPagtoItem();

        //Coloquei só pra ver oque vem pois estava dando erro
        if (vProduto.PrdProdTributo.PrdtDollarNet = EmptyStr) then
          vDollarNet := 'N'
        else
          vDollarNet := 'S';

        if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CALCULO_DOLLAR_NET.AsString = 'S') and (vDollarNet = 'S') then
        begin
          vCliente := UClassCliente.RetornarDadosCliente(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CLIENTE.AsInteger);

          try
            if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TRIBUTA_ICMS.AsString <> 'S') then
              DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TX_IMP.AsCurrency := TGlobal.GetInstance.Arredondar((100 - (TGlobal.GetInstance.EmpcPisAliqSai + TGlobal.GetInstance.EmpcCofinsAliqSai)) /100 , 4)
            else
            if (vCliente.CliCidade.CidUF = TGlobal.GetInstance.EstSigla) then
              DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TX_IMP.AsCurrency := TGlobal.GetInstance.Arredondar((100 - (TGlobal.GetInstance.EmpcPisAliqSai + TGlobal.GetInstance.EmpcCofinsAliqSai + vProduto.PrdProdTributo.PrdtIcmsAliq)) /100 , 4)
            else
            begin
              vEstado := UClassCidade.RetornaDadosEstado(vCliente.CliCidade.CidEstado);
              try
                if (StrToIntDef(vProduto.PrdProdTributo.PrdtIcmsOrigem, 0) in [1, 2, 3, 8])  then
                  DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TX_IMP.AsCurrency := TGlobal.GetInstance.Arredondar((100 - (TGlobal.GetInstance.EmpcPisAliqSai + TGlobal.GetInstance.EmpcCofinsAliqSai + 4)) /100 , 4)
                else
                  DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TX_IMP.AsCurrency := TGlobal.GetInstance.Arredondar((100 - (TGlobal.GetInstance.EmpcPisAliqSai + TGlobal.GetInstance.EmpcCofinsAliqSai + vEstado.EstICMSAliq)) /100 , 4)
              finally
                FreeAndNil(vEstado);
              end;
            end;
          finally
            FreeAndNil(vCliente);

          end;
        end;
      finally
        UClassPedidoVenda.FinalizarCadastroItem('CON', 'A');
      end;
      DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Next;
    end;
  finally
    FreeAndNil(vProduto);
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.EnableControls;
  end;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Refresh;
  UClassPedidoVenda.CalcularValorPedidoVenda('A');
end;

procedure RecalcularComissao(pComissao: Currency);
var
  vAberturaItem: TParametro;
begin
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.DisableControls;
  try
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.First;
    while not(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Eof) do
    begin
      vAberturaItem.pInteger01 := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger;
      vAberturaItem.pInteger02 := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_SEQUENCIA.AsInteger;
      UClassPedidoVenda.IniciarCadastroItem('A', vAberturaItem);
      try
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_COMISSAO.AsCurrency := pComissao;
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_COMISSAO.AsCurrency := ((DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_TOTAL.AsCurrency * pComissao) / 100);
      finally
        UClassPedidoVenda.FinalizarCadastroItem('CON', 'A');
      end;
      DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Next;
    end;
  finally
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.EnableControls;
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Refresh;
    UClassPedidoVenda.CalcularValorPedidoVenda('A');
  end;
end;

procedure RecalcularComissaoSupervisor(pComissao: Currency);
var
  vAberturaItem: TParametro;
begin
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.DisableControls;
  try
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.First;
    while not(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Eof) do
    begin
      vAberturaItem.pInteger01 := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger;
      vAberturaItem.pInteger02 := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_SEQUENCIA.AsInteger;
      UClassPedidoVenda.IniciarCadastroItem('A', vAberturaItem);
      try
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_COMISSAO_SUPERVISOR.AsCurrency := pComissao;
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_COMISSAO_SUPERVISOR.AsCurrency := ((DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_TOTAL.AsCurrency * pComissao) / 100);
      finally
        UClassPedidoVenda.FinalizarCadastroItem('CON', 'A');
      end;
      DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Next;
    end;
  finally
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.EnableControls;
  end;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Refresh;
  UClassPedidoVenda.CalcularValorPedidoVenda('A');
end;

procedure RecalcularItensPedidoNF(pAjuste: Currency = -1);
var
  vAberturaItem: TParametro;
  vProduto: TProduto;
begin
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.DisableControls;
  vHint := TGlobal.GetInstance.MensagemAviso('RECALCULANDO ITENS DO PEDIDO.', 0);
  try
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.First;
    while not(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Eof) do
    begin
      vAberturaItem.pInteger01 := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger;
      vAberturaItem.pInteger02 := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_SEQUENCIA.AsInteger;
      UClassPedidoVenda.IniciarCadastroItem('A', vAberturaItem);
      try
        if (pAjuste > -1) then
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_AJUSTE.AsCurrency := pAjuste
        else
        begin
          vProduto := UClassProduto.RetornarDadosProduto(DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PRODUTO.AsInteger);
          try
            UClassPedidoVenda.CarregarTributacao('Acao', vProduto);
          finally
            FreeAndNil(vProduto);
          end;
        end;
        UClassPedidoVenda.CalcularValorPedidoItem('A');
      finally
        UClassPedidoVenda.FinalizarCadastroItem('CON', 'A');
      end;
      DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Next;
    end;
  finally
    FreeAndNil(vHint);
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.EnableControls;
  end;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Refresh;
  UClassPedidoVenda.CalcularValorPedidoVenda('A');
end;

function RetornarPedidosCliente(pPedido: integer): string;
var
  Query: TFDQuery;
  vCodigo: string;
begin
  // retornar concatenação de todos Codigos dos pedidos dos clientes existentes nos itens do pedido
  // separaados por ','
  vCodigo := EmptyStr;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
    // Exclui todos os itens
    Query.Close;

    Query.SQL.Add('  select distinct                                                        ');
    Query.SQL.Add('      tb_pedido_venda_item.pevi_pedido_cliente                           ');
    Query.SQL.Add('  from tb_pedido_venda_item                                              ');
    Query.SQL.Add('  where                                                                  ');
    Query.SQL.Add('        (tb_pedido_venda_item.pevi_empresa = :pevi_empresa)              ');
    Query.SQL.Add('     and                                                                 ');
    Query.SQL.Add('        (tb_pedido_venda_item.pevi_pedido_venda = :pevi_pedido_venda)    ');

    Query.ParamByName('pevi_empresa').AsInteger    := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pevi_pedido_venda').AsInteger   := pPedido;
    Query.Open;
    Query.FetchAll;
    Query.First;
    while not(Query.Eof) do
    begin
      if (vCodigo <> EmptyStr) then
        vCodigo := vCodigo + ', ';

      vCodigo := Query.FieldByName('pevi_pedido_cliente').AsString;
      Query.Next;
    end;
  finally
    FreeAndNil(Query);
    Result := vCodigo;
  end;
end;

function RetornarPedidosVendedor(pPedido: integer): string;
var
  Query: TFDQuery;
  vCodigo: string;
begin
  // retornar concatenação de todos Codigos dos pedidos dos clientes existentes nos itens do pedido
  // separaados por ','
  vCodigo := EmptyStr;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
    // Exclui todos os itens
    Query.Close;

    Query.SQL.Add('  select distinct                                                        ');
    Query.SQL.Add('      tb_pedido_venda_item.pevi_pedido_vendedor                          ');
    Query.SQL.Add('  from tb_pedido_venda_item                                              ');
    Query.SQL.Add('  where                                                                  ');
    Query.SQL.Add('        (tb_pedido_venda_item.pevi_empresa = :pevi_empresa)              ');
    Query.SQL.Add('     and                                                                 ');
    Query.SQL.Add('        (tb_pedido_venda_item.pevi_pedido_venda = :pevi_pedido_venda)    ');

    Query.ParamByName('pevi_empresa').AsInteger    := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pevi_pedido_venda').AsInteger   := pPedido;
    Query.Open;
    Query.FetchAll;
    Query.First;
    while not(Query.Eof) do
    begin
      if (vCodigo <> EmptyStr) then
        vCodigo := vCodigo + ', ';

      vCodigo := Query.FieldByName('pevi_pedido_vendedor').AsString;
      Query.Next;
    end;
  finally
    FreeAndNil(Query);
    Result := vCodigo;
  end;
end;

procedure CalcularValorPedidoItem(Acao: string);
var
  vCotacao: TCotacao;
begin
  if ((Acao = 'I') or (Acao = 'A')) then
  begin
    // CALCULAR UNITÁRIO PELO CALCULO DOLLAR NET
    // Valor Unitári em reais
    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_DOLLAR_UN.AsCurrency > 0) then
    begin

      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TIPO_DOLLAR_NET.Asstring <> 'F') then
      begin
        vCotacao := UClassCotacao.RetornaDadosCotacao(0, DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DT_COTACAO.AsDateTime);
        try
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DOLLAR_ATUAL.AsCurrency := vCotacao.CtcValor;
        finally
          FreeAndNil(vCotacao);
        end;
      end
      else
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DOLLAR_ATUAL.AsCurrency := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_DOLLAR_NET.AsCurrency;

      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO.AsCurrency := (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_DOLLAR_UN.AsCurrency /
                                                                                DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TX_IMP.AsCurrency *
                                                                                DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DOLLAR_ATUAL.AsCurrency);

      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_DOLLAR.AsCurrency := (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_DOLLAR_UN.AsCurrency * DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsCurrency);
    end;

    // Calcular Valor Produtos ou SubTotal (Qtde * Unitário)
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_SUB_TOTAL.AsCurrency := TGlobal.GetInstance.Arredondar((DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsFloat
                                                                                                      * DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO.AsFloat), 2);
    // Calcular desconto do item
    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCONTO.AsFloat > 0) Then
    begin
      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_DESCONTO.AsString = 'V') then
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_DESCONTO.AsCurrency := TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_SUB_TOTAL.AsCurrency -
                                                                                                                (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsFloat * DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCONTO.AsFloat), 2)

      else
      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_DESCONTO.AsString = 'P') then
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_DESCONTO.AsCurrency := TGlobal.GetInstance.Arredondar(((DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsFloat
                                                                                                                  * DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO.AsFloat) * DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCONTO.AsFloat) / 100, 2)
      else
      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_DESCONTO.AsString = 'T') then
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_DESCONTO.AsCurrency := TGlobal.GetInstance.Arredondar((DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_SUB_TOTAL.AsCurrency -
                                                                                                                   DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCONTO.AsFloat), 2);
    end
    else
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_DESCONTO.AsCurrency :=  0;
    // Calcular Acrescimo do item
    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_ACRESCIMO.AsFloat > 0) Then
    begin
      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_ACRESCIMO.AsString = 'V') then
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_ACRESCIMO.AsCurrency := TGlobal.GetInstance.Arredondar((DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsFloat * DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_ACRESCIMO.AsFloat) -
                                                                                                                  DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_SUB_TOTAL.AsCurrency, 2)

      else
      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_ACRESCIMO.AsString = 'P') then
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_ACRESCIMO.AsCurrency := TGlobal.GetInstance.Arredondar(((DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsFloat
                                                                                                                 * DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO.AsFloat) * DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_ACRESCIMO.AsFloat) / 100, 2)
      else
      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_ACRESCIMO.AsString = 'T') then
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_ACRESCIMO.AsCurrency := TGlobal.GetInstance.Arredondar((DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_ACRESCIMO.AsFloat -
                                                                                                                   DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_SUB_TOTAL.AsCurrency), 2);
    end
    else
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_ACRESCIMO.AsCurrency := 0;
    // Total Item (SubItem - Desconto + Acrescimo)
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_TOTAL.AsCurrency := TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_SUB_TOTAL.AsCurrency
                                                                                                         - DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_DESCONTO.AsCurrency
                                                                                                         - DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESC_RATEADO.AsCurrency
                                                                                                         + DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_ACRESCIMO.AsCurrency
                                                                                                         + DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_ACRESC_RATEADO.AsCurrency
                                                                                                         + DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_FRETE.AsCurrency, 2);
    // Calcular Comissão Vendedor do item
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_COMISSAO.AsCurrency := TGlobal.GetInstance.Arredondar((DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_TOTAL.AsCurrency
                                                                                                             * DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_COMISSAO.AsFloat) / 100, 4);

    // Calcular Comissão Supervisor do item
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_COMISSAO_SUPERVISOR.AsCurrency := TGlobal.GetInstance.Arredondar((DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_TOTAL.AsCurrency
                                                                                                             * DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_COMISSAO_SUPERVISOR.AsFloat) / 100, 4);

    // Calcular Qtde que irá movimentar o estoque
    // Se fator de conversão for Multiplicar
    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_FATOR_CONVERSAO.AsString = 'M') then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QTDE_ESTOQUE.AsFloat := (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsFloat
                                                                                  * DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QTDE_CONVERSAO.AsFloat)
    else // Se for Dividir
    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_FATOR_CONVERSAO.AsString = 'D') then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QTDE_ESTOQUE.AsFloat := (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsFloat
                                                                                  / DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QTDE_CONVERSAO.AsFloat)
    else
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QTDE_ESTOQUE.AsFloat := (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsFloat);

    // Garantir quantidade a baixar no estoque
    if not (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QTDE_ESTOQUE.AsFloat > 0) then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QTDE_ESTOQUE.AsFloat := (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsFloat);


    try
      SetRoundMode(rmUp);
      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_FATOR_VOLUME.AsString = 'D') and (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VOLUME.AsInteger > 0) then
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VOLUME_ITEM.AsInteger := Round(DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QTDE_ESTOQUE.AsFloat / DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VOLUME.AsInteger)
      else
      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_FATOR_VOLUME.AsString = 'M') and (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VOLUME.AsInteger > 0) then
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VOLUME_ITEM.AsInteger := Round(DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QTDE_ESTOQUE.AsFloat * DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VOLUME.AsInteger)
      else
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VOLUME_ITEM.AsInteger := Round(DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QTDE_ESTOQUE.AsFloat);
    finally
      SetRoundMode(rmNearest);
    end;

    UClassPedidoVenda.CalcularSaldoFlexItem(Acao);

    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NF.Active) then
    begin
      UClassPedidoVenda.CalcularValorNotaFiscalItem(Acao);
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TOTAL_GERAL.AsCurrency := TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_TOTAL.AsCurrency
                                                                                                         + DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_IPI_VALOR.AsCurrency
                                                                                                         + DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ST_VALOR.AsCurrency
                                                                                                         + DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_FCP_ST_VALOR.AsCurrency, 2);
    end;
  end;
end;

procedure CalcularSaldoFlexItem(Acao: string);
var
  objFormaPagto: TFormaPagto;
  vValorDesconto: Currency;
begin
  if ((Acao <> 'I') or (Acao <> 'A')) and not(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_FORMA_PAGAMENTO.AsInteger > 0) then
    Exit;

  objFormaPagto := UClassFormaPagto.RetornarDadosFormaPagto(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_FORMA_PAGAMENTO.AsInteger);
  try
    if (objFormaPagto.FpgAcrecDesc = 'A') then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_UNITARIO_FLEX.AsFloat := TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO.AsFloat +
                                                                            (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO.AsFloat * objFormaPagto.FpgValorAcresDesc / 100), 4);
    end;

    if (objFormaPagto.FpgAcrecDesc = 'D') then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_UNITARIO_FLEX.AsFloat := (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO.AsFloat -
                                                                            (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO.AsFloat * objFormaPagto.FpgValorAcresDesc / 100));
    end;
    vValorDesconto := TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsCurrency *
                                   (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO.AsFloat * objFormaPagto.FpgValorAcresDesc / 100), 2);
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TOTAL_FLEX.AsFloat := TGlobal.GetInstance.Arredondar((DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO.AsCurrency * DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsCurrency), 2) - vValorDesconto;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_SALDO_FLEX.AsFloat := TGlobal.GetInstance.Arredondar((DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_TOTAL.AsCurrency - DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TOTAL_FLEX.AsFloat), 2);
  finally
    FreeAndNil(objFormaPagto);
  end;
end;

procedure AlterarSelecaoItens(pPDV: Integer; pSelecionar: string);
var
  QueryAlterarItens: TFDQuery;
begin
  QueryAlterarItens := TFDQuery.Create(nil);
  try
    QueryAlterarItens.Connection := DMBase.fdconBase;
    QueryAlterarItens.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
    // Exclui todos os itens
    QueryAlterarItens.Close;
    QueryAlterarItens.SQL.Clear;
    QueryAlterarItens.SQL.Add('  update TB_PEDIDO_VENDA_ITEM                     ');
    QueryAlterarItens.SQL.Add('        set PEVI_SELECIONADO = :PEVI_SELECIONADO  ');
    QueryAlterarItens.SQL.Add('  where (PEVI_EMPRESA = :PEVI_EMPRESA) and        ');
    QueryAlterarItens.SQL.Add('        (PEVI_PEDIDO_VENDA = :PEVI_PEDIDO_VENDA)  ');
    QueryAlterarItens.ParamByName('PEVI_SELECIONADO').AsString := pSelecionar;
    QueryAlterarItens.ParamByName('PEVI_EMPRESA').AsInteger    := TGlobal.GetInstance.EmpId;
    QueryAlterarItens.ParamByName('PEVI_PEDIDO_VENDA').AsInteger   := pPDV;
    QueryAlterarItens.ExecSQL;
    QueryAlterarItens.Close;
  finally
    FreeAndNil(QueryAlterarItens);
  end;
end;

procedure CalcularValorNotaFiscal(pPedido: Integer; pAjuste: Currency; pDestacaDescAcresc: string);
var
  QueryCalcular: TFDQuery;
begin
  // Calcular Itens
  QueryCalcular := TFDQuery.Create(nil);
  try
    QueryCalcular.Connection := DMBase.fdconBase;
    QueryCalcular.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
    // Exclui todos os itens
    QueryCalcular.Close;
    QueryCalcular.SQL.Clear;

    if (pDestacaDescAcresc = 'R') then   {Após ratear o valor da despesa da capa do pedido para os itens, pegar o campo do item do pedido que contém o valor da despesa e fazer somar com o total da nota.}
    begin
      QueryCalcular.SQL.Add('  update TB_PEDIDO_VENDA_ITEM set                                                                                                                                                                            ');
      QueryCalcular.SQL.Add('  PEVI_VALOR_UNITARIO_NF = cast(:ajuste as numeric(15,2)) * (case tb_pedido_venda_item.pevi_selecionado                                                                                                      ');
      QueryCalcular.SQL.Add('                                                               when ''S'' then (tb_pedido_venda_item.pevi_valor_unitario -(tb_pedido_venda_item.pevi_valor_desconto / tb_pedido_venda_item.pevi_quantidade)  ');
      QueryCalcular.SQL.Add('                                                                                                                         +(tb_pedido_venda_item.pevi_valor_acrescimo / tb_pedido_venda_item.pevi_quantidade)) ');
      QueryCalcular.SQL.Add('                                                               when ''N'' then 0                                                                                                                             ');
      QueryCalcular.SQL.Add('                                                              end),                                                                                                                                          ');
//      QueryCalcular.SQL.Add('  PEVI_VALOR_TOTAL_NF = round(cast(:ajuste as numeric(15,2)) * (case tb_pedido_venda_item.pevi_selecionado                                                                                                         ');
//      QueryCalcular.SQL.Add('                                                            when ''S'' then (tb_pedido_venda_item.pevi_valor_total)                                                                                          ');
//      QueryCalcular.SQL.Add('                                                            when ''N'' then 0                                                                                                                                ');
//      QueryCalcular.SQL.Add('                                                          end), 2)                                                                                                                                               ');
      QueryCalcular.SQL.Add('PEVI_VALOR_TOTAL_NF = round(cast(:ajuste as numeric(15,2)) * ((case tb_pedido_venda_item.pevi_selecionado                      ');
      QueryCalcular.SQL.Add('                                                                    when ''S'' then (tb_pedido_venda_item.pevi_valor_total)    ');
      QueryCalcular.SQL.Add('                                                                    when ''N'' then 0                                          ');
      QueryCalcular.SQL.Add('                                                              end) + coalesce(tb_pedido_venda_item.pevi_desp_acessoria,0)), 2)             ');
      QueryCalcular.SQL.Add('  where (PEVI_EMPRESA = :PEVI_EMPRESA) and                                                                                                                                                                   ');
      QueryCalcular.SQL.Add('        (PEVI_PEDIDO_VENDA = :PEVI_PEDIDO_VENDA)                                                                                                                                                             ');

      QueryCalcular.ParamByName('ajuste').AsCurrency           := (pAjuste / 100);
      QueryCalcular.ParamByName('PEVI_EMPRESA').AsInteger      := TGlobal.GetInstance.EmpId;
      QueryCalcular.ParamByName('PEVI_PEDIDO_VENDA').AsInteger := pPedido;
    end
    else
    begin
      QueryCalcular.SQL.Add('update TB_PEDIDO_VENDA_ITEM set                                                                                                                                 ');
      QueryCalcular.SQL.Add('   PEVI_VALOR_UNITARIO_NF = cast(:ajuste as numeric(15,2)) * (case tb_pedido_venda_item.pevi_selecionado                                                        ');
      QueryCalcular.SQL.Add('                                                                when ''S'' then ((tb_pedido_venda_item.pevi_valor_total - coalesce(tb_pedido_venda_item.pevi_desp_acessoria,0)) / tb_pedido_venda_item.pevi_quantidade)  ');
      QueryCalcular.SQL.Add('                                                                when ''N'' then 0                                                                               ');
      QueryCalcular.SQL.Add('                                                               end),                                                                                            ');
      QueryCalcular.SQL.Add('                                                                                                                                                                ');
      QueryCalcular.SQL.Add('                                                                                                                               ');
      QueryCalcular.SQL.Add('                                                                                                                               ');
      QueryCalcular.SQL.Add('                                                                                                                               ');
      QueryCalcular.SQL.Add('PEVI_VALOR_TOTAL_NF = round(cast(:ajuste as numeric(15,2)) * ((case tb_pedido_venda_item.pevi_selecionado                      ');
      QueryCalcular.SQL.Add('                                                                    when ''S'' then (tb_pedido_venda_item.pevi_valor_total)    ');
      QueryCalcular.SQL.Add('                                                                    when ''N'' then 0                                          ');
      QueryCalcular.SQL.Add('                                                              end) + coalesce(tb_pedido_venda_item.pevi_desp_acessoria,0)), 2) ');
      QueryCalcular.SQL.Add('   where (PEVI_EMPRESA = :PEVI_EMPRESA) and                                                                                    ');
      QueryCalcular.SQL.Add('         (PEVI_PEDIDO_VENDA = :PEVI_PEDIDO_VENDA)                                                                              ');

      QueryCalcular.ParamByName('ajuste').AsCurrency           := (pAjuste / 100);
      QueryCalcular.ParamByName('PEVI_EMPRESA').AsInteger      := TGlobal.GetInstance.EmpId;
      QueryCalcular.ParamByName('PEVI_PEDIDO_VENDA').AsInteger := pPedido;
    end;
    QueryCalcular.ExecSQL;
    QueryCalcular.Close;
  finally
    FreeAndNil(QueryCalcular);
  end;
  // Calcular Total Nota
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Refresh;
  UClassPedidoVenda.CalcularValorPedidoVenda('A');

end;

procedure MovimentarEstoque(pAcao : string);
var
  objProdutoMov: TProdutoItem;
  objProdutoChassi: TProdutoVeicChassi;
  vAberturaGrade: TParametro;
  vStatus, vSaida: string;
  vSaidaNumero: Integer;
  vPrecoCusto: Currency;
  ObjMovConta: TMovimentoConta;
  vQtdeEstoqueGrade, vQtdeVendida: Currency;
  vNatOp: TNaturezaOperacao;
begin
  vPrecoCusto := 0;
  // Se acao for INCLUIR ou ALTERAR ou EXCLUIR exclui toda movimentação existente para essa Nota Fiscal
  if (pAcao = 'I') or (pAcao = 'A') or (pAcao = 'E')then
  begin
    UClassProduto.ExcluirMovimentacaoEstoque('VENDA', DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger, 0, DMPedidoVenda.fdtrnsPedidoVenda);
    UClassMovimentoConta.ExcluirMovimentacaoConta('VENDA', DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger, DMPedidoVenda.fdtrnsPedidoVenda);
  end;

  if (pAcao = 'C') then
  begin
    UClassProduto.ExcluirMovimentacaoEstoque('VENDA', DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger, 0, DMPedidoVenda.fdtrnsPedidoVenda);
    exit;
  end;

  vNatOp := UClassNaturezaOperacao.RetornarDadosNatOp(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NATUREZA_OPERACAO.AsInteger);
  try
    if (vNatOp.NopMovimentaEstoque <> 'S') then
      exit;
  finally
    FreeAndNil(vNatOp);
  end;

  // Se for igual a EXCLUI não processa
  if (pAcao <> 'E') then
  begin
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.DisableControls;
    try
      DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.First;
      while not(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Eof) do
      begin
        // Se não for grade
        if (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_TIPO_PRODUTO.AsString <> 'G') then
        begin
          // Alimentar Objeto ProdutoItem para inclusão do registro de Movimentação
          objProdutoMov := TProdutoItem.Create;
          try
            objProdutoMov.PrdmProduto          := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_PRODUTO.AsInteger;
            objProdutoMov.PrdmOrigemMovimento  := 'VENDA';
            objProdutoMov.PrdmOrigemNumero     := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_PEDIDO_VENDA.AsInteger;
            objProdutoMov.PrdmUsuario          := TGlobal.GetInstance.UsuId;

            vQtdeVendida := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_QTDE_ESTOQUE.AsFloat;

            objProdutoMov.PrdmQuantidade       := vQtdeVendida;
            objProdutoMov.PrdmDtLancamento     := getNow();
            if (pAcao = 'I') or (pAcao = 'A') or (pAcao = 'F') then
            begin
              objProdutoMov.PrdmDtMovimento      := getDate;
              objProdutoMov.PrdmTipo             := 'SAI';
              objProdutoMov.PrdmHistorico        := 'SAÍDA REFERENTE A VENDA: '+ DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsString;
            end;
            // Se for Cancelamento
            if (pAcao = 'C') then
            begin
              objProdutoMov.PrdmDtMovimento      := getDate;
              objProdutoMov.PrdmTipo           := 'ENT';
              objProdutoMov.PrdmHistorico      := 'ENTRADA REFERENTE AO CANCELAMENTO DO FATURAMENTO: '+ DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsString;
            end;
            // Incluir Movimentação para o Produto
            UClassProduto.IncluirMovimentacaoProduto(objProdutoMov, DMPedidoVenda.fdtrnsPedidoVenda);
            // Lançar Movimento Plano de Contas
            if (pAcao = 'I') or (pAcao = 'A') or (pAcao = 'F') then
            begin
               vPrecoCusto := vPrecoCusto + objProdutoMov.PrdmCusto;
            end;
          finally
            FreeAndNil(objProdutoMov);
          end;

          vAberturaGrade.pInteger01 := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger;
          vAberturaGrade.pInteger02 := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_SEQUENCIA.AsInteger;
          UClassPedidoVenda.AbrirQueryListaGradesItem(vAberturaGrade);
          try
            DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADE.First;
            while not(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADE.Eof) do
            begin
              vQtdeEstoqueGrade := 0;
              if (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_FATOR_CONVERSAO.AsString = 'M') then
                vQtdeEstoqueGrade := (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADEPEVG_QUANTIDADE.AsFloat *
                                      DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_QTDE_CONVERSAO.AsFloat)
              else // Se for Dividir
              if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_FATOR_CONVERSAO.AsString = 'D') then
                vQtdeEstoqueGrade := (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADEPEVG_QUANTIDADE.AsFloat /
                                      DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_QTDE_CONVERSAO.AsFloat)
              else
                vQtdeEstoqueGrade := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADEPEVG_QUANTIDADE.AsFloat;

              // Garantir quantidade a baixar no estoque
              if not (vQtdeEstoqueGrade > 0) then
                vQtdeEstoqueGrade := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADEPEVG_QUANTIDADE.AsFloat;

              objProdutoMov := TProdutoItem.Create;
              try
                objProdutoMov.PrdmProduto          := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_PRODUTO.AsInteger;
                objProdutoMov.PrdmOrigemMovimento  := 'VENDA';
                objProdutoMov.PrdmOrigemNumero     := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_PEDIDO_VENDA.AsInteger;
                objProdutoMov.PrdmUsuario          := TGlobal.GetInstance.UsuId;
                objProdutoMov.PrdmQuantidade       := vQtdeEstoqueGrade;
                objProdutoMov.PrdmDtLancamento     := getNow();
                objProdutoMov.PrdmProdGrade        := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADEPEVG_GRADE.AsInteger;
                if (pAcao = 'I') or (pAcao = 'A') or (pAcao = 'F') then
                begin
                  objProdutoMov.PrdmDtMovimento      := getDate;
                  objProdutoMov.PrdmTipo             := 'SAI';
                  objProdutoMov.PrdmHistorico        := 'SAÍDA REFERENTE A VENDA: '+ DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsString;
                end;
                // Se for Cancelamento
                if (pAcao = 'C') then
                begin
                  objProdutoMov.PrdmDtMovimento      := getDate;
                  objProdutoMov.PrdmTipo           := 'ENT';
                  objProdutoMov.PrdmHistorico      := 'ENTRADA REFERENTE AO CANCELAMENTO DO FATURAMENTO: '+ DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsString;
                end;
                // Incluir Movimentação para o Produto
                UClassProduto.IncluirMovimentacaoProduto(objProdutoMov, DMPedidoVenda.fdtrnsPedidoVenda);
                // Lançar Movimento Plano de Contas
                if (pAcao = 'I') or (pAcao = 'A') or (pAcao = 'F') then
                begin
                  vPrecoCusto := vPrecoCusto + objProdutoMov.PrdmCusto;
                end;
              finally
                FreeAndNil(objProdutoMov);
              end;
              DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADE.Next;
            end;
          finally
            UClassPedidoVenda.FecharQueryListaGradesItem();
          end;

        end;
        DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Next;
      end;
    finally
      DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.EnableControls;
    end;
    // Lançar Movimentação Creditando do Estoque e Debitando no Custo
    if (vPrecoCusto > 0) then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_CUSTO_MEDIO.Ascurrency := vPrecoCusto;
    end;
  end;
end;

procedure MovimentarPlanoContasRealizado(pMovConta, pPlanoContas: integer; pValorMov: Currency);
var
  vMovContaRealizado: TMovContaRealizado;
begin
  vMovContaRealizado := TMovContaRealizado.Create;
  try
    vMovContaRealizado.MovrMovimentoConta := pMovConta;
    vMovContaRealizado.MovrDtEmissao      := getDate;
    vMovContaRealizado.MovrPlanoContas    := pPlanoContas;
    vMovContaRealizado.MovrTipo           := 'D';
    vMovContaRealizado.MovrValor          := pValorMov;

    vMovContaRealizado.MovrUsuario        := TGlobal.GetInstance.UsuId;
    vMovContaRealizado.MovrDtLancamento   := getNow;
    vMovContaRealizado.MovrOrigem         := 'VENDA';
    vMovContaRealizado.MovrIdOrigem       := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.Asinteger;
    vMovContaRealizado.MovrDocOrigem      := 'VENDA';
    vMovContaRealizado.MovrDocIdOrigem    := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.Asinteger;

    UClassMovContaRealizado.IncluirMovimentacaoContaRealizado(vMovContaRealizado, DMPedidoVenda.fdtrnsPedidoVenda);
  finally
    FreeAndNil(vMovContaRealizado);
  end;
end;

procedure MovimentarConta(pHistorico: String; pContaDebito, pContaCredito: Integer; pValor: Currency; pGerarRealizado: Boolean = False);
var
  ObjMovConta : TMovimentoConta;
  vIdMov: Integer;
begin
  ObjMovConta := TMovimentoConta.Create;
  try
    // Alimentar Objeto para passar por parametro
    ObjMovConta.MovContaDebito   := pContaDebito;
    ObjMovConta.MovContaCredito  := pContaCredito;
    ObjMovConta.MovStatus        := 'P';
    ObjMovConta.MovDtEmissao     := getDate;
    ObjMovConta.MovDtCompensado  := getDate;
    ObjMovConta.MovDtAgendado    := getDate;
    ObjMovConta.MovDtLancamento  := getNow;
    ObjMovConta.MovValor         := pValor;
    ObjMovConta.MovCompensado    := 'S';
    ObjMovConta.MovUsuario       := TGlobal.GetInstance.UsuId;
    ObjMovConta.MovHistorico     :=  pHistorico;
    ObjMovConta.MovObservacao    := EmptyStr;
    ObjMovConta.MovOrigem        := 'VENDA';
    ObjMovConta.MovIdOrigem      := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger;

    vIdMov := UClassMovimentoConta.IncluirMovimentacaoConta(ObjMovConta, DMPedidoVenda.fdtrnsPedidoVenda);

    if (pGerarRealizado) then
      UClassPedidoVenda.MovimentarPlanoContasRealizado(vIdMov, pContaDebito, pValor);
  finally
    FreeAndnil(ObjMovConta);
  end;


end;

// Lançar Movimentação Plano de Contas
procedure LancarMovimentacaoPlanoContas();
var
  ObjNatOp: TNaturezaOperacao;
  vValorPrazo: Currency;
  vContaCredito, vContaDebito, vIdMov: Integer;
  ObjCaixa: TCaixa;
begin
  ObjNatOp    := UClassNaturezaOperacao.RetornarDadosNatOp(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NATUREZA_OPERACAO.AsInteger);
  UClassPlanoContas.AbrirConfPlanoContas;
  try
    if not(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_PLANO_CONTAS.AsInteger > 0) then
      exit;
    // Se gera financeiro Lança Movimentação Plano Contas referente ao Financeiro
    if (ObjNatOp.NopGeraFinanceiro = 'S') then
    begin
      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CAIXA.AsInteger > 0) then
      begin
        ObjCaixa := UClassCaixa.RetornaDadosCaixa(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CAIXA.AsInteger);
        try
          // Dinheiro
          if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_DINHEIRO.AsCurrency > 0) and (ObjCaixa.PCaxContaAtivo > 0) then
            MovimentarConta('MOVIMENTO REF VENDA A VISTA NR: ' + DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsString,
                            ObjCaixa.PCaxContaAtivo, DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_PLANO_CONTAS.AsInteger, DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_DINHEIRO.AsCurrency);

          // Cartao
          if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CARTAO.AsCurrency > 0) and (ObjCaixa.PCaxContaAtivo > 0) then
            MovimentarConta('MOVIMENTO REF VENDA A VISTA NO CARTAO NR: ' + DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsString,
                            ObjCaixa.PCaxContaAtivo, DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_PLANO_CONTAS.AsInteger, DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CARTAO.AsCurrency);

        finally
          FreeAndNil(ObjCaixa);
        end;
      end;
      // Crédito (Credita mesma conta Venda à Vista e Debita na Conta Crédito Clientes)
      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CREDITO.AsCurrency > 0) and (DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CREDITO_RECEBIMENTO.AsInteger > 0) then
        MovimentarConta('MOVIMENTO REF CREDITO NA VENDA NR: ' + DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsString,
                        DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CREDITO_RECEBIMENTO.AsInteger, DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_PLANO_CONTAS.AsInteger, DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CREDITO.AsCurrency);

      // Prazo
      vValorPrazo := (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_TOTAL.AsCurrency
                     + TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_IMPOSTO.AsCurrency, 2)
                     - DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_TOTAL_RECEBIDO.AsCurrency);

      if (vValorPrazo > 0) and (DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CONTA_RECEBER.AsInteger > 0) then
        MovimentarConta('MOVIMENTO REF VENDA NR: ' + DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsString,
                        DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CONTA_RECEBER.AsInteger,
                        DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_PLANO_CONTAS.AsInteger, vValorPrazo);

    end;

    UClassPedidoVenda.LancarMovimentacaoPlanoContasEstoque(ObjNatOp.NopGeraFinanceiro);
  finally
    UClassPlanoContas.FecharConfPlanoContas;
  end;
end;

procedure LancarMovimentacaoPlanoContasEstoque(pGeraFinanceiro: string);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  UClassPlanoContas.AbrirConfPlanoContas;
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;

    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' select                                                                                                                                                                                                                    ');
    Query.SQL.Add('    tb_produto.prd_plano_contas,                                                                                                                                                                                           ');
    Query.SQL.Add('    sum(tb_pedido_venda_item.pevi_qtde_estoque * coalesce((select coalesce (custo_medio, 0) from sp_produto_custo_medio (tb_pedido_venda_item.pevi_empresa, tb_pedido_venda_item.pevi_produto, :data)), 0)) as custo_medio ');
    Query.SQL.Add(' from tb_pedido_venda_item                                                                                                                                                                                                 ');
    Query.SQL.Add('    left outer join tb_produto on (tb_pedido_venda_item.pevi_empresa = tb_produto.prd_empresa) and (tb_pedido_venda_item.pevi_produto = tb_produto.prd_id)                                                                 ');
    Query.SQL.Add(' where                                                                                                                                                                                                                     ');
    Query.SQL.Add('       (tb_pedido_venda_item.pevi_empresa = :pevi_empresa)                                                                                                                                                                 ');
    Query.SQL.Add('    and                                                                                                                                                                                                                    ');
    Query.SQL.Add('       (tb_pedido_venda_item.pevi_pedido_venda = :pevi_pedido_venda)                                                                                                                                                       ');
    Query.SQL.Add('    and                                                                                                                                                                                                                    ');
    Query.SQL.Add('       (coalesce(tb_produto.prd_plano_contas, 0) > 0)                                                                                                                                                                     ');
    Query.SQL.Add('    group by prd_plano_contas                                                                                                                                                                                              ');


    Query.ParamByName('pevi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pevi_pedido_venda').AsInteger := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger;
    Query.ParamByName('data').AsDate := getDate;
    Query.Open;
    Query.First;

    while not(Query.Eof) do
    begin
      if (Query.FieldByName('custo_medio').AsCurrency > 0) and (Query.FieldByName('prd_plano_contas').AsInteger > 0) then
      begin
        if (pGeraFinanceiro = 'S') and (DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CUSTO.AsInteger > 0) then
          MovimentarConta('MOVIMENTO DE ESTOQUE REF VENDA NR: ' + DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsString,
                     DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CUSTO.AsInteger, Query.FieldByName('prd_plano_contas').AsInteger, Query.FieldByName('custo_medio').AsCurrency)
        else
        if (pGeraFinanceiro <> 'S') and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_PLANO_CONTAS.AsInteger > 0) then
          MovimentarConta('MOVIMENTO DE ESTOQUE REF BRINDE: ' + DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsString,
                     DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_PLANO_CONTAS.AsInteger,
                     Query.FieldByName('prd_plano_contas').AsInteger,
                     Query.FieldByName('custo_medio').AsCurrency, True);
      end;
      Query.Next;
    end;

    Query.SQL.Clear;

    Query.SQL.Add(' select                                                                                                                                                                                                                    ');
    Query.SQL.Add('    tb_produto.prd_tipo_produto,                                                                                                                                                                                           ');
    Query.SQL.Add('    sum(tb_pedido_venda_item.pevi_qtde_estoque * coalesce((select coalesce (custo_medio, 0) from sp_produto_custo_medio (tb_pedido_venda_item.pevi_empresa, tb_pedido_venda_item.pevi_produto, :data)), 0)) as custo_medio ');
    Query.SQL.Add(' from tb_pedido_venda_item                                                                                                                                                                                                 ');
    Query.SQL.Add('    left outer join tb_produto on (tb_pedido_venda_item.pevi_empresa = tb_produto.prd_empresa) and (tb_pedido_venda_item.pevi_produto = tb_produto.prd_id)                                                                 ');
    Query.SQL.Add(' where                                                                                                                                                                                                                     ');
    Query.SQL.Add('       (tb_pedido_venda_item.pevi_empresa = :pevi_empresa)                                                                                                                                                                 ');
    Query.SQL.Add('    and                                                                                                                                                                                                                    ');
    Query.SQL.Add('       (tb_pedido_venda_item.pevi_pedido_venda = :pevi_pedido_venda)                                                                                                                                                       ');
    Query.SQL.Add('    and                                                                                                                                                                                                                    ');
    Query.SQL.Add('        not(coalesce(tb_produto.prd_plano_contas, 0) > 0)                                                                                                                                                                     ');
    Query.SQL.Add('    group by prd_tipo_produto                                                                                                                                                                                              ');

    Query.ParamByName('pevi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pevi_pedido_venda').AsInteger := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger;
    Query.ParamByName('data').AsDate := getDate;
    Query.Open;
    Query.First;

    while not(Query.Eof) do
    begin
      if (Query.FieldByName('custo_medio').AsCurrency > 0) then
      begin
        if (Query.FieldByName('prd_tipo_produto').AsString = 'M') then
        begin
          if (DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_EST_MATERIA_PRIMA.AsInteger > 0) then
          begin
            if (pGeraFinanceiro = 'S') and (DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CUSTO.AsInteger > 0) then
              MovimentarConta('MOVIMENTO REF VENDA MP: ' + DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsString,
                            DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CUSTO.AsInteger,
                            DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_EST_MATERIA_PRIMA.AsInteger,
                            Query.FieldByName('custo_medio').AsCurrency)
            else
            if (pGeraFinanceiro <> 'S') and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_PLANO_CONTAS.AsInteger > 0) then
              MovimentarConta('MOVIMENTO REF BRINDE MP: ' + DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsString,
                            DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_PLANO_CONTAS.AsInteger,
                            DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_EST_MATERIA_PRIMA.AsInteger,
                            Query.FieldByName('custo_medio').AsCurrency, True);
          end;
        end
        else
        if (Query.FieldByName('prd_tipo_produto').AsString = 'E') then
        begin
          if  (DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_EST_EMBALAGEM.AsInteger > 0) then
          begin
            if (pGeraFinanceiro = 'S') and (DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CUSTO.AsInteger > 0) then
              MovimentarConta('MOVIMENTO REF VENDA EMBALAGEM : ' + DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsString,
                            DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CUSTO.AsInteger,
                            DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_EST_EMBALAGEM.AsInteger,
                            Query.FieldByName('custo_medio').AsCurrency)
            else
            if (pGeraFinanceiro <> 'S') and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_PLANO_CONTAS.AsInteger > 0) then
              MovimentarConta('MOVIMENTO REF BRINDE EMBALAGEM: ' + DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsString,
                            DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_PLANO_CONTAS.AsInteger,
                            DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_EST_EMBALAGEM.AsInteger,
                            Query.FieldByName('custo_medio').AsCurrency, True);
          end;
        end
        else
        if (Query.FieldByName('prd_tipo_produto').AsString = 'U') then
        begin
          if (DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_EST_USO_CONSUMO.AsInteger > 0) then
          begin
            if (pGeraFinanceiro = 'S') and (DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CUSTO.AsInteger > 0) then
              MovimentarConta('MOVIMENTO REF VENDA USO CONSUMO: ' + DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsString,
                            DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CUSTO.AsInteger,
                            DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_EST_USO_CONSUMO.AsInteger,
                            Query.FieldByName('custo_medio').AsCurrency)
            else
            if (pGeraFinanceiro <> 'S') and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_PLANO_CONTAS.AsInteger > 0) then
              MovimentarConta('MOVIMENTO REF BRINDE USO CONSUMO: ' + DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsString,
                          DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_PLANO_CONTAS.AsInteger,
                          DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_EST_USO_CONSUMO.AsInteger,
                          Query.FieldByName('custo_medio').AsCurrency, True);
          end;
        end;
      end;
      Query.Next;
    end;
    Query.Close;
  finally
    FreeAndNil(Query);
    UClassPlanoContas.FecharConfPlanoContas;
  end;
end;

// Gerar Nota Fiscal
procedure GerarNotaFiscal();
var
  vAbertura: TParametro;
  vNatOp: TNaturezaOperacao;
begin
  try
    // Incluir cabeçalho Nota fiscal
    UClassNotaFiscalEmitida.IniciarCadastro('I', vAbertura);
    vAbertura.pInteger01 := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
    vNatOp := UClassNaturezaOperacao.RetornarDadosNatOp(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NATUREZA_OPERACAO.AsInteger);// UClassNaturezaOperacao.RetornarNatOpPadrao();
    try
      if (vNatOp.NopId <= 0) then
        raise Exception.Create('Não foi encontrado Natureza de Operaação Padrão - VERIFIQUE!');
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger     := vNatOp.NopId;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ENTRADA_SAIDA.AsString          := vNatOp.NopTipo;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ALIQ_CRED_ICMS.AsCurrency        := vNatOp.NopAliqCreditoIcms;

      if (vNatOp.NopModelo <> EmptyStr) then
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString := vNatOp.NopModelo
      else
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString := '55';

      if (vNatOp.NopSerie > 0) then
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_SERIE.AsInteger := vNatOp.NopSerie
      else
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_SERIE.AsInteger := 1;

      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NUMERO.AsInteger := UClassNotaFiscalEmitida.RetornaProximoNumeroNF(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString,
                                                                                                                 DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_SERIE.AsInteger);
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CNF.AsInteger := GerarCodigoDFe(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NUMERO.AsInteger);
    finally
      FreeAndNil(vNatOp);
    end;

    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger               := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CLIENTE.AsInteger;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_DATA_SAIDA.AsDateTime           := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DT_SAIDA.AsDateTime;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_PEDIDO_VENDA.AsInteger          := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger;

    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ENDERECO_ENTREGA.AsInteger > 0) then
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_LOCAL_ENTREGA.AsInteger       := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ENDERECO_ENTREGA.AsInteger;

    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CARGA.AsInteger > 0) then
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CARGA.AsInteger               := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CARGA.AsInteger;

    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CARGA_ORDEM.AsInteger > 0) then
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CARGA_ORDEM.AsInteger               := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CARGA_ORDEM.AsInteger;

    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_FORMA_PAGAMENTO.AsInteger > 0) then
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_FORMA_PAGTO.AsInteger         := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_FORMA_PAGAMENTO.AsInteger;

    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DESTACAR_TRANSP.AsString = 'S') then
    begin
      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TRANSPORTADOR.AsInteger > 0) then
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_TRANSPORTADOR.AsInteger     := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TRANSPORTADOR.AsInteger;

      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_PLACA.AsString <> EmptyStr) then
      begin
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_PLACA.AsString := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_PLACA.AsString;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_UF_PLACA.AsString := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_PLACA_UF.AsString;
      end
      else
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_UF_PLACA.Clear;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_RNTRC.AsString := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_RNTRC.AsString;
    end;

    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_REDESPACHO.AsInteger > 0) then
    begin
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_REDESPACHO.AsInteger := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_REDESPACHO.AsInteger;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_TIPO_FRETE_RED.AsInteger := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TIPO_FRETE_RED.AsInteger;
    end;

    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_TIPO_FRETE.AsString             := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TIPO_FRETE.AsString;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ALTERAR_DADOS_VOLUME.AsString   := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ALTERAR_VOLUME.AsString;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VOLUME.AsInteger                := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VOLUME.AsInteger;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_PESO_LIQUIDO.AsCurrency         := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_PESO_LIQUIDO.AsCurrency;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_PESO_BRUTO.AsCurrency           := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_PESO_BRUTO.AsCurrency;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_DADOS_ADICIONAIS.AsString       := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_OBS_NOTA.AsString;


    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL.State in [dsEdit, dsInsert]) then
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL.Post;

    if (DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active) then
      DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.CommitRetaining;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL.Edit;

    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NOTA_FISCAL.AsInteger := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
    // Incluir Itens
    UClassPedidoVenda.GerarItensNotaFiscal();

    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.Refresh;
    UClassNotaFiscalEmitida.CalcularValorNotaFiscal('I');

    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TOTAL_NOTA.AsCurrency := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsCurrency;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_IMPOSTO.AsCurrency := TGlobal.GetInstance.Arredondar(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_ST.AsCurrency, 2) +
                                                                     TGlobal.GetInstance.Arredondar(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_IPI.AsCurrency, 2);
    UClassPedidoVenda.CalcularValorPedidoVenda('A');

    // Jogar valor da venda no total a receber para gerar financeiro
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL_RECEBER.AsCurrency  := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsCurrency;
  //  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_RECEBER_AVISTA.AsCurrency := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBER_AVISTA.AsInteger;

    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.Refresh;
    UClassNotaFiscalEmitida.FinalizarCadastro('CON', 'I');
    // Comitar e fechar Transação
    if (DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active) then
      DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Commit;
  except
    on E : Exception do
    begin
      if (DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active) then
        DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Rollback;

      UClassPedidoVenda.ExcluirNotaFiscal(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger);
      raise Exception.Create(e.Message);
    end;
  end;
end;

procedure ExcluirNotaFiscal(pNotaFiscal: Integer);
var
  vAbertura: TParametro;
begin
  vAbertura.pInteger01 := pNotaFiscal;
  // Incluir cabeçalho Nota fiscal
  UClassNotaFiscalEmitida.IniciarCadastro('E', vAbertura);
  if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString <> 'D') and (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString <> 'G') then
    Exit;
  UClassNotaFiscalEmitida.FinalizarCadastro('CON', 'E');
  DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Edit;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NOTA_FISCAL.Clear;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Post;
  // Coloca novamente em edição
  DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Edit;
end;

//procedure GerarItensNotaFiscal();
//var
//  pAbertura: TParametro;
//  pObjCliente: TCliente;
//  pObjNCMTributacao: TNCMTributo;
//  vProduto: TProduto;
//  vTipoProd: string;
//  Query: TFDQuery;
//begin
//  // Limpar itens já lançados na nota atual
//  UClassNotaFiscalEmitida.ExcluirNotaFiscalItem(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger);
//  //   Abrir Query Nota Fiscal Item
//  pAbertura.pInteger01 := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
//  pAbertura.pInteger02 := 0;
//
//  // Abrir Query e percorrer importando os itens
//   Query := TFDQuery.Create(nil);
//  try
//    Query.Connection := DMBase.fdconBase;
//    Query.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
//    Query.Close;
//    Query.SQL.Clear;
//
//    Query.SQL.Add(' select                                                                                                                                                            ');
//    Query.SQL.Add('    (select first 1                                                                                                                                                ');
//    Query.SQL.Add('         tb_pedido_venda_item_seq.pevi_sequencia                                                                                                                   ');
//    Query.SQL.Add('     from tb_pedido_venda_item tb_pedido_venda_item_seq                                                                                                            ');
//    Query.SQL.Add('     where                                                                                                                                                         ');
//    Query.SQL.Add('           (tb_pedido_venda_item_seq.pevi_empresa = :pevi_empresa)                                                                                                 ');
//    Query.SQL.Add('        and                                                                                                                                                        ');
//    Query.SQL.Add('           (tb_pedido_venda_item_seq.pevi_pedido_venda = :pevi_pedido_venda)                                                                                       ');
//    Query.SQL.Add('        and                                                                                                                                                        ');
//    Query.SQL.Add('           (tb_pedido_venda_item_seq.pevi_produto = tb_pedido_venda_item.pevi_produto)                                                                             ');
//    Query.SQL.Add('       and                                                                                                                                                         ');
//    Query.SQL.Add('           (tb_pedido_venda_item_seq.pevi_selecionado = ''S'')                                                                                                       ');
//    Query.SQL.Add('     ORDER BY tb_pedido_venda_item_seq.pevi_sequencia) AS sequencia,                                                                                               ');
//    Query.SQL.Add('     tb_pedido_venda_item.pevi_un_venda,                                                                                                                                      ');
//    Query.SQL.Add('     tb_produto.prd_ncm,                                                                                                                                           ');
//    Query.SQL.Add('     tb_pedido_venda_item.pevi_produto,                                                                                                                            ');
//    Query.SQL.Add('     tb_pedido_venda_item.pevi_grade,                                                                                                                            ');
//    Query.SQL.Add('     tb_pedido_venda_item.pevi_descricao,                                                                                                                            ');
//    Query.SQL.Add('     sum (tb_pedido_venda_item.pevi_quantidade) as pevi_quantidade,                                                                                                ');
//    Query.SQL.Add('     sum (tb_pedido_venda_item.pevi_valor_total_nf) as pevi_valor_total_nf,                                                                                                     ');
//    Query.SQL.Add('     tb_pedido_venda_item.pevi_fator_conversao,                                                                                                                   ');
//    Query.SQL.Add('     tb_pedido_venda_item.pevi_qtde_conversao,                                                                                                                   ');
//    Query.SQL.Add('     tb_pedido_venda_item.pevi_valor_unitario_nf,                                                                                                                   ');
//    Query.SQL.Add('     tb_pedido_venda_item.pevi_acresc_rateado,                                                                                                                     ');
//    Query.SQL.Add('     tb_pedido_venda_item.pevi_desc_rateado,                                                                                                                       ');
//    Query.SQL.Add('     tb_pedido_venda_item.pevi_acresc_rateado,                                                                                                                     ');
//    Query.SQL.Add('     tb_pedido_venda_item.pevi_valor_desconto,                                                                                                                       ');
//    Query.SQL.Add('     tb_pedido_venda_item.pevi_valor_acrescimo,                                                                                                                        ');
//    Query.SQL.Add('     tb_pedido_venda_item.pevi_peso_bruto,                                                                                                                         ');
//    Query.SQL.Add('     tb_pedido_venda_item.pevi_peso_liquido,                                                                                                                       ');
//    Query.SQL.Add('     tb_pedido_venda_item.pevi_metragem,                                                                                                                           ');
//    Query.SQL.Add('     tb_pedido_venda_item.pevi_desp_acessoria,                                                                                                                           ');
//    Query.SQL.Add('     tb_produto_tributo.prdt_empresa,                                                                                                                              ');
//    Query.SQL.Add('     tb_produto_tributo.prdt_produto,                                                                                                                              ');
//    Query.SQL.Add('     tb_produto_tributo.prdt_tipo_produto,                                                                                                                         ');
//    Query.SQL.Add('     tb_produto_tributo.prdt_icms_cst,                                                                                                                             ');
//    Query.SQL.Add('     tb_produto_tributo.prdt_icms_aliq,                                                                                                                            ');
//    Query.SQL.Add('     tb_produto_tributo.prdt_icms_mod_bc,                                                                                                                      ');
//    Query.SQL.Add('     tb_produto_tributo.prdt_icms_st_mod_bc,                                                                                                                   ');
//    Query.SQL.Add('     tb_produto_tributo.prdt_icms_st_aliq,                                                                                                                     ');
//    Query.SQL.Add('     tb_produto_tributo.prdt_icms_st_red_bc,                                                                                                                   ');
//    Query.SQL.Add('     tb_produto_tributo.prdt_icms_red_bc,                                                                                                                      ');
//    Query.SQL.Add('     tb_produto_tributo.prdt_ipi_cst,                                                                                                                              ');
//    Query.SQL.Add('     tb_produto_tributo.prdt_ipi_aliq,                                                                                                                             ');
//    Query.SQL.Add('     tb_produto_tributo.prdt_pis_cst_sai,                                                                                                                          ');
//    Query.SQL.Add('     tb_produto_tributo.prdt_pis_nat,                                                                                                                              ');
//    Query.SQL.Add('     tb_produto_tributo.prdt_pis_aliq_sai,                                                                                                                         ');
//    Query.SQL.Add('     tb_produto_tributo.prdt_pis_cst_ent,                                                                                                                          ');
//    Query.SQL.Add('     tb_produto_tributo.prdt_pis_aliq_ent,                                                                                                                         ');
//    Query.SQL.Add('     tb_produto_tributo.prdt_confins_cst_sai,                                                                                                                      ');
//    Query.SQL.Add('     tb_produto_tributo.prdt_confins_nat,                                                                                                                          ');
//    Query.SQL.Add('     tb_produto_tributo.prdt_confins_aliq_sai,                                                                                                                     ');
//    Query.SQL.Add('     tb_produto_tributo.prdt_confins_cst_ent,                                                                                                                      ');
//    Query.SQL.Add('     tb_produto_tributo.prdt_confins_aliq_ent,                                                                                                                     ');
//    Query.SQL.Add('     tb_produto_tributo.prdt_icms_origem,                                                                                                                          ');
//    Query.SQL.Add('     tb_produto_tributo.prdt_icms_csosn,                                                                                                                           ');
//    Query.SQL.Add('     tb_produto_tributo.prdt_icms_mva,                                                                                                                           ');
//    Query.SQL.Add('     tb_produto_tributo.prdt_icms_aliq_cred                                                                                                                        ');
//    Query.SQL.Add(' from tb_pedido_venda_item                                                                                                                                         ');
//    Query.SQL.Add('    left outer join tb_produto on (tb_pedido_venda_item.pevi_empresa = tb_produto.prd_empresa) and (tb_pedido_venda_item.pevi_produto = tb_produto.prd_id)         ');
//    Query.SQL.Add('    left outer join tb_produto_tributo on (tb_produto.prd_empresa = tb_produto_tributo.prdt_empresa) and (tb_produto.prd_id = tb_produto_tributo.prdt_produto)     ');
//    Query.SQL.Add(' where                                                                                                                                                             ');
//    Query.SQL.Add('       (tb_pedido_venda_item.pevi_empresa = :pevi_empresa)                                                                                                         ');
//    Query.SQL.Add('    and                                                                                                                                                            ');
//    Query.SQL.Add('       (tb_pedido_venda_item.pevi_pedido_venda = :pevi_pedido_venda)                                                                                               ');
//    Query.SQL.Add('    and                                                                                                                                                            ');
//    Query.SQL.Add('       (tb_pedido_venda_item.pevi_selecionado = ''S'')                                                                                                             ');
//    Query.SQL.Add('  group by                                                                                                                                                         ');
//    Query.SQL.Add('         sequencia,                                                                                                                                                ');
//    Query.SQL.Add('         tb_pedido_venda_item.pevi_un_venda,                                                                                                                                  ');
//    Query.SQL.Add('         tb_produto.prd_ncm,                                                                                                                                       ');
//    Query.SQL.Add('         tb_pedido_venda_item.pevi_produto,                                                                                                                        ');
//    Query.SQL.Add('         tb_pedido_venda_item.pevi_grade,                                                                                                                          ');
//    Query.SQL.Add('         tb_pedido_venda_item.pevi_descricao,                                                                                                                      ');
//    Query.SQL.Add('         tb_pedido_venda_item.pevi_valor_unitario_nf,                                                                                                              ');
//    Query.SQL.Add('         tb_pedido_venda_item.pevi_fator_conversao,                                                                                                                   ');
//    Query.SQL.Add('         tb_pedido_venda_item.pevi_qtde_conversao,                                                                                                                   ');
//    Query.SQL.Add('         tb_pedido_venda_item.pevi_acresc_rateado,                                                                                                                     ');
//    Query.SQL.Add('         tb_pedido_venda_item.pevi_desc_rateado,                                                                                                                       ');
//    Query.SQL.Add('         tb_pedido_venda_item.pevi_acresc_rateado,                                                                                                                     ');
//    Query.SQL.Add('         tb_pedido_venda_item.pevi_valor_desconto,                                                                                                                       ');
//    Query.SQL.Add('         tb_pedido_venda_item.pevi_valor_acrescimo,                                                                                                                        ');
//    Query.SQL.Add('         tb_pedido_venda_item.pevi_peso_bruto,                                                                                                                         ');
//    Query.SQL.Add('         tb_pedido_venda_item.pevi_peso_liquido,                                                                                                                       ');
//    Query.SQL.Add('         tb_pedido_venda_item.pevi_metragem,                                                                                                                           ');
//    Query.SQL.Add('         tb_pedido_venda_item.pevi_desp_acessoria,                                                                                                                           ');
//    Query.SQL.Add('         tb_pedido_venda_item.pevi_selecionado,                                                                                                                    ');
//    Query.SQL.Add('         tb_produto_tributo.prdt_empresa,                                                                                                                          ');
//    Query.SQL.Add('         tb_produto_tributo.prdt_produto,                                                                                                                          ');
//    Query.SQL.Add('         tb_produto_tributo.prdt_tipo_produto,                                                                                                                     ');
//    Query.SQL.Add('         tb_produto_tributo.prdt_icms_cst,                                                                                                                         ');
//    Query.SQL.Add('         tb_produto_tributo.prdt_icms_aliq,                                                                                                                        ');
//    Query.SQL.Add('         tb_produto_tributo.prdt_icms_mod_bc,                                                                                                                      ');
//    Query.SQL.Add('         tb_produto_tributo.prdt_icms_st_mod_bc,                                                                                                                   ');
//    Query.SQL.Add('         tb_produto_tributo.prdt_icms_st_aliq,                                                                                                                     ');
//    Query.SQL.Add('         tb_produto_tributo.prdt_icms_st_red_bc,                                                                                                                   ');
//    Query.SQL.Add('         tb_produto_tributo.prdt_icms_red_bc,                                                                                                                      ');
//    Query.SQL.Add('         tb_produto_tributo.prdt_ipi_cst,                                                                                                                          ');
//    Query.SQL.Add('         tb_produto_tributo.prdt_ipi_aliq,                                                                                                                         ');
//    Query.SQL.Add('         tb_produto_tributo.prdt_pis_cst_sai,                                                                                                                      ');
//    Query.SQL.Add('         tb_produto_tributo.prdt_pis_nat,                                                                                                                          ');
//    Query.SQL.Add('         tb_produto_tributo.prdt_pis_aliq_sai,                                                                                                                     ');
//    Query.SQL.Add('         tb_produto_tributo.prdt_pis_cst_ent,                                                                                                                      ');
//    Query.SQL.Add('         tb_produto_tributo.prdt_pis_aliq_ent,                                                                                                                     ');
//    Query.SQL.Add('         tb_produto_tributo.prdt_confins_cst_sai,                                                                                                                  ');
//    Query.SQL.Add('         tb_produto_tributo.prdt_confins_nat,                                                                                                                      ');
//    Query.SQL.Add('         tb_produto_tributo.prdt_confins_aliq_sai,                                                                                                                 ');
//    Query.SQL.Add('         tb_produto_tributo.prdt_confins_cst_ent,                                                                                                                  ');
//    Query.SQL.Add('         tb_produto_tributo.prdt_confins_aliq_ent,                                                                                                                 ');
//    Query.SQL.Add('         tb_produto_tributo.prdt_icms_origem,                                                                                                                      ');
//    Query.SQL.Add('         tb_produto_tributo.prdt_icms_csosn,                                                                                                                       ');
//    Query.SQL.Add('         tb_produto_tributo.prdt_icms_mva,                                                                                                                           ');
//    Query.SQL.Add('         tb_produto_tributo.prdt_icms_aliq_cred                                                                                                                    ');
//    Query.SQL.Add('  order by sequencia                                                                                                                                               ');
//
//    Query.ParamByName('pevi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
//    Query.ParamByName('pevi_pedido_venda').AsInteger := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger;
//    Query.Open();
//    Query.First;
//    try
//      while not(Query.Eof) do
//      begin
//        // Testando NCM
//        if (Query.FieldByName('prdt_icms_csosn').AsString = EmptyStr) and (tglobal.GetInstance.EmpCrt = 1) then
//          raise Exception.Create('Produto: ' + Query.FieldByName('pevi_produto').AsString + ' - ' + Query.FieldByName('pevi_descricao').AsString + sLineBreak +
//                                 'não possui CSOSN cadastrada.');
//
//
//        // Inserir Nota Fiscal Item
//        UClassNotaFiscalEmitida.IniciarCadastroItem('I', pAbertura);
//        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO.AsInteger         := Query.FieldByName('pevi_produto').AsInteger;
//        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_DESCRICAO.AsString        := Query.FieldByName('pevi_descricao').AsString;
//        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_QUANTIDADE.AsFloat        := Query.FieldByName('pevi_quantidade').AsFloat;
//        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_UNITARIO.AsFloat    := (Query.FieldByName('pevi_valor_total_nf').AsFloat - Query.FieldByName('pevi_desp_acessoria').AsFloat) / Query.FieldByName('pevi_quantidade').AsFloat;
//        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESPESAS.AsFloat    := TGlobal.GetInstance.Arredondar(Query.FieldByName('pevi_desp_acessoria').AsFloat, 2);
//        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FATOR_CONVERSAO.AsString  := Query.FieldByName('pevi_fator_conversao').AsString;
//        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_CONVERSAO.AsFloat    := Query.FieldByName('pevi_qtde_conversao').AsFloat;
//        // Apenas desconto rateado
//        if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ACRESC_DESC_NF.AsString = 'R') then
//        begin
//          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESCONTO.AsFloat    := Query.FieldByName('pevi_desc_rateado').AsFloat;
//          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESPESAS.AsFloat    := Query.FieldByName('pevi_desp_acessoria').AsFloat;
//          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_UNITARIO.AsFloat    := ((Query.FieldByName('pevi_valor_total_nf').AsFloat
//                                                                                       + Query.FieldByName('pevi_desc_rateado').AsFloat)
//                                                                                       / Query.FieldByName('pevi_quantidade').AsFloat);
//        end
//        else  // Desconto total
//        if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ACRESC_DESC_NF.AsString = 'T') then
//        begin
//          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESCONTO.AsFloat    := Query.FieldByName('pevi_desc_rateado').AsFloat + Query.FieldByName('pevi_valor_desconto').AsFloat;
//          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESPESAS.AsFloat    := Query.FieldByName('pevi_desp_acessoria').AsFloat;
//          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_UNITARIO.AsFloat    := (((Query.FieldByName('pevi_valor_total_nf').AsFloat - Query.FieldByName('pevi_desp_acessoria').AsFloat)
//                                                                                       + Query.FieldByName('pevi_desc_rateado').AsFloat + Query.FieldByName('pevi_valor_desconto').AsFloat)
//                                                                                       / Query.FieldByName('pevi_quantidade').AsFloat);
//        end;
//        if (Query.FieldByName('pevi_un_venda').AsString <> EmptyStr) then
//          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_UNIDADE.AsString        := Query.FieldByName('pevi_un_venda').AsString;
//
//        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PESO_BRUTO.AsFloat        := Query.FieldByName('pevi_peso_bruto').AsFloat;
//        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PESO_LIQUIDO.AsFloat      := Query.FieldByName('pevi_peso_liquido').AsFloat;
//        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_METRAGEM_CUBICA.AsFloat   := Query.FieldByName('pevi_metragem').AsFloat;
//
//        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_TIPO_PRODUTO.AsString     := Query.FieldByName('prdt_tipo_produto').AsString;
//
//        if (Query.FieldByName('prd_ncm').AsString <> EmptyStr) then
//          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_NCM.AsString            := Query.FieldByName('prd_ncm').AsString;
//
//        vProduto := UClassProduto.RetornarDadosProduto(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO.AsInteger);
//        try
//          // Tributação Produto
//          UClassNotaFiscalEmitida.CarregarTributacao('I', vProduto);
//        finally
//          FreeAndNil(vProduto);
//        end;
//
//        UClassNotaFiscalEmitida.CalcularValorNotaFiscalItem('I');
//
//
//        UClassNotaFiscalEmitida.FinalizarCadastroItem('CON', 'I');
//
//        Query.Next;
//      end;
//    except
//      on E : Exception do
//      begin
//        raise Exception.Create(e.Message);
//      end;
//    end;
//  finally
//    Query.Close;
//    FreeAndNil(Query);
//  end;
//end;

procedure IncluirItemGradeNotaFiscal(pAbertura: TParametro);
var
  vAberturaGrade: TParametro;
  vPartGrade, vSubTotalGrade, vUnitario: Currency;
begin
  vAberturaGrade.pInteger01 := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger;
  vAberturaGrade.pInteger02 := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_SEQUENCIA.AsInteger;

  UClassPedidoVenda.AbrirQueryListaGradesItem(vAberturaGrade);
  try
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADE.First;
    while not(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADE.Eof) do
    begin        
      
      // Inserir Nota Fiscal Item       
      UClassNotaFiscalEmitida.IniciarCadastroItem('I', pAbertura);

      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO.AsInteger         := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_PRODUTO.AsInteger;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_UTILIZAR_GRADE.AsString   := 'S';
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_GRADE.AsInteger           := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADEPEVG_GRADE.AsInteger;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CODIGO.AsString           := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_PRODUTO.AsString + '.' +  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADEPEVG_GRADE.AsString;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_DESCRICAO.AsString        := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_DESCRICAO.AsString + ' - ' + DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADEGRA_DESCRICAO.AsString;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_QUANTIDADE.AsFloat        := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADEPEVG_QUANTIDADE.AsFloat;

      // Calcular Porcentagem que essa grade representa no total do item
      vSubTotalGrade := (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADEPEVG_SUB_TOTAL.AsFloat * DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_AJUSTE.AsFloat / 100);
      vPartGrade := ((DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADEPEVG_SUB_TOTAL.AsFloat * 100) / DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPEVI_SUB_TOTAL.AsFloat);

      // Calcula unitário da Grade de acordo com Ajuste e porcentagem de participação no item
      vUnitario := (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADEPEVG_PRECO_VENDA.AsFloat * DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_AJUSTE.AsFloat / 100);
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_UNITARIO.AsFloat    := vUnitario;

      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ACRESC_DESC_NF.AsString = 'R') then
      begin
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_UNITARIO.AsFloat := (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_UNITARIO.AsFloat
                                                                                 - ((DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPEVI_VALOR_DESCONTO.AsFloat * vPartGrade / 100) / DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_QUANTIDADE.AsFloat));
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESCONTO.AsFloat := (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPEVI_DESC_RATEADO.AsFloat * vPartGrade / 100);
      end
      else
      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ACRESC_DESC_NF.AsString = 'T') then
      begin
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESCONTO.AsFloat    := (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_VALOR_DESCONTO.AsFloat * vPartGrade / 100);
      end
      else
      begin
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESCONTO.AsFloat := 0;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_UNITARIO.AsFloat := (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_UNITARIO.AsFloat
                                                                                  - ((DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPEVI_VALOR_DESCONTO.AsFloat * vPartGrade / 100)
                                                                                  + (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPEVI_DESC_RATEADO.AsFloat * vPartGrade / 100))
                                                                                   / DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_QUANTIDADE.AsFloat);
      end;

      if (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_VALOR_DESPESAS.AsFloat > 0) then
      begin
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESPESAS.AsFloat    := (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_VALOR_DESPESAS.AsFloat * vPartGrade / 100);
      end;                    

      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FATOR_CONVERSAO.AsString  := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPEVI_FATOR_CONVERSAO.AsString;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_CONVERSAO.AsFloat    := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPEVI_QTDE_CONVERSAO.AsFloat;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_UNIDADE.AsString          := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPEVI_UN_VENDA.AsString;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PESO_BRUTO.AsFloat        := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPEVI_PESO_BRUTO.AsFloat;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PESO_LIQUIDO.AsFloat      := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPEVI_PESO_LIQUIDO.AsFloat;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_METRAGEM_CUBICA.AsFloat   := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPEVI_METRAGEM.AsFloat;

      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_TIPO_PRODUTO.AsString     := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPEVI_TIPO_PRODUTO.AsString;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_NCM.AsString              := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_NCM.AsString;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CEST.AsString             := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_CEST.AsString;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CFOP.AsString             := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_CFOP.AsString;

      // ICMS
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ORIGEM.AsString      := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ORIGEM.AsString;
      if (TGLobal.GetInstance.EmpCrt = 1) then
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CSOSN.AsString      := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_CSOSN.AsString
      else
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CST.AsString        := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_CST.AsString;
    //  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_BC.AsCurrency         := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_BC.AsCurrency;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ.AsCurrency       := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ALIQ.AsCurrency;
    //  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_RED_BC.AsCurrency     := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_RED_BC.AsCurrency;
    //  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CRED_ALIQ.AsCurrency  := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_CRED_ALIQ.AsCurrency;
    //  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CRED_VALOR.AsCurrency := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_CRED_VALOR.AsCurrency;

      if (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_CRED_ALIQ.AsCurrency > 0) then
      begin
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CRED_ALIQ.AsCurrency  := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_CRED_ALIQ.AsCurrency;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CRED_VALOR.AsCurrency := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_CRED_VALOR.AsCurrency;
      end
      else
      begin
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CRED_ALIQ.AsCurrency  := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ALIQ_CRED_ICMS.AsCurrency;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CRED_VALOR.AsCurrency := TGlobal.GetInstance.Arredondar((DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_VALOR_TOTAL.AsFloat *
                                                                                       DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ALIQ_CRED_ICMS.AsCurrency) / 100, 2);
      end;


      // ICMS ST
    //  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_BC.AsCurrency     := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ST_BC.AsCurrency;
    //  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_VALOR.AsCurrency  := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ST_VALOR.AsCurrency;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_ALIQ.AsCurrency   := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ST_ALIQ.AsCurrency;
    //  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_RED_BC.AsCurrency := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ST_RED_BC.AsCurrency;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_MVA.AsCurrency       := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_MVA.AsCurrency;

      // Partilha ICMS InterEstadual
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ_UF_DEST.AsCurrency    := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ALIQ_UF_DEST.AsCurrency;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ_INTER.AsCurrency      := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ALIQ_INTER.AsCurrency;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_PARTILHA.AsCurrency        := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_PARTILHA.AsCurrency;
    //  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_BC_UF_DEST.AsCurrency      := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_BC_UF_DEST.AsCurrency;
    //  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_DIFAL.AsCurrency     := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_VALOR_DIFAL.AsCurrency;
    //  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_UF_DEST.AsCurrency   := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_VALOR_UF_DEST.AsCurrency;
    //  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_UF_ORIGEM.AsCurrency := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_VALOR_UF_ORIGEM.AsCurrency;
      // FCP
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ALIQ.AsCurrency  := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_FCP_ALIQ.AsCurrency;
    //  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_VALOR.AsCurrency := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_FCP_VALOR.AsCurrency;

      // IPI
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_CST.AsString     := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_IPI_CST.AsString;
    //  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_BC.AsCurrency    := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_IPI_BC.AsCurrency;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_ALIQ.AsCurrency  := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_IPI_ALIQ.AsCurrency;
    //  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_VALOR.AsCurrency := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_IPI_VALOR.AsCurrency;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_ENQ.AsString     := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_IPI_ENQ.AsString;

       // IPI
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_CST.AsString     := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_PIS_CST.AsString;
    //  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_BC.AsCurrency    := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_PIS_BC.AsCurrency;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_ALIQ.AsCurrency  := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_PIS_ALIQ.AsCurrency;
    //  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_VALOR.AsCurrency := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_PIS_VALOR.AsCurrency;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_NAT_REC.AsString := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_PIS_NAT_REC.AsString;

       // COFINS
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_CST.AsString     := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_CONFINS_CST.AsString;
    //  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_BC.AsCurrency    := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_CONFINS_BC.AsCurrency;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_ALIQ.AsCurrency  := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_CONFINS_ALIQ.AsCurrency;
    //  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_VALOR.AsCurrency := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_CONFINS_VALOR.AsCurrency;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_NAT_REC.AsString := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_CONFINS_NAT_REC.AsString;

      // FCI
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CODIGO_FCI.AsString := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_CODIGO_FCI.AsString;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CONTEUDO_IMPORTACAO.AsCurrency := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_CONTEUDO_IMPORTACAO.AsCurrency;


      UClassNotaFiscalEmitida.FinalizarCadastroItem('CON', 'I');

      DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADE.Next;
    end;
  
  finally
    UclassPedidoVenda.FecharQueryListaGradesItem();
  end;
end;

procedure IncluirItemNotaFiscal(pAbertura: TParametro);
begin
// Inserir Nota Fiscal Item

  UClassNotaFiscalEmitida.IniciarCadastroItem('I', pAbertura);

  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO.AsInteger         := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_PRODUTO.AsInteger;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CODIGO.AsString           := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_PRODUTO.AsString;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_DESCRICAO.AsString        := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_DESCRICAO.AsString;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_UTILIZAR_GRADE.AsString   := 'N';
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_QUANTIDADE.AsFloat        := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_QUANTIDADE.AsFloat;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_UNITARIO.AsFloat    := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_VALOR_UNITARIO.AsFloat;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_SUB_TOTAL.AsFloat   := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_VALOR_SUB_TOTAL.AsFloat;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_TOTAL.AsFloat       := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_VALOR_TOTAL.AsFloat;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESPESAS.AsFloat    := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_VALOR_DESPESAS.AsFloat;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESCONTO.AsFloat    := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_VALOR_DESCONTO.AsFloat;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FATOR_CONVERSAO.AsString  := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPEVI_FATOR_CONVERSAO.AsString;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_CONVERSAO.AsFloat    := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPEVI_QTDE_CONVERSAO.AsFloat;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_UNIDADE.AsString          := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPEVI_UN_VENDA.AsString;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PESO_BRUTO.AsFloat        := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPEVI_PESO_BRUTO.AsFloat;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PESO_LIQUIDO.AsFloat      := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPEVI_PESO_LIQUIDO.AsFloat;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_METRAGEM_CUBICA.AsFloat   := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPEVI_METRAGEM.AsFloat;

  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_TIPO_PRODUTO.AsString     := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPEVI_TIPO_PRODUTO.AsString;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_NCM.AsString              := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_NCM.AsString;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CEST.AsString             := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_CEST.AsString;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CFOP.AsString             := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_CFOP.AsString;

  // ICMS
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ORIGEM.AsString      := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ORIGEM.AsString;
  if (TGLobal.GetInstance.EmpCrt = 1) then
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CSOSN.AsString      := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_CSOSN.AsString
  else
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CST.AsString        := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_CST.AsString;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_BC.AsCurrency         := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_BC.AsCurrency;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ.AsCurrency       := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ALIQ.AsCurrency;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_RED_BC.AsCurrency     := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_RED_BC.AsCurrency;

  if (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_CRED_ALIQ.AsCurrency > 0) then
  begin
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CRED_ALIQ.AsCurrency  := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_CRED_ALIQ.AsCurrency;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CRED_VALOR.AsCurrency := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_CRED_VALOR.AsCurrency;
  end
  else
  begin
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CRED_ALIQ.AsCurrency  := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ALIQ_CRED_ICMS.AsCurrency;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CRED_VALOR.AsCurrency := TGlobal.GetInstance.Arredondar((DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_VALOR_TOTAL.AsFloat *
                                                                                   DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ALIQ_CRED_ICMS.AsCurrency) / 100, 2);
  end;

  // ICMS ST
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_BC.AsCurrency     := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ST_BC.AsCurrency;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_VALOR.AsCurrency  := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ST_VALOR.AsCurrency;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_ALIQ.AsCurrency   := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ST_ALIQ.AsCurrency;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_RED_BC.AsCurrency := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ST_RED_BC.AsCurrency;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_MVA.AsCurrency       := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_MVA.AsCurrency;

  // FCP
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ICMS_BC.AsCurrency    := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPNNF_FCP_ICMS_BC.AsCurrency;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ICMS_ALIQ.AsCurrency  := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_FCP_ICMS_ALIQ.AsCurrency;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ICMS_VALOR.AsCurrency := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_FCP_ICMS_VALOR.AsCurrency;

  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_BC.AsCurrency    := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_FCP_ST_BC.AsCurrency;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_ALIQ.AsCurrency  := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_FCP_ST_ALIQ.AsCurrency;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_VALOR.AsCurrency := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_FCP_ST_VALOR.AsCurrency;

  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_BC.AsCurrency    := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_FCP_ST_RET_BC.AsCurrency;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_ALIQ.AsCurrency  := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_FCP_ST_RET_ALIQ.AsCurrency;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_VALOR.AsCurrency := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_FCP_ST_RET_VALOR.AsCurrency;

  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PERC_ST.AsCurrency := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_PERC_ST.AsCurrency;

  // Partilha ICMS InterEstadual
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ_UF_DEST.AsCurrency    := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ALIQ_UF_DEST.AsCurrency;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ_INTER.AsCurrency      := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ALIQ_INTER.AsCurrency;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_PARTILHA.AsCurrency        := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_PARTILHA.AsCurrency;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_BC_UF_DEST.AsCurrency      := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_BC_UF_DEST.AsCurrency;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_DIFAL.AsCurrency     := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_VALOR_DIFAL.AsCurrency;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_UF_DEST.AsCurrency   := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_VALOR_UF_DEST.AsCurrency;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_UF_ORIGEM.AsCurrency := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_VALOR_UF_ORIGEM.AsCurrency;
  // FCP
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_BC.AsCurrency  := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_FCP_BC.AsCurrency;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ALIQ.AsCurrency  := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_FCP_ALIQ.AsCurrency;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_VALOR.AsCurrency := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_FCP_VALOR.AsCurrency;

  // IPI
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_CST.AsString     := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_IPI_CST.AsString;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_BC.AsCurrency    := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_IPI_BC.AsCurrency;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_ALIQ.AsCurrency  := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_IPI_ALIQ.AsCurrency;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_VALOR.AsCurrency := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_IPI_VALOR.AsCurrency;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_ENQ.AsString     := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_IPI_ENQ.AsString;

   // IPI
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_CST.AsString     := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_PIS_CST.AsString;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_BC.AsCurrency    := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_PIS_BC.AsCurrency;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_ALIQ.AsCurrency  := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_PIS_ALIQ.AsCurrency;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_VALOR.AsCurrency := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_PIS_VALOR.AsCurrency;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_NAT_REC.AsString := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_PIS_NAT_REC.AsString;

   // COFINS
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_CST.AsString     := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_CONFINS_CST.AsString;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_BC.AsCurrency    := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_CONFINS_BC.AsCurrency;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_ALIQ.AsCurrency  := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_CONFINS_ALIQ.AsCurrency;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_VALOR.AsCurrency := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_CONFINS_VALOR.AsCurrency;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_NAT_REC.AsString := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_CONFINS_NAT_REC.AsString;

  // FCI
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CODIGO_FCI.AsString := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_CODIGO_FCI.AsString;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CONTEUDO_IMPORTACAO.AsCurrency := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_CONTEUDO_IMPORTACAO.AsCurrency;


  UClassNotaFiscalEmitida.FinalizarCadastroItem('CON', 'I');
end;

procedure GerarItensNotaFiscal();
var
  pAbertura: TParametro;
begin
  // Limpar itens já lançados na nota atual
  UClassNotaFiscalEmitida.ExcluirNotaFiscalItem(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger);
  //   Abrir Query Nota Fiscal Item
  pAbertura.pInteger01 := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
  pAbertura.pInteger02 := 0;

  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NF.Close;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NF.ParamByName('pvnf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NF.ParamByName('pvnf_pedido_venda').AsInteger := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NF.Open;
  try
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NF.First;
    try
      while not(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NF.Eof) do
      begin
        if (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPVNF_QUANTIDADE.AsFloat > 0)      then
        begin
          if DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NFPEVI_UTILIZAR_GRADE.AsString = 'S' then
            UclassPedidoVenda.IncluirItemGradeNotaFiscal(pAbertura)
          else
            UclassPedidoVenda.IncluirItemNotaFiscal(pAbertura);
        end;

        DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NF.Next;
      end;
    except
      on E : Exception do
      begin
        raise Exception.Create(e.Message);
      end;
    end;
  finally
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_NF.Close;
  end;
end;

// Financeiro
procedure AbrirQueryListaRecebimentos(pPDV: integer);
begin
  DMPedidoVenda.fdqryLISTA_RECEBIMENTO.Close;
  DMPedidoVenda.fdqryLISTA_RECEBIMENTO.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryLISTA_RECEBIMENTO.ParamByName('id_origem').AsInteger := pPDV;
  DMPedidoVenda.fdqryLISTA_RECEBIMENTO.Open();

  DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2.Close;
  DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2.ParamByName('id_origem').AsInteger := pPDV;
  DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2.Open();
end;

procedure AtualizarQueryListaRecebimentos(pPDV: integer);
begin
  DMPedidoVenda.fdqryLISTA_RECEBIMENTO.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryLISTA_RECEBIMENTO.ParamByName('id_origem').AsInteger := pPDV;
  DMPedidoVenda.fdqryLISTA_RECEBIMENTO.Refresh();

  DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2.ParamByName('id_origem').AsInteger := pPDV;
  DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2.Refresh();
end;

procedure FecharQueryListaRecebimentos();
begin
  DMPedidoVenda.fdqryLISTA_RECEBIMENTO.Close;
  DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2.Close;
end;


// Para Gerar Financeiro passar como Parametro
// pFormaPagto         = Id Forma Pagamento
// pIdOrigem           = Id da Movimentação que está Gerando Financeiro
// pCliente            = Cliente pra quem vai gerar Recebimentos
// pOrigem             = Movimentação que está gerando financeiro (Nota Fiscal, Pedido, Cupom)
// pDocumento          = Base para Documento do Recebimento (Numero da Nota, Numero Cupom)
// pObservação         = Observação do Recebimento
// pVendedor           = Código vendedor
// pValorTotal         = Valor Total do Financeiro que será gerado
// pValorEntrada       = Valor da Entrada (Valor à Vista)
// pPercentualComissao = Percentual de comissao para se calcular o valor correto da comissão por cada recebimento
// pTransacao          = Transação da Movimentação que está Gerando Financeiro

procedure GerarRecebimentos(pFormaPagto, pIdOrigem, pCliente, pVendedor: integer; pOrigem, pDocumento, pObservacao, pSistema: string; pObjEspecieMoeda: array of TEspecieMoeda; pValorTotal, pValorImposto, pValorEntrada, pPercComissao: Currency; pTransacao: TFDTransaction; pContaDebito: Integer = 0; pContaCredito: Integer = 0; pSupervisor: Integer = 0; pPercComissaoSup: Currency = 0);
var
  QueryParcelas, Query: TFDQuery;
  objRecebimentoItem: TRecebimentoItem;
  objRecebimento: TRecebimento;
  vFormaPagto: TFormaPagto;
  vNrParcelas, vIndiceParcelas, vQtdeIndice: Integer;
  vValorParcela, vValorTotalParcelado, vValorDescCartao, vValorComissao, vValorComissaoSup: Currency;
  vDescFormaPagto: string;

  procedure IncluirValoresEntrada();
  var
    vIndiceEspecieMoeda: Integer;
  begin
    Query := TFDQuery.Create(nil);
    try
      // Buscar ID do Recebimento que será baixado
      Query.Connection := DMBase.fdconBase;
      Query.Transaction := pTransacao;
      Query.SQL.Add(' select first 1 tb_recebimento.rec_id from tb_recebimento ');
      Query.SQL.Add(' where                                                    ');
      Query.SQL.Add('       (tb_recebimento.rec_empresa = :rec_empresa)        ');
      Query.SQL.Add('    and                                                   ');
      Query.SQL.Add('       (tb_recebimento.rec_origem = :rec_origem)          ');
      Query.SQL.Add('    and                                                   ');
      Query.SQL.Add('       (tb_recebimento.rec_id_origem = :rec_id_origem)    ');
      Query.SQL.Add('    and                                                   ');
      Query.SQL.Add('       (tb_recebimento.rec_sistema = :rec_sistema)        ');
      Query.SQL.Add('    and                                                   ');
      Query.SQL.Add('       (tb_recebimento.rec_status <> ''CN'')              '); //Alterado por diego 24/08/2016
      Query.SQL.Add(' order by tb_recebimento.rec_id                           ');
      Query.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
      Query.ParamByName('rec_origem').AsString := pOrigem;
      Query.ParamByName('rec_id_origem').AsInteger := pIdOrigem;
      Query.ParamByName('rec_sistema').AsString := pSistema;
      Query.Open();

      // Percorree Array de Especie de Moeda incluindo valores de entrada separados DINHEIRO, CARTAO, CHEQUE
      for vIndiceEspecieMoeda := Low(pObjEspecieMoeda) to High(pObjEspecieMoeda) do
      begin
        // Incluir Baixar Recebimento com Entrada
        objRecebimentoItem := TRecebimentoItem.Create;
        try
          if (Query.RecordCount > 0) then
          begin
            objRecebimentoItem.RitRecebimento     := Query.FieldByName('rec_id').AsInteger;
            objRecebimentoItem.RitAcao            := 'RC';
            objRecebimentoItem.RitDtAcao          := getDate;
            objRecebimentoItem.RitValor           := pObjEspecieMoeda[vIndiceEspecieMoeda].EspValor;
            objRecebimentoItem.RitHistorico       := 'BAIXA REFERENTE A RECEBIMENTO À VISTA';
            objRecebimentoItem.RitDtLancamento    := getNow;
            objRecebimentoItem.RitOrigemMovimento := pOrigem;
            objRecebimentoItem.RitOrigemNumero    := pIdOrigem;
            objRecebimentoItem.RitUsuario         := TGlobal.GetInstance.UsuId;
            objRecebimentoItem.RitEspecieMoeda    := pObjEspecieMoeda[vIndiceEspecieMoeda].EspMoeda;
            UClassRecebimento.LancarBaixaRecebimento(objRecebimentoItem, pTransacao);
          end
          else
            raise Exception.Create('Erro ao lançar Entrada do Recebimento.');
        finally
          FreeAndNil(objRecebimentoItem);
        end;
      end;
    finally
      FreeAndNil(Query);
    end;
  end;
begin
  vValorComissao := 0;
  vValorComissaoSup := 0;
  // 1º - LANÇAR ENTRADA
  if (pValorEntrada > 0) then
  begin
    if (pValorEntrada <= 0) then
      raise Exception.Create('Erro Forma de Pagamento com Entrada e Valor da Entrada não informado. VERIFIQUE!');

    vValorComissao := CalculaValorComissaoRecebimento(pPercComissao, pValorEntrada);
    vValorComissaoSup := CalculaValorComissaoRecebimento(pPercComissaoSup, pValorEntrada);

    objRecebimento := TRecebimento.Create;
    try
      objRecebimento.RecTipo          := 'DP';
      objRecebimento.RecStatus        := 'AB';
      objRecebimento.RecCliente       := pCliente;
      objRecebimento.RecVendedor      := pVendedor;
      objRecebimento.RecSupervisor    := pSupervisor;
      objRecebimento.RecDtEmissao     := getDate;
      objRecebimento.RecDtVencimento  := getDate; // Verificar Vencimento
      objRecebimento.RecDtLancamento  := getNow();
      objRecebimento.RecDocumento     := pDocumento+'-E';
      objRecebimento.RecValor         := pValorEntrada;
      objRecebimento.RecPercComissao  := pPercComissao;
      objRecebimento.RecValorComissao := vValorComissao;
      objRecebimento.RecPercComissaoSup  := pPercComissaoSup;
      objRecebimento.RecValorComissaoSup := vValorComissaoSup;
      objRecebimento.RecAberto        := 'S';
      objRecebimento.RecUsuario       := TGlobal.GetInstance.UsuId;
      objRecebimento.RecOrigem        := pOrigem;
      objRecebimento.RecIdOrigem      := pIdOrigem;
      objRecebimento.RecObservacao    := pObservacao;
      objRecebimento.RecSistema       := pSistema;
      objRecebimento.RecCaixa         := TGlobal.GetInstance.EmpcRecCaixa;
      objRecebimento.RecPagoCartao    := 'N';
      if (pContaDebito > 0) then
        objRecebimento.RecContaDebito   := pContaDebito;
      if (pContaCredito > 0) then
      begin
        objRecebimento.RecContaCredito  := pContaCredito;
        objRecebimento.RecPlanoContas    := pContaCredito;
      end;

      UClassRecebimento.IncluirRecebimento(objRecebimento, pTransacao);
    finally
      FreeAndNil(objRecebimento);
    end;
    IncluirValoresEntrada();
    // Diminui Valor de Entrada do Valor Total
    pValorTotal := pValorTotal - pValorEntrada;
  end;

  // 3º - BUSCAR PARCELAS DA FORMA DE PAGAMENTO
  try
    QueryParcelas := TFDQuery.Create(nil);
    try
      QueryParcelas.Connection := DMBase.fdconBase;
      QueryParcelas.Transaction := pTransacao;
      QueryParcelas.Close;
      QueryParcelas.SQL.Clear;
      QueryParcelas.SQL.Add('select                                                                 ');
      QueryParcelas.SQL.Add('    tb_pedido_venda_parcelas.pevp_pedido_venda,                         ');
      QueryParcelas.SQL.Add('    tb_pedido_venda_parcelas.pevp_sequencia,                           ');
      QueryParcelas.SQL.Add('    tb_pedido_venda_parcelas.pevp_dias,                                ');
      QueryParcelas.SQL.Add('    tb_pedido_venda_parcelas.pevp_especie_moeda                        ');
      QueryParcelas.SQL.Add('from tb_pedido_venda_parcelas                                          ');
      QueryParcelas.SQL.Add('where                                                                  ');
      QueryParcelas.SQL.Add('   (                                                                   ');
      QueryParcelas.SQL.Add('      (tb_pedido_venda_parcelas.pevp_empresa = :pevp_empresa)          ');
      QueryParcelas.SQL.Add('      and                                                              ');
      QueryParcelas.SQL.Add('      (tb_pedido_venda_parcelas.pevp_pedido_venda = :pevp_pedido_venda)');
      QueryParcelas.SQL.Add('   )                                                                   ');
      QueryParcelas.SQL.Add('order by tb_pedido_venda_parcelas.pevp_sequencia                        ');
      QueryParcelas.ParamByName('pevp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
      QueryParcelas.ParamByName('pevp_pedido_venda').AsInteger := pIdOrigem;
      QueryParcelas.Open();
      QueryParcelas.FetchAll;
      if (QueryParcelas.RecordCount <= 0) then
        raise Exception.Create('Forma de Pagamento sem Parcelas.');
      QueryParcelas.First;
      // Se Forma de Pagamento com Entrada Numero de Parcelas recebe menos 1 pois a entrada já foi lançada
      if (pValorEntrada > 0) then
      begin
        vNrParcelas := QueryParcelas.RecordCount - 1;
        QueryParcelas.Next;
      end
      else
        vNrParcelas := QueryParcelas.RecordCount;

      // Se Numero de Parcelas = 0 e Valor a ser Parcelado > 0 disparo erro
      if (vNrParcelas = 0 ) and (pValorTotal > 0) then
        raise Exception.Create('Forma de Pagamento não pode parcelar o Valor à Prazo. VERIFIQUE!');

      //4º -  SE EXISTIREM PARCELAS LANÇAR RECEBIMENTOS PARCELADOS
      if ((vNrParcelas > 0) and (pValorTotal > 0)) then
      begin
        vValorTotalParcelado := 0;
        vValorDescCartao := 0;
        vIndiceParcelas := 0;
        vValorComissao := 0;
        vValorComissaoSup := 0;

        // Calcular valor da parcela
        vValorParcela := TGlobal.GetInstance.Arredondar(((pValorTotal - pValorImposto) / vNrParcelas),2);

        // Calcular valor da comissão da parcela
        vValorComissao := CalculaValorComissaoRecebimento(pPercComissao, vValorParcela);
        vValorComissaoSup := CalculaValorComissaoRecebimento(pPercComissaoSup, vValorParcela);

        vFormaPagto := UClassFormaPagto.RetornarDadosFormaPagto(pFormaPagto);
        try
          vDescFormaPagto := vFormaPagto.FpgDescricao;
          if (QueryParcelas.FieldByName('pevp_especie_moeda').AsString = 'CC') then
            vValorDescCartao := (vValorParcela * vFormaPagto.FpgTaxaCartao) / 100;
        finally
          FreeAndNil(vFormaPagto);
        end;

        while not(QueryParcelas.Eof) do
        begin
          Inc(vIndiceParcelas);
          // Se for a ultima parcela Valor da Parcela será Valor total - Total Parcelado
          if (vIndiceParcelas = vNrParcelas) then
          begin
            vValorParcela := pValorTotal - vValorTotalParcelado;
            vValorComissao := CalculaValorComissaoRecebimento(pPercComissao, vValorParcela);
            vValorComissaoSup := CalculaValorComissaoRecebimento(pPercComissaoSup, vValorParcela);
          end;    
                        

          objRecebimento := TRecebimento.Create;
          try
            objRecebimento.RecTipo            := 'DP';
            objRecebimento.RecStatus          := TGlobal.GetInstance.iif(QueryParcelas.FieldByName('pevp_especie_moeda').AsString = 'CC', 'PC', 'AB');;
            objRecebimento.RecCliente         := pCliente;
            objRecebimento.RecVendedor        := pVendedor;
            objRecebimento.RecSupervisor      := pSupervisor;
            objRecebimento.RecDtEmissao       := getDate;
            objRecebimento.RecDtVencimento    := (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DT_SAIDA.AsDateTime +
                                                 (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DIAS_DESCARGA.AsInteger +
                                                  QueryParcelas.FieldByName('pevp_dias').AsInteger));

            objRecebimento.RecDtLancamento    := getNow();
            objRecebimento.RecDocumento       := pDocumento+'-'+IntToStr(vIndiceParcelas);
            // se for primeira parcela recebe Valor da parcela + valor Imposto
            if (vIndiceParcelas = 1) and (vNrParcelas > 1) then
              objRecebimento.RecValor           := vValorParcela + pValorImposto
            else            
              objRecebimento.RecValor           := vValorParcela;
            objRecebimento.RecPercComissao    := pPercComissao;
            objRecebimento.RecValorComissao   := vValorComissao;
            objRecebimento.RecPercComissaoSup := pPercComissaoSup;
            objRecebimento.RecValorComissaoSup:= vValorComissaoSup;
            objRecebimento.RecValorDescCartao := vValorDescCartao;
            objRecebimento.RecAberto          := 'S';
            objRecebimento.RecUsuario         := TGlobal.GetInstance.UsuId;
            objRecebimento.RecOrigem          := pOrigem;
            objRecebimento.RecIdOrigem        := pIdOrigem;
            objRecebimento.RecObservacao      := pObservacao;
            objRecebimento.RecSistema         := pSistema;
            objRecebimento.RecCaixa           := TGlobal.GetInstance.EmpcRecCaixa;
            objRecebimento.RecFormaPagto      := pFormaPagto;
            if (pContaDebito > 0) then
              objRecebimento.RecContaDebito   := pContaDebito;
            if (pContaCredito > 0) then
            begin
              objRecebimento.RecContaCredito  := pContaCredito;
              objRecebimento.RecPlanoContas    := pContaCredito;
            end;
            objRecebimento.RecPagoCartao      := TGlobal.GetInstance.iif(QueryParcelas.FieldByName('pevp_especie_moeda').AsString = 'CC', 'S', 'N');
            UClassRecebimento.IncluirRecebimento(objRecebimento, pTransacao);

            // Alimenta Total Parcelado
            vValorTotalParcelado := vValorTotalParcelado + objRecebimento.RecValor;  
          finally
            FreeAndNil(objRecebimento);
          end;
          QueryParcelas.Next;
        end;
      end;
    finally
      FreeAndNil(QueryParcelas);
    end;
  except
    on E : Exception do
    begin
      UClassRecebimento.ExcluirRecebimentosGerados(pOrigem, pIdOrigem, pTransacao);
      raise Exception.Create('Erro ao Gerar Recebimentos: '+E.Message);
    end;
  end;
end;


procedure GerarFinanceiro();
var
  vTotalReceber: Currency; // Total Pedido + Impostos
  vValorSistemaN: Currency; // Valor do financeiro Sistema 'N'
  vValorEntSistemaN: Currency; // // Valor entrada do financeiro Sistema 'N'
  vValorRecebidoRestante: Currency; // Variavel recebe o restande do valor de entrada que será baixado nos recebimentos Sistema 'S'
  vValorControleEnt, vValorRecDinheiro, vValorRecCartao, vValorRecCheque, vValorRecCredito: Currency; // variavel usada para testar se o valor da moeda informada vai dar entrada nos recebimentos do Sistema N ou no sistema S
  vObjTipoMoedaSistemaN: Array of TEspecieMoeda;
  vObjTipoMoedaSistemaS: Array of TEspecieMoeda;
  vObjNotaFiscal: TNotaFiscalEmitida;
  ObjNatOp: TNaturezaOperacao;
  vContaCredito, vContaDebito: Integer;
  vPercComissao, vPercComissaoSup: Currency;
  i, j : Integer;
begin
  vContaCredito := 0;
  vContaDebito  := 0;

  UClassPlanoContas.AbrirConfPlanoContas;
  ObjNatOp    := UClassNaturezaOperacao.RetornarDadosNatOp(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NATUREZA_OPERACAO.AsInteger);
  try
    vContaCredito := ObjNatOp.NopPlanoContas;
    vContaDebito := DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CONTA_RECEBER.AsInteger;
  finally
    FreeAndNil(ObjNatOp);
    UClassPlanoContas.FecharConfPlanoContas;
  end;

  vPercComissao    := TGlobal.GetInstance.Arredondar((DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_COMISSAO.AsCurrency * 100 / DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_TOTAL.AsCurrency), 2);
  vPercComissaoSup := TGlobal.GetInstance.Arredondar((DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_COMISSAO_SUPERVISOR.AsCurrency * 100 / DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_TOTAL.AsCurrency), 2);
  vTotalReceber := TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TOTAL_GERAL.AsCurrency, 2);
  // Valor da Venda - Valor NF
  if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_AJUSTE.AsCurrency = 0) then
    vValorSistemaN := TGlobal.GetInstance.Arredondar(vTotalReceber, 2)
  else
    vValorSistemaN := TGlobal.GetInstance.Arredondar(vTotalReceber, 2)
                    - TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TOTAL_NOTA.AsCurrency, 2);

  if (vValorSistemaN < 0) then
    vValorSistemaN := 0;

  // Se valor da entrada for maior que o valor Sistema N - Entrada recebe valor Sistema 'N' e restante entrada vai ser feita sistema 'S'
  if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_TOTAL_RECEBIDO.AsCurrency > vValorSistemaN) then
    vValorEntSistemaN := vValorSistemaN
  else
    vValorEntSistemaN := TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_TOTAL_RECEBIDO.AsCurrency, 2);

  // Gerar Recebimentos Sistema - 'N'
  vValorControleEnt := 0;
  vValorRecDinheiro := 0;
  vValorRecCartao := 0;
  vValorRecCheque := 0;
  vValorRecCredito := 0;

  if (vValorSistemaN > 0) then
  begin
    // Separar o o valor a ser baixado em cada especie de pagamento DINHEIRO, CARTAO, CHEQUE  no recebimentos Sistema N
    i := 0;
    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CREDITO.AsCurrency > 0) then
    begin
      SetLength(vObjTipoMoedaSistemaN, i + 1);
      vObjTipoMoedaSistemaN[i].EspMoeda   := 'CR';
      if ((vValorControleEnt + DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CREDITO.AsCurrency) > vValorSistemaN) then
        vObjTipoMoedaSistemaN[i].EspValor   := vValorSistemaN
      else
        vObjTipoMoedaSistemaN[i].EspValor := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CREDITO.AsCurrency;
      vValorControleEnt := vValorControleEnt + vObjTipoMoedaSistemaN[i].EspValor;
      vValorRecCredito := vObjTipoMoedaSistemaN[i].EspValor;
      i := i + 1;
    end;
    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_DINHEIRO.AsCurrency > 0) then
    begin
      SetLength(vObjTipoMoedaSistemaN, i + 1);
      vObjTipoMoedaSistemaN[i].EspMoeda   := 'DN';
      if ((vValorControleEnt + DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_DINHEIRO.AsCurrency) > vValorSistemaN) then
        vObjTipoMoedaSistemaN[i].EspValor   := vValorSistemaN
      else
        vObjTipoMoedaSistemaN[i].EspValor := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_DINHEIRO.AsCurrency;
      vValorControleEnt := vValorControleEnt + vObjTipoMoedaSistemaN[i].EspValor;
      vValorRecDinheiro := vObjTipoMoedaSistemaN[i].EspValor;
      i := i + 1;
    end;
    if (vValorControleEnt < vValorSistemaN) and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CARTAO.AsCurrency > 0) then
    begin
      SetLength(vObjTipoMoedaSistemaN, i + 1);
      vObjTipoMoedaSistemaN[i].EspMoeda   := 'CC';
      if ((vValorControleEnt + DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CARTAO.AsCurrency) > vValorSistemaN) then
        vObjTipoMoedaSistemaN[i].EspValor   := vValorSistemaN - vValorControleEnt
      else
        vObjTipoMoedaSistemaN[i].EspValor := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CARTAO.AsCurrency;
      vValorControleEnt := vValorControleEnt + vObjTipoMoedaSistemaN[i].EspValor;
      vValorRecCartao := vObjTipoMoedaSistemaN[i].EspValor;
      i := i + 1;
    end;
    if (vValorControleEnt < vValorSistemaN) and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CHEQUE.AsCurrency > 0) then
    begin
      SetLength(vObjTipoMoedaSistemaN, i + 1);
      vObjTipoMoedaSistemaN[i].EspMoeda   := 'CH';
      if ((vValorControleEnt + DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CHEQUE.AsCurrency) > vValorSistemaN) then
        vObjTipoMoedaSistemaN[i].EspValor   := vValorSistemaN - vValorControleEnt
      else
        vObjTipoMoedaSistemaN[i].EspValor := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CHEQUE.AsCurrency;
      vValorControleEnt := vValorControleEnt + vObjTipoMoedaSistemaN[i].EspValor;
      vValorRecCheque := vObjTipoMoedaSistemaN[i].EspValor;
      i := i + 1;
    end;

    UClassPedidoVenda.GerarRecebimentos(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_FORMA_PAGAMENTO.AsInteger,
                                        DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger,
                                        DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CLIENTE.AsInteger,
                                        DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VENDEDOR.AsInteger,
                                        'VENDA',
                                        'P' + DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsString,
                                        'INCLUSÃO DO RECEBIMENTO PELA VENDA:' + DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsString,
                                        'N',
                                        vObjTipoMoedaSistemaN,
                                        vValorSistemaN,
                                        0,
                                        vValorEntSistemaN,
                                        vPercComissao,
                                        DMPedidoVenda.fdtrnsPedidoVenda,
                                        vContaDebito,
                                        vContaCredito,
                                        DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_SUPERVISOR.AsInteger,
                                        vPercComissaoSup);
  end;

  vValorRecebidoRestante := TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_TOTAL_RECEBIDO.AsCurrency, 2)
                          - TGlobal.GetInstance.Arredondar(vValorEntSistemaN, 2);

  // Separar o o valor a ser baixado em cada especie de pagamento DINHEIRO, CARTAO, CHEQUE  no recebimentos Sistema S
  if (vValorRecebidoRestante > 0) then
  begin
    i := 0;
    if (vValorRecCredito < DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CREDITO.AsCurrency) then
    begin
      SetLength(vObjTipoMoedaSistemaS, i + 1);
      vObjTipoMoedaSistemaS[i].EspMoeda := 'CR';
      vObjTipoMoedaSistemaS[i].EspValor := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CREDITO.AsCurrency - vValorRecCredito;
      i := i + 1;
    end;
    if (vValorRecDinheiro < DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_DINHEIRO.AsCurrency) then
    begin
      SetLength(vObjTipoMoedaSistemaS, i + 1);
      vObjTipoMoedaSistemaS[i].EspMoeda := 'DN';
      vObjTipoMoedaSistemaS[i].EspValor := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_DINHEIRO.AsCurrency - vValorRecDinheiro;
      i := i + 1;
    end;
    if (vValorRecCartao < DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CARTAO.AsCurrency) then
    begin
      SetLength(vObjTipoMoedaSistemaS, i + 1);
      vObjTipoMoedaSistemaS[i].EspMoeda := 'CC';
      vObjTipoMoedaSistemaS[i].EspValor := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CARTAO.AsCurrency - vValorRecCartao;
      i := i + 1;
    end;
    if (vValorRecCheque < DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CHEQUE.AsCurrency) then
    begin
      SetLength(vObjTipoMoedaSistemaS, i + 1);
      vObjTipoMoedaSistemaS[i].EspMoeda := 'CH';
      vObjTipoMoedaSistemaS[i].EspValor := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CHEQUE.AsCurrency - vValorRecCheque;
      i := i + 1;
    end;
  end;
  if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TOTAL_NOTA.AsCurrency > 0) then
  begin
    // Buscar numero da NF-e
    vObjNotaFiscal := UClassNotaFiscalEmitida.RetornarDadosNotaFiscal(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NOTA_FISCAL.AsInteger);
    try
      // Gerar Recebimentos Sistema - 'S'
      UClassPedidoVenda.GerarRecebimentos(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_FORMA_PAGAMENTO.AsInteger,
                                        DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger,
                                        DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CLIENTE.AsInteger,
                                        DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VENDEDOR.AsInteger,
                                        'VENDA',
                                        IntToStr(vObjNotaFiscal.NfNumero),
                                        'INCLUSÃO DO RECEBIMENTO PELA VENDA:' + DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsString,
                                        'S',
                                        vObjTipoMoedaSistemaS,                                        
                                        TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TOTAL_NOTA.AsCurrency, 2),
                                        TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_IMPOSTO.AsCurrency, 2),
                                        vValorRecebidoRestante,
                                        vPercComissao,
                                        DMPedidoVenda.fdtrnsPedidoVenda,
                                        vContaDebito,
                                        vContaCredito,
                                        DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_SUPERVISOR.AsInteger,
                                        vPercComissaoSup);
    finally
      FreeAndNil(vObjNotaFiscal);
    end;
  end;
end;

procedure ExcluiFinanceiro(pCancelarExcluir: String);
var
  registro: TBookmark;
begin
  try
    // Excluir Baixa dos Créditos
    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CREDITO.AsCurrency > 0) then
      UClassRecebimento.ExcluirBaixaCredito('VENDA', DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger, DMPedidoVenda.fdtrnsPedidoVenda);

    // Diego 17/08/2016
    if (pCancelarExcluir = 'C') then
      // CANCELAR RECEBIMENTOS CRIADOS ALTERADO POR DIEGO 11-08-2016
      UClassRecebimento.CancelarRecebimentoCriado('VENDA', DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger, DMPedidoVenda.fdtrnsPedidoVenda)
    else  // Excluir Recebimentos  COMENTADO POR DIEGO 11-08-2016 PARA CANCELAR RECEBIMENTOS AO INVÉS DE EXCLUÍ-LOS (Para evitar de ter que ficar deletando bordero item dentro do banco de dados)
      UClassRecebimento.ExcluirRecebimentosGerados('VENDA', DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger, DMPedidoVenda.fdtrnsPedidoVenda);

    // Excluir Movimentação de caixa
    UClassMovimentoCaixa.CancelarMovimentacaoCaixa('VENDA', DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger, DMPedidoVenda.fdtrnsPedidoVenda);

    // Cancelar Movimentação de Plano de Contas
    UClassMovContaRealizado.ExcluirMovContaRealizado('VENDA', DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger, DMPedidoVenda.fdtrnsPedidoVenda);
    UClassMovimentoConta.CancelarMovimentacaoConta('VENDA', DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger, DMPedidoVenda.fdtrnsPedidoVenda);

    // Limpar Valor Recebido Dinheiro e Cartão se Query estiver em Edição ou inserção
    if not (DMPedidoVenda.fdqryTB_PEDIDO_VENDA.State in [dsEdit, dsInsert]) then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Edit;

    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_DINHEIRO.AsCurrency := 0;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CARTAO.AsCurrency   := 0;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CREDITO.AsCurrency   := 0;
    UClassPedidoVenda.CalcularValorRecebido();
  except
    on E: Exception do
    begin
      DMPedidoVenda.fdtrnsPedidoVenda.RollbackRetaining;
      raise Exception.Create('Erro ao Excluir Financeiro: ' + E.Message);
    end;
  end;
end;

procedure GerarBoletos(pBoletoConf: integer; pImprimirBoleto: Boolean = True);
var
  registro: TBookmark;
  vBoleto:  TBoleto;
  vCliente, vAvalista: TCliente;
  vParcela: Integer;
  vAberturaConf: TParametro;
begin
  // NÃO EXCLUIR BOLETOS ass: Diego
  //UClassBoleto.ExcluirBoletos('PDV', 0, DMPDV.fdqryIMPORTAR_PDVPDV_ID.AsInteger, DMPDV.fdtransPDV);
  vParcela := 0;
  // Incluir Boletos SISTEMA = SIM
  vAberturaConf.pInteger01 := pBoletoConf;
  UClassBoleto.AbrirQueryBoletoConf(vAberturaConf);
  vHint := TGlobal.GetInstance.MensagemAviso('GERANDO BOLETOS...', 000);
  registro := DMPedidoVenda.fdqryLISTA_RECEBIMENTO.GetBookmark;
  DMPedidoVenda.fdqryLISTA_RECEBIMENTO.DisableControls;
  try
    DMPedidoVenda.fdqryLISTA_RECEBIMENTO.First;
    while not(DMPedidoVenda.fdqryLISTA_RECEBIMENTO.Eof) do
    begin
      if (DMPedidoVenda.fdqryLISTA_RECEBIMENTOREC_STATUS.AsString = 'AB') then
      begin
        vBoleto := TBoleto.Create;
        vCliente := UClassCliente.RetornarDadosCliente(DMPedidoVenda.fdqryLISTA_RECEBIMENTOREC_CLIENTE.AsInteger);
        try
          vBoleto.BolId                   := TGlobal.GetInstance.proximoID('TB_BOLETO');
          vBoleto.BolBoletoConf           := pBoletoConf;
          vBoleto.BolSelecionado          := 'S';
          vBoleto.BolStatus               := 'A';
          vBoleto.BolCarteira             := DMBoleto.fdqryTB_BOLETO_CONFBOLC_CARTEIRA.AsString;
          vBoleto.BolEspecieDoc           := DMBoleto.fdqryTB_BOLETO_CONFBOLC_ESPECIE_DOC.AsString;
          vBoleto.BolDocumento            := DMPedidoVenda.fdqryLISTA_RECEBIMENTOREC_DOCUMENTO.AsString;
          vBoleto.BolParcela              := vParcela + 1;
          vBoleto.BolDtDocumento          := DMPedidoVenda.fdqryLISTA_RECEBIMENTOREC_DT_EMISSAO.AsDateTime;
          vBoleto.BolDtVencimento         := DMPedidoVenda.fdqryLISTA_RECEBIMENTOREC_DT_VENCIMENTO.AsDateTime;
          vBoleto.BolDtLancamento         := getNow;
          vBoleto.BolNossoNumero          := DMPedidoVenda.fdqryLISTA_RECEBIMENTOREC_ID.AsString;
          vBoleto.BolValorDocumento       := DMPedidoVenda.fdqryLISTA_RECEBIMENTOVALOR_ABERTO.AsCurrency;

          vBoleto.BolValorAbatimento      := 0;
          vBoleto.BolDtAbatimento         := 0;
          vBoleto.BolValorMoraJuros       := 0;
          vBoleto.BolDtMoraJuros          := 0;
          vBoleto.BolValorDesconto        := 0;
          vBoleto.BolDtDesconto           := 0;
          vBoleto.BolPercentualMulta      := 0;
          vBoleto.BolDtProtesto           := 0;
          vBoleto.BolcProtestoTipo        := EmptyStr;
          vBoleto.BolcJurosTipo           := EmptyStr;

          // abatimento
          if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_ABAT_VALOR.AsCurrency > 0) then
          begin
            vBoleto.BolValorAbatimento := DMBoleto.fdqryTB_BOLETO_CONFBOLC_ABAT_VALOR.AsCurrency;
            if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_ABAT_DIAS.AsInteger > 0) then
              vBoleto.BolDtAbatimento  := (DMPedidoVenda.fdqryLISTA_RECEBIMENTOREC_DT_VENCIMENTO.AsDateTime - DMBoleto.fdqryTB_BOLETO_CONFBOLC_ABAT_DIAS.AsInteger);
          end;

          // Desconto
          if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_DESC_VALOR.AsCurrency > 0) then
          begin
            vBoleto.BolValorDesconto := DMBoleto.fdqryTB_BOLETO_CONFBOLC_DESC_VALOR.AsCurrency;
            if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_DESC_DIAS.AsInteger > 0) then
              vBoleto.BolDtDesconto := (DMPedidoVenda.fdqryLISTA_RECEBIMENTOREC_DT_VENCIMENTO.AsDateTime - DMBoleto.fdqryTB_BOLETO_CONFBOLC_DESC_DIAS.AsInteger);
          end;

          // Juros SEMPRE TRANSFORMAR EM VALOR POR DIA
          if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_JUROS_VALOR.AsCurrency > 0) then
          begin
            if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_JUROS_TIPO.AsString = '2') then
            begin
              // Taxa juros mensal transformar em Valor Por dia
              vBoleto.BolCodigoMora := '1';
              vBoleto.BolValorMoraJuros := TGlobal.GetInstance.Arredondar((vBoleto.BolValorDocumento * (DMBoleto.fdqryTB_BOLETO_CONFBOLC_JUROS_VALOR.AsCurrency) / 100), 2);
              vBoleto.BolPercentualJuros := DMBoleto.fdqryTB_BOLETO_CONFBOLC_JUROS_VALOR.AsCurrency;
            end
            else
            begin
              vBoleto.BolCodigoMora := DMBoleto.fdqryTB_BOLETO_CONFBOLC_JUROS_TIPO.AsString;
              vBoleto.BolValorMoraJuros := DMBoleto.fdqryTB_BOLETO_CONFBOLC_JUROS_VALOR.AsCurrency;
            end;

            if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_JUROS_DIAS.AsInteger > 0) then
              vBoleto.BolDtMoraJuros := (DMPedidoVenda.fdqryLISTA_RECEBIMENTOREC_DT_VENCIMENTO.AsDateTime + DMBoleto.fdqryTB_BOLETO_CONFBOLC_JUROS_DIAS.AsInteger)
            else
              vBoleto.BolDtMoraJuros := 0;
          end;

          // Multa
          if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_MULTA_VALOR.AsCurrency > 0) then
          begin
            if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_MULTA_TIPO.AsString = '1') then
              vBoleto.BolPercentualMulta := ((DMBoleto.fdqryTB_BOLETO_CONFBOLC_MULTA_VALOR.AsCurrency * 100) / DMPedidoVenda.fdqryLISTA_RECEBIMENTOVALOR_ABERTO.AsCurrency)
            else
              vBoleto.BolPercentualMulta := DMBoleto.fdqryTB_BOLETO_CONFBOLC_MULTA_VALOR.AsCurrency;
          end;
          if not(vBoleto.BolDtMoraJuros > 0) then
            vBoleto.BolDtMoraJuros := 0;
          // Protesto
          if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_PROTESTO_DIAS.AsInteger > 0) then
          begin
            vBoleto.BolTipoProtesto := DMBoleto.fdqryTB_BOLETO_CONFBOLC_PROTESTO_TIPO.AsString;
            vBoleto.BolDtProtesto    := (DMPedidoVenda.fdqryLISTA_RECEBIMENTOREC_DT_VENCIMENTO.AsDateTime + DMBoleto.fdqryTB_BOLETO_CONFBOLC_PROTESTO_DIAS.AsInteger);
          end;

          vBoleto.BolLocalPag             := DMBoleto.fdqryTB_BOLETO_CONFBOLC_LOCAL_PAG.AsString; //'PAGAVÉL EM QUALQUER BANCO ATÉ O VENCIMENTO.';
          vBoleto.BolMensagem             := DMBoleto.fdqryTB_BOLETO_CONFBOLC_MENSAGEM.AsString;//'MORA DE 0,57 AO DIA, A PARTIR DE ' + DMPedidoVenda.fdqryLISTA_RECEBIMENTOREC_DT_VENCIMENTO.AsString + '. SE NÃO PAGO ENVIAR PARA CARTÓRIO 5 DIAS CORRIDOS APÓS O VENCIMENTO.';
          vBoleto.BolRecebimento          := DMPedidoVenda.fdqryLISTA_RECEBIMENTOREC_ID.AsInteger;
          vBoleto.BolOrigem               := 'VENDA';
          vBoleto.BolIdOrigem             := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger;

          vBoleto.BolSacadoNome           := vCliente.CliRSocialNome;
          vBoleto.BolSacadoCnpjCpf        := TGlobal.GetInstance.RemoveMascara(vCliente.CliCnpjCpf);
          vBoleto.BolSacadoEndereco       := vCliente.CliEndereco;
          vBoleto.BolSacadoNumero         := vCliente.CliNumero;
          vBoleto.BolSacadoCompl          := vCliente.CliComplemento;
          vBoleto.BolSacadoBairro         := vCliente.CliBairro;
          vBoleto.BolSacadoCidade         := vCliente.CliCidade.CidNome;
          vBoleto.BolSacadoUf             := vCliente.CliCidade.CidUF;
          vBoleto.BolSacadoCep            := TGlobal.GetInstance.RemoveMascara(vCliente.CliCep);

          if (DMPedidoVenda.fdqryLISTA_RECEBIMENTOREC_AVALISTA.AsInteger > 0) then
          begin
            vAvalista := UClassCliente.RetornarDadosCliente(DMPedidoVenda.fdqryLISTA_RECEBIMENTOREC_AVALISTA.AsInteger);
            try
              vBoleto.BolAvalistaNome           := vAvalista.CliRSocialNome;
              vBoleto.BolAvalistaCnpjCpf        := TGlobal.GetInstance.RemoveMascara(vAvalista.CliCnpjCpf);
              vBoleto.BolAvalistaEndereco       := vAvalista.CliEndereco;
              vBoleto.BolAvalistaNumero         := vAvalista.CliNumero;
              vBoleto.BolAvalistaCompl          := vAvalista.CliComplemento;
              vBoleto.BolAvalistaBairro         := vAvalista.CliBairro;
              vBoleto.BolAvalistaCidade         := vAvalista.CliCidade.CidNome;
              vBoleto.BolAvalistaUf             := vAvalista.CliCidade.CidUF;
              vBoleto.BolAvalistaFone           := vAvalista.CliTelefone;
              vBoleto.BolAvalistaCep            := TGlobal.GetInstance.RemoveMascara(vAvalista.CliCep);
            finally
              FreeAndNil(vAvalista);
            end;
          end;
          // Incluir Boleto
          UClassBoleto.IncluirBoleto(vBoleto, DMPedidoVenda.fdtrnsPedidoVenda);
        finally
          FreeAndNil(vCliente);
          FreeAndNil(vBoleto);
        end;
      end;
      DMPedidoVenda.fdqryLISTA_RECEBIMENTO.Next;
    end;
  finally
    if (Registro <> nil) and (DMPedidoVenda.fdqryLISTA_RECEBIMENTO.RecordCount > 0) then
    begin
      DMPedidoVenda.fdqryLISTA_RECEBIMENTO.GotoBookmark(Registro);
      DMPedidoVenda.fdqryLISTA_RECEBIMENTO.FreeBookmark(Registro);
    end;
    DMPedidoVenda.fdqryLISTA_RECEBIMENTO.EnableControls;
    DMPedidoVenda.fdqryLISTA_RECEBIMENTO.Refresh;
    FreeAndNil(vHint);
    UClassBoleto.FecharQueryBoletoConf;
  end;

  // INCLUIR BOLETO SISTEMA = NÃO
  vAberturaConf.pInteger01 := pBoletoConf;
  UClassBoleto.AbrirQueryBoletoConf(vAberturaConf);
  vHint := TGlobal.GetInstance.MensagemAviso('GERANDO BOLETOS 2...', 000);
  registro := DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2.GetBookmark;
  DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2.DisableControls;
  try
    DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2.First;
    while not (DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2.Eof) do
    begin
      if (DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2REC_STATUS.AsString = 'AB') then
      begin
        vBoleto := TBoleto.Create;
        vCliente := UClassCliente.RetornarDadosCliente(DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2REC_CLIENTE.AsInteger);
        try
          vBoleto.BolId                   := TGlobal.GetInstance.proximoID('TB_BOLETO');
          vBoleto.BolBoletoConf           := pBoletoConf;
          vBoleto.BolSelecionado          := 'S';
          vBoleto.BolStatus               := 'A';
          vBoleto.BolCarteira             := DMBoleto.fdqryTB_BOLETO_CONFBOLC_CARTEIRA.AsString;
          vBoleto.BolEspecieDoc           := DMBoleto.fdqryTB_BOLETO_CONFBOLC_ESPECIE_DOC.AsString;
          vBoleto.BolDocumento            := DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2REC_DOCUMENTO.AsString;
          vBoleto.BolParcela              := vParcela + 1;
          vBoleto.BolDtDocumento          := DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2REC_DT_EMISSAO.AsDateTime;
          vBoleto.BolDtVencimento         := DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2REC_DT_VENCIMENTO.AsDateTime;
          vBoleto.BolDtLancamento         := getNow;
          vBoleto.BolNossoNumero          := DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2REC_ID.AsString;
          vBoleto.BolValorDocumento       := DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2VALOR_ABERTO.AsCurrency;
          vBoleto.BolValorAbatimento      := 0;
          vBoleto.BolDtAbatimento         := 0;
          vBoleto.BolValorMoraJuros       := 0;
          vBoleto.BolDtMoraJuros          := 0;
          vBoleto.BolValorDesconto        := 0;
          vBoleto.BolDtDesconto           := 0;
          vBoleto.BolPercentualMulta      := 0;
          vBoleto.BolDtProtesto           := 0;
          vBoleto.BolcProtestoTipo        := EmptyStr;
          vBoleto.BolcJurosTipo           := EmptyStr;

          // abatimento
          if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_ABAT_VALOR.AsCurrency > 0) then
          begin
            vBoleto.BolValorAbatimento := DMBoleto.fdqryTB_BOLETO_CONFBOLC_ABAT_VALOR.AsCurrency;
            if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_ABAT_DIAS.AsInteger > 0) then
              vBoleto.BolDtAbatimento  := (DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2REC_DT_VENCIMENTO.AsDateTime - DMBoleto.fdqryTB_BOLETO_CONFBOLC_ABAT_DIAS.AsInteger);
          end;

          // Desconto
          if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_DESC_VALOR.AsCurrency > 0) then
          begin
            vBoleto.BolValorDesconto := DMBoleto.fdqryTB_BOLETO_CONFBOLC_DESC_VALOR.AsCurrency;
            if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_DESC_DIAS.AsInteger > 0) then
              vBoleto.BolDtDesconto := (DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2REC_DT_VENCIMENTO.AsDateTime - DMBoleto.fdqryTB_BOLETO_CONFBOLC_DESC_DIAS.AsInteger);
          end;

           // Juros SEMPRE TRANSFORMAR EM VALOR POR DIA
          if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_JUROS_VALOR.AsCurrency > 0) then
          begin
            if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_JUROS_TIPO.AsString = '2') then
            begin
              // Taxa juros mensal transformar em Valor Por dia
              vBoleto.BolCodigoMora := '1';
              vBoleto.BolValorMoraJuros := TGlobal.GetInstance.Arredondar((vBoleto.BolValorDocumento * (DMBoleto.fdqryTB_BOLETO_CONFBOLC_JUROS_VALOR.AsCurrency) / 100), 2);
            end
            else
            begin
              vBoleto.BolCodigoMora := DMBoleto.fdqryTB_BOLETO_CONFBOLC_JUROS_TIPO.AsString;
              vBoleto.BolValorMoraJuros := DMBoleto.fdqryTB_BOLETO_CONFBOLC_JUROS_VALOR.AsCurrency;
            end;

            if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_JUROS_DIAS.AsInteger > 0) then
              vBoleto.BolDtMoraJuros := (DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2REC_DT_VENCIMENTO.AsDateTime + DMBoleto.fdqryTB_BOLETO_CONFBOLC_JUROS_DIAS.AsInteger)
            else
              vBoleto.BolDtMoraJuros := 0;
          end;

          // Multa
          if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_MULTA_VALOR.AsCurrency > 0) then
          begin
            if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_MULTA_TIPO.AsString = '1') then
              vBoleto.BolPercentualMulta := ((DMBoleto.fdqryTB_BOLETO_CONFBOLC_MULTA_VALOR.AsCurrency * 100) / DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2VALOR_ABERTO.AsCurrency)
            else
              vBoleto.BolPercentualMulta := DMBoleto.fdqryTB_BOLETO_CONFBOLC_MULTA_VALOR.AsCurrency;
          end;

          // Protesto
          if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_PROTESTO_DIAS.AsInteger > 0) then
          begin
            vBoleto.BolTipoProtesto := DMBoleto.fdqryTB_BOLETO_CONFBOLC_PROTESTO_TIPO.AsString;
            vBoleto.BolDtProtesto    := (DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2REC_DT_VENCIMENTO.AsDateTime + DMBoleto.fdqryTB_BOLETO_CONFBOLC_PROTESTO_DIAS.AsInteger);
          end;

          vBoleto.BolLocalPag             := DMBoleto.fdqryTB_BOLETO_CONFBOLC_LOCAL_PAG.AsString; //'PAGAVÉL EM QUALQUER BANCO ATÉ O VENCIMENTO.';
          vBoleto.BolMensagem             := DMBoleto.fdqryTB_BOLETO_CONFBOLC_MENSAGEM.AsString;//'MORA DE 0,57 AO DIA, A PARTIR DE ' + DMPedidoVenda.fdqryLISTA_RECEBIMENTOREC_DT_VENCIMENTO.AsString + '. SE NÃO PAGO ENVIAR PARA CARTÓRIO 5 DIAS CORRIDOS APÓS O VENCIMENTO.';
          vBoleto.BolRecebimento          := DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2REC_ID.AsInteger;
          vBoleto.BolOrigem               := 'VENDA';
          vBoleto.BolIdOrigem             := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger;

          vBoleto.BolSacadoNome           := vCliente.CliRSocialNome;
          vBoleto.BolSacadoCnpjCpf        := TGlobal.GetInstance.RemoveMascara(vCliente.CliCnpjCpf);
          vBoleto.BolSacadoEndereco       := vCliente.CliEndereco;
          vBoleto.BolSacadoNumero         := vCliente.CliNumero;
          vBoleto.BolSacadoCompl          := vCliente.CliComplemento;
          vBoleto.BolSacadoBairro         := vCliente.CliBairro;
          vBoleto.BolSacadoCidade         := vCliente.CliCidade.CidNome;
          vBoleto.BolSacadoUf             := vCliente.CliCidade.CidUF;
          vBoleto.BolSacadoCep            := TGlobal.GetInstance.RemoveMascara(vCliente.CliCep);

          if (DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2REC_AVALISTA.AsInteger > 0) then
          begin
            vAvalista := UClassCliente.RetornarDadosCliente(DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2REC_AVALISTA.AsInteger);
            try
              vBoleto.BolAvalistaNome           := vAvalista.CliRSocialNome;
              vBoleto.BolAvalistaCnpjCpf        := TGlobal.GetInstance.RemoveMascara(vAvalista.CliCnpjCpf);
              vBoleto.BolAvalistaEndereco       := vAvalista.CliEndereco;
              vBoleto.BolAvalistaNumero         := vAvalista.CliNumero;
              vBoleto.BolAvalistaCompl          := vAvalista.CliComplemento;
              vBoleto.BolAvalistaBairro         := vAvalista.CliBairro;
              vBoleto.BolAvalistaCidade         := vAvalista.CliCidade.CidNome;
              vBoleto.BolAvalistaUf             := vAvalista.CliCidade.CidUF;
              vBoleto.BolAvalistaFone           := vAvalista.CliTelefone;
              vBoleto.BolAvalistaCep            := TGlobal.GetInstance.RemoveMascara(vAvalista.CliCep);
            finally
              FreeAndNil(vAvalista);
            end;
          end;
          // Incluir Boleto
          UClassBoleto.IncluirBoleto(vBoleto, DMPedidoVenda.fdtrnsPedidoVenda);
        finally
          FreeAndNil(vCliente);
          FreeAndNil(vBoleto);
        end;
      end;
      DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2.Next;
    end;
  finally
    if (Registro <> nil) and (DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2.RecordCount > 0) then
    begin
      DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2.GotoBookmark(Registro);
      DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2.FreeBookmark(Registro);
    end;
    DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2.EnableControls;
    DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2.Refresh;

    FreeAndNil(vHint);
    UClassBoleto.FecharQueryBoletoConf;
  end;
  if (DMPedidoVenda.fdtrnsPedidoVenda.Active) then
    DMPedidoVenda.fdtrnsPedidoVenda.CommitRetaining;

  if (pImprimirBoleto = True) then
  begin
    // Abrir Query Boletos
    try
      UClassBoleto.FiltrarQueryListaBoletos(EmptyStr, EmptyStr, EmptyStr, 'VENDA', DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsString, EmptyStr, EmptyStr, 0, 0);
      // Imprimir boletos originados desse PDV
      UClassBoleto.ImprimirBoletos;
      UClassBoleto.MarcarBoletos('N');
    finally
      UClassBoleto.FecharQueryListaBoletos;
    end;
  end;
end;

// Parcelas
procedure AbrirQueryListaParcelas(pPedidoVenda: Integer);
begin
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_PARCELAS.Close;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_PARCELAS.ParamByName('pevp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_PARCELAS.ParamByName('pevp_pedido_venda').AsInteger := pPedidoVenda;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_PARCELAS.Open();
end;

procedure FecharQueryListaParcelas();
begin
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_PARCELAS.Close;
end;

function SequencialPedidoParcelas(pPedido: Integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_pedido_venda_parcelas.pevp_sequencia), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_pedido_venda_parcelas                                                   ');
    Query.SQL.Add('where                                                                       ');
    Query.SQL.Add('  (tb_pedido_venda_parcelas.pevp_empresa = :pevp_empresa) and                   ');
    Query.SQL.Add('  (tb_pedido_venda_parcelas.pevp_pedido_venda = :pevp_pedido_venda)             ');
    Query.ParamByName('pevp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pevp_pedido_venda').AsInteger := pPedido;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

procedure IncluirParcela(pPedido, pDias: Integer; pEspecieMoeda: String);
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' insert into TB_PEDIDO_VENDA_PARCELAS (PEVP_EMPRESA,       ');
    Query.SQL.Add('                                       PEVP_PEDIDO_VENDA,  ');
    Query.SQL.Add('                                       PEVP_SEQUENCIA,     ');
    Query.SQL.Add('                                       PEVP_DIAS,          ');
    Query.SQL.Add('                                       PEVP_ESPECIE_MOEDA) ');
    Query.SQL.Add('                              values (:PEVP_EMPRESA,       ');
    Query.SQL.Add('                                      :PEVP_PEDIDO_VENDA,  ');
    Query.SQL.Add('                                      :PEVP_SEQUENCIA,     ');
    Query.SQL.Add('                                      :PEVP_DIAS,          ');
    Query.SQL.Add('                                      :PEVP_ESPECIE_MOEDA) ');

    Query.ParamByName('pevp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pevp_pedido_venda').AsInteger := pPedido;
    Query.ParamByName('pevp_sequencia').AsInteger := SequencialPedidoParcelas(pPedido);;
    Query.ParamByName('pevp_dias').AsInteger := pDias;
    Query.ParamByName('pevp_especie_moeda').AsString := pEspecieMoeda;
    Query.ExecSQL;

  finally
    FreeAndNil(Query);
  end;
end;

procedure ExcluirParcelas(pPedido: integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_pedido_venda_parcelas       ');
    Query.SQL.Add(' where                                      ');
    Query.SQL.Add('   (pevp_empresa = :pevp_empresa) and       ');
    Query.SQL.Add('   (pevp_pedido_venda = :pevp_pedido_venda) ');
    Query.ParamByName('pevp_empresa').AsInteger     := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pevp_pedido_venda').AsInteger := pPedido;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure GerarParcelas(pPedido, pNrParcelas, pIntervaloDias: integer);
var
  I, vPrazoDias: Integer;
begin
  // Excluir Parcelas
  UClassPedidoVenda.ExcluirParcelas(pPedido);
  vPrazoDias := pIntervaloDias;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_PARCELAS.Refresh;
  // Incluir Parcelas
  for I := 0 to Pred(pNrParcelas) do
  begin
    UClassPedidoVenda.IncluirParcela(pPedido, pIntervaloDias, 'IN');
    pIntervaloDias := vPrazoDias + pIntervaloDias;
  end;
end;

procedure RecalcularParcelasS(pRecebimento: integer);
var
  AberturaBordero: TParametro;
  registro, vQtdeParcelas: Integer;
  vFiltro: String;
  vValorParcela, vValorRestante, vValorTotalParcelar, vValorParcelado, vValorSistemaN: Currency;
begin
  vFiltro := DMPedidoVenda.fdqryLISTA_RECEBIMENTO.Filter;
  registro :=  DMPedidoVenda.fdqryLISTA_RECEBIMENTOREC_ID.AsInteger;
  DMPedidoVenda.fdqryLISTA_RECEBIMENTO.DisableControls;
  DMPedidoVenda.fdqryLISTA_RECEBIMENTO.Filter := 'rec_status = ''AB'' and rec_tipo = ''DP''';
  DMPedidoVenda.fdqryLISTA_RECEBIMENTO.Filtered := True;
  try
    vValorParcela := 0;
    vQtdeParcelas := 0;
    vValorParcelado := 0;
    vValorSistemaN := TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TOTAL_GERAL.AsCurrency, 2)
                      - TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TOTAL_NOTA.AsCurrency, 2);

    if not(vValorSistemaN > 0) then
      vValorTotalParcelar := TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TOTAL_GERAL.AsCurrency, 2)
                             - TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_TOTAL_RECEBIDO.AsCurrency, 2)
    else
    if (TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_TOTAL_RECEBIDO.AsCurrency, 2) > vValorSistemaN) then
      vValorTotalParcelar := TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TOTAL_GERAL.AsCurrency, 2)
                             - TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_TOTAL_RECEBIDO.AsCurrency, 2)
    else
      vValorTotalParcelar := TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TOTAL_GERAL.AsCurrency, 2)
                             - vValorSistemaN;

    vValorRestante := vValorTotalParcelar;
    DMPedidoVenda.fdqryLISTA_RECEBIMENTO.First;
    while not(DMPedidoVenda.fdqryLISTA_RECEBIMENTO.Eof) do
    begin
      if (DMPedidoVenda.fdqryLISTA_RECEBIMENTOREC_ID.AsInteger <= pRecebimento) then
        vValorRestante := vValorRestante - DMPedidoVenda.fdqryLISTA_RECEBIMENTOREC_VALOR.AsCurrency
      else
        vQtdeParcelas := vQtdeParcelas + 1;

      DMPedidoVenda.fdqryLISTA_RECEBIMENTO.Next;
    end;
    if not(vQtdeParcelas > 0) then
      exit;
    vValorParcela := TGlobal.GetInstance.Arredondar((vValorRestante / vQtdeParcelas), 2);

    DMPedidoVenda.fdqryLISTA_RECEBIMENTO.Filtered := False;
    DMPedidoVenda.fdqryLISTA_RECEBIMENTO.Filter := 'rec_status = ''AB'' and rec_tipo = ''DP'' and rec_id > ' + IntToStr(pRecebimento);
    DMPedidoVenda.fdqryLISTA_RECEBIMENTO.Filtered := True;

    DMPedidoVenda.fdqryLISTA_RECEBIMENTO.First;
    while not(DMPedidoVenda.fdqryLISTA_RECEBIMENTO.Eof) do
    begin
      DMPedidoVenda.fdqryLISTA_RECEBIMENTO.Edit;
      DMPedidoVenda.fdqryLISTA_RECEBIMENTOREC_VALOR.AsCurrency := vValorParcela;
      vValorParcelado := vValorParcelado + vValorParcela;
      DMPedidoVenda.fdqryLISTA_RECEBIMENTO.Next;
    end;
    // Jogar possivél diferença na ultima parcela
    vValorRestante := vValorRestante - vValorParcelado;
    if (vValorRestante <> 0) then
    begin
      DMPedidoVenda.fdqryLISTA_RECEBIMENTO.Edit;
      DMPedidoVenda.fdqryLISTA_RECEBIMENTOREC_VALOR.AsCurrency := DMPedidoVenda.fdqryLISTA_RECEBIMENTOREC_VALOR.AsCurrency + vValorRestante;
      DMPedidoVenda.fdqryLISTA_RECEBIMENTO.Post;
    end;
  finally
    DMPedidoVenda.fdqryLISTA_RECEBIMENTO.Filtered := False;
    DMPedidoVenda.fdqryLISTA_RECEBIMENTO.Filter := vFiltro;
    DMPedidoVenda.fdqryLISTA_RECEBIMENTO.Filtered := True;
    DMPedidoVenda.fdqryLISTA_RECEBIMENTO.Refresh;
    DMPedidoVenda.fdqryLISTA_RECEBIMENTO.Locate('rec_id', registro);
    DMPedidoVenda.fdqryLISTA_RECEBIMENTO.EnableControls;
  end;
end;

procedure RecalcularParcelasN(pRecebimento: integer);
var
  AberturaBordero: TParametro;
  registro, vQtdeParcelas: Integer;
  vFiltro: String;
  vValorParcela, vValorRestante, vValorTotalParcelar, vValorParcelado: Currency;
begin
  vFiltro := DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2.Filter;
  registro :=  DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2REC_ID.AsInteger;
  DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2.DisableControls;
  DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2.Filter := 'rec_status = ''AB'' and rec_tipo = ''DP''';
  DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2.Filtered := True;
  try
    vValorParcela := 0;
    vQtdeParcelas := 0;
    vValorParcelado := 0;
    vValorTotalParcelar := TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TOTAL_GERAL.AsCurrency, 2)
                      - TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TOTAL_NOTA.AsCurrency, 2)
                      - TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_TOTAL_RECEBIDO.AsCurrency, 2);

    vValorRestante := vValorTotalParcelar;
    DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2.First;
    while not(DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2.Eof) do
    begin
      if (DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2REC_ID.AsInteger <= pRecebimento) then
        vValorRestante := vValorRestante - DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2REC_VALOR.AsCurrency
      else
        vQtdeParcelas := vQtdeParcelas + 1;

      DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2.Next;
    end;
    if not(vQtdeParcelas > 0) then
      exit;
    vValorParcela := TGlobal.GetInstance.Arredondar((vValorRestante / vQtdeParcelas), 2);

    DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2.Filtered := False;
    DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2.Filter := 'rec_status = ''AB'' and rec_tipo = ''DP'' and rec_id > ' + IntToStr(pRecebimento);
    DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2.Filtered := True;

    DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2.First;
    while not(DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2.Eof) do
    begin
      DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2.Edit;
      DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2REC_VALOR.AsCurrency := vValorParcela;
      vValorParcelado := vValorParcelado + vValorParcela;
      DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2.Next;
    end;
    // Jogar possivél diferença na ultima parcela
    vValorRestante := vValorRestante - vValorParcelado;
    if (vValorRestante <> 0) then
    begin
      DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2.Edit;
      DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2REC_VALOR.AsCurrency := DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2REC_VALOR.AsCurrency + vValorRestante;
      DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2.Post;
    end;
  finally
    DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2.Filtered := False;
    DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2.Filter := vFiltro;
    DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2.Filtered := True;
    DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2.Refresh;
    DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2.Locate('rec_id', registro);
    DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2.EnableControls;
  end;
end;

function RetornarDescricaoParcelas(pPedido: Integer): string;
var
  vDescParcelas: string;
begin
  UClassPedidoVenda.AbrirQueryListaParcelas(pPedido);
  try
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_PARCELAS.First;
    while not(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_PARCELAS.Eof) do
    begin
      vDescParcelas := vDescParcelas + TGlobal.GetInstance.iif(vDescParcelas = EmptyStr, '', '/') + DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_PARCELASPEVP_DIAS.AsString;
      DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_PARCELAS.Next;
    end;
  finally
    UClassPedidoVenda.FecharQueryListaParcelas;
  end;
  Result := vDescParcelas;
end;


// Abrir Query Mov. Contas
procedure AbrirQueryMovPlanoContas();
begin
  DMPedidoVenda.fdqryLISTA_MOVIMENTO_CONTA.Close;
  DMPedidoVenda.fdqryLISTA_MOVIMENTO_CONTA.ParamByName('mov_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryLISTA_MOVIMENTO_CONTA.ParamByName('mov_origem').AsString := 'VENDA';
  DMPedidoVenda.fdqryLISTA_MOVIMENTO_CONTA.ParamByName('mov_id_origem').AsInteger := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger;
  DMPedidoVenda.fdqryLISTA_MOVIMENTO_CONTA.Open();
end;

procedure FecharQueryMovPlanoContas();
begin
  DMPedidoVenda.fdqryLISTA_MOVIMENTO_CONTA.Close;
end;

function RetornarQueryPesquisaPedidoVenda(): TFDQuery;
begin
  DMPedidoVenda.fdqryPESQUISA_PEDIDO_VENDA.Close;
  DMPedidoVenda.fdqryPESQUISA_PEDIDO_VENDA.ParamByName('pev_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  Result := DMPedidoVenda.fdqryPESQUISA_PEDIDO_VENDA;
end;

procedure FecharQueryPesquisaPedidoVenda();
begin
  DMPedidoVenda.fdqryPESQUISA_PEDIDO_VENDA.Close;
end;

procedure CarregarDadosFormaPagtoItem();
var
  objFormaPagto: TFormaPagto;
begin
  if not(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_FORMA_PAGAMENTO.AsInteger > 0) then
    Exit;

  objFormaPagto := UClassFormaPagto.RetornarDadosFormaPagto(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_FORMA_PAGAMENTO.AsInteger);
  try
    if (objFormaPagto.FpgAcrecDesc = 'A') then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_ACRESCIMO.AsFloat := objFormaPagto.FpgValorAcresDesc;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_ACRESCIMO.AsString := 'P';
    end;

    if (objFormaPagto.FpgAcrecDesc = 'D') then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCONTO.AsFloat := objFormaPagto.FpgValorAcresDesc;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_DESCONTO.AsString := 'P';
    end;
  finally
    FreeAndNil(objFormaPagto);
  end;
end;

// Item NF
procedure AbrirQueryItemNF(pAbertura: TParametro);
begin
  DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NF.Close;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NF.ParamByName('pvnf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NF.ParamByName('pvnf_pedido_venda').AsInteger := pAbertura.pInteger01;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NF.ParamByName('pvnf_sequencia').AsInteger := pAbertura.pInteger02;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NF.Open;
end;

procedure IniciarCadastroItemNF(Acao: string; pAbertura: TParametro);
begin
  DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NF.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryItemNF(pAbertura);

    // 2 - Incluir o novo registro
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NF.Insert;

    // 3 - Buscar o ultimo sequencial
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_PEDIDO_VENDA.AsInteger := pAbertura.pInteger01;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_SEQUENCIA.AsInteger := pAbertura.pInteger02;

    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_CST.AsString := '00';
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_QUANTIDADE.AsInteger := 0;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_VALOR_UNITARIO.AsFloat := 0;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_VALOR_DESCONTO.AsFloat := 0;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_VALOR_DESPESAS.AsFloat := 0;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_VALOR_TOTAL.AsFloat := 0;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_BC.AsFloat := 0;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_VALOR.AsFloat := 0;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ALIQ.AsFloat := 0;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_IPI_VALOR.AsFloat := 0;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_IPI_ALIQ.AsFloat := 0;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ST_BC.AsFloat := 0;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ST_ALIQ.AsFloat := 0;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ST_VALOR.AsFloat := 0;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_PIS_BC.AsFloat := 0;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_PIS_ALIQ.AsFloat := 0;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_PIS_VALOR.AsFloat := 0;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_CONFINS_BC.AsFloat := 0;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_CONFINS_ALIQ.AsFloat := 0;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_CONFINS_VALOR.AsFloat := 0;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_VALOR_SUB_TOTAL.AsFloat := 0;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_VALOR_IMPOSTOS.AsFloat := 0;

    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_BC_UF_DEST.AsFloat := 0;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ALIQ_UF_DEST.AsFloat := 0;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ALIQ_INTER.AsFloat := 0;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_PARTILHA.AsFloat := 0;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_VALOR_DIFAL.AsFloat := 0;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_VALOR_UF_ORIGEM.AsFloat := 0;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_BC_UF_DEST.AsFloat := 0;


    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NF.Post;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NF.Edit;
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryItemNF(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NF.Edit;

    // Copiar Query para Auditar
    QryItemNFAnterior := TFDQuery.Create(nil);
    QryItemNFAnterior.Connection := DMBase.fdconBase;
    QryItemNFAnterior.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
    QryItemNFAnterior.Close;
    QryItemNFAnterior.SQL.Clear;
    QryItemNFAnterior.SQL.Text := DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NF.SQL.Text;
    QryItemNFAnterior.ParamByName('pvnf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryItemNFAnterior.ParamByName('pvnf_pedido_venda').AsInteger := pAbertura.pInteger01;
    QryItemNFAnterior.ParamByName('pvnf_sequencia').AsInteger := pAbertura.pInteger02;
    QryItemNFAnterior.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C')  then
  begin
    // 1 - Abrir o dataset
    AbrirQueryItemNF(pAbertura);
  end;
end;

procedure FinalizarCadastroItemNF(Botao, Acao: string);
var
  mensagem: string;
  vPedidoID, vDescPedido: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vPedidoID   := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsString;
    vDescPedido := Copy('Item: ' + DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_PRODUTO.AsString + ' - ' + UClassProduto.RetornarDadosProduto(DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_PRODUTO.AsInteger).PrdDescricao,01,100);
    if (Acao = 'I') or (Acao = 'V') or (Acao = 'A')then
    begin
      // Gravar Pedido
      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NF.State in [dsEdit, dsInsert]) then
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NF.Post;
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir item pedido
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NF.Delete;

    end;
    // Auditar se Estiver Alterando Pedido e Ação do Item for diferente de Visualizar
    if (vAcaoManutencao = 'A') and (Acao <> 'V') then
    begin
      QryItemNovo := DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NF;
      UClassAuditoria.AuditarQuery('TB_PEDIDO_VENDA', 'PEDIDO VENDA ITEM NF', vPedidoID, vDescPedido, Acao, getNow, QryItemNFAnterior, QryItemNFNovo, DMPedidoVenda.fdtrnsPedidoVenda, TGlobal.GetInstance.UsuId);
    end;
  end;
  if (Botao = 'CAN') then
  begin
    if (Acao = 'I') then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NF.Delete;

    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NF.State in [dsEdit, dsInsert]) then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NF.Cancel;
  end;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NF.Close;
end;

procedure TributosComercio(pNatOp: TNaturezaOperacao; pProduto: TProduto; pUFDest, pRegime: String);
var
  vObjEstado: TEstado;
begin
  // Tributação
  if (tglobal.GetInstance.EmpCrt = 1) then
  begin
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_CSOSN.AsString := pProduto.PrdProdTributo.PrdtIcmsCsosn;
    // Buscar CFOP
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_CFOP.AsString := UClassCFOP.RetornarCFOP(pNatOp, pProduto, pUFDest);

    if (StrToIntDef(pProduto.PrdProdTributo.PrdtIcmsCsosn, 0) in [201, 202, 203])  or (StrToIntDef(pProduto.PrdProdTributo.PrdtIcmsCsosn, 0) = 900) then
    begin
      vObjEstado := UClassCidade.RetornaDadosEstado(0, pUFDest);
      try
        if (vObjEstado.EstICMSAliq > 0) then
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ALIQ.AsFloat    := vObjEstado.EstICMSAliq
        else
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ALIQ.AsFloat    := pProduto.PrdProdTributo.PrdtIcmsStAliq;

        if (pRegime = 'C') then
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_FCP_ST_ALIQ.AsFloat  := pProduto.PrdProdTributo.PrdtFCPSTAliq
        else
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_FCP_ST_ALIQ.AsFloat  := 0;

        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_MVA.AsFloat       := pProduto.PrdProdTributo.PrdtIcmsMVA;
      finally
        FreeAndNil(vObjEstado);
      end;
    end;
  end
  else
  begin
    if (pProduto.PrdNCM <> EmptyStr) then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_NCM.AsString            := pProduto.PrdNCM;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_CFOP.AsString             := UClassCFOP.RetornarCFOP(pNatOp, pProduto, pUFDest);
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_CST.AsString         := pProduto.PrdProdTributo.PrdtIcmsCst;

    // Erro se não houver CST
    if (pProduto.PrdProdTributo.PrdtIcmsCst = EmptyStr) and (tglobal.GetInstance.EmpCrt <> 1) then
      raise Exception.Create('Produto: ' + IntToStr(pProduto.PrdID) + ' - ' + pProduto.PrdDescricao + sLineBreak +
                             'não possui CST cadastrada.');

    // ICMS
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ORIGEM.AsString      := pProduto.PrdProdTributo.PrdtIcmsOrigem;

    // FCP
    if (pRegime = 'C') then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_FCP_ICMS_ALIQ.AsFloat := pProduto.PrdProdTributo.PrdtFCPAliq
    else
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_FCP_ICMS_ALIQ.AsFloat := 0;

    // Tributados
    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_CST.AsInteger in [00, 10, 20, 70, 90]) then
    begin
      if (pUFDest <> TGlobal.GetInstance.EstSigla) then
      begin
        // Se calcula FCI
        vObjEstado := UClassCidade.RetornaDadosEstado(0, pUFDest);
        try
          if (StrToIntDef(pProduto.PrdProdTributo.PrdtIcmsOrigem, 0) in [1, 2, 3, 8]) then
          begin
            DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ALIQ.AsFloat    := 4;
          end
          else
          begin
            if (vObjEstado.EstICMSAliq > 0) then
              DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ALIQ.AsFloat    := vObjEstado.EstICMSAliq
            else
              DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ALIQ.AsFloat    := pProduto.PrdProdTributo.PrdtIcmsAliq;
          end;
          if (pRegime = 'C') and (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_FCP_ICMS_ALIQ.AsFloat > 0) then
          begin
            DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_FCP_ICMS_ALIQ.AsFloat := vObjEstado.EstFCPAliq;
            // Importante pasa aliquota FCP ST ser a do cadastro de ESTADO
            pProduto.PrdProdTributo.PrdtFCPSTAliq := vObjEstado.EstFCPAliq;
          end;
        finally
          FreeAndNil(vObjEstado);
        end;
      end
      else
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ALIQ.AsFloat    := pProduto.PrdProdTributo.PrdtIcmsAliq;

      // Só tem Reducao de BC se for cst 20 ou 70
      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_CST.AsInteger in [20, 70]) then
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_RED_BC.AsFloat     := pProduto.PrdProdTributo.PrdtIcmsRedBC;

      // Só tem aliquota de ST se for cst 10 ou 70
      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_CST.AsInteger in [10, 70]) then
      begin
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ST_ALIQ.AsFloat  := pProduto.PrdProdTributo.PrdtIcmsStAliq;
        if (pRegime = 'C') then
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_ALIQ.AsFloat  := pProduto.PrdProdTributo.PrdtFCPSTAliq
        else
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_ALIQ.AsFloat  := 0;
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_MVA.AsFloat         := pProduto.PrdProdTributo.PrdtIcmsMVA;
        if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_CST.AsInteger in [70]) then
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ST_RED_BC.AsFloat := pProduto.PrdProdTributo.PrdtIcmsStRedBC;
      end;
    end;
  end;
end;


procedure TributosIndustria(pObjNCMTributacao: TNCMTributo; pProduto: TProduto; pRegime: String);
begin
  if (tglobal.GetInstance.EmpCrt = 1) then
  begin
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_CSOSN.AsString  := pObjNCMTributacao.NcmtIcmsCsosn;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_CFOP.AsString        := pObjNCMTributacao.NcmtCfop;

    if (StrToIntDef(pObjNCMTributacao.NcmtIcmsCsosn, 0) in [201, 202, 203]) or (StrToIntDef(pObjNCMTributacao.NcmtIcmsCsosn, 0) = 900) then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ALIQ.AsFloat    := pObjNCMTributacao.NcmtIcmsStAliq;
      if (pRegime = 'C') then
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_FCP_ST_ALIQ.AsFloat  := pObjNCMTributacao.NcmtFCPStAliq
      else
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_FCP_ST_ALIQ.AsFloat  := 0;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ST_ALIQ.AsFloat := pObjNCMTributacao.NcmtIcmsStAliq;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_MVA.AsFloat     := pObjNCMTributacao.NcmtIcmsSTMVA;
    end;
  end
  else
  begin
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_CST.AsString    := pObjNCMTributacao.NcmtIcmsCst;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_CFOP.AsString        := pObjNCMTributacao.NcmtCfop;
    // Tributados
    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_CST.AsInteger in [00, 10, 20, 70, 90]) then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ALIQ.AsFloat    := pObjNCMTributacao.NcmtIcmsAliq;

      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_CST.AsInteger in [20, 70, 90]) then
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_RED_BC.AsFloat     := pObjNCMTributacao.NcmtIcmsRedBc;
      // dentro do estado Só tem aliquota de ST se for cst 10 ou 70
      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_CST.AsInteger in [10, 70, 90]) then
      begin
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ST_ALIQ.AsFloat := pObjNCMTributacao.NcmtIcmsStAliq;
        if (pRegime = 'C') then
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_FCP_ST_ALIQ.AsFloat  := pObjNCMTributacao.NcmtFCPStAliq
        else
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_FCP_ST_ALIQ.AsFloat  := 0;

        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_MVA.AsFloat     := pObjNCMTributacao.NcmtIcmsStMva;
        if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_CST.AsInteger in [70, 90]) then
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ST_RED_BC.AsFloat     := pObjNCMTributacao.NcmtIcmsStRedBc;
      end;
      // Recebe Aliq FCP
      if (pRegime = 'C') then
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_FCP_ICMS_ALIQ.AsFloat := pObjNCMTributacao.NcmtFCPAliq
      else
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_FCP_ICMS_ALIQ.AsFloat := 0;
    end;
    if not(DMPedidoVenda.fdmtbMSG_FISCAIS.Active) then
      DMPedidoVenda.fdmtbMSG_FISCAIS.Open;
    // Adicionar Mensagens Fiscais
    if not(DMPedidoVenda.fdmtbMSG_FISCAIS.Locate('MSG_ID', pObjNCMTributacao.NcmtMsg.NMsgId, [])) then
    begin
      //o q acontece se existir
      DMPedidoVenda.fdmtbMSG_FISCAIS.Insert;
      DMPedidoVenda.fdmtbMSG_FISCAISMSG_ID.AsInteger      := pObjNCMTributacao.NcmtMsg.NMsgId;
      DMPedidoVenda.fdmtbMSG_FISCAISMSG_MENSAGEM.AsString := pObjNCMTributacao.NcmtMsg.NMsgMensagem;
      DMPedidoVenda.fdmtbMSG_FISCAIS.Post;
    end;
  end;
end;

procedure CarregarTributacao(pAcao: string; pProduto: TProduto);
var
  vObjNCMTributacao: TNCMTributo;
  vObjCliente: TCliente;
  vObjNatOp: TNaturezaOperacao;
  vUFDestinatario, vTipoProd, vRegime: string;
  vGrupoTrib, vEstadoID: Integer;
  vObjEstado: TEstado;
begin
  DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_NCM.AsString               := pProduto.PrdNCM;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_CST.AsString          := pProduto.PrdProdTributo.PrdtIcmsCst;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_CEST.AsString              := pProduto.PrdProdTributo.PrdtCEST;


  vObjNatOp := UClassNaturezaOperacao.RetornarDadosNatOp(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NATUREZA_OPERACAO.AsInteger);
  try
    try
      vObjCliente := UClassCliente.RetornarDadosCliente(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CLIENTE.AsInteger);
      vUFDestinatario := vObjCliente.CliCidade.CidUF;
      vEstadoID := vObjCliente.CliCidade.CidEstado;
      vRegime := vObjCliente.CliRegime;
    finally
      FreeAndNil(vObjCliente);
    end;

    // Impostos do produto
    // ICMS
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ORIGEM.AsString := pProduto.PrdProdTributo.PrdtIcmsOrigem;

     // Buscar CFOP
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_CFOP.AsString := UClassCFOP.RetornarCFOP(vObjNatOp, pProduto, vUFDestinatario);

    // Se pedido não tributa ICMS
    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TRIBUTA_ICMS.AsString = 'N') then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_CST.AsString    := '51';
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ALIQ.AsFloat    := 0;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_VALOR.AsFloat    := 0;
    end
    else
    begin
      if (pProduto.PrdProdTributo.PrdtTipoProduto = '00') then
        vTipoProd := 'C'
      else
      if (pProduto.PrdProdTributo.PrdtTipoProduto = '04') then
        vTipoProd := 'I'
      else
        vTipoProd := 'T';

      vGrupoTrib := pProduto.PrdProdTributo.PrdtGrupoTrib;
      if (vGrupoTrib > 0) then
      begin
         // Buscar tributação do ncm
        // Tributação por Regime Dest e tipo Produto Especifico
        vObjNCMTributacao := UClassNCMGrupo.RetornarDadosTributo(vGrupoTrib, vObjNatOp.NopCfopGrupo, DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_NCM.AsString, vUFDestinatario, vRegime, vTipoProd);
        // Tributação por Regime Dest especico e todos tipo Produto
        if (vObjNCMTributacao.NcmtNcm = EmptyStr) then
          vObjNCMTributacao := UClassNCMGrupo.RetornarDadosTributo(vGrupoTrib, vObjNatOp.NopCfopGrupo, DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_NCM.AsString, vUFDestinatario, vRegime, 'T');
        // Tributação por todos Regime Dest e tipo Produto especico
        if (vObjNCMTributacao.NcmtNcm = EmptyStr) then
          vObjNCMTributacao := UClassNCMGrupo.RetornarDadosTributo(vGrupoTrib, vObjNatOp.NopCfopGrupo, DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_NCM.AsString, vUFDestinatario, 'T', vTipoProd);
        // Tributação por todos Regime Dest e todos Produto especico
        if (vObjNCMTributacao.NcmtNcm = EmptyStr) then
          vObjNCMTributacao := UClassNCMGrupo.RetornarDadosTributo(vGrupoTrib, vObjNatOp.NopCfopGrupo, DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_NCM.AsString, vUFDestinatario);
      end;
      try
        if Assigned(vObjNCMTributacao) then
        begin
          // Não existe Tributação cadastrada
          if (vObjNCMTributacao.NcmtNcm = EmptyStr) then
            raise Exception.Create('Não existe tributação cadastrada para esta Operação ' + sLineBreak +
                                 'PRODUTO: ' + DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PRODUTO.AsString + ' - ' + DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCRICAO.AsString + sLineBreak +
                                 'NCM: ' + DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_NCM.AsString + sLineBreak +
                                 'UF: ' + vUFDestinatario);
          UClassPedidoVenda.TributosIndustria(vObjNCMTributacao, pProduto, vRegime)
        end
        else
          UClassPedidoVenda.TributosComercio(vObjNatOp, pProduto, vUFDestinatario, vRegime);
      finally
        if Assigned(vObjNCMTributacao) then
          FreeAndNil(vObjNCMTributacao);
      end;
    end;
  finally
    FreeAndNil(vObjNatOp);
  end;

  // IPI
  if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TRIBUTA_IPI.AsString = 'N') then
  begin
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_IPI_CST.AsString    := '55';
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_IPI_ENQ.AsString    := '122';
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_IPI_ALIQ.AsFloat    := 0;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_IPI_VALOR.AsFloat   := 0;
  end
  else
  begin
    if (Copy(pProduto.PrdProdTributo.PrdtIpiCst, 01, 01) = '0') then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_IPI_CST.AsString :=  '5' + Copy(pProduto.PrdProdTributo.PrdtIpiCst, 02, 01)
    else
    if (Copy(pProduto.PrdProdTributo.PrdtIpiCst, 01, 01) = '4') then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_IPI_CST.AsString :=  '9' + Copy(pProduto.PrdProdTributo.PrdtIpiCst, 02, 01)
    else
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_IPI_CST.AsString :=  pProduto.PrdProdTributo.PrdtIpiCst;

    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_IPI_ALIQ.AsCurrency := pProduto.PrdProdTributo.PrdtIpiAliq;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_IPI_ENQ.AsString := pProduto.PrdProdTributo.PrdtIpiEnq;
  end;
  // PIS
  DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_PIS_CST.AsString := pProduto.PrdProdTributo.PrdtPisCstSai;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_PIS_ALIQ.AsCurrency := pProduto.PrdProdTributo.PrdtPisAliqSai;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_PIS_NAT_REC.AsString :=  pProduto.PrdProdTributo.PrdtPisNat;

  // CONFINS
  DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_CONFINS_CST.AsString := pProduto.PrdProdTributo.PrdtConfinsCstSai;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_CONFINS_ALIQ.AsCurrency := pProduto.PrdProdTributo.PrdtConfinsAliqSai;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_CONFINS_NAT_REC.AsString :=  pProduto.PrdProdTributo.PrdtConfinsNat;

  // Se For operação Inter Estadual
  if (vUFDestinatario <> TGlobal.GetInstance.EstSigla) and (vRegime = 'C')
    and (((tglobal.GetInstance.EmpCrt = 1) and (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_CST.AsString <> '41')) or
         ((tglobal.GetInstance.EmpCrt <> 1) and (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_CSOSN.AsString <> '300'))) then
  begin
    vObjEstado := UClassCidade.RetornaDadosEstado(vEstadoID);
    try
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_PARTILHA.AsCurrency      := TGlobal.GetInstance.EmpnICMSPartilhaUfDest;
      // Se tiver Aliquota de ICMS usa ela na Aliquota InterEstadual, se não pega a do cadastro de Estado
      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ALIQ.AsCurrency > 0) then
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ALIQ_INTER.AsCurrency  := DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ALIQ.AsCurrency
      else
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ALIQ_INTER.AsCurrency  := vObjEstado.EstICMSAliq;

      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ALIQ_UF_DEST.AsCurrency  := vObjEstado.EstICMSAliqConsFinal;

      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_FCP_ALIQ.AsCurrency  := DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_FCP_ICMS_ALIQ.AsCurrency;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_FCP_ICMS_ALIQ.AsCurrency := 0;
    finally
      FreeAndNil(vObjEstado);
    end;
  end;

  if (pProduto.PrdProdTributo.PrdtCodigoFCI <> EmptyStr) then
  begin
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_CODIGO_FCI.AsString   := pProduto.PrdProdTributo.PrdtCodigoFCI;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_CONTEUDO_IMPORTACAO.AsCurrency   := pProduto.PrdProdTributo.PrdtConteudoImportacao;
  end;

  UClassPedidoVenda.CalcularValorNotaFiscalItem(pAcao);
end;

procedure CalcularICMSItem();
var
  vBaseICMS: Currency;
begin
  vBaseICMS := TGlobal.GetInstance.Arredondar((DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_VALOR_SUB_TOTAL.AsCurrency
                                                   - DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_VALOR_DESCONTO.AsCurrency
                                                   + DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_VALOR_DESPESAS.AsCurrency), 2);
  // Se não calcula impostos não calcula BC
  DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_BC.AsCurrency := vBaseICMS;
  // Calcular Redução da BC se existir
  if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_RED_BC.AsCurrency > 0) then
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_BC.AsCurrency := (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_BC.AsCurrency - (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_BC.AsCurrency * DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_RED_BC.AsCurrency / 100));


  DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_VALOR.AsCurrency := TGlobal.GetInstance.Arredondar((DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_BC.AsCurrency
                                                                                                      * (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ALIQ.AsCurrency / 100)), 2);

  if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_VALOR.AsCurrency < 0) then
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_VALOR.AsCurrency := 0;

 // Calcular FCP
  if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_FCP_ICMS_ALIQ.AsCurrency = 0) then
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPNNF_FCP_ICMS_BC.AsCurrency := 0
  else
  begin
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPNNF_FCP_ICMS_BC.AsCurrency := DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_BC.AsCurrency;
  end;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_FCP_ICMS_VALOR.AsCurrency := TGlobal.GetInstance.Arredondar((DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPNNF_FCP_ICMS_BC.AsCurrency
                                                                                                       * (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_FCP_ICMS_ALIQ.AsCurrency / 100)), 2);
  if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_FCP_ICMS_VALOR.AsCurrency < 0) then
   DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_FCP_ICMS_VALOR.AsCurrency := 0;
end;

procedure CalcularSTItem();
var
  vBaseICMSST: Currency;
begin
// IPI Compõem base de calculo de ST
  if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ST_ALIQ.AsCurrency > 0) then
    vBaseICMSST := TGlobal.GetInstance.Arredondar((DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_VALOR_SUB_TOTAL.AsCurrency
                                                 - DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_VALOR_DESCONTO.AsCurrency
                                                 + DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_VALOR_DESPESAS.AsCurrency
                                                 + DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_IPI_VALOR.AsCurrency), 2);

  DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ST_BC.AsCurrency := vBaseICMSST + (vBaseICMSST * DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_MVA.AsCurrency / 100);
  // Calcular Redução da BC se existir
  if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ST_RED_BC.AsCurrency > 0) then
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ST_BC.AsCurrency := (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ST_BC.AsCurrency - (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ST_BC.AsCurrency * DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ST_RED_BC.AsCurrency / 100));


  // Calcular ST ((SubTotal * Aliquota ICMS ST / 100)-
  DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ST_VALOR.AsFloat := TGlobal.GetInstance.Arredondar((DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ST_BC.AsFloat
                                                                        * (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ST_ALIQ.AsFloat / 100))
                                                                        - DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_VALOR.AsCurrency, 2);

  if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ST_VALOR.AsCurrency < 0) then
   DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ST_VALOR.AsCurrency := 0;

  // Calcular FCP ST
  if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_FCP_ST_ALIQ.AsCurrency = 0) then
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_FCP_ST_BC.AsCurrency := 0
  else
  begin
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_FCP_ST_BC.AsCurrency := DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ST_BC.AsCurrency;
  end;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_FCP_ST_VALOR.AsCurrency := TGlobal.GetInstance.Arredondar((DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_FCP_ST_BC.AsCurrency
                                                                                                       * (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_FCP_ST_ALIQ.AsCurrency / 100))
                                                                                                       - DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_FCP_VALOR.AsCurrency, 2);
  if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_FCP_ST_VALOR.AsCurrency < 0) then
   DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_FCP_ST_VALOR.AsCurrency := 0;

  // Alíquota suportada pelo Consumidor Final (Aliquota ST * Aliq FCP ST)
  DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_PERC_ST.AsCurrency :=DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ST_ALIQ.AsCurrency
                                                                      + DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_FCP_ST_ALIQ.AsCurrency;
end;

procedure CalcularPIS;
begin
  // Calcular PIS ((SubTotal + Outras Despezas) * (Aliquota PIS / 100))
  if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_PIS_ALIQ.AsCurrency = 0) then
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_PIS_BC.AsCurrency := 0
  else
  begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_PIS_BC.AsCurrency := TGlobal.GetInstance.Arredondar((DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_VALOR_SUB_TOTAL.AsCurrency
                                                                                                       - DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_VALOR_DESCONTO.AsCurrency
                                                                                                       + DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_VALOR_DESPESAS.AsCurrency), 2);
  end;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_PIS_VALOR.AsCurrency := TGlobal.GetInstance.Arredondar((DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_PIS_BC.AsCurrency
                                                                                                       * (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_PIS_ALIQ.AsCurrency / 100)), 2);

end;

procedure CalcularCOFINS;
begin
  // Calcular COFINS ((SubTotal + Outras Despezas) * (Aliquota COFINS / 100))
  if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_CONFINS_ALIQ.AsCurrency = 0) then
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_CONFINS_BC.AsCurrency := 0
  else
  begin
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_CONFINS_BC.AsCurrency :=  TGlobal.GetInstance.Arredondar((DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_VALOR_SUB_TOTAL.AsCurrency
                                                                                                       - DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_VALOR_DESCONTO.AsCurrency
                                                                                                       + DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_VALOR_DESPESAS.AsCurrency), 2);
  end;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_CONFINS_VALOR.AsCurrency := TGlobal.GetInstance.Arredondar((DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_CONFINS_BC.AsCurrency
                                                                                                           * (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_CONFINS_ALIQ.AsCurrency / 100)), 2);



end;

procedure CalcularPartilhaICMS;
begin
  // Calcular Partilha de ICMS em operações para consumidor Final não contrinbuinte
  if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_PARTILHA.AsCurrency > 0) then
  begin
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_BC_UF_DEST.AsCurrency := TGlobal.GetInstance.Arredondar((DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_VALOR_SUB_TOTAL.AsCurrency
                                                                                - DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_VALOR_DESCONTO.AsCurrency
                                                                                + DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_VALOR_DESPESAS.AsCurrency), 2);

    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_FCP_BC.AsCurrency := DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_BC_UF_DEST.AsCurrency;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_FCP_VALOR.AsCurrency :=  TGlobal.GetInstance.Arredondar((DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_BC_UF_DEST.AsCurrency
                                                                                                            * (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_FCP_ALIQ.AsCurrency / 100)), 2);

    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ALIQ_UF_DEST.AsCurrency > DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ALIQ.AsCurrency) then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_VALOR_DIFAL.AsCurrency :=  TGlobal.GetInstance.Arredondar((DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_BC_UF_DEST.AsCurrency
                                                                                                            * ((DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ALIQ_UF_DEST.AsCurrency - DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ALIQ_INTER.AsCurrency) / 100)), 2)
    else
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_VALOR_DIFAL.AsCurrency :=  0;

    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_VALOR_DIFAL.AsCurrency > 0) then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_VALOR_UF_ORIGEM.AsCurrency := TGlobal.GetInstance.Arredondar((DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_VALOR_DIFAL.AsCurrency
                                                                                                            * ((100 - DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_PARTILHA.AsCurrency) / 100)), 2);
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_VALOR_UF_DEST.AsCurrency := TGlobal.GetInstance.Arredondar((DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_VALOR_DIFAL.AsCurrency
                                                                                                            * ((DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_PARTILHA.AsCurrency) / 100)), 2)
    end;
  end
  else
  begin
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ALIQ_UF_DEST.AsCurrency :=  0;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_FCP_ALIQ.AsCurrency  :=  0;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_FCP_VALOR.AsCurrency :=  0;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_VALOR_DIFAL.AsCurrency :=  0;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_VALOR_UF_ORIGEM.AsCurrency :=  0;
  end;
end;

procedure CalcularValorNotaFiscalItem(Acao: string);
var
  vBaseICMS: Currency; // Variavel para armazenar BC ICMS Sem redução para Calculo de ST
begin
  if ((Acao = 'I') or (Acao = 'A')) then
  begin
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_QUANTIDADE.AsFloat     := DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsFloat;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_VALOR_DESPESAS.AsFloat := DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESP_ACESSORIA.AsFloat;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_VALOR_UNITARIO.AsFloat := ((DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO.AsFloat * DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_AJUSTE.AsFloat / 100)
                                                                           + ((DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_ACRESCIMO.AsFloat + DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_ACRESC_RATEADO.AsFloat)
                                                                              / DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_QUANTIDADE.AsFloat));

    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ACRESC_DESC_NF.AsString = 'R') then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_VALOR_UNITARIO.AsFloat := (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_VALOR_UNITARIO.AsFloat
                                                                               - (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_DESCONTO.AsFloat / DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_QUANTIDADE.AsFloat));
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_VALOR_DESCONTO.AsFloat := DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESC_RATEADO.AsFloat
    end
    else
    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ACRESC_DESC_NF.AsString = 'T') then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_VALOR_DESCONTO.AsFloat := (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_DESCONTO.AsFloat
                                                                                + DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESC_RATEADO.AsFloat);
    end
    else
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_VALOR_DESCONTO.AsFloat := 0;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_VALOR_UNITARIO.AsFloat := (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_VALOR_UNITARIO.AsFloat
                                                                                - (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_DESCONTO.AsFloat
                                                                                + DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESC_RATEADO.AsFloat)
                                                                                 / DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_QUANTIDADE.AsFloat);
    end;

    // Calcular Valor Produtos ou SubTotal (Qtde * Unitário)
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_VALOR_SUB_TOTAL.AsCurrency := TGlobal.GetInstance.Arredondar((DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_QUANTIDADE.AsFloat * DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_VALOR_UNITARIO.AsFloat), 2);

    // Calcular IPI  (SubTotal * AliquotaIPI / 100)
    // IPI
    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TRIBUTA_IPI.AsString = 'N') then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_IPI_CST.AsString    := '55';
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_IPI_ENQ.AsString    := '122';
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_IPI_ALIQ.AsFloat    := 0;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_IPI_VALOR.AsFloat   := 0;
    end
    else
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_IPI_BC.AsCurrency := DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_VALOR_SUB_TOTAL.AsCurrency;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_IPI_VALOR.AsCurrency := TGlobal.GetInstance.Arredondar((DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_IPI_BC.AsCurrency
                                                                                                           * (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_IPI_ALIQ.AsCurrency / 100)), 2);

    end;

    // Se pedido não tributa ICMS
    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TRIBUTA_ICMS.AsString = 'N') then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_CST.AsString    := '51';
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_BC.AsCurrency := 0;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ALIQ.AsCurrency := 0;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_VALOR.AsCurrency := 0;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_RED_BC.AsCurrency := 0;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ST_BC.AsCurrency := 0;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ST_ALIQ.AsCurrency := 0;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ST_VALOR.AsCurrency := 0;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ST_RED_BC.AsCurrency := 0;
    end
    else
    begin
      // Se Empresa for CRT <> 1 - Simples Nacional e CST for [00, 10, 20, 70]
      // Calcular ICMS ((SubTotal + Outras Despezas) * (Aliquota ICMS / 100))
      if (TGlobal.GetInstance.EmpCrt <> 1) then
      begin
        if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_CST.AsInteger in [00, 10, 20, 70, 90]) then
        begin
          // Calcular ICMS
          UClassPedidoVenda.CalcularICMSItem();
          // Calcula ST
          if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_CST.AsInteger in [10, 70, 90]) then
            UClassPedidoVenda.CalcularSTItem();
        end
        else
        if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_CST.AsInteger = 30) then
        begin
          // Calcula ST
          UClassPedidoVenda.CalcularSTItem();
        end
        else
        begin
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_BC.AsCurrency := 0;
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ALIQ.AsCurrency := 0;
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_VALOR.AsCurrency := 0;
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_RED_BC.AsCurrency := 0;
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ST_BC.AsCurrency := 0;
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ST_ALIQ.AsCurrency := 0;
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ST_VALOR.AsCurrency := 0;
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ST_RED_BC.AsCurrency := 0;
        end;
      end
      else  // Se Empresa for CRT = 1 - Simples Nacional e Calcula ST
      if (TGlobal.GetInstance.EmpCrt = 1) then
      begin
        // Se CSOCN 900 calcula ICMS
        if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_CSOSN.AsString = '900') then
        begin
          // Calcular ICMS
          UClassPedidoVenda.CalcularICMSItem();
          // Calcula ST
          UClassPedidoVenda.CalcularSTItem();
        end
        else
        if (StrToIntDef(DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_CSOSN.AsString, 0)  in [201, 202, 203]) then
          UClassPedidoVenda.CalcularSTItem()
        else
        begin
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_BC.AsCurrency := 0;
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ALIQ.AsCurrency := 0;
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_VALOR.AsCurrency := 0;
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_RED_BC.AsCurrency := 0;
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ST_BC.AsCurrency := 0;
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ST_ALIQ.AsCurrency := 0;
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ST_VALOR.AsCurrency := 0;
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ST_RED_BC.AsCurrency := 0;
        end;
      end;
    end;

    // Partilha ICMS
    UClassPedidoVenda.CalcularPartilhaICMS;
    // PIS
    UClassPedidoVenda.CalcularPIS;
    // COFINS
    UClassPedidoVenda.CalcularCOFINS;

    // Soma dos Impostos do Item (ICMS + ST + IPI)
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_VALOR_IMPOSTOS.AsCurrency := TGlobal.GetInstance.Arredondar((DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ST_VALOR.AsCurrency
                                                                                                               + DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_IPI_VALOR.AsCurrency), 2);
    // Total Item (SubItem + IPI + ST - Desconto + Outras Despezas)
//    vBaseICMS
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_VALOR_TOTAL.AsCurrency := TGlobal.GetInstance.Arredondar((DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_VALOR_SUB_TOTAL.AsCurrency
                                                                                                              + DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_IPI_VALOR.AsCurrency
                                                                                                              + DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ST_VALOR.AsCurrency
                                                                                                              + DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_FCP_ST_VALOR.AsCurrency
                                                                                                              - DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_VALOR_DESCONTO.AsCurrency
                                                                                                              + DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_VALOR_DESPESAS.AsCurrency), 2);
    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.Active) then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_TOTAL_NF.AsCurrency     := DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_VALOR_TOTAL.AsCurrency;
  end;
end;

// Grade
procedure AbrirQueryListaGradesItem(pAberturaItem : TParametro);
begin
  // Abrir Query Pedido Itens
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADE.Close;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADE.ParamByName('pevg_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADE.ParamByName('pevg_pedido').AsInteger := pAberturaItem.pInteger01;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADE.ParamByName('pevg_item').AsInteger := pAberturaItem.pInteger02;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADE.Open();
end;

procedure FecharQueryListaGradesItem();
begin
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADE.Close;
end;

procedure AbrirQueryListaGrades(pAbertura: TParametro);
begin
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_GRADE.Close;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_GRADE.ParamByName('pevg_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_GRADE.ParamByName('pevg_pedido').AsInteger := pAbertura.pInteger01;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_GRADE.Open();
end;

procedure FecharQueryListaGrades();
begin
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_GRADE.Close;
end;

procedure AbrirPesquisaGrades();
var
  vValorProdutoTabela: Currency;
  vPedidoItemGrade: TPedidoItemGrade;
begin
  UClassGrade.AbrirQueryPesquisaProdutoGrade(DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PRODUTO.AsInteger);
  try
    DMProduto.fdqryPESQUISA_PRODUTO_GRADE.First;
    DMPedidoVenda.fdmtbPRODUTO_GRADE.Open;
    while not(DMProduto.fdqryPESQUISA_PRODUTO_GRADE.Eof) do
    begin
      DMPedidoVenda.fdmtbPRODUTO_GRADE.Insert;
      DMPedidoVenda.fdmtbPRODUTO_GRADEPRDG_GRADE.AsInteger       := DMProduto.fdqryPESQUISA_PRODUTO_GRADEPRDG_GRADE.AsInteger;
      DMPedidoVenda.fdmtbPRODUTO_GRADEPRDG_DESCRICAO.AsString    := DMProduto.fdqryPESQUISA_PRODUTO_GRADEGRA_DESCRICAO.AsString;
      DMPedidoVenda.fdmtbPRODUTO_GRADEPRDG_REFERENCIA.AsString   := DMProduto.fdqryPESQUISA_PRODUTO_GRADEPRDG_REFERENCIA.AsString;

      vPedidoItemGrade := UClassPedidoVenda.RetornarItemGrade(DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PEDIDO_VENDA.AsInteger,
                                                             DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_SEQUENCIA.AsInteger,
                                                             DMPedidoVenda.fdmtbPRODUTO_GRADEPRDG_GRADE.AsInteger);
      try
        // Se grade já existir no Item
        if (vPedidoItemGrade.PevgPedidoItem > 0) then
        begin
          DMPedidoVenda.fdmtbPRODUTO_GRADEPRDG_PRECO_VENDA.AsCurrency := vPedidoItemGrade.PevgPrecoVenda;
          DMPedidoVenda.fdmtbPRODUTO_GRADEPRDG_QUANTIDADE.AsCurrency  := vPedidoItemGrade.PevgQuantidade;
          DMPedidoVenda.fdmtbPRODUTO_GRADEPRDG_OBS.AsString           := vPedidoItemGrade.PevgObs;
        end
        else // Se não existir calcula Valor produto de acordo com tabela de preço
        begin
          DMPedidoVenda.fdmtbPRODUTO_GRADEPRDG_PRECO_VENDA.AsCurrency := DMProduto.fdqryPESQUISA_PRODUTO_GRADEPRDG_PRECO_VENDA.AsCurrency;
          if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TABELA_PRECO.AsInteger > 0) then
          begin
            vValorProdutoTabela := UClassTabelaPreco.RetornarValorProdutoTabela(DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TABELA_PRECO.AsInteger, DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PRODUTO.AsInteger);
            if (vValorProdutoTabela > 0) then
              DMPedidoVenda.fdmtbPRODUTO_GRADEPRDG_PRECO_VENDA.AsCurrency := vValorProdutoTabela
            else
            begin
              if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_TABELA_PRECO.AsString = 'A') then
                DMPedidoVenda.fdmtbPRODUTO_GRADEPRDG_PRECO_VENDA.AsCurrency := (DMPedidoVenda.fdmtbPRODUTO_GRADEPRDG_PRECO_VENDA.AsCurrency
                                          + (DMPedidoVenda.fdmtbPRODUTO_GRADEPRDG_PRECO_VENDA.AsCurrency
                                          * (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TABELA_PRECO_DESC_ACRE.AsFloat / 100)))
              else
                DMPedidoVenda.fdmtbPRODUTO_GRADEPRDG_PRECO_VENDA.AsCurrency := (DMPedidoVenda.fdmtbPRODUTO_GRADEPRDG_PRECO_VENDA.AsCurrency
                                          - (DMPedidoVenda.fdmtbPRODUTO_GRADEPRDG_PRECO_VENDA.AsCurrency
                                          * (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TABELA_PRECO_DESC_ACRE.AsFloat / 100)));
            end;
          end;
        end;
      finally
        FreeAndNil(vPedidoItemGrade);
      end;
      DMPedidoVenda.fdmtbPRODUTO_GRADE.Post;
      DMProduto.fdqryPESQUISA_PRODUTO_GRADE.Next;
    end;
  finally
    DMPedidoVenda.fdmtbPRODUTO_GRADE.First;
    UClassGrade.FecharQueryPesquisaProduto;
  end;
end;

procedure FecharPesquisaGrades();
begin
  DMPedidoVenda.fdmtbPRODUTO_GRADE.Close;
end;

function SequencialPedidoItensGrade(pPedido, pItem: Integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_pedido_venda_item_grade.pevg_sequencia), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_pedido_venda_item_grade                                                   ');
    Query.SQL.Add('where                                                                             ');
    Query.SQL.Add('  (tb_pedido_venda_item_grade.pevg_empresa = :pevg_empresa) and                   ');
    Query.SQL.Add('  (tb_pedido_venda_item_grade.pevg_pedido_venda = :pevg_pedido_venda) and         ');
    Query.SQL.Add('  (tb_pedido_venda_item_grade.pevg_pedido_venda_item = :pevg_pedido_venda_item)             ');
    Query.ParamByName('pevg_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pevg_pedido_venda').AsInteger := pPedido;
    Query.ParamByName('pevg_pedido_venda_item').AsInteger := pItem;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

function RetornaQtdeGrade(pPedido, pItem, pGrade: Integer): Currency;
var
  Query: TFDQuery;
  Qtde: Currency;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select coalesce(tb_pedido_venda_item_grade.pevg_quantidade, 0) as qtde               ');
    Query.SQL.Add(' from tb_pedido_venda_item_grade                                                      ');
    Query.SQL.Add(' where                                                                                ');
    Query.SQL.Add('   (tb_pedido_venda_item_grade.pevg_empresa = :pevg_empresa) and                      ');
    Query.SQL.Add('   (tb_pedido_venda_item_grade.pevg_pedido_venda = :pevg_pedido_venda) and            ');
    Query.SQL.Add('   (tb_pedido_venda_item_grade.pevg_pedido_venda_item = :pevg_pedido_venda_item) and  ');
    Query.SQL.Add('   (tb_pedido_venda_item_grade.pevg_grade = :pevg_grade)                              ');

    Query.ParamByName('pevg_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pevg_pedido_venda').AsInteger := pPedido;
    Query.ParamByName('pevg_pedido_venda_item').AsInteger := pItem;
    Query.ParamByName('pevg_grade').AsInteger := pGrade;
    Query.Open;

    Qtde := Query.FieldByName('qtde').AsCurrency;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := Qtde;
end;

function RetornarItemGrade(pPedido, pItem, pGrade: Integer): TPedidoItemGrade;
var
  Query: TFDQuery;
  vPedidoItemGrade: TPedidoItemGrade;
begin
  Query := TFDQuery.Create(nil);
  vPedidoItemGrade := TPedidoItemGrade.Create;
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add('select                                                 ');
    Query.SQL.Add('    tb_pedido_venda_item_grade.pevg_empresa,           ');
    Query.SQL.Add('    tb_pedido_venda_item_grade.pevg_pedido_venda,      ');
    Query.SQL.Add('    tb_pedido_venda_item_grade.pevg_pedido_venda_item, ');
    Query.SQL.Add('    tb_pedido_venda_item_grade.pevg_sequencia,         ');
    Query.SQL.Add('    tb_pedido_venda_item_grade.pevg_grade,             ');
    Query.SQL.Add('    tb_pedido_venda_item_grade.pevg_quantidade,        ');
    Query.SQL.Add('    tb_pedido_venda_item_grade.pevg_preco_venda,       ');
    Query.SQL.Add('    tb_pedido_venda_item_grade.pevg_obs                ');
    Query.SQL.Add('from tb_pedido_venda_item_grade                        ');
    Query.SQL.Add(' where                                                 ');
    Query.SQL.Add('   (tb_pedido_venda_item_grade.pevg_empresa = :pevg_empresa) and                      ');
    Query.SQL.Add('   (tb_pedido_venda_item_grade.pevg_pedido_venda = :pevg_pedido_venda) and            ');
    Query.SQL.Add('   (tb_pedido_venda_item_grade.pevg_pedido_venda_item = :pevg_pedido_venda_item) and  ');
    Query.SQL.Add('   (tb_pedido_venda_item_grade.pevg_grade = :pevg_grade)                              ');

    Query.ParamByName('pevg_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pevg_pedido_venda').AsInteger := pPedido;
    Query.ParamByName('pevg_pedido_venda_item').AsInteger := pItem;
    Query.ParamByName('pevg_grade').AsInteger := pGrade;
    Query.Open;

    if (Query.RecordCount > 0) then
    begin
      vPedidoItemGrade.PevgEmpresa    := Query.FieldByName('pevg_empresa').AsInteger;
      vPedidoItemGrade.PevgPedido     := Query.FieldByName('pevg_pedido_venda').AsInteger;
      vPedidoItemGrade.PevgPedidoItem := Query.FieldByName('pevg_pedido_venda_item').AsInteger;
      vPedidoItemGrade.PevgGrade      := UClassGrade.RetornarDadosGrade(Query.FieldByName('pevg_grade').AsInteger);
      vPedidoItemGrade.PevgQuantidade := Query.FieldByName('pevg_quantidade').AsFloat;
      vPedidoItemGrade.PevgPrecoVenda := Query.FieldByName('pevg_preco_venda').AsCurrency;
      vPedidoItemGrade.PevgObs        := Query.FieldByName('pevg_obs').AsString;
      Query.Next;
    end
    else
      vPedidoItemGrade.PevgPedidoItem := 0;

    Result := vPedidoItemGrade;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure ExcluirGradesPedido(pPedido: Integer; pItem: Integer = 0);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_pedido_venda_item_grade                      ');
    Query.SQL.Add(' where (pevg_empresa = :pevg_empresa)                        ');
    Query.SQL.Add('      and (pevg_pedido_venda = :pevg_pedido_venda)           ');
    if (pItem > 0) then
      Query.SQL.Add('      and (pevg_pedido_venda_item = :pevg_pedido_venda_item) ');
    Query.ParamByName('pevg_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pevg_pedido_venda').AsInteger := pPedido;
    if (pItem > 0) then
      Query.ParamByName('pevg_pedido_venda_item').AsInteger := pItem;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure IncluirGradesItemPedido();
begin
  UClassPedidoVenda.ExcluirGradesPedido(DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PEDIDO_VENDA.AsInteger,
                                        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_SEQUENCIA.AsInteger);

  DMPedidoVenda.fdmtbPRODUTO_GRADE.DisableControls;
  DMPedidoVenda.fdmtbPRODUTO_GRADE.Filter := '(prdg_quantidade > 0)';
  DMPedidoVenda.fdmtbPRODUTO_GRADE.Filtered := True;
  try
    DMPedidoVenda.fdmtbPRODUTO_GRADE.First;
    while not(DMPedidoVenda.fdmtbPRODUTO_GRADE.Eof) do
    begin
      DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADE.Insert;
      DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADEPEVG_EMPRESA.AsInteger           := TGlobal.GetInstance.EmpId;
      DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADEPEVG_PEDIDO_VENDA.AsInteger      := DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PEDIDO_VENDA.AsInteger;
      DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADEPEVG_PEDIDO_VENDA_ITEM.AsInteger := DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_SEQUENCIA.AsInteger;
      DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADEPEVG_SEQUENCIA.AsInteger         := UClassPedidoVenda.SequencialPedidoItensGrade(DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PEDIDO_VENDA.AsInteger, DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_SEQUENCIA.AsInteger);
      DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADEPEVG_GRADE.AsInteger             := DMPedidoVenda.fdmtbPRODUTO_GRADEPRDG_GRADE.AsInteger;
      DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADEPEVG_QUANTIDADE.AsCurrency       := DMPedidoVenda.fdmtbPRODUTO_GRADEPRDG_QUANTIDADE.AsCurrency;
      DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADEPEVG_PRECO_VENDA.AsCurrency      := DMPedidoVenda.fdmtbPRODUTO_GRADEPRDG_PRECO_VENDA.AsCurrency;
      DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADEPEVG_OBS.AsString                := DMPedidoVenda.fdmtbPRODUTO_GRADEPRDG_OBS.AsString;
      DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADE.Post;
      DMPedidoVenda.fdmtbPRODUTO_GRADE.Next;
    end;
  finally
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADE.First;
    DMPedidoVenda.fdmtbPRODUTO_GRADE.Filtered := False;
    DMPedidoVenda.fdmtbPRODUTO_GRADE.EnableControls;
  end;
end;

procedure CalcularValorItemGrade(pAcao: String);
var
  vValorTotal, vQtde, vPartGrade: Currency;
  registro: integer;
begin
  if (pAcao = 'I') or (pAcao = 'A') then
  begin
    if (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADE.State in [dsEdit]) then
      DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADE.Post;
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADE.Refresh;

    vQtde := 0;
    vValorTotal := 0;
    registro := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADEPEVG_SEQUENCIA.AsInteger;
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADE.DisableControls;
    try
      // Calcular Qtde e Unitario medio de acordo com grades do Item
      DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADE.First;
      while not(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADE.Eof) do
      begin
        if (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADEPEVG_QUANTIDADE.AsCurrency > 0) then
        begin
          vQtde := vQtde + DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADEPEVG_QUANTIDADE.AsCurrency;

          vValorTotal := vValorTotal + (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADEPEVG_QUANTIDADE.AsCurrency
                                     * DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADEPEVG_PRECO_VENDA.AsCurrency);
        end;
        DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADE.Next;
      end;

      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsCurrency := vQtde;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO.AsCurrency := vValorTotal / vQtde;

      UClassPedidoVenda.CalcularValorPedidoItem(pAcao);

      // Atualizar valores nas Grades do Item
      DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADE.First;
      while not(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADE.Eof) do
      begin
        if (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADEPEVG_QUANTIDADE.AsCurrency > 0) then
        begin
          DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADE.Edit;
          DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADEPEVG_SUB_TOTAL.AsCurrency := (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADEPEVG_QUANTIDADE.AsCurrency
                                                                                      * DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADEPEVG_PRECO_VENDA.AsCurrency);
          // Encontrar Porcentagem de participação dessa grade no total do item
          vPartGrade := (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADEPEVG_SUB_TOTAL.AsCurrency * 100 / DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_SUB_TOTAL.AsCurrency);
          // Calcular Desconto Acrescimo e Total da grade de acordo com a porcentagem de participação encontrada
          DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADEPEVG_VALOR_DESCONTO.AsCurrency := ((DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_DESCONTO.AsCurrency +
                                                                                             DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESC_RATEADO.AsCurrency) * vPartGrade / 100);
          DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADEPEVG_VALOR_ACRESCIMO.AsCurrency := ((DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_ACRESCIMO.AsCurrency +
                                                                                             DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_ACRESC_RATEADO.AsCurrency) * vPartGrade / 100);
          DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADEPEVG_VALOR_TOTAL.AsCurrency := (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_TOTAL.AsCurrency * vPartGrade / 100);

          DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADEPEVG_VALOR_IMPOSTO.AsCurrency := (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_VALOR_IMPOSTOS.AsCurrency * vPartGrade / 100);
          DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADEPEVG_TOTAL_GERAL.AsCurrency := (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TOTAL_GERAL.AsCurrency * vPartGrade / 100);
        end;
        DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADE.Next;
      end;
      if (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADE.State in [dsEdit]) then
        DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADE.Post;
    finally
      if (registro > 0) and (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADE.RecordCount > 0) then
        DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADE.Locate('pevg_sequencia', registro);
      DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADE.EnableControls;
    end;
  end;
end;

procedure RetornarDadosPesquisaPedidoVenda(pPedido: integer);
var
  SqlPadrao: String;
begin
  DMPedidoVenda.fdqryPESQUISA_PEDIDO_VENDA.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMPedidoVenda.fdqryPESQUISA_PEDIDO_VENDA);
  DMPedidoVenda.fdqryPESQUISA_PEDIDO_VENDA.SQL.Clear;
  DMPedidoVenda.fdqryPESQUISA_PEDIDO_VENDA.SQL.Add(SqlPadrao);
  DMPedidoVenda.fdqryPESQUISA_PEDIDO_VENDA.SQL.Add(' where (tb_pedido_venda.pev_empresa = :pev_empresa)');
  DMPedidoVenda.fdqryPESQUISA_PEDIDO_VENDA.SQL.Add(' and   (tb_pedido_venda.pev_status <> ' + QuotedStr('C') + ')' );

  if (pPedido > 0) then
    DMPedidoVenda.fdqryPESQUISA_PEDIDO_VENDA.SQL.Add(' and (tb_pedido_venda.pev_id = ' + IntToStr(pPedido) + ')' );

  DMPedidoVenda.fdqryPESQUISA_PEDIDO_VENDA.ParamByName('pev_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryPESQUISA_PEDIDO_VENDA.Open;
end;

procedure AtualizarCargaPedido(pPedido, pTransportador, pTipoFrete, pCarga, pOrdem: Integer; pStatus, pPlaca, pPlacaUF, pRNTRC: string; pDtSaida: TDate; pTransacao: TFDTransaction);
// Não pode alterar informações de Pedidos FATURADOS ou CANCELADOS
var
  QueryAlterarItens: TFDQuery;
begin
  QueryAlterarItens := TFDQuery.Create(nil);
  try
    QueryAlterarItens.Connection := DMBase.fdconBase;
    QueryAlterarItens.Transaction := pTransacao;
    // Exclui todos os itens
    QueryAlterarItens.Close;
    QueryAlterarItens.SQL.Clear;
    QueryAlterarItens.SQL.Add(' update TB_PEDIDO_VENDA set                  ');
    QueryAlterarItens.SQL.Add('     PEV_STATUS = :PEV_STATUS,               ');
    QueryAlterarItens.SQL.Add('     PEV_TIPO_FRETE = :PEV_TIPO_FRETE,       ');
    QueryAlterarItens.SQL.Add('     PEV_TRANSPORTADOR = :PEV_TRANSPORTADOR, ');
    QueryAlterarItens.SQL.Add('     PEV_DT_SAIDA = :PEV_DT_SAIDA,           ');
    QueryAlterarItens.SQL.Add('     PEV_CARGA = :PEV_CARGA,                 ');
    QueryAlterarItens.SQL.Add('     PEV_CARGA_ORDEM = :PEV_CARGA_ORDEM,     ');
    QueryAlterarItens.SQL.Add('     PEV_PLACA = :PEV_PLACA,                 ');
    QueryAlterarItens.SQL.Add('     PEV_PLACA_UF = :PEV_PLACA_UF,           ');
    QueryAlterarItens.SQL.Add('     PEV_RNTRC = :PEV_RNTRC                  ');
    QueryAlterarItens.SQL.Add(' where (PEV_EMPRESA = :PEV_EMPRESA) and      ');
    QueryAlterarItens.SQL.Add('       (PEV_ID = :PEV_ID) and                ');
    QueryAlterarItens.SQL.Add('       (PEV_STATUS <> ''C'') and             ');
    QueryAlterarItens.SQL.Add('       (PEV_STATUS <> ''F'')                 ');

    QueryAlterarItens.ParamByName('PEV_STATUS').AsString         := pStatus;
    QueryAlterarItens.ParamByName('PEV_TIPO_FRETE').AsInteger    := pTipoFrete;
    QueryAlterarItens.ParamByName('PEV_TRANSPORTADOR').AsInteger := pTransportador;
    QueryAlterarItens.ParamByName('PEV_DT_SAIDA').AsDateTime     := pDtSaida;

    if (pCarga > 0) then
      QueryAlterarItens.ParamByName('PEV_CARGA').AsInteger         := pCarga
    else
      QueryAlterarItens.ParamByName('PEV_CARGA').Clear;
    if (pOrdem > 0) then
      QueryAlterarItens.ParamByName('PEV_CARGA_ORDEM').AsInteger         := pOrdem
    else
      QueryAlterarItens.ParamByName('PEV_CARGA_ORDEM').Clear;

    QueryAlterarItens.ParamByName('PEV_PLACA').AsString          := pPlaca;
    QueryAlterarItens.ParamByName('PEV_PLACA_UF').AsString       := pPlacaUF;
    QueryAlterarItens.ParamByName('PEV_RNTRC').AsString          := pRNTRC;


    QueryAlterarItens.ParamByName('PEV_EMPRESA').AsInteger       := TGlobal.GetInstance.EmpId;
    QueryAlterarItens.ParamByName('PEV_ID').AsInteger            := pPedido;
    QueryAlterarItens.ExecSQL;
    QueryAlterarItens.Close;
  finally
    FreeAndNil(QueryAlterarItens);
  end;
end;

//Relatório de Pedidos de Venda
procedure AbrirQueryRelatorioPedido(pTipoData, pStatus, pQuebra, pClassificacao: String; pDataInicial, pDataFinal : TDate; pFormaPgto, pVendedor, pCliente, pNatOperacao, pGrupoCliente: integer);
var
  SqlPadrao: String;
begin
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.Close;
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Clear;
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add(' select                                                                                                       ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('     tb_pedido_venda.pev_empresa,                                                                             ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('     tb_pedido_venda.pev_id,                                                                                  ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('     tb_pedido_venda.pev_dt_emissao,                                                                          ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('     tb_pedido_venda.pev_sub_total,                                                                           ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('     tb_pedido_venda.pev_saldo_flex,                                                                           ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('     tb_pedido_venda.pev_valor_total,                                                                         ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('     tb_pedido_venda.pev_valor_desconto,                                                                      ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('     tb_pedido_venda.pev_valor_acrescimo,                                                                     ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('     case tb_pedido_venda.pev_status when ''A'' then ''ABERTO''                                               ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('                                     when ''F'' then ''FATURADO''                                             ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('                                     when ''C'' then ''CANCELADO''                                            ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('                                     when ''B'' then ''BLOQUEADO''                                            ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('                                     when ''G'' then ''EM CARGA''                                            ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('                                     when ''O'' then ''ORCAMENTO''                                            ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('     end as pev_status,                                                                                       ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('     tb_pedido_venda.pev_valor_comissao,                                                                      ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('     tb_cliente.cli_rsocial_nome,                                                                             ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('     tb_cliente_grupo.clig_descricao,                                                                         ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('     tb_vendedor.vdr_rsocial_nome,                                                                            ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('     tb_forma_pagto.fpg_descricao,                                                                            ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('     tb_pedido_venda.pev_cliente,                                                                             ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('     tb_pedido_venda.pev_vendedor,                                                                            ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('     tb_pedido_venda.pev_forma_pagamento,                                                                     ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('     tb_pedido_venda.pev_dt_faturamento,                                                                      ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('     tb_pedido_venda.pev_natureza_operacao,                                                                   ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('     tb_natureza_operacao.nop_descricao,                                                                      ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('     tb_pedido_venda.pev_classificacao,                                                                       ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('     case :pQuebra when ''C'' then ''CIDADE: '' || coalesce(tb_cidade.cid_nome, ''NAO INFORMADA'')            ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('                   when ''E'' then ''DT. EMISSÃO: '' || extract(day from tb_pedido_venda.pev_dt_emissao) || ''/'' || extract(month from tb_pedido_venda.pev_dt_emissao) || ''/'' || extract(year from tb_pedido_venda.pev_dt_emissao) ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('                   when ''F'' then ''DT. FATURAMENTO: '' || extract(day from tb_pedido_venda.pev_dt_faturamento) || ''/'' || extract(month from tb_pedido_venda.pev_dt_faturamento) || ''/'' || extract(year from tb_pedido_venda.pev_dt_faturamento) ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('                   when ''P'' then ''FORMA PGTO: '' || coalesce(tb_pedido_venda.pev_forma_pagamento || '' - '' || tb_forma_pagto.fpg_descricao, ''NAO INFORMADA'') ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('                   when ''N'' then ''NAT. OPERAÇÃO: '' || tb_pedido_venda.pev_natureza_operacao || '' - '' || tb_natureza_operacao.nop_descricao                   ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('                   when ''R'' then ''REGIÃO: '' || coalesce(tb_cliente.cli_regiao || '' - '' || tb_regiao.reg_descricao, ''NAO INFORMADA'')                        ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('                   when ''V'' then ''VENDEDOR: '' || tb_pedido_venda.pev_vendedor || '' - '' || tb_vendedor.vdr_fantasia_apelido                                   ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('                   when ''S'' then ''CLASSIFICAÇÃO: '' || tb_pedido_venda.pev_classificacao || '' - '' || tb_classificacao.cla_descricao                           ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('     end as pev_tit_quebra,                                                                                   ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('     case :pQuebra when ''C'' then tb_cidade.cid_nome                                                         ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('                   when ''E'' then tb_pedido_venda.pev_dt_emissao                                             ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('                   when ''F'' then tb_pedido_venda.pev_dt_faturamento                                         ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('                   when ''P'' then tb_forma_pagto.fpg_descricao                                               ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('                   when ''N'' then tb_natureza_operacao.nop_descricao                                         ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('                   when ''R'' then tb_regiao.reg_descricao                                                    ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('                   when ''V'' then tb_vendedor.vdr_fantasia_apelido                                           ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('                   when ''S'' then tb_classificacao.cla_descricao                                             ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('     end as pev_quebra,                                                                                       ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('     tb_nota_fiscal.nf_numero,                                                                                ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('     tb_pedido_venda.pev_nota_fiscal                                                                          ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add(' from tb_pedido_venda                                                                                         ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('    left outer join tb_nota_fiscal on (tb_pedido_venda.pev_empresa = tb_nota_fiscal.nf_empresa) and (tb_pedido_venda.pev_nota_fiscal = tb_nota_fiscal.nf_id) ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('    left outer join tb_cliente on (tb_pedido_venda.pev_cliente = tb_cliente.cli_id)                           ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('    left outer join tb_vendedor on (tb_pedido_venda.pev_vendedor = tb_vendedor.vdr_id)                        ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('    left outer join tb_forma_pagto on (tb_pedido_venda.pev_forma_pagamento = tb_forma_pagto.fpg_id)           ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('    left outer join tb_natureza_operacao on (tb_pedido_venda.pev_natureza_operacao = tb_natureza_operacao.nop_id) ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('    left outer join tb_cliente_grupo on (tb_cliente.cli_grupo = tb_cliente_grupo.clig_id)                     ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('    left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cidade.cid_id)                                   ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('    left outer join tb_regiao on (tb_cliente.cli_regiao = tb_regiao.reg_id)                                   ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('    left outer join tb_classificacao on (tb_pedido_venda.pev_classificacao = tb_classificacao.cla_id)         ');

  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add(' where                                                                                                        ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('    (                                                                                                         ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('       (tb_pedido_venda.pev_empresa = :pev_empresa)                                                           ');

  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('    and (tb_pedido_venda.pev_valor_total     > 0)                                                             ');

  //filtro pela data de emissão ou faturamento
  if (pTipoData = 'E') then
    DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('    and (tb_pedido_venda.pev_dt_emissao between :data_inicial and :data_final) ')
  else
    DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('    and (tb_pedido_venda.pev_dt_faturamento between :data_inicial and :data_final) ');

  //filtro pelo status da venda aberto ou faturado
  if (pStatus = EmptyStr) then
    DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('    and (tb_pedido_venda.pev_status <> ''C'')                                                          ')
  else
  begin
    if (pStatus = 'A') then
      DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('    and ((tb_pedido_venda.pev_status = ''A'') or (tb_pedido_venda.pev_status = ''G''))                                                          ')
    else
      DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('    and (tb_pedido_venda.pev_status = ' + QuotedStr(pStatus) + ')' );
  end;

  //filtro pelo cliente desejado
  if (pCliente > 0) then
    DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('    and (tb_pedido_venda.pev_cliente = ' + QuotedStr(IntToStr(pCliente)) + ')' );

  //filtro pelo vendedor desejado
  if (pVendedor > 0) then
    DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('    and (tb_pedido_venda.pev_vendedor = ' + QuotedStr(IntToStr(pVendedor)) + ')' );

  //filtro pela forma pgto desejada
  if (pFormaPgto > 0) then
    DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('    and (tb_pedido_venda.pev_forma_pagamento = ' + QuotedStr(IntToStr(pFormaPgto)) + ')' );

  //filtro pela forma pgto desejada
  if (pNatOperacao > 0) then
    DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('    and (tb_pedido_venda.pev_natureza_operacao = ' + QuotedStr(IntToStr(pNatOperacao)) + ')' );

  //filtro pela grupo do cliente desejado
  if (pGrupoCliente > 0) then
    DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('    and (tb_cliente.cli_grupo = ' + QuotedStr(IntToStr(pGrupoCliente)) + ')' );

  //filtro pela grupo do cliente desejado
  if (pClassificacao <> EmptyStr) then
    DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add(pClassificacao);

  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('   )  ');

  if (pTipoData = 'E') then
    DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('order by pev_quebra, tb_pedido_venda.pev_dt_emissao, tb_pedido_venda.pev_id ')
  else
    DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('order by pev_quebra, tb_pedido_venda.pev_dt_faturamento, tb_pedido_venda.pev_id ');

  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.ParamByName('pev_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.ParamByName('data_inicial').AsDate := pDataInicial;
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.ParamByName('data_final').AsDate := pDataFinal;
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.ParamByName('pQuebra').AsString := pQuebra;

//  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sql.txt');

  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.Open();
end;

procedure AbrirQueryRelatorioPedidoItem(pTipoData, pStatus, pQuebra, pClassificacao: String; pDataInicial, pDataFinal : TDate; pFormaPgto, pVendedor, pCliente, pNatOperacao, pGrupoCliente: integer);
var
  SqlPadrao: String;
begin
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.Close;
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.SQL.Clear;
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.SQL.Add(' select                                                               ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.SQL.Add('    tb_pedido_venda_item.pevi_empresa,                                ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.SQL.Add('    tb_pedido_venda_item.pevi_pedido_venda,                           ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.SQL.Add('    tb_pedido_venda_item.pevi_sequencia,                              ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.SQL.Add('    tb_pedido_venda_item.pevi_produto,                                ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.SQL.Add('    tb_pedido_venda_item.pevi_descricao,                              ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.SQL.Add('    tb_pedido_venda_item.pevi_un_venda,                               ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.SQL.Add('    tb_pedido_venda_item.pevi_quantidade,                             ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.SQL.Add('    tb_pedido_venda_item.pevi_valor_unitario,                         ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.SQL.Add('    tb_pedido_venda_item.pevi_valor_desconto,                         ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.SQL.Add('    tb_pedido_venda_item.pevi_valor_acrescimo,                        ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.SQL.Add('    tb_pedido_venda_item.pevi_sub_total,                              ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.SQL.Add('    tb_pedido_venda_item.pevi_valor_total,                            ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.SQL.Add('    tb_pedido_venda_item.pevi_total_geral,                            ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.SQL.Add('    tb_pedido_venda_item.pevi_volume_item,                            ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.SQL.Add('    tb_pedido_venda_item.pevi_utilizar_grade,                         ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.SQL.Add('    tb_pedido_venda_item.pevi_observacao,                             ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.SQL.Add('    tb_pedido_venda.pev_carga_ordem,                                  ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.SQL.Add('    tb_produto.prd_descricao,                                         ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.SQL.Add('    tb_prod_marca.pmar_descricao,                                     ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.SQL.Add('    tb_prod_grupo.pgru_descricao,                                     ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.SQL.Add('    tb_unidade_medida.un_descricao,                                   ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.SQL.Add('    tb_pedido_venda_item_nf.pvnf_valor_total,                         ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.SQL.Add('    tb_pedido_venda_item_nf.pvnf_ipi_valor,                           ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.SQL.Add('    tb_pedido_venda_item_nf.pvnf_ipi_aliq,                            ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.SQL.Add('    tb_pedido_venda_item_nf.pvnf_icms_valor,                          ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.SQL.Add('    tb_pedido_venda_item_nf.pvnf_icms_aliq,                           ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.SQL.Add('    tb_pedido_venda_item_nf.pvnf_icms_st_valor,                       ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.SQL.Add('    tb_pedido_venda_item_grade.pevg_grade,                            ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.SQL.Add('    tb_pedido_venda_item_grade.pevg_quantidade,                       ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.SQL.Add('    tb_pedido_venda_item_grade.pevg_preco_venda,                      ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.SQL.Add('    tb_pedido_venda_item_grade.pevg_obs,                              ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.SQL.Add('    tb_grade.gra_descricao                                            ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.SQL.Add(' from tb_pedido_venda_item                                            ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.SQL.Add('   left outer join tb_pedido_venda on (tb_pedido_venda_item.pevi_empresa = tb_pedido_venda.pev_empresa) and (tb_pedido_venda_item.pevi_pedido_venda = tb_pedido_venda.pev_id) ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.SQL.Add('   left outer join tb_produto on (tb_pedido_venda_item.pevi_empresa = tb_produto.prd_empresa) and (tb_pedido_venda_item.pevi_produto = tb_produto.prd_id)                     ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.SQL.Add('   left outer join tb_prod_marca on (tb_produto.prd_marca = tb_prod_marca.pmar_id)                                                                                            ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.SQL.Add('   left outer join tb_prod_grupo on (tb_produto.prd_grupo = tb_prod_grupo.pgru_id)                                                                                            ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.SQL.Add('   left outer join tb_unidade_medida on (tb_pedido_venda_item.pevi_un_venda = tb_unidade_medida.un_sigla)                                                                     ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.SQL.Add('   left outer join tb_pedido_venda_item_nf on (tb_pedido_venda_item.pevi_empresa = tb_pedido_venda_item_nf.pvnf_empresa) and (tb_pedido_venda_item.pevi_pedido_venda = tb_pedido_venda_item_nf.pvnf_pedido_venda) ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.SQL.Add('                                               and (tb_pedido_venda_item.pevi_sequencia = tb_pedido_venda_item_nf.pvnf_sequencia)                                             ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.SQL.Add('   left outer join tb_pedido_venda_item_grade on (tb_pedido_venda_item.pevi_empresa = tb_pedido_venda_item_grade.pevg_empresa) and (tb_pedido_venda_item.pevi_pedido_venda = tb_pedido_venda_item_grade.pevg_pedido_venda) ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.SQL.Add('                                                  and (tb_pedido_venda_item.pevi_sequencia = tb_pedido_venda_item_grade.pevg_pedido_venda_item)                               ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.SQL.Add('   left outer join tb_grade on (tb_pedido_venda_item_grade.pevg_grade = tb_grade.gra_id)                                                                                      ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.SQL.Add(' where                                                                                                                                                                        ');

  DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.SQL.Add('    (                                                                                                         ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.SQL.Add('       (tb_pedido_venda_item.pevi_empresa = :pev_empresa)                                                           ');

  DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.SQL.Add('    and (tb_pedido_venda.pev_valor_total     > 0)                                                             ');

  //filtro pela data de emissão ou faturamento
  if (pTipoData = 'E') then
    DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.SQL.Add('    and (tb_pedido_venda.pev_dt_emissao between :data_inicial and :data_final) ')
  else
    DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.SQL.Add('    and (tb_pedido_venda.pev_dt_faturamento between :data_inicial and :data_final) ');

  //filtro pelo status da venda aberto ou faturado
  if (pStatus = EmptyStr) then
    DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.SQL.Add('    and (tb_pedido_venda.pev_status <> ''C'')                                                          ')
  else
  begin
    if (pStatus = 'A') then
      DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.SQL.Add('    and ((tb_pedido_venda.pev_status = ''A'') or (tb_pedido_venda.pev_status = ''G''))                                                          ')
    else
      DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.SQL.Add('    and (tb_pedido_venda.pev_status = ' + QuotedStr(pStatus) + ')' );
  end;

  //filtro pelo cliente desejado
  if (pCliente > 0) then
    DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.SQL.Add('    and (tb_pedido_venda.pev_cliente = ' + QuotedStr(IntToStr(pCliente)) + ')' );

  //filtro pelo vendedor desejado
  if (pVendedor > 0) then
    DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.SQL.Add('    and (tb_pedido_venda.pev_vendedor = ' + QuotedStr(IntToStr(pVendedor)) + ')' );

  //filtro pela forma pgto desejada
  if (pFormaPgto > 0) then
    DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.SQL.Add('    and (tb_pedido_venda.pev_forma_pagamento = ' + QuotedStr(IntToStr(pFormaPgto)) + ')' );

  //filtro pela forma pgto desejada
  if (pNatOperacao > 0) then
    DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.SQL.Add('    and (tb_pedido_venda.pev_natureza_operacao = ' + QuotedStr(IntToStr(pNatOperacao)) + ')' );

  //filtro pela grupo do cliente desejado
  if (pGrupoCliente > 0) then
    DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.SQL.Add('    and (tb_cliente.cli_grupo = ' + QuotedStr(IntToStr(pGrupoCliente)) + ')' );

  //filtro pela grupo do cliente desejado
  if (pClassificacao <> EmptyStr) then
    DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.SQL.Add(pClassificacao);

  DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.SQL.Add('   )  ');

  DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.SQL.Add(' order by tb_pedido_venda_item.pevi_sequencia ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.ParamByName('pev_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.ParamByName('data_inicial').AsDate := pDataInicial;
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.ParamByName('data_final').AsDate := pDataFinal;

//  DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sql.txt');

  DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.Open();
end;

procedure AbrirQueryRelatorioVendaGrupoCliente(pCliente, pGrupoCliente: string; pDataInicial, pDataFinal : TDate);
var
  SqlPadrao: String;
begin
  DMPedidoVenda.fdqryREL_GRUPO_CLIENTE.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMPedidoVenda.fdqryREL_GRUPO_CLIENTE);
  DMPedidoVenda.fdqryREL_GRUPO_CLIENTE.SQL.Clear;
  DMPedidoVenda.fdqryREL_GRUPO_CLIENTE.SQL.Add(SqlPadrao);
  DMPedidoVenda.fdqryREL_GRUPO_CLIENTE.SQL.Add(' where                                                                                                        ');
  DMPedidoVenda.fdqryREL_GRUPO_CLIENTE.SQL.Add('    (                                                                                                         ');
  DMPedidoVenda.fdqryREL_GRUPO_CLIENTE.SQL.Add('       (tb_pedido_venda.pev_empresa = :pev_empresa)                                                           ');
  DMPedidoVenda.fdqryREL_GRUPO_CLIENTE.SQL.Add('    and (tb_natureza_operacao.nop_descricao <> '''')                                                          ');
  DMPedidoVenda.fdqryREL_GRUPO_CLIENTE.SQL.Add('    and (tb_pedido_venda.pev_valor_total     > 0)                                                             ');
  DMPedidoVenda.fdqryREL_GRUPO_CLIENTE.SQL.Add('    and (tb_pedido_venda.pev_dt_faturamento between :data_inicial and :data_final)                         ');
  DMPedidoVenda.fdqryREL_GRUPO_CLIENTE.SQL.Add('    and (tb_pedido_venda.pev_status = ''F'')                                                               ');

  //filtro pelo cliente desejado
  if (pCliente <> EmptyStr) then
    DMPedidoVenda.fdqryREL_GRUPO_CLIENTE.SQL.Add('    and (tb_pedido_venda.pev_cliente = ' + QuotedStr(pCliente) + ')' );

  //filtro pela grupo do cliente desejado
  if (pGrupoCliente <> EmptyStr) then
    DMPedidoVenda.fdqryREL_GRUPO_CLIENTE.SQL.Add('    and (tb_cliente.cli_grupo = ' + QuotedStr(pGrupoCliente) + ')' );

  DMPedidoVenda.fdqryREL_GRUPO_CLIENTE.SQL.Add('   )  ');

  DMPedidoVenda.fdqryREL_GRUPO_CLIENTE.SQL.Add('  group by tb_pedido_venda.pev_empresa,         ');
  DMPedidoVenda.fdqryREL_GRUPO_CLIENTE.SQL.Add('         tb_natureza_operacao.nop_descricao,    ');
  DMPedidoVenda.fdqryREL_GRUPO_CLIENTE.SQL.Add('         tb_cliente.cli_rsocial_nome,           ');
  DMPedidoVenda.fdqryREL_GRUPO_CLIENTE.SQL.Add('         tb_pedido_venda.pev_cliente            ');

  DMPedidoVenda.fdqryREL_GRUPO_CLIENTE.SQL.Add('order by tb_natureza_operacao.nop_descricao, tb_cliente.cli_rsocial_nome');

  DMPedidoVenda.fdqryREL_GRUPO_CLIENTE.ParamByName('pev_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryREL_GRUPO_CLIENTE.ParamByName('data_inicial').AsDate := pDataInicial;
  DMPedidoVenda.fdqryREL_GRUPO_CLIENTE.ParamByName('data_final').AsDate := pDataFinal;

  //raise Exception.Create(DMPedidoVenda.fdqryREL_GRUPO_CLIENTE.SQL.Text);

  DMPedidoVenda.fdqryREL_GRUPO_CLIENTE.Open();
end;

//Query do relatório sintético
procedure AbrirQueryRelVendasProdutos(pSistema, pLocalVenda, pStatus, pFiltro, pGrupo, pMarca, pProduto, pCliente, pVendedor, pCidade, pEstado, pNatOp, pClassificacao, pOrdem: string; pDataInicial, pDataFinal: TDate);
var
  SqlPadrao: String;
begin
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS);
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS.SQL.Clear;
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS.SQL.Add(SqlPadrao);

  if (pOrdem = 'VENDA') then  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS.SQL.Add(' order by pevi_item_total DESC                                                        ');
  if (pOrdem = 'QTDE') then   DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS.SQL.Add(' order by pevi_quantidade DESC                                                        ');
  if (pOrdem = 'CUSTO') then  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS.SQL.Add(' order by pevi_custo_total DESC                                                       ');
  if (pOrdem = 'MARGEM') then DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS.SQL.Add(' order by pevi_margem DESC                                                            ');

  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS.ParamByName('empresa').AsInteger       := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS.ParamByName('Sistema').AsString        := pSistema;
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS.ParamByName('LocalVenda').AsString     := pLocalVenda;
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS.ParamByName('Status').AsString         := pStatus;
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS.ParamByName('Tipo').AsString           := pFiltro;
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS.ParamByName('Ordem').AsString          := pOrdem;
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS.ParamByName('grupo').AsInteger         := StrToIntDef(pGrupo, -1);
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS.ParamByName('marca').AsInteger         := StrToIntDef(pMarca, -1);
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS.ParamByName('produto').AsInteger       := StrToIntDef(pProduto, -1);
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS.ParamByName('cliente').AsInteger       := StrToIntDef(pCliente, -1);
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS.ParamByName('vendedor').AsInteger      := StrToIntDef(pVendedor, -1);
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS.ParamByName('cidade').AsInteger        := StrToIntDef(pCidade, -1);
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS.ParamByName('estado').AsInteger        := StrToIntDef(pEstado, -1);
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS.ParamByName('natop').AsInteger         := StrToIntDef(pNatOp, -1);
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS.ParamByName('classificacao').AsString  := pClassificacao;
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS.ParamByName('data_inicial').AsDate     := pDataInicial;
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS.ParamByName('data_final').AsDate       := pDataFinal;

//  raise Exception.Create(DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS.SQL.Text);

  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS.Open;
end;

procedure FecharQueryRelatorioPedido;
begin
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.Close;
end;

//Query Analitico Relatório
procedure AbrirQueryRelVendasProdutosItens(pSistema, pFiltro, pCodAgrupar, pGrupo, pMarca, pProduto, pCliente, pVendedor, pCidade, pNatOp, pOrdem: string; pDataInicial, pDataFinal: TDate);
var
  SqlPadrao: String;
begin
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS_ITEM.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS_ITEM);
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS_ITEM.SQL.Clear;
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS_ITEM.SQL.Add(SqlPadrao);

  if (StrToIntDef(pCodAgrupar, 0) > 0) then
    DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS_ITEM.SQL.Add(' where (sp_relatorio_produtos_vendidos.agrupar_codigo = ' + pCodAgrupar + ') ')
  else
    DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS_ITEM.SQL.Add(' where (sp_relatorio_produtos_vendidos.agrupar_codigo is null) ');

  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS_ITEM.SQL.Add(' group by pevi_empresa, pevi_produto, prd_descricao, prd_pis, prd_cofins ');

  if (pOrdem = 'VENDA') then  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS_ITEM.SQL.Add(' order by pevi_valor_total DESC  ');
  if (pOrdem = 'QTDE') then   DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS_ITEM.SQL.Add(' order by pevi_quantidade DESC   ');
  if (pOrdem = 'CUSTO') then  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS_ITEM.SQL.Add(' order by pevi_custo_total DESC  ');
  if (pOrdem = 'MARGEM') then DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS_ITEM.SQL.Add(' order by pevi_margem DESC       ');

  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS_ITEM.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS_ITEM.ParamByName('Sistema').AsString := pSistema;
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS_ITEM.ParamByName('Tipo').AsString := pFiltro;
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS_ITEM.ParamByName('Ordem').AsString := pOrdem;
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS_ITEM.ParamByName('grupo').AsInteger := StrToIntDef(pGrupo, -1);
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS_ITEM.ParamByName('marca').AsInteger := StrToIntDef(pMarca, -1);
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS_ITEM.ParamByName('produto').AsInteger := StrToIntDef(pProduto, -1);
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS_ITEM.ParamByName('cliente').AsInteger := StrToIntDef(pCliente, -1);
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS_ITEM.ParamByName('vendedor').AsInteger := StrToIntDef(pVendedor, -1);
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS_ITEM.ParamByName('cidade').AsInteger := StrToIntDef(pCidade, -1);
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS_ITEM.ParamByName('natop').AsInteger := StrToIntDef(pNatOp, -1);
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS_ITEM.ParamByName('data_inicial').AsDate := pDataInicial;
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS_ITEM.ParamByName('data_final').AsDate := pDataFinal;
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS_ITEM.Open;
end;

procedure FecharQueryRelVendasProdutos;
begin
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS.Close;
end;

//Query Analitico Relatório
procedure AbrirQueryRelProdutosVendidos(pSistema, pLocalVenda, pStatus, pFiltro, pGrupo, pMarca, pProduto, pCliente, pVendedor, pCidade, pEstado, pNatOp, pClassificacao, pOrdem: string; pDataInicial, pDataFinal: TDate);
begin
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.Close;
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Clear;
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add(' select                                                                                                                                                    ');
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add('       sp_relatorio_produtos_vendidos.empresa as pevi_empresa,                                                                                             ');
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add('       sp_relatorio_produtos_vendidos.agrupar_codigo as agrupar_codigo,                                                                                    ');
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add('       coalesce (sp_relatorio_produtos_vendidos.agrupar_descricao, ''SEM '' || :tipo) as agrupar_descricao,                                                ');
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add('       sp_relatorio_produtos_vendidos.produto as pevi_produto,                                                                                             ');
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add('       sp_relatorio_produtos_vendidos.produto_descricao as prd_descricao,                                                                                  ');
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add('       sp_relatorio_produtos_vendidos.pis as prd_pis,                                                                                                      ');
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add('       sp_relatorio_produtos_vendidos.cofins as prd_cofins,                                                                                                ');
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add('       sum(sp_relatorio_produtos_vendidos.custo_total) as pevi_custo_total,                                                                                ');
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add('       sum(sp_relatorio_produtos_vendidos.quantidade) as pevi_quantidade,                                                                                  ');
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add('       sum(sp_relatorio_produtos_vendidos.venda_total) as pevi_valor_total,                                                                                ');
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add('       sum(sp_relatorio_produtos_vendidos.vlr_devolvido) as pevi_devolvido,                                                                                ');
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add('       sum(sp_relatorio_produtos_vendidos.qtd_devolvido) as pevi_qtde_dev,                                                                                 ');
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add('       sum(sp_relatorio_produtos_vendidos.custo_devolvido) as pevi_custo_dev,                                                                              ');
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add('       case when sum(sp_relatorio_produtos_vendidos.custo_total) > 0 then ((sum(sp_relatorio_produtos_vendidos.venda_total) - sum(sp_relatorio_produtos_vendidos.custo_total)) / sum(sp_relatorio_produtos_vendidos.custo_total) * 100) ');
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add('                                                                     else 0                                                                                                                                                             ');
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add('       end as pevi_margem,                                                                                                                                                                                                              ');
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add('       sum(sp_relatorio_produtos_vendidos.saldo_normal) as pevi_saldo_normal,                                                                              ');
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add('       sum(sp_relatorio_produtos_vendidos.saldo_previsto) as pevi_saldo_previsto,                                                                          ');
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add('       sum(sp_relatorio_produtos_vendidos.vlr_normal) as pevi_vlr_normal,                                                                                  ');
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add('       sum(sp_relatorio_produtos_vendidos.vlr_previsto) as pevi_vlr_previsto,                                                                              ');
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add('       avg(sp_relatorio_produtos_vendidos.prazo_medio) as pevi_prazo_medio                                                                                 ');
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add(' from sp_relatorio_produtos_vendidos(:sistema, :localvenda, :status, :tipo, :ordem, :empresa, :grupo, :marca, :produto, :cliente, :vendedor, :cidade, :estado, :natop, :classificacao, :data_inicial, :data_final)  ');
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add(' group by pevi_empresa, agrupar_descricao, agrupar_codigo, pevi_produto, prd_descricao, prd_pis, prd_cofins                                                ');
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add(' order by pevi_empresa, agrupar_descricao, agrupar_codigo, prd_descricao  ');

//  if (pOrdem = 'VENDA') then  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add(' order by agrupar_descricao, agrupar_codigo, pevi_valor_total DESC  ');
//  if (pOrdem = 'QTDE') then   DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add(' order by agrupar_descricao, agrupar_codigo, pevi_quantidade DESC   ');
//  if (pOrdem = 'CUSTO') then  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add(' order by agrupar_descricao, agrupar_codigo, pevi_custo_total DESC  ');
//  if (pOrdem = 'MARGEM') then DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add(' order by agrupar_descricao, agrupar_codigo, pevi_margem DESC       ');

  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.ParamByName('Sistema').AsString := pSistema;
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.ParamByName('LocalVenda').AsString := pLocalVenda;
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.ParamByName('Status').AsString := pStatus;
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.ParamByName('Tipo').AsString := pFiltro;
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.ParamByName('Ordem').AsString := pOrdem;
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.ParamByName('grupo').AsInteger := StrToIntDef(pGrupo, -1);
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.ParamByName('marca').AsInteger := StrToIntDef(pMarca, -1);
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.ParamByName('produto').AsInteger := StrToIntDef(pProduto, -1);
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.ParamByName('cliente').AsInteger := StrToIntDef(pCliente, -1);
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.ParamByName('vendedor').AsInteger := StrToIntDef(pVendedor, -1);
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.ParamByName('cidade').AsInteger := StrToIntDef(pCidade, -1);
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.ParamByName('estado').AsInteger := StrToIntDef(pEstado, -1);
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.ParamByName('natop').AsInteger := StrToIntDef(pNatOp, -1);
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.ParamByName('classificacao').AsString := pClassificacao;
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.ParamByName('data_inicial').AsDate := pDataInicial;
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.ParamByName('data_final').AsDate := pDataFinal;

//  raise Exception.Create(DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Text);

  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.Open;
end;

procedure FecharQueryRelProdutosVendidos;
begin
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.Close;
end;

procedure PrepararRelatorioItens();
var
  Query: TFDQuery;
begin
  try
    Query := TFDQuery.Create(nil);
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('update tb_pedido_venda                                   ');
    Query.SQL.Add('set                                                      ');
    Query.SQL.Add('    tb_pedido_venda.pev_sel_impressao = ''N''            ');
    Query.SQL.Add('where                                                    ');
    Query.SQL.Add('    (tb_pedido_venda.pev_empresa = :pev_empresa)         ');
    Query.SQL.Add('  and                                                    ');
    Query.SQL.Add('    (tb_pedido_venda.pev_sel_impressao = ''S'')          ');
    Query.ParamByName('pev_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

procedure FecharQueryRelVendasProdutosItens;
begin
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS_ITEM.Close;
end;

procedure FecharQueryRelatorioVendaGrupoCliente;
begin
  DMPedidoVenda.fdqryREL_GRUPO_CLIENTE.Close;
end;

procedure AbrirQueryEtqPedido(pPedido: integer);
begin
  DMPedidoVenda.fdqryETQ_PEDIDO_VENDA.Close;
  DMPedidoVenda.fdqryETQ_PEDIDO_VENDA.ParamByName('pev_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryETQ_PEDIDO_VENDA.ParamByName('pev_id').AsInteger := pPedido;
  DMPedidoVenda.fdqryETQ_PEDIDO_VENDA.Open;
end;

procedure FecharQueryEtqPedido();
begin
  DMPedidoVenda.fdqryETQ_PEDIDO_VENDA.Close;
end;

procedure FiltrarQueryItem(pCodBarras: String; NrVenda : Integer);
var
  SqlPadrao: String;               //MUDAR A SQL DESTA PROCEDURE POIS ESTÁ APONTANDO PARA O PDV ARMOL.
begin
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM);
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.SQL.Clear;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.SQL.Add(SqlPadrao);
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.SQL.Add(' where ( tb_pdv_item.pdv_item_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId)+' )');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.SQL.Add(' and ( tb_pdv_item.pdv_item_venda_id = ' + IntToStr(NrVenda) + ' )');
  if (pCodBarras <> EmptyStr) then
  begin
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.SQL.Add(' and ((UPPER(PDV_ITEM_PROD_COD_BARRAS) = ' + QuotedStr(Trim(pCodBarras)) + ')');
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.SQL.Add(' or (UPPER(PDV_ITEM_PRODUTO) = ' + QuotedStr(Trim(pCodBarras)) + '))');
  end;
  //showmessage('Sql ' + DMPDV.fdqryLista_PDV_ITEM.SQL.Text);
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Open();
end;

procedure LimparFiltroItem(sqlPadrao : string);
begin
  FecharQueryListaItens;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.SQL.Text := sqlPadrao;
  //AbrirQueryListaItens(pAbertura);
end;

function CancelaItem : Boolean;
begin
  Result := False;
  try
    UClassProduto.ExcluirMovimentacaoEstoque('PDV', DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger, DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_SEQUENCIA.AsInteger, DMConferePedidoTablet.fdtransConferePedidoTablet);
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Delete;
    LimparFiltroItem(sqlPadraoLista);

    CalcularValorPedidoVenda('A');
    if (DMConferePedidoTablet.fdtransConferePedidoTablet.Active) then
      DMConferePedidoTablet.fdtransConferePedidoTablet.CommitRetaining;

  except
     raise Exception.Create('Erro ao estornar item da conferência!');
  end;
  Result := True;
end;

procedure GuardaSQLPadrao;
begin
  sqlPadraoLista := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.SQL.Text;
end;

procedure IncluirItem(Qtd_Digitada : Currency; pObjProduto: TProdutoPedidoVenda);
var
  Query: TFDQuery;

  function RetornaQtdRegistradaItemConferencia(pObjProduto : TProdutoPedidoVenda): Currency;
  var
    qry : TFDQuery;
  begin
    Result := 0;
    qry := TFDQuery.Create(nil);
    qry.Connection := DMBase.fdconBase;
    qry.Transaction := DMConferePedidoTablet.fdtransConferePedidoTablet;
    try
      qry.SQL.Clear;
      qry.SQL.Add(' select                                                           ');
      qry.SQL.Add('     tb_pedido_venda_item.pevi_quantidade                         ');
      qry.SQL.Add('from tb_pedido_venda_item                                         ');
      qry.SQL.Add('where                                                             ');
      qry.SQL.Add('    (                                                             ');
      qry.SQL.Add('       (tb_pedido_venda_item.pevi_empresa = :pevi_emprsa)         ');
      qry.SQL.Add(' and                                                              ');
      qry.SQL.Add('  (tb_pedido_venda_item.pevi_pedido_venda = :pevi_pedido_venda)   ');
      qry.SQL.Add(' and                                                              ');
      qry.SQL.Add('        (tb_pedido_venda_item.pevi_produto = :pevi_produto)       ');
      qry.SQL.Add('    )                                                             ');

      qry.ParamByName('pevi_emprsa').AsInteger       := TGlobal.GetInstance.EmpId;
      qry.ParamByName('pevi_pedido_venda').AsInteger := pObjProduto.FPpvIdPedido;
      qry.ParamByName('pevi_produto').AsInteger      := pObjProduto.FPpvProduto;
      qry.Open;

      if (qry.RecordCount > 0) then
        Result := qry.FieldByName('pevi_quantidade').AsCurrency
      else
        Result := 0;

      if (DMConferePedidoTablet.fdtransConferePedidoTablet.Active) then
        DMConferePedidoTablet.fdtransConferePedidoTablet.CommitRetaining;
    finally
      FreeAndNil(qry);
    end;
  end;
begin
  begin
    Query := TFDQuery.Create(nil);
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMConferePedidoTablet.fdtransConferePedidoTablet;
    try
      Query.SQL.Clear;
      Query.SQL.Add(' update or insert into TB_PEDIDO_VENDA_ITEM (PEVI_EMPRESA, PEVI_PEDIDO_VENDA, PEVI_SEQUENCIA, PEVI_PRODUTO,             ');
      Query.SQL.Add('                                    PEVI_QUANTIDADE, PEVI_UN_VENDA, PEVI_VALOR_UNITARIO, PEVI_VALOR_DESCONTO,           ');
      Query.SQL.Add('                                    PEVI_VALOR_TOTAL, PEVI_VALOR_ACRESCIMO, PEVI_VALOR_FRETE, PEVI_QTDE_ESTOQUE,        ');
      Query.SQL.Add('                                    PEVI_GRADE, PEVI_SUB_TOTAL, PEVI_VALOR_COMISSAO, PEVI_DESCRICAO,                    ');
      Query.SQL.Add('                                    PEVI_DESCONTO, PEVI_ACRESCIMO, PEVI_COMISSAO, PEVI_FRETE,                           ');
      Query.SQL.Add('                                    PEVI_FATOR_CONVERSAO, PEVI_QTDE_CONVERSAO, PEVI_TIPO_PRODUTO,                       ');
      Query.SQL.Add('                                    PEVI_VALOR_UNITARIO_NF, PEVI_VALOR_TOTAL_NF, PEVI_SELECIONADO,                      ');
      Query.SQL.Add('                                    PEVI_DESC_RATEADO, PEVI_ACRESC_RATEADO, PEVI_TIPO_DESCONTO,                         ');
      Query.SQL.Add('                                    PEVI_TIPO_ACRESCIMO, PEVI_METRAGEM, PEVI_PESO_BRUTO, PEVI_PESO_LIQUIDO,             ');
      Query.SQL.Add('                                    PEVI_TABELA_PRECO, PEVI_TIPO_TABELA_PRECO, PEVI_TABELA_PRECO_DESC_ACRE)             ');
      Query.SQL.Add(' values (:PEVI_EMPRESA, :PEVI_PEDIDO_VENDA, :PEVI_SEQUENCIA, :PEVI_PRODUTO, :PEVI_QUANTIDADE, :PEVI_UN_VENDA,           ');
      Query.SQL.Add('         :PEVI_VALOR_UNITARIO, :PEVI_VALOR_DESCONTO, :PEVI_VALOR_TOTAL, :PEVI_VALOR_ACRESCIMO, :PEVI_VALOR_FRETE,       ');
      Query.SQL.Add('         :PEVI_QTDE_ESTOQUE, :PEVI_GRADE, :PEVI_SUB_TOTAL, :PEVI_VALOR_COMISSAO, :PEVI_DESCRICAO, :PEVI_DESCONTO,       ');
      Query.SQL.Add('         :PEVI_ACRESCIMO, :PEVI_COMISSAO, :PEVI_FRETE, :PEVI_FATOR_CONVERSAO, :PEVI_QTDE_CONVERSAO, :PEVI_TIPO_PRODUTO, ');
      Query.SQL.Add('         :PEVI_VALOR_UNITARIO_NF, :PEVI_VALOR_TOTAL_NF, :PEVI_SELECIONADO, :PEVI_DESC_RATEADO, :PEVI_ACRESC_RATEADO,    ');
      Query.SQL.Add('         :PEVI_TIPO_DESCONTO, :PEVI_TIPO_ACRESCIMO, :PEVI_METRAGEM, :PEVI_PESO_BRUTO, :PEVI_PESO_LIQUIDO,               ');
      Query.SQL.Add('         :PEVI_TABELA_PRECO, :PEVI_TIPO_TABELA_PRECO, :PEVI_TABELA_PRECO_DESC_ACRE)                                     ');
      Query.SQL.Add('matching (PEVI_EMPRESA, PEVI_PEDIDO_VENDA, PEVI_SEQUENCIA)                                                              ');

      Query.ParamByName('PEVI_EMPRESA').AsInteger                  := TGlobal.GetInstance.EmpId;
      Query.ParamByName('PEVI_PEDIDO_VENDA').AsInteger             := pObjProduto.FPpvIdPedido;
      Query.ParamByName('PEVI_SEQUENCIA').AsInteger                := SequencialPedidoItens(pObjProduto.FPpvIdPedido);
      Query.ParamByName('PEVI_PRODUTO').AsInteger                  := pObjProduto.PpvProduto;
      Query.ParamByName('PEVI_QUANTIDADE').AsCurrency              := Qtd_Digitada + RetornaQtdRegistradaItemConferencia(pObjProduto);
      Query.ParamByName('PEVI_UN_VENDA').AsString                  := pObjProduto.FPpvUNVenda;
      Query.ParamByName('PEVI_VALOR_UNITARIO').AsCurrency          := pObjProduto.PpvValorUnitario;
      Query.ParamByName('PEVI_VALOR_DESCONTO').AsCurrency          := pObjProduto.PpvValorDesconto;
      Query.ParamByName('PEVI_VALOR_ACRESCIMO').AsCurrency         := pObjProduto.PpvValorAcrescimo;
      Query.ParamByName('PEVI_VALOR_FRETE').AsCurrency             := pObjProduto.PpvValorFrete;
      //Query.ParamByName('PEVI_QTDE_ESTOQUE').AsCurrency            := pObjProduto.ppvq;       {Alterar}
      Query.ParamByName('PEVI_SUB_TOTAL').AsCurrency               := pObjProduto.FPpvSubTotal; {Alterar}
      Query.ParamByName('PEVI_VALOR_COMISSAO').AsCurrency          := pObjProduto.FPpvValorComissao;
      Query.ParamByName('PEVI_ACRESCIMO').AsCurrency               := pObjProduto.FPpvAcrescimo;
      Query.ParamByName('PEVI_COMISSAO').AsCurrency                := pObjProduto.FPpvComissao;
      Query.ParamByName('PEVI_FRETE').AsCurrency                   := pObjProduto.FPpvFrete;
      Query.ParamByName('PEVI_FATOR_CONVERSAO').AsString           := pObjProduto.FPpvFatorConversao;
      Query.ParamByName('PEVI_QTDE_CONVERSAO').AsCurrency          := pObjProduto.FPpvQtdConversao;
      Query.ParamByName('PEVI_TIPO_PRODUTO').AsString              := pObjProduto.FPpvTipoProduto;
      Query.ParamByName('PEVI_VALOR_UNITARIO_NF').AsCurrency       := pObjProduto.FPpvValorUnitarioNF;
      Query.ParamByName('PEVI_VALOR_TOTAL_NF').AsCurrency          := pObjProduto.FPpvValorTotalNF;
      Query.ParamByName('PEVI_SELECIONADO').AsString               := pObjProduto.FPpvSelecionado;
      Query.ParamByName('PEVI_DESC_RATEADO').AsCurrency            := pObjProduto.FPpvDescontoRateado;
      Query.ParamByName('PEVI_ACRESC_RATEADO').AsCurrency          := pObjProduto.FPpvAcrescimoRateado;
      Query.ParamByName('PEVI_TIPO_DESCONTO').AsString             := pObjProduto.FPpvTipoDesconto;
      Query.ParamByName('PEVI_TIPO_ACRESCIMO').AsString            := pObjProduto.FPpvTipoAcrescimo;
      Query.ParamByName('PEVI_METRAGEM').AsCurrency                := pObjProduto.FPpvMetragem;
      Query.ParamByName('PEVI_PESO_BRUTO').AsCurrency              := pObjProduto.FPpvPesoBruto;
      Query.ParamByName('PEVI_PESO_LIQUIDO').AsCurrency            := pObjProduto.FPpvPesoLiquido;
      Query.ParamByName('PEVI_TABELA_PRECO').AsInteger             := pObjProduto.FPpvTabelaPreco;
      Query.ParamByName('PEVI_TIPO_TABELA_PRECO').AsString         := pObjProduto.FPpvTipoTabelaPreco;
      Query.ParamByName('PEVI_TABELA_PRECO_DESC_ACRE').AsCurrency  := pObjProduto.FPpvTabPrecoDescAcre;

      if (pObjProduto.PpvDesconto > 0) then
      begin
        Query.ParamByName('PEVI_DESCONTO').AsCurrency :=  (Qtd_Digitada * (pObjProduto.PpvDesconto));
        Query.ParamByName('PEVI_VALOR_TOTAL').AsCurrency := (Qtd_Digitada * (pObjProduto.PpvValorUnitario -  pObjProduto.PpvDesconto));
      end
      else
      begin
        Query.ParamByName('PEVI_VALOR_TOTAL').AsCurrency := Qtd_Digitada * pObjProduto.PpvValorUnitario;
        Query.ParamByName('PEVI_DESCONTO').AsCurrency := 0;
      end;

      if (pObjProduto.PpvGrade > 0) then
      begin
        Query.ParamByName('PEVI_DESCRICAO').AsString := pObjProduto.PpvDescricao + ' ' + UClassProduto.RetornarDadosProdutoGrade(pObjProduto.PpvProduto, pObjProduto.PpvGrade).PrdgDescGrade;
        Query.ParamByName('PEVI_GRADE').AsInteger := pObjProduto.PpvGrade
      end
      else
      begin
        Query.ParamByName('PEVI_DESCRICAO').AsString := pObjProduto.PpvDescricao;
        Query.ParamByName('PEVI_GRADE').IsNull;
      end;

      Query.ExecSQL;

      if (DMConferePedidoTablet.fdtransConferePedidoTablet.Active) then
        DMConferePedidoTablet.fdtransConferePedidoTablet.CommitRetaining;
    finally
      FreeAndNil(Query);
    end;
  end;
end;

// Importação do Pedido de Compra de outra empresa
procedure AbrirQueryImportarCompra(pEmpresa, pCompra: Integer);
begin
  DMPedidoVenda.fdqryIMPORTAR_PEDIDO_COMPRA.Close;
  DMPedidoVenda.fdqryIMPORTAR_PEDIDO_COMPRA.ParamByName('pdc_empresa').AsInteger := pEmpresa;
  DMPedidoVenda.fdqryIMPORTAR_PEDIDO_COMPRA.ParamByName('pdc_id').AsInteger := pCompra;
  DMPedidoVenda.fdqryIMPORTAR_PEDIDO_COMPRA.Open();

  DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENS.Close;
  DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENS.Open;
  DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENS.EmptyDataSet;
end;

procedure AbrirQueryImportarCompraItem(pEmpresa, pCompra: Integer);
begin
  DMPedidoVenda.fdqryIMPORTAR_PEDIDO_COMPRA_ITEM.Close;
  DMPedidoVenda.fdqryIMPORTAR_PEDIDO_COMPRA_ITEM.ParamByName('pdci_empresa').AsInteger := pEmpresa;
  DMPedidoVenda.fdqryIMPORTAR_PEDIDO_COMPRA_ITEM.ParamByName('pdci_pedido_compra').AsInteger := pCompra;
  DMPedidoVenda.fdqryIMPORTAR_PEDIDO_COMPRA_ITEM.Open();
end;
procedure FecharQueryImportarCompra();
begin
  DMPedidoVenda.fdqryIMPORTAR_PEDIDO_COMPRA.Close;
  DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENS.Close;
end;

procedure CarregarItensPedido();
var
  vProdutoId: Integer;
begin
  UClassPedidoVenda.AbrirQueryImportarCompraItem(DMPedidoVenda.fdqryIMPORTAR_PEDIDO_COMPRAPDC_EMPRESA.AsInteger, DMPedidoVenda.fdqryIMPORTAR_PEDIDO_COMPRAPDC_ID.AsInteger);
  DMPedidoVenda.fdqryIMPORTAR_PEDIDO_COMPRA_ITEM.First;
  DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENS.DisableControls;
  while not(DMPedidoVenda.fdqryIMPORTAR_PEDIDO_COMPRA_ITEM.Eof) do
  begin
    with DMPedidoVenda do
    begin
      fdmtbPEDIDO_COMPRA_ITENS.Insert;
      fdmtbPEDIDO_COMPRA_ITENSITEM_SEQ.AsInteger             := fdqryIMPORTAR_PEDIDO_COMPRA_ITEMPDCI_SEQUENCIA.AsInteger;
      fdmtbPEDIDO_COMPRA_ITENSITEM_COD_PROD.AsInteger        := fdqryIMPORTAR_PEDIDO_COMPRA_ITEMPDCI_PRODUTO.AsInteger;
      fdmtbPEDIDO_COMPRA_ITENSITEM_DESCRICAO.AsString        := fdqryIMPORTAR_PEDIDO_COMPRA_ITEMPRD_DESCRICAO.AsString;
      fdmtbPEDIDO_COMPRA_ITENSITEM_QTDE.AsCurrency           := fdqryIMPORTAR_PEDIDO_COMPRA_ITEMPDCI_QUANTIDADE.AsCurrency;

      // preencher Produto Equivalente se existir
      vProdutoId := UClassProduto.RetornarProdutoEquivalente(DMEmpresa.fdqryPESQUISA_EMPRESAEMP_CNPJ.AsString,
                                                             DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENSITEM_COD_PROD.AsString,
                                                             DMPedidoVenda.fdtrnsPedidoVenda);
      if not(vProdutoId > 0) then
      begin
        vProdutoId := UClassProduto.RetornarProdutoMesmaDescricao(TGlobal.GetInstance.GetInstance.EmpId,
                                                                  Trim(DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENSITEM_DESCRICAO.AsString),
                                                                  DMPedidoVenda.fdtrnsPedidoVenda);
      end;
      if (vProdutoId > 0) then
      begin
        DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENSITEM_PROD_ID.AsInteger := vProdutoId;
        UClassPedidoVenda.CarregarDadosProduto;
      end;
      fdmtbPEDIDO_COMPRA_ITENS.Post;
      fdqryIMPORTAR_PEDIDO_COMPRA_ITEM.Next;
    end;
  end;
  DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENS.EnableControls;
end;

procedure ImportarItensCompra(pParametroAbertura: TParametro);
var
  pAbertura: TParametro;
begin
  // Excluir todos os itens já existentes
  UClassPedidoVenda.ExcluirPedidoVendaItem(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger);

  DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENS.DisableControls;
  DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENS.First;
  while not(DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENS.Eof) do
  begin
    {Inserindo itens no pedido de venda}
    pAbertura.pInteger01 := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger;
    UClassPedidoVenda.IniciarCadastroItem('I', pAbertura);
    with DMPedidoVenda do
    begin
      fdqryTB_PEDIDO_VENDA_ITEMPEVI_EMPRESA.AsInteger         := tglobal.GetInstance.EmpId;
      fdqryTB_PEDIDO_VENDA_ITEMPEVI_PRODUTO.AsInteger         := DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENSITEM_PROD_ID.AsInteger;
      fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsCurrency     := DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENSITEM_QTDE.AsCurrency;
      fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO.AsCurrency := DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENSITEM_VALOR_UNITARIO.AsCurrency;
      fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCRICAO.AsString        := DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENSITEM_PROD_DESCRICAO.AsString;
      fdqryTB_PEDIDO_VENDA_ITEMPEVI_UN_VENDA.AsString         := DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENSITEM_UN.AsString;
    end;
    UClassPedidoVenda.FinalizarCadastroItem('CON', 'I');

    // Atualizar Tabela que Liga os Produtos dos Clientes/Fornecedores com os Produtos do sistema
    UClassProduto.AtualizarTabelaProdXMLImportado(DMEmpresa.fdqryPESQUISA_EMPRESAEMP_CNPJ.AsString,
                                                  DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENSITEM_COD_PROD.AsString,
                                                  DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENSITEM_PROD_ID.AsInteger,
                                                  DMPedidoVenda.fdtrnsPedidoVenda);
    DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENS.Next;
  end;
  DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENS.EnableControls;
end;

procedure CarregarDadosProduto();
var
  vProduto: TProduto;
begin
  DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENS.Edit;
  DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENSITEM_PROD_DESCRICAO.Clear;
  DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENSITEM_VALOR_TOTAL.Clear;
  if not(DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENSITEM_PROD_ID.AsInteger > 0) then
  begin
    DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENSITEM_VALOR_UNITARIO.Clear;
    Exit;
  end;
  vProduto := UClassProduto.RetornarDadosProduto(DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENSITEM_PROD_ID.AsInteger);
  try
    if (vProduto.PrdID = 0) then
    begin
      DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENSITEM_PROD_ID.Clear;
      raise Exception.Create('Produto informado não cadastrado');
    end;
    if (vProduto.PrdStatus = 'I') then
    begin
      raise Exception.Create('Produto INATIVO não pode ser informado.');
    end;
    DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENSITEM_PROD_DESCRICAO.AsString   := vProduto.PrdDescricao;
    DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENSITEM_UN.AsString               := vProduto.PrdUNVenda;
    if not(DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENSITEM_VALOR_UNITARIO.AsCurrency > 0) then
      DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENSITEM_VALOR_UNITARIO.AsCurrency := vProduto.PrdPrecoVenda;
    DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENSITEM_VALOR_TOTAL.AsCurrency    := (DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENSITEM_QTDE.AsCurrency * DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENSITEM_VALOR_UNITARIO.AsCurrency);
  finally
    FreeAndNil(vProduto);
  end;
end;

// Relatorio Separação de Pedidos
procedure AlterarSelecaoPedidosRelSeparacao(pValor: string);
var
  registro: TBookmark;
begin
  if not(DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_SEL.Active) then
    Exit;
  registro := DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_SEL.GetBookmark;
  DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_SEL.DisableControls;
  try
    DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_SEL.First;
    while not(DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_SEL.Eof) do
    begin
      if (DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_SELPEV_SEL_IMPRESSAO.AsString <> pValor) then
      begin
        DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_SEL.Edit;
        DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_SELPEV_SEL_IMPRESSAO.AsString := pValor;
        DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_SEL.Post;
      end;
      DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_SEL.Next;
    end;
  finally
    if (registro <> nil) and (DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_SEL.RecordCount > 0) then
    begin
      DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_SEL.GotoBookmark(registro);
      DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_SEL.FreeBookmark(registro);
    end;
    DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_SEL.Refresh;
    DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_SEL.EnableControls;
  end;
end;

procedure AbrirQueryPedidoVendaSel(pStatus: string; pRegiao, pVendedor, pCidade: Integer; pDataInicial, pDataFinal: TDate);
var
  sqlPadrao: string;
begin
  DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_SEL.Close;
  vSqlPadraoBol := TGlobal.GetInstance.RetornarCorpoSql(DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_SEL);
  DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_SEL.SQL.Clear;
  DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_SEL.SQL.Add(vSqlPadraoBol);

  DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_SEL.SQL.Add('where (tb_pedido_venda.pev_empresa = :pev_empresa)');

  //Status venda
  if (pStatus <> EmptyStr) then
    DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_SEL.SQL.Add(' and (tb_pedido_venda.pev_status = ' + QuotedStr(pStatus) + ')' )
  else
    DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_SEL.SQL.Add(' and (tb_pedido_venda.pev_status <> ''C'')' );

  if (pRegiao > 0)then
    DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_SEL.SQL.Add(' and (tb_cliente.cli_regiao = ' + IntToStr(pRegiao) + ')');

  if (pCidade > 0)then
    DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_SEL.SQL.Add(' and (tb_cliente.cli_cidade = ' + IntToStr(pCidade) + ')');

  if (pVendedor > 0)then
    DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_SEL.SQL.Add(' and (tb_pedido_venda.pev_vendedor = ' + IntToStr(pVendedor) + ')');

  if (pDataFinal > 0)then
    DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_SEL.SQL.Add(' and (tb_pedido_venda.pev_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and '+ TGlobal.GetInstance.DataSQL(pDataFinal) + ' ) ');

//  DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_SEL.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sql.txt');
  DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_SEL.ParamByName('pev_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_SEL.Open();

end;

procedure FecharQueryRelSeparacaoPedidoSel();
begin
  DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_SEL.Close();
end;

procedure AbrirQueryRelResumoItensImprimir();
begin
  DMPedidoVenda.fdqryREL_RESUMO_ITENS_IMPRIMIR.Close;
  DMPedidoVenda.fdqryREL_RESUMO_ITENS_IMPRIMIR.ParamByName('pevi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryREL_RESUMO_ITENS_IMPRIMIR.Open();
end;

procedure FecharQueryRelResumoItensImprimir();
begin
  DMPedidoVenda.fdqryREL_RESUMO_ITENS_IMPRIMIR.Close;
end;

procedure ImprimirResumoItensPedidos();
var
  pAbertura: TParametro;
begin
  try
    UClassPedidoVenda.AbrirQueryRelResumoItensImprimir();

    if not(DMPedidoVenda.fdqryREL_RESUMO_ITENS_IMPRIMIR.RecordCount > 0) then
      raise Exception.Create('Nenhum Item encontrado, selecione os pedidos que terão seus itens impressos.');

    DMPedidoVenda.frxResumoItens.variables['vNomeEmpresa'] := QuotedStr(TGlobal.GetInstance.EmpFantasia);

    if FileExists(TGlobal.GetInstance.EmpnGeralLogo) then
      DMPedidoVenda.frxResumoItens.variables['vLogoMarca'] := QuotedStr(TGlobal.GetInstance.EmpnGeralLogo)
    else
      DMPedidoVenda.frxResumoItens.variables['vLogoMarca'] := '';

    //DMPedidoVenda.frxResumoItens.variables['vQualRel'] := QuotedStr(EmptyStr);
    DMPedidoVenda.frxResumoItens.Pages[1].Visible := True;
    DMPedidoVenda.frxResumoItens.Pages[2].Visible := False;

    DMPedidoVenda.frxResumoItens.PrepareReport();
    DMPedidoVenda.frxResumoItens.ShowReport();
  finally
    UClassPedidoVenda.FecharQueryRelResumoItensImprimir;
  end;
end;

procedure AbrirQueryRelResumoSemGradeImprimir();
begin
  DMPedidoVenda.fdqryREL_RESUMO_SEM_GRADE.Close;
  DMPedidoVenda.fdqryREL_RESUMO_SEM_GRADE.ParamByName('pevi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryREL_RESUMO_SEM_GRADE.Open();
end;

procedure FecharQueryRelResumoSemGradeImprimir();
begin
  DMPedidoVenda.fdqryREL_RESUMO_SEM_GRADE.Close;
end;

procedure ImprimirResumoSemGrade();
var
  pAbertura: TParametro;
begin
  try
    UClassPedidoVenda.AbrirQueryRelResumoSemGradeImprimir();

    if not(DMPedidoVenda.fdqryREL_RESUMO_SEM_GRADE.RecordCount > 0) then
      raise Exception.Create('Nenhum Item encontrado, selecione os pedidos que terão seus itens impressos.');

    DMPedidoVenda.frxResumoItens.variables['vNomeEmpresa'] := QuotedStr(TGlobal.GetInstance.EmpFantasia);

    if FileExists(TGlobal.GetInstance.EmpnGeralLogo) then
      DMPedidoVenda.frxResumoItens.variables['vLogoMarca'] := QuotedStr(TGlobal.GetInstance.EmpnGeralLogo)
    else
      DMPedidoVenda.frxResumoItens.variables['vLogoMarca'] := '';

//    DMPedidoVenda.frxResumoItens.variables['vQualRel'] := QuotedStr('S');
    DMPedidoVenda.frxResumoItens.Pages[1].Visible := False;
    DMPedidoVenda.frxResumoItens.Pages[2].Visible := True;


    DMPedidoVenda.frxResumoItens.PrepareReport();
    DMPedidoVenda.frxResumoItens.ShowReport();
  finally
    UClassPedidoVenda.FecharQueryRelResumoSemGradeImprimir;
  end;
end;

function RetornarValorAplicarDesc(pPedido: Integer): Currency;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select coalesce(sum(tb_pedido_venda_item.pevi_valor_total), 0) as valor_total   ');
    Query.SQL.Add('  from tb_pedido_venda_item                                                      ');
    Query.SQL.Add('  where                                                                          ');
    Query.SQL.Add('       (tb_pedido_venda_item.pevi_empresa = :pevi_empresa)                       ');
    Query.SQL.Add('    and                                                                          ');
    Query.SQL.Add('       (tb_pedido_venda_item.pevi_pedido_venda = :pevi_pedido_venda)             ');
    Query.SQL.Add('    and                                                                          ');
    Query.SQL.Add('       (tb_pedido_venda_item.pevi_aplica_desconto <> ''N'')                      ');
    Query.ParamByName('pevi_empresa').AsInteger   := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pevi_pedido_venda').AsInteger := pPedido;
    Query.Open;
    Result := Query.FieldByName('valor_total').AsCurrency;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

  // Ordens de Produção
procedure AbrirQueryOP(pPedidoVenda: Integer);
begin
  DMPedidoVenda.fdqryLISTA_ORDEM_PRODUCAO.Close;
  DMPedidoVenda.fdqryLISTA_ORDEM_PRODUCAO.ParamByName('op_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryLISTA_ORDEM_PRODUCAO.ParamByName('op_id_origem').AsInteger := pPedidoVenda;
  DMPedidoVenda.fdqryLISTA_ORDEM_PRODUCAO.Open();

  DMPedidoVenda.fdqryLISTA_ORDEM_PRODUCAO_ITEM.Close;
  DMPedidoVenda.fdqryLISTA_ORDEM_PRODUCAO_ITEM.ParamByName('opi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryLISTA_ORDEM_PRODUCAO_ITEM.ParamByName('op_id_origem').AsInteger := pPedidoVenda;
  DMPedidoVenda.fdqryLISTA_ORDEM_PRODUCAO_ITEM.Open();
end;

procedure FecharQueryOP();
begin
  DMPedidoVenda.fdqryLISTA_ORDEM_PRODUCAO_ITEM.Close;
  DMPedidoVenda.fdqryLISTA_ORDEM_PRODUCAO.Close;
end;

procedure GerarOrdensProducao();
var
  registro: TBookmark;
begin
  registro := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.GetBookmark;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.DisableControls;
  try
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.First;
    while not(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Eof) do
    begin
      if (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_SELECIONADO.AsString <> 'S')
       or ((DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_TIPO_PRODUTO.AsString <> 'P')
        and (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_TIPO_PRODUTO.AsString <> 'S'))then
      begin
        DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Next;
        Continue;
      end;
      UClassPedidoVenda.IncluirOrdemProducao();

      DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Next;
    end;
  finally
    if (Registro <> nil) and (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.RecordCount > 0) then
    begin
      DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.GotoBookmark(Registro);
      DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.FreeBookmark(Registro);
    end;
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.EnableControls;
  end;
end;

procedure IncluirOrdemProducao();
var
  vAberturaOP: TParametro;
  vProduto: TProduto;
begin
  vAberturaOP.pString01  := 'PED.VENDA';
  vAberturaOP.pInteger02 := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger;
  UClassOrdemProducao.IniciarCadastro('I', vAberturaOP);
  try
    DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_PRODUTO.AsInteger        := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_PRODUTO.AsInteger;
    DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_DT_EMISSAO.AsDateTime    := getDate();
    DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_DT_LANCAMENTO.AsDateTime := getNow;
    DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_QUANTIDADE.AsCurrency    := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsInteger;
    DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_TIPO_PRODUTO.AsString    := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_TIPO_PRODUTO.AsString;
    DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_UNIDADE.AsString         := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_UN_VENDA.AsString;
    DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_DESCRICAO.AsString       := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_DESCRICAO.AsString;
    DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_SEQ_ORIGEM.AsInteger     := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_SEQUENCIA.AsInteger;

    // Incluir Produtos / Serviços que compoem produto da OP
    UClassOrdemProducao.IncluirProdutosComposicao;
    UClassOrdemProducao.FinalizarCadastro('CON', 'I');
  except
    on E : Exception do
    begin
      UClassOrdemProducao.FinalizarCadastro('CAN', 'I');
      raise Exception.Create('Erro ai Gerar O.P. ' + e.Message);
    end;
  end;
end;

procedure CalculaDespesaAcessoria();
var
  objFormaPagto: TFormaPagto;
begin
  if not(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_FORMA_PAGAMENTO.AsInteger > 0) then
    Exit;
  objFormaPagto := UClassFormaPagto.RetornarDadosFormaPagto(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_FORMA_PAGAMENTO.AsInteger);
  try
    if (objFormaPagto.FpgAplicarDespesa = 'S') and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_TOTAL.AsCurrency <= objFormaPagto.FpgValorPedidoDespesa) then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DESP_ACESSORIA.AsCurrency := objFormaPagto.FpgValorDespesa
    else
     DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DESP_ACESSORIA.AsCurrency := 0;
  finally
    FreeAndNil(objFormaPagto);
  end;
end;

//Impressão Fast
procedure AbrirQueryImpressaoPedidoMestreFast(pPedido_Inicial, pPedido_Final: Integer; pCarga: Integer; pAjuste: Currency = -1);
var
  sqlPadrao: string;
begin
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.Close;
  vSqlPadraoBol := TGlobal.GetInstance.RetornarCorpoSql(DMPedidoVenda.fdqryImprime_Pedido_Mestre);
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Clear;
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add(vSqlPadraoBol);

  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('where ((tb_pedido_venda.pev_empresa = :pev_empresa)');

  if (pCarga = 0)then
    DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add(' and (tb_pedido_venda.pev_id between ' + IntToStr(pPedido_Inicial) + ' and '+ IntToStr(pPedido_Final) + ' ) ')
  else
    DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add(' and (tb_pedido_venda.pev_carga = '+ IntToStr(pCarga) + ' ) ');

  if (pAjuste > -1)then
    DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add(' and (tb_pedido_venda.pev_ajuste = '+ CurrToStr(pAjuste) + ' ) ');

  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('  )                                           ');

  if (pCarga = 0)then
    DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add(' order by tb_pedido_venda.pev_id              ')
  else
    DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add(' order by tb_pedido_venda.pev_carga_ordem     ');

  DMPedidoVenda.fdqryImprime_Pedido_Mestre.ParamByName('pev_empresa').AsInteger := TGlobal.GetInstance.EmpId;

//  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sql.txt');

  DMPedidoVenda.fdqryImprime_Pedido_Mestre.Open;
end;

procedure AbrirQueryImpressaoPedidoDetalheFast(pPedido: Integer);
begin
  DMPedidoVenda.fdqryImprime_Pedido_Detalhe.Close;
  DMPedidoVenda.fdqryImprime_Pedido_Detalhe.ParamByName('pevi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryImprime_Pedido_Detalhe.ParamByName('pevi_pedido').AsInteger := pPedido;
  DMPedidoVenda.fdqryImprime_Pedido_Detalhe.Open;
end;

procedure AbrirQueryImpressaoPedidoFinanceiroFast(pPedido: Integer);
begin
  DMPedidoVenda.fdqryImprime_Pedido_Financeiro.Close;
  DMPedidoVenda.fdqryImprime_Pedido_Financeiro.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryImprime_Pedido_Financeiro.ParamByName('id_origem').AsInteger := pPedido;
  DMPedidoVenda.fdqryImprime_Pedido_Financeiro.Open;
end;

procedure FecharQueryImpressaoPedidoMestreFast;
begin
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.Close;
  if (DMPedidoVenda.fdtrnsPedidoVenda.Active) then
    DMPedidoVenda.fdtrnsPedidoVenda.Commit;
end;

procedure FecharQueryImpressaoPedidoDetalheFast;
begin
  DMPedidoVenda.fdqryImprime_Pedido_Detalhe.Close;
  if (DMPedidoVenda.fdtrnsPedidoVenda.Active) then
    DMPedidoVenda.fdtrnsPedidoVenda.Commit;
end;

procedure FecharQueryImpressaoPedidoFinanceiroFast;
begin
  DMPedidoVenda.fdqryImprime_Pedido_Financeiro.Close;
  if (DMPedidoVenda.fdtrnsPedidoVenda.Active) then
    DMPedidoVenda.fdtrnsPedidoVenda.Commit;
end;

procedure ImprimePedidoFast(pPedido_Inicial, pPedido_Final: integer; pCarga: integer; pAjuste: Currency = -1);
var
  registro: TBookmark;
  ParametroAbertura: TParametro;
begin
  try
    //Preencher os dados da tabela
    PreencherDadosTabela(pPedido_Inicial, pPedido_Final, pCarga, pAjuste);

    if (pCarga > 0) then
      DMPedidoVenda.fdmPedidoCapa.IndexFieldNames := 'PC_CARGA_ORDEM'
    else
      DMPedidoVenda.fdmPedidoCapa.IndexFieldNames := 'PC_NUMERO';

    // Ordenar conforme configuração
    if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_ORDEM_ITENS_IMP.AsString = 'GRUPO') then
      DMPedidoVenda.fdmPedidoItens.IndexFieldNames := 'PI_FILTRO; PI_GRUPO; PI_DESCRICAO'
    else
    if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_ORDEM_ITENS_IMP.AsString = 'SEQUENCIA') then
      DMPedidoVenda.fdmPedidoItens.IndexFieldNames := 'PI_FILTRO; PI_SEQUENCIA'
    else
      DMPedidoVenda.fdmPedidoItens.IndexFieldNames := 'PI_FILTRO; PI_DESCRICAO';

    DMPedidoVenda.fdmPedidoCapa.Refresh;
    DMPedidoVenda.fdmPedidoItens.Refresh;
    DMPedidoVenda.fdmPedidoFinanceiro.Refresh;

    if FileExists(DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_ARQUIVO_IMPRESSAO.AsString) then
    begin
      if (DMPedidoVenda.fdmPedidoCapa.RecordCount > 0) then
      begin
        // Abro o arquivo para impressão
        DMPedidoVenda.frxPedido.Clear;
        DMPedidoVenda.frxPedido.LoadFromFile(DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_ARQUIVO_IMPRESSAO.AsString);
        DMPedidoVenda.frxPedido.variables['vNomeEmpresa'] := QuotedStr(TGlobal.GetInstance.EmpFantasia);
        DMPedidoVenda.frxPedido.variables['vEndereco'] := QuotedStr(TGlobal.GetInstance.EmpEndereco + ', ' + TGlobal.GetInstance.EmpNumero);
        DMPedidoVenda.frxPedido.variables['vCidade'] := QuotedStr(TGlobal.GetInstance.CidNome + ' - ' + TGlobal.GetInstance.EstSigla);
        DMPedidoVenda.frxPedido.variables['vCep'] := QuotedStr(TGlobal.GetInstance.EmpCep);
        DMPedidoVenda.frxPedido.variables['vBairro'] := QuotedStr(TGlobal.GetInstance.EmpBairro);
        DMPedidoVenda.frxPedido.variables['vTelefone'] := QuotedStr(TGlobal.GetInstance.EmpTelefone);
        DMPedidoVenda.frxPedido.variables['vEspelho'] := QuotedStr(TGlobal.GetInstance.EmpTelefone);
        DMPedidoVenda.frxPedido.ShowReport();
      end;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtInformation, [mbOK], 0);
    end;
  end;
end;

procedure ImprimePedidoCarregamento(pPedido_Inicial, pPedido_Final: integer; pCarga: integer; pAjuste: Currency = -1);
begin
  try
    //Preencher os dados da tabela
    PreencherDadosTabela(pPedido_Inicial, pPedido_Final, pCarga, pAjuste);

    DMPedidoVenda.fdmPedidoCapa.Refresh;
    DMPedidoVenda.fdmPedidoItens.Refresh;
    DMPedidoVenda.fdmPedidoFinanceiro.Refresh;

    if (pCarga > 0) then
      DMPedidoVenda.fdmPedidoCapa.IndexFieldNames := 'PC_CARGA_ORDEM'
    else
      DMPedidoVenda.fdmPedidoCapa.IndexFieldNames := 'PC_NUMERO';

    if (DMPedidoVenda.fdmPedidoCapa.RecordCount > 0) then
    begin
      // Abro o arquivo para impressão
      DMPedidoVenda.frxCarregamento.variables['vNomeEmpresa'] := QuotedStr(TGlobal.GetInstance.EmpFantasia);
      DMPedidoVenda.frxCarregamento.PrepareReport();
      DMPedidoVenda.frxCarregamento.ShowReport();
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtInformation, [mbOK], 0);
    end;
  end;
end;

procedure ImprimePedidoRomaneio(pPedido_Inicial, pPedido_Final: integer; pCarga: integer; pAjuste: Currency = -1);
begin
  try
    //Preencher os dados da tabela
    PreencherDadosTabela(pPedido_Inicial, pPedido_Final, pCarga, pAjuste);

    DMPedidoVenda.fdmPedidoCapa.Refresh;
    DMPedidoVenda.fdmPedidoItens.Refresh;
    DMPedidoVenda.fdmPedidoFinanceiro.Refresh;

    if (pCarga > 0) then
      DMPedidoVenda.fdmPedidoCapa.IndexFieldNames := 'PC_CARGA_ORDEM'
    else
      DMPedidoVenda.fdmPedidoCapa.IndexFieldNames := 'PC_NUMERO';

    if (DMPedidoVenda.fdmPedidoCapa.RecordCount > 0) then
    begin
      // Abro o arquivo para impressão
      DMPedidoVenda.frxRomaneio.variables['vNomeEmpresa'] := QuotedStr(TGlobal.GetInstance.EmpFantasia);
      DMPedidoVenda.frxRomaneio.PrepareReport();
      DMPedidoVenda.frxRomaneio.ShowReport();
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtInformation, [mbOK], 0);
    end;
  end;
end;

procedure AbrirQueryLocalizacaoGeografica(pIdPedidoVenda, pIdVendedor : integer);
begin
  DMPedidoVenda.fdqryLOCALIZACAO_GEOGRAFICA.Close;
  DMPedidoVenda.fdqryLOCALIZACAO_GEOGRAFICA.ParamByName('loc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryLOCALIZACAO_GEOGRAFICA.ParamByName('loc_pedido').AsInteger := pIdPedidoVenda;
  DMPedidoVenda.fdqryLOCALIZACAO_GEOGRAFICA.ParamByName('loc_vendedor').AsInteger := pIdVendedor;
  DMPedidoVenda.fdqryLOCALIZACAO_GEOGRAFICA.Open();
end;

procedure FecharQueryLocalizacaoGeografica;
begin
  DMPedidoVenda.fdqryLOCALIZACAO_GEOGRAFICA.Close;
end;

//Etiquetas
procedure AbrirQueryListaItensEtiquetas(pPedido: integer);
var
  SqlPadrao: String;
begin
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM);
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.SQL.Clear;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.SQL.Add(SqlPadrao);
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.SQL.Add(' where                                                             ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.SQL.Add('  (                                                                ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.SQL.Add('     (tb_pedido_venda_item.pevi_empresa = :pevi_empresa)           ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.SQL.Add('  and                                                              ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.SQL.Add('     (tb_pedido_venda_item.pevi_pedido_venda = :pevi_pedido_venda) ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.SQL.Add('  )                                                                ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.SQL.Add('  order by tb_pedido_venda_item.pevi_sequencia                     ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.ParamByName('pevi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.ParamByName('pevi_pedido_venda').AsInteger := pPedido;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Open();
end;

procedure FecharQueryListaItensEtiquetas();
begin
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Close;
  if (DMPedidoVenda.fdtrnsPedidoVenda.Active) then
    DMPedidoVenda.fdtrnsPedidoVenda.Commit;
end;

procedure AbrirQueryPedidoVendaEtiquetas(pPedInicial, pPedFinal: Integer; pPedidos: string = '');
var
  SqlPadrao: String;
begin
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.Close;
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Clear;

  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add(' select                                                                                            ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('     tb_pedido_venda_item.pevi_pedido_venda,                                                       ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('     tb_pedido_venda_item.pevi_produto,                                                            ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('     coalesce(tb_pedido_venda_item.pevi_pedido_cliente, 0) as pev_cod_ped_cliente,                 ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('     coalesce(tb_nota_fiscal.nf_numero, 0) as pev_nota_fiscal,                                     ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('     (tb_pedido_venda_item.pevi_quantidade * tb_produto.prd_volume) as pev_tot_etiq,               ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('     tb_pedido_venda_item.pevi_quantidade,                                                         ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('     tb_pedido_venda_item.pevi_quantidade_etiqueta,                                                ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('     tb_pedido_venda_item.pevi_quantidade_etiqueta_cx,                                             ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('     tb_pedido_venda_item.pevi_fator_conversao,                                                    ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('     tb_pedido_venda_item.pevi_volume,                                                             ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('     tb_pedido_venda_item.pevi_volume_item,                                                        ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('     tb_cliente.cli_rsocial_nome,                                                                  ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('     tb_cidade.cid_nome,                                                                           ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('     tb_estado.est_sigla,                                                                          ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('     tb_produto.prd_descricao,                                                                     ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('     tb_produto.prd_qtde_caixa,                                                                    ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('     tb_produto.prd_volume,                                                                        ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('     tb_produto.prd_fator_volume,                                                                  ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('     tb_pedido_venda.pev_dt_emissao,                                                               ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('     coalesce(tb_colaborador.col_apelido, ''NAO IDENTIFICADO'') as col_apelido,                    ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('     (select first 1 tb_prod_codigo_barras.prdc_cod_barras from tb_prod_codigo_barras              ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('         where (tb_prod_codigo_barras.prdc_empresa = :pevi_empresa)                                ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('            and (tb_prod_codigo_barras.prdc_produto = tb_pedido_venda_item.pevi_produto)           ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('            and (tb_prod_codigo_barras.prdc_principal =  ''S'')                                    ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('      ) as pevi_cod_barras,                                                                        ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('     tb_pedido_venda_item_grade.pevg_grade,                                                        ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('     tb_pedido_venda_item_grade.pevg_quantidade,                                                   ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('     tb_grade.gra_descricao                                                                        ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add(' from tb_pedido_venda_item                                                                         ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('    left outer join tb_pedido_venda on (tb_pedido_venda_item.pevi_empresa = tb_pedido_venda.pev_empresa) and (tb_pedido_venda_item.pevi_pedido_venda = tb_pedido_venda.pev_id) ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('    left outer join tb_nota_fiscal on (tb_pedido_venda.pev_empresa = tb_nota_fiscal.nf_empresa) and (tb_pedido_venda.pev_nota_fiscal = tb_nota_fiscal.nf_id) and tb_nota_fiscal.nf_entrada_saida = ''S''   ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('    left outer join tb_pedido_venda_item_grade on (tb_pedido_venda_item.pevi_empresa = tb_pedido_venda_item_grade.pevg_empresa) and (tb_pedido_venda_item.pevi_pedido_venda = tb_pedido_venda_item_grade.pevg_pedido_venda) and ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('    (tb_pedido_venda_item.pevi_sequencia = tb_pedido_venda_item_grade.pevg_pedido_venda_item) ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('    left outer join tb_ordem_producao on (tb_pedido_venda_item.pevi_empresa = tb_ordem_producao.op_empresa) and (tb_pedido_venda_item.pevi_pedido_venda = tb_ordem_producao.op_id_origem) and ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('    (tb_pedido_venda_item.pevi_sequencia = tb_ordem_producao.op_seq_origem) ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('    left outer join tb_cliente on (tb_pedido_venda.pev_cliente = tb_cliente.cli_id) ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('    left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cidade.cid_id)         ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('    left outer join tb_estado on (tb_cidade.cid_estado = tb_estado.est_id)          ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('    left outer join tb_produto on (tb_pedido_venda_item.pevi_empresa = tb_produto.prd_empresa) and (tb_pedido_venda_item.pevi_produto = tb_produto.prd_id) ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('    left outer join tb_colaborador on (tb_ordem_producao.op_colaborador = tb_colaborador.col_id) ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('    left outer join tb_grade on (tb_pedido_venda_item_grade.pevg_empresa = tb_grade.gra_empresa) and (tb_pedido_venda_item_grade.pevg_grade = tb_grade.gra_id) ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add(' where                                                             ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('  (                                                                ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('     (tb_pedido_venda_item.pevi_empresa = :pevi_empresa)           ');

  if (Trim(pPedidos) = EmptyStr) then
  begin
    DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('  and                                                              ');
    DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('     (tb_pedido_venda_item.pevi_pedido_venda between :pevi_inicial and :pevi_final) ');
    DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.ParamByName('pevi_inicial').AsInteger := pPedInicial;
    DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.ParamByName('pevi_final').AsInteger := pPedFinal;
  end
  else
    DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add(pPedidos);

  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('  )                                                                ');
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.Add('  order by tb_pedido_venda_item.pevi_sequencia                     ');

//  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqletiquetagrade.txt');

  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.ParamByName('pevi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.Open();
end;

procedure FecharQueryPedidoVendaEtiquetas;
begin
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.Close;
end;

procedure AtualizarQuantidadeItemEtiqueta(pPedido: integer);
var
  Query: TFDQuery;
  vQtde, vValor: Currency;
  registro: TBookmark;
begin
  try
    Query             := TFDQuery.Create(nil);
    Query.Connection  := DMBase.fdconBase;
    Query.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
    Query.SQL.Clear;
    Query.SQL.Add(' UPDATE tb_pedido_venda_item SET                                                                   ');
    Query.SQL.Add('     tb_pedido_venda_item.pevi_quantidade_etiqueta = tb_pedido_venda_item.pevi_quantidade          ');
    Query.SQL.Add(' where                                                                                             ');
    Query.SQL.Add('  (                                                                                                ');
    Query.SQL.Add('      (tb_pedido_venda_item.pevi_empresa = :pevi_empresa)                                          ');
    Query.SQL.Add('   and                                                                                             ');
    Query.SQL.Add('      (tb_pedido_venda_item.pevi_pedido_venda = :pevi_pedido_venda)                                ');
    Query.SQL.Add('   )                                                                                               ');
    Query.ParamByName('pevi_empresa').AsInteger    := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pevi_pedido_venda').AsInteger := pPedido;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AtualizarQuantidadeItemEtiquetaCX(pPedido: integer);
var
  Query, QueryUpDate: TFDQuery;
  vQtde, vValor: Currency;
  registro: TBookmark;
begin
  try
    Query             := TFDQuery.Create(nil);
    Query.Connection  := DMBase.fdconBase;
    Query.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
    Query.SQL.Clear;
    Query.SQL.Add(' Select                             ');
    Query.SQL.Add('     tb_pedido_venda_item.pevi_produto,                 ');
    Query.SQL.Add('     tb_pedido_venda_item.pevi_pedido_venda,            ');
    Query.SQL.Add('     tb_pedido_venda_item.pevi_quantidade,              ');
    Query.SQL.Add('     tb_produto.prd_qtde_caixa,                         ');
    Query.SQL.Add('     case when tb_produto.prd_qtde_caixa > 0 then round(coalesce(tb_pedido_venda_item.pevi_quantidade,0) / coalesce(tb_produto.prd_qtde_caixa,0) + 0.5) ');
    Query.SQL.Add('                                             else 0     ');
    Query.SQL.Add('     end as pevi_etiqueta_cx                            ');
    Query.SQL.Add(' from tb_pedido_venda_item                              ');
    Query.SQL.Add('    left outer join tb_produto on (tb_pedido_venda_item.pevi_empresa = tb_produto.prd_empresa) and (tb_pedido_venda_item.pevi_produto = tb_produto.prd_id) ');
    Query.SQL.Add(' where                                                  ');
    Query.SQL.Add('  (                                                     ');
    Query.SQL.Add('      (tb_pedido_venda_item.pevi_empresa = :pevi_empresa)  ');
    Query.SQL.Add('   and                                                  ');
    Query.SQL.Add('      (tb_pedido_venda_item.pevi_pedido_venda = :pevi_pedido_venda) ');
    Query.SQL.Add('   )                                                    ');
    Query.ParamByName('pevi_empresa').AsInteger    := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pevi_pedido_venda').AsInteger := pPedido;
    Query.Open;
    if Query.RecordCount > 0 then
    begin
      QueryUpDate             := TFDQuery.Create(nil);
      QueryUpDate.Connection  := DMBase.fdconBase;
      QueryUpDate.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
      while not(Query.Eof) do
      begin
        QueryUpDate.SQL.Clear;
        QueryUpDate.SQL.Add(' UPDATE tb_pedido_venda_item SET                                                                   ');
        QueryUpDate.SQL.Add('     tb_pedido_venda_item.pevi_quantidade_etiqueta_cx = :pevi_qtde_etiqueta_cx                     ');
        QueryUpDate.SQL.Add(' where                                                                                             ');
        QueryUpDate.SQL.Add('  (                                                                                                ');
        QueryUpDate.SQL.Add('      (tb_pedido_venda_item.pevi_empresa = :pevi_empresa)                                          ');
        QueryUpDate.SQL.Add('   and                                                                                             ');
        QueryUpDate.SQL.Add('      (tb_pedido_venda_item.pevi_pedido_venda = :pevi_pedido_venda)                                ');
        QueryUpDate.SQL.Add('   and                                                                                             ');
        QueryUpDate.SQL.Add('      (tb_pedido_venda_item.pevi_produto = :pevi_produto)                                          ');
        QueryUpDate.SQL.Add('   )                                                                                               ');
        QueryUpDate.ParamByName('pevi_empresa').AsInteger    := TGlobal.GetInstance.EmpId;
        QueryUpDate.ParamByName('pevi_pedido_venda').AsInteger := pPedido;
        QueryUpDate.ParamByName('pevi_produto').AsInteger := Query.FieldByName('pevi_produto').AsInteger;
        QueryUpDate.ParamByName('pevi_qtde_etiqueta_cx').AsInteger := Query.FieldByName('pevi_etiqueta_cx').AsInteger;
        QueryUpDate.ExecSQL;
        QueryUpDate.Close;
        Query.Next;
      end;
    end;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

//Selecionar Pedidos
procedure AbrirQuerySelecionarPedidos(pDataInicial, pDataFinal: TDate);
begin
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.Close;
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Clear;
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add(' select                                                     ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_pedido_venda.pev_empresa,                           ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_pedido_venda.pev_id,                                ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_pedido_venda.pev_carga,                             ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_pedido_venda.pev_selecionado,                       ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_pedido_venda.pev_carga_ordem,                       ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_pedido_venda.pev_dt_emissao,                        ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_pedido_venda.pev_dt_entrega,                        ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_pedido_venda.pev_cliente,                           ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_pedido_venda.pev_ajuste,                            ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_cliente.cli_rsocial_nome,                           ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_estado.est_sigla,                                   ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_cidade.cid_nome,                                    ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_pedido_venda.pev_valor_total,                       ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_pedido_venda.pev_peso_bruto,                        ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_pedido_venda.pev_peso_liquido,                      ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_pedido_venda.pev_metragem_cubica,                   ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_pedido_venda.pev_volume,                            ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_cliente.cli_endereco,                               ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_cliente.cli_numero,                                 ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_cliente.cli_bairro,                                 ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_cliente.cli_complemento,                            ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_cliente.cli_regiao,                                 ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_pedido_venda.pev_vendedor,                          ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_vendedor.vdr_fantasia_apelido,                      ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_forma_pagto.fpg_descricao,                          ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_pedido_venda.pev_forma_pagamento,                   ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_natureza_operacao.nop_descricao,                    ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_regiao.reg_descricao,                               ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('     (select first 1                                        ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('         coalesce(tb_pedido_venda_item.pevi_produto, 0)     ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('      from tb_pedido_venda_item                             ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('      left outer join tb_produto on (tb_pedido_venda_item.pevi_empresa = tb_produto.prd_empresa) and (tb_pedido_venda_item.pevi_produto = tb_produto.prd_id) ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('      where                                                                                                                                                  ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('      (                                                                                                                                                      ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('        (tb_pedido_venda_item.pevi_empresa = tb_pedido_venda.pev_empresa)                                                                                    ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('       and                                                                                                                                                   ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('        (tb_pedido_venda_item.pevi_pedido_venda = tb_pedido_venda.pev_id)                                                                                    ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('       and                                                                                                                                                   ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('        ((select coalesce (produto_estoque, 0) from sp_produto_estoque_nf (tb_pedido_venda_item.pevi_empresa, tb_pedido_venda_item.pevi_produto, current_date)) < tb_pedido_venda_item.pevi_qtde_estoque ) ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('      ) order by tb_pedido_venda_item.pevi_sequencia) as produto_negativo                                                                                          ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add(' from tb_pedido_venda                                                                                                                                              ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('    left outer join tb_cliente on (tb_pedido_venda.pev_cliente = tb_cliente.cli_id)                     ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('    left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cidade.cid_id)                                                                                        ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('    left outer join tb_estado on (tb_cidade.cid_estado = tb_estado.est_id)                                                                                         ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('    left outer join tb_regiao on (tb_cliente.cli_regiao = tb_regiao.reg_id)                                                                                        ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('    left outer join tb_vendedor on (tb_pedido_venda.pev_vendedor = tb_vendedor.vdr_id)                 ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('    left outer join tb_forma_pagto on (tb_pedido_venda.pev_forma_pagamento = tb_forma_pagto.fpg_id) ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('    left outer join tb_natureza_operacao on (tb_pedido_venda.pev_natureza_operacao = tb_natureza_operacao.nop_id) ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('where (tb_pedido_venda.pev_empresa = :pev_empresa)');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('  and                                         ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('  (                                           ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('    (tb_pedido_venda.pev_status = ''A'')      ');

  if (pDataFinal > 0)then
    DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add(' and (tb_pedido_venda.pev_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and '+ TGlobal.GetInstance.DataSQL(pDataFinal) + ' ) ');

  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('  ) order by tb_pedido_venda.pev_id               ');

  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.ParamByName('pev_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.Open();

end;

procedure FecharQuerySelecionarPedidos();
begin
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.close;
end;

procedure AlterarSelecaoPedidos(pValor: string);
var
  registro: TBookmark;
begin
  if not(DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.Active) then
    Exit;
  registro := DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.GetBookmark;
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.DisableControls;
  try
    DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.First;
    while not(DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.Eof) do
    begin
      if (DMPedidoVenda.fdqrySELECIONAR_PEDIDOSPEV_SELECIONADO.AsString <> pValor) then
      begin
        DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.Edit;
        DMPedidoVenda.fdqrySELECIONAR_PEDIDOSPEV_SELECIONADO.AsString := pValor;
        DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.Post;
      end;
      DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.Next;
    end;
  finally
    if (registro <> nil) and (DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.RecordCount > 0) then
    begin
      DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.GotoBookmark(registro);
      DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.FreeBookmark(registro);
    end;
    DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.Refresh;
    DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.EnableControls;
  end;
end;

procedure AbrirQuerySelecionarItensPedidos(pDataInicial, pDataFinal: TDate);
begin
  DMPedidoVenda.fdqrySEL_PEDIDO_VENDA_ITEM.Close;
  vSqlPadraoBol := TGlobal.GetInstance.RetornarCorpoSql(DMPedidoVenda.fdqrySEL_PEDIDO_VENDA_ITEM);
  DMPedidoVenda.fdqrySEL_PEDIDO_VENDA_ITEM.SQL.Clear;
  DMPedidoVenda.fdqrySEL_PEDIDO_VENDA_ITEM.SQL.Add(vSqlPadraoBol);
  DMPedidoVenda.fdqrySEL_PEDIDO_VENDA_ITEM.SQL.Add('where (tb_pedido_venda_item.pevi_empresa = :pevi_empresa)');
  DMPedidoVenda.fdqrySEL_PEDIDO_VENDA_ITEM.SQL.Add('  and                                         ');
  DMPedidoVenda.fdqrySEL_PEDIDO_VENDA_ITEM.SQL.Add('  (                                           ');
  DMPedidoVenda.fdqrySEL_PEDIDO_VENDA_ITEM.SQL.Add('    (tb_pedido_venda.pev_status = ''A'')      ');

  if (pDataFinal > 0)then
    DMPedidoVenda.fdqrySEL_PEDIDO_VENDA_ITEM.SQL.Add(' and (tb_pedido_venda.pev_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and '+ TGlobal.GetInstance.DataSQL(pDataFinal) + ' ) ');

  DMPedidoVenda.fdqrySEL_PEDIDO_VENDA_ITEM.SQL.Add('  ) order by tb_pedido_venda_item.pevi_pedido_venda, tb_pedido_venda_item.pevi_sequencia ');
  DMPedidoVenda.fdqrySEL_PEDIDO_VENDA_ITEM.ParamByName('pevi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqrySEL_PEDIDO_VENDA_ITEM.Open();
end;

procedure FecharQuerySelecionarItensPedidos();
begin
  DMPedidoVenda.fdqrySEL_PEDIDO_VENDA_ITEM.close;
end;

procedure AbrirQueryPedidosSelecionados();
begin
  DMPedidoVenda.fdqryREL_PED_PRODUCAO.Close;
  DMPedidoVenda.fdqryREL_PED_PRODUCAO.ParamByName('pevi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryREL_PED_PRODUCAO.Open();
end;

procedure DesmarcarTodosPedidosSelecionados(pTransacao: TFDTransaction; pEmpresa: integer = 0);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_PEDIDO_VENDA                    ');
    Query.SQL.Add(' set PEV_SELECIONADO = ''N''               ');
    Query.SQL.Add(' where (PEV_EMPRESA = :PEV_EMPRESA) and   ');
    Query.SQL.Add('       ((PEV_SELECIONADO = ''S'') or (PEV_SELECIONADO IS NULL)) ');

    if (pEmpresa = 0) then
      Query.ParamByName('PEV_EMPRESA').AsInteger  := TGlobal.GetInstance.EmpId
    else
      Query.ParamByName('PEV_EMPRESA').AsInteger  := pEmpresa;
    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

procedure PreencherDadosTabela(pPedido_Inicial, pPedido_Final: integer; pCarga: integer; pAjuste: Currency = -1);
var
  vProporcaoGrade: Currency;
begin
  // Memory Table Capa
  DMPedidoVenda.fdmPedidoCapa.Open;
  DMPedidoVenda.fdmPedidoCapa.EmptyDataSet;
  // Memory Table Itens
  DMPedidoVenda.fdmPedidoItens.Open;
  DMPedidoVenda.fdmPedidoItens.EmptyDataSet;
  // Memory Table Financeiro
  DMPedidoVenda.fdmPedidoFinanceiro.Open;
  DMPedidoVenda.fdmPedidoFinanceiro.EmptyDataSet;
  try
    AbrirQueryImpressaoPedidoMestreFast(pPedido_Inicial, pPedido_Final, pCarga, pAjuste);
    if (DMPedidoVenda.fdqryImprime_Pedido_Mestre.RecordCount > 0) then
    begin

      while not(DMPedidoVenda.fdqryImprime_Pedido_Mestre.Eof) do
      begin

        if (pCarga > 0) then
          DMPedidoVenda.fdmPedidoCapa.IndexFieldNames := 'PC_CARGA_ORDEM'
        else
          DMPedidoVenda.fdmPedidoCapa.IndexFieldNames := 'PC_NUMERO';

        DMPedidoVenda.fdmPedidoCapa.Insert;

        DMPedidoVenda.fdqryPedidoCapaPC_FILTRO.AsString             := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_ID.AsString;

        DMPedidoVenda.fdqryPedidoCapaPC_NUMERO.AsInteger            := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_ID.AsInteger;
        DMPedidoVenda.fdqryPedidoCapaPC_NUMERO_NOTA.AsInteger       := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_NOTA_FISCAL.AsInteger;
        DMPedidoVenda.fdqryPedidoCapaPC_DT_VENDA.AsDateTime         := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_DT_EMISSAO.AsDateTime;
        DMPedidoVenda.fdqryPedidoCapaPC_DT_FATURADO.AsDateTime      := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_DT_FATURAMENTO.AsDateTime;
        DMPedidoVenda.fdqryPedidoCapaPC_DT_PEDIDO.AsDateTime        := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_DT_EMISSAO.AsDateTime;
        DMPedidoVenda.fdqryPedidoCapaPC_USUARIO.AsString            := DMPedidoVenda.fdqryImprime_Pedido_MestreUSU_NOME.AsString;

        DMPedidoVenda.fdqryPedidoCapaPC_CLIENTE.AsInteger           := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_CLIENTE.AsInteger;
        DMPedidoVenda.fdqryPedidoCapaPC_NOME_CLIENTE.AsString       := DMPedidoVenda.fdqryImprime_Pedido_MestreCLI_RSOCIAL_NOME.AsString;
        DMPedidoVenda.fdqryPedidoCapaPC_FANTASIA.AsString           := DMPedidoVenda.fdqryImprime_Pedido_MestreCLI_FANTASIA_APELIDO.AsString;
        DMPedidoVenda.fdqryPedidoCapaPC_TELEFONE.AsString           := DMPedidoVenda.fdqryImprime_Pedido_MestreCLI_TELEFONE.AsString;
        DMPedidoVenda.fdqryPedidoCapaPC_ENDERECO.AsString           := DMPedidoVenda.fdqryImprime_Pedido_MestreCLI_ENDERECO.AsString + ' ' +
                                                                       DMPedidoVenda.fdqryImprime_Pedido_MestreCLI_NUMERO.AsString;
        DMPedidoVenda.fdqryPedidoCapaPC_BAIRRO.AsString             := DMPedidoVenda.fdqryImprime_Pedido_MestreCLI_BAIRRO.AsString;
        DMPedidoVenda.fdqryPedidoCapaPC_CIDADE.AsString             := DMPedidoVenda.fdqryImprime_Pedido_MestreCID_NOME.AsString;
        DMPedidoVenda.fdqryPedidoCapaPC_ESTADO.AsString             := DMPedidoVenda.fdqryImprime_Pedido_MestreEST_SIGLA.AsString;
        DMPedidoVenda.fdqryPedidoCapaPC_CEP.AsString                := TGlobal.GetInstance.FormatarCampo('CEP', DMPedidoVenda.fdqryImprime_Pedido_MestreCLI_CEP.AsString);

        DMPedidoVenda.fdmPedidoCapaPC_ENTREGA_CODIGO.AsInteger      :=  0;
        if (DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_ENDERECO_ENTREGA.AsInteger > 0) then
        begin
          DMPedidoVenda.fdmPedidoCapaPC_ENTREGA_CODIGO.AsInteger  := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_ENDERECO_ENTREGA.AsInteger;
          DMPedidoVenda.fdmPedidoCapaPC_ENTREGA_ENDERECO.AsString := DMPedidoVenda.fdqryImprime_Pedido_MestreEND_ENDERECO.AsString + ' ' +
                                                                       DMPedidoVenda.fdqryImprime_Pedido_MestreEND_NUMERO.AsString;
          DMPedidoVenda.fdmPedidoCapaPC_ENTREGA_BAIRRO.AsString   := DMPedidoVenda.fdqryImprime_Pedido_MestreEND_BAIRRO.AsString;
          DMPedidoVenda.fdmPedidoCapaPC_ENTREGA_CIDADE.AsString   := DMPedidoVenda.fdqryImprime_Pedido_MestreEND_CID_NOME.AsString;
          DMPedidoVenda.fdmPedidoCapaPC_ENTREGA_ESTADO.AsString   := DMPedidoVenda.fdqryImprime_Pedido_MestreEND_EST_SIGLA.AsString;
          DMPedidoVenda.fdmPedidoCapaPC_ENTREGA_CEP.AsString      := TGlobal.GetInstance.FormatarCampo('CEP', DMPedidoVenda.fdqryImprime_Pedido_MestreEND_CEP.AsString);
          DMPedidoVenda.fdmPedidoCapaPC_ENTREGA_CNPJ.AsString     := TGlobal.GetInstance.FormatarCampo('CNPJ', DMPedidoVenda.fdqryImprime_Pedido_MestreEND_CNPJ.AsString);
        end;

        if (DMPedidoVenda.fdqryImprime_Pedido_MestreCLI_TIPO_PESSOA.AsString = 'F') then
        DMPedidoVenda.fdqryPedidoCapaPC_CNPJ_CPF.AsString         := TGlobal.GetInstance.FormatarCampo('CPF', DMPedidoVenda.fdqryImprime_Pedido_MestreCLI_CNPJ_CPF.AsString)
        else
        DMPedidoVenda.fdqryPedidoCapaPC_CNPJ_CPF.AsString         := TGlobal.GetInstance.FormatarCampo('CNPJ', DMPedidoVenda.fdqryImprime_Pedido_MestreCLI_CNPJ_CPF.AsString);

        DMPedidoVenda.fdqryPedidoCapaPC_IE_CI.AsString              := DMPedidoVenda.fdqryImprime_Pedido_MestreCLI_IE_RG.AsString;

        DMPedidoVenda.fdqryPedidoCapaPC_VENDEDOR.AsInteger          := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_VENDEDOR.AsInteger;
        DMPedidoVenda.fdqryPedidoCapaPC_NOME_VENDEDOR.AsString      := DMPedidoVenda.fdqryImprime_Pedido_MestreVDR_RSOCIAL_NOME.AsString;
        DMPedidoVenda.fdqryPedidoCapaPC_NUMERO_PED_VEND.AsInteger   := DMPedidoVenda.fdqryImprime_Pedido_MestreRECP_ID.AsInteger;
        DMPedidoVenda.fdqryPedidoCapaPC_CARGA.AsInteger             := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_CARGA.AsInteger;
        DMPedidoVenda.fdmPedidoCapaPC_CARGA_ORDEM.AsInteger         := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_CARGA_ORDEM.AsInteger;
        DMPedidoVenda.fdqryPedidoCapaPC_TRANSPORTADOR.AsInteger     := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_TRANSPORTADOR.AsInteger;
        DMPedidoVenda.fdqryPedidoCapaPC_NOME_TRANSPORTADOR.AsString := DMPedidoVenda.fdqryImprime_Pedido_MestreTRANSP_RSOCIAL_NOME.AsString;

        case DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_TIPO_FRETE.AsInteger of
          0 : DMPedidoVenda.fdqryPedidoCapaPC_TIPO_FRETE.AsString := 'EMITENTE';
          1 : DMPedidoVenda.fdqryPedidoCapaPC_TIPO_FRETE.AsString := 'DESTINATARIO';
          2 : DMPedidoVenda.fdqryPedidoCapaPC_TIPO_FRETE.AsString := 'TERCEIROS';
          3 : DMPedidoVenda.fdqryPedidoCapaPC_TIPO_FRETE.AsString := 'SEM FRETE';
        end;

        DMPedidoVenda.fdqryPedidoCapaPC_FORMA_PGTO.AsInteger        := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_FORMA_PAGAMENTO.AsInteger;
        DMPedidoVenda.fdqryPedidoCapaPC_DESC_FORMA_PGTO.AsString    := DMPedidoVenda.fdqryImprime_Pedido_MestreFPG_DESCRICAO.AsString;
        DMPedidoVenda.fdqryPedidoCapaPC_AJUSTE.AsCurrency           := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_AJUSTE.AsCurrency;
        DMPedidoVenda.fdmPedidoCapaPC_PARCELAS.AsString             := UClassPedidoVenda.RetornarDescricaoParcelas(DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_ID.AsInteger);

        DMPedidoVenda.fdqryPedidoCapaPC_PESO.AsCurrency             := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_PESO_BRUTO.AsCurrency;
        DMPedidoVenda.fdqryPedidoCapaPC_PESO_LIQUIDO.AsCurrency     := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_PESO_LIQUIDO.AsCurrency;
        DMPedidoVenda.fdqryPedidoCapaPC_QTDE_ITENS.AsCurrency       := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_QTDE_ITENS.AsCurrency;
        DMPedidoVenda.fdqryPedidoCapaPC_VOLUME.AsCurrency           := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_VOLUME.AsCurrency;
        DMPedidoVenda.fdqryPedidoCapaPC_VLR_ACRESCIMO.AsCurrency    := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_VALOR_ACRESCIMO.AsCurrency;
        DMPedidoVenda.fdqryPedidoCapaPC_VLR_DESCONTO.AsCurrency     := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_VALOR_DESCONTO.AsCurrency;
        DMPedidoVenda.fdqryPedidoCapaPC_VLR_PRODUTOS.AsCurrency     := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_SUB_TOTAL.AsCurrency;
        DMPedidoVenda.fdqryPedidoCapaPC_VLR_TOTAL.AsCurrency        := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_VALOR_TOTAL.AsCurrency;

        DMPedidoVenda.fdmPedidoCapaPC_VALOR_IPI.AsCurrency        := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_VALOR_IPI.AsCurrency;
        DMPedidoVenda.fdmPedidoCapaPC_VALOR_ST.AsCurrency         := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_VALOR_ST.AsCurrency;
        DMPedidoVenda.fdmPedidoCapaPC_TOTAL_GERAL.AsCurrency      := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_TOTAL_GERAL.AsCurrency;

        DMPedidoVenda.fdqryPedidoCapaPC_OBSERVACAO.AsString         := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_OBSERVACAO.AsString;
        DMPedidoVenda.fdmPedidoCapa.Post;

        AbrirQueryImpressaoPedidoFinanceiroFast(DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_ID.AsInteger);
        DMPedidoVenda.fdqryImprime_Pedido_Financeiro.First;
        if (DMPedidoVenda.fdqryImprime_Pedido_Financeiro.RecordCount > 0) then
        begin
          while not(DMPedidoVenda.fdqryImprime_Pedido_Financeiro.Eof) do
          begin

            DMPedidoVenda.fdmPedidoFinanceiro.Insert;

              DMPedidoVenda.fdqryPedidoFinanceiroPF_FILTRO.AsString          := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_ID.AsString;
              DMPedidoVenda.fdqryPedidoFinanceiroPF_DOCUMENTO.AsString       := DMPedidoVenda.fdqryImprime_Pedido_FinanceiroREC_DOCUMENTO.AsString;
              DMPedidoVenda.fdqryPedidoFinanceiroPF_VLR_DOCUMENTO.AsCurrency := DMPedidoVenda.fdqryImprime_Pedido_FinanceiroVALOR_DOCUMENTO.AsCurrency;
              DMPedidoVenda.fdqryPedidoFinanceiroPF_DT_VENCIMENTO.AsDateTime := DMPedidoVenda.fdqryImprime_Pedido_FinanceiroREC_DT_VENCIMENTO.AsDateTime;

            DMPedidoVenda.fdmPedidoFinanceiro.Post;

            DMPedidoVenda.fdqryImprime_Pedido_Financeiro.Next;
          end;
        end;

        AbrirQueryImpressaoPedidoDetalheFast(DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_ID.AsInteger);

        if (DMPedidoVenda.fdqryImprime_Pedido_Detalhe.RecordCount > 0) then
        begin
          while not(DMPedidoVenda.fdqryImprime_Pedido_Detalhe.Eof) do
          begin

            DMPedidoVenda.fdmPedidoItens.Insert;
            DMPedidoVenda.fdqryPedidoItensPI_FILTRO.AsString             := DMPedidoVenda.fdqryImprime_Pedido_DetalhePEVI_PEDIDO_VENDA.AsString;

            if (DMPedidoVenda.fdqryImprime_Pedido_DetalhePEVI_UTILIZAR_GRADE.AsString = 'S') then
            begin
              vProporcaoGrade := (((DMPedidoVenda.fdqryImprime_Pedido_DetalhePEVG_QUANTIDADE.AsFloat
                                  * DMPedidoVenda.fdqryImprime_Pedido_DetalhePEVG_PRECO_VENDA.AsCurrency) * 100) /
                                    DMPedidoVenda.fdqryImprime_Pedido_DetalhePEVI_SUB_TOTAL.AsFloat);

              DMPedidoVenda.fdqryPedidoItensPI_SEQUENCIA.AsInteger       := DMPedidoVenda.fdqryImprime_Pedido_Detalhe.RecNo + 1;
              DMPedidoVenda.fdqryPedidoItensPI_PRODUTO.AsInteger         := DMPedidoVenda.fdqryImprime_Pedido_DetalhePEVI_PRODUTO.AsInteger;
              DMPedidoVenda.fdmPedidoItensPI_CODIGO.AsSTring             := DMPedidoVenda.fdqryImprime_Pedido_DetalhePEVI_PRODUTO.AsString + '.' + DMPedidoVenda.fdqryImprime_Pedido_DetalhePEVG_GRADE.AsString;
              DMPedidoVenda.fdmPedidoItensPI_GRADE.AsInteger             := DMPedidoVenda.fdqryImprime_Pedido_DetalhePEVG_GRADE.AsInteger;
              DMPedidoVenda.fdqryPedidoItensPI_DESCRICAO.AsString        := DMPedidoVenda.fdqryImprime_Pedido_DetalhePRD_DESCRICAO.AsString + ' - ' + DMPedidoVenda.fdqryImprime_Pedido_DetalheGRA_DESCRICAO.AsString;
              DMPedidoVenda.fdqryPedidoItensPI_UNIDADE.AsString          := DMPedidoVenda.fdqryImprime_Pedido_DetalhePEVI_UN_VENDA.AsString;
              DMPedidoVenda.fdqryPedidoItensPI_DESC_UNIDADE.AsString     := DMPedidoVenda.fdqryImprime_Pedido_DetalheUN_DESCRICAO.AsString;
              DMPedidoVenda.fdqryPedidoItensPI_QTDE.AsCurrency           := DMPedidoVenda.fdqryImprime_Pedido_DetalhePEVG_QUANTIDADE.AsFloat;
              DMPedidoVenda.fdqryPedidoItensPI_UNITARIO.AsCurrency       := DMPedidoVenda.fdqryImprime_Pedido_DetalhePEVG_PRECO_VENDA.AsCurrency;
              DMPedidoVenda.fdqryPedidoItensPI_SUB_TOTAL.AsCurrency      := (DMPedidoVenda.fdqryImprime_Pedido_DetalhePEVG_QUANTIDADE.AsFloat
                                                                             * DMPedidoVenda.fdqryImprime_Pedido_DetalhePEVG_PRECO_VENDA.AsCurrency);
              DMPedidoVenda.fdqryPedidoItensPI_VLR_ITEM.AsCurrency       := DMPedidoVenda.fdqryImprime_Pedido_DetalhePEVI_VALOR_TOTAL.AsCurrency * vProporcaoGrade / 100;

              DMPedidoVenda.fdqryPedidoItensPI_VLR_DESCONTO.AsCurrency   := DMPedidoVenda.fdqryImprime_Pedido_DetalhePEVI_VALOR_DESCONTO.AsCurrency * vProporcaoGrade / 100;
              DMPedidoVenda.fdqryPedidoItensPI_VLR_ACRESCIMO.AsCurrency  := DMPedidoVenda.fdqryImprime_Pedido_DetalhePEVI_VALOR_ACRESCIMO.AsCurrency * vProporcaoGrade / 100;

              DMPedidoVenda.fdqryPedidoItensPI_VOLUME.AsCurrency         := DMPedidoVenda.fdqryImprime_Pedido_DetalhePEVI_VOLUME_ITEM.AsCurrency * vProporcaoGrade / 100;

              DMPedidoVenda.fdmPedidoItensPI_VALOR_IPI.AsCurrency        := DMPedidoVenda.fdqryImprime_Pedido_DetalhePVNF_IPI_VALOR.AsCurrency * vProporcaoGrade / 100;
              DMPedidoVenda.fdmPedidoItensPI_ALIQ_IPI.AsCurrency         := DMPedidoVenda.fdqryImprime_Pedido_DetalhePVNF_IPI_ALIQ.AsCurrency;
              DMPedidoVenda.fdmPedidoItensPI_VALOR_ICMS.AsCurrency       := DMPedidoVenda.fdqryImprime_Pedido_DetalhePVNF_ICMS_VALOR.AsCurrency * vProporcaoGrade / 100;
              DMPedidoVenda.fdmPedidoItensPI_ALIQ_ICMS.AsCurrency        := DMPedidoVenda.fdqryImprime_Pedido_DetalhePVNF_ICMS_ALIQ.AsCurrency;
              DMPedidoVenda.fdmPedidoItensPI_VALOR_ST.AsCurrency         := DMPedidoVenda.fdqryImprime_Pedido_DetalhePVNF_ICMS_ST_VALOR.AsCurrency  * vProporcaoGrade / 100;
              DMPedidoVenda.fdmPedidoItensPI_TOTAL_GERAL.AsCurrency      := DMPedidoVenda.fdqryImprime_Pedido_DetalhePEVI_TOTAL_GERAL.AsCurrency  * vProporcaoGrade / 100;
              DMPedidoVenda.fdmPedidoItensPI_OBSERVACAO.AsString         := DMPedidoVenda.fdqryImprime_Pedido_DetalhePEVG_OBS.AsString;

              DMPedidoVenda.fdmPedidoItensPI_DOLAR_NET_UN.AsCurrency     := DMPedidoVenda.fdqryImprime_Pedido_DetalhePEVI_VALOR_DOLLAR_UN.AsCurrency;
              DMPedidoVenda.fdmPedidoItensPI_ALIQ_COFINS.AsCurrency      := DMPedidoVenda.fdqryImprime_Pedido_DetalhePVNF_PIS_ALIQ.AsCurrency;
              DMPedidoVenda.fdmPedidoItensPI_ALIQ_PIS.AsCurrency         := DMPedidoVenda.fdqryImprime_Pedido_DetalhePVNF_CONFINS_ALIQ.AsCurrency;
            end
            else
            begin
              DMPedidoVenda.fdqryPedidoItensPI_SEQUENCIA.AsInteger       := DMPedidoVenda.fdqryImprime_Pedido_DetalhePEVI_SEQUENCIA.AsInteger;
              DMPedidoVenda.fdqryPedidoItensPI_PRODUTO.AsInteger         := DMPedidoVenda.fdqryImprime_Pedido_DetalhePEVI_PRODUTO.AsInteger;
              DMPedidoVenda.fdmPedidoItensPI_CODIGO.AsInteger          := DMPedidoVenda.fdqryImprime_Pedido_DetalhePEVI_PRODUTO.AsInteger;
              DMPedidoVenda.fdqryPedidoItensPI_DESCRICAO.AsString        := DMPedidoVenda.fdqryImprime_Pedido_DetalhePRD_DESCRICAO.AsString;
              DMPedidoVenda.fdqryPedidoItensPI_UNIDADE.AsString          := DMPedidoVenda.fdqryImprime_Pedido_DetalhePEVI_UN_VENDA.AsString;
              DMPedidoVenda.fdqryPedidoItensPI_DESC_UNIDADE.AsString     := DMPedidoVenda.fdqryImprime_Pedido_DetalheUN_DESCRICAO.AsString;
              DMPedidoVenda.fdqryPedidoItensPI_QTDE.AsCurrency           := DMPedidoVenda.fdqryImprime_Pedido_DetalhePEVI_QUANTIDADE.AsCurrency;
              DMPedidoVenda.fdqryPedidoItensPI_UNITARIO.AsCurrency       := DMPedidoVenda.fdqryImprime_Pedido_DetalhePEVI_VALOR_UNITARIO.AsCurrency;
              DMPedidoVenda.fdqryPedidoItensPI_VLR_ITEM.AsCurrency       := DMPedidoVenda.fdqryImprime_Pedido_DetalhePEVI_VALOR_TOTAL.AsCurrency;
              DMPedidoVenda.fdqryPedidoItensPI_SUB_TOTAL.AsCurrency      := DMPedidoVenda.fdqryImprime_Pedido_DetalhePEVI_SUB_TOTAL.AsCurrency;
              DMPedidoVenda.fdqryPedidoItensPI_VLR_DESCONTO.AsCurrency   := DMPedidoVenda.fdqryImprime_Pedido_DetalhePEVI_VALOR_DESCONTO.AsCurrency;
              DMPedidoVenda.fdqryPedidoItensPI_VLR_ACRESCIMO.AsCurrency  := DMPedidoVenda.fdqryImprime_Pedido_DetalhePEVI_VALOR_ACRESCIMO.AsCurrency;

              DMPedidoVenda.fdqryPedidoItensPI_VOLUME.AsCurrency         := DMPedidoVenda.fdqryImprime_Pedido_DetalhePEVI_VOLUME_ITEM.AsCurrency;
              DMPedidoVenda.fdqryPedidoItensPI_VOLUME.AsCurrency         := DMPedidoVenda.fdqryImprime_Pedido_DetalhePEVI_VOLUME_ITEM.AsCurrency;

              DMPedidoVenda.fdmPedidoItensPI_VALOR_IPI.AsCurrency        := DMPedidoVenda.fdqryImprime_Pedido_DetalhePVNF_IPI_VALOR.AsCurrency;
              DMPedidoVenda.fdmPedidoItensPI_ALIQ_IPI.AsCurrency         := DMPedidoVenda.fdqryImprime_Pedido_DetalhePVNF_IPI_ALIQ.AsCurrency;
              DMPedidoVenda.fdmPedidoItensPI_VALOR_ICMS.AsCurrency       := DMPedidoVenda.fdqryImprime_Pedido_DetalhePVNF_ICMS_VALOR.AsCurrency;
              DMPedidoVenda.fdmPedidoItensPI_ALIQ_ICMS.AsCurrency        := DMPedidoVenda.fdqryImprime_Pedido_DetalhePVNF_ICMS_ALIQ.AsCurrency;
              DMPedidoVenda.fdmPedidoItensPI_VALOR_ST.AsCurrency         := DMPedidoVenda.fdqryImprime_Pedido_DetalhePVNF_ICMS_ST_VALOR.AsCurrency;
              DMPedidoVenda.fdmPedidoItensPI_TOTAL_GERAL.AsCurrency      := DMPedidoVenda.fdqryImprime_Pedido_DetalhePEVI_TOTAL_GERAL.AsCurrency;
              DMPedidoVenda.fdmPedidoItensPI_OBSERVACAO.AsString         := DMPedidoVenda.fdqryImprime_Pedido_DetalhePEVI_OBSERVACAO.AsString;

              DMPedidoVenda.fdmPedidoItensPI_DOLAR_NET_UN.AsCurrency     := DMPedidoVenda.fdqryImprime_Pedido_DetalhePEVI_VALOR_DOLLAR_UN.AsCurrency;
              DMPedidoVenda.fdmPedidoItensPI_ALIQ_COFINS.AsCurrency      := DMPedidoVenda.fdqryImprime_Pedido_DetalhePVNF_PIS_ALIQ.AsCurrency;
              DMPedidoVenda.fdmPedidoItensPI_ALIQ_PIS.AsCurrency         := DMPedidoVenda.fdqryImprime_Pedido_DetalhePVNF_CONFINS_ALIQ.AsCurrency;
            end;

            DMPedidoVenda.fdqryPedidoItensPI_MARCA.AsString            := DMPedidoVenda.fdqryImprime_Pedido_DetalhePMAR_DESCRICAO.AsString;
            DMPedidoVenda.fdqryPedidoItensPI_GRUPO.AsString            := DMPedidoVenda.fdqryImprime_Pedido_DetalhePGRU_DESCRICAO.AsString;

            DMPedidoVenda.fdmPedidoItens.Post;

            DMPedidoVenda.fdqryImprime_Pedido_Detalhe.Next;
          end;
        end;

        DMPedidoVenda.fdqryImprime_Pedido_Mestre.Next;
      end;
    end;

  finally
    FreeAndNil(vHint);
  end;
end;

// Juntar Pedidos de Venda
procedure AbrirQueryJuntarPedidos(pCliente, pCarga: Integer);
var
  SqlPadrao: String;
begin
  UClassPedidoVenda.DesmarcarTodosPedidosSelecionados(DMPedidoVenda.fdtrnsPedidoVenda);

  DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTAR.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTAR);
  DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTAR.SQL.Clear;
  DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTAR.SQL.Add(SqlPadrao);
  DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTAR.SQL.Add(' where (tb_pedido_venda.pev_empresa = :pev_empresa )');
  //Código pedido do cliente
  if (pCliente > 0) then
    DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTAR.SQL.Add(' and (tb_pedido_venda.pev_cliente = ' + IntToStr(pCliente) + ')' );

  if (pCarga > 0) then
  begin
    DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTAR.SQL.Add(' and (tb_pedido_venda.pev_carga = ' + IntToStr(pCarga) + ')' );
    DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTAR.SQL.Add(' and (tb_pedido_venda.pev_status = ''G'')' );
  end
  else
    DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTAR.SQL.Add(' and (tb_pedido_venda.pev_status = ''A'')' );

  DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTAR.SQL.Add(' order by tb_pedido_venda.pev_id desc');
  DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTAR.ParamByName('pev_empresa').AsInteger := TGlobal.FInstance.GetInstance.EmpId;
  DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTAR.Open();
end;

procedure AbrirQueryJuntarItens(pPedido: integer);
begin
  DMPedidoVenda.fdqryJUNTAR_PEDIDO_VENDA_ITEM.Close;
  DMPedidoVenda.fdqryJUNTAR_PEDIDO_VENDA_ITEM.ParamByName('pevi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryJUNTAR_PEDIDO_VENDA_ITEM.ParamByName('pevi_pedido_venda').AsInteger := pPedido;
  DMPedidoVenda.fdqryJUNTAR_PEDIDO_VENDA_ITEM.Open();
end;

procedure AbrirQueryJuntarItemNF(pPedido, pItem: Integer);
begin
  DMPedidoVenda.fdqryJUNTAR_PEDIDO_VENDA_ITEM_NF.Close;
  DMPedidoVenda.fdqryJUNTAR_PEDIDO_VENDA_ITEM_NF.ParamByName('pvnf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryJUNTAR_PEDIDO_VENDA_ITEM_NF.ParamByName('pvnf_pedido_venda').AsInteger := pPedido;
  DMPedidoVenda.fdqryJUNTAR_PEDIDO_VENDA_ITEM_NF.ParamByName('pvnf_sequencia').AsInteger := pItem;
  DMPedidoVenda.fdqryJUNTAR_PEDIDO_VENDA_ITEM_NF.Open();
end;

procedure AbrirQueryJuntarGradesItem(pPedido, pItem: Integer);
begin
  // Abrir Query Pedido Itens
  DMPedidoVenda.fdqryJUNTAR_PEDIDO_VENDA_ITEM_GRADE.Close;
  DMPedidoVenda.fdqryJUNTAR_PEDIDO_VENDA_ITEM_GRADE.ParamByName('pevg_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryJUNTAR_PEDIDO_VENDA_ITEM_GRADE.ParamByName('pevg_pedido').AsInteger  := pPedido;
  DMPedidoVenda.fdqryJUNTAR_PEDIDO_VENDA_ITEM_GRADE.ParamByName('pevg_item').AsInteger    := pItem;
  DMPedidoVenda.fdqryJUNTAR_PEDIDO_VENDA_ITEM_GRADE.Open();
end;

procedure FecharQueryJuntarPedidos;
begin
  DMPedidoVenda.fdqryJUNTAR_PEDIDO_VENDA_ITEM_GRADE.Close;
  DMPedidoVenda.fdqryJUNTAR_PEDIDO_VENDA_ITEM_NF.Close;
  DMPedidoVenda.fdqryJUNTAR_PEDIDO_VENDA_ITEM.Close;
  DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTAR.Close;
  DMPedidoVenda.fdmtbPEDIDO_JUNTAR_PARCELAS.Close;
  DMPedidoVenda.fdmtbPEDIDO_JUNTAR.Close;
end;

procedure LimparCapaJuntarPedidos();
begin
  // Limpar campos Capa
  DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_VENDEDOR.Clear;
  DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_TRANSPORTADOR.Clear;
  DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_FORMA_PGTO.Clear;
  DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_CLASSIFICACAO.Clear;
  DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_SUPERVISOR.Clear;
  DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_PLANO_CONTAS.Clear;
  DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_AJUSTE.Clear;
  DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_COMISSAO.Clear;
  DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_TIPO_FRETE.Clear;
  DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_NAT_OP.Clear;
  DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_TABELA_PRECO.Clear;
  DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_ACRSC_DESC_NF.Clear;
  DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_TIPO_DESC.Clear;
  DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_DESCONTO.Clear;
  DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_DESTACAR_TRANSP.Clear;
  DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_DESP_ACESSORIA.Clear;
  DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_TIPO_ACRESC.Clear;
  DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_ACRESCIMO.Clear;
  DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_NR_PARCELAS.Clear;
  DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_TRIBUTA_ICMS.Clear;
  DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_TRIBUTA_IPI.Clear;
  DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_END_ENTREGA.Clear;
  DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_COMISSAO_SUP.Clear;
  DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_PRAZO_PARCELAS.Clear;
end;

procedure PreencherDadosParcelas;
begin
  if not(DMPedidoVenda.fdmtbPEDIDO_JUNTAR_PARCELAS.Active) then
    DMPedidoVenda.fdmtbPEDIDO_JUNTAR_PARCELAS.Open;
  DMPedidoVenda.fdmtbPEDIDO_JUNTAR_PARCELAS.EmptyDataSet;
  if (DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_PRAZO_PARCELAS.AsString <> EmptyStr) then
  begin
    UClassPedidoVenda.AbrirQueryListaParcelas(DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_ID.AsInteger);
    try
      DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_PARCELAS.First;
      while not(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_PARCELAS.Eof) do
      begin
        DMPedidoVenda.fdmtbPEDIDO_JUNTAR_PARCELAS.Insert;
        DMPedidoVenda.fdmtbPEDIDO_JUNTAR_PARCELASPEVP_SEQUENCIA.AsInteger    := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_PARCELASPEVP_SEQUENCIA.AsInteger;
        DMPedidoVenda.fdmtbPEDIDO_JUNTAR_PARCELASPEVP_DIAS.AsInteger         := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_PARCELASPEVP_DIAS.AsInteger;
        DMPedidoVenda.fdmtbPEDIDO_JUNTAR_PARCELASPEVP_ESPECIE_MOEDA.AsString := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_PARCELASPEVP_ESPECIE_MOEDA.AsString;
        DMPedidoVenda.fdmtbPEDIDO_JUNTAR_PARCELAS.Post;
        DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_PARCELAS.Next;
      end;
    finally
      UClassPedidoVenda.FecharQueryListaParcelas;
    end;
  end;
end;

procedure PreencherDadosCapaPedido();
var
  vRegistro: Integer;
  vFiltro: string;
  vPrimeiroPedido: Boolean;
begin
  vPrimeiroPedido := True;
  LimparCapaJuntarPedidos();
  vRegistro := DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_ID.AsInteger;
  DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTAR.DisableControls;
  vFiltro := DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTAR.Filter;
  DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTAR.Filtered := False;
  DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTAR.Filter := 'pev_selecionado = ''S''';
  DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTAR.Filtered := True;
  try

    DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTAR.First;
    while not(DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTAR.Eof) do
    begin
      if (vPrimeiroPedido) then
      begin
        DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_CARGA.AsInteger            := DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_CARGA.AsInteger;
        DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_CARGA_ORDEM.AsInteger      := DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_CARGA_ORDEM.AsInteger;
        DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_VENDEDOR.AsInteger         := DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_VENDEDOR.AsInteger;
        DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_FORMA_PGTO.AsInteger       := DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_FORMA_PAGAMENTO.AsInteger;
        DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_PRAZO_PARCELAS.AsString    := UClassPedidoVenda.RetornarDescricaoParcelas(DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_ID.AsInteger);
        DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_CLASSIFICACAO.AsInteger    := DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_CLASSIFICACAO.AsInteger;
        DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_SUPERVISOR.AsInteger       := DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_SUPERVISOR.AsInteger;
        DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_PLANO_CONTAS.AsInteger     := DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_PLANO_CONTAS.AsInteger;
        DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_AJUSTE.AsCurrency          := DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_AJUSTE.AsInteger;
        DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_COMISSAO.AsCurrency        := DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_COMISSAO.AsCurrency;
        DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_TIPO_FRETE.AsInteger       := DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_TIPO_FRETE.AsInteger;
        DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_TRANSPORTADOR.AsInteger    := DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_TRANSPORTADOR.AsInteger;
        DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_NAT_OP.AsInteger           := DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_NATUREZA_OPERACAO.AsInteger;
        DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_TABELA_PRECO.AsInteger     := DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_TABELA_PRECO.AsInteger;
        if (DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_ACRESC_DESC_NF.AsString <> EmptyStr) then
          DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_ACRSC_DESC_NF.AsString     := DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_ACRESC_DESC_NF.AsString
        else
          DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_ACRSC_DESC_NF.AsString   := 'N';
        DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_TIPO_DESC.AsString         := DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_TIPO_DESCONTO.AsString;
        DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_DESCONTO.AsCurrency        := DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_DESCONTO.AsCurrency;
        DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_DESTACAR_TRANSP.AsString   := DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_DESTACAR_TRANSP.AsString;
        DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_DESP_ACESSORIA.AsCurrency  := DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_DESP_ACESSORIA.AsCurrency;
        DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_TIPO_ACRESC.AsString       := DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_TIPO_ACRESCIMO.AsString;
        DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_ACRESCIMO.AsCurrency       := DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_ACRESCIMO.AsCurrency;
        DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_NR_PARCELAS.AsInteger      := DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_NR_PARCELAS.AsInteger;
        DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_TRIBUTA_ICMS.AsString      := DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_TRIBUTA_ICMS.AsString;
        DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_TRIBUTA_IPI.AsString       := DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_TRIBUTA_IPI.AsString;
        DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_END_ENTREGA.AsInteger      := DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_ENDERECO_ENTREGA.AsInteger;
        DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_COMISSAO_SUP.AsCurrency    := DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_COMISSAO_SUPERVISOR.AsCurrency;

        DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_OBSERVACAO.AsString := DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_OBSERVACAO.AsString;
        DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_OBS_NOTA.AsString   := DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_OBS_NOTA.AsString;
        vPrimeiroPedido := False;
      end
      else
      begin
        if ((DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_CARGA_ORDEM.AsInteger < DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_CARGA_ORDEM.AsInteger)
           and (DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_CARGA_ORDEM.AsInteger > 0)) or (DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_CARGA_ORDEM.AsInteger = 0) then
          DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_CARGA_ORDEM.AsInteger := DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_CARGA_ORDEM.AsInteger;

        if not(DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_VENDEDOR.AsInteger = DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_VENDEDOR.AsInteger) then
          DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_VENDEDOR.Clear;
        if not(DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_FORMA_PGTO.AsInteger = DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_FORMA_PAGAMENTO.AsInteger) then
          DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_FORMA_PGTO.Clear;
        if not(DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_PRAZO_PARCELAS.AsString = UClassPedidoVenda.RetornarDescricaoParcelas(DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_ID.AsInteger)) then
          DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_PRAZO_PARCELAS.Clear;
        if not(DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_CLASSIFICACAO.AsInteger = DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_CLASSIFICACAO.AsInteger) then
          DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_CLASSIFICACAO.Clear;
        if not(DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_SUPERVISOR.AsInteger = DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_SUPERVISOR.AsInteger) then
          DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_SUPERVISOR.Clear;
        if not(DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_PLANO_CONTAS.AsInteger = DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_PLANO_CONTAS.AsInteger) then
          DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_PLANO_CONTAS.Clear;
        if not(DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_AJUSTE.AsString = DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_AJUSTE.AsString) then
          DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_AJUSTE.Clear;
        if not(DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_COMISSAO.AsString = DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_COMISSAO.AsString) then
          DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_COMISSAO.Clear;
        if not(DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_TIPO_FRETE.AsString = DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_TIPO_FRETE.AsString) then
          DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_TIPO_FRETE.Clear;
        if not(DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_TRANSPORTADOR.AsInteger = DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_TRANSPORTADOR.AsInteger) then
          DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_TRANSPORTADOR.Clear;
        if not(DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_NAT_OP.AsInteger = DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_NATUREZA_OPERACAO.AsInteger) then
          DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_NAT_OP.Clear;
        if not(DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_TABELA_PRECO.AsString = DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_TABELA_PRECO.AsString) then
          DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_TABELA_PRECO.Clear;
        if not(DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_ACRSC_DESC_NF.AsString = DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_ACRESC_DESC_NF.AsString)
          and not((DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_ACRESC_DESC_NF.AsString = EmptyStr) and (DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_ACRSC_DESC_NF.AsString = 'N')) then
          DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_ACRSC_DESC_NF.Clear;
        if not(DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_TIPO_DESC.AsString = DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_TIPO_DESCONTO.AsString) then
          DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_TIPO_DESC.Clear;
        if not(DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_DESCONTO.AsString = DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_DESCONTO.AsString) then
          DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_DESCONTO.Clear;
        if not(DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_DESTACAR_TRANSP.AsString = DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_DESTACAR_TRANSP.AsString) then
          DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_DESTACAR_TRANSP.Clear;
        if not(DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_DESP_ACESSORIA.AsString = DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_DESP_ACESSORIA.AsString) then
          DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_DESP_ACESSORIA.Clear;
        if not(DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_TIPO_ACRESC.AsString = DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_TIPO_ACRESCIMO.AsString) then
          DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_TIPO_ACRESC.Clear;
        if not(DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_ACRESCIMO.AsString = DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_ACRESCIMO.AsString) then
          DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_ACRESCIMO.Clear;
        if not(DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_NR_PARCELAS.AsString = DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_NR_PARCELAS.AsString) then
          DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_NR_PARCELAS.Clear;
        if not(DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_TRIBUTA_ICMS.AsString = DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_TRIBUTA_ICMS.AsString) then
          DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_TRIBUTA_ICMS.Clear;
        if not(DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_TRIBUTA_IPI.AsString = DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_TRIBUTA_IPI.AsString) then
          DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_TRIBUTA_IPI.Clear;
        if not(DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_END_ENTREGA.AsInteger = DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_ENDERECO_ENTREGA.AsInteger) then
          DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_END_ENTREGA.Clear;
        if not(DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_COMISSAO_SUP.AsString = DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_COMISSAO_SUPERVISOR.AsString) then
          DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_COMISSAO_SUP.Clear;

        if (DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_OBSERVACAO.AsString <> EmptyStr) and
          (DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_OBSERVACAO.AsString <> DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_OBSERVACAO.AsString) then
          DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_OBSERVACAO.AsString := DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_OBSERVACAO.AsString + sLineBreak + DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_OBSERVACAO.AsString;

        if (DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_OBS_NOTA.AsString <> EmptyStr) and
          (DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_OBS_NOTA.AsString <> DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_OBS_NOTA.AsString) then
          DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_OBS_NOTA.AsString := DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_OBS_NOTA.AsString + sLineBreak + DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_OBS_NOTA.AsString;
      end;
      UClassPedidoVenda.PreencherDadosParcelas;
      DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTAR.Next;
    end;
  finally
    DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTAR.Filtered := False;
    DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTAR.Filter := vFiltro;
    if (DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTAR.Filter <> EmptyStr) then
      DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTAR.Filtered := True;

    if (vRegistro > 0) then
      DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTAR.Locate('PEV_ID', vRegistro);
    DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTAR.EnableControls;
  end;
end;

procedure AtualizarPedidosUnidos(pNovoPedido: integer);
begin
  DMPedidoVenda.fdtrnsPedidoVenda.StartTransaction;
  try
    DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTAR.First;
    while not(DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTAR.Eof) do
    begin
      // Excluir item da carga se pedido estiver em carga
      if (DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_STATUS.AsString = 'G') then
        UClassCarga.ExcluirPedidoCarga(DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_CARGA.AsInteger,
                                       DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_ID.AsInteger,
                                       DMPedidoVenda.fdtrnsPedidoVenda);

      DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTAR.Edit;
      DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_STATUS.AsString := 'U';
      DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_PEDIDO_UNIFICADO.AsInteger := pNovoPedido;
      DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_CARGA.Clear;
      DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_CARGA_ORDEM.Clear;
      DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTAR.Post;

      DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTAR.Next;
    end;
    DMPedidoVenda.fdtrnsPedidoVenda.Commit;
  except
    on E: Exception do
    begin
      DMPedidoVenda.fdtrnsPedidoVenda.Rollback;
      raise Exception.Create(E.Message);
    end;
  end;
end;

procedure IncluirItensJuntarPedidos();
var
  i: Integer;
  vPrimeiroPedido: Boolean;
  vAberturaNovoItem: TParametro;
begin
  DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTAR.First;
  while not(DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTAR.Eof) do
  begin
    UClassPedidoVenda.AbrirQueryJuntarItens(DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_ID.AsInteger);
    DMPedidoVenda.fdqryJUNTAR_PEDIDO_VENDA_ITEM.First;
    while not(DMPedidoVenda.fdqryJUNTAR_PEDIDO_VENDA_ITEM.Eof) do
    begin
      vAberturaNovoItem.pInteger01 := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger;
      vAberturaNovoItem.pInteger02 := 0;
      UClassPedidoVenda.IniciarCadastroItem('I', vAberturaNovoItem);
      try
        // alimenta campos Item
        for i := 0 to DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.Fields.Count - 1 do
        begin
          if not(DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.Fields[i].FieldName = 'PEVI_PEDIDO_VENDA')
             and not(DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.Fields[i].FieldName = 'PEVI_SEQUENCIA')
             and not(DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.Fields[i].ReadOnly) then
            DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.Fields[i].Value := DMPedidoVenda.fdqryJUNTAR_PEDIDO_VENDA_ITEM.FieldByName(DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.Fields[i].FieldName).Value;
        end;

        // inclui Grades
        UClassPedidoVenda.AbrirQueryJuntarGradesItem(DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_ID.AsInteger,
                                                   DMPedidoVenda.fdqryJUNTAR_PEDIDO_VENDA_ITEMPEVI_SEQUENCIA.AsInteger);
        DMPedidoVenda.fdqryJUNTAR_PEDIDO_VENDA_ITEM_GRADE.First;
        while not(DMPedidoVenda.fdqryJUNTAR_PEDIDO_VENDA_ITEM_GRADE.Eof) do
        begin
          DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADE.Insert;
          DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADEPEVG_PEDIDO_VENDA.AsInteger      := DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PEDIDO_VENDA.AsInteger;
          DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADEPEVG_PEDIDO_VENDA_ITEM.AsInteger := DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_SEQUENCIA.AsInteger;
          DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADEPEVG_SEQUENCIA.AsInteger         := UClassPedidoVenda.SequencialPedidoItensGrade(DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PEDIDO_VENDA.AsInteger, DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_SEQUENCIA.AsInteger);
          for i := 0 to DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADE.Fields.Count - 1 do
          begin
            if not(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADE.Fields[i].FieldName = 'PEVG_PEDIDO_VENDA')
               and not(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADE.Fields[i].FieldName = 'PEVG_PEDIDO_VENDA_ITEM')
               and not(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADE.Fields[i].FieldName = 'PEVG_SEGUENCIA')
               and not(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADE.Fields[i].ReadOnly) then
              DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADE.Fields[i].Value := DMPedidoVenda.fdqryJUNTAR_PEDIDO_VENDA_ITEM_GRADE.FieldByName(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADE.Fields[i].FieldName).Value;
          end;
          DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADE.Post;

          DMPedidoVenda.fdqryJUNTAR_PEDIDO_VENDA_ITEM_GRADE.Next;
        end;

        // Inclui Item NF
        UClassPedidoVenda.AbrirQueryJuntarItemNF(DMPedidoVenda.fdqryJUNTAR_PEDIDO_VENDA_ITEMPEVI_PEDIDO_VENDA.AsInteger,
                                                   DMPedidoVenda.fdqryJUNTAR_PEDIDO_VENDA_ITEMPEVI_SEQUENCIA.AsInteger);
        try
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_PEDIDO_VENDA.AsInteger := DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PEDIDO_VENDA.AsInteger;
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_SEQUENCIA.AsInteger    := DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_SEQUENCIA.AsInteger;

          for i := 0 to DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NF.Fields.Count - 1 do
          begin
            if not(DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NF.Fields[i].FieldName = 'PVNF_PEDIDO_VENDA')
               and not(DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NF.Fields[i].FieldName = 'PVNF_SEQUENCIA')
               and not(DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NF.Fields[i].ReadOnly) then
              DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NF.Fields[i].Value := DMPedidoVenda.fdqryJUNTAR_PEDIDO_VENDA_ITEM_NF.FieldByName(DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NF.Fields[i].FieldName).Value;
          end;
        finally
          DMPedidoVenda.fdqryJUNTAR_PEDIDO_VENDA_ITEM_NF.Close;
        end;

      finally
        UClassPedidoVenda.FinalizarCadastroItem('CON', 'I');
      end;
      DMPedidoVenda.fdqryJUNTAR_PEDIDO_VENDA_ITEM.Next;
    end;
    DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTAR.Next;
  end;
end;

procedure IncluirParcelasJuntarPedido();
begin
  DMPedidoVenda.fdmtbPEDIDO_JUNTAR_PARCELAS.First;
  while not(DMPedidoVenda.fdmtbPEDIDO_JUNTAR_PARCELAS.Eof) do
  begin
    UClassPedidoVenda.IncluirParcela(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger,
                                     DMPedidoVenda.fdmtbPEDIDO_JUNTAR_PARCELASPEVP_DIAS.AsInteger,
                                     DMPedidoVenda.fdmtbPEDIDO_JUNTAR_PARCELASPEVP_ESPECIE_MOEDA.AsString);

    DMPedidoVenda.fdmtbPEDIDO_JUNTAR_PARCELAS.Next;
  end;
end;

procedure IncluirPedidoCarga(pCarga, pPedido, pOrdem: Integer);
var
  vAbertura: TParametro;
begin
  vAbertura.pInteger01 := pCarga;
  UClassCarga.IniciarCadastroItem('I', vAbertura);
  DMCarga.fdqryTB_CARGA_ITEMCARGI_PEDIDO.AsInteger := pPedido;
  DMCarga.fdqryTB_CARGA_ITEMCARGI_ORDEM_ENTREGA.AsInteger := pOrdem;
  UClassCarga.FinalizarCadastroItem('CON', 'I');
end;

function IncluirCapaJuntarPedido(pAcao: string): Integer;
var
  vAberturaPedido: TParametro;
  vRetorno, vOrdemCarga: Integer;
begin
  vRetorno := 0;
  UClassPedidoVenda.IniciarCadastro('I', vAberturaPedido);
  try
    if (pAcao = 'CARGA') and (DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_CARGA.AsInteger > 0) then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CARGA.AsInteger := DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_CARGA.AsInteger;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString := 'G';
    end;
    if (DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_CARGA_ORDEM.AsInteger > 0) then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CARGA_ORDEM.AsInteger := DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_CARGA_ORDEM.AsInteger;
    if (DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_NAT_OP.AsInteger > 0) then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NATUREZA_OPERACAO.AsInteger := DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_NAT_OP.AsInteger;
    if (DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_CLIENTE.AsInteger > 0) then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CLIENTE.AsInteger := DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_CLIENTE.AsInteger;
    if (DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_VENDEDOR.AsInteger > 0) then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VENDEDOR.AsInteger := DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_VENDEDOR.AsInteger;
    if (DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_FORMA_PGTO.AsInteger > 0) then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_FORMA_PAGAMENTO.AsInteger := DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_FORMA_PGTO.AsInteger;
    if (DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_CLASSIFICACAO.AsInteger > 0) then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CLASSIFICACAO.AsInteger := DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_CLASSIFICACAO.AsInteger;
    if (DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_SUPERVISOR.AsInteger > 0) then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_SUPERVISOR.AsInteger := DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_SUPERVISOR.AsInteger;
    if (DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_PLANO_CONTAS.AsInteger > 0) then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_PLANO_CONTAS.AsInteger := DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_PLANO_CONTAS.AsInteger;
    if (DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_TRANSPORTADOR.AsInteger > 0) then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TRANSPORTADOR.AsInteger := DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_TRANSPORTADOR.AsInteger;
    if (DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_TABELA_PRECO.AsInteger > 0) then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TABELA_PRECO.AsInteger := DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_TABELA_PRECO.AsInteger;
    if (DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_END_ENTREGA.AsInteger > 0) then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ENDERECO_ENTREGA.AsInteger := DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_END_ENTREGA.AsInteger;

    if not(DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_AJUSTE.AsString = EmptyStr) then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_AJUSTE.AsCurrency := DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_AJUSTE.AsCurrency;
    if not(DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_COMISSAO.AsString = EmptyStr) then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_COMISSAO.AsCurrency := DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_COMISSAO.AsCurrency;
    if not(DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_TIPO_FRETE.AsString = EmptyStr) then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TIPO_FRETE.AsString := DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_TIPO_FRETE.AsString;
    if not(DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_ACRSC_DESC_NF.AsString = EmptyStr) then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ACRESC_DESC_NF.AsString := DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_ACRSC_DESC_NF.AsString;
    if not(DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_TIPO_DESC.AsString = EmptyStr) then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TIPO_DESCONTO.AsString := DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_TIPO_DESC.AsString;
    if not(DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_DESCONTO.AsString = EmptyStr) then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DESCONTO.AsCurrency := DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_DESCONTO.AsCurrency;
    if not(DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_DESTACAR_TRANSP.AsString = EmptyStr) then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DESTACAR_TRANSP.AsString := DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_DESTACAR_TRANSP.AsString;
    if (DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_DESP_ACESSORIA.AsCurrency > 0) then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DESP_ACESSORIA.AsCurrency := DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_DESP_ACESSORIA.AsCurrency;
    if not(DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_TIPO_ACRESC.AsString = EmptyStr) then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TIPO_ACRESCIMO.AsString := DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_TIPO_ACRESC.AsString;
    if not(DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_ACRESCIMO.AsString = EmptyStr) then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ACRESCIMO.AsCurrency := DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_ACRESCIMO.AsCurrency;
    if not(DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_NR_PARCELAS.AsString = EmptyStr) then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NR_PARCELAS.AsInteger := DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_NR_PARCELAS.AsInteger;
    if not(DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_TRIBUTA_ICMS.AsString = EmptyStr) then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TRIBUTA_ICMS.AsString := DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_TRIBUTA_ICMS.AsString;
    if not(DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_TRIBUTA_IPI.AsString = EmptyStr) then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TRIBUTA_IPI.AsString := DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_TRIBUTA_IPI.AsString;
    if (DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_COMISSAO_SUP.AsCurrency > 0) then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_COMISSAO_SUPERVISOR.AsCurrency := DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_COMISSAO_SUP.AsCurrency;
    if (Trim(DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_OBSERVACAO.AsString) <> EmptyStr) then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_OBSERVACAO.AsString := Trim(DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_OBSERVACAO.AsString);
    if (Trim(DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_OBS_NOTA.AsString) <> EmptyStr) then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_OBS_NOTA.AsString := Trim(DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_OBS_NOTA.AsString);

    UClassPedidoVenda.IncluirItensJuntarPedidos;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_PEDIDOS_CLIENTE.AsString  := UClassPedidoVenda.RetornarPedidosCliente(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger);
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_PEDIDOS_VENDEDOR.AsString := UClassPedidoVenda.RetornarPedidosVendedor(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger);

    // Parcelar
    UClassPedidoVenda.IncluirParcelasJuntarPedido();

    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Refresh;
    vRetorno := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger;
    vOrdemCarga := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CARGA_ORDEM.AsInteger;
    UClassPedidoVenda.FinalizarCadastro('CON', 'I');
    // Atualizar dados pedidos que foram unificados
    UclassPedidoVenda.AtualizarPedidosUnidos(vRetorno);
    // Incluir novo pedido à carga
    if (DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_CARGA.AsInteger > 0) then
      UClassPedidoVenda.IncluirPedidoCarga(DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_CARGA.AsInteger, vRetorno, vOrdemCarga);
    Result := vRetorno;
  except
    on E: Exception do
    begin
      UClassPedidoVenda.FinalizarCadastro('CAN', 'I');
      raise Exception.Create(E.Message);
    end;
  end;
end;

procedure GerarParcelasJuntarPedidos(pNrParcelas, pIntervaloDias: integer);
var
  I, vPrazoDias: Integer;
  vDescParcelas: String;
begin
  if not(DMPedidoVenda.fdmtbPEDIDO_JUNTAR_PARCELAS.Active) then
    DMPedidoVenda.fdmtbPEDIDO_JUNTAR_PARCELAS.Open;
  // Excluir Parcelas
  DMPedidoVenda.fdmtbPEDIDO_JUNTAR_PARCELAS.EmptyDataSet;
  vPrazoDias := 0;
  DMPedidoVenda.fdmtbPEDIDO_JUNTAR_PARCELAS.Refresh;
  // Incluir Parcelas
  for I := 0 to Pred(pNrParcelas) do
  begin
    vPrazoDias := vPrazoDias + pIntervaloDias;
    DMPedidoVenda.fdmtbPEDIDO_JUNTAR_PARCELAS.Insert;
    DMPedidoVenda.fdmtbPEDIDO_JUNTAR_PARCELASPEVP_SEQUENCIA.AsInteger := i + 1;
    DMPedidoVenda.fdmtbPEDIDO_JUNTAR_PARCELASPEVP_DIAS.AsInteger := vPrazoDias;
    vDescParcelas := vDescParcelas + TGlobal.GetInstance.iif(vDescParcelas = EmptyStr, '', '/') + DMPedidoVenda.fdmtbPEDIDO_JUNTAR_PARCELASPEVP_DIAS.AsString;
    DMPedidoVenda.fdmtbPEDIDO_JUNTAR_PARCELAS.Post;
  end;

  DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_PRAZO_PARCELAS.AsString := vDescParcelas;
end;

function JuntarPedidos(pAcao: string = ''): Integer;
var
  vRegistro, vRetorno: Integer;
  vFiltro: string;
begin
  vRetorno := 0;
  if (DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTAR.State in [dsEdit]) then
    DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTAR.Post;

  vRegistro := DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_ID.AsInteger;
  DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTAR.DisableControls;
  vFiltro := DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTAR.Filter;
  DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTAR.Filtered := False;
  DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTAR.Filter := 'pev_selecionado = ''S''';
  DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTAR.Filtered := True;
  if not(DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTAR.RecordCount > 0) then
    raise Exception.Create('Nenhum pedido selecionado - VERIFIQUE!');
  try
    vRetorno := UClassPedidoVenda.IncluirCapaJuntarPedido(pAcao);
  finally
    DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTAR.Filtered := False;
    DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTAR.Filter := vFiltro;
    if (DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTAR.Filter <> EmptyStr) then
      DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTAR.Filtered := True;

    if (vRegistro > 0) then
      DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTAR.Locate('PEV_ID', vRegistro);

    DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTAR.Refresh;
    DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTAR.EnableControls;

    Result := vRetorno;
  end;
end;

procedure MontarImpressao(pPedido: Integer);
begin
  try
    //Preencher os dados da tabela
    PreencherDadosTabela(pPedido, pPedido, 0);
    DMPedidoVenda.fdmPedidoCapa.IndexFieldNames := 'PC_NUMERO';
    // Ordenar conforme configuração
    if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_ORDEM_ITENS_IMP.AsString = 'GRUPO') then
      DMPedidoVenda.fdmPedidoItens.IndexFieldNames := 'PI_FILTRO; PI_GRUPO; PI_DESCRICAO'
    else
    if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_ORDEM_ITENS_IMP.AsString = 'SEQUENCIA') then
      DMPedidoVenda.fdmPedidoItens.IndexFieldNames := 'PI_FILTRO; PI_SEQUENCIA'
    else
      DMPedidoVenda.fdmPedidoItens.IndexFieldNames := 'PI_FILTRO; PI_DESCRICAO';

    DMPedidoVenda.fdmPedidoCapa.Refresh;
    DMPedidoVenda.fdmPedidoItens.Refresh;
    DMPedidoVenda.fdmPedidoFinanceiro.Refresh;

    if FileExists(DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_ARQUIVO_IMPRESSAO.AsString) then
    begin
      if (DMPedidoVenda.fdmPedidoCapa.RecordCount > 0) then
      begin
        // Abro o arquivo para impressão
        DMPedidoVenda.frxPedido.Clear;
        DMPedidoVenda.frxPedido.LoadFromFile(DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_ARQUIVO_IMPRESSAO.AsString);
        DMPedidoVenda.frxPedido.variables['vNomeEmpresa'] := QuotedStr(TGlobal.GetInstance.EmpFantasia);
        DMPedidoVenda.frxPedido.variables['vEndereco'] := QuotedStr(TGlobal.GetInstance.EmpEndereco + ', ' + TGlobal.GetInstance.EmpNumero);
        DMPedidoVenda.frxPedido.variables['vCidade'] := QuotedStr(TGlobal.GetInstance.CidNome + ' - ' + TGlobal.GetInstance.EstSigla);
        DMPedidoVenda.frxPedido.variables['vCep'] := QuotedStr(TGlobal.GetInstance.EmpCep);
        DMPedidoVenda.frxPedido.variables['vBairro'] := QuotedStr(TGlobal.GetInstance.EmpBairro);
        DMPedidoVenda.frxPedido.variables['vTelefone'] := QuotedStr(TGlobal.GetInstance.EmpTelefone);
      end;
    end;
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;
end;

function ExportarRelPDF(pPedido: Integer; pImprimir: string = 'N'): string;
var
  vCaminhoPasta, vNomeDiretorio: string;
begin
  vCaminhoPasta := EmptyStr;
  vNomeDiretorio := EmptyStr;

  try
    //Preencher os dados da tabela
    UClassPedidoVenda.PreencherDadosTabela(pPedido, pPedido, 0);

    //Ordenar
    DMPedidoVenda.fdmPedidoCapa.IndexFieldNames := 'PC_NUMERO';

    // Ordenar conforme configuração
    if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_ORDEM_ITENS_IMP.AsString = 'GRUPO') then
      DMPedidoVenda.fdmPedidoItens.IndexFieldNames := 'PI_FILTRO; PI_GRUPO; PI_DESCRICAO'
    else
    if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_ORDEM_ITENS_IMP.AsString = 'SEQUENCIA') then
      DMPedidoVenda.fdmPedidoItens.IndexFieldNames := 'PI_FILTRO; PI_SEQUENCIA'
    else
      DMPedidoVenda.fdmPedidoItens.IndexFieldNames := 'PI_FILTRO; PI_DESCRICAO';

    DMPedidoVenda.fdmPedidoCapa.Refresh;
    DMPedidoVenda.fdmPedidoItens.Refresh;
    DMPedidoVenda.fdmPedidoFinanceiro.Refresh;

    // Verificar Existencia pasta
    if (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_STATUS.AsString = 'O') then
      vCaminhoPasta := DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_CAMINHO_PDF.AsString + '\' + TGlobal.GetInstance.EmpFantasia + '\Orcamento Enviadas'
    else
      vCaminhoPasta := DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_CAMINHO_PDF.AsString + '\' + TGlobal.GetInstance.EmpFantasia + '\Pedidos Enviados';

    // Se não existir diretório, cria
    if not(DirectoryExists(vCaminhoPasta)) then
    begin
      vNomeDiretorio := DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_CAMINHO_PDF.AsString;
      if not(DirectoryExists(vNomeDiretorio)) then
        CreateDir(vNomeDiretorio);

      vNomeDiretorio := DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_CAMINHO_PDF.AsString + '\' + TGlobal.GetInstance.EmpFantasia;
      if not(DirectoryExists(vNomeDiretorio)) then
        CreateDir(vNomeDiretorio);

      if (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_STATUS.AsString = 'O') then
        vNomeDiretorio := DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_CAMINHO_PDF.AsString + '\' + TGlobal.GetInstance.EmpFantasia + '\Orcamento Enviadas'
      else
        vNomeDiretorio := DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_CAMINHO_PDF.AsString + '\' + TGlobal.GetInstance.EmpFantasia + '\Pedidos Enviados';

      if not(DirectoryExists(vNomeDiretorio)) then
        CreateDir(vNomeDiretorio);
    end;

    //Monto relatorio
    if FileExists(DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_ARQUIVO_IMPRESSAO.AsString) then
    begin
      if (DMPedidoVenda.fdmPedidoCapa.RecordCount > 0) then
      begin
        // Gerar e Salvar PDF
        if (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_STATUS.AsString = 'O') then
          DMPedidoVenda.frxPDFExport.FileName := 'Orçamento ' + IntToStr(pPedido) + '.pdf'
        else
          DMPedidoVenda.frxPDFExport.FileName := 'Pedido ' + IntToStr(pPedido) + '.pdf';

        DMPedidoVenda.frxPDFExport.DefaultPath := vCaminhoPasta;
        DMPedidoVenda.frxPDFExport.ShowDialog := False;
        DMPedidoVenda.frxPDFExport.ShowProgress := False;
        DMPedidoVenda.frxPDFExport.OverwritePrompt := False;

        // Abro o arquivo para impressão
        if (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_STATUS.AsString = 'O') then
        begin
          if FileExists(DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_ARQUIVO_COTACAO.AsString) then
          begin
            DMPedidoVenda.frxOrcamento.Clear;
            DMPedidoVenda.frxOrcamento.LoadFromFile(DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_ARQUIVO_COTACAO.AsString);
            DMPedidoVenda.frxOrcamento.variables['vNomeEmpresa'] := QuotedStr(TGlobal.GetInstance.EmpFantasia);
            DMPedidoVenda.frxOrcamento.variables['vValorDolar'] := QuotedStr('R$' + UClassPedidoVenda.BuscaValorDolarPedido(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_ID.AsInteger));

            DMPedidoVenda.frxOrcamento.PrepareReport();
            if (pImprimir = 'N') then
            begin
              DMPedidoVenda.frxOrcamento.Export(DMPedidoVenda.frxPDFExport);
              Result := vCaminhoPasta + '\Orçamento ' + IntToStr(pPedido) + '.pdf'
            end
            else
            begin
              DMPedidoVenda.frxOrcamento.ShowReport();
            end;
          end
          else
            MessageDlg('Caminho do arquivo de cotação não configurado.', mtError, [mbOK], 0);
        end
        else
        begin
          if FileExists(DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_ARQUIVO_COTACAO.AsString) then
          begin
            DMPedidoVenda.frxPedido.Clear;
            DMPedidoVenda.frxPedido.LoadFromFile(DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_ARQUIVO_IMPRESSAO.AsString);
            DMPedidoVenda.frxPedido.variables['vNomeEmpresa'] := QuotedStr(TGlobal.GetInstance.EmpFantasia);
            DMPedidoVenda.frxPedido.variables['vEndereco'] := QuotedStr(TGlobal.GetInstance.EmpEndereco + ', ' + TGlobal.GetInstance.EmpNumero);
            DMPedidoVenda.frxPedido.variables['vCidade'] := QuotedStr(TGlobal.GetInstance.CidNome + ' - ' + TGlobal.GetInstance.EstSigla);
            DMPedidoVenda.frxPedido.variables['vCep'] := QuotedStr(TGlobal.GetInstance.EmpCep);
            DMPedidoVenda.frxPedido.variables['vBairro'] := QuotedStr(TGlobal.GetInstance.EmpBairro);
            DMPedidoVenda.frxPedido.variables['vTelefone'] := QuotedStr(TGlobal.GetInstance.EmpTelefone);

            DMPedidoVenda.frxPedido.PrepareReport();
            DMPedidoVenda.frxPedido.Export(DMPedidoVenda.frxPDFExport);
            Result := vCaminhoPasta + '\Pedido ' + IntToStr(pPedido) + '.pdf'
          end
          else
            MessageDlg('Caminho do arquivo do pedido não configurado.', mtError, [mbOK], 0);
        end;
      end;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtInformation, [mbOK], 0);
    end;
  end;
end;

procedure EnviarPedidoEmail(pAssunto, pMensagem: string; pListaDestinatarios, pListaAnexos: TStringList);
var
  i: integer;
begin
  try
    // Enviar Email
    DMPedidoVenda.ACBrMail.Clear;
    if (TGlobal.GetInstance.EmpnEmailUsuario <> EmptyStr) then
    begin
      DMPedidoVenda.ACBrMail.Host     := TGlobal.GetInstance.EmpnEmailHost;                         //'smtp.gmail.com';
      DMPedidoVenda.ACBrMail.Port     := TGlobal.GetInstance.EmpnEmailPorta;                        //'465';
      DMPedidoVenda.ACBrMail.Username := TGlobal.GetInstance.EmpnEmailUsuario;                      //'controlenfeparmasoft@gmail.com';
      DMPedidoVenda.ACBrMail.Password := TGlobal.GetInstance.EmpnEmailSenha;                        //'PARMA123';
      DMPedidoVenda.ACBrMail.From     := TGlobal.GetInstance.EmpnEmailUsuario;                      //'controlenfeparmasoft@gmail.com';
      DMPedidoVenda.ACBrMail.SetSSL   := (TGlobal.GetInstance.EmpnEmailSSL = 'S');                  //True; // SSL - ConexÃ£o Segura
      DMPedidoVenda.ACBrMail.SetTLS   := (TGlobal.GetInstance.EmpnEmailTSL = 'N');                  //True; // Auto TLS
      DMPedidoVenda.ACBrMail.ReadingConfirmation := (TGlobal.GetInstance.EmpnEmailConfirma = 'S');  //False; //Pede confirmaÃ§Ã£o de leitura do email
      DMPedidoVenda.ACBrMail.UseThread := (TGlobal.GetInstance.EmpnEmailThread = 'S');              //False;           //Aguarda Envio do Email(nÃ£o usa thread)
      DMPedidoVenda.ACBrMail.FromName := TGlobal.GetInstance.EmpnEmailUsuario;
     end
    else
    begin
      DMPedidoVenda.ACBrMail.Host := 'smtp.gmail.com';
      DMPedidoVenda.ACBrMail.Port := '465';
      DMPedidoVenda.ACBrMail.Username := 'controlenfeparmasoft@gmail.com';
      DMPedidoVenda.ACBrMail.Password := 'PARMA123';
      DMPedidoVenda.ACBrMail.From := 'controlenfeparmasoft@gmail.com';
      DMPedidoVenda.ACBrMail.SetSSL := True; // SSL - ConexÃ£o Segura
      DMPedidoVenda.ACBrMail.SetTLS := False; // Auto TLS
      DMPedidoVenda.ACBrMail.ReadingConfirmation := False; //Pede confirmaÃ§Ã£o de leitura do email
      DMPedidoVenda.ACBrMail.UseThread := False;           //Aguarda Envio do Email(nÃ£o usa thread)

    end;
    DMPedidoVenda.ACBrMail.FromName := TGlobal.GetInstance.EmpFantasia;
    DMPedidoVenda.ACBrMail.Subject := pAssunto;
    DMPedidoVenda.ACBrMail.AltBody.Text := pMensagem;
    DMPedidoVenda.ACBrMail.Body.Text := pMensagem;

    for i := 0 to pListaDestinatarios.Count -1 do
    begin
      DMPedidoVenda.ACBrMail.AddAddress(pListaDestinatarios[i]);
    end;

    // Anexos
    if Assigned(pListaAnexos) then
    begin
      for i := 0 to pListaAnexos.Count - 1 do
      begin
        DMPedidoVenda.ACBrMail.AddAttachment(pListaAnexos[i]);
      end;
    end;

    DMPedidoVenda.ACBrMail.Send(false);
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Enviar Email: ' + E.Message);
    end;
  end;
end;

function BuscaValorDolarPedido(pPedido: Integer): string;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                                          ');
    Query.SQL.Add('     max(tb_pedido_venda_item.pevi_dollar_atual) as pevi_valor_dollar_atual      ');
    Query.SQL.Add('  from tb_pedido_venda_item                                                      ');
    Query.SQL.Add('  where                                                                          ');
    Query.SQL.Add('       (tb_pedido_venda_item.pevi_empresa = :pevi_empresa)                       ');
    Query.SQL.Add('    and                                                                          ');
    Query.SQL.Add('       (tb_pedido_venda_item.pevi_pedido_venda = :pevi_pedido_venda)             ');
    Query.ParamByName('pevi_empresa').AsInteger   := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pevi_pedido_venda').AsInteger := pPedido;
    Query.Open;
    Result := FormatCurr('##,##0.0000', Query.FieldByName('pevi_valor_dollar_atual').AsCurrency);
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AbrirQueryEspelhoPedioVenda(pPedInicial, pPedFinal: Integer);
begin
  DMPedidoVenda.fdqryPedidoVendaEspelho.Close;
  DMPedidoVenda.fdqryPedidoVendaEspelho.ParamByName('pevi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryPedidoVendaEspelho.ParamByName('pInicial').AsInteger := pPedInicial;
  DMPedidoVenda.fdqryPedidoVendaEspelho.ParamByName('pFinal').AsInteger := pPedFinal;
  DMPedidoVenda.fdqryPedidoVendaEspelho.Open();
end;

end.
