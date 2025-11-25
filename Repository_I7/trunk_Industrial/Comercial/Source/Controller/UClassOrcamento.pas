unit UClassOrcamento;

interface

uses UClassGlobal, UDMBase, db, FireDAC.Comp.Client, System.SysUtils, UClassProduto, Vcl.Forms, System.IniFiles, ACBrECF, ACBrDeviceSerial, ACBrBal,
     Controls, RDPrint, System.StrUtils, ACBrPosPrinter, Vcl.Dialogs, frxClass, frxPrinter, System.Classes, System.DateUtils,
     ACBrDFeUtil;

Type
  TRecComissao = record
  vPercComissao, vValorComissao : Currency;
End;

  TComanda = Class
  Protected
    FComId: Integer;
    FComNumero: Integer;
    FComStatus: string;
  Published
    property ComId : Integer read FComId write FComId;
    property ComNumero : Integer read FComNumero write FComNumero;
    property ComStatus : String read FComStatus write FComStatus;
  End;

  TOrcUltimoItem = Class
  Protected
    FOrcItemProd: Integer;
    FOrcItemGrade: Integer;
    FOrcItemGradeIdent: Integer;
    FOrcItemGradeIdentDep: String;
  Published
    property OrcItemProd : Integer read FOrcItemProd write FOrcItemProd;
    property OrcItemGrade : Integer read FOrcItemGrade write FOrcItemGrade;
    property OrcItemGradeIdent : Integer read FOrcItemGradeIdent write FOrcItemGradeIdent;
    property OrcItemGradeIdentDep : String read FOrcItemGradeIdentDep write FOrcItemGradeIdentDep;
  End;

  TOrcDiaIniciado = Class
  Protected
    FOrcDiaId: Integer;
  Published
    property OrcDiaId : Integer read FOrcDiaId write FOrcDiaId;
  End;

procedure AbrirQueryListaCidade();
procedure FecharQueryListaCidade();
procedure AbrirQueryLista(pECF: Integer);
procedure FecharQueryLista();
procedure AbrirQuery(pAbertura: TParametro);
procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
procedure IniciarCadastroTouch(Acao: string; pAbertura: TParametro; pDelivery: Boolean = False);
procedure FinalizarCadastro(Botao, Acao: string; pSair: Boolean = False; pAbrirGaveta: boolean = True);
procedure OnCalcFields();
procedure CalcularOrcamento();
procedure CarregarConfiguracaoECF(pDelivery: Boolean = False);
procedure CarregarConfiguracaoBalanca();
procedure AbrirQueryECF(pECF: Integer);
procedure FecharQueryECF();
procedure AtualizarQuery(pOrcamento : Integer);
procedure MudarStatusOrcamento(pStatus: String);
procedure AcrescimoDescontoOrcamento(pAcresDesc, pIndicador: string; pValor: Currency);
procedure IncluirSuprimentoSagria(pECF: Integer; pTipo, pEspecieMoeda, pObservacao: string; pValor: Currency; pCaixa, pContaCaixa: integer);
Function VerificaSeProdutoFracionado(pECF: Integer; pUnidade: string): Integer;
procedure FiltrarQueryOrcamento(pStatus, pCodigo, pCliente, pProduto, pStatusNFCe, pRecebimento, pTipoData: string; pDataInicial, pDataFinal: TDate; pTipoVenda: string = 'N');

//Pesquisa Produto
procedure AbrirQueryPesquisaProduto();
procedure FecharQueryPesquisaProduto();
procedure PesquisarProduto(pValor: String; pTipoConsulta: integer = 0);

// Pesquisa Conv Unidade
procedure AbrirQueryPesquisaConvUN();
procedure FecharQueryPesquisaConvUN();

//Pesquisa Cliente
procedure AbrirQueryPesquisaCliente(vPodeConsultar: Boolean = False);
procedure FecharQueryPesquisaCliente();
procedure PesquisarCliente(pValor: String; pTipoConsulta: Integer = 0);

// ITEM
procedure AbrirQueryListaItem(pAbertura: TParametro);
procedure FecharQueryListaItem();
function SequencialOrcamentoItem(pOrcamento: Integer): Integer;
procedure IncluirOrcamentoItem(pObjProduto: TProduto; pQtde: Currency; pProdutoDigitado: string; pLocalVenda: string = ''; pTemGrade: string = '');
procedure CalculaComissao(pOrcamento : Integer);
procedure ExcluirOrcamentoItem(pOrcamento, pSequencia: integer);
procedure CancelarItem();
procedure AcrescimoDescontoOrcamentoItem(pAcresDesc, pIndicador: string; pValor: Currency);
procedure AlteraValorProdutoOrcamentoItem(pValor : Currency);
procedure MovimentarEstoqueItem(pAcao : string; pOrcamento, pSegItem, pProduto, pGrade: Integer; pQtde: Currency; pCustoDia: Currency = 0);
procedure MovimentarEstoqueItemNF(pAcao : string; pOrcamento, pSegItem, pProduto, pGrade: Integer; pQtde: Currency; pCustoDia: Currency = 0);
procedure CancelarMovimentacaoEstoque(pAcao : string);
procedure FiltrarQueryItens(pValor: string);
procedure LimparQueryItens();
procedure CalcularDescontoTotalOrcamento(pTipo: string; pValor: Currency);
procedure CalcularAcrescimoTotalOrcamento(pTipo: string; pValor: Currency);
procedure RateiaDescontoItem(pOrcamento: Integer; pValor : Currency);
procedure RateiaAcrescimoItem(pOrcamento: Integer; pValor : Currency);
function RetornarValorAplicarDesc(pOrcamento: Integer): Currency;

// Finalizar
procedure AbrirListaFormaPagto();
procedure AbrirFormasPagto();
function ProximaParcela(pOrcamento: Integer): Integer;
procedure IncluirOrcamentoParcela(pEspecie, pFormaNFCe, pFormaPgto, pPlano: string; pValor: Currency; pIDFormaPgto: integer);
procedure GerarFinanceiro(pPercComissao, pPercComissaoSup: Currency);
procedure AbrirQueryListaParcelas(pOrcamento: integer);
procedure FecharQueryListaParcelas();
procedure ExcluirOrcamentoParcelas(pOrcamento: Integer);
procedure CancelarFinalizacao();
procedure AbrirQueryListaRecebimentos(pOrcamento: integer);
procedure FecharQueryListaRecebimentos();
procedure AbrirQueryListaCheques(pOrcamento: integer);
procedure FecharQueryListaCheques();
procedure GerarFinanceiroPrazo(pNrParcelas, pIntDias, pEntrada: Integer; pValor, pPercComissao, pPercComissaoSup: Currency);
procedure GerarFinanceiroCartaoCredito(pNrParcelas, pIntDias: Integer; pValor, pPercComissao, pPercComissaoSup: Currency);
procedure CancelarFinanceiroPrazo();
procedure BaixaEstoqueOrcamento(pOrcamento : Integer);
procedure AbrirQueryNotasVencidas(pCliente: integer);

// Permissoes ECF
procedure AbrirQueryPermissoes(pSenha: String);
procedure FecharQueryPermissoes();

// Impressao
procedure AbrirQueryImpressao(pOrcamento: Integer; pCliente: Integer = 0);
procedure AbrirQueryImpressaoItens(pOrcamento: Integer);
procedure AbrirQueryImpressaoItensFast(pOrcamento: Integer; pOrdem: string);
procedure AbrirQueryImpressaoComplementoFast(pOrcamento: Integer);
procedure AbrirQueryImpressaoPromissoriasFast(pRecebimento, pIdOrigem: Integer);
procedure AbrirQueryImpressaoPromissoriasA4(pOrcamento: Integer);
procedure ImprimirOrcamento(pOrcamento: integer);
procedure ImprimirOrcamentoPosPrinter(pOrcamento: integer; pPessoas: Integer = 0);
procedure ImprimirPromissoriasRazao(pOrcamento: Integer);

procedure ImprimirPromissoriasPosPrinter(pOrcamento: integer);

procedure ImprimeOrcamentoA4IncrementaLinha();
procedure ImprimeOrcamentoA4(pOrcamento: integer);
procedure ImprimeOrcamentoA4Cabecalho(pImprime: Boolean);
procedure ImprimeOrcamentoA4RodapeContinua();
procedure ImprimirPromissoriasA4(pOrcamento: integer);
procedure ImprimirPromissoriasFolha(pOrcamento: integer);

procedure ImprimirSuprimentoSangria(pECF: Integer; pTipo, pEspecieMoeda, pObservacao: string; pValor: Currency);
function ImprimirLegendaProduto(pStatus: string): string;
function CarregarConfiguracaoPosPrinter(pImpressora, pModelo: string): Boolean;

procedure AbrirQueryImpPromissoria(pOrcamento: integer);
procedure FecharQueryImpPromissoria();
procedure AbrirQueryValorAbertoCliente(pIdCliente : Integer);
procedure FecharQueryValorAbertoCliente;

procedure LeConfiguracaoOrcamento;
procedure ImprimirTicketOrcamento(pOrcamento: Integer; pPerguntar: Boolean; pPessoas: Integer = 0; pCliente: Integer = 0);
procedure GerarTicket(pOrcamento: Integer; pPerguntar: Boolean; pCliente: Integer = 0);
procedure GerarReimpressãoPromissoria(pOrcamento: Integer);
procedure ImprimirPromissorias(pOrcamento: Integer);

procedure AbrirGaveta(pPodeAbrir: Boolean = False);
function VerificarPermissao(pPermissao: string; pEspecial: string = 'N'): Boolean;

// Exportar Orcamento
procedure IniciarExportar(pAbertura: TParametro);
procedure AbrirQueryExportarItens(pOrcamento: integer);
procedure FecharQueryExportarItens();
procedure FinalizarExportar(pBotao: string);
procedure AlterarSelecaoItens(pImportar: string);
procedure CalcularValorExportado();

//Mostrar mensagem
procedure MostrarMensagem(pMensagem: string);

//Touch
procedure AbrirQueryTouch(pAbertura: TParametro);
procedure AbrirQueryListaOrcamentoTouch();
procedure AbrirQueryListaTouch(pGrupo: string);
procedure AbrirQueryListaProdutoTouch(pGrupo: Integer; pProduto: integer = 0);
procedure AbrirQueryListaProdutoComplementoTouch(pProduto: Integer);
procedure AbrirQueryListaProdutoComplementoVendidoTouch(pOrcamento, pProduto, pSequencial: Integer);
procedure FecharQueryListaTouch();
procedure AlteraQtdeProdutoOrcamentoItemTouch(pOrcamento, pSequencial: Integer; pQtde, pTotal: Currency);
procedure AlterarLocalPedidoProduto(pOrcamento, pProduto: Integer; pLocal: string);
procedure AlteraValorTotalProdutoOrcamentoItemTouch(pOrcamento, pProduto: Integer; pValor: Currency);
procedure IncluirComplementoProdutoOrcamentoItemTouch(ParametroTouch: TParametro);
procedure DeleteComplementoProdutoOrcamentoItemTouch();
procedure DeletarItemMesaTransferido(pOrcamento, pSequencial: Integer);
function VerificaSeExisteComanda(pComanda: Integer; pTipo: string = 'C'): Integer;
function ProdutoJaFoiVendido(pOrcamento, pProduto: Integer): Boolean;
function ComplementoJaFoiVendido(pOrcamento, pProduto, pComplemento: Integer): Boolean;
function CalcularOrcamentoItemComplemento(pOrcamento, pProduto, pSeqComplemento: Integer): Currency;
function OrcamentoSemItens(pOrcamento: Integer): Boolean;
Procedure CancelarOrcamentoTouch(pOrcamento: Integer);
procedure AlterarObservacaoItem(pOrcamento, pProduto: Integer; pObservacao: string);

//Impressao Touch
procedure AbrirQueryLocalPreparoTouch(pOrcamento: integer);
procedure AbrirQueryImpressaoTouch(pOrcamento, pLocal: Integer);
procedure AbrirQueryImpressaoComplementoTouch(pOrcamento, pProduto: Integer);
procedure ImprimirLocalPreparo(pOrcamento: Integer);
procedure ImprimirOrcamentoTouch(pOrcamento, pLocal: integer);
function ProximaOrdemPreparo(pDtEmissao: TDate): Integer;
function CalculaPermanenciaMesa(pHora: TDateTime): string;

procedure AlterarStatusLocalPreparo(pStatus: string; pOrcamento, pSeq: Integer);
procedure ExcluirItemTouch(pOrcamento, pProduto, pSequencia: integer);

// Transferencia de mesa
procedure TransferirMesas(pOrcamentoOrigem, pOrcamentoDestino, pDestino: Integer; pTipo: string; pExiste: Boolean; pFiltro: string = '');
procedure IncluirOrcamentoItemTransferencia(pOrcamentoOrigem, pOrcamentoDestino, pOrigem: Integer; pExiste: Boolean; pFiltro: string);
procedure TransferenciaMesaIncluirProduto(pOrcamentoOrigem, pOrcamentoDestino, pOrigem, pDestino: Integer);
procedure DeletarVendaOrigem(pId: Integer);
procedure CalculaOrcamento(vIdOrcamento: Integer);
function RetornaDadosComanda(pComanda: Integer; pTipo: string = 'C'): TComanda;
procedure AlterarStatusControle(pOrcamento: Integer);
procedure AbrirQueryJuntaOrigem(pOrcamento: Integer; pTipo: string);
procedure MarcarProdutosTransferencia(str, pTipo: string; pOrcamento, pMesa: Integer);
function RetornarQtdeItemTransferecia(pOrcamento: Integer; pTipo: string): integer;

//Grade
procedure AbrirQueryListaGradeProduto(pProduto: string; pGrade: string = '');
procedure AbrirQueryListaGradeIdentificacao(pProduto, pGrade: String; pQuantidade: Currency = 0);
procedure SalvarGradeIdentificacao(pOrcamento, pProduto, pGrade, pIdentificacao: Integer);
function VerificaOrcUltimoItem(pOrcamento: Integer): Currency;
function RetornaDadosOrcUltimoItem(pOrcamento: Integer): TOrcUltimoItem;

//ModoPreparo
procedure SalvarModoPreparo(pOrcamento, pProduto, pModoPreparo: Integer);
procedure AbrirQueryListaProdutoModoPreparo(pProduto: integer);

//Esolha comida kg
procedure AbrirQueryListaTouchEscolhaProduto(pGrupo: integer);

//Delivery
procedure ProcurarTelefoneCadastro(pValor: String; pTodaParte: Boolean);
function SequencialOrdemDelivery(pDiaId: Integer): Integer;

//NFCe
procedure AlterarSelecaoItensNFCe(pOrcamento: Integer);
Procedure CancelarOrcamentoNFCe(pOrcamento: Integer);
function VerificarSeOrcamentoTemPgto(pOrcamento: integer; pEspecieMoeda: string = ''): Integer;
procedure AlterarSelecaoNFCe(pValor: string);

// Caixa Destino
procedure MovimentarCaixa(pMoeda, pOrigem: string; pValor: Currency; pIdOrigem, pCaixa: Integer);

// Iniciar o dia delivery
function VerificaSeDiaIniciado(): Boolean;
procedure IncluirInicioDia(pECF: Integer);
procedure FinalizaInicioDia(pDiaId: integer);
procedure CriarArquivoInicioDia(pDiaId: integer);
function RetornarDiaIniciado(): integer;

// Gerar Nota Fiscal
procedure CarregarConfiguracaoNFCe();
function GerarNotaFiscal(pId, pNFCe, pSerie: integer; pAcaoNota: string = 'I'; pLote: string = ''): Integer;
procedure ExcluirNotaFiscal(pNotaFiscal: Integer);
procedure GerarItensNotaFiscal(pNFCe: integer = 0; pID: Integer = 0; pLote: string = '');

function RetornaStatusUltimaPreVenda(pEcf: integer): string;
procedure AtualizarNFCeVersao80();
function RetornaStatusUltimaNFCe(pNFCe: integer): string;
function RetornaTipoEmissaoUltimaNFCe(pNFCe: integer): string;
function VerificarSeTemItemNaNFCe(pNFCe, pSerie: integer): Integer;
function RetornaDescontoPreVendaCapa(pPreVenda: integer): Currency;
function RetornaStatusPreVenda(pId: integer): string;

procedure AbrirQueryNFCeDuplicada(pSerie, pVendaInicial, pVendafinal: Integer; pDataIncial, pDataFinal: TDate);
function RetornaQtdeSelecionado(): Integer;
function BuscaDadosComanda(pComanda: Integer; pStatus: string): Integer;
procedure AbrirQueryPesquisaOrcamento(pOrcamento: Integer);
procedure FecharQueryPesquisaOrcamento();

procedure AtualizaDataHoraNFCe(pId: integer);
procedure PreencerDadosCancelamento(pUsuariocan, pMotivo: string);
function VerificarNFCePendentes(pSerie: Integer): Integer;
procedure AbrirQueryPreVendaDadosFiscais(pId: integer);
function VerificarSeExistePreVendaNFCe(pId: Integer): Integer;

function VerificarSeExistePrecoExcluisivo(pProduto: Integer): Integer;
procedure AbrirQueryListaPrecoLicitacao(pAbertura: TParametro);

//Plataforma
procedure AbrirQueryListaPlataforma();

//REceber no fechamento
procedure AbrirQueryBorderoRecebimento();
function IncluirBorderoRecebimento(): Integer;
procedure IncluirBorderoRecebimentoItem(vIdRec: integer);
function SequencialBorderoRecebimentoItem(borderoRecebimento: Integer): Integer;

//Alterando recebimentos
procedure AlterarEditadoRecebimentoParcelas(vIdRec: integer; vRecEditado: string);
Function RetornarValorRecebimentoParcelasEditado(): Currency;
Function RetornarValorRecebimentoParcelasOriginal(): Currency;
Function RetornarQtdeRecebimentoParcelasEditado(): Integer;
Function RetornarQtdeRecebimentoParcelasOriginal(): integer;
procedure MarcarRecebimentos(str: string);

function VerificarSeOrcamentoSeVaiEmitirFinaliza(pOrcamento: integer): Integer;
function RetornarValorGrupoPodeExportar(pOrcamento: Integer): Currency;

procedure FiltrarQuerySelecionarOrcamento(pNota, pCliente: Integer; pDataInicial, pDataFinal: TDate; pStatus: integer = 0; pImportado: Boolean = False);

procedure ImportarComanda(pVenda: integer);

function RetornarCNPJTecladoTouch(pCaption: string): String;

procedure AbrirQueryProdutosComposicao(pOrcamento, pSeq: integer);
procedure MovimentarEstoqueMatPrima(pAcao : string; pOrcamento, pSeq: integer);

var
  // Querys para Lançar a Auditoria
  QryAnterior, QryNovo: TFDQuery;
  vLinha, vTotPag, vPagina, vPuloPagina: Integer;
  vImpOrdem, vImpPreview, vImpImpressora, vImpArquivo, vImpPromissoria, vImpTipo, vImpAoGravar, vImpSanSup, vImpNomeEmpresa: string;
  vModImpressao: string;
  vImpRel: TStrings;
  vDescontoCapa, vAcrescimoCapa: Currency;

implementation

uses UDMOrcamento, UClassAuditoria, UClassRecebimento, UClassRegistroUtilizado,
  UFrmOrcamentoLiberaAcao, UClassChequeRecebido, UFrmProdutoNaoCadastrado,
  UClassNaturezaOperacao, UClassCliente, UDMPedidoVenda, UClassPedidoVenda, UManPedidoVendaFat,
  UClassMovimentoCaixa, ULoadingNFe, UDMCidade, UClassNotaFiscalEmitida, UDMNotaFiscalEmitida,
  UClassNCMGrupo, UClassCidade, UDMNFCe, UClassVendedor, UFrmManAlteraStatusDelivery, UClassBorderoRecebimento, UManLiberacaoSenha, UClassCaixa,
  UfrmManTecladoCNPJTouch, UDMAutoAtendimento, UDMOrcamentoDescontos, UDMFechamentoCxFin, UDMFechamentoCaixa, UClassFechamentoCxFin;

procedure AbrirQueryListaCidade;
begin
  DMCidade.fdqryLISTA_CIDADE.Close;
  DMCidade.fdqryLISTA_ESTADO.Close;
  DMCidade.fdqryLISTA_ESTADO.Open();
  DMCidade.fdqryLISTA_CIDADE.Open();
end;

procedure FecharQueryListaCidade;
begin
  DMCidade.fdqryLISTA_CIDADE.Close;
  DMCidade.fdqryLISTA_ESTADO.Close;
  if (DMCidade.fdtrnsCidade.Active) then
    DMCidade.fdtrnsCidade.Commit;
end;

procedure AbrirQueryLista(pECF: Integer);
var
  SqlPadrao, SqlParcela: String;
begin
  DMOrcamento.fdqryLISTA_ORCAMENTO.Close;
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Clear;
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('select                                                                                       ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_orcamento.orc_empresa,                                                                 ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_orcamento.orc_selecionar_nfce,                                                         ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_orcamento.orc_id,                                                                      ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_orcamento.orc_nr_nf,                                                                   ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_orcamento.orc_nr_itens,                                                                ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_orcamento.orc_status,                                                                  ');
//  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('       case when ((tb_nota_fiscal.nf_status is null) and                                     ');
//  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('              (select vemitir_nfce from sp_lista_pgto_pre_venda(tb_orcamento.orc_empresa, tb_orcamento.orc_id)) = ''S'') and                                ');
//  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('              (tb_orcamento.orc_status <> ''C'')                                                                             then ''V''                     ');
//  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('                                                                                                                           else tb_nota_fiscal.nf_status    ');
//  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('    end as nf_status,                                                                        ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_nota_fiscal.nf_status,                                                                 ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_nota_fiscal.nf_numero,                                                                 ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_nota_fiscal.nf_id,                                                                     ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_nota_fiscal.nf_serie,                                                                  ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_orcamento.orc_desconto_valor,                                                          ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_orcamento.orc_indicador_desconto,                                                      ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_orcamento.orc_acrescimo_valor,                                                         ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_orcamento.orc_indicador_acrescimo,                                                     ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_orcamento.orc_valor_parcelado,                                                         ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_orcamento.orc_nr_parcelas,                                                             ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_orcamento.orc_valor_parcela,                                                           ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_orcamento.orc_observacao,                                                              ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_orcamento.orc_sub_total,                                                               ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_orcamento.orc_vendedor,                                                                ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_orcamento.orc_dt_emissao,                                                              ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_orcamento.orc_dt_lancamento,                                                           ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_orcamento.orc_dt_faturamento,                                                          ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_orcamento.orc_valor_total,                                                             ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_orcamento.orc_valor_troco,                                                             ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_orcamento.orc_valor_pago,                                                              ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_orcamento.orc_usuario,                                                                 ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_orcamento.orc_cliente,                                                                 ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_orcamento.orc_ecf,                                                                     ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_orcamento.orc_fechamento_caixa,                                                        ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_orcamento.orc_valor_comissao,                                                          ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_orcamento.orc_perc_comissao,                                                           ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_orcamento.orc_tipo_movimento,                                                          ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   case tb_orcamento.orc_cliente_avulso when ''S'' then tb_orcamento.orc_cliente_nome        ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('                                                 else tb_cliente.cli_rsocial_nome            ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   end as cli_rsocial_nome,                                                                  ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_cliente.cli_cnpj_cpf,                                                                  ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_cliente.cli_endereco,                                                                  ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_cliente.cli_numero,                                                                    ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_cliente.cli_bairro,                                                                    ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_cliente.cli_complemento,                                                               ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_cidade.cid_nome,                                                                       ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_estado.est_sigla,                                                                      ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_cliente.cli_cep,                                                                       ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_cliente.cli_telefone,                                                                  ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_ecf.ecf_descricao,                                                                     ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_usuario.usu_nome,                                                                      ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_comissionado.com_id,                                                                   ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_comissionado.com_nome_desc,                                                            ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   coalesce(tb_vendedor.vdr_fantasia_apelido, tb_vendedor.vdr_rsocial_nome) as vdr_fantasia_apelido, ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_orcamento.orc_mesa,                                                                    ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_orcamento.orc_comanda,                                                                 ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_orcamento.orc_status_delivery,                                                         ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_colaborador.col_apelido,                                                               ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   case tb_orcamento.orc_tipo_entrega when ''E'' then ''ENTREGA''                            ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('                                      when ''R'' then ''RETIRADA''                           ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('                                      else ''INDEFINIDO''                                    ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   end as orc_tipo_entrega,                                                                  ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   case tb_orcamento.orc_tipo_venda when ''D'' then ''DELIVERY''                             ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('                                    else ''NORMAL''                                          ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   end as orc_tipo_venda,                                                                    ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_nota_fiscal.nf_dt_emissao,                                                             ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_nota_fiscal.nf_data_saida,                                                             ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_nota_fiscal.nf_hora_saida,                                                             ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_nota_fiscal.nf_modelo,                                                                 ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_nota_fiscal_nfe.nfe_forma_emissao,                                                     ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   case when tb_nota_fiscal_nfe.nfe_forma_emissao = 1 then ''NORMAL''                        ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('        when tb_nota_fiscal_nfe.nfe_forma_emissao = 9 then ''OFF-LINE''                      ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   end as nfe_forma_desc_emissao,                                                            ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_orcamento.orc_nota_fiscal,                                                             ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_nota_fiscal_nfe.nfe_msg_retorno,                                                       ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_cliente.cli_trabalho_endereco,                                                         ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_cliente.cli_trabalho_numero,                                                           ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_cliente.cli_trabalho_complemento,                                                      ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_cliente.cli_trabalho_bairro,                                                           ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_cliente.cli_trabalho_cep,                                                              ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_cliente.cli_trabalho_razao,                                                            ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_cliente.cli_trabalho_telefone,                                                         ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_cliente.cli_trabalho_cidade,                                                           ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_cliente.cli_trabalho_uf,                                                               ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_orcamento.orc_usu_cancelou,                                                            ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_orcamento.orc_usu_dt_cancelado,                                                        ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_orcamento.orc_placa,                                                                   ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   (select vforma_pgto from sp_lista_pgto_pre_venda(tb_orcamento.orc_empresa, tb_orcamento.orc_id)) as orc_lista_pgto, ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('    case when tb_orcamento.orc_tipo_venda = ''N'' then ''NAO''                               ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('         when tb_orcamento.orc_tipo_venda = ''D'' then ''NAO''                               ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('         else ''SIM''                                                                        ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('    end as orc_devolvido                                                                     ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('from tb_orcamento                                                                                                     ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('  left outer join tb_ecf on (tb_orcamento.orc_empresa = tb_ecf.ecf_empresa) and (tb_orcamento.orc_ecf = tb_ecf.ecf_id) ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('  left outer join tb_cliente on (tb_orcamento.orc_empresa = tb_cliente.cli_empresa) and (tb_orcamento.orc_cliente = tb_cliente.cli_id) ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('  left outer join tb_usuario on (tb_orcamento.orc_usuario = tb_usuario.usu_id)                                                         ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('  left outer join tb_vendedor on (tb_orcamento.orc_empresa = tb_vendedor.vdr_empresa) and (tb_orcamento.orc_vendedor = tb_vendedor.vdr_id) ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('  left outer join tb_comissionado on (tb_orcamento.orc_empresa = tb_comissionado.com_empresa) and (tb_orcamento.orc_comissionado = tb_comissionado.com_id) ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('  left outer join tb_colaborador on (tb_orcamento.orc_empresa = tb_colaborador.col_empresa) and (tb_orcamento.orc_entregador = tb_colaborador.col_id) ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('  left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cidade.cid_id)                      ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('  left outer join tb_estado on (tb_cidade.cid_estado = tb_estado.est_id)                       ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('  left outer join tb_nota_fiscal on (tb_nota_fiscal.nf_empresa = tb_orcamento.orc_empresa) and (tb_nota_fiscal.nf_id = tb_orcamento.orc_nota_fiscal) and (tb_nota_fiscal.nf_status <> ''C'') ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('  left outer join tb_nota_fiscal_nfe on (tb_nota_fiscal.nf_empresa = tb_nota_fiscal_nfe.nfe_empresa) and (tb_nota_fiscal.nf_id = tb_nota_fiscal_nfe.nfe_notafiscal) ');

  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add(' where                                                                                            ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('    (                                                                                             ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('       (tb_orcamento.orc_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )                  ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('    and                                                                                           ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('       (tb_orcamento.orc_dt_emissao = ' + TGlobal.GetInstance.DataSQL(getNow) +  ')               ');

  if not(DMOrcamento.fdqryTB_ECFECF_HABILITAR_CAIXA_RECEBER.AsString = 'S') then
  begin
    if (pECF > 0) then
    begin
      DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('    and                                                                                           ');
      DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('       (tb_orcamento.orc_ecf = ' + IntToStr(pECF) + ')                                            ');
    end;

    DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('    and                                                                                           ');
    DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('       (tb_orcamento.orc_status <> ''C'')                                                         ');
  end
  else
  begin
    if not(DMOrcamento.fdqryTB_ECFECF_MOSTRAR_VENDAS.AsString = 'S') then
    begin
      DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('    and                                                                                           ');
      DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('       (tb_orcamento.orc_status = ''D'')                                                          ');
    end;
  end;

  if not(DMOrcamento.fdqryTB_ECFECF_MOSTRAR_VENDAS.AsString = 'S') then
  begin
    DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('    and                                                                                           ');
    DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('       (((tb_nota_fiscal.nf_status <> ''C'')                                                      ');
    DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('    and                                                                                           ');
    DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('       (tb_nota_fiscal.nf_status <> ''T'')                                                        ');
    DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('    and                                                                                           ');
    DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('       (tb_nota_fiscal.nf_status <> ''E''))                                                       ');
    DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('    or                                                                                            ');
    DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('       (tb_nota_fiscal.nf_status is null))                                                        ');
  end;

  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('    )                                                                                             ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add(' order by tb_orcamento.orc_id desc                                                                ');

  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqlorc.txt');

  DMOrcamento.fdqryLISTA_ORCAMENTO.Open;

  DMOrcamento.fdqryLISTA_PARCELAS_ORCAMENTO.Close;

  if not(DMOrcamento.fdqryTB_ECFECF_ORCAMENTO_VENDA_CONTINUA.AsString = 'C') then
  begin
    SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMOrcamento.fdqryLISTA_PARCELAS_ORCAMENTO);
    DMOrcamento.fdqryLISTA_PARCELAS_ORCAMENTO.SQL.Clear;
    DMOrcamento.fdqryLISTA_PARCELAS_ORCAMENTO.SQL.Add(SqlPadrao);
    DMOrcamento.fdqryLISTA_PARCELAS_ORCAMENTO.SQL.Add(' where                                                                                            ');
    DMOrcamento.fdqryLISTA_PARCELAS_ORCAMENTO.SQL.Add('    (                                                                                             ');
    DMOrcamento.fdqryLISTA_PARCELAS_ORCAMENTO.SQL.Add('       (tb_orcamento_parcela.orcp_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )                  ');
    DMOrcamento.fdqryLISTA_PARCELAS_ORCAMENTO.SQL.Add('    and                                                                                           ');
    DMOrcamento.fdqryLISTA_PARCELAS_ORCAMENTO.SQL.Add('       (tb_orcamento.orc_dt_emissao = ' + TGlobal.GetInstance.DataSQL(getNow) +  ')               ');

  //  DMOrcamento.fdqryLISTA_PARCELAS_ORCAMENTO.SQL.Add('  and ((tb_orcamento.orc_cliente <> ' + DMOrcamento.fdqryTB_ECFECF_CODIGO_CONSUMIDOR.AsString + ') and (tb_orcamento_parcela.orcp_especie_moeda <> ''DN'')) ');

    DMOrcamento.fdqryLISTA_PARCELAS_ORCAMENTO.SQL.Add('    and                                                                                           ');
    DMOrcamento.fdqryLISTA_PARCELAS_ORCAMENTO.SQL.Add('       (tb_orcamento.orc_ecf = ' + IntToStr(pECF) + ')                                            ');
    DMOrcamento.fdqryLISTA_PARCELAS_ORCAMENTO.SQL.Add('    )                                                                                             ');

    DMOrcamento.fdqryLISTA_PARCELAS_ORCAMENTO.Open;
  end;
end;

procedure FecharQueryLista();
begin
  DMOrcamento.fdqryLISTA_ORCAMENTO.Close;
  if (DMOrcamento.fdtrnsOrcamento.Active) then
    DMOrcamento.fdtrnsOrcamento.Commit;
end;

procedure AtualizarQuery(pOrcamento : Integer);
begin
  DMOrcamento.fdqryTB_ORCAMENTO.Close;
  DMOrcamento.fdqryTB_ORCAMENTO.ParamByName('orc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrcamento.fdqryTB_ORCAMENTO.ParamByName('orc_id').AsInteger := pOrcamento;
  DMOrcamento.fdqryTB_ORCAMENTO.Open;
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  // AbrirQuery Itens
  UClassOrcamento.AbrirQueryListaItem(pAbertura);

  // Abrir query Parcelas
  //UClassOrcamento.AbrirQueryListaParcelas(pAbertura.pInteger01);

  // Abrir Query para manutenção de Cupom Fiscal
  DMOrcamento.fdqryTB_ORCAMENTO.Close;
  DMOrcamento.fdqryTB_ORCAMENTO.ParamByName('orc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrcamento.fdqryTB_ORCAMENTO.ParamByName('orc_id').AsInteger := pAbertura.pInteger01;
  DMOrcamento.fdqryTB_ORCAMENTO.Open;
end;

procedure FiltrarQueryOrcamento(pStatus, pCodigo, pCliente, pProduto, pStatusNFCe, pRecebimento, pTipoData: string; pDataInicial, pDataFinal: TDate; pTipoVenda: string = 'N');
var
  SqlPadrao, SqlParcelas: String;
begin
  DMOrcamento.fdqryLISTA_ORCAMENTO.Close;
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Clear;
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('select                                                                                       ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_orcamento.orc_empresa,                                                                 ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_orcamento.orc_selecionar_nfce,                                                         ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_orcamento.orc_id,                                                                      ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_orcamento.orc_nr_nf,                                                                   ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_orcamento.orc_nr_itens,                                                                ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_orcamento.orc_status,                                                                  ');
//  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('       case when ((tb_nota_fiscal.nf_status is null) and                                     ');
//  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('              (select vemitir_nfce from sp_lista_pgto_pre_venda(tb_orcamento.orc_empresa, tb_orcamento.orc_id)) = ''S'') and                                  ');
//  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('              (tb_orcamento.orc_status <> ''C'')                                                                             then ''V''                       ');
//  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('                                                                                                                             else tb_nota_fiscal.nf_status    ');
//  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('    end as nf_status,                                                                        ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_nota_fiscal.nf_status,                                                                 ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_nota_fiscal.nf_numero,                                                                 ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_nota_fiscal.nf_id,                                                                     ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_nota_fiscal.nf_serie,                                                                  ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_orcamento.orc_desconto_valor,                                                          ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_orcamento.orc_indicador_desconto,                                                      ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_orcamento.orc_acrescimo_valor,                                                         ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_orcamento.orc_indicador_acrescimo,                                                     ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_orcamento.orc_valor_parcelado,                                                         ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_orcamento.orc_nr_parcelas,                                                             ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_orcamento.orc_valor_parcela,                                                           ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_orcamento.orc_observacao,                                                              ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_orcamento.orc_sub_total,                                                               ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_orcamento.orc_vendedor,                                                                ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_orcamento.orc_dt_emissao,                                                              ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_orcamento.orc_dt_lancamento,                                                           ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_orcamento.orc_dt_faturamento,                                                          ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_orcamento.orc_valor_total,                                                             ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_orcamento.orc_valor_troco,                                                             ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_orcamento.orc_valor_pago,                                                              ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_orcamento.orc_usuario,                                                                 ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_orcamento.orc_cliente,                                                                 ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_orcamento.orc_ecf,                                                                     ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_orcamento.orc_fechamento_caixa,                                                        ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_orcamento.orc_valor_comissao,                                                          ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_orcamento.orc_perc_comissao,                                                           ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_orcamento.orc_tipo_movimento,                                                          ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   case tb_orcamento.orc_cliente_avulso when ''S'' then tb_orcamento.orc_cliente_nome        ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('                                                 else tb_cliente.cli_rsocial_nome            ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   end as cli_rsocial_nome,                                                                  ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_cliente.cli_cnpj_cpf,                                                                  ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_cliente.cli_endereco,                                                                  ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_cliente.cli_numero,                                                                    ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_cliente.cli_bairro,                                                                    ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_cliente.cli_complemento,                                                               ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_cidade.cid_nome,                                                                       ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_estado.est_sigla,                                                                      ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_cliente.cli_cep,                                                                       ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_cliente.cli_telefone,                                                                  ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_ecf.ecf_descricao,                                                                     ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_usuario.usu_nome,                                                                      ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_comissionado.com_id,                                                                   ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_comissionado.com_nome_desc,                                                            ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   coalesce(tb_vendedor.vdr_fantasia_apelido, tb_vendedor.vdr_rsocial_nome) as vdr_fantasia_apelido, ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_orcamento.orc_mesa,                                                                    ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_orcamento.orc_comanda,                                                                 ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_orcamento.orc_status_delivery,                                                         ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_colaborador.col_apelido,                                                               ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   case tb_orcamento.orc_tipo_entrega when ''E'' then ''ENTREGA''                            ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('                                      when ''R'' then ''RETIRADA''                           ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('                                      else ''INDEFINIDO''                                    ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   end as orc_tipo_entrega,                                                                  ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   case tb_orcamento.orc_tipo_venda when ''D'' then ''DELIVERY''                             ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('                                    else ''NORMAL''                                          ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   end as orc_tipo_venda,                                                                    ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_nota_fiscal.nf_dt_emissao,                                                             ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_nota_fiscal.nf_data_saida,                                                             ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_nota_fiscal.nf_hora_saida,                                                             ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_nota_fiscal.nf_modelo,                                                                 ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_nota_fiscal_nfe.nfe_forma_emissao,                                                     ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   case when tb_nota_fiscal_nfe.nfe_forma_emissao = 1 then ''NORMAL''                        ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('        when tb_nota_fiscal_nfe.nfe_forma_emissao = 9 then ''OFF-LINE''                      ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   end as nfe_forma_desc_emissao,                                                            ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_orcamento.orc_nota_fiscal,                                                             ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_nota_fiscal_nfe.nfe_msg_retorno,                                                       ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_cliente.cli_trabalho_endereco,                                                         ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_cliente.cli_trabalho_numero,                                                           ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_cliente.cli_trabalho_complemento,                                                      ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_cliente.cli_trabalho_bairro,                                                           ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_cliente.cli_trabalho_cep,                                                              ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_cliente.cli_trabalho_razao,                                                            ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_cliente.cli_trabalho_telefone,                                                         ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_cliente.cli_trabalho_cidade,                                                           ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_cliente.cli_trabalho_uf,                                                               ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_orcamento.orc_usu_cancelou,                                                            ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_orcamento.orc_usu_dt_cancelado,                                                        ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   tb_orcamento.orc_placa,                                                                   ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('   (select vforma_pgto from sp_lista_pgto_pre_venda(tb_orcamento.orc_empresa, tb_orcamento.orc_id)) as orc_lista_pgto, ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('    case when tb_orcamento.orc_tipo_venda = ''N'' then ''NAO''                               ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('         when tb_orcamento.orc_tipo_venda = ''D'' then ''NAO''                               ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('         else ''SIM''                                                                        ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('    end as orc_devolvido                                                                     ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('from tb_orcamento                                                                                                     ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('  left outer join tb_ecf on (tb_orcamento.orc_empresa = tb_ecf.ecf_empresa) and (tb_orcamento.orc_ecf = tb_ecf.ecf_id) ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('  left outer join tb_cliente on (tb_orcamento.orc_empresa = tb_cliente.cli_empresa) and (tb_orcamento.orc_cliente = tb_cliente.cli_id) ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('  left outer join tb_usuario on (tb_orcamento.orc_usuario = tb_usuario.usu_id)                                                         ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('  left outer join tb_vendedor on (tb_orcamento.orc_empresa = tb_vendedor.vdr_empresa) and (tb_orcamento.orc_vendedor = tb_vendedor.vdr_id) ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('  left outer join tb_comissionado on (tb_orcamento.orc_empresa = tb_comissionado.com_empresa) and (tb_orcamento.orc_comissionado = tb_comissionado.com_id) ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('  left outer join tb_colaborador on (tb_orcamento.orc_empresa = tb_colaborador.col_empresa) and (tb_orcamento.orc_entregador = tb_colaborador.col_id) ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('  left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cidade.cid_id)                      ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('  left outer join tb_estado on (tb_cidade.cid_estado = tb_estado.est_id)                       ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('  left outer join tb_nota_fiscal on (tb_nota_fiscal.nf_empresa = tb_orcamento.orc_empresa) and (tb_nota_fiscal.nf_id = tb_orcamento.orc_nota_fiscal) and (tb_nota_fiscal.nf_status <> ''C'') ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('  left outer join tb_nota_fiscal_nfe on (tb_nota_fiscal.nf_empresa = tb_nota_fiscal_nfe.nfe_empresa) and (tb_nota_fiscal.nf_id = tb_nota_fiscal_nfe.nfe_notafiscal) ');
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add(' where (tb_orcamento.orc_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');

  if (pTipoVenda <> 'D') then
    DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add(' and (coalesce(tb_orcamento.orc_tipo_venda, '''') <> ''D'') ')
  else
    DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add(' and (coalesce(tb_orcamento.orc_tipo_venda, '''') = ''D'') ');

  //Status venda
  if (pStatus <> EmptyStr) then
    DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add(' and (tb_orcamento.orc_status = ' + QuotedStr(pStatus) + ')' );

  if (pCodigo <> EmptyStr) then
    DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add(' and (tb_orcamento.orc_id = ' + (pCodigo) + ')' );

  //Data Emissao
  if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial))  then
  begin
    if (pTipoData = 'E') then
      DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add(' and (tb_orcamento.orc_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' )
    else
    if (pTipoData = 'F') then
      DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add(' and (tb_orcamento.orc_dt_faturamento between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' )
    else
    if (pTipoData = 'N') then
      DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add(' and (tb_nota_fiscal.nf_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' )
  end;

  //Cliente
  if (pCliente <> EmptyStr) then
    DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add(' and (tb_orcamento.orc_cliente = ' + QuotedStr(pCliente) + ')' );

  //Produto
  if (pProduto <> EmptyStr) then
  begin
    DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add(' and (tb_orcamento.orc_id in (select tb_orcamento_item.orci_orcamento                                               ');
    DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('                                   from tb_orcamento_item                                                                 ');
    DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('                                   where                                                                                     ');
    DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('                                     (tb_orcamento_item.orci_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')       ');
    DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('                                     and                                                                                     ');
    DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('                                     (tb_orcamento_item.orci_produto = ' + pProduto + ')                                  ');
    DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('                                )                                                                                            ');
    DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('     )                                                                                                                       ');
  end;

  //Status venda NFC-E
  if (pStatusNFCe <> EmptyStr) then
  begin
    if (pStatusNFCe = 'T') then
      DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add(' and ((tb_nota_fiscal.nf_status = ''T'') or (tb_nota_fiscal.nf_status = ''E'')) ')
    else
    if (pStatusNFCe = 'D') then
      DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add(' and ((tb_nota_fiscal.nf_status = ''G'') or (tb_nota_fiscal.nf_status = ''D'')) ')
    else
    if (pStatusNFCe = 'P') then
      DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add(' and ((tb_nota_fiscal.nf_status = ''A'') or (tb_nota_fiscal.nf_status = ''P'') or (tb_nota_fiscal.nf_status = ''V'')) ')
    else
    if (pStatusNFCe = 'E') then
      DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add(' and (tb_nota_fiscal.nf_status = ''E'') ')
    else
    if (pStatusNFCe = 'C') then
      DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add(' and (tb_nota_fiscal.nf_status = ''C'') ')
    else
    if (pStatusNFCe = 'N') then
      DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add(' and (tb_nota_fiscal.nf_status = ''N'') ');
  end;

  if (pRecebimento <> EmptyStr) then
  begin
    DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add(' and                                                                                 ');
    DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('    (exists (select tb_orcamento_parcela.orcp_orcamento                              ');
    DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('             from tb_orcamento_parcela                                               ');
    DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('             where                                                                   ');
    DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('                (tb_orcamento_parcela.orcp_empresa = tb_orcamento.orc_empresa)       ');
    DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('              and                                                                    ');
    DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('                (tb_orcamento_parcela.orcp_orcamento = tb_orcamento.orc_id)          ');
    DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add(pRecebimento);
    DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add('    ))                                                                               ');
  end;

  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Add(' order by tb_orcamento.orc_id desc');

  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqlorcamento.txt');

  DMOrcamento.fdqryLISTA_ORCAMENTO.Open();

  //Parcelas
  DMOrcamento.fdqryLISTA_PARCELAS_ORCAMENTO.Close;
  SqlParcelas := TGlobal.GetInstance.RetornarCorpoSql(DMOrcamento.fdqryLISTA_PARCELAS_ORCAMENTO);
  DMOrcamento.fdqryLISTA_PARCELAS_ORCAMENTO.SQL.Clear;
  DMOrcamento.fdqryLISTA_PARCELAS_ORCAMENTO.SQL.Add(SqlParcelas);
  DMOrcamento.fdqryLISTA_PARCELAS_ORCAMENTO.SQL.Add(' where (tb_orcamento_parcela.orcp_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');

  if (pTipoVenda <> 'D') then
    DMOrcamento.fdqryLISTA_PARCELAS_ORCAMENTO.SQL.Add(' and (coalesce(tb_orcamento.orc_tipo_venda, '''') <> ''D'') ')
  else
    DMOrcamento.fdqryLISTA_PARCELAS_ORCAMENTO.SQL.Add(' and (coalesce(tb_orcamento.orc_tipo_venda, '''') = ''D'') ');

  //Status venda
  if (pStatus <> EmptyStr) then
    DMOrcamento.fdqryLISTA_PARCELAS_ORCAMENTO.SQL.Add(' and (tb_orcamento.orc_status = ' + QuotedStr(pStatus) + ')' );

  if (pCodigo <> EmptyStr) then
    DMOrcamento.fdqryLISTA_PARCELAS_ORCAMENTO.SQL.Add(' and (tb_orcamento.orc_id = ' + (pCodigo) + ')' );

  //Data Emissao
  if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial))  then
    DMOrcamento.fdqryLISTA_PARCELAS_ORCAMENTO.SQL.Add(' and (tb_orcamento.orc_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );

  //Cliente
  if (pCliente <> EmptyStr) then
    DMOrcamento.fdqryLISTA_PARCELAS_ORCAMENTO.SQL.Add(' and (tb_orcamento.orc_cliente = ' + QuotedStr(pCliente) + ')' );


  DMOrcamento.fdqryLISTA_PARCELAS_ORCAMENTO.SQL.Add(' order by tb_orcamento.orc_id desc');

  DMOrcamento.fdqryLISTA_PARCELAS_ORCAMENTO.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqlorcamentoparc.txt');

  DMOrcamento.fdqryLISTA_PARCELAS_ORCAMENTO.Open();
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  if (DMOrcamento.fdtrnsOrcamento.Active) then
    DMOrcamento.fdtrnsOrcamento.Commit;

  DMOrcamento.fdtrnsOrcamento.StartTransaction;
  DMOrcamento.fdqryTB_ORCAMENTO.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    UClassOrcamento.AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMOrcamento.fdqryTB_ORCAMENTO.Insert;

    // 3 - Buscar o ultimo sequencial
    DMOrcamento.fdqryTB_ORCAMENTOORC_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_ORCAMENTO');
    pAbertura.pInteger01 := DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger;

    // 4 - Preecher os campos chave
    DMOrcamento.fdqryTB_ORCAMENTOORC_TIPO_MOVIMENTO.AsString    := pAbertura.pString01; // Se Orçamento ou Venda.
    DMOrcamento.fdqryTB_ORCAMENTOORC_ECF.AsInteger              := DMOrcamento.fdqryTB_ECFECF_ID.AsInteger;
    DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsInteger          := DMOrcamento.fdqryTB_ECFECF_CODIGO_CONSUMIDOR.AsInteger;

    if (DMOrcamento.fdqryTB_ECFECF_TABELA_PRECO.AsInteger > 0) then
      DMOrcamento.fdqryTB_ORCAMENTOORC_TABELA_PRECO.AsInteger     := DMOrcamento.fdqryTB_ECFECF_TABELA_PRECO.AsInteger;

    DMOrcamento.fdqryTB_ORCAMENTOORC_DT_EMISSAO.AsDateTime      := getDate;
    DMOrcamento.fdqryTB_ORCAMENTOORC_DT_LANCAMENTO.AsDateTime   := getNow;
    DMOrcamento.fdqryTB_ORCAMENTOORC_USUARIO.AsInteger          := TGlobal.GetInstance.UsuId;
    DMOrcamento.fdqryTB_ORCAMENTOORC_STATUS.AsString            := 'D';
    DMOrcamento.fdqryTB_ORCAMENTOORC_TIPO_VENDA.AsString        := 'N';
    DMOrcamento.fdqryTB_ORCAMENTOORC_STATUS_DELIVERY.AsString   := 'I';
    DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_TOTAL.AsCurrency     := 0;
    DMOrcamento.fdqryTB_ORCAMENTOORC_DESCONTO_VALOR.AsCurrency  := 0;
    DMOrcamento.fdqryTB_ORCAMENTOORC_ACRESCIMO_VALOR.AsCurrency := 0;
    DMOrcamento.fdqryTB_ORCAMENTOORC_SUB_TOTAL.AsCurrency       := 0;
    DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_TROCO.AsCurrency     := 0;
    DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_PAGO.AsCurrency      := 0;

    // Preencher Financeiro
    DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_PARCELA.AsCurrency   := 0;
    DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_PARCELADO.AsCurrency := 0;
    DMOrcamento.fdqryTB_ORCAMENTOORC_PEDIDO_DIA.AsInteger       := ProximaOrdemPreparo(getDate);

    // 5 - Aplicar um commit não cíclico
    if (DMOrcamento.fdqryTB_ORCAMENTO.State in [dsEdit, dsInsert]) then
      DMOrcamento.fdqryTB_ORCAMENTO.Post;

    if (DMOrcamento.fdtrnsOrcamento.Active) then
      DMOrcamento.fdtrnsOrcamento.CommitRetaining;

    UClassRegistroUtilizado.IncluirRegistroUtilizado('ORCAMENTO', DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsString, Acao);
    // 6 - Colocar o dataset em modo de edição

    UClassOrcamento.AbrirQuery(pAbertura);
    DMOrcamento.fdqryTB_ORCAMENTO.Edit;

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    UClassOrcamento.AbrirQuery(pAbertura);
    DMOrcamento.fdqryTB_ORCAMENTO.Edit;
    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMOrcamento.fdtrnsOrcamento;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMOrcamento.fdqryTB_ORCAMENTO.SQL.Text;
    QryAnterior.ParamByName('orc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('orc_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;
  end;
  if (Acao = 'V') or (Acao = 'C') then
  begin
    // 1 - Abrir o dataset
    UClassOrcamento.AbrirQuery(pAbertura);
  end
end;

procedure IniciarCadastroTouch(Acao: string; pAbertura: TParametro; pDelivery: Boolean = False);
begin
  DMOrcamento.fdtrnsOrcamento.StartTransaction;
  DMOrcamento.fdqryTB_ORCAMENTO.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    UClassOrcamento.AbrirQueryTouch(pAbertura);

    UClassOrcamento.CarregarConfiguracaoECF(pAbertura.pString01 = 'S');

    // 2 - Incluir o novo registro
    DMOrcamento.fdqryTB_ORCAMENTO.Insert;

    // 3 - Buscar o ultimo sequencial
    DMOrcamento.fdqryTB_ORCAMENTOORC_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_ORCAMENTO');
    pAbertura.pInteger01 := DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger;
    // 4 - Preecher os campos chave
    DMOrcamento.fdqryTB_ORCAMENTOORC_TIPO_MOVIMENTO.AsString    := 'V'; // Se Orçamento ou Venda.
    DMOrcamento.fdqryTB_ORCAMENTOORC_ECF.AsInteger              := DMOrcamento.fdqryTB_ECFECF_ID.AsInteger;
    DMOrcamento.fdqryTB_ORCAMENTOORC_DT_EMISSAO.AsDateTime      := getDate;
    DMOrcamento.fdqryTB_ORCAMENTOORC_DT_LANCAMENTO.AsDateTime   := getNow;
    DMOrcamento.fdqryTB_ORCAMENTOORC_USUARIO.AsInteger          := TGlobal.GetInstance.UsuId;
    DMOrcamento.fdqryTB_ORCAMENTOORC_STATUS.AsString            := 'D';
    DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_TOTAL.AsCurrency     := 0;
    DMOrcamento.fdqryTB_ORCAMENTOORC_DESCONTO_VALOR.AsCurrency  := 0;
    DMOrcamento.fdqryTB_ORCAMENTOORC_ACRESCIMO_VALOR.AsCurrency := 0;
    DMOrcamento.fdqryTB_ORCAMENTOORC_SUB_TOTAL.AsCurrency       := 0;
    DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_TROCO.AsCurrency     := 0;
    DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_PAGO.AsCurrency      := 0;
    // Preencher Financeiro
    DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_PARCELA.AsCurrency   := 0;
    DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_PARCELADO.AsCurrency := 0;
    // Preencher Touch
    if (pAbertura.pInteger02 > 0) then
      DMOrcamento.fdqryTB_ORCAMENTOORC_MESA.AsInteger             := pAbertura.pInteger02;

    if (pAbertura.pInteger04 > 0) then
      DMOrcamento.fdqryTB_ORCAMENTOORC_VENDEDOR.AsInteger         := pAbertura.pInteger04;

    if (DMOrcamento.fdqryTB_ECFECF_DELIVERY.AsString <> 'S') then
    begin
      DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsInteger          := DMOrcamento.fdqryTB_ECFECF_CODIGO_CONSUMIDOR.AsInteger;
      DMOrcamento.fdqryTB_ORCAMENTOORC_COMANDA.AsInteger          := pAbertura.pInteger03;
      DMOrcamento.fdqryTB_ORCAMENTOORC_TIPO_VENDA.AsString        := 'N';
      DMOrcamento.fdqryTB_ORCAMENTOORC_PEDIDO_DIA.AsInteger       := ProximaOrdemPreparo(getDate);
    end
    else
    begin
      DMOrcamento.fdqryTB_ORCAMENTOORC_COMANDA.AsInteger          := pAbertura.pInteger01;
      DMOrcamento.fdqryTB_ORCAMENTOORC_STATUS_DELIVERY.AsString   := 'I';
      DMOrcamento.fdqryTB_ORCAMENTOORC_TIPO_VENDA.AsString        := 'D';
      DMOrcamento.fdqryTB_ORCAMENTOORC_ORDEM_DELIVERY.AsInteger   := UClassOrcamento.SequencialOrdemDelivery(UClassOrcamento.RetornarDiaIniciado);
      if (DMOrcamento.fdqryTB_ECFECF_TP_ENTREGA.AsString <> EmptyStr) then
      DMOrcamento.fdqryTB_ORCAMENTOORC_TIPO_ENTREGA.AsString      := DMOrcamento.fdqryTB_ECFECF_TP_ENTREGA.AsString;

      if (DMOrcamento.fdqryTB_ECFECF_CODIGO_ENTREGADOR.AsInteger > 0) then
      DMOrcamento.fdqryTB_ORCAMENTOORC_ENTREGADOR.AsInteger      := DMOrcamento.fdqryTB_ECFECF_CODIGO_ENTREGADOR.AsInteger;

      if (DMOrcamento.fdqryTB_ECFECF_CODIGO_TX_ENTREGA.AsInteger > 0) then
      DMOrcamento.fdqryTB_ORCAMENTOORC_TAXA_ENTREGA.AsInteger      := DMOrcamento.fdqryTB_ECFECF_CODIGO_TX_ENTREGA.AsInteger;
    end;

    // 5 - Aplicar um commit não cíclico
    if (DMOrcamento.fdqryTB_ORCAMENTO.State in [dsEdit, dsInsert]) then
      DMOrcamento.fdqryTB_ORCAMENTO.Post;
    if (DMOrcamento.fdtrnsOrcamento.Active) then
      DMOrcamento.fdtrnsOrcamento.CommitRetaining;

    UClassRegistroUtilizado.IncluirRegistroUtilizado('ORCAMENTO', DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsString, Acao);
    // 6 - Colocar o dataset em modo de edição

    UClassOrcamento.AbrirQueryTouch(pAbertura);
    DMOrcamento.fdqryTB_ORCAMENTO.Edit;

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    UClassOrcamento.AbrirQueryTouch(pAbertura);
    DMOrcamento.fdqryTB_ORCAMENTO.Edit;
    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMOrcamento.fdtrnsOrcamento;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMOrcamento.fdqryTB_ORCAMENTO.SQL.Text;
    QryAnterior.ParamByName('orc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('orc_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

    //Atualiza Vendedor
    DMOrcamento.fdqryTB_ORCAMENTOORC_VENDEDOR.AsInteger := pAbertura.pInteger04;

    //Atualiza Mesa
    if (DMOrcamento.fdqryTB_ECFECF_CONTROLA_MESA.AsString = 'S') then
      DMOrcamento.fdqryTB_ORCAMENTOORC_MESA.AsInteger := pAbertura.pInteger02;
  end;
  if (Acao = 'V') or (Acao = 'C') then
  begin
    // 1 - Abrir o dataset
    UClassOrcamento.AbrirQueryTouch(pAbertura);
  end
end;

procedure FinalizarCadastro(Botao, Acao: string; pSair: Boolean = False; pAbrirGaveta: boolean = True);
var
  vGrupoID, vGrupoNome: string; // Variavel para armazenar ID e Nome para Auditoria
  vIdOrcamento, vCliente: Integer;
begin
  if (Botao = 'CON') then
  begin
    vGrupoID := DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsString;
    vGrupoNome := DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsString;
    vIdOrcamento := DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger;
    vCliente := DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsInteger;

    if (Acao = 'I') or (Acao = 'V') or (Acao = 'A') or (Acao = 'T') then
    begin
      // Mudar Orçamento para caixa que está fechando
      if (Acao = 'A') and (DMOrcamento.fdqryTB_ORCAMENTOORC_STATUS.AsString = 'F') then
      begin
        if not(DMOrcamento.fdqryTB_ORCAMENTO.State in [dsInsert, dsEdit]) then
          DMOrcamento.fdqryTB_ORCAMENTO.Edit;

        DMOrcamento.fdqryTB_ORCAMENTOORC_ECF.AsInteger := DMOrcamento.fdqryTB_ECFECF_ID.AsInteger;
      end;

      //buscar se o orçamento não possui itens
      if (Acao <> 'T') then
      begin
        if not(DMOrcamento.fdqryTB_ECFECF_ORCAMENTO_VENDA_CONTINUA.AsString = 'C') then
        begin
          if not(DMOrcamento.fdqryTB_ECFECF_CANCELAR_SEM_ITEM.AsString = 'N') then
          begin
            if (OrcamentoSemItens(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger)) then
            begin
              if not(DMOrcamento.fdqryTB_ORCAMENTO.State in [dsInsert, dsEdit]) then
                DMOrcamento.fdqryTB_ORCAMENTO.Edit;
              DMOrcamento.fdqryTB_ORCAMENTOORC_STATUS.AsString := 'C';
              DMOrcamento.fdqryTB_ORCAMENTOORC_STATUS_DELIVERY.AsString := 'C';
            end;
          end
        end
        else
        begin
          if ((Acao = 'I') and not(pSair = False)) then
          begin
            UClassRecebimento.ExcluirRecebimentosGerados('ORCAMENTO', DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger, DMOrcamento.fdtrnsOrcamento);
            UClassChequeRecebido.ExcluirChequesGerados('ORCAMENTO', DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger, DMOrcamento.fdtrnsOrcamento);
            UClassOrcamento.CancelarMovimentacaoEstoque(Acao);

            if not(DMOrcamento.fdqryTB_ORCAMENTO.State in [dsInsert, dsEdit]) then
              DMOrcamento.fdqryTB_ORCAMENTO.Edit;
            DMOrcamento.fdqryTB_ORCAMENTOORC_STATUS.AsString := 'C';
            DMOrcamento.fdqryTB_ORCAMENTOORC_STATUS_DELIVERY.AsString := 'C';
          end;
        end;
      end;

      //Calcular comissão
      if (Acao = 'I') or (Acao = 'A') then
        UClassOrcamento.CalculaComissao(vIdOrcamento);

      if (DMOrcamento.fdqryTB_ORCAMENTO.State in [dsEdit, dsInsert]) then
        DMOrcamento.fdqryTB_ORCAMENTO.Post;

      if (DMOrcamento.fdqryTB_NOTA_SERIE_D.State in [dsEdit, dsInsert]) then
        DMOrcamento.fdqryTB_NOTA_SERIE_D.Post;

      if (Acao = 'I') or (Acao = 'A')then
      begin
        //if (DMOrcamento.fdqryTB_ECFECF_RESTAURANTE.AsString = 'S') then
          UclassOrcamento.AlterarStatusControle(vIdOrcamento);

        //Aqui eu verifico se pode imprimir sem forma de pagamento
        //alterado dia 26/01/2022
        if ((DMOrcamento.fdqryTB_ECFECF_IMPRIMIR_SEM_PAGAMENTO.AsString = 'S') and
           (DMOrcamento.fdqryTB_ORCAMENTOORC_STATUS.AsString = 'D'))
        then
        begin
          try
            UClassOrcamento.LeConfiguracaoOrcamento;

            if (Acao = 'I') then
              UclassOrcamento.AbrirGaveta;
          except
            //deu erro de impressora
          end;

          if (Acao <> 'V') then
          begin
            if not(OrcamentoSemItens(vIdOrcamento)) then
              UClassOrcamento.ImprimirTicketOrcamento(vIdOrcamento,
                                                      False,
                                                      0,
                                                      vCliente);
          end;
        end
        else
        begin
          if (DMOrcamento.fdqryTB_ECFECF_PRE_VENDA.AsString <> 'D') then
          begin
            try
              UClassOrcamento.LeConfiguracaoOrcamento;

              if ((Acao = 'I') and pAbrirGaveta) then
                UclassOrcamento.AbrirGaveta;
            except
              //deu erro de impressora
            end;

            if (Acao <> 'V') then
            begin
              //Quando for condicional
              if ((DMOrcamento.fdqryTB_ORCAMENTOORC_STATUS.AsString = 'D') and
                  (DMOrcamento.fdqryTB_ORCAMENTOORC_DT_FATURAMENTO.AsDateTime = getDate))
              then
              begin
                UClassOrcamento.ImprimirTicketOrcamento(vIdOrcamento, False, 0, vCliente);
              end
              else
              if (DMOrcamento.fdqryTB_ORCAMENTOORC_STATUS.AsString <> 'D') then
              begin
                if not(frmManAlteraStatusDelivery = nil) then
                begin
                  if (OrcamentoSemItens(vIdOrcamento)) then
                    UClassOrcamento.ImprimirTicketOrcamento(vIdOrcamento, False, 0, vCliente);

                    //Imprimo no local de preparo
                    if (DMOrcamento.fdqryTB_ECFECF_IMPRIMIR_COZINHA.AsString = 'S') then
                      UClassOrcamento.ImprimirLocalPreparo(vIdOrcamento);
                end
                else
                begin
                  if (OrcamentoSemItens(vIdOrcamento) = False) then
                  begin
                    UClassOrcamento.ImprimirTicketOrcamento(vIdOrcamento, False, 0, vCliente);

                    //Imprimo no local de preparo
                    if (DMOrcamento.fdqryTB_ECFECF_IMPRIMIR_COZINHA.AsString = 'S') then
                      UClassOrcamento.ImprimirLocalPreparo(vIdOrcamento);
                  end;
                end;
              end
              else
              if ((DMOrcamento.fdqryTB_ORCAMENTOORC_STATUS.AsString = 'D') and
                 (DMOrcamento.fdqryTB_ECFECF_IMPRIMIR_COZINHA.AsString = 'S'))
              then
              begin
                if (OrcamentoSemItens(vIdOrcamento) = False) then
                begin
                  UClassOrcamento.ImprimirTicketOrcamento(vIdOrcamento, False, 0, vCliente);
                  UClassOrcamento.ImprimirLocalPreparo(vIdOrcamento);
                end;
              end;
            end;
          end;
        end;
      end;
    end
    else
    if (Acao = 'C') then
    begin
      // Excluir Pedido de venda
      if (DMOrcamento.fdqryTB_ECFECF_HABILITAR_CANCELAR_FAT.AsString = 'S') then
      begin
        if (DMOrcamento.fdqryTB_ORCAMENTOORC_STATUS.AsString = 'F') then
        begin
          // Excluir Recebimentos Gerados para Gerar novamente
          UClassOrcamento.ExcluirOrcamentoParcelas(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger);
          UClassRecebimento.ExcluirRecebimentosGerados('ORCAMENTO', DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger, DMOrcamento.fdtrnsOrcamento);
          UClassChequeRecebido.ExcluirChequesGerados('ORCAMENTO', DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger, DMOrcamento.fdtrnsOrcamento);

          DMOrcamento.fdqryTB_ORCAMENTO.Edit;
            DMOrcamento.fdqryTB_ORCAMENTOORC_STATUS.AsString := 'D';
            DMOrcamento.fdqryTB_ORCAMENTOORC_NR_NF.AsString := EmptyStr;
            DMOrcamento.fdqryTB_ORCAMENTOORC_NF_DATA.AsString := EmptyStr;
          DMOrcamento.fdqryTB_ORCAMENTO.Post;
        end
        else
        begin
          // Excluir Recebimentos Gerados para Gerar novamente
          UClassRecebimento.ExcluirRecebimentosGerados('ORCAMENTO', DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger, DMOrcamento.fdtrnsOrcamento);
          UClassChequeRecebido.ExcluirChequesGerados('ORCAMENTO', DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger, DMOrcamento.fdtrnsOrcamento);
          UClassOrcamento.CancelarMovimentacaoEstoque(Acao);

          DMOrcamento.fdqryTB_ORCAMENTO.Edit;
            DMOrcamento.fdqryTB_ORCAMENTOORC_STATUS.AsString := 'C';
            DMOrcamento.fdqryTB_ORCAMENTOORC_STATUS_DELIVERY.AsString := 'C';
            DMOrcamento.fdqryTB_ORCAMENTOORC_NR_NF.AsString := EmptyStr;
            DMOrcamento.fdqryTB_ORCAMENTOORC_NF_DATA.AsString := EmptyStr;
          DMOrcamento.fdqryTB_ORCAMENTO.Post;
        end;
      end
      else
      begin
        // Excluir Recebimentos Gerados para Gerar novamente
        UClassRecebimento.ExcluirRecebimentosGerados('ORCAMENTO', DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger, DMOrcamento.fdtrnsOrcamento);
        UClassChequeRecebido.ExcluirChequesGerados('ORCAMENTO', DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger, DMOrcamento.fdtrnsOrcamento);
        UClassOrcamento.CancelarMovimentacaoEstoque(Acao);

        DMOrcamento.fdqryTB_ORCAMENTO.Edit;
          DMOrcamento.fdqryTB_ORCAMENTOORC_STATUS.AsString := 'C';
          DMOrcamento.fdqryTB_ORCAMENTOORC_STATUS_DELIVERY.AsString := 'C';
          DMOrcamento.fdqryTB_ORCAMENTOORC_NR_NF.AsString := EmptyStr;
          DMOrcamento.fdqryTB_ORCAMENTOORC_NF_DATA.AsString := EmptyStr;
        DMOrcamento.fdqryTB_ORCAMENTO.Post;
      end;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMOrcamento.fdqryTB_ORCAMENTO;
      UClassAuditoria.AuditarQuery('TB_ORCAMENTO',
                                   'ORCAMENTO',
                                   vGrupoID,
                                   vGrupoNome,
                                   Acao,
                                   getNow,
                                   QryAnterior,
                                   QryNovo,
                                   DMOrcamento.fdtrnsOrcamento,
                                   TGlobal.GetInstance.UsuId);
    end;
    if (DMOrcamento.fdtrnsOrcamento.Active) then
      DMOrcamento.fdtrnsOrcamento.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (Acao = 'I') then
    begin
      if (not(DMOrcamento.fdqryTB_ORCAMENTO.Active)) then
        Exit;
      // Excluir Recebimentos Gerados para Gerar novamente
      UClassRecebimento.ExcluirRecebimentosGerados('ORCAMENTO', DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger, DMOrcamento.fdtrnsOrcamento);
      UClassChequeRecebido.ExcluirChequesGerados('ORCAMENTO', DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger, DMOrcamento.fdtrnsOrcamento);
      // Excluir Estoque
      UClassProduto.ExcluirMovimentacaoEstoque('ORCAMENTO', DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger, 0, DMOrcamento.fdtrnsOrcamento);
      // Excluir Pedido de venda
      UClassOrcamento.ExcluirorcamentoItem(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger, 0);
      DMOrcamento.fdqryTB_ORCAMENTO.Delete;
      if (DMOrcamento.fdtrnsOrcamento.Active) then
        DMOrcamento.fdtrnsOrcamento.Commit;
    end
    else
    begin
      if (DMOrcamento.fdqryTB_ORCAMENTO.State in [dsEdit, dsInsert]) then
        DMOrcamento.fdqryTB_ORCAMENTO.Cancel;
      if (DMOrcamento.fdqryTB_NOTA_SERIE_D.State in [dsEdit, dsInsert]) then
        DMOrcamento.fdqryTB_NOTA_SERIE_D.Cancel;
      if (DMOrcamento.fdtrnsOrcamento.Active) then
        DMOrcamento.fdtrnsOrcamento.Rollback;
    end;
  end;

  // Excluir Resgistro da tabela dos utilizados
  if (Acao = 'I') then
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('ORCAMENTO', vGrupoID);

  DMOrcamento.fdqryTB_ORCAMENTO.Close;
  DMOrcamento.fdqryTB_NOTA_SERIE_D.Close;
  UClassOrcamento.FecharQueryListaItem;
  UClassOrcamento.FecharQueryListaParcelas;
  UClassOrcamento.FecharQueryListaREcebimentos();
  UClassOrcamento.FecharQueryListaCheques();

  if (DMOrcamento.fdtrnsOrcamento.Active) then
    DMOrcamento.fdtrnsOrcamento.Commit;
end;

procedure OnCalcFields();
var
  registro, RegistroParcelas: TBookmark;
  vValorFalta, vValorTroco : Currency;
begin
  if (DMOrcamentoDescontos.fdqryLISTA_ORCAMENTO_BRINDE.Active) then
  begin
    DMOrcamento.fdqryTB_ORCAMENTOFC_TOTAL_BRINDE.AsCurrency := 0;
    registro := DMOrcamentoDescontos.fdqryLISTA_ORCAMENTO_BRINDE.GetBookmark;
    DMOrcamentoDescontos.fdqryLISTA_ORCAMENTO_BRINDE.DisableControls;
    try
      DMOrcamentoDescontos.fdqryLISTA_ORCAMENTO_BRINDE.First;
      while not(DMOrcamentoDescontos.fdqryLISTA_ORCAMENTO_BRINDE.Eof) do
      begin
        DMOrcamento.fdqryTB_ORCAMENTOFC_TOTAL_BRINDE.AsCurrency := DMOrcamento.fdqryTB_ORCAMENTOFC_TOTAL_BRINDE.AsCurrency +
                                                                   DMOrcamentoDescontos.fdqryLISTA_ORCAMENTO_BRINDEVALOR_BRINDES.AsCurrency;
        DMOrcamentoDescontos.fdqryLISTA_ORCAMENTO_BRINDE.Next;
      end;
    finally
      DMOrcamentoDescontos.fdqryLISTA_ORCAMENTO_BRINDE.EnableControls;
      if (Registro <> nil) and (DMOrcamentoDescontos.fdqryLISTA_ORCAMENTO_BRINDE.RecordCount > 0) then
      begin
        DMOrcamentoDescontos.fdqryLISTA_ORCAMENTO_BRINDE.GotoBookmark(Registro);
        DMOrcamentoDescontos.fdqryLISTA_ORCAMENTO_BRINDE.FreeBookmark(Registro);
      end;
    end;
  end;

  if (DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.Active) then
  begin
    DMOrcamento.fdqryTB_ORCAMENTOFC_NR_ITENS.AsInteger := 0;
    DMOrcamento.fdqryTB_ORCAMENTOFC_VALOR_TOTAL.AsCurrency := 0;
    DMOrcamento.fdqryTB_ORCAMENTOFC_SUB_TOTAL.AsCurrency := 0;
    DMOrcamento.fdqryTB_ORCAMENTOFC_VALOR_DESC_RAT.AsFloat := 0;
    DMOrcamento.fdqryTB_ORCAMENTOFC_VALOR_ACRES_RAT.AsFloat := 0;
    DMOrcamento.fdqryTB_ORCAMENTOFC_TOTAL_DESCONTO.AsFloat := 0;
    DMOrcamento.fdqryTB_ORCAMENTOFC_TOTAL_ACRESC.AsFloat := 0;

    registro := DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.GetBookmark;

    DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.DisableControls;
    try
      DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.First;
      while not(DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.Eof) do
      begin
        DMOrcamento.fdqryTB_ORCAMENTOFC_NR_ITENS.AsInteger := DMOrcamento.fdqryTB_ORCAMENTOFC_NR_ITENS.AsInteger + 1;

        DMOrcamento.fdqryTB_ORCAMENTOFC_SUB_TOTAL.AsCurrency := TGlobal.GetInstance.Arredondar(DMOrcamento.fdqryTB_ORCAMENTOFC_SUB_TOTAL.AsCurrency
                                                     + DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_SUB_TOTAL.AsCurrency, 2);

        DMOrcamento.fdqryTB_ORCAMENTOFC_VALOR_DESC_RAT.AsFloat := DMOrcamento.fdqryTB_ORCAMENTOFC_VALOR_DESC_RAT.AsFloat
                                                      + DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_DESCONTO_RATEADO.AsFloat;

        DMOrcamento.fdqryTB_ORCAMENTOFC_TOTAL_DESCONTO.AsFloat := DMOrcamento.fdqryTB_ORCAMENTOFC_TOTAL_DESCONTO.AsFloat
                                                      + DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_DESCONTO_RATEADO.AsFloat
                                                      + DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_VALOR_DESCONTO.AsFloat;

        DMOrcamento.fdqryTB_ORCAMENTOFC_VALOR_ACRES_RAT.AsFloat := (DMOrcamento.fdqryTB_ORCAMENTOFC_VALOR_ACRES_RAT.AsFloat
                                                        + DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_ACRESCIMO_RATEADO.AsFloat);

        DMOrcamento.fdqryTB_ORCAMENTOFC_TOTAL_ACRESC.AsFloat := TGlobal.GetInstance.Arredondar(DMOrcamento.fdqryTB_ORCAMENTOFC_TOTAL_ACRESC.AsFloat
                                                      + DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_ACRESCIMO_RATEADO.AsFloat
                                                      + DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_VALOR_ACRESCIMO.AsFloat, 2);

        DMOrcamento.fdqryTB_ORCAMENTOFC_VALOR_TOTAL.AsCurrency := DMOrcamento.fdqryTB_ORCAMENTOFC_VALOR_TOTAL.AsCurrency
                                                      + (DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_SUB_TOTAL.AsCurrency
                                                      + DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_ACRESCIMO_RATEADO.AsFloat
                                                      + DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_VALOR_ACRESCIMO.AsFloat)
                                                      - (DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_DESCONTO_RATEADO.AsFloat
                                                      +  DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_VALOR_DESCONTO.AsFloat);

        DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.Next;
      end;
    finally
      if (Registro <> nil) and (DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.RecordCount > 0) then
      begin
        DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.GotoBookmark(Registro);
        DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.FreeBookmark(Registro);
      end;
      DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.EnableControls;
    end;
  end;

  if (DMOrcamento.fdqryLISTA_ORCAMENTO_PARCELA.Active) then
  begin
    try
      // Financeiro
      DMOrcamento.fdqryTB_ORCAMENTOFC_TOTAL_PAGO.AsCurrency := 0;
      DMOrcamento.fdqryTB_ORCAMENTOFC_VALOR_TROCO.AsInteger := 0;
      vValorFalta := 0;
      vValorTroco := 0;
      registro := DMOrcamento.fdqryLISTA_ORCAMENTO_PARCELA.GetBookmark;
      DMOrcamento.fdqryLISTA_ORCAMENTO_PARCELA.DisableControls;
      DMOrcamento.fdqryLISTA_ORCAMENTO_PARCELA.First;
      while not(DMOrcamento.fdqryLISTA_ORCAMENTO_PARCELA.Eof) do
      begin
        DMOrcamento.fdqryTB_ORCAMENTOFC_TOTAL_PAGO.AsCurrency := (DMOrcamento.fdqryTB_ORCAMENTOFC_TOTAL_PAGO.AsCurrency + DMOrcamento.fdqryLISTA_ORCAMENTO_PARCELAORCP_VALOR.AsCurrency);
        DMOrcamento.fdqryLISTA_ORCAMENTO_PARCELA.Next;
      end;
      // Calcular valor faltante ou troco
      vValorFalta :=  ((DMOrcamento.fdqryTB_ORCAMENTOORC_VLR_TAXA_ENTRGA.AsCurrency +
                      DMOrcamento.fdqryTB_ORCAMENTOFC_VALOR_TOTAL.AsCurrency) -
                      (DMOrcamento.fdqryTB_ORCAMENTOFC_TOTAL_PAGO.AsCurrency +
                       DMOrcamento.fdqryTB_ORCAMENTOFC_TOTAL_BRINDE.AsCurrency));
      if (vValorFalta > 0) then
      begin
        DMOrcamento.fdqryTB_ORCAMENTOFC_VALOR_FALTA.AsCurrency := vValorFalta;
        DMOrcamento.fdqryTB_ORCAMENTOFC_VALOR_TROCO.AsCurrency := 0;
      end
      else
      begin
        DMOrcamento.fdqryTB_ORCAMENTOFC_VALOR_TROCO.AsCurrency :=  vValorFalta * -1;
        DMOrcamento.fdqryTB_ORCAMENTOFC_VALOR_FALTA.AsCurrency := 0;
      end;

    finally
      DMOrcamento.fdqryLISTA_ORCAMENTO_PARCELA.EnableControls;
      if (Registro <> nil) and (DMOrcamento.fdqryLISTA_ORCAMENTO_PARCELA.RecordCount > 0) then
      begin
        DMOrcamento.fdqryLISTA_ORCAMENTO_PARCELA.GotoBookmark(Registro);
        DMOrcamento.fdqryLISTA_ORCAMENTO_PARCELA.FreeBookmark(Registro);
      end;
    end;
  end
  else
  begin
    // Calcular valor faltante ou troco
    vValorFalta :=  ((DMOrcamento.fdqryTB_ORCAMENTOORC_VLR_TAXA_ENTRGA.AsCurrency +
                      DMOrcamento.fdqryTB_ORCAMENTOFC_VALOR_TOTAL.AsCurrency) -
                     (DMOrcamento.fdqryTB_ORCAMENTOFC_TOTAL_PAGO.AsCurrency +
                      DMOrcamento.fdqryTB_ORCAMENTOFC_TOTAL_BRINDE.AsCurrency));

    if (vValorFalta > 0) then
    begin
      DMOrcamento.fdqryTB_ORCAMENTOFC_VALOR_FALTA.AsCurrency := vValorFalta;
      DMOrcamento.fdqryTB_ORCAMENTOFC_VALOR_TROCO.AsCurrency := 0;
    end
    else
    begin
      DMOrcamento.fdqryTB_ORCAMENTOFC_VALOR_TROCO.AsCurrency :=  vValorFalta * -1;
      DMOrcamento.fdqryTB_ORCAMENTOFC_VALOR_FALTA.AsCurrency := 0;
    end;
  end;

  if (DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEM.Active) then
  begin
    DMOrcamento.fdqryTB_ORCAMENTOFC_TOTAL_EXPORTADO.AsCurrency := 0;
    DMOrcamento.fdqryTB_ORCAMENTOFC_QTDE_ITENS_EXPORTAR.AsInteger := 0;
    registro := DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEM.GetBookmark;
    DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEM.DisableControls;
    try
      DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEM.First;
      while not(DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEM.Eof) do
      begin
        if (DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEMORCI_IMPORTAR.AsString = 'S') then
        begin
          DMOrcamento.fdqryTB_ORCAMENTOFC_TOTAL_EXPORTADO.AsCurrency := DMOrcamento.fdqryTB_ORCAMENTOFC_TOTAL_EXPORTADO.AsCurrency + DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEMORCI_VALOR_TOTAL.AsCurrency;
          DMOrcamento.fdqryTB_ORCAMENTOFC_QTDE_ITENS_EXPORTAR.AsInteger := DMOrcamento.fdqryTB_ORCAMENTOFC_QTDE_ITENS_EXPORTAR.AsInteger + 1;
        end;
        DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEM.Next;
      end;
    finally
      DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEM.EnableControls;
      if (Registro <> nil) and (DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEM.RecordCount > 0) then
      begin
        DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEM.GotoBookmark(Registro);
        DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEM.FreeBookmark(Registro);
      end;
    end;
  end;
end;

procedure CalcularOrcamento();
begin
  // Calcular Valor total do orcamento.
  UClassOrcamento.OnCalcFields();

  // Total
  DMOrcamento.fdqryTB_ORCAMENTOORC_DESCONTO_VALOR.AsCurrency  := DMOrcamento.fdqryTB_ORCAMENTOFC_TOTAL_DESCONTO.AsCurrency;
  DMOrcamento.fdqryTB_ORCAMENTOORC_ACRESCIMO_VALOR.AsCurrency  := DMOrcamento.fdqryTB_ORCAMENTOFC_TOTAL_ACRESC.AsCurrency;
  DMOrcamento.fdqryTB_ORCAMENTOORC_SUB_TOTAL.AsCurrency       := DMOrcamento.fdqryTB_ORCAMENTOFC_SUB_TOTAL.AsCurrency;
  DMOrcamento.fdqryTB_ORCAMENTOORC_NR_ITENS.AsInteger         := DMOrcamento.fdqryTB_ORCAMENTOFC_NR_ITENS.AsInteger;
  DMOrcamento.fdqryTB_ORCAMENTOORC_TOTAL_BRINDE.AsCurrency    := DMOrcamento.fdqryTB_ORCAMENTOFC_TOTAL_BRINDE.AsCurrency;
  DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_TOTAL.AsCurrency     := ((DMOrcamento.fdqryTB_ORCAMENTOFC_VALOR_TOTAL.AsCurrency +
                                                                 DMOrcamento.fdqryTB_ORCAMENTOORC_VLR_TAXA_ENTRGA.AsCurrency));
  DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_PAGO.AsCurrency      := TGlobal.GetInstance.Arredondar(DMOrcamento.fdqryTB_ORCAMENTOFC_TOTAL_PAGO.AsCurrency, 2);
  DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_TROCO.AsCurrency     := TGlobal.GetInstance.Arredondar(DMOrcamento.fdqryTB_ORCAMENTOFC_VALOR_TROCO.AsCurrency, 2);
end;

procedure CarregarConfiguracaoECF(pDelivery: Boolean = False);
var
  vArquivoINI: TIniFile;
  vCaminhoINI: string;
  vECF, vSerieNFCe: Integer;
begin

  if (pDelivery = True) then
    vCaminhoINI := ExtractFilePath(Application.ExeName) + 'ECF\' + TGlobal.GetInstance.EmpCnpj + '\ConfiguraDEL.Ini'
  else
    vCaminhoINI := ExtractFilePath(Application.ExeName) + 'ECF\' + TGlobal.GetInstance.EmpCnpj + '\ConfiguraORC.Ini';

  if not FileExists(vCaminhoINI) then
    Exit;
  vArquivoINI := TIniFile.Create(vCaminhoINI);
  try
    vECF := vArquivoINI.ReadInteger ('ECF', 'Ecf_ID', vECF);
    vSerieNFCe := vArquivoINI.ReadInteger ('NFCE', 'Serie', vSerieNFCe);
    UClassOrcamento.AbrirQueryECF(vECF);

    if not(DMOrcamento.fdqryTB_ECFECF_ID.AsInteger > 0) then
    begin
      UClassOrcamento.FecharQueryECF;
      Exit;
    end;

    TGlobal.GetInstance.EmpNFCeSerie := vSerieNFCe;

    UClassOrcamento.CarregarConfiguracaoBalanca();

    //Bordero Recebimento
    UClassBorderoRecebimento.AbrirQueryConf;

  finally
    FreeAndNil(vArquivoINI);
  end;
end;

procedure CarregarConfiguracaoBalanca();
begin
  {Se houver conexão aberta, Fecha a conexão}
  if (DMOrcamento.ECFBuscaPeso.Ativo) then
    DMOrcamento.ECFBuscaPeso.Desativar;
  {Configura porta
   de comunicação}
  if (DMOrcamento.fdqryTB_ECFECF_BAL_MODELO.AsInteger > 0) then
  begin
    DMOrcamento.ECFBuscaPeso.Modelo           := TACBrBALModelo(DMOrcamento.fdqryTB_ECFECF_BAL_MODELO.AsInteger);
    DMOrcamento.ECFBuscaPeso.Device.Data      := DMOrcamento.fdqryTB_ECFECF_BAL_DATA.AsInteger;
    DMOrcamento.ECFBuscaPeso.Device.Baud      := DMOrcamento.fdqryTB_ECFECF_BAL_VELOCIDADE.AsInteger;
    DMOrcamento.ECFBuscaPeso.Device.Porta     := DMOrcamento.fdqryTB_ECFECF_BAL_PORTA.AsString;
    DMOrcamento.ECFBuscaPeso.MonitorarBalanca := (DMOrcamento.fdqryTB_ECFECF_BAL_MONITORAR.AsString = 'S');
  end;
end;

procedure AbrirQueryECF(pECF: Integer);
begin
  DMOrcamento.fdqryTB_ECF.Close;
  DMOrcamento.fdqryTB_ECF.ParamByName('ecf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrcamento.fdqryTB_ECF.ParamByName('ecf_id').AsInteger := pECF;
  DMOrcamento.fdqryTB_ECF.Open();
end;

procedure FecharQueryECF();
begin
  DMOrcamento.fdqryTB_ECF.Close;
end;

procedure MudarStatusOrcamento(pStatus: String);
begin
  if not(DMOrcamento.fdqryTB_ORCAMENTO.State in [dsInsert, dsEdit]) then
    DMOrcamento.fdqryTB_ORCAMENTO.Edit;

  DMOrcamento.fdqryTB_ORCAMENTOORC_STATUS.AsString := pStatus;
  // 5 - Aplicar um commit não cíclico
  DMOrcamento.fdqryTB_ORCAMENTO.Post;
  if (DMOrcamento.fdtrnsOrcamento.Active) then
    DMOrcamento.fdtrnsOrcamento.CommitRetaining;
  // Voltar query para Edição
  DMOrcamento.fdqryTB_ORCAMENTO.Edit;
end;

function RetornarValorAplicarDesc(pOrcamento: Integer): Currency;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select coalesce(sum(tb_orcamento_item.orci_valor_total), 0) as valor_total                 ');
    Query.SQL.Add(' from tb_orcamento_item                                                                     ');
    Query.SQL.Add('    left outer join tb_produto on (tb_orcamento_item.orci_empresa = tb_produto.prd_empresa) ');
    Query.SQL.Add('                              and (tb_orcamento_item.orci_produto = tb_produto.prd_id)      ');
    Query.SQL.Add(' where                                                                                      ');
    Query.SQL.Add('       (tb_orcamento_item.orci_empresa = :orci_empresa)                                     ');
    Query.SQL.Add('    and                                                                                     ');
    Query.SQL.Add('       (tb_orcamento_item.orci_orcamento = :orci_orcamento)                                 ');
    Query.SQL.Add('    and                                                                                     ');
    Query.SQL.Add('    (                                                                                       ');
    Query.SQL.Add('       (tb_orcamento_item.orci_status = ''A'')                                              ');
    // PREÇO ALTERADO TB APLICA DESCONTO
    Query.SQL.Add('      or (tb_orcamento_item.orci_status = ''L'')                                            ');

    Query.SQL.Add('    )                                                                                       ');
    Query.ParamByName('orci_empresa').AsInteger   := TGlobal.GetInstance.EmpId;
    Query.ParamByName('orci_orcamento').AsInteger := pOrcamento;
    Query.Open;
    Result :=  TGlobal.GetInstance.Arredondar(Query.FieldByName('valor_total').AsCurrency, 2);
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AcrescimoDescontoOrcamento(pAcresDesc, pIndicador: string; pValor: Currency);
begin
  // Toda vez antes de Calcular Desconto e acrescimodeve calcular primeiro com ZERO para zerar os descontos
  UClassorcamento.RateiaDescontoItem(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger, 0);
  UClassorcamento.RateiaAcrescimoItem(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger, 0);
  DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.Refresh;

  DMOrcamento.fdqryTB_ORCAMENTOORC_INDICADOR_ACRESCIMO.Clear;
  DMOrcamento.fdqryTB_ORCAMENTOORC_INDICADOR_DESCONTO.Clear;
  DMOrcamento.fdqryTB_ORCAMENTOORC_ACRESCIMO_VALOR.AsCurrency := 0;
  DMOrcamento.fdqryTB_ORCAMENTOORC_DESCONTO_VALOR.AsCurrency := 0;
  UClassOrcamento.CalcularOrcamento;

  if (pAcresDesc = 'A') then
  begin
    DMOrcamento.fdqryTB_ORCAMENTOORC_INDICADOR_ACRESCIMO.AsString := pIndicador;
    DMOrcamento.fdqryTB_ORCAMENTOORC_ACRESCIMO_VALOR.AsCurrency := TGlobal.GetInstance.Arredondar(pValor, 2);
    UclassOrcamento.CalcularAcrescimoTotalOrcamento(pIndicador, pValor);
  end
  else
  if (pAcresDesc = 'D') then
  begin
    DMOrcamento.fdqryTB_ORCAMENTOORC_INDICADOR_DESCONTO.AsString := pIndicador;
    if (pIndicador = '%') then
      DMOrcamento.fdqryTB_ORCAMENTOORC_DESCONTO_VALOR.AsCurrency := TGlobal.GetInstance.Arredondar((RetornarValorAplicarDesc(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger) * pValor / 100), 2)
    else
      DMOrcamento.fdqryTB_ORCAMENTOORC_DESCONTO_VALOR.AsCurrency := TGlobal.GetInstance.Arredondar(pValor, 2);

    UclassOrcamento.CalcularDescontoTotalOrcamento(pIndicador, pValor);
  end;

  UClassOrcamento.CalcularOrcamento;
end;

procedure CalcularDescontoTotalOrcamento(pTipo: string; pValor: Currency);
var
  vPorcentagem: Currency; // guarda desconto em porcentagem para aplicar nos itens
  vValorDesconto: Currency; // Armazenar Valor total de desconto que deve ser aplicado;
  vValorDiferencaDesconto: Currency; //Vai receber a diferença entre o desconto digitado e o que o sistema calculou

  procedure AplicarDiferencaDesconto(pValorDesc: Currency);
  var
    Query: TFDQuery;
  begin
    // Calcular Itens
    Query := TFDQuery.Create(nil);
    try
      Query.Connection := DMBase.fdconBase;
      Query.Transaction := DMOrcamento.fdtrnsOrcamento;
      // Exclui todos os itens
      Query.Close;
      Query.SQL.Clear;

      Query.SQL.Add('  update tb_orcamento_item set                                                                                                 ');
      Query.SQL.Add('    tb_orcamento_item.orci_desconto_rateado = (coalesce(tb_orcamento_item.orci_desconto_rateado,0) + :Valor),                  ');
      Query.SQL.Add('    tb_orcamento_item.orci_valor_total = (tb_orcamento_item.orci_valor_total - :Valor)                                         ');
      Query.SQL.Add('  where                                                                                                                        ');
      Query.SQL.Add('       (tb_orcamento_item.orci_empresa = :orci_empresa) and                                                                    ');
      Query.SQL.Add('       (tb_orcamento_item.orci_orcamento = :orci_orcamento) and                                                                ');
      Query.SQL.Add('       (tb_orcamento_item.orci_sequencial in (select first 1 MAIOR_ITEM.orci_sequencial FROM tb_orcamento_item as MAIOR_ITEM      ');
      Query.SQL.Add('                                                where                                                                          ');
      Query.SQL.Add('                                                  (MAIOR_ITEM.ORCI_EMPRESA = :ORCI_EMPRESA) and                                ');
      Query.SQL.Add('                                                  (MAIOR_ITEM.ORCI_ORCAMENTO = :ORCI_ORCAMENTO) and                            ');
      Query.SQL.Add('                                                  (                                                                            ');
      Query.SQL.Add('                                                   (MAIOR_ITEM.ORCI_STATUS = ''A'')                                            ');
      // PREÇO ALTERADO TB APLICA DESCONTO
      Query.SQL.Add('                                                   OR (MAIOR_ITEM.ORCI_STATUS = ''L'')                                      ');

      Query.SQL.Add('                                                  )                                                                            ');
      Query.SQL.Add('                                                   order by MAIOR_ITEM.orci_sub_total desc ))    ');

      Query.ParamByName('Valor').AsCurrency         := pValorDesc;
      Query.ParamByName('ORCI_EMPRESA').AsInteger   := TGlobal.GetInstance.EmpId;
      Query.ParamByName('ORCI_ORCAMENTO').AsInteger := DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger;
      Query.ExecSQL;
      Query.Close;
    finally
      FreeAndNil(Query);
    end;
  end;
begin
  if (pTipo = '$') then
  begin
     // Encontrar porcentagem equivalente ao valor de desconto informado
     // pValor esta para PorcentagemDescnonto assim como TotalOrcamento  esta para  100%
     vPorcentagem := ((pValor * 100) / (RetornarValorAplicarDesc(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger)));
     vValorDesconto := pValor;
  end
  else
  if (pTipo = '%') then
  begin
    vPorcentagem := pValor;
    // Calcular Valor de desconto = Valor Total do orçamento - Desconto dos itens - Valor que deve ser gravado
    vValorDesconto := TGlobal.GetInstance.Arredondar(((RetornarValorAplicarDesc(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger)) * pValor) / 100, 2);
  end
  else
  if (pTipo = 'T') then
  begin
    // Calcular Valor de desconto = Valor Total do orçamento - Desconto dos itens - Valor que deve ser gravado
    vValorDesconto := DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_TOTAL.AsCurrency  - pValor;
    // Encontrar porcentagem equivalente ao valor de desconto informado
    // pValor       esta para  PorcentagemDescnonto  assim como
    // TotalOrçamento  esta para  100%
     vPorcentagem := ((vValorDesconto * 100) / (RetornarValorAplicarDesc(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger)));
  end;

  // Calcular Total Orçamento
  UClassOrcamento.RateiaDescontoItem(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger, vPorcentagem);
  DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.Refresh;
  UClassOrcamento.CalcularOrcamento;

  vValorDiferencaDesconto := 0;
  // Se desconto em valor e não deu o valor esperado calcula a diferença e coloca no item de maior valor
  if (pTipo = '$') or (pTipo = '%') then
  begin
    // Diferenca é Desconto Desejável do Desconto total que foi calculado pelo sistema
    vValorDiferencaDesconto := (vValorDesconto - DMOrcamento.fdqryTB_ORCAMENTOFC_VALOR_DESC_RAT.AsCurrency);
  end;
  // Se a diferença for maior que zero soma no desconto do maior item
  if (vValorDiferencaDesconto <> 0) then
  begin
    AplicarDiferencaDesconto(vValorDiferencaDesconto);
    DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.Refresh;
    UClassOrcamento.CalcularOrcamento;
  end;
end;

procedure CalcularAcrescimoTotalOrcamento(pTipo: string; pValor: Currency);
var
  vPorcentagem: Currency;
  vValorAcrescimo: Currency;
  vValorDiferenca: Currency;
  procedure AplicarDiferencaAcrescimo(pValorAcresc: Currency);
  var
    Query: TFDQuery;
  begin
    // Calcular Itens
    Query := TFDQuery.Create(nil);
    try
      Query.Connection := DMBase.fdconBase;
      Query.Transaction := DMOrcamento.fdtrnsOrcamento;
      // Exclui todos os itens
      Query.Close;
      Query.SQL.Clear;

      Query.SQL.Add('  update tb_orcamento_item set                                                                                                 ');
      Query.SQL.Add('    tb_orcamento_item.orci_acrescimo_rateado = (coalesce(tb_orcamento_item.orci_acrescimo_rateado,0) + :Valor),                  ');
      Query.SQL.Add('    tb_orcamento_item.orci_valor_total = (tb_orcamento_item.orci_valor_total + :Valor)                                         ');
      Query.SQL.Add('  where                                                                                                                        ');
      Query.SQL.Add('       (tb_orcamento_item.orci_empresa = :orci_empresa) and                                                                    ');
      Query.SQL.Add('       (tb_orcamento_item.orci_orcamento = :orci_orcamento) and                                                                ');
      Query.SQL.Add('       (tb_orcamento_item.orci_sequencial in (select first 1 MAIOR_ITEM.orci_sequencial FROM tb_orcamento_item as MAIOR_ITEM      ');
      Query.SQL.Add('                                                where                                                                          ');
      Query.SQL.Add('                                                  (MAIOR_ITEM.ORCI_EMPRESA = :ORCI_EMPRESA) and                                ');
      Query.SQL.Add('                                                  (MAIOR_ITEM.ORCI_ORCAMENTO = :ORCI_ORCAMENTO) and                            ');
      Query.SQL.Add('                                                  (                                                                            ');
      Query.SQL.Add('                                                   (MAIOR_ITEM.ORCI_STATUS = ''A'')                                           ');
      // PREÇO ALTERADO TB APLICA DESCONTO
      Query.SQL.Add('                                                   OR (MAIOR_ITEM.ORCI_STATUS = ''L'')                                      ');

      Query.SQL.Add('                                                  )                                                                            ');
      Query.SQL.Add('                                                   order by MAIOR_ITEM.orci_sub_total  ))    ');

      Query.ParamByName('Valor').AsCurrency         := pValorAcresc;
      Query.ParamByName('ORCI_EMPRESA').AsInteger   := TGlobal.GetInstance.EmpId;
      Query.ParamByName('ORCI_ORCAMENTO').AsInteger := DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger;
      Query.ExecSQL;
      Query.Close;
    finally
      FreeAndNil(Query);
    end;
  end;
begin
  if (pTipo = '$') then
  begin
    // Encontrar porcentagem equivalente ao valor de Acrescimo informado
     vPorcentagem := ((pValor * 100) / (DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_TOTAL.AsCurrency));
     vValorAcrescimo := pValor;
  end
  else
  if (pTipo = '%') then
  begin
    vPorcentagem := pValor;
    vValorAcrescimo := (DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_TOTAL.AsCurrency * vPorcentagem / 100);
  end
  else
  if (pTipo = 'T') then
  begin
    vValorAcrescimo := pValor - DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_TOTAL.AsCurrency;
    vPorcentagem := ((vValorAcrescimo * 100) / DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_TOTAL.AsCurrency);
  end;
  // Calcular Total Orçamento
  UClassOrcamento.RateiaAcrescimoItem(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger, vPorcentagem);
  DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.Refresh;
  UClassOrcamento.CalcularOrcamento;

  vValorDiferenca := 0;
  // Se desconto em valor e não deu o valor esperado calcula a diferença e coloca no item de maior valor
  if (pTipo = '$') or (pTipo = '%') then
  begin
    // Diferenca é Desconto Desejável do Desconto total que foi calculado pelo sistema
    vValorDiferenca := (vValorAcrescimo - DMOrcamento.fdqryTB_ORCAMENTOFC_VALOR_ACRES_RAT.AsCurrency);
  end;
  // Se a diferença for maior que zero soma no desconto do maior item
  if (vValorDiferenca <> 0) then
  begin
    AplicarDiferencaAcrescimo(vValorDiferenca);
    DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.Refresh;
    UClassOrcamento.CalcularOrcamento;
  end;
end;

procedure RateiaDescontoItem(pOrcamento: Integer; pValor : Currency);
var
  QueryRateio: TFDQuery;
begin
  QueryRateio := TFDQuery.Create(nil);
  try
    QueryRateio.Connection := DMBase.fdconBase;
    QueryRateio.Transaction := DMOrcamento.fdtrnsOrcamento;
    QueryRateio.Close;
    QueryRateio.SQL.Clear;
    QueryRateio.SQL.Add('  update tb_orcamento_item set                                                                                                                                                                               ');
    QueryRateio.SQL.Add('  tb_orcamento_item.orci_desconto_rateado = round(((tb_orcamento_item.orci_sub_total - tb_orcamento_item.orci_valor_desconto + tb_orcamento_item.orci_valor_acrescimo) * cast(:Desc as numeric(15, 4))), 2), ');
    QueryRateio.SQL.Add('  tb_orcamento_item.orci_valor_total = ((tb_orcamento_item.orci_sub_total - tb_orcamento_item.orci_valor_desconto + tb_orcamento_item.orci_valor_acrescimo) -                                                ');
    QueryRateio.SQL.Add('                                          round(((tb_orcamento_item.orci_sub_total - tb_orcamento_item.orci_valor_desconto + tb_orcamento_item.orci_valor_acrescimo) *  cast(:Desc as numeric(15, 4))), 2))  ');
    QueryRateio.SQL.Add('  where                                                                                                                                                                                                      ');
    QueryRateio.SQL.Add('    (tb_orcamento_item.orci_empresa = :orci_empresa)                                                                                                                                                         ');
    QueryRateio.SQL.Add('  and                                                                                                                                                                                                        ');
    QueryRateio.SQL.Add('    (tb_orcamento_item.orci_orcamento = :orci_orcamento)                                                                                                                                                     ');
    QueryRateio.SQL.Add('  and                                                                                                                                                                                                        ');
    QueryRateio.SQL.Add('  (                                                                                                                                                                                                          ');
    QueryRateio.SQL.Add('    (tb_orcamento_item.orci_status = ''A'')                                                                                                                                                                  ');
    // PREÇO ALTERADO TB APLICA DESCONTO
    QueryRateio.SQL.Add('   or (tb_orcamento_item.orci_status = ''L'')                                                                                                                                                              ');

    QueryRateio.SQL.Add('  )                                                                                                                                                                                                          ');
    QueryRateio.ParamByName('Desc').AsCurrency          := (pValor / 100);
    QueryRateio.ParamByName('ORCI_EMPRESA').AsInteger   := TGlobal.GetInstance.EmpId;
    QueryRateio.ParamByName('ORCI_ORCAMENTO').AsInteger := pOrcamento;
    QueryRateio.ExecSQL;
  finally
    if (DMOrcamento.fdtrnsOrcamento.Active) then
      DMOrcamento.fdtrnsOrcamento.CommitRetaining;

    QueryRateio.Close;
    FreeAndNil(QueryRateio);
  end;
end;

procedure RateiaAcrescimoItem(pOrcamento: Integer; pValor : Currency);
var
  QueryRateio: TFDQuery;
begin
  QueryRateio := TFDQuery.Create(nil);
  try
    QueryRateio.Connection := DMBase.fdconBase;
    QueryRateio.Transaction := DMOrcamento.fdtrnsOrcamento;
    QueryRateio.Close;
    QueryRateio.SQL.Clear;
    QueryRateio.SQL.Add('  update tb_orcamento_item set                                                                                                                                                                               ');
    QueryRateio.SQL.Add('  tb_orcamento_item.orci_acrescimo_rateado = round(((tb_orcamento_item.orci_sub_total - tb_orcamento_item.orci_valor_desconto + tb_orcamento_item.orci_valor_acrescimo) * cast(:Acres as numeric(15, 4))), 2), ');
    QueryRateio.SQL.Add('  tb_orcamento_item.orci_valor_total = ((tb_orcamento_item.orci_sub_total - tb_orcamento_item.orci_valor_desconto + tb_orcamento_item.orci_valor_acrescimo) +                                                ');
    QueryRateio.SQL.Add('                                          round(((tb_orcamento_item.orci_sub_total - tb_orcamento_item.orci_valor_desconto + tb_orcamento_item.orci_valor_acrescimo) *  cast(:Acres as numeric(15, 4))), 2))  ');
    QueryRateio.SQL.Add('  where                                                                                                                                                                                                      ');
    QueryRateio.SQL.Add('    (tb_orcamento_item.orci_empresa = :orci_empresa)                                                                                                                                                         ');
    QueryRateio.SQL.Add('  and                                                                                                                                                                                                        ');
    QueryRateio.SQL.Add('    (tb_orcamento_item.orci_orcamento = :orci_orcamento)                                                                                                                                                     ');
//    QueryRateio.SQL.Add('  and                                                                                                                                                                                                        ');
//    QueryRateio.SQL.Add('  (                                                                                                                                                                                                          ');
//    QueryRateio.SQL.Add('    (tb_orcamento_item.orci_status = ''A'')                                                                                                                                                                  ');
//    // PREÇO ALTERADO TB APLICA DESCONTO
//    QueryRateio.SQL.Add('   or (tb_orcamento_item.orci_status = ''L'')                                                                                                                                                              ');
//
//    QueryRateio.SQL.Add('  )                                                                                                                                                                                                          ');
    QueryRateio.ParamByName('Acres').AsCurrency          := (pValor / 100);
    QueryRateio.ParamByName('ORCI_EMPRESA').AsInteger   := TGlobal.GetInstance.EmpId;
    QueryRateio.ParamByName('ORCI_ORCAMENTO').AsInteger := pOrcamento;
    QueryRateio.ExecSQL;
  finally
    if (DMOrcamento.fdtrnsOrcamento.Active) then
      DMOrcamento.fdtrnsOrcamento.CommitRetaining;

    QueryRateio.Close;
    FreeAndNil(QueryRateio);
  end;
end;

procedure IncluirSuprimentoSagria(pECF: Integer; pTipo, pEspecieMoeda, pObservacao: string; pValor: Currency; pCaixa, pContaCaixa: integer);
var
  Query: TFDQuery;
  vId: Integer;
  ParametroAbertura: TParametro;
  vobjCaixa: TCaixa;
  vValorSaldo: Currency;
begin
  vValorSaldo := 0;

  if (DMFechamentoCaixa.fdqryTB_FX_CX_CONFIGFCG_CAIXA_FILIAL.AsString = 'S') then
  begin
    vobjCaixa := UClassCaixa.RetornaDadosCaixa(pCaixa);

    try
      if (vobjCaixa.PCaxId > 0) then
        vValorSaldo := vobjCaixa.PCaxSaldo;
    finally
      FreeAndNil(vobjCaixa);
    end;
  end;

  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' insert into TB_ORCAMENTO_SAN_SUP (ORCS_EMPRESA,           ');
    Query.SQL.Add('                                    ORCS_ECF,              ');
    Query.SQL.Add('                                    ORCS_ID,               ');
    Query.SQL.Add('                                    ORCS_TIPO,             ');
    Query.SQL.Add('                                    ORCS_DT_EMISSAO,       ');
    Query.SQL.Add('                                    ORCS_DT_LANCAMENTO,    ');
    Query.SQL.Add('                                    ORCS_ESPECIE_MOEDA,    ');
    Query.SQL.Add('                                    ORCS_VALOR,            ');
    Query.SQL.Add('                                    ORCS_USUARIO,          ');
    Query.SQL.Add('                                    ORCS_OBS,              ');
    Query.SQL.Add('                                    ORCS_CAIXA,            ');
    Query.SQL.Add('                                    ORCS_STATUS)           ');
    Query.SQL.Add('                           values (:ORCS_EMPRESA,          ');
    Query.SQL.Add('                                   :ORCS_ECF,              ');
    Query.SQL.Add('                                   :ORCS_ID,               ');
    Query.SQL.Add('                                   :ORCS_TIPO,             ');
    Query.SQL.Add('                                   :ORCS_DT_EMISSAO,       ');
    Query.SQL.Add('                                   :ORCS_DT_LANCAMENTO,    ');
    Query.SQL.Add('                                   :ORCS_ESPECIE_MOEDA,    ');
    Query.SQL.Add('                                   :ORCS_VALOR,            ');
    Query.SQL.Add('                                   :ORCS_USUARIO,          ');
    Query.SQL.Add('                                   :ORCS_OBS,              ');
    Query.SQL.Add('                                   :ORCS_CAIXA,            ');
    Query.SQL.Add('                                   :ORCS_STATUS)           ');

    vId := TGlobal.GetInstance.proximoID('TB_ORCAMENTO_SAN_SUP');

    Query.ParamByName('ORCS_EMPRESA').AsInteger          := TGlobal.GetInstance.EmpId;
    Query.ParamByName('ORCS_ECF').AsInteger              := pECF;
    Query.ParamByName('ORCS_ID').AsInteger               := vId;
    Query.ParamByName('ORCS_TIPO').AsString              := pTipo;
    Query.ParamByName('ORCS_DT_EMISSAO').AsDate          := getDate;
    Query.ParamByName('ORCS_DT_LANCAMENTO').AsDateTime   := getNow;
    Query.ParamByName('ORCS_ESPECIE_MOEDA').AsString     := pEspecieMoeda;
    Query.ParamByName('ORCS_VALOR').AsCurrency           := pValor + vValorSaldo;
    Query.ParamByName('ORCS_USUARIO').AsInteger          := TGlobal.GetInstance.UsuId;
    Query.ParamByName('ORCS_OBS').AsString               := pObservacao;
    Query.ParamByName('ORCS_CAIXA').AsInteger            := pCaixa;
    Query.ParamByName('ORCS_STATUS').AsString            := 'A';
    Query.ExecSQL;

    if (DMOrcamento.fdtrnsOrcamento.Active) then
      DMOrcamento.fdtrnsOrcamento.CommitRetaining;

    if (pContaCaixa > 0) then
    begin
      UClassFechamentoCxFin.IniciarCadastro('I', ParametroAbertura);
        DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFCX_CAIXA.AsInteger := DMOrcamento.fdqryTB_ECFECF_CAIXA.AsInteger;
        DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFCX_CAIXA_DESTINO.AsInteger := DMFechamentoCaixa.fdqryTB_FX_CX_CONFIGFCG_CONTA_CAIXA.AsInteger;
        DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFCX_DT_FECHAMENTO.AsDateTime := getDate;
        UClassFechamentoCxFin.FecharCaixa;
      UClassFechamentoCxFin.FinalizarCadastro('CON', 'I');
    end;

    if (pCaixa > 0) then
      UClassOrcamento.MovimentarCaixa(pEspecieMoeda,
                                      pTipo,
                                      pValor + vValorSaldo,
                                      vId,
                                      pCaixa);


  finally
    FreeAndNil(Query);
  end;
end;

procedure AbrirQueryPesquisaProduto();
var
  SqlPadrao: String;
begin
  DMOrcamento.fdqryPESQUISA_PRODUTO.Close;
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Clear;
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('select                                                                                                                                                       ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('    tb_produto.prd_empresa,                                                                                                                                   ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('    tb_produto.prd_status,                                                                                                                                    ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('    tb_produto.prd_id,                                                                                                                                        ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('    tb_produto.prd_grupo,                                                                                                                                     ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('    tb_produto.prd_utilizar_grade,                                                                                                                            ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('    tb_produto.prd_descricao,                                                                                                                                 ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('    (case when tb_produto.prd_status = ''P'' then Cast(tb_produto.prd_valor_prom as Numeric(15,4))                                                                                       ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('          when (:Tabela_preco = ''A'') then Cast(Round((tb_produto.prd_preco_venda + (tb_produto.prd_preco_venda * (Cast(:Tabela_Valor as Numeric(15,2)) / 100))), 4) as Numeric(15,4))  ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('          when (:Tabela_preco = ''D'') then Cast(Round((tb_produto.prd_preco_venda - (tb_produto.prd_preco_venda * (Cast(:Tabela_Valor as Numeric(15,2)) / 100))), 4) as Numeric(15,4))  ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('          when ((:Tabela_preco = ''A'') or (:Tabela_preco = ''D'') and (tb_produto.prd_especial = ''S'')) then tb_produto.prd_preco_venda_varejo                                         ');

//  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('          else Cast(tb_produto.prd_preco_venda as Numeric(15,4))                                                                                                                         ');

  if ((TGlobal.GetInstance.EmpcUsarPrecoPrazoProduto = 'S') and
     (DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsInteger <>
      DMOrcamento.fdqryTB_ECFECF_CODIGO_CONSUMIDOR.AsInteger))
  then
    DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('          else Cast(tb_produto.prd_preco_venda_shopping as Numeric(15,4))                                                                                  ')
  else
    DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('          else Cast(tb_produto.prd_preco_venda as Numeric(15,4))                                                                                           ');

  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('    end) as prd_preco_venda,                                                                                                                                                             ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('    tb_produto.prd_un_venda,                                                                                                                                  ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('    case tb_produto.prd_controla_estoque when ''N'' then 0                                                                                                    ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('                                         else coalesce(tb_produto.prd_estoque, 0)                                                                             ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('    end as estoque_produto,                                                                                                                                   ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('    case tb_produto.prd_controla_estoque when ''N'' then 0                                                                                                    ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('                                         else coalesce(tb_produto.prd_estoque_nf, 0)                                                                          ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('    end as estoque_produto_nf,                                                                                                                                ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('    (select first 1 tb_prod_codigo_barras.prdc_cod_barras                                                                                                     ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('     from tb_prod_codigo_barras                                                                                                                               ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('     where                                                                                                                                                    ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('     (tb_prod_codigo_barras.prdc_empresa = :prd_empresa)                                                                                                      ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('     and                                                                                                                                                      ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('     (tb_prod_codigo_barras.prdc_produto = tb_produto.prd_id)                                                                                                 ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('     and                                                                                                                                                      ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('    (tb_prod_codigo_barras.prdc_principal =  ''S'')) as prd_cod_barras,                                                                                       ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('    tb_produto_tributo.prdt_icms_cst,                                                                                                                         ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('    tb_produto_tributo.prdt_icms_aliq,                                                                                                                        ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('    tb_produto.prd_estoque_minimo,                                                                                                                            ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('    tb_produto.prd_estoque_minimo_nf                                                                                                                          ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('from tb_produto                                                                                                                                               ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('   left outer join tb_produto_tributo on (tb_produto.prd_empresa = tb_produto_tributo.prdt_empresa) and (tb_produto.prd_id = tb_produto_tributo.prdt_produto) ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('where                                                                                                                                                         ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('  (tb_produto.prd_empresa = :prd_empresa)                                                                                                                     ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add(' and                                                                                                                                                          ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('  (tb_produto.prd_status <> ''I'')                                                                                                                            ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add(' and                                                                                                                                                          ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('  (tb_produto_tributo.prdt_tipo_produto <> ''07'')                                                                                                                     ');

  if (DMOrcamento.fdqryTB_ECFECF_MOSTRAR_ESTOQUE_POSITIVO.AsString = 'S') then
  begin
    if (DMOrcamento.fdqryTB_ECFECF_MOSTRAR_QUAL_ESTOQUE.AsString = 'L') then
      DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add(' and (coalesce(tb_produto.prd_estoque_nf, 0) > 0) ')
    else
    if (DMOrcamento.fdqryTB_ECFECF_MOSTRAR_QUAL_ESTOQUE.AsString = 'D') then
      DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add(' and (coalesce(tb_produto.prd_estoque, 0) > 0) ')
    else
      DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add(' and ((coalesce(tb_produto.prd_estoque_nf, 0) > 0) or (coalesce(tb_produto.prd_estoque, 0) > 0))');
  end;

  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add(' order by tb_produto.prd_descricao');

  DMOrcamento.fdqryPESQUISA_PRODUTO.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;

  if (DMOrcamento.fdqryTB_ORCAMENTOORC_TABELA_PRECO.AsInteger > 0) then
  begin
    DMOrcamento.fdqryPESQUISA_PRODUTO.ParamByName('Tabela_preco').AsString := DMOrcamento.fdqryTB_ORCAMENTOORC_TABELA_PRECO_TIPO.AsString;
    DMOrcamento.fdqryPESQUISA_PRODUTO.ParamByName('Tabela_Valor').AsCurrency := DMOrcamento.fdqryTB_ORCAMENTOORC_TABELA_PRECO_VALOR.AsCurrency;
  end
  else
  begin
    if (TGlobal.GetInstance.EmpTipoEmpresa = 'B') then
    begin
      if (DMOrcamento.fdqryTB_ECFECF_VAREJO_SHOPPING.AsInteger = 1) then
      begin
        DMOrcamento.fdqryPESQUISA_PRODUTO.ParamByName('Tabela_preco').AsString := 'A';
        DMOrcamento.fdqryPESQUISA_PRODUTO.ParamByName('Tabela_Valor').AsCurrency := TGlobal.GetInstance.EmpcSemiJoiaShopping;
      end
      else
      begin
        DMOrcamento.fdqryPESQUISA_PRODUTO.ParamByName('Tabela_preco').AsString := 'D';
        DMOrcamento.fdqryPESQUISA_PRODUTO.ParamByName('Tabela_Valor').AsCurrency := TGlobal.GetInstance.EmpcSemiJoiaVarejo;
      end;
    end
    else
    begin
      DMOrcamento.fdqryPESQUISA_PRODUTO.ParamByName('Tabela_preco').AsString := EmptyStr;
      DMOrcamento.fdqryPESQUISA_PRODUTO.ParamByName('Tabela_Valor').AsInteger := 0;
    end;
  end;

  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqlpreconsprod.txt');

  DMOrcamento.fdqryPESQUISA_PRODUTO.Open();
end;

procedure FecharQueryPesquisaProduto();
begin
  DMOrcamento.fdqryPESQUISA_PRODUTO.Close;
end;

// Pesquisa Conv Unidade
procedure AbrirQueryPesquisaConvUN();
begin
  DMOrcamento.fdqryPESQUISA_CONV_UNIDADE.Close;
  DMOrcamento.fdqryPESQUISA_CONV_UNIDADE.ParamByName('prdu_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrcamento.fdqryPESQUISA_CONV_UNIDADE.ParamByName('prdu_produto').AsInteger := DMOrcamento.fdqryPESQUISA_PRODUTOPRD_ID.AsInteger;
  DMOrcamento.fdqryPESQUISA_CONV_UNIDADE.Open();
end;

procedure FecharQueryPesquisaConvUN();
begin
  DMOrcamento.fdqryPESQUISA_CONV_UNIDADE.Close;
end;

procedure PesquisarProduto(pValor: String; pTipoConsulta: integer = 0);
var
  SqlPadrao: String;
  pIdProduto: Integer;
begin
  DMOrcamento.fdqryPESQUISA_PRODUTO.Close;
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Clear;

  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('select                                                                                                                                                       ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('    tb_produto.prd_empresa,                                                                                                                                   ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('    tb_produto.prd_status,                                                                                                                                    ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('    tb_produto.prd_id,                                                                                                                                        ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('    tb_produto.prd_grupo,                                                                                                                                     ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('    tb_produto.prd_utilizar_grade,                                                                                                                            ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('    tb_produto.prd_descricao,                                                                                                                                 ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('    (case when tb_produto.prd_status = ''P'' then Cast(tb_produto.prd_valor_prom as Numeric(15,4))                                                                                       ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('          when (:Tabela_preco = ''A'') then Cast(Round((tb_produto.prd_preco_venda + (tb_produto.prd_preco_venda * (Cast(:Tabela_Valor as Numeric(15,2)) / 100))), 4) as Numeric(15,4))  ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('          when (:Tabela_preco = ''D'') then Cast(Round((tb_produto.prd_preco_venda - (tb_produto.prd_preco_venda * (Cast(:Tabela_Valor as Numeric(15,2)) / 100))), 4) as Numeric(15,4))  ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('          when ((:Tabela_preco = ''A'') or (:Tabela_preco = ''D'') and (tb_produto.prd_especial = ''S'')) then tb_produto.prd_preco_venda_varejo                                         ');

  if ((TGlobal.GetInstance.EmpcUsarPrecoPrazoProduto = 'S') and
     (DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsInteger <>
      DMOrcamento.fdqryTB_ECFECF_CODIGO_CONSUMIDOR.AsInteger))
  then
    DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('          else Cast(tb_produto.prd_preco_venda_shopping as Numeric(15,4))                                                                                  ')
  else
    DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('          else Cast(tb_produto.prd_preco_venda as Numeric(15,4))                                                                                           ');

  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('    end) as prd_preco_venda,                                                                                                                                                             ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('    tb_produto.prd_un_venda,                                                                                                                                  ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('    case tb_produto.prd_controla_estoque when ''N'' then 0                                                                                                    ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('                                         else coalesce(tb_produto.prd_estoque, 0)                                                                             ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('    end as estoque_produto,                                                                                                                                   ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('    case tb_produto.prd_controla_estoque when ''N'' then 0                                                                                                    ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('                                         else coalesce(tb_produto.prd_estoque_nf, 0)                                                                          ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('    end as estoque_produto_nf,                                                                                                                                ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('    (select first 1 tb_prod_codigo_barras.prdc_cod_barras                                                                                                     ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('     from tb_prod_codigo_barras                                                                                                                               ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('     where                                                                                                                                                    ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('     (tb_prod_codigo_barras.prdc_empresa = :prd_empresa)                                                                                                      ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('     and                                                                                                                                                      ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('     (tb_prod_codigo_barras.prdc_produto = tb_produto.prd_id)                                                                                                 ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('     and                                                                                                                                                      ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('    (tb_prod_codigo_barras.prdc_principal =  ''S'')) as prd_cod_barras,                                                                                       ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('    tb_produto_tributo.prdt_icms_cst,                                                                                                                         ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('    tb_produto_tributo.prdt_icms_aliq,                                                                                                                        ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('    tb_produto.prd_estoque_minimo,                                                                                                                            ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('    tb_produto.prd_estoque_minimo_nf                                                                                                                          ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('from tb_produto                                                                                                                                               ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('   left outer join tb_produto_tributo on (tb_produto.prd_empresa = tb_produto_tributo.prdt_empresa) and (tb_produto.prd_id = tb_produto_tributo.prdt_produto) ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('where                                                                                                                                                         ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('  (tb_produto.prd_empresa = :prd_empresa)                                                                                                                     ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add(' and                                                                                                                                                          ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('  (tb_produto.prd_status <> ''I'')                                                                                                                            ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add(' and                                                                                                                                                          ');
  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('  (tb_produto_tributo.prdt_tipo_produto <> ''07'')                                                                                                                     ');

  if (DMOrcamento.fdqryTB_ECFECF_MOSTRAR_ESTOQUE_POSITIVO.AsString = 'S') then
  begin
    if (DMOrcamento.fdqryTB_ECFECF_MOSTRAR_QUAL_ESTOQUE.AsString = 'L') then
      DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add(' and (coalesce(tb_produto.prd_estoque_nf, 0) > 0) ')
    else
    if (DMOrcamento.fdqryTB_ECFECF_MOSTRAR_QUAL_ESTOQUE.AsString = 'D') then
      DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add(' and (coalesce(tb_produto.prd_estoque, 0) > 0) ')
    else
      DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add(' and ((coalesce(tb_produto.prd_estoque_nf, 0) > 0) or (coalesce(tb_produto.prd_estoque, 0) > 0))');
  end;

  if (pTipoConsulta = 0) then
  begin
    DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add(' and ((tb_produto.prd_descricao like ' + QuotedStr('%' + pValor + '%') + ')                                                                                    ');
    DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('  or (tb_produto.prd_id like ' + QuotedStr('%' + pValor + '%') + ')                                                                                            ' );
  end
  else
  if (pTipoConsulta = 1) then
  begin
    DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add(' and ((tb_produto.prd_descricao like ' + QuotedStr(pValor + '%') + ')                                                                                    ');
    DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('  or (tb_produto.prd_id like ' + QuotedStr(pValor + '%') + ')                                                                                            ' );
  end
  else
  if (pTipoConsulta = 2) then
  begin
    pIdProduto := StrToIntDef(pValor, 0);
    DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('  and ((tb_produto.prd_id = ' + QuotedStr(IntToStr(pIdProduto)) + ')                                                                           ' );
    DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('  or (tb_produto.prd_referencia = ' + QuotedStr(pValor) + ')                                                                     ' );
  end;

  if (not(pTipoConsulta = 2) and not(pTipoConsulta = 3)) then
  begin
    if (TGlobal.GetInstance.EmpTipoEmpresa <> 'B') then
      DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('  or (tb_produto.prd_referencia like ' + QuotedStr('%' + pValor + '%') + ')                                                                                  ' );
  end;

  if (pTipoConsulta <= 3) then
  begin
    if not(pTipoconsulta = 3) then
      DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('  or ((select first 1 tb_prod_codigo_barras.prdc_cod_barras                                                                                                    ')
    else
      DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('  and ((select first 1 tb_prod_codigo_barras.prdc_cod_barras                                                                                                    ');

    DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('      from tb_prod_codigo_barras                                                                                                                               ');
    DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('      where                                                                                                                                                    ');
    DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('     (tb_prod_codigo_barras.prdc_empresa = :prd_empresa)                                                                                                       ');
    DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('      and                                                                                                                                                       ');
    DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('     (tb_prod_codigo_barras.prdc_produto = tb_produto.prd_id)                                                                                                  ');
    DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('      and                                                                                                                                                       ');

    if (pTipoConsulta = 2) then
      DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('     (tb_prod_codigo_barras.prdc_principal =  ''S'')) like ' + QuotedStr(pValor) + '))                                                              ')
    else
    if (pTipoConsulta = 3) then
      DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('     (tb_prod_codigo_barras.prdc_principal =  ''S'')) like ' + QuotedStr(pValor) + ')                                                               ')
    else
      DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add('     (tb_prod_codigo_barras.prdc_principal =  ''S'')) like ' + QuotedStr('%' + pValor + '%') + '))                                                              ');
  end;

  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Add(' order by tb_produto.prd_descricao');

  DMOrcamento.fdqryPESQUISA_PRODUTO.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;

  if (DMOrcamento.fdqryTB_ORCAMENTOORC_TABELA_PRECO.AsInteger > 0) then
  begin
    DMOrcamento.fdqryPESQUISA_PRODUTO.ParamByName('Tabela_preco').AsString := DMOrcamento.fdqryTB_ORCAMENTOORC_TABELA_PRECO_TIPO.AsString;
    DMOrcamento.fdqryPESQUISA_PRODUTO.ParamByName('Tabela_Valor').AsCurrency := DMOrcamento.fdqryTB_ORCAMENTOORC_TABELA_PRECO_VALOR.AsCurrency;
  end
  else
  begin
    if (TGlobal.GetInstance.EmpTipoEmpresa = 'B') then
    begin
      if (DMOrcamento.fdqryTB_ECFECF_VAREJO_SHOPPING.AsInteger = 1) then
      begin
        DMOrcamento.fdqryPESQUISA_PRODUTO.ParamByName('Tabela_preco').AsString := 'A';
        DMOrcamento.fdqryPESQUISA_PRODUTO.ParamByName('Tabela_Valor').AsCurrency := TGlobal.GetInstance.EmpcSemiJoiaShopping;
      end
      else
      begin
        DMOrcamento.fdqryPESQUISA_PRODUTO.ParamByName('Tabela_preco').AsString := 'D';
        DMOrcamento.fdqryPESQUISA_PRODUTO.ParamByName('Tabela_Valor').AsCurrency := TGlobal.GetInstance.EmpcSemiJoiaVarejo;
      end;
    end
    else
    begin
      DMOrcamento.fdqryPESQUISA_PRODUTO.ParamByName('Tabela_preco').AsString := EmptyStr;
      DMOrcamento.fdqryPESQUISA_PRODUTO.ParamByName('Tabela_Valor').AsInteger := 0;
    end;
  end;

  DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sql.txt');

  DMOrcamento.fdqryPESQUISA_PRODUTO.Open();
end;

procedure AbrirQueryPesquisaCliente(vPodeConsultar: Boolean = False);
var
  SqlPadrao: String;
begin
  DMOrcamento.fdqryPESQUISA_CLIENTE.Close;
  DMOrcamento.fdqryPESQUISA_CLIENTE.SQL.Clear;
//  DMOrcamento.fdqryPESQUISA_CLIENTE.SQL.Add(' WITH Recebimentos AS (                                                                                                  ');
//  DMOrcamento.fdqryPESQUISA_CLIENTE.SQL.Add('     SELECT                                                                                                              ');
//  DMOrcamento.fdqryPESQUISA_CLIENTE.SQL.Add('         rec_empresa,                                                                                                    ');
//  DMOrcamento.fdqryPESQUISA_CLIENTE.SQL.Add('         rec_cliente,                                                                                                    ');
//  DMOrcamento.fdqryPESQUISA_CLIENTE.SQL.Add('         SUM(CASE                                                                                                        ');
//  DMOrcamento.fdqryPESQUISA_CLIENTE.SQL.Add('             WHEN rec_dt_vencimento < CURRENT_DATE AND rec_status IN (''AB'', ''PB'', ''BL'') AND rec_tipo <> ''CR''     ');
//  DMOrcamento.fdqryPESQUISA_CLIENTE.SQL.Add('             THEN rec_valor ELSE 0 END) AS valor_vencido,                                                                ');
//  DMOrcamento.fdqryPESQUISA_CLIENTE.SQL.Add('         SUM(CASE                                                                                                        ');
//  DMOrcamento.fdqryPESQUISA_CLIENTE.SQL.Add('             WHEN rec_status IN (''AB'', ''PB'', ''BL'') AND rec_tipo <> ''CR''                                          ');
//  DMOrcamento.fdqryPESQUISA_CLIENTE.SQL.Add('             THEN rec_valor ELSE 0 END) AS debito_cliente                                                                ');
//  DMOrcamento.fdqryPESQUISA_CLIENTE.SQL.Add('     FROM                                                                                                                ');
//  DMOrcamento.fdqryPESQUISA_CLIENTE.SQL.Add('         tb_recebimento                                                                                                  ');
//  DMOrcamento.fdqryPESQUISA_CLIENTE.SQL.Add('     GROUP BY                                                                                                            ');
//  DMOrcamento.fdqryPESQUISA_CLIENTE.SQL.Add('         rec_empresa, rec_cliente                                                                                        ');
//  DMOrcamento.fdqryPESQUISA_CLIENTE.SQL.Add(' )                                                                                                                       ');
  DMOrcamento.fdqryPESQUISA_CLIENTE.SQL.Add(' SELECT                                                                                                                  ');
  DMOrcamento.fdqryPESQUISA_CLIENTE.SQL.Add('    c.cli_empresa,                                                                                                       ');
  DMOrcamento.fdqryPESQUISA_CLIENTE.SQL.Add('    c.cli_id,                                                                                                            ');
  DMOrcamento.fdqryPESQUISA_CLIENTE.SQL.Add('    c.cli_tipo_pessoa,                                                                                                   ');
  DMOrcamento.fdqryPESQUISA_CLIENTE.SQL.Add('    c.cli_rsocial_nome,                                                                                                  ');
  DMOrcamento.fdqryPESQUISA_CLIENTE.SQL.Add('    c.cli_fantasia_apelido,                                                                                              ');
  DMOrcamento.fdqryPESQUISA_CLIENTE.SQL.Add('    c.cli_cnpj_cpf,                                                                                                      ');
  DMOrcamento.fdqryPESQUISA_CLIENTE.SQL.Add('    c.cli_ie_rg,                                                                                                         ');
  DMOrcamento.fdqryPESQUISA_CLIENTE.SQL.Add('    c.cli_endereco,                                                                                                      ');
  DMOrcamento.fdqryPESQUISA_CLIENTE.SQL.Add('    c.cli_complemento,                                                                                                   ');
  DMOrcamento.fdqryPESQUISA_CLIENTE.SQL.Add('    c.cli_numero,                                                                                                        ');
  DMOrcamento.fdqryPESQUISA_CLIENTE.SQL.Add('    c.cli_bairro,                                                                                                        ');
  DMOrcamento.fdqryPESQUISA_CLIENTE.SQL.Add('    c.cli_cidade,                                                                                                        ');
  DMOrcamento.fdqryPESQUISA_CLIENTE.SQL.Add('    ci.cid_nome,                                                                                                         ');
  DMOrcamento.fdqryPESQUISA_CLIENTE.SQL.Add('    c.cli_cep,                                                                                                           ');
  DMOrcamento.fdqryPESQUISA_CLIENTE.SQL.Add('    es.est_sigla,                                                                                                        ');
  DMOrcamento.fdqryPESQUISA_CLIENTE.SQL.Add('    c.cli_telefone,                                                                                                      ');
  DMOrcamento.fdqryPESQUISA_CLIENTE.SQL.Add('    c.cli_celular,                                                                                                       ');
  DMOrcamento.fdqryPESQUISA_CLIENTE.SQL.Add('    c.cli_observacao,                                                                                                    ');
  DMOrcamento.fdqryPESQUISA_CLIENTE.SQL.Add('    c.cli_comprador_autorizado_1,                                                                                        ');
  DMOrcamento.fdqryPESQUISA_CLIENTE.SQL.Add('    c.cli_comprador_autorizado_2,                                                                                        ');
  DMOrcamento.fdqryPESQUISA_CLIENTE.SQL.Add('    c.cli_tel_comp_autorizado_1,                                                                                         ');
  DMOrcamento.fdqryPESQUISA_CLIENTE.SQL.Add('    c.cli_tel_comp_autorizado_2,                                                                                         ');
  DMOrcamento.fdqryPESQUISA_CLIENTE.SQL.Add('    c.cli_limite_credito,                                                                                                ');
  DMOrcamento.fdqryPESQUISA_CLIENTE.SQL.Add('    c.cli_status,                                                                                                        ');
  DMOrcamento.fdqryPESQUISA_CLIENTE.SQL.Add('    c.cli_vendedor,                                                                                                      ');
  DMOrcamento.fdqryPESQUISA_CLIENTE.SQL.Add('    c.cli_supervisor,                                                                                                    ');
  DMOrcamento.fdqryPESQUISA_CLIENTE.SQL.Add('    c.cli_tabela_preco,                                                                                                  ');
  DMOrcamento.fdqryPESQUISA_CLIENTE.SQL.Add('    v.vei_placa,                                                                                                         ');
  DMOrcamento.fdqryPESQUISA_CLIENTE.SQL.Add('    COALESCE(vd.vdr_fantasia_apelido, '''') AS vdr_fantasia_apelido                                                      ');
//  DMOrcamento.fdqryPESQUISA_CLIENTE.SQL.Add('    r.valor_vencido,                                                                                                     ');
//  DMOrcamento.fdqryPESQUISA_CLIENTE.SQL.Add('    r.debito_cliente                                                                                                     ');
  DMOrcamento.fdqryPESQUISA_CLIENTE.SQL.Add(' FROM tb_cliente c                                                                                                       ');
  DMOrcamento.fdqryPESQUISA_CLIENTE.SQL.Add(' LEFT OUTER JOIN tb_vendedor vd ON c.cli_empresa = vd.vdr_empresa AND c.cli_vendedor = vd.vdr_id                         ');
  DMOrcamento.fdqryPESQUISA_CLIENTE.SQL.Add(' LEFT OUTER JOIN tb_cidade ci ON c.cli_cidade = ci.cid_id                                                                ');
  DMOrcamento.fdqryPESQUISA_CLIENTE.SQL.Add(' LEFT OUTER JOIN tb_estado es ON ci.cid_estado = es.est_id                                                               ');
  DMOrcamento.fdqryPESQUISA_CLIENTE.SQL.Add(' LEFT OUTER JOIN tb_cliente_veiculo cv ON c.cli_empresa = cv.cliv_empresa AND c.cli_id = cv.cliv_cliente                 ');
  DMOrcamento.fdqryPESQUISA_CLIENTE.SQL.Add(' LEFT OUTER JOIN tb_veiculo v ON cv.cliv_empresa = v.vei_empresa AND cv.cliv_veiculo = v.vei_id                          ');
//  DMOrcamento.fdqryPESQUISA_CLIENTE.SQL.Add(' LEFT JOIN Recebimentos r ON c.cli_empresa = r.rec_empresa AND 0 = r.rec_cliente                                  ');
  DMOrcamento.fdqryPESQUISA_CLIENTE.SQL.Add(' WHERE                                                                                                                   ');
  DMOrcamento.fdqryPESQUISA_CLIENTE.SQL.Add('   (                                                                                        ');
  DMOrcamento.fdqryPESQUISA_CLIENTE.SQL.Add('      (c.cli_empresa = :cli_empresa)                                               ');
  DMOrcamento.fdqryPESQUISA_CLIENTE.SQL.Add('   and                                                                                      ');
  DMOrcamento.fdqryPESQUISA_CLIENTE.SQL.Add('      (c.cli_status = ''A'' )                                                      ');

  if (vPodeConsultar = False) then
  begin
    DMOrcamento.fdqryPESQUISA_CLIENTE.SQL.Add('   and                                                                                    ');
    DMOrcamento.fdqryPESQUISA_CLIENTE.SQL.Add('      (c.cli_id = -1)                                                            ');
  end;

  DMOrcamento.fdqryPESQUISA_CLIENTE.SQL.Add('                                                                                            ');
  DMOrcamento.fdqryPESQUISA_CLIENTE.SQL.Add('   )                                                                                        ');

  DMOrcamento.fdqryPESQUISA_CLIENTE.SQL.Add(' order by c.cli_rsocial_nome                                                        ');

  DMOrcamento.fdqryPESQUISA_CLIENTE.ParamByName('cli_empresa').AsInteger := TGlobal.GetInstance.EmpId;

  DMOrcamento.fdqryPESQUISA_CLIENTE.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sql.txt');

  DMOrcamento.fdqryPESQUISA_CLIENTE.Open();
end;

procedure FecharQueryPesquisaCliente();
begin
  DMOrcamento.fdqryPESQUISA_CLIENTE.Close;
end;

procedure PesquisarCliente(pValor: String; pTipoConsulta: Integer = 0);
begin
  //DMOrcamento.fdqryPESQUISA_CLIENTE.Filtered := False;
  if pValor <> EmptyStr then
  begin
    if (pTipoConsulta = 0) then
    begin
      DMOrcamento.fdqryPESQUISA_CLIENTE.Filter :=  ' cli_rsocial_nome like ' + QuotedStr('%' + pValor + '%') +
                                                   ' or cli_fantasia_apelido like ' + QuotedStr('%' + pValor + '%') +
                                                   ' or cli_cnpj_cpf like ' + QuotedStr('%' + pValor + '%') +
                                                   ' or cli_id like ' + QuotedStr('%' + pValor + '%') +
                                                   ' or vei_placa = ' + QuotedStr(pValor);
    end
    else
    begin
      DMOrcamento.fdqryPESQUISA_CLIENTE.Filter :=  ' cli_rsocial_nome like ' + QuotedStr(pValor + '%') +
                                                   ' or cli_fantasia_apelido like ' + QuotedStr(pValor + '%') +
                                                   ' or cli_cnpj_cpf like ' + QuotedStr(pValor + '%') +
                                                   ' or cli_id like ' + QuotedStr(pValor + '%')+
                                                   ' or vei_placa = ' + QuotedStr(pValor);
    end;

    DMOrcamento.fdqryPESQUISA_CLIENTE.Filtered := True;
  end;
end;

// Item
procedure AbrirQueryListaItem(pAbertura: TParametro);
begin
  // Abrir Query para manutenção de Cupom Fiscal
  DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.Filtered := False;
  DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.Close;
  DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.ParamByName('orci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.ParamByName('orci_orcamento').AsInteger := pAbertura.pInteger01;
  DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.Open;

  DMOrcamentoDescontos.fdqryLISTA_ORCAMENTO_BRINDE.Filtered := False;
  DMOrcamentoDescontos.fdqryLISTA_ORCAMENTO_BRINDE.Close;
  DMOrcamentoDescontos.fdqryLISTA_ORCAMENTO_BRINDE.ParamByName('orci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrcamentoDescontos.fdqryLISTA_ORCAMENTO_BRINDE.ParamByName('orci_orcamento').AsInteger := pAbertura.pInteger01;
  DMOrcamentoDescontos.fdqryLISTA_ORCAMENTO_BRINDE.Open;
end;

procedure FecharQueryListaItem();
begin
  // Abrir Query para manutenção de Orcamento
  DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.Close;
  DMOrcamentoDescontos.fdqryLISTA_ORCAMENTO_BRINDE.Close;
end;

function SequencialOrcamentoItem(pOrcamento: Integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_orcamento_item.orci_sequencial), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_orcamento_item                                                    ');
    Query.SQL.Add('where                                                                     ');
    Query.SQL.Add('  (tb_orcamento_item.orci_empresa = :orci_empresa) and                    ');
    Query.SQL.Add('  (tb_orcamento_item.orci_orcamento = :orci_orcamento) ');
    Query.ParamByName('orci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('orci_orcamento').AsInteger := pOrcamento;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

procedure IncluirOrcamentoItem(pObjProduto: TProduto; pQtde: Currency; pProdutoDigitado: string; pLocalVenda: string; pTemGrade: string);
var
  Query, QueryD: TFDQuery;
  vSeqItem: Integer;
  vAbertura: TParametro;
  vNovaAcao: string;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('insert into TB_ORCAMENTO_ITEM (ORCI_EMPRESA,                ');
    Query.SQL.Add('                               ORCI_ORCAMENTO,              ');
    Query.SQL.Add('                               ORCI_SEQUENCIAL,             ');
    Query.SQL.Add('                               ORCI_PRODUTO,                ');
    Query.SQL.Add('                               ORCI_OBS_ITEM,               ');
    Query.SQL.Add('                               ORCI_UNIDADE,                ');
    Query.SQL.Add('                               ORCI_QUANTIDADE,             ');
    Query.SQL.Add('                               ORCI_VOLUMES,                ');
    Query.SQL.Add('                               ORCI_VALOR_UNITARIO,         ');
    Query.SQL.Add('                               ORCI_VALOR_UNITARIO_PRODUTO, ');
    Query.SQL.Add('                               ORCI_STATUS,                 ');
    Query.SQL.Add('                               ORCI_SUB_TOTAL,              ');
    Query.SQL.Add('                               ORCI_VALOR_TOTAL,            ');
    Query.SQL.Add('                               ORCI_VALOR_DESCONTO,         ');
    Query.SQL.Add('                               ORCI_VALOR_ACRESCIMO,        ');
    Query.SQL.Add('                               ORCI_TRIBUTACAO,             ');
    Query.SQL.Add('                               ORCI_ALIQUOTA,               ');
    Query.SQL.Add('                               ORCI_FATOR_CONVERSAO,        ');
    Query.SQL.Add('                               ORCI_QTDE_CONVERSAO,         ');
    Query.SQL.Add('                               ORCI_QTDE_ESTOQUE,           ');
    Query.SQL.Add('                               ORCI_PRODUTO_DIGITADO,       ');
    Query.SQL.Add('                               ORCI_LOCAL_PREPARO,          ');
    Query.SQL.Add('                               ORCI_LOCAL_VENDA,            ');
    Query.SQL.Add('                               ORCI_VENDEDOR,               ');
    Query.SQL.Add('                               ORCI_GRADE,                  ');
    Query.SQL.Add('                               ORCI_GRADE_IDENT,            ');
    Query.SQL.Add('                               ORCI_GRADE_IDENT_DEPENDENTE, ');
    Query.SQL.Add('                               ORCI_IMPORTAR,               ');
    Query.SQL.Add('                               ORCI_SELECIONADO,            ');
    Query.SQL.Add('                               ORCI_IDENTIFICACAO,          ');
    Query.SQL.Add('                               ORCI_COMISSAO)               ');
    Query.SQL.Add('                      values (:ORCI_EMPRESA,                ');
    Query.SQL.Add('                              :ORCI_ORCAMENTO,              ');
    Query.SQL.Add('                              :ORCI_SEQUENCIAL,             ');
    Query.SQL.Add('                              :ORCI_PRODUTO,                ');
    Query.SQL.Add('                              :ORCI_OBS_ITEM,               ');
    Query.SQL.Add('                              :ORCI_UNIDADE,                ');
    Query.SQL.Add('                              :ORCI_QUANTIDADE,             ');
    Query.SQL.Add('                              :ORCI_VOLUMES,                ');
    Query.SQL.Add('                              :ORCI_VALOR_UNITARIO,         ');
    Query.SQL.Add('                              :ORCI_VALOR_UNITARIO_PRODUTO, ');
    Query.SQL.Add('                              :ORCI_STATUS,                 ');
    Query.SQL.Add('                              :ORCI_SUB_TOTAL,              ');
    Query.SQL.Add('                              :ORCI_VALOR_TOTAL,            ');
    Query.SQL.Add('                              :ORCI_VALOR_DESCONTO,         ');
    Query.SQL.Add('                              :ORCI_VALOR_ACRESCIMO,        ');
    Query.SQL.Add('                              :ORCI_TRIBUTACAO,             ');
    Query.SQL.Add('                              :ORCI_ALIQUOTA,               ');
    Query.SQL.Add('                              :ORCI_FATOR_CONVERSAO,        ');
    Query.SQL.Add('                              :ORCI_QTDE_CONVERSAO,         ');
    Query.SQL.Add('                              :ORCI_QTDE_ESTOQUE,           ');
    Query.SQL.Add('                              :ORCI_PRODUTO_DIGITADO,       ');
    Query.SQL.Add('                              :ORCI_LOCAL_PREPARO,          ');
    Query.SQL.Add('                              :ORCI_LOCAL_VENDA,            ');
    Query.SQL.Add('                              :ORCI_VENDEDOR,               ');
    Query.SQL.Add('                              :ORCI_GRADE,                  ');
    Query.SQL.Add('                              :ORCI_GRADE_IDENT,            ');
    Query.SQL.Add('                              :ORCI_GRADE_IDENT_DEPENDENTE, ');
    Query.SQL.Add('                              :ORCI_IMPORTAR,               ');
    Query.SQL.Add('                              :ORCI_SELECIONADO,            ');
    Query.SQL.Add('                              :ORCI_IDENTIFICACAO,          ');
    Query.SQL.Add('                              :ORCI_COMISSAO)               ');

    //Sequencial do item
    vSeqItem     := UClassOrcamento.SequencialOrcamentoItem(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger);

    Query.ParamByName('ORCI_EMPRESA').AsInteger                     := TGlobal.GetInstance.EmpId;
    Query.ParamByName('ORCI_ORCAMENTO').AsInteger                   := DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger;
    Query.ParamByName('ORCI_SEQUENCIAL').AsInteger                  := vSeqItem;
    Query.ParamByName('ORCI_PRODUTO').AsInteger                     := pObjProduto.PrdID;
    Query.ParamByName('ORCI_OBS_ITEM').AsString                     := pObjProduto.PrdObsItem;
    Query.ParamByName('ORCI_UNIDADE').AsString                      := pObjProduto.PrdUNVenda;
    Query.ParamByName('ORCI_QUANTIDADE').AsCurrency                 := pQtde;
    Query.ParamByName('ORCI_VOLUMES').AsInteger                     := Trunc(pQtde);
    Query.ParamByName('ORCI_VALOR_UNITARIO').AsCurrency             := TGlobal.GetInstance.Arredondar(pObjProduto.PrdPrecoVenda, 4);
    Query.ParamByName('ORCI_VALOR_UNITARIO_PRODUTO').AsCurrency     := TGlobal.GetInstance.Arredondar(pObjProduto.PrdPrecoVenda, 4);
    Query.ParamByName('ORCI_STATUS').AsString                       := pObjProduto.PrdStatus;

    if (pTemGrade = EmptyStr) then
    begin
      Query.ParamByName('ORCI_SUB_TOTAL').AsCurrency                  := TGlobal.GetInstance.Arredondar(pQtde * TGlobal.GetInstance.Arredondar(pObjProduto.PrdPrecoVenda, 4), 2);
      Query.ParamByName('ORCI_VALOR_TOTAL').AsCurrency                := TGlobal.GetInstance.Arredondar(pQtde * TGlobal.GetInstance.Arredondar(pObjProduto.PrdPrecoVenda, 4), 2);
    end
    else
    begin
      Query.ParamByName('ORCI_SUB_TOTAL').AsCurrency                  := pObjProduto.PrdPrecoVenda;
      Query.ParamByName('ORCI_VALOR_TOTAL').AsCurrency                := pObjProduto.PrdPrecoVenda;
    end;

    Query.ParamByName('ORCI_VALOR_DESCONTO').AsCurrency             := 0;
    Query.ParamByName('ORCI_VALOR_ACRESCIMO').AsCurrency            := 0;
    Query.ParamByName('ORCI_PRODUTO_DIGITADO').AsString             := pProdutoDigitado;
    Query.ParamByName('ORCI_COMISSAO').AsCurrency                   := 0;

    Query.ParamByName('ORCI_FATOR_CONVERSAO').AsString              := pObjProduto.PrdFatorConv;
    Query.ParamByName('ORCI_QTDE_CONVERSAO').AsCurrency             := pObjProduto.PrdQtdeConversao;
    Query.ParamByName('ORCI_QTDE_ESTOQUE').AsCurrency               := pObjProduto.PrdQtdeEstoque;
    Query.ParamByName('ORCI_LOCAL_PREPARO').AsInteger               := pObjProduto.PrdLocalPreparo;
    Query.ParamByName('ORCI_LOCAL_VENDA').AsString                  := pLocalVenda;
    Query.ParamByName('ORCI_VENDEDOR').AsInteger                    := DMOrcamento.fdqryTB_ORCAMENTOORC_VENDEDOR.AsInteger;
    Query.ParamByName('ORCI_GRADE').AsInteger                       := pObjProduto.PrdGrade;
    Query.ParamByName('ORCI_GRADE_IDENT').AsInteger                 := pObjProduto.PrdGradeIdent;
    Query.ParamByName('ORCI_GRADE_IDENT_DEPENDENTE').AsString       := pObjProduto.PrdGradeIdentDep;
    Query.ParamByName('ORCI_IMPORTAR').AsString                     := 'S';
    Query.ParamByName('ORCI_SELECIONADO').AsString                  := 'S';
    Query.ParamByName('ORCI_IDENTIFICACAO').AsInteger               := pObjProduto.PrdSeqPrcLicitacao;

    // Incluir Item do orçamento Após Inclusão da Movimentação
    Query.ExecSQL;

    // Commitar pra evitar erro de Sequencial na movimentação de produtos
    if (DMOrcamento.fdtrnsOrcamento.Active) then
      DMOrcamento.fdtrnsOrcamento.CommitRetaining;


    if (FrmLoadingNFe = nil) then
    begin
      //Se estiver configurado para gerar item
      if (DMOrcamento.fdqryTB_ECFECF_GERAR_MOVIMENTACAO_ITEM.AsString <> 'S') then
      begin
        vNovaAcao := 'I';

        //Se estiver devolvendo
        if (pObjProduto.PrdStatus = 'R') then
          vNovaAcao := 'R';

        // Movimentar Estoque: Movimenta no item se for venda, movimenta no momento do faturamento se for orçamento.
        if (DMOrcamento.fdqryTB_ORCAMENTOORC_TIPO_MOVIMENTO.AsString = 'V') then
        begin
          if (DMOrcamento.fdqryTB_ECFECF_QUAL_ESTOQUE_BAIXAR.AsString = 'P') then
          begin
            UClassOrcamento.MovimentarEstoqueItem(vNovaAcao,
                                                  DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger,
                                                  Query.ParamByName('ORCI_SEQUENCIAL').AsInteger,
                                                  pObjProduto.PrdID,
                                                  0,
                                                  pObjProduto.PrdQtdeEstoque,
                                                  pObjProduto.PrdPrecoCusto);

            if (ifthen(DMOrcamento.fdqryTB_ECFECF_BAIXAR_COMPOSICAO.AsString = 'S', 'S', 'N') = 'S') then
              UClassOrcamento.MovimentarEstoqueMatPrima(vNovaAcao,
                                                        DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger,
                                                        Query.ParamByName('ORCI_SEQUENCIAL').AsInteger);
          end
          else
          if (DMOrcamento.fdqryTB_ECFECF_QUAL_ESTOQUE_BAIXAR.AsString = 'L') then
          begin
            UClassOrcamento.MovimentarEstoqueItemNF(vNovaAcao,
                                                    DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger,
                                                    Query.ParamByName('ORCI_SEQUENCIAL').AsInteger,
                                                    pObjProduto.PrdID,
                                                    0,
                                                    pObjProduto.PrdQtdeEstoque,
                                                    pObjProduto.PrdPrecoCusto);
          end;
          // Commitar pra evitar erro de Sequencial na movimentação de produtos
          if (DMOrcamento.fdtrnsOrcamento.Active) then
            DMOrcamento.fdtrnsOrcamento.CommitRetaining;
        end;
      end;
    end;

  finally
    FreeAndNil(Query);
    // Commitar pra evitar erro de Sequencial na movimentação de produtos
    if (DMOrcamento.fdtrnsOrcamento.Active) then
      DMOrcamento.fdtrnsOrcamento.CommitRetaining;
  end;
end;

procedure BaixaEstoqueOrcamento(pOrcamento : Integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                     ');
    Query.SQL.Add('    tb_orcamento_item.orci_sequencial,                     ');
    Query.SQL.Add('    tb_orcamento_item.orci_produto,                        ');
    Query.SQL.Add('    tb_orcamento_item.orci_quantidade                      ');
    Query.SQL.Add('from tb_orcamento_item                                     ');
    Query.SQL.Add('where                                                      ');
    Query.SQL.Add('   (                                                       ');
    Query.SQL.Add('      (tb_orcamento_item.orci_empresa = :orci_empresa)     ');
    Query.SQL.Add('   and                                                     ');
    Query.SQL.Add('      (tb_orcamento_item.orci_orcamento = :orci_orcamento) ');
    Query.SQL.Add('   )                                                       ');
    Query.SQL.Add('order by tb_orcamento_item.orci_sequencial desc            ');
    Query.ParamByName('orci_empresa').AsInteger   := TGlobal.GetInstance.EmpId;
    Query.ParamByName('orci_orcamento').AsInteger := pOrcamento;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      // Movimentar Estoque: Movimenta no item se for venda, movimenta no momento do faturamento se for orçamento.
      Query.First;
      while not(Query.Eof) do
      begin
        UClassOrcamento.MovimentarEstoqueItem('I',
                                            pOrcamento,
                                            Query.FieldByName('orci_sequencial').AsInteger,
                                            Query.FieldByName('orci_produto').AsInteger,
                                            0,
                                            Query.FieldByName('orci_quantidade').AsCurrency);
        Query.Next;
      end;
      if (DMOrcamento.fdtrnsOrcamento.Active) then
        DMOrcamento.fdtrnsOrcamento.CommitRetaining;
    end;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AbrirQueryNotasVencidas(pCliente: integer);
begin
  DMOrcamento.fdqryLISTA_REC_ABERTO.Close;
  DMOrcamento.fdqryLISTA_REC_ABERTO.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrcamento.fdqryLISTA_REC_ABERTO.ParamByName('rec_cliente').AsInteger := pCliente;
  DMOrcamento.fdqryLISTA_REC_ABERTO.Open();
end;

procedure CalculaComissao(pOrcamento : Integer);
var
  Query, QueryUpdate : TFDQuery;
begin

  if (DMOrcamento.fdqryTB_ORCAMENTO.State in [dsInsert, dsEdit]) then
    DMOrcamento.fdqryTB_ORCAMENTO.Post;

  if (DMOrcamento.fdtrnsOrcamento.Active) then
    DMOrcamento.fdtrnsOrcamento.CommitRetaining;
  // Voltar query para Edição
  DMOrcamento.fdqryTB_ORCAMENTO.Edit;

  Query := TFDQuery.Create(nil);
  QueryUpdate := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;

    QueryUpdate.Connection := DMBase.fdconBase;
    QueryUpdate.Transaction := DMOrcamento.fdtrnsOrcamento;

    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                                                                                                                          ');
    Query.SQL.Add('    coalesce(tb_produto.prd_comissao_perc, 0) as prd_comissao_perc,                                                                                             ');
    Query.SQL.Add('    tb_produto.prd_calcula_comissao,                                                                                                                            ');
    Query.SQL.Add('    tb_orcamento_item.orci_sequencial,                                                                                                                          ');
    Query.SQL.Add('    tb_orcamento_item.orci_valor_total,                                                                                                                         ');
    Query.SQL.Add('    tb_orcamento.orc_vendedor,                                                                                                                                  ');
    Query.SQL.Add('    coalesce(tb_vendedor.vdr_comissao, 0) as vdr_comissao,                                                                                                      ');
    Query.SQL.Add('    coalesce(tb_tabela_preco.tbp_comissao, 0) as tab_comissao_vend,                                                                                             ');
    Query.SQL.Add('    coalesce(tb_tabela_preco.tbp_comissao_supervisor, 0) as tab_comissao_sup                                                                                    ');
    Query.SQL.Add('from tb_orcamento_item                                                                                                                                          ');
    Query.SQL.Add('   left outer join tb_produto on (tb_orcamento_item.orci_empresa = tb_produto.prd_empresa) and (tb_orcamento_item.orci_produto = tb_produto.prd_id)             ');
    Query.SQL.Add('   left outer join tb_orcamento on (tb_orcamento_item.orci_empresa = tb_orcamento.orc_empresa) and (tb_orcamento_item.orci_orcamento = tb_orcamento.orc_id)     ');
    Query.SQL.Add('   left outer join tb_vendedor on (tb_orcamento.orc_vendedor = tb_vendedor.vdr_id) and (tb_orcamento.orc_empresa = tb_vendedor.vdr_empresa)                     ');
    Query.SQL.Add('   left outer join tb_tabela_preco on (tb_orcamento.orc_empresa = tb_tabela_preco.tbp_empresa) and (tb_orcamento.orc_tabela_preco = tb_tabela_preco.tbp_id)     ');
    Query.SQL.Add('where                                                                                      ');
    Query.SQL.Add('   (                                                                                       ');
    Query.SQL.Add('      (tb_orcamento_item.orci_empresa = :orci_empresa)                                     ');
    Query.SQL.Add('   and                                                                                     ');
    Query.SQL.Add('      (tb_orcamento_item.orci_orcamento = :orci_orcamento)                                 ');
    Query.SQL.Add('   )                                                                                       ');
    Query.SQL.Add('order by tb_orcamento_item.orci_sequencial                                                 ');
    Query.ParamByName('orci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('orci_orcamento').AsInteger := pOrcamento;
    Query.Open;

    QueryUpdate.Close;
    QueryUpdate.SQL.Clear;
    QueryUpdate.SQL.Add('    update TB_ORCAMENTO_ITEM set ORCI_COMISSAO = :ORCI_COMISSAO          ');

    if (DMOrcamento.fdqryTB_ECFECF_TIPO_CALC_COMISSAO.AsString = 'S') then
      QueryUpdate.SQL.Add(' ,ORCI_COMISSAO_SUP = :ORCI_COMISSAO_SUP ');

    QueryUpdate.SQL.Add('where (ORCI_EMPRESA = :ORCI_EMPRESA) and                          ');
    QueryUpdate.SQL.Add('      (ORCI_ORCAMENTO = :ORCI_ORCAMENTO) and                      ');
    QueryUpdate.SQL.Add('      (ORCI_SEQUENCIAL = :ORCI_SEQUENCIAL)                        ');
    QueryUpdate.ParamByName('ORCI_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
    QueryUpdate.ParamByName('ORCI_ORCAMENTO').AsInteger := pOrcamento;

    //Verifico se há comissão no produto e se há incidência de comissão sobre ele, caso haja mas comissão seja 0, busco o percentual do vendedor.
    Query.First;
    while not(Query.Eof) do
    begin
      QueryUpdate.ParamByName('ORCI_SEQUENCIAL').AsInteger := Query.FieldByName('orci_sequencial').AsInteger;

      if (DMOrcamento.fdqryTB_ECFECF_TIPO_CALC_COMISSAO.AsString <> 'S') then
      begin
        if (Query.FieldByName('prd_calcula_comissao').AsString <> 'N') then
        begin
          if (Query.FieldByName('prd_comissao_perc').AsCurrency > 0) then
            QueryUpdate.ParamByName('ORCI_COMISSAO').AsCurrency := ((Query.FieldByName('orci_valor_total').AsCurrency * Query.FieldByName('prd_comissao_perc').AsCurrency) / 100)
          else
          if (Query.FieldByName('vdr_comissao').AsCurrency > 0) then
            QueryUpdate.ParamByName('ORCI_COMISSAO').AsCurrency := ((Query.FieldByName('orci_valor_total').AsCurrency * Query.FieldByName('vdr_comissao').AsCurrency) / 100)
          else
            QueryUpdate.ParamByName('ORCI_COMISSAO').AsCurrency := 0;
        end
        else
          QueryUpdate.ParamByName('ORCI_COMISSAO').AsCurrency := 0;
      end
      else
      begin
        QueryUpdate.ParamByName('ORCI_COMISSAO').AsCurrency := ((Query.FieldByName('orci_valor_total').AsCurrency * Query.FieldByName('tab_comissao_vend').AsCurrency) / 100);
        QueryUpdate.ParamByName('ORCI_COMISSAO_SUP').AsCurrency := ((Query.FieldByName('orci_valor_total').AsCurrency * Query.FieldByName('tab_comissao_sup').AsCurrency) / 100);
      end;

      QueryUpdate.ExecSQL;

      Query.Next;
    end;

    if (DMOrcamento.fdtrnsOrcamento.Active) then
      DMOrcamento.fdtrnsOrcamento.CommitRetaining;

    //CalculaComissaoOrcamento(pOrcamento);
    {APÓS CALCULAR A COMISSÃO DOS ITENS, CALCULAR A COMISSÃO NA CAPA DO ORÇAMENTO}
    try
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add('select                                                                                             ');
      Query.SQL.Add('sum (coalesce(tb_orcamento_item.orci_comissao, 0)) as TOTAL_COMISSAO_ORCAMENTO,                    ');
      Query.SQL.Add('sum (coalesce(tb_orcamento_item.orci_comissao_sup, 0)) as TOTAL_COMISSAO_SUP,                      ');
      Query.SQL.Add('     tb_orcamento.orc_valor_total                                                                  ');
      Query.SQL.Add('from tb_orcamento_item                                                                             ');
      Query.SQL.Add('   left outer join tb_orcamento on (tb_orcamento_item.orci_empresa = tb_orcamento.orc_empresa)     ');
      Query.SQL.Add('                                and (tb_orcamento_item.orci_orcamento = tb_orcamento.orc_id)       ');
      Query.SQL.Add('where                                                                                              ');
      Query.SQL.Add('   (                                                                                               ');
      Query.SQL.Add('      (tb_orcamento_item.orci_empresa = :orc_empresa)                                              ');
      Query.SQL.Add('   and                                                                                             ');
      Query.SQL.Add('      (tb_orcamento_item.orci_orcamento = :orc_id)                                                 ');
      Query.SQL.Add('   )                                                                                               ');
      Query.SQL.Add('group by tb_orcamento.orc_valor_total                                                              ');
      Query.ParamByName('orc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
      Query.ParamByName('orc_id').AsInteger := pOrcamento;
      Query.Open();

      QueryUpdate.Close;
      QueryUpdate.SQL.Clear;
      QueryUpdate.SQL.Add('update TB_ORCAMENTO                                                                     ');
      QueryUpdate.SQL.Add('set ORC_VALOR_COMISSAO = Cast(:ORC_VALOR_COMISSAO as Numeric(15,2)),                    ');
      QueryUpdate.SQL.Add('    ORC_PERC_COMISSAO = Cast(:ORC_PERC_COMISSAO as Numeric(15,2))                       ');

      if (DMOrcamento.fdqryTB_ECFECF_TIPO_CALC_COMISSAO.AsString = 'S') then
      begin
        QueryUpdate.SQL.Add('    ,ORC_VALOR_COMISSAO_SUP = Cast(:ORC_VALOR_COMISSAO_SUP as Numeric(15,2)),           ');
        QueryUpdate.SQL.Add('    ORC_PERC_COMISSAO_SUP = Cast(:ORC_PERC_COMISSAO_SUP as Numeric(15,2))               ');
      end;

      QueryUpdate.SQL.Add('where (ORC_EMPRESA = :ORC_EMPRESA) and                                                  ');
      QueryUpdate.SQL.Add('      (ORC_ID = :ORC_ID)                                                                ');
      QueryUpdate.ParamByName('orc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
      QueryUpdate.ParamByName('orc_id').AsInteger := pOrcamento;

      QueryUpdate.ParamByName('ORC_VALOR_COMISSAO').AsCurrency := Query.FieldByName('TOTAL_COMISSAO_ORCAMENTO').AsCurrency;

      if (DMOrcamento.fdqryTB_ECFECF_TIPO_CALC_COMISSAO.AsString = 'S') then
        QueryUpdate.ParamByName('ORC_VALOR_COMISSAO_SUP').AsCurrency := Query.FieldByName('TOTAL_COMISSAO_SUP').AsCurrency;

      {PercComissao = (ValorComissao * 100) / ValorTotalOrcamento}
      if (Query.FieldByName('TOTAL_COMISSAO_ORCAMENTO').AsCurrency > 0) then
        QueryUpdate.ParamByName('ORC_PERC_COMISSAO').AsCurrency := ((Query.FieldByName('TOTAL_COMISSAO_ORCAMENTO').AsCurrency * 100)
                                                                  / Query.FieldByName('orc_valor_total').AsCurrency)
      else
        QueryUpdate.ParamByName('ORC_PERC_COMISSAO').AsCurrency := 0;

      {PercComissao = (ValorComissao * 100) / ValorTotalOrcamento}
      if (DMOrcamento.fdqryTB_ECFECF_TIPO_CALC_COMISSAO.AsString = 'S') then
      begin
        if (Query.FieldByName('TOTAL_COMISSAO_SUP').AsCurrency > 0) then
          QueryUpdate.ParamByName('ORC_PERC_COMISSAO_SUP').AsCurrency := ((Query.FieldByName('TOTAL_COMISSAO_SUP').AsCurrency * 100)
                                                                    / Query.FieldByName('orc_valor_total').AsCurrency)
        else
          QueryUpdate.ParamByName('ORC_PERC_COMISSAO_SUP').AsCurrency := 0;
      end;

      QueryUpdate.ExecSQL();
    finally
    end;

  finally
    if (DMOrcamento.fdqryTB_ORCAMENTO.State in [dsInsert, dsEdit]) then
      DMOrcamento.fdqryTB_ORCAMENTO.Post;

    if (DMOrcamento.fdtrnsOrcamento.Active) then
      DMOrcamento.fdtrnsOrcamento.CommitRetaining;
  // Voltar query para Edição
    DMOrcamento.fdqryTB_ORCAMENTO.Refresh;
    DMOrcamento.fdqryTB_ORCAMENTO.Edit;
    FreeAndNil(Query);
    FreeAndNil(QueryUpdate);
  end;
end;

procedure ExcluirOrcamentoItem(pOrcamento, pSequencia: integer);
var
  Query: TFDQuery;
begin
  Query  := TFDQuery.Create(nil);
  try
    //Itens
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;
    // Exclui todos os itens
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_orcamento_item             ');
    Query.SQL.Add(' where (orci_empresa = :orci_empresa) and  ');
    Query.SQL.Add('      (orci_orcamento = :orci_orcamento)   ');
    if (pSequencia > 0) then
      Query.SQL.Add('  and (orci_sequencial = :orci_sequencial)   ');
    Query.ParamByName('orci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('orci_orcamento').AsInteger := pOrcamento;
    if (pSequencia > 0) then
      Query.ParamByName('orci_sequencial').AsInteger := pSequencia;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;

  if (DMOrcamento.fdqryTB_ECFECF_QUAL_ESTOQUE_BAIXAR.AsString = 'P') then
  begin
    UClassProduto.ExcluirMovimentacaoEstoque('ORCAMENTO',
                                             pOrcamento,
                                             pSequencia,
                                             DMOrcamento.fdtrnsOrcamento);
  end
  else
  if (DMOrcamento.fdqryTB_ECFECF_QUAL_ESTOQUE_BAIXAR.AsString = 'L') then
  begin
    UClassProduto.ExcluirMovimentacaoEstoqueNF('ORCAMENTO',
                                               pOrcamento,
                                               pSequencia,
                                               DMOrcamento.fdtrnsOrcamento);
  end;
end;

procedure CancelarItem();
begin
  if (DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_SEQUENCIAL.AsInteger > 0) then
  begin
    // Excluir Pedido de venda
    UClassOrcamento.ExcluirorcamentoItem(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger,
                                         DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_SEQUENCIAL.AsInteger);
    if (DMOrcamento.fdtrnsOrcamento.Active) then
      DMOrcamento.fdtrnsOrcamento.CommitRetaining;
  end;
end;

procedure AcrescimoDescontoOrcamentoItem(pAcresDesc, pIndicador: string; pValor: Currency);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;
    // Exclui todos os itens
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_ORCAMENTO_ITEM set                   ');
    if (pAcresDesc = 'D') then
    begin
      Query.SQL.Add('   ORCI_INDICADOR_DESCONTO = :indicador,        ');
      Query.SQL.Add('   ORCI_STATUS = :Status,                       ');
      Query.SQL.Add('   ORCI_VALOR_DESCONTO = :Valor,                ');
      Query.SQL.Add('   ORCI_INDICADOR_ACRESCIMO = null,             ');
      Query.SQL.Add('   ORCI_VALOR_ACRESCIMO = 0,                    ');
      Query.SQL.Add('   ORCI_VALOR_TOTAL = (ORCI_SUB_TOTAL - :Valor) ');
    end
    else
    if (pAcresDesc = 'A') then
    begin
      Query.SQL.Add('   ORCI_INDICADOR_ACRESCIMO = :indicador,        ');
      Query.SQL.Add('   ORCI_STATUS = ''A'',                          ');
      Query.SQL.Add('   ORCI_VALOR_ACRESCIMO = :Valor,                ');
      Query.SQL.Add('   ORCI_INDICADOR_DESCONTO = null,               ');
      Query.SQL.Add('   ORCI_VALOR_DESCONTO = 0,                      ');
      Query.SQL.Add('   ORCI_VALOR_TOTAL = (ORCI_SUB_TOTAL + :Valor)  ');
    end;
    Query.SQL.Add(' where (ORCI_EMPRESA = :ORCI_EMPRESA) and       ');
    Query.SQL.Add('       (ORCI_ORCAMENTO = :ORCI_ORCAMENTO) and   ');
    Query.SQL.Add('       (ORCI_SEQUENCIAL = :ORCI_SEQUENCIAL)     ');

    Query.ParamByName('orci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('orci_orcamento').AsInteger := DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger;
    Query.ParamByName('orci_sequencial').AsInteger := DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_SEQUENCIAL.AsInteger;
    Query.ParamByName('indicador').AsString := pIndicador;

    if (pIndicador = '%') then
      Query.ParamByName('valor').AsCurrency := ((DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_SUB_TOTAL.AsCurrency * pValor) / 100)
    else
      Query.ParamByName('valor').AsCurrency := pValor;

    if not(TGlobal.GetInstance.EmpTipoEmpresa = 'B') then
    begin
      if (pAcresDesc = 'D') then
      begin
        if (pValor > 0) then
          Query.ParamByName('Status').AsString := 'D'
        else
          Query.ParamByName('Status').AsString := 'A';
      end;
    end
    else
    begin
      if (DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_STATUS.AsString = 'R') then
      begin
        Query.ParamByName('Status').AsString := DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_STATUS.AsString;
      end
      else
      begin
        if (pValor > 0) then
          Query.ParamByName('Status').AsString := 'D'
        else
          Query.ParamByName('Status').AsString := 'A';
      end;
    end;

    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  if (DMOrcamento.fdtrnsOrcamento.Active) then
    DMOrcamento.fdtrnsOrcamento.CommitRetaining;
end;

procedure AlteraValorProdutoOrcamentoItem(pValor: Currency);
var
  Query: TFDQuery;
  vObjProdutoDes: TProduto;
begin
  Query := TFDQuery.Create(nil);
  try
    vObjProdutoDes := UClassProduto.RetornarDadosProdutoFrenteFiscal(DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_PRODUTO.AsInteger);

    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_ORCAMENTO_ITEM set                   ');
    Query.SQL.Add('   ORCI_VALOR_UNITARIO = :pValor,               ');
    Query.SQL.Add('   ORCI_SUB_TOTAL     = :pValorSubTotal,        ');
    Query.SQL.Add('   ORCI_STATUS        = :pStatus,               ');
    Query.SQL.Add('   ORCI_VALOR_TOTAL = :pValorTotalItem          ');
    Query.SQL.Add(' where (ORCI_EMPRESA = :ORCI_EMPRESA) and       ');
    Query.SQL.Add('       (ORCI_ORCAMENTO = :ORCI_ORCAMENTO) and   ');
    Query.SQL.Add('       (ORCI_SEQUENCIAL = :ORCI_SEQUENCIAL)     ');
    Query.ParamByName('orci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('orci_orcamento').AsInteger := DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger;
    Query.ParamByName('orci_sequencial').AsInteger := DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_SEQUENCIAL.AsInteger;

    if not(TGlobal.GetInstance.EmpTipoEmpresa = 'B') then
    begin
      Query.ParamByName('pValor').AsCurrency := pValor;
      Query.ParamByName('pValorTotalItem').AsCurrency := TGlobal.GetInstance.Arredondar(((pValor * DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_QUANTIDADE.AsCurrency)
                                                           - DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_VALOR_DESCONTO.AsCurrency
                                                           + DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_VALOR_ACRESCIMO.AsCurrency), 2);
    end
    else
    begin
      if (DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_STATUS.AsString = 'R') then
      begin
        Query.ParamByName('pValor').AsCurrency := (pValor * -1);
        Query.ParamByName('pValorTotalItem').AsCurrency := (TGlobal.GetInstance.Arredondar(((pValor * DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_QUANTIDADE.AsCurrency)
                                                             - DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_VALOR_DESCONTO.AsCurrency
                                                             + DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_VALOR_ACRESCIMO.AsCurrency), 2) * -1);
      end
      else
      begin
        Query.ParamByName('pValor').AsCurrency := pValor;
        Query.ParamByName('pValorTotalItem').AsCurrency := TGlobal.GetInstance.Arredondar(((pValor * DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_QUANTIDADE.AsCurrency)
                                                             - DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_VALOR_DESCONTO.AsCurrency
                                                             + DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_VALOR_ACRESCIMO.AsCurrency), 2);
      end;
    end;

    Query.ParamByName('pValorSubTotal').AsCurrency  := TGlobal.GetInstance.Arredondar((Query.ParamByName('pValor').AsCurrency *
                                                                                       DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_QUANTIDADE.AsCurrency), 2);

    if not(TGlobal.GetInstance.EmpTipoEmpresa = 'B') then
    begin
      if (vObjProdutoDes.PrdAplicaDesconto = 'N') then
        Query.ParamByName('pStatus').AsString           := 'X'
      else
        Query.ParamByName('pStatus').AsString           := 'L';
    end
    else
    begin
      Query.ParamByName('pStatus').AsString := DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_STATUS.AsString;
    end;

    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
    FreeAndNil(vObjProdutoDes);
  end;
  if (DMOrcamento.fdtrnsOrcamento.Active) then
    DMOrcamento.fdtrnsOrcamento.CommitRetaining;
end;

procedure MovimentarEstoqueItem(pAcao : string; pOrcamento, pSegItem, pProduto, pGrade: Integer; pQtde: Currency; pCustoDia: Currency = 0);
var
  objProdutoMov: TProdutoItem;
begin
  // Alimentar Objeto ProdutoItem para inclusão do registro de Movimentação
  objProdutoMov := TProdutoItem.Create;
  try
    objProdutoMov.PrdmProduto          := pProduto;

    objProdutoMov.PrdmOrigemMovimento  := 'ORCAMENTO';

    objProdutoMov.PrdmOrigemNumero     := pOrcamento;
    objProdutoMov.PrdmOrigemItem       := pSegItem;
    objProdutoMov.PrdmUsuario          := TGlobal.GetInstance.UsuId;
    objProdutoMov.PrdmQuantidade       := pQtde;
    objProdutoMov.PrdmDtLancamento     := getNow();
    objProdutoMov.PrdmCustoDia         := pCustoDia;

    if (TGlobal.GetInstance.EmpTipoEmpresa = 'B') then
      objProdutoMov.PrdmSetor := TGlobal.GetInstance.UsuSetorMov;

    if (pAcao = 'I') or (pAcao = 'A') then
    begin
      objProdutoMov.PrdmDtMovimento      := getNow;
      objProdutoMov.PrdmTipo             := 'SAI';

      objProdutoMov.PrdmHistorico        := 'SAÍDA REFERENTE A PRE-VENDA: '+ IntToStr(pOrcamento);
    end
    else
    // Se for Cancelamento
    if (pAcao = 'C') then
    begin
      objProdutoMov.PrdmDtMovimento      := Date;
      // Se for Cancelamento de uma nota de Saída lança movimentação de Entrada
      objProdutoMov.PrdmTipo           := 'ENT';

      objProdutoMov.PrdmHistorico      := 'ENTRADA REFERENTE AO CANCELAMENTO DA PRE-VENDA: '+ IntToStr(pOrcamento);
    end
    else
    // Se for Devolução
    if (pAcao = 'R') then
    begin
      objProdutoMov.PrdmDtMovimento      := Date;
      // Se for Cancelamento de uma nota de Saída lança movimentação de Entrada
      objProdutoMov.PrdmTipo           := 'ENT';

      objProdutoMov.PrdmHistorico      := 'ENTRADA REFERENTE A DEVOLUÇÃO DA PRE-VENDA: '+ IntToStr(pOrcamento);
    end;

    // Incluir Movimentação para o Produto
    UClassProduto.IncluirMovimentacaoProduto(objProdutoMov, DMOrcamento.fdtrnsOrcamento);
  finally
    FreeAndNil(objProdutoMov);
  end;
end;

procedure MovimentarEstoqueItemNF(pAcao : string; pOrcamento, pSegItem, pProduto, pGrade: Integer; pQtde: Currency; pCustoDia: Currency = 0);
var
  objProdutoMov: TProdutoItem;
begin
  // Alimentar Objeto ProdutoItem para inclusão do registro de Movimentação
  objProdutoMov := TProdutoItem.Create;
  try
    objProdutoMov.PrdmProduto          := pProduto;

    objProdutoMov.PrdmOrigemMovimento  := 'ORCAMENTO';

    objProdutoMov.PrdmOrigemNumero     := pOrcamento;
    objProdutoMov.PrdmOrigemItem       := pSegItem;
    objProdutoMov.PrdmUsuario          := TGlobal.GetInstance.UsuId;
    objProdutoMov.PrdmQuantidade       := pQtde;
    objProdutoMov.PrdmDtLancamento     := getNow();
    objProdutoMov.PrdmCustoDia         := pCustoDia;

    if (pAcao = 'I') or (pAcao = 'A') then
    begin
      objProdutoMov.PrdmDtMovimento      := getNow;
      objProdutoMov.PrdmTipo             := 'SAI';

      objProdutoMov.PrdmHistorico        := 'SAÍDA REFERENTE A PRE-VENDA: '+ IntToStr(pOrcamento);
    end
    else
    // Se for Cancelamento
    if (pAcao = 'C') then
    begin
      objProdutoMov.PrdmDtMovimento      := Date;
      // Se for Cancelamento de uma nota de Saída lança movimentação de Entrada
      objProdutoMov.PrdmTipo           := 'ENT';

      objProdutoMov.PrdmHistorico      := 'ENTRADA REFERENTE AO CANCELAMENTO DA PRE-VENDA: '+ IntToStr(pOrcamento);
    end
    else
    // Se for Devolução
    if (pAcao = 'R') then
    begin
      objProdutoMov.PrdmDtMovimento      := Date;
      // Se for Cancelamento de uma nota de Saída lança movimentação de Entrada
      objProdutoMov.PrdmTipo           := 'ENT';

      objProdutoMov.PrdmHistorico      := 'ENTRADA REFERENTE A DEVOLUÇÃO DA PRE-VENDA: '+ IntToStr(pOrcamento);
    end;

    // Incluir Movimentação para o Produto
    UClassProduto.IncluirMovimentacaoProdutoNF(objProdutoMov, DMOrcamento.fdtrnsOrcamento);
  finally
    FreeAndNil(objProdutoMov);
  end;
end;

procedure CancelarMovimentacaoEstoque(pAcao : string);
begin
  DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.DisableConstraints;
  DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.First;
  while not(DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.Eof) do
  begin
    if (DMOrcamento.fdqryTB_ECFECF_QUAL_ESTOQUE_BAIXAR.AsString = 'P') then
    begin
      UClassOrcamento.MovimentarEstoqueItem('C',
                                            DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_ORCAMENTO.AsInteger,
                                            DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_SEQUENCIAL.AsInteger,
                                            DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_PRODUTO.AsInteger,
                                            DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_GRADE.AsInteger,
                                            DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_QTDE_ESTOQUE.AsCurrency);
    end
    else
    if (DMOrcamento.fdqryTB_ECFECF_QUAL_ESTOQUE_BAIXAR.AsString = 'L') then
    begin
      UClassOrcamento.MovimentarEstoqueItemNF('C',
                                              DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_ORCAMENTO.AsInteger,
                                              DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_SEQUENCIAL.AsInteger,
                                              DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_PRODUTO.AsInteger,
                                              DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_GRADE.AsInteger,
                                              DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_QTDE_ESTOQUE.AsCurrency);
    end;
    DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.Next;
  end;
  DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.EnableControls;
end;

procedure FiltrarQueryItens(pValor: string);
var
  vObjProduto: TProduto;
  vobjProdCodBarras: TProdutoCodBarras;
  vQtde: Real;
  vProdutoId: Integer;
begin
  try
    // Buscar Id do produto pelo Codigo de barras
    vobjProdCodBarras := UClassProduto.RetonarProdutoCodBarras(pValor);
    try
      vProdutoId := vobjProdCodBarras.PrdcProduto;
    finally
      FreeAndNil(vobjProdCodBarras);
    end;

    // Se não encontrar pelo cod barras busca pelo ID
    if (vProdutoId = 0) then
      vProdutoId := StrToIntDef(pValor, 0);

    //vObjProduto := UClassProduto.RetornarDadosProdutoCompraVenda(vProdutoId);
    vObjProduto := UClassProduto.RetornarDadosProduto(vProdutoId);
    DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.Filtered := False;
    DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.Filter := 'ORCI_PRODUTO = ' + IntToStr(vObjProduto.PrdID);
    DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.Filtered := True;
  finally
    FreeAndNil(vObjProduto);
  end;
end;

procedure LimparQueryItens();
begin
  DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.Filtered := False;
end;

// Finalizar
procedure AbrirListaFormaPagto();
begin
  DMOrcamento.fdqryLISTA_FORMA_PGTO.Close;
  DMOrcamento.fdqryLISTA_FORMA_PGTO.ParamByName('fpg_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrcamento.fdqryLISTA_FORMA_PGTO.Open;

  DMAutoAtendimento.fdqryLISTA_FORMA_PGTO.Close;
  DMAutoAtendimento.fdqryLISTA_FORMA_PGTO.ParamByName('fpg_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMAutoAtendimento.fdqryLISTA_FORMA_PGTO.Open;
end;

procedure AbrirFormasPagto();
begin
//  DMOrcamento.fdmtbFormasPagto.Close;
//  DMOrcamento.fdmtbFormasPagto.Open;
//  DMOrcamento.fdmtbFormasPagto.EmptyDataSet;
//
//  if (FrmLoadingNFe = nil) then
//  begin
//    DMOrcamento.fdmtbFormasPagto.Insert;
//    DMOrcamento.fdmtbFormasPagtoDESCRICAO.AsString := 'CONDICIONAL';
//    DMOrcamento.fdmtbFormasPagtoESPECIE_MOEDA.AsString := 'IN';
//    DMOrcamento.fdmtbFormasPagto.Post;
//  end;
//
//  DMOrcamento.fdmtbFormasPagto.Insert;
//  DMOrcamento.fdmtbFormasPagtoDESCRICAO.AsString := 'CHEQUE';
//  DMOrcamento.fdmtbFormasPagtoESPECIE_MOEDA.AsString := 'CH';
//  DMOrcamento.fdmtbFormasPagto.Post;
//
//  DMOrcamento.fdmtbFormasPagto.Insert;
//  DMOrcamento.fdmtbFormasPagtoDESCRICAO.AsString := 'PRAZO';
//  DMOrcamento.fdmtbFormasPagtoESPECIE_MOEDA.AsString := 'PZ';
//  DMOrcamento.fdmtbFormasPagto.Post;
//
//  DMOrcamento.fdmtbFormasPagto.Insert;
//  DMOrcamento.fdmtbFormasPagtoDESCRICAO.AsString := 'CARTAO CREDITO';
//  DMOrcamento.fdmtbFormasPagtoESPECIE_MOEDA.AsString := 'CC';
//  DMOrcamento.fdmtbFormasPagto.Post;
//
//  DMOrcamento.fdmtbFormasPagto.Insert;
//  DMOrcamento.fdmtbFormasPagtoDESCRICAO.AsString := 'CARTAO DEBITO';
//  DMOrcamento.fdmtbFormasPagtoESPECIE_MOEDA.AsString := 'CD';
//  DMOrcamento.fdmtbFormasPagto.Post;
//
//  DMOrcamento.fdmtbFormasPagto.Insert;
//  DMOrcamento.fdmtbFormasPagtoDESCRICAO.AsString := 'DINHEIRO';
//  DMOrcamento.fdmtbFormasPagtoESPECIE_MOEDA.AsString := 'DN';
//  DMOrcamento.fdmtbFormasPagto.Post;
end;

function ProximaParcela(pOrcamento: Integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_orcamento_parcela.orcp_parcela), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_orcamento_parcela                                                 ');
    Query.SQL.Add('where                                                                     ');
    Query.SQL.Add('  (tb_orcamento_parcela.orcp_empresa   = :orcp_empresa) and              ');
    Query.SQL.Add('  (tb_orcamento_parcela.orcp_orcamento = :orcp_orcamento)        ');
    Query.ParamByName('orcp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('orcp_orcamento').AsInteger := pOrcamento;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

procedure IncluirOrcamentoParcela(pEspecie, pFormaNFCe, pFormaPgto, pPlano: string; pValor: Currency; pIDFormaPgto: integer);
begin
  UClassOrcamento.AbrirQueryListaParcelas(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger);

  if (DMOrcamento.fdqryLISTA_ORCAMENTO_PARCELA.Locate('orcp_especie_moeda', pEspecie)) then
  begin
    DMOrcamento.fdqryLISTA_ORCAMENTO_PARCELA.Edit;
    DMOrcamento.fdqryLISTA_ORCAMENTO_PARCELAORCP_VALOR.AsCurrency := DMOrcamento.fdqryLISTA_ORCAMENTO_PARCELAORCP_VALOR.AsCurrency  + TGlobal.GetInstance.Arredondar(pValor, 2);
  end
  else
  begin
    DMOrcamento.fdqryLISTA_ORCAMENTO_PARCELA.Insert;
    DMOrcamento.fdqryLISTA_ORCAMENTO_PARCELAORCP_EMPRESA.AsInteger         := TGlobal.GetInstance.EmpId;
    DMOrcamento.fdqryLISTA_ORCAMENTO_PARCELAORCP_ORCAMENTO.AsInteger       := DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger;
    DMOrcamento.fdqryLISTA_ORCAMENTO_PARCELAORCP_PARCELA.AsInteger         := UClassOrcamento.ProximaParcela(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger);
    DMOrcamento.fdqryLISTA_ORCAMENTO_PARCELAORCP_ESPECIE_MOEDA.AsString    := pEspecie;
    DMOrcamento.fdqryLISTA_ORCAMENTO_PARCELAORCP_FORMA_PAGTO_NFE.AsString  := pFormaNFCe;
    DMOrcamento.fdqryLISTA_ORCAMENTO_PARCELAORCP_DESCRICAO.AsString        := pFormaPgto;
    DMOrcamento.fdqryLISTA_ORCAMENTO_PARCELAORCP_ESPECIE_MOEDA.AsString    := pEspecie;
    DMOrcamento.fdqryLISTA_ORCAMENTO_PARCELAORCP_PLANO_CONTAS.AsString     := pPlano;
    DMOrcamento.fdqryLISTA_ORCAMENTO_PARCELAORCP_VALOR.AsCurrency          := TGlobal.GetInstance.Arredondar(pValor, 2);
    DMOrcamento.fdqryLISTA_ORCAMENTO_PARCELAORCP_FORMA_PAGTO.AsInteger     := pIDFormaPgto;
  end;
   // 5 - Aplicar um commit não cíclico
  DMOrcamento.fdqryLISTA_ORCAMENTO_PARCELA.Post;
  if (DMOrcamento.fdtrnsOrcamento.Active) then
    DMOrcamento.fdtrnsOrcamento.CommitRetaining;
end;

procedure GerarFinanceiro(pPercComissao, pPercComissaoSup: Currency);
var
  objRecebimento: TRecebimento;
  objRecebimentoItem: TRecebimentoItem;
  Query: TFDQuery;
  vValorTotal, vValorRecebimento, vValorComissao, vValorComissaoSup: Currency;
  vEspecieMoeda: String;
  Registro: TBookmark;
begin
  // Se valor pago maior ou igual Valor total, pula esse blo e vai para finalizar cupom
  vValorcomissao := 0;
  vValorcomissaoSup := 0;
  vValorTotal := (DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_TOTAL.AsCurrency - (DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_PARCELADO.AsCurrency +
                                                                             DMOrcamento.fdqryTB_ORCAMENTOORC_TOTAL_BRINDE.AsCurrency));
  vValorcomissao := TGlobal.GetInstance.Arredondar(((vValorTotal * pPercComissao) / 100), 2);
  vValorComissaoSup := TGlobal.GetInstance.Arredondar(((vValorTotal * pPercComissaoSup) / 100), 2);
  if not(vValorTotal > 0) then
    Exit;
  objRecebimento := TRecebimento.Create;
  try
    objRecebimento.RecTipo             := 'DP';
    objRecebimento.RecStatus           := 'AB';
    objRecebimento.RecCliente          := DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsInteger;
    objRecebimento.RecDtEmissao        := getDate;
    objRecebimento.RecDtVencimento     := getDate; // Verificar Vencimento
    objRecebimento.RecDtLancamento     := getNow();
    objRecebimento.RecDocumento        := 'O' + DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsString + '-E';
    objRecebimento.RecValor            := vValorTotal;
    objRecebimento.RecPercComissao     := pPercComissao;
    objRecebimento.RecValorComissao    := vValorComissao;
    objRecebimento.RecPercComissaoSup  := pPercComissaoSup;
    objRecebimento.RecValorComissaoSup := vValorComissaoSup;
    objRecebimento.RecVendedor         := DMOrcamento.fdqryTB_ORCAMENTOORC_VENDEDOR.AsInteger;
    objRecebimento.RecAberto           := 'S';
    objRecebimento.RecUsuario          := TGlobal.GetInstance.UsuId;
    objRecebimento.RecOrigem           := 'ORCAMENTO';
    objRecebimento.RecIdOrigem         := DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger;
    objRecebimento.RecObservacao       := 'INCLUSÃO DO RECEBIMENTO PELO ORCAMENTO: ' + DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsString;
    objRecebimento.RecSistema          := 'N';
    objRecebimento.RecPagoCartao       := 'N';
    objRecebimento.RecVendedor         := DMOrcamento.fdqryTB_ORCAMENTOORC_VENDEDOR.AsInteger;
    objRecebimento.RecSupervisor       := DMOrcamento.fdqryTB_ORCAMENTOORC_SUPERVISOR.AsInteger;
    UClassRecebimento.IncluirRecebimento(objRecebimento, DMOrcamento.fdtrnsOrcamento);
  finally
    FreeAndNil(objRecebimento);
  end;

  DMOrcamento.fdqryLISTA_ORCAMENTO_PARCELA.DisableControls;
  Query := TFDQuery.Create(nil);
  try
    // Buscar ID do Recebimento que será baixado
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;
    Query.SQL.Add(' select first 1 tb_recebimento.rec_id from tb_recebimento ');
    Query.SQL.Add(' where                                                    ');
    Query.SQL.Add('       (tb_recebimento.rec_empresa = :rec_empresa)        ');
    Query.SQL.Add('    and                                                   ');
    Query.SQL.Add('       (tb_recebimento.rec_origem = :rec_origem)          ');
    Query.SQL.Add('    and                                                   ');
    Query.SQL.Add('       (tb_recebimento.rec_id_origem = :rec_id_origem)    ');
    Query.SQL.Add('    and                                                   ');
    Query.SQL.Add('       (tb_recebimento.rec_sistema = :rec_sistema)        ');
    Query.SQL.Add(' order by tb_recebimento.rec_id desc                      ');
    Query.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('rec_origem').AsString := 'ORCAMENTO';
    Query.ParamByName('rec_id_origem').AsInteger := DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger;
    Query.ParamByName('rec_sistema').AsString := 'N';
    Query.Open();
    DMOrcamento.fdqryLISTA_ORCAMENTO_PARCELA.First;
    while not(DMOrcamento.fdqryLISTA_ORCAMENTO_PARCELA.Eof) do
    begin
      if (DMOrcamento.fdqryLISTA_ORCAMENTO_PARCELAORCP_ESPECIE_MOEDA.AsString = 'PZ')  then
      begin
        DMOrcamento.fdqryLISTA_ORCAMENTO_PARCELA.Next;
        Continue;
      end;

      vValorRecebimento := (DMOrcamento.fdqryLISTA_ORCAMENTO_PARCELAORCP_VALOR.AsCurrency);

      if (DMOrcamento.fdqryLISTA_ORCAMENTO_PARCELAORCP_ESPECIE_MOEDA.AsString = 'CD') then
        vEspecieMoeda := 'CC'
      else
        vEspecieMoeda := DMOrcamento.fdqryLISTA_ORCAMENTO_PARCELAORCP_ESPECIE_MOEDA.AsString;

      // Incluir Baixar Recebimento com Entrada
      objRecebimentoItem := TRecebimentoItem.Create;
      try
        if (Query.RecordCount > 0) then
        begin
          objRecebimentoItem.RitRecebimento     := Query.FieldByName('rec_id').AsInteger;
          objRecebimentoItem.RitAcao            := 'RC';
          objRecebimentoItem.RitDtAcao          := getDate;
          objRecebimentoItem.RitValor           := vValorRecebimento;
          objRecebimentoItem.RitHistorico       := 'BAIXA REFERENTE A RECEBIMENTO À VISTA';
          objRecebimentoItem.RitDtLancamento    := getNow;
          objRecebimentoItem.RitOrigemMovimento := 'ORCAMENTO';
          objRecebimentoItem.RitOrigemNumero    := DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger;
          objRecebimentoItem.RitUsuario         := TGlobal.GetInstance.UsuId;
          objRecebimentoItem.RitEspecieMoeda    := vEspecieMoeda;
          UClassRecebimento.LancarBaixaRecebimento(objRecebimentoItem, DMOrcamento.fdtrnsOrcamento);
        end
        else
          raise Exception.Create('Erro ao lançar Entrada do Recebimento.');
      finally
        FreeAndNil(objRecebimentoItem);
      end;
      DMOrcamento.fdqryLISTA_ORCAMENTO_PARCELA.Next;
    end;

    //Se existir valor de troco lnça negativo como Dinheiro
    if (DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_TROCO.AsCurrency > 0) then
    begin
      objRecebimentoItem := TRecebimentoItem.Create;
      try
        objRecebimentoItem.RitRecebimento     := Query.FieldByName('rec_id').AsInteger;
        objRecebimentoItem.RitAcao            := 'RC';
        objRecebimentoItem.RitDtAcao          := getDate;
        objRecebimentoItem.RitValor           := (DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_TROCO.AsCurrency * -1);
        objRecebimentoItem.RitHistorico       := 'LANCAMENTO DE TROCO EM DINHEIRO';
        objRecebimentoItem.RitDtLancamento    := getNow;
        objRecebimentoItem.RitOrigemMovimento := 'ORCAMENTO';
        objRecebimentoItem.RitOrigemNumero    := DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger;
        objRecebimentoItem.RitUsuario         := TGlobal.GetInstance.UsuId;
        objRecebimentoItem.RitEspecieMoeda    := 'DN';
        UClassRecebimento.LancarBaixaRecebimento(objRecebimentoItem, DMOrcamento.fdtrnsOrcamento);
      finally
        FreeAndNil(objRecebimentoItem);
      end;
    end;
  finally
    FreeAndNil(Query);
    DMOrcamento.fdqryLISTA_ORCAMENTO_PARCELA.EnableControls;
  end;
end;

// Financeiro
procedure AbrirQueryListaParcelas(pOrcamento: integer);
begin
  DMOrcamento.fdqryLISTA_ORCAMENTO_PARCELA.Close;
  DMOrcamento.fdqryLISTA_ORCAMENTO_PARCELA.ParamByName('orcp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrcamento.fdqryLISTA_ORCAMENTO_PARCELA.ParamByName('orcp_orcamento').AsInteger := pOrcamento;
  DMOrcamento.fdqryLISTA_ORCAMENTO_PARCELA.Open();
end;

procedure FecharQueryListaParcelas();
begin
  DMOrcamento.fdqryLISTA_ORCAMENTO_PARCELA.Close;
end;

procedure ExcluirOrcamentoParcelas(pOrcamento: Integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;
    // Exclui todos os itens
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_orcamento_parcela             ');
    Query.SQL.Add(' where (orcp_empresa = :orcp_empresa) and  ');
    Query.SQL.Add('      (orcp_orcamento = :orcp_orcamento)   ');
    Query.ParamByName('orcp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('orcp_orcamento').AsInteger := pOrcamento;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure CancelarFinalizacao();
begin
  DMOrcamento.fdqryTB_ORCAMENTOORC_INDICADOR_ACRESCIMO.Clear;
  DMOrcamento.fdqryTB_ORCAMENTOORC_INDICADOR_DESCONTO.Clear;
  DMOrcamento.fdqryTB_ORCAMENTOORC_ACRESCIMO_VALOR.AsCurrency := 0;
  DMOrcamento.fdqryTB_ORCAMENTOORC_DESCONTO_VALOR.AsCurrency := 0;
  UClassOrcamento.CalcularOrcamento;
  UClassOrcamento.ExcluirOrcamentoParcelas(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger);
  UClassChequeRecebido.ExcluirChequesGerados('ORCAMENTO', DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger, DMOrcamento.fdtrnsOrcamento);
  DMOrcamento.fdqryLISTA_ORCAMENTO_PARCELA.Refresh;
  UclassOrcamento.MudarStatusOrcamento('D');
  UClassOrcamento.CalcularOrcamento;
  if (DMOrcamento.fdtrnsOrcamento.Active) then
    DMOrcamento.fdtrnsOrcamento.CommitRetaining;
end;

procedure AbrirQueryListaRecebimentos(pOrcamento: integer);
begin
  DMOrcamento.fdqryLISTA_RECEBIMENTO.Close;
  DMOrcamento.fdqryLISTA_RECEBIMENTO.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrcamento.fdqryLISTA_RECEBIMENTO.ParamByName('rec_id_origem').AsInteger := pOrcamento;
  DMOrcamento.fdqryLISTA_RECEBIMENTO.Open();
end;

procedure FecharQueryListaRecebimentos();
begin
  DMOrcamento.fdqryLISTA_RECEBIMENTO.Close;
end;

procedure AbrirQueryListaCheques(pOrcamento: integer);
begin
  DMOrcamento.fdqryLISTA_CHEQUE_RECEBIDO.Close;
  DMOrcamento.fdqryLISTA_CHEQUE_RECEBIDO.ParamByName('chr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrcamento.fdqryLISTA_CHEQUE_RECEBIDO.ParamByName('orcamento').AsInteger := pOrcamento;
  DMOrcamento.fdqryLISTA_CHEQUE_RECEBIDO.Open();
end;

procedure FecharQueryListaCheques();
begin
  DMOrcamento.fdqryLISTA_CHEQUE_RECEBIDO.Close;
end;

procedure GerarFinanceiroPrazo(pNrParcelas, pIntDias, pEntrada: Integer; pValor, pPercComissao, pPercComissaoSup: Currency);
var
  vValorTotalParcelado, vValorParcela, vValorComissao, vValorComissaoSup : Currency;
  vParcela: Integer;
  objRecebimento: TRecebimento;
  objCliente: TCliente;
  vDtUltVcto: TDate;
begin
  vValorTotalParcelado := 0;
  vValorComissao := 0;
  vValorComissaoSup := 0;
  vValorParcela := TGlobal.GetInstance.Arredondar((pValor / pNrParcelas), 2);
  vValorcomissao := TGlobal.GetInstance.Arredondar(((vValorParcela * pPercComissao) / 100), 2);
  vValorcomissaoSup := TGlobal.GetInstance.Arredondar(((vValorParcela * pPercComissaoSup) / 100), 2);
  vDtUltVcto := 0;
  for vParcela := 1 to pNrParcelas do
  begin
    if (vParcela = pNrParcelas) then
      vValorParcela := pValor - vValorTotalParcelado;

    vValorTotalParcelado := vValorTotalParcelado + vValorParcela;

    objRecebimento := TRecebimento.Create;
    try
      objRecebimento.RecTipo          := 'DP';
      objRecebimento.RecStatus        := 'AB';
      objRecebimento.RecCliente       := DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsInteger;
      objRecebimento.RecDtEmissao     := getDate;

      //Se houver entrada
      if ((vParcela = 1) and (pEntrada > 0)) then
      begin
        objRecebimento.RecDtVencimento  := getDate + (pEntrada * vParcela);
      end
      else
      if (pEntrada > 0) then
        objRecebimento.RecDtVencimento  := getDate + (pIntDias * (vParcela - 1))
      else
        objRecebimento.RecDtVencimento  := getDate + (pIntDias * vParcela);

      objRecebimento.RecDtLancamento  := getNow();
      objRecebimento.RecDocumento     := 'O' + DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsString+ '-' + IntToStr(vParcela);
      objRecebimento.RecValor         :=  vValorParcela;
      objRecebimento.RecPercComissao  :=  pPercComissao;
      objRecebimento.RecValorComissao :=  vValorComissao;
      objRecebimento.RecPercComissaoSup  :=  pPercComissaoSup;
      objRecebimento.RecValorComissaoSup :=  vValorComissaoSup;
      objRecebimento.RecVendedor      :=  DMOrcamento.fdqryTB_ORCAMENTOORC_VENDEDOR.AsInteger;
      objRecebimento.RecAberto        := 'S';
      objRecebimento.RecUsuario       :=  TGlobal.GetInstance.UsuId;
      objRecebimento.RecOrigem        := 'ORCAMENTO';
      objRecebimento.RecIdOrigem      := DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger;
      objRecebimento.RecObservacao    := 'INCLUSÃO DO RECEBIMENTO PELO ORCAMENTO: ' + DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsString;
      objRecebimento.RecSistema       := 'N';
      objRecebimento.RecPagoCartao    := 'N';
      objRecebimento.RecVendedor      := DMOrcamento.fdqryTB_ORCAMENTOORC_VENDEDOR.AsInteger;
      objRecebimento.RecSupervisor    := DMOrcamento.fdqryTB_ORCAMENTOORC_SUPERVISOR.AsInteger;
      objRecebimento.RecObservacao    := Trim(Copy(DMOrcamento.fdqryTB_ORCAMENTOORC_OBSERVACAO.AsString, 1 ,80));
      objCliente := UClassCliente.RetornarDadosCliente(DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsInteger);
      try
        objRecebimento.RecDiasCarencia    := objCliente.CliDiasCarencia;
      finally
        FreeAndNil(objCliente);
      end;
      UClassRecebimento.IncluirRecebimento(objRecebimento, DMOrcamento.fdtrnsOrcamento);
    finally
      FreeAndNil(objRecebimento);
    end;
  end;
  DMOrcamento.fdqryTB_ORCAMENTOORC_NR_PARCELAS.AsInteger := pNrParcelas;
  DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_PARCELADO.AsCurrency := vValorTotalParcelado;
end;

procedure GerarFinanceiroCartaoCredito(pNrParcelas, pIntDias: Integer; pValor, pPercComissao, pPercComissaoSup: Currency);
var
  vValorTotalParcelado, vValorParcela, vValorcomissao, vValorcomissaoSup : Currency;
  vParcela: Integer;
  objRecebimento: TRecebimento;
begin
  vValorTotalParcelado := 0;
  vValorcomissao := 0;
  vValorcomissaoSup := 0;
  vValorParcela := TGlobal.GetInstance.Arredondar((pValor / pNrParcelas), 2);
  vValorcomissao := TGlobal.GetInstance.Arredondar(((vValorParcela * pPercComissao) / 100), 2);
  vValorcomissaoSup := TGlobal.GetInstance.Arredondar(((vValorParcela * pPercComissaoSup) / 100), 2);
  for vParcela := 1 to pNrParcelas do
  begin
    if (vParcela = pNrParcelas) then
      vValorParcela := pValor - vValorTotalParcelado;

    vValorTotalParcelado := vValorTotalParcelado + vValorParcela;

    objRecebimento := TRecebimento.Create;
    try
      objRecebimento.RecTipo          := 'DP';
      objRecebimento.RecStatus        := 'PC';
      objRecebimento.RecCliente       := DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsInteger;
      objRecebimento.RecDtEmissao     := getDate;
      objRecebimento.RecDtVencimento  := getDate + (pIntDias * vParcela);
      objRecebimento.RecDtLancamento  := getNow();
      objRecebimento.RecDocumento     := 'O' + DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsString+ '-' + IntToStr(vParcela);
      objRecebimento.RecValor         :=  vValorParcela;
      objRecebimento.RecPercComissao  :=  pPercComissao;
      objRecebimento.RecValorComissao :=  vValorComissao;
      objRecebimento.RecPercComissaoSup  :=  pPercComissaoSup;
      objRecebimento.RecValorComissaoSup :=  vValorcomissaoSup;
      objRecebimento.RecVendedor      :=  DMOrcamento.fdqryTB_ORCAMENTOORC_VENDEDOR.AsInteger;
      objRecebimento.RecAberto        := 'S';
      objRecebimento.RecUsuario       :=  TGlobal.GetInstance.UsuId;
      objRecebimento.RecOrigem        := 'ORCAMENTO';
      objRecebimento.RecIdOrigem      := DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger;
      objRecebimento.RecObservacao    := 'INCLUSÃO DO RECEBIMENTO PELO ORCAMENTO: ' + DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsString;
      objRecebimento.RecSistema       := 'N';
      objRecebimento.RecPagoCartao    := 'S';
      objRecebimento.RecVendedor      := DMOrcamento.fdqryTB_ORCAMENTOORC_VENDEDOR.AsInteger;
      objRecebimento.RecSupervisor    := DMOrcamento.fdqryTB_ORCAMENTOORC_SUPERVISOR.AsInteger;
      UClassRecebimento.IncluirRecebimento(objRecebimento, DMOrcamento.fdtrnsOrcamento);
    finally
      FreeAndNil(objRecebimento);
    end;
  end;
  DMOrcamento.fdqryTB_ORCAMENTOORC_NR_PARCELAS.AsInteger := pNrParcelas;
  DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_PARCELADO.AsCurrency := vValorTotalParcelado;
end;

procedure CancelarFinanceiroPrazo();
begin
  // Excluir Recebimentos Gerados para Gerar novamente
  UClassRecebimento.ExcluirRecebimentosGerados('ORCAMENTO', DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger, DMOrcamento.fdtrnsOrcamento);

  if (DMOrcamento.fdqryLISTA_RECEBIMENTO.Active) then
    DMOrcamento.fdqryLISTA_RECEBIMENTO.Refresh;

  DMOrcamento.fdqryTB_ORCAMENTOORC_NR_PARCELAS.Clear;
  DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_PARCELADO.Clear;
end;

// Permissoes ECF
procedure AbrirQueryPermissoes(pSenha: String);
begin
  // Abrir Query para manutenção de Cupom Fiscal
  DMOrcamento.fdqryTB_PERMISSOES_ECF.Close;
  DMOrcamento.fdqryTB_PERMISSOES_ECF.ParamByName('per_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrcamento.fdqryTB_PERMISSOES_ECF.ParamByName('per_senha').AsString    := pSenha;
  DMOrcamento.fdqryTB_PERMISSOES_ECF.Open;
end;

procedure FecharQueryPermissoes();
begin
  DMOrcamento.fdqryTB_PERMISSOES_ECF.Close;
end;

// Impressao
procedure AbrirQueryImpressao(pOrcamento: Integer; pCliente: Integer = 0);
begin
  // AbrirQuery Itens
  if (vImpTipo <> 'F') then
    UClassOrcamento.AbrirQueryImpressaoItens(pOrcamento);

  // Abrir Query forma pgto do orcamento
  DMOrcamento.fdqryIMP_FORMA_PGTO.Close;
  DMOrcamento.fdqryIMP_FORMA_PGTO.ParamByName('orcp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrcamento.fdqryIMP_FORMA_PGTO.ParamByName('orcp_orcamento').AsInteger := pOrcamento;
  DMOrcamento.fdqryIMP_FORMA_PGTO.Open;

  // Abrir Query parcelas do orcamento
  DMOrcamento.fdqryIMP_PARCELAS.Close;
  DMOrcamento.fdqryIMP_PARCELAS.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrcamento.fdqryIMP_PARCELAS.ParamByName('rec_id_origem').AsInteger := pOrcamento;
  DMOrcamento.fdqryIMP_PARCELAS.Open();

  // Abrir Query promissorias do orcamento
  DMOrcamento.fdqryIMP_PROMISSORIAS.Close;
  DMOrcamento.fdqryIMP_PROMISSORIAS.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrcamento.fdqryIMP_PROMISSORIAS.ParamByName('rec_id_origem').AsInteger := pOrcamento;
  DMOrcamento.fdqryIMP_PROMISSORIAS.Open();

  // Abrir Query promissorias do orcamento
  DMOrcamentoDescontos.fdqryLISTA_ORCAMENTO_BRINDE.Close;
  DMOrcamentoDescontos.fdqryLISTA_ORCAMENTO_BRINDE.ParamByName('orci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrcamentoDescontos.fdqryLISTA_ORCAMENTO_BRINDE.ParamByName('orci_orcamento').AsInteger := pOrcamento;
  DMOrcamentoDescontos.fdqryLISTA_ORCAMENTO_BRINDE.Open();

  // Abrir Query impressão orçamento
  DMOrcamento.fdqryIMP_ORCAMENTO.Close;
  DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Clear;
  DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add(' select                                                           ');
  DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('    tb_orcamento.orc_empresa,                                     ');
  DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('    tb_orcamento.orc_id,                                          ');
  DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('    lpad(tb_orcamento.orc_id, 6, ''0'') as orc_numero,            ');
  DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('    lpad(tb_orcamento.orc_comanda, 6, ''0'') as orc_comanda,      ');
  DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('    lpad(tb_orcamento.orc_mesa, 6, ''0'') as orc_mesa,            ');
  DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('    tb_orcamento.orc_nr_itens,                                    ');
  DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('    tb_orcamento.orc_status,                                      ');
  DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('    tb_orcamento.orc_desconto_valor,                              ');
  DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('    tb_orcamento.orc_indicador_desconto,                          ');
  DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('    tb_orcamento.orc_acrescimo_valor,                             ');
  DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('    tb_orcamento.orc_indicador_acrescimo,                         ');
  DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('    tb_orcamento.orc_valor_parcelado,                             ');
  DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('    tb_orcamento.orc_nr_parcelas,                                 ');
  DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('    tb_orcamento.orc_valor_parcela,                               ');
  DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('    case when coalesce(tb_orcamento.orc_observacao, '''') = '''' then ''MODELO: '' || trim(coalesce(tb_veiculo.vei_descricao, '''')) || ''/'' || trim(coalesce(tb_veiculo.vei_marca, ''''))  ');
  DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('                                                                 else ''MODELO: '' || trim(coalesce(tb_veiculo.vei_descricao, '''')) || ''/'' || trim(coalesce(tb_veiculo.vei_marca, '''')) || '' // '' || trim(coalesce(tb_orcamento.orc_observacao, '''')) ');
  DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('    end as orc_observacao,                                        ');
  DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('    tb_orcamento.orc_sub_total,                                   ');
  DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('    tb_orcamento.orc_total_brinde,                                ');
  DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('    tb_orcamento.orc_vendedor,                                    ');
  DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('    tb_orcamento.orc_dt_emissao,                                  ');
  DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('    tb_orcamento.orc_dt_lancamento,                               ');
  DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('    tb_orcamento.orc_valor_total,                                 ');
  DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('    tb_orcamento.orc_valor_troco,                                 ');
  DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('    tb_orcamento.orc_valor_pago,                                  ');
  DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('    tb_orcamento.orc_usuario,                                     ');
  DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('    tb_orcamento.orc_tipo_venda,                                  ');
  DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('    tb_orcamento.orc_vlr_taxa_entrga,                             ');
  DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('    tb_orcamento.orc_pgto_delivery,                               ');
  DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('    tb_orcamento.orc_ordem_delivery,                              ');
  DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('    tb_orcamento.orc_cliente,                                     ');
  DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('    tb_cliente.cli_rsocial_nome,                                  ');
  DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('    tb_cliente.cli_fantasia_apelido,                              ');
  DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('    tb_cliente.cli_tipo_pessoa,                                   ');
  DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('    tb_cliente.cli_cnpj_cpf,                                      ');
  DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('    tb_cliente.cli_ie_rg,                                         ');
  DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('    tb_cliente.cli_endereco,                                      ');
  DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('    tb_cliente.cli_complemento,                                   ');
  DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('    tb_cliente.cli_numero,                                        ');
  DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('    tb_cliente.cli_bairro,                                        ');
  DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('    tb_cliente.cli_cep,                                           ');
  DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('    tb_cliente.cli_telefone,                                      ');
  DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('    tb_cliente.cli_celular,                                       ');
  DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('    tb_cidade.cid_nome,                                           ');
  DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('    tb_estado.est_sigla,                                          ');
  DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('    tb_vendedor.vdr_fantasia_apelido,                             ');
  DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('    tb_orcamento.orc_cliente_avulso,                              ');
  DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('    tb_orcamento.orc_cliente_nome,                                ');
  DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('    tb_orcamento.orc_cliente_endereco,                            ');
  DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('    tb_orcamento.orc_cliente_bairro,                              ');
  DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('    tb_orcamento.orc_cliente_cidade,                              ');
  DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('    tb_orcamento.orc_cliente_cep,                                 ');
  DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('    tb_orcamento.orc_cliente_estado,                              ');
  DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('    tb_orcamento.orc_cliente_tel,                                 ');
  DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('    tb_orcamento.orc_cliente_ie_ci,                               ');
  DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('    tb_orcamento.orc_cliente_cnpj_cpf,                            ');
  DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('    tb_orcamento.orc_cliente_numero,                              ');
  DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('    tb_orcamento.orc_pedido_dia,                                  ');
  DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('    tb_orcamento.orc_placa,                                       ');

  if (pCliente <> DMOrcamento.fdqryTB_ECFECF_CODIGO_CONSUMIDOR.AsInteger) then
  begin
    DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('    (select                                                       ');
    DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('       sum ((select coalesce(valor_aberto, 0) from sp_recebimento_aberto(tb_recebimento.rec_empresa, tb_recebimento.rec_id, current_date))) as VALOR_ABERTO ');
    DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('     from tb_recebimento                                                                                                                                    ');
    DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('     where                                                                                                                                                  ');
    DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('        (                                                                                                                                                   ');
    DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('           (tb_recebimento.rec_empresa = :orc_empresa)                                                                                                      ');
    DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('        and                                                                                                                                                 ');
    DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('           (tb_recebimento.rec_cliente = tb_orcamento.orc_cliente)                                                                                          ');
    DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('        and                                                                                                                                                 ');
    DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('           (tb_recebimento.rec_aberto = ''S'')                                                                                                              ');
    DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('        and                                                                                                                                                 ');
    DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('           (tb_recebimento.rec_tipo <> ''CR'')                                                                                                              ');
    DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('        )                                                                                                                                                   ');
    DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('    ) as orc_valor_aberto,                                                                                                                                  ');
    DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('    (select                                                                                                                                                 ');
    DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('       sum ((select coalesce(valor_aberto, 0) from sp_recebimento_aberto(tb_recebimento.rec_empresa, tb_recebimento.rec_id, current_date))) as VALOR_ABERTO ');
    DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('     from tb_recebimento                                                                                                                                    ');
    DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('     where                                                                                                                                                  ');
    DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('        (                                                                                                                                                   ');
    DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('           (tb_recebimento.rec_empresa = :orc_empresa)                                                                                                      ');
    DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('        and                                                                                                                                                 ');
    DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('           (tb_recebimento.rec_cliente = tb_orcamento.orc_cliente)                                                                                          ');
    DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('        and                                                                                                                                                 ');
    DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('           (tb_recebimento.rec_aberto = ''S'')                                                                                                              ');
    DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('        and                                                                                                                                                 ');
    DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('           (tb_recebimento.rec_tipo = ''CR'')                                                                                                               ');
    DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('        )                                                                                                                                                   ');
    DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('    ) as orc_valor_credito                                                                                                                                  ');
  end
  else
  begin
    DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('    (0.00) as orc_valor_aberto, ');
    DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('    (0.00) as orc_valor_credito  ');
  end;

  DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add(' from tb_orcamento                                                                                                                                          ');
  DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('   left outer join tb_cliente on (tb_orcamento.orc_empresa = tb_cliente.cli_empresa) and (tb_orcamento.orc_cliente = tb_cliente.cli_id)                     ');
  DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cidade.cid_id)                                                                                  ');
  DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('   left outer join tb_estado on (tb_cidade.cid_estado = tb_estado.est_id)                                                                                   ');
  DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('   left outer join tb_vendedor on (tb_orcamento.orc_vendedor = tb_vendedor.vdr_id) and (tb_orcamento.orc_empresa = tb_vendedor.vdr_empresa)                 ');
  DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('   left outer join tb_veiculo on (tb_orcamento.orc_empresa = tb_veiculo.vei_empresa) and (tb_orcamento.orc_placa = tb_veiculo.vei_placa)                    ');
  DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add(' where                                                                                                                                                      ');
  DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('   (                                                                                                                                                        ');
  DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('      (tb_orcamento.orc_empresa = :orc_empresa)                                                                                                             ');
  DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('   and                                                                                                                                                      ');
  DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('      (tb_orcamento.orc_id = :orc_id)                                                                                                                       ');
  DMOrcamento.fdqryIMP_ORCAMENTO.SQL.Add('   )                                                                                                                                                        ');

  DMOrcamento.fdqryIMP_ORCAMENTO.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sql.txt');

  DMOrcamento.fdqryIMP_ORCAMENTO.ParamByName('orc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrcamento.fdqryIMP_ORCAMENTO.ParamByName('orc_id').AsInteger := pOrcamento;
  DMOrcamento.fdqryIMP_ORCAMENTO.Open;
end;

procedure AbrirQueryImpressaoItens(pOrcamento: Integer);
var
  SqlPadrao: string;
begin
  // Abrir Query para manutenção de Cupom Fiscal
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.Close;
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Clear;
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add(' select                                                                                                                                                ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('     tb_orcamento_item.orci_empresa,                                                                                                                   ');

  if ((DMOrcamento.fdqryTB_ECFECF_ORDEM_IMPRESSAO.AsString = 'D') or (DMOrcamento.fdqryTB_ECFECF_ORDEM_IMPRESSAO.AsString = EmptyStr)) then
    DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('     lpad(tb_orcamento_item.orci_sequencial, 3, ''0'') as orci_sequencial,                                                                           ')
  else
    DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('     coalesce(0, 0) as orci_sequencial,                                                                                                              ');

  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('    tb_orcamento_item.orci_status,                                                                                                                     ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('    tb_orcamento_item.orci_orcamento,                                                                                                                  ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('    tb_orcamento_item.orci_produto,                                                                                                                    ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('    tb_orcamento_item.orci_obs_item,                                                                                                                   ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('    tb_orcamento_item.orci_unidade,                                                                                                                    ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('    tb_orcamento_item.orci_valor_unitario,                                                                                                             ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('    tb_orcamento_item.orci_valor_unitario_produto,                                                                                                     ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('    tb_orcamento_item.orci_valor_acrescimo,                                                                                                            ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('    tb_orcamento_item.orci_acrescimo_rateado,                                                                                                          ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('    tb_orcamento_item.orci_valor_desconto,                                                                                                             ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('    tb_orcamento_item.orci_desconto_rateado,                                                                                                           ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('    tb_produto.prd_descricao,                                                                                                                          ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('    tb_produto.prd_utilizar_grade,                                                                                                                     ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('    tb_grade.gra_descricao,                                                                                                                            ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('    tb_produto_grade_identificacao.prdgi_descricao,                                                                                                    ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('    sum(tb_orcamento_item.orci_quantidade) as orci_quantidade,                                                                                         ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('    sum(tb_orcamento_item.orci_sub_total) as orci_sub_total,                                                                                           ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('    sum(tb_orcamento_item.orci_valor_total) as orci_valor_total,                                                                                       ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('    tb_prod_grupo.pgru_descricao,                                                                                                                      ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('    tb_prod_marca.pmar_descricao,                                                                                                                      ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('    tb_prod_sub_grupo.psgr_descricao,                                                                                                                  ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('    CASE tb_orcamento_item.orci_local_venda WHEN ''B'' THEN ''TIPO ENTREGA -> BALCAO''                                                                 ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('                                            WHEN ''V'' THEN ''TIPO ENTREGA -> DELIVERY/VIAGEM''                                                        ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('    END AS orci_local_venda                                                                                                                            ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add(' from tb_orcamento_item                                                                                                                                ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('    left outer join tb_produto on (tb_orcamento_item.orci_empresa = tb_produto.prd_empresa) and (tb_orcamento_item.orci_produto = tb_produto.prd_id)   ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('    left outer join tb_grade on (tb_orcamento_item.orci_empresa = tb_grade.gra_empresa) and (tb_orcamento_item.orci_grade = tb_grade.gra_id)           ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('    left outer join tb_produto_grade_identificacao on (tb_orcamento_item.orci_empresa = tb_produto_grade_identificacao.prdgi_empresa) and              ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('                                                      (tb_orcamento_item.orci_produto = tb_produto_grade_identificacao.prdgi_produto) and              ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('                                                      (tb_orcamento_item.orci_grade = tb_produto_grade_identificacao.prdgi_grade) and                  ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('                                                      (tb_orcamento_item.orci_grade_ident = tb_produto_grade_identificacao.prdgi_sequencia)            ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('   left outer join tb_prod_grupo on (tb_prod_grupo.pgru_empresa = tb_produto.prd_empresa) and (tb_prod_grupo.pgru_id = tb_produto.prd_grupo)           ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('   left outer join tb_prod_marca on (tb_prod_marca.pmar_empresa = tb_produto.prd_empresa) and (tb_prod_marca.pmar_id = tb_produto.prd_marca)           ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('   left outer join tb_prod_sub_grupo on (tb_prod_sub_grupo.psgr_empresa = tb_produto.prd_empresa) and (tb_prod_sub_grupo.psgr_id = tb_produto.prd_subgrupo) ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add(' where                                                                                                                                                 ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('    (                                                                                                                                                  ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('       (tb_orcamento_item.orci_empresa = :orci_empresa)                                                                                                ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('    and                                                                                                                                                ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('       (tb_orcamento_item.orci_orcamento = :orci_orcamento)                                                                                            ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('    )                                                                                                                                                  ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add(' group by                                                                                                                                              ');

  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('    tb_orcamento_item.orci_empresa,                                                                                                                    ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('    tb_orcamento_item.orci_status,                                                                                                                     ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('    tb_orcamento_item.orci_orcamento,                                                                                                                  ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('    tb_orcamento_item.orci_sequencial,                                                                                                                 ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('    tb_orcamento_item.orci_produto,                                                                                                                    ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('    tb_orcamento_item.orci_obs_item,                                                                                                                   ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('    tb_orcamento_item.orci_unidade,                                                                                                                    ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('    tb_orcamento_item.orci_valor_unitario,                                                                                                             ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('    tb_orcamento_item.orci_valor_unitario_produto,                                                                                                     ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('    tb_orcamento_item.orci_valor_acrescimo,                                                                                                            ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('    tb_orcamento_item.orci_acrescimo_rateado,                                                                                                          ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('    tb_orcamento_item.orci_valor_desconto,                                                                                                             ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('    tb_orcamento_item.orci_desconto_rateado,                                                                                                           ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('    tb_produto.prd_descricao,                                                                                                                          ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('    tb_produto.prd_utilizar_grade,                                                                                                                     ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('    tb_grade.gra_descricao,                                                                                                                            ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('    tb_produto_grade_identificacao.prdgi_descricao,                                                                                                    ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('    tb_prod_grupo.pgru_descricao,                                                                                                                      ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('    tb_prod_marca.pmar_descricao,                                                                                                                      ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('    tb_prod_sub_grupo.psgr_descricao,                                                                                                                  ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('    tb_orcamento_item.orci_local_venda                                                                                                                 ');

  if ((DMOrcamento.fdqryTB_ECFECF_ORDEM_IMPRESSAO.AsString = 'D') or (DMOrcamento.fdqryTB_ECFECF_ORDEM_IMPRESSAO.AsString = EmptyStr)) then
    DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add('order by tb_orcamento_item.orci_sequencial                ')
  else
    DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.Add(' order by tb_produto.prd_descricao                                                                                                                     ');

  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.ParamByName('orci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.ParamByName('orci_orcamento').AsInteger := pOrcamento;

  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sql.txt');

  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.Open;
end;

procedure AbrirQueryImpressaoItensFast(pOrcamento: Integer; pOrdem: string);
var
  SqlPadrao: string;
begin
  // Abrir Query para manutenção de Cupom Fiscal
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.Close;
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Clear;

  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add(' select                                                                                                                                              ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add('    tb_orcamento_item.orci_empresa,                                                                                                                  ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add('    tb_orcamento_item.orci_status,                                                                                                                   ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add('    tb_orcamento_item.orci_orcamento,                                                                                                                ');

  if (pOrdem = 'G') then
    DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add('    lpad(0, 3, ''0'') as orci_sequencial,                                                                                                          ')
  else
    DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add('    lpad(tb_orcamento_item.orci_sequencial, 3, ''0'') as orci_sequencial,                                                                          ');

  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add('    tb_orcamento_item.orci_produto,                                                                                                                  ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add('    tb_orcamento_item.orci_produto_digitado,                                                                                                         ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add('    tb_orcamento_item.orci_obs_item,                                                                                                                 ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add('    tb_orcamento_item.orci_unidade,                                                                                                                  ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add('    tb_orcamento_item.orci_valor_unitario,                                                                                                           ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add('    tb_orcamento_item.orci_valor_unitario_produto,                                                                                                   ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add('    tb_orcamento_item.orci_valor_acrescimo,                                                                                                          ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add('    tb_orcamento_item.orci_acrescimo_rateado,                                                                                                        ');

  if (pOrdem = 'G') then
  begin
    DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add('    sum(tb_orcamento_item.orci_valor_desconto) as orci_valor_desconto,                                                                               ');
    DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add('    sum(tb_orcamento_item.orci_desconto_rateado) as orci_desconto_rateado,                                                                           ');
    DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add('    sum(tb_orcamento_item.orci_quantidade) as orci_quantidade,                                                                                       ');
    DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add('    sum(tb_orcamento_item.orci_sub_total) as orci_sub_total,                                                                                         ');
    DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add('    sum(tb_orcamento_item.orci_valor_total) as orci_valor_total,                                                                                     ');
  end
  else
  begin
    DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add('    tb_orcamento_item.orci_valor_desconto,                                                                                                           ');
    DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add('    tb_orcamento_item.orci_desconto_rateado,                                                                                                         ');
    DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add('    tb_orcamento_item.orci_quantidade,                                                                                                               ');
    DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add('    tb_orcamento_item.orci_sub_total,                                                                                                                ');
    DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add('    tb_orcamento_item.orci_valor_total,                                                                                                              ');
  end;

  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add('    tb_produto.prd_descricao,                                                                                                                        ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add('    tb_prod_grupo.pgru_descricao,                                                                                                                    ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add('    tb_prod_marca.pmar_descricao,                                                                                                                    ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add('    tb_prod_sub_grupo.psgr_descricao,                                                                                                                ');

  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add('    case tb_orcamento_item.orci_local_venda when ''B'' then ''TIPO ENTREGA -> BALCAO''                                                               ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add('                                            when ''V'' then ''TIPO ENTREGA -> VIAGEM''                                                               ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add('    end as orci_local_venda                                                                                                                          ');

  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add(' from tb_orcamento_item                                                                                                                              ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add('   left outer join tb_produto on (tb_orcamento_item.orci_empresa = tb_produto.prd_empresa) and (tb_orcamento_item.orci_produto = tb_produto.prd_id)  ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add('   left outer join tb_prod_grupo on (tb_prod_grupo.pgru_empresa = tb_produto.prd_empresa) and (tb_prod_grupo.pgru_id = tb_produto.prd_grupo)         ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add('   left outer join tb_prod_marca on (tb_prod_marca.pmar_empresa = tb_produto.prd_empresa) and (tb_prod_marca.pmar_id = tb_produto.prd_marca)         ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add('   left outer join tb_prod_sub_grupo on (tb_prod_sub_grupo.psgr_empresa = tb_produto.prd_empresa) and (tb_prod_sub_grupo.psgr_id = tb_produto.prd_subgrupo) ');

  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add(' where                                                                                                                                               ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add('   (                                                                                                                                                 ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add('      (tb_orcamento_item.orci_empresa = :orci_empresa)                                                                                               ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add('   and                                                                                                                                               ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add('      (tb_orcamento_item.orci_orcamento = :orci_orcamento)                                                                                           ');
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add('   )                                                                                                                                                 ');

  if (pOrdem = 'A') then
    DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add(' order by tb_produto.prd_descricao                                                                                                                 ');

  if (pOrdem = 'D') then
    DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add(' order by tb_orcamento_item.orci_sequencial                                                                                                        ');

  if (pOrdem = 'G') then
  begin
    DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add(' group by                                                                                                                                          ');
    DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add('     tb_orcamento_item.orci_empresa,                                                                                                               ');
    DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add('     tb_orcamento_item.orci_status,                                                                                                                ');
    DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add('     tb_orcamento_item.orci_orcamento,                                                                                                             ');
    DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add('     tb_orcamento_item.orci_produto,                                                                                                               ');
    DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add('     tb_orcamento_item.orci_produto_digitado,                                                                                                      ');
    DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add('     tb_orcamento_item.orci_obs_item,                                                                                                              ');
    DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add('     tb_orcamento_item.orci_unidade,                                                                                                               ');
    DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add('     tb_orcamento_item.orci_valor_unitario,                                                                                                        ');
    DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add('     tb_orcamento_item.orci_valor_acrescimo,                                                                                                       ');
    DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add('     tb_orcamento_item.orci_acrescimo_rateado,                                                                                                     ');
    DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add('     tb_produto.prd_descricao,                                                                                                                     ');
    DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add('     tb_prod_grupo.pgru_descricao,                                                                                                                 ');
    DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add('     tb_prod_marca.pmar_descricao,                                                                                                                 ');
    DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add('     tb_prod_sub_grupo.psgr_descricao                                                                                                              ');
    DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.Add(' order by tb_produto.prd_descricao                                                                                                                 ');
  end;

  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sql.txt');

  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.Close;
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.ParamByName('orci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.ParamByName('orci_orcamento').AsInteger := pOrcamento;
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.Open;
end;

procedure AbrirQueryImpressaoPromissoriasFast(pRecebimento, pIdOrigem: Integer);
var
  SqlPadrao: String;
begin
  DMOrcamento.fdqryIMP_PROMISSORIAS_FAST.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMOrcamento.fdqryIMP_PROMISSORIAS_FAST);
  DMOrcamento.fdqryIMP_PROMISSORIAS_FAST.SQL.Clear;
  DMOrcamento.fdqryIMP_PROMISSORIAS_FAST.SQL.Add(SqlPadrao);
  DMOrcamento.fdqryIMP_PROMISSORIAS_FAST.SQL.Add(' where (tb_recebimento.rec_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');
  DMOrcamento.fdqryIMP_PROMISSORIAS_FAST.SQL.Add(' and (tb_recebimento.rec_sistema = ''N'')');
  DMOrcamento.fdqryIMP_PROMISSORIAS_FAST.SQL.Add(' and ((tb_recebimento.rec_status = ''AB'') OR (tb_recebimento.rec_status = ''PB'')) ');

  if (pRecebimento > 0) then
    DMOrcamento.fdqryIMP_PROMISSORIAS_FAST.SQL.Add(' and (tb_recebimento.rec_id = ' + IntToStr(pRecebimento) + ' )');

  if (pIdOrigem > 0) then
    DMOrcamento.fdqryIMP_PROMISSORIAS_FAST.SQL.Add(' and (tb_recebimento.rec_id_origem = ' + IntToStr(pIdOrigem) + ' )');

  DMOrcamento.fdqryIMP_PROMISSORIAS_FAST.SQL.Add(' order by tb_recebimento.rec_id ');

  DMOrcamento.fdqryIMP_PROMISSORIAS_FAST.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sql.txt');
  DMOrcamento.fdqryIMP_PROMISSORIAS_FAST.Open();
end;

procedure AbrirQueryImpressaoComplementoFast(pOrcamento: Integer);
begin
  // Abrir Query complementos do orcamento
  DMOrcamento.fdqryIMP_ORC_COMPL_FAST.Close;
  DMOrcamento.fdqryIMP_ORC_COMPL_FAST.ParamByName('ocom_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrcamento.fdqryIMP_ORC_COMPL_FAST.ParamByName('ocom_orcamento').AsInteger := pOrcamento;
  DMOrcamento.fdqryIMP_ORC_COMPL_FAST.Open();
end;

procedure ImprimirOrcamento(pOrcamento: integer);
var
  vLinha: Integer;
begin
  if (DMOrcamento.fdqryTB_ECFECF_ORCAMENTO_MOSTRAR_PREVIEW.AsString = 'S') then
    DMOrcamento.rdprtTICKET.OpcoesPreview.Preview := True
  else
    DMOrcamento.rdprtTICKET.OpcoesPreview.Preview := False;

  UClassOrcamento.AbrirQueryImpressao(pOrcamento);
  DMOrcamento.rdprtTICKET.Abrir;
  try
    vLinha := 1;
//    DMOrcamento.rdprtTICKET.LinhaH(vLinha, 01, 56, 0, False);
    DMOrcamento.rdprtTICKET.Imp(vLinha, 1, '--------------------------------------------------------');
    Inc(vLinha);
    DMOrcamento.rdprtTICKET.Imp(vLinha, 22, 'TICKET ORCAMENTO');
    Inc(vLinha);

    if (DMOrcamento.fdqryIMP_ORCAMENTOORC_STATUS.AsString = 'C') then
    begin
      DMOrcamento.rdprtTICKET.Imp(vLinha, 24, '(CANCELADO)');
      Inc(vLinha);
    end;
    DMOrcamento.rdprtTICKET.Imp(vLinha, 1, '--------------------------------------------------------');
    Inc(vLinha);
    if (DMOrcamento.fdqryTB_ECFECF_IMPRIMIR_VENDEDOR.AsString = 'S') then
    begin
      DMOrcamento.rdprtTICKET.Imp(vLinha, 1, 'Vendedor: ' + Copy(DMOrcamento.fdqryIMP_ORCAMENTOVDR_FANTASIA_APELIDO.AsString, 01, 30));
      Inc(vLinha);
    end;
    if not(DMOrcamento.fdqryIMP_ORCAMENTOORC_CLIENTE.AsInteger = DMOrcamento.fdqryTB_ECFECF_CODIGO_CONSUMIDOR.AsInteger) then
    begin
      DMOrcamento.rdprtTICKET.Imp(vLinha, 1, copy('Cliente: ' + DMOrcamento.fdqryIMP_ORCAMENTOORC_CLIENTE.AsString + ' - ' + DMOrcamento.fdqryIMP_ORCAMENTOCLI_RSOCIAL_NOME.AsString, 1, 54));
      Inc(vLinha);
      DMOrcamento.rdprtTICKET.Imp(vLinha, 1, copy(DMOrcamento.fdqryIMP_ORCAMENTOCLI_ENDERECO.AsString, 1 ,45) + ', ' + copy(DMOrcamento.fdqryIMP_ORCAMENTOCLI_NUMERO.AsString, 1, 8));
      Inc(vLinha);
      DMOrcamento.rdprtTICKET.Imp(vLinha, 1, copy(DMOrcamento.fdqryIMP_ORCAMENTOCLI_BAIRRO.AsString, 1 ,20) + ' - ' + copy(DMOrcamento.fdqryIMP_ORCAMENTOCID_NOME.AsString, 1, 30));
      Inc(vLinha);
      DMOrcamento.rdprtTICKET.Imp(vLinha, 1, copy(TGlobal.GetInstance.FormatarCampo('CEP', DMOrcamento.fdqryIMP_ORCAMENTOCLI_CEP.AsString),1 ,9));
      DMOrcamento.rdprtTICKET.Imp(vLinha, 23, 'UF: ' + copy(DMOrcamento.fdqryIMP_ORCAMENTOEST_SIGLA.AsString, 1, 2));
      DMOrcamento.rdprtTICKET.Imp(vLinha, 38, 'TEL: ' + copy(DMOrcamento.fdqryIMP_ORCAMENTOCLI_TELEFONE.AsString, 1, 13));
      Inc(vLinha);
      DMOrcamento.rdprtTICKET.Imp(vLinha, 1, '--------------------------------------------------------');
      Inc(vLinha);
    end;
    DMOrcamento.rdprtTICKET.Imp(vLinha, 1, 'Nr. Orcamento: ' + FormatFloat('00000000', DMOrcamento.fdqryIMP_ORCAMENTOORC_ID.AsInteger));
    DMOrcamento.rdprtTICKET.Imp(vLinha, 31, FormatDateTime('DD/MM/YYYY', DMOrcamento.fdqryIMP_ORCAMENTOORC_DT_EMISSAO.AsDateTime));
    DMOrcamento.rdprtTICKET.Imp(vLinha, 47, FormatDateTime('HH:MM:SS', DMOrcamento.fdqryIMP_ORCAMENTOORC_DT_LANCAMENTO.AsDateTime));
    Inc(vLinha);
//    DMOrcamento.rdprtTICKET.LinhaH(vLinha, 01, 56, 0, False);
    DMOrcamento.rdprtTICKET.Imp(vLinha, 1, '--------------------------------------------------------');
    Inc(vLinha);
    DMOrcamento.rdprtTICKET.Imp(vLinha, 1, 'CODIGO  DESCRICAO        QTD      UNIT    DESC    TOTAL ');
    Inc(vLinha);
//    DMOrcamento.rdprtTICKET.LinhaH(vLinha, 01, 56, 0, False);
    DMOrcamento.rdprtTICKET.Imp(vLinha, 1, '--------------------------------------------------------');
    Inc(vLinha);

    DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.First;
    while not(DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.Eof) do
    begin
      if (Length(DMOrcamento.fdqryIMP_ORCAMENTO_ITEMPRD_DESCRICAO.AsString) <= 15) then
      begin
        DMOrcamento.rdprtTICKET.ImpVal(vLinha, 01, '0000000', DMOrcamento.fdqryIMP_ORCAMENTO_ITEMORCI_PRODUTO.AsInteger, []);
        DMOrcamento.rdprtTICKET.Imp(vLinha, 09, copy(DMOrcamento.fdqryIMP_ORCAMENTO_ITEMPRD_DESCRICAO.AsString, 1, 15)); // aqui será a reduzida.
        DMOrcamento.rdprtTICKET.ImpVal(vLinha, 24, '##0.00', DMOrcamento.fdqryIMP_ORCAMENTO_ITEMORCI_QUANTIDADE.AsCurrency, []);
        DMOrcamento.rdprtTICKET.ImpVal(vLinha, 31, '#,##0.00', (DMOrcamento.fdqryIMP_ORCAMENTO_ITEMORCI_VALOR_TOTAL.AsCurrency / DMOrcamento.fdqryIMP_ORCAMENTO_ITEMORCI_QUANTIDADE.AsCurrency), []);
        DMOrcamento.rdprtTICKET.ImpVal(vLinha, 37, '#,##0.00', DMOrcamento.fdqryIMP_ORCAMENTO_ITEMORCI_VALOR_DESCONTO.AsCurrency + DMOrcamento.fdqryIMP_ORCAMENTO_ITEMORCI_DESCONTO_RATEADO.AsCurrency, []);
        DMOrcamento.rdprtTICKET.ImpVal(vLinha, 46, '#,##0.00', DMOrcamento.fdqryIMP_ORCAMENTO_ITEMORCI_VALOR_TOTAL.AsCurrency, []);
        DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.Next;
        Inc(vLinha);

      end
      else
      if (Length(DMOrcamento.fdqryIMP_ORCAMENTO_ITEMPRD_DESCRICAO.AsString) >= 16) then
      begin
        DMOrcamento.rdprtTICKET.ImpVal(vLinha, 01, '0000000', DMOrcamento.fdqryIMP_ORCAMENTO_ITEMORCI_PRODUTO.AsInteger, []);
        DMOrcamento.rdprtTICKET.Imp(vLinha, 09, copy(DMOrcamento.fdqryIMP_ORCAMENTO_ITEMPRD_DESCRICAO.AsString, 1, 45));
        inc(vLinha);
        DMOrcamento.rdprtTICKET.ImpVal(vLinha, 24, '##0.00', DMOrcamento.fdqryIMP_ORCAMENTO_ITEMORCI_QUANTIDADE.AsCurrency, []);
        DMOrcamento.rdprtTICKET.ImpVal(vLinha, 31, '#,##0.00', (DMOrcamento.fdqryIMP_ORCAMENTO_ITEMORCI_VALOR_TOTAL.AsCurrency / DMOrcamento.fdqryIMP_ORCAMENTO_ITEMORCI_QUANTIDADE.AsCurrency), []);
        DMOrcamento.rdprtTICKET.ImpVal(vLinha, 37, '#,##0.00', DMOrcamento.fdqryIMP_ORCAMENTO_ITEMORCI_VALOR_DESCONTO.AsCurrency + DMOrcamento.fdqryIMP_ORCAMENTO_ITEMORCI_DESCONTO_RATEADO.AsCurrency, []);
        DMOrcamento.rdprtTICKET.ImpVal(vLinha, 46, '#,##0.00', DMOrcamento.fdqryIMP_ORCAMENTO_ITEMORCI_VALOR_TOTAL.AsCurrency, []);
        DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.Next;
        Inc(vLinha);
      end
    end;

    //DMOrcamento.rdprtTICKET.LinhaH(vLinha, 01, 56, 0, False);
    DMOrcamento.rdprtTICKET.Imp(vLinha, 1, '--------------------------------------------------------');
    Inc(vLinha);
    DMOrcamento.rdprtTICKET.Imp(vLinha, 1, 'Sub-Total (+)..............................: ');
    DMOrcamento.rdprtTICKET.ImpVal(vLinha, 47, '###,##0.00', (DMOrcamento.fdqryIMP_ORCAMENTOORC_VALOR_TOTAL.AsCurrency - DMOrcamento.fdqryIMP_ORCAMENTOORC_ACRESCIMO_VALOR.AsCurrency + DMOrcamento.fdqryIMP_ORCAMENTOORC_DESCONTO_VALOR.AsCurrency), []);
    Inc(vLinha);
    DMOrcamento.rdprtTICKET.Imp(vLinha, 1, 'Desconto  (-)..............................: ');
    DMOrcamento.rdprtTICKET.ImpVal(vLinha, 47, '###,##0.00', DMOrcamento.fdqryIMP_ORCAMENTOORC_DESCONTO_VALOR.AsCurrency, []);
    Inc(vLinha);
    DMOrcamento.rdprtTICKET.Imp(vLinha, 1, 'Acrescimo (+)..............................: ');
    DMOrcamento.rdprtTICKET.ImpVal(vLinha, 47, '###,##0.00', DMOrcamento.fdqryIMP_ORCAMENTOORC_ACRESCIMO_VALOR.AsCurrency, []);
    Inc(vLinha);
    DMOrcamento.rdprtTICKET.ImpF(vLinha, 1, 'TOTAL     (R$).............................: ', [negrito]);
    DMOrcamento.rdprtTICKET.ImpVal(vLinha, 47, '###,##0.00', DMOrcamento.fdqryIMP_ORCAMENTOORC_VALOR_TOTAL.AsCurrency, [negrito]);
    Inc(vLinha);
    DMOrcamento.rdprtTICKET.Imp(vLinha, 1, 'TROCO     (R$).............................: ');
    DMOrcamento.rdprtTICKET.ImpVal(vLinha, 47, '###,##0.00', DMOrcamento.fdqryIMP_ORCAMENTOORC_VALOR_TROCO.AsCurrency, []);
    Inc(vLinha);
//    DMOrcamento.rdprtTICKET.LinhaH(vLinha, 01, 56, 0, False);
    DMOrcamento.rdprtTICKET.Imp(vLinha, 1, '--------------------------------------------------------');

    if ((DMOrcamento.fdqryTB_ECFECF_IMPRIMIR_DEBITO.AsString = 'S') and
       (DMOrcamento.fdqryTB_ECFECF_CODIGO_CONSUMIDOR.AsInteger <> DmOrcamento.fdqryIMP_ORCAMENTOORC_CLIENTE.AsInteger))
    then
    begin
      UclassOrcamento.AbrirQueryValorAbertoCliente(DmOrcamento.fdqryIMP_ORCAMENTOORC_CLIENTE.AsInteger);
      Inc(vLinha);
      DMOrcamento.rdprtTICKET.Imp(vLinha, 1, 'Restante na Conta .........................: ');
      DMOrcamento.rdprtTICKET.ImpVal(vLinha, 47, '###,##0.00', DMOrcamento.fdqryValorAbertoClienteVALOR_ABERTO.AsCurrency, []);
      Inc(vLinha);
      DMOrcamento.rdprtTICKET.Imp(vLinha, 1, '--------------------------------------------------------');
    end;

    Inc(vLinha);
    DMOrcamento.rdprtTICKET.Imp(vLinha, 17, 'OBRIGADO PELA PREFERENCIA');
    Inc(vLinha);
    DMOrcamento.rdprtTICKET.Imp(vLinha, 23, 'VOLTE SEMPRE!');
    Inc(vLinha);
    DMOrcamento.rdprtTICKET.Imp(vLinha, 18, '*** SEM VALOR FISCAL ***');
    Inc(vLinha);
    Inc(vLinha);
    Inc(vLinha);
    DMOrcamento.rdprtTICKET.Imp(vLinha, 01, '........................................................');
    Inc(vLinha);
    Inc(vLinha);
    Inc(vLinha);
    DMOrcamento.rdprtTICKET.TamanhoQteLinhas := vLinha;
  finally
    DMOrcamento.rdprtTICKET.Fechar;
    DMOrcamento.fdqryIMP_ORCAMENTO.Close;
    DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.Close;
    UclassOrcamento.FecharQueryVAlorAbertoCliente;
  end;
end;

function CarregarConfiguracaoPosPrinter(pImpressora, pModelo: string): Boolean;
begin
  Result := False;
  try
    with DMOrcamento.ACBrPrinter do
    begin
      DMOrcamento.ACBrPrinter.Device.Ativo := False;
      {TACBrPosPrinterModelo = (ppTexto(0), ppEscPosEpson(1), ppEscBematech(2), ppEscDaruma(3), ppEscElgin(4), ppEscDiebold(5));}
      case (AnsiIndexStr((pModelo), ['ppTexto', 'ppEscPosEpson','ppEscBematech', 'ppEscDaruma', 'ppEscElgin', 'ppEscDiebold'])) of
        0: DMOrcamento.ACBrPrinter.Modelo := ACBrPosPrinter.TACBrPosPrinterModelo(0);
        1: DMOrcamento.ACBrPrinter.Modelo := ACBrPosPrinter.TACBrPosPrinterModelo(1);
        2: DMOrcamento.ACBrPrinter.Modelo := ACBrPosPrinter.TACBrPosPrinterModelo(2);
        3: DMOrcamento.ACBrPrinter.Modelo := ACBrPosPrinter.TACBrPosPrinterModelo(3);
        4: DMOrcamento.ACBrPrinter.Modelo := ACBrPosPrinter.TACBrPosPrinterModelo(4);
        5: DMOrcamento.ACBrPrinter.Modelo := ACBrPosPrinter.TACBrPosPrinterModelo(5);
      end;

      if (pModelo = 'ppEscBematech') then
        DMOrcamento.ACBrPrinter.Device.Porta := 'RAW:' + pImpressora
      else
        DMOrcamento.ACBrPrinter.Device.Porta := pImpressora;

      DMOrcamento.ACBrPrinter.Ativar;
      Result := True;
    end;
  except
    Result := False;
  end;
end;

procedure ImprimirOrcamentoPosPrinter(pOrcamento: integer; pPessoas: Integer = 0);
var
  objCliente : TCliente;
  vSeq: integer;
  vTelefone: string;
begin
  //Preparo o relatório
  vImpRel := TStringList.Create;
  vSeq := 0;
  //Filtro o orçamento desejado
  UClassOrcamento.AbrirQueryImpressao(pOrcamento);
  //Imprimo os itens
  if (DMOrcamento.fdqryIMP_ORCAMENTO.RecordCount > 0) then
  begin
    //Busco os dados do cliente
    objCliente := UClassCliente.RetornarDadosCliente(DMOrcamento.fdqryIMP_ORCAMENTOORC_CLIENTE.AsInteger);
    with DMOrcamento do
    begin
      with ACBrPrinter do
      begin
        try
          //Cabecalho
          vImpRel.Add('</zera>');
          vImpRel.Add('</ce>' + '<e><c>' + Copy(TGlobal.GetInstance.EmpFantasia, 1, 28) + '</e></c>');
          vImpRel.Add(Copy(TGlobal.GetInstance.EmpEndereco + ' ' +
                           TGlobal.GetInstance.EmpNumero, 1, 48));
          vImpRel.Add(Copy(TGlobal.GetInstance.CidNome + ' - ' +
                           TGlobal.GetInstance.EstSigla + ' - ' +
                           TGlobal.GetInstance.EmpCep, 1, 48));
          vImpRel.Add(TGlobal.GetInstance.EmpTelefone + '</ae></fn>');

          vImpRel.Add('</zera>');
          vImpRel.Add('------------------------------------------------');
          //Se estiver cancelado
          if (fdqryIMP_ORCAMENTOORC_STATUS.AsString = 'C') then
          begin
            vImpRel.Add('<e><c>' + TGlobal.GetInstance.PosPrinterCentralizar('CANCELADO', 32) + '</e></c>');
            vImpRel.Add('------------------------------------------------');
          end;

          vImpRel.Add('Data emissao: ' + FormatDateTime('DD/MM/YYYY', UClassGlobal.getDate) + StringOfChar(' ', 2) +
                                         FormatDateTime('HH:MM:SS', UClassGlobal.getNow));

          if (fdqryIMP_ORCAMENTOORC_TIPO_VENDA.AsString = 'D') then
          begin
            vImpRel.Add('Nr. Orcamento: ' + FormatFloat('00000000', fdqryIMP_ORCAMENTOORC_ID.AsInteger) +
                        StringOfChar(' ', 3) +
                        'N. Pedido: ' + FormatFloat('000000', fdqryIMP_ORCAMENTOORC_ORDEM_DELIVERY.AsInteger));
          end
          else
          begin
            vImpRel.Add('Nr. Orcamento: ' + FormatFloat('00000000', fdqryIMP_ORCAMENTOORC_ID.AsInteger));
          end;

          vImpRel.Add(FormatDateTime('DD/MM/YYYY', fdqryIMP_ORCAMENTOORC_DT_EMISSAO.AsDateTime) + ' ' +
                      FormatDateTime('HH:MM:SS', fdqryIMP_ORCAMENTOORC_DT_LANCAMENTO.AsDateTime));

          if (fdqryTB_ECFECF_IMPRIMIR_VENDEDOR.AsString = 'S') then
            vImpRel.Add('Vendedor: ' + Copy(fdqryIMP_ORCAMENTOVDR_FANTASIA_APELIDO.AsString, 01, 48));

          vImpRel.Add('------------------------------------------------');

          //Dados do Cliente
          if not(fdqryIMP_ORCAMENTOORC_CLIENTE.AsInteger = fdqryTB_ECFECF_CODIGO_CONSUMIDOR.AsInteger) then
          begin
            vImpRel.Add(Copy('Cliente: ' + IntToStr(objCliente.CliId) + ' - ' + objCliente.CliRSocialNome, 1, 47));
            vImpRel.Add(Copy(objCliente.CliEndereco + ' ' + objCliente.CliNumero, 1, 60));
            vImpRel.Add(Copy(objCliente.CliBairro + ' - ' + objCliente.CliCidade.CidNome, 1, 60));

            if (objCliente.CliComplemento <> EmptyStr) then
              vImpRel.Add(Copy(objCliente.CliComplemento, 1, 60));

            if (objCliente.CliTelefone <> EmptyStr) then
              vTelefone := objCliente.CliTelefone;

            if ((objCliente.CliTelefone <> EmptyStr) and (objCliente.CliCelular <> EmptyStr))  then
              vTelefone := vTelefone + ' / ';

            if (objCliente.CliCelular <> EmptyStr)  then
              vTelefone := vTelefone + objCliente.CliCelular;

            vImpRel.Add(Copy(objCliente.CliCidade.CidUF + ' - ' + objCliente.CliCep + ' - ' + 'TEL: ' + vTelefone, 1, 60));

            if (objCliente.CliCnpjCpf <> EmptyStr) then
              vImpRel.Add('CNPJ/CPF: ' + objCliente.CliCnpjCpf + '   ' + 'I.E/RG: ' + objCliente.CliIeRg);

            vImpRel.Add('------------------------------------------------');
          end;

          if (fdqryIMP_ORCAMENTOORC_CLIENTE_AVULSO.AsString = 'S') then
          begin
            vImpRel.Add(Copy('Cliente: ' + fdqryIMP_ORCAMENTOORC_CLIENTE_NOME.AsString, 1, 47));
            vImpRel.Add(Copy(fdqryIMP_ORCAMENTOORC_CLIENTE_ENDERECO.AsString, 1, 60));
            vImpRel.Add(Copy(fdqryIMP_ORCAMENTOORC_CLIENTE_BAIRRO.AsString + ' - ' + fdqryIMP_ORCAMENTOORC_CLIENTE_CIDADE.AsString, 1, 60));
            vImpRel.Add(Copy(fdqryIMP_ORCAMENTOORC_CLIENTE_ESTADO.AsString + ' - ' + fdqryIMP_ORCAMENTOORC_CLIENTE_CEP.AsString + ' - ' + 'TEL: ' + fdqryIMP_ORCAMENTOORC_CLIENTE_TEL.AsString, 1, 60));
            vImpRel.Add('------------------------------------------------');
          end;

          //Cabecalho dos itens
          vImpRel.Add('SEQ  DESCRICAO DO PRODUTO                       ');
          vImpRel.Add('CODIGO               QTDE UN  UNITARIO   VL ITEM');
          vImpRel.Add('------------------------------------------------');

          fdqryIMP_ORCAMENTO_ITEM.First;
          while not(fdqryIMP_ORCAMENTO_ITEM.Eof) do
          begin
            if (fdqryIMP_ORCAMENTO_ITEMORCI_SEQUENCIAL.AsInteger > 0) then
              vSeq := fdqryIMP_ORCAMENTO_ITEMORCI_SEQUENCIAL.AsInteger
            else
              vSeq := vSeq + 1;

            vImpRel.Add(FormatFloat('000', vSeq) + '  ' +
                        Copy(fdqryIMP_ORCAMENTO_ITEMPRD_DESCRICAO.AsString, 1, 44));

            if (fdqryIMP_ORCAMENTO_ITEMPRD_UTILIZAR_GRADE.AsString = 'S') then
            begin
              vImpRel.Add('     ** '+ fdqryIMP_ORCAMENTO_ITEMGRA_DESCRICAO.AsString);
              vImpRel.Add('     ** '+ fdqryIMP_ORCAMENTO_ITEMPRDGI_DESCRICAO.AsString);
            end;

            vImpRel.Add(FormatFloat('00000000' , fdqryIMP_ORCAMENTO_ITEMORCI_PRODUTO.AsInteger) + '  ' +
                        TGlobal.GetInstance.PreencherEspacoEsquerda(FormatCurr('#,##0.000', fdqryIMP_ORCAMENTO_ITEMORCI_QUANTIDADE.AsCurrency), ' ', 15) + ' ' +
                        TGlobal.GetInstance.PreencherEspacoEsquerda(fdqryIMP_ORCAMENTO_ITEMORCI_UNIDADE.AsString, ' ', 2) + ' ' +
                        TGlobal.GetInstance.PreencherEspacoEsquerda(FormatCurr('#,##0.00', fdqryIMP_ORCAMENTO_ITEMORCI_VALOR_UNITARIO.AsCurrency), ' ',  9) + ' ' +
                        TGlobal.GetInstance.PreencherEspacoEsquerda(FormatCurr('#,##0.00', fdqryIMP_ORCAMENTO_ITEMORCI_SUB_TOTAL.AsCurrency), ' ', 9));

            UClassOrcamento.AbrirQueryImpressaoComplementoTouch(pOrcamento, fdqryIMP_ORCAMENTO_ITEMORCI_SEQUENCIAL.AsInteger);

            if (fdqryIMP_COMPL_TOUCH.RecordCount > 0) then
            begin
              while not(fdqryIMP_COMPL_TOUCH.Eof) do
              begin
                vImpRel.Add('       ' + Trim(fdqryIMP_COMPL_TOUCHOCOM_DESCRICAO.AsString));
                fdqryIMP_COMPL_TOUCH.Next;
              end;
            end;

            vTelefone := fdqryIMP_ORCAMENTO_ITEMORCI_LOCAL_VENDA.AsString;

            if not(fdqryIMP_ORCAMENTO_ITEMORCI_LOCAL_VENDA.AsString= EmptyStr) then
              vImpRel.Add(Trim(fdqryIMP_ORCAMENTO_ITEMORCI_LOCAL_VENDA.AsString));

            if not(Trim(Copy(fdqryIMP_ORCAMENTO_ITEMORCI_OBS_ITEM.AsString, 1, 48)) = EmptyStr) then
              vImpRel.Add(Copy(fdqryIMP_ORCAMENTO_ITEMORCI_OBS_ITEM.AsString, 1, 48));

            if not(Trim(Copy(fdqryIMP_ORCAMENTO_ITEMORCI_OBS_ITEM.AsString, 49, 48)) = EmptyStr) then
              vImpRel.Add(Copy(fdqryIMP_ORCAMENTO_ITEMORCI_OBS_ITEM.AsString, 49,  48));

            if not(Trim(Copy(fdqryIMP_ORCAMENTO_ITEMORCI_OBS_ITEM.AsString, 97, 48)) = EmptyStr) then
              vImpRel.Add(Copy(fdqryIMP_ORCAMENTO_ITEMORCI_OBS_ITEM.AsString, 97,  48));

            if not(Trim(Copy(fdqryIMP_ORCAMENTO_ITEMORCI_OBS_ITEM.AsString, 145, 48)) = EmptyStr) then
              vImpRel.Add(Copy(fdqryIMP_ORCAMENTO_ITEMORCI_OBS_ITEM.AsString, 145, 48));

            if not(Trim(Copy(fdqryIMP_ORCAMENTO_ITEMORCI_OBS_ITEM.AsString, 193, 48)) = EmptyStr) then
              vImpRel.Add(Copy(fdqryIMP_ORCAMENTO_ITEMORCI_OBS_ITEM.AsString, 193, 48));

            if not(Trim(Copy(fdqryIMP_ORCAMENTO_ITEMORCI_OBS_ITEM.AsString, 241, 48)) = EmptyStr) then
              vImpRel.Add(Copy(fdqryIMP_ORCAMENTO_ITEMORCI_OBS_ITEM.AsString, 241, 48));

            if not(Trim(Copy(fdqryIMP_ORCAMENTO_ITEMORCI_OBS_ITEM.AsString, 289, 48)) = EmptyStr) then
              vImpRel.Add(Copy(fdqryIMP_ORCAMENTO_ITEMORCI_OBS_ITEM.AsString, 289, 48));

            if not(Trim(Copy(fdqryIMP_ORCAMENTO_ITEMORCI_OBS_ITEM.AsString, 337, 48)) = EmptyStr) then
              vImpRel.Add(Copy(fdqryIMP_ORCAMENTO_ITEMORCI_OBS_ITEM.AsString, 337, 48));

            if not(Trim(Copy(fdqryIMP_ORCAMENTO_ITEMORCI_OBS_ITEM.AsString, 385, 48)) = EmptyStr) then
              vImpRel.Add(Copy(fdqryIMP_ORCAMENTO_ITEMORCI_OBS_ITEM.AsString, 385, 48));

            if not(Trim(Copy(fdqryIMP_ORCAMENTO_ITEMORCI_OBS_ITEM.AsString, 433, 48)) = EmptyStr) then
              vImpRel.Add(Copy(fdqryIMP_ORCAMENTO_ITEMORCI_OBS_ITEM.AsString, 433, 48));

            if not(Trim(Copy(fdqryIMP_ORCAMENTO_ITEMORCI_OBS_ITEM.AsString, 481, 48)) = EmptyStr) then
              vImpRel.Add(Copy(fdqryIMP_ORCAMENTO_ITEMORCI_OBS_ITEM.AsString, 481, 48));

            if (not(fdqryIMP_ORCAMENTO_ITEMORCI_LOCAL_VENDA.AsString= EmptyStr) or
                not(Trim(Copy(fdqryIMP_ORCAMENTO_ITEMORCI_OBS_ITEM.AsString, 1, 48)) = EmptyStr) or
                not(Trim(Copy(fdqryIMP_ORCAMENTO_ITEMORCI_OBS_ITEM.AsString, 49, 48)) = EmptyStr) or
                not(Trim(Copy(fdqryIMP_ORCAMENTO_ITEMORCI_OBS_ITEM.AsString, 97, 48)) = EmptyStr) or
                not(Trim(Copy(fdqryIMP_ORCAMENTO_ITEMORCI_OBS_ITEM.AsString, 145, 48)) = EmptyStr) or
                not(Trim(Copy(fdqryIMP_ORCAMENTO_ITEMORCI_OBS_ITEM.AsString, 193, 48)) = EmptyStr) or
                not(Trim(Copy(fdqryIMP_ORCAMENTO_ITEMORCI_OBS_ITEM.AsString, 241, 48)) = EmptyStr) or
                not(Trim(Copy(fdqryIMP_ORCAMENTO_ITEMORCI_OBS_ITEM.AsString, 289, 48)) = EmptyStr) or
                not(Trim(Copy(fdqryIMP_ORCAMENTO_ITEMORCI_OBS_ITEM.AsString, 337, 48)) = EmptyStr) or
                not(Trim(Copy(fdqryIMP_ORCAMENTO_ITEMORCI_OBS_ITEM.AsString, 385, 48)) = EmptyStr) or
                not(Trim(Copy(fdqryIMP_ORCAMENTO_ITEMORCI_OBS_ITEM.AsString, 433, 48)) = EmptyStr) or
                not(Trim(Copy(fdqryIMP_ORCAMENTO_ITEMORCI_OBS_ITEM.AsString, 481, 48)) = EmptyStr))
            then
              vImpRel.Add('------------------------------------------------');

            fdqryIMP_ORCAMENTO_ITEM.Next;
          end;

          vImpRel.Add('(+)SUB-TOTAL ' +
                      StringOfChar(' ', 25) +
                      TGlobal.GetInstance.PreencherEspacoEsquerda(FormatFloat('###,##0.00', fdqryIMP_ORCAMENTOORC_SUB_TOTAL.AsCurrency), ' ', 10));

          vImpRel.Add('(-)DESCONTO ' +
                      StringOfChar(' ', 26) +
                      TGlobal.GetInstance.PreencherEspacoEsquerda(FormatFloat('###,##0.00', fdqryIMP_ORCAMENTOORC_DESCONTO_VALOR.AsCurrency), ' ', 10));

          vImpRel.Add('(+)ACRESCIMO ' +
                      StringOfChar(' ', 25) +
                      TGlobal.GetInstance.PreencherEspacoEsquerda(FormatFloat('###,##0.00', fdqryIMP_ORCAMENTOORC_ACRESCIMO_VALOR.AsCurrency), ' ', 10));

          if ((fdqryIMP_ORCAMENTOORC_TIPO_VENDA.AsString = 'D') and (fdqryIMP_ORCAMENTOORC_VLR_TAXA_ENTRGA.AsCurrency > 0)) then
          begin
            vImpRel.Add('(+)TAXA ENTREGA ' +
                        StringOfChar(' ', 22) +
                        TGlobal.GetInstance.PreencherEspacoEsquerda(FormatFloat('###,##0.00', fdqryIMP_ORCAMENTOORC_VLR_TAXA_ENTRGA.AsCurrency), ' ', 10));
          end;

          vImpRel.Add('<n>' + '(=)VALOR TOTAL ' +
                      StringOfChar(' ', 23) +
                      TGlobal.GetInstance.PreencherEspacoEsquerda(FormatFloat('###,##0.00', fdqryIMP_ORCAMENTOORC_VALOR_TOTAL.AsCurrency), ' ', 10) +
                      '</n>');


          if (pPessoas > 0) then
          begin
            vImpRel.Add('------------------------------------------------');

            vImpRel.Add('(=)PERMANECIA   ' +
                        StringOfChar(' ', 22) +
                        TGlobal.GetInstance.PreencherEspacoEsquerda(CalculaPermanenciaMesa(DMOrcamento.fdqryIMP_ORCAMENTOORC_DT_LANCAMENTO.AsDateTime), ' ', 10));

            vImpRel.Add('(÷)QTDE PESSOAS ' +
                        StringOfChar(' ', 22) +
                        TGlobal.GetInstance.PreencherEspacoEsquerda(FormatFloat('###,##0', pPessoas), ' ', 10));

            vImpRel.Add('<n>' + '(=)POR PESSOA  ' +
                        StringOfChar(' ', 23) +
                        TGlobal.GetInstance.PreencherEspacoEsquerda(FormatFloat('###,##0.00', fdqryIMP_ORCAMENTOORC_VALOR_TOTAL.AsCurrency / pPessoas), ' ', 10) +
                        '</n>');
          end;

          vImpRel.Add('------------------------------------------------');

          if (fdqryIMP_FORMA_PGTO.RecordCount > 0) then
          begin
            fdqryIMP_FORMA_PGTO.First;
            while not(fdqryIMP_FORMA_PGTO.Eof) do
            begin
              vImpRel.Add(fdqryIMP_FORMA_PGTOORCP_FORMA_PAGTO.AsString +
                          StringOfChar(' ', (38 - Length(fdqryIMP_FORMA_PGTOORCP_FORMA_PAGTO.AsString))) +
                          TGlobal.GetInstance.PreencherEspacoEsquerda(FormatFloat('###,##0.00', fdqryIMP_FORMA_PGTOORCP_VALOR.AsCurrency), ' ', 10));
              fdqryIMP_FORMA_PGTO.Next;
            end;

            If ((fdqryIMP_ORCAMENTOORC_VALOR_TROCO.AsCurrency) > 0) then
            begin
              vImpRel.Add('TROCO ' +
                          StringOfChar(' ', 32) +
                          TGlobal.GetInstance.PreencherEspacoEsquerda(FormatFloat('###,##0.00', fdqryIMP_ORCAMENTOORC_VALOR_TROCO.AsCurrency), ' ', 10));
            end;

            if (fdqryTB_ECFECF_CODIGO_CONSUMIDOR.AsInteger <> fdqryIMP_ORCAMENTOORC_CLIENTE.AsInteger) then
            begin
              if (fdqryTB_ECFECF_IMPRIMIR_DEBITO.AsString = 'S') then
              begin
                UclassOrcamento.AbrirQueryValorAbertoCliente(fdqryIMP_ORCAMENTOORC_CLIENTE.AsInteger);
                vImpRel.Add('DEBITO DO CLIENTE ' +
                            StringOfChar(' ', 20) +
                            TGlobal.GetInstance.PreencherEspacoEsquerda(FormatFloat('###,##0.00', fdqryValorAbertoClienteVALOR_ABERTO.AsCurrency), ' ', 10));
                vImpRel.Add('------------------------------------------------');
              end;
            end;
          end;

          if (Trim(fdqryIMP_ORCAMENTOORC_OBSERVACAO.AsString) <> EmptyStr) then
          begin
            vImpRel.Add(Copy(Trim(fdqryIMP_ORCAMENTOORC_OBSERVACAO.AsString), 1, 48));
            vImpRel.Add(Copy(Trim(fdqryIMP_ORCAMENTOORC_OBSERVACAO.AsString), 49, 48));
            vImpRel.Add('------------------------------------------------');
          end;

//          if (fdqryIMP_ORCAMENTOORC_TIPO_VENDA.AsString = 'D') then
//          begin
//            vImpRel.Add('</ce>' + '*** SEM VALOR FISCAL ***' + '</ae></fn>');
//          end
//          else
//          begin
            vImpRel.Add('</ce>' + '*** OBRIGADO PELA PREFERENCIA ***');
            vImpRel.Add('*** VOLTE  SEMPRE! ***');
            vImpRel.Add('*** SEM VALOR FISCAL ***' + '</ae></fn>');
//          end;

          vImpRel.Add(' ');
          vImpRel.Add(' ');
          vImpRel.Add(' ');
          vImpRel.Add(' ');
          vImpRel.Add(' ');
          Imprimir(vImpRel.Text);
          CortarPapel(True);
          AbrirGaveta();
        finally
          FreeAndNil(vImpRel);
          FreeAndNil(objCliente);
          fdqryIMP_ORCAMENTO.Close;
          fdqryIMP_ORCAMENTO_ITEM.Close;
          UclassOrcamento.FecharQueryVAlorAbertoCliente;
        end;
      end;
    end;
  end;
end;

procedure ImprimirOrcamentoFast(pOrcamento: integer);
begin
  try
    UClassOrcamento.AbrirQueryImpressao(pOrcamento);

    if (DMOrcamento.fdqryIMP_ORCAMENTO.RecordCount > 0) then
    begin
      with (DMOrcamento.frxCupom) do
      begin
        ShowReport();
        //PrepareReport(True);
        //Print;
      end;
    end;
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;
end;

procedure AbrirQueryImpPromissoria(pOrcamento: integer);
begin
  DMOrcamento.fdqryIMP_PROMISSORIAS.Close;
  DMOrcamento.fdqryIMP_PROMISSORIAS.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrcamento.fdqryIMP_PROMISSORIAS.ParamByName('rec_id_origem').AsInteger := pOrcamento;
  DMOrcamento.fdqryIMP_PROMISSORIAS.Open;
end;

procedure FecharQueryImpPromissoria();
begin
  DMOrcamento.fdqryIMP_PROMISSORIAS.Close;
end;

procedure FecharQueryImpressao();
begin
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.Close;
  DMOrcamento.fdqryIMP_FORMA_PGTO.Close;
  DMOrcamento.fdqryIMP_PARCELAS.Close;
  DMOrcamento.fdqryIMP_ORCAMENTO.Close;
  DMOrcamento.fdqryIMP_ORCAMENTO_ITEM_FAST.Close;
  DMOrcamento.fdqryIMP_PROMISSORIAS_FAST.Close;
  DMOrcamento.fdqryIMP_PROMISSORIAS.Close;
end;

procedure ImprimirPromissoriasPosPrinter(pOrcamento: integer);
var
  objCliente : TCliente;
begin
  try
    //Imprime as promissorias
    if (DMOrcamento.fdqryIMP_PROMISSORIAS.RecordCount > 0) then
    begin
      DMOrcamento.fdqryIMP_PROMISSORIAS.First;
      while not(DMOrcamento.fdqryIMP_PROMISSORIAS.Eof) do
      begin
        with DMOrcamento do
        begin
          with ACBrPrinter do
          begin
            //Preparo o relatório
            vImpRel := TStringList.Create;

            vImpRel.Add('</zera>');
            vImpRel.Add('</ce>' + '<e><c>' + Copy(TGlobal.GetInstance.EmpFantasia, 1, 28) + '</e></c>');
            vImpRel.Add(Copy(TGlobal.GetInstance.EmpEndereco + ' ' +
                             TGlobal.GetInstance.EmpNumero, 1, 48));
            vImpRel.Add(Copy(TGlobal.GetInstance.CidNome + ' - ' +
                             TGlobal.GetInstance.EstSigla + ' - ' +
                             TGlobal.GetInstance.EmpCep, 1, 48));
            vImpRel.Add(TGlobal.GetInstance.EmpTelefone + '</ae></fn>');

            vImpRel.Add('</zera>');
            vImpRel.Add('------------------------------------------------');

            vImpRel.Add('NUMERO: ' + FormatFloat('00000000', DMOrcamento.fdqryIMP_PROMISSORIASREC_ID_ORIGEM.AsInteger));
            vImpRel.Add(FormatDateTime('dd/mm/yyyy', getDate) + '  ' +
                        FormatDateTime('hh:mm:ss', getNow));

            vImpRel.Add('------------------------------------------------');

            vImpRel.Add('</ce>' +
                        '<e><c>' +
                        'PROMISSORIA' +
                        '</e></c>' +
                        '</ae></fn>');
            vImpRel.Add('------------------------------------------------');

            //Busco os dados do cliente
            objCliente := UClassCliente.RetornarDadosCliente(DMOrcamento.fdqryIMP_PROMISSORIASREC_CLIENTE.AsInteger);

            vImpRel.Add(Copy('Cliente: ' + IntToStr(objCliente.CliId) + ' - ' + objCliente.CliRSocialNome, 1, 47));
            vImpRel.Add(Copy(objCliente.CliEndereco + ' ' + objCliente.CliNumero, 1, 60));
            vImpRel.Add(Copy(objCliente.CliBairro + ' - ' + objCliente.CliCidade.CidNome, 1, 60));
            vImpRel.Add(Copy(objCliente.CliCidade.CidUF + ' - ' + objCliente.CliCep + ' - ' + 'TEL: ' + objCliente.CliTelefone, 1, 60));

            if (objCliente.CliCnpjCpf <> EmptyStr) then
              vImpRel.Add('CNPJ/CPF: ' + objCliente.CliCnpjCpf + '   ' + 'I.E/RG: ' + objCliente.CliIeRg);

            if (DMOrcamento.fdqryTB_ECFECF_CODIGO_CONSUMIDOR.AsInteger <> DMOrcamento.fdqryIMP_PROMISSORIASREC_CLIENTE.AsInteger) then
            begin
              if (DMOrcamento.fdqryTB_ECFECF_IMPRIMIR_DEBITO.AsString = 'S') then
              begin
                UclassOrcamento.AbrirQueryValorAbertoCliente(DMOrcamento.fdqryIMP_PROMISSORIASREC_CLIENTE.AsInteger);
                vImpRel.Add('DEBITO ATUAL: R$' +
                            TGlobal.GetInstance.PreencherEspacoDireita(FormatFloat('###,##0.00', DMOrcamento.fdqryValorAbertoClienteVALOR_ABERTO.AsCurrency), ' ', 10));
              end;
            end;

            vImpRel.Add('------------------------------------------------');

            vImpRel.Add('     RECONHECO A DIVIDA REPRESENTADA');
            vImpRel.Add('PELA VENDA DE NUMERO ' + '<n>' + DMOrcamento.fdqryIMP_PROMISSORIASREC_DOCUMENTO.AsString + '</n>');
            vImpRel.Add('COM VENCIMENTO NO DIA ' + '<n>' + FormatDateTime('dd/mm/yyyy', DMOrcamento.fdqryIMP_PROMISSORIASREC_DT_VENCIMENTO.AsDateTime) + '</n>');
            vImpRel.Add('NO VALOR A PRAZO DE R$' + '<n> ' + FormatFloat('#,##0.00 ', DMOrcamento.fdqryIMP_PROMISSORIASVALOR_DOCUMENTO.AsCurrency) + ' </n>');

            vImpRel.Add('------------------------------------------------');
            vImpRel.Add('</ce>' + 'POR ESTAR CIENTE DOS VALOR ACIMA');
            vImpRel.Add('RECONHECO O PRESENTE DOCUMENTO');
            vImpRel.Add('</zera>');
            vImpRel.Add(' ');
            vImpRel.Add(' ');
            vImpRel.Add('ASS: _______________________________________' + '</ae></fn>');
            vImpRel.Add(' ');
            vImpRel.Add(' ');
            vImpRel.Add(' ');
            vImpRel.Add(' ');
            vImpRel.Add(' ');
            vImpRel.Add(' ');
            vImpRel.Add(' ');
            Imprimir(vImpRel.Text);
            CortarPapel(True);
            FreeAndNil(vImpRel);
          end;

          fdqryIMP_PROMISSORIAS.Next;
        end;
      end;
    end;
  finally
    FreeAndNil(objCliente);
  end;
end;

procedure AbrirQueryImpressaoPromissoriasA4(pOrcamento: Integer);
var
  vOrdem: Integer;
begin
  // Memory Table Capa
  DMOrcamento.fdmPromissorias.Close;
  DMOrcamento.fdmPromissorias.Open;
  DMOrcamento.fdmPromissorias.EmptyDataSet;

  UClassOrcamento.AbrirQueryImpPromissoria(pOrcamento);

  try
    if (DMOrcamento.fdqryIMP_PROMISSORIAS.RecordCount > 0) then
    begin
      DMOrcamento.fdqryIMP_PROMISSORIAS.First;
      while not(DMOrcamento.fdqryIMP_PROMISSORIAS.Eof) do
      begin
        vOrdem := vOrdem + 1;
        DMOrcamento.fdmPromissorias.Insert;
          DMOrcamento.fdqryPromissoriasPRO_EMPRESA.AsString         := TGlobal.GetInstance.EmpFantasia;
          DMOrcamento.fdqryPromissoriasPRO_EMPRESA_DADOS.AsString   := TGlobal.GetInstance.EmpEndereco + ', ' +
                                                                       TGlobal.GetInstance.EmpNumero   + sLineBreak +
                                                                       TGlobal.GetInstance.CidNome     + ' - ' +
                                                                       TGlobal.GetInstance.EstSigla    + ' - ' +
                                                                       TGlobal.GetInstance.FormatarCampo('CEP', TGlobal.GetInstance.EmpCep) + sLineBreak +
                                                                       TGlobal.GetInstance.FormataTelefone(TGlobal.GetInstance.EmpTelefone);
          DMOrcamento.fdqryPromissoriasPRO_EMPRESA_CNPJ.AsString    := TGlobal.GetInstance.EmpCnpj;
          DMOrcamento.fdqryPromissoriasPRO_EMPRESA_RAZAO.AsString   := TGlobal.GetInstance.EmpRazao_social;
          DMOrcamento.fdqryPromissoriasPRO_ORDEM.AsInteger          := vOrdem;
          DMOrcamento.fdqryPromissoriasPRO_DOCUMENTO.AsString       := DMOrcamento.fdqryIMP_PROMISSORIASREC_DOCUMENTO.AsString;
          DMOrcamento.fdqryPromissoriasPRO_NUMERO_VENDA.AsString    := DMOrcamento.fdqryIMP_PROMISSORIASREC_ID_ORIGEM.AsString;
          DMOrcamento.fdqryPromissoriasPRO_DT_EMISSAO.AsDateTime    := DMOrcamento.fdqryIMP_ORCAMENTOORC_DT_EMISSAO.AsDateTime;
          DMOrcamento.fdqryPromissoriasPRO_DT_VENCIMENTO.AsDateTime := DMOrcamento.fdqryIMP_PROMISSORIASREC_DT_VENCIMENTO.AsDateTime;
          DMOrcamento.fdqryPromissoriasPRO_VALOR.AsCurrency         := DMOrcamento.fdqryIMP_PROMISSORIASVALOR_DOCUMENTO.AsCurrency;
          DMOrcamento.fdqryPromissoriasPRO_EXTENSO.AsString         := TGlobal.GetInstance.valorPorExtenso(DMOrcamento.fdqryIMP_PROMISSORIASVALOR_DOCUMENTO.AsCurrency);
          DMOrcamento.fdqryPromissoriasPRO_CNPJ_CPF_SACADO.AsString := DMOrcamento.fdqryIMP_ORCAMENTOCLI_CNPJ_CPF.AsString;
          DMOrcamento.fdqryPromissoriasPRO_SACADO.AsString          := DMOrcamento.fdqryIMP_ORCAMENTOORC_CLIENTE.AsString + ' - ' +
                                                                       DMOrcamento.fdqryIMP_ORCAMENTOCLI_RSOCIAL_NOME.AsString;
          DMOrcamento.fdqryPromissoriasPRO_END_SACADO.AsString      := DMOrcamento.fdqryIMP_ORCAMENTOCLI_ENDERECO.AsString + ', ' +
                                                                       DMOrcamento.fdqryIMP_ORCAMENTOCLI_NUMERO.AsString;
          DMOrcamento.fdqryPromissoriasPRO_BAI_SACADO.AsString      := DMOrcamento.fdqryIMP_ORCAMENTOCLI_BAIRRO.AsString;
          DMOrcamento.fdqryPromissoriasPRO_CID_SACADO.AsString      := DMOrcamento.fdqryIMP_ORCAMENTOCID_NOME.AsString;
          DMOrcamento.fdqryPromissoriasPRO_EST_SACADO.AsString      := DMOrcamento.fdqryIMP_ORCAMENTOEST_SIGLA.AsString;
          DMOrcamento.fdqryPromissoriasPRO_CEP_SACADO.AsString      := DMOrcamento.fdqryIMP_ORCAMENTOCLI_CEP.AsString;
          DMOrcamento.fdqryPromissoriasPRO_TEL_SACADO.AsString      := DMOrcamento.fdqryIMP_ORCAMENTOCLI_TELEFONE.AsString;
          DMOrcamento.fdqryPromissoriasPRO_CEL_SACADO.AsString      := DMOrcamento.fdqryIMP_ORCAMENTOCLI_CELULAR.AsString;
          DMOrcamento.fdqryPromissoriasPRO_VENDEDOR.AsString        := DMOrcamento.fdqryIMP_ORCAMENTOORC_VENDEDOR.AsString + ' - ' +
                                                                       DMOrcamento.fdqryIMP_ORCAMENTOVDR_FANTASIA_APELIDO.AsString;
        DMOrcamento.fdmPromissorias.Post;
        DMOrcamento.fdqryIMP_PROMISSORIAS.Next;
      end;

      DMOrcamento.fdmPromissorias.Refresh;
    end;
  finally
    //
  end;
end;

procedure ImprimirPromissoriasRazao(pOrcamento: Integer);
var
  vOrdem: Integer;
begin
  // Memory Table Capa
  DMOrcamento.fdmPromissorias.Close;
  DMOrcamento.fdmPromissorias.Open;
  DMOrcamento.fdmPromissorias.EmptyDataSet;
  UClassOrcamento.AbrirQueryImpPromissoria(pOrcamento);
  try
    if (DMOrcamento.fdqryIMP_PROMISSORIAS.RecordCount > 0) then
    begin
      DMOrcamento.fdqryIMP_PROMISSORIAS.First;
      while not(DMOrcamento.fdqryIMP_PROMISSORIAS.Eof) do
      begin
        vOrdem := vOrdem + 1;
        DMOrcamento.fdmPromissorias.Insert;
          DMOrcamento.fdqryPromissoriasPRO_EMPRESA.AsString         := TGlobal.GetInstance.EmpFantasia;
          DMOrcamento.fdqryPromissoriasPRO_EMPRESA_DADOS.AsString   := TGlobal.GetInstance.EmpEndereco + ', ' +
                                                                       TGlobal.GetInstance.EmpNumero   + sLineBreak +
                                                                       TGlobal.GetInstance.CidNome     + ' - ' +
                                                                       TGlobal.GetInstance.EstSigla    + ' - ' +
                                                                       TGlobal.GetInstance.FormatarCampo('CEP', TGlobal.GetInstance.EmpCep) + sLineBreak +
                                                                       TGlobal.GetInstance.FormataTelefone(TGlobal.GetInstance.EmpTelefone);
          DMOrcamento.fdqryPromissoriasPRO_EMPRESA_CNPJ.AsString    := TGlobal.GetInstance.EmpCnpj;
          DMOrcamento.fdqryPromissoriasPRO_EMPRESA_RAZAO.AsString   := TGlobal.GetInstance.EmpRazao_social;
          DMOrcamento.fdqryPromissoriasPRO_ORDEM.AsInteger          := vOrdem;
          DMOrcamento.fdqryPromissoriasPRO_DOCUMENTO.AsString       := DMOrcamento.fdqryIMP_PROMISSORIASREC_DOCUMENTO.AsString;
          DMOrcamento.fdqryPromissoriasPRO_NUMERO_VENDA.AsString    := DMOrcamento.fdqryIMP_PROMISSORIASREC_ID_ORIGEM.AsString;
          DMOrcamento.fdqryPromissoriasPRO_DT_EMISSAO.AsDateTime    := DMOrcamento.fdqryLISTA_ORCAMENTOORC_DT_EMISSAO.AsDateTime;
          DMOrcamento.fdqryPromissoriasPRO_DT_VENCIMENTO.AsDateTime := DMOrcamento.fdqryIMP_PROMISSORIASREC_DT_VENCIMENTO.AsDateTime;
          DMOrcamento.fdqryPromissoriasPRO_VALOR.AsCurrency         := DMOrcamento.fdqryIMP_PROMISSORIASVALOR_DOCUMENTO.AsCurrency;
          DMOrcamento.fdqryPromissoriasPRO_EXTENSO.AsString         := TGlobal.GetInstance.valorPorExtenso(DMOrcamento.fdqryIMP_PROMISSORIASVALOR_DOCUMENTO.AsCurrency);
          DMOrcamento.fdqryPromissoriasPRO_CNPJ_CPF_SACADO.AsString := DMOrcamento.fdqryLISTA_ORCAMENTOCLI_CNPJ_CPF.AsString;
          DMOrcamento.fdqryPromissoriasPRO_SACADO.AsString          := DMOrcamento.fdqryLISTA_ORCAMENTOORC_CLIENTE.AsString + ' - ' +
                                                                       DMOrcamento.fdqryLISTA_ORCAMENTOCLI_RSOCIAL_NOME.AsString;
          DMOrcamento.fdqryPromissoriasPRO_END_SACADO.AsString      := DMOrcamento.fdqryLISTA_ORCAMENTOCLI_ENDERECO.AsString + ', ' +
                                                                       DMOrcamento.fdqryLISTA_ORCAMENTOCLI_NUMERO.AsString;
          DMOrcamento.fdqryPromissoriasPRO_COM_SACADO.AsString      := DMOrcamento.fdqryLISTA_ORCAMENTOCLI_COMPLEMENTO.AsString;
          DMOrcamento.fdqryPromissoriasPRO_BAI_SACADO.AsString      := DMOrcamento.fdqryLISTA_ORCAMENTOCLI_BAIRRO.AsString;
          DMOrcamento.fdqryPromissoriasPRO_CID_SACADO.AsString      := DMOrcamento.fdqryLISTA_ORCAMENTOCID_NOME.AsString;
          DMOrcamento.fdqryPromissoriasPRO_EST_SACADO.AsString      := DMOrcamento.fdqryLISTA_ORCAMENTOEST_SIGLA.AsString;
          DMOrcamento.fdqryPromissoriasPRO_CEP_SACADO.AsString      := DMOrcamento.fdqryLISTA_ORCAMENTOCLI_CEP.AsString;
          DMOrcamento.fdqryPromissoriasPRO_TEL_SACADO.AsString      := DMOrcamento.fdqryLISTA_ORCAMENTOCLI_TELEFONE.AsString;
          DMOrcamento.fdqryPromissoriasPRO_VENDEDOR.AsString        := DMOrcamento.fdqryLISTA_ORCAMENTOORC_VENDEDOR.AsString + ' - ' +
                                                                       DMOrcamento.fdqryLISTA_ORCAMENTOVDR_FANTASIA_APELIDO.AsString;

          DMOrcamento.fdqryPromissoriasPRO_TRAB_RAZAO.AsString       := DMOrcamento.fdqryLISTA_ORCAMENTOCLI_TRABALHO_RAZAO.AsString;
          DMOrcamento.fdqryPromissoriasPRO_TRAB_COMPLEMENTO.AsString := DMOrcamento.fdqryLISTA_ORCAMENTOCLI_TRABALHO_COMPLEMENTO.AsString;
          DMOrcamento.fdqryPromissoriasPRO_TRAB_ENDERECO.AsString    := DMOrcamento.fdqryLISTA_ORCAMENTOCLI_TRABALHO_ENDERECO.AsString;
          DMOrcamento.fdqryPromissoriasPRO_TRAB_NUMERO.AsString      := DMOrcamento.fdqryLISTA_ORCAMENTOCLI_TRABALHO_NUMERO.AsString;
          DMOrcamento.fdqryPromissoriasPRO_TRAB_BAIRRO.AsString      := DMOrcamento.fdqryLISTA_ORCAMENTOCLI_TRABALHO_BAIRRO.AsString;
          DMOrcamento.fdqryPromissoriasPRO_TRAB_CIDADE.AsString      := DMOrcamento.fdqryLISTA_ORCAMENTOCLI_TRABALHO_CIDADE.AsString;
          DMOrcamento.fdqryPromissoriasPRO_TRAB_UF.AsString          := DMOrcamento.fdqryLISTA_ORCAMENTOCLI_TRABALHO_UF.AsString;
          DMOrcamento.fdqryPromissoriasPRO_TRAB_CEP.AsString         := DMOrcamento.fdqryLISTA_ORCAMENTOCLI_TRABALHO_CEP.AsString;
          DMOrcamento.fdqryPromissoriasPRO_TRAB_TELEFONE.AsString    := DMOrcamento.fdqryLISTA_ORCAMENTOCLI_TRABALHO_TELEFONE.AsString;

        DMOrcamento.fdmPromissorias.Post;
        DMOrcamento.fdqryIMP_PROMISSORIAS.Next;
      end;

      DMOrcamento.fdmPromissorias.Refresh;
      DMOrcamento.frxImprimir_Promissoria.ShowReport();
    end;
  finally
    UClassOrcamento.FecharQueryImpPromissoria();
  end;
end;

//Orcamento A4
procedure ImprimeOrcamentoA4IncrementaLinha();
begin
  if (vLinha = DMOrcamento.fdqryTB_ECFECF_ORCAMENTO_TIPO_FOLHA.AsInteger) then
  begin
    vLinha := 1;
    DMOrcamento.rdprtA4.Novapagina;
  end
  else
    vLinha := vLinha + 1;
end;

procedure ImprimeOrcamentoA4(pOrcamento : integer);
var
  vValorTotalVenda, vDescTotal, vAcrescTotal: Currency;
  vLinhaItem, i, vContLinhasParcelas, vContaRodape: Integer;
  vLinhaPgto, vLinhaParcelas, vObs1, vObs2, vObs3: string;
  vImpCab: Boolean;
begin
  vDescTotal   := 0;
  vAcrescTotal := 0;
  vLinha       := 1;
  vPagina      := 1;
  vLinhaItem   := 0;
  vContaRodape := 1;
  vImpCab      := True;
  try
    UclassOrcamento.AbrirQueryImpressao(pOrcamento);
    if DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.RecordCount > 0 then
    begin
      DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.First;
      DMOrcamento.rdprtA4.OpcoesPreview.Preview := True;
      DMOrcamento.rdprtA4.Abrir;

      while not (DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.Eof) do
      begin
        with DMOrcamento.rdprtA4 do
        begin
          //Imprime cabecalho
          if (vLinhaItem = 0) then
            UClassOrcamento.ImprimeOrcamentoA4Cabecalho(True);
          //Controlo qtde itens
          vLinhaItem := vLinhaItem + 1;
          //Imprime linha do item
          Imp(vLinha, 1, '|');
          ImpVal(vLinha, 3, '0000000', DMOrcamento.fdqryIMP_ORCAMENTO_ITEMORCI_PRODUTO.AsInteger, []);
          Imp(vLinha, 11, '|');
          ImpF(vLinha, 13, copy(ImprimirLegendaProduto(DMOrcamento.fdqryIMP_ORCAMENTO_ITEMORCI_STATUS.AsString) + DMOrcamento.fdqryIMP_ORCAMENTO_ITEMPRD_DESCRICAO.AsString, 1, 42), []);
          Imp(vLinha, 46, '|');
          ImpF(vLinha, 47, copy(DMOrcamento.fdqryIMP_ORCAMENTO_ITEMORCI_UNIDADE.AsString, 1, 3), [comp20]);
          Imp(vLinha, 50, '|');
          ImpVal(vLinha, 51, '###0.###', DMOrcamento.fdqryIMP_ORCAMENTO_ITEMORCI_QUANTIDADE.AsCurrency, []);
          Imp(vLinha, 59, '|');
          ImpVal(vLinha, 61, '###0.00##', DMOrcamento.fdqryIMP_ORCAMENTO_ITEMORCI_VALOR_UNITARIO.AsCurrency, []);
          Imp(vLinha, 71, '|');
          ImpVal(vLinha, 73, '##,##0.00', (DMOrcamento.fdqryIMP_ORCAMENTO_ITEMORCI_VALOR_DESCONTO.AsCurrency + DMOrcamento.fdqryIMP_ORCAMENTO_ITEMORCI_DESCONTO_RATEADO.AsCurrency), []);
          Imp(vLinha, 83, '|');
          ImpVal(vLinha, 86, '##,##0.00', DMOrcamento.fdqryIMP_ORCAMENTO_ITEMORCI_VALOR_TOTAL.AsCurrency, []);
          Imp(vLinha, 96, '|');
          ImprimeOrcamentoA4IncrementaLinha;
          //Acumulo totalizadores
          vDescTotal := (vDescTotal + (DMOrcamento.fdqryIMP_ORCAMENTO_ITEMORCI_VALOR_DESCONTO.AsCurrency + DMOrcamento.fdqryIMP_ORCAMENTO_ITEMORCI_DESCONTO_RATEADO.AsCurrency));
          vAcrescTotal := (vAcrescTotal + (DMOrcamento.fdqryIMP_ORCAMENTO_ITEMORCI_VALOR_ACRESCIMO.AsCurrency + DMOrcamento.fdqryIMP_ORCAMENTO_ITEMORCI_ACRESCIMO_RATEADO.AsCurrency));
        end;

        DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.Next;

        //Vamos Pular a pagina
        if ((vLinhaItem = vPuloPagina) and not (DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.Eof)) then
        begin
          vLinhaItem := 0;
          vPagina := vPagina + 1;
          vImpCab := False;
          UClassOrcamento.ImprimeOrcamentoA4RodapeContinua;
        end;

      end;

      if (vLinhaItem = 0) then
      begin
        UClassOrcamento.ImprimeOrcamentoA4Cabecalho(False);
        vPagina := vPagina + 1;
      end;

      DMOrcamento.rdprtA4.Imp(vLinha, 1, '+----------------------------------------------------------------------------------------------+');
      ImprimeOrcamentoA4IncrementaLinha;

      DMOrcamento.rdprtA4.Imp(vLinha, 1, '| SUB TOTAL: ');
      DMOrcamento.rdprtA4.Imp(vLinha, 14, FormatCurr('###,##0.00', DMOrcamento.fdqryIMP_ORCAMENTOORC_SUB_TOTAL.AsCurrency));

      DMOrcamento.rdprtA4.Imp(vLinha, 27, 'ACRESCIMO: ');
      DMOrcamento.rdprtA4.Imp(vLinha, 38, FormatCurr('###,##0.00', vAcrescTotal));

      DMOrcamento.rdprtA4.Imp(vLinha, 50, 'DESCONTO: ');
      DMOrcamento.rdprtA4.Imp(vLinha, 60, FormatCurr('###,##0.00', vDescTotal));

      DMOrcamento.rdprtA4.Imp(vLinha, 74, 'LIQUIDO: ');
      DMOrcamento.rdprtA4.Imp(vLinha, 83, FormatCurr('###,##0.00', DMOrcamento.fdqryIMP_ORCAMENTOORC_VALOR_TOTAL.AsCurrency));
      DMOrcamento.rdprtA4.Imp(vLinha, 96, '|');
      ImprimeOrcamentoA4IncrementaLinha;

      DMOrcamento.rdprtA4.Imp(vLinha, 1, '+----------------------------------------------------------------------------------------------+');
      ImprimeOrcamentoA4IncrementaLinha;

      //Caculo o rodape se tiver observação
      if (DMOrcamento.fdqryIMP_ORCAMENTOORC_OBSERVACAO.AsString <> EmptyStr) then
      begin
        if (Trim(TGlobal.GetInstance.RemovePalavra(vLinhaParcelas, '|')) = EmptyStr) then
          vContaRodape := vContaRodape + 1;

        vContaRodape := vContaRodape + 1;

        if (Trim(Copy(DMOrcamento.fdqryIMP_ORCAMENTOORC_OBSERVACAO.AsString, 01, 90)) <> EmptyStr) then
          vContaRodape := vContaRodape + 1;

        if (Trim(Copy(DMOrcamento.fdqryIMP_ORCAMENTOORC_OBSERVACAO.AsString, 91, 180)) <> EmptyStr) then
          vContaRodape := vContaRodape + 1;

        if (Trim(Copy(DMOrcamento.fdqryIMP_ORCAMENTOORC_OBSERVACAO.AsString, 181, 271)) <> EmptyStr) then
          vContaRodape := vContaRodape + 1;

        vContaRodape := vContaRodape + 1;
      end;

      if (DMOrcamento.fdqryIMP_FORMA_PGTO.RecordCount > 0) then
        vContaRodape := (vContaRodape + DMOrcamento.fdqryIMP_FORMA_PGTO.RecordCount);

      if (DMOrcamento.fdqryIMP_PARCELAS.RecordCount > 0) then
        vContaRodape := (vContaRodape + DMOrcamento.fdqryIMP_PARCELAS.RecordCount);

      if (DMOrcamento.fdqryTB_ECFECF_CODIGO_CONSUMIDOR.AsInteger = DmOrcamento.fdqryIMP_ORCAMENTOORC_CLIENTE.AsInteger) then
        vContaRodape := (vContaRodape - 1);

      if (((vLinha + vContaRodape) >= DMOrcamento.fdqryTB_ECFECF_ORCAMENTO_TIPO_FOLHA.AsInteger)  or (vLinha < 2)) then
      begin
        If (vLinha > 2) then
        begin
          for i := 0 to (DMOrcamento.fdqryTB_ECFECF_ORCAMENTO_TIPO_FOLHA.AsInteger - vLinha) do
          begin
            ImprimeOrcamentoA4IncrementaLinha;
          end;
        end;

        vPagina := vPagina + 1;
        UClassOrcamento.ImprimeOrcamentoA4Cabecalho(False);
      end;

      //Formas de pagamento
      if (DMOrcamento.fdqryIMP_FORMA_PGTO.RecordCount > 0) then
      begin
        vLinhaPgto := '|FORMA PGTO: ';
        DMOrcamento.fdqryIMP_FORMA_PGTO.First;
        while not (DMOrcamento.fdqryIMP_FORMA_PGTO.Eof) do
        begin
          with DMOrcamento.rdprtA4 do
          begin
             vLinhaPgto := vLinhaPgto + DMOrcamento.fdqryIMP_FORMA_PGTOORCP_FORMA_PAGTO.AsString + ': ' + FormatCurr('#,##0.00', DMOrcamento.fdqryIMP_FORMA_PGTOORCP_VALOR.AsCurrency);
          end;
          DMOrcamento.fdqryIMP_FORMA_PGTO.Next;
          if not(DMOrcamento.fdqryIMP_FORMA_PGTO.Eof) then
            vLinhaPgto := vLinhaPgto + '; ';
        end;
        DMOrcamento.rdprtA4.Imp(vLinha, 1, vLinhaPgto);
        DMOrcamento.rdprtA4.Imp(vLinha, 96, '|');
        ImprimeOrcamentoA4IncrementaLinha;
      end;

      //Parcelas
      if (DMOrcamento.fdqryIMP_PARCELAS.RecordCount > 0) then
      begin
        vContLinhasParcelas := 0;
        vLinhaParcelas := '|PARCELAS..: ';
        DMOrcamento.fdqryIMP_PARCELAS.First;
        while not (DMOrcamento.fdqryIMP_PARCELAS.Eof) do
        begin
          with DMOrcamento.rdprtA4 do
          begin
             vContLinhasParcelas := vContLinhasParcelas + 1;
             vLinhaParcelas := vLinhaParcelas + TGlobal.GetInstance.PreencherEspacoDireita(DMOrcamento.fdqryIMP_PARCELASREC_DOCUMENTO.AsString, ' ', 9) + ' ' + DMOrcamento.fdqryIMP_PARCELASREC_DT_VENCIMENTO.AsString + ' ' + TGlobal.GetInstance.PreencherEspacoEsquerda(FormatCurr('##,##0.00', DMOrcamento.fdqryIMP_PARCELASREC_VALOR.AsCurrency), ' ', 10) + TGlobal.GetInstance.PreencherEspacoEsquerda(' ', ' ', 19);
             if (vContLinhasParcelas = 2) then
             begin
               DMOrcamento.rdprtA4.Imp(vLinha, 1, vLinhaParcelas);
               DMOrcamento.rdprtA4.Imp(vLinha, 96, '|');
               ImprimeOrcamentoA4IncrementaLinha;
               vContLinhasParcelas := 0;
               vLinhaParcelas := '|            ';
             end;
          end;
          DMOrcamento.fdqryIMP_PARCELAS.Next;
        end;
        if (Trim(TGlobal.GetInstance.RemovePalavra(vLinhaParcelas, '|')) <> EmptyStr) then
        begin
          DMOrcamento.rdprtA4.Imp(vLinha, 1, vLinhaParcelas);
          DMOrcamento.rdprtA4.Imp(vLinha, 96, '|');
          ImprimeOrcamentoA4IncrementaLinha;
          DMOrcamento.rdprtA4.Imp(vLinha, 1, '+----------------------------------------------------------------------------------------------+');
          ImprimeOrcamentoA4IncrementaLinha;
        end;
      end;

      vObs1 := Trim(Copy(DMOrcamento.fdqryIMP_ORCAMENTOORC_OBSERVACAO.AsString, 01, 90));
      vObs2 := Trim(Copy(DMOrcamento.fdqryIMP_ORCAMENTOORC_OBSERVACAO.AsString, 91, 180));
      vObs3 := Trim(Copy(DMOrcamento.fdqryIMP_ORCAMENTOORC_OBSERVACAO.AsString, 181, 271));


      if (vObs1 <> EmptyStr) then
      begin
        if (Trim(TGlobal.GetInstance.RemovePalavra(vLinhaParcelas, '|')) = EmptyStr) then
        begin
          DMOrcamento.rdprtA4.Imp(vLinha, 1, '+----------------------------------------------------------------------------------------------+');
          ImprimeOrcamentoA4IncrementaLinha;
        end;
        DMOrcamento.rdprtA4.Imp(vLinha, 1, '| OBSERVACAO: ');
        DMOrcamento.rdprtA4.Imp(vLinha, 96, '|');
        ImprimeOrcamentoA4IncrementaLinha;

        if (vObs1 <> EmptyStr) then
        begin
          DMOrcamento.rdprtA4.Imp(vLinha, 1, '| ' + vObs1);
          DMOrcamento.rdprtA4.Imp(vLinha, 96, '|');
          ImprimeOrcamentoA4IncrementaLinha;
        end;

        if (vObs2 <> EmptyStr) then
        begin
          DMOrcamento.rdprtA4.Imp(vLinha, 1, '| ' + vObs2);
          DMOrcamento.rdprtA4.Imp(vLinha, 96, '|');
          ImprimeOrcamentoA4IncrementaLinha;
        end;

        if (vObs3 <> EmptyStr) then
        begin
          DMOrcamento.rdprtA4.Imp(vLinha, 1, '| ' + vObs3);
          DMOrcamento.rdprtA4.Imp(vLinha, 96, '|');
          ImprimeOrcamentoA4IncrementaLinha;
        end;

        DMOrcamento.rdprtA4.Imp(vLinha, 1, '+----------------------------------------------------------------------------------------------+');
        ImprimeOrcamentoA4IncrementaLinha;
      end;

      DMOrcamento.rdprtA4.Imp(vLinha, 1, '     ');
      ImprimeOrcamentoA4IncrementaLinha;

      if (DMOrcamento.fdqryTB_ECFECF_CODIGO_CONSUMIDOR.AsInteger <> DmOrcamento.fdqryIMP_ORCAMENTOORC_CLIENTE.AsInteger) then
        DMOrcamento.rdprtA4.Imp(vLinha, 2, 'ASSINATURA:________________________________________')
      else
        DMOrcamento.rdprtA4.Imp(vLinha, 1, '     ');
      ImprimeOrcamentoA4IncrementaLinha;

      DMOrcamento.rdprtA4.Imp(vLinha, 1, '     ');
      ImprimeOrcamentoA4IncrementaLinha;
    end
  finally
    DMOrcamento.rdprtA4.Fechar;
    DMOrcamento.fdqryIMP_PARCELAS.Close;
    DMOrcamento.fdqryIMP_FORMA_PGTO.Close;
    DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.Close;
    DMOrcamento.fdqryIMP_ORCAMENTO.Close;
  end;
end;

procedure ImprimeOrcamentoA4Cabecalho(pImprime: Boolean);
var
  vImpCliente, vImpEndereco, vImpCep, vImpBairro, vImpCidade, vImpTel, vImpDoc1, vImpDoc2, vRestante: string;
  vEmpEnd, vEmpBai, vEmpCid, vEmpEst, vEmpCep, vEmpTel: string;
begin
  vEmpEnd     := EmptyStr;
  vEmpBai     := EmptyStr;
  vEmpCid     := EmptyStr;
  vEmpEst     := EmptyStr;
  vEmpCep     := EmptyStr;
  vEmpTel     := EmptyStr;
  vRestante   := EmptyStr;

  if DMOrcamento.fdqryTB_ECFECF_ORCAMENTO_TIPO_FOLHA.AsInteger = 66 then
    vPuloPagina := 51
  else
    vPuloPagina := 18;

  if (Trim(TGlobal.GetInstance.EmpEndereco) <> EmptyStr) then
    vEmpEnd := TGlobal.GetInstance.EmpEndereco + ', ' + TGlobal.GetInstance.EmpNumero;

  if (Trim(TGlobal.GetInstance.EmpBairro) <> EmptyStr) then
    vEmpBai := ' - ' + TGlobal.GetInstance.EmpBairro;

  if (Trim(TGlobal.GetInstance.CidNome) <> EmptyStr) then
    vEmpCid := ' - ' + TGlobal.GetInstance.CidNome;

  if (Trim(TGlobal.GetInstance.EstSigla) <> EmptyStr) then
    vEmpCep := ' - ' + TGlobal.GetInstance.EstSigla;

  if (Trim(TGlobal.GetInstance.EmpTelefone) <> EmptyStr) then
    vEmpTel := ' - ' + TGlobal.GetInstance.EmpTelefone;

  DMOrcamento.rdprtA4.Imp(vLinha, 1, '+----------------------------------------------------------------------------------------------+');
  ImprimeOrcamentoA4IncrementaLinha;
  DMOrcamento.rdprtA4.Impf(vLinha, 1, TGlobal.GetInstance.PosPrinterCentralizar(TGlobal.GetInstance.EmpFantasia, 95), [negrito]);
  DMOrcamento.rdprtA4.Imp(vLinha, 1, '|');
  DMOrcamento.rdprtA4.Imp(vLinha, 96, '|');
  ImprimeOrcamentoA4IncrementaLinha;
  DMOrcamento.rdprtA4.Impf(vLinha, 1, TGlobal.GetInstance.PosPrinterCentralizar(vEmpEnd +
                                                                               vEmpBai +
                                                                               vEmpCid +
                                                                               vEmpCep +
                                                                               vEmpTel, 96), [negrito]);
  DMOrcamento.rdprtA4.Imp(vLinha, 1, '|');
  DMOrcamento.rdprtA4.Imp(vLinha, 96, '|');
  ImprimeOrcamentoA4IncrementaLinha;
  DMOrcamento.rdprtA4.Imp(vLinha, 1, '|                         ORCAMENTO NAO E VALIDO COMO DOCUMENTO FISCAL                         |');
  ImprimeOrcamentoA4IncrementaLinha;
  DMOrcamento.rdprtA4.Imp(vLinha, 1, '+----------------------------------------------------------------------------------------------+');
  ImprimeOrcamentoA4IncrementaLinha;

  DMOrcamento.rdprtA4.Imp(vLinha, 1, '|ORCAMENTO: ' + FormatFloat('000000', DMOrcamento.fdqryIMP_ORCAMENTOORC_ID.AsInteger));

  DMOrcamento.rdprtA4.Imp(vLinha, 22, 'EMISSAO: ' + FormatDateTime('DD/MM/YYYY HH:MM:SS', DMOrcamento.fdqryIMP_ORCAMENTOORC_DT_LANCAMENTO.AsDateTime));

  if (DMOrcamento.fdqryIMP_ORCAMENTOORC_VENDEDOR.AsInteger > 0) then
    DMOrcamento.rdprtA4.Imp(vLinha, 53, 'VENDEDOR: ' + Copy(DMOrcamento.fdqryIMP_ORCAMENTOVDR_FANTASIA_APELIDO.AsString, 01, 22) );

  DMOrcamento.rdprtA4.Imp(vLinha, 87, 'PAG: ' + FormatFloat('000', vPagina));
  DMOrcamento.rdprtA4.Imp(vLinha, 96, '|');
  ImprimeOrcamentoA4IncrementaLinha;

  if (pImprime = True) then
  begin
    vImpCliente  := IfThen(DMOrcamento.fdqryIMP_ORCAMENTOORC_CLIENTE_AVULSO.AsString = 'S', FormatFloat('00000', DMOrcamento.fdqryIMP_ORCAMENTOORC_CLIENTE.AsInteger) + ' - ' +
                                                                                                                 DMOrcamento.fdqryIMP_ORCAMENTOORC_CLIENTE_NOME.AsString,
                                                                                            FormatFloat('00000', DMOrcamento.fdqryIMP_ORCAMENTOORC_CLIENTE.AsInteger) + ' - ' +
                                                                                                                 DMOrcamento.fdqryIMP_ORCAMENTOCLI_RSOCIAL_NOME.AsString);

    vImpEndereco := IfThen(DMOrcamento.fdqryIMP_ORCAMENTOORC_CLIENTE_AVULSO.AsString = 'S', Copy(DMOrcamento.fdqryIMP_ORCAMENTOORC_CLIENTE_ENDERECO.AsString, 1 , 78),
                                                                                            Copy(DMOrcamento.fdqryIMP_ORCAMENTOCLI_ENDERECO.AsString, 1 ,69) + ' ' +
                                                                                            copy(DMOrcamento.fdqryIMP_ORCAMENTOCLI_NUMERO.AsString, 1, 8));

    vImpCep      := IfThen(DMOrcamento.fdqryIMP_ORCAMENTOORC_CLIENTE_AVULSO.AsString = 'S', Copy(TGlobal.GetInstance.FormatarCampo('CEP', DMOrcamento.fdqryIMP_ORCAMENTOORC_CLIENTE_CEP.AsString), 1, 9),
                                                                                            Copy(TGlobal.GetInstance.FormatarCampo('CEP', DMOrcamento.fdqryIMP_ORCAMENTOCLI_CEP.AsString), 1, 9));

    vImpBairro   := IfThen(DMOrcamento.fdqryIMP_ORCAMENTOORC_CLIENTE_AVULSO.AsString = 'S', Copy(DMOrcamento.fdqryIMP_ORCAMENTOORC_CLIENTE_BAIRRO.AsString, 1, 28),
                                                                                            Copy(DMOrcamento.fdqryIMP_ORCAMENTOCLI_BAIRRO.AsString, 1, 28));

    vImpCidade   := IfThen(DMOrcamento.fdqryIMP_ORCAMENTOORC_CLIENTE_AVULSO.AsString = 'S', Copy(DMOrcamento.fdqryIMP_ORCAMENTOORC_CLIENTE_CIDADE.AsString, 1, 24) + ' - ' +
                                                                                            Copy(DMOrcamento.fdqryIMP_ORCAMENTOORC_CLIENTE_ESTADO.AsString, 1, 2),
                                                                                            Copy(DMOrcamento.fdqryIMP_ORCAMENTOCID_NOME.AsString, 1, 24) + ' - ' +
                                                                                            Copy(DMOrcamento.fdqryIMP_ORCAMENTOEST_SIGLA.AsString, 1, 2));

    vImpTel      := IfThen(DMOrcamento.fdqryIMP_ORCAMENTOORC_CLIENTE_AVULSO.AsString = 'S', Copy(DMOrcamento.fdqryIMP_ORCAMENTOORC_CLIENTE_TEL.AsString, 1, 13),
                                                                                            Copy(DMOrcamento.fdqryIMP_ORCAMENTOCLI_TELEFONE.AsString, 1, 13));

    DMOrcamento.rdprtA4.Imp(vLinha, 1, '+----------------------------------------------------------------------------------------------+');
    ImprimeOrcamentoA4IncrementaLinha;

    DMOrcamento.rdprtA4.Imp(vLinha, 1, '|');
    DMOrcamento.rdprtA4.ImpF(vLinha, 2, Copy('CLIENTE: ' + vImpCliente, 1, 42), [negrito]);
    DMOrcamento.rdprtA4.ImpF(vLinha, 79, 'PLACA: ' + DMOrcamento.fdqryIMP_ORCAMENTOORC_PLACA.AsString, []);
    DMOrcamento.rdprtA4.Imp(vLinha, 96, '|');
    ImprimeOrcamentoA4IncrementaLinha;

    if (Trim(vImpEndereco) <> EmptyStr) then
    begin
      vPuloPagina := (vPuloPagina - 2);

      DMOrcamento.rdprtA4.Imp(vLinha, 01, '|ENDERECO: ' + vImpEndereco);
      DMOrcamento.rdprtA4.Imp(vLinha, 79, ' CEP: ' + vImpCep);
      DMOrcamento.rdprtA4.Imp(vLinha, 96, '|');
      ImprimeOrcamentoA4IncrementaLinha;

      DMOrcamento.rdprtA4.Imp(vLinha, 1, '|BAIRRO: ' + vImpBairro);
      DMOrcamento.rdprtA4.Imp(vLinha, 39, 'CIDADE: ' + vImpCidade);
      DMOrcamento.rdprtA4.Imp(vLinha, 76, 'TEL: ' + vImpTel);
      DMOrcamento.rdprtA4.Imp(vLinha, 96, '|');
      ImprimeOrcamentoA4IncrementaLinha;
    end;

    if (DMOrcamento.fdqryIMP_ORCAMENTOORC_CLIENTE_AVULSO.AsString = 'S') then
    begin
      if (Trim(DMOrcamento.fdqryIMP_ORCAMENTOORC_CLIENTE_CNPJ_CPF.AsString) <> EmptyStr) then
        vImpDoc1 := TGlobal.GetInstance.PreencherEspacoDireita('CNPJ/CPF: ' + DMOrcamento.fdqryIMP_ORCAMENTOORC_CLIENTE_CNPJ_CPF.AsString, ' ', 32);

      if (Trim(DMOrcamento.fdqryIMP_ORCAMENTOORC_CLIENTE_IE_CI.AsString) <> EmptyStr) then
        vImpDoc2 := TGlobal.GetInstance.PreencherEspacoDireita('I.E/C.I: ' + DMOrcamento.fdqryIMP_ORCAMENTOORC_CLIENTE_IE_CI.AsString, ' ', 31);
    end
    else
    begin
      if (Trim(DMOrcamento.fdqryIMP_ORCAMENTOCLI_CNPJ_CPF.AsString) <> EmptyStr) then
        vImpDoc1 := TGlobal.GetInstance.PreencherEspacoDireita('CNPJ/CPF: ' + DMOrcamento.fdqryIMP_ORCAMENTOCLI_CNPJ_CPF.AsString, ' ', 32);

      if (Trim(DMOrcamento.fdqryIMP_ORCAMENTOCLI_IE_RG.AsString) <> EmptyStr) then
        vImpDoc2 := TGlobal.GetInstance.PreencherEspacoDireita('I.E/C.I: ' + DMOrcamento.fdqryIMP_ORCAMENTOCLI_IE_RG.AsString, ' ', 31);
    end;

    if (DMOrcamento.fdqryTB_ECFECF_IMPRIMIR_DEBITO.AsString = 'S') then
    begin
      UclassOrcamento.AbrirQueryValorAbertoCliente(DmOrcamento.fdqryIMP_ORCAMENTOORC_CLIENTE.AsInteger);
      if (DMOrcamento.fdqryValorAbertoClienteVALOR_ABERTO.AsCurrency > 0) then
        vRestante := TGlobal.GetInstance.PreencherEspacoEsquerda('RESTANTE NA CONTA: ' + FormatCurr('###,##0.00', DMOrcamento.fdqryValorAbertoClienteVALOR_ABERTO.AsCurrency), ' ', 29);
    end;

    if ((Trim(vImpDoc1) <> EmptyStr)
    or (Trim(vImpDoc2) <> EmptyStr)
    or (Trim(vRestante) <> EmptyStr))
    then
    begin
      vPuloPagina := (vPuloPagina - 1);
      DMOrcamento.rdprtA4.Imp(vLinha, 1, '|' + Trim(vImpDoc1 + vImpDoc2 + vRestante));
      DMOrcamento.rdprtA4.Imp(vLinha, 96, '|');
      ImprimeOrcamentoA4IncrementaLinha;
    end;
  end;

  if not(DMOrcamento.fdqryIMP_ORCAMENTO_ITEM.Eof) then
  begin
    DMOrcamento.rdprtA4.Imp(vLinha, 1, '+----------------------------------------------------------------------------------------------+');
    ImprimeOrcamentoA4IncrementaLinha;
    DMOrcamento.rdprtA4.Imp(vLinha, 1, '|  CODIGO | DESCRICAO MERCADORIA             |UN |   QTDE |  UNITARIO |  DESCONTO | TOTAL ITEM |');
    ImprimeOrcamentoA4IncrementaLinha;
    DMOrcamento.rdprtA4.Imp(vLinha, 1, '+----------------------------------------------------------------------------------------------+');
    ImprimeOrcamentoA4IncrementaLinha;
  end;
end;

procedure ImprimeOrcamentoA4RodapeContinua();
begin
  DMOrcamento.rdprtA4.Imp(vLinha, 1, '+----------------------------------------------------------------------------------------------+');
  ImprimeOrcamentoA4IncrementaLinha;
  DMOrcamento.rdprtA4.Imp(vLinha, 1, '|                                                                                CONTINUA ===> |');
  ImprimeOrcamentoA4IncrementaLinha;
  DMOrcamento.rdprtA4.Imp(vLinha, 1, '+----------------------------------------------------------------------------------------------+');
  ImprimeOrcamentoA4IncrementaLinha;
  DMOrcamento.rdprtA4.Imp(vLinha, 1, '     ');
  ImprimeOrcamentoA4IncrementaLinha;
end;

procedure ImprimirPromissoriasA4(pOrcamento: integer);
var
  vLinha: Integer;
begin
  //DMOrcamento.rdprtA4.OpcoesPreview.Preview := False;

  if not(DMOrcamento.fdqryIMP_PROMISSORIAS.RecordCount > 0) then
    Exit;

  DMOrcamento.fdqryIMP_PROMISSORIAS.First;
  while not(DMOrcamento.fdqryIMP_PROMISSORIAS.Eof) do
  begin
    DMOrcamento.rdprtA4.Abrir;
    try
      vLinha := 1;
      DMOrcamento.rdprtA4.Imp(vLinha, 01, '|---------------------------------------------------------------------------------------------|');
      Inc(vLinha);
      DMOrcamento.rdprtA4.Imp(vLinha, 01, '|' + TGlobal.GetInstance.EmpFantasia);
      DMOrcamento.rdprtA4.Imp(vLinha, 95, '|');
      Inc(vLinha);
      DMOrcamento.rdprtA4.Imp(vLinha, 01, '|ORCAMENTO: ' + FormatFloat('00000000', DMOrcamento.fdqryIMP_PROMISSORIASREC_ID_ORIGEM.AsInteger));
      DMOrcamento.rdprtA4.Imp(vLinha, 95, '|');
      Inc(vLinha);
      DMOrcamento.rdprtA4.Imp(vLinha, 01, '|' + FormatDateTime('dd/mm/yyyy', getDate));
      DMOrcamento.rdprtA4.Imp(vLinha, 13, FormatDateTime('hh:mm:ss', getNow));
      DMOrcamento.rdprtA4.Imp(vLinha, 95, '|');
      Inc(vLinha);
      DMOrcamento.rdprtA4.Imp(vLinha, 01, '|---------------------------------------------------------------------------------------------|');
      Inc(vLinha);
      DMOrcamento.rdprtA4.Impf(vLinha, Round(48 - (Length('PROMISSORIA') / 2)), 'PROMISSORIA', []);
      DMOrcamento.rdprtA4.Imp(vLinha, 01, '|');
      DMOrcamento.rdprtA4.Imp(vLinha, 95, '|');
      Inc(vLinha);
      DMOrcamento.rdprtA4.Imp(vLinha, 01, '|---------------------------------------------------------------------------------------------|');
      Inc(vLinha);
      DMOrcamento.rdprtA4.Imp(vLinha, 01, copy('|Cliente: ' + DMOrcamento.fdqryIMP_PROMISSORIASREC_CLIENTE.AsString + ' - ' + DMOrcamento.fdqryIMP_PROMISSORIASCLI_RSOCIAL_NOME.AsString, 1, 54));
      DMOrcamento.rdprtA4.Imp(vLinha, 95, '|');
      Inc(vLinha);
      DMOrcamento.rdprtA4.Imp(vLinha, 01, copy('|' + DMOrcamento.fdqryIMP_PROMISSORIASCLI_ENDERECO.AsString, 1 ,45) + ', ' + copy(DMOrcamento.fdqryIMP_PROMISSORIASCLI_NUMERO.AsString, 1, 8));
      DMOrcamento.rdprtA4.Imp(vLinha, 95, '|');
      Inc(vLinha);
      DMOrcamento.rdprtA4.Imp(vLinha, 01, copy('|' + DMOrcamento.fdqryIMP_PROMISSORIASCLI_BAIRRO.AsString, 1 ,20) + ' - ' + copy(DMOrcamento.fdqryIMP_PROMISSORIASCID_NOME.AsString, 1, 30));
      DMOrcamento.rdprtA4.Imp(vLinha, 95, '|');
      Inc(vLinha);
      DMOrcamento.rdprtA4.Imp(vLinha, 01, copy('|' + TGlobal.GetInstance.FormatarCampo('CEP', DMOrcamento.fdqryIMP_PROMISSORIASCLI_CEP.AsString),1 ,9));
      DMOrcamento.rdprtA4.Imp(vLinha, 23, 'UF: ' + copy(DMOrcamento.fdqryIMP_PROMISSORIASEST_SIGLA.AsString, 1, 2));
      DMOrcamento.rdprtA4.Imp(vLinha, 38, 'TEL: ' + copy(DMOrcamento.fdqryIMP_PROMISSORIASCLI_TELEFONE.AsString, 1, 13));
      DMOrcamento.rdprtA4.Imp(vLinha, 95, '|');
      Inc(vLinha);
      DMOrcamento.rdprtA4.Imp(vLinha, 01, '|---------------------------------------------------------------------------------------------|');
      Inc(vLinha);
      DMOrcamento.rdprtA4.Imp(vLinha, 01, '| DOCUMENTO             VENCIMENTO               VALOR');
      DMOrcamento.rdprtA4.Imp(vLinha, 95, '|');
      Inc(vLinha);
      DMOrcamento.rdprtA4.Imp(vLinha, 01, '|---------------------------------------------------------------------------------------------|');
      Inc(vLinha);
      DMOrcamento.rdprtA4.Imp(vLinha, 01, copy('|' + DMOrcamento.fdqryIMP_PROMISSORIASREC_DOCUMENTO.AsString, 1, 23));
      DMOrcamento.rdprtA4.Imp(vLinha, 24, FormatDateTime('dd/mm/yyyy', DMOrcamento.fdqryIMP_PROMISSORIASREC_DT_VENCIMENTO.AsDateTime));
      DMOrcamento.rdprtA4.ImpVal(vLinha, 50, '#,##0.00 ', DMOrcamento.fdqryIMP_PROMISSORIASVALOR_DOCUMENTO.AsCurrency, []);
      DMOrcamento.rdprtA4.Imp(vLinha, 95, '|');
      Inc(vLinha);
      DMOrcamento.rdprtA4.Imp(vLinha, 01, '|---------------------------------------------------------------------------------------------|');
      Inc(vLinha);
      DMOrcamento.rdprtA4.Imp(vLinha, 14, 'POR ESTAR CIENTE DOS VALOR ACIMA, RECONHECO O PRESENTE DOCUMENTO.');
      DMOrcamento.rdprtA4.Imp(vLinha, 01, '|');
      DMOrcamento.rdprtA4.Imp(vLinha, 95, '|');
      Inc(vLinha);
      DMOrcamento.rdprtA4.Imp(vLinha, 01, '|');
      DMOrcamento.rdprtA4.Imp(vLinha, 95, '|');
      Inc(vLinha);
      DMOrcamento.rdprtA4.Imp(vLinha, 01, '|');
      DMOrcamento.rdprtA4.Imp(vLinha, 95, '|');
      Inc(vLinha);
      DMOrcamento.rdprtA4.Imp(vLinha, 01, '|');
      DMOrcamento.rdprtA4.Imp(vLinha, 20, 'ASS: ___________________________________________________');
      DMOrcamento.rdprtA4.Imp(vLinha, 95, '|');
      Inc(vLinha);
      DMOrcamento.rdprtA4.Imp(vLinha, 01, '|');
      DMOrcamento.rdprtA4.Imp(vLinha, 95, '|');
      Inc(vLinha);
      DMOrcamento.rdprtA4.Imp(vLinha, 01, '|');
      DMOrcamento.rdprtA4.Imp(vLinha, 95, '|');
      Inc(vLinha);
      DMOrcamento.rdprtA4.Imp(vLinha, 01, '|---------------------------------------------------------------------------------------------|');
      Inc(vLinha);
//      DMOrcamento.rdprtA4.Imp(vLinha, 01, '|');
//      DMOrcamento.rdprtA4.Imp(vLinha, 95, '|');
//      Inc(vLinha);
//      DMOrcamento.rdprtA4.Imp(vLinha, 01, '|');
//      DMOrcamento.rdprtA4.Imp(vLinha, 95, '|');
//      Inc(vLinha);
      DMOrcamento.rdprtA4.TamanhoQteLinhas := vLinha;
    finally
      DMOrcamento.rdprtA4.Fechar;
    end;
    DMOrcamento.fdqryIMP_PROMISSORIAS.Next;
  end;
end;

procedure ImprimirPromissoriasFolha(pOrcamento: integer);
var
  vLinha: Integer;
  vValorPromissoria: string;
begin

  UclassOrcamento.AbrirQueryImpressao(pOrcamento);

  if not(DMOrcamento.fdqryIMP_PROMISSORIAS.RecordCount > 0) then
    Exit;

  DMOrcamento.rdprtA4.OpcoesPreview.Preview := False;
  DMOrcamento.rdprtA4.TamanhoQteLinhas := 24;
  DMOrcamento.fdqryIMP_PROMISSORIAS.First;
  while not(DMOrcamento.fdqryIMP_PROMISSORIAS.Eof) do
  begin
    DMOrcamento.rdprtA4.Abrir;
    try
      vLinha := 1;
      vValorPromissoria := TGlobal.GetInstance.PreencherEspacoEsquerda('R$' + FormatFloat('###,##0.00', DMOrcamento.fdqryIMP_PROMISSORIASVALOR_DOCUMENTO.AsCurrency), ' ', 10);
      DMOrcamento.rdprtA4.Imp(vLinha, 01, '   ');
      Inc(vLinha);
      DMOrcamento.rdprtA4.Impf(vLinha, 01, 'PROMISSORIA', [negrito]+[expandido]);
      Inc(vLinha);
      DMOrcamento.rdprtA4.Imp(vLinha, 01, '------------------------------------------------------------------------------------------------');
      Inc(vLinha);

      DMOrcamento.rdprtA4.Impf(vLinha, 01, TGlobal.GetInstance.EmpFantasia, [expandido]);
      Inc(vLinha);

      DMOrcamento.rdprtA4.Imp(vLinha, 01, TGlobal.GetInstance.EmpEndereco + ' ' +
                                          TGlobal.GetInstance.EmpNumero);
      DMOrcamento.rdprtA4.Impf(vLinha, 76, FormatDateTime('dd/mm/yyyy', DMOrcamento.fdqryIMP_PROMISSORIASREC_DT_VENCIMENTO.AsDateTime), [negrito]+[expandido]);
      Inc(vLinha);

      DMOrcamento.rdprtA4.Imp(vLinha, 01, TGlobal.GetInstance.CidNome + ' - ' +
                                          TGlobal.GetInstance.EstSigla + ' - ' +
                                          TGlobal.GetInstance.EmpCep);
      DMOrcamento.rdprtA4.Impf(vLinha, 76, vValorPromissoria, [negrito]+[expandido]);
      Inc(vLinha);

      DMOrcamento.rdprtA4.Imp(vLinha, 01, '------------------------------------------------------------------------------------------------');
      Inc(vLinha);

      DMOrcamento.rdprtA4.Imp(vLinha, 01, 'NUMERO...: ' + FormatFloat('00000000', DMOrcamento.fdqryIMP_PROMISSORIASREC_ID_ORIGEM.AsInteger));
      if (DMOrcamento.fdqryIMP_PROMISSORIASORC_VENDEDOR.AsInteger > 0) then
      begin
        DMOrcamento.rdprtA4.Imp(vLinha, 25, 'VENDEDOR.: ' + FormatFloat('000', DMOrcamento.fdqryIMP_PROMISSORIASORC_VENDEDOR.AsInteger)
                                                          + ' - ' +
                                                          DMOrcamento.fdqryIMP_PROMISSORIASVDR_FANTASIA_APELIDO.AsString);
      end;
      Inc(vLinha);

      DMOrcamento.rdprtA4.Imp(vLinha, 01, '------------------------------------------------------------------------------------------------');
      Inc(vLinha);

      DMOrcamento.rdprtA4.Imp(vLinha, 01, copy('Cliente: ' + DMOrcamento.fdqryIMP_PROMISSORIASREC_CLIENTE.AsString + ' - ' + DMOrcamento.fdqryIMP_PROMISSORIASCLI_RSOCIAL_NOME.AsString, 1, 54));
      Inc(vLinha);

      DMOrcamento.rdprtA4.Imp(vLinha, 01, copy(DMOrcamento.fdqryIMP_PROMISSORIASCLI_ENDERECO.AsString, 1 ,45) + ', ' + copy(DMOrcamento.fdqryIMP_PROMISSORIASCLI_NUMERO.AsString, 1, 8));
      Inc(vLinha);

      DMOrcamento.rdprtA4.Imp(vLinha, 01, copy(DMOrcamento.fdqryIMP_PROMISSORIASCLI_BAIRRO.AsString, 1 ,20) + ' - ' + copy(DMOrcamento.fdqryIMP_PROMISSORIASCID_NOME.AsString, 1, 30));
      Inc(vLinha);

      DMOrcamento.rdprtA4.Imp(vLinha, 01, copy(TGlobal.GetInstance.FormatarCampo('CEP', DMOrcamento.fdqryIMP_PROMISSORIASCLI_CEP.AsString),1 ,9));
      DMOrcamento.rdprtA4.Imp(vLinha, 23, 'UF: ' + copy(DMOrcamento.fdqryIMP_PROMISSORIASEST_SIGLA.AsString, 1, 2));
      DMOrcamento.rdprtA4.Imp(vLinha, 38, 'TEL: ' + copy(DMOrcamento.fdqryIMP_PROMISSORIASCLI_TELEFONE.AsString, 1, 13));
      Inc(vLinha);

      DMOrcamento.rdprtA4.Imp(vLinha, 01, '------------------------------------------------------------------------------------------------');
      Inc(vLinha);

      DMOrcamento.rdprtA4.Imp(vLinha, 01, '     ');
      Inc(vLinha);

      DMOrcamento.rdprtA4.Imp(vLinha, 01, 'POR ESTAR CIENTE DOS VALORES ACIMA, RECONHECO O PRESENTE DOCUMENTO.');
      Inc(vLinha);

      DMOrcamento.rdprtA4.Imp(vLinha, 01, '     ');
      Inc(vLinha);

      DMOrcamento.rdprtA4.Imp(vLinha, 01, 'ASS. SACADO: ________________________________________________________________________________');
      Inc(vLinha);

      DMOrcamento.rdprtA4.Imp(vLinha, 01, '     ');
      Inc(vLinha);

      DMOrcamento.rdprtA4.Imp(vLinha, 01, '     ');
      Inc(vLinha);

      DMOrcamento.rdprtA4.Imp(vLinha, 01, '     ');
      Inc(vLinha);

      DMOrcamento.rdprtA4.Imp(vLinha, 01, '     ');
      Inc(vLinha);

      DMOrcamento.rdprtA4.Imp(vLinha, 01, '     ');
      Inc(vLinha);

    finally
      DMOrcamento.rdprtA4.Fechar;
    end;
    DMOrcamento.fdqryIMP_PROMISSORIAS.Next;
  end;
end;

procedure AbrirGaveta(pPodeAbrir: Boolean = False);
var
  vBuffer: ansiString;
  vTexto : TextFile;
  vMarca : string;
begin
  case AnsiIndexStr(DMOrcamento.fdqryTB_ECFECF_ORCAMENTO_MODELO.AsString, ['ppTexto', 'ppEscPosEpson', 'ppEscBematech', 'ppEscDaruma', 'ppEscElgin', 'ppEscPosEpson1', 'ppEscDiebold']) of
    0 : vMarca := 'TEXTO';
    1 : vMarca := 'EPSON';
    2 : vMarca := 'BEMATECH';
    3 : vMarca := 'DARUMA';
    4 : vMarca := 'ELGIN';
    5 : vMarca := 'ELGIN';
    6 : vMarca := 'DIEBOLD';
  end;

  if (DMOrcamento.fdqryTB_ECFECF_ORCAMENTO_IMP_BOBINA.AsString <> 'F') then
    TGlobal.GetInstance.EnviarComandoImpressora('G', vMarca)
  else
  begin
   try
    if not(vMarca = 'ELGIN') then
    begin
      if pPodeAbrir then
      begin
        with (DMOrcamento.frxREL_ABRIR_GAVETA) do
        begin
          PrintOptions.ShowDialog := False;
          PrepareReport(True);
          Print;
        end;
      end;
    end
    else
      TGlobal.GetInstance.EnviarComandoImpressora('G',
                                                  vMarca,
                                                  DMOrcamento.fdqryTB_ECFECF_ORCAMENTO_PORTA_REDE.AsString);

    except

    end;

  end;
end;

function VerificarPermissao(pPermissao: string; pEspecial: string = 'N'): Boolean;
begin
  if (pEspecial = 'N') then
  begin
    if (DMOrcamento.fdqryTB_ECFECF_PEDIR_LIBERACAO.AsString = 'N') then
    begin
      Result := True;
      exit;
    end;
  end;

  //Senha do cartão
  if (pEspecial = 'G') then
  begin
    if (Assigned(FrmManLiberacaoSenha)) then
      Exit;

    Application.CreateForm(TFrmManLiberacaoSenha, FrmManLiberacaoSenha);
    try
      if (FrmManLiberacaoSenha.ShowModal = mrOk) then
        Result := True
      else
        Result := False;
    finally
      FreeAndNil(FrmManLiberacaoSenha);
    end;

    exit;
  end;

  //Senha normal pra liberar o pré-venda
  Application.CreateForm(TFrmOrcamentoLiberaAcao, FrmOrcamentoLiberaAcao);
  try
    FrmOrcamentoLiberaAcao.vTipoAcao.pString01 := pPermissao;
    if (FrmOrcamentoLiberaAcao.ShowModal = mrOk) then
      Result := True
    else
      Result := False;
  finally
    FreeAndNil(FrmOrcamentoLiberaAcao);
  end;

end;

// Exportar Orcamento
procedure IniciarExportar(pAbertura: TParametro);
begin
  UClassOrcamento.AbrirQueryExportarItens(pAbertura.pInteger01);
  // Abrir Query para manutenção de Cupom Fiscal
  DMOrcamento.fdqryTB_ORCAMENTO.Close;
  DMOrcamento.fdqryTB_ORCAMENTO.ParamByName('orc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrcamento.fdqryTB_ORCAMENTO.ParamByName('orc_id').AsInteger := pAbertura.pInteger01;
  DMOrcamento.fdqryTB_ORCAMENTO.Open;
  DMOrcamento.fdqryTB_ORCAMENTO.Edit;
  UClassOrcamento.AlterarSelecaoItens('N');
  UClassOrcamento.AlterarSelecaoItens('-');
end;

procedure AbrirQueryExportarItens(pOrcamento: integer);
begin
  DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEM.Close;
  DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEM.ParamByName('orci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEM.ParamByName('orci_orcamento').AsInteger := pOrcamento;
  DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEM.Open;
end;

procedure FecharQueryExportarItens();
begin
  DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEM.Close;
end;

procedure FinalizarExportar(pBotao: string);
begin
  if (pBotao = 'CON') then
  begin
    if (DMOrcamento.fdqryTB_ORCAMENTO.State in [dsEdit, dsInsert]) then
      DMOrcamento.fdqryTB_ORCAMENTO.Post;

    if (DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEM.State in [dsEdit, dsInsert]) then
      DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEM.Post;

    DMOrcamento.fdqryTB_ORCAMENTO.Close;
    DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEM.Close;

    if (DMOrcamento.fdtrnsOrcamento.Active) then
      DMOrcamento.fdtrnsOrcamento.Commit;
  end
  else
  if (pBotao = 'CAN') then
  begin
    if (DMOrcamento.fdqryTB_ORCAMENTO.State in [dsEdit, dsInsert]) then
      DMOrcamento.fdqryTB_ORCAMENTO.Cancel;
    if (DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEM.State in [dsEdit, dsInsert]) then
      DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEM.Cancel;

    DMOrcamento.fdqryTB_ORCAMENTO.Close;
    DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEM.Close;
    if (DMOrcamento.fdtrnsOrcamento.Active) then
      DMOrcamento.fdtrnsOrcamento.Rollback;
  end
end;

procedure AlterarSelecaoItens(pImportar: string);
var
  vRegistro: TBookmark;
begin
  // '-' -> Marcar apenas os que possui estoque sufuciente
  // '=' -> Marcar apenas os que o estoque loja é maior ou igual ao depósito
  DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEM.DisableControls;
  vRegistro := DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEM.Bookmark;
  try
    DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEM.First;
    while not(DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEM.Eof) do
    begin
      DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEM.Edit;

      // Marca e desmarca o campo
      if (DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEMPGRU_EXPORTAR.AsString = 'N') then
        DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEMORCI_IMPORTAR.asstring := 'N'
      else
      if (pImportar = '-') and (DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEMESTOQUE_NF.AsCurrency > DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEMORCI_QUANTIDADE.AsCurrency) then
        DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEMORCI_IMPORTAR.asstring := 'S'
      else
      if (pImportar = '=') and (DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEMESTOQUE_NF.AsCurrency > DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEMORCI_QUANTIDADE.AsCurrency)
                           and (DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEMESTOQUE_NF.AsCurrency >= DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEMESTOQUE_PRODUTO.AsCurrency)
      then
        DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEMORCI_IMPORTAR.asstring := 'S'
      else
      if not(pImportar = '-') and not(pImportar = '=') then
        DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEMORCI_IMPORTAR.asstring := pImportar;


      DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEM.Post;
      DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEM.Next;
    end;
  finally
    if (vRegistro <> nil) and (DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEM.RecordCount > 0) then
    begin
      DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEM.GotoBookmark(vRegistro);
      DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEM.FreeBookmark(vRegistro);
    end;
    DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEM.EnableControls;
  end;
end;

procedure CalcularValorExportado();
begin
  DMOrcamento.fdqryTB_ORCAMENTOCalcFields(DMOrcamento.fdqryTB_ORCAMENTO);
end;

procedure AbrirQueryValorAbertoCliente(pIdCliente : Integer);
begin
  with DMOrcamento do
  begin
    fdqryValorAbertoCliente.Close;
    fdqryValorAbertoCliente.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    fdqryValorAbertoCliente.ParamByName('rec_cliente').AsInteger := pIdCliente;
    fdqryValorAbertoCliente.Open;
  end;
end;

procedure FecharQueryValorAbertoCliente;
begin
  dmorcamento.fdqryValorAbertoCliente.Close;
end;

procedure ImprimirSuprimentoSangria(pECF: Integer; pTipo, pEspecieMoeda, pObservacao: string; pValor: Currency);
var
  ArqINI, vImpressoraPadrao, vImpPadraoSangria: string;
  ArquivoINI : TIniFile;
begin
  if (DMOrcamento.fdqryTB_ECFECF_DELIVERY.AsString = 'S') then
    ArqINI := ExtractFilePath(Application.ExeName) + 'ECF\' + TGlobal.GetInstance.EmpCnpj + '\ConfiguraDEL.Ini'
  else
    ArqINI := ExtractFilePath(Application.ExeName) + 'ECF\' + TGlobal.GetInstance.EmpCnpj + '\ConfiguraORC.Ini';

  ArquivoINI := TIniFile.Create(ArqINI);
  try
    vImpressoraPadrao := ArquivoINI.ReadString('ECF', 'Impressora Padrão', vImpressoraPadrao);

    vImpPadraoSangria := ArquivoINI.ReadString('ECF', 'Impressora Padrão Sangria', vImpPadraoSangria);

    if (vImpPadraoSangria = EmptyStr) then
      vImpPadraoSangria := vImpressoraPadrao;
  finally
    ArquivoINI.Free;
  end;

  try
    UClassOrcamento.LeConfiguracaoOrcamento;

    if (vImpTipo = 'F') then
    begin

      if FileExists(vImpSanSup) then
      begin
        // Abro o arquivo para impressão
        DMOrcamento.frxSangriaSuprimento.Clear;
        DMOrcamento.frxSangriaSuprimento.LoadFromFile(vImpSanSup);

        if (pTipo = 'S') then
          DMOrcamento.frxSangriaSuprimento.variables['vTitulo'] := QuotedStr('COMPROVANTE SUPRIMENTO')
        else
          DMOrcamento.frxSangriaSuprimento.variables['vTitulo'] := QuotedStr('COMPROVANTE SANGRIA');

        DMOrcamento.frxSangriaSuprimento.variables['vCaixa'] := QuotedStr(Copy(FormatFloat('000', DMOrcamento.fdqryTB_ECFECF_ID.AsInteger) + ' - ' + DMOrcamento.fdqryTB_ECFECF_DESCRICAO.AsString , 1, 48));
        DMOrcamento.frxSangriaSuprimento.variables['vUsuario'] := QuotedStr(Copy(FormatFloat('000', TGlobal.GetInstance.UsuId) + ' - ' + TGlobal.GetInstance.UsuNome , 1, 48));
        DMOrcamento.frxSangriaSuprimento.variables['vEspecie'] := QuotedStr(pEspecieMoeda);
        DMOrcamento.frxSangriaSuprimento.variables['vValor'] := QuotedStr(FormatCurr('####,0.00', pValor));
        DMOrcamento.frxSangriaSuprimento.variables['vDestino'] := QuotedStr(pObservacao);

       //Informo a impressoa que sera impresso
       if not(vImpPadraoSangria = EmptyStr) then
         DMOrcamento.frxSangriaSuprimento.PrintOptions.Printer := vImpPadraoSangria;

        // Mostrar opção para escolher a impressora
        if (vImpImpressora = 'N') then
          DMOrcamento.frxSangriaSuprimento.PrintOptions.ShowDialog := False
        else
          DMOrcamento.frxSangriaSuprimento.PrintOptions.ShowDialog := True;

        // Mostrar Preview
        if (vImpPreview = 'N') then
        begin
          DMOrcamento.frxSangriaSuprimento.PrepareReport();
          DMOrcamento.frxSangriaSuprimento.Print;
        end
        else
          DMOrcamento.frxSangriaSuprimento.ShowReport();
      end
      else
      begin
        MessageDlg('Impressão não configurada. Faltando o arquivo (.fr3).',  mtError, [mbOK], 0);
      end;
    end
    else
    begin
      //Preparo o relatório
      vImpRel := TStringList.Create;
      with DMOrcamento.ACBrPrinter do
      begin
        try

          if not(UClassOrcamento.CarregarConfiguracaoPosPrinter(DMOrcamento.fdqryTB_ECFECF_ORCAMENTO_PORTA_REDE.AsString,
                                                                DMOrcamento.fdqryTB_ECFECF_ORCAMENTO_MODELO.AsString))
          then
          begin
            MessageDlg('FALHA NA IMPRESSORA! VERIFIQUE!',  mtError, [mbOK], 0);
            Exit;
          end;

          //Cabecalho
          vImpRel.Add('</zera>');
          vImpRel.Add('------------------------------------------------');

          if (pTipo = 'S') then
          begin
            vImpRel.Add('</ce>' +
                        '<e><c>' +
                        '*** SUPRIMENTO ***' +
                        '</e></c>' +
                        '</ae></fn>');
          end
          else
          begin
            vImpRel.Add('</ce>' +
                        '<e><c>' +
                        '*** SANGRIA ***' +
                        '</e></c>' +
                        '</ae></fn>');
          end;

          vImpRel.Add('</zera>');
          vImpRel.Add('------------------------------------------------');
          vImpRel.Add('Data emissao: ' + FormatDateTime('DD/MM/YYYY', UClassGlobal.getDate) + StringOfChar(' ', 2) +
                                         FormatDateTime('HH:MM:SS', UClassGlobal.getNow));
          vImpRel.Add('CAIXA:   ' +
                      FormatFloat('000', DMOrcamento.fdqryTB_ECFECF_ID.AsInteger) +
                      ' - ' +
                      DMOrcamento.fdqryTB_ECFECF_DESCRICAO.AsString);
          vImpRel.Add('USUARIO: ' +
                      FormatFloat('000', TGlobal.GetInstance.UsuId) +
                      ' - ' +
                      TGlobal.GetInstance.UsuNome);
          vImpRel.Add('------------------------------------------------');
          DMOrcamento.rdprtTICKET.Imp(vLinha, 1, Copy(pEspecieMoeda, 1, 45));
          DMOrcamento.rdprtTICKET.ImpVal(vLinha, 46, '###,##0.00', pValor, []);
          vImpRel.Add('<e><c>' +
                      TGlobal.GetInstance.PreencherEspacoDireita(pEspecieMoeda, ' ', 18) +
                      TGlobal.GetInstance.PreencherEspacoEsquerda(FormatCurr('####0.00', pValor), ' ', 10) +
                      '</e></c>');
          vImpRel.Add(' ');
          vImpRel.Add(Copy(pObservacao, 1, 48));
          vImpRel.Add('------------------------------------------------');
          vImpRel.Add(' ');
          vImpRel.Add(' ');
          vImpRel.Add(' ');
          vImpRel.Add('ASS: ___________________________________________');
          vImpRel.Add(' ');
          vImpRel.Add(' ');
          vImpRel.Add(' ');
          vImpRel.Add('------------------------------------------------');
          vImpRel.Add(' ');
          vImpRel.Add(' ');
          vImpRel.Add(' ');
          Imprimir(vImpRel.Text);
          CortarPapel(True);
        finally
          FreeAndNil(vImpRel);
        end;
      end;
    end;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

function ImprimirLegendaProduto(pStatus: string): string;
begin
  Result := EmptyStr;
  if (pStatus = 'N') then
    Result := '*'
  else
  if (pStatus = 'P') then
    Result := '**'
  else
  if (pStatus = 'Q') then
    Result := '***'
  else
  if (pStatus = 'D') then
    Result := '****';
end;

procedure MostrarMensagem(pMensagem: string);
begin
  Application.CreateForm(TFrmProdutoNaoCadastrado, FrmProdutoNaoCadastrado);
  try
    FrmProdutoNaoCadastrado.Width := 900;
    FrmProdutoNaoCadastrado.vDescricao := pMensagem;
    FrmProdutoNaoCadastrado.ShowModal;
  finally
    FreeAndNil(FrmProdutoNaoCadastrado);
  end;
end;

Function VerificaSeProdutoFracionado(pECF: Integer; pUnidade: string): Integer;
var
  Query: TFDQuery;
begin
  //Busco o código do produto
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                       ');
    Query.SQL.Add('    tb_ecf_un_fracionado.unf_empresa                         ');
    Query.SQL.Add('from tb_ecf_un_fracionado                                    ');
    Query.SQL.Add('where                                                        ');
    Query.SQL.Add('   (                                                         ');
    Query.SQL.Add('      (tb_ecf_un_fracionado.unf_empresa = :unf_empresa)      ');
    Query.SQL.Add('   and                                                       ');
    Query.SQL.Add('      (tb_ecf_un_fracionado.unf_ecf = :unf_ecf)              ');
    Query.SQL.Add('   and                                                       ');
    Query.SQL.Add('      (tb_ecf_un_fracionado.unf_unidade = :unf_unidade)      ');
    Query.SQL.Add('   )                                                         ');
    Query.ParamByName('unf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('unf_ecf').AsInteger     := pECF;
    Query.ParamByName('unf_unidade').AsString  := pUnidade;
    Query.Open;
    if (Query.RecordCount > 0) then
      Result := Query.FieldByName('unf_empresa').AsInteger
    else
      Result := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure LeConfiguracaoOrcamento;
begin
  vImpPreview     := DMOrcamento.fdqryTB_ECFECF_ORCAMENTO_MOSTRAR_PREVIEW.AsString;
  vImpImpressora  := DMOrcamento.fdqryTB_ECFECF_ORCAMENTO_MOSTRAR_IMP.AsString;
  vImpArquivo     := DMOrcamento.fdqryTB_ECFECF_ARQUIVO_IMPRESSAO.AsString;
  vImpPromissoria := DMOrcamento.fdqryTB_ECFECF_ARQUIVO_PROMISSORIA.AsString;
  vImpSanSup      := DMOrcamento.fdqryTB_ECFECF_ARQUIVO_SAN_SUP.AsString;
  vImpTipo        := DMOrcamento.fdqryTB_ECFECF_ORCAMENTO_IMP_BOBINA.AsString;
  vImpOrdem       := DMOrcamento.fdqryTB_ECFECF_ORDEM_IMPRESSAO.AsString;
  vImpAoGravar    := DMOrcamento.fdqryTB_ECFECF_IMPRIMIR_AO_GRAVAR.AsString;
  vImpNomeEmpresa := DMOrcamento.fdqryTB_ECFECF_IMPRIMIR_NOME_EMPRESA.AsString;
  vModImpressao   := DMOrcamento.fdqryTB_ECFECF_MODELO_IMPRESSAO.AsString;
end;

procedure ImprimirTicketOrcamento(pOrcamento: Integer; pPerguntar: Boolean; pPessoas: Integer = 0; pCliente: Integer = 0);
begin
  try
    UClassOrcamento.LeConfiguracaoOrcamento;

    if (pPerguntar = False) then
    begin
      if (vImpAoGravar <> 'S') then
        Exit;
    end;

    if vModImpressao = 'B' then
    begin
      if (vImpTipo = 'F') then
      begin
        UClassOrcamento.GerarTicket(pOrcamento, pPerguntar, pCliente);
        exit;
      end
      else
      begin
        if (pOrcamento > 0) then
        begin
          if (vImpTipo = 'R') then
          begin
            if (UClassOrcamento.CarregarConfiguracaoPosPrinter(DMOrcamento.fdqryTB_ECFECF_ORCAMENTO_PORTA_REDE.AsString,
                                                               DMOrcamento.fdqryTB_ECFECF_ORCAMENTO_MODELO.AsString))
            then
              UClassOrcamento.ImprimirOrcamentoPosPrinter(pOrcamento, pPessoas)
            else
              MessageDlg('FALHA NA IMPRESSORA! VERIFIQUE!',  mtError, [mbOK], 0);
          end;
        end
      end
    end
    else
    begin
      DMOrcamento.rdprtA4.TamanhoQteLinhas := DMOrcamento.fdqryTB_ECFECF_ORCAMENTO_TIPO_FOLHA.AsInteger;
      UClassOrcamento.ImprimeOrcamentoA4(pOrcamento);
    end;

    UClassOrcamento.AbrirQueryImpPromissoria(pOrcamento);
    try
      if (DMOrcamento.fdqryIMP_PROMISSORIAS.RecordCount > 0) then
      begin
        if (MessageDlg('Deseja Imprimir Notinhas do Cliente?', mtConfirmation, mbYesNo, 0) = mrYes) then
        begin
          if (DMOrcamento.fdqryTB_ECFECF_MODELO_IMPRESSAO.AsString = 'B') then
          begin
            if (vImpTipo = 'R') then
            begin
              if (UClassOrcamento.CarregarConfiguracaoPosPrinter(DMOrcamento.fdqryTB_ECFECF_ORCAMENTO_PORTA_REDE.AsString,
                                                                 DMOrcamento.fdqryTB_ECFECF_ORCAMENTO_MODELO.AsString))
              then
                UClassOrcamento.ImprimirPromissoriasPosPrinter(pOrcamento)
              else
                MessageDlg('FALHA NA IMPRESSORA! VERIFIQUE!',  mtError, [mbOK], 0);
            end;
          end
          else
            UClassOrcamento.ImprimirPromissoriasA4(pOrcamento);
        end;
      end;
    finally
      UClassOrcamento.FecharQueryImpPromissoria();
    end;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure ImprimirPromissorias(pOrcamento: Integer);
begin
  try
    UClassOrcamento.LeConfiguracaoOrcamento;

    if vModImpressao = 'B' then
    begin
      if (vImpTipo = 'F') then
      begin
        try
          UClassOrcamento.AbrirQueryImpressaoPromissoriasA4(pOrcamento);
          UClassOrcamento.AbrirQueryImpressaoPromissoriasFast(0, DMOrcamento.fdqryIMP_PROMISSORIASREC_ID_ORIGEM.AsInteger);

          if ((DMOrcamento.fdqryIMP_PROMISSORIAS.RecordCount > 0) and FileExists(vImpPromissoria)) then
          begin
            if (MessageDlg('Deseja Imprimir as Promissórias do Cliente?', mtConfirmation, mbYesNo, 0) = mrNo) then
            begin
              UClassOrcamento.FecharQueryImpressao;
              Exit;
            end;

            if (DMOrcamento.fdqryTB_ECFECF_TIPO_PROMISSORIA.AsString <> 'S') then
            begin
              DMOrcamento.fdqryIMP_PROMISSORIAS.First;
              while not(DMOrcamento.fdqryIMP_PROMISSORIAS.Eof) do
              begin
                // Abrir Query de promissórias
                UClassOrcamento.AbrirQueryImpressaoPromissoriasFast(DMOrcamento.fdqryIMP_PROMISSORIASREC_ID.AsInteger, 0);
                // Abrir o arquivo para impressão
                DMOrcamento.frxPromissorias.Clear;
                DMOrcamento.frxPromissorias.LoadFromFile(vImpPromissoria);
                DMOrcamento.frxPromissorias.variables['vNomeEmpresa']:= QuotedStr(TGlobal.GetInstance.EmpFantasia);

                // Mostrar opção para escolher a impressora
                if (vImpImpressora = 'N') then
                  DMOrcamento.frxPromissorias.PrintOptions.ShowDialog := False
                else
                  DMOrcamento.frxPromissorias.PrintOptions.ShowDialog := True;

                // Mostrar Preview
                if (vImpPreview = 'N') then
                begin
                  DMOrcamento.frxPromissorias.PrepareReport();
                  DMOrcamento.frxPromissorias.Print;
                end
                else
                  DMOrcamento.frxPromissorias.ShowReport();

                DMOrcamento.fdqryIMP_PROMISSORIAS_FAST.Close;
                DMOrcamento.fdqryIMP_PROMISSORIAS.Next;
              end;
            end
            else
            begin
              // Abrir o arquivo para impressão
              UClassOrcamento.AbrirQueryImpressaoPromissoriasA4(pOrcamento);
              UClassOrcamento.AbrirQueryImpressaoPromissoriasFast(0, DMOrcamento.fdqryIMP_PROMISSORIASREC_ID_ORIGEM.AsInteger);

              DMOrcamento.frxPromissorias.Clear;
              DMOrcamento.frxPromissorias.LoadFromFile(vImpPromissoria);
              DMOrcamento.frxPromissorias.variables['vNomeEmpresa']:= QuotedStr(TGlobal.GetInstance.EmpFantasia);

              // Mostrar opção para escolher a impressora
              if (vImpImpressora = 'N') then
                DMOrcamento.frxPromissorias.PrintOptions.ShowDialog := False
              else
                DMOrcamento.frxPromissorias.PrintOptions.ShowDialog := True;

              // Mostrar Preview
              if (vImpPreview = 'N') then
              begin
                DMOrcamento.frxPromissorias.PrepareReport();
                DMOrcamento.frxPromissorias.Print;
              end
              else
                DMOrcamento.frxPromissorias.ShowReport();
            end;
          end;
        finally
          UClassOrcamento.FecharQueryImpressao;
          UClassOrcamento.FecharQueryImpPromissoria();
        end;
        exit;
      end
    end;

    UClassOrcamento.AbrirQueryImpPromissoria(pOrcamento);
    try
      if (DMOrcamento.fdqryIMP_PROMISSORIAS.RecordCount > 0) then
      begin
        if (MessageDlg('Deseja Imprimir Notinhas do Cliente?', mtConfirmation, mbYesNo, 0) = mrYes) then
        begin
          if (DMOrcamento.fdqryTB_ECFECF_MODELO_IMPRESSAO.AsString = 'B') then
          begin
            if (vImpTipo = 'R') then
            begin
              if (UClassOrcamento.CarregarConfiguracaoPosPrinter(DMOrcamento.fdqryTB_ECFECF_ORCAMENTO_PORTA_REDE.AsString,
                                                                 DMOrcamento.fdqryTB_ECFECF_ORCAMENTO_MODELO.AsString))
              then
                UClassOrcamento.ImprimirPromissoriasPosPrinter(pOrcamento)
              else
                MessageDlg('FALHA NA IMPRESSORA! VERIFIQUE!',  mtError, [mbOK], 0);
            end;
          end
          else
            UClassOrcamento.ImprimirPromissoriasA4(pOrcamento);
        end;
      end;
    finally
      UClassOrcamento.FecharQueryImpPromissoria();
    end;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure GerarTicket(pOrcamento: Integer; pPerguntar: Boolean; pCliente: Integer = 0);
var
  ArqINI, vImpressoraPadrao, vImpressoraPadraoPromissoria: string;
  ArquivoINI : TIniFile;
begin
  if (DMOrcamento.fdqryTB_ECFECF_DELIVERY.AsString = 'S') then
    ArqINI := ExtractFilePath(Application.ExeName) + 'ECF\' + TGlobal.GetInstance.EmpCnpj + '\ConfiguraDEL.Ini'
  else
    ArqINI := ExtractFilePath(Application.ExeName) + 'ECF\' + TGlobal.GetInstance.EmpCnpj + '\ConfiguraORC.Ini';

  ArquivoINI := TIniFile.Create(ArqINI);
  try
    vImpressoraPadrao := ArquivoINI.ReadString('ECF', 'Impressora Padrão', vImpressoraPadrao);

    vImpressoraPadraoPromissoria := ArquivoINI.ReadString('ECF', 'Impressora Padrão Promissoria', vImpressoraPadraoPromissoria);

    if (vImpressoraPadraoPromissoria = EmptyStr) then
      vImpressoraPadraoPromissoria := vImpressoraPadrao;
  finally
    ArquivoINI.Free;
  end;

  try
    UClassOrcamento.AbrirQueryImpressao(pOrcamento, pCliente);
    UClassOrcamento.AbrirQueryImpressaoItensFast(pOrcamento, vImpOrdem);
    UClassOrcamento.AbrirQueryImpressaoComplementoFast(pOrcamento);
    UClassOrcamento.AbrirQueryImpressaoPromissoriasA4(pOrcamento);
    UClassOrcamento.AbrirQueryImpressaoPromissoriasFast(0, DMOrcamento.fdqryIMP_PROMISSORIASREC_ID_ORIGEM.AsInteger);

    if FileExists(vImpArquivo) then
    begin

      with DMOrcamento.frxCupom do
      begin
        // Abro o arquivo para impressão
        Clear;
        LoadFromFile(vImpArquivo);
        PrintOptions.PrintMode := pmDefault;

        if (DMOrcamento.fdqryTB_ECFECF_IMPRIMIR_PRINT_MODE.AsString = '1') then
          PrintOptions.PrintMode := pmSplit
        else
        if (DMOrcamento.fdqryTB_ECFECF_IMPRIMIR_PRINT_MODE.AsString = '2') then
          PrintOptions.PrintMode := pmJoin
        else
        if (DMOrcamento.fdqryTB_ECFECF_IMPRIMIR_PRINT_MODE.AsString = '3') then
          PrintOptions.PrintMode := pmScale;

        variables['vConsumidorFinal']:= DMOrcamento.fdqryTB_ECFECF_CODIGO_CONSUMIDOR.AsString;
        variables['vUsuario']:= QuotedStr(TGlobal.GetInstance.UsuNome);

        if (vImpNomeEmpresa = 'S') then
        begin
          variables['vMostraDados']:= QuotedStr('S');
          variables['vEmpresa']:= QuotedStr(TGlobal.GetInstance.EmpFantasia);
          variables['vDadosEmpresa']:= TGlobal.GetInstance.EmpEndereco + ', ' +
                                                            TGlobal.GetInstance.EmpNumero   + sLineBreak +
                                                            TGlobal.GetInstance.CidNome     + ' - ' +
                                                            TGlobal.GetInstance.EstSigla    + ' - ' +
                                                            TGlobal.GetInstance.FormatarCampo('CEP', TGlobal.GetInstance.EmpCep) + sLineBreak +
                                                            TGlobal.GetInstance.FormataTelefone(TGlobal.GetInstance.EmpTelefone);
        end
        else
        begin
          variables['vMostraDados']:= QuotedStr('N');
          variables['vEmpresa']:= QuotedStr('TICKET ORCAMENTO');
        end;

        //Imprimir restante na conta do cliente
        if ((DMOrcamento.fdqryTB_ECFECF_IMPRIMIR_DEBITO.AsString = 'S') and
           (DMOrcamento.fdqryTB_ECFECF_CODIGO_CONSUMIDOR.AsInteger <> DmOrcamento.fdqryIMP_ORCAMENTOORC_CLIENTE.AsInteger))
        then
        begin
          UclassOrcamento.AbrirQueryValorAbertoCliente(DmOrcamento.fdqryIMP_ORCAMENTOORC_CLIENTE.AsInteger);
          //variables['vValorRestante']:= QuotedStr(FormatCurr('##,##0.00', (DMOrcamento.fdqryValorAbertoClienteVALOR_ABERTO.AsCurrency - DMOrcamento.fdqryIMP_ORCAMENTOORC_VALOR_TOTAL.AsCurrency)));
          variables['vValorRestante']:= QuotedStr(FormatCurr('##,##0.00', DMOrcamento.fdqryValorAbertoClienteVALOR_ABERTO.AsCurrency));
          dmorcamento.fdqryValorAbertoCliente.Close;
        end
        else
          variables['vMostraRestante']:= QuotedStr('N');

        //Imprimir vendedor
        if (DMOrcamento.fdqryTB_ECFECF_IMPRIMIR_VENDEDOR.AsString = 'S') then
          variables['vMostraVendedor']:= QuotedStr('S')
        else
          variables['vMostraVendedor']:= QuotedStr('N');

       //Informo a impressoa que sera impresso
       if not(vImpressoraPadrao = EmptyStr) then
         PrintOptions.Printer := vImpressoraPadrao;

        // Mostrar opção para escolher a impressora
        if (vImpImpressora = 'N') then
          PrintOptions.ShowDialog := False
        else
          PrintOptions.ShowDialog := True;

        // Mostrar Preview
        if (vImpPreview = 'N') then
        begin
          PrepareReport();
          Print;
        end
        else
          ShowReport();
      end;
    end;

    if ((DMOrcamento.fdqryIMP_PROMISSORIAS.RecordCount > 0) and FileExists(vImpPromissoria)) then
    begin
      if (pPerguntar = True) then
      begin
        if (MessageDlg('Deseja Imprimir as Promissórias do Cliente?', mtConfirmation, mbYesNo, 0) = mrNo) then
        begin
          UClassOrcamento.FecharQueryImpressao;
          Exit;
        end;
      end;

      if (DMOrcamento.fdqryTB_ECFECF_TIPO_PROMISSORIA.AsString <> 'S') then
      begin
        DMOrcamento.fdqryIMP_PROMISSORIAS.First;
        while not(DMOrcamento.fdqryIMP_PROMISSORIAS.Eof) do
        begin
          // Abrir Query de promissórias
          UClassOrcamento.AbrirQueryImpressaoPromissoriasFast(DMOrcamento.fdqryIMP_PROMISSORIASREC_ID.AsInteger, 0);
          // Abrir o arquivo para impressão
          DMOrcamento.frxPromissorias.Clear;
          DMOrcamento.frxPromissorias.LoadFromFile(vImpPromissoria);

          DMOrcamento.frxPromissorias.PrintOptions.PrintMode := pmDefault;

          if (DMOrcamento.fdqryTB_ECFECF_IMPRIMIR_PRINT_MODE.AsString = '1') then
            DMOrcamento.frxPromissorias.PrintOptions.PrintMode := pmSplit
          else
          if (DMOrcamento.fdqryTB_ECFECF_IMPRIMIR_PRINT_MODE.AsString = '2') then
            DMOrcamento.frxPromissorias.PrintOptions.PrintMode := pmJoin
          else
          if (DMOrcamento.fdqryTB_ECFECF_IMPRIMIR_PRINT_MODE.AsString = '3') then
            DMOrcamento.frxPromissorias.PrintOptions.PrintMode := pmScale;

          DMOrcamento.frxPromissorias.variables['vNomeEmpresa']:= QuotedStr(TGlobal.GetInstance.EmpFantasia);
          DMOrcamento.frxPromissorias.variables['vImpDebito']:= QuotedStr(DMOrcamento.fdqryTB_ECFECF_IMPRIMIR_DEBITO.AsString);

          // Mostrar opção para escolher a impressora
          if (vImpImpressora = 'N') then
            DMOrcamento.frxPromissorias.PrintOptions.ShowDialog := False
          else
            DMOrcamento.frxPromissorias.PrintOptions.ShowDialog := True;

         //Informo a impressoa que sera impresso
         if not(vImpressoraPadraoPromissoria = EmptyStr) then
           DMOrcamento.frxPromissorias.PrintOptions.Printer := vImpressoraPadraoPromissoria;

          // Mostrar Preview
          if (vImpPreview = 'N') then
          begin
            DMOrcamento.frxPromissorias.PrepareReport();
            DMOrcamento.frxPromissorias.Print;
          end
          else
            DMOrcamento.frxPromissorias.ShowReport();

          DMOrcamento.fdqryIMP_PROMISSORIAS_FAST.Close;
          DMOrcamento.fdqryIMP_PROMISSORIAS.Next;
        end;
      end
      else
      begin
        // Abrir o arquivo para impressão
        DMOrcamento.frxPromissorias.Clear;
        DMOrcamento.frxPromissorias.LoadFromFile(vImpPromissoria);

        DMOrcamento.frxPromissorias.PrintOptions.PrintMode := pmDefault;

        if (DMOrcamento.fdqryTB_ECFECF_IMPRIMIR_PRINT_MODE.AsString = '1') then
          DMOrcamento.frxPromissorias.PrintOptions.PrintMode := pmSplit
        else
        if (DMOrcamento.fdqryTB_ECFECF_IMPRIMIR_PRINT_MODE.AsString = '2') then
          DMOrcamento.frxPromissorias.PrintOptions.PrintMode := pmJoin
        else
        if (DMOrcamento.fdqryTB_ECFECF_IMPRIMIR_PRINT_MODE.AsString = '3') then
          DMOrcamento.frxPromissorias.PrintOptions.PrintMode := pmScale;

        DMOrcamento.frxPromissorias.variables['vNomeEmpresa']:= QuotedStr(TGlobal.GetInstance.EmpFantasia);
        DMOrcamento.frxPromissorias.variables['vImpDebito']:= QuotedStr(DMOrcamento.fdqryTB_ECFECF_IMPRIMIR_DEBITO.AsString);

        //Informo a impressoa que sera impresso
        if not(vImpressoraPadraoPromissoria = EmptyStr) then
          DMOrcamento.frxPromissorias.PrintOptions.Printer := vImpressoraPadraoPromissoria;

        // Mostrar opção para escolher a impressora
        if (vImpImpressora = 'N') then
          DMOrcamento.frxPromissorias.PrintOptions.ShowDialog := False
        else
          DMOrcamento.frxPromissorias.PrintOptions.ShowDialog := True;

        // Mostrar Preview
        if (vImpPreview = 'N') then
        begin
          DMOrcamento.frxPromissorias.PrepareReport();
          DMOrcamento.frxPromissorias.Print;
        end
        else
          DMOrcamento.frxPromissorias.ShowReport();
      end;
    end;
  finally
    UClassOrcamento.FecharQueryImpressao;
    UClassOrcamento.FecharQueryImpPromissoria();
  end;
end;

procedure GerarReimpressãoPromissoria(pOrcamento: Integer);
begin
  try
    UClassOrcamento.LeConfiguracaoOrcamento;

    UClassOrcamento.AbrirQueryImpressao(pOrcamento);
    UClassOrcamento.AbrirQueryImpressaoPromissoriasFast(0, DMOrcamento.fdqryIMP_PROMISSORIASREC_ID_ORIGEM.AsInteger);

    if vModImpressao = 'B' then
    begin
      if (vImpTipo = 'F') then
      begin
        if (DMOrcamento.fdqryTB_ECFECF_TIPO_PROMISSORIA.AsString <> 'S') then
        begin
          DMOrcamento.fdqryIMP_PROMISSORIAS.First;
          while not(DMOrcamento.fdqryIMP_PROMISSORIAS.Eof) do
          begin
            // Abrir Query de promissórias
            UClassOrcamento.AbrirQueryImpressaoPromissoriasFast(DMOrcamento.fdqryIMP_PROMISSORIASREC_ID.AsInteger, 0);
            // Abrir o arquivo para impressão
            DMOrcamento.frxPromissorias.Clear;
            DMOrcamento.frxPromissorias.LoadFromFile(vImpPromissoria);
            DMOrcamento.frxPromissorias.variables['vNomeEmpresa']:= QuotedStr(TGlobal.GetInstance.EmpFantasia);
            DMOrcamento.frxPromissorias.variables['vImpDebito']:= QuotedStr(DMOrcamento.fdqryTB_ECFECF_IMPRIMIR_DEBITO.AsString);

            // Mostrar opção para escolher a impressora
            if (vImpImpressora = 'N') then
              DMOrcamento.frxPromissorias.PrintOptions.ShowDialog := False
            else
              DMOrcamento.frxPromissorias.PrintOptions.ShowDialog := True;

            DMOrcamento.frxPromissorias.PrintOptions.PrintMode := pmDefault;

            // Mostrar Preview
            if (vImpPreview = 'N') then
            begin
              DMOrcamento.frxPromissorias.PrepareReport();
              DMOrcamento.frxPromissorias.Print;
            end
            else
              DMOrcamento.frxPromissorias.ShowReport();

            DMOrcamento.fdqryIMP_PROMISSORIAS_FAST.Close;
            DMOrcamento.fdqryIMP_PROMISSORIAS.Next;
          end;
        end
        else
        begin
          // Abrir o arquivo para impressão
          DMOrcamento.frxPromissorias.Clear;
          DMOrcamento.frxPromissorias.LoadFromFile(vImpPromissoria);
          DMOrcamento.frxPromissorias.variables['vNomeEmpresa']:= QuotedStr(TGlobal.GetInstance.EmpFantasia);
          DMOrcamento.frxPromissorias.variables['vImpDebito']:= QuotedStr(DMOrcamento.fdqryTB_ECFECF_IMPRIMIR_DEBITO.AsString);

          // Mostrar opção para escolher a impressora
          if (vImpImpressora = 'N') then
            DMOrcamento.frxPromissorias.PrintOptions.ShowDialog := False
          else
            DMOrcamento.frxPromissorias.PrintOptions.ShowDialog := True;

          // Mostrar Preview
          if (vImpPreview = 'N') then
          begin
            DMOrcamento.frxPromissorias.PrepareReport();
            DMOrcamento.frxPromissorias.Print;
          end
          else
            DMOrcamento.frxPromissorias.ShowReport();
        end;
      end
    end;

    UClassOrcamento.AbrirQueryImpPromissoria(pOrcamento);
    try
      if (DMOrcamento.fdqryIMP_PROMISSORIAS.RecordCount > 0) then
      begin
        if (DMOrcamento.fdqryTB_ECFECF_MODELO_IMPRESSAO.AsString = 'B') then
        begin
          if (vImpTipo = 'R') then
          begin
            if (UClassOrcamento.CarregarConfiguracaoPosPrinter(DMOrcamento.fdqryTB_ECFECF_ORCAMENTO_PORTA_REDE.AsString,
                                                               DMOrcamento.fdqryTB_ECFECF_ORCAMENTO_MODELO.AsString))
            then
              UClassOrcamento.ImprimirPromissoriasPosPrinter(pOrcamento)
            else
              MessageDlg('FALHA NA IMPRESSORA! VERIFIQUE!',  mtError, [mbOK], 0);
          end;
        end
      end;
    finally
      UClassOrcamento.FecharQueryImpPromissoria();
    end;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

//Touch
procedure AbrirQueryTouch(pAbertura: TParametro);
begin
  // AbrirQuery Itens
  UClassOrcamento.AbrirQueryListaItem(pAbertura);

  // Abrir query Parcelas
  UClassOrcamento.AbrirQueryListaParcelas(pAbertura.pInteger01);

  // AbrirQury complementos
  UClassOrcamento.AbrirQueryListaProdutoComplementoVendidoTouch(pAbertura.pInteger01,
                                                                pAbertura.pInteger04,
                                                                DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_SEQUENCIAL.AsInteger);

  // Abrir Query Modo de Preparo
  UClassOrcamento.AbrirQueryListaProdutoModoPreparo(pAbertura.pInteger04);

  // Abrir Query Plataforma
  UClassOrcamento.AbrirQueryListaPlataforma();

  // Abrir Query para manutenção de Cupom Fiscal
  DMOrcamento.fdqryTB_ORCAMENTO.Close;
  DMOrcamento.fdqryTB_ORCAMENTO.ParamByName('orc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrcamento.fdqryTB_ORCAMENTO.ParamByName('orc_id').AsInteger := pAbertura.pInteger01;
  DMOrcamento.fdqryTB_ORCAMENTO.Open;
end;

procedure AbrirQueryListaOrcamentoTouch;
begin
  DMOrcamento.fdqryLISTA_ORCAMENTO_TOUCH.Close;
  DMOrcamento.fdqryLISTA_ORCAMENTO_TOUCH.ParamByName('orc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrcamento.fdqryLISTA_ORCAMENTO_TOUCH.Open();
end;

procedure AbrirQueryListaTouch(pGrupo: string);
var
  SqlPadrao: string;
begin
  DMOrcamento.fdqryLISTA_GRUPO_TOUCH.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMOrcamento.fdqryLISTA_GRUPO_TOUCH);
  DMOrcamento.fdqryLISTA_GRUPO_TOUCH.SQL.Clear;
  DMOrcamento.fdqryLISTA_GRUPO_TOUCH.SQL.Add(SqlPadrao);
  DMOrcamento.fdqryLISTA_GRUPO_TOUCH.SQL.Add(' where                                                                              ');
  DMOrcamento.fdqryLISTA_GRUPO_TOUCH.SQL.Add('    (                                                                               ');
  DMOrcamento.fdqryLISTA_GRUPO_TOUCH.SQL.Add('       (tb_prod_grupo.pgru_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )  ');
  DMOrcamento.fdqryLISTA_GRUPO_TOUCH.SQL.Add('    and                                                                             ');
  DMOrcamento.fdqryLISTA_GRUPO_TOUCH.SQL.Add('       (tb_prod_grupo.pgru_mostrar = ''S'')                                         ');

  if (pGrupo <> EmptyStr) then
  begin
    DMOrcamento.fdqryLISTA_GRUPO_TOUCH.SQL.Add('    and                                                                             ');
    DMOrcamento.fdqryLISTA_GRUPO_TOUCH.SQL.Add('       (tb_prod_grupo.pgru_id = ' + pGrupo + ')                                     ');
  end;

  DMOrcamento.fdqryLISTA_GRUPO_TOUCH.SQL.Add('    )                                                                               ');
  DMOrcamento.fdqryLISTA_GRUPO_TOUCH.SQL.Add(' order by tb_prod_grupo.pgru_ordem                                                    ');
  DMOrcamento.fdqryLISTA_GRUPO_TOUCH.Open;
end;

procedure FecharQueryListaTouch;
begin
  DMOrcamento.fdqryLISTA_GRUPO_TOUCH.Close;
  DMOrcamento.fdqryLISTA_PRODUTO_TOUCH.Close;
  DMOrcamento.fdqryLISTA_PROD_COMPL_TOUCH_SEM.Close;
  DMOrcamento.fdqryLISTA_PROD_MODO_PREP_TOUCH.Close;
end;

procedure AbrirQueryListaProdutoTouch(pGrupo: Integer; pProduto: integer = 0);
var
  SqlPadrao: String;
begin
  DMOrcamento.fdqryLISTA_PRODUTO_TOUCH.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMOrcamento.fdqryLISTA_PRODUTO_TOUCH);
  DMOrcamento.fdqryLISTA_PRODUTO_TOUCH.SQL.Clear;
  DMOrcamento.fdqryLISTA_PRODUTO_TOUCH.SQL.Add(SqlPadrao);
  DMOrcamento.fdqryLISTA_PRODUTO_TOUCH.SQL.Add(' where                                                                           ');
  DMOrcamento.fdqryLISTA_PRODUTO_TOUCH.SQL.Add('   (                                                                             ');
  DMOrcamento.fdqryLISTA_PRODUTO_TOUCH.SQL.Add('      (tb_produto.prd_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )    ');
  DMOrcamento.fdqryLISTA_PRODUTO_TOUCH.SQL.Add('    and                                                                          ');
  DMOrcamento.fdqryLISTA_PRODUTO_TOUCH.SQL.Add('      (tb_produto.prd_status <> ''I'')                                           ');

  DMOrcamento.fdqryLISTA_PRODUTO_TOUCH.SQL.Add('    and                                                                          ');
  DMOrcamento.fdqryLISTA_PRODUTO_TOUCH.SQL.Add('      (tb_produto.prd_grupo = ' + IntToStr(pGrupo) + ' )                         ');

  if (pProduto > 0) then
  begin
    DMOrcamento.fdqryLISTA_PRODUTO_TOUCH.SQL.Add('    and                                                                        ');
    DMOrcamento.fdqryLISTA_PRODUTO_TOUCH.SQL.Add('      (tb_produto.prd_id = ' + IntToStr(pProduto) + ' )                        ');
  end;

  DMOrcamento.fdqryLISTA_PRODUTO_TOUCH.SQL.Add('   )                                                                             ');
  DMOrcamento.fdqryLISTA_PRODUTO_TOUCH.SQL.Add('order by tb_produto.prd_descricao                                                ');

  DMOrcamento.fdqryLISTA_PRODUTO_TOUCH.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqldelivery.txt');

  DMOrcamento.fdqryLISTA_PRODUTO_TOUCH.Open();
end;

procedure AbrirQueryListaProdutoComplementoTouch(pProduto: Integer);
begin
  //Retira complemento
  DMOrcamento.fdqryLISTA_PROD_COMPL_TOUCH_SEM.Close;
  DMOrcamento.fdqryLISTA_PROD_COMPL_TOUCH_SEM.ParamByName('pco_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrcamento.fdqryLISTA_PROD_COMPL_TOUCH_SEM.ParamByName('pco_produto').AsInteger := pProduto;
  DMOrcamento.fdqryLISTA_PROD_COMPL_TOUCH_SEM.Open();
  //Adiciona complemento
  DMOrcamento.fdqryLISTA_PROD_COMPL_TOUCH_COM.Close;
  DMOrcamento.fdqryLISTA_PROD_COMPL_TOUCH_COM.ParamByName('pco_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrcamento.fdqryLISTA_PROD_COMPL_TOUCH_COM.ParamByName('pco_produto').AsInteger := pProduto;
  DMOrcamento.fdqryLISTA_PROD_COMPL_TOUCH_COM.Open();
end;

procedure AbrirQueryListaProdutoComplementoVendidoTouch(pOrcamento, pProduto, pSequencial: Integer);
begin
  DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM_COMPL.Close;
  DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM_COMPL.ParamByName('ocom_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM_COMPL.ParamByName('ocom_orcamento').AsInteger := pOrcamento;
  DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM_COMPL.ParamByName('ocom_produto').AsInteger := pProduto;
  DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM_COMPL.ParamByName('ocom_sequencial').AsInteger := pSequencial;
  DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM_COMPL.Open();
end;

procedure AbrirQueryListaProdutoModoPreparo(pProduto: integer);
begin
  DMOrcamento.fdqryLISTA_PROD_MODO_PREP_TOUCH.Close;
  DMOrcamento.fdqryLISTA_PROD_MODO_PREP_TOUCH.ParamByName('prmp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrcamento.fdqryLISTA_PROD_MODO_PREP_TOUCH.ParamByName('prmp_produto').AsInteger := pProduto;
  DMOrcamento.fdqryLISTA_PROD_MODO_PREP_TOUCH.Open();
end;

procedure AlteraQtdeProdutoOrcamentoItemTouch(pOrcamento, pSequencial: Integer; pQtde, pTotal: Currency);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_ORCAMENTO_ITEM                            ');
    Query.SQL.Add('   set ORCI_QUANTIDADE      = :pValor,               ');
    Query.SQL.Add('       ORCI_SUB_TOTAL       = :pValorTotalItem,      ');
    Query.SQL.Add('       ORCI_VALOR_TOTAL     = :pValorTotalItem       ');
    Query.SQL.Add(' where                                               ');
    Query.SQL.Add('    (ORCI_EMPRESA    = :ORCI_EMPRESA)                ');
    Query.SQL.Add('  and                                                ');
    Query.SQL.Add('    (ORCI_ORCAMENTO  = :ORCI_ORCAMENTO)              ');
    Query.SQL.Add('  and                                                ');
    Query.SQL.Add('    (ORCI_SEQUENCIAL = :ORCI_SEQUENCIAL)             ');
    Query.ParamByName('orci_empresa').AsInteger     := TGlobal.GetInstance.EmpId;
    Query.ParamByName('orci_orcamento').AsInteger   := pOrcamento;
    Query.ParamByName('orci_sequencial').AsInteger  := pSequencial;
    Query.ParamByName('pValor').AsCurrency          := pQtde;
    Query.ParamByName('pValorTotalItem').AsCurrency := pTotal;
    Query.ExecSQL;
    // Atualizo o valor vendido
    UClassOrcamento.CalcularOrcamento;
    // Altero o estoque
    UClassOrcamento.MovimentarEstoqueItem('A',
                                        DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger,
                                        DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_SEQUENCIAL.AsInteger,
                                        DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_PRODUTO.AsInteger,
                                        0,
                                        pQtde);
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  if (DMOrcamento.fdtrnsOrcamento.Active) then
    DMOrcamento.fdtrnsOrcamento.CommitRetaining;
end;

procedure AlterarObservacaoItem(pOrcamento, pProduto: Integer; pObservacao: string);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;
    // Altera Local do pedido
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_ORCAMENTO_ITEM set                    ');
    Query.SQL.Add('   ORCI_OBS_ITEM = :pObs                         ');
    Query.SQL.Add(' where (ORCI_EMPRESA = :ORCI_EMPRESA) and        ');
    Query.SQL.Add('       (ORCI_ORCAMENTO = :ORCI_ORCAMENTO) and    ');
    Query.SQL.Add('       (ORCI_SEQUENCIAL = :ORCI_PRODUTO)         ');
    Query.ParamByName('orci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('orci_orcamento').AsInteger := pOrcamento;
    Query.ParamByName('orci_produto').AsInteger := pProduto;
    Query.ParamByName('pObs').AsString := pObservacao;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  if (DMOrcamento.fdtrnsOrcamento.Active) then
    DMOrcamento.fdtrnsOrcamento.CommitRetaining;
end;

procedure AlterarLocalPedidoProduto(pOrcamento, pProduto: Integer; pLocal: string);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;
    // Altera Local do pedido
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_ORCAMENTO_ITEM set                    ');
    Query.SQL.Add('   ORCI_LOCAL_VENDA = :Local                     ');
    Query.SQL.Add(' where (ORCI_EMPRESA = :ORCI_EMPRESA) and        ');
    Query.SQL.Add('       (ORCI_ORCAMENTO = :ORCI_ORCAMENTO) and    ');
    Query.SQL.Add('       (ORCI_SEQUENCIAL = :ORCI_PRODUTO)         ');
    Query.ParamByName('orci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('orci_orcamento').AsInteger := pOrcamento;
    Query.ParamByName('orci_produto').AsInteger := pProduto;
    Query.ParamByName('Local').AsString := pLocal;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  if (DMOrcamento.fdtrnsOrcamento.Active) then
    DMOrcamento.fdtrnsOrcamento.CommitRetaining;
end;

procedure AlteraValorTotalProdutoOrcamentoItemTouch(pOrcamento, pProduto: Integer; pValor: Currency);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;
    // Exclui todos os itens
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_ORCAMENTO_ITEM set                                                        ');
    Query.SQL.Add('   ORCI_INDICADOR_ACRESCIMO = :indicador,                                            ');
    Query.SQL.Add('   ORCI_STATUS = ''A'',                                                              ');
    Query.SQL.Add('   ORCI_VALOR_ACRESCIMO = coalesce(cast(:Valor as numeric(15,2)), 0),                ');
    Query.SQL.Add('   ORCI_INDICADOR_DESCONTO = null,                                                   ');
    Query.SQL.Add('   ORCI_VALOR_DESCONTO = 0,                                                          ');
    Query.SQL.Add('   ORCI_VALOR_TOTAL = (ORCI_SUB_TOTAL + coalesce(cast(:Valor as numeric(15,2)), 0))  ');
    Query.SQL.Add(' where (ORCI_EMPRESA = :ORCI_EMPRESA) and                                            ');
    Query.SQL.Add('       (ORCI_ORCAMENTO = :ORCI_ORCAMENTO) and                                        ');
    Query.SQL.Add('       (ORCI_SEQUENCIAL = :ORCI_PRODUTO)                                             ');
    Query.ParamByName('orci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('orci_orcamento').AsInteger := pOrcamento;
    Query.ParamByName('orci_produto').AsInteger := pProduto;
    Query.ParamByName('indicador').AsString := 'A';
    Query.ParamByName('valor').AsCurrency := pValor;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  if (DMOrcamento.fdtrnsOrcamento.Active) then
    DMOrcamento.fdtrnsOrcamento.CommitRetaining;
end;

procedure IncluirComplementoProdutoOrcamentoItemTouch(ParametroTouch: TParametro);
var
  Query: TFDQuery;
  vComplemento: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    vComplemento := TGlobal.GetInstance.proximoID('TB_ORCAMENTO_COMPLEMENTO');
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update or insert into TB_ORCAMENTO_COMPLEMENTO (OCOM_EMPRESA,           ');
    Query.SQL.Add('                                                 OCOM_ORCAMENTO,         ');
    Query.SQL.Add('                                                 OCOM_SEQUENCIAL,        ');
    Query.SQL.Add('                                                 OCOM_PRODUTO,           ');
    Query.SQL.Add('                                                 OCOM_COMPLEMENTO,       ');
    Query.SQL.Add('                                                 OCOM_ID,                ');
    Query.SQL.Add('                                                 OCOM_STATUS,            ');
    Query.SQL.Add('                                                 OCOM_VALOR)             ');
    Query.SQL.Add('                                         values (:OCOM_EMPRESA,          ');
    Query.SQL.Add('                                                 :OCOM_ORCAMENTO,        ');
    Query.SQL.Add('                                                 :OCOM_SEQUENCIAL,       ');
    Query.SQL.Add('                                                 :OCOM_PRODUTO,          ');
    Query.SQL.Add('                                                 :OCOM_COMPLEMENTO,      ');
    Query.SQL.Add('                                                 :OCOM_ID,               ');
    Query.SQL.Add('                                                 :OCOM_STATUS,           ');
    Query.SQL.Add('                                                 :OCOM_VALOR)            ');
    Query.SQL.Add(' matching (OCOM_EMPRESA,                                                 ');
    Query.SQL.Add('           OCOM_ORCAMENTO,                                               ');
    Query.SQL.Add('           OCOM_PRODUTO,                                                 ');
    Query.SQL.Add('           OCOM_COMPLEMENTO,                                             ');
    Query.SQL.Add('           OCOM_SEQUENCIAL)                                              ');
    Query.ParamByName('ocom_empresa').AsInteger     := TGlobal.GetInstance.EmpId;
    Query.ParamByName('ocom_orcamento').AsInteger   := ParametroTouch.pInteger01;
    Query.ParamByName('ocom_sequencial').AsInteger  := ParametroTouch.pInteger02;
    Query.ParamByName('ocom_complemento').AsInteger := ParametroTouch.pInteger03;
    Query.ParamByName('ocom_produto').AsInteger     := ParametroTouch.pInteger04;
    Query.ParamByName('ocom_status').AsString       := ParametroTouch.pString01;
    Query.ParamByName('ocom_valor').AsCurrency      := ParametroTouch.pCurrency01;
    Query.ParamByName('ocom_id').AsInteger          := vComplemento;
    Query.ExecSQL;
    Query.Close;

    if (DMOrcamento.fdtrnsOrcamento.Active) then
      DMOrcamento.fdtrnsOrcamento.CommitRetaining;

    // Calcular complemento
    UClassOrcamento.AlteraValorTotalProdutoOrcamentoItemTouch(ParametroTouch.pInteger01,
                                                              ParametroTouch.pInteger02,
                                                              CalcularOrcamentoItemComplemento(ParametroTouch.pInteger01,
                                                                                               ParametroTouch.pInteger04,
                                                                                               ParametroTouch.pInteger02));
    // Atualizo complementos comprados
    UClassOrcamento.AbrirQueryListaProdutoComplementoVendidoTouch(ParametroTouch.pInteger01,
                                                                  ParametroTouch.pInteger04,
                                                                  ParametroTouch.pInteger02);
  finally
    FreeAndNil(Query);
  end;
  if (DMOrcamento.fdtrnsOrcamento.Active) then
    DMOrcamento.fdtrnsOrcamento.CommitRetaining;
end;

procedure DeleteComplementoProdutoOrcamentoItemTouch();
var
  Query: TFDQuery;
  vComplemento, vComSeq: Integer;
begin
  vComplemento := DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM_COMPLOCOM_ID.AsInteger;
  vComSeq := DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM_COMPLOCOM_SEQUENCIAL.AsInteger;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('delete from TB_ORCAMENTO_COMPLEMENTO     ');
    Query.SQL.Add(' where                                                                ');
    Query.SQL.Add('     (tb_orcamento_complemento.ocom_empresa = :ocom_empresa)          ');
    Query.SQL.Add('   and                                                                ');
    Query.SQL.Add('     (tb_orcamento_complemento.ocom_id = :ocom_id)                    ');
    Query.SQL.Add('   and                                                                ');
    Query.SQL.Add('     (tb_orcamento_complemento.ocom_sequencial = :ocom_sequencial)    ');

    Query.ParamByName('ocom_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('ocom_id').AsInteger := vComplemento;
    Query.ParamByName('ocom_sequencial').AsInteger := vComSeq;
    Query.ExecSQL;
    Query.Close;

    if (DMOrcamento.fdtrnsOrcamento.Active) then
      DMOrcamento.fdtrnsOrcamento.CommitRetaining;

    // Calcular complemento
    UClassOrcamento.AlteraValorTotalProdutoOrcamentoItemTouch(DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM_COMPLOCOM_ORCAMENTO.AsInteger,
                                                              DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_SEQUENCIAL.AsInteger,
                                                              CalcularOrcamentoItemComplemento(DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM_COMPLOCOM_ORCAMENTO.AsInteger,
                                                                                               DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM_COMPLOCOM_PRODUTO.AsInteger,
                                                                                               vComSeq));
    // Atualizo complementos comprados
    UClassOrcamento.AbrirQueryListaProdutoComplementoVendidoTouch(DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM_COMPLOCOM_ORCAMENTO.AsInteger,
                                                                  DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM_COMPLOCOM_PRODUTO.AsInteger,
                                                                  DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_SEQUENCIAL.AsInteger);

  finally
    FreeAndNil(Query);
  end;
  if (DMOrcamento.fdtrnsOrcamento.Active) then
    DMOrcamento.fdtrnsOrcamento.CommitRetaining;
end;

procedure DeletarItemMesaTransferido(pOrcamento, pSequencial: Integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('delete from TB_ORCAMENTO_ITEM                                         ');
    Query.SQL.Add(' where                                                                ');
    Query.SQL.Add('     (tb_orcamento_item.orci_empresa = :orci_empresa)                 ');
    Query.SQL.Add('   and                                                                ');
    Query.SQL.Add('     (tb_orcamento_item.orci_orcamento = :orci_id)                    ');
    Query.SQL.Add('   and                                                                ');
    Query.SQL.Add('     (tb_orcamento_item.orci_sequencial = :orci_seq)                  ');

    Query.ParamByName('orci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('orci_id').AsInteger := pOrcamento;
    Query.ParamByName('orci_seq').AsInteger := pSequencial;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  if (DMOrcamento.fdtrnsOrcamento.Active) then
    DMOrcamento.fdtrnsOrcamento.Commit;
end;

function VerificaSeExisteComanda(pComanda: Integer; pTipo: string = 'C'): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select first 1                                 ');
    Query.SQL.Add('     tb_orcamento.orc_id                        ');
    Query.SQL.Add(' from tb_orcamento                              ');
    Query.SQL.Add(' where                                          ');
    Query.SQL.Add('     (tb_orcamento.orc_empresa = :orc_empresa)  ');

    if (pTipo = 'C') then
    begin
      Query.SQL.Add('   and                                          ');
      Query.SQL.Add('     (tb_orcamento.orc_comanda = :orc_comanda)  ');
    end
    else
    begin
      Query.SQL.Add('   and                                          ');
      Query.SQL.Add('     (tb_orcamento.orc_mesa = :orc_comanda)  ');
    end;

    Query.SQL.Add('   and                                          ');
    Query.SQL.Add('     (tb_orcamento.orc_status <> ''C'')         ');

    if (FrmLoadingNFe = nil) then
    begin
      Query.SQL.Add('   and                                          ');
      Query.SQL.Add('     ((tb_orcamento.orc_status = ''D'')         ');
      Query.SQL.Add('   or                                           ');
      Query.SQL.Add('     (tb_orcamento.orc_status = ''S''))         ');
    end;

    Query.SQL.Add(' order by tb_orcamento.orc_id desc  ');

    Query.ParamByName('orc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('orc_comanda').AsInteger := pComanda;
    Query.Open;
    if (Query.RecordCount > 0) then
      Result := Query.FieldByName('orc_id').AsInteger
    else
      Result := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

function ProdutoJaFoiVendido(pOrcamento, pProduto: Integer): Boolean;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                  ');
    Query.SQL.Add('     tb_orcamento_item.orci_orcamento                    ');
    Query.SQL.Add(' from tb_orcamento_item                                  ');
    Query.SQL.Add(' where                                                   ');
    Query.SQL.Add('     (tb_orcamento_item.orci_empresa = :orci_empresa)    ');
    Query.SQL.Add('   and                                                   ');
    Query.SQL.Add('     (tb_orcamento_item.orci_orcamento = :orci_comanda)  ');
    Query.SQL.Add('   and                                                   ');
    Query.SQL.Add('     (tb_orcamento_item.orci_produto = :orci_produto)    ');
    Query.ParamByName('orci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('orci_comanda').AsInteger := pOrcamento;
    Query.ParamByName('orci_produto').AsInteger := pProduto;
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

function ComplementoJaFoiVendido(pOrcamento, pProduto, pComplemento: Integer): Boolean;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                               ');
    Query.SQL.Add('     tb_orcamento_complemento.ocom_id                                 ');
    Query.SQL.Add(' from tb_orcamento_complemento                                        ');
    Query.SQL.Add(' where                                                                ');
    Query.SQL.Add('     (tb_orcamento_complemento.ocom_empresa = :ocom_empresa)          ');
    Query.SQL.Add('   and                                                                ');
    Query.SQL.Add('     (tb_orcamento_complemento.ocom_orcamento = :ocom_comanda)        ');
    Query.SQL.Add('   and                                                                ');
    Query.SQL.Add('     (tb_orcamento_complemento.ocom_produto = :ocom_produto)          ');
    Query.SQL.Add('   and                                                                ');
    Query.SQL.Add('     (tb_orcamento_complemento.ocom_complemento = :ocom_complemento)  ');
    Query.ParamByName('ocom_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('ocom_comanda').AsInteger := pOrcamento;
    Query.ParamByName('ocom_produto').AsInteger := pProduto;
    Query.ParamByName('ocom_complemento').AsInteger := pComplemento;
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

function CalcularOrcamentoItemComplemento(pOrcamento, pProduto, pSeqComplemento: Integer): Currency;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                                                                           ');
    Query.SQL.Add('     sum(tb_orcamento_complemento.ocom_valor) as ocom_valor                                                       ');
    Query.SQL.Add(' from tb_orcamento_complemento                                                                                    ');
    Query.SQL.Add('   left outer join tb_complemento on (tb_orcamento_complemento.ocom_empresa = tb_complemento.com_empresa) and     ');
    Query.SQL.Add('                                 (tb_orcamento_complemento.ocom_complemento = tb_complemento.com_id)              ');
    Query.SQL.Add(' where                                                                                                            ');
    Query.SQL.Add('     (tb_orcamento_complemento.ocom_empresa = :ocom_empresa)                                                      ');
    Query.SQL.Add('   and                                                                                                            ');
    Query.SQL.Add('     (tb_orcamento_complemento.ocom_orcamento = :ocom_orcamento)                                                  ');
    Query.SQL.Add('   and                                                                                                            ');
    Query.SQL.Add('     (tb_orcamento_complemento.ocom_produto = :ocom_produto)                                                      ');
    Query.SQL.Add('   and                                                                                                            ');
    Query.SQL.Add('     (tb_orcamento_complemento.ocom_sequencial = :ocom_sequencial)                                                                ');
    Query.ParamByName('ocom_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('ocom_orcamento').AsInteger := pOrcamento;
    Query.ParamByName('ocom_produto').AsInteger := pProduto;
    Query.ParamByName('ocom_sequencial').AsInteger := pSeqComplemento;
    Query.Open;
    if (Query.RecordCount > 0) then
      Result := Query.FieldByName('ocom_valor').AsCurrency
    else
      Result := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

//Impressao Touch
procedure AbrirQueryLocalPreparoTouch(pOrcamento: integer);
begin
  DMOrcamento.fdqryLOCAL_PREPARO.Close;
  DMOrcamento.fdqryLOCAL_PREPARO.ParamByName('orci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrcamento.fdqryLOCAL_PREPARO.ParamByName('orci_id').AsInteger := pOrcamento;
  DMOrcamento.fdqryLOCAL_PREPARO.Open;
end;

procedure AbrirQueryImpressaoTouch(pOrcamento, pLocal: Integer);
begin
  DMOrcamento.fdqryIMP_ORC_TOUCH.Close;
  DMOrcamento.fdqryIMP_ORC_TOUCH.ParamByName('orci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrcamento.fdqryIMP_ORC_TOUCH.ParamByName('orci_id').AsInteger := pOrcamento;
  DMOrcamento.fdqryIMP_ORC_TOUCH.ParamByName('orci_local').AsInteger := pLocal;
  DMOrcamento.fdqryIMP_ORC_TOUCH.Open;
end;

procedure AbrirQueryImpressaoComplementoTouch(pOrcamento, pProduto: Integer);
begin
  DMOrcamento.fdqryIMP_COMPL_TOUCH.Close;
  DMOrcamento.fdqryIMP_COMPL_TOUCH.ParamByName('ocom_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrcamento.fdqryIMP_COMPL_TOUCH.ParamByName('ocom_orcamento').AsInteger := pOrcamento;
  DMOrcamento.fdqryIMP_COMPL_TOUCH.ParamByName('ocom_produto').AsInteger := pProduto;
  DMOrcamento.fdqryIMP_COMPL_TOUCH.Open;
end;

procedure ImprimirLocalPreparo(pOrcamento: integer);
begin
  //Abrir query local preparo
  UClassOrcamento.AbrirQueryLocalPreparoTouch(pOrcamento);
  //Percorrer os locais de preparo
  if (DMOrcamento.fdqryLOCAL_PREPARO.RecordCount > 0) then
  begin
    while not(DMOrcamento.fdqryLOCAL_PREPARO.Eof) do
    begin
      if not(vImpTipo = 'F') then
      begin
        //Se der tudo certo imprime
        if (UClassOrcamento.CarregarConfiguracaoPosPrinter(DMOrcamento.fdqryLOCAL_PREPAROLOC_IMPRESSORA.AsString,
                                                           DMOrcamento.fdqryLOCAL_PREPAROLOC_MODELO.AsString))

        then
        begin
          if (DMOrcamento.fdqryLOCAL_PREPAROLOC_MODELO.AsString <> 'ppEscBematech') then
          begin
            if (DMOrcamento.fdqryLOCAL_PREPAROLOC_MOSTRAR_IMPRESSORA.AsString = 'S') then
            begin
              if (DMBase.dlgPntEscolher.Execute) then
                Sleep(1);
            end;
          end;
        end;
      end;

      UClassOrcamento.ImprimirOrcamentoTouch(pOrcamento, DMOrcamento.fdqryLOCAL_PREPAROLOC_ID.AsInteger);

      DMOrcamento.fdqryLOCAL_PREPARO.Next;
    end;
  end;

end;

procedure ImprimirOrcamentoTouch(pOrcamento, pLocal: integer);
var
  vPedTotal: Currency;
  ArqINI, vImpressoraPadrao, vImpressoraPadraoCozinha, vImpressoraPadraoPainelSenha: string;
  ArquivoINI : TIniFile;
  i, vCopias: Integer;
begin
  try
    vPedTotal := 0;
    //Abrir Query orcamento touch
    UClassOrcamento.AbrirQueryImpressaoTouch(pOrcamento, pLocal);

    if (DMOrcamento.fdqryTB_ECFECF_DELIVERY.AsString = 'S') then
      ArqINI := ExtractFilePath(Application.ExeName) + 'ECF\' + TGlobal.GetInstance.EmpCnpj + '\ConfiguraDEL.Ini'
    else
      ArqINI := ExtractFilePath(Application.ExeName) + 'ECF\' + TGlobal.GetInstance.EmpCnpj + '\ConfiguraORC.Ini';

    ArquivoINI := TIniFile.Create(ArqINI);
    try
      vImpressoraPadrao := ArquivoINI.ReadString('ECF', 'Impressora Padrão', vImpressoraPadrao);

      vImpressoraPadraoCozinha := ArquivoINI.ReadString('ECF', 'Impressora Padrão Cozinha', vImpressoraPadraoCozinha);
      vImpressoraPadraoPainelSenha := ArquivoINI.ReadString('ECF', 'Impressora Painel Senha', vImpressoraPadraoPainelSenha);

      if (vImpressoraPadraoCozinha = EmptyStr) then
        vImpressoraPadraoCozinha := vImpressoraPadrao;

      if (vImpressoraPadraoPainelSenha = EmptyStr) then
        vImpressoraPadraoPainelSenha := vImpressoraPadrao;

    finally
      ArquivoINI.Free;
    end;

    //Imprime as promissorias
    if (DMOrcamento.fdqryIMP_ORC_TOUCH.RecordCount > 0) then
    begin
      if vModImpressao = 'B' then
      begin
        if (vImpTipo = 'F') then
        begin
          with DMOrcamento do
          begin
            fdmCozinhaCapa.Close;
            fdmCozinhaCapa.Open;
            fdmCozinhaCapa.EmptyDataSet;

            fdmCozinhaItens.Close;
            fdmCozinhaItens.Open;
            fdmCozinhaItens.EmptyDataSet;

            fdmCozinhaComplemento.Close;
            fdmCozinhaComplemento.Open;
            fdmCozinhaComplemento.EmptyDataSet;

            fdmCozinhaCapa.Insert;
            //ALIMENTO OS DADOS DA CAPA
            if (fdqryTB_ECFECF_CONTROLA_MESA.AsString = 'S') then
              fdqryCozinhaCapaCOZ_MESA.AsInteger := fdqryIMP_ORC_TOUCHORC_MESA.AsInteger;

            fdqryCozinhaCapaCOZ_SETOR.AsString := DMOrcamento.fdqryLOCAL_PREPAROLOC_DESCRICAO.AsString;
            fdqryCozinhaCapaCOZ_COMANDA.AsInteger := fdqryIMP_ORC_TOUCHORC_COMANDA.AsInteger;
            fdqryCozinhaCapaCOZ_PEDIDO.AsInteger :=  fdqryIMP_ORC_TOUCHORC_PEDIDO_DIA.AsInteger;
            fdqryCozinhaCapaCOZ_VENDEDOR.AsInteger := fdqryIMP_ORC_TOUCHORC_VENDEDOR.AsInteger;
            fdqryCozinhaCapaCOZ_NOME_VENDEDOR.AsString := fdqryIMP_ORC_TOUCHVDR_FANTASIA_APELIDO.AsString;
            fdqryCozinhaCapaCOZ_DATA.AsDateTime := fdqryIMP_ORC_TOUCHORC_DT_LANCAMENTO.AsDateTime;

            //ALIMENTO OS DADOS DOS ITENS
            while not(fdqryIMP_ORC_TOUCH.Eof) do
            begin
              fdmCozinhaItens.Insert;
                fdqryCozinhaItensCOZ_ITEM_SEQ.AsInteger := fdqryIMP_ORC_TOUCHORCI_SEQUENCIAL.AsInteger;
                fdqryCozinhaItensCOZ_ITEM_DESC.AsString := fdqryIMP_ORC_TOUCHPRD_DESCRICAO.AsString;
                fdqryCozinhaItensCOZ_ITEM_QTD.AsCurrency := fdqryIMP_ORC_TOUCHORCI_QUANTIDADE.AsCurrency;

                if (fdqryTB_ECFECF_IMPRIMIR_COZINHA_VALORES.AsString = 'S') then
                begin
                  fdqryCozinhaItensCOZ_ITEM_UNIT.AsCurrency := fdqryIMP_ORC_TOUCHORCI_VALOR_UNITARIO.AsCurrency;
                  fdqryCozinhaItensCOZ_ITEM_TOTAL.AsCurrency := fdqryIMP_ORC_TOUCHORCI_VALOR_TOTAL.AsCurrency
                end
                else
                begin
                  fdqryCozinhaItensCOZ_ITEM_UNIT.AsCurrency := 0;
                  fdqryCozinhaItensCOZ_ITEM_TOTAL.AsCurrency := 0;
                end;

                UClassOrcamento.AbrirQueryImpressaoComplementoTouch(pOrcamento, fdqryIMP_ORC_TOUCHORCI_SEQUENCIAL.AsInteger);

                if (fdqryIMP_COMPL_TOUCH.RecordCount > 0) then
                begin
                  while not(fdqryIMP_COMPL_TOUCH.Eof) do
                  begin
                    fdmCozinhaComplemento.Insert;
                      fdqryCozinhaComplementoCOZ_COMP_SEQ.AsInteger := fdqryIMP_ORC_TOUCHORCI_SEQUENCIAL.AsInteger;
                      fdqryCozinhaComplementoCOZ_COMP_DESC.AsString := fdqryIMP_COMPL_TOUCHOCOM_DESCRICAO.AsString;
                      fdqryIMP_COMPL_TOUCH.Next;
                    fdmCozinhaComplemento.Post;
                  end;
                end
                else
                begin
                  fdmCozinhaComplemento.Insert;
                    fdqryCozinhaComplementoCOZ_COMP_SEQ.AsInteger := fdqryIMP_ORC_TOUCHORCI_SEQUENCIAL.AsInteger;
                  fdmCozinhaComplemento.Post;
                end;

                fdqryCozinhaItensCOZ_ITEM_OBS.AsString := fdqryIMP_ORC_TOUCHORCI_OBS_ITEM.AsString;

                //Atualizo Status da impressão do item
                UClassOrcamento.AlterarStatusLocalPreparo('S',
                                                          pOrcamento,
                                                          fdqryIMP_ORC_TOUCHORCI_SEQUENCIAL.AsInteger);

                vPedTotal := vPedTotal + fdqryIMP_ORC_TOUCHORCI_VALOR_TOTAL.AsCurrency;

                fdqryIMP_ORC_TOUCH.Next;

              fdmCozinhaItens.Post;
            end;

            if (fdqryTB_ECFECF_IMPRIMIR_COZINHA_VALORES.AsString = 'S') then
              fdqryCozinhaCapaCOZ_TOTAL.AsCurrency := vPedTotal;

            fdmCozinhaCapa.Post;
            fdmCozinhaCapa.Refresh;
            fdmCozinhaItens.Refresh;
            fdmCozinhaComplemento.Refresh;

            if FileExists(fdqryTB_ECFECF_ARQUIVO_PAINEL_SENHA.AsString) then
            begin
              with frxTicketCozinha do
              begin
                // Abro o arquivo para impressão
                Clear;
                LoadFromFile(fdqryTB_ECFECF_ARQUIVO_PAINEL_SENHA.AsString);
                PrintOptions.PrintMode := pmDefault;

                if (DMOrcamento.fdqryTB_ECFECF_IMPRIMIR_PRINT_MODE.AsString = '1') then
                  PrintOptions.PrintMode := pmSplit
                else
                if (DMOrcamento.fdqryTB_ECFECF_IMPRIMIR_PRINT_MODE.AsString = '2') then
                  PrintOptions.PrintMode := pmJoin
                else
                if (DMOrcamento.fdqryTB_ECFECF_IMPRIMIR_PRINT_MODE.AsString = '3') then
                  PrintOptions.PrintMode := pmScale;

                //Informo a impressoa que sera impresso
                if not(vImpressoraPadraoPainelSenha = EmptyStr) then
                  PrintOptions.Printer := vImpressoraPadraoPainelSenha;

                 // Mostrar opção para escolher a impressora
                 if (vImpImpressora = 'N') then
                   PrintOptions.ShowDialog := False
                 else
                   PrintOptions.ShowDialog := True;

                 // Mostrar Preview
                 if (vImpPreview = 'N') then
                 begin
                   PrepareReport();
                   Print;
                 end
                 else
                   ShowReport();
              end;
            end;

            if FileExists(fdqryTB_ECFECF_ARQUIVO_IMPRESSAO_COZINHA.AsString) then
            begin
              with frxTicketCozinha do
              begin
                // Abro o arquivo para impressão
                Clear;
                LoadFromFile(fdqryTB_ECFECF_ARQUIVO_IMPRESSAO_COZINHA.AsString);
                PrintOptions.PrintMode := pmDefault;

                if (DMOrcamento.fdqryTB_ECFECF_IMPRIMIR_PRINT_MODE.AsString = '1') then
                  PrintOptions.PrintMode := pmSplit
                else
                if (DMOrcamento.fdqryTB_ECFECF_IMPRIMIR_PRINT_MODE.AsString = '2') then
                  PrintOptions.PrintMode := pmJoin
                else
                if (DMOrcamento.fdqryTB_ECFECF_IMPRIMIR_PRINT_MODE.AsString = '3') then
                  PrintOptions.PrintMode := pmScale;

                //Informo a impressoa que sera impresso
                if not(vImpressoraPadraoCozinha = EmptyStr) then
                  PrintOptions.Printer := vImpressoraPadraoCozinha;

                 // Mostrar opção para escolher a impressora
                 if (vImpImpressora = 'N') then
                   PrintOptions.ShowDialog := False
                 else
                   PrintOptions.ShowDialog := True;

                 // Mostrar Preview
                 if (vImpPreview = 'N') then
                 begin
                   PrepareReport();
                   Print;
                 end
                 else
                   ShowReport();
              end;
            end;
          end;
        end;
      end
      else
      begin
        //Preparo o relatório
        vImpRel := TStringList.Create;
        vImpRel.Add('</zera>');
        vImpRel.Add('<e>' + Copy('SETOR: ' + DMOrcamento.fdqryLOCAL_PREPAROLOC_DESCRICAO.AsString, 1, 28) + '</e>');

        with DMOrcamento do
        begin
          with ACBrPrinter do
          begin
            fdqryIMP_ORC_TOUCH.First;

            vImpRel.Add('------------------------------------------------');

            if (fdqryTB_ECFECF_CONTROLA_MESA.AsString = 'S') then
            begin
              vImpRel.Add('<e>' + Copy('MESA: ' + FormatFloat('000', fdqryIMP_ORC_TOUCHORC_MESA.AsInteger), 1, 28) + '</e>');
              vImpRel.Add('COMANDA: ' + FormatFloat('000', fdqryIMP_ORC_TOUCHORC_COMANDA.AsInteger) + '      ' +
                          'PEDIDO: '+ FormatFloat('0000', fdqryIMP_ORC_TOUCHORC_PEDIDO_DIA.AsInteger) + '      ' +
                          'HR: ' + FormatDateTime('HH:MM', getNow));
            end
            else
            begin
              vImpRel.Add('COMANDA: ' + FormatFloat('000', fdqryIMP_ORC_TOUCHORC_COMANDA.AsInteger) + '  ' +
                          '<e>' + 'PED.: '+ FormatFloat('0000', fdqryIMP_ORC_TOUCHORC_PEDIDO_DIA.AsInteger) + '</e>' + '  ' +
                          'HR: ' + FormatDateTime('HH:MM', getNow));
            end;

            vImpRel.Add('VENDEDOR: ' + FormatFloat('000', fdqryIMP_ORC_TOUCHORC_VENDEDOR.AsInteger) + ' - ' +
                                       fdqryIMP_ORC_TOUCHVDR_FANTASIA_APELIDO.AsString + ' - ' +

                        'DATA: ' + FormatDateTime('dd/MM/yyyy', fdqryIMP_ORC_TOUCHORC_DT_EMISSAO.AsDateTime));


            while not(fdqryIMP_ORC_TOUCH.Eof) do
            begin
              if (fdqryIMP_ORC_TOUCH.Bof = True) then
              begin
                if (fdqryIMP_ORC_TOUCHPRD_TIPO_PRODUTO.AsString = 'B') then
                begin
                  vImpRel.Add('------------------------------------------------');
                  vImpRel.Add('DESCRICAO PRODUTO   UNITARIO      PESO     TOTAL');
                  vImpRel.Add('------------------------------------------------');
                end
                else
                if (fdqryTB_ECFECF_IMPRIMIR_COZINHA_VALORES.AsString = 'S') then
                begin
                  vImpRel.Add('------------------------------------------------');
                  vImpRel.Add('DESCRICAO PRODUTO   UNITARIO      QTDE     TOTAL');
                  vImpRel.Add('------------------------------------------------');
                end
                else
                begin
                  vImpRel.Add('------------------------------------------------');
                  vImpRel.Add('QTDE   DESCRICAO DO PRODUTO                     ');
                  vImpRel.Add('------------------------------------------------');
                end;
              end;

              if ((fdqryIMP_ORC_TOUCHPRD_TIPO_PRODUTO.AsString = 'B') or
                 (fdqryTB_ECFECF_IMPRIMIR_COZINHA_VALORES.AsString = 'S'))
              then
              begin
  //              vImpRel.Add(TGlobal.GetInstance.PreencherEspacoDireita(Copy(fdqryIMP_ORC_TOUCHPRD_DESCRICAO.AsString, 1, 41), ' ', 41) + sLineBreak + '  ' +
                vImpRel.Add(TGlobal.GetInstance.PreencherEspacoDireita(Copy(fdqryIMP_ORC_TOUCHPRD_DESCRICAO.AsString, 1, 41), ' ', 41) + sLineBreak +
                            TGlobal.GetInstance.PreencherEspacoEsquerda(FormatFloat('#,##0.00', fdqryIMP_ORC_TOUCHORCI_VALOR_UNITARIO.AsCurrency), ' ', 8) + '  ' +
                            TGlobal.GetInstance.PreencherEspacoEsquerda(FormatFloat('#,##0.000', fdqryIMP_ORC_TOUCHORCI_QUANTIDADE.AsCurrency), ' ', 8) + '  ' +
                            TGlobal.GetInstance.PreencherEspacoEsquerda(FormatFloat('#,##0.00', fdqryIMP_ORC_TOUCHORCI_VALOR_TOTAL.AsCurrency), ' ', 8));
              end
              else
              if not(fdqryIMP_ORC_TOUCHPRD_UTILIZAR_GRADE.AsString = 'S') then
              begin
                vImpRel.Add(TGlobal.GetInstance.PreencherEspacoEsquerda(FormatFloat('###0', fdqryIMP_ORC_TOUCHORCI_QUANTIDADE.AsInteger), ' ', 4) +
                            '   ' +
                            Copy(fdqryIMP_ORC_TOUCHPRD_DESCRICAO.AsString, 1, 41));

                if (Trim(fdqryIMP_ORC_TOUCHMDP_DESCRICAO.AsString) <> EmptyStr) then
                  vImpRel.Add('       ** ' + fdqryIMP_ORC_TOUCHMDP_DESCRICAO.AsString);
              end
              else
              begin
                vImpRel.Add(TGlobal.GetInstance.PreencherEspacoEsquerda(FormatFloat('###0.00', fdqryIMP_ORC_TOUCHORCI_QUANTIDADE.AsCurrency), ' ', 4) +
                            '   ' +
                            Copy(fdqryIMP_ORC_TOUCHPRD_DESCRICAO.AsString, 1, 41) +
                            sLineBreak +
                            '       ** ' + fdqryIMP_ORC_TOUCHGRA_DESCRICAO.AsString +
                            sLineBreak +
                            '       ** ' + fdqryIMP_ORC_TOUCHPRDGI_DESCRICAO.AsString);

                if (Trim(fdqryIMP_ORC_TOUCHMDP_DESCRICAO.AsString) <> EmptyStr) then
                  vImpRel.Add('       ** ' + fdqryIMP_ORC_TOUCHMDP_DESCRICAO.AsString);
              end;

              UClassOrcamento.AbrirQueryImpressaoComplementoTouch(pOrcamento, fdqryIMP_ORC_TOUCHORCI_SEQUENCIAL.AsInteger);

              if (fdqryIMP_COMPL_TOUCH.RecordCount > 0) then
              begin
                while not(fdqryIMP_COMPL_TOUCH.Eof) do
                begin
                  vImpRel.Add('       ' + Trim(fdqryIMP_COMPL_TOUCHOCOM_DESCRICAO.AsString));
                  fdqryIMP_COMPL_TOUCH.Next;
                end;
                if not(fdqryTB_ECFECF_IMPRIMIR_COZINHA_VALORES.AsString = 'S') then
                  vImpRel.Add(Trim(fdqryIMP_ORC_TOUCHORCI_LOCAL_VENDA.AsString));
              end
              else
              if not(fdqryTB_ECFECF_IMPRIMIR_COZINHA_VALORES.AsString = 'S') then
                vImpRel.Add('       ' + Trim(fdqryIMP_ORC_TOUCHORCI_LOCAL_VENDA.AsString));

              if not(Trim(Copy(fdqryIMP_ORC_TOUCHORCI_OBS_ITEM.AsString, 1, 48)) = EmptyStr) then
                vImpRel.Add(Copy(fdqryIMP_ORC_TOUCHORCI_OBS_ITEM.AsString, 1, 48));

              if not(Trim(Copy(fdqryIMP_ORC_TOUCHORCI_OBS_ITEM.AsString, 49, 48)) = EmptyStr) then
                vImpRel.Add(Copy(fdqryIMP_ORC_TOUCHORCI_OBS_ITEM.AsString, 49,  48));

              if not(Trim(Copy(fdqryIMP_ORC_TOUCHORCI_OBS_ITEM.AsString, 97, 48)) = EmptyStr) then
                vImpRel.Add(Copy(fdqryIMP_ORC_TOUCHORCI_OBS_ITEM.AsString, 97,  48));

              if not(Trim(Copy(fdqryIMP_ORC_TOUCHORCI_OBS_ITEM.AsString, 145, 48)) = EmptyStr) then
                vImpRel.Add(Copy(fdqryIMP_ORC_TOUCHORCI_OBS_ITEM.AsString, 145, 48));

              if not(Trim(Copy(fdqryIMP_ORC_TOUCHORCI_OBS_ITEM.AsString, 193, 48)) = EmptyStr) then
                vImpRel.Add(Copy(fdqryIMP_ORC_TOUCHORCI_OBS_ITEM.AsString, 193, 48));

              if not(Trim(Copy(fdqryIMP_ORC_TOUCHORCI_OBS_ITEM.AsString, 241, 48)) = EmptyStr) then
                vImpRel.Add(Copy(fdqryIMP_ORC_TOUCHORCI_OBS_ITEM.AsString, 241, 48));

              if not(Trim(Copy(fdqryIMP_ORC_TOUCHORCI_OBS_ITEM.AsString, 289, 48)) = EmptyStr) then
                vImpRel.Add(Copy(fdqryIMP_ORC_TOUCHORCI_OBS_ITEM.AsString, 289, 48));

              if not(Trim(Copy(fdqryIMP_ORC_TOUCHORCI_OBS_ITEM.AsString, 337, 48)) = EmptyStr) then
                vImpRel.Add(Copy(fdqryIMP_ORC_TOUCHORCI_OBS_ITEM.AsString, 337, 48));

              if not(Trim(Copy(fdqryIMP_ORC_TOUCHORCI_OBS_ITEM.AsString, 385, 48)) = EmptyStr) then
                vImpRel.Add(Copy(fdqryIMP_ORC_TOUCHORCI_OBS_ITEM.AsString, 385, 48));

              if not(Trim(Copy(fdqryIMP_ORC_TOUCHORCI_OBS_ITEM.AsString, 433, 48)) = EmptyStr) then
                vImpRel.Add(Copy(fdqryIMP_ORC_TOUCHORCI_OBS_ITEM.AsString, 433, 48));

              if not(Trim(Copy(fdqryIMP_ORC_TOUCHORCI_OBS_ITEM.AsString, 481, 48)) = EmptyStr) then
                vImpRel.Add(Copy(fdqryIMP_ORC_TOUCHORCI_OBS_ITEM.AsString, 481, 48));

              vImpRel.Add('------------------------------------------------');

              //Atualizo Status da impressão do item
              UClassOrcamento.AlterarStatusLocalPreparo('S',
                                                        pOrcamento,
                                                        fdqryIMP_ORC_TOUCHORCI_SEQUENCIAL.AsInteger);

              vPedTotal := vPedTotal + fdqryIMP_ORC_TOUCHORCI_VALOR_TOTAL.AsCurrency;

              fdqryIMP_ORC_TOUCH.Next;
            end;

            if (fdqryTB_ECFECF_IMPRIMIR_COZINHA_VALORES.AsString = 'S') then
            begin
              vImpRel.Add('<e>' +
                          'TOTAL: ' +
                          TGlobal.GetInstance.PreencherEspacoEsquerda(FormatFloat('###0.00', vPedTotal), ' ', 17)+
                          '</e>');
            end;

            vImpRel.Add(' ');
            vImpRel.Add(' ');
            vImpRel.Add(' ');
            vImpRel.Add(' ');
            vImpRel.Add(' ');
            vImpRel.Add(' ');
            Imprimir(vImpRel.Text);
            CortarPapel(True);
            AbrirGaveta();
          end;
        end;
      end;
    end;
  finally
    FreeAndNil(vImpRel);
  end;
end;

function ProximaOrdemPreparo(pDtEmissao: TDate): Integer;
var
  Query: TFDQuery;
  vSequencial: Integer;
begin
  //Gravo
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                     ');
    Query.SQL.Add('    tb_ordem_preparo.ord_sequencia                          ');
    Query.SQL.Add(' from tb_ordem_preparo                                      ');
    Query.SQL.Add(' where                                                      ');
    Query.SQL.Add('      (tb_ordem_preparo.ord_empresa = :ord_empresa)         ');
    Query.SQL.Add('    and                                                     ');
    Query.SQL.Add('      (tb_ordem_preparo.ord_dt_emissao = :ord_dt_emissao)   ');

    Query.ParamByName('ord_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('ord_dt_emissao').AsDate := pDtEmissao;

    Query.Open;
    if (Query.RecordCount > 0) then
      vSequencial := Query.FieldByName('ord_sequencia').AsInteger + 1
    else
      vSequencial := 1;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;

  //Gravo o último valor do pedido
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update or insert into TB_ORDEM_PREPARO   ');
    Query.SQL.Add('                       (ORD_EMPRESA,      ');
    Query.SQL.Add('                        ORD_DT_EMISSAO,   ');
    Query.SQL.Add('                        ORD_SEQUENCIA)    ');
    Query.SQL.Add(' values                (:ORD_EMPRESA,     ');
    Query.SQL.Add('                        :ORD_DT_EMISSAO,  ');
    Query.SQL.Add('                        :ORD_SEQUENCIA)   ');
    Query.SQL.Add('matching (ORD_EMPRESA, ORD_DT_EMISSAO)    ');
    Query.ParamByName('ORD_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('ORD_DT_EMISSAO').AsDate := pDtEmissao;
    Query.ParamByName('ORD_SEQUENCIA').AsInteger := vSequencial;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;

  Result := vSequencial;
end;

procedure AlterarStatusLocalPreparo(pStatus: string; pOrcamento, pSeq: Integer);
var
  Query: TFDQuery;
begin
  //Gravo o último valor do pedido
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' Update TB_ORCAMENTO_ITEM                       ');
    Query.SQL.Add('    set ORCI_IMPRESSO = :ORCI_IMPRESSO          ');
    Query.SQL.Add(' where (ORCI_EMPRESA = :ORCI_EMPRESA) and       ');
    Query.SQL.Add('       (ORCI_ORCAMENTO = :ORCI_ORCAMENTO) and   ');
    Query.SQL.Add('       (ORCI_SEQUENCIAL = :ORCI_SEQUENCIAL)     ');

    Query.ParamByName('ORCI_EMPRESA').AsInteger    := TGlobal.GetInstance.EmpId;
    Query.ParamByName('ORCI_ORCAMENTO').AsInteger  := pOrcamento;
    Query.ParamByName('ORCI_SEQUENCIAL').AsInteger := pSeq;
    Query.ParamByName('ORCI_IMPRESSO').AsString    := pStatus;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure ExcluirItemTouch(pOrcamento, pProduto, pSequencia: integer);
var
  Query: TFDQuery;
begin
  try
    //Itens
    Query  := TFDQuery.Create(nil);
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;
    // Exclui os itens
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_orcamento_item             ');
    Query.SQL.Add(' where (orci_empresa = :orci_empresa)      ');
    Query.SQL.Add('  and (orci_orcamento = :orci_orcamento)   ');
    Query.SQL.Add('  and (orci_produto = :orci_produto)       ');
    Query.SQL.Add('  and (orci_sequencial = :orci_sequencial) ');
    Query.ParamByName('orci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('orci_orcamento').AsInteger := pOrcamento;
    Query.ParamByName('orci_produto').AsInteger := pProduto;
    Query.ParamByName('orci_sequencial').AsInteger := pSequencia;
    Query.ExecSQL;
    // Exclui os complementos
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_orcamento_complemento      ');
    Query.SQL.Add(' where (ocom_empresa = :ocom_empresa)      ');
    Query.SQL.Add('  and (ocom_orcamento = :ocom_orcamento)   ');
    Query.SQL.Add('  and (ocom_produto = :ocom_produto)       ');
    Query.SQL.Add('  and (ocom_sequencial = :ocom_sequencial) ');
    Query.ParamByName('ocom_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('ocom_orcamento').AsInteger := pOrcamento;
    Query.ParamByName('ocom_produto').AsInteger := pProduto;
    Query.ParamByName('ocom_sequencial').AsInteger := pSequencia;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  //Excluo movimentação estoque
  UClassProduto.ExcluirMovimentacaoEstoque('ORCAMENTO', pOrcamento, pSequencia, DMOrcamento.fdtrnsOrcamento);
end;

procedure TransferirMesas(pOrcamentoOrigem, pOrcamentoDestino, pDestino: Integer; pTipo: string; pExiste: Boolean; pFiltro: string = '');
var
  Query, QueryOrc: TFDQuery;
  vNumOrc, vSeqItem: Integer;
begin

  if (pTipo = 'M') then
  begin
    //Query Itens
    QueryOrc := TFDQuery.Create(nil);
    QueryOrc.Connection := DMBase.fdconBase;
    QueryOrc.Transaction := DMOrcamento.fdtrnsOrcamento;
    QueryOrc.Close;
    QueryOrc.SQL.Clear;
    QueryOrc.SQL.Add(' update TB_ORCAMENTO set ORC_MESA = :ORC_MESA                         ');
    QueryOrc.SQL.Add(' where                                                                ');
    QueryOrc.SQL.Add('     (ORC_EMPRESA = :ORC_EMPRESA)                                     ');
    QueryOrc.SQL.Add('   and                                                                ');
    QueryOrc.SQL.Add('     (ORC_ID = :ORC_ID)                                               ');
    QueryOrc.ParamByName('ORC_EMPRESA').AsInteger          := TGlobal.GetInstance.EmpId;
    QueryOrc.ParamByName('ORC_ID').AsInteger               := pOrcamentoOrigem;
    QueryOrc.ParamByName('ORC_MESA').AsInteger             := pDestino;
    QueryOrc.ExecSQL;
    if (DMOrcamento.fdtrnsOrcamento.Active) then
      DMOrcamento.fdtrnsOrcamento.CommitRetaining;
  end
  else
  begin
    //Query
    Query := TFDQuery.Create(nil);
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select * from tb_orcamento                        ');
    Query.SQL.Add(' where                                             ');
    Query.SQL.Add('     (tb_orcamento.orc_empresa = :orc_empresa)     ');
    Query.SQL.Add('   and                                             ');
    Query.SQL.Add('     (tb_orcamento.orc_id = :orc_id)               ');
    Query.ParamByName('orc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('orc_id').AsInteger := pOrcamentoOrigem;
    Query.Open();
    if (Query.RecordCount > 0) then
    begin
      if (pExiste = True) then
      begin
        //Incluir item
        UClassOrcamento.IncluirOrcamentoItemTransferencia(pOrcamentoOrigem, pOrcamentoDestino, pDestino, pExiste, pFiltro);

        UClassOrcamento.CalculaOrcamento(pOrcamentoDestino);

        if (UClassOrcamento.SequencialOrcamentoItem(pOrcamentoOrigem) = 0) then
          UClassOrcamento.DeletarVendaOrigem(pOrcamentoOrigem);
      end
      else
      begin
        vNumOrc := TGlobal.GetInstance.proximoID('TB_ORCAMENTO');
        //Query orçamento
        QueryOrc := TFDQuery.Create(nil);
        QueryOrc.Connection := DMBase.fdconBase;
        QueryOrc.Transaction := DMOrcamento.fdtrnsOrcamento;
        QueryOrc.Close;
        QueryOrc.SQL.Add(' insert into TB_ORCAMENTO (ORC_EMPRESA,                 ');
        QueryOrc.SQL.Add('                           ORC_ID,                      ');
        QueryOrc.SQL.Add('                           ORC_NR_ITENS,                ');
        QueryOrc.SQL.Add('                           ORC_STATUS,                  ');
        QueryOrc.SQL.Add('                           ORC_DESCONTO_VALOR,          ');
        QueryOrc.SQL.Add('                           ORC_INDICADOR_DESCONTO,      ');
        QueryOrc.SQL.Add('                           ORC_ACRESCIMO_VALOR,         ');
        QueryOrc.SQL.Add('                           ORC_INDICADOR_ACRESCIMO,     ');
        QueryOrc.SQL.Add('                           ORC_OBSERVACAO,              ');
        QueryOrc.SQL.Add('                           ORC_SUB_TOTAL,               ');
        QueryOrc.SQL.Add('                           ORC_VENDEDOR,                ');
        QueryOrc.SQL.Add('                           ORC_DT_EMISSAO,              ');
        QueryOrc.SQL.Add('                           ORC_DT_LANCAMENTO,           ');
        QueryOrc.SQL.Add('                           ORC_VALOR_TOTAL,             ');
        QueryOrc.SQL.Add('                           ORC_USUARIO,                 ');
        QueryOrc.SQL.Add('                           ORC_CLIENTE,                 ');
        QueryOrc.SQL.Add('                           ORC_ECF,                     ');
        QueryOrc.SQL.Add('                           ORC_TIPO_MOVIMENTO,          ');
        QueryOrc.SQL.Add('                           ORC_MESA,                    ');
        QueryOrc.SQL.Add('                           ORC_IMPRESSO,                ');
        QueryOrc.SQL.Add('                           ORC_COMANDA)                 ');
        QueryOrc.SQL.Add('                   values (:ORC_EMPRESA,                ');
        QueryOrc.SQL.Add('                           :ORC_ID,                     ');
        QueryOrc.SQL.Add('                           :ORC_NR_ITENS,               ');
        QueryOrc.SQL.Add('                           :ORC_STATUS,                 ');
        QueryOrc.SQL.Add('                           :ORC_DESCONTO_VALOR,         ');
        QueryOrc.SQL.Add('                           :ORC_INDICADOR_DESCONTO,     ');
        QueryOrc.SQL.Add('                           :ORC_ACRESCIMO_VALOR,        ');
        QueryOrc.SQL.Add('                           :ORC_INDICADOR_ACRESCIMO,    ');
        QueryOrc.SQL.Add('                           :ORC_OBSERVACAO,             ');
        QueryOrc.SQL.Add('                           :ORC_SUB_TOTAL,              ');
        QueryOrc.SQL.Add('                           :ORC_VENDEDOR,               ');
        QueryOrc.SQL.Add('                           :ORC_DT_EMISSAO,             ');
        QueryOrc.SQL.Add('                           :ORC_DT_LANCAMENTO,          ');
        QueryOrc.SQL.Add('                           :ORC_VALOR_TOTAL,            ');
        QueryOrc.SQL.Add('                           :ORC_USUARIO,                ');
        QueryOrc.SQL.Add('                           :ORC_CLIENTE,                ');
        QueryOrc.SQL.Add('                           :ORC_ECF,                    ');
        QueryOrc.SQL.Add('                           :ORC_TIPO_MOVIMENTO,         ');
        QueryOrc.SQL.Add('                           :ORC_MESA,                   ');
        QueryOrc.SQL.Add('                           :ORC_IMPRESSO,               ');
        QueryOrc.SQL.Add('                           :ORC_COMANDA)                ');
        QueryOrc.ParamByName('ORC_EMPRESA').AsInteger            := Query.FieldByName('ORC_EMPRESA').AsInteger;
        QueryOrc.ParamByName('ORC_ID').AsInteger                 := vNumOrc;
        QueryOrc.ParamByName('ORC_NR_ITENS').AsInteger           := Query.FieldByName('ORC_NR_ITENS').AsInteger;
        QueryOrc.ParamByName('ORC_STATUS').AsString              := Query.FieldByName('ORC_STATUS').AsString;
        QueryOrc.ParamByName('ORC_DESCONTO_VALOR').AsCurrency    := Query.FieldByName('ORC_DESCONTO_VALOR').AsCurrency;
        QueryOrc.ParamByName('ORC_INDICADOR_DESCONTO').AsString  := Query.FieldByName('ORC_INDICADOR_DESCONTO').AsString;
        QueryOrc.ParamByName('ORC_ACRESCIMO_VALOR').AsCurrency   := Query.FieldByName('ORC_ACRESCIMO_VALOR').AsCurrency;
        QueryOrc.ParamByName('ORC_INDICADOR_ACRESCIMO').AsString := Query.FieldByName('ORC_INDICADOR_ACRESCIMO').AsString;
        QueryOrc.ParamByName('ORC_SUB_TOTAL').AsCurrency         := Query.FieldByName('ORC_SUB_TOTAL').AsCurrency;
        QueryOrc.ParamByName('ORC_VENDEDOR').AsInteger           := Query.FieldByName('ORC_VENDEDOR').AsInteger;
        QueryOrc.ParamByName('ORC_DT_EMISSAO').AsDateTime        := Query.FieldByName('ORC_DT_EMISSAO').AsDateTime;
        QueryOrc.ParamByName('ORC_DT_LANCAMENTO').AsDateTime     := Query.FieldByName('ORC_DT_LANCAMENTO').AsDateTime;
        QueryOrc.ParamByName('ORC_VALOR_TOTAL').AsCurrency       := Query.FieldByName('ORC_VALOR_TOTAL').AsCurrency;
        QueryOrc.ParamByName('ORC_USUARIO').AsInteger            := Query.FieldByName('ORC_USUARIO').AsInteger;
        QueryOrc.ParamByName('ORC_CLIENTE').AsInteger            := Query.FieldByName('ORC_CLIENTE').AsInteger;
        QueryOrc.ParamByName('ORC_ECF').AsInteger                := Query.FieldByName('ORC_ECF').AsInteger;
        QueryOrc.ParamByName('ORC_TIPO_MOVIMENTO').AsString      := Query.FieldByName('ORC_TIPO_MOVIMENTO').AsString;
        QueryOrc.ParamByName('ORC_MESA').AsInteger               := Query.FieldByName('ORC_MESA').AsInteger;
        QueryOrc.ParamByName('ORC_COMANDA').AsInteger            := pDestino;
        QueryOrc.ParamByName('ORC_IMPRESSO').AsString            := 'S';
        QueryOrc.ExecSQL;
        QueryOrc.Close;

        //Incluir item
        UClassOrcamento.IncluirOrcamentoItemTransferencia(pOrcamentoOrigem, vNumOrc, pDestino, pExiste, pFiltro);

        UClassOrcamento.DeletarVendaOrigem(pOrcamentoOrigem);
      end;
    end;
  end;
end;

procedure CalculaOrcamento(vIdOrcamento: Integer);
var
  vNR_ITENS: Integer;
  vVALOR_TOTAL, vSUB_TOTAL, vVALOR_DESC_RAT, vVALOR_ACRES_RAT, vTOTAL_DESCONTO, vTOTAL_ACRESC: Currency;
  QueryOrc, QueryItens: TFDQuery;
begin
  vNR_ITENS        := 0;
  vVALOR_TOTAL     := 0;
  vSUB_TOTAL       := 0;
  vVALOR_DESC_RAT  := 0;
  vVALOR_ACRES_RAT := 0;
  vTOTAL_DESCONTO  := 0;
  vTOTAL_ACRESC    := 0;
  try
    //Query Itens
    QueryItens := TFDQuery.Create(nil);
    QueryItens.Connection := DMBase.fdconBase;
    QueryItens.Transaction := DMOrcamento.fdtrnsOrcamento;
    QueryItens.Close;
    QueryItens.SQL.Clear;
    QueryItens.SQL.Add(' select                            ');
    QueryItens.SQL.Add('   ORCI_EMPRESA,                   ');
    QueryItens.SQL.Add('   ORCI_ORCAMENTO,                 ');
    QueryItens.SQL.Add('   ORCI_QUANTIDADE,                ');
    QueryItens.SQL.Add('   ORCI_SUB_TOTAL,                 ');
    QueryItens.SQL.Add('   ORCI_VALOR_TOTAL,               ');
    QueryItens.SQL.Add('   ORCI_VALOR_DESCONTO,            ');
    QueryItens.SQL.Add('   ORCI_VALOR_ACRESCIMO,           ');
    QueryItens.SQL.Add('   ORCI_DESCONTO_RATEADO,          ');
    QueryItens.SQL.Add('   ORCI_ACRESCIMO_RATEADO          ');
    QueryItens.SQL.Add(' from tb_orcamento_item            ');
    QueryItens.SQL.Add(' where                                                  ');
    QueryItens.SQL.Add('     (tb_orcamento_item.orci_empresa = :orci_empresa)   ');
    QueryItens.SQL.Add('   and                                                  ');
    QueryItens.SQL.Add('     (tb_orcamento_item.orci_orcamento = :orci_id)      ');
    QueryItens.ParamByName('orci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QueryItens.ParamByName('orci_id').AsInteger := vIdOrcamento;
    QueryItens.Open();
    if (QueryItens.RecordCount > 0) then
    begin
      QueryItens.First;
      while not(QueryItens.Eof) do
      begin
        vNR_ITENS        := vNR_ITENS + 1;
        vSUB_TOTAL       := vSUB_TOTAL + QueryItens.FieldByName('ORCI_SUB_TOTAL').AsCurrency;
        vVALOR_DESC_RAT  := vVALOR_DESC_RAT + QueryItens.FieldByName('ORCI_DESCONTO_RATEADO').AsCurrency;
        vTOTAL_DESCONTO  := vTOTAL_DESCONTO
                            + QueryItens.FieldByName('ORCI_DESCONTO_RATEADO').AsCurrency
                            + QueryItens.FieldByName('ORCI_VALOR_DESCONTO').AsCurrency;
        vVALOR_TOTAL     := vVALOR_TOTAL + QueryItens.FieldByName('ORCI_VALOR_TOTAL').AsCurrency;
        vVALOR_ACRES_RAT := vVALOR_ACRES_RAT + QueryItens.FieldByName('ORCI_ACRESCIMO_RATEADO').AsCurrency;
        vTOTAL_ACRESC    := vTOTAL_ACRESC
                            + QueryItens.FieldByName('ORCI_ACRESCIMO_RATEADO').AsCurrency
                            + QueryItens.FieldByName('ORCI_VALOR_ACRESCIMO').AsCurrency;
        QueryItens.Next;
      end;

      //Query Itens
      QueryOrc := TFDQuery.Create(nil);
      QueryOrc.Connection := DMBase.fdconBase;
      QueryOrc.Transaction := DMOrcamento.fdtrnsOrcamento;
      QueryOrc.Close;
      QueryOrc.SQL.Clear;
      QueryOrc.SQL.Add(' update TB_ORCAMENTO set ORC_NR_ITENS = :ORC_NR_ITENS,                ');
      QueryOrc.SQL.Add('                         ORC_DESCONTO_VALOR = :ORC_DESCONTO_VALOR,    ');
      QueryOrc.SQL.Add('                         ORC_ACRESCIMO_VALOR = :ORC_ACRESCIMO_VALOR,  ');
      QueryOrc.SQL.Add('                         ORC_SUB_TOTAL = :ORC_SUB_TOTAL,              ');
      QueryOrc.SQL.Add('                         ORC_VALOR_TOTAL = :ORC_VALOR_TOTAL           ');
      QueryOrc.SQL.Add(' where                                                                ');
      QueryOrc.SQL.Add('     (ORC_EMPRESA = :ORC_EMPRESA)                                     ');
      QueryOrc.SQL.Add('   and                                                                ');
      QueryOrc.SQL.Add('     (ORC_ID = :ORC_ID)                                               ');
      QueryOrc.ParamByName('ORC_EMPRESA').AsInteger          := TGlobal.GetInstance.EmpId;
      QueryOrc.ParamByName('ORC_ID').AsInteger               := vIdOrcamento;
      QueryOrc.ParamByName('ORC_NR_ITENS').AsInteger         := vNR_ITENS;
      QueryOrc.ParamByName('ORC_DESCONTO_VALOR').AsCurrency  := vTOTAL_DESCONTO;
      QueryOrc.ParamByName('ORC_ACRESCIMO_VALOR').AsCurrency := vTOTAL_ACRESC;
      QueryOrc.ParamByName('ORC_SUB_TOTAL').AsCurrency       := vSUB_TOTAL;
      QueryOrc.ParamByName('ORC_VALOR_TOTAL').AsCurrency     := vVALOR_TOTAL;
      QueryOrc.ExecSQL;
      if (DMOrcamento.fdtrnsOrcamento.Active) then
        DMOrcamento.fdtrnsOrcamento.CommitRetaining;
    end;
  finally
    FreeAndNil(QueryItens);
  end;
end;

procedure DeletarVendaOrigem(pId: Integer);
var
  Query, QueryItens, QueryCompl: TFDQuery;
  vSeqItem: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    //Query deleta complemento
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from TB_ORCAMENTO_COMPLEMENTO    ');
    Query.SQL.Add(' where                                   ');
    Query.SQL.Add('     (OCOM_EMPRESA = :OCOM_EMPRESA)      ');
    Query.SQL.Add('   and                                   ');
    Query.SQL.Add('     (OCOM_ORCAMENTO = :OCOM_ORCAMENTO)  ');
    Query.ParamByName('OCOM_EMPRESA').AsInteger     := TGlobal.GetInstance.EmpId;
    Query.ParamByName('OCOM_ORCAMENTO').AsInteger   := pId;
    Query.ExecSQL;
    //Query deleta itens
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from TB_ORCAMENTO_ITEM           ');
    Query.SQL.Add(' where                                   ');
    Query.SQL.Add('     (ORCI_EMPRESA = :ORCI_EMPRESA)      ');
    Query.SQL.Add('   and                                   ');
    Query.SQL.Add('     (ORCI_ORCAMENTO = :ORCI_ORCAMENTO)  ');
    Query.ParamByName('ORCI_EMPRESA').AsInteger     := TGlobal.GetInstance.EmpId;
    Query.ParamByName('ORCI_ORCAMENTO').AsInteger   := pId;
    Query.ExecSQL;
    //Query deleta itens
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from TB_ORCAMENTO                ');
    Query.SQL.Add(' where                                   ');
    Query.SQL.Add('     (ORC_EMPRESA = :ORC_EMPRESA)        ');
    Query.SQL.Add('   and                                   ');
    Query.SQL.Add('     (ORC_ID = :ORC_ID)                  ');
    Query.ParamByName('ORC_EMPRESA').AsInteger     := TGlobal.GetInstance.EmpId;
    Query.ParamByName('ORC_ID').AsInteger   := pId;
    Query.ExecSQL;
    if (DMOrcamento.fdtrnsOrcamento.Active) then
      DMOrcamento.fdtrnsOrcamento.CommitRetaining;
  finally
    FreeAndNil(Query);
  end;
end;

procedure IncluirOrcamentoItemTransferencia(pOrcamentoOrigem, pOrcamentoDestino, pOrigem: Integer; pExiste: Boolean; pFiltro: string);
var
  Query, QueryItens, QueryCompl: TFDQuery;
  vSeqItem: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    //Query ação
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;
    //Query Itens
    QueryItens := TFDQuery.Create(nil);
    QueryItens.Connection := DMBase.fdconBase;
    QueryItens.Transaction := DMOrcamento.fdtrnsOrcamento;
    //Query complemento
    QueryCompl := TFDQuery.Create(nil);
    QueryCompl.Connection := DMBase.fdconBase;
    QueryCompl.Transaction := DMOrcamento.fdtrnsOrcamento;

    QueryItens.Close;
    QueryItens.SQL.Clear;
    QueryItens.SQL.Add(' select *                                               ');
    QueryItens.SQL.Add(' from tb_orcamento_item                                 ');
    QueryItens.SQL.Add(' where                                                  ');
    QueryItens.SQL.Add('     (tb_orcamento_item.orci_empresa = :orci_empresa)   ');
    QueryItens.SQL.Add('   and                                                  ');
    QueryItens.SQL.Add('     (tb_orcamento_item.orci_orcamento = :orci_id)      ');

    if (pFiltro = 'S')  then
    begin
      QueryItens.SQL.Add('   and                                                  ');
      QueryItens.SQL.Add('     (tb_orcamento_item.orci_selecionado = ' + QuotedStr(pFiltro) + ') ');
    end;

    QueryItens.ParamByName('orci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QueryItens.ParamByName('orci_id').AsInteger := pOrcamentoOrigem;
    QueryItens.Open();
    if (QueryItens.RecordCount > 0) then
    begin
      QueryItens.First;
      while not(QueryItens.Eof) do
      begin
        Query.Close;
        Query.SQL.Clear;
        Query.SQL.Add(' insert into TB_ORCAMENTO_ITEM          (ORCI_EMPRESA,                ');
        Query.SQL.Add('                                         ORCI_ORCAMENTO,              ');
        Query.SQL.Add('                                         ORCI_SEQUENCIAL,             ');
        Query.SQL.Add('                                         ORCI_PRODUTO,                ');
        Query.SQL.Add('                                         ORCI_OBS_ITEM,               ');
        Query.SQL.Add('                                         ORCI_UNIDADE,                ');
        Query.SQL.Add('                                         ORCI_QUANTIDADE,             ');
        Query.SQL.Add('                                         ORCI_VOLUMES,                ');
        Query.SQL.Add('                                         ORCI_VALOR_UNITARIO,         ');
        Query.SQL.Add('                                         ORCI_VALOR_UNITARIO_PRODUTO, ');
        Query.SQL.Add('                                         ORCI_STATUS,                 ');
        Query.SQL.Add('                                         ORCI_SUB_TOTAL,              ');
        Query.SQL.Add('                                         ORCI_VALOR_TOTAL,            ');
        Query.SQL.Add('                                         ORCI_VALOR_DESCONTO,         ');
        Query.SQL.Add('                                         ORCI_VALOR_ACRESCIMO,        ');
        Query.SQL.Add('                                         ORCI_TRIBUTACAO,             ');
        Query.SQL.Add('                                         ORCI_ALIQUOTA,               ');
        Query.SQL.Add('                                         ORCI_FATOR_CONVERSAO,        ');
        Query.SQL.Add('                                         ORCI_QTDE_CONVERSAO,         ');
        Query.SQL.Add('                                         ORCI_QTDE_ESTOQUE,           ');
        Query.SQL.Add('                                         ORCI_PRODUTO_DIGITADO,       ');
        Query.SQL.Add('                                         ORCI_LOCAL_PREPARO,          ');
        Query.SQL.Add('                                         ORCI_LOCAL_VENDA,            ');
        Query.SQL.Add('                                         ORCI_COMANDA,                ');
        Query.SQL.Add('                                         ORCI_COMISSAO)               ');
        Query.SQL.Add('                                 values (:ORCI_EMPRESA,                ');
        Query.SQL.Add('                                         :ORCI_ORCAMENTO,              ');
        Query.SQL.Add('                                         :ORCI_SEQUENCIAL,             ');
        Query.SQL.Add('                                         :ORCI_PRODUTO,                ');
        Query.SQL.Add('                                         :ORCI_OBS_ITEM,               ');
        Query.SQL.Add('                                         :ORCI_UNIDADE,                ');
        Query.SQL.Add('                                         :ORCI_QUANTIDADE,             ');
        Query.SQL.Add('                                         :ORCI_VOLUMES,                ');
        Query.SQL.Add('                                         :ORCI_VALOR_UNITARIO,         ');
        Query.SQL.Add('                                         :ORCI_VALOR_UNITARIO_PRODUTO, ');
        Query.SQL.Add('                                         :ORCI_STATUS,                 ');
        Query.SQL.Add('                                         :ORCI_SUB_TOTAL,              ');
        Query.SQL.Add('                                         :ORCI_VALOR_TOTAL,            ');
        Query.SQL.Add('                                         :ORCI_VALOR_DESCONTO,         ');
        Query.SQL.Add('                                         :ORCI_VALOR_ACRESCIMO,        ');
        Query.SQL.Add('                                         :ORCI_TRIBUTACAO,             ');
        Query.SQL.Add('                                         :ORCI_ALIQUOTA,               ');
        Query.SQL.Add('                                         :ORCI_FATOR_CONVERSAO,        ');
        Query.SQL.Add('                                         :ORCI_QTDE_CONVERSAO,         ');
        Query.SQL.Add('                                         :ORCI_QTDE_ESTOQUE,           ');
        Query.SQL.Add('                                         :ORCI_PRODUTO_DIGITADO,       ');
        Query.SQL.Add('                                         :ORCI_LOCAL_PREPARO,          ');
        Query.SQL.Add('                                         :ORCI_LOCAL_VENDA,            ');
        Query.SQL.Add('                                         :ORCI_COMANDA,                ');
        Query.SQL.Add('                                         :ORCI_COMISSAO)               ');

        //Sequencial do item
        vSeqItem     := UClassOrcamento.SequencialOrcamentoItem(pOrcamentoDestino);

        Query.ParamByName('ORCI_EMPRESA').AsInteger                     := TGlobal.GetInstance.EmpId;
        Query.ParamByName('ORCI_ORCAMENTO').AsInteger                   := pOrcamentoDestino;
        Query.ParamByName('ORCI_SEQUENCIAL').AsInteger                  := vSeqItem;
        Query.ParamByName('ORCI_PRODUTO').AsInteger                     := QueryItens.FieldByName('ORCI_PRODUTO').AsInteger;
        Query.ParamByName('ORCI_OBS_ITEM').AsString                     := QueryItens.FieldByName('ORCI_OBS_ITEM').AsString;
        Query.ParamByName('ORCI_UNIDADE').AsString                      := QueryItens.FieldByName('ORCI_UNIDADE').AsString;
        Query.ParamByName('ORCI_QUANTIDADE').AsCurrency                 := QueryItens.FieldByName('ORCI_QUANTIDADE').AsCurrency;
        Query.ParamByName('ORCI_VOLUMES').AsInteger                     := QueryItens.FieldByName('ORCI_VOLUMES').AsInteger;
        Query.ParamByName('ORCI_VALOR_UNITARIO').AsCurrency             := QueryItens.FieldByName('ORCI_VALOR_UNITARIO').AsCurrency;
        Query.ParamByName('ORCI_VALOR_UNITARIO_PRODUTO').AsCurrency     := QueryItens.FieldByName('ORCI_VALOR_UNITARIO_PRODUTO').AsCurrency;
        Query.ParamByName('ORCI_STATUS').AsString                       := QueryItens.FieldByName('ORCI_STATUS').AsString;
        Query.ParamByName('ORCI_SUB_TOTAL').AsCurrency                  := QueryItens.FieldByName('ORCI_SUB_TOTAL').AsCurrency;
        Query.ParamByName('ORCI_VALOR_TOTAL').AsCurrency                := QueryItens.FieldByName('ORCI_VALOR_TOTAL').AsCurrency;
        Query.ParamByName('ORCI_VALOR_DESCONTO').AsCurrency             := QueryItens.FieldByName('ORCI_VALOR_DESCONTO').AsCurrency;
        Query.ParamByName('ORCI_VALOR_ACRESCIMO').AsCurrency            := QueryItens.FieldByName('ORCI_VALOR_ACRESCIMO').AsCurrency;
        Query.ParamByName('ORCI_PRODUTO_DIGITADO').AsString             := QueryItens.FieldByName('ORCI_PRODUTO_DIGITADO').AsString;
        Query.ParamByName('ORCI_COMISSAO').AsCurrency                   := QueryItens.FieldByName('ORCI_COMISSAO').AsCurrency;
        Query.ParamByName('ORCI_FATOR_CONVERSAO').AsString              := QueryItens.FieldByName('ORCI_FATOR_CONVERSAO').AsString;
        Query.ParamByName('ORCI_QTDE_CONVERSAO').AsCurrency             := QueryItens.FieldByName('ORCI_QTDE_CONVERSAO').AsCurrency;
        Query.ParamByName('ORCI_QTDE_ESTOQUE').AsCurrency               := QueryItens.FieldByName('ORCI_QTDE_ESTOQUE').AsCurrency;
        Query.ParamByName('ORCI_LOCAL_PREPARO').AsInteger               := QueryItens.FieldByName('ORCI_LOCAL_PREPARO').AsInteger;
        Query.ParamByName('ORCI_LOCAL_VENDA').AsString                  := QueryItens.FieldByName('ORCI_LOCAL_VENDA').AsString;
        Query.ParamByName('ORCI_COMANDA').AsInteger                     := pOrigem;
        Query.ParamByName('ORCI_COMISSAO').AsCurrency                   := QueryItens.FieldByName('ORCI_COMISSAO').AsCurrency;
        Query.ExecSQL;

        //Cancela Baixar Estoque orçamento anterior
        UClassOrcamento.MovimentarEstoqueItem('C',
                                              pOrcamentoOrigem,
                                              Query.ParamByName('ORCI_SEQUENCIAL').AsInteger,
                                              QueryItens.FieldByName('ORCI_PRODUTO').AsInteger,
                                              0,
                                              QueryItens.FieldByName('ORCI_QUANTIDADE').AsCurrency);

        //Baixar Estoque orçamento novo
        UClassOrcamento.MovimentarEstoqueItem('I',
                                              pOrcamentoDestino,
                                              vSeqItem,
                                              QueryItens.FieldByName('ORCI_PRODUTO').AsInteger,
                                              0,
                                              QueryItens.FieldByName('ORCI_QUANTIDADE').AsCurrency);
        //Complemento
        QueryCompl.Close;
        QueryCompl.SQL.Clear;
        QueryCompl.SQL.Add(' select                         ');
        QueryCompl.SQL.Add('   OCOM_EMPRESA,                ');
        QueryCompl.SQL.Add('   OCOM_ORCAMENTO,              ');
        QueryCompl.SQL.Add('   OCOM_PRODUTO,                ');
        QueryCompl.SQL.Add('   OCOM_COMPLEMENTO,            ');
        QueryCompl.SQL.Add('   OCOM_STATUS,                 ');
        QueryCompl.SQL.Add('   OCOM_VALOR                   ');
        QueryCompl.SQL.Add(' from tb_orcamento_complemento  ');
        QueryCompl.SQL.Add(' where                                                       ');
        QueryCompl.SQL.Add('     (tb_orcamento_complemento.ocom_empresa = :ocom_empresa) ');
        QueryCompl.SQL.Add('   and                                                       ');
        QueryCompl.SQL.Add('     (tb_orcamento_complemento.ocom_orcamento = :ocom_id)    ');
        QueryCompl.SQL.Add('   and                                                       ');
        QueryCompl.SQL.Add('     (tb_orcamento_complemento.ocom_produto = :ocom_produto) ');
        QueryCompl.ParamByName('ocom_empresa').AsInteger := TGlobal.GetInstance.EmpId;
        QueryCompl.ParamByName('ocom_id').AsInteger := pOrcamentoOrigem;
        QueryCompl.ParamByName('ocom_produto').AsInteger := QueryItens.FieldByName('ORCI_SEQUENCIAL').AsInteger;
        QueryCompl.Open();
        if (QueryCompl.RecordCount > 0) then
        begin
          QueryCompl.First;
          while not(QueryCompl.Eof) do
          begin
            Query.Close;
            Query.SQL.Clear;
            Query.SQL.Add('insert into TB_ORCAMENTO_COMPLEMENTO (OCOM_EMPRESA,         ');
            Query.SQL.Add('                                      OCOM_ORCAMENTO,       ');
            Query.SQL.Add('                                      OCOM_PRODUTO,         ');
            Query.SQL.Add('                                      OCOM_COMPLEMENTO,     ');
            Query.SQL.Add('                                      OCOM_STATUS,          ');
            Query.SQL.Add('                                      OCOM_VALOR)           ');
            Query.SQL.Add('                              values (:OCOM_EMPRESA,        ');
            Query.SQL.Add('                                      :OCOM_ORCAMENTO,      ');
            Query.SQL.Add('                                      :OCOM_PRODUTO,        ');
            Query.SQL.Add('                                      :OCOM_COMPLEMENTO,    ');
            Query.SQL.Add('                                      :OCOM_STATUS,         ');
            Query.SQL.Add('                                      :OCOM_VALOR)          ');
            Query.ParamByName('OCOM_EMPRESA').AsInteger     := TGlobal.GetInstance.EmpId;
            Query.ParamByName('OCOM_ORCAMENTO').AsInteger   := pOrcamentoDestino;
            Query.ParamByName('OCOM_PRODUTO').AsInteger     := vSeqItem;
            Query.ParamByName('OCOM_COMPLEMENTO').AsInteger := QueryCompl.FieldByName('OCOM_COMPLEMENTO').AsInteger;
            Query.ParamByName('OCOM_STATUS').AsString       := QueryCompl.FieldByName('OCOM_STATUS').AsString;
            Query.ParamByName('OCOM_VALOR').AsCurrency      := QueryCompl.FieldByName('OCOM_VALOR').AsCurrency;
            Query.ExecSQL;

            QueryCompl.Next;
          end;
        end;

        QueryItens.Delete;

        QueryItens.Next;
      end;
    end;
    if (DMOrcamento.fdtrnsOrcamento.Active) then
      DMOrcamento.fdtrnsOrcamento.CommitRetaining;
  finally
    FreeAndNil(Query);
  end;
end;

procedure TransferenciaMesaIncluirProduto(pOrcamentoOrigem, pOrcamentoDestino, pOrigem, pDestino: Integer);
var
  Query, QueryItem, QueryCompl: TFDQuery;
  vSeqItem: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    //Query ação
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;
    //Query Item
    QueryItem := TFDQuery.Create(nil);
    QueryItem.Connection := DMBase.fdconBase;
    QueryItem.Transaction := DMOrcamento.fdtrnsOrcamento;
    //Query complemento
    QueryCompl := TFDQuery.Create(nil);
    QueryCompl.Connection := DMBase.fdconBase;
    QueryCompl.Transaction := DMOrcamento.fdtrnsOrcamento;

    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' insert into TB_ORCAMENTO_ITEM          (ORCI_EMPRESA,                ');
    Query.SQL.Add('                                         ORCI_ORCAMENTO,              ');
    Query.SQL.Add('                                         ORCI_SEQUENCIAL,             ');
    Query.SQL.Add('                                         ORCI_PRODUTO,                ');
    Query.SQL.Add('                                         ORCI_OBS_ITEM,               ');
    Query.SQL.Add('                                         ORCI_UNIDADE,                ');
    Query.SQL.Add('                                         ORCI_QUANTIDADE,             ');
    Query.SQL.Add('                                         ORCI_VOLUMES,                ');
    Query.SQL.Add('                                         ORCI_VALOR_UNITARIO,         ');
    Query.SQL.Add('                                         ORCI_VALOR_UNITARIO_PRODUTO, ');
    Query.SQL.Add('                                         ORCI_STATUS,                 ');
    Query.SQL.Add('                                         ORCI_SUB_TOTAL,              ');
    Query.SQL.Add('                                         ORCI_VALOR_TOTAL,            ');
    Query.SQL.Add('                                         ORCI_VALOR_DESCONTO,         ');
    Query.SQL.Add('                                         ORCI_VALOR_ACRESCIMO,        ');
    Query.SQL.Add('                                         ORCI_TRIBUTACAO,             ');
    Query.SQL.Add('                                         ORCI_ALIQUOTA,               ');
    Query.SQL.Add('                                         ORCI_FATOR_CONVERSAO,        ');
    Query.SQL.Add('                                         ORCI_QTDE_CONVERSAO,         ');
    Query.SQL.Add('                                         ORCI_QTDE_ESTOQUE,           ');
    Query.SQL.Add('                                         ORCI_PRODUTO_DIGITADO,       ');
    Query.SQL.Add('                                         ORCI_LOCAL_PREPARO,          ');
    Query.SQL.Add('                                         ORCI_LOCAL_VENDA,            ');
    Query.SQL.Add('                                         ORCI_COMANDA,                ');
    Query.SQL.Add('                                         ORCI_IMPRESSO,               ');
    Query.SQL.Add('                                         ORCI_VENDEDOR,               ');
    Query.SQL.Add('                                         ORCI_COMISSAO)               ');
    Query.SQL.Add('                                 values (:ORCI_EMPRESA,                ');
    Query.SQL.Add('                                         :ORCI_ORCAMENTO,              ');
    Query.SQL.Add('                                         :ORCI_SEQUENCIAL,             ');
    Query.SQL.Add('                                         :ORCI_PRODUTO,                ');
    Query.SQL.Add('                                         :ORCI_OBS_ITEM,               ');
    Query.SQL.Add('                                         :ORCI_UNIDADE,                ');
    Query.SQL.Add('                                         :ORCI_QUANTIDADE,             ');
    Query.SQL.Add('                                         :ORCI_VOLUMES,                ');
    Query.SQL.Add('                                         :ORCI_VALOR_UNITARIO,         ');
    Query.SQL.Add('                                         :ORCI_VALOR_UNITARIO_PRODUTO, ');
    Query.SQL.Add('                                         :ORCI_STATUS,                 ');
    Query.SQL.Add('                                         :ORCI_SUB_TOTAL,              ');
    Query.SQL.Add('                                         :ORCI_VALOR_TOTAL,            ');
    Query.SQL.Add('                                         :ORCI_VALOR_DESCONTO,         ');
    Query.SQL.Add('                                         :ORCI_VALOR_ACRESCIMO,        ');
    Query.SQL.Add('                                         :ORCI_TRIBUTACAO,             ');
    Query.SQL.Add('                                         :ORCI_ALIQUOTA,               ');
    Query.SQL.Add('                                         :ORCI_FATOR_CONVERSAO,        ');
    Query.SQL.Add('                                         :ORCI_QTDE_CONVERSAO,         ');
    Query.SQL.Add('                                         :ORCI_QTDE_ESTOQUE,           ');
    Query.SQL.Add('                                         :ORCI_PRODUTO_DIGITADO,       ');
    Query.SQL.Add('                                         :ORCI_LOCAL_PREPARO,          ');
    Query.SQL.Add('                                         :ORCI_LOCAL_VENDA,            ');
    Query.SQL.Add('                                         :ORCI_COMANDA,                ');
    Query.SQL.Add('                                         :ORCI_IMPRESSO,               ');
    Query.SQL.Add('                                         :ORCI_VENDEDOR,               ');
    Query.SQL.Add('                                         :ORCI_COMISSAO)               ');

    //Sequencial do item
    vSeqItem     := UClassOrcamento.SequencialOrcamentoItem(pOrcamentoDestino);

    //Item a ser exportado
    QueryItem.Close;
    QueryItem.SQL.Clear;
    QueryItem.SQL.Add(' select *                                               ');
    QueryItem.SQL.Add(' from tb_orcamento_item                                 ');
    QueryItem.SQL.Add(' where                                                  ');
    QueryItem.SQL.Add('     (tb_orcamento_item.orci_empresa = :orci_empresa)   ');
    QueryItem.SQL.Add('   and                                                  ');
    QueryItem.SQL.Add('     (tb_orcamento_item.orci_orcamento = :orci_id)      ');
    QueryItem.SQL.Add('   and                                                  ');
    QueryItem.SQL.Add('     (tb_orcamento_item.orci_sequencial = :orci_seq)    ');
    QueryItem.ParamByName('orci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QueryItem.ParamByName('orci_id').AsInteger := pOrcamentoOrigem;
    QueryItem.ParamByName('orci_seq').AsInteger := DMOrcamento.fdqryJUNTAR_COMANDAORCI_SEQUENCIAL.AsInteger;
    QueryItem.Open();

    Query.ParamByName('ORCI_EMPRESA').AsInteger                     := TGlobal.GetInstance.EmpId;
    Query.ParamByName('ORCI_ORCAMENTO').AsInteger                   := pOrcamentoDestino;
    Query.ParamByName('ORCI_SEQUENCIAL').AsInteger                  := vSeqItem;
    Query.ParamByName('ORCI_PRODUTO').AsInteger                     := QueryItem.FieldByName('ORCI_PRODUTO').AsInteger;
    Query.ParamByName('ORCI_OBS_ITEM').AsString                     := QueryItem.FieldByName('ORCI_OBS_ITEM').AsString;
    Query.ParamByName('ORCI_UNIDADE').AsString                      := QueryItem.FieldByName('ORCI_UNIDADE').AsString;
    Query.ParamByName('ORCI_QUANTIDADE').AsCurrency                 := QueryItem.FieldByName('ORCI_QUANTIDADE').AsCurrency;
    Query.ParamByName('ORCI_VOLUMES').AsInteger                     := QueryItem.FieldByName('ORCI_VOLUMES').AsInteger;
    Query.ParamByName('ORCI_VALOR_UNITARIO').AsCurrency             := QueryItem.FieldByName('ORCI_VALOR_UNITARIO').AsCurrency;
    Query.ParamByName('ORCI_VALOR_UNITARIO_PRODUTO').AsCurrency     := QueryItem.FieldByName('ORCI_VALOR_UNITARIO_PRODUTO').AsCurrency;
    Query.ParamByName('ORCI_STATUS').AsString                       := QueryItem.FieldByName('ORCI_STATUS').AsString;
    Query.ParamByName('ORCI_SUB_TOTAL').AsCurrency                  := QueryItem.FieldByName('ORCI_SUB_TOTAL').AsCurrency;
    Query.ParamByName('ORCI_VALOR_TOTAL').AsCurrency                := QueryItem.FieldByName('ORCI_VALOR_TOTAL').AsCurrency;
    Query.ParamByName('ORCI_VALOR_DESCONTO').AsCurrency             := QueryItem.FieldByName('ORCI_VALOR_DESCONTO').AsCurrency;
    Query.ParamByName('ORCI_VALOR_ACRESCIMO').AsCurrency            := QueryItem.FieldByName('ORCI_VALOR_ACRESCIMO').AsCurrency;
    Query.ParamByName('ORCI_PRODUTO_DIGITADO').AsString             := QueryItem.FieldByName('ORCI_PRODUTO_DIGITADO').AsString;
    Query.ParamByName('ORCI_COMISSAO').AsCurrency                   := QueryItem.FieldByName('ORCI_COMISSAO').AsCurrency;
    Query.ParamByName('ORCI_FATOR_CONVERSAO').AsString              := QueryItem.FieldByName('ORCI_FATOR_CONVERSAO').AsString;
    Query.ParamByName('ORCI_QTDE_CONVERSAO').AsCurrency             := QueryItem.FieldByName('ORCI_QTDE_CONVERSAO').AsCurrency;
    Query.ParamByName('ORCI_QTDE_ESTOQUE').AsCurrency               := QueryItem.FieldByName('ORCI_QTDE_ESTOQUE').AsCurrency;
    Query.ParamByName('ORCI_LOCAL_PREPARO').AsInteger               := QueryItem.FieldByName('ORCI_LOCAL_PREPARO').AsInteger;
    Query.ParamByName('ORCI_LOCAL_VENDA').AsString                  := QueryItem.FieldByName('ORCI_LOCAL_VENDA').AsString;
    Query.ParamByName('ORCI_COMANDA').AsInteger                     := pDestino;
    Query.ParamByName('ORCI_VENDEDOR').AsInteger                    := QueryItem.FieldByName('ORCI_VENDEDOR').AsInteger;
    Query.ParamByName('ORCI_COMISSAO').AsCurrency                   := QueryItem.FieldByName('ORCI_COMISSAO').AsCurrency;
    Query.ParamByName('ORCI_IMPRESSO').AsString                     := 'S';

    //Query.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sql.txt');

    Query.ExecSQL;

    //Cancela Baixar Estoque orçamento anterior
    UClassOrcamento.MovimentarEstoqueItem('C',
                                          pOrcamentoOrigem,
                                          DMOrcamento.fdqryJUNTAR_COMANDAORCI_SEQUENCIAL.AsInteger,
                                          QueryItem.FieldByName('ORCI_PRODUTO').AsInteger,
                                          0,
                                          DMOrcamento.fdqryJUNTAR_COMANDAORCI_QUANTIDADE.AsCurrency);

    //Baixar Estoque orçamento novo
    UClassOrcamento.MovimentarEstoqueItem('I',
                                          pOrcamentoDestino,
                                          vSeqItem,
                                          QueryItem.FieldByName('ORCI_PRODUTO').AsInteger,
                                          0,
                                          DMOrcamento.fdqryJUNTAR_COMANDAORCI_QUANTIDADE.AsCurrency);
    //Complemento
    QueryCompl.Close;
    QueryCompl.SQL.Clear;
    QueryCompl.SQL.Add(' select                         ');
    QueryCompl.SQL.Add('   OCOM_EMPRESA,                ');
    QueryCompl.SQL.Add('   OCOM_ORCAMENTO,              ');
    QueryCompl.SQL.Add('   OCOM_PRODUTO,                ');
    QueryCompl.SQL.Add('   OCOM_COMPLEMENTO,            ');
    QueryCompl.SQL.Add('   OCOM_STATUS,                 ');
    QueryCompl.SQL.Add('   OCOM_VALOR                   ');
    QueryCompl.SQL.Add(' from tb_orcamento_complemento  ');
    QueryCompl.SQL.Add(' where                                                       ');
    QueryCompl.SQL.Add('     (tb_orcamento_complemento.ocom_empresa = :ocom_empresa) ');
    QueryCompl.SQL.Add('   and                                                       ');
    QueryCompl.SQL.Add('     (tb_orcamento_complemento.ocom_orcamento = :ocom_id)    ');
    QueryCompl.SQL.Add('   and                                                       ');
    QueryCompl.SQL.Add('     (tb_orcamento_complemento.ocom_produto = :ocom_produto) ');
    QueryCompl.ParamByName('ocom_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QueryCompl.ParamByName('ocom_id').AsInteger := pOrcamentoOrigem;
    QueryCompl.ParamByName('ocom_produto').AsInteger := DMOrcamento.fdqryJUNTAR_COMANDAORCI_SEQUENCIAL.AsInteger;
    QueryCompl.Open();
    if (QueryCompl.RecordCount > 0) then
    begin
      QueryCompl.First;
      while not(QueryCompl.Eof) do
      begin
        Query.Close;
        Query.SQL.Clear;
        Query.SQL.Add('insert into TB_ORCAMENTO_COMPLEMENTO (OCOM_EMPRESA,         ');
        Query.SQL.Add('                                      OCOM_ORCAMENTO,       ');
        Query.SQL.Add('                                      OCOM_PRODUTO,         ');
        Query.SQL.Add('                                      OCOM_COMPLEMENTO,     ');
        Query.SQL.Add('                                      OCOM_STATUS,          ');
        Query.SQL.Add('                                      OCOM_VALOR)           ');
        Query.SQL.Add('                              values (:OCOM_EMPRESA,        ');
        Query.SQL.Add('                                      :OCOM_ORCAMENTO,      ');
        Query.SQL.Add('                                      :OCOM_PRODUTO,        ');
        Query.SQL.Add('                                      :OCOM_COMPLEMENTO,    ');
        Query.SQL.Add('                                      :OCOM_STATUS,         ');
        Query.SQL.Add('                                      :OCOM_VALOR)          ');
        Query.ParamByName('OCOM_EMPRESA').AsInteger     := TGlobal.GetInstance.EmpId;
        Query.ParamByName('OCOM_ORCAMENTO').AsInteger   := pOrcamentoDestino;
        Query.ParamByName('OCOM_PRODUTO').AsInteger     := vSeqItem;
        Query.ParamByName('OCOM_COMPLEMENTO').AsInteger := QueryCompl.FieldByName('OCOM_COMPLEMENTO').AsInteger;
        Query.ParamByName('OCOM_STATUS').AsString       := QueryCompl.FieldByName('OCOM_STATUS').AsString;
        Query.ParamByName('OCOM_VALOR').AsCurrency      := QueryCompl.FieldByName('OCOM_VALOR').AsCurrency;
        Query.ExecSQL;

        QueryCompl.Next;
      end;
    end;

    if (DMOrcamento.fdtrnsOrcamento.Active) then
      DMOrcamento.fdtrnsOrcamento.CommitRetaining;
  finally
    FreeAndNil(Query);
    FreeAndNil(QueryItem);
    FreeAndNil(QueryCompl);
  end;
end;

function RetornaDadosComanda(pComanda: Integer; pTipo: string = 'C'): TComanda;
var
  Query: TFDQuery;
  vComanda: TComanda;
begin
  vComanda := TComanda.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;
    Query.Close;
    Query.SQL.Clear;
    if (pTipo = 'C') then
    begin
      Query.SQL.Add(' select                                             ');
      Query.SQL.Add('    tb_Comanda.com_id,                                 ');
      Query.SQL.Add('    tb_Comanda.com_status,                             ');
      Query.SQL.Add('    tb_Comanda.com_numero                              ');
      Query.SQL.Add('from tb_Comanda                                        ');
      Query.SQL.Add('where                                               ');
      Query.SQL.Add('      (tb_Comanda.com_empresa  = :com_empresa) ');
      Query.SQL.Add('   and (tb_Comanda.com_numero = :com_numero)           ');
      Query.ParamByName('com_empresa').AsInteger := TGlobal.GetInstance.EmpId;
      Query.ParamByName('com_numero').AsInteger  := pComanda;
      Query.Open;
      if (Query.RecordCount > 0) then
      begin
        vComanda.ComId     := Query.FieldByName('com_id').AsInteger;
        vComanda.ComNumero := Query.FieldByName('com_numero').AsInteger;
        vComanda.ComStatus := Query.FieldByName('com_status').AsString;
      end
      else
        vComanda.ComId := 0;
    end
    else
    begin
      Query.SQL.Add(' select                                             ');
      Query.SQL.Add('    tb_mesa.mes_id,                                 ');
      Query.SQL.Add('    tb_mesa.mes_status,                             ');
      Query.SQL.Add('    tb_mesa.mes_numero                              ');
      Query.SQL.Add('from tb_mesa                                        ');
      Query.SQL.Add('where                                               ');
      Query.SQL.Add('      (tb_mesa.mes_empresa = :com_empresa)          ');
      Query.SQL.Add('   and (tb_mesa.mes_numero = :com_numero)           ');
      Query.ParamByName('com_empresa').AsInteger := TGlobal.GetInstance.EmpId;
      Query.ParamByName('com_numero').AsInteger  := pComanda;
      Query.Open;
      if (Query.RecordCount > 0) then
      begin
        vComanda.ComId     := Query.FieldByName('com_id').AsInteger;
        vComanda.ComNumero := Query.FieldByName('com_numero').AsInteger;
        vComanda.ComStatus := Query.FieldByName('com_status').AsString;
      end
      else
        vComanda.ComId := 0;
    end;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vComanda;
end;

procedure AlterarStatusControle(pOrcamento: Integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_ORCAMENTO_ITEM                 ');
    Query.SQL.Add('    set ORCI_STATUS_CONTROLE = ''S''      ');
    Query.SQL.Add('where (ORCI_EMPRESA = :ORCI_EMPRESA) and  ');
    Query.SQL.Add('      (ORCI_ORCAMENTO = :ORCI_ORCAMENTO)  ');
    Query.ParamByName('orci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('orci_orcamento').AsInteger  := pOrcamento;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AbrirQueryJuntaOrigem(pOrcamento: Integer; pTipo: string);
var
  SqlPadrao: String;
begin
  if pTipo = 'C' then
  begin
    DMOrcamento.fdqryJUNTAR_COMANDA.Close;
    DMOrcamento.fdqryJUNTAR_COMANDA.SQL.Clear;
    DMOrcamento.fdqryJUNTAR_COMANDA.SQL.Add(' select                                                 ');
    DMOrcamento.fdqryJUNTAR_COMANDA.SQL.Add('     tb_orcamento_item.orci_orcamento,                  ');
    DMOrcamento.fdqryJUNTAR_COMANDA.SQL.Add('     tb_orcamento_item.orci_sequencial,                 ');
    DMOrcamento.fdqryJUNTAR_COMANDA.SQL.Add('     tb_orcamento_item.orci_produto_digitado,           ');
    DMOrcamento.fdqryJUNTAR_COMANDA.SQL.Add('     tb_produto.prd_descricao,                          ');
    DMOrcamento.fdqryJUNTAR_COMANDA.SQL.Add('     tb_orcamento_item.orci_unidade,                    ');
    DMOrcamento.fdqryJUNTAR_COMANDA.SQL.Add('     tb_orcamento_item.orci_quantidade,                 ');
    DMOrcamento.fdqryJUNTAR_COMANDA.SQL.Add('     tb_orcamento_item.orci_status,                     ');
    DMOrcamento.fdqryJUNTAR_COMANDA.SQL.Add('     tb_orcamento_item.orci_valor_total,                ');
    DMOrcamento.fdqryJUNTAR_COMANDA.SQL.Add('     tb_orcamento_item.orci_selecionado,                ');
    DMOrcamento.fdqryJUNTAR_COMANDA.SQL.Add('     tb_orcamento.orc_selecionado,                      ');
    DMOrcamento.fdqryJUNTAR_COMANDA.SQL.Add('     tb_orcamento.orc_mesa,                             ');
    DMOrcamento.fdqryJUNTAR_COMANDA.SQL.Add('     tb_orcamento.orc_comanda,                          ');
    DMOrcamento.fdqryJUNTAR_COMANDA.SQL.Add('     tb_orcamento.orc_vendedor,                         ');
    DMOrcamento.fdqryJUNTAR_COMANDA.SQL.Add('     tb_orcamento.orc_valor_total                       ');
    DMOrcamento.fdqryJUNTAR_COMANDA.SQL.Add(' from tb_orcamento_item                                 ');
    DMOrcamento.fdqryJUNTAR_COMANDA.SQL.Add('    left outer join tb_orcamento on (tb_orcamento_item.orci_empresa = tb_orcamento.orc_empresa) and (tb_orcamento_item.orci_orcamento = tb_orcamento.orc_id) ');
    DMOrcamento.fdqryJUNTAR_COMANDA.SQL.Add('    left outer join tb_produto on (tb_orcamento_item.orci_empresa = tb_produto.prd_empresa) and (tb_orcamento_item.orci_produto = tb_produto.prd_id) ');
    DMOrcamento.fdqryJUNTAR_COMANDA.SQL.Add(' where                                                                                    ');
    DMOrcamento.fdqryJUNTAR_COMANDA.SQL.Add('    (                                                                                     ');
    DMOrcamento.fdqryJUNTAR_COMANDA.SQL.Add('       (tb_orcamento_item.orci_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )    ');
    DMOrcamento.fdqryJUNTAR_COMANDA.SQL.Add('    and                                                                                   ');
    DMOrcamento.fdqryJUNTAR_COMANDA.SQL.Add('       (tb_orcamento.orc_comanda = ' + IntToStr(pOrcamento) + ' )                         ');
    DMOrcamento.fdqryJUNTAR_COMANDA.SQL.Add('    and                                                                                   ');
    DMOrcamento.fdqryJUNTAR_COMANDA.SQL.Add('       ((tb_orcamento.orc_status = ''D'') or (tb_orcamento.orc_status = ''S''))           ');
    DMOrcamento.fdqryJUNTAR_COMANDA.SQL.Add('    and                                                                                   ');
    DMOrcamento.fdqryJUNTAR_COMANDA.SQL.Add('       (tb_orcamento.orc_valor_total > 0)                                                 ');
    DMOrcamento.fdqryJUNTAR_COMANDA.SQL.Add('    and                                                                                   ');
    DMOrcamento.fdqryJUNTAR_COMANDA.SQL.Add('       (tb_orcamento.orc_tipo_venda <> ''D'')                                             ');
    DMOrcamento.fdqryJUNTAR_COMANDA.SQL.Add('    )                                                                                     ');
    DMOrcamento.fdqryJUNTAR_COMANDA.SQL.Add('order by tb_orcamento_item.orci_sequencial                                                ');
    DMOrcamento.fdqryJUNTAR_COMANDA.Open();
  end
  else
  begin
    DMOrcamento.fdqryJUNTAR_MESA.Close;
    DMOrcamento.fdqryJUNTAR_MESA.SQL.Clear;
    DMOrcamento.fdqryJUNTAR_MESA.SQL.Add(' select                                                                                   ');
    DMOrcamento.fdqryJUNTAR_MESA.SQL.Add('    tb_orcamento.orc_id,                                                                  ');
    DMOrcamento.fdqryJUNTAR_MESA.SQL.Add('    tb_orcamento.orc_selecionado,                                                         ');
    DMOrcamento.fdqryJUNTAR_MESA.SQL.Add('    tb_orcamento.orc_mesa,                                                                ');
    DMOrcamento.fdqryJUNTAR_MESA.SQL.Add('    tb_orcamento.orc_comanda,                                                             ');
    DMOrcamento.fdqryJUNTAR_MESA.SQL.Add('    tb_orcamento.orc_vendedor,                                                            ');
    DMOrcamento.fdqryJUNTAR_MESA.SQL.Add('    tb_orcamento.orc_valor_total                                                          ');
    DMOrcamento.fdqryJUNTAR_MESA.SQL.Add(' from tb_orcamento                                                                        ');
    DMOrcamento.fdqryJUNTAR_MESA.SQL.Add(' where                                                                                    ');
    DMOrcamento.fdqryJUNTAR_MESA.SQL.Add('    (                                                                                     ');
    DMOrcamento.fdqryJUNTAR_MESA.SQL.Add('       (tb_orcamento.orc_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )          ');
    DMOrcamento.fdqryJUNTAR_MESA.SQL.Add('    and                                                                                   ');
    DMOrcamento.fdqryJUNTAR_MESA.SQL.Add('       (tb_orcamento.orc_mesa = ' + IntToStr(pOrcamento) + ')                             ');
    DMOrcamento.fdqryJUNTAR_MESA.SQL.Add('    and                                                                                   ');
    DMOrcamento.fdqryJUNTAR_MESA.SQL.Add('       ((tb_orcamento.orc_status = ''D'') or (tb_orcamento.orc_status = ''S''))           ');
    DMOrcamento.fdqryJUNTAR_MESA.SQL.Add('    and                                                                                   ');
    DMOrcamento.fdqryJUNTAR_MESA.SQL.Add('       (tb_orcamento.orc_valor_total > 0)                                                 ');
    DMOrcamento.fdqryJUNTAR_MESA.SQL.Add('    and                                                                                   ');
    DMOrcamento.fdqryJUNTAR_MESA.SQL.Add('       (tb_orcamento.orc_tipo_venda <> ''D'')                                             ');
    DMOrcamento.fdqryJUNTAR_MESA.SQL.Add('    )                                                                                     ');
    DMOrcamento.fdqryJUNTAR_MESA.SQL.Add('order by tb_orcamento.orc_comanda                                                         ');

    DMOrcamento.fdqryJUNTAR_MESA.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqltransfereca.txt');

    DMOrcamento.fdqryJUNTAR_MESA.Open();
  end;
end;

procedure MarcarProdutosTransferencia(str, pTipo: string; pOrcamento, pMesa: Integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  Query.Connection := DMBase.fdconBase;
  Query.Transaction := DMOrcamento.fdtrnsOrcamento;
  Query.Close;
  Query.SQL.Clear;

  try
    if (pTipo = 'C') then
    begin
      Query.SQL.Add(' update TB_ORCAMENTO_ITEM                 ');
      Query.SQL.Add('    set ORCI_SELECIONADO = :pSTR          ');
      Query.SQL.Add('where (ORCI_EMPRESA = :ORCI_EMPRESA) and  ');
      Query.SQL.Add('      (ORCI_ORCAMENTO = :ORCI_ORCAMENTO)  ');
      Query.ParamByName('orci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
      Query.ParamByName('orci_orcamento').AsInteger  := pOrcamento;
    end
    else
    begin
      Query.SQL.Add(' update TB_ORCAMENTO                      ');
      Query.SQL.Add('    set ORC_SELECIONADO = :pSTR           ');
      Query.SQL.Add('where (ORC_EMPRESA = :ORCI_EMPRESA) and   ');
      Query.SQL.Add('      (ORC_MESA = :ORCI_MESA)             ');
      Query.ParamByName('orci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
      Query.ParamByName('orci_mesa').AsInteger  := pMesa;
    end;

    Query.ParamByName('pSTR').AsString := str;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  if (DMOrcamento.fdtrnsOrcamento.Active) then
    DMOrcamento.fdtrnsOrcamento.Commit;
end;

function RetornarQtdeItemTransferecia(pOrcamento: Integer; pTipo: string): integer;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;
    Query.Close;
    Query.SQL.Clear;

    if (pTipo = 'C') then
    begin
      Query.SQL.Add(' select count(*) as vQtdeReg                                                                ');
      Query.SQL.Add(' from tb_orcamento_item                                                                     ');
      Query.SQL.Add(' where                                                                                      ');
      Query.SQL.Add('       (tb_orcamento_item.orci_empresa = :orci_empresa)                                     ');
      Query.SQL.Add('    and                                                                                     ');
      Query.SQL.Add('       (tb_orcamento_item.orci_orcamento = :orci_orcamento)                                 ');
      Query.SQL.Add('    and                                                                                     ');
      Query.SQL.Add('       (tb_orcamento_item.orci_selecionado = ''S'')                                         ');
      Query.ParamByName('orci_orcamento').AsInteger := pOrcamento;
    end
    else
    begin
      Query.SQL.Add(' select count(*) as vQtdeReg                                                                ');
      Query.SQL.Add(' from tb_orcamento                                                                          ');
      Query.SQL.Add(' where                                                                                      ');
      Query.SQL.Add('       (tb_orcamento.orc_empresa = :orci_empresa)                                           ');
      Query.SQL.Add('    and                                                                                     ');
      Query.SQL.Add('       (tb_orcamento.orc_selecionado = ''S'')                                               ');
    end;

    Query.ParamByName('orci_empresa').AsInteger   := TGlobal.GetInstance.EmpId;
    Query.Open;
    Result :=  Query.FieldByName('vQtdeReg').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AbrirQueryListaGradeProduto(pProduto: string; pGrade: string = '');
var
  SqlPadrao: String;
begin
  DMOrcamento.fdqryLISTA_PROD_GRADE_TOUCH.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMOrcamento.fdqryLISTA_PROD_GRADE_TOUCH);
  DMOrcamento.fdqryLISTA_PROD_GRADE_TOUCH.SQL.Clear;
  DMOrcamento.fdqryLISTA_PROD_GRADE_TOUCH.SQL.Add(SqlPadrao);
  DMOrcamento.fdqryLISTA_PROD_GRADE_TOUCH.SQL.Add(' where (tb_produto_grade.prdg_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) +  ')');
  DMOrcamento.fdqryLISTA_PROD_GRADE_TOUCH.SQL.Add(' and (tb_produto_grade.prdg_produto = ' + QuotedStr(pProduto) + ')');

  if (pGrade <> EmptyStr) then
    DMOrcamento.fdqryLISTA_PROD_GRADE_TOUCH.SQL.Add(' and (tb_produto_grade.prdg_grade = ' + QuotedStr(pGrade) + ')');

  DMOrcamento.fdqryLISTA_PROD_GRADE_TOUCH.SQL.Add(' order by tb_grade.gra_descricao ');
  DMOrcamento.fdqryLISTA_PROD_GRADE_TOUCH.Open;
end;

procedure AbrirQueryListaGradeIdentificacao(pProduto, pGrade: String; pQuantidade: Currency = 0);
var
  SqlPadrao: String;
begin
  DMOrcamento.fdqryLISTA_GRADE_QTDE_TOUCH.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMOrcamento.fdqryLISTA_GRADE_QTDE_TOUCH);
  DMOrcamento.fdqryLISTA_GRADE_QTDE_TOUCH.SQL.Clear;
  DMOrcamento.fdqryLISTA_GRADE_QTDE_TOUCH.SQL.Add(SqlPadrao);
  DMOrcamento.fdqryLISTA_GRADE_QTDE_TOUCH.SQL.Add(' where (tb_produto_grade_identificacao.prdgi_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) +  ')');
  DMOrcamento.fdqryLISTA_GRADE_QTDE_TOUCH.SQL.Add(' and (tb_produto_grade_identificacao.prdgi_produto = ' + QuotedStr(pProduto) + ')');
  DMOrcamento.fdqryLISTA_GRADE_QTDE_TOUCH.SQL.Add(' and (tb_produto_grade_identificacao.prdgi_grade = ' + QuotedStr(pGrade) + ')');

  if (pQuantidade > 0) then
    DMOrcamento.fdqryLISTA_GRADE_QTDE_TOUCH.SQL.Add(' and (tb_produto_grade_identificacao.prdgi_quantidade <= ' + StringReplace(FloatToStr(pQuantidade), ',', '.', [rfReplaceAll]) + ')');

  DMOrcamento.fdqryLISTA_GRADE_QTDE_TOUCH.SQL.Add(' order by tb_produto_grade_identificacao.prdgi_sequencia ');
  DMOrcamento.fdqryLISTA_GRADE_QTDE_TOUCH.Open;
end;

procedure SalvarGradeIdentificacao(pOrcamento, pProduto, pGrade, pIdentificacao: Integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;
    // Altera Local do pedido
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_ORCAMENTO_ITEM set                    ');
    Query.SQL.Add('   ORCI_GRADE_IDENT = :pGradeIdent               ');
    Query.SQL.Add(' where (ORCI_EMPRESA = :ORCI_EMPRESA) and        ');
    Query.SQL.Add('       (ORCI_ORCAMENTO = :ORCI_ORCAMENTO) and    ');
    Query.SQL.Add('       (ORCI_SEQUENCIAL = :ORCI_PRODUTO) and     ');
    Query.SQL.Add('       (ORCI_GRADE = :ORCI_GRADE)                ');
    Query.ParamByName('orci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('orci_orcamento').AsInteger := pOrcamento;
    Query.ParamByName('orci_produto').AsInteger := pProduto;
    Query.ParamByName('orci_grade').AsInteger := pGrade;
    Query.ParamByName('pGradeIdent').AsInteger := pIdentificacao;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  if (DMOrcamento.fdtrnsOrcamento.Active) then
    DMOrcamento.fdtrnsOrcamento.CommitRetaining;
end;

function VerificaOrcUltimoItem(pOrcamento: Integer): Currency;
var
  Query: TFDQuery;
begin
  Result := 0;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;
    // Altera Local do pedido
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                                      ');
    Query.SQL.Add('     sum(coalesce(tb_orcamento_item.orci_quantidade, 0)) as orci_quantidade  ');
    Query.SQL.Add(' from tb_orcamento_item                                                      ');
    Query.SQL.Add(' where                                                                       ');
    Query.SQL.Add('    (                                                                        ');
    Query.SQL.Add('       (tb_orcamento_item.orci_empresa = :orci_empresa)                       ');
    Query.SQL.Add('    and                                                                      ');
    Query.SQL.Add('       (tb_orcamento_item.orci_orcamento = :orci_id)                          ');
    Query.SQL.Add('    and                                                                      ');
    Query.SQL.Add('       (tb_orcamento_item.orci_grade_ident > 0)                              ');
    Query.SQL.Add('    and                                                                      ');
    Query.SQL.Add('       (tb_orcamento_item.orci_grade > 0)                                    ');
    Query.SQL.Add('    and                                                                      ');
    Query.SQL.Add('       (tb_orcamento_item.orci_grade_ident_dependente = ''S'')               ');
    Query.SQL.Add('    )                                                                        ');
    Query.ParamByName('orci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('orci_id').AsInteger := pOrcamento;
    Query.Open;
    if (Query.RecordCount > 0) then
      Result := Query.FieldByName('orci_quantidade').AsCurrency;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

function RetornaDadosOrcUltimoItem(pOrcamento: Integer): TOrcUltimoItem;
var
  Query: TFDQuery;
  vOrcUltimoItem: TOrcUltimoItem;
begin
  Query := TFDQuery.Create(nil);
  try
    vOrcUltimoItem := TOrcUltimoItem.Create;
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;
    // Altera Local do pedido
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select first 1                                          ');
    Query.SQL.Add('     tb_orcamento_item.orci_orcamento,                   ');
    Query.SQL.Add('     tb_orcamento_item.orci_produto,                     ');
    Query.SQL.Add('     tb_orcamento_item.orci_grade,                       ');
    Query.SQL.Add('     tb_orcamento_item.orci_grade_ident                 ');
    Query.SQL.Add(' from tb_orcamento_item                                  ');
    Query.SQL.Add(' where                                                   ');
    Query.SQL.Add('    (                                                    ');
    Query.SQL.Add('       (tb_orcamento_item.orci_empresa = :orci_empresa)   ');
    Query.SQL.Add('    and                                                  ');
    Query.SQL.Add('       (tb_orcamento_item.orci_orcamento = :orci_id)      ');
    Query.SQL.Add('    )                                                    ');
    Query.SQL.Add(' order by tb_orcamento_item.orci_sequencial desc         ');
    Query.ParamByName('orci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('orci_id').AsInteger := pOrcamento;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vOrcUltimoItem.OrcItemProd          := Query.FieldByName('orci_produto').AsInteger;
      vOrcUltimoItem.OrcItemGrade         := Query.FieldByName('orci_grade').AsInteger;
      vOrcUltimoItem.OrcItemGradeIdent    := Query.FieldByName('orci_grade_ident').AsInteger;
    end
    else
      vOrcUltimoItem.OrcItemProd := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vOrcUltimoItem;
end;

procedure SalvarModoPreparo(pOrcamento, pProduto, pModoPreparo: Integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;
    // Altera Local do pedido
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_ORCAMENTO_ITEM set                    ');
    Query.SQL.Add('   ORCI_MODO_PREPARO = :ORCI_MODO_PREPARO        ');
    Query.SQL.Add(' where (ORCI_EMPRESA = :ORCI_EMPRESA) and        ');
    Query.SQL.Add('       (ORCI_ORCAMENTO = :ORCI_ORCAMENTO) and    ');
    Query.SQL.Add('       (ORCI_SEQUENCIAL = :ORCI_PRODUTO)         ');
    Query.ParamByName('orci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('orci_orcamento').AsInteger := pOrcamento;
    Query.ParamByName('orci_produto').AsInteger := pProduto;
    Query.ParamByName('orci_modo_preparo').AsInteger := pModoPreparo;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  if (DMOrcamento.fdtrnsOrcamento.Active) then
    DMOrcamento.fdtrnsOrcamento.CommitRetaining;
end;

// Escolha comida KG
procedure AbrirQueryListaTouchEscolhaProduto(pGrupo: integer);
begin
  DMOrcamento.fdqryLISTA_TOUCH_PRO_ESCOLHA.Close;
  DMOrcamento.fdqryLISTA_TOUCH_PRO_ESCOLHA.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrcamento.fdqryLISTA_TOUCH_PRO_ESCOLHA.ParamByName('prd_grupo').AsInteger := pGrupo;
  DMOrcamento.fdqryLISTA_TOUCH_PRO_ESCOLHA.Open();
end;

function OrcamentoSemItens(pOrcamento: Integer): Boolean;
var
  Query: TFDQuery;
  qtdItens : integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                                            ');
    Query.SQL.Add('     coalesce(count(tb_orcamento_item.orci_produto), 0) as QTD_ITENS               ');
    Query.SQL.Add(' from tb_orcamento_item                                                            ');
    Query.SQL.Add(' where                                                                             ');
    Query.SQL.Add('     (tb_orcamento_item.orci_empresa = :orci_empresa)                              ');
    Query.SQL.Add('   and                                                                             ');
    Query.SQL.Add('     (tb_orcamento_item.orci_orcamento = :orci_orcamento)                          ');
    Query.SQL.Add('   and                                                                             ');
    Query.SQL.Add('     (tb_orcamento_item.orci_status <> ''C'')                                      ');
    Query.ParamByName('orci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('orci_orcamento').AsInteger := pOrcamento;
    Query.Open;

    if (Query.RecordCount > 0) then
    begin
      qtdItens := Query.FieldByName('QTD_ITENS').AsInteger;

      if (qtdItens > 0) then
        Result := False
      else
        Result := True;
    end
    else
      Result := False;

    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

Procedure CancelarOrcamentoTouch(pOrcamento: Integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                   ');
    Query.SQL.Add('     tb_orcamento_item.orci_orcamento,                    ');
    Query.SQL.Add('     tb_orcamento_item.orci_sequencial,                   ');
    Query.SQL.Add('     tb_orcamento_item.orci_produto,                      ');
    Query.SQL.Add('     tb_orcamento_item.orci_grade,                        ');
    Query.SQL.Add('     tb_orcamento_item.orci_qtde_estoque                  ');
    Query.SQL.Add(' from tb_orcamento_item                                   ');
    Query.SQL.Add('    left outer join tb_orcamento on (tb_orcamento_item.orci_empresa = tb_orcamento.orc_empresa) and (tb_orcamento_item.orci_orcamento = tb_orcamento.orc_id) ');
    Query.SQL.Add(' where                                                    ');
    Query.SQL.Add('     (tb_orcamento_item.orci_empresa = :orci_empresa)     ');
    Query.SQL.Add('   and                                                    ');
    Query.SQL.Add('     (tb_orcamento_item.orci_orcamento = :orci_orcamento) ');
    Query.SQL.Add('   and                                                    ');
    Query.SQL.Add('     (tb_orcamento.orc_status = ''D'')                    ');
    Query.ParamByName('orci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('orci_orcamento').AsInteger := pOrcamento;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      Query.First;
      while not(Query.Eof) do
      begin
        UClassOrcamento.MovimentarEstoqueItem('C',
                                              Query.FieldByName('ORCI_ORCAMENTO').AsInteger,
                                              Query.FieldByName('ORCI_SEQUENCIAL').AsInteger,
                                              Query.FieldByName('ORCI_PRODUTO').AsInteger,
                                              Query.FieldByName('ORCI_GRADE').AsInteger,
                                              Query.FieldByName('ORCI_QTDE_ESTOQUE').AsCurrency);
        Query.Next;
      end;
    end;

    // Altera Local do pedido
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_ORCAMENTO set                    ');
    Query.SQL.Add('   ORC_STATUS = ''C''                       ');
    Query.SQL.Add(' where (ORC_EMPRESA = :ORC_EMPRESA) and     ');
    Query.SQL.Add('       (ORC_ID = :ORC_ID)                   ');
    Query.ParamByName('orc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('orc_id').AsInteger := pOrcamento;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

//Delivery
procedure ProcurarTelefoneCadastro(pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMOrcamento.fdqryPESQUISA_DELIVERY.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMOrcamento.fdqryPESQUISA_DELIVERY);
  DMOrcamento.fdqryPESQUISA_DELIVERY.SQL.Clear;
  DMOrcamento.fdqryPESQUISA_DELIVERY.SQL.Add(SqlPadrao);
  DMOrcamento.fdqryPESQUISA_DELIVERY.SQL.Add(' where (tb_cliente.cli_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');

  if (pValor <> EmptyStr) then
  begin
    DMOrcamento.fdqryPESQUISA_DELIVERY.SQL.Add(' and ((tb_cliente.cli_telefone like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');
    DMOrcamento.fdqryPESQUISA_DELIVERY.SQL.Add(' or (tb_cliente.cli_celular like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+'))');
  end
  else
  if (DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsInteger > 0) then
    DMOrcamento.fdqryPESQUISA_DELIVERY.SQL.Add(' and (tb_cliente.cli_id = ' + QuotedStr(DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsString)  + ' )');

  DMOrcamento.fdqryPESQUISA_DELIVERY.SQL.Add(' order by tb_cliente.cli_id desc ');
  DMOrcamento.fdqryPESQUISA_DELIVERY.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sql.txt');
  DMOrcamento.fdqryPESQUISA_DELIVERY.Open();
end;

function SequencialOrdemDelivery(pDiaId: Integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select coalesce(tb_ecf_dia_iniciado.edi_sequencial, 0) + 1 sequencial   ');
    Query.SQL.Add(' from tb_ecf_dia_iniciado                                                ');
    Query.SQL.Add(' where                                                                   ');
    Query.SQL.Add('    (                                                                    ');
    Query.SQL.Add('       (tb_ecf_dia_iniciado.edi_empresa = :edi_empresa)                  ');
    Query.SQL.Add('    and                                                                  ');
    Query.SQL.Add('       (tb_ecf_dia_iniciado.edi_id = :edi_id)                            ');
    Query.SQL.Add('    )                                                                    ');
    Query.ParamByName('edi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('edi_id').AsInteger := pDiaId;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;

    //Altera sequencial do pedido no dia
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_ECF_DIA_INICIADO set             ');
    Query.SQL.Add('   EDI_SEQUENCIAL = :EDI_SEQUENCIAL         ');
    Query.SQL.Add(' where (EDI_EMPRESA = :EDI_EMPRESA) and     ');
    Query.SQL.Add('       (EDI_ID = :EDI_ID)                   ');
    Query.ParamByName('edi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('edi_id').AsInteger := pDiaId;
    Query.ParamByName('edi_sequencial').AsInteger := sequencial;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

//NFCe
procedure AlterarSelecaoItensNFCe(pOrcamento: Integer);
var
  Query: TFDQuery;
begin
  //Gravo o último valor do pedido
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' Update TB_ORCAMENTO_ITEM                       ');
    Query.SQL.Add('    set ORCI_IMPORTAR = ''S''                   ');
    Query.SQL.Add(' where (ORCI_EMPRESA = :ORCI_EMPRESA) and       ');
    Query.SQL.Add('       (ORCI_ORCAMENTO = :ORCI_ORCAMENTO)       ');
    Query.ParamByName('ORCI_EMPRESA').AsInteger    := TGlobal.GetInstance.EmpId;
    Query.ParamByName('ORCI_ORCAMENTO').AsInteger  := pOrcamento;
    Query.ExecSQL;
    Query.Close;
    if (DMOrcamento.fdtrnsOrcamento.Active) then
      DMOrcamento.fdtrnsOrcamento.Commit;
  finally
    FreeAndNil(Query);
  end;
end;

Procedure CancelarOrcamentoNFCe(pOrcamento: Integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                   ');
    Query.SQL.Add('     tb_orcamento_item.orci_orcamento,                    ');
    Query.SQL.Add('     tb_orcamento_item.orci_sequencial,                   ');
    Query.SQL.Add('     tb_orcamento_item.orci_produto,                      ');
    Query.SQL.Add('     tb_orcamento_item.orci_grade,                        ');
    Query.SQL.Add('     tb_orcamento_item.orci_qtde_estoque                  ');
    Query.SQL.Add(' from tb_orcamento_item                                   ');
    Query.SQL.Add('    left outer join tb_orcamento on (tb_orcamento_item.orci_empresa = tb_orcamento.orc_empresa) and (tb_orcamento_item.orci_orcamento = tb_orcamento.orc_id) ');
    Query.SQL.Add(' where                                                    ');
    Query.SQL.Add('     (tb_orcamento_item.orci_empresa = :orci_empresa)     ');
    Query.SQL.Add('   and                                                    ');
    Query.SQL.Add('     (tb_orcamento_item.orci_orcamento = :orci_orcamento) ');
    Query.ParamByName('orci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('orci_orcamento').AsInteger := pOrcamento;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      Query.First;
      while not(Query.Eof) do
      begin
        UClassOrcamento.MovimentarEstoqueItem('C',
                                              Query.FieldByName('ORCI_ORCAMENTO').AsInteger,
                                              Query.FieldByName('ORCI_SEQUENCIAL').AsInteger,
                                              Query.FieldByName('ORCI_PRODUTO').AsInteger,
                                              Query.FieldByName('ORCI_GRADE').AsInteger,
                                              Query.FieldByName('ORCI_QTDE_ESTOQUE').AsCurrency);
        Query.Next;
      end;
    end;

    // Altera Local do pedido
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_ORCAMENTO set                    ');
    Query.SQL.Add('   ORC_STATUS = ''C''                       ');
    Query.SQL.Add(' where (ORC_EMPRESA = :ORC_EMPRESA) and     ');
    Query.SQL.Add('       (ORC_ID = :ORC_ID)                   ');
    Query.ParamByName('orc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('orc_id').AsInteger := pOrcamento;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

// Caixa Destino
procedure MovimentarCaixa(pMoeda, pOrigem: string; pValor: Currency; pIdOrigem, pCaixa: Integer);
var
  ObjMovCaixa : TMovimentoCaixa;
  vDescMoeda: string;
begin
  if (pMoeda = 'DN') then
    vDescMoeda := 'DINHEIRO'
  else
  if (pMoeda = 'CC') then
    vDescMoeda := 'C CREDITO'
  else
  if (pMoeda = 'CD') then
    vDescMoeda := 'C DEBITO'
  else
  if (pMoeda = 'CH') then
    vDescMoeda := 'CHEQUE'
  else
  if (pMoeda = 'PX') then
    vDescMoeda := 'PIX';

  ObjMovCaixa := TMovimentoCaixa.Create;
  try
    // Alimentar Objeto para passar por parametro
    ObjMovCaixa.MovCaixa         := pCaixa;
    ObjMovCaixa.MovDtEmissao     := getDate;
    ObjMovCaixa.MovValor         := pValor;
    ObjMovCaixa.MovCompensado    := 'S';
    ObjMovCaixa.MovStatus        := 'P';
    ObjMovCaixa.MovDtCompensado  := getDate;
    ObjMovCaixa.MovDtAgendado    := getDate;
    ObjMovCaixa.MovUsuario       := TGlobal.GetInstance.UsuId;
    ObjMovCaixa.MovDtLancamento  := getNow;

    if pOrigem = 'S' then
    begin
      ObjMovCaixa.MovDebitoCredito := 'D';
      ObjMovCaixa.MovHistorico     := 'DEBITO REF ' +
                                      vDescMoeda +
                                      ' SUPRIMENTO: ' +
                                      IntToStr(pIdOrigem);
    end
    else
    if pOrigem = 'R' then
    begin
      ObjMovCaixa.MovDebitoCredito := 'C';
      ObjMovCaixa.MovHistorico     := 'CREDITO REF ' +
                                      vDescMoeda +
                                      ' SANGRIA: ' +
                                      IntToStr(pIdOrigem);
    end
    else
    if pOrigem = 'F' then
    begin
      ObjMovCaixa.MovDebitoCredito := 'D';
      ObjMovCaixa.MovHistorico     := 'DEBITO REF ' +
                                      vDescMoeda +
                                      ' ACERTO CAIXA: ' +
                                      IntToStr(pIdOrigem);
    end;

    ObjMovCaixa.MovObservacao    := EmptyStr;
    ObjMovCaixa.MovOrigem        := pOrigem;
    ObjMovCaixa.MovEspecieMoeda  := pMoeda;
    ObjMovCaixa.MovIdOrigem      := pIdOrigem;

    // Lançar movimentação conta bancária
    UClassMovimentoCaixa.IncluirMovimentacaoCaixa(ObjMovCaixa, DMOrcamento.fdtrnsOrcamento);
  finally
    FreeAndnil(ObjMovCaixa);
  end;
end;

function CalculaPermanenciaMesa(pHora: TDateTime): string;
var
  valor, horas, minutos, segundos : Integer;
begin
   Result := EmptyStr;
   valor := (SecondsBetween(Now,pHora));
   horas := valor div 3600;
   minutos := valor div 60 - horas * 60;
   segundos := (valor - (horas *3600 + minutos * 60))+1;
   Result := Format('%0.2d:%0.2d:%0.2d', [horas, minutos, segundos]);
end;

function VerificarSeOrcamentoTemPgto(pOrcamento: integer; pEspecieMoeda: string = ''): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Result := 0;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select count(*) as pQtde                                                ');
    Query.SQL.Add('from tb_orcamento_parcela                                               ');
    Query.SQL.Add('where                                                                   ');
    Query.SQL.Add('  (tb_orcamento_parcela.orcp_empresa = :orc_empresa) and                ');

    if (pEspecieMoeda <> EmptyStr) then
      Query.SQL.Add('  (tb_orcamento_parcela.orcp_especie_moeda = ''PZ'') and              ');

    Query.SQL.Add('  (tb_orcamento_parcela.orcp_orcamento = :orc_id)                     ');

    Query.ParamByName('orc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('orc_id').AsInteger := pOrcamento;
    Query.Open;
    Result := Query.FieldByName('pQtde').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

function VerificaSeDiaIniciado(): Boolean;
begin
  Result := FileExists(ExtractFilePath(Application.ExeName) + 'DiaIniciado.INI');
end;

procedure IncluirInicioDia(pECF: Integer);
var
  Query: TFDQuery;
  vDiaId: Integer;
begin
  Query := TFDQuery.Create(nil);
  vDiaId := TGlobal.GetInstance.proximoID('TB_ECF_DIA_INICIADO');
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' INSERT INTO TB_ECF_DIA_INICIADO (EDI_EMPRESA,             ');
    Query.SQL.Add('                                  EDI_ID,                  ');
    Query.SQL.Add('                                  EDI_ECF_ID,              ');
    Query.SQL.Add('                                  EDI_DATA_MOVIMENTO,      ');
    Query.SQL.Add('                                  EDI_FINALIZADO)          ');
    Query.SQL.Add('                        values  (:EDI_EMPRESA,             ');
    Query.SQL.Add('                                 :EDI_ID,                  ');
    Query.SQL.Add('                                 :EDI_ECF_ID,              ');
    Query.SQL.Add('                                 :EDI_DATA_MOVIMENTO,      ');
    Query.SQL.Add('                                 :EDI_FINALIZADO)          ');
    // Prencher Parametros
    Query.ParamByName('EDI_EMPRESA').AsInteger     := TGlobal.GetInstance.EmpId;
    Query.ParamByName('EDI_ID').AsInteger          := vDiaId;
    Query.ParamByName('EDI_ECF_ID').AsInteger      := pECF;
    Query.ParamByName('EDI_DATA_MOVIMENTO').AsDate := getNow;
    Query.ParamByName('EDI_FINALIZADO').AsString   := 'N';
    Query.ExecSQL;
    Query.Close;

    //Crio um arquivo para auxiliar a abertura do dia
    //pois, pode haver vários caixas
    //e sempre que fechar o caixa, preciso zerar o número do pedido
    // papão que pediu essa alteração
    UClassOrcamento.CriarArquivoInicioDia(vDiaId);
  finally
    FreeAndNil(Query);
  end;
end;

procedure FinalizaInicioDia(pDiaId: integer);
var
  Query: TFDQuery;
  CaminhoINI : String;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('update tb_ecf_dia_iniciado                                      ');
    Query.SQL.Add('   set edi_finalizado = :edi_status                             ');
    Query.SQL.Add('where                                                           ');
    Query.SQL.Add('   (                                                            ');
    Query.SQL.Add('      (tb_ecf_dia_iniciado.edi_empresa = :edi_empresa)          ');
    Query.SQL.Add('   and                                                          ');
    Query.SQL.Add('      (tb_ecf_dia_iniciado.edi_id = :edi_id)                    ');
    Query.SQL.Add('   )                                                            ');
    Query.ParamByName('edi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('edi_id').AsInteger     := pDiaId;
    Query.ParamByName('edi_status').AsString   := 'S';
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;

  CaminhoINI := ExtractFilePath(Application.ExeName) + 'DiaIniciado.INI';
  if FileExists(CaminhoINI) then
    DeleteFile(CaminhoINI);
end;

procedure CriarArquivoInicioDia(pDiaId: integer);
var
  ArquivoINI : TIniFile;
  CaminhoIni: string;
begin
  CaminhoIni := ExtractFilePath(Application.ExeName) + 'DiaIniciado.INI';
  ArquivoINI := TIniFile.Create(CaminhoINI);
  try
    try
      ArquivoINI.WriteInteger('CONFIGURADO', 'ID', pDiaId);
    finally
      ArquivoINI.Free;
    end;
  except
    on E:Exception do
    begin
   	  raise Exception.Create('Erro ao confgurar início do dia: ' + e.Message);
    end;
  end;
end;

function RetornarDiaIniciado(): integer;
var
  ArquivoINI : TIniFile;
  CaminhoINI : String;
  vDiaId: integer;
begin
  vDiaId := 0;
  CaminhoIni := ExtractFilePath(Application.ExeName) + 'DiaIniciado.INI';
  ArquivoINI := TIniFile.Create(caminhoINI);
  try
    vDiaId := ArquivoINI.ReadInteger('CONFIGURADO', 'ID', vDiaId);
    Result := vDiaId;
  finally
    ArquivoINI.Free;
  end;
end;

procedure AlterarSelecaoNFCe(pValor: string);
var
  registro: TBookmark;
  ParametroAbertura: TParametro;
begin
  if not(DMOrcamento.fdqryLISTA_ORCAMENTO.Active) then
    Exit;
  registro := DMOrcamento.fdqryLISTA_ORCAMENTO.GetBookmark;
  DMOrcamento.fdqryLISTA_ORCAMENTO.DisableControls;
  try
    DMOrcamento.fdqryLISTA_ORCAMENTO.First;
    while not(DMOrcamento.fdqryLISTA_ORCAMENTO.Eof) do
    begin
      if (pValor = 'S') then
      begin
        if ((DMOrcamento.fdqryLISTA_ORCAMENTONF_STATUS.AsString <> 'T') and
           (DMOrcamento.fdqryLISTA_ORCAMENTONF_STATUS.AsString <> 'I'))
        then
        begin
          DMOrcamento.fdqryLISTA_ORCAMENTO.Edit;
            DMOrcamento.fdqryLISTA_ORCAMENTOORC_SELECIONAR_NFCE.AsString := pValor;
          DMOrcamento.fdqryLISTA_ORCAMENTO.Post;
        end;

        if (DMOrcamento.fdqryLISTA_ORCAMENTOORC_STATUS.AsString = 'C') then
        begin
          DMOrcamento.fdqryLISTA_ORCAMENTO.Edit;
            DMOrcamento.fdqryLISTA_ORCAMENTOORC_SELECIONAR_NFCE.AsString := 'N';
          DMOrcamento.fdqryLISTA_ORCAMENTO.Post;
        end;

        if not(UClassOrcamento.VerificarSeOrcamentoTemPgto(DMOrcamento.fdqryLISTA_ORCAMENTOORC_ID.AsInteger) > 0) then
        begin
          if ((DMOrcamento.fdqryLISTA_ORCAMENTONF_STATUS.AsString <> 'D') and
             (DMOrcamento.fdqryLISTA_ORCAMENTONF_STATUS.AsString <> 'V'))
          then
          begin
            DMOrcamento.fdqryLISTA_ORCAMENTO.Edit;
              DMOrcamento.fdqryLISTA_ORCAMENTOORC_SELECIONAR_NFCE.AsString := 'N';
            DMOrcamento.fdqryLISTA_ORCAMENTO.Post;
          end;
        end;
      end
      else
      begin
        DMOrcamento.fdqryLISTA_ORCAMENTO.Edit;
          DMOrcamento.fdqryLISTA_ORCAMENTOORC_SELECIONAR_NFCE.AsString := 'N';
        DMOrcamento.fdqryLISTA_ORCAMENTO.Post;
      end;

      DMOrcamento.fdqryLISTA_ORCAMENTO.Next;
    end;
  finally
    if (registro <> nil) and (DMOrcamento.fdqryLISTA_ORCAMENTO.RecordCount > 0) then
    begin
      DMOrcamento.fdqryLISTA_ORCAMENTO.GotoBookmark(registro);
      DMOrcamento.fdqryLISTA_ORCAMENTO.FreeBookmark(registro);
    end;
    DMOrcamento.fdqryLISTA_ORCAMENTO.EnableControls;
  end;
end;

// Gerar Nota Fiscal
procedure CarregarConfiguracaoNFCe();
var
  vArquivoINI: TIniFile;
  vCaminhoINI: string;
  vNFCe, vSerieNFCe: Integer;
begin
  vCaminhoINI := ExtractFilePath(Application.ExeName) + 'ECF\' + TGlobal.GetInstance.EmpCnpj + '\ConfiguraNFCe.Ini';
  if not FileExists(vCaminhoINI) then
    Exit;
  vArquivoINI := TIniFile.Create(vCaminhoINI);
  try
    vNFCe := vArquivoINI.ReadInteger ('ECF', 'Ecf_ID', vNFCe);
    vSerieNFCe := vArquivoINI.ReadInteger ('NFCE', 'Serie', vSerieNFCe);
    UClassNotaFiscalEmitida.AbrirQueryConfigNFCe(vNFCe);
    if not(DMNFCe.fdqryTB_NFCeECF_ID.AsInteger > 0) then
    begin
      UClassNotaFiscalEmitida.FecharQueryConfigNFCe;
      Exit;
    end;
  finally
    FreeAndNil(vArquivoINI);
  end;
end;

function GerarNotaFiscal(pId, pNFCe, pSerie: integer; pAcaoNota: string = 'I'; pLote: string = ''): Integer;
var
  vAberturaNF, vAberturaPre: TParametro;
  vNatOp: TNaturezaOperacao;
  vCidade: TCidade;
begin
//  try
    //Abrir Query orcamento
    vAberturaPre.pInteger01 := pId;
    UClassOrcamento.AbrirQuery(vAberturaPre);

    // Incluir cabeçalho Nota fiscal
    vAberturaNF.pString01 := 'NFCE';
    vAberturaNF.pInteger01 := pNFCe;
    vAberturaNF.pInteger03 := pSerie;
    UClassNotaFiscalEmitida.IniciarCadastro(pAcaoNota, vAberturaNF);
    vAberturaNF.pInteger01 := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;

    Result := vAberturaNF.pInteger01;

    if (pAcaoNota = 'I') then
    begin
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString := '65';

      if (pNFCe = -1) then
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ORIGEM.AsString := 'NFCE'
      else
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ORIGEM.AsString := 'PRE-VENDA';

      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CNF.AsInteger := GerarCodigoDFe(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NUMERO.AsInteger);

      vNatOp := UClassNaturezaOperacao.RetornarDadosNatOp(TGlobal.GetInstance.EmpnCodNatOperNFCe);
      try
        if (vNatOp.NopId <= 0) then
          raise Exception.Create('Não foi encontrado Natureza de Operaação Padrão - VERIFIQUE!');

        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger := vNatOp.NopId;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ENTRADA_SAIDA.AsString      := vNatOp.NopTipo;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ALIQ_CRED_ICMS.AsCurrency   := vNatOp.NopAliqCreditoIcms;
      finally
        FreeAndNil(vNatOp);
      end;

      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger       := DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsInteger;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_DATA_SAIDA.AsDateTime   := getDate;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_DT_EMISSAO.AsDateTime   := getDate;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_PRE_VENDA.AsInteger     := DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_TIPO_FRETE.AsString     := '9';
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NUMERACAO.AsString      := DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsString;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ENTRADA_SAIDA.AsString  := 'S';
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_FINALIDADE.AsInteger    := 1;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE_AVULSO.AsString := DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE_AVULSO.AsString;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_TABELA_PRECO.AsInteger  := DMOrcamento.fdqryTB_ORCAMENTOORC_TABELA_PRECO.AsInteger;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VENDEDOR.AsInteger      := DMOrcamento.fdqryTB_ORCAMENTOORC_VENDEDOR.AsInteger;

      if not(DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE_CNPJ_CPF.AsString = Emptystr) then
      begin
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE_AVULSO.AsString := 'S';
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_AVULSO_CNPJ_CPF.AsString    := DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE_CNPJ_CPF.AsString;
      end;

      if (DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE_AVULSO.AsString = 'S') then
      begin
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_AVULSO_COD_CIDADE.AsString  := DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE_COD_CIDADE.AsString;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_AVULSO_RAZAO.AsString       := DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE_NOME.AsString;

        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_AVULSO_IE_CI.AsString       := DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE_IE_CI.AsString;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_AVULSO_ENDERECO.AsString    := DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE_ENDERECO.AsString;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_AVULSO_COMPLEMENTO.AsString := DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE_COMPLEMENTO.AsString;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_AVULSO_NUMERO.AsString      := DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE_NUMERO.AsString;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_AVULSO_BAIRRO.AsString      := DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE_BAIRRO.AsString;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_AVULSO_ESTADO.AsString      := DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE_ESTADO.AsString;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_AVULSO_CEP.AsString         := DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE_CEP.AsString;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_AVULSO_TELEFONE.AsString    := DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE_TEL.AsString;
      end;

      if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL.State in [dsEdit, dsInsert]) then
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL.Post;

      if (DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active) then
        DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Commit;
    end;

    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL.Edit;

    // Incluir Itens
    UClassOrcamento.GerarItensNotaFiscal(pNFCe, pID, pLote);
    UClassNotaFiscalEmitida.AtualizarQueryListaItens(vAberturaNF);
    UClassNotaFiscalEmitida.CalcularValorNotaFiscal('I');

    //Tirei dia 25/04/2024 pq o Ruan falou que não tem necessidade de validar
    //Avisei que ia dar merda, e ele falou que nas outras versões funcionava

    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NUMERO.AsInteger := UClassNotaFiscalEmitida.RetornaProximoNumeroNF(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString,
                                                                                                                DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_SERIE.AsInteger);

    // Jogar valor da venda no total a receber para gerar financeiro
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL_RECEBER.AsCurrency  := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsCurrency;

    UClassNotaFiscalEmitida.AtualizarQueryListaItens(vAberturaNF);

    UClassNotaFiscalEmitida.FinalizarCadastro('CON', 'I', 'PRE-VENDA');

    //Gravo o número da nota
    DMOrcamento.fdqryTB_ORCAMENTO.Edit;
      DMOrcamento.fdqryTB_ORCAMENTOORC_NOTA_FISCAL.AsInteger := vAberturaNF.pInteger01;
    DMOrcamento.fdqryTB_ORCAMENTO.Post;
//    UClassNotaFiscalEmitida.FinalizarCadastro('CON', 'E', 'PRE-VENDA');

    // Comitar e fechar Transação
    if (DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active) then
      DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Commit;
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
  DMOrcamento.fdqryTB_ORCAMENTO.Edit;
  DMOrcamento.fdqryTB_ORCAMENTOORC_NOTA_FISCAL.Clear;
  DMOrcamento.fdqryTB_ORCAMENTO.Post;
  // Coloca novamente em edição
  DMOrcamento.fdqryTB_ORCAMENTO.Edit;
end;

procedure GerarItensNotaFiscal(pNFCe: integer = 0; pID: Integer = 0; pLote: string = '');
var
  pAbertura: TParametro;
  pObjCliente: TCliente;
  pObjNCMTributacao: TNCMTributo;
  vProduto: TProduto;
  vTipoProd, vVaiAgrupar: string;
  Query: TFDQuery;
  vTemNumero: Integer;
begin
  vTemNumero := 0;
  // Limpar itens já lançados na nota atual
  UClassNotaFiscalEmitida.ExcluirNotaFiscalItem(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger);
  //   Abrir Query Nota Fiscal Item
  pAbertura.pInteger01 := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
  pAbertura.pInteger02 := 0;
  vTemNumero := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NUMERO.AsInteger;

  vVaiAgrupar := DMOrcamento.fdqryTB_ECFECF_ORDEM_IMPRESSAO.AsString;

  if (DMOrcamento.fdqryTB_ECFECF_HABILITAR_VENDA_AGRUPADA.AsString = 'S') then  //agrupado
  begin
    vVaiAgrupar := 'G';
    //UClassNotaFiscalEmitida.AbrirQueryConfigNFCe(DMOrcamento.fdqryTB_ECFECF_CODIGO_NFCE_VENDA_AGRUPADA.AsInteger);
    UClassNotaFiscalEmitida.CarregarConfiguracaoNFCe;
  end;

  // Abrir Query e percorrer importando os itens
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('  select                                                                                           ');

    if (DMOrcamento.fdqryTB_ECFECF_ORDEM_IMPRESSAO.AsString = 'G') then  //agrupado
    begin
      Query.SQL.Add('    (select first 1                                                                                ');
      Query.SQL.Add('         tb_orcamento_item_seq.orci_sequencial                                                     ');
      Query.SQL.Add('     from tb_orcamento_item tb_orcamento_item_seq                                                  ');
      Query.SQL.Add('     where                                                                                         ');
      Query.SQL.Add('           (tb_orcamento_item_seq.orci_empresa = :orci_empresa)                                    ');
      Query.SQL.Add('        and                                                                                        ');
      Query.SQL.Add('           (tb_orcamento_item_seq.orci_orcamento = :orci_orcamento)                                ');
      Query.SQL.Add('        and                                                                                        ');
      Query.SQL.Add('           (tb_orcamento_item_seq.orci_produto = tb_orcamento_item.orci_produto)                   ');

      if not(pNFCe = -1) then
      begin
        Query.SQL.Add('       and                                                                                       ');
        Query.SQL.Add('           (tb_orcamento_item_seq.orci_selecionado = ''S'')                                      ');
      end
      else
      begin
        Query.SQL.Add('       and                                                                                       ');
        Query.SQL.Add('           (coalesce(tb_orcamento_item_seq.orci_importar, ''N'') = ''S'')                        ');
      end;

      Query.SQL.Add('     order by tb_orcamento_item_seq.orci_sequencial) as sequencia,                                 ');
    end
    else
      Query.SQL.Add('     (tb_orcamento_item.orci_sequencial) as sequencia,                                           ');

    Query.SQL.Add('     tb_orcamento_item.orci_unidade,                                                               ');
    Query.SQL.Add('     tb_produto.prd_ncm,                                                                           ');
    Query.SQL.Add('     tb_produto.prd_descricao,                                                                     ');
    Query.SQL.Add('     avg(tb_produto.prd_preco_custo) as prd_preco_custo,                                           ');
    Query.SQL.Add('     tb_orcamento_item.orci_produto,                                                               ');
    Query.SQL.Add('     tb_orcamento_item.orci_produto_digitado,                                                      ');
    Query.SQL.Add('     tb_orcamento_item.orci_status,                                                                ');
    Query.SQL.Add('     tb_orcamento_item.orci_grade,                                                                 ');
    Query.SQL.Add('     sum(tb_orcamento_item.orci_quantidade) as orci_quantidade,                                    ');
    Query.SQL.Add('     sum(tb_orcamento_item.orci_valor_total) as orci_valor_total,                                  ');
    Query.SQL.Add('     sum(tb_orcamento_item.orci_sub_total) as orci_sub_total,                                      ');
    Query.SQL.Add('     tb_orcamento_item.orci_fator_conversao,                                                       ');
    Query.SQL.Add('     tb_orcamento_item.orci_qtde_conversao,                                                        ');
    Query.SQL.Add('     tb_orcamento_item.orci_valor_unitario,                                                        ');
    Query.SQL.Add('     sum(coalesce(tb_orcamento_item.orci_acrescimo_rateado, 0)) as orci_acrescimo_rateado,         ');
    Query.SQL.Add('     sum(coalesce(tb_orcamento_item.orci_desconto_rateado, 0)) as orci_desconto_rateado,           ');
    Query.SQL.Add('     tb_orcamento_item.orci_valor_desconto,                                                        ');
    Query.SQL.Add('     tb_orcamento_item.orci_valor_acrescimo,                                                       ');
    Query.SQL.Add('     tb_produto_tributo.prdt_empresa,                                                              ');
    Query.SQL.Add('     tb_produto_tributo.prdt_produto,                                                              ');
    Query.SQL.Add('     tb_produto_tributo.prdt_tipo_produto,                                                         ');
    Query.SQL.Add('     tb_produto_tributo.prdt_icms_cst,                                                             ');
    Query.SQL.Add('     tb_produto_tributo.prdt_icms_aliq,                                                            ');
    Query.SQL.Add('     tb_produto_tributo.prdt_icms_mod_bc,                                                          ');
    Query.SQL.Add('     tb_produto_tributo.prdt_icms_st_mod_bc,                                                       ');
    Query.SQL.Add('     tb_produto_tributo.prdt_icms_st_aliq,                                                         ');
    Query.SQL.Add('     tb_produto_tributo.prdt_icms_st_red_bc,                                                       ');
    Query.SQL.Add('     tb_produto_tributo.prdt_icms_red_bc,                                                          ');
    Query.SQL.Add('     tb_produto_tributo.prdt_ipi_cst,                                                              ');
    Query.SQL.Add('     tb_produto_tributo.prdt_ipi_aliq,                                                             ');
    Query.SQL.Add('     tb_produto_tributo.prdt_pis_cst_sai,                                                          ');
    Query.SQL.Add('     tb_produto_tributo.prdt_pis_nat,                                                              ');
    Query.SQL.Add('     tb_produto_tributo.prdt_pis_aliq_sai,                                                         ');
    Query.SQL.Add('     tb_produto_tributo.prdt_pis_cst_ent,                                                          ');
    Query.SQL.Add('     tb_produto_tributo.prdt_pis_aliq_ent,                                                         ');
    Query.SQL.Add('     tb_produto_tributo.prdt_confins_cst_sai,                                                      ');
    Query.SQL.Add('     tb_produto_tributo.prdt_confins_nat,                                                          ');
    Query.SQL.Add('     tb_produto_tributo.prdt_confins_aliq_sai,                                                     ');
    Query.SQL.Add('     tb_produto_tributo.prdt_confins_cst_ent,                                                      ');
    Query.SQL.Add('     tb_produto_tributo.prdt_confins_aliq_ent,                                                     ');
    Query.SQL.Add('     tb_produto_tributo.prdt_icms_origem,                                                          ');
    Query.SQL.Add('     tb_produto_tributo.prdt_icms_csosn,                                                           ');
    Query.SQL.Add('     tb_produto_tributo.prdt_icms_mva,                                                             ');
    Query.SQL.Add('     tb_produto_tributo.prdt_icms_aliq_cred                                                        ');
    Query.SQL.Add(' from tb_orcamento_item                                                                            ');
    Query.SQL.Add('    left outer join tb_produto on (tb_orcamento_item.orci_empresa = tb_produto.prd_empresa) and (tb_orcamento_item.orci_produto = tb_produto.prd_id) ');
    Query.SQL.Add('    left outer join tb_produto_tributo on (tb_produto.prd_empresa = tb_produto_tributo.prdt_empresa) and (tb_produto.prd_id = tb_produto_tributo.prdt_produto) ');
    Query.SQL.Add('    left outer join tb_prod_grupo on (tb_produto.prd_empresa = tb_prod_grupo.pgru_empresa) and (tb_produto.prd_grupo = tb_prod_grupo.pgru_id) ');
    Query.SQL.Add(' where                                                                                             ');
    Query.SQL.Add('       (tb_orcamento_item.orci_empresa = :orci_empresa)                                            ');
    Query.SQL.Add('    and                                                                                            ');
    Query.SQL.Add('       (tb_orcamento_item.orci_orcamento = :orci_orcamento)                                        ');

    if (pLote = 'LOTE') then
    begin
      if (DMOrcamento.fdqryTB_ECFECF_HABILITAR_VENDA_AGRUPADA.AsString = 'S') then  //Aqui eu vejo se vai poder exportar pra o NFC-e
      begin
        if not(UClassOrcamento.VerificarSeOrcamentoSeVaiEmitirFinaliza(pID) > 0) then
        begin
          Query.SQL.Add('    and                                                                                            ');
          Query.SQL.Add('       (coalesce(tb_prod_grupo.pgru_exportar, ''S'') = ''S'')                                      ');
        end;
      end;
    end;

    if not(pNFCe = -1) then
    begin
      Query.SQL.Add('    and                                                                                          ');
      Query.SQL.Add('       (coalesce(tb_orcamento_item.orci_selecionado, ''S'') = ''S'')                             ');
    end
    else
    begin
      Query.SQL.Add('       and                                                                                       ');
      Query.SQL.Add('           (coalesce(tb_orcamento_item.orci_importar, ''N'') = ''S'')                            ');
    end;

    Query.SQL.Add('  group by                                                                                         ');
    Query.SQL.Add('         sequencia,                                                                                ');
    Query.SQL.Add('         tb_orcamento_item.orci_unidade,                                                           ');
    Query.SQL.Add('         tb_produto.prd_ncm,                                                                       ');
    Query.SQL.Add('         tb_produto.prd_descricao,                                                                 ');
    Query.SQL.Add('         tb_orcamento_item.orci_produto,                                                           ');
    Query.SQL.Add('         tb_orcamento_item.orci_produto_digitado,                                                  ');
    Query.SQL.Add('         tb_orcamento_item.orci_status,                                                            ');
    Query.SQL.Add('         tb_orcamento_item.orci_grade,                                                             ');
    Query.SQL.Add('         tb_orcamento_item.orci_valor_unitario,                                                    ');
    Query.SQL.Add('         tb_orcamento_item.orci_fator_conversao,                                                   ');
    Query.SQL.Add('         tb_orcamento_item.orci_qtde_conversao,                                                    ');
    Query.SQL.Add('         tb_orcamento_item.orci_valor_desconto,                                                    ');
    Query.SQL.Add('         tb_orcamento_item.orci_valor_acrescimo,                                                   ');
    Query.SQL.Add('         tb_orcamento_item.orci_selecionado,                                                       ');
    Query.SQL.Add('         tb_produto_tributo.prdt_empresa,                                                          ');
    Query.SQL.Add('         tb_produto_tributo.prdt_produto,                                                          ');
    Query.SQL.Add('         tb_produto_tributo.prdt_tipo_produto,                                                     ');
    Query.SQL.Add('         tb_produto_tributo.prdt_icms_cst,                                                         ');
    Query.SQL.Add('         tb_produto_tributo.prdt_icms_aliq,                                                        ');
    Query.SQL.Add('         tb_produto_tributo.prdt_icms_mod_bc,                                                      ');
    Query.SQL.Add('         tb_produto_tributo.prdt_icms_st_mod_bc,                                                   ');
    Query.SQL.Add('         tb_produto_tributo.prdt_icms_st_aliq,                                                     ');
    Query.SQL.Add('         tb_produto_tributo.prdt_icms_st_red_bc,                                                   ');
    Query.SQL.Add('         tb_produto_tributo.prdt_icms_red_bc,                                                      ');
    Query.SQL.Add('         tb_produto_tributo.prdt_ipi_cst,                                                          ');
    Query.SQL.Add('         tb_produto_tributo.prdt_ipi_aliq,                                                         ');
    Query.SQL.Add('         tb_produto_tributo.prdt_pis_cst_sai,                                                      ');
    Query.SQL.Add('         tb_produto_tributo.prdt_pis_nat,                                                          ');
    Query.SQL.Add('         tb_produto_tributo.prdt_pis_aliq_sai,                                                     ');
    Query.SQL.Add('         tb_produto_tributo.prdt_pis_cst_ent,                                                      ');
    Query.SQL.Add('         tb_produto_tributo.prdt_pis_aliq_ent,                                                     ');
    Query.SQL.Add('         tb_produto_tributo.prdt_confins_cst_sai,                                                  ');
    Query.SQL.Add('         tb_produto_tributo.prdt_confins_nat,                                                      ');
    Query.SQL.Add('         tb_produto_tributo.prdt_confins_aliq_sai,                                                 ');
    Query.SQL.Add('         tb_produto_tributo.prdt_confins_cst_ent,                                                  ');
    Query.SQL.Add('         tb_produto_tributo.prdt_confins_aliq_ent,                                                 ');
    Query.SQL.Add('         tb_produto_tributo.prdt_icms_origem,                                                      ');
    Query.SQL.Add('         tb_produto_tributo.prdt_icms_csosn,                                                       ');
    Query.SQL.Add('         tb_produto_tributo.prdt_icms_mva,                                                         ');
    Query.SQL.Add('         tb_produto_tributo.prdt_icms_aliq_cred                                                    ');
    Query.SQL.Add('  order by sequencia                                                                               ');
    Query.ParamByName('orci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('orci_orcamento').AsInteger := DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger;
    Query.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqlorcsel.txt');
    Query.Open();
    Query.First;
    try
      while not(Query.Eof) do
      begin
        // Testando NCM
        if (Query.FieldByName('prdt_icms_csosn').AsString = EmptyStr) and ((TGlobal.GetInstance.EmpCrt = 1) or (TGlobal.GetInstance.EmpCrt = 4)) then
          raise Exception.Create('Produto: ' + Query.FieldByName('orci_produto').AsString + ' - ' + Query.FieldByName('prd_descricao').AsString + sLineBreak +
                                 'não possui CSOSN cadastrada.');

        if (DMOrcamento.fdqryTB_ECFECF_HABILITAR_VENDA_AGRUPADA.AsString = 'S') then  //agrupado
        begin
          vProduto := UClassProduto.RetornarDadosProduto(Query.FieldByName('orci_produto').AsInteger,
                                                         0,
                                                         EmptyStr,
                                                         True);
          //vejo se vai vender negativo
          if ((DMNFCe.fdqryTB_NFCeECF_VENDER_ESTOQUE_NEGATIVO.AsString = 'N') and (vProduto.PrdControlaEstoque <> 'N')) then
          begin
            if ((vProduto.PrdEstoque - Query.FieldByName('orci_quantidade').AsFloat) < 0) then //Se o estoque ficar negativo pula o item
              continue;
          end;
        end
        else
          vProduto := UClassProduto.RetornarDadosProduto(Query.FieldByName('orci_produto').AsInteger);

        try
          // Inserir Nota Fiscal Item
          UClassNotaFiscalEmitida.IniciarCadastroItem('I', pAbertura);

            DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO.AsInteger         := Query.FieldByName('orci_produto').AsInteger;
            DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_DESCRICAO.AsString        := Query.FieldByName('prd_descricao').AsString;
            DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_QUANTIDADE.AsFloat        := Query.FieldByName('orci_quantidade').AsFloat;
            DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_UNITARIO.AsFloat    := (Query.FieldByName('orci_sub_total').AsFloat / Query.FieldByName('orci_quantidade').AsFloat);
            DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FATOR_CONVERSAO.AsString  := Query.FieldByName('orci_fator_conversao').AsString;
            DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_CONVERSAO.AsFloat    := Query.FieldByName('orci_qtde_conversao').AsFloat;
            DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CUSTO.AsFloat             := Query.FieldByName('prd_preco_custo').AsFloat;
            DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_STATUS.AsString           := Query.FieldByName('orci_status').AsString;
            DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO_DIGITADO.AsString := Query.FieldByName('orci_produto_digitado').AsString;

            // Apenas desconto rateado
            if (DMNFCe.fdqryTB_NFCeECF_DESCONTO_NFCE.AsString <> 'S') then
            begin
              DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESCONTO.AsFloat    := Query.FieldByName('orci_valor_desconto').AsFloat +
                                                                                           Query.FieldByName('orci_desconto_rateado').AsFloat;

              DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESPESAS.AsFloat    := Query.FieldByName('orci_valor_acrescimo').AsFloat +
                                                                                           Query.FieldByName('orci_acrescimo_rateado').AsFloat;
            end;

            if (Query.FieldByName('orci_unidade').AsString <> EmptyStr) then
              DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_UNIDADE.AsString        := Query.FieldByName('orci_unidade').AsString;

            DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_TIPO_PRODUTO.AsString     := Query.FieldByName('prdt_tipo_produto').AsString;

            if (Query.FieldByName('prd_ncm').AsString <> EmptyStr) then
              DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_NCM.AsString           := Query.FieldByName('prd_ncm').AsString;

            // Tributação Produto
            UClassNotaFiscalEmitida.CarregarTributacao('I', vProduto);

            UClassNotaFiscalEmitida.CalcularValorNotaFiscalItem('I');

          UClassNotaFiscalEmitida.FinalizarCadastroItem('CON', 'I');

        finally
          FreeAndNil(vProduto);
        end;

        Query.Next;
      end;
    except
      on E : Exception do
      begin
        if not(vTemNumero > 0) Then
          ExcluirNotaFiscal(pAbertura.pInteger01);
        raise Exception.Create('Erro ao carregar Tributação produto: ' + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO.AsString + sLineBreak + e.Message);
      end;
    end;
  finally
    Query.Close;
    FreeAndNil(Query);
  end;
end;

function RetornarIdPreVenda(pNumero, pSerie: integer): integer;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBase.fdtrnsBase;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select first 1                                              ');
    Query.SQL.Add('    tb_nota_fiscal.nf_pre_venda                              ');
    Query.SQL.Add(' from tb_nota_fiscal                                         ');
    Query.SQL.Add(' where                                                       ');
    Query.SQL.Add('   (                                                         ');
    Query.SQL.Add('      (tb_nota_fiscal.nf_empresa = :nf_empresa)              ');
    Query.SQL.Add('   and                                                       ');
    Query.SQL.Add('      (tb_nota_fiscal.nf_serie = :nf_serie)                  ');
    Query.SQL.Add('   and                                                       ');
    Query.SQL.Add('      (tb_nota_fiscal.nf_numero = :nf_numero)                ');
    Query.SQL.Add('   )                                                         ');
    Query.SQL.Add('   order by tb_nota_fiscal.nf_id desc                        ');
    Query.ParamByName('nf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nf_numero').AsInteger := pNumero;
    Query.ParamByName('nf_serie').AsInteger := pSerie;
    Query.Open();
    if (Query.RecordCount > 0) then
      Result := Query.FieldByName('nf_pre_venda').AsInteger
    else
      Result := 0;
  finally
    FreeAndNil(Query);
  end;
end;

function RetornaStatusUltimaPreVenda(pEcf: integer): string;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBase.fdtrnsBase;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select first 1                                             ');
    Query.SQL.Add('    tb_orcamento.orc_status                                 ');
    Query.SQL.Add(' from tb_orcamento                                          ');
    Query.SQL.Add(' where                                                      ');
    Query.SQL.Add('   (                                                        ');
    Query.SQL.Add('      (tb_orcamento.orc_empresa = :orc_empresa)             ');
    Query.SQL.Add('   and                                                      ');
    Query.SQL.Add('      (tb_orcamento.orc_ecf = :orc_ecf)                     ');
    Query.SQL.Add('   )                                                        ');
    Query.SQL.Add('   order by tb_orcamento.orc_id desc                        ');
    Query.ParamByName('orc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('orc_ecf').AsInteger := pEcf;
    Query.Open();
    if (Query.RecordCount > 0) then
      Result := Query.FieldByName('orc_status').AsString
    else
      Result := EmptyStr;
  finally
    FreeAndNil(Query);
  end;
end;

function RetornaStatusPreVenda(pId: integer): string;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBase.fdtrnsBase;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                     ');
    Query.SQL.Add('    tb_orcamento.orc_status                                 ');
    Query.SQL.Add(' from tb_orcamento                                          ');
    Query.SQL.Add(' where                                                      ');
    Query.SQL.Add('   (                                                        ');
    Query.SQL.Add('      (tb_orcamento.orc_empresa = :orc_empresa)             ');
    Query.SQL.Add('   and                                                      ');
    Query.SQL.Add('      (tb_orcamento.orc_id = :orc_id)                       ');
    Query.SQL.Add('   )                                                        ');
    Query.SQL.Add('   order by tb_orcamento.orc_id desc                        ');
    Query.ParamByName('orc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('orc_id').AsInteger := pId;
    Query.Open();
    if (Query.RecordCount > 0) then
      Result := Query.FieldByName('orc_status').AsString
    else
      Result := EmptyStr;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AtualizarNFCeVersao80();
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBase.fdtrnsBase;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update tb_nota_fiscal                                                             ');
    Query.SQL.Add('   set tb_nota_fiscal.nf_pre_venda = (select tb_pedido_venda.pev_id_origem         ');
    Query.SQL.Add('               from tb_pedido_venda                                                ');
    Query.SQL.Add('               where                                                               ');
    Query.SQL.Add('                   (tb_pedido_venda.pev_empresa = tb_nota_fiscal.nf_empresa)       ');
    Query.SQL.Add('                 and                                                               ');
    Query.SQL.Add('                   (tb_pedido_venda.pev_id = tb_nota_fiscal.nf_pedido_venda)       ');
    Query.SQL.Add('                 and                                                               ');
    Query.SQL.Add('                   (tb_pedido_venda.pev_origem = ''NFCE''))                        ');
    Query.SQL.Add('where (tb_nota_fiscal.nf_empresa = :nf_empresa) and                                ');
    Query.SQL.Add('      (exists (select tb_pedido_venda.pev_id_origem                                ');
    Query.SQL.Add('               from tb_pedido_venda                                                ');
    Query.SQL.Add('               where                                                               ');
    Query.SQL.Add('                   (tb_pedido_venda.pev_empresa = tb_nota_fiscal.nf_empresa)       ');
    Query.SQL.Add('                 and                                                               ');
    Query.SQL.Add('                   (tb_pedido_venda.pev_id = tb_nota_fiscal.nf_pedido_venda)       ');
    Query.SQL.Add('                 and                                                               ');
    Query.SQL.Add('                   (tb_pedido_venda.pev_origem = ''NFCE'')                         ');
    Query.SQL.Add('      ))                                                                           ');
    Query.ParamByName('nf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

function RetornaStatusUltimaNFCe(pNFCe: integer): string;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBase.fdtrnsBase;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                     ');
    Query.SQL.Add('    tb_nota_fiscal.nf_status                                ');
    Query.SQL.Add(' from tb_nota_fiscal                                        ');
    Query.SQL.Add(' where                                                      ');
    Query.SQL.Add('   (                                                        ');
    Query.SQL.Add('      (tb_nota_fiscal.nf_empresa = :nf_empresa)            ');
    Query.SQL.Add('   and                                                      ');
    Query.SQL.Add('      (tb_nota_fiscal.nf_id = :nf_id)                       ');
    Query.SQL.Add('   )                                                        ');
    Query.ParamByName('nf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nf_id').AsInteger := pNFCe;
    Query.Open();
    if (Query.RecordCount > 0) then
      Result := Query.FieldByName('nf_status').AsString
    else
      Result := EmptyStr;
  finally
    FreeAndNil(Query);
  end;
end;

function RetornaTipoEmissaoUltimaNFCe(pNFCe: integer): string;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBase.fdtrnsBase;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                     ');
    Query.SQL.Add('    tb_nota_fiscal_nfe.nfe_forma_emissao                    ');
    Query.SQL.Add(' from tb_nota_fiscal                                        ');
    Query.SQL.Add(' left outer join tb_nota_fiscal_nfe on (tb_nota_fiscal.nf_empresa = tb_nota_fiscal_nfe.nfe_empresa) and (tb_nota_fiscal.nf_id = tb_nota_fiscal_nfe.nfe_notafiscal) ');
    Query.SQL.Add(' where                                                      ');
    Query.SQL.Add('   (                                                        ');
    Query.SQL.Add('      (tb_nota_fiscal.nf_empresa = :nf_empresa)            ');
    Query.SQL.Add('   and                                                      ');
    Query.SQL.Add('      (tb_nota_fiscal.nf_id = :nf_id)                       ');
    Query.SQL.Add('   )                                                        ');
    Query.ParamByName('nf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nf_id').AsInteger := pNFCe;
    Query.Open();
    if (Query.RecordCount > 0) then
      Result := Query.FieldByName('nfe_forma_emissao').AsString
    else
      Result := EmptyStr;
  finally
    FreeAndNil(Query);
  end;
end;

function VerificarSeTemItemNaNFCe(pNFCe, pSerie: integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Result := 0;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select count(*) as pQtde                                                ');
    Query.SQL.Add('from tb_nota_fiscal_item                                                ');
    Query.SQL.Add('where                                                                   ');
    Query.SQL.Add('    (tb_nota_fiscal_item.nfi_empresa = :nfi_empresa)                    ');
    Query.SQL.Add('  and                                                                   ');
    Query.SQL.Add('    (tb_nota_fiscal_item.nfi_nota_fiscal = :nf_numero)                  ');
    Query.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nf_numero').AsInteger := pNFCe;
    Query.Open;
    Result := Query.FieldByName('pQtde').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

function RetornaDescontoPreVendaCapa(pPreVenda: integer): Currency;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Result := 0;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' select                                                                              ');
    Query.SQL.Add('   sum(coalesce(tb_orcamento_item.orci_desconto_rateado, 0)) as orci_tot_reteado     ');
    Query.SQL.Add(' from tb_orcamento_item                                                              ');
    Query.SQL.Add(' where                                                                               ');
    Query.SQL.Add('      (tb_orcamento_item.orci_empresa = :orci_empresa)                               ');
    Query.SQL.Add('    and                                                                              ');
    Query.SQL.Add('      (tb_orcamento_item.orci_orcamento = :orci_orcamento)                           ');

    Query.ParamByName('orci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('orci_orcamento').AsInteger := pPreVenda;

    Query.Open;
    Result := Query.FieldByName('orci_tot_reteado').AsCurrency;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AbrirQueryNFCeDuplicada(pSerie, pVendaInicial, pVendafinal: Integer; pDataIncial, pDataFinal: TDate);
begin
  DMOrcamento.fdqryNFCE_DUPLICADO.Close;
  DMOrcamento.fdqryNFCE_DUPLICADO.SQL.Clear;
  DMOrcamento.fdqryNFCE_DUPLICADO.SQL.Add(' select                                                                   ');
  DMOrcamento.fdqryNFCE_DUPLICADO.SQL.Add('   (select count(*)                                                       ');
  DMOrcamento.fdqryNFCE_DUPLICADO.SQL.Add('    from tb_nota_fiscal tb_nota                                           ');
  DMOrcamento.fdqryNFCE_DUPLICADO.SQL.Add('    where                                                                 ');
  DMOrcamento.fdqryNFCE_DUPLICADO.SQL.Add('      (tb_nota.nf_empresa = tb_nota_fiscal.nf_empresa)                    ');
  DMOrcamento.fdqryNFCE_DUPLICADO.SQL.Add('    and                                                                   ');
  DMOrcamento.fdqryNFCE_DUPLICADO.SQL.Add('      (tb_nota.nf_pre_venda = tb_nota_fiscal.nf_pre_venda)),              ');
  DMOrcamento.fdqryNFCE_DUPLICADO.SQL.Add('   tb_nota_fiscal.nf_id,                                                  ');
  DMOrcamento.fdqryNFCE_DUPLICADO.SQL.Add('   tb_nota_fiscal.nf_dt_emissao,                                          ');
  DMOrcamento.fdqryNFCE_DUPLICADO.SQL.Add('   tb_nota_fiscal.nf_data_saida,                                          ');
  DMOrcamento.fdqryNFCE_DUPLICADO.SQL.Add('   tb_nota_fiscal.nf_numero,                                              ');
  DMOrcamento.fdqryNFCE_DUPLICADO.SQL.Add('   tb_nota_fiscal.nf_serie,                                               ');
  DMOrcamento.fdqryNFCE_DUPLICADO.SQL.Add('   tb_nota_fiscal.nf_pre_venda                                            ');
  DMOrcamento.fdqryNFCE_DUPLICADO.SQL.Add(' from tb_nota_fiscal                                                      ');
  DMOrcamento.fdqryNFCE_DUPLICADO.SQL.Add(' where                                                                    ');

  DMOrcamento.fdqryNFCE_DUPLICADO.SQL.Add('    (tb_nota_fiscal.nf_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )  ');

  DMOrcamento.fdqryNFCE_DUPLICADO.SQL.Add(' and                                                                      ');
  DMOrcamento.fdqryNFCE_DUPLICADO.SQL.Add('    (tb_nota_fiscal.nf_modelo = ''65'')                                   ');

  if (pDataFinal  >= pDataIncial) and (pDataFinal > 0) then
  begin
    DMOrcamento.fdqryNFCE_DUPLICADO.SQL.Add(' and                                                                      ');
    DMOrcamento.fdqryNFCE_DUPLICADO.SQL.Add('    (tb_nota_fiscal.nf_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataIncial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );
  end;

  DMOrcamento.fdqryNFCE_DUPLICADO.SQL.Add(' and                                                                      ');
  DMOrcamento.fdqryNFCE_DUPLICADO.SQL.Add('    (coalesce(tb_nota_fiscal.nf_pre_venda, 0) > 0)                        ');

  if (pVendafinal  >= pVendaInicial) and (pVendaInicial > 0) then
  begin
    DMOrcamento.fdqryNFCE_DUPLICADO.SQL.Add(' and                                                                      ');
    DMOrcamento.fdqryNFCE_DUPLICADO.SQL.Add('    (coalesce(tb_nota_fiscal.nf_pre_venda, 0) between ' + QuotedStr(IntToStr(pVendaInicial)) + ' and ' + QuotedStr(IntToStr(pVendafinal)) + ')' );
  end;

  DMOrcamento.fdqryNFCE_DUPLICADO.SQL.Add(' and                                                                      ');
  DMOrcamento.fdqryNFCE_DUPLICADO.SQL.Add('    (tb_nota_fiscal.nf_status = ''D'')                                    ');

  DMOrcamento.fdqryNFCE_DUPLICADO.SQL.Add(' and                                                                      ');
  DMOrcamento.fdqryNFCE_DUPLICADO.SQL.Add('   (select count(*)                                                       ');
  DMOrcamento.fdqryNFCE_DUPLICADO.SQL.Add('    from tb_nota_fiscal tb_nota                                           ');
  DMOrcamento.fdqryNFCE_DUPLICADO.SQL.Add('    where                                                                 ');
  DMOrcamento.fdqryNFCE_DUPLICADO.SQL.Add('      (tb_nota.nf_empresa = tb_nota_fiscal.nf_empresa)                    ');
  DMOrcamento.fdqryNFCE_DUPLICADO.SQL.Add('    and                                                                   ');
  DMOrcamento.fdqryNFCE_DUPLICADO.SQL.Add('      (tb_nota.nf_pre_venda = tb_nota_fiscal.nf_pre_venda)) > 1           ');

  DMOrcamento.fdqryNFCE_DUPLICADO.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqlnfceduplicados.txt');

  DMOrcamento.fdqryNFCE_DUPLICADO.Open;
end;

function RetornaQtdeSelecionado(): Integer;
var
  vQtdeSel: Integer;
  registro: TBookmark;
begin
  Result := 0;
  vQtdeSel := 0;

  registro := DMOrcamento.fdqryLISTA_ORCAMENTO.GetBookmark;
  DMOrcamento.fdqryLISTA_ORCAMENTO.DisableControls;
  try
    DMOrcamento.fdqryLISTA_ORCAMENTO.First;
    while not(DMOrcamento.fdqryLISTA_ORCAMENTO.Eof) do
    begin
      if (DMOrcamento.fdqryLISTA_ORCAMENTOORC_SELECIONAR_NFCE.AsString = 'S') then
        vQtdeSel := vQtdeSel + 1;

      DMOrcamento.fdqryLISTA_ORCAMENTO.Next;
    end;
  finally
    Result := vQtdeSel;
    if (Registro <> nil) and (DMOrcamento.fdqryLISTA_ORCAMENTO.RecordCount > 0) then
    begin
      DMOrcamento.fdqryLISTA_ORCAMENTO.GotoBookmark(Registro);
      DMOrcamento.fdqryLISTA_ORCAMENTO.FreeBookmark(Registro);
    end;
    DMOrcamento.fdqryLISTA_ORCAMENTO.EnableControls;
  end;
end;

function BuscaDadosComanda(pComanda: Integer; pStatus: string): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select first 1                                 ');
    Query.SQL.Add('     tb_orcamento.orc_id,                       ');
    Query.SQL.Add('     tb_orcamento.orc_status                    ');
    Query.SQL.Add(' from tb_orcamento                              ');
    Query.SQL.Add(' where                                          ');
    Query.SQL.Add('     (tb_orcamento.orc_empresa = :orc_empresa)  ');
    Query.SQL.Add('   and                                          ');
    Query.SQL.Add('     (tb_orcamento.orc_comanda = :orc_comanda)  ');
    Query.SQL.Add('   and                                          ');
    Query.SQL.Add('     (tb_orcamento.orc_status <> ''C'')        ');

    if (pStatus = 'D') then
    begin
      Query.SQL.Add('   and                                          ');
      Query.SQL.Add('     ((tb_orcamento.orc_status = ''D'')         ');
      Query.SQL.Add('   or                                           ');
      Query.SQL.Add('     (tb_orcamento.orc_status = ''S''))         ');
    end;

//    if (pStatus = 'F') then
//    begin
//      Query.SQL.Add('   and                                          ');
//      Query.SQL.Add('     (tb_orcamento.orc_status = ''F'')          ');
//    end;

    Query.SQL.Add(' order by tb_orcamento.orc_id desc              ');
    Query.ParamByName('orc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('orc_comanda').AsInteger := pComanda;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      if (Query.FieldByName('orc_status').AsString <> 'I') then
        Result := Query.FieldByName('orc_id').AsInteger
      else
        Result := 0;
    end
    else
      Result := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

//Importação pre-venda
procedure AbrirQueryPesquisaOrcamento(pOrcamento: Integer);
begin
  DMOrcamento.fdqryPESQUISA_ORCAMENTO.Close;
  DMOrcamento.fdqryPESQUISA_ORCAMENTO.ParamByName('orc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrcamento.fdqryPESQUISA_ORCAMENTO.ParamByName('orc_id').AsInteger := pOrcamento;
  DMOrcamento.fdqryPESQUISA_ORCAMENTO.Open();
end;

procedure FecharQueryPesquisaOrcamento();
begin
  DMOrcamento.fdqryPESQUISA_ORCAMENTO.Close;
end;

procedure AtualizaDataHoraNFCe(pId: integer);
var
  Query: TFDQuery;
  CaminhoINI : String;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('update tb_nota_fiscal                                           ');
    Query.SQL.Add('   set nf_hora_saida = :nf_hr_saida,                             ');
    Query.SQL.Add('       nf_dt_emissao = :nf_dt_emissao,                          ');
    Query.SQL.Add('       nf_data_saida = :nf_dt_saida                             ');
    Query.SQL.Add('where                                                           ');
    Query.SQL.Add('   (                                                            ');
    Query.SQL.Add('      (tb_nota_fiscal.nf_empresa = :nf_empresa)                 ');
    Query.SQL.Add('   and                                                          ');
    Query.SQL.Add('      (tb_nota_fiscal.nf_id = :nf_id)                          ');
    Query.SQL.Add('   )                                                            ');
    Query.ParamByName('nf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nf_id').AsInteger := pId;
    Query.ParamByName('nf_hr_saida').AsTime := GetTime;
    Query.ParamByName('nf_dt_emissao').AsDateTime := getNow;
    Query.ParamByName('nf_dt_saida').AsDateTime := getNow;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure PreencerDadosCancelamento(pUsuariocan, pMotivo: string);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('update tb_orcamento                                             ');
    Query.SQL.Add('   set orc_usu_cancelou = :orc_usu_cancelou,                    ');
    Query.SQL.Add('       orc_usu_dt_cancelado = :orc_usu_dt_cancelado,            ');
    Query.SQL.Add('       orc_motivo_cancelou = :orc_motivo_cancelou               ');
    Query.SQL.Add('where                                                           ');
    Query.SQL.Add('   (                                                            ');
    Query.SQL.Add('      (tb_orcamento.orc_empresa = :orc_empresa)                 ');
    Query.SQL.Add('   and                                                          ');
    Query.SQL.Add('      (tb_orcamento.orc_id = :orc_id)                           ');
    Query.SQL.Add('   )                                                            ');
    Query.ParamByName('orc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('orc_id').AsInteger := DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger;

    if (pUsuariocan <> EmptyStr) then
    begin
      Query.ParamByName('orc_usu_cancelou').AsString := pUsuariocan;
      Query.ParamByName('orc_usu_dt_cancelado').AsDateTime := getNow;
      Query.ParamByName('orc_motivo_cancelou').AsString := pMotivo;
    end
    else
    begin
      Query.ParamByName('orc_usu_cancelou').AsString := EmptyStr;
      Query.ParamByName('orc_usu_dt_cancelado').AsDateTime := 0;
    end;

    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

function VerificarNFCePendentes(pSerie: Integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' select                                                           ');
    Query.SQL.Add('    count(*) as qtde_pendente                                     ');
    Query.SQL.Add('from tb_nota_fiscal                                               ');
    Query.SQL.Add('   left outer join tb_natureza_operacao on (tb_nota_fiscal.nf_empresa = tb_natureza_operacao.nop_empresa) and (tb_nota_fiscal.nf_natureza_operacao = tb_natureza_operacao.nop_id) ');
    Query.SQL.Add('where                                                             ');
    Query.SQL.Add('   (                                                              ');
    Query.SQL.Add('      (tb_nota_fiscal.nf_empresa = :nf_empresa)                   ');
    Query.SQL.Add('                                                                  ');
    Query.SQL.Add('   and                                                            ');
    Query.SQL.Add('      (                                                           ');
    Query.SQL.Add('        (tb_natureza_operacao.nop_emitir_receber <> ''R'')        ');
    Query.SQL.Add('        or                                                        ');
    Query.SQL.Add('        (tb_natureza_operacao.nop_emitir_receber is null)         ');
    Query.SQL.Add('      )                                                           ');
    Query.SQL.Add('   and                                                            ');
    Query.SQL.Add('      ((tb_nota_fiscal.nf_status = ''D'')                         ');
    Query.SQL.Add('   or                                                             ');
    Query.SQL.Add('      (tb_nota_fiscal.nf_status = ''G'')                          ');
    Query.SQL.Add('   or                                                             ');
    Query.SQL.Add('      (tb_nota_fiscal.nf_status = ''A'')                          ');
    Query.SQL.Add('   or                                                             ');
    Query.SQL.Add('      (tb_nota_fiscal.nf_status = ''V''))                         ');
    Query.SQL.Add('   and                                                            ');
    Query.SQL.Add('      (tb_nota_fiscal.nf_modelo = ''65'')                         ');
    Query.SQL.Add('   and                                                            ');
    Query.SQL.Add('      (tb_nota_fiscal.nf_serie = :nf_serie)                       ');
    Query.SQL.Add('   )                                                              ');
    Query.ParamByName('nf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nf_serie').AsInteger := pSerie;
    Query.Open;
    if (Query.RecordCount > 0) then
      Result := Query.FieldByName('qtde_pendente').AsInteger
    else
      Result := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AbrirQueryPreVendaDadosFiscais(pId: integer);
begin
  DMOrcamento.fdqryLISTA_DADOS_FISCAIS.Close;
  DMOrcamento.fdqryLISTA_DADOS_FISCAIS.ParamByName('orci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrcamento.fdqryLISTA_DADOS_FISCAIS.ParamByName('orci_orcamento').AsInteger := pId;
  DMOrcamento.fdqryLISTA_DADOS_FISCAIS.Open();
end;


//Plataforma
procedure AbrirQueryListaPlataforma();
begin
  DMOrcamento.fdqryLISTA_PLATAFORMA.Close;
  DMOrcamento.fdqryLISTA_PLATAFORMA.ParamByName('del_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrcamento.fdqryLISTA_PLATAFORMA.Open();
end;

function VerificarSeExistePreVendaNFCe(pId: Integer): Integer;
var
  Query: TFDQuery;
  sequencial, vNF: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                  ');
    Query.SQL.Add('     count(*) as qtde_enviada                            ');
    Query.SQL.Add(' from tb_nota_fiscal                                     ');
    Query.SQL.Add(' where                                                   ');
    Query.SQL.Add('       (tb_nota_fiscal.nf_empresa = :nf_empresa)         ');
    Query.SQL.Add('    and                                                  ');
    Query.SQL.Add('       (tb_nota_fiscal.nf_pre_venda = :nf_pre_venda)     ');
    Query.SQL.Add('    and                                                  ');
    Query.SQL.Add('       (tb_nota_fiscal.nf_modelo = ''65'')               ');
    Query.SQL.Add('    and                                                  ');
    Query.SQL.Add('       (tb_nota_fiscal.nf_status <> ''C'')               ');

    Query.ParamByName('nf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nf_pre_venda').AsInteger := pId;
    Query.Open;

    if (Query.RecordCount > 0) then
    begin
      Result := Query.FieldByName('qtde_enviada').AsInteger;

      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add(' select                                                  ');
      Query.SQL.Add('     tb_nota_fiscal.nf_id                                ');
      Query.SQL.Add(' from tb_nota_fiscal                                     ');
      Query.SQL.Add(' where                                                   ');
      Query.SQL.Add('       (tb_nota_fiscal.nf_empresa = :nf_empresa)         ');
      Query.SQL.Add('    and                                                  ');
      Query.SQL.Add('       (tb_nota_fiscal.nf_pre_venda = :nf_pre_venda)     ');
      Query.SQL.Add('    and                                                  ');
      Query.SQL.Add('       (tb_nota_fiscal.nf_modelo = ''65'')               ');
      Query.SQL.Add('    and                                                  ');
      Query.SQL.Add('       (tb_nota_fiscal.nf_status <> ''C'')               ');
      Query.ParamByName('nf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
      Query.ParamByName('nf_pre_venda').AsInteger := pId;
      Query.Open;
      if (Query.RecordCount > 0) then
      begin
        vNF := Query.FieldByName('nf_id').AsInteger;
        Query.Close;
        Query.SQL.Clear;
        Query.SQL.Add(' update TB_ORCAMENTO                     ');
        Query.SQL.Add(' set                                     ');
        Query.SQL.Add('     ORC_NOTA_FISCAL = :ORC_NOTA_FISCAL  ');
        Query.SQL.Add(' where (ORC_EMPRESA = :ORC_EMPRESA) and  ');
        Query.SQL.Add('       (ORC_ID = :ORC_ID)                ');
        Query.ParamByName('ORC_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
        Query.ParamByName('ORC_ID').AsInteger := pId;
        Query.ParamByName('ORC_NOTA_FISCAL').AsInteger := vNF;
        Query.ExecSQL;
      end;
    end
    else
      Result := 0;

    Query.Close;
  finally
    FreeAndNil(Query);
  end;

end;

function VerificarSeExistePrecoExcluisivo(pProduto: Integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' select                                                             ');
    Query.SQL.Add('     count(*) as qtde_preco                                         ');
    Query.SQL.Add(' from tb_prod_preco_licitacao                                       ');
    Query.SQL.Add(' where                                                              ');
    Query.SQL.Add('       (tb_prod_preco_licitacao.prpl_empresa = :prpl_empresa)       ');
    Query.SQL.Add('    and                                                             ');
    Query.SQL.Add('       (tb_prod_preco_licitacao.prpl_cliente = :prpl_cliente)       ');
    Query.SQL.Add('    and                                                             ');
    Query.SQL.Add('       (tb_prod_preco_licitacao.prpl_produto = :prpl_produto)       ');
    Query.SQL.Add('    and                                                             ');
    Query.SQL.Add('       (tb_prod_preco_licitacao.prpl_data_termino >= current_date)  ');

    Query.ParamByName('prpl_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('prpl_cliente').AsInteger := DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsInteger;
    Query.ParamByName('prpl_produto').AsInteger := pProduto;
    Query.Open;

    if (Query.RecordCount > 0) then
      Result := Query.FieldByName('qtde_preco').AsInteger
    else
      Result := 0;

    Query.Close;
  finally
    FreeAndNil(Query);
  end;

end;

//Preco licitação
procedure AbrirQueryListaPrecoLicitacao(pAbertura: TParametro);
begin
  DMOrcamento.fdqryLISTA_PRC_LICITACAO.Close;
  DMOrcamento.fdqryLISTA_PRC_LICITACAO.ParamByName('prpl_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrcamento.fdqryLISTA_PRC_LICITACAO.ParamByName('prpl_cliente').AsInteger := DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsInteger;
  DMOrcamento.fdqryLISTA_PRC_LICITACAO.ParamByName('prpl_produto').AsInteger := pAbertura.pInteger01;
  DMOrcamento.fdqryLISTA_PRC_LICITACAO.Open;
end;

//REceber no fechamento
procedure AbrirQueryBorderoRecebimento();
begin
  // Abrir Query para manutenção do Recebimento
  DMOrcamento.fdqryTB_BORDERO_REC.Close;
  DMOrcamento.fdqryTB_BORDERO_REC.ParamByName('bdr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrcamento.fdqryTB_BORDERO_REC.Open;
end;

function IncluirBorderoRecebimento(): Integer;
var
  vobjCaixa: TCaixa;
  vIdRec: Integer;
begin
  try
    //Abrir query tb
    AbrirQueryBorderoRecebimento();

    // 2 - Incluir o novo registro
    DMOrcamento.fdqryTB_BORDERO_REC.Insert;

    // Pego o número do bordero para chama-lo depois
    vIdRec := TGlobal.GetInstance.proximoID('TB_BORDERO_RECEBIMENTO');
    Result := vIdRec;

    // 3 - Buscar o ultimo sequencial
    DMOrcamento.fdqryTB_BORDERO_RECBDR_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMOrcamento.fdqryTB_BORDERO_RECBDR_ID.AsInteger := vIdRec;
    DMOrcamento.fdqryTB_BORDERO_RECBDR_CLIENTE.AsInteger := DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsInteger;

    // 4 - Preecher os campos chave
    DMOrcamento.fdqryTB_BORDERO_RECBDR_STATUS.AsString := 'A';
    DMOrcamento.fdqryTB_BORDERO_RECBDR_DT_LANCAMENTO.AsDateTime := getNow;
    DMOrcamento.fdqryTB_BORDERO_RECBDR_DT_EMISSAO.AsDateTime := getDate;
    DMOrcamento.fdqryTB_BORDERO_RECBDR_QUANTIDADE_CHEQUE.AsFloat := 0;
    DMOrcamento.fdqryTB_BORDERO_RECBDR_VALOR_CHEQUE.AsFloat := 0;
    DMOrcamento.fdqryTB_BORDERO_RECBDR_QUANTIDADE_RECEBIMENTO.AsFloat := 0;
    DMOrcamento.fdqryTB_BORDERO_RECBDR_VALOR_RECEBIMENTO.AsFloat := 0;
    DMOrcamento.fdqryTB_BORDERO_RECBDR_QUANTIDADE_CREDITO.AsFloat := 0;
    DMOrcamento.fdqryTB_BORDERO_RECBDR_VALOR_CREDITO.AsFloat := 0;
    DMOrcamento.fdqryTB_BORDERO_RECBDR_QUANTIDADE_JUROS.AsFloat := 0;
    DMOrcamento.fdqryTB_BORDERO_RECBDR_VALOR_JUROS.AsFloat := 0;
    DMOrcamento.fdqryTB_BORDERO_RECBDR_VALOR_RECEBIDO_DINHEIRO.AsFloat := 0;
    DMOrcamento.fdqryTB_BORDERO_RECBDR_VALOR_RECEBIDO_CARTAO.AsFloat := 0;
    DMOrcamento.fdqryTB_BORDERO_RECBDR_VALOR_RECEBIDO_TOTAL.AsFloat := 0;
    DMOrcamento.fdqryTB_BORDERO_RECBDR_USUARIO.AsInteger := TGlobal.GetInstance.UsuId;

    // Buscar Caxa Padrão
    if (TGlobal.GetInstance.EmpcCaixaPadrao > 0) then
      DMOrcamento.fdqryTB_BORDERO_RECBDR_CAIXA.AsInteger := TGlobal.GetInstance.EmpcCaixaPadrao;

    if (TGlobal.GetInstance.EmpcRecPlanoContas > 0) then
      DMOrcamento.fdqryTB_BORDERO_RECBDR_CONTA.AsInteger := TGlobal.GetInstance.EmpcRecPlanoContas;

    //Pego o caixa do ecf que foi pago
    DMOrcamento.fdqryTB_BORDERO_RECBDR_ECF.AsInteger := UClassBorderoRecebimento.RetornaCaixaConfigurado;

    // Buscar Caixa vinculado a Usuario
    vobjCaixa := UClassCaixa.RetornaDadosCaixa(0, DMOrcamento.fdqryTB_BORDERO_RECBDR_USUARIO.AsInteger);
    try
      if (vobjCaixa.PCaxId > 0) then
        DMOrcamento.fdqryTB_BORDERO_RECBDR_CAIXA.AsInteger := vobjCaixa.PCaxId;
    finally
      FreeAndNil(vobjCaixa);
    end;

    // 5 - Aplicar um commit não cíclico
    DMOrcamento.fdqryTB_BORDERO_REC.Post;
    if (DMOrcamento.fdtrnsOrcamento.Active) then
      DMOrcamento.fdtrnsOrcamento.CommitRetaining;

    // 6 - Colocar o dataset em modo de edição
    DMOrcamento.fdqryTB_BORDERO_REC.Edit;

    //Incluir recebimentos selecionado na tela do cliente
    UClassOrcamento.IncluirBorderoRecebimentoItem(vIdRec);

    DMOrcamento.fdqryTB_BORDERO_REC.Post;

    // 5 - Aplicar um commit não cíclico
    if (DMOrcamento.fdtrnsOrcamento.Active) then
      DMOrcamento.fdtrnsOrcamento.CommitRetaining;
  except
    on E : Exception do
    begin
      raise Exception.Create('Erro ao Baixar Recebimento' + E.Message);
    end;
  end;
end;

procedure IncluirBorderoRecebimentoItem(vIdRec: integer);
var
  Query: TFDQuery;
begin
  // Incluir Recebimento no Borderô
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DmBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;

    DMOrcamento.fdqryLISTA_REC_ABERTO.First;

    while (not(DMOrcamento.fdqryLISTA_REC_ABERTO.Eof)) do
    begin
      if (Trim(DMOrcamento.fdqryLISTA_REC_ABERTOREC_SELECIONADO.AsString) = 'S') then
      begin
        Query.Close;
        Query.SQL.Clear;
        Query.SQL.Add('insert into tb_bordero_recebimento_item (bri_empresa, bri_bordero_recebimento, bri_sequencial, bri_recebimento, ');
        Query.SQL.Add('                                         bri_valor_aberto, bri_valor_recebido, bri_valor_juros, bri_valor_multa)                                  ');
        Query.SQL.Add('values (:bri_empresa, :bri_bordero_recebimento, :bri_sequencial, :bri_recebimento, :bri_valor_aberto,           ');
        Query.SQL.Add('        :bri_valor_recebido, :bri_valor_juros, :bri_valor_multa)                                                                                    ');
        Query.ParamByName('bri_empresa').AsInteger := TGlobal.GetInstance.EmpId;
        Query.ParamByName('bri_bordero_recebimento').AsInteger := vIdRec;
        Query.ParamByName('bri_sequencial').AsInteger := SequencialBorderoRecebimentoItem(vIdRec);
        Query.ParamByName('bri_recebimento').AsInteger := DMOrcamento.fdqryLISTA_REC_ABERTOREC_ID.AsInteger;
        Query.ParamByName('bri_valor_aberto').AsFloat := DMOrcamento.fdqryLISTA_REC_ABERTOVALOR_ABERTO.AsFloat;
        if (DMOrcamento.fdqryLISTA_REC_ABERTOREC_COBRAR_JUROS.AsString = 'S')  and
           (DMOrcamento.fdqryLISTA_REC_ABERTODIAS_ATRASO.AsInteger > DMOrcamento.fdqryLISTA_REC_ABERTOREC_DIAS_CARENCIA.AsInteger)
        then
        begin
          Query.ParamByName('bri_valor_juros').AsFloat := DMOrcamento.fdqryLISTA_REC_ABERTOJUROS_ABERTO.AsFloat;
          Query.ParamByName('bri_valor_multa').AsFloat := DMOrcamento.fdqryLISTA_REC_ABERTOREC_VALOR_MULTA.AsFloat;
        end
        else
        begin
          Query.ParamByName('bri_valor_juros').AsFloat := 0;
          Query.ParamByName('bri_valor_multa').AsFloat := 0;
        end;
        Query.ParamByName('bri_valor_recebido').AsFloat := 0;
        Query.ExecSQL;
        if (DMOrcamento.fdtrnsOrcamento.Active) then
          DMOrcamento.fdtrnsOrcamento.CommitRetaining;
      end;
      DMOrcamento.fdqryLISTA_REC_ABERTO.Next
    end;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

function SequencialBorderoRecebimentoItem(borderoRecebimento: Integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_bordero_recebimento_item.bri_sequencial), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_bordero_recebimento_item                                                   ');
    Query.SQL.Add('where                                                                              ');
    Query.SQL.Add('  (tb_bordero_recebimento_item.bri_empresa = :bri_empresa) and                     ');
    Query.SQL.Add('  (tb_bordero_recebimento_item.bri_bordero_recebimento = :bri_bordero_recebimento) ');
    Query.ParamByName('bri_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('bri_bordero_recebimento').AsInteger := borderoRecebimento;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

//Alterando recebimentos
procedure AlterarEditadoRecebimentoParcelas(vIdRec: integer; vRecEditado: string);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('update tb_recebimento                                           ');
    Query.SQL.Add('   set rec_editado = :rec_editado                               ');
    Query.SQL.Add('where                                                           ');
    Query.SQL.Add('   (                                                            ');
    Query.SQL.Add('      (tb_recebimento.rec_empresa = :rec_empresa)                 ');
    Query.SQL.Add('   and                                                          ');
    Query.SQL.Add('      (tb_recebimento.rec_id = :rec_id)                           ');
    Query.SQL.Add('   )                                                            ');
    Query.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('rec_id').AsInteger := vIdRec;
    Query.ParamByName('rec_editado').AsString := vRecEditado;
    Query.ExecSQL;
    if (DMOrcamento.fdtrnsOrcamento.Active) then
      DMOrcamento.fdtrnsOrcamento.CommitRetaining;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

Function RetornarValorRecebimentoParcelasOriginal(): Currency;     //Aqui eu pego o valor original das parcelas
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select sum(tb_recebimento.rec_valor_editado) as rec_valor_editado ');
    Query.SQL.Add('from tb_recebimento                                               ');
    Query.SQL.Add('where                                                             ');
    Query.SQL.Add('  (tb_recebimento.rec_empresa = :rec_empresa) and                 ');
    Query.SQL.Add('  (tb_recebimento.rec_origem = ''ORCAMENTO'') and                 ');
    Query.SQL.Add('  (tb_recebimento.rec_id_origem = :rec_id_origem)                 ');
    Query.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('rec_id_origem').AsInteger := DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger;
    Query.Open;
    Result := Query.FieldByName('rec_valor_editado').AsCurrency;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

Function RetornarValorRecebimentoParcelasEditado(): Currency; //Aqui eu pego o valor que ficou sem editar
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                                                ');
    Query.SQL.Add('   sum(tb_recebimento.rec_valor) as rec_valor                                         ');
    Query.SQL.Add('from tb_recebimento                                                                   ');
    Query.SQL.Add('where                                                                                 ');
    Query.SQL.Add('  (tb_recebimento.rec_empresa = :rec_empresa) and                                     ');
    Query.SQL.Add('  (tb_recebimento.rec_origem = ''ORCAMENTO'') and                                     ');
    Query.SQL.Add('  (tb_recebimento.rec_id_origem = :rec_id_origem) and                                 ');
    Query.SQL.Add('  (tb_recebimento.rec_editado = ''N'')                                                ');
    Query.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('rec_id_origem').AsInteger := DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger;
    Query.Open;
    Result := Query.FieldByName('rec_valor').AsCurrency;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

Function RetornarQtdeRecebimentoParcelasEditado(): Integer; //Aqui eu pego o valor que ficou sem editar
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                                                ');
    Query.SQL.Add('   count(*) as rec_qtde                                                               ');
    Query.SQL.Add('from tb_recebimento                                                                   ');
    Query.SQL.Add('where                                                                                 ');
    Query.SQL.Add('  (tb_recebimento.rec_empresa = :rec_empresa) and                                     ');
    Query.SQL.Add('  (tb_recebimento.rec_origem = ''ORCAMENTO'') and                                     ');
    Query.SQL.Add('  (tb_recebimento.rec_id_origem = :rec_id_origem) and                                 ');
    Query.SQL.Add('  (tb_recebimento.rec_editado = ''N'')                                                ');
    Query.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('rec_id_origem').AsInteger := DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger;
    Query.Open;
    Result := Query.FieldByName('rec_qtde').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

Function RetornarQtdeRecebimentoParcelasOriginal(): integer;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select count(*) as rec_qtde                                      ');
    Query.SQL.Add('from tb_recebimento                                               ');
    Query.SQL.Add('where                                                             ');
    Query.SQL.Add('  (tb_recebimento.rec_empresa = :rec_empresa) and                 ');
    Query.SQL.Add('  (tb_recebimento.rec_origem = ''ORCAMENTO'') and                 ');
    Query.SQL.Add('  (tb_recebimento.rec_id_origem = :rec_id_origem)                 ');
    Query.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('rec_id_origem').AsInteger := DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger;
    Query.Open;
    Result := Query.FieldByName('rec_qtde').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure MarcarRecebimentos(str: string);
var
  registro: TBookmark;
begin
  if not(DMOrcamento.fdqryLISTA_REC_ABERTO.active) then
    exit;
  registro := DMOrcamento.fdqryLISTA_REC_ABERTO.GetBookmark;
  try
    DMOrcamento.fdqryLISTA_REC_ABERTO.First;
    while not(DMOrcamento.fdqryLISTA_REC_ABERTO.Eof) do
    begin
      DMOrcamento.fdqryLISTA_REC_ABERTO.Edit;
      DMOrcamento.fdqryLISTA_REC_ABERTOREC_SELECIONADO.AsString := str;
      DMOrcamento.fdqryLISTA_REC_ABERTO.Post;
      DMOrcamento.fdqryLISTA_REC_ABERTO.Next
    end;
  finally
    if (Registro <> nil) and (DMOrcamento.fdqryLISTA_REC_ABERTO.RecordCount > 0) then
    begin
      DMOrcamento.fdqryLISTA_REC_ABERTO.GotoBookmark(Registro);
      DMOrcamento.fdqryLISTA_REC_ABERTO.FreeBookmark(Registro);
    end;
    DMOrcamento.fdqryLISTA_REC_ABERTO.EnableControls;
  end;
end;

function VerificarSeOrcamentoSeVaiEmitirFinaliza(pOrcamento: integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Result := 0;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select count(*) as pQtde                                                         ');
    Query.SQL.Add('from tb_orcamento_parcela op                                                     ');
    Query.SQL.Add('   left outer join tb_forma_pagto fg on (op.orcp_empresa = fg.fpg_empresa) and   ');
    Query.SQL.Add('                                        (op.orcp_forma_pagto = fg.fpg_id)        ');
    Query.SQL.Add('where                                                                            ');
    Query.SQL.Add('  (op.orcp_empresa = :orc_empresa) and                                           ');
    Query.SQL.Add('  (op.orcp_orcamento = :orc_id) and                                              ');
    Query.SQL.Add('  (fg.fpg_emitir_finalizar = ''S'')                                              ');
    Query.ParamByName('orc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('orc_id').AsInteger := pOrcamento;
    Query.Open;
    Result := Query.FieldByName('pQtde').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

function RetornarValorGrupoPodeExportar(pOrcamento: Integer): Currency;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                                            ');
    Query.SQL.Add('     coalesce(sum(tb_orcamento_item.orci_valor_total), 0) as valor_total           ');
    Query.SQL.Add('  from tb_orcamento_item                                                           ');
    Query.SQL.Add('     left outer join tb_produto on (tb_orcamento_item.orci_empresa = tb_produto.prd_empresa) and (tb_orcamento_item.orci_produto = tb_produto.prd_id) ');
    Query.SQL.Add('    left outer join tb_prod_grupo on (tb_prod_grupo.pgru_empresa = tb_produto.prd_empresa) and (tb_prod_grupo.pgru_id = tb_produto.prd_grupo)         ');
    Query.SQL.Add('  where                                                                            ');
    Query.SQL.Add('     (                                                                             ');
    Query.SQL.Add('        (tb_orcamento_item.orci_empresa = :orci_empresa)                           ');
    Query.SQL.Add('     and                                                                           ');
    Query.SQL.Add('        (tb_orcamento_item.orci_orcamento = :orci_orcamento)                       ');

    if not(UClassOrcamento.VerificarSeOrcamentoSeVaiEmitirFinaliza(pOrcamento) > 0) then
    begin
      Query.SQL.Add('     and                                                                           ');
      Query.SQL.Add('        (coalesce(tb_prod_grupo.pgru_exportar, ''S'') = ''S'')                     ');
    end;

    Query.SQL.Add('     )                                                                             ');
    Query.ParamByName('orci_empresa').AsInteger   := TGlobal.GetInstance.EmpId;
    Query.ParamByName('orci_orcamento').AsInteger := pOrcamento;
    Query.Open;
    Result :=  TGlobal.GetInstance.Arredondar(Query.FieldByName('valor_total').AsCurrency, 2);
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure FiltrarQuerySelecionarOrcamento(pNota, pCliente: Integer; pDataInicial, pDataFinal: TDate; pStatus: integer = 0; pImportado: Boolean = False);
var
  SqlPadrao: String;
begin
  DMOrcamento.fdqryORCAMENTO_SEL.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql
    (DMOrcamento.fdqryORCAMENTO_SEL);
  DMOrcamento.fdqryORCAMENTO_SEL.SQL.Clear;
  DMOrcamento.fdqryORCAMENTO_SEL.SQL.Add(SqlPadrao);
  DMOrcamento.fdqryORCAMENTO_SEL.SQL.Add(' where  (tb_orcamento.orc_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ') ');

  if (pCliente > 0) then
    DMOrcamento.fdqryORCAMENTO_SEL.SQL.Add('    and (tb_orcamento.orc_cliente = ' + IntToStr(pCliente) + ') ');

  if (pImportado = False) then
    DMOrcamento.fdqryORCAMENTO_SEL.SQL.Add('    and ((tb_orcamento.orc_status <> ''C'') and (tb_orcamento.orc_status <> ''I'')) ')
  else
    DMOrcamento.fdqryORCAMENTO_SEL.SQL.Add('    and (tb_orcamento.orc_status <> ''C'')                                          ');

  if (pDataFinal >= pDataInicial) and (pDataFinal > 0) then
    DMOrcamento.fdqryORCAMENTO_SEL.SQL.Add(' and ( tb_orcamento.orc_dt_Emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')');

  if (pStatus = 1) then
  begin
    DMOrcamento.fdqryORCAMENTO_SEL.SQL.Add('    and                                       ');
    DMOrcamento.fdqryORCAMENTO_SEL.SQL.Add('      ((tb_nota_fiscal.nf_status <> ''C'')    ');
    DMOrcamento.fdqryORCAMENTO_SEL.SQL.Add('    and                                       ');
    DMOrcamento.fdqryORCAMENTO_SEL.SQL.Add('      (tb_nota_fiscal.nf_status = ''T'')     ');
    DMOrcamento.fdqryORCAMENTO_SEL.SQL.Add('    and                                       ');
    DMOrcamento.fdqryORCAMENTO_SEL.SQL.Add('      (tb_nota_fiscal.nf_status = ''E''))    ');
  end;

  if (pStatus = 2) then
  begin
    DMOrcamento.fdqryORCAMENTO_SEL.SQL.Add('    and ((tb_nota_fiscal.nf_status <> ''C'')    ');
    DMOrcamento.fdqryORCAMENTO_SEL.SQL.Add('    and (tb_nota_fiscal.nf_status <> ''D'')     ');
    DMOrcamento.fdqryORCAMENTO_SEL.SQL.Add('    and (tb_nota_fiscal.nf_status <> ''V'')     ');
    DMOrcamento.fdqryORCAMENTO_SEL.SQL.Add('    and (tb_nota_fiscal.nf_status <> ''G'')     ');
    DMOrcamento.fdqryORCAMENTO_SEL.SQL.Add('    and (tb_nota_fiscal.nf_status <> ''A'')     ');
    DMOrcamento.fdqryORCAMENTO_SEL.SQL.Add('    and (tb_nota_fiscal.nf_status <> ''T'')     ');
    DMOrcamento.fdqryORCAMENTO_SEL.SQL.Add('    and (tb_nota_fiscal.nf_status <> ''P'')     ');
    DMOrcamento.fdqryORCAMENTO_SEL.SQL.Add('    and (tb_nota_fiscal.nf_status <> ''E'')     ');
    DMOrcamento.fdqryORCAMENTO_SEL.SQL.Add('    and (tb_nota_fiscal.nf_status <> ''N''))    ');
  end;

  DMOrcamento.fdqryORCAMENTO_SEL.SQL.Add('   order by tb_orcamento.orc_dt_emissao  ');

  DMOrcamento.fdqryORCAMENTO_SEL.Open();
end;

procedure ImportarComanda(pVenda: integer);
var
  vSeq: Integer;
  Query, QueryNova: TFDQuery;
  SqlPadrao: String;
begin
  //Pego a Sql para filtrar
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM, True);
  try
    Query := TFDQuery.Create(nil);
    QueryNova := TFDQuery.Create(nil);
    try
      Query.Connection := DMBase.fdconBase;
      Query.Transaction := DMOrcamento.fdtrnsOrcamento;

      QueryNova.Connection := DMBase.fdconBase;
      QueryNova.Transaction := DMOrcamento.fdtrnsOrcamento;

      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add(SqlPadrao);
      Query.ParamByName('orci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
      Query.ParamByName('orci_orcamento').AsInteger := pVenda;
      Query.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqlcomanda.txt');
      Query.Open;
      if (Query.RecordCount > 0) then
      begin
        Query.First;
        while not(Query.Eof) do
        begin
          vSeq := UClassOrcamento.SequencialOrcamentoItem(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger);

          QueryNova.Close;
          QueryNova.SQL.Clear;
          QueryNova.SQL.Add(' update TB_ORCAMENTO_ITEM                          ');
          QueryNova.SQL.Add(' set   ORCI_ORCAMENTO = :ORCI_ORCAMENTO_NOVO,      ');
          QueryNova.SQL.Add('       ORCI_SEQUENCIAL = :ORCI_SEQUENCIAL_NOVO     ');
          QueryNova.SQL.Add(' where (ORCI_EMPRESA = :ORCI_EMPRESA) and          ');
          QueryNova.SQL.Add('       (ORCI_ORCAMENTO = :ORCI_ORCAMENTO) and      ');
          QueryNova.SQL.Add('       (ORCI_SEQUENCIAL = :ORCI_SEQUENCIAL)        ');

          QueryNova.ParamByName('ORCI_EMPRESA').AsInteger   := TGlobal.GetInstance.EmpId;
          QueryNova.ParamByName('ORCI_ORCAMENTO').AsInteger := Query.FieldByName('orci_orcamento').AsInteger;
          QueryNova.ParamByName('ORCI_SEQUENCIAL').AsInteger := Query.FieldByName('orci_sequencial').AsInteger;
          QueryNova.ParamByName('ORCI_ORCAMENTO_NOVO').AsInteger := DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger;
          QueryNova.ParamByName('ORCI_SEQUENCIAL_NOVO').AsInteger := vSeq;
          QueryNova.ExecSQL;

          Query.Next;
        end;

        QueryNova.Close;
        QueryNova.SQL.Clear;
        QueryNova.SQL.Add(' update TB_ORCAMENTO                             ');
        QueryNova.SQL.Add(' set   ORC_STATUS = ''C''                        ');
        QueryNova.SQL.Add(' where (ORC_EMPRESA = :ORC_EMPRESA) and          ');
        QueryNova.SQL.Add('       (ORC_ID = :ORC_ID)                 ');

        QueryNova.ParamByName('ORC_EMPRESA').AsInteger   := TGlobal.GetInstance.EmpId;
        QueryNova.ParamByName('ORC_ID').AsInteger := pVenda;
        QueryNova.ExecSQL;

      end;
    finally
      FreeAndNil(Query);
    end;

  except
    on E: Exception do
    begin
      raise Exception.Create(E.Message);
    end;
  end;
end;

function RetornarCNPJTecladoTouch(pCaption: string): String;
var
  vResultado: string;
begin
  vResultado := EmptyStr;
  Application.CreateForm(TfrmManTecladoCNPJTouch, frmManTecladoCNPJTouch);
  try
    frmManTecladoCNPJTouch.Caption := pCaption;
    if (frmManTecladoCNPJTouch.ShowModal = mrOk) then
      vResultado := frmManTecladoCNPJTouch.vResultado
    else
      vResultado :=  '-1';
  finally
    FreeAndNil(frmManTecladoCNPJTouch);
    Result := vResultado;
  end;
end;

procedure AbrirQueryProdutosComposicao(pOrcamento, pSeq: integer);
begin
  DMOrcamento.fdqryLISTA_PRODUTO_COMPOSICAO.Close;
  DMOrcamento.fdqryLISTA_PRODUTO_COMPOSICAO.ParamByName('prdc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrcamento.fdqryLISTA_PRODUTO_COMPOSICAO.ParamByName('orci_orcamento').AsInteger := pOrcamento;
  DMOrcamento.fdqryLISTA_PRODUTO_COMPOSICAO.ParamByName('orci_sequencial').AsInteger := pSeq;
  DMOrcamento.fdqryLISTA_PRODUTO_COMPOSICAO.Open();
end;

procedure MovimentarEstoqueMatPrima(pAcao : string; pOrcamento, pSeq: integer);
var
  objProdutoMov: TProdutoItem;
  vStatus, vSaida: string;
  vSaidaNumero: Integer;
begin
  // Se for igual a EXCLUI não processa
  if (pAcao <> 'E') then
  begin
    UClassOrcamento.AbrirQueryProdutosComposicao(pOrcamento, pSeq);
    DMOrcamento.fdqryLISTA_PRODUTO_COMPOSICAO.DisableConstraints;
    DMOrcamento.fdqryLISTA_PRODUTO_COMPOSICAO.First;
    while not(DMOrcamento.fdqryLISTA_PRODUTO_COMPOSICAO.Eof) do
    begin
      // Alimentar Objeto ProdutoItem para inclusão do registro de Movimentação
      objProdutoMov := TProdutoItem.Create;
      try
        objProdutoMov.PrdmProduto          := DMOrcamento.fdqryLISTA_PRODUTO_COMPOSICAOPRDC_MATERIA_PRIMA.AsInteger;
        objProdutoMov.PrdmOrigemMovimento  := 'BX.COMPOSICAO';
        objProdutoMov.PrdmOrigemNumero     := DMOrcamento.fdqryLISTA_PRODUTO_COMPOSICAOORCI_ORCAMENTO.AsInteger;
        objProdutoMov.PrdmOrigemItem       := DMOrcamento.fdqryLISTA_PRODUTO_COMPOSICAOORCI_SEQUENCIAL.AsInteger;
        objProdutoMov.PrdmUsuario          := TGlobal.GetInstance.UsuId;
        objProdutoMov.PrdmQuantidade       := DMOrcamento.fdqryLISTA_PRODUTO_COMPOSICAOQTDE_ESTOQUE.AsFloat;
        objProdutoMov.PrdmDtLancamento     := getNow();

        if (pAcao = 'I') or (pAcao = 'A') then
        begin
          objProdutoMov.PrdmDtMovimento    := getNow;
          objProdutoMov.PrdmTipo           := 'SAI';
          objProdutoMov.PrdmHistorico      := 'SAIDA REFERENTE PRE-VENDA: ' + DMOrcamento.fdqryLISTA_PRODUTO_COMPOSICAOORCI_ORCAMENTO.AsString + ' PRODUTO: ' + DMOrcamento.fdqryLISTA_PRODUTO_COMPOSICAOPRDC_MATERIA_PRIMA.AsString;
        end;

        // Se for Cancelamento
        if (pAcao = 'C') then
        begin
          objProdutoMov.PrdmDtMovimento      := getDate;
          objProdutoMov.PrdmTipo             := 'ENT';
          objProdutoMov.PrdmHistorico        := 'ENTRADA REFERENTE PRE-VENDA: ' + DMOrcamento.fdqryLISTA_PRODUTO_COMPOSICAOORCI_ORCAMENTO.AsString + ' PRODUTO: ' + DMOrcamento.fdqryLISTA_PRODUTO_COMPOSICAOPRDC_MATERIA_PRIMA.AsString;
        end;

        // Incluir Movimentação para o Produto (ESTOQUE REAL)
        UClassProduto.IncluirMovimentacaoProduto(objProdutoMov,
                                                 DMOrcamento.fdtrnsOrcamento);
      finally
        FreeAndNil(objProdutoMov);
      end;
       DMOrcamento.fdqryLISTA_PRODUTO_COMPOSICAO.Next;
    end;
    DMOrcamento.fdqryLISTA_PRODUTO_COMPOSICAO.Close;
    DMOrcamento.fdqryLISTA_PRODUTO_COMPOSICAO.EnableControls;
  end;
end;

end.
