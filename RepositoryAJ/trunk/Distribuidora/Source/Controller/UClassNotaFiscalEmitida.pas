unit UClassNotaFiscalEmitida;

interface

uses UClassGlobal, UDMNotaFiscalEmitida, UClassCliente, System.SysUtils, FireDAC.Comp.Client, UDMBase, DB, ACBrNFe, blcksock,
     ACBrNFeDANFEClass, ACBrNFeConfiguracoes, pcnAuxiliar, ACBrValidador, System.StrUtils,
     XMLIntf, XMLDoc, pcnConversao, UClassFornecedor, pcnConversaoNFe,
     UClassNaturezaOperacao, UClassTransportador, System.Classes, ACBrMail, UClassNCMGrupo,
     UClassProduto, UClassFormaPagto, ACBrUtil, Vcl.Dialogs, Forms, SHDocVw,
     UAvisoCertificado, ULoadingNFe, System.IniFiles, ACBrPosPrinter, ACBrBAL, Vcl.Controls,
     ACBrDFeConfiguracoes, ACBrDFeSSL, System.DateUtils, System.Math;


  Type
  TNotaFiscalEmitida = Class
  Protected
    FNfId               : Integer;
    FNfNatOp            : TNaturezaOperacao;
    FNfModelo           : string;
    FNfSerie            : Integer;
    FNfNumero           : Integer;
    FNfDtEmissao        : TDate;
    FNfValorTotal       : Currency;
    FNfeChaveAcesso     : String;
  Published
    property NfId               : Integer  read FNfId            write FNfId           ;
    property NfNatOp            : TNaturezaOperacao  read FNfNatOp            write FNfNatOp ;
    property NfModelo           : string   read FNfModelo        write FNfModelo       ;
    property NfSerie            : Integer  read FNfSerie         write FNfSerie        ;
    property NfNumero           : Integer  read FNfNumero        write FNfNumero       ;
    property NfDtEmissao        : TDate    read FNfDtEmissao     write FNfDtEmissao       ;
    property NfValorTotal       : Currency read FNfValorTotal    write FNfValorTotal   ;
    property NfeChaveAcesso     : String   read FNfeChaveAcesso  write FNfeChaveAcesso ;
  End;

  TValorTributos = record
    vTribNacionais: Currency;
    vTribEstaduais: Currency;
    vTribMunicipal: Currency;
  end;

  procedure AbrirQueryLista;
  procedure FecharQueryLista();
  function RetornarQueryPesquisa(pEmitirReceber: String; pModelo: string = ''): TFDQuery;
  procedure FecharQueryPesquisa;
  procedure FiltrarQueryNotaFiscal(pStatus, pTipoEmissao, pNumero, pNumeroPDV, pNatOp, pDestinatario, pCliente, pFornecedor, pTipoProd, pChassi, pProduto :string;
                                   pDataInicial, pDataFinal, pSaidaInicial, pSaidaFinal: TDate);
  procedure FinalizarCadastro(Botao, Acao: string; pLocal: string = ''; pImportando: Boolean = False);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  procedure AbrirQueryLookups();
  procedure FecharQueryLookups();
  procedure CalcularValorNotaFiscal(Acao: string);
  procedure OnCalcFields();
  function RetornaProximoNumeroNF(pModelo: string; pSerie: Integer): Integer;
  function RetornaNumeroUltimaInutilizacao(pModelo: string; pSerie: Integer): Integer;
  procedure ExcluirNumeroNotaFiscal(pModelo : string; pAmbiente, pSerie : integer);
  procedure AtualizarStatusNotaFiscal(pNotaFiscal: Integer; pStatus: String; pTransacao: TFDTransaction);
  procedure MovimentarEstoque(pAcao : string);
  function RetornarNotaFiscalSaidaChassi(pChassi: string): TNotaFiscalEmitida;
  function MontarDadosAdicionaisObrigatorios(pNotaFiscal, pGrupoCFOP, pRedespacho, pTipoFreteRed: Integer; pValorTotal, pAliqCredIcms, pValorCreditoIcms: Currency;
                                             pTipoDest, pUF, vMsgNFCe: string): string;
  function RetornarDadosNotaFiscal(pNotaId: integer): TNotaFiscalEmitida;
  function VerificarAcertoEstoque(var msg: string; pNotaFiscal: integer): Boolean;
  function RetornarStatuNotaFiscal(pNota: integer; pTransacao: TFDTransaction): string;
  function VerificarNumeracaoExiste(pModelo: string; pSerie, pNumero, pId: Integer; pEmpresa: Integer = 0): Integer;
  procedure VerificarSelecaoNotasPendentes(pAcao: string);

  // Itens
  procedure AbrirQueryListaItens(pAberturaItem: TParametro);
  procedure AtualizarQueryListaItens(pAberturaItem: TParametro);
  procedure FecharQueryListaItens();
  procedure FinalizarCadastroItem(Botao, Acao: string);
  procedure IniciarCadastroItem(Acao: string; pAbertura: TParametro);
  procedure AbrirQueryItem(pAbertura: TParametro);
  function SequencialNotaFiscalItem(pNotaFiscal: Integer): Integer;
  procedure ExcluirNotaFiscalItem(pNotaFiscal: integer);
  procedure ExcluirNotaFiscalCupom(pNotaFiscal: integer);
  procedure CalcularICMSItem();
  procedure CalcularSTItem();
  procedure CalcularPIS;
  procedure CalcularCOFINS;
  procedure CalcularPartilhaICMS;
  procedure CalcularQtdeMovEstoque();
  procedure CalcularGrupoRetencaoICMS();
  procedure CalcularValorNotaFiscalItem(Acao: string);
  procedure TributosComercio(pNatOp: TNaturezaOperacao; pProduto: TProduto; pUFDest, pRegime: String);
  procedure TributosIndustria(pObjNCMTributacao: TNCMTributo; pProduto: TProduto; pRegime, pUF: String);
  procedure CarregarTributacao(pAcao: string; pProduto: TProduto; pCFOP: string = '');

  // Informações DI - Produtos Importados
  procedure  AbrirQueryDI(pAbertura: TParametro);

  // Financeiro
  procedure AbrirQueryListaRecebimentos(pAberturaItem: TParametro);
  procedure AbrirQueryListaRecebimentosNFCe();
  procedure AtualizarQueryListaRecebimentos(pAberturaItem: TParametro);
  procedure FecharQueryListaRecebimentos();
  procedure AbrirQueryListaCheques(pAberturaItem: TParametro);
  procedure AtualizarQueryListaCheques(pAberturaItem: TParametro);
  procedure FecharQueryListaCheques();
  procedure GerarFinanceiro();
  procedure ExcluiFinanceiro();

  // NFe
  procedure AbrirQueryNFE(pAbertura: TParametro);
  function ConfigurarComponenteNFE(pTipo: string = 'NFE'): Boolean;
  function VerificarStatus(): Boolean;
  function PreencherDadosNFe(): Boolean;
  function CalcularTributosAprox(pNotaId: Integer): TValorTributos;
  procedure GerarNotaFiscal(vMudaStatus: boolean = True);
  procedure ValidarNotaFiscal();
  procedure AssinarNotaFiscal();
  procedure TransmitirNotaFiscal(pLote: string = '');
  procedure SalvarArquivosContigencia();
  procedure ImprimeDanfeNotaFiscal(pTipo: string = 'NFE');
  procedure ConfigurarEnvioEmail();
  procedure EnviarEmailNFe(pDestinatario: String);
  procedure EnviarEmailEvento(pTipoEvento, pXMLEvento: String);
  procedure CarregarComponenteNFe(pTipo: string = 'NFE');
  procedure ConsultarSituacaoXMLSefaz(pChave: string = '');
  procedure AtualizarDadosNFe(pIdNotaFiscal,
                              pCodRetorno,
                              pLote: Integer;
                              pChaveAcesso,
                              pMsgRetorno,
                              pProtocolo,
                              pRecibo,
                              pCaminhoXML,
                              pXML: string;
                              pDataHora: TDateTime;
                              pTransacao: TFDTransaction);
  procedure CancelarNFe(pMotivo: String);
  procedure TransmitirCartaCorrecao(pChave, pCorrecao: String);
  procedure ImprimiEvento(pXMLEvento: string);
  procedure TratarNFeDenegada();

  procedure LoadXML(RetWS: String; MyWebBrowser: TWebBrowser);
  function RetornarXMLNFe(pIdNota: integer): string;

  // Notas Fiscais Inutilizadas
  procedure AbrirQueryNotasInutilizadas(pModelo: string);
  procedure FecharQueryNotasInutilizadas();
  procedure InutilizarNotasFiscais(pSerie, pNrInicial, pNrFinal, pAno, pUsuario, pAmbiente: Integer; pModelo, pJustificativa, pStatus: string);
  procedure IncluirNotasInutilizadas(pSerie, pNrInicial, pNrFinal, pAno, pUsuario, pAmbiente: Integer; pModelo, pJustificativa, pStatus: string);

  // Relatorios
  procedure AbrirQueryRelatorioNotaFiscal(pTipoRel,
                                          pTipoNF,
                                          pEntradaSaida,
                                          pStatus,
                                          pNumeroNF,
                                          pNatOp,
                                          pDestRem,
                                          pCliente,
                                          pFornecedor,
                                          pProduto,
                                          pGrupo,
                                          pNumeroSerie,
                                          pMarca: string;
                                          pEmissaoInicial,
                                          pEmissaoFinal: TDate;
                                          pQuebrar: integer = 0);

  procedure FecharQueryRelatorioNotaFiscal;
  procedure AbrirQueryRelatorioNotaFiscalItem(pTipoRel,
                                              pTipoNF,
                                              pEntradaSaida,
                                              pStatus,
                                              pNumeroNF,
                                              pNatOp,
                                              pDestRem,
                                              pCliente,
                                              pFornecedor,
                                              pProduto,
                                              pGrupo,
                                              pNumeroSerie,
                                              pMarca: string;
                                              pEmissaoInicial,
                                              pEmissaoFinal: TDate);
  procedure FecharQueryRelatorioNotaFiscalItem;
  procedure AbrirQueryRelatorioNotaFiscalItemVendidos(pTipoRel,
                                                      pTipoNF,
                                                      pEntradaSaida,
                                                      pStatus,
                                                      pNumeroNF,
                                                      pNatOp,
                                                      pDestRem,
                                                      pCliente,
                                                      pFornecedor,
                                                      pProduto,
                                                      pGrupo,
                                                      pNumeroSerie,
                                                      pMarca: string;
                                                      pEmissaoInicial,
                                                      pEmissaoFinal: TDate);

  procedure AbrirQueryRelatorioNotaFiscalInutilizadas(pModelo, pNumeroSerie: string; pEmissaoInicial, pEmissaoFinal: TDate);
  procedure AbrirQueryRelatorioNotaFiscalResumoCFOP(pTipoRel,
                                                    pTipoNF,
                                                    pEntradaSaida,
                                                    pStatus,
                                                    pNumeroNF,
                                                    pNatOp,
                                                    pDestRem,
                                                    pCliente,
                                                    pFornecedor,
                                                    pProduto,
                                                    pGrupo,
                                                    pNumeroSerie,
                                                    pMarca: string;
                                                    pEmissaoInicial,
                                                    pEmissaoFinal: TDate);
  procedure AbrirQueryRelatorioNotaFiscalResumoPGTO(pTipoRel,
                                                    pTipoNF,
                                                    pEntradaSaida,
                                                    pStatus,
                                                    pNumeroNF,
                                                    pNatOp,
                                                    pDestRem,
                                                    pCliente,
                                                    pFornecedor,
                                                    pProduto,
                                                    pGrupo,
                                                    pNumeroSerie,
                                                    pMarca: string;
                                                    pEmissaoInicial,
                                                    pEmissaoFinal: TDate);

  // Importação de dados
  procedure AbrirQueryImportarNF(pNotaId: Integer);
  procedure AbrirQueryImportarNFItens(pNotaId: Integer);
  procedure ImportarDadosNotaFiscalEmitida(pNotaId: Integer; pCFOP: string = '');
  procedure ImportarDadosNotaFiscalEmitidaItens(pNotaId: Integer; pCFOP: string = '');

  procedure AlterarSelecaoNotasFiscais(pValor: string);
  procedure DesmarcarTodosNotasFiscais(pTransacao: TFDTransaction; pEmpresa: integer = 0);
  procedure EnviarEmailNfeSelecionadas(pDestinatario: String);
  procedure ImprimirNfeSelecionadas();
  procedure AtualizasStatusTodasNotas(pDispararErro: Boolean = True; pXML: string = '');
  function RetornarIdNFCe(pNumero, pSerie: integer): Integer;

  //NFCe
  procedure AbrirQueryListaNFCe(pECF: Integer);
  procedure FecharQueryListaNFCe();
  procedure AtualizasStatusTodasNFCe(pDispararErro: Boolean = True);
  procedure VerificarSelecaoNotasPendentesNFCe(pAcao: string);
  procedure DesmarcarTodosNotasFiscaisNFCe(pTransacao: TFDTransaction; pEmpresa: integer = 0);
  procedure AlterarSelecaoNFCe(pValor: string);
  procedure ImprimirNFCeSelecionadas();
  procedure EnviarXMLContabilidade();
  procedure EnviarEmailNFCeSelecionadas(pDestinatario: String);
  procedure EnviarEmailNFCe(pDestinatario: String);
  function RetornaQueryPesquisaPreVenda(): TFDQuery;
  procedure FiltrarQueryNFCe(pStatus, pTipoEmissao, pNumero, pNumeroPDV, pNatOp, pDestinatario, pCliente,
                             pFornecedor, pTipoProd, pChassi, pProduto, pFormaRecebimento :string; pDataInicial, pDataFinal: TDate);
  procedure CarregarConfiguracaoNFCe();
  procedure CarregarConfiguracaoBalanca();
  procedure AbrirQueryConfigNFCe(pNFCe: Integer);
  procedure FecharQueryConfigNFCe();
  Function VerificaSeProdutoFracionado(pNFCe: Integer; pUnidade: string): Integer;
  function AtualizarNCM(): Boolean;
  function AtualizarNCMGeral(pDataInicial, pDataFinal, pSaidaInicial, pSaidaFinal: TDate): Boolean;

  procedure AbrirQueryListaXMLContador;
  procedure FecharQueryListaXMLContador;
  procedure AtualizasQtdeAlterada(pProduto, pSequencia, pOrigem: Integer; pQtde: Currency);

  //Finalizando nfc-e
  function RetornarValorAplicarDescNFCe(pNFCe: Integer): Currency;
  procedure AcrescimoDescontoNFCe(pAcresDesc, pIndicador: string; pValor: Currency);
  procedure IncluirRecebimentosNFCe(pEspecie, pFormaNFCe, pFormaPgto: string; pValor, pValorDcto: Currency);
  procedure AbrirQueryListaRecebidosNFCe(pNFCe: integer);
  procedure FecharQueryListaRecebidosNFCe();
  function ProximaOrdemPgtoNFCe(pNFCe: Integer): Integer;
  function RetornarValorRecebidoNFCe(pId: Integer): Currency;
  procedure GerarFinanceiroNFCe(pPercComissao: Currency);
  procedure CancelarFinanceiroPrazoNFCe();
  procedure ExcluirRecebimentosGeradosNFCe(pOrigem: string; pIdOrigem: Integer; pTransacao: TFDTransaction);
  procedure GerarFinanceiroPrazoNFCe(pNrParcelas, pIntDias, pEntrada: Integer; pValor, pPercComissao: Currency);
  procedure GerarFinanceiroCartaoCreditoNFCe(pNrParcelas, pIntDias: Integer; pValor, pPercComissao: Currency);
  function VerificarPermissaoNFCe(pPermissao: string): Boolean;
  procedure CancelarFinalizacaoNFCe();
  procedure ExcluirRecebimentosNFCe(pNFCe: Integer);

  procedure AcrescimoDescontoNFCeItem(pAcresDesc, pIndicador: string; pValor: Currency);

  //Retorna soma
  procedure OnCalcFieldsNFCe();

  procedure AbrirQueryPesquisaClienteNFCe;
  procedure FecharQueryPesquisaClienteNFCe();
  procedure AbrirQueryPesquisaProdutoNFCe();
  procedure FecharQueryPesquisaProdutoNFCe();
  procedure PesquisarClienteNFCe(pValor: String);
  procedure AbrirListaFormaPagtoNFCe();
  procedure AbrirQueryPesquisaConvUNNFCe();
  procedure FecharQueryPesquisaConvUNNFCe();
  procedure PesquisarProdutoNFCe(pValor: String);
  procedure MostrarMensagem(pMensagem: string);

  procedure FiltrarQueryCancelarItemNFCe(pValor: String);

  //Importação pre-venda
  procedure AbrirQueryPesquisaOrcamento(pOrcamento: Integer);
  procedure FecharQueryPesquisaOrcamento();
  function BuscaDadosComanda(pComanda: Integer; pStatus: string): Integer;
  procedure GerarItensNFCe(pOrcamento: Integer);
  procedure IncluirNFCePreVenda(pIdNFCe, pIdPreVenda, pComanda: Integer; pStatusPreVenda: string);
  procedure AlterarStatusPreVenda(pIdPreVenda: Integer; pStatus: string; pTransacao: TFDTransaction);
  procedure RetornarPreVendaImporta(pIdNFCe: Integer);

  procedure RateiaDescontoItemNFCe(pIdNota: Integer; pValor : Currency);
  procedure RateiaAcrescimoItemNFCe(pIdNota: Integer; pValor : Currency);
  procedure CalcularDescontoTotalNFCe(pTipo: string; pValor: Currency);
  procedure CalcularAcrescimoTotalNFCe(pTipo: string; pValor: Currency);

  procedure AbrirQueryListaCidade;
  procedure FecharQueryListaCidade;

  procedure MovimentarCaixa(pMoeda, pOrigem: string; pValor: Currency; pIdOrigem, pCaixa: Integer);
  procedure IncluirSuprimentoSagria(pECF: Integer; pTipo, pEspecieMoeda, pObservacao: string; pValor: Currency; pCaixa: integer);
  procedure ImprimirSuprimentoSangria(pECF: Integer; pTipo, pEspecieMoeda, pObservacao: string; pValor: Currency);
  function RetornaStatusUltimaNFCe(pNFCe: integer): string;
  function RetornaTipoEmissaoUltimaNFCe(pNFCe: integer): string;
  function VerificarSeNFCeTemPgto(pNFCe: integer; pEspecieMoeda: string = ''): Integer;
  procedure AbrirQueryImpressaoPromissorias(pIdOrigem: Integer);
  procedure AbrirQueryImpressaoPromissoriasNFCe(pIdOrigem: Integer; pDocumento: string);

  //xml contador
  procedure AbrirQuerySelecionarXMLContador(pModelo, pSerie: Integer; pDataInicial, pDataFinal: TDate; pTipo: string);
  procedure SelecionarXMLContador(pSelecao: string; pModelo, pSerie: Integer; pDataInicial, pDataFinal: TDate; pTipo: string);
  function RetornaTotalXMLContadorSelecionado(pModelo, pSerie: Integer; pDataInicial, pDataFinal: TDate; pTipo: string): Integer;
  function VerificaXMLAssinado(pModelo, pSerie: Integer; pDataInicial, pDataFinal: TDate; pTipo: string): Boolean;

  //Deu duplicidade busca as informações
  function RetornarDadosDuplicidade(pCampo, pRetorno: string): string;

  procedure AlteraValorProdutoNFCeItem(pValor: Currency);
  function VerificaSeTemEstoque(): Currency;
  function VerificaSeProdutoPodeserFracionado(pQtde: Currency): Boolean;
  function CarregarConfiguracaoECF(): Integer;

  procedure AtualizarDadosNFCeSEFAZ(pChave, pProtocolo: string; pIdNFCe, pCNF: Integer);
  procedure AlteraTipoEmissaoNFCe(pTipo: Integer);
  function VerificarNFCePendentes(pSerie: Integer): Integer;
  procedure MovimentarEstoqueItemNF(pAcao : string; pNFCe, pSegItem, pProduto, pGrade: Integer; pQtde: Currency; pCustoDia: Currency = 0);

  //Intermediador
  procedure AbrirQueryListaIntermediador;

  //Local de Embarque
  procedure AbrirQueryListaLocalEmbarque;
  function RetornarQtdeTotalItens(pId: Integer): Currency;

  //Inutilização
  function RetornaUltimoNumeroNF(pModelo: string; pSerie: Integer): Integer;

  //Nota Referenciada
  procedure IncluirNotaReferenciada(pNota: Integer; pChave: string);
  procedure ExcluirNotaReferenciada(pNota: Integer; pChave: string);
  procedure AbrirQueryListaReferenciada(pAberturaItem: TParametro);
  function RetornarNotasFiscaisReferenciadas(): string;
  function BuscarInscricaoST(): string;

  //PowerBi
  procedure AbrirQueryRelatorioPowerBi(pProduto,
                                       pGrupo,
                                       pSubGrupo,
                                       pMarca: string;
                                       pDtInicial,
                                       pDtFinal: TDate);

  procedure AbrirQueryRelatorioCTe(pDataInicial, pDataFinal: TDate; pNatOp, pTransportador: string);

  procedure AbrirQueryListaAtualizarXML(pIdNota: Integer);
  procedure FecharQueryListaAtualizarXML();
  procedure AtualizarAssinado(pIdNota: Integer);
  Procedure AbrirQueryImportarNFe(pNumero: string; pDataInicial, pDataFinal: TDate);

  procedure AlterarSelecaoNFImportarEmpresa(pValor: string);
  procedure DesmarcarTodosNFImportarEmpresa(pTransacao: TFDTransaction; pEmpresa: integer = 0);
  procedure AlterarCaminhoXML(pId: Integer; pCaminho: string; pTransacao: TFDTransaction);

  function ProximoLoteNFe(): integer;
  procedure EnviarQtdeGondola(pQualQtde: Integer; pTransacao: TFDTransaction);
  function TransmitirNotaFiscalNovo(pTransacao: TFDTransaction;
                                    pImprimir: Boolean = False;
                                    pSincrono: Boolean = False;
                                    pIgnorarEmissaoAtrasada: Boolean = False;
                                    pRetransmitirSemProt: Boolean = False): String;
  function RetornarIDNotaFiscal(pModelo: string; pSerie, pNumero, pAmbiente: Integer): Integer;

  var
  // Querys para Lançar a Auditoria
    QryAnterior, QryNovo: TFDQuery;
    QryItemAnterior, QryItemNovo, QryDIAnterior, QryDINovo: TFDQuery;
    vAcaoManutencao: string; // Variavel que vai controlar a Ação do formulario de Manutenção
                                        // Importante para verificar se Manutenção Abriu como Edição grava Auditoria dos Itens


implementation

uses UClassRecebimento, UClassChequeRecebido, ShellApi, UClassAuditoria,
  UClassCFOP, UClassNCM, UClassCidade, UDMNFCe, UFrmNFCeLiberaAcao, UFrmProdutoNaoCadastrado, UDMCidade,
  UClassMovimentoCaixa, UClassTabelaPreco, UDMOrcamento, UClassOrcamento, UClassVendedor, UClassIntermediador,
  UClassLocalEmbarqueExterior, UManNFCe, UClassNotaFiscalEmitidaXML, UManEnviarXMLContador, UClassNotaFiscalEmitida115;


procedure AbrirQueryLista;
var
  SqlPadrao: String;
begin
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL);
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Clear;
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add(SqlPadrao);
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add(' where                                                        ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('     (tb_nota_fiscal.nf_empresa = :nf_empresa)                ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('   and                                                        ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('     (                                                        ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('         (tb_natureza_operacao.nop_emitir_receber <> ''R'')   ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('         or                                                   ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('         (tb_natureza_operacao.nop_emitir_receber is null)    ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('       )                                                      ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('    and                                                       ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('       (tb_nota_fiscal.nf_dt_emissao = :nf_dt_emissao)        ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add(' order by tb_nota_fiscal.nf_id desc         ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.ParamByName('nf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.ParamByName('nf_dt_emissao').AsDate := getDate;
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.Open();
end;

procedure FecharQueryLista;
begin
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.Close;
  if (DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active) then
    DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Commit;
end;

function RetornarQueryPesquisa(pEmitirReceber: String; pModelo: string = ''): TFDQuery;
var
  SqlPadrao: String;
begin
  DMNotaFiscalEmitida.fdqryPESQUISA_NOTA_FISCAL.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMNotaFiscalEmitida.fdqryPESQUISA_NOTA_FISCAL);
  DMNotaFiscalEmitida.fdqryPESQUISA_NOTA_FISCAL.SQL.Clear;
  DMNotaFiscalEmitida.fdqryPESQUISA_NOTA_FISCAL.SQL.Add(SqlPadrao);
  DMNotaFiscalEmitida.fdqryPESQUISA_NOTA_FISCAL.SQL.Add(' where (tb_nota_fiscal.nf_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');

  if (pEmitirReceber <> EmptyStr) then
    DMNotaFiscalEmitida.fdqryPESQUISA_NOTA_FISCAL.SQL.Add(' and  (tb_natureza_operacao.nop_emitir_receber = ' + QuotedStr(pEmitirReceber) + ') ');

  // Se a Query de manutenção estiver ativa não mostrar o registro que está sendo utilizado na tela de pesquisa
  if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL.Active) then
    DMNotaFiscalEmitida.fdqryPESQUISA_NOTA_FISCAL.SQL.Add(' and  (tb_nota_fiscal.nf_id <> ' + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsString + ') ');

  if (pModelo <> EmptyStr) then
    DMNotaFiscalEmitida.fdqryPESQUISA_NOTA_FISCAL.SQL.Add(' and  (tb_nota_fiscal.nf_modelo = ' + pModelo + ') ');

  DMNotaFiscalEmitida.fdqryPESQUISA_NOTA_FISCAL.SQL.Add(' order by tb_nota_fiscal.nf_id desc ');
  Result := DMNotaFiscalEmitida.fdqryPESQUISA_NOTA_FISCAL;
end;

procedure FecharQueryPesquisa;
begin
  DMNotaFiscalEmitida.fdqryPESQUISA_NOTA_FISCAL.Close;
end;

procedure FiltrarQueryNotaFiscal(pStatus, pTipoEmissao, pNumero, pNumeroPDV, pNatOp, pDestinatario, pCliente, pFornecedor, pTipoProd, pChassi, pProduto :string;
                                 pDataInicial, pDataFinal, pSaidaInicial, pSaidaFinal: TDate);
var
  SqlPadrao: String;
begin
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL);
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Clear;
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('select distinct                                                  ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('    tb_nota_fiscal.nf_selecionado,                               ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('    tb_nota_fiscal.nf_empresa,                                   ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('    tb_nota_fiscal.nf_id,                                        ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('    tb_nota_fiscal.nf_finalidade,                                ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('    tb_nota_fiscal.nf_entrada_saida,                             ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('    tb_nota_fiscal.nf_modelo,                                    ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('    tb_nota_fiscal.nf_serie,                                     ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('    tb_nota_fiscal.nf_subserie,                                  ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('    tb_nota_fiscal.nf_numero,                                    ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('    tb_nota_fiscal.nf_dt_emissao,                                ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('    tb_nota_fiscal.nf_dt_lancamento,                             ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('    tb_nota_fiscal.nf_natureza_operacao,                         ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('    tb_nota_fiscal.nf_pedido_venda,                              ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('    tb_nota_fiscal.nf_pre_venda,                                 ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('    tb_nota_fiscal.nf_data_saida,                                ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('    tb_nota_fiscal.nf_hora_saida,                                ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('    tb_nota_fiscal.nf_cliente,                                   ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('    tb_nota_fiscal.nf_fornecedor,                                ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('    tb_nota_fiscal.nf_volume,                                    ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('   tb_nota_fiscal.nf_especie,                                    ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('   tb_nota_fiscal.nf_marca,                                      ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('   tb_nota_fiscal.nf_numeracao,                                  ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('   tb_nota_fiscal.nf_peso_liquido,                               ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('   tb_nota_fiscal.nf_peso_bruto,                                 ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('   tb_nota_fiscal.nf_transportador,                              ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('   tb_nota_fiscal.nf_placa,                                      ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('   tb_nota_fiscal.nf_tipo_frete,                                 ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('   tb_nota_fiscal.nf_forma_pagto,                                ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('   tb_nota_fiscal.nf_dados_adicionais,                           ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('   tb_nota_fiscal.nf_valor_bc_icms_frete,                        ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('   tb_nota_fiscal.nf_valor_icms_frete,                           ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('   tb_nota_fiscal.nf_valor_produtos,                             ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('   tb_nota_fiscal.nf_valor_bc_icms,                              ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('   tb_nota_fiscal.nf_valor_icms,                                 ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('   tb_nota_fiscal.nf_valor_bc_st,                                ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('   tb_nota_fiscal.nf_valor_st,                                   ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('   tb_nota_fiscal.nf_valor_bc_ipi,                               ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('   tb_nota_fiscal.nf_valor_ipi,                                  ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('   tb_nota_fiscal.nf_valor_despesas,                             ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('   tb_nota_fiscal.nf_valor_desconto,                             ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('   tb_nota_fiscal.nf_valor_frete,                                ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('   tb_nota_fiscal.nf_valor_seguro,                               ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('   tb_nota_fiscal.nf_valor_total,                                ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('   tb_nota_fiscal.nf_aliq_cred_icms,                             ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('   tb_nota_fiscal.nf_valor_cred_icms,                            ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('   tb_nota_fiscal_nfe.nfe_chave_acesso,                          ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('   tb_nota_fiscal_nfe.nfe_cod_retorno,                           ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('   tb_nota_fiscal_nfe.nfe_caminho_pdf,                           ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('   tb_nota_fiscal_nfe.nfe_caminho_xml,                           ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('   tb_nota_fiscal_nfe.nfe_msg_retorno,                           ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('   tb_nota_fiscal_nfe.nfe_xml,                                   ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('   coalesce(tb_cliente.cli_id, tb_fornecedor.for_id) as nf_cod_dest, ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('   case when coalesce(tb_nota_fiscal.nf_cliente_avulso, ''N'') <> ''S'' then coalesce(''CLI: ''||tb_cliente.cli_rsocial_nome, ''FOR: ''||tb_fornecedor.for_rsocial_nome) ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('                                                       else ''CLI: '' || tb_nota_fiscal.nf_avulso_razao                                                 ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('   end as nf_destinatario,                                       ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('   case tb_natureza_operacao.nop_destinatario_remetente when ''C'' then tb_estado_cli.est_sigla                    ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('                                                        when ''F'' then tb_estado_for.est_sigla                    ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('                                                        end as nf_uf_estado_destinatario,                          ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('   tb_fornecedor.for_rsocial_nome,                                                                                 ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('   tb_cliente.cli_rsocial_nome,                                                                                    ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('   case tb_natureza_operacao.nop_destinatario_remetente when ''C'' then tb_cliente.cli_email                       ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('                                                        when ''F'' then tb_fornecedor.for_email                    ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('                                                        end as nf_email_dest,                                      ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('   tb_nota_fiscal.nf_status,                                                                                       ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('   tb_natureza_operacao.nop_descricao_nf,                                                                          ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('   tb_natureza_operacao.nop_cfop,                                                                                  ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('   tb_nota_fiscal.nf_carga,                                                                                        ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('   tb_natureza_operacao.nop_gera_financeiro                                                                        ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add(' from tb_nota_fiscal                                                                                               ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('  left outer join tb_cliente on (tb_nota_fiscal.nf_empresa = tb_cliente.cli_empresa) and (tb_nota_fiscal.nf_cliente = tb_cliente.cli_id)                                                 ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('  left outer join tb_fornecedor on (tb_nota_fiscal.nf_empresa = tb_fornecedor.for_empresa) and (tb_nota_fiscal.nf_fornecedor = tb_fornecedor.for_id)                                     ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('  left outer join tb_natureza_operacao on (tb_nota_fiscal.nf_empresa = tb_natureza_operacao.nop_empresa) and (tb_nota_fiscal.nf_natureza_operacao = tb_natureza_operacao.nop_id)         ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('  left outer join tb_nota_fiscal_nfe on (tb_nota_fiscal.nf_empresa = tb_nota_fiscal_nfe.nfe_empresa) and (tb_nota_fiscal.nf_id = tb_nota_fiscal_nfe.nfe_notafiscal)                      ');

  if (pProduto <> EmptyStr) then
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('  left outer join tb_nota_fiscal_item on (tb_nota_fiscal.nf_empresa = tb_nota_fiscal_item.nfi_empresa) and (tb_nota_fiscal.nf_id = tb_nota_fiscal_item.nfi_nota_fiscal)                  ');

  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('  left outer join tb_cidade tb_cidade_for on (tb_cliente.cli_cidade = tb_cidade_for.cid_id)                                                                                              ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('  left outer join tb_estado tb_estado_for on (tb_cidade_for.cid_estado = tb_estado_for.est_id)                                                                                           ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('  left outer join tb_cidade tb_cidade_cli on (tb_cliente.cli_cidade = tb_cidade_cli.cid_id)                                                                                              ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('  left outer join tb_estado tb_estado_cli on (tb_cidade_cli.cid_estado = tb_estado_cli.est_id)                                                                                           ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add(' where                                                                       ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('   (tb_nota_fiscal.nf_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');
//  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add(' and (tb_nota_fiscal.nf_modelo <> ''65'')                  ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add(' and  ((tb_natureza_operacao.nop_emitir_receber <> ''R'') ');

  // Mostrar tb as notas sem natureza de operação (causadas por eero inesperado fechando sistma antes da escolha da nat op)
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add(' or  (tb_natureza_operacao.nop_emitir_receber is null))');

  if (pStatus <> EmptyStr) then
  begin
    if pStatus = 'T' then
    begin
      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add(' and ((tb_nota_fiscal.nf_status = ''T'')' );
      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add(' or (tb_nota_fiscal.nf_status = ''E''))' );
    end
    else
      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add(' and (tb_nota_fiscal.nf_status = ''' + pStatus + ''')' );
  end;

  if (pTipoEmissao <> EmptyStr) then
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add(' and (tb_nota_fiscal_nfe.nfe_forma_emissao = ' + pTipoEmissao + ')' );

  if (pNumero <> EmptyStr) then
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add(' and (tb_nota_fiscal.nf_numero = ' + pNumero + ')' );

  if (pNumeroPDV <> EmptyStr) then
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add(' and (tb_nota_fiscal.nf_pdv = ' + pNumeroPDV + ')' );

  if (pNatOp <> EmptyStr) then
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add(' and (tb_nota_fiscal.nf_natureza_operacao = ' + pNatOp + ')' );

  if (pDestinatario <> EmptyStr) then
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add(' and (tb_natureza_operacao.nop_destinatario_remetente = ''' + pDestinatario + ''')' );

  if (pCliente <> EmptyStr) then
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add(' and (tb_nota_fiscal.nf_cliente = ' + pCliente + ')' );

  if (pFornecedor <> EmptyStr) then
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add(' and (tb_nota_fiscal.nf_fornecedor = ' + pFornecedor + ')' );

  if (pTipoProd <> EmptyStr) then
  begin
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add(' and (tb_nota_fiscal.nf_id in( select  tb_nota_fiscal_item.nfi_nota_fiscal                              ');
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('                               from tb_nota_fiscal_item                                                 ');
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('                                 left outer join tb_nota_fiscal_item_veic on (tb_nota_fiscal_item.nfi_empresa = tb_nota_fiscal_item_veic.nfiv_empresa)                                                   ');
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('                                 and (tb_nota_fiscal_item.nfi_nota_fiscal = tb_nota_fiscal_item_veic.nfiv_nota_fiscal) and (tb_nota_fiscal_item.nfi_sequencia = tb_nota_fiscal_item_veic.nfiv_sequencia) ');
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('                               where  (tb_nota_fiscal_item.nfi_empresa = tb_nota_fiscal.nf_empresa)                      ');
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('                                 and (tb_nota_fiscal_item.nfi_tipo_produto = '+QuotedStr(pTipoProd)+')      ');

    if (pChassi <> EmptyStr ) then
      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('   and (tb_nota_fiscal_item_veic.nfiv_chassi = '+QuotedStr(pChassi)+')            ');

    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add(' ))');
  end;

  if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial)) then
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add(' and (tb_nota_fiscal.nf_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );

  if ((pSaidaInicial  > 0) and (pSaidaFinal >= pSaidaInicial)) then
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add(' and (tb_nota_fiscal.nf_data_saida between ' + TGlobal.GetInstance.DataSQL(pSaidaInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pSaidaFinal) + ')' );

  if (pProduto <> EmptyStr) then
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add(pProduto);

  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add(' order by tb_nota_fiscal.nf_id desc');

  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqlnfe.txt');

  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
var
  ObjNaturezaOperacao: TNaturezaOperacao;
begin
  // Abrir todas Querys Lookups Necessárias
  UClassNotaFiscalEmitida.AbrirQueryLookups();

  // Abrir Query Lista Itens
  UClassNotaFiscalEmitida.AbrirQueryListaItens(pAbertura);

  // Abrir Query Lista Cheques Recebidos
  UClassNotaFiscalEmitida.AbrirQueryListaCheques(pAbertura);

  // Abrir Query NFe
  UClassNotaFiscalEmitida.AbrirQueryNFe(pAbertura);

  // Abrir todas Querys Lookups Necessárias
  UClassNotaFiscalEmitida.AbrirQueryListaIntermediador();

  // Abrir todas Querys Lookups Necessárias
  UClassNotaFiscalEmitida.AbrirQueryListaLocalEmbarque();

  // Abrir todas Querys Notas Referenciadas
  UClassNotaFiscalEmitida.AbrirQueryListaReferenciada(pAbertura);

  // Abrir Query para manutenção da Nota Fiscal
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL.Close;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL.ParamByName('nf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL.ParamByName('nf_id').AsInteger := pAbertura.pInteger01;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL.Open;

  // Abrir Query Lista Recebimentos
  if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_PEDIDO_VENDA.AsInteger > 0) then
  begin
    pAbertura.pString01 := 'VENDA';
    pAbertura.pInteger02 := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_PEDIDO_VENDA.AsInteger;
  end
  else
  begin
    pAbertura.pString01 := 'NF.EMIT';
    pAbertura.pInteger02 := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
  end;

  if ((DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ORIGEM.AsString <> 'NFCE') and
     (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ORIGEM.AsString <> 'PRE-VENDA'))
  then
  begin
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> EmptyStr) then
      UClassNotaFiscalEmitida.AbrirQueryListaRecebimentos(pAbertura);
  end;

  if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString = '65') then
  begin
    //Abrir recebimento de quando vem da pre-venda
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ORIGEM.AsString <> 'NFCE') then
      UClassNotaFiscalEmitida.AbrirQueryListaRecebimentosNFCE();

    // Recebidos NFCe formulario
    UClassNotaFiscalEmitida.AbrirQueryListaRecebidosNFCe(pAbertura.pInteger01);

    try
      ObjNaturezaOperacao := UClassNaturezaOperacao.RetornarDadosNatOp(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger);

      if ObjNaturezaOperacao.NopGeraFinanceiro = 'S' then
        UClassNotaFiscalEmitida.AbrirQueryListaRecebimentos(pAbertura);
    finally
      FreeAndNil(ObjNaturezaOperacao);
    end;
  end
  else
    UClassNotaFiscalEmitida.AbrirQueryListaRecebimentos(pAbertura);
end;

procedure AbrirQueryLookups();
begin
  // Abrir Query para Lookup com Cliente
  UClassCliente.AbrirQueryPesquisa;
  // Abrir Query para Lookup com Fornecedor
  UClassFornecedor.AbrirQueryPesquisa;
  // Abrir Query para Lookup com Transportador
  UClassTransportador.AbrirQueryPesquisa;
end;

procedure FecharQueryLookups();
begin
  UClassCliente.FecharQueryPesquisa;
  UClassFornecedor.FecharQueryPesquisa;
  UClassTransportador.FecharQueryPesquisa;
end;

procedure FinalizarCadastro(Botao, Acao: string; pLocal: string = ''; pImportando: Boolean = False);
var
  vNotaID, vNotaNumero, vLocalNFCe: string; // Variavel para armazenar ID e Nome para Auditoria
  vAmbienteInu: Integer;
begin
  if (Botao = 'CON') then
  begin
    vNotaID   := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsString;
    vNotaNumero := 'NF: ' + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NUMERO.AsString;
    vLocalNFCe := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ORIGEM.AsString;
    if (Acao = 'I') or (Acao = 'A') then
    begin
      // Calcular totais NFe
      UClassNotaFiscalEmitida.CalcularValorNotaFiscal(Acao);

      // Se natureza operação da Nota permitir Baixar Estoque
      // Se os produtos não tiveremq acerto de estoque com data maior que a emissao da nota
      if ((DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') or (pLocal = 'PRE-VENDA'))
      then
      begin
        if (UClassNaturezaOperacao.RetornarDadosNatOp(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger).NopMovimentaEstoque = 'S') then
        begin
          UClassNotaFiscalEmitida.MovimentarEstoque(Acao);
        end;
      end;

      // Gravar Nota Fiscal
      if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL.State in [dsEdit, dsInsert]) then
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL.Post;

      // Gravar NFE
      if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFE.State in [dsEdit, dsInsert]) then
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFE.Post;

      // Comitar e fechar Transação
      if (DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active) then
        DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.CommitRetaining;
    end
    else
    if ((Acao = 'V') or (Acao = 'NFE')) then
    begin
      // Gravar Nota Fiscal
      if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL.State in [dsEdit, dsInsert]) then
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL.Post;

      // Gravar NFE
      if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFE.State in [dsEdit, dsInsert]) then
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFE.Post;

      // Comitar e fechar Transação
      if (DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active) then
        DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.CommitRetaining;
    end
    else
    if (Acao = 'E') then
    begin
      if (pImportando = False) then
      begin
        if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString = '65') then
        begin
          // Inutilizar NF-e
          try
            // Grava notas inutilizadas no bd
            if DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString = '65' then
              vAmbienteInu := TGlobal.GetInstance.EmpnWsAmbienteNFCe
            else
              vAmbienteInu := TGlobal.GetInstance.EmpnWsAmbiente;

            if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NUMERO.AsInteger > 0) then
              UClassNotaFiscalEmitida.InutilizarNotasFiscais(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_SERIE.AsInteger,
                                                             DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NUMERO.AsInteger,
                                                             DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NUMERO.AsInteger,
                                                             YearOf(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_DT_EMISSAO.AsDateTime),
                                                             TGlobal.GetInstance.UsuId,
                                                             vAmbienteInu,
                                                             DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString,
                                                             'ERRO NA DIGITACAO DO DOCUMENTO',
                                                             'D');
          except
            //
          end;
        end;
      end;

       // Excluir Financeiro Gerado
      UClassNotaFiscalEmitida.ExcluiFinanceiro();

      // Excluir Movimentação de Estoque feita pela Nota Fiscal
      UClassNotaFiscalEmitida.MovimentarEstoque(Acao);

       // Excluir Nota Fiscal Itens
      UClassNotaFiscalEmitida.ExcluirNotaFiscalItem(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger);

       // Excluir Nota Fiscal Cupom
      UClassNotaFiscalEmitida.ExcluirNotaFiscalCupom(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger);

      // Exclui Numero Nota Fiscal
      if (pImportando = False) then
      begin
        if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NUMERO.AsInteger > 0) then
          UClassNotaFiscalEmitida.ExcluirNumeroNotaFiscal(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString,
                                                          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_AMBIENTE.AsInteger,
                                                          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_SERIE.AsInteger);
      end;

      // Excluir NFE
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFE.Delete;

      // Excluir Nota Fiscal
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL.Delete;

      // Comitar e fechar Transação
      if (DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active) then
        DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.CommitRetaining;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      if Acao = 'NFE' then Acao := 'A';
      QryNovo := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL;
      UClassAuditoria.AuditarQuery('TB_NOTA_FISCAL',
                                   'NOTA FISCAL EMITIDA',
                                   vNotaID,
                                   vNotaNumero,
                                   Acao,
                                   getNow,
                                   QryAnterior,
                                   QryNovo,
                                   DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida,
                                   TGlobal.GetInstance.UsuId);
    end;
    // Comitar e fechar Transação
    if (DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active) then
      DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (Acao = 'I') then
    begin
//      if (not(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL.Active)) then
//        Exit;
      // Excluir Bordero Recebimento Itens
      UClassNotaFiscalEmitida.ExcluirNotaFiscalItem(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger);
      // Excluir Financeiro que já foram gerados
      UClassNotaFiscalEmitida.ExcluiFinanceiro();
      // Excluir Numero Nota Fiscal
      UClassNotaFiscalEmitida.ExcluirNumeroNotaFiscal(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString,
                                                      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_AMBIENTE.AsInteger,
                                                      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_SERIE.AsInteger);

      // Excluir NFE
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFE.Delete;
      // Excluir Nota Fiscal
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL.Delete;
      if (DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active) then
        DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Commit;
    end
    else
    begin
      if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFE.State in [dsEdit]) then
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFE.Cancel;
      if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL.State in [dsEdit]) then
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL.Cancel;
      if (DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active) then
        DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Rollback;
    end;
  end;
  // Fechar Query Lista Itens
  UClassNotaFiscalEmitida.FecharQueryListaItens;
  // Fechar Query Lista Cheques
  UClassNotaFiscalEmitida.FecharQueryListaCheques;
  // Fechar Query Lista Recebimentos
  UClassNotaFiscalEmitida.FecharQueryListaRecebimentos;
  // Fechar Query NFE
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFE.Close;
  // Fechar Query Manutenção Nota Fiscal
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL.Close;
  // Fechar Query Lookup
  UClassNotaFiscalEmitida.FecharQueryLookups;
  // Fehar Query que mostra auditoria do registro
  UClassAuditoria.FecharQueryAuditoriaRegistro;

  DMNotaFiscalEmitida.fdmtbMSG_FISCAIS.Close;

  DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Clear;

  if (DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active) then
    DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Commit;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.StartTransaction;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL.Close;
  vAcaoManutencao := Acao;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    UClassNotaFiscalEmitida.AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL.Insert;

    // 3 - Buscar o ultimo sequencial
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_NOTA_FISCAL');
    pAbertura.pInteger01 := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;

    // 4 - Preecher os campos chave
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString := 'D';
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_IMPORTACAO.AsString := 'N';
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_FINALIDADE.AsInteger := 1;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_DT_LANCAMENTO.AsDateTime := getNow;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_DT_EMISSAO.AsDateTime := getDate;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_DATA_SAIDA.AsDateTime := getDate;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_HORA_SAIDA.AsDateTime := Time;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VOLUME.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_PESO_LIQUIDO.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_PESO_BRUTO.AsFloat := 0;

    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_BC_ICMS_FRETE.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_ICMS_FRETE.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_PRODUTOS.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_BC_ICMS.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_ICMS.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_BC_ST.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_ST.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_BC_IPI.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_IPI.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_DESPESAS.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_DESCONTO.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_TIPO_FRETE.AsInteger := 1; // Frete Padrao FOB - Por conta do Destinatário
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_FRETE.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_SEGURO.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_USUARIO.AsFloat := TGlobal.GetInstance.UsuId;
    // Preencher Financeiro
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_RECEBER_AVISTA.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_RECEBER_APRAZO.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_RECEBIDO_DINHEIRO.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_RECEBIDO_CARTAO.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_RECEBIDO_CHEQUE.AsFloat := 0;

    //a nfce veio direto e não da pré venda
    if (pAbertura.pString01 = 'NFCE') then
    begin
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString := '65';

      if (pAbertura.pInteger03 > 0) then
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_SERIE.AsInteger := pAbertura.pInteger03
      else
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_SERIE.AsInteger := DMNFCe.fdqryTB_NFCeECF_NFCE_SERIE.AsInteger;

      if (DMNFCe.fdqryTB_NFCeECF_CODIGO_CONSUMIDOR.AsInteger > 0) then
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger       := DMNFCe.fdqryTB_NFCeECF_CODIGO_CONSUMIDOR.AsInteger
      else
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger       := DMOrcamento.fdqryTB_ECFECF_CODIGO_CONSUMIDOR.AsInteger;

      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_TIPO_FRETE.AsString     := '9';
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ENTRADA_SAIDA.AsString  := 'S';
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_FINALIDADE.AsInteger    := 1;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE_AVULSO.AsString := 'N';
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ORIGEM.AsString         := 'NFCE';
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ECF.AsInteger           := DMNFCe.fdqryTB_NFCeECF_ID.AsInteger;
    end;

    // 5 - Aplicar um commit não cíclico
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL.State in [dsEdit, dsInsert]) then
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL.Post;

    if (DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active) then
      DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.CommitRetaining;

    // 6 - Colocar o Query NFE em modo de edição
    UClassNotaFiscalEmitida.AbrirQuery(pAbertura);

    // 6 - Colocar o dataset em modo de edição
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL.Edit;

    // Query NFE
    // 1 - Query NFE Abre junto com Query da Nota Fiscal

    // 2 - Incluir o novo registro
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFE.Insert;

    // 3 - Buscar o ultimo sequencial
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_NOTAFISCAL.AsInteger := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_USUARIO.AsInteger := TGlobal.GetInstance.UsuId;

    if ((pAbertura.pString01 <> 'NFCE') and (pAbertura.pString01 <> 'NOTA')) then
    begin
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_AMBIENTE.AsInteger := TGlobal.GetInstance.EmpnWsAmbiente;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_FORMA_EMISSAO.AsInteger := TGlobal.GetInstance.EmpnGeralFormaEmissao;
    end
    else
    begin
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_AMBIENTE.AsInteger := TGlobal.GetInstance.EmpnWsAmbienteNFCe;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_FORMA_EMISSAO.AsInteger := TGlobal.GetInstance.EmpnGeralFormaEmissaoNFCe;
    end;

    // 5 - Aplicar um commit não cíclico
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFE.State in [dsEdit, dsInsert]) then
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFE.Post;

    if (DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active) then
      DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.CommitRetaining;

    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFE.Edit;
  end;
  if (Acao = 'A') or (Acao = 'NFE')then
  begin
    // 1 - Abrir o dataset
    UClassNotaFiscalEmitida.AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL.Edit;
    // 3 - Colocar o Query NFE em modo de edição
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFE.Edit;

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL.SQL.Text;
    QryAnterior.ParamByName('nf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('nf_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C') then
  begin
    // 1 - Abrir o dataset
    UClassNotaFiscalEmitida.AbrirQuery(pAbertura);
  end;
end;

procedure CalcularValorNotaFiscal(Acao: string);
begin
  if ((Acao = 'I') or (Acao = 'A') or (Acao = 'NFE')) then
  begin
    // Calcular Valor nOTA fISCAL
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ORIGEM.AsString = EmptyStr) then
      UClassNotaFiscalEmitida.OnCalcFields()
    else
      UClassNotaFiscalEmitida.OnCalcFieldsNFCe();

    // ICMS
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_BC_ICMS.AsCurrency := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_BC_ICMS.AsCurrency;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_ICMS.AsCurrency := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_ICMS.AsCurrency;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_ICMS_DESON.AsCurrency := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_ICMS_DESON.AsCurrency;

    // FCP
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_FCP_ICMS.AsCurrency := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_FCP_ICMS.AsCurrency;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_FCP_ST.AsCurrency := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_FCP_ST.AsCurrency;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_FCP_ST_RET.AsCurrency := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_FCP_ST_RET.AsCurrency;

    // ICMS Partilha entre UFs
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_FCP.AsCurrency := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_FCP.AsCurrency;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_ICMS_UF_ORIGEM.AsCurrency := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_ICMS_UF_ORIGEM.AsCurrency;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_ICMS_UF_DEST.AsCurrency := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_ICMS_UF_DEST.AsCurrency;

    // ST
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_BC_ST.AsCurrency := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_BC_ST.AsCurrency;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_ST.AsCurrency := TGlobal.GetInstance.Arredondar(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_ST.AsCurrency, 2);

    // IPI
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_BC_IPI.AsCurrency := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_BC_IPI.AsCurrency;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_IPI.AsCurrency := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_IPI.AsCurrency;

    // IPI DEVOLVIDO
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_IPI_DEVOLV.AsCurrency := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_IPI_DEVOLV.AsCurrency;

    // IRRF
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_BC_IRRF.AsCurrency := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_BC_IRRF.AsCurrency;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_IRRF.AsCurrency := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_IRRF.AsCurrency;

    // II
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_BC_II.AsCurrency := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_BC_II.AsCurrency;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_II.AsCurrency := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_II.AsCurrency;

    // PIS
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_PIS.AsCurrency := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_PIS.AsCurrency;

    // COFINS
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_COFINS.AsCurrency := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_COFINS.AsCurrency;

    // Total
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_PRODUTOS.AsCurrency := TGlobal.GetInstance.Arredondar(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_TOTAL_PRODUTOS.AsCurrency, 2);
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_FRETE.AsCurrency    := TGlobal.GetInstance.Arredondar(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_FRETE.AsCurrency, 2);
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_SEGURO.AsCurrency   := TGlobal.GetInstance.Arredondar(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_SEGURO.AsCurrency, 2);

    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_DESCONTO.AsCurrency := TGlobal.GetInstance.Arredondar(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_TOTAL_DESC.AsCurrency, 2);
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_DESPESAS.AsCurrency := TGlobal.GetInstance.Arredondar(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_TOTAL_ACREC.AsCurrency, 2);

    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsCurrency    := TGlobal.GetInstance.Arredondar(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_TOTAL_NOTA.AsCurrency, 2);

    // Peso
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ALTERAR_DADOS_VOLUME.AsString <> 'S') then
    begin
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_PESO_BRUTO.AsCurrency    := TGlobal.GetInstance.Arredondar(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_PESO_BRUTO.AsCurrency, 3);
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_PESO_LIQUIDO.AsCurrency    := TGlobal.GetInstance.Arredondar(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_PESO_LIQUIDO.AsCurrency, 3);
    end;

    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL_RECEBIDO.AsCurrency := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_TOTAL_RECEBIDO.AsCurrency;

    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ORIGEM.AsString = 'NFCE') then
    begin
      //Volume
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VOLUME.AsCurrency := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VOLUMES.AsCurrency;

      // Calcular valor faltante ou troco
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_FALTA.AsCurrency := (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_TOTAL_NOTA.AsCurrency -
                                                                           DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_TOTAL_RECEBIDO.AsCurrency);

      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL_RECEBIDO.AsCurrency := UClassNotaFiscalEmitida.RetornarValorRecebidoNFCe(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger);
    end
    else
    begin
      // Calcular Valor Financeiro Nota Fiscal
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL_RECEBER.AsCurrency := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_TOTAL_RECEBER.AsCurrency;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_RECEBIDO_CHEQUE.AsCurrency := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_RECEBIDO_CHEQUE.AsCurrency;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_RECEBER_APRAZO.AsCurrency := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_RECEBER_APRAZO.AsCurrency;
    end;
  end;
end;

procedure OnCalcFields();
var
  registro, RegistroCheque: TBookmark;
begin
  if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.Active) then
  begin
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_BC_ICMS.asFloat := 0.0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_ICMS.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_ICMS_DESON.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_BC_ST.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_ST.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_TOTAL_PRODUTOS.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_BC_IPI.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_IPI.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_BC_II.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_II.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_PIS.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_COFINS.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_TOTAL_DESC.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_TOTAL_ACREC.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_SEGURO.AsCurrency := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_FRETE.AsCurrency  := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_TOTAL_NOTA.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_PESO_BRUTO.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_PESO_LIQUIDO.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_METRAGEM_CUBICA.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_CRED_ICMS.AsFloat := 0;

    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_FCP.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_FCP_ICMS.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_FCP_ST.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_FCP_ST_RET.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_ICMS_UF_ORIGEM.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_ICMS_UF_DEST.AsFloat := 0;

    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_BC_IRRF.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_IRRF.AsFloat := 0;

    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_IPI_DEVOLV.AsFloat := 0;

    registro := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.GetBookmark;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.DisableControls;
    try
      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.First;
      while not(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.Eof) do
      begin
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_BC_ICMS.AsFloat := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_BC_ICMS.AsFloat +
                                                  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_BC.AsFloat;

        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_ICMS.AsFloat := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_ICMS.AsFloat +
                                                  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_VALOR.AsFloat;

        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_ICMS_DESON.AsFloat := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_ICMS_DESON.AsFloat +
                                                  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_DESON_VALOR.AsFloat;

        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_FCP.AsFloat := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_FCP.AsFloat +
                                                  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_VALOR.AsFloat;

        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_ICMS_UF_ORIGEM.AsFloat := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_ICMS_UF_ORIGEM.AsFloat +
                                                  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_UF_ORIGEM.AsFloat;

        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_ICMS_UF_DEST.AsFloat := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_ICMS_UF_DEST.AsFloat +
                                                  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_UF_DEST.AsFloat;

        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_BC_ST.AsFloat := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_BC_ST.AsFloat +
                                                  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ST_BC.AsFloat;

        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_ST.AsFloat := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_ST.AsFloat +
                                                  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ST_VALOR.AsFloat;

        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_TOTAL_PRODUTOS.AsFloat := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_TOTAL_PRODUTOS.AsFloat +
                                                  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_SUB_TOTAL.AsFloat;

        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_FCP_ICMS.AsFloat := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_FCP_ICMS.AsFloat +
                                                  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_ICMS_VALOR.AsFloat;

        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_FCP_ST.AsFloat := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_FCP_ST.AsFloat +
                                                  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_ST_VALOR.AsFloat;

        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_FCP_ST_RET.AsFloat := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_FCP_ST_RET.AsFloat +
                                                  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_VALOR.AsFloat;

        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_BC_IPI.AsFloat := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_BC_IPI.AsFloat +
                                                  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_IPI_BC.AsFloat;

        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_IPI.AsFloat := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_IPI.AsFloat +
                                                  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_IPI_VALOR.AsFloat;

        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_PIS.AsFloat := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_PIS.AsFloat +
                                                  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_PIS_VALOR.AsFloat;

        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_BC_II.AsFloat := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_BC_II.AsFloat +
                                                  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_BC_II.AsFloat;

        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_II.AsFloat := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_II.AsFloat +
                                                  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_II.AsFloat;

        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_COFINS.AsFloat := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_COFINS.AsFloat +
                                                  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_CONFINS_VALOR.AsFloat;

        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_TOTAL_DESC.AsFloat := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_TOTAL_DESC.AsFloat
                                                  + (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_DESCONTO.AsFloat
                                                  + DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_DESCONTO_RATEADO.AsFloat);

        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_TOTAL_ACREC.AsFloat := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_TOTAL_ACREC.AsFloat
                                                   + (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_DESPESAS.AsFloat
                                                   + DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_DESPESAS_RATEADO.AsFloat);

        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_SEGURO.AsCurrency := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_SEGURO.AsCurrency
                                                   + DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_SEGURO.AsCurrency;

        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_FRETE.AsCurrency := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_FRETE.AsCurrency
                                                   + DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_FRETE.AsCurrency;

        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_IPI_DEVOLV.AsFloat := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_IPI_DEVOLV.AsFloat +
                                                                              DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_DEV_VALOR_IPI.AsFloat;

        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_BC_IRRF.AsFloat := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_BC_IRRF.AsFloat +
                                                  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_BC_IRRF.AsFloat;

        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_IRRF.AsFloat := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_IRRF.AsFloat +
                                                  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_IRRF.AsFloat;

        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_TOTAL_NOTA.AsFloat := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_TOTAL_NOTA.AsFloat +
                                                  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_TOTAL.AsFloat;

        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_CRED_ICMS.AsFloat := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_CRED_ICMS.AsFloat +
                                                  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_CRED_VALOR.AsFloat;

        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_PESO_BRUTO.AsFloat := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_PESO_BRUTO.AsFloat +
                                                  (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_PESO_BRUTO.AsFloat *DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_QUANTIDADE.AsFloat);

        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_PESO_LIQUIDO.AsFloat := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_PESO_LIQUIDO.AsFloat +
                                                  (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_PESO_LIQUIDO.AsFloat * DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_QUANTIDADE.AsFloat);

        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_METRAGEM_CUBICA.AsFloat := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_METRAGEM_CUBICA.AsFloat +
                                                  (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_METRAGEM_CUBICA.AsFloat * DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_QUANTIDADE.AsFloat);

        DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.Next;
      end;
    finally
      if (Registro <> nil) and (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.RecordCount > 0) then
      begin
        DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.GotoBookmark(Registro);
        DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.FreeBookmark(Registro);
      end;
      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.EnableControls;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_TOTAL_NOTA.AsFloat := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_TOTAL_NOTA.AsFloat;
    end;
  end;

  // Financeiro
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_RECEBIDO_CHEQUE.AsFloat := 0;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_TOTAL_RECEBIDO.AsFloat := 0;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_RECEBER_APRAZO.AsFloat := 0;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_TOTAL_RECEBER.AsFloat        := 0;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_TOTAL_FINANCEIRO.AsFloat     := 0;

  // Cheques Recebidos
  if (DMNotaFiscalEmitida.fdqryLISTA_CHEQUE_RECEBIDO.Active) then
  begin
    registro := DMNotaFiscalEmitida.fdqryLISTA_CHEQUE_RECEBIDO.GetBookmark;
    DMNotaFiscalEmitida.fdqryLISTA_CHEQUE_RECEBIDO.DisableControls;
    DMNotaFiscalEmitida.fdqryLISTA_CHEQUE_RECEBIDO.First;
    while not(DMNotaFiscalEmitida.fdqryLISTA_CHEQUE_RECEBIDO.Eof) do
    begin
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_RECEBIDO_CHEQUE.AsFloat := (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_RECEBIDO_CHEQUE.AsFloat
                                                              + DMNotaFiscalEmitida.fdqryLISTA_CHEQUE_RECEBIDOCHR_VALOR_CHEQUE.AsFloat);

      DMNotaFiscalEmitida.fdqryLISTA_CHEQUE_RECEBIDO.Next;
    end;
    DMNotaFiscalEmitida.fdqryLISTA_CHEQUE_RECEBIDO.EnableControls;
    if (Registro <> nil) and (DMNotaFiscalEmitida.fdqryLISTA_CHEQUE_RECEBIDO.RecordCount > 0) then
    begin
      DMNotaFiscalEmitida.fdqryLISTA_CHEQUE_RECEBIDO.GotoBookmark(Registro);
      DMNotaFiscalEmitida.fdqryLISTA_CHEQUE_RECEBIDO.FreeBookmark(Registro);
    end;
  end;

  // Recebidos
  if (DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.Active) then
  begin
    registro := DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.GetBookmark;
    DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.DisableControls;
    DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.First;
    while not(DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.Eof) do
    begin
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_TOTAL_RECEBER.AsFloat := (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_TOTAL_RECEBER.AsFloat
                                                      + DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTOVALOR_DOCUMENTO.AsFloat);

      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_TOTAL_FINANCEIRO.AsFloat := (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_TOTAL_FINANCEIRO.AsFloat
                                                      + DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTOREC_VALOR.AsFloat);

      DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.Next;
    end;
    DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.EnableControls;
    if (Registro <> nil) and (DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.RecordCount > 0) then
    begin
      DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.GotoBookmark(Registro);
      DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.FreeBookmark(Registro);
    end;

    // Total Recebido
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_TOTAL_RECEBIDO.AsFloat := (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_RECEBIDO_CHEQUE.AsFloat
                                                          + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_RECEBIDO_DINHEIRO.AsFloat
                                                          + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_RECEBIDO_CARTAO.AsFloat);
    // Valor a Receber à Prazo
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_RECEBER_APRAZO.AsFloat := (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_TOTAL_RECEBER.AsFloat
                                                           - DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_TOTAL_RECEBIDO.AsFloat);
  end;
end;

function RetornaProximoNumeroNF(pModelo: string; pSerie: Integer): Integer;
var
  Query: TFDQuery;
  vProximoNumero: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBase.fdtrnsBase;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_nota_fiscal_numero.nfn_numero), 0) + 1 numero ');
    Query.SQL.Add('from tb_nota_fiscal_numero                                           ');
    Query.SQL.Add('where                                                                ');
    Query.SQL.Add('  (tb_nota_fiscal_numero.nfn_empresa = :nfn_empresa)                 ');
    Query.SQL.Add('  and (tb_nota_fiscal_numero.nfn_modelo = :nfn_modelo)               ');
    Query.SQL.Add('  and (tb_nota_fiscal_numero.nfn_serie = :nfn_serie)                 ');
    Query.SQL.Add('  and (tb_nota_fiscal_numero.nfn_ambiente = :nfn_ambiente)           ');

    Query.ParamByName('nfn_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nfn_modelo').AsString := pModelo;
    Query.ParamByName('nfn_serie').AsInteger := pSerie;

    if (pModelo <> '65') then
      Query.ParamByName('nfn_ambiente').AsInteger := TGlobal.GetInstance.EmpnWsAmbiente
    else
      Query.ParamByName('nfn_ambiente').AsInteger := TGlobal.GetInstance.EmpnWsAmbienteNFCe; // Ambiente de Transmissão informado na Configuração da Empresa

    Query.Open;                                                                          // 1 - PRODUÇÃO  2 - HOMOLOGAÇÃO

    if (UClassNotaFiscalEmitida.RetornaNumeroUltimaInutilizacao(pModelo, pSerie) >= Query.FieldByName('numero').AsInteger) then
      vProximoNumero := UClassNotaFiscalEmitida.RetornaNumeroUltimaInutilizacao(pModelo, pSerie) + 1
    else
      vProximoNumero := Query.FieldByName('numero').AsInteger;

   // Atualizar TB_NOTA_FISCAL_NUMERO
   Query.Close;
   Query.SQL.Clear;
   Query.SQL.Add(' insert into tb_nota_fiscal_numero (nfn_empresa,         ');
   Query.SQL.Add('                                    nfn_nota_fiscal,     ');
   Query.SQL.Add('                                    nfn_modelo,          ');
   Query.SQL.Add('                                    nfn_serie,           ');
   Query.SQL.Add('                                    nfn_numero,          ');
   Query.SQL.Add('                                    nfn_ambiente)        ');
   Query.SQL.Add('                            values (:nfn_empresa,        ');
   Query.SQL.Add('                                    :nfn_nota_fiscal,    ');
   Query.SQL.Add('                                    :nfn_modelo,         ');
   Query.SQL.Add('                                    :nfn_serie,          ');
   Query.SQL.Add('                                    :nfn_numero,         ');
   Query.SQL.Add('                                    :nfn_ambiente)       ');
   Query.ParamByName('nfn_empresa').AsInteger := TGlobal.GetInstance.EmpId;
   Query.ParamByName('nfn_nota_fiscal').AsInteger := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
   Query.ParamByName('nfn_modelo').AsString := pModelo;
   Query.ParamByName('nfn_serie').AsInteger := pSerie;
   Query.ParamByName('nfn_numero').AsInteger := vProximoNumero;

   if (pModelo <> '65') then
     Query.ParamByName('nfn_ambiente').AsInteger := TGlobal.GetInstance.EmpnWsAmbiente
   else
     Query.ParamByName('nfn_ambiente').AsInteger := TGlobal.GetInstance.EmpnWsAmbienteNFCe;

   Query.ExecSQL;
   if (DMBase.fdtrnsBase.Active) then
     DMBase.fdtrnsBase.Commit;
  finally
    FreeAndNil(Query);
  end;
  Result := vProximoNumero;
end;

function RetornaNumeroUltimaInutilizacao(pModelo: string; pSerie: Integer): Integer;
var
  Query: TFDQuery;
  vProximoNumero: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBase.fdtrnsBase;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select coalesce(max(tb_nota_fiscal_nfe_inut.nfein_nr_final), 0) as nfein_nr_final   ');
    Query.SQL.Add(' from tb_nota_fiscal_nfe_inut                                                        ');
    Query.SQL.Add(' where                                                                               ');
    Query.SQL.Add('   (tb_nota_fiscal_nfe_inut.nfein_empresa = :nfn_empresa)                            ');
    Query.SQL.Add('   and (tb_nota_fiscal_nfe_inut.nfein_modelo = :nfn_modelo)                          ');
    Query.SQL.Add('   and (tb_nota_fiscal_nfe_inut.nfein_serie = :nfn_serie)                            ');
    Query.SQL.Add('   and (tb_nota_fiscal_nfe_inut.nfein_ambiente = :nfn_ambiente)                      ');

    Query.ParamByName('nfn_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nfn_modelo').AsString := pModelo;
    Query.ParamByName('nfn_serie').AsInteger := pSerie;
    Query.ParamByName('nfn_ambiente').AsInteger := TGlobal.GetInstance.EmpnWsAmbienteNFCe;
    Query.Open;
    Result := Query.FieldByName('nfein_nr_final').AsInteger;
  finally
    FreeAndNil(Query);
  end;
end;

function RetornarValorRecebidoNFCe(pId: Integer): Currency;
var
  Query: TFDQuery;
  vProximoNumero: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBase.fdtrnsBase;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                                           ');
    Query.SQL.Add('     sum(coalesce(tb_nota_fiscal_pgto.nfpg_valor_pgto, 0)) as nfpg_valor_pgto     ');
    Query.SQL.Add(' from tb_nota_fiscal_pgto                                                         ');
    Query.SQL.Add(' where                                                                            ');
    Query.SQL.Add('    (                                                                             ');
    Query.SQL.Add('       (tb_nota_fiscal_pgto.nfpg_empresa = :nfpg_empresa)                         ');
    Query.SQL.Add('    and                                                                           ');
    Query.SQL.Add('       (tb_nota_fiscal_pgto.nfpg_nota_fiscal = :nfpg_nota_fiscal)                 ');
    Query.SQL.Add('    )                                                                             ');
    Query.ParamByName('nfpg_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nfpg_nota_fiscal').AsInteger := pId;
    Query.Open;
    Result := Query.FieldByName('nfpg_valor_pgto').AsCurrency;
  finally
    FreeAndNil(Query);
  end;
end;

procedure ExcluirNumeroNotaFiscal(pModelo : string; pAmbiente, pSerie : integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_nota_fiscal_numero               ');
    Query.SQL.Add(' where (nfn_empresa = :nfn_empresa) and          ');
    Query.SQL.Add('       (nfn_nota_fiscal = :nfn_nota_fiscal) and  ');
    Query.SQL.Add('       (nfn_modelo = :nfn_modelo) and            ');
    Query.SQL.Add('       (nfn_serie = :nfn_serie) and              ');
    Query.SQL.Add('       (nfn_numero = :nfn_numero) and            ');
    Query.SQL.Add('       (nfn_ambiente = :nfn_ambiente)            ');
    Query.ParamByName('nfn_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nfn_nota_fiscal').AsInteger := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
    Query.ParamByName('nfn_modelo').AsString := pModelo;
    Query.ParamByName('nfn_serie').AsInteger := pSerie;
    Query.ParamByName('nfn_numero').AsInteger := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NUMERO.AsInteger;
    Query.ParamByName('nfn_ambiente').AsInteger := pAmbiente;
    Query.ExecSQL;
    if (DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active) then
     DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.CommitRetaining;
  finally
    FreeAndNil(Query);
  end;
end;

procedure MovimentarEstoque(pAcao : string);
var
  objProdutoMov: TProdutoItem;
  objProdutoChassi: TProdutoVeicChassi;
  pAberturaVeiculo: TParametro;
  vStatus, vSaida: string;
  vSaidaNumero: Integer;
  vUltimaNotaSada: TNotaFiscalEmitida;
  vNatOp: TNaturezaOperacao;
begin
  // Se acao for INCLUIR ou ALTERAR ou EXCLUIR exclui toda movimentação existente para essa Nota Fiscal
  if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') then
  begin
    if (pAcao = 'I') or (pAcao = 'A') or (pAcao = 'E')then
    begin
      UClassProduto.ExcluirMovimentacaoEstoqueNF('NOTA',
                                                 DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger,
                                                 0,
                                                 DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida);
    end;
  end
  else
  begin
    if (pAcao = 'E')then
    begin
      UClassProduto.ExcluirMovimentacaoEstoqueNF('NFC-E',
                                                 DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger,
                                                 0,
                                                 DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida);
    end;
  end;

  // Se for igual a EXCLUI não processa
  if (pAcao <> 'E') then
  begin
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.DisableControls;
    try
      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.First;
      while not(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.Eof) do
      begin
        // Alimentar Objeto ProdutoItem para inclusão do registro de Movimentação
        objProdutoMov := TProdutoItem.Create;
        try
          objProdutoMov.PrdmProduto          := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_PRODUTO.AsInteger;
          objProdutoMov.PrdmOrigemMovimento  := 'NOTA';
          objProdutoMov.PrdmOrigemNumero     := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_NOTA_FISCAL.AsInteger;
          objProdutoMov.PrdmUsuario          := TGlobal.GetInstance.UsuId;
          objProdutoMov.PrdmQuantidade       := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_QTDE_ESTOQUE.AsFloat;
          objProdutoMov.PrdmDtLancamento     := getNow();
          objProdutoMov.PrdmCustoDia         := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_CUSTO.AsFloat;
          if (pAcao = 'I') or (pAcao = 'A') then
          begin
            objProdutoMov.PrdmDtMovimento      := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_DT_EMISSAO.AsDateTime;
            // Se for Inclusão de Nota de Saída
            if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ENTRADA_SAIDA.AsString = 'S') then
            begin
              objProdutoMov.PrdmTipo             := 'SAI';
              objProdutoMov.PrdmHistorico        := 'SAÍDA REFERENTE A NOTA FISCAL EMITIDA: '+ DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NUMERO.AsString +
                                                    ' SERIE: ' + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_SERIE.AsString;
            end
            else
            if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ENTRADA_SAIDA.AsString = 'E') then
            begin
              objProdutoMov.PrdmCustoUN          := TGlobal.GetInstance.Arredondar(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_TOTAL.AsFloat / DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_QTDE_ESTOQUE.AsFloat, 4);
              objProdutoMov.PrdmCusto            := TGlobal.GetInstance.Arredondar(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_TOTAL.AsFloat, 2);

              objProdutoMov.PrdmTipo             := 'ENT';
              objProdutoMov.PrdmHistorico        := 'ENTRADA REFERENTE A NOTA FISCAL EMITIDA: '+ DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NUMERO.AsString +
                                                    ' SERIE: ' + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_SERIE.AsString;
            end;
          end;
          // Se for Cancelamento
          if (pAcao = 'C') then
          begin
            if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_DATA_HORA_CANC.AsDateTime > 0) then
              objProdutoMov.PrdmDtMovimento      := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_DATA_HORA_CANC.AsDateTime
            else
              objProdutoMov.PrdmDtMovimento      := getDate;
            // Se for Cancelamento de uma nota de Saída lança movimentação de Entrada
            if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ENTRADA_SAIDA.AsString = 'S') then
            begin
              objProdutoMov.PrdmTipo           := 'ENT';
              objProdutoMov.PrdmHistorico      := 'ENTRADA REFERENTE AO CANCELAMENTO DA NOTA FISCAL DE SAÍDA: '+ DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NUMERO.AsString +
                                                  ' SERIE: ' + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_SERIE.AsString;
            end
            else
            // Se for Cancelamento de uma nota de Entrada lança movimentação de Saída
            if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ENTRADA_SAIDA.AsString = 'E') then
            begin
              objProdutoMov.PrdmTipo           := 'SAI';
              objProdutoMov.PrdmHistorico      := 'SAÍDA REFERENTE AO CANCELAMENTO DA NOTA FISCAL DE ENTRADA: '+ DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NUMERO.AsString +
                                                  ' SERIE: ' + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_SERIE.AsString;
            end;
          end;
          // Incluir Movimentação para o Produto
          UClassProduto.IncluirMovimentacaoProdutoNF(objProdutoMov, DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida);
        finally
          FreeAndNil(objProdutoMov);
        end;
        DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.Next;
      end;
    finally
      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.EnableControls;
    end;
  end;
end;

function RetornarNotaFiscalSaidaChassi(pChassi: string): TNotaFiscalEmitida;
var
  Query: TFDQuery;
  vNota: TNotaFiscalEmitida;
begin
  vNota := TNotaFiscalEmitida.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select  first 1                                                                         ');
    Query.SQL.Add('     tb_nota_fiscal.nf_natureza_operacao,                                                ');
    Query.SQL.Add('     tb_nota_fiscal.nf_id                                                                ');
    Query.SQL.Add(' from tb_nota_fiscal                                                                     ');
    Query.SQL.Add(' where                                                                                   ');
    Query.SQL.Add('    (                                                                                    ');
    Query.SQL.Add('       (tb_nota_fiscal.nf_empresa = :nf_empresa)                                         ');
    Query.SQL.Add('    and                                                                                  ');
    Query.SQL.Add('       (tb_nota_fiscal.nf_entrada_saida = ''S'')                                         ');
    Query.SQL.Add('    and                                                                                  ');
    Query.SQL.Add('       (tb_nota_fiscal.nf_status <> ''C'')                                               ');
    Query.SQL.Add('    and                                                                                  ');
    Query.SQL.Add('       (tb_nota_fiscal.nf_id in (select tb_nota_fiscal_item_veic.nfiv_nota_fiscal        ');
    Query.SQL.Add('                                 from tb_nota_fiscal_item_veic                           ');
    Query.SQL.Add('                                 where                                                   ');
    Query.SQL.Add('                                  (tb_nota_fiscal_item_veic.nfiv_empresa = :nf_empresa)  ');
    Query.SQL.Add('                                 and                                                     ');
    Query.SQL.Add('                                  (tb_nota_fiscal_item_veic.nfiv_nota_fiscal = nf_id)    ');
    Query.SQL.Add('                                  and                                                    ');
    Query.SQL.Add('                                  (tb_nota_fiscal_item_veic.nfiv_chassi = :nfiv_chassi)  ');
    Query.SQL.Add('                                )                                                        ');
    Query.SQL.Add('       )                                                                                 ');
    Query.SQL.Add('    )                                                                                    ');
    Query.SQL.Add(' order by tb_nota_fiscal.nf_id desc                                                      ');

    Query.ParamByName('nf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nfiv_chassi').AsString := pChassi;

    Query.open;
    Query.FetchAll;
    if (Query.RecordCount > 0) then
    begin
      vNota.NfNatOp := UClassNaturezaOperacao.RetornarDadosNatOp(Query.FieldByName('nf_natureza_operacao').AsInteger);
      vNota.NfId := Query.FieldByName('nf_id').AsInteger;
    end
    else
    begin
      vNota.NfId := 0;
    end;

  finally
    FreeAndNil(Query);
  end;
  Result := vNota;
end;

function MontarDadosAdicionaisObrigatorios(pNotaFiscal, pGrupoCFOP, pRedespacho, pTipoFreteRed: Integer; pValorTotal, pAliqCredIcms, pValorCreditoIcms: Currency; pTipoDest, pUF, vMsgNFCe: string): string;
var
  Query: TFDQuery;
  vValorTributos : TValorTributos;
  vDadosAdicionais: string;
  vGrupoTrib, vCFOP, vNCM, vTipoProd: string;
  vObjNCMTributacao: TNCMTributo;
  vTransportador: TTransportador;
begin
  vDadosAdicionais := EmptyStr;
  vValorTributos := CalcularTributosAprox(pNotaFiscal);

  if not(vMsgNFCe = EmptyStr) then
    vDadosAdicionais := vMsgNFCe + #13;

  if (TGlobal.GetInstance.EmpCrt = 1) then
    vDadosAdicionais := vDadosAdicionais + 'DOCUMENTO EMITIDO POR EMPRESA OPTANTE PELO SIMPLES NACIONAL.' + #13;

  if (TGlobal.GetInstance.EmpCrt = 1) and (pValorCreditoIcms > 0) then
    vDadosAdicionais := vDadosAdicionais + 'PERMITE O APROVEITAMENTO DO CRÉDITO DE ICMS NO VALOR DE R$' + FormatCurr(',0.00', pValorCreditoIcms) + ' CORRESPONDENTE À ALÍQUOTA DE ' + FormatCurr(',0.00', pAliqCredIcms) + '%, NOS TERMOS DO ART. 23 DA LEI COMPLEMENTAR 123.' + #13 ;

  vDadosAdicionais := vDadosAdicionais + 'TOTAL APROXIMADOS DE TRIBUTOS FEDERAIS: ' + FormatCurr(',0.00', vValorTributos.vTribNacionais) +  '('+ FormatCurr(',0.00', ((vValorTributos.vTribNacionais * 100) /pValorTotal))+'%)' +
                                         ', ESTADUAIS: ' +  FormatCurr(',0.00', vValorTributos.vTribEstaduais) +  '('+ FormatCurr(',0.00', ((vValorTributos.vTribEstaduais * 100) /pValorTotal))+'%)' +
                                         ' E MUNICIPAIS: ' + FormatCurr(',0.00', vValorTributos.vTribMunicipal) + '('+ FormatCurr(',0.00', ((vValorTributos.vTribMunicipal * 100) /pValorTotal))+'%). Fonte: IBPT. ' + #13;

  // Mensagens de acordo com Tabela de Tributos
  DMNotaFiscalEmitida.fdmtbMSG_FISCAIS.Open;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select distinct                            ');
    Query.SQL.Add('     tb_nota_fiscal_item.nfi_cfop,          ');
    Query.SQL.Add('     tb_nota_fiscal_item.nfi_ncm,           ');
    Query.SQL.Add('     tb_produto_tributo.prdt_tipo_produto,  ');
    Query.SQL.Add('     tb_produto_tributo.prdt_grupo_trib     ');
    Query.SQL.Add(' from tb_nota_fiscal_item                   ');
    Query.SQL.Add('    left outer join tb_produto_tributo on (tb_nota_fiscal_item.nfi_empresa = tb_produto_tributo.prdt_empresa) and (tb_nota_fiscal_item.nfi_produto = tb_produto_tributo.prdt_produto) ');
    Query.SQL.Add(' where                                                             ');
    Query.SQL.Add('       (tb_nota_fiscal_item.nfi_empresa = :nfi_empresa)            ');
    Query.SQL.Add('    and                                                            ');
    Query.SQL.Add('       (tb_nota_fiscal_item.nfi_nota_fiscal = :nfi_nota_fiscal)    ');

    Query.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nfi_nota_fiscal').AsInteger := pNotaFiscal;
    Query.Open;
    Query.First;

    while not(Query.Eof) do
    begin
       // Buscar por tipo de destinatario
       vObjNCMTributacao := UClassNCMGrupo.RetornarDadosTributo(Query.FieldByName('prdt_grupo_trib').AsInteger,
                                                                pGrupoCFOP,
                                                                Query.FieldByName('nfi_ncm').AsString,
                                                                pUF,
                                                                pTipoDest,
                                                                ifthen(Query.FieldByName('prdt_tipo_produto').AsString = '04', 'I', 'C'),
                                                                Query.FieldByName('nfi_cfop').AsString);
       // Nao encontrou bustar todos os destinatarios
       if (vObjNCMTributacao.NcmtNcm = EmptyStr) then
         vObjNCMTributacao := UClassNCMGrupo.RetornarDadosTributo(Query.FieldByName('prdt_grupo_trib').AsInteger,
                                                                pGrupoCFOP,
                                                                Query.FieldByName('nfi_ncm').AsString,
                                                                pUF,
                                                                'T',
                                                                ifthen(Query.FieldByName('prdt_tipo_produto').AsString = '04', 'I', 'C'),
                                                                Query.FieldByName('nfi_cfop').AsString);
      try
        if (vObjNCMTributacao.NcmtNcm <> EmptyStr) and (vObjNCMTributacao.NcmtMsg.NMsgId > 0) and not(DMNotaFiscalEmitida.fdmtbMSG_FISCAIS.Locate('MSG_ID', vObjNCMTributacao.NcmtMsg.NMsgId, [])) then
        begin
          DMNotaFiscalEmitida.fdmtbMSG_FISCAIS.Insert;
          DMNotaFiscalEmitida.fdmtbMSG_FISCAISMSG_ID.AsInteger      := vObjNCMTributacao.NcmtMsg.NMsgId;
          DMNotaFiscalEmitida.fdmtbMSG_FISCAISMSG_MENSAGEM.AsString := vObjNCMTributacao.NcmtMsg.NMsgMensagem;
          DMNotaFiscalEmitida.fdmtbMSG_FISCAIS.Post;
        end;
      finally
        FreeAndNil(vObjNCMTributacao);
      end;
      Query.Next;
    end;
    Query.Close;

    DMNotaFiscalEmitida.fdmtbMSG_FISCAIS.First;
    while not(DMNotaFiscalEmitida.fdmtbMSG_FISCAIS.Eof) do
    begin
      vDadosAdicionais := vDadosAdicionais + #13 + DMNotaFiscalEmitida.fdmtbMSG_FISCAISMSG_MENSAGEM.AsString;
      DMNotaFiscalEmitida.fdmtbMSG_FISCAIS.Next;
    end;
  finally
    FreeAndNil(Query);
    DMNotaFiscalEmitida.fdmtbMSG_FISCAIS.Close;
  end;

  // Valores Agrupados por CFOP
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select tb_nota_fiscal_item.nfi_cfop,                            ');
    Query.SQL.Add('       sum (tb_nota_fiscal_item.nfi_valor_total) as Total_Cfop  ');
    Query.SQL.Add('from tb_nota_fiscal_item                                        ');
    Query.SQL.Add('where                                                           ');
    Query.SQL.Add(' ( tb_nota_fiscal_item.nfi_empresa = :nfi_empresa )             ');
    Query.SQL.Add(' and ( tb_nota_fiscal_item.nfi_nota_fiscal = :nfi_nota_fiscal ) ');
    Query.SQL.Add('  group by tb_nota_fiscal_item.nfi_cfop                         ');
    Query.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nfi_nota_fiscal').AsInteger := pNotaFiscal;
    Query.Open;
    Query.First;
    while not(Query.Eof) do
    begin
      vDadosAdicionais := vDadosAdicionais + 'TOTAL CFOP ' + Query.FieldByName('nfi_cfop').AsString +': '
                         +FormatCurr(',0.00', Query.FieldByName('Total_Cfop').AsCurrency) + '.' + #13;

//      if (pAliqCredIcms > 0) and ((Query.FieldByName('nfi_cfop').AsString = '5102') or (Query.FieldByName('nfi_cfop').AsString = '6102')) then
//        vValorCreditoIcms := vValorCreditoIcms + (Query.FieldByName('Total_Cfop').AsCurrency * pAliqCredIcms / 100);

      Query.Next;
    end;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;

  if (pRedespacho > 0) then
  begin
    vTransportador := UClassTransportador.RetornarDadosTransportador(pRedespacho);
    try
      vDadosAdicionais := vDadosAdicionais + 'Redespacho: ' + vTransportador.TranspRSocialNome + ' ' + vTransportador.TranspEndereco
                          + ' ' + vTransportador.TranspNumero + ' ' + vTransportador.TranspBairro;

      if (vTransportador.TranspCidade.CidId > 0) then
        vDadosAdicionais := vDadosAdicionais  + ' ' + vTransportador.TranspCidade.CidNome + '-' + vTransportador.TranspCidade.CidUF;

      if (vTransportador.TranspTipoPessoa = 'J') then
        vDadosAdicionais := vDadosAdicionais + ' CNPJ: ' + TGlobal.GetInstance.FormatarCampo('CNPJ', vTransportador.TranspCnpjCpf) + ' I.E: ' + vTransportador.TranspIeRg + '.'
      else
      if (vTransportador.TranspTipoPessoa = 'F') then
        vDadosAdicionais := vDadosAdicionais + ' CPF: ' + TGlobal.GetInstance.FormatarCampo('CPF', vTransportador.TranspCnpjCpf) + ' R.G: ' + vTransportador.TranspIeRg + '.';


      case pTipoFreteRed of
        0 : vDadosAdicionais := vDadosAdicionais + ' Redespacho por conta do EMITENTE';
        1 : vDadosAdicionais := vDadosAdicionais + ' Redespacho por conta do DESTINATARIO';
        2 : vDadosAdicionais := vDadosAdicionais + ' Redespacho por conta de TERCEIROS';
      end;

      vDadosAdicionais := vDadosAdicionais + #13;
    finally
      FreeAndNil(vTransportador);
    end;
  end;

  Result := vDadosAdicionais;
end;

function RetornarDadosNotaFiscal(pNotaId: integer): TNotaFiscalEmitida;
var
  Query: TFDQuery;
  vNotaFiscal: TNotaFiscalEmitida;
begin
  vNotaFiscal := TNotaFiscalEmitida.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                    ');
    Query.SQL.Add('    tb_nota_fiscal.nf_id,                                 ');
    Query.SQL.Add('    tb_nota_fiscal.nf_natureza_operacao,                  ');
    Query.SQL.Add('    tb_nota_fiscal.nf_modelo,                             ');
    Query.SQL.Add('    tb_nota_fiscal.nf_serie,                              ');
    Query.SQL.Add('    tb_nota_fiscal.nf_numero,                             ');
    Query.SQL.Add('    tb_nota_fiscal.nf_dt_emissao,                         ');
    Query.SQL.Add('    tb_nota_fiscal.nf_valor_total,                        ');
    Query.SQL.Add('    tb_nota_fiscal_nfe.nfe_chave_acesso                   ');
    Query.SQL.Add('from tb_nota_fiscal                                       ');
    Query.SQL.Add('   left outer join tb_natureza_operacao on (tb_nota_fiscal.nf_empresa = tb_natureza_operacao.nop_empresa) and (tb_nota_fiscal.nf_natureza_operacao = tb_natureza_operacao.nop_id)');
    Query.SQL.Add('   left outer join tb_nota_fiscal_nfe on (tb_nota_fiscal.nf_empresa = tb_nota_fiscal_nfe.nfe_empresa) and (tb_nota_fiscal.nf_id = tb_nota_fiscal_nfe.nfe_notafiscal)  ');
    Query.SQL.Add('where                                                     ');
    Query.SQL.Add('      (tb_nota_fiscal.nf_empresa = :nf_empresa)           ');
    Query.SQL.Add('   and                                                    ');
    Query.SQL.Add('      (tb_nota_fiscal.nf_id = :nf_id)                     ');
    Query.ParamByName('nf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nf_id').AsInteger := pNotaId;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vNotaFiscal.NfId           := Query.FieldByName('nf_id').AsInteger;
      vNotaFiscal.NfNatOp        := UClassNaturezaOperacao.RetornarDadosNatOp(Query.FieldByName('nf_natureza_operacao').AsInteger);
      vNotaFiscal.NfModelo       := Query.FieldByName('nf_modelo').AsString;
      vNotaFiscal.NfSerie        := Query.FieldByName('nf_serie').AsInteger;
      vNotaFiscal.NfNumero       := Query.FieldByName('nf_numero').AsInteger;
      vNotaFiscal.NfDtEmissao    := Query.FieldByName('nf_dt_emissao').AsDateTime;
      vNotaFiscal.NfValorTotal   := Query.FieldByName('nf_valor_total').AsCurrency;
      vNotaFiscal.NfeChaveAcesso := Query.FieldByName('nfe_chave_acesso').AsString;
    end
    else
      vNotaFiscal.FNfId := 0;

    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vNotaFiscal;
end;

function VerificarAcertoEstoque(var msg: string; pNotaFiscal: integer): Boolean;
// Função que verifica se a Nota Recebida Tem algum produto que teve acerto de estoque com data maior que a data de emissão da nota
// Função importante para testar se durante edição da Nota Fiscal pode incluir alterar qtde ou excluir itens
var
  Query: TFDQuery;
begin
  msg := EmptyStr;
  Result := True;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                                                                                        ');
    Query.SQL.Add('     tb_nota_fiscal_item.nfi_produto,                                                                                          ');
    Query.SQL.Add('     tb_nota_fiscal_item.nfi_descricao,                                                                                        ');
    Query.SQL.Add('     tb_nota_fiscal.nf_dt_emissao                                                                                              ');
    Query.SQL.Add(' from tb_nota_fiscal_item                                                                                                      ');
    Query.SQL.Add('    left outer join tb_nota_fiscal on (tb_nota_fiscal_item.nfi_empresa = tb_nota_fiscal.nf_empresa) and (tb_nota_fiscal_item.nfi_nota_fiscal = tb_nota_fiscal.nf_id) ');
    Query.SQL.Add(' where                                                                                                                         ');
    Query.SQL.Add('    (                                                                                                                          ');
    Query.SQL.Add('       (tb_nota_fiscal_item.nfi_empresa = :nfi_empresa)                                                                        ');
    Query.SQL.Add('    and                                                                                                                        ');
    Query.SQL.Add('       (tb_nota_fiscal_item.nfi_nota_fiscal = :nfi_nota_fiscal)                                                                ');
    Query.SQL.Add('    and                                                                                                                        ');
    Query.SQL.Add('       (tb_nota_fiscal_item.nfi_produto in (select first 1                                                                     ');
    Query.SQL.Add('                                                 tb_produto_movimento_nf.pmnf_produto                                          ');
    Query.SQL.Add('                                             from tb_produto_movimento_nf                                                      ');
    Query.SQL.Add('                                             where                                                                             ');
    Query.SQL.Add('                                                   (tb_produto_movimento_nf.pmnf_empresa = :nfi_empresa)                       ');
    Query.SQL.Add('                                                and                                                                            ');
    Query.SQL.Add('                                                   (tb_produto_movimento_nf.pmnf_produto = tb_nota_fiscal_item.nfi_produto)    ');
    Query.SQL.Add('                                                and                                                                            ');
    Query.SQL.Add('                                                   (tb_produto_movimento_nf.pmnf_tipo = ''ACE'')                               ');
    Query.SQL.Add('                                                and                                                                            ');
    Query.SQL.Add('                                                   (tb_produto_movimento_nf.pmnf_dt_movimento >= tb_nota_fiscal.nf_dt_emissao) ');
    Query.SQL.Add('                                                  order by tb_produto_movimento_nf.pmnf_sequencia desc                         ');
    Query.SQL.Add('                                            )                                                                                  ');
    Query.SQL.Add('        )                                                                                                                      ');
    Query.SQL.Add('    )                                                                                                                          ');
    Query.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nfi_nota_fiscal').AsInteger := pNotaFiscal;
    Query.Open;
    if (Query.RecordCount > 0) then
      msg := 'Nota Fiscal Emitida não pode movimentar estoque. ' + sLineBreak + 'Os produtos abaixo possuem Acerto de estoque com data superior a Data de Emissão da Nota Fiscal:';
    while not(Query.Eof) do
    begin
      msg := msg + sLineBreak + Query.FieldByName('nfi_produto').AsString + ' - ' + Query.FieldByName('nfi_descricao').AsString;
      Result := False;
      Query.Next;
    end;
  finally
    Query.Close;
    FreeAndNil(Query);
  end;
end;

function RetornarStatuNotaFiscal(pNota: integer; pTransacao: TFDTransaction): string;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                    ');
    Query.SQL.Add('      tb_nota_fiscal.nf_status                             ');
    Query.SQL.Add(' from tb_nota_fiscal                                       ');
    Query.SQL.Add(' where                                                     ');
    Query.SQL.Add('       (tb_nota_fiscal.nf_empresa = :nf_empresa)           ');
    Query.SQL.Add('    and                                                    ');
    Query.SQL.Add('       (tb_nota_fiscal.nf_id = :nf_id) ');
    Query.ParamByName('nf_empresa').AsInteger := TGlobal.GetInstance.EmpId ;
    Query.ParamByName('nf_id').AsInteger      := pNota;
    Query.Open();
    Result := Query.FieldByName('nf_status').AsString;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

function VerificarNumeracaoExiste(pModelo: string; pSerie, pNumero, pId: Integer; pEmpresa: Integer = 0): Integer;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBase.fdtrnsBase;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                  ');
    Query.SQL.Add('     coalesce(tb_nota_fiscal.nf_id, 0) as id     ');
    Query.SQL.Add(' from tb_nota_fiscal                                     ');
    Query.SQL.Add('    left outer join tb_nota_fiscal_nfe on (tb_nota_fiscal.nf_empresa = tb_nota_fiscal_nfe.nfe_empresa) and (tb_nota_fiscal.nf_id = tb_nota_fiscal_nfe.nfe_notafiscal) ');
    Query.SQL.Add('    left outer join tb_natureza_operacao on (tb_nota_fiscal.nf_empresa = tb_natureza_operacao.nop_empresa) and (tb_nota_fiscal.nf_natureza_operacao = tb_natureza_operacao.nop_id)  ');
    Query.SQL.Add(' where                                                   ');
    Query.SQL.Add('       (tb_nota_fiscal.nf_empresa = :nf_empresa)         ');
    Query.SQL.Add('    and                                                  ');
    Query.SQL.Add('      (                                                  ');
    Query.SQL.Add('         (tb_natureza_operacao.nop_emitir_receber <> ''R'') ');
    Query.SQL.Add('        or                                                  ');
    Query.SQL.Add('         (tb_natureza_operacao.nop_emitir_receber is null)  ');
    Query.SQL.Add('       )                                                    ');
    Query.SQL.Add('    and                                                  ');
    Query.SQL.Add('       (tb_nota_fiscal.nf_id <> :nf_id)                  ');
    Query.SQL.Add('    and                                                  ');
    Query.SQL.Add('       (tb_nota_fiscal.nf_modelo = :nf_modelo)           ');
    Query.SQL.Add('    and                                                  ');
    Query.SQL.Add('       (tb_nota_fiscal.nf_serie = :nf_serie)             ');
    Query.SQL.Add('    and                                                  ');
    Query.SQL.Add('       (tb_nota_fiscal.nf_numero = :nf_numero)           ');
    Query.SQL.Add('    and                                                  ');
    Query.SQL.Add('       (tb_nota_fiscal_nfe.nfe_ambiente = :nfe_ambiente) ');


    Query.ParamByName('nf_empresa').AsInteger := IfThen(pEmpresa = 0, TGlobal.GetInstance.EmpId, pEmpresa);
    Query.ParamByName('nf_id').AsInteger := pID;
    Query.ParamByName('nf_modelo').AsString := pModelo;
    Query.ParamByName('nf_serie').AsInteger := pSerie;
    Query.ParamByName('nf_numero').AsInteger := pNumero;
    Query.ParamByName('nfe_ambiente').AsInteger := TGlobal.GetInstance.EmpnWsAmbiente;   // Ambiente de Transmissão informado na Configuração da Empresa
    Query.Open;                                                                          // 1 - PRODUÇÃO  2 - HOMOLOGAÇÃO
    Result := Query.FieldByName('id').AsInteger;
  finally
    FreeAndNil(Query);
  end;
end;

procedure VerificarSelecaoNotasPendentes(pAcao: string);
var
  registro, vPessoa: Integer;
  vFiltro: String;
  vModelo: integer;
  vExisteOffLine, vExisteErro: Boolean;
begin
  vExisteOffLine := False;
  vExisteErro := False;
  vFiltro := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.Filter;
  registro :=  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNF_ID.AsInteger;
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.DisableControls;
  try
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.Filtered := False;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.Filter := 'nf_selecionado = ''S''';
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.Filtered := True;
    if not(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.RecordCount > 0) then
      raise Exception.Create('Nenhuma Nota Fiscal foi selecionada.');


    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.First;
    vModelo := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNF_MODELO.AsInteger;
    while not(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.Eof) do
    begin
      if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNF_MODELO.AsInteger <> vModelo) then
        raise Exception.Create('Não é possível selecionar Notas Fiscais com modelos diferentes.');

//      if (pAcao = 'STATUS') then
//      begin
//        if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNF_STATUS.AsString <> 'D') and (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNF_STATUS.AsString <> 'P') then
//          raise Exception.Create('Só é possível atualizar status de notas Digitadas ou Pendentes de Retorno.');
//      end;

      if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNF_STATUS.AsString = 'E') then
        vExisteErro := True;


      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.Next;
    end;
  finally
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.Filtered := False;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.Filter := vFiltro;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.Filtered := True;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.Refresh;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.Locate('nf_id', registro);
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.Refresh;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.EnableControls;
  end;
end;

// Nota Fiscal Itens
procedure AbrirQueryListaItens(pAberturaItem: TParametro);
begin
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.Close;
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Clear;
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add(' select                                                                                                                                                   ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_empresa,                                                                                                                     ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_nota_fiscal,                                                                                                                 ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_sequencia,                                                                                                                   ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_produto,                                                                                                                     ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_descricao,                                                                                                                   ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_quantidade,                                                                                                                  ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_qtde_estoque,                                                                                                                ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_fator_conversao,                                                                                                             ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_qtde_conversao,                                                                                                              ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_unidade,                                                                                                                     ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_cfop,                                                                                                                        ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_cest,                                                                                                                        ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_ncm,                                                                                                                         ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_status,                                                                                                                      ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_produto_digitado,                                                                                                            ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_valor_unitario,                                                                                                              ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_custo,                                                                                                                       ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_valor_sub_total,                                                                                                             ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_valor_desconto,                                                                                                              ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_valor_despesas,                                                                                                              ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_valor_seguro,                                                                                                                ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_valor_frete,                                                                                                                 ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_valor_total,                                                                                                                 ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_icms_origem,                                                                                                                 ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_icms_csosn,                                                                                                                  ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_icms_cst,                                                                                                                    ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_icms_bc,                                                                                                                     ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_icms_red_bc,                                                                                                                 ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_icms_valor,                                                                                                                  ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_icms_aliq,                                                                                                                   ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_icms_cred_aliq,                                                                                                              ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_icms_cred_valor,                                                                                                             ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_icms_st_bc,                                                                                                                  ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_icms_st_mod_bc,                                                                                                              ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_icms_st_red_bc,                                                                                                              ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_icms_st_valor,                                                                                                               ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_icms_st_aliq,                                                                                                                ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_icms_mva,                                                                                                                    ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_icms_aliq_uf_dest,                                                                                                           ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_icms_partilha,                                                                                                               ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_icms_valor_difal,                                                                                                            ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_icms_valor_uf_dest,                                                                                                          ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_icms_valor_uf_origem,                                                                                                        ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_icms_bc_uf_dest,                                                                                                             ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_icms_aliq_inter,                                                                                                             ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_fcp_aliq,                                                                                                                    ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_fcp_valor,                                                                                                                   ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_ipi_cst,                                                                                                                     ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_ipi_bc,                                                                                                                      ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_ipi_valor,                                                                                                                   ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_ipi_aliq,                                                                                                                    ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_valor_impostos,                                                                                                              ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_tipo_produto,                                                                                                                ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_pis_cst,                                                                                                                     ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_pis_bc,                                                                                                                      ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_pis_aliq,                                                                                                                    ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_pis_valor,                                                                                                                   ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_confins_cst,                                                                                                                 ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_confins_bc,                                                                                                                  ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_confins_aliq,                                                                                                                ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_confins_valor,                                                                                                               ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_peso_liquido,                                                                                                                ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_peso_bruto,                                                                                                                  ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_metragem_cubica,                                                                                                             ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_bc_ii,                                                                                                                       ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_valor_ii,                                                                                                                    ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_valor_iof,                                                                                                                   ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_aliq_ii,                                                                                                                     ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_desp_aduaneiras,                                                                                                             ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_codigo_fci,                                                                                                                  ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_conteudo_importacao,                                                                                                         ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_fcp_bc,                                                                                                                      ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_perc_st,                                                                                                                     ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_fcp_st_ret_valor,                                                                                                            ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_fcp_st_ret_aliq,                                                                                                             ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_fcp_st_ret_bc,                                                                                                               ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_fcp_st_valor,                                                                                                                ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_fcp_st_aliq,                                                                                                                 ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_fcp_st_bc,                                                                                                                   ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_fcp_icms_valor,                                                                                                              ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_fcp_icms_aliq,                                                                                                               ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_fcp_icms_bc,                                                                                                                 ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_icms_substituo,                                                                                                              ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_icms_st_bc_ret,                                                                                                              ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_icms_st_valor_ret,                                                                                                           ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_icms_deson_valor,                                                                                                            ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_icms_valor_op,                                                                                                               ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_icms_dif_aliq,                                                                                                               ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_icms_dif_valor,                                                                                                              ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_mot_deson,                                                                                                                   ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_cod_benef,                                                                                                                   ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_valor_desconto_rateado,                                                                                                      ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_valor_despesas_rateado,                                                                                                      ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     (select first 1 tb_prod_codigo_barras.prdc_cod_barras from tb_prod_codigo_barras                                                                     ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('      where (tb_prod_codigo_barras.prdc_empresa = :nfi_empresa) and                                                                                       ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('            (tb_prod_codigo_barras.prdc_produto = tb_nota_fiscal_item.nfi_produto) and                                                                    ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('            (tb_prod_codigo_barras.prdc_principal =  ''S'')                                                                                               ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('      ) as prd_cod_barras,                                                                                                                                ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     case when (not tb_nota_fiscal_item.nfi_icms_csosn is null) then tb_nota_fiscal_item.nfi_icms_origem ||tb_nota_fiscal_item.nfi_icms_csosn             ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('          when (not tb_nota_fiscal_item.nfi_icms_cst is null) then tb_nota_fiscal_item.nfi_icms_origem ||tb_nota_fiscal_item.nfi_icms_cst                 ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     end as CST_CSOSN,                                                                                                                                    ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_ncm.ncm_status,                                                                                                                                   ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_pedido_venda.pev_cod_ped_cliente,                                                                                                                 ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_produto.prd_codigo_anp,                                                                                                                           ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_produto.prd_percentual_glp,                                                                                                                       ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_produto.prd_percentual_gas_nacional,                                                                                                              ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_produto.prd_percentual_gas_importado,                                                                                                             ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_produto.prd_preco_kg_icms,                                                                                                                        ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_produto.prd_kg_unid_glp,                                                                                                                          ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_produto.prd_desc_prod_anp,                                                                                                                        ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_pedido,                                                                                                                      ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_pedido_item,                                                                                                                 ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_dev_perc,                                                                                                                    ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_dev_valor_ipi,                                                                                                               ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_valor_bc_irrf,                                                                                                               ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_aliq_irrf,                                                                                                                   ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_valor_irrf,                                                                                                                  ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_prod_grupo.pgru_descricao,                                                                                                                        ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_prod_marca.pmar_descricao,                                                                                                                        ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_produto.prd_id,                                                                                                                                   ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_produto.prd_un_venda,                                                                                                                             ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_produto.prd_preco_venda,                                                                                                                          ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_descricao as prd_descricao                                                                                                   ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add(' from tb_nota_fiscal_item                                                                                                                                 ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('    left outer join tb_nota_fiscal on (tb_nota_fiscal_item.nfi_empresa = tb_nota_fiscal.nf_empresa) and (tb_nota_fiscal_item.nfi_nota_fiscal = tb_nota_fiscal.nf_id) ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('    left outer join tb_pedido_venda on (tb_nota_fiscal.nf_empresa = tb_pedido_venda.pev_empresa) and (tb_nota_fiscal.nf_pedido_venda = tb_pedido_venda.pev_id)       ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('    left outer join tb_produto on (tb_nota_fiscal_item.nfi_empresa = tb_produto.prd_empresa) and (tb_nota_fiscal_item.nfi_produto = tb_produto.prd_id)    ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('    left outer join tb_ncm on (tb_nota_fiscal_item.nfi_ncm = tb_ncm.ncm_codigo)  ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('    left outer join tb_prod_marca on (tb_produto.prd_empresa = tb_prod_marca.pmar_empresa) and (tb_produto.prd_marca = tb_prod_marca.pmar_id) ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('    left outer join tb_prod_grupo on (tb_produto.prd_empresa = tb_prod_grupo.pgru_empresa) and (tb_produto.prd_grupo = tb_prod_grupo.pgru_id) ');

  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add(' where                                                            ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('    (                                                             ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('       (tb_nota_fiscal_item.nfi_empresa = :nfi_empresa)           ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('    and                                                           ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('       (tb_nota_fiscal_item.nfi_nota_fiscal = :nfi_nota_fiscal)   ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('    )                                                             ');

  if (pAberturaItem.pString01 <> 'NFCE') then
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('   order by tb_nota_fiscal_item.nfi_sequencia                     ')
  else
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('   order by tb_nota_fiscal_item.nfi_sequencia desc                ');

  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.ParamByName('nfi_nota_fiscal').AsInteger := pAberturaItem.pInteger01;
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.Open();
end;

// Nota Fiscal Itens
procedure AtualizarQueryListaItens(pAberturaItem: TParametro);
begin
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.ParamByName('nfi_nota_fiscal').AsInteger := pAberturaItem.pInteger01;
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.Refresh();
end;

procedure FecharQueryListaItens();
begin
   DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.Close;
end;

procedure AbrirQueryListaIntermediador;
begin
  DMNotaFiscalEmitida.fdqryLISTA_INTERMEDIADOR.Close;
  DMNotaFiscalEmitida.fdqryLISTA_INTERMEDIADOR.Open();
end;

procedure AbrirQueryListaLocalEmbarque;
begin
  DMNotaFiscalEmitida.fdqryLISTA_LOCAL_EMBARQUE.Close;
  DMNotaFiscalEmitida.fdqryLISTA_LOCAL_EMBARQUE.Open();
end;

procedure FinalizarCadastroItem(Botao, Acao: string);
var
  mensagem: string;
  vNotaID, vNotaItem: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vNotaID   := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsString;
    vNotaItem := 'Item: ' + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO.AsString + ' - ' + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_DESCRICAO.AsString;
    if (Acao = 'I') then
    begin
      // Calcular totais Bordero
      UClassNotaFiscalEmitida.CalcularValorNotaFiscalItem(Acao);

      // Gravar Nota Item
      if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM.State in [dsEdit, dsInsert]) then
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM.Post;

      // Gravar DI
      if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_DI.Active) then
      begin
        if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_DI.State in [dsEdit, dsInsert]) then
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_DI.Post;
      end;
    end
    else
    if (Acao = 'V') or (Acao = 'A') then
    begin
      if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM.State in [dsEdit, dsInsert]) then
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM.Post;

      // Gravar DI
      if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_DI.Active) then
      begin
        if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_DI.State in [dsEdit, dsInsert]) then
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_DI.Post;
      end;
    end
    else
    if (Acao = 'E') then
    begin
      // Gravar DI
      if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_DI.Active) then
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_DI.Delete;

      // Excluir Nota Fiscal
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM.Delete;
    end;
    // Auditar se Estiver Alterando OS e Ação do Item for diferente de Visualizar
    if (vAcaoManutencao = 'A') and (Acao <> 'V') then
    begin
      QryItemNovo := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM;
      UClassAuditoria.AuditarQuery('TB_NOTA_FISCAL', 'NOTA FISCAL EMITIDA ITEM', vNotaID, vNotaItem, Acao, getNow, QryItemAnterior, QryItemNovo, DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida, TGlobal.GetInstance.UsuId);

      QryDINovo := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_DI;
      UClassAuditoria.AuditarQuery('TB_NOTA_FISCAL', 'NOTA FISCAL ITEM DI', vNotaID, vNotaItem, Acao, getNow, QryDIAnterior, QryDINovo, DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida, TGlobal.GetInstance.UsuId);
    end;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM.State in [dsEdit, dsInsert]) then
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM.Cancel;

    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_DI.State in [dsEdit, dsInsert]) then
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_DI.Cancel;
  end;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM.Close;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_DI.Close;
end;

procedure IniciarCadastroItem(Acao: string; pAbertura: TParametro);
begin
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger02 := 0;
    AbrirQueryItem(pAbertura);

    // 2 - Incluir o novo registro
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM.Insert;

    // 3 - Buscar o ultimo sequencial
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_NOTA_FISCAL.AsInteger := pAbertura.pInteger01;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_SEQUENCIA.AsInteger := UClassNotaFiscalEmitida.SequencialNotaFiscalItem(pAbertura.pInteger01);
    pAbertura.pInteger02 := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_SEQUENCIA.AsInteger;

    // 4 - Preecher os campos chave
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CFOP.AsString := pAbertura.pString01;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CST.AsString := '00';
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_QUANTIDADE.AsInteger := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_UNITARIO.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESCONTO.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESPESAS.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_TOTAL.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_BC.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_VALOR.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_ALIQ.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_BC.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_ALIQ.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_VALOR.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_BC.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_ALIQ.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_VALOR.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_BC.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_ALIQ.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_VALOR.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_SUB_TOTAL.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_IMPOSTOS.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CALCULA_IMPOSTO.AsString := 'S';

    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_BC_UF_DEST.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ_UF_DEST.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ_INTER.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_PARTILHA.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_DIFAL.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_UF_ORIGEM.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_BC_UF_DEST.AsFloat := 0;

    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_IMPORTACAO.AsString = 'S')  then
    begin
      AbrirQueryDI(pAbertura);
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_DI.Insert;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_DINFDI_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_DINFDI_NOTA_FISCAL.AsInteger := pAbertura.pInteger01;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_DINFDI_ITEM.AsInteger := pAbertura.pInteger02;
    end;

    // Abrir Memory Table de Observacoes fiscais
    DMNotaFiscalEmitida.fdmtbMSG_FISCAIS.Open;
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryItem(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM.Edit;

    // Copiar Query para Auditar
    QryItemAnterior := TFDQuery.Create(nil);
    QryItemAnterior.Connection := DMBase.fdconBase;
    QryItemAnterior.Transaction := DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida;
    QryItemAnterior.Close;
    QryItemAnterior.SQL.Clear;
    QryItemAnterior.SQL.Text := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM.SQL.Text;
    QryItemAnterior.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryItemAnterior.ParamByName('nfi_nota_fiscal').AsInteger := pAbertura.pInteger01;
    QryItemAnterior.ParamByName('nfi_sequencia').AsInteger := pAbertura.pInteger02;
    QryItemAnterior.Open;

    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_IMPORTACAO.AsString = 'S') then
    begin
      // 1 - Abrir o dataset
      AbrirQueryDI(pAbertura);
      // 2 - Colocar o dataset em modo de edição
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_DI.Edit;

      if not(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_DINFDI_EMPRESA.AsInteger > 0) then
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_DINFDI_EMPRESA.AsInteger := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_EMPRESA.AsInteger;

      if not(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_DINFDI_NOTA_FISCAL.AsInteger > 0) then
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_DINFDI_NOTA_FISCAL.AsInteger := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_NOTA_FISCAL.AsInteger;

      // Copiar Query para Auditar
      QryDIAnterior := TFDQuery.Create(nil);
      QryDIAnterior.Connection := DMBase.fdconBase;
      QryDIAnterior.Transaction := DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida;
      QryDIAnterior.Close;
      QryDIAnterior.SQL.Clear;
      QryDIAnterior.SQL.Text := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_DI.SQL.Text;
      QryDIAnterior.ParamByName('nfdi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
      QryDIAnterior.ParamByName('nfdi_nota_fiscal').AsInteger := pAbertura.pInteger01;
      QryDIAnterior.ParamByName('nfdi_item').AsInteger := pAbertura.pInteger02;
      QryDIAnterior.Open;
    end;

    // Abrir Memory Table de Observacoes fiscais
    DMNotaFiscalEmitida.fdmtbMSG_FISCAIS.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C')  then
  begin
    // 1 - Abrir o dataset
    AbrirQueryItem(pAbertura);
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_IMPORTACAO.AsString = 'S')  then
      AbrirQueryDI(pAbertura);
  end;
end;

procedure AbrirQueryItem(pAbertura: TParametro);
begin
  // Abrir Query para manutenção do Item Nf
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM.Close;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM.ParamByName('nfi_nota_fiscal').AsInteger := pAbertura.pInteger01;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM.ParamByName('nfi_sequencia').AsInteger := pAbertura.pInteger02;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM.Open;
end;

function SequencialNotaFiscalItem(pNotaFiscal: Integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_nota_fiscal_item.nfi_sequencia), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_nota_fiscal_item                                                   ');
    Query.SQL.Add('where                                                                              ');
    Query.SQL.Add('  (tb_nota_fiscal_item.nfi_empresa = :nfi_empresa) and                     ');
    Query.SQL.Add('  (tb_nota_fiscal_item.nfi_nota_fiscal = :nfi_nota_fiscal) ');
    Query.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nfi_nota_fiscal').AsInteger := pNotaFiscal;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

procedure ExcluirNotaFiscalItem(pNotaFiscal: integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida;

    // Exclui todos os Veiculos
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_nota_fiscal_item_veic       ');
    Query.SQL.Add(' where (nfiv_empresa = :nfiv_empresa) and     ');
    Query.SQL.Add('      (nfiv_nota_fiscal = :nfiv_nota_fiscal)  ');
    Query.ParamByName('nfiv_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nfiv_nota_fiscal').AsInteger := pNotaFiscal;
    Query.ExecSQL;
    if (DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active) then
      DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.CommitRetaining;

    // Exclui todos os itens
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_nota_fiscal_item            ');
    Query.SQL.Add(' where (nfi_empresa = :nfi_empresa) and     ');
    Query.SQL.Add('      (nfi_nota_fiscal = :nfi_nota_fiscal)  ');
    Query.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nfi_nota_fiscal').AsInteger := pNotaFiscal;
    Query.ExecSQL;
    if (DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active) then
      DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.CommitRetaining;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure ExcluirNotaFiscalCupom(pNotaFiscal: integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida;
    // Exclui Cupom
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_nota_fiscal_cupom           ');
    Query.SQL.Add(' where (nfc_empresa = :nfc_empresa) and     ');
    Query.SQL.Add('      (nfc_nota_fiscal = :nfc_nota_fiscal)  ');
    Query.ParamByName('nfc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nfc_nota_fiscal').AsInteger := pNotaFiscal;
    Query.ExecSQL;
    if (DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active) then
      DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.CommitRetaining;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure CalcularICMSItem();
var
  vBaseICMS: Currency;
begin
  vBaseICMS := TGlobal.GetInstance.Arredondar((DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_SUB_TOTAL.AsCurrency
                                                       - DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESCONTO.AsCurrency
                                                       + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESPESAS.AsCurrency
                                                       + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_SEGURO.AsCurrency
                                                       + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_FRETE.AsCurrency), 2);

  if (TGlobal.GetInstance.EmpcUsaRet = 'S') then
  begin
    // Se não calcula impostos não calcula BC
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CALCULA_IMPOSTO.AsString <> 'N') Then
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_BC.AsCurrency := vBaseICMS - DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_VALOR.AsCurrency;
  end
  else
  begin
    // Se não calcula impostos não calcula BC
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CALCULA_IMPOSTO.AsString <> 'N') Then
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_BC.AsCurrency := vBaseICMS;
  end;

  // Calcular Redução da BC se existir
  if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_RED_BC.AsCurrency > 0) then
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_BC.AsCurrency := (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_BC.AsCurrency -
                                                                          (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_BC.AsCurrency *
                                                                           DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_RED_BC.AsCurrency / 100));

  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR.AsCurrency := TGlobal.GetInstance.Arredondar((DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_BC.AsCurrency
                                                                                                      * (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ.AsCurrency / 100)), 2);
  //Calcular IRRF
  // Se não calcula impostos não calcula BC
  if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CALCULA_IMPOSTO.AsString <> 'N') Then
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_BC_IRRF.AsCurrency := vBaseICMS;

  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_IRRF.AsCurrency := TGlobal.GetInstance.Arredondar((DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_BC_IRRF.AsCurrency
                                                                                                      * (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ALIQ_IRRF.AsCurrency / 100)), 2);

  // Se tiver ICMS Diferido
  if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_DIF_ALIQ.AsCurrency > 0) then
  begin
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_OP.AsCurrency := TGlobal.GetInstance.Arredondar((DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_BC.AsCurrency
                                                                                                          * (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ.AsCurrency / 100)), 2);

    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_DIF_VALOR.AsCurrency := TGlobal.GetInstance.Arredondar((DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_OP.AsCurrency
                                                                                                          * (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_DIF_ALIQ.AsCurrency / 100)), 2);

    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR.AsCurrency := TGlobal.GetInstance.Arredondar((DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_OP.AsCurrency
                                                                                                           - DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_DIF_VALOR.AsCurrency), 2);

    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR.AsCurrency < 0) then
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR.AsCurrency := 0;
  end
  else
  begin // Icms sem diferimento
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR.AsCurrency := TGlobal.GetInstance.Arredondar((DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_BC.AsCurrency
                                                                                                          * (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ.AsCurrency / 100)), 2);

    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR.AsCurrency < 0) then
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR.AsCurrency := 0;

    // Calcular ICMS Desonerado
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_MOT_DESON.AsInteger > 0) then
    begin
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_DESON_VALOR.AsCurrency := (TGlobal.GetInstance.Arredondar((vBaseICMS * (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ.AsCurrency / 100)), 2)
                                                                                     - DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR.AsCurrency);
    end;

    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_DESON_VALOR.AsCurrency < 0) then
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_DESON_VALOR.AsCurrency := 0;
  end;

  // Calcular FCP
  if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ICMS_ALIQ.AsCurrency = 0) then
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ICMS_BC.AsCurrency := 0
  else
  begin
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ICMS_BC.AsCurrency := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_BC.AsCurrency;
  end;

  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ICMS_VALOR.AsCurrency := TGlobal.GetInstance.Arredondar((DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ICMS_BC.AsCurrency
                                                                                                       * (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ICMS_ALIQ.AsCurrency / 100)), 2);
  if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ICMS_VALOR.AsCurrency < 0) then
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ICMS_VALOR.AsCurrency := 0;
end;

procedure CalcularSTItem();
var
  vBaseICMSST: Currency;
vValorICMS, vBaseICMS: Currency;
begin
    vValorICMS := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR.AsCurrency;

    vBaseICMSST := 0;
    // IPI Compõem base de calculo de ST
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_ALIQ.AsCurrency > 0) then
    begin
      if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CALCULA_IMPOSTO.AsString <> 'N') then
      begin
        // Se Modalidade for MVA
        if ((DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_MOD_BC.AsInteger = 4) or
           not(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_MOD_BC.AsInteger > 0))
        Then
        begin
          vBaseICMSST := TGlobal.GetInstance.Arredondar((DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_SUB_TOTAL.AsCurrency
                                                     - DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESCONTO.AsCurrency
                                                     + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESPESAS.AsCurrency
                                                     + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_SEGURO.AsCurrency
                                                     + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_VALOR.AsCurrency
                                                     + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_DEV_VALOR_IPI.AsCurrency
                                                     + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_FRETE.AsCurrency), 2);

          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_BC.AsCurrency := vBaseICMSST + (vBaseICMSST * DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_MVA.AsCurrency / 100);
        end
        else
        begin
//          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_BC.AsCurrency := TGlobal.GetInstance.Arredondar(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_BC_FIXO.AsCurrency *
//                                                                                                                  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_QUANTIDADE.AsFloat, 2);
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_MVA.AsCurrency := 0;
        end;
      end;
    end;

    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CALCULA_IMPOSTO.AsString <> 'N') then
    begin
      // Calcular Redução da BC se existir
      if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_RED_BC.AsCurrency > 0) then
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_BC.AsCurrency := (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_BC.AsCurrency - (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_BC.AsCurrency * DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_RED_BC.AsCurrency / 100));


    end;
    // Calcular ST ((SubTotal * Aliquota ICMS ST / 100)-
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_VALOR.AsFloat := TGlobal.GetInstance.Arredondar((DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_BC.AsFloat
                                                                          * (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_ALIQ.AsFloat / 100))
                                                                          - vValorICMS, 2);

    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_VALOR.AsCurrency < 0) then
     DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_VALOR.AsCurrency := 0;

    // Calcular FCP ST
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_ALIQ.AsCurrency = 0) then
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_BC.AsCurrency := 0
    else
    begin
      if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CALCULA_IMPOSTO.AsString <> 'N') then
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_BC.AsCurrency := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_BC.AsCurrency;
    end;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_VALOR.AsCurrency := TGlobal.GetInstance.Arredondar((DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_BC.AsCurrency
                                                                                                         * (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_ALIQ.AsCurrency / 100))
                                                                                                         - DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_VALOR.AsCurrency, 2);
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_VALOR.AsCurrency < 0) then
   DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_VALOR.AsCurrency := 0;
//  end;

  // Alíquota suportada pelo Consumidor Final (Aliquota ST * Aliq FCP ST)
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PERC_ST.AsCurrency :=DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_ALIQ.AsCurrency
                                                                          +DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_ALIQ.AsCurrency;

end;

procedure CalcularPIS;
begin
  // Calcular PIS ((SubTotal + Outras Despezas) * (Aliquota PIS / 100))
  if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_ALIQ.AsCurrency = 0) then
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_BC.AsCurrency := 0
  else
  if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CALCULA_IMPOSTO.AsString <> 'N') Then
  begin
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_IMPORTACAO.AsString = 'S') then
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_BC.AsCurrency := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_SUB_TOTAL.AsCurrency
    else
    begin
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_BC.AsCurrency := TGlobal.GetInstance.Arredondar((DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_SUB_TOTAL.AsCurrency
                                                                                                          - DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESCONTO.AsCurrency
                                                                                                          + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESPESAS.AsCurrency
                                                                                                          + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_SEGURO.AsCurrency
                                                                                                          + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_FRETE.AsCurrency), 2);
      if (TGlobal.GetInstance.EmpcExcluirCMSBC = 'S') then
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_BC.AsCurrency := TGlobal.GetInstance.Arredondar(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_BC.AsCurrency
                                                                                                            - DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR.AsCurrency, 2);
    end;
  end;

  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_VALOR.AsCurrency := TGlobal.GetInstance.Arredondar((DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_BC.AsCurrency
                                                                                                       * (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_ALIQ.AsCurrency / 100)), 2);

end;

procedure CalcularCOFINS;
begin
  // Calcular COFINS ((SubTotal + Outras Despezas) * (Aliquota COFINS / 100))
  if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_ALIQ.AsCurrency = 0) then
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_BC.AsCurrency := 0
  else
  if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CALCULA_IMPOSTO.AsString <> 'N') Then
  begin
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_IMPORTACAO.AsString = 'S') then
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_BC.AsCurrency := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_SUB_TOTAL.AsCurrency
    else
    begin
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_BC.AsCurrency :=  TGlobal.GetInstance.Arredondar((DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_SUB_TOTAL.AsCurrency
                                                                                                         - DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESCONTO.AsCurrency
                                                                                                         + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESPESAS.AsCurrency
                                                                                                         + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_SEGURO.AsCurrency
                                                                                                         + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_FRETE.AsCurrency), 2);
      if (TGlobal.GetInstance.EmpcExcluirCMSBC = 'S') then
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_BC.AsCurrency := TGlobal.GetInstance.Arredondar(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_BC.AsCurrency
                                                                                                                - DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR.AsCurrency, 2);
    end;
  end;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_VALOR.AsCurrency := TGlobal.GetInstance.Arredondar((DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_BC.AsCurrency
                                                                                                           * (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_ALIQ.AsCurrency / 100)), 2);

end;

procedure CalcularPartilhaICMS;
begin
  // Calcular Partilha de ICMS em operações para consumidor Final não contrinbuinte
  if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_PARTILHA.AsCurrency > 0) then
  begin
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_BC_UF_DEST.AsCurrency := TGlobal.GetInstance.Arredondar((DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_SUB_TOTAL.AsCurrency
                                                                                - DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESCONTO.AsCurrency
                                                                                + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESPESAS.AsCurrency
                                                                                + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_SEGURO.AsCurrency
                                                                                + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_FRETE.AsCurrency), 2);

    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_BC.AsCurrency := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_BC_UF_DEST.AsCurrency;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_VALOR.AsCurrency :=  TGlobal.GetInstance.Arredondar((DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_BC_UF_DEST.AsCurrency
                                                                                                            * (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ALIQ.AsCurrency / 100)), 2);

    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ_UF_DEST.AsCurrency > DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ.AsCurrency) then
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_DIFAL.AsCurrency :=  TGlobal.GetInstance.Arredondar((DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_BC_UF_DEST.AsCurrency
                                                                                                            * ((DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ_UF_DEST.AsCurrency - DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ_INTER.AsCurrency) / 100)), 2)
    else
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_DIFAL.AsCurrency :=  0;

    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_DIFAL.AsCurrency > 0) then
    begin
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_UF_ORIGEM.AsCurrency := TGlobal.GetInstance.Arredondar((DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_DIFAL.AsCurrency
                                                                                                            * ((100 - DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_PARTILHA.AsCurrency) / 100)), 2);
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_UF_DEST.AsCurrency := TGlobal.GetInstance.Arredondar((DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_DIFAL.AsCurrency
                                                                                                            * ((DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_PARTILHA.AsCurrency) / 100)), 2)
    end;
  end
  else
  begin
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ_UF_DEST.AsCurrency :=  0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ALIQ.AsCurrency  :=  0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_VALOR.AsCurrency :=  0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_DIFAL.AsCurrency :=  0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_UF_ORIGEM.AsCurrency :=  0;
  end;
end;

procedure CalcularQtdeMovEstoque();
begin
  // Se fator de conversão for Multiplicar
  if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FATOR_CONVERSAO.AsString = 'M') then
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_ESTOQUE.AsFloat := (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_QUANTIDADE.AsFloat
                                                                                * DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_CONVERSAO.AsFloat)
  else // Se for Dividir
  if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FATOR_CONVERSAO.AsString = 'D') then
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_ESTOQUE.AsFloat := (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_QUANTIDADE.AsFloat
                                                                                / DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_CONVERSAO.AsFloat)
  else
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_ESTOQUE.AsFloat := (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_QUANTIDADE.AsFloat);

  // Garantir quantidade a baixar no estoque
  if not (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_ESTOQUE.AsFloat > 0) then
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_ESTOQUE.AsFloat := (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_QUANTIDADE.AsFloat);

end;

procedure CalcularGrupoRetencaoICMS();
var
  vProdTributo: TProdutoTributo;
  vObjCliente: TCliente;
  vRegime: string;
begin
  if (tglobal.GetInstance.EmpnGerarTagRepasseICMS <> 'S') then
  begin
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_SUBSTITUO.AsCurrency    := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_BC_RET.AsCurrency    := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_VALOR_RET.AsCurrency := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_BC.AsCurrency     := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_ALIQ.AsCurrency   := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_VALOR.AsCurrency  := 0;
    exit;
  end;

  try
    vObjCliente := UClassCliente.RetornarDadosCliente(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger,
                                                      '',
                                                      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString);

    vRegime := vObjCliente.CliRegime;
  finally
    FreeAndNil(vObjCliente);
  end;
  if (vRegime = 'C') then
    exit;

  // ST Retido
  vProdTributo := UClassProduto.RetornarDadosProdutoTributo(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO.AsInteger);
  try
    // Se CRT 1 - SIMPLES NACIONAL
    if ((TGlobal.GetInstance.EmpCrt = 1) or (TGlobal.GetInstance.EmpCrt = 4)) then
    begin
      if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CSOSN.AsString = '500') then
      begin
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_SUBSTITUO.AsCurrency    := TGlobal.GetInstance.Arredondar(vProdTributo.PrdtICMSValorRet * DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_ESTOQUE.AsFloat, 2);
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_BC_RET.AsCurrency    := TGlobal.GetInstance.Arredondar(vProdTributo.PrdtSTBCRet * DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_ESTOQUE.AsFloat, 2);
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_VALOR_RET.AsCurrency := TGlobal.GetInstance.Arredondar(vProdTributo.PrdtSTValorRet * DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_ESTOQUE.AsFloat, 2);

        if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') then
        begin
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_BC.AsCurrency     := TGlobal.GetInstance.Arredondar(vProdTributo.PrdtFCPSTBCRet * DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_ESTOQUE.AsFloat, 2);
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_ALIQ.AsCurrency   := TGlobal.GetInstance.Arredondar(vProdTributo.PrdtFCPSTAliqRet * DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_ESTOQUE.AsFloat, 2);
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_VALOR.AsCurrency  := TGlobal.GetInstance.Arredondar(vProdTributo.PrdtFCPSTValorRet * DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_ESTOQUE.AsFloat, 2);
        end
        else
        begin
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_BC.AsCurrency     := 0;
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_ALIQ.AsCurrency   := 0;
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_VALOR.AsCurrency  := 0;
        end;
      end;
    end
    else
    begin
      if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CST.AsInteger = 60) then
      begin
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_SUBSTITUO.AsCurrency    := TGlobal.GetInstance.Arredondar(vProdTributo.PrdtICMSValorRet * DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_ESTOQUE.AsFloat, 2);
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_BC_RET.AsCurrency    := TGlobal.GetInstance.Arredondar(vProdTributo.PrdtSTBCRet * DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_ESTOQUE.AsFloat, 2);
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_VALOR_RET.AsCurrency := TGlobal.GetInstance.Arredondar(vProdTributo.PrdtSTValorRet * DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_ESTOQUE.AsFloat, 2);

        if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') then
        begin
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_BC.AsCurrency     := TGlobal.GetInstance.Arredondar(vProdTributo.PrdtFCPSTBCRet * DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_ESTOQUE.AsFloat, 2);
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_ALIQ.AsCurrency   := TGlobal.GetInstance.Arredondar(vProdTributo.PrdtFCPSTAliqRet * DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_ESTOQUE.AsFloat, 2);
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_VALOR.AsCurrency  := TGlobal.GetInstance.Arredondar(vProdTributo.PrdtFCPSTValorRet * DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_ESTOQUE.AsFloat, 2);
        end
        else
        begin
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_BC.AsCurrency     := 0;
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_ALIQ.AsCurrency   := 0;
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_VALOR.AsCurrency  := 0;
        end;
      end;
    end;
  finally
    FreeAndNil(vProdTributo);
  end;
end;

procedure CalcularValorNotaFiscalItem(Acao: string);
var
  vBaseICMS: Currency; // Variavel para armazenar BC ICMS Sem redução para Calculo de ST
  vCSOSN: Integer;
begin
  if ((Acao = 'I') or (Acao = 'A')) then
  begin
    vCSOSN := StrToIntDef(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CSOSN.AsString, 500);

    // Calcular Valor Produtos ou SubTotal (Qtde * Unitário)
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_SUB_TOTAL.AsCurrency := TGlobal.GetInstance.Arredondar((DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_QUANTIDADE.AsFloat * DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_UNITARIO.AsFloat), 2);

    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CALCULA_IMPOSTO.AsString <> 'N') Then
    begin
      // Calcular Valores de impostos apenas se não for nota de Complemento
      if not(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_FINALIDADE.AsInteger in [2, 3]) then
      begin
        if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_IMPORTACAO.AsString = 'S') then
        begin
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_BC_II.AsCurrency := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_SUB_TOTAL.AsCurrency;
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_II.AsCurrency := TGlobal.GetInstance.Arredondar((DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_BC_II.AsCurrency
                                                                                                               * (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ALIQ_II.AsCurrency / 100)), 2);
        end;

        // Calcular IPI  (SubTotal * AliquotaIPI / 100)
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_BC.AsCurrency := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_SUB_TOTAL.AsCurrency + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_II.AsCurrency;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_VALOR.AsCurrency := TGlobal.GetInstance.Arredondar((DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_BC.AsCurrency
                                                                                                             * (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_ALIQ.AsCurrency / 100)), 2);

        // Calcular IRRF  (SubTotal * AliquotaIPI / 100)
        if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ALIQ_IRRF.AsCurrency > 0) then
        begin
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_BC_IRRF.AsCurrency := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_SUB_TOTAL.AsCurrency + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_II.AsCurrency;
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_IRRF.AsCurrency := TGlobal.GetInstance.Arredondar((DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_BC_IRRF.AsCurrency
                                                                                                                * (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ALIQ_IRRF.AsCurrency / 100)), 2);

//          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESCONTO_RATEADO.AsCurrency := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_IRRF.AsCurrency;
        end;

        // Se Empresa Não for Simples Nacional
        //if (TGlobal.GetInstance.EmpCrt <> 1) then
        if ((TGlobal.GetInstance.EmpCrt <> 1) and (TGlobal.GetInstance.EmpCrt <> 4)) then
        begin
          if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CST.AsInteger in [00, 10, 20, 51, 70, 90]) then
          begin
            // Calcular ICMS
            UClassNotaFiscalEmitida.CalcularICMSItem();
            // Calcula ST
            if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CST.AsInteger in [10, 70, 90]) then
              UClassNotaFiscalEmitida.CalcularSTItem();
          end
          else
          if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CST.AsInteger = 30) then
          begin
            // Calcula ST
            UClassNotaFiscalEmitida.CalcularSTItem();
          end
          else
          begin
            DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_BC.AsCurrency := 0;
            DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ.AsCurrency := 0;
            DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR.AsCurrency := 0;
            DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_RED_BC.AsCurrency := 0;
            DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_BC.AsCurrency := 0;
            DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_ALIQ.AsCurrency := 0;
            DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_VALOR.AsCurrency := 0;
            DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_RED_BC.AsCurrency := 0;
          end;
        end
        else
          // Se Empresa for CRT = 1 - Simples Nacional
        if ((TGlobal.GetInstance.EmpCrt = 1) or (TGlobal.GetInstance.EmpCrt = 4)) then
        begin
          // Se CSOCN 900 calcula ICMS
          if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CSOSN.AsString = '900') then
          begin
            // Calcular ICMS
            UClassNotaFiscalEmitida.CalcularICMSItem();
            // Calcula ST
            UClassNotaFiscalEmitida.CalcularSTItem();
          end
          else
          if (vCSOSN in [201, 202, 203]) then
          begin
            UClassNotaFiscalEmitida.CalcularSTItem();
          end
          else
          begin
            DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_BC.AsCurrency := 0;
            DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ.AsCurrency := 0;
            DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR.AsCurrency := 0;
            DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_RED_BC.AsCurrency := 0;
            DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_BC.AsCurrency := 0;
            DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_ALIQ.AsCurrency := 0;
            DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_VALOR.AsCurrency := 0;
            DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_RED_BC.AsCurrency := 0;
          end;
        end;

        // Partilha ICMS

        UClassNotaFiscalEmitida.CalcularPartilhaICMS;
        // PIS
        UClassNotaFiscalEmitida.CalcularPIS;
        // COFINS
        UClassNotaFiscalEmitida.CalcularCOFINS;
      end;
    end;

    // Soma dos Impostos do Item (ICMS + ST + IPI)
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_IMPOSTOS.AsCurrency := TGlobal.GetInstance.Arredondar((DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_VALOR.AsCurrency
                                                                                                               + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_VALOR.AsCurrency
                                                                                                               + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_VALOR.AsCurrency
                                                                                                               + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_DEV_VALOR_IPI.AsCurrency
                                                                                                               + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_II.AsCurrency
                                                                                                               + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_DESP_ADUANEIRAS.AsCurrency), 2);
    // Total Item (SubItem + IPI + ST - Desconto + Outras Despezas)
//    vBaseICMS
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_TOTAL.AsCurrency := TGlobal.GetInstance.Arredondar((DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_SUB_TOTAL.AsCurrency
                                                                                                              + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_VALOR.AsCurrency
                                                                                                              + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_DEV_VALOR_IPI.AsCurrency
                                                                                                              + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_II.AsCurrency
                                                                                                              + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_VALOR.AsCurrency
                                                                                                              + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_VALOR.AsCurrency
                                                                                                              - DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESCONTO.AsCurrency
                                                                                                              + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESPESAS.AsCurrency
                                                                                                              + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_SEGURO.AsCurrency
                                                                                                              + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_DESP_ADUANEIRAS.AsCurrency
                                                                                                              + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_FRETE.AsCurrency), 2);

     // Se nota for de importação demais impostos compoem a base de calculo do icms
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_IMPORTACAO.AsString = 'S') then
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_TOTAL.AsCurrency := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_TOTAL.AsCurrency
                                                                                + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_VALOR.AsCurrency
                                                                                + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_VALOR.AsCurrency;

    // Calcular Valor de Crédito de ICMS SN
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CRED_ALIQ.AsCurrency > 0) then
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CRED_VALOR.AsCurrency := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_TOTAL.AsCurrency *
                                                                                    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CRED_ALIQ.AsCurrency / 100;


    // Calcular Qtde que irá movimentar o estoque
    UClassNotaFiscalEmitida.CalcularQtdeMovEstoque;

    // Calcular Retenção ICMS
    UClassNotaFiscalEmitida.CalcularGrupoRetencaoICMS();
  end;
end;

procedure TributosComercio(pNatOp: TNaturezaOperacao; pProduto: TProduto; pUFDest, pRegime: String);
var
  vObjEstado: TEstado;
begin
  // Tributação
  if ((TGlobal.GetInstance.EmpCrt = 1) or (TGlobal.GetInstance.EmpCrt = 4)) then
  begin
    if (Copy(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CFOP.AsString, 1, 1) = '7') then
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CSOSN.AsString := '300'
    else
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CSOSN.AsString := pProduto.PrdProdTributo.PrdtIcmsCsosn;

    // Buscar CFOP
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CFOP.AsString := UClassCFOP.RetornarCFOP(pNatOp,
                                                                                             pProduto,
                                                                                             pUFDest,
                                                                                             DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString);

    if ((DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CFOP.AsString = '5102') and
       (pRegime = 'C'))
    then
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CSOSN.AsString := '102';

    //Se for nfc-e converto pra 5405
    if ((DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString = '65') and
       (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CFOP.AsString = '5403'))
    then
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CFOP.AsString := '5405';

    if (pProduto.PrdProdTributo.PrdtIcmsCsosn = '201') or
       (pProduto.PrdProdTributo.PrdtIcmsCsosn = '202') or
       (pProduto.PrdProdTributo.PrdtIcmsCsosn = '203')
    then
    begin
      vObjEstado := UClassCidade.RetornaDadosEstado(0, pUFDest);
      try
        if (vObjEstado.EstICMSAliq > 0) then
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ.AsFloat    := vObjEstado.EstICMSAliq
        else
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ.AsFloat    := pProduto.PrdProdTributo.PrdtIcmsStAliq;

        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_MOD_BC.AsString := pProduto.PrdProdTributo.PrdtIcmsStModBC;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_ALIQ.AsFloat := pProduto.PrdProdTributo.PrdtIcmsStAliq;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_MVA.AsFloat     := pProduto.PrdProdTributo.PrdtIcmsMVA;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_ALIQ.AsFloat  := pProduto.PrdProdTributo.PrdtFCPSTAliq;
      finally
        FreeAndNil(vObjEstado);
      end;
    end;
  end
  else
  begin
    // Tributação
    if (pProduto.PrdNCM <> EmptyStr) then
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_NCM.AsString    := pProduto.PrdNCM;

    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CFOP.AsString     := UClassCFOP.RetornarCFOP(pNatOp,
                                                                                                 pProduto,
                                                                                                 pUFDest,
                                                                                                 DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString);
    //Se for nfc-e converto pra 5405
    if ((DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString = '65') and
       (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CFOP.AsString = '5403'))
    then
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CFOP.AsString := '5405';

    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CST.AsString := pProduto.PrdProdTributo.PrdtIcmsCst;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_COD_BENEF.AsString   := pProduto.PrdProdTributo.PrdtCodBenef;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_MOT_DESON.AsInteger  := pProduto.PrdProdTributo.PrdtMotDeson;

    // Erro se não houver CST
    if (pProduto.PrdProdTributo.PrdtIcmsCst = EmptyStr) and (tglobal.GetInstance.EmpCrt <> 1) then
      raise Exception.Create('Produto: ' + IntToStr(pProduto.PrdID) + ' - ' + pProduto.PrdDescricao + sLineBreak +
                             'não possui CST cadastrada.');

    // ICMS
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ORIGEM.AsString      := pProduto.PrdProdTributo.PrdtIcmsOrigem;

    // Tributados
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CST.AsInteger in [00, 10, 20, 30, 51, 70, 90]) then
    begin
      if (pUFDest <> TGlobal.GetInstance.EstSigla) then
      begin
        vObjEstado := UClassCidade.RetornaDadosEstado(0, pUFDest);
        try
          // Se calcula FCI
          if (StrToIntDef(pProduto.PrdProdTributo.PrdtIcmsOrigem, 0) in [1, 2, 3, 8])  then
          begin
            DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ.AsFloat    := 4;
          end
          else
          begin
            if (vObjEstado.EstICMSAliq > 0) then
              DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ.AsFloat    := vObjEstado.EstICMSAliq
            else
              DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ.AsFloat    := pProduto.PrdProdTributo.PrdtIcmsAliq;
          end;
          if (pRegime = 'C') and (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ICMS_ALIQ.AsFloat > 0) then
          begin
            DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ICMS_ALIQ.AsFloat := vObjEstado.EstFCPAliq;
            // Importante pasa aliquota FCP ST ser a do cadastro de ESTADO
            pProduto.PrdProdTributo.PrdtFCPSTAliq := vObjEstado.EstFCPAliq;
          end;
        finally
          FreeAndNil(vObjEstado);
        end;
      end
      else
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ.AsFloat    := pProduto.PrdProdTributo.PrdtIcmsAliq;
     // FCP
      if (pRegime = 'C') then
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ICMS_ALIQ.AsFloat := pProduto.PrdProdTributo.PrdtFCPAliq
      else
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ICMS_ALIQ.AsFloat := 0;

      // Diferimento
      if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CST.AsInteger = 51) then
      begin
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_DIF_ALIQ.AsFloat    := pProduto.PrdProdTributo.PrdtDifAliq;
      end;
      // Só tem Reducao de BC se for cst 20, 51, 70 ou 90
      if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CST.AsInteger in [20, 51, 70, 90]) then
      begin
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_RED_BC.AsFloat     := pProduto.PrdProdTributo.PrdtIcmsRedBC;
      end;

      // Só tem aliquota de ST se for cst 10 ou 70
      if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CST.AsInteger in [10, 30, 70, 90]) then
      begin
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_MOD_BC.AsString := pProduto.PrdProdTributo.PrdtIcmsStModBC;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_ALIQ.AsFloat     := pProduto.PrdProdTributo.PrdtIcmsStAliq;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_MVA.AsFloat         := pProduto.PrdProdTributo.PrdtIcmsMVA;
        if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CST.AsInteger in [70, 90]) then
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_RED_BC.AsFloat := pProduto.PrdProdTributo.PrdtIcmsStRedBC;
        if (pRegime = 'C') then
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_ALIQ.AsFloat    := pProduto.PrdProdTributo.PrdtFCPSTAliq
        else
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_ALIQ.AsFloat    := 0;
      end;
    end;
  end;
end;


procedure TributosIndustria(pObjNCMTributacao: TNCMTributo; pProduto: TProduto; pRegime, pUF: String);
var
  vObjEstado: TEstado;
begin
  // Se CRT 1 - SIMPLES NACIONAL
  if ((TGlobal.GetInstance.EmpCrt = 1) or (TGlobal.GetInstance.EmpCrt = 4)) then
  begin
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CSOSN.AsString  := pObjNCMTributacao.NcmtIcmsCsosn;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CFOP.AsString        := pObjNCMTributacao.NcmtCfop;
    if (pObjNCMTributacao.NcmtIcmsCsosn = '201') or
       (pObjNCMTributacao.NcmtIcmsCsosn = '202') or
       (pObjNCMTributacao.NcmtIcmsCsosn = '203') or
       (pObjNCMTributacao.NcmtIcmsCsosn = '900') then
    begin
      vObjEstado := UClassCidade.RetornaDadosEstado(0, pUF);
      try
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ.AsFloat    := vObjEstado.EstICMSAliq;
      finally
        FreeAndNil(vObjEstado);
      end;

      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_MOD_BC.AsString := pObjNCMTributacao.NcmtIcmsStModBc;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_ALIQ.AsFloat   := pObjNCMTributacao.NcmtIcmsStAliq;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_MVA.AsFloat       := pObjNCMTributacao.NcmtIcmsSTMVA;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_ALIQ.AsFloat  := pObjNCMTributacao.NcmtFCPStAliq;
    end;
  end
  else
  begin
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CST.AsString    := pObjNCMTributacao.NcmtIcmsCst;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CFOP.AsString        := pObjNCMTributacao.NcmtCfop;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_COD_BENEF.AsString   := pObjNCMTributacao.NcmtCodBenef;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_MOT_DESON.AsInteger  := pObjNCMTributacao.NcmtMotDeson;
    // Tributados
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CST.AsInteger in [00, 10, 20, 30, 51, 70, 90]) then
    begin
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ.AsFloat    := pObjNCMTributacao.NcmtIcmsAliq;

      if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CST.AsInteger in [20, 51, 70, 90]) then
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_RED_BC.AsFloat     := pObjNCMTributacao.NcmtIcmsRedBc;

      // Diferimento
      if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CST.AsInteger = 51) then
      begin
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_DIF_ALIQ.AsFloat    := pObjNCMTributacao.NcmtDifAliq;
      end;

      // ST se for cst 10, 30, 70 ou 90
      if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CST.AsInteger in [10, 30, 70, 90]) then
      begin
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_MOD_BC.AsString := pObjNCMTributacao.NcmtIcmsStModBc;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_ALIQ.AsFloat := pObjNCMTributacao.NcmtIcmsStAliq;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_MVA.AsFloat     := pObjNCMTributacao.NcmtIcmsStMva;
        if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CST.AsInteger in [30, 70, 90]) then
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_RED_BC.AsFloat     := pObjNCMTributacao.NcmtIcmsStRedBc;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_ALIQ.AsFloat  := pObjNCMTributacao.NcmtFCPStAliq;
      end;
      // Recebe Aliq FCP
      if (pRegime = 'C') then
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ICMS_ALIQ.AsFloat := pObjNCMTributacao.NcmtFCPAliq
      else
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ICMS_ALIQ.AsFloat := 0;
    end;

    if not(DMNotaFiscalEmitida.fdmtbMSG_FISCAIS.Active) then
      DMNotaFiscalEmitida.fdmtbMSG_FISCAIS.Open;

    // Adicionar Mensagens Fiscais
    if not(DMNotaFiscalEmitida.fdmtbMSG_FISCAIS.Locate('MSG_ID', pObjNCMTributacao.NcmtMsg.NMsgId, [])) then
    begin
      //o q acontece se existir
      DMNotaFiscalEmitida.fdmtbMSG_FISCAIS.Insert;
      DMNotaFiscalEmitida.fdmtbMSG_FISCAISMSG_ID.AsInteger      := pObjNCMTributacao.NcmtMsg.NMsgId;
      DMNotaFiscalEmitida.fdmtbMSG_FISCAISMSG_MENSAGEM.AsString := pObjNCMTributacao.NcmtMsg.NMsgMensagem;
      DMNotaFiscalEmitida.fdmtbMSG_FISCAIS.Post;
    end;
  end;
end;

procedure CarregarTributacao(pAcao: string; pProduto: TProduto; pCFOP: string = '');
var
  vObjNCMTributacao: TNCMTributo;
  vObjCliente: TCliente;
  vObjFornecedor: TFornecedor;
  vObjNatOp: TNaturezaOperacao;
  vUFDestinatario, vTipoProd, vRegime: string;
  vGrupoTrib, vEstadoID, vCSOSN: Integer;
  vObjEstado: TEstado;
begin

  vObjNatOp := UClassNaturezaOperacao.RetornarDadosNatOp(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger);
  try
    if (vObjNatOp.NopDestinatarioRemetente = 'C') then
    begin
      try
        vObjCliente := UClassCliente.RetornarDadosCliente(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger,
                                                          '',
                                                          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString);
        vUFDestinatario := vObjCliente.CliCidade.CidUF;
        vEstadoID := vObjCliente.CliCidade.CidEstado;
        vRegime := vObjCliente.CliRegime;
      finally
        FreeAndNil(vObjCliente);
      end;
    end
    else
    if (vObjNatOp.NopDestinatarioRemetente = 'F') then
    begin
      try
        vObjFornecedor := UClassFornecedor.RetornarDadosFornecedor(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_FORNECEDOR.AsInteger);
        vUFDestinatario := vObjFornecedor.ForCidade.CidUF;
        vEstadoID := vObjFornecedor.ForCidade.CidEstado;
        vRegime := 'T';
      finally
        FreeAndNil(vObjFornecedor);
      end;
    end;

    // Impostos do produto
    // ICMS
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ORIGEM.AsString := pProduto.PrdProdTributo.PrdtIcmsOrigem;
    if (pProduto.PrdProdTributo.PrdtTipoProduto = '00') then
      vTipoProd := 'C'
    else
    if (pProduto.PrdProdTributo.PrdtTipoProduto = '04') then
      vTipoProd := 'I'
    else
      vTipoProd := 'T';

    vGrupoTrib := pProduto.PrdProdTributo.PrdtGrupoTrib;

     // Buscar tributação do ncm
    // Tributação por Regime Dest e tipo Produto Especifico
    if (vGrupoTrib > 0) then
    begin
      vObjNCMTributacao := UClassNCMGrupo.RetornarDadosTributo(vGrupoTrib,
                                                               vObjNatOp.NopCfopGrupo,
                                                               DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_NCM.AsString,
                                                               vUFDestinatario,
                                                               vRegime,
                                                               vTipoProd);
      // Tributação por Regime Dest especico e todos tipo Produto
      if (vObjNCMTributacao.NcmtNcm = EmptyStr) then
        vObjNCMTributacao := UClassNCMGrupo.RetornarDadosTributo(vGrupoTrib,
                                                                 vObjNatOp.NopCfopGrupo,
                                                                 DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_NCM.AsString,
                                                                 vUFDestinatario,
                                                                 vRegime,
                                                                 'T');
      // Tributação por todos Regime Dest e tipo Produto especico
      if (vObjNCMTributacao.NcmtNcm = EmptyStr) then
        vObjNCMTributacao := UClassNCMGrupo.RetornarDadosTributo(vGrupoTrib,
                                                                 vObjNatOp.NopCfopGrupo,
                                                                 DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_NCM.AsString,
                                                                 vUFDestinatario,
                                                                 'T',
                                                                 vTipoProd);
      // Tributação por todos Regime Dest e todos Produto especico
      if (vObjNCMTributacao.NcmtNcm = EmptyStr) then
        vObjNCMTributacao := UClassNCMGrupo.RetornarDadosTributo(vGrupoTrib,
                                                                 vObjNatOp.NopCfopGrupo,
                                                                 DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_NCM.AsString,
                                                                 vUFDestinatario);
    end;

    try
      // Tributação de Industria (Busca das Transações Fiscais)
      if (TGlobal.GetInstance.EmpTipoEmpresa = 'I') then
      begin
        // Não existe Tributação cadastrada
        if not(Assigned(vObjNCMTributacao)) or (vObjNCMTributacao.NcmtNcm = EmptyStr) then
          raise Exception.Create('Não existe tributação cadastrada para esta Operação ' + sLineBreak + sLineBreak +
                                 'PRODUTO: ' + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO.AsString + ' - ' + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_DESCRICAO.AsString + sLineBreak +
                                 'NCM: ' + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_NCM.AsString + sLineBreak +
                                 'UF: ' + vUFDestinatario + sLineBreak + sLineBreak +
                                 'OU CFOP NÃO CADASTRADO NO GRUPO DE TRIBUTO. VERIFIQUE PARA CONTINUAR!') ;
        UClassNotaFiscalEmitida.TributosIndustria(vObjNCMTributacao, pProduto, vRegime, vUFDestinatario);
      end
      else
      begin
        // Se for Comercio e Não Tiver Tributação cadastrada preenche com dados do cadastro do Produto e converte CFOP
        if Assigned(vObjNCMTributacao) and (vObjNCMTributacao.NcmtNcm <> EmptyStr) then
          UClassNotaFiscalEmitida.TributosIndustria(vObjNCMTributacao, pProduto, vRegime, vUFDestinatario)
        else
          UClassNotaFiscalEmitida.TributosComercio(vObjNatOp, pProduto, vUFDestinatario, vRegime);
      end;
    finally
      if Assigned(vObjNCMTributacao) then
        FreeAndNil(vObjNCMTributacao);
    end;

    if (pCFOP <> EmptyStr) then
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CFOP.AsString := pCFOP;

    vCSOSN := StrToIntDef(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CSOSN.AsString, 500);

    // Se CRT 1 - SIMPLES NACIONAL
    if ((TGlobal.GetInstance.EmpCrt = 1) or (TGlobal.GetInstance.EmpCrt = 4)) then
    begin
      if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString = '65') then
      begin
        if not(vCSOSN > 0) then
          vCSOSN := 500;
      end;

      if (vCSOSN in [201, 202, 203])
      or (vCSOSN = 500)
      or (vCSOSN = 900)
      then
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CEST.AsString := pProduto.PrdProdTributo.PrdtCest;

      // Aliquota de Crédito ICMS SN
      if ((vCSOSN in [101, 201]) or
         (vCSOSN = 900)) and
        (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CFOP.AsString <> '5902')
        and (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CFOP.AsString <> '6902')
      then
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CRED_ALIQ.AsCurrency := vObjNatOp.NopAliqCreditoIcms
      else
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CRED_ALIQ.AsCurrency := 0;

      if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString = '65') then
      begin
        if (vCSOSN = 500) then
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CFOP.AsString := '5405'
        else
        if (vCSOSN = 400) then

          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CFOP.AsString := '5102'

        else

        if (vCSOSN = 900) then

          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CFOP.AsString := '5102'

        else

        begin

          vCSOSN := 102;

          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CFOP.AsString := '5102';
        end;
      end;
    end
    else
    begin
      if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CST.AsInteger in [10, 30, 60, 70, 90]) then
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CEST.AsString := pProduto.PrdProdTributo.PrdtCest;
    end;
  finally
    FreeAndNil(vObjNatOp);
  end;

    // IPI
  if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ENTRADA_SAIDA.AsString = 'S') then
  begin
    if (Copy(pProduto.PrdProdTributo.PrdtIpiCst, 01, 01) = '0') then
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_CST.AsString :=  '5' + Copy(pProduto.PrdProdTributo.PrdtIpiCst, 02, 01)
    else
    if (Copy(pProduto.PrdProdTributo.PrdtIpiCst, 01, 01) = '4') then
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_CST.AsString :=  '9' + Copy(pProduto.PrdProdTributo.PrdtIpiCst, 02, 01)
    else
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_CST.AsString :=  pProduto.PrdProdTributo.PrdtIpiCst;

    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString = '65') then
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_CST.AsString :=  '53';

    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_ALIQ.AsCurrency := pProduto.PrdProdTributo.PrdtIpiAliq;
    // PIS
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_CST.AsString := pProduto.PrdProdTributo.PrdtPisCstSai;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_ALIQ.AsCurrency := pProduto.PrdProdTributo.PrdtPisAliqSai;

    // IRRF
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ALIQ_IRRF.AsCurrency := pProduto.PrdProdTributo.PrdtIRRFAliq;

    // CONFINS
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_CST.AsString := pProduto.PrdProdTributo.PrdtConfinsCstSai;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_ALIQ.AsCurrency := pProduto.PrdProdTributo.PrdtConfinsAliqSai;

    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString = '65') then
    begin
      if (TGlobal.GetInstance.EmpnCalcPisCofinsNFCe = 'N') then
      begin
        if (TGlobal.GetInstance.EmpnPisCofinsPadraoNFCe <> EmptyStr)  then
        begin
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_CST.AsString := TGlobal.GetInstance.EmpnPisCofinsPadraoNFCe;
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_CST.AsString := TGlobal.GetInstance.EmpnPisCofinsPadraoNFCe;
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_ALIQ.AsCurrency := 0;
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_ALIQ.AsCurrency := 0;
        end
        else
        begin
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_CST.AsString := '99';
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_CST.AsString := '99';
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_ALIQ.AsCurrency := 0;
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_ALIQ.AsCurrency := 0;
        end;
      end;
    end;
  end
  else
  begin
    if (Copy(pProduto.PrdProdTributo.PrdtIpiCst, 01, 01) = '5') then
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_CST.AsString :=  '0' + Copy(pProduto.PrdProdTributo.PrdtIpiCst, 02, 01)
    else
    if (Copy(pProduto.PrdProdTributo.PrdtIpiCst, 01, 01) = '9') then
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_CST.AsString :=  '4' + Copy(pProduto.PrdProdTributo.PrdtIpiCst, 02, 01)
    else
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_CST.AsString :=  pProduto.PrdProdTributo.PrdtIpiCst;

    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_ALIQ.AsCurrency := pProduto.PrdProdTributo.PrdtIpiAliq;
    // PIS
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_CST.AsString := pProduto.PrdProdTributo.PrdtPisCstEnt;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_ALIQ.AsCurrency := pProduto.PrdProdTributo.PrdtPisAliqEnt;
    // CONFINS
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_CST.AsString := pProduto.PrdProdTributo.PrdtConfinsCstEnt;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_ALIQ.AsCurrency := pProduto.PrdProdTributo.PrdtConfinsAliqEnt;
  end;

  //if (TGlobal.GetInstance.EmpCrt <> 1) then
  if ((TGlobal.GetInstance.EmpCrt <> 1) and (TGlobal.GetInstance.EmpCrt <> 4)) then
  begin
    // Se For operação Inter Estadual
    if (vUFDestinatario <> TGlobal.GetInstance.EstSigla) and
       (vRegime = 'C') and
       (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ENTRADA_SAIDA.AsString = 'S') and
       (((((TGlobal.GetInstance.EmpCrt = 1) or (TGlobal.GetInstance.EmpCrt = 4))) and
       (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CST.AsString <> '41')) or
       ((tglobal.GetInstance.EmpCrt <> 1) and
       (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CSOSN.AsString <> '300')))
    then
    begin
      vObjEstado := UClassCidade.RetornaDadosEstado(vEstadoID);
      try
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_PARTILHA.AsCurrency      := TGlobal.GetInstance.EmpnICMSPartilhaUfDest;
        // Se tiver Aliquota de ICMS usa ela na Aliquota InterEstadual, se não pega a do cadastro de Estado
        if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ.AsCurrency > 0) then
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ_INTER.AsCurrency  := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ.AsCurrency
        else
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ_INTER.AsCurrency  := vObjEstado.EstICMSAliq;

        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ_UF_DEST.AsCurrency  := vObjEstado.EstICMSAliqConsFinal;

        // FCP informado no campo da UF destino
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ALIQ.AsCurrency  := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ICMS_ALIQ.AsCurrency;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ICMS_ALIQ.AsCurrency := 0;
      finally
        FreeAndNil(vObjEstado);
      end;
    end;
  end;

  if (pProduto.PrdProdTributo.PrdtCodigoFCI <> EmptyStr) then
  begin
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CODIGO_FCI.AsString   := pProduto.PrdProdTributo.PrdtCodigoFCI;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CONTEUDO_IMPORTACAO.AsCurrency   := pProduto.PrdProdTributo.PrdtConteudoImportacao;
  end;

  UClassNotaFiscalEmitida.CalcularValorNotaFiscalItem(pAcao);
end;

// Informações DI - Produtos Importados
procedure  AbrirQueryDI(pAbertura: TParametro);
begin
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_DI.Close;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_DI.ParamByName('nfdi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_DI.ParamByName('nfdi_nota_fiscal').AsInteger := pAbertura.pInteger01;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_DI.ParamByName('nfdi_item').AsInteger := pAbertura.pInteger02;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_DI.Open;
end;

// Financeiro

// Cheques
procedure AbrirQueryListaCheques(pAberturaItem: TParametro);
begin
  DMNotaFiscalEmitida.fdqryLISTA_CHEQUE_RECEBIDO.Close;
  DMNotaFiscalEmitida.fdqryLISTA_CHEQUE_RECEBIDO.ParamByName('chr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaFiscalEmitida.fdqryLISTA_CHEQUE_RECEBIDO.ParamByName('nota_fiscal').AsInteger := pAberturaItem.pInteger01;
  DMNotaFiscalEmitida.fdqryLISTA_CHEQUE_RECEBIDO.Open();
end;

procedure AtualizarQueryListaCheques(pAberturaItem: TParametro);
begin
  DMNotaFiscalEmitida.fdqryLISTA_CHEQUE_RECEBIDO.ParamByName('chr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaFiscalEmitida.fdqryLISTA_CHEQUE_RECEBIDO.ParamByName('nota_fiscal').AsInteger := pAberturaItem.pInteger01;
  DMNotaFiscalEmitida.fdqryLISTA_CHEQUE_RECEBIDO.Refresh();
end;

procedure FecharQueryListaCheques();
begin
  DMNotaFiscalEmitida.fdqryLISTA_CHEQUE_RECEBIDO.Close;
end;

// Recebimentos
procedure AbrirQueryListaRecebimentos(pAberturaItem: TParametro);
begin
  DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.Close();
  DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.ParamByName('rec_empresa').AsInteger     := TGlobal.GetInstance.EmpId;
  DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.ParamByName('rec_nota_fiscal').AsInteger := pAberturaItem.pInteger01;
  DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.ParamByName('origem').AsString           := pAberturaItem.pString01;
  DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.ParamByName('id_origem').AsInteger       := pAberturaItem.pInteger02;
  DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.Open();
end;

procedure AbrirQueryListaRecebimentosNFCe();
begin
  DMNotaFiscalEmitida.fdqryLISTA_NFCE_PGTO.Close();
  DMNotaFiscalEmitida.fdqryLISTA_NFCE_PGTO.ParamByName('pev_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaFiscalEmitida.fdqryLISTA_NFCE_PGTO.ParamByName('pev_nota_fiscal').AsInteger := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
  DMNotaFiscalEmitida.fdqryLISTA_NFCE_PGTO.Open();
end;

procedure AtualizarQueryListaRecebimentos(pAberturaItem: TParametro);
begin
  DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.ParamByName('rec_nota_fiscal').AsInteger := pAberturaItem.pInteger01;
  DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.ParamByName('origem').AsString           := pAberturaItem.pString01;
  DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.ParamByName('id_origem').AsInteger       := pAberturaItem.pInteger02;
  DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.Refresh();
end;

procedure FecharQueryListaRecebimentos();
begin
   DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.Close;
end;

procedure GerarFinanceiro();
var
  vObjTipoMoedaSistemaS: Array of TEspecieMoeda;
  i : Integer;
begin
  // Separar o o valor a ser baixado em cada especie de pagamento DINHEIRO, CARTAO, CHEQUE  no recebimentos Sistema N
  i := 0;

  if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_RECEBIDO_DINHEIRO.AsCurrency > 0) then
  begin
    SetLength(vObjTipoMoedaSistemaS, i + 1);
    vObjTipoMoedaSistemaS[i].EspMoeda := 'DN';
    vObjTipoMoedaSistemaS[i].EspValor := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_RECEBIDO_DINHEIRO.AsCurrency;
    i := i + 1;
  end;
  if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_RECEBIDO_CARTAO.AsCurrency > 0) then
  begin
    SetLength(vObjTipoMoedaSistemaS, i + 1);
    vObjTipoMoedaSistemaS[i].EspMoeda   := 'CC';
    vObjTipoMoedaSistemaS[i].EspValor := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_RECEBIDO_CARTAO.AsCurrency;
    i := i + 1;
  end;
  if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_RECEBIDO_CHEQUE.AsCurrency > 0) then
  begin
    SetLength(vObjTipoMoedaSistemaS, i + 1);
    vObjTipoMoedaSistemaS[i].EspMoeda   := 'CH';
    vObjTipoMoedaSistemaS[i].EspValor := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_RECEBIDO_CHEQUE.AsCurrency;
    i := i + 1;
  end;

  // Gerar Recebimentos
  UClassRecebimento.GerarRecebimentos(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_FORMA_PAGTO.AsInteger,
                                      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger,
                                      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger,
                                      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger,
                                      0,
                                      0,
                                      0,
                                      'NF.EMIT',
                                      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NUMERO.AsString,
                                      'INCLUSÃO DO RECEBIMENTO PELA NOTA FISCAL NÙMERO:' + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NUMERO.AsString,
                                      'S',
                                      vObjTipoMoedaSistemaS,
                                      (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsFloat - DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_IRRF.AsCurrency),
                                      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_RECEBIDO_DINHEIRO.AsFloat,    //AQUI ESTAVA COM TOTAL RECEBIDO
                                      0,                                                                            //TROQUEI PARA O VALOR DA ENTRADA 24/05/2022 ADRIANO
                                      0,
                                      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_DATA_SAIDA.AsDateTime,
                                      DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida);
end;

procedure ExcluiFinanceiro();
var
  registro: TBookmark;
begin
  // Excluir Recebimentos
  try
    if (DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.RecordCount > 0) then
    begin
      // Abrir Query Lista Recebimentos
        UClassRecebimento.ExcluirRecebimentosGerados('VENDA',
                                                     DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_PEDIDO_VENDA.AsInteger,
                                                     DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida);

        UClassRecebimento.ExcluirRecebimentosGerados('NF.EMIT',
                                                     DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger,
                                                     DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida);
    end;

    // Excluir Cheques
    if (DMNotaFiscalEmitida.fdqryLISTA_CHEQUE_RECEBIDO.RecordCount > 0) then
    begin
      DMNotaFiscalEmitida.fdqryLISTA_CHEQUE_RECEBIDO.First;
      while not(DMNotaFiscalEmitida.fdqryLISTA_CHEQUE_RECEBIDO.Eof) do
      begin
        UClassChequeRecebido.ExcluirChequeRecebidoItem(DMNotaFiscalEmitida.fdqryLISTA_CHEQUE_RECEBIDOCHR_ID.AsInteger, DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida);
        DMNotaFiscalEmitida.fdqryLISTA_CHEQUE_RECEBIDO.Delete;
      end;
    end;
    // Limpar Valor Recebido Dinheiro e Cartão se Query estiver em Edição ou inserção
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL.State in [dsEdit, dsInsert]) then
    begin
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_RECEBIDO_DINHEIRO.AsFloat := 0;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_RECEBIDO_CARTAO.AsFloat := 0;
    end;
  except
    on E: Exception do
    begin
      DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.RollbackRetaining;
      raise Exception.Create('Erro ao Excluir Financeiro: ' + E.Message);
    end;
  end;
end;

// NFe

procedure AbrirQueryNFE(pAbertura: TParametro);
begin
    // Abrir Query para manutenção da Nota Fiscal
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFE.Close;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFE.ParamByName('nfe_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFE.ParamByName('nfe_nota_fiscal').AsInteger := pAbertura.pInteger01;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFE.Open;
end;

function ConfigurarComponenteNFE(pTipo: string): Boolean;
var
  ok: Boolean;
begin
   Result := False;
  try
    if (pTipo = 'NFE') then
    begin
      if not(DirectoryExists(TGlobal.GetInstance.EmpnGeralArquivosResposta)) then
        raise Exception.Create('Diretório de Arquivos de Resposta não encontrado - VERIFIQUE');

      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.Certificados.VerificarValidade := True;

      // Repassa Dados para componente AcBrNFe
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.Certificados.ArquivoPFX    := TGlobal.GetInstance.EmpnCertificadoCaminho;
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.Certificados.NumeroSerie   := TGlobal.GetInstance.EmpnCertificadoSerial;
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.Certificados.Senha         := TGlobal.GetInstance.EmpnCertificadoSenha;

      // Geral
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.Geral.ModeloDF             := moNFe;
      // Versão 3.1  //
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.Geral.VersaoDF            := ve400;

      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.Geral.FormaEmissao          := StrToTpEmis(ok, IntToStr(TGlobal.GetInstance.EmpnGeralFormaEmissao));
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.Geral.Salvar                := (TGlobal.GetInstance.EmpnGeralSalvarResposta = 'S');

      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.Geral.AtualizarXMLCancelado := True;
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.Geral.ExibirErroSchema      := True;
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.Geral.CamposFatObrigatorios := (TGlobal.GetInstance.EmpnCamposFatObrig = 'S');

      if (TGlobal.GetInstance.EmpnGerarTagRepasseICMS = 'S') then
        DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.Geral.ForcarGerarTagRejeicao938 := fgtSempre
      else
        DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.Geral.ForcarGerarTagRejeicao938 := fgtNunca;

      // WebServices
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.WebServices.UF             := TGlobal.GetInstance.EmpnWsUf;
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.WebServices.Ambiente       := StrToTpAmb(ok, IntToStr(TGlobal.GetInstance.EmpnWsAmbiente));

      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.WebServices.Visualizar     := False;
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.WebServices.ProxyHost      := TGlobal.GetInstance.EmpnWsProxyHost;
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.WebServices.ProxyPort      := TGlobal.GetInstance.EmpnWsProxyPorta;
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.WebServices.ProxyUser      := TGlobal.GetInstance.EmpnWsProxyUsuario;
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.WebServices.ProxyPass      := TGlobal.GetInstance.EmpnWsProxySenha;
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.WebServices.Salvar         := True;

      if (UpperCase(TGlobal.GetInstance.EmpnWsSSLType) = UpperCase('LT_all')) then
        DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.WebServices.SSLType := LT_all
      else
      if (UpperCase(TGlobal.GetInstance.EmpnWsSSLType) = UpperCase('LT_SSHv2')) then
        DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.WebServices.SSLType := LT_SSHv2
      else
      if (UpperCase(TGlobal.GetInstance.EmpnWsSSLType) = UpperCase('LT_SSLv2')) then
        DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.WebServices.SSLType := LT_SSLv2
      else
      if (UpperCase(TGlobal.GetInstance.EmpnWsSSLType) = UpperCase('LT_SSLv3')) then
        DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.WebServices.SSLType := LT_SSLv3
      else
      if (UpperCase(TGlobal.GetInstance.EmpnWsSSLType) = UpperCase('LT_TLSv1')) then
        DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.WebServices.SSLType := LT_TLSv1
      else
      if (UpperCase(TGlobal.GetInstance.EmpnWsSSLType) = UpperCase('LT_TLSv1_1')) then
        DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.WebServices.SSLType := LT_TLSv1_1
      else
      if (UpperCase(TGlobal.GetInstance.EmpnWsSSLType) = UpperCase('LT_TLSv1_2')) then
        DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.WebServices.SSLType := LT_TLSv1_2
      else
      if (UpperCase(TGlobal.GetInstance.EmpnWsSSLType) = UpperCase('LT_TLSv1_3')) then
        DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.WebServices.SSLType := LT_TLSv1_3;

      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.Geral.SSLLib        := TSSLLib(TGlobal.GetInstance.EmpnCertificadoSSLLib);
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.Geral.SSLCryptLib   := TSSLCryptLib(TGlobal.GetInstance.EmpnCertificadoSSLCryptLib);
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.Geral.SSLHttpLib    := TSSLHttpLib(TGlobal.GetInstance.EmpnCertificadoSSLHttpLib);
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.Geral.SSLXmlSignLib := TSSLXmlSignLib(TGlobal.GetInstance.EmpnCertificadoSSLXmlSignLib);

      with DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.Arquivos do
      begin
        SalvarApenasNFeProcessadas := True;
        Salvar             := True;
        SepararPorMes      := True;
        AdicionarLiteral   := True;
        EmissaoPathNFe     := True;
        SalvarEvento       := True;
        SepararPorCNPJ     := False;
        SepararPorModelo   := False;
        PathSalvar         := TGlobal.GetInstance.EmpnGeralArquivosResposta + '\XML\LOG';
        PathSchemas        := TGlobal.GetInstance.EmpnGeralArquivosSchema + '\NFE';
        PathNFe            := TGlobal.GetInstance.EmpnCaminhoNFe;
        PathInu            := TGlobal.GetInstance.EmpnCaminhoInu;
        PathEvento         := TGlobal.GetInstance.EmpnCaminhoEVENTO;
      end;

      // tempo de retorno
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.WebServices.AjustaAguardaConsultaRet := True;
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.WebServices.AguardarConsultaRet := 4000;
      DMNotaFiscalEmitida.ACBrNFeNota.DANFE := DMNotaFiscalEmitida.ACBrNFeDANFEFast;

      // Danfe
      if (DMNotaFiscalEmitida.ACBrNFeNota.DANFE <> nil) then
      begin
        // Danfe Retrato
        DMNotaFiscalEmitida.ACBrNFeNota.DANFE.TipoDANFE := StrToTpImp(ok, '1');

        // Mostrar Preview ao transmitir a NFe
        DMNotaFiscalEmitida.ACBrNFeDANFEFast.MostraPreview := (TGlobal.GetInstance.EmpnNFePreview <> 'N');

        // Mostrar setup
        DMNotaFiscalEmitida.ACBrNFeDANFEFast.MostraSetup := (TGlobal.GetInstance.EmpnNFeEscolherImpressora <> 'N');

        // Impressora padrão
        DMNotaFiscalEmitida.ACBrNFeDANFEFast.Impressora := TGlobal.GetInstance.EmpnNFeImpressoraPadrao;

        //DMNotaFiscalEmitida.ACBrNFeDANFEFast.ShowDialog     := True;
        if (TGlobal.GetInstance.EmpnNFeNrVias > 0) then
          DMNotaFiscalEmitida.ACBrNFeDANFEFast.NumCopias := TGlobal.GetInstance.EmpnNFeNrVias
        else
          DMNotaFiscalEmitida.ACBrNFeDANFEFast.NumCopias := 1;

        DMNotaFiscalEmitida.ACBrNFeDANFEFast.ExibeResumoCanhoto := True;

        // Logo
        DMNotaFiscalEmitida.ACBrNFeDANFEFast.Logo    := TGlobal.GetInstance.EmpnGeralLogo;
        DMNotaFiscalEmitida.ACBrNFeDANFEFast.ExpandeLogoMarca := True;
        DMNotaFiscalEmitida.ACBrNFeDANFEFast.PathPDF := TGlobal.GetInstance.EmpnCaminhoPDF;
        DMNotaFiscalEmitida.ACBrNFeDANFEFast.FastFile := TGlobal.GetInstance.EmpnGeralArquivosResposta + '\Report\DANFeRetratoNovo.fr3';
        DMNotaFiscalEmitida.ACBrNFeDANFEFast.FastFileEvento := TGlobal.GetInstance.EmpnGeralArquivosResposta + '\Report\EVENTOS.fr3';

        DMNotaFiscalEmitida.ACBrNFeDANFEFast.MargemInferior := 0;
        DMNotaFiscalEmitida.ACBrNFeDANFEFast.MargemSuperior := 0;
        DMNotaFiscalEmitida.ACBrNFeDANFEFast.MargemEsquerda := 0;
        DMNotaFiscalEmitida.ACBrNFeDANFEFast.MargemDireita := 0;

        if (not (DirectoryExists(TGlobal.GetInstance.EmpnCaminhoPDF))) then
          CreateDir(TGlobal.GetInstance.EmpnCaminhoPDF);
      end;
    end
    else
    begin
      if not(DirectoryExists(TGlobal.GetInstance.EmpnGeralArquivosRespostaNFCe)) then
        raise Exception.Create('Diretório de Arquivos de Resposta não encontrado - VERIFIQUE');

      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.Certificados.VerificarValidade := True;
      // Repassa Dados para componente AcBrNFe
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.Certificados.ArquivoPFX     := TGlobal.GetInstance.EmpnCertificadoCaminho;
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.Certificados.NumeroSerie    := TGlobal.GetInstance.EmpnCertificadoSerial;
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.Certificados.Senha          := TGlobal.GetInstance.EmpnCertificadoSenha;
      //CSC
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.Geral.CSC                   := TGlobal.GetInstance.EmpnCSCNFCe;
      //ID CSC
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.Geral.IdCSC                 := TGlobal.GetInstance.EmpnIdCSCNFCe;
      // Geral
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.Geral.ModeloDF              := moNFCe;
      // Versão 3.1  //
       DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.Geral.VersaoDF             := ve400;
      // Versão 2.0
       DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.Geral.VersaoQRCode         := veqr200;
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.Geral.FormaEmissao          := StrToTpEmis(ok, IntToStr(TGlobal.GetInstance.EmpnGeralFormaEmissaoNFCe));
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.Geral.Salvar                := (TGlobal.GetInstance.EmpnGeralSalvarRespostaNFCe = 'S');

      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.Geral.AtualizarXMLCancelado := True;
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.Geral.ExibirErroSchema      := True;
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.Geral.CamposFatObrigatorios := (TGlobal.GetInstance.EmpnCamposFatObrigNFCe = 'S');

      // WebServices
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.WebServices.UF             := TGlobal.GetInstance.EmpnWsUfNFCe;
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.WebServices.Ambiente       := StrToTpAmb(ok, IntToStr(TGlobal.GetInstance.EmpnWsAmbienteNFCe));

      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.WebServices.Visualizar     := False;
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.WebServices.ProxyHost      := TGlobal.GetInstance.EmpnWsProxyHost;
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.WebServices.ProxyPort      := TGlobal.GetInstance.EmpnWsProxyPorta;
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.WebServices.ProxyUser      := TGlobal.GetInstance.EmpnWsProxyUsuario;
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.WebServices.ProxyPass      := TGlobal.GetInstance.EmpnWsProxySenha;
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.WebServices.Salvar         := True;

      if (UpperCase(TGlobal.GetInstance.EmpnWsSSLTypeNFCe) = UpperCase('LT_all')) then
        DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.WebServices.SSLType := LT_all
      else
      if (UpperCase(TGlobal.GetInstance.EmpnWsSSLTypeNFCe) = UpperCase('LT_SSHv2')) then
        DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.WebServices.SSLType := LT_SSHv2
      else
      if (UpperCase(TGlobal.GetInstance.EmpnWsSSLTypeNFCe) = UpperCase('LT_SSLv2')) then
        DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.WebServices.SSLType := LT_SSLv2
      else
      if (UpperCase(TGlobal.GetInstance.EmpnWsSSLTypeNFCe) = UpperCase('LT_SSLv3')) then
        DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.WebServices.SSLType := LT_SSLv3
      else
      if (UpperCase(TGlobal.GetInstance.EmpnWsSSLTypeNFCe) = UpperCase('LT_TLSv1')) then
        DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.WebServices.SSLType := LT_TLSv1
      else
      if (UpperCase(TGlobal.GetInstance.EmpnWsSSLTypeNFCe) = UpperCase('LT_TLSv1_1')) then
        DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.WebServices.SSLType := LT_TLSv1_1
      else
      if (UpperCase(TGlobal.GetInstance.EmpnWsSSLTypeNFCe) = UpperCase('LT_TLSv1_2')) then
        DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.WebServices.SSLType := LT_TLSv1_2
      else
      if (UpperCase(TGlobal.GetInstance.EmpnWsSSLTypeNFCe) = UpperCase('LT_TLSv1_3')) then
        DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.WebServices.SSLType := LT_TLSv1_3;

      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.WebServices.TimeOut := TGlobal.GetInstance.EmpnCertificadoTimeOut;

      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.Geral.SSLLib        := TSSLLib(TGlobal.GetInstance.EmpnCertificadoSSLLib);
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.Geral.SSLCryptLib   := TSSLCryptLib(TGlobal.GetInstance.EmpnCertificadoSSLCryptLib);
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.Geral.SSLHttpLib    := TSSLHttpLib(TGlobal.GetInstance.EmpnCertificadoSSLHttpLib);
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.Geral.SSLXmlSignLib := TSSLXmlSignLib(TGlobal.GetInstance.EmpnCertificadoSSLXmlSignLib);

      with DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.Arquivos do
      begin
        SalvarApenasNFeProcessadas := True;
        Salvar             := True;
        SepararPorMes      := True;
        AdicionarLiteral   := True;
        EmissaoPathNFe     := True;
        SalvarEvento       := True;
        SepararPorCNPJ     := False;
        SepararPorModelo   := False;
        PathSalvar         := TGlobal.GetInstance.EmpnGeralArquivosRespostaNFCe + '\XML\LOG';
//        PathSchemas        := TGlobal.GetInstance.EmpnGeralArquivosSchema + '\NFCE';
        PathSchemas        := TGlobal.GetInstance.EmpnGeralArquivosSchema + '\NFE';
        PathNFe            := TGlobal.GetInstance.EmpnCaminhoNFCe;
        PathInu            := TGlobal.GetInstance.EmpnCaminhoInu;
        PathEvento         := TGlobal.GetInstance.EmpnCaminhoEVENTONFCe;
      end;

      // tempo de retorno
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.WebServices.AjustaAguardaConsultaRet := True;
      DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.WebServices.AguardarConsultaRet := 4000;
      DMNotaFiscalEmitida.ACBrNFeNota.DANFE := DMNotaFiscalEmitida.ACBrNFeDANFCEFR;

      // Danfe
      if (DMNotaFiscalEmitida.ACBrNFeNota.DANFE <> nil) then
      begin
        // Danfe Retrato
        DMNotaFiscalEmitida.ACBrNFeNota.DANFE.TipoDANFE := StrToTpImp(ok, '4');
        // Mostrar Preview ao transmitir a NFe
        DMNotaFiscalEmitida.ACBrNFeDANFCEFR.MostraPreview := (TGlobal.GetInstance.EmpnNFCePreview <> 'N');
        DMNotaFiscalEmitida.ACBrNFeDANFCEFR.MostraSetup   := (TGlobal.GetInstance.EmpnNFCeSetup <> 'N');

        if (TGlobal.GetInstance.EmpnNFeNrVias > 0) then
          DMNotaFiscalEmitida.ACBrNFeDANFCEFR.NumCopias := TGlobal.GetInstance.EmpnNFeNrVias
        else
          DMNotaFiscalEmitida.ACBrNFeDANFCEFR.NumCopias := 1;

        //DMNotaFiscalEmitida.ACBrNFeDANFCEFR.ExibeResumoCanhoto := True;
        // Logo
        DMNotaFiscalEmitida.ACBrNFeDANFCEFR.Logo    := TGlobal.GetInstance.EmpnGeralLogo;
        DMNotaFiscalEmitida.ACBrNFeDANFCEFR.PathPDF := TGlobal.GetInstance.EmpnCaminhoPDFNFCe;
        DMNotaFiscalEmitida.ACBrNFeDANFCEFR.FastFile := TGlobal.GetInstance.EmpnGeralArquivosRespostaNFCe + '\Report\DANFeNFCe.fr3';
        DMNotaFiscalEmitida.ACBrNFeDANFCEFR.FastFileEvento := TGlobal.GetInstance.EmpnGeralArquivosRespostaNFCe + '\Report\EventosNFCe.fr3';
        if (not (DirectoryExists(TGlobal.GetInstance.EmpnCaminhoPDFNFCe))) then
          CreateDir(TGlobal.GetInstance.EmpnCaminhoPDFNFCe);
      end;
    end;

    Result := True;
  except
    on E: Exception do
    begin
      raise Exception.Create(E.Message);
    end;
  end;
end;

function VerificarStatus(): Boolean;
var
  vMensagem: string;
  vDestinatario: TStringList;
begin
  Result := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.StatusServico.Executar;

//  if ((TDate(DMNotaFiscalEmitida.ACBrNFeNota.SSL.CertDataVenc) - getDate) < 45) then
//  begin
//    Application.CreateForm(TFrmAvisoCertificado, FrmAvisoCertificado);
//    try
//      FrmAvisoCertificado.ShowModal;
//      // Enviar E-mail
//      vMensagem := 'Certificado Vencendo dia: ' + FormatDateTime('dd/mm/yyyy', DMNotaFiscalEmitida.ACBrNFeNota.SSL.CertDataVenc) + #13 +
//                   'Razão Social: ' + Tglobal.GetInstance.EmpRazao_social + #13 +
//                   'Fantasia: ' + TGlobal.GetInstance.EmpFantasia + #13 +
//                   'Telefone: ' + TGlobal.GetInstance.EmpTelefone + ' Email: ' + TGlobal.GetInstance.EmpEmail;
//      vDestinatario := TStringList.Create;
//      try
//        vDestinatario.Add('parmasoft@parmasoft.com.br');
//
//        TGlobal.GetInstance.EnviarEmail('smtp.gmail.com', 'controlenfeparmasoft@gmail.com', 'PARMA123', 'VENCIMENTO CERTIFICADO DE CLIENTE',
//                                        vMensagem, 465, 10000, nil, vDestinatario);
//
//      finally
//        FreeAndNil(vDestinatario);
//      end;
//
//    finally
//      FreeAndNil(FrmAvisoCertificado);
//    end;
//  end;
end;

function PreencherDadosNFe(): Boolean;
var
  ok, vOpInterEstadual, vOpInterna, vOpMunicipal, vOpExterior: Boolean;
  ObjCliente: TCliente;
  ObjFornecedor: TFornecedor;
  ObjTransportador: TTransportador;
  ObjNaturezaOperacao: TNaturezaOperacao;
  ObjFormaPagto: TFormaPagto;
  ObjCidade: TCidade;
  vSeqItens, vSeqParcela, vQtdeItens, vCRT: Integer;
  vAberturaDI: TParametro;
  vDadosAdicionais, vCodigoEAN, vMensagemPedidoCliente, vMsgNFCe, vPaisDest: string;
  vDesconto: Currency;
  vTipoDest, vUFDest, vGrupoCFOP: string;
  ObjVendedor: TVendedor;
  ObjIntermediador: TIntermediador;
  ObjLocalEmbarque: TLocalEmbarque;
  ObjCFOP: TCFOP;
  vQtdeTrib: Currency;
begin
  vOpMunicipal := False;
  vOpExterior := False;
  vDesconto := 0;
  vSeqParcela := 0;
  vQtdeTrib := 0;
  vMensagemPedidoCliente := EmptyStr;
  vMsgNFCe := EmptyStr;
  Result := False;
  try
    DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Clear;
    with DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Add.NFe do
    begin

      // Cabeçalho da Nota Fiscal
      // -----------------------------------------------------------------------------------------------------------------------------

      // Versão
      // Ambiente
      if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') then
        Ide.tpAmb := StrToTpAmb(ok, IntToStr(TGlobal.GetInstance.EmpnWsAmbiente))
      else
        Ide.tpAmb := StrToTpAmb(ok, IntToStr(TGlobal.GetInstance.EmpnWsAmbienteNFCe));

      Ide.finNFe := StrToFinNFe(ok, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_FINALIDADE.AsString);

      // Se a finalidade for de Devolução ou Complementar informar NFe referenciada
      if (StrToFinNFe(ok, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_FINALIDADE.AsString) = fnDevolucao)
       or (StrToFinNFe(ok, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_FINALIDADE.AsString) = fnComplementar)
      then
      begin
        DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_REF.First;
        while not(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_REF.Eof) do
        begin
          with Ide.NFref.Add do
            refNFe := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_REFNFR_CHAVE_ACESSO.AsString; //DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NFE_REFERENCIADA.AsString;

          DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_REF.Next;
        end;
//        with Ide.NFref.Add do
//        begin
//          refNFe := UClassNotaFiscalEmitida.RetornarNotasFiscaisReferenciadas; //DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NFE_REFERENCIADA.AsString;
//        end;
      end;

      // Verificar se nota fiscal possui cupons importados
      DMNotaFiscalEmitida.fdqryLISTA_CUPONS.Close;
      DMNotaFiscalEmitida.fdqryLISTA_CUPONS.ParamByName('nfc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
      DMNotaFiscalEmitida.fdqryLISTA_CUPONS.ParamByName('nfc_nota_fiscal').AsInteger := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
      DMNotaFiscalEmitida.fdqryLISTA_CUPONS.Open();
      if (DMNotaFiscalEmitida.fdqryLISTA_CUPONS.RecordCount > 0) then
      begin
        DMNotaFiscalEmitida.fdqryLISTA_CUPONS.First;
        while not(DMNotaFiscalEmitida.fdqryLISTA_CUPONS.Eof) do
        begin
          with Ide.NFref.Add do
          begin
            RefECF.nECF := DMNotaFiscalEmitida.fdqryLISTA_CUPONSECF_NUMERO_CX.AsString;
            RefECF.nCOO := DMNotaFiscalEmitida.fdqryLISTA_CUPONSNFC_COO.AsString;
            RefECF.modelo := ECFModRef2D;
          end;
          DMNotaFiscalEmitida.fdqryLISTA_CUPONS.Next;
        end;
      end;

      // Verificar se nota fiscal possui nfc-e
      DMNotaFiscalEmitida.fdqryLISTA_NFCe.Close;
      DMNotaFiscalEmitida.fdqryLISTA_NFCe.ParamByName('nfc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
      DMNotaFiscalEmitida.fdqryLISTA_NFCe.ParamByName('nfc_nota_fiscal').AsInteger := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
      DMNotaFiscalEmitida.fdqryLISTA_NFCe.Open();
      if (DMNotaFiscalEmitida.fdqryLISTA_NFCe.RecordCount > 0) then
      begin
//        vMsgNFCe := 'NFC-e Ref.: ';
        DMNotaFiscalEmitida.fdqryLISTA_NFCe.First;
        while not(DMNotaFiscalEmitida.fdqryLISTA_NFCe.Eof) do
        begin
//          vMsgNFCe := vMsgNFCe + '(Modelo: 65' +
//                                 ' Série: ' + DMNotaFiscalEmitida.fdqryLISTA_NFCeNF_SERIE.AsString +
//                                 ' Número: ' + DMNotaFiscalEmitida.fdqryLISTA_NFCeNFC_NUM_NFCE.AsString +
//                                 ' Chave: '  + DMNotaFiscalEmitida.fdqryLISTA_NFCeNFE_CHAVE_ACESSO.AsString + ')';

          with Ide.NFref.Add do
            refNFe := DMNotaFiscalEmitida.fdqryLISTA_NFCeNFE_CHAVE_ACESSO.AsString;

          DMNotaFiscalEmitida.fdqryLISTA_NFCe.Next;

//          if not(DMNotaFiscalEmitida.fdqryLISTA_NFCe.Eof) then
//            vMsgNFCe := vMsgNFCe + ', ';
        end;
      end;

      // Tipo emissão 1 - teNormal, 2 - teContingencia, 3 - teSCAN, 4 - teDPEC, 5 - teFSDA
      //              6 - teSVCAN, 7 - teSVCRS, 8 - teSVCSP, 9 - teOffLine
      if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') then
      begin
        Ide.tpEmis := StrToTpEmis(ok, InttoStr(TGlobal.GetInstance.EmpnGeralFormaEmissao));
        // Garantir que a Nota vai receber a Forma de emissão configurada na empresa
        // Gravar o caminho do XML
        if not(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFE.State in [dsEdit, dsInsert]) then
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFE.Edit;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_FORMA_EMISSAO.AsInteger := TGlobal.GetInstance.EmpnGeralFormaEmissao;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFE.Post;
      end
      else
      begin
        Ide.tpEmis := StrToTpEmis(ok, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_FORMA_EMISSAO.AsString)
      end;

      if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') then
      begin
        // Se for Contigencia
        if (TGlobal.GetInstance.EmpnGeralFormaEmissao > 1) then
        begin
          Ide.dhCont := TGlobal.GetInstance.EmpnDtHrCont;
          Ide.xJust := TGlobal.GetInstance.EmpnMotivoCont;
        end;
      end
      else
      begin
        // Se for Contigencia
        if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_FORMA_EMISSAO.AsInteger > 1) then
        begin
          Ide.dhCont := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_DT_EMISSAO.AsDateTime +
                        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_HORA_SAIDA.AsDateTime;

          Ide.xJust := TGlobal.GetInstance.EmpnMotivoContNFCe;

          if not(Length(Trim(TGlobal.GetInstance.EmpnMotivoContNFCe)) > 15) then
            raise Exception.Create('Para emissão de NF-e em contigência é necessário uma justificativa com mais de 15 caracteres.');
        end;
      end;

      // UF Ambiente WS
      if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') then
        Ide.cUF := UFparaCodigo(TGlobal.GetInstance.EmpnWsUf)
      else
        Ide.cUF := UFparaCodigo(TGlobal.GetInstance.EmpnWsUfNFCe);

      // Código Municipio
      if ((TGlobal.GetInstance.CidCodigoMunicipio = EmptyStr) or (Length(TGlobal.GetInstance.CidCodigoMunicipio) <> 7)) then
        raise Exception.Create('Código Município do Emitente inválido. VERIFIQUE!');
      Ide.cMunFG := StrToInt(TGlobal.GetInstance.CidCodigoMunicipio);

      // cNFe
      Ide.cNF := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CNF.AsInteger;

      // Versão do aplicativo
      Ide.verProc := '1.0';

      // Tipo NFe
      Ide.tpNF := TGlobal.GetInstance.iif(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ENTRADA_SAIDA.AsString = 'S',tnSaida, tnEntrada);

      if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') then
      begin
        // Data Emissão
        Ide.dEmi := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_DT_EMISSAO.AsDateTime;

        // Data Saída/Entada
        Ide.dSaiEnt := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_DATA_SAIDA.AsDateTime +
                       DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_HORA_SAIDA.AsDateTime ;

        if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_HORA_SAIDA.AsDateTime > 0) then
          Ide.hSaiEnt := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_HORA_SAIDA.AsDateTime;
      end
      else
      begin
        // Data Emissão
        Ide.dEmi := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_DT_EMISSAO.AsDateTime +
                    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_HORA_SAIDA.AsDateTime ;
        // Data Saída/Entada
        Ide.dSaiEnt := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_DATA_SAIDA.AsDateTime +
                       DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_HORA_SAIDA.AsDateTime ;
      end;

      // Modelo (NF-e = 55) (Formulário = 1)
      Ide.modelo := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsInteger;
      // Serie
      Ide.serie := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_SERIE.AsInteger;
      // Número NFe
      Ide.nNF := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NUMERO.AsInteger;

      // Natureza Operação
      ObjNaturezaOperacao := UClassNaturezaOperacao.RetornarDadosNatOp(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger);
      try
        Ide.natOp := ObjNaturezaOperacao.NopDescricaoNF;
        if (ObjNaturezaOperacao.NopGeraFinanceiro = 'S') and (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_FINALIDADE.AsInteger = 1) then
        begin
          ObjFormaPagto := UClassFormaPagto.RetornarDadosFormaPagto(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_FORMA_PAGTO.AsInteger);
          try
            if (ObjFormaPagto.FpgNotaFiscal = 'V') then
              Ide.indPag := ipVista
            else
            if (ObjFormaPagto.FpgNotaFiscal = 'P') then
              Ide.indPag := ipPrazo
            else
              Ide.indPag := ipOutras;
          finally
            FreeAndNil(ObjFormaPagto);
          end;
        end
        else
          Ide.indPag := ipOutras;

        // Responsável Técnico -----------------------------------------------------------------------------------------------
        if (TGlobal.GetInstance.EmrtCNPJ <> EmptyStr) then
        begin
          infRespTec.CNPJ     := TGlobal.GetInstance.EmrtCNPJ;
          infRespTec.xContato := TGlobal.GetInstance.EmrtNome;
          infRespTec.email    := TGlobal.GetInstance.EmrtEmail;
          infRespTec.fone     := TGlobal.GetInstance.EmrtTelefone;

          if (TGlobal.GetInstance.EmrtIdCSRT > 0) then
            infRespTec.idCSRT   := TGlobal.GetInstance.EmrtIdCSRT;

          if (TGlobal.GetInstance.EmrtCSRT <> EmptyStr) then
            infRespTec.hashCSRT := TGlobal.GetInstance.EmrtCSRT;
        end;

        // Dados do Emitente
        // -----------------------------------------------------------------------------------------------------------------
        vCRT := TGlobal.GetInstance.EmpCrt;

        // Corrige caso esteja 4 (MEI) para 1 (Simples Nacional)
        if vCRT = 4 then
          vCRT := 1;

        Emit.CRT               := StrToCRT(ok, IntToStr(vCRT));
        Emit.CNPJCPF           := TGlobal.GetInstance.EmpCnpj;
        Emit.IE                := TGlobal.GetInstance.EmpIe;
        Emit.IEST              := UClassNotaFiscalEmitida.BuscarInscricaoST();                                         // Colocar opção no Cadastro de Empresa ????
        Emit.xNome             := TGlobal.GetInstance.EmpRazao_social;
        Emit.xFant             := TGlobal.GetInstance.EmpFantasia;
        Emit.IM                := '';                                   // ???
        Emit.CNAE              := '';                                   // ???
        Emit.EnderEmit.xLgr    := TGlobal.GetInstance.EmpEndereco;
        Emit.EnderEmit.nro     := TGlobal.GetInstance.EmpNumero;
        Emit.EnderEmit.xCpl    := TGlobal.GetInstance.EmpComplemento;
        Emit.EnderEmit.xBairro := TGlobal.GetInstance.EmpBairro;
        Emit.EnderEmit.cMun    := StrToInt(TGlobal.GetInstance.CidCodigoMunicipio);
        Emit.EnderEmit.xMun    := TGlobal.GetInstance.CidNome;
        Emit.EnderEmit.UF      := TGlobal.GetInstance.EstSigla;
        Emit.EnderEmit.CEP     := StrToInt(TGlobal.GetInstance.EmpCep);
        Emit.EnderEmit.fone    := TGlobal.GetInstance.EmpTelefone;
        Emit.EnderEmit.cPais   := 1058;
        Emit.EnderEmit.xPais   := 'BRASIL';

       // 3 - Dados do Destinatario
        // ---------------------------------------------------------------------------

        if (ObjNaturezaOperacao.NopDestinatarioRemetente = 'F') then  // se Destinatário for Fornecedor
        begin
          ObjFornecedor := UClassFornecedor.RetornarDadosFornecedor(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_FORNECEDOR.AsInteger);
          try
            // Destinatario do Exterior
            if (ObjFornecedor.ForDocExterior <> EmptyStr) then
            begin
              dest.idEstrangeiro := ObjFornecedor.ForDocExterior;
              Dest.indIEDest := inNaoContribuinte;
            end
            else
            begin
              Dest.CNPJCPF := TGlobal.GetInstance.iif(TGlobal.GetInstance.EmpnWsAmbiente = 1, ObjFornecedor.ForCNPJCPF, '99999999000191');

              // Se for pessoa fisica não é contribuinte
              if (ObjFornecedor.ForTipoPessoa = 'F') then
                Dest.indIEDest :=  inNaoContribuinte
              else
              begin
                // Se for pessoa juridica pode ser ISENTo ou Contribuinte
                if (Trim(ObjFornecedor.ForIERG) = 'ISENTO') then
                  Dest.indIEDest := inNaoContribuinte
                else
                begin
                  Dest.indIEDest := inContribuinte;
                  Dest.IE :=  ObjFornecedor.ForIeRg;
                end;
              end;
            end;
            Dest.ISUF              := '';
            Dest.xNome             := ObjFornecedor.ForRSocialNome;//TGlobal.GetInstance.iif(TGlobal.GetInstance.EmpnWsAmbiente = 1, ObjFornecedor.ForRSocialNome, 'NF-E EMITIDA EM AMBIENTE DE HOMOLOGACAO - SEM VALORFISCAL');
            Dest.EnderDest.xLgr    := ObjFornecedor.ForEndereco;
            Dest.EnderDest.nro     := ObjFornecedor.ForNumero;
            Dest.EnderDest.xCpl    := ObjFornecedor.ForComplemento;
            Dest.EnderDest.xBairro := ObjFornecedor.ForBairro;

            // Código Municipio
            if not(StrToIntDef(ObjFornecedor.ForCidade.CidCodMunicipio, 0) > 0) then
              raise Exception.Create('Código Município do Fornecedor inválido. VERIFIQUE!');

            Dest.EnderDest.cMun    := StrToInt(ObjFornecedor.ForCidade.CidCodMunicipio);
            Dest.EnderDest.xMun    := ObjFornecedor.ForCidade.CidNome;
            Dest.EnderDest.UF      := ObjFornecedor.ForCidade.CidUF;
            Dest.EnderDest.CEP     := StrToInt(ObjFornecedor.ForCEP);
            Dest.EnderDest.cPais   := StrToIntDef(ObjFornecedor.ForCidade.CidPais.PaiCodigo, 0);
            Dest.EnderDest.xPais   := ObjFornecedor.ForCidade.CidPais.PaiNome;
            Dest.EnderDest.fone    := ObjFornecedor.ForTelefone;
            // Entrega
            vUFDest   := ObjFornecedor.ForCidade.CidUF;
            vTipoDest := 'T';
            vPaisDest := ObjFornecedor.ForCidade.CidPais.PaiNome;
          finally
            FreeAndNil(ObjFornecedor);
          end;
        end
        else    //Se for Saída o Destinatario é o Cliente
        if (ObjNaturezaOperacao.NopDestinatarioRemetente = 'C') then // Se Destinatário for Cliente
        begin
          ObjCliente := UClassCliente.RetornarDadosCliente(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger,
                                                           '',
                                                           DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString);
          try
            if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE_AVULSO.AsString <> 'S') then
            begin
              Dest.CNPJCPF := objCliente.CliCNPJCPF;

              //Se estiver escrito isento não vai informar
              if not(StrToIntDef(objCliente.CliIeRg, 0) = 0) then
                Dest.IE := objCliente.CliIeRg;

              // Se for pessoa fisica não é contribuinte
              if (ObjCliente.CliTipoPessoa = 'F') then
              begin
                Dest.indIEDest := inNaoContribuinte;
                if (objCliente.CliRegime = 'P') then
                  Dest.IE := objCliente.CliIeRg;
              end
              else
              begin
                // Se for pessoa juridica pode ser ISENTo ou Contribuinte
                if (Trim(ObjCliente.CliIeRg) = 'ISENTO') then
                begin
                  Dest.indIEDest := inNaoContribuinte;
                end
                else
                begin
                  Dest.indIEDest := inContribuinte;
                  Dest.IE        :=  ObjCliente.CliIeRg
                end;
              end;

              if ((ObjCliente.CliRegime = 'C') or (ObjCliente.CliRegime = 'P')) then
                Ide.indFinal := cfConsumidorFinal
              else
                Ide.indFinal := cfNao;

              Dest.ISUF              := '';
              Dest.xNome             := TGlobal.GetInstance.iif(TGlobal.GetInstance.EmpnWsAmbiente = 1, ObjCliente.CliRSocialNome, 'NF-E EMITIDA EM AMBIENTE DE HOMOLOGACAO - SEM VALORFISCAL');
              Dest.EnderDest.xLgr    := ObjCliente.CliEndereco;
              Dest.EnderDest.nro     := ObjCliente.CliNumero;
              Dest.EnderDest.xCpl    := ObjCliente.CliComplemento;
              Dest.EnderDest.xBairro := ObjCliente.CliBairro;

              if not(StrToIntDef(ObjCliente.CliCidade.CidCodMunicipio, 0) > 0) then
                raise Exception.Create('Código Município do Cliente inválido. VERIFIQUE!');

              Dest.EnderDest.cMun    := StrToInt(ObjCliente.CliCidade.CidCodMunicipio);
              Dest.EnderDest.xMun    := ObjCliente.CliCidade.CidNome;
              Dest.EnderDest.UF      := ObjCliente.CliCidade.CidUF;
              Dest.EnderDest.CEP     := StrToInt(ObjCliente.CliCEP);

              Dest.EnderDest.cPais   := StrToIntDef(ObjCliente.CliCidade.CidPais.PaiCodigo, 0);
              Dest.EnderDest.xPais   := ObjCliente.CliCidade.CidPais.PaiNome;
              Dest.EnderDest.fone    := ObjCliente.CliTelefone;

              vUFDest   := ObjCliente.CliCidade.CidUF;
              vTipoDest := ObjCliente.CliRegime;
              vPaisDest := ObjCliente.CliCidade.CidPais.PaiNome;
            end
            else
            begin
              Dest.indIEDest         := inNaoContribuinte;
              Dest.xNome             := Trim(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_AVULSO_RAZAO.AsString);
              Dest.ISUF              := '';

              if (Trim(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_AVULSO_CNPJ_CPF.AsString) <> EmptyStr) then
                Dest.CNPJCPF := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_AVULSO_CNPJ_CPF.AsString;

              if (Trim(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_AVULSO_ENDERECO.AsString) <> EmptyStr) then
                Dest.EnderDest.xLgr := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_AVULSO_ENDERECO.AsString;

              if (Trim(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_AVULSO_NUMERO.AsString) <> EmptyStr) then
                Dest.EnderDest.nro := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_AVULSO_NUMERO.AsString;

              if (Trim(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_AVULSO_COMPLEMENTO.AsString) <> EmptyStr) then
                Dest.EnderDest.xCpl := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_AVULSO_COMPLEMENTO.AsString;

              if (Trim(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_AVULSO_BAIRRO.AsString) <> EmptyStr) then
                Dest.EnderDest.xBairro := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_AVULSO_BAIRRO.AsString;

              try
                ObjCidade := UClassCidade.RetornarDadosCidade(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_AVULSO_COD_CIDADE.AsInteger);

                if (ObjCidade.CidId > 0) then
                begin
                  Dest.EnderDest.cMun := StrToInt(ObjCidade.CidCodMunicipio);
                  Dest.EnderDest.xMun := ObjCidade.CidNome;
                end
                else
                begin
                  Dest.EnderDest.cMun := 3169901;
                  Dest.EnderDest.xMun := 'UBA';
                end;
              finally
                FreeAndNil(ObjCidade);
              end;

              Dest.EnderDest.UF   := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_AVULSO_ESTADO.AsString;

              if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_AVULSO_CEP.AsString <> EmptyStr) then
                Dest.EnderDest.CEP := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_AVULSO_CEP.AsInteger;

              if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_AVULSO_ENDERECO.AsString <> EmptyStr) then
                Dest.EnderDest.fone := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_AVULSO_TELEFONE.AsString;;

              Dest.EnderDest.cPais   := 1058;
              Dest.EnderDest.xPais   := 'BRASIL';

              vUFDest                := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_AVULSO_ESTADO.AsString;
              vTipoDest              := ObjCliente.CliRegime;
              vPaisDest              := 'BRASIL';
            end;
          finally
            FreeAndNil(ObjCliente);
          end;
        end;

        if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') then
        begin
          vOpMunicipal := (Emit.EnderEmit.cMun = Dest.EnderDest.cMun);
          if (Dest.idEstrangeiro <> EmptyStr) then
          begin
            vOpInterEstadual := False;
            vOpInterna := False;
            vOpExterior := False;
            Ide.idDest := doExterior;
          end
          else
          if (Emit.EnderEmit.UF = Dest.EnderDest.UF) then
          begin
            vOpInterEstadual := False;
            vOpInterna := True;
            vOpExterior := False;
            Ide.idDest := doInterna;
          end
          else
          begin
            vOpInterEstadual := True;
            vOpInterna := False;
            vOpExterior := (vPaisDest <> 'BRASIL');
            Ide.idDest := doInterestadual;
          end;
        end
        else
        begin
          vOpInterEstadual := False;
          vOpInterna := True;
          Ide.idDest := doInterna;
          vOpExterior := False;
        end;

        if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString = '65') then
        begin
          Ide.idDest := doInterna;
          Ide.indPres := pcPresencial;
          Ide.indFinal := cfConsumidorFinal;
          Dest.indIEDest := inNaoContribuinte;
          vOpInterna := True;
          vOpExterior := False;
        end;

        if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_INTERMEDIADOR.AsInteger > 0) then
        begin
          Ide.indPres := pcInternet;

          try
            ObjIntermediador := UClassIntermediador.RetornaDadosIntermediador(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_INTERMEDIADOR.AsInteger);

            Ide.indIntermed := iiOperacaoComIntermediador;
            infIntermed.CNPJ := ObjIntermediador.InterCNPJ;
            infIntermed.idCadIntTran := ObjIntermediador.InterRazao;
          finally
            FreeAndNil(ObjIntermediador);
          end;
        end;

        // 4 - Ítens da NFe
        // ---------------------------------------------------------------------------
        vSeqItens := 0;
        DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.FetchAll;
        vQtdeItens := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.RecordCount;

        //verifico se a nota é do exterior pelo cfop
        if ((Copy(ObjNaturezaOperacao.NopCfop, 1, 1) = '7') or (Copy(ObjNaturezaOperacao.NopCfop, 1, 1) = '3')) then
        begin
          if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_LOCAL_EMBARQUE.AsInteger > 0) then
          begin
            vOpInterEstadual := False;
            vOpInterna := False;
            vOpExterior := True;
            Ide.idDest := doExterior;

            try
              ObjLocalEmbarque := UClassLocalEmbarqueExterior.RetornaDadosLocalEmbarque(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_LOCAL_EMBARQUE.AsInteger);
              exporta.UFSaidaPais := ObjLocalEmbarque.LocalEmbUF;
              exporta.xLocExporta := ObjLocalEmbarque.LocalEmbSaida;
            finally
              FreeAndNil(ObjLocalEmbarque);
            end;
          end;

          //Descubro o kg de cada peça, para fazer o calculo
          vQtdeTrib := TGlobal.GetInstance.Arredondar(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_PESO_BRUTO.AsCurrency /
                                                      UClassNotaFiscalEmitida.RetornarQtdeTotalItens(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger), 4);
        end;

        DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.First;
        while not(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.Eof) do
        begin
          Inc(vSeqItens);

          with Det.Add do
          begin
            Prod.nItem    := vSeqItens;
            // Validar e informar cod barras
            if (ValidarGTIN(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMPRD_COD_BARRAS.AsString) = EmptyStr) then
            begin
              if (Copy(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMPRD_COD_BARRAS.AsString, 1, 1) = '0') and
                 (Length(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMPRD_COD_BARRAS.AsString) > 13)
              then
                Prod.cEAN := copy(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMPRD_COD_BARRAS.AsString, 2, Length(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMPRD_COD_BARRAS.AsString))
              else
                Prod.cEAN := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMPRD_COD_BARRAS.AsString
            end
            else
            begin
              if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMPRD_COD_BARRAS.AsString <> EmptyStr) then
              begin
                vCodigoEAN := TGlobal.GetInstance.PreencherEspacoEsquerda(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMPRD_COD_BARRAS.AsString, '0', 13);
                vCodigoEAN := vCodigoEAN + EAN13_DV(vCodigoEAN);
                if (ValidarGTIN(vCodigoEAN) = EmptyStr) then
                  Prod.cEAN := vCodigoEAN
                else
                  Prod.cEAN     := 'SEM GTIN';
              end
              else
              begin
                Prod.cEAN     := 'SEM GTIN';
                Prod.cEANTrib := 'SEM GTIN';
              end;
            end;
            Prod.cEANTrib := Prod.cEAN;

            Prod.cProd    := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_PRODUTO.AsString;
            Prod.xProd    := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_DESCRICAO.AsString;

            if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_NCM.AsString <> EmptyStr) then
              Prod.NCM      := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_NCM.AsString;

            Prod.CFOP     := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_CFOP.AsString;
            Prod.uCom     := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_UNIDADE.AsString;
            Prod.qCom     := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_QUANTIDADE.AsFloat;
            Prod.vUnCom   := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_UNITARIO.AsFloat;
            Prod.vProd    := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_SUB_TOTAL.AsFloat;

            //Se for nota interna
            Prod.uTrib    := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_UNIDADE.AsString;
            Prod.qTrib    := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_QUANTIDADE.AsFloat;
            Prod.vUnTrib  := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_UNITARIO.AsFloat;

            //se for nota para o exterior
            if (vOpExterior = True) then
            begin
              Prod.uTrib    := 'KG';
              Prod.qTrib    := TGlobal.GetInstance.Arredondar(vQtdeTrib * DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_QUANTIDADE.AsFloat, 4);

//              if (TGlobal.GetInstance.EmpTipoEmpresa = 'B') then
//                Prod.vUnTrib  := TGlobal.GetInstance.Arredondar(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_SUB_TOTAL.AsFloat, 10)
//              else
                Prod.vUnTrib  := TGlobal.GetInstance.Arredondar(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_SUB_TOTAL.AsFloat /
                                                               (vQtdeTrib * DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_QUANTIDADE.AsFloat), 10);
            end;

            Prod.vDesc    := TGlobal.GetInstance.Arredondar(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_DESCONTO.AsFloat +
                                                            DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_DESCONTO_RATEADO.AsFloat, 2);

            // Outras Despezas Item +  o Valor de outras despezas / Qtde Itens
            Prod.vOutro   := (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_DESPESAS.AsFloat +
                              DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_DESPESAS_RATEADO.AsFloat);

            // Dividindo o Valor de frete entre os itens
            Prod.vFrete   := (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_FRETE.AsFloat);
            // Dividindo o Valor de seguro entre os itens
            Prod.vSeg     := (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_SEGURO.AsFloat);
            // Cest
            if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_CEST.AsString <> EmptyStr) then
              Prod.CEST     := (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_CEST.AsString);

            // FCI
            if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_CODIGO_FCI.AsString <> EmptyStr) then
              Prod.nFCI    := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_CODIGO_FCI.AsString;

            Prod.cBenef   := Trim(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_COD_BENEF.AsString);

            vDesconto := vDesconto + Prod.vDesc;

            if ((Trim(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMPEV_COD_PED_CLIENTE.AsString) <> EmptyStr) or
               (Trim(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_PEDIDO.AsString) <> EmptyStr))
            then
            begin
              if (Trim(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMPEV_COD_PED_CLIENTE.AsString) <> EmptyStr) then
                Prod.xPed := Copy(Trim(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMPEV_COD_PED_CLIENTE.AsString), 1, 15)
              else
                Prod.xPed := Copy(Trim(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_PEDIDO.AsString), 1, 15);

              if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_PEDIDO_ITEM.AsInteger > 0) then
                Prod.nItemPed := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_PEDIDO_ITEM.AsString
              else
                Prod.nItemPed := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_SEQUENCIA.AsString;

              vMensagemPedidoCliente := Trim(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMPEV_COD_PED_CLIENTE.AsString);
            end;

            if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMPRD_CODIGO_ANP.AsInteger > 0) then
            begin
              Prod.uTrib := 'KG';
              Prod.comb.cProdANP := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMPRD_CODIGO_ANP.AsInteger;
              Prod.comb.descANP := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMPRD_DESC_PROD_ANP.AsString;
              Prod.comb.pGLP := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMPRD_PERCENTUAL_GLP.AsCurrency;
              Prod.comb.pGNn := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMPRD_PERCENTUAL_GAS_NACIONAL.AsCurrency;
              Prod.comb.pGNi := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMPRD_PERCENTUAL_GAS_IMPORTADO.AsCurrency;
              Prod.comb.UFcons := vUFDest;
              With Prod.comb.origComb.Add do
              Begin
               indImport := iiNacional; //iiImportado
               cUFOrig   := UFToCUF(TGlobal.GetInstance.EstSigla);
               pOrig     := 100;
              End;
            end;

            if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_IMPORTACAO.AsString = 'S') then
            begin
              vAberturaDI.pInteger01 := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_NOTA_FISCAL.AsInteger;
              vAberturaDI.pInteger02 := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_SEQUENCIA.AsInteger;
              UClassNotaFiscalEmitida.AbrirQueryDI(vAberturaDI);
              with Prod.DI.Add do
              begin
                // Numero DI
                nDi := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_DINFDI_NUMERO.AsString;
                // Data DI
                dDi := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_DINFDI_DT_DI.AsDateTime;
                // Local Desembarque
                xLocDesemb := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_DINFDI_LOCAL_DESEMB.AsString;
                // UF Desmbarque
                UFDesemb := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_DINFDI_UF_DESEMB.AsString;
                // Data DI
                dDesemb := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_DINFDI_DT_DESEMB.AsDateTime;
                // Via de transporte 1 - Marítima; 2 - Fluvial; 3 - Lacustre; 4 - Aérea; 5 - Postal 6 - Ferroviária; 7 - Rodoviária; 8 - Conduto / Rede Transmissão; 9 - Meios Próprios; 10 - Entrada / Saída ficta.
                tpViaTransp := StrToTipoViaTransp(ok, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_DINFDI_VIA_TRANSP.AsString);
                // valor da AFRMM - Adicional ao Frete para Renovação da Marinha Mercante no caso da via de transporte marítima.
                vAFRMM := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_DINFDI_VALOR_AFRMM.AsCurrency;
                // Forma de importação quanto a intermediação: 1 - Importação por conta própria; 2 - Importação por conta e ordem; 3 - Importação por encomenda;
                tpIntermedio := StrToTipoIntermedio(ok, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_DINFDI_INTERMEDIO.AsString);
                // CNPJ do adquirente ou do encomendante no caso de importação por conta e ordem ou por encomenda.
                CNPJ := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_DINFDI_CNPJ_ADQ.AsString;
                // Sigla da UF do CNPJ do adquirente ou do encomendante no caso de importação por conta e ordem ou por encomenda.
                UFTerceiro := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_DINFDI_UF_ADQ.AsString;
                // informar o código do exportador, usado nos sistemas internos de informação do emitente da NF-e
                cExportador := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_DINFDI_EXPORTADOR.AsString;

                with adi.Add do
                begin
                  // Número Adição
                  nAdicao := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_DINFDI_ADICAO.AsInteger;
                  // Sequencia Adição
                  nSeqAdi := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_DINFDI_ITEM.AsInteger;
                  // Código fabricante estrangeiro
                  cFabricante := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_DINFDI_COD_FABRICANTE.AsString;
                  // Valor desconto DI
                  vDescDI := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_DINFDI_VALOR_DESC.AsCurrency;
                  // Número do ato concessório de Drawback quando aplicáve
                  nDraw := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_DINFDI_DRAWBACK.AsString;
                end;
              end;
              DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_DI.Close;
            end;

            with Imposto do
            begin
              // ICMS
              ICMS.orig        := StrToOrig(ok, DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ORIGEM.AsString);
              // Se CRT = 1 - SIMPLES NACIONAL
              if ((TGlobal.GetInstance.EmpCrt = 1) or (TGlobal.GetInstance.EmpCrt = 4)) then
              begin
                if (MatchStr(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_CSOSN.AsString, ['02', '15', '53', '61'])) then
                begin
                  ICMS.CST         := StrToCSTICMS(ok, DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_CSOSN.AsString);
                  ICMS.pCredSN       := 0;
                  ICMS.vCredICMSSN   := 0;
                end
                else
                begin
                  ICMS.CSOSN       := StrToCSOSNIcms(ok, DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_CSOSN.AsString);
                  ICMS.pCredSN     := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_CRED_ALIQ.AsFloat;
                  ICMS.vCredICMSSN := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_CRED_VALOR.AsFloat;
                end;
              end
              // Se CRT  2 - SIMPLES NACIONAL EXCESSO DO SUBLIMITE DA RECEITA BRUTA  ou 3 - TRIBUTAÇÃO NORMAL
              else
              begin
                ICMS.CST         := StrToCSTICMS(ok, DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_CST.AsString);
                ICMS.pCredSN       := 0;
                ICMS.vCredICMSSN   := 0;
              end;

              ICMS.modBC       := dbiValorOperacao;
              ICMS.vBC         := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_BC.AsFloat;
              ICMS.pICMS       := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ.AsFloat;
              ICMS.vICMS       := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_VALOR.AsFloat;
              ICMS.pRedBC      := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_RED_BC.AsFloat;

              // ICMS ST
              if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ST_VALOR.AsFloat > 0) then
              begin
                ICMS.modBCST       := StrTomodBCST(ok, DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ST_MOD_BC.AsString);
                ICMS.vBCST         := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ST_BC.AsFloat;
                ICMS.pICMSST       := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ST_ALIQ.AsFloat;
                ICMS.vICMSST       := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ST_VALOR.AsFloat;
                ICMS.pMVAST        := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_MVA.AsFloat;
                ICMS.pRedBCST      := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ST_RED_BC.AsFloat;
              end;

              // ST REtido
              ICMS.vBCSTRet         := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ST_BC_RET.AsFloat;
              ICMS.vICMSSTRet       := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ST_VALOR_RET.AsFloat;
              ICMS.vICMSSubstituto  := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_SUBSTITUO.AsFloat;

              // FCP
              ICMS.vBCFCP := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_ICMS_BC.AsFloat;
              ICMS.pFCP   := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_ICMS_ALIQ.AsFloat;
              ICMS.vFCP   := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_ICMS_VALOR.AsFloat;

              ICMS.vBCFCPST := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_ST_BC.AsFloat;
              ICMS.pFCPST   := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_ST_ALIQ.AsFloat;
              ICMS.vFCPST   := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_ST_VALOR.AsFloat;

              ICMS.vBCFCPSTRet := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_BC.AsFloat;
              ICMS.pFCPSTRet   := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_ALIQ.AsFloat;
              ICMS.vFCPSTRet   := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_VALOR.AsFloat;

              ICMS.pST := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_PERC_ST.AsFloat;

              // Icms Desonerado
              if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_DESON_VALOR.AsCurrency > 0) then
              begin
                ICMS.vICMSDeson := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_DESON_VALOR.AsCurrency;
                ICMS.motDesICMS := StrTomotDesICMS(ok, DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_MOT_DESON.AsString);
              end;

              // Icms Diferido
              if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_DIF_VALOR.AsCurrency > 0) then
              begin
                ICMS.pDif     := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_DIF_ALIQ.AsCurrency;
                ICMS.vICMSOp  := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_OP.AsCurrency;
                ICMS.vICMSDif := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_DIF_VALOR.AsCurrency;
              end;

              // Partilha ICMS
              if (vUFDest <> TGlobal.GetInstance.EstSigla) and (vTipoDest = 'C') then
              begin
                ICMSUFDest.vBCUFDest      := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_BC_UF_DEST.AsFloat;
                ICMSUFDest.pICMSUFDest    := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ_UF_DEST.AsFloat;
                ICMSUFDest.pICMSInter     := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ_INTER.AsFloat;
                ICMSUFDest.vICMSUFDest    := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_UF_DEST.AsFloat;
                ICMSUFDest.vICMSUFRemet   := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_UF_ORIGEM.AsFloat;
                ICMSUFDest.pICMSInterPart := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_PARTILHA.AsFloat;
                ICMSUFDest.vBCFCPUFDest   := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_BC.AsFloat;
                ICMSUFDest.pFCPUFDest     := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_ALIQ.AsFloat;
                ICMSUFDest.vFCPUFDest     := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_VALOR.AsFloat;
              end;

//              // IPI
//              if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_IPI_CST.AsString <> EmptyStr) then
//              begin
//                IPI.CST          := StrToCSTIPI(ok, DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_IPI_CST.AsString);
//                IPI.vBC          := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_SUB_TOTAL.AsFloat;
//                IPI.pIPI         := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_IPI_ALIQ.AsFloat;
//                IPI.vIPI         := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_IPI_VALOR.AsFloat;
//              end;
//              // IPI DEVOLVIDO
//              If (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_DEV_VALOR_IPI.AsFloat > 0) then
//              begin
//                pDevol := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_DEV_PERC.AsCurrency;
//                vIPIDevol := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_DEV_VALOR_IPI.AsCurrency;
//              end;

              // Imposto devolvido
              if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_FINALIDADE.AsInteger = 4) then
              begin
                pDevol    := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_DEV_PERC.AsFloat;
                vIPIDevol := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_DEV_VALOR_IPI.AsFloat;
              end;

              if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_IPI_CST.AsString <> EmptyStr) then
              begin
                IPI.CST          := StrToCSTIPI(ok, DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_IPI_CST.AsString);
                IPI.vBC          := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_IPI_BC.AsFloat;
                IPI.pIPI         := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_IPI_ALIQ.AsFloat;
                IPI.vIPI         := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_IPI_VALOR.AsFloat;
                //IPI.cEnq         := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_IPI_ENQ.AsString;
              end;

              // PIS CONFINS
              if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_PIS_CST.AsString <> EmptyStr) then
              begin
                PIS.CST          := StrToCSTPIS(ok, DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_PIS_CST.AsString);
                PIS.vBC          := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_PIS_BC.AsFloat;
                PIS.pPIS         := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_PIS_ALIQ.AsFloat;
                PIS.vPIS         := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_PIS_VALOR.AsFloat;
              end;

              if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_CONFINS_CST.AsString <> EmptyStr) then
              begin
                COFINS.CST       := StrToCSTCOFINS(ok, DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_CONFINS_CST.AsString);
                COFINS.vBC       := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_CONFINS_BC.AsFloat;
                COFINS.pCOFINS   := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_CONFINS_ALIQ.AsFloat;
                COFINS.vCOFINS   := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_CONFINS_VALOR.AsFloat;
              end;

              // Se for nota de importação
              if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_IMPORTACAO.AsString = 'S') then
              begin
                II.vBc      := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_BC_II.AsCurrency;
                II.vDespAdu := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_DESP_ADUANEIRAS.AsCurrency;
                II.vII      := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_II.AsCurrency;
                II.vIOF     := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_IOF.AsCurrency;
              end;
            end;
          end;
          DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.Next;
        end;

        if (ObjNaturezaOperacao.NopGeraFinanceiro = 'S') then
        begin
          // Informações de fatura e duplicata se não for NFC-e
          if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') then
          begin
            DMNotaFiscalEmitida.ACBrNFeDANFEFast.ExibeCampoFatura := True;
            //5 - Financeiro
            if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_PEDIDO_VENDA.AsInteger > 0) then
              Cobr.Fat.nFat  := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_PEDIDO_VENDA.AsString
            else
              Cobr.Fat.nFat  := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsString;

            Cobr.Fat.vOrig := (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsFloat -
                              DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_IRRF.AsFloat);

            Cobr.Fat.vDesc := 0;

            Cobr.Fat.vLiq  := (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsFloat -
                              DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_IRRF.AsFloat);

            ObjFormaPagto := UClassFormaPagto.RetornarDadosFormaPagto(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_FORMA_PAGTO.AsInteger);
            if (ObjFormaPagto.FpgNotaFiscal = 'P') then
            begin
              while not(DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.Eof) do
              begin
                with Cobr.Dup.Add do
                begin
                  vSeqParcela := vSeqParcela + 1;
                  nDup  := FormatFloat('000', vSeqParcela);
                  dVenc := DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTOREC_DT_VENCIMENTO.AsDateTime;
                  vDup  := DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTOREC_VALOR.AsFloat;
                end;
                DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.Next;
              end;
            end;

            //  NFE 4.0 - Informações de Pagamento
            //  Obrigatório o preenchimento do Grupo Informações de Pagamento para NF-e e NFC-e.
            //  Para as notas com finalidade de Ajuste ou Devolução o
            //  campo Forma de Pagamento deve ser preenchido com 90=Sem Pagamento.
            // Abrir Query Lista Recebimentos
            if (DMNotaFiscalEmitida.ACBrNFeNota.Configuracoes.Geral.VersaoDF = ve400) then
            begin
              DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.FetchAll;
              DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.First;
              while not(DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.Eof) do
              begin
                with pag.Add do
                begin
                  tPag  := StrToFormaPagamento(ok, FormatFloat('00', DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTOFPG_FORMA_PAGTO_NFE.AsInteger));
                  vPag  := DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTOREC_VALOR.AsFloat;
                  //Indico o tipo de integração
                  //1 - TEF
                  //2 - Máquininha
                  if ((DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTOFPG_FORMA_PAGTO_NFE.AsInteger = 3) or
                     (DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTOFPG_FORMA_PAGTO_NFE.AsInteger = 4) or
                     (DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTOFPG_FORMA_PAGTO_NFE.AsInteger = 17))
                  then
                  begin
                    tpIntegra := StrTotpIntegra(ok, '2');
                  end;
                end;
                DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.Next;
              end;
              pag.vTroco := 0;
            end;
          end
          else
          begin
            if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ORIGEM.AsString <> 'NFCE') then
            begin
              DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.FetchAll;
              DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.First;
              while not(DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.Eof) do
              begin
                with pag.Add do
                begin
                  tPag  := StrToFormaPagamento(ok, FormatFloat('00', DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTOFPG_FORMA_PAGTO_NFE.AsInteger));
                  vPag  := DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTOREC_VALOR.AsFloat;
                  //Indico o tipo de integração
                  //1 - TEF
                  //2 - Máquininha
                  if ((DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTOFPG_FORMA_PAGTO_NFE.AsInteger = 3) or
                     (DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTOFPG_FORMA_PAGTO_NFE.AsInteger = 4) or
                     (DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTOFPG_FORMA_PAGTO_NFE.AsInteger = 17))
                  then
                    tpIntegra := StrTotpIntegra(ok, '2');
                end;
                DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.Next;
              end;
              pag.vTroco := 0;
            end
            else
            begin
              if (DMNFCe.fdqryLISTA_NOTA_NFCE_PG.RecordCount > 0) then
              begin
                DMNFCe.fdqryLISTA_NOTA_NFCE_PG.FetchAll;
                DMNFCe.fdqryLISTA_NOTA_NFCE_PG.First;
                pag.vTroco := DMNFCe.fdqryLISTA_NOTA_NFCE_PGNF_VALOR_TROCO.AsFloat;
                while not(DMNFCe.fdqryLISTA_NOTA_NFCE_PG.Eof) do
                begin
                  with pag.Add do
                  begin
                    if ((DMNFCe.fdqryLISTA_NOTA_NFCE_PGNFPG_ESPECIE_MOEDA_NFE.AsString = '03') or
                       (DMNFCe.fdqryLISTA_NOTA_NFCE_PGNFPG_ESPECIE_MOEDA_NFE.AsString = '04') or
                       (DMNFCe.fdqryLISTA_NOTA_NFCE_PGNFPG_ESPECIE_MOEDA_NFE.AsString = '17'))
                    then
                       tpIntegra := StrTotpIntegra(ok, '2');

                    tPag  := StrToFormaPagamento(ok, DMNFCe.fdqryLISTA_NOTA_NFCE_PGNFPG_ESPECIE_MOEDA_NFE.AsString);
                    vPag  := DMNFCe.fdqryLISTA_NOTA_NFCE_PGNFPG_VALOR_PGTO.AsFloat;
                  end;
                  DMNFCe.fdqryLISTA_NOTA_NFCE_PG.Next;
                end;
              end
            end;
          end;
        end
        else
        begin
          if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString = '65') then
          begin
            if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ORIGEM.AsString <> 'NFCE') then
            begin
              if (DMNotaFiscalEmitida.fdqryLISTA_NFCE_PGTO.RecordCount > 0) then
              begin
                DMNotaFiscalEmitida.fdqryLISTA_NFCE_PGTO.FetchAll;
                DMNotaFiscalEmitida.fdqryLISTA_NFCE_PGTO.First;

                if not(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NFCE_NAO_EXPORTAR.AsString = 'S') then
                  pag.vTroco := DMNotaFiscalEmitida.fdqryLISTA_NFCE_PGTOORC_VALOR_TROCO.AsFloat;

                while not(DMNotaFiscalEmitida.fdqryLISTA_NFCE_PGTO.Eof) do
                begin
                  with pag.Add do
                  begin
                    if ((DMNotaFiscalEmitida.fdqryLISTA_NFCE_PGTOORCP_FORMA_PAGTO_NFE.AsString = '03') or
                       (DMNotaFiscalEmitida.fdqryLISTA_NFCE_PGTOORCP_FORMA_PAGTO_NFE.AsString = '04') or
                       (DMNotaFiscalEmitida.fdqryLISTA_NFCE_PGTOORCP_FORMA_PAGTO_NFE.AsString = '17'))
                    then
                       tpIntegra := StrTotpIntegra(ok, '2');

                    tPag  := StrToFormaPagamento(ok, DMNotaFiscalEmitida.fdqryLISTA_NFCE_PGTOORCP_FORMA_PAGTO_NFE.AsString);

                    if not(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NFCE_NAO_EXPORTAR.AsString = 'S') then
                      vPag  := DMNotaFiscalEmitida.fdqryLISTA_NFCE_PGTOORCP_VALOR.AsFloat
                    else
                      vPag  := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsFloat;
                  end;
                  DMNotaFiscalEmitida.fdqryLISTA_NFCE_PGTO.Next;
                end;
              end
            end
            else
            begin
              if (DMNFCe.fdqryLISTA_NOTA_NFCE_PG.RecordCount > 0) then
              begin
                DMNFCe.fdqryLISTA_NOTA_NFCE_PG.FetchAll;
                DMNFCe.fdqryLISTA_NOTA_NFCE_PG.First;
                pag.vTroco := DMNFCe.fdqryLISTA_NOTA_NFCE_PGNF_VALOR_TROCO.AsFloat;
                while not(DMNFCe.fdqryLISTA_NOTA_NFCE_PG.Eof) do
                begin
                  with pag.Add do
                  begin
                    if ((DMNFCe.fdqryLISTA_NOTA_NFCE_PGNFPG_ESPECIE_MOEDA_NFE.AsString = '03') or
                       (DMNFCe.fdqryLISTA_NOTA_NFCE_PGNFPG_ESPECIE_MOEDA_NFE.AsString = '04') or
                       (DMNFCe.fdqryLISTA_NOTA_NFCE_PGNFPG_ESPECIE_MOEDA_NFE.AsString = '17'))
                    then
                       tpIntegra := StrTotpIntegra(ok, '2');
                    tPag  := StrToFormaPagamento(ok, DMNFCe.fdqryLISTA_NOTA_NFCE_PGNFPG_ESPECIE_MOEDA_NFE.AsString);
                    vPag  := DMNFCe.fdqryLISTA_NOTA_NFCE_PGNFPG_VALOR_PGTO.AsFloat;
                  end;
                  DMNFCe.fdqryLISTA_NOTA_NFCE_PG.Next;
                end;
              end
            end;
          end
          else
          begin
            // Se não gerou financeiro informa 90 - Sem Pagto
            with pag.Add do
            begin
              tPag  := fpSemPagamento;
            end;
          end;
        end;

        // 6 - Transporte
        if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') then
        begin
          Transp.modFrete := StrTomodFrete(ok, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_TIPO_FRETE.AsString);
          // Transportadora - Volume
          with Transp.Vol.Add do
          begin
            qVol  := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VOLUME.AsInteger;
            esp   := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ESPECIE.AsString;
            marca := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MARCA.AsString;
            nVol  := '';
            pesoL := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_PESO_LIQUIDO.AsFloat;
            pesoB := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_PESO_BRUTO.AsFloat;
          end;

          // Transportadora - Dados Transportador
          if not(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_TRANSPORTADOR.AsInteger > 0) then
          begin
            Transp.Transporta.CNPJCPF := '';
            Transp.Transporta.xNome   := '';
            Transp.Transporta.IE      := '';
            Transp.Transporta.xEnder  := '';
            Transp.Transporta.xMun    := '';
            Transp.Transporta.UF      := '';
          end
          else
          begin
            try
              ObjTransportador := UClassTransportador.RetornarDadosTransportador(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_TRANSPORTADOR.AsInteger);
              if (ObjTransportador.TranspId > 0) then
              begin
                Transp.Transporta.CNPJCPF := ObjTransportador.TranspCnpjCpf;
                Transp.Transporta.xNome   := ObjTransportador.TranspRSocialNome;
                if (ObjTransportador.TranspTipoPessoa = 'J') then
                  Transp.Transporta.IE      := ObjTransportador.TranspIeRg;
                Transp.Transporta.xEnder  := ObjTransportador.TranspEndereco +' '+ObjTransportador.TranspNumero;
                Transp.Transporta.xMun    := ObjTransportador.TranspCidade.CidNome;
                Transp.Transporta.UF      := ObjTransportador.TranspCidade.CidUF;
              end;
            finally
              FreeAndNil(ObjTransportador);
            end;
          end;
        end
        else
          Transp.modFrete := StrTomodFrete(ok, '9');

        if (Trim(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_PLACA.AsString) <> EmptyStr) and (vOpMunicipal = True) then
        begin
          Transp.veicTransp.placa   := Trim(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_PLACA.AsString);
          Transp.veicTransp.UF      := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_UF_PLACA.AsString;
          Transp.veicTransp.RNTC    := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_RNTRC.AsString;
        end;

        // Informação de importação
        // 7 - Informações finais da NFe
        // ---------------------------------------------------------------------------
        // ICMS
        Total.ICMSTot.vBC     := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_BC_ICMS.AsFloat;
        Total.ICMSTot.vICMS   := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_ICMS.AsFloat;
        Total.ICMSTot.vICMSDeson := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_ICMS_DESON.AsFloat;
        // Partilha ICMS e FCP
        Total.ICMSTot.vFCPUFDest   := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_FCP.AsFloat;
        Total.ICMSTot.vICMSUFRemet := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_ICMS_UF_ORIGEM.AsFloat;
        Total.ICMSTot.vICMSUFDest  := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_ICMS_UF_DEST.AsFloat;
        // ST
        Total.ICMSTot.vBCST   := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_BC_ST.AsFloat;
        Total.ICMSTot.vST     := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_ST.AsFloat;
        // FCP
        Total.ICMSTot.vFCP      := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_FCP_ICMS.AsFloat;
        Total.ICMSTot.vFCPST    := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_FCP_ST.AsFloat;
        Total.ICMSTot.vFCPSTRet := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_FCP_ST_RET.AsFloat;
        // Produtos
        Total.ICMSTot.vProd   := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_PRODUTOS.AsFloat;
        Total.ICMSTot.vFrete  := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_FRETE.AsFloat;
        Total.ICMSTot.vSeg    := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_SEGURO.AsFloat;

        if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ORIGEM.AsString = 'PRE-VENDA')  then
          Total.ICMSTot.vDesc   := vDesconto //DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_DESCONTO.AsFloat;
        else
          Total.ICMSTot.vDesc   := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_DESCONTO.AsFloat;

        Total.ICMSTot.vOutro  := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_DESPESAS.AsFloat;

        // IPI PIS COFINS
        Total.ICMSTot.vIPI    := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_IPI.AsFloat;
        Total.ICMSTot.vPIS    := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_PIS.AsFloat;
        Total.ICMSTot.vCOFINS := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_COFINS.AsFloat;
        // II
        Total.ICMSTot.vII :=  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_II.AsFloat;

        // TOTAL
        Total.ICMSTot.vNF     := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsFloat;

        //ipi devolvido
        if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_IPI_DEVOLV.AsFloat > 0) then
          Total.ICMSTot.vIPIDevol := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_IPI_DEVOLV.AsFloat;

        // IRRF
        if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_IRRF.AsFloat > 0) then
        begin
          Total.retTrib.vBCIRRF := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_BC_IRRF.AsFloat;
          Total.retTrib.vIRRF := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_IRRF.AsFloat;
        end;

        // Observações adicionais contábeis
        // Montar Dados Adicionais com informações de tributos obrigátoria Se finalidade da NF for 1 - NORMAL
        if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_FINALIDADE.AsInteger = 1) then
          vDadosAdicionais := UClassNotaFiscalEmitida.MontarDadosAdicionaisObrigatorios(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger,
                                                                                        ObjNaturezaOperacao.NopCfopGrupo,
                                                                                        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_REDESPACHO.AsInteger,
                                                                                        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_TIPO_FRETE_RED.AsInteger,
                                                                                        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsCurrency,
                                                                                        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ALIQ_CRED_ICMS.AsCurrency,
                                                                                        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_CRED_ICMS.AsCurrency,
                                                                                        vTipoDest,
                                                                                        vUFDest,
                                                                                        vMsgNFCe);

        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL.Edit;
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_DADOS_FISCAIS.AsString := vDadosAdicionais;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL.Post;

        if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_DADOS_ADICIONAIS.AsString <> EmptyStr) then
          vDadosAdicionais := vDadosAdicionais + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_DADOS_ADICIONAIS.AsString + #13;


        if vMensagemPedidoCliente <> EmptyStr then
          vDadosAdicionais := vDadosAdicionais + ' NUMERO PEDIDO: ' + vMensagemPedidoCliente + #13;

        if ((vDadosAdicionais <> EmptyStr) and
           (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_IRRF.AsFloat > 0))
        then
        begin
          vDadosAdicionais := vDadosAdicionais +
                              'IRRF de R$' +
                              FormatFloat('###,##0.00', DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_IRRF.AsFloat) +
                              ' conforme art. 64 da Lei 9.430/1996.' + #13;
        end;

        if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString = '65') then
        begin
          if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ORIGEM.AsString <> 'NFCE') then
          begin
            //Carrega configuração pré-venda
            UClassOrcamento.CarregarConfiguracaoECF;

            //Imprime o nome do vendedor
            if (DMOrcamento.fdqryTB_ECFECF_IMPRIMIR_VENDEDOR.AsString = 'S') then
            begin
              ObjVendedor := UClassVendedor.RetornarDadosVendedor(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VENDEDOR.AsInteger);
              try
                if (ObjVendedor.VdrId > 0) then
                begin
                  vDadosAdicionais := vDadosAdicionais +
                                      'VENDEDOR: ' +
                                      IntToStr(ObjVendedor.VdrId) +
                                      ' - ' +
                                      ObjVendedor.VdrApelido + #13;
                end;
              finally
                FreeAndNil(ObjVendedor);
              end;
            end;

            //Imprime o débido do cliente
            if (DMOrcamento.fdqryTB_ECFECF_CODIGO_CONSUMIDOR.AsInteger <> DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger) then
            begin
              if (DMOrcamento.fdqryTB_ECFECF_IMPRIMIR_DEBITO.AsString = 'S') then
              begin
                UClassOrcamento.AbrirQueryValorAbertoCliente(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger);
                vDadosAdicionais := vDadosAdicionais +
                                    'DEBITO ATUAL: R$' +
                                    FormatFloat('###,##0.00', DMOrcamento.fdqryValorAbertoClienteVALOR_ABERTO.AsCurrency) + #13;
              end;
            end;
          end
          else
          begin
            //Carrega Configuração do NFC-e
            UClassNotaFiscalEmitida.CarregarConfiguracaoNFCe;

            //Imprime o débido do cliente
            if (DMNFCe.fdqryTB_NFCeECF_CODIGO_CONSUMIDOR.AsInteger <> DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger) then
            begin
              if (DMNFCe.fdqryTB_NFCeECF_IMPRIMIR_DEBITO.AsString = 'S') then
              begin
                UClassOrcamento.AbrirQueryValorAbertoCliente(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger);
                vDadosAdicionais := vDadosAdicionais +
                                    'DEBITO ATUAL: R$' +
                                    FormatFloat('###,##0.00', DMOrcamento.fdqryValorAbertoClienteVALOR_ABERTO.AsCurrency) + #13;
              end;
            end;
          end;
        end;

        InfAdic.infCpl := vDadosAdicionais;

        if (TGlobal.GetInstance.EmpAutXMLContador = 'S') then
        begin
          with autXML.Add do
          begin
            CNPJCPF := TGlobal.GetInstance.EmpCpfContador;
          end;
        end;

        if (Trim(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_XPED.AsString) <> EmptyStr) then
          compra.xPed := Trim(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_XPED.AsString);

        //with InfAdic.obsCont.Add do
        //begin
        //  xCampo := 'Observacao';
        //  xTexto := DtmNotaFiscal.ibdtstTB_NOTA_FISCALNF_DADOS_ADICIONAIS.AsString;
        //end;
        // Observações adicionais ao fisco
        //with InfAdic.obsFisco.Add do
        //begin
        //  xCampo := '';
        //  xTexto := '';
        //end;

      finally
        FreeAndNil(ObjNaturezaOperacao);
      end;
    end;
    Result := True;
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Preencher Dados Nota Fiscal: '+E.Message);
    end;
  end;
end;

function CalcularTributosAprox(pNotaId: Integer): TValorTributos;
var
  vValorTributos: TValorTributos;
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                                                    ');
    Query.SQL.Add('    SUM(tb_nota_fiscal_item.nfi_valor_total * tb_ncm.ncm_aliq_nac / 100) as TributosNac,  ');
    Query.SQL.Add('    SUM(tb_nota_fiscal_item.nfi_valor_total * tb_ncm.ncm_aliq_est / 100) as TributosEst,  ');
    Query.SQL.Add('    SUM(tb_nota_fiscal_item.nfi_valor_total * tb_ncm.ncm_aliq_Mun / 100) as TributosMun   ');
    Query.SQL.Add('from tb_nota_fiscal_item                                                                  ');
    Query.SQL.Add('   left outer join tb_ncm on (tb_nota_fiscal_item.nfi_ncm = tb_ncm.ncm_codigo)            ');
    Query.SQL.Add('where                                                                                     ');
    Query.SQL.Add('   (tb_nota_fiscal_item.nfi_empresa = :nfi_empresa)                                       ');
    Query.SQL.Add('   and                                                                                    ');
    Query.SQL.Add('   (tb_nota_fiscal_item.nfi_nota_fiscal = :nfi_nota_fiscal)                               ');
    Query.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nfi_nota_fiscal').AsInteger := pNotaId;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vValorTributos.vTribNacionais := Query.FieldByName('TributosNac').AsCurrency;
      vValorTributos.vTribEstaduais := Query.FieldByName('TributosEst').AsCurrency;
      vValorTributos.vTribMunicipal := Query.FieldByName('TributosMun').AsCurrency;
    end;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vValorTributos;
end;

procedure GerarNotaFiscal(vMudaStatus: boolean = True);
var
  pArq: string;
begin
  DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.GerarNFe;

  // Salvar o XML no caminho especificado
  DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Items[0].GravarXML('', TGlobal.GetInstance.EmpnCaminhoLOG);

  // Gravar o caminho do XML
  if not(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFE.State in [dsEdit, dsInsert]) then
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFE.Edit;

  // Salvar apenas Arquivo sem caminho
  pArq := DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Items[0].NomeArq;

  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_XML.AsString := DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Items[0].XML;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_XML.AsString := TGlobal.GetInstance.RemovePalavra(pArq, TGlobal.GetInstance.EmpnCaminhoLOG);
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CHAVE_ACESSO.AsString := TGlobal.GetInstance.RemovePalavra(UpperCase(DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Items[0].NFe.infNFe.ID), 'NFE');
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_USUARIO.AsInteger := TGlobal.GetInstance.UsuId;

  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFE.Post;

  // Atualizar Status NF
  if vMudaStatus then
    UClassNotaFiscalEmitida.AtualizarStatusNotaFiscal(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger, 'G', DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida);

  // Comitar para subir alteração para o bd
  if (DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active) then
    DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.CommitRetaining;
end;

procedure ValidarNotaFiscal();
begin
  DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Validar;
  // Atualizar Status NF
  UClassNotaFiscalEmitida.AtualizarStatusNotaFiscal(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger, 'V', DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida);
  // Comitar para subir alteração para o bd
  if (DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active) then
    DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.CommitRetaining;
end;

procedure AssinarNotaFiscal();
begin
  DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Assinar;

  // Atualizar Status NF
  UClassNotaFiscalEmitida.AtualizarStatusNotaFiscal(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger,
                                                    'A',
                                                    DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida);
  // Comitar para subir alteração para o bd
  if (DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active) then
    DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.CommitRetaining;
end;

procedure TransmitirNotaFiscal(pLote: string = '');
var
  vChaveNfe, vRecibo, vProcolo, vCaminhoXML, vMsgRetorno : String;
  vCodigoRetorno, vLote: Integer;
  vDataHora: TDateTime;
  pSincrono: Boolean;
begin
  if (not(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_XML.IsNull)) then
  begin
    DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Clear;

    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') then
      CarregarComponenteNFe
    else
      CarregarComponenteNFe('NFCE');

    try
      try
        vLote := ProximoLoteNFe();

        if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString = '65') then
        begin
          pSincrono := True;

          if (DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Count = 1) and (DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Items[0].NFe.Ide.modelo = 65) then
            pSincrono := True
          else
          // Configuração que garante que a transmissão será sempre assincrona
          if (TGlobal.GetInstance.EmpnAssincronoSincrono = 'S') then
            pSincrono := False;

          DMNotaFiscalEmitida.ACBrNFeNota.Enviar(vLote, False, pSincrono);
        end
        else
          DMNotaFiscalEmitida.ACBrNFeNota.Enviar(vLote, False, (TGlobal.GetInstance.EmpnAssincronoSincrono = 'S'));

          vCodigoRetorno := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Enviar.cStat;
          vMsgRetorno := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Enviar.xMotivo;

          if not(DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Enviar.Protocolo = EmptyStr) then
            vProcolo  := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Enviar.Protocolo
          else
            vProcolo  := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Retorno.Protocolo;

          //vChaveNfe := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Retorno.ChaveNFe;
          vRecibo   := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Enviar.Recibo;
          vCaminhoXML := DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Items[0].NomeArq;
          vDataHora  := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Enviar.dhRecbto;
//        end;

        if not(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFE.State in [dsEdit, dsInsert]) then
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFE.Edit;

        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_COD_RETORNO.AsInteger := vCodigoRetorno;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_MSG_RETORNO.AsString := vMsgRetorno;

        if (vChaveNfe <> EmptyStr) then
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CHAVE_ACESSO.AsString := vChaveNfe;

        if (vProcolo <> EmptyStr) then
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_PROTOCOLO_AUT.AsString := vProcolo;

        if (vRecibo <> EmptyStr) then
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_RECIBO.AsString := vRecibo;

        if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') then
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_XML_AUT.AsString := (FormatDateTime('yyyymm',getNow) + '\NFe\' + ExtractFileName(vCaminhoXML))
        else
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_XML_AUT.AsString := (FormatDateTime('yyyymm',getNow) + '\NFCe\' + ExtractFileName(vCaminhoXML));

        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_DATA_HORA_TRANS.AsDateTime := vDataHora;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_XML.AsString := DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Items[0].XML;

        // Salvar XML
        if not(DirectoryExists(TGlobal.GetInstance.EmpnCaminhoNFe + FormatDateTime('yyyymm',getNow) + '\NFe\')) then
          CreateDir(TGlobal.GetInstance.EmpnCaminhoNFe + FormatDateTime('yyyymm',getNow) + '\NFe\');

        DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Items[0].GravarXML('', TGlobal.GetInstance.EmpnCaminhoLOG);

        // Atualizar Status NF
        if (vCodigoRetorno > 0) then
          UClassNotaFiscalEmitida.AtualizarStatusNotaFiscal(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger,
                                                            'T',
                                                            DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida)

        else
          UClassNotaFiscalEmitida.AtualizarStatusNotaFiscal(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger,
                                                    'P',
                                                    DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida);


        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_PDF.AsString := vChaveNfe + '.PDF';

         // Salvar PDF
        DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.ImprimirPDF;

      except
        on E: Exception do
        begin
          // Gravar Codigo erro
          if not(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFE.State in [dsEdit, dsInsert]) then
            DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFE.Edit;
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_COD_RETORNO.AsInteger := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Enviar.cStat;
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_MSG_RETORNO.AsString := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Enviar.xMotivo;
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_LOG.AsString := DMNotaFiscalEmitida.vRetornoLog;

          raise Exception.Create(E.Message);
        end;
      end;
    finally // em caso de erro garante que grave no banco os dados que já foram obtidos
      if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFE.State in [dsEdit, dsInsert]) then
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFE.Post;
      if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL.State in [dsEdit, dsInsert]) then
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL.Post;
      if (DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active) then
        DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.CommitRetaining;
      DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Clear;
    end;
  end;
end;

procedure SalvarArquivosContigencia();
var
  vEmpnGeralFormaEmissao: Integer;
begin
  try
    if not(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFE.State in [dsEdit, dsInsert]) then
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFE.Edit;

    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') then
      vEmpnGeralFormaEmissao := TGlobal.GetInstance.EmpnGeralFormaEmissao
    else
       vEmpnGeralFormaEmissao := TGlobal.GetInstance.EmpnGeralFormaEmissaoNFCe;

    // Se for DPEC Envia Resumo da NOTA FISCAL
    if (vEmpnGeralFormaEmissao = 4) then
    begin
      with DMNotaFiscalEmitida.ACBrNFeNota.EventoNFe.Evento.Add do
      begin
        infEvento.dhEvento := getNow;
        infEvento.tpEvento := teEPECNFe;
        infEvento.chNFe    := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CHAVE_ACESSO.AsString;
      end;
      try
        try
          if (DMNotaFiscalEmitida.ACBrNFeNota.EnviarEvento(1)) then
          begin
           // Atualizar Status NF
            UClassNotaFiscalEmitida.AtualizarStatusNotaFiscal(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger,
                                                    'P',
                                                    DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida);

            DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_PDF.AsString := Copy(DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Items[0].NFe.infNFe.ID, 4, 44) + '.PDF';
            // Salvar PDF
            DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.ImprimirPDF;
          end;
        except
          on E: Exception do
          begin
            raise Exception.Create(E.Message);
          end;
        end;
      finally
        if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFE.State in [dsEdit, dsInsert]) then
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFE.Post;
        if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL.State in [dsEdit, dsInsert]) then
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL.Post;
        if (DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active) then
          DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.CommitRetaining;
        DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Clear;
      end;
    end;

  finally // em caso de erro garante que grave no banco os dados que já foram obtidos
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFE.State in [dsEdit, dsInsert]) then
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFE.Post;
    if (DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active) then
      DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.CommitRetaining;
    DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Clear;
  end;
end;

procedure ImprimeDanfeNotaFiscal(pTipo: string);
var
  vArquivoXml: string;
  ObjNaturezaOperacao: TNaturezaOperacao;
begin
  ObjNaturezaOperacao := UClassNaturezaOperacao.RetornarDadosNatOp(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger);
  try
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL.Active) then
      DMNotaFiscalEmitida.ACBrNFeDANFEFast.Cancelada := (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString = 'C');

    DMNotaFiscalEmitida.ACBrNFeDANFEFast.ExibeCampoFatura := ((ObjNaturezaOperacao.NopGeraFinanceiro = 'S') and (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_FINALIDADE.AsInteger = 1));

    DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Clear;
    CarregarComponenteNFe();
    DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Imprimir;
  finally
    FreeAndNil(ObjNaturezaOperacao);
  end;
end;

procedure ConfigurarEnvioEmail();
begin
  if (TGlobal.GetInstance.EmpnEmailUsuario <> EmptyStr) then
  begin
    DMNotaFiscalEmitida.ACBrMail.Host     := TGlobal.GetInstance.EmpnEmailHost;                         //'smtp.gmail.com';
    DMNotaFiscalEmitida.ACBrMail.Port     := TGlobal.GetInstance.EmpnEmailPorta;                        //'465';
    DMNotaFiscalEmitida.ACBrMail.Username := TGlobal.GetInstance.EmpnEmailUsuario;                      //'controlenfeparmasoft@gmail.com';
    DMNotaFiscalEmitida.ACBrMail.Password := TGlobal.GetInstance.EmpnEmailSenha;                        //'PARMA123';
    DMNotaFiscalEmitida.ACBrMail.From     := TGlobal.GetInstance.EmpnEmailUsuario;                      //'controlenfeparmasoft@gmail.com';
    DMNotaFiscalEmitida.ACBrMail.SetSSL   := (TGlobal.GetInstance.EmpnEmailSSL = 'S');                  //True; // SSL - ConexÃ£o Segura
    DMNotaFiscalEmitida.ACBrMail.SetTLS   := (TGlobal.GetInstance.EmpnEmailTSL = 'S');                  //True; // Auto TLS
    DMNotaFiscalEmitida.ACBrMail.ReadingConfirmation := (TGlobal.GetInstance.EmpnEmailConfirma = 'S');  //False; //Pede confirmaÃ§Ã£o de leitura do email
    DMNotaFiscalEmitida.ACBrMail.UseThread := (TGlobal.GetInstance.EmpnEmailThread = 'S');              //False;           //Aguarda Envio do Email(nÃ£o usa thread)
    DMNotaFiscalEmitida.ACBrMail.FromName := TGlobal.GetInstance.EmpFantasia;
    DMNotaFiscalEmitida.ACBrMail.Subject  := TGlobal.GetInstance.EmpnEmailAssunto;                     //'Nota Fiscal Eletrônica emitida pela empresa ' + TGlobal.GetInstance.EmpRazao_social;
  end
  else
  begin
    DMNotaFiscalEmitida.ACBrMail.Host := 'smtp.gmail.com';
    DMNotaFiscalEmitida.ACBrMail.Port := '465';
    DMNotaFiscalEmitida.ACBrMail.Username := 'controlenfeparmasoft@gmail.com';
    DMNotaFiscalEmitida.ACBrMail.Password := 'PARMASOFT7797';
    DMNotaFiscalEmitida.ACBrMail.From := 'controlenfeparmasoft@gmail.com';
    DMNotaFiscalEmitida.ACBrMail.SetSSL := True; // SSL - ConexÃ£o Segura
    DMNotaFiscalEmitida.ACBrMail.SetTLS := False; // Auto TLS
    DMNotaFiscalEmitida.ACBrMail.ReadingConfirmation := False; //Pede confirmaÃ§Ã£o de leitura do email
    DMNotaFiscalEmitida.ACBrMail.UseThread := False;           //Aguarda Envio do Email(nÃ£o usa thread)
    DMNotaFiscalEmitida.ACBrMail.FromName := TGlobal.GetInstance.EmpFantasia;
    DMNotaFiscalEmitida.ACBrMail.Subject := 'Nota Fiscal Eletrônica emitida pela empresa ' + TGlobal.GetInstance.EmpRazao_social;
  end;
end;

procedure EnviarEmailNFe(pDestinatario: String);
var
 CC: TStringList;
 vAnexos: TStringList;
 vMensagem: TStringList;
 vAssunto: string;

 ACBrMail1: TACBrMail;
begin
  DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Clear;
  CarregarComponenteNFe();
  CC := TstringList.Create;
  vAnexos := TstringList.Create;
  vMensagem := TstringList.Create;
  try
    try

     // CC.Add(vDestinatario);    //especifique um email válido
     // vAnexos.Add(TGlobal.GetInstance.EmpnCaminhoPDF + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_PDF.AsString);
      vMensagem.Add('Segue em anexo XML e PDF da Nota Fiscal Eletrônica emitida pela empresa: ' + TGlobal.GetInstance.EmpRazao_social);
      vMensagem.Add('Série: ' + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_SERIE.AsString);
      vMensagem.Add('Número: ' + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NUMERO.AsString);

      ConfigurarEnvioEmail;

      DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Items[0].EnviarEmail(pDestinatario
                                               , 'Nota Fiscal Eletrônica emitida pela empresa ' + TGlobal.GetInstance.EmpRazao_social
                                               , vMensagem
                                               , True //Enviar PDF junto
                                               , CC //Lista com emails que serão enviado cópias - TStrings
                                               , nil ); // Auto TLS

      // Atualizar Status NF
      if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString = 'T') then
        UClassNotaFiscalEmitida.AtualizarStatusNotaFiscal(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger,
                                                    'E',
                                                    DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida);

    except
      on E: Exception do
      begin
        raise Exception.Create(E.Message);
      end;
    end;
  finally
    CC.Free;
    vMensagem.Free;
    vAnexos.Free;
  end;
end;

procedure EnviarEmailEvento(pTipoEvento, pXMLEvento: String);
var
 CC: TStringList;
 vAnexos: TStringList;
 vMensagem: TStringList;
 vAssunto: string;

 ACBrMail1: TACBrMail;
var
  vDestinatario: string;
  objCliente: TCliente;
  objFornecedor: TFornecedor;
begin
  // Se NatOp da NFe for destinada à cliente
  if (UClassNaturezaOperacao.RetornarDadosNatOp(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger).NopDestinatarioRemetente = 'C') then
  begin
    objCliente := UClassCliente.RetornarDadosCliente(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger);
    try
      vDestinatario := objCliente.CliEmail;
    finally
      FreeAndNil(objCliente);
    end;
  end
  else
  if (UClassNaturezaOperacao.RetornarDadosNatOp(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger).NopDestinatarioRemetente = 'F') then
  begin
    objFornecedor := UClassFornecedor.RetornarDadosFornecedor(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_FORNECEDOR.AsInteger);
    try
      vDestinatario := objFornecedor.ForEmail;
    finally
      FreeAndNil(objFornecedor);
    end;
  end;

  if (vDestinatario = EmptyStr) then
    exit;


  DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Clear;
  CarregarComponenteNFe();
  DMNotaFiscalEmitida.ACBrNFeNota.EventoNFe.Evento.Clear;
  DMNotaFiscalEmitida.ACBrNFeNota.EventoNFe.LerXMLFromString(pXMLEvento);
  CC := TstringList.Create;
  vAnexos := TstringList.Create;
  vMensagem := TstringList.Create;

  //Tela de Aguarde
  if not Assigned(FrmLoadingNFe) then
    FrmLoadingNFe := TFrmLoadingNFe.Create(nil, 'Enviando '+ pTipoEvento + ' por E-mail', 'E')
  else
    FrmLoadingNFe.mmoResposta.Lines.Add('Enviando ' + pTipoEvento + ' por E-mail');

  try
    try

     // CC.Add(vDestinatario);    //especifique um email válido
     // vAnexos.Add(TGlobal.GetInstance.EmpnCaminhoPDF + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_PDF.AsString);
      vMensagem.Add('Segue em anexo ' + pTipoEvento + ' da Nota Fiscal Eletrônica emitida pela empresa: ' + TGlobal.GetInstance.EmpRazao_social);
      vMensagem.Add('Série: ' + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_SERIE.AsString);
      vMensagem.Add('Número: ' + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NUMERO.AsString);

      ConfigurarEnvioEmail;

      DMNotaFiscalEmitida.ACBrNFeNota.EnviarEmailEvento(vDestinatario
                                               , pTipoEvento + ' de Nota Fiscal Eletrônica emitida pela empresa ' + TGlobal.GetInstance.EmpRazao_social
                                               , vMensagem
                                               , CC //Lista com emails que serão enviado cópias - TStrings
                                               , nil ); // Auto TLS
    except
      on E: Exception do
      begin
        raise Exception.Create(E.Message);
      end;
    end;
  finally
    FreeAndNil(FrmLoadingNFe);
    CC.Free;
    vMensagem.Free;
    vAnexos.Free;
  end;
end;

procedure CarregarComponenteNFe(pTipo: string);
var
  vArqXML: string;
begin
  vArqXML := TGlobal.GetInstance.EmpnCaminhoNFe + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_XML_AUT.AsString;
  if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_XML.AsString = EmptyStr) and FilesExists(vArqXML) then
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_XML.LoadFromFile(vArqXML);

  if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_XML.AsString = EmptyStr)  then
    raise Exception.Create('XML está vazio');

  DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.LoadFromString(Trim(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_XML.AsString));
end;

procedure ConsultarSituacaoXMLSefaz(pChave: string = '');
var
  vChave: String;
begin
  DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Clear;

  if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') then
    CarregarComponenteNFe()
  else
    CarregarComponenteNFe('NFCE');

  DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Clear;
  DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.NFeChave := pChave;
  DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.Executar;

//  DMNotaFiscalEmitida.ACBrNFeNota.Consultar(pChave);
end;

//procedure AtualizarDadosNFe(vChaveConsulta: string = '');
//var
//  vNotoStatus, vTeste: string;
//begin
//  // Consultar Situação na SEFAZ NF-e
//  try
//    UClassNotaFiscalEmitida.ConsultarSituacaoXMLSefaz(vChaveConsulta);
//  except
//
//  end;
//
//  try
//    // Gravar Dados Consulta
//    if not(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFE.State in [dsEdit, dsInsert]) then
//      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFE.Edit;
//
//    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CHAVE_ACESSO.AsString := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.NFeChave;
//    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_COD_RETORNO.AsInteger := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.cStat;
//    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_MSG_RETORNO.AsString := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.XMotivo;
//
//    //if (vChaveConsulta = EmptyStr) then
//    //if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_XML.AsString = EmptyStr)  then
//    //  raise Exception.Create('XML está vazio');
//
//    DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.LoadFromString(Trim(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_XML.AsString));
//    DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.GravarXML();
//    DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Items[0].GravarXML();
//
//    vTeste := DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Items[0].XML;
//    // não pode tirar esse assinado pq ele é necessario para carregar o xml em DMNFe.ACBrNFeNota.NotasFiscais.Items[0].XML;
//    vTeste := DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Items[0].XMLAssinado;
//
//    // Atualizar Status NF
//    if (DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.cStat = 100) then
//    begin
//      vNotoStatus := 'T';
//      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_PROTOCOLO_AUT.AsString := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.Protocolo;
//      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_DATA_HORA_TRANS.AsDateTime := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.DhRecbto;
//
//      // Salvar PDF
//      if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') then
//        CarregarComponenteNFe()
//      else
//        ConfigurarComponenteNFE('NFCE');
//
//      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_PDF.AsString := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.NFeChave + '.PDF';
//      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_XML_AUT.AsString := FormatDateTime('yyyymm', DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.DhRecbto)+'\'+ DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.NFeChave + '.XML';
//    end
//    else
//    if (DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.cStat = 101) then
//    begin
//      vNotoStatus := 'C';
//      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_PROTOCOLO_CANC.AsString := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.Protocolo;
//      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_DATA_HORA_CANC.AsDateTime := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.DhRecbto;
//      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_XML_CANC.AsString := FormatDateTime('yyyymm', DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.DhRecbto)+'\'
//                                                                              + DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.NFeChave + '1101111-procEventoNFe.XML';
//      // Se natureza operação da Nota permitir Movimentar Estoque
//      if (UClassNaturezaOperacao.RetornarDadosNatOp(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger).NopMovimentaEstoque = 'S') then
//        UClassNotaFiscalEmitida.MovimentarEstoque('C');
//    end
//    else
//    if (DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.cStat = 217) then
//    begin
//      vNotoStatus := 'D';
//    end
//    else
//    if (DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.cStat = 539) then
//    begin
//      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CHAVE_ACESSO.AsString := UClassNotaFiscalEmitida.RetornarDadosDuplicidade('[chNFe:', DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.XMotivo);
//      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_PROTOCOLO_AUT.AsString := UClassNotaFiscalEmitida.RetornarDadosDuplicidade('[nRec:', DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.XMotivo);
//      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CNF.AsString := UClassNotaFiscalEmitida.RetornarDadosDuplicidade('cNF', DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.XMotivo);
//    end;
//
//    UClassNotaFiscalEmitida.AtualizarStatusNotaFiscal(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger,
//                                                    vNotoStatus,
//                                                    DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida);
//
//    // Salvar PDF
//    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') then
//      CarregarComponenteNFe()
//    else
//      ConfigurarComponenteNFE('NFCE');
//
//    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_PDF.AsString := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.NFeChave + '.PDF';
//    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_XML_AUT.AsString := FormatDateTime('yyyymm', DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.DhRecbto)+'\'+ DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.NFeChave + '.XML';
//
////    if (vChaveConsulta = EmptyStr) then
//    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_XML.AsString := DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais[0].XML;
//
//    if FileExists(TGlobal.GetInstance.EmpnCaminhoPDF + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_PDF.AsString) then
//      DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.ImprimirPDF;
//
//  finally
//    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFE.State in [dsEdit, dsInsert]) then
//      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFE.Post;
//    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL.State in [dsEdit, dsInsert]) then
//      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL.Post;
//    if (DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active) then
//      DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.CommitRetaining;
//    DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Clear;
//  end;
//
//end;

procedure CancelarNFe(pMotivo: String);
begin
  DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Clear;
  CarregarComponenteNFe();
  DMNotaFiscalEmitida.ACBrNFeNota.EventoNFe.Evento.Clear;
  DMNotaFiscalEmitida.ACBrNFeNota.EventoNFe.idLote := 1;
  with DMNotaFiscalEmitida.ACBrNFeNota.EventoNFe.Evento.Add do
  begin
    infEvento.dhEvento := getNow;
    infEvento.tpEvento := teCancelamento;
    infEvento.detEvento.xJust := pMotivo;
  end;
  try
    try
      if (DMNotaFiscalEmitida.ACBrNFeNota.EnviarEvento(1)) then
      begin
        // Consulta situação e grava os dados de retorno
        UClassNotaFiscalEmitida.ConsultarSituacaoXMLSefaz(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CHAVE_ACESSO.AsString);

        if (DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.cStat <> 101) then
          raise Exception.Create('Nota Fiscal não foi Cancelada: ' + LineBreak + DMNotaFiscalEmitida.ACBrNFeNota.WebServices.EnvEvento.EventoRetorno.retEvento.Items[0].RetInfEvento.XMotivo);

        // Gravar Dados Cancelamento
        if not(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFE.State in [dsEdit, dsInsert]) then
            DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFE.Edit;

        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_USUARIO_CANCEL.AsInteger := TGlobal.GetInstance.UsuId;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_DATA_HORA_CANC.AsDateTime  := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.EnvEvento.EventoRetorno.retEvento.Items[0].RetInfEvento.dhRegEvento;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_PROTOCOLO_CANC.AsString := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.EnvEvento.EventoRetorno.retEvento.Items[0].RetInfEvento.nProt;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_XML_CANC.AsString := FormatDateTime('yyyymm',getNow)+ '\Evento\Cancelamento\' + '110111'
                                                                                    +DMNotaFiscalEmitida.ACBrNFeNota.WebServices.EnvEvento.EventoRetorno.retEvento.Items[0].RetInfEvento.chNFe+'01-procEventoNFe.XML';
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_XML_CANC.AsString := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.EnvEvento.EventoRetorno.retEvento.Items[0].RetInfEvento.XML;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_MOTIVO_CANCELAMENTO.AsString := pMotivo;

        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_COD_RETORNO.AsInteger := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.cStat;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_MSG_RETORNO.AsString := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.XMotivo;

        //DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_XML.AsString := DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Items[0].XML;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFE.Post;

        // Atualiza Status

        UClassNotaFiscalEmitida.AtualizarStatusNotaFiscal(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger,
                                                    'C',
                                                    DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida);


        // Se natureza operação da Nota permitir Movimentar Estoque
        if (UClassNaturezaOperacao.RetornarDadosNatOp(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger).NopMovimentaEstoque = 'S') then
          UClassNotaFiscalEmitida.MovimentarEstoque('C');

        // Atualizar status pré_vendas importadas
        UClassNotaFiscalEmitida.RetornarPreVendaImporta(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger);

        // Salvar PDF
        DMNotaFiscalEmitida.ACBrNFeNota.ImprimirEventoPDF;
      end;
    except
      on E: Exception do
      begin
        raise Exception.Create(E.Message);
      end;
    end;
  finally
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFE.State in [dsEdit, dsInsert]) then
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFE.Post;
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL.State in [dsEdit, dsInsert]) then
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL.Post;
    if (DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active) then
      DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.CommitRetaining;
    DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Clear;
  end;
end;

procedure TransmitirCartaCorrecao(pChave, pCorrecao: String);
begin
  DMNotaFiscalEmitida.ACBrNFeDANFEFast.MostraPreview := True;
  DMNotaFiscalEmitida.ACBrNFeNota.EventoNFe.Evento.Clear;
//  DMNotaFiscalEmitida.ACBrNFeNota.EnvEvento.EnvEventoNFe.idLote := StrToInt(idLote) ;
  // Carregar XML Nota
  CarregarComponenteNFe();

  with DMNotaFiscalEmitida.ACBrNFeNota.EventoNFe.Evento.Add do
   begin
     infEvento.chNFe := pChave;
     infEvento.CNPJ   := TGlobal.GetInstance.EmpCnpj;
     infEvento.dhEvento := getNow;
     infEvento.tpEvento := teCCe;
     infEvento.nSeqEvento := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_SEQUENCIA_CCE.AsInteger + 1;
     infEvento.detEvento.xCorrecao := pCorrecao;
   end;
  if (DMNotaFiscalEmitida.ACBrNFeNota.EnviarEvento(1)) then
  begin
    with DMNotaFiscalEmitida.ACBrNFeNota.WebServices.EnvEvento do
    begin
      if not(EventoRetorno.retEvento.Items[0].RetInfEvento.cStat in [135, 136]) then
      begin
        raise EDatabaseError.CreateFmt(
          'Ocorreu o seguinte erro ao enviar a carta de correção:'  + sLineBreak +
          'Código:%d' + sLineBreak +
          'Motivo: %s', [
            EventoRetorno.retEvento.Items[0].RetInfEvento.cStat,
            EventoRetorno.retEvento.Items[0].RetInfEvento.xMotivo
        ]);
      end;
      if not(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFE.State in [dsEdit, dsInsert]) then
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFE.Edit;
      // Salvar Retornos
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_XML_CCE.AsString := FormatDateTime('yyyymm',getNow) + '\Evento\CCe\' + '110110'
                                                                              + EventoRetorno.retEvento.Items[0].RetInfEvento.chNFe + '0' + IntToStr(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_SEQUENCIA_CCE.AsInteger + 1) + '-procEventoNFe.XML';
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_XML_CCE.AsString := EventoRetorno.retEvento.Items[0].RetInfEvento.XML;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_DATA_HORA_CCE.AsDateTime := EventoRetorno.retEvento.Items[0].RetInfEvento.dhRegEvento;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_PROTOCOLO_CCE.AsString := EventoRetorno.retEvento.Items[0].RetInfEvento.nProt;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_SEQUENCIA_CCE.AsInteger := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_SEQUENCIA_CCE.AsInteger + 1;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_XML.AsString := DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Items[0].XML;
      // Gravar retornos
      if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFE.State in [dsEdit, dsInsert]) then
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFE.Post;
      if (DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active) then
        DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.CommitRetaining;
      // Salvar PDF
      DMNotaFiscalEmitida.ACBrNFeNota.ImprimirEventoPDF;

      UClassNotaFiscalEmitida.EnviarEmailEvento('CARTA CORREÇÃO', DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_XML_CCE.AsString);
    end;
  end;
end;

procedure ImprimiEvento(pXMLEvento: string);
begin
  DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Clear;
  CarregarComponenteNFe();

  DMNotaFiscalEmitida.ACBrNFeNota.EventoNFe.Evento.Clear;
  DMNotaFiscalEmitida.ACBrNFeNota.EventoNFe.LerXMLFromString(pXMLEvento);

  DMNotaFiscalEmitida.ACBrNFeNota.ImprimirEvento;
end;

// Notas Fiscais Inutilizadas
procedure AbrirQueryNotasInutilizadas(pModelo: string);
begin
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_NFE_INUT.Close;
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_NFE_INUT.ParamByName('nfein_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_NFE_INUT.ParamByName('nfein_modelo').AsString := pModelo;
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_NFE_INUT.Open;
end;

procedure FecharQueryNotasInutilizadas();
begin
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_NFE_INUT.Close;
  if (DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active) then
    DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Commit;
end;

procedure IncluirNotasInutilizadas(pSerie, pNrInicial, pNrFinal, pAno, pUsuario, pAmbiente: Integer; pModelo, pJustificativa, pStatus: string);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida;
    Query.Close;
    Query.SQL.Clear;

    if pStatus = 'D' then
    begin
      Query.SQL.Add('insert into TB_NOTA_FISCAL_NFE_INUT (NFEIN_EMPRESA,         ');
      Query.SQL.Add('                                     NFEIN_MODELO,          ');
      Query.SQL.Add('                                     NFEIN_SERIE,           ');
      Query.SQL.Add('                                     NFEIN_NR_INICIAL,      ');
      Query.SQL.Add('                                     NFEIN_NR_FINAL,        ');
      Query.SQL.Add('                                     NFEIN_DT_INUTILIZACAO, ');
      Query.SQL.Add('                                     NFEIN_DT_LANCAMENTO,   ');
      Query.SQL.Add('                                     NFEIN_JUSTIFICATIVA,   ');
      Query.SQL.Add('                                     NFEIN_USUARIO,         ');
      Query.SQL.Add('                                     NFEIN_ANO,             ');
      Query.SQL.Add('                                     NFEIN_AMBIENTE,        ');
      Query.SQL.Add('                                     NFEIN_STATUS)          ');
      Query.SQL.Add('                            values (:NFEIN_EMPRESA,         ');
      Query.SQL.Add('                                    :NFEIN_MODELO,          ');
      Query.SQL.Add('                                    :NFEIN_SERIE,           ');
      Query.SQL.Add('                                    :NFEIN_NR_INICIAL,      ');
      Query.SQL.Add('                                    :NFEIN_NR_FINAL,        ');
      Query.SQL.Add('                                    :NFEIN_DT_INUTILIZACAO, ');
      Query.SQL.Add('                                    :NFEIN_DT_LANCAMENTO,   ');
      Query.SQL.Add('                                    :NFEIN_JUSTIFICATIVA,   ');
      Query.SQL.Add('                                    :NFEIN_USUARIO,         ');
      Query.SQL.Add('                                    :NFEIN_ANO,             ');
      Query.SQL.Add('                                    :NFEIN_AMBIENTE,        ');
      Query.SQL.Add('                                    :NFEIN_STATUS)          ');
      Query.ParamByName('NFEIN_EMPRESA').AsInteger          := TGlobal.GetInstance.EmpId;
      Query.ParamByName('NFEIN_MODELO').AsString            := pModelo;
      Query.ParamByName('NFEIN_SERIE').AsInteger            := pSerie;
      Query.ParamByName('NFEIN_NR_INICIAL').AsInteger       := pNrInicial;
      Query.ParamByName('NFEIN_NR_FINAL').AsInteger         := pNrFinal;
      Query.ParamByName('NFEIN_DT_INUTILIZACAO').AsDate     := getDate;
      Query.ParamByName('NFEIN_DT_LANCAMENTO').AsDateTime   := getNow;
      Query.ParamByName('NFEIN_JUSTIFICATIVA').AsString     := pJustificativa;
      Query.ParamByName('NFEIN_USUARIO').AsInteger          := pUsuario;
      Query.ParamByName('NFEIN_ANO').AsInteger              := pAno;
      Query.ParamByName('NFEIN_AMBIENTE').AsInteger         := pAmbiente;
      Query.ParamByName('NFEIN_STATUS').AsString            := pStatus;
    end
    else
    begin
      Query.SQL.Add('      update TB_NOTA_FISCAL_NFE_INUT                         ');
      Query.SQL.Add('      set NFEIN_STATUS = :NFEIN_STATUS                       ');
      Query.SQL.Add('      where (NFEIN_EMPRESA = :NFEIN_EMPRESA) and             ');
      Query.SQL.Add('            (NFEIN_MODELO = :NFEIN_MODELO) and               ');
      Query.SQL.Add('            (NFEIN_SERIE = :NFEIN_SERIE) and                 ');
      Query.SQL.Add('            (NFEIN_NR_INICIAL = :NFEIN_NR_INICIAL) and       ');
      Query.SQL.Add('            (NFEIN_NR_FINAL = :NFEIN_NR_FINAL) and           ');
      Query.SQL.Add('            (NFEIN_AMBIENTE = :NFEIN_AMBIENTE)               ');

      Query.ParamByName('NFEIN_EMPRESA').AsInteger          := TGlobal.GetInstance.EmpId;
      Query.ParamByName('NFEIN_MODELO').AsString            := pModelo;
      Query.ParamByName('NFEIN_SERIE').AsInteger            := pSerie;
      Query.ParamByName('NFEIN_NR_INICIAL').AsInteger       := pNrInicial;
      Query.ParamByName('NFEIN_NR_FINAL').AsInteger         := pNrFinal;
      Query.ParamByName('NFEIN_AMBIENTE').AsInteger         := pAmbiente;
      Query.ParamByName('NFEIN_STATUS').AsString            := pStatus;
    end;

    Query.ExecSQL;

    if (DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active) then
      DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.CommitRetaining;
  finally
    FreeAndNil(Query);
  end;
end;

procedure InutilizarNotasFiscais(pSerie, pNrInicial, pNrFinal, pAno, pUsuario, pAmbiente: Integer; pModelo, pJustificativa, pStatus: string);
begin
  // Grava notas inutilizadas no bd
  if (pStatus = 'D') then
    UClassNotaFiscalEmitida.IncluirNotasInutilizadas(pSerie,
                                                     pNrInicial,
                                                     pNrFinal,
                                                     pAno,
                                                     TGlobal.GetInstance.UsuId,
                                                     pAmbiente,
                                                     pModelo,
                                                     pJustificativa,
                                                     pStatus);

  // inutiliza na Sefaz
  DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Inutiliza(TGlobal.GetInstance.EmpCnpj,
                                                        pJustificativa,
                                                        pAno,
                                                        StrToInt(pModelo),
                                                        pSerie,
                                                        pNrInicial,
                                                        pNrFinal);

  // Deu tudo certo, vou colocar como transmitida
  UClassNotaFiscalEmitida.IncluirNotasInutilizadas(pSerie,
                                                   pNrInicial,
                                                   pNrFinal,
                                                   pAno,
                                                   TGlobal.GetInstance.UsuId,
                                                   pAmbiente,
                                                   pModelo,
                                                   pJustificativa,
                                                   'T');
end;

// Relatorios
procedure AbrirQueryRelatorioNotaFiscal(pTipoRel,
                                        pTipoNF,
                                        pEntradaSaida,
                                        pStatus,
                                        pNumeroNF,
                                        pNatOp,
                                        pDestRem,
                                        pCliente,
                                        pFornecedor,
                                        pProduto,
                                        pGrupo,
                                        pNumeroSerie,
                                        pMarca: string;
                                        pEmissaoInicial,
                                        pEmissaoFinal: TDate;
                                        pQuebrar: integer = 0);
var
  SqlPadrao: String;
begin
  DMNotaFiscalEmitida.fdqryRel_Nota_Fiscal.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMNotaFiscalEmitida.fdqryRel_Nota_Fiscal);
  DMNotaFiscalEmitida.fdqryRel_Nota_Fiscal.SQL.Clear;
  DMNotaFiscalEmitida.fdqryRel_Nota_Fiscal.SQL.Add(SqlPadrao);
  DMNotaFiscalEmitida.fdqryRel_Nota_Fiscal.SQL.Add(' where (tb_nota_fiscal_item.nfi_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');

  if (pTipoNF <> 'N') then
  begin
    if (pTipoNF <> EmptyStr) then
      DMNotaFiscalEmitida.fdqryRel_Nota_Fiscal.SQL.Add(' and  (tb_natureza_operacao.nop_emitir_receber = ' + QuotedStr(pTipoNF) + ') ');
  end
  else
  begin
    //DMNotaFiscalEmitida.fdqryRel_Nota_Fiscal.SQL.Add(' and ((tb_nota_fiscal.nf_status = ''T'') or (tb_nota_fiscal.nf_status = ''C'') or (tb_nota_fiscal.nf_status = ''E'')' );
    DMNotaFiscalEmitida.fdqryRel_Nota_Fiscal.SQL.Add(' and  (tb_nota_fiscal.nf_modelo = ''65'') ');
  end;

  if (pEntradaSaida <> EmptyStr) then
    DMNotaFiscalEmitida.fdqryRel_Nota_Fiscal.SQL.Add(' and (tb_nota_fiscal.nf_entrada_saida = ' + QuotedStr(pEntradaSaida) + ')' );

  if (pStatus <> EmptyStr) then
  begin
    // Se status igual a PENDENTE DE RETORNO,  Selecionar tb as NF com Status VALIDADA E ASSINADA
    if (pStatus = 'P') then
      DMNotaFiscalEmitida.fdqryRel_Nota_Fiscal.SQL.Add(' and ((tb_nota_fiscal.nf_status = ''A'') or (tb_nota_fiscal.nf_status = ''V'') or (tb_nota_fiscal.nf_status = ''G'')) ' )
    else
    if (pStatus = 'T') then
      DMNotaFiscalEmitida.fdqryRel_Nota_Fiscal.SQL.Add(' and ((tb_nota_fiscal.nf_status = ''T'') or (tb_nota_fiscal.nf_status = ''E'')) ' )
    else
      DMNotaFiscalEmitida.fdqryRel_Nota_Fiscal.SQL.Add(' and (tb_nota_fiscal.nf_status = ' + QuotedStr(pStatus) + ')' );
  end;

  if (pNumeroNF <> EmptyStr) then
    DMNotaFiscalEmitida.fdqryRel_Nota_Fiscal.SQL.Add(' and (tb_nota_fiscal.nf_numero = ' + pNumeroNF + ')' );

  if (pNatOp <> EmptyStr) then
    DMNotaFiscalEmitida.fdqryRel_Nota_Fiscal.SQL.Add(pNatOp);

  if (pDestRem <> EmptyStr) then
    DMNotaFiscalEmitida.fdqryRel_Nota_Fiscal.SQL.Add(' and (tb_natureza_operacao.nop_destinatario_remetente = ' + QuotedStr(pDestRem) + ')' );

  if (pCliente <> EmptyStr) then
    DMNotaFiscalEmitida.fdqryRel_Nota_Fiscal.SQL.Add(' and (tb_nota_fiscal.nf_cliente = ' + pCliente + ')' );

  if (pFornecedor <> EmptyStr) then
    DMNotaFiscalEmitida.fdqryRel_Nota_Fiscal.SQL.Add(' and (tb_nota_fiscal.nf_fornecedor = ' + pFornecedor + ')' );

  if (pNumeroSerie <> EmptyStr) then
    DMNotaFiscalEmitida.fdqryRel_Nota_Fiscal.SQL.Add(' and (tb_nota_fiscal.nf_serie = ' + pNumeroSerie + ')' );

  //Produto
  if (pProduto <> EmptyStr) or (pGrupo <> EmptyStr) or (pMarca <> EmptyStr) then
  begin
    if (pProduto <> EmptyStr) then
      DMNotaFiscalEmitida.fdqryRel_Nota_Fiscal.SQL.Add('                                     and (tb_nota_fiscal_item.nfi_produto = ' + pProduto + ')                         ');

    if (pGrupo <> EmptyStr) then
      DMNotaFiscalEmitida.fdqryRel_Nota_Fiscal.SQL.Add('                                     and (tb_produto.prd_grupo = ' + pGrupo + ')                                      ');

    if (pMarca <> EmptyStr) then
      DMNotaFiscalEmitida.fdqryRel_Nota_Fiscal.SQL.Add('                                     and (tb_produto.prd_marca = ' + pMarca + ')                                      ');
  end;

  if ((pEmissaoInicial  > 0) and (pEmissaoFinal >= pEmissaoInicial)) then
    DMNotaFiscalEmitida.fdqryRel_Nota_Fiscal.SQL.Add(' and (tb_nota_fiscal.nf_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pEmissaoInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pEmissaoFinal) + ')' );

  DMNotaFiscalEmitida.fdqryRel_Nota_Fiscal.SQL.Add(' group by 1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17                                           ');

  if (pQuebrar = 0) then
    DMNotaFiscalEmitida.fdqryRel_Nota_Fiscal.SQL.Add(' order by nf_tipo_nota, tb_nota_fiscal.nf_dt_lancamento, tb_nota_fiscal.nf_data_saida         ')
  else
    DMNotaFiscalEmitida.fdqryRel_Nota_Fiscal.SQL.Add(' order by nf_tipo_nota, 16, tb_nota_fiscal.nf_dt_lancamento, tb_nota_fiscal.nf_data_saida         ');

  DMNotaFiscalEmitida.fdqryRel_Nota_Fiscal.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqlrelnotafiscal.txt');

  DMNotaFiscalEmitida.fdqryRel_Nota_Fiscal.Open();
end;

procedure AbrirQueryRelatorioNotaFiscalResumoCFOP(pTipoRel,
                                                  pTipoNF,
                                                  pEntradaSaida,
                                                  pStatus,
                                                  pNumeroNF,
                                                  pNatOp,
                                                  pDestRem,
                                                  pCliente,
                                                  pFornecedor,
                                                  pProduto,
                                                  pGrupo,
                                                  pNumeroSerie,
                                                  pMarca: string;
                                                  pEmissaoInicial,
                                                  pEmissaoFinal: TDate);
var
  SqlPadrao: String;
begin
  DMNotaFiscalEmitida.fdqryREL_NF_RESUMO_CFOP.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMNotaFiscalEmitida.fdqryREL_NF_RESUMO_CFOP);
  DMNotaFiscalEmitida.fdqryREL_NF_RESUMO_CFOP.SQL.Clear;
  DMNotaFiscalEmitida.fdqryREL_NF_RESUMO_CFOP.SQL.Add(SqlPadrao);
  DMNotaFiscalEmitida.fdqryREL_NF_RESUMO_CFOP.SQL.Add(' where (tb_nota_fiscal_item.nfi_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');
  DMNotaFiscalEmitida.fdqryREL_NF_RESUMO_CFOP.SQL.Add(' and not(tb_nota_fiscal.nf_status = ''C'') ');

  if (pTipoNF <> 'N') then
  begin
    if (pTipoNF <> EmptyStr) then
      DMNotaFiscalEmitida.fdqryREL_NF_RESUMO_CFOP.SQL.Add(' and  (tb_natureza_operacao.nop_emitir_receber = ' + QuotedStr(pTipoNF) + ') ');
  end
  else
  begin
    //DMNotaFiscalEmitida.fdqryRel_Nota_Fiscal.SQL.Add(' and ((tb_nota_fiscal.nf_status = ''T'') or (tb_nota_fiscal.nf_status = ''C'') or (tb_nota_fiscal.nf_status = ''E'')' );
    DMNotaFiscalEmitida.fdqryREL_NF_RESUMO_CFOP.SQL.Add(' and  (tb_nota_fiscal.nf_modelo = ''65'') ');
  end;

  if (pEntradaSaida <> EmptyStr) then
    DMNotaFiscalEmitida.fdqryREL_NF_RESUMO_CFOP.SQL.Add(' and (tb_nota_fiscal.nf_entrada_saida = ' + QuotedStr(pEntradaSaida) + ')' );

  if (pStatus <> EmptyStr) then
  begin
    // Se status igual a PENDENTE DE RETORNO,  Selecionar tb as NF com Status VALIDADA E ASSINADA
    if (pStatus = 'P') then
      DMNotaFiscalEmitida.fdqryREL_NF_RESUMO_CFOP.SQL.Add(' and ((tb_nota_fiscal.nf_status = ''A'') or (tb_nota_fiscal.nf_status = ''V'') or (tb_nota_fiscal.nf_status = ''G'')) ' )
    else
    if (pStatus = 'T') then
      DMNotaFiscalEmitida.fdqryREL_NF_RESUMO_CFOP.SQL.Add(' and ((tb_nota_fiscal.nf_status = ''T'') or (tb_nota_fiscal.nf_status = ''E'')) ' )
    else
      DMNotaFiscalEmitida.fdqryREL_NF_RESUMO_CFOP.SQL.Add(' and (tb_nota_fiscal.nf_status = ' + QuotedStr(pStatus) + ')' );
  end;

  if (pNumeroNF <> EmptyStr) then
    DMNotaFiscalEmitida.fdqryREL_NF_RESUMO_CFOP.SQL.Add(' and (tb_nota_fiscal.nf_numero = ' + pNumeroNF + ')' );

  if (pNatOp <> EmptyStr) then
    DMNotaFiscalEmitida.fdqryREL_NF_RESUMO_CFOP.SQL.Add(pNatOp);

  if (pDestRem <> EmptyStr) then
    DMNotaFiscalEmitida.fdqryREL_NF_RESUMO_CFOP.SQL.Add(' and (tb_natureza_operacao.nop_destinatario_remetente = ' + QuotedStr(pDestRem) + ')' );

  if (pCliente <> EmptyStr) then
    DMNotaFiscalEmitida.fdqryREL_NF_RESUMO_CFOP.SQL.Add(' and (tb_nota_fiscal.nf_cliente = ' + pCliente + ')' );

  if (pFornecedor <> EmptyStr) then
    DMNotaFiscalEmitida.fdqryREL_NF_RESUMO_CFOP.SQL.Add(' and (tb_nota_fiscal.nf_fornecedor = ' + pFornecedor + ')' );

  if (pNumeroSerie <> EmptyStr) then
    DMNotaFiscalEmitida.fdqryREL_NF_RESUMO_CFOP.SQL.Add(' and (tb_nota_fiscal.nf_serie = ' + pNumeroSerie + ')' );

  //Produto
  if (pProduto <> EmptyStr) or (pGrupo <> EmptyStr) or (pMarca <> EmptyStr) then
  begin
    if (pProduto <> EmptyStr) then
      DMNotaFiscalEmitida.fdqryREL_NF_RESUMO_CFOP.SQL.Add('                                     and (tb_nota_fiscal_item.nfi_produto = ' + pProduto + ')                         ');

    if (pGrupo <> EmptyStr) then
      DMNotaFiscalEmitida.fdqryREL_NF_RESUMO_CFOP.SQL.Add('                                     and (tb_produto.prd_grupo = ' + pGrupo + ')                                      ');

    if (pMarca <> EmptyStr) then
      DMNotaFiscalEmitida.fdqryREL_NF_RESUMO_CFOP.SQL.Add('                                     and (tb_produto.prd_marca = ' + pMarca + ')                                      ');
  end;

  if ((pEmissaoInicial  > 0) and (pEmissaoFinal >= pEmissaoInicial)) then
    DMNotaFiscalEmitida.fdqryREL_NF_RESUMO_CFOP.SQL.Add(' and (tb_nota_fiscal.nf_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pEmissaoInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pEmissaoFinal) + ')' );

  DMNotaFiscalEmitida.fdqryREL_NF_RESUMO_CFOP.SQL.Add(' group by 1,2,3                                           ');

  DMNotaFiscalEmitida.fdqryREL_NF_RESUMO_CFOP.SQL.Add(' order by 1                                               ');

  DMNotaFiscalEmitida.fdqryREL_NF_RESUMO_CFOP.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqlrelnfcfop.txt');

  DMNotaFiscalEmitida.fdqryREL_NF_RESUMO_CFOP.Open();
end;

procedure AbrirQueryRelatorioNotaFiscalResumoPGTO(pTipoRel,
                                                  pTipoNF,
                                                  pEntradaSaida,
                                                  pStatus,
                                                  pNumeroNF,
                                                  pNatOp,
                                                  pDestRem,
                                                  pCliente,
                                                  pFornecedor,
                                                  pProduto,
                                                  pGrupo,
                                                  pNumeroSerie,
                                                  pMarca: string;
                                                  pEmissaoInicial,
                                                  pEmissaoFinal: TDate);
var
  SqlPadrao: String;
begin
  DMNotaFiscalEmitida.fdqryREL_NF_RESUMO_PGTO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMNotaFiscalEmitida.fdqryREL_NF_RESUMO_PGTO);
  DMNotaFiscalEmitida.fdqryREL_NF_RESUMO_PGTO.SQL.Clear;
  DMNotaFiscalEmitida.fdqryREL_NF_RESUMO_PGTO.SQL.Add(SqlPadrao);

  if (pTipoNF <> 'N') then
    DMNotaFiscalEmitida.fdqryREL_NF_RESUMO_PGTO.ParamByName('pempresa').AsInteger := 0
  else
    DMNotaFiscalEmitida.fdqryREL_NF_RESUMO_PGTO.ParamByName('pempresa').AsInteger := TGlobal.GetInstance.EmpId;

  DMNotaFiscalEmitida.fdqryREL_NF_RESUMO_PGTO.ParamByName('pentradasaida').AsInteger := StrToIntDef(pEntradaSaida, -1);
  DMNotaFiscalEmitida.fdqryREL_NF_RESUMO_PGTO.ParamByName('pnumeronf').AsInteger := StrToIntDef(pNumeroNF, -1);
  DMNotaFiscalEmitida.fdqryREL_NF_RESUMO_PGTO.ParamByName('pnatop').AsInteger := StrToIntDef(pNatOp, -1);
  DMNotaFiscalEmitida.fdqryREL_NF_RESUMO_PGTO.ParamByName('pdestrem').AsInteger := StrToIntDef(pDestRem, -1);
  DMNotaFiscalEmitida.fdqryREL_NF_RESUMO_PGTO.ParamByName('pcliente').AsInteger := StrToIntDef(pCliente, -1);
  DMNotaFiscalEmitida.fdqryREL_NF_RESUMO_PGTO.ParamByName('pfornecedor').AsInteger := StrToIntDef(pFornecedor, -1);
  DMNotaFiscalEmitida.fdqryREL_NF_RESUMO_PGTO.ParamByName('pproduto').AsInteger := StrToIntDef(pProduto, -1);
  DMNotaFiscalEmitida.fdqryREL_NF_RESUMO_PGTO.ParamByName('pgrupo').AsInteger := StrToIntDef(pGrupo, -1);
  DMNotaFiscalEmitida.fdqryREL_NF_RESUMO_PGTO.ParamByName('pnumeroserie').AsInteger := StrToIntDef(pNumeroSerie, -1);
  DMNotaFiscalEmitida.fdqryREL_NF_RESUMO_PGTO.ParamByName('pemissaoinicial').AsDate := pEmissaoInicial;
  DMNotaFiscalEmitida.fdqryREL_NF_RESUMO_PGTO.ParamByName('pemissaofinal').AsDate := pEmissaoFinal;
//  DMNotaFiscalEmitida.fdqryREL_NF_RESUMO_PGTO.ParamByName('pmarca').AsInteger := StrToIntDef(pMarca, -1);
  DMNotaFiscalEmitida.fdqryREL_NF_RESUMO_PGTO.Open;
end;

procedure FecharQueryRelatorioNotaFiscal;
begin
  DMNotaFiscalEmitida.fdqryRel_Nota_Fiscal.Close;
  DMNotaFiscalEmitida.fdqryREL_NF_RESUMO_CFOP.Close;
  DMNotaFiscalEmitida.fdqryREL_NF_RESUMO_PGTO.Close;
  if (DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active) then
    DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Commit;
end;

procedure AbrirQueryRelatorioNotaFiscalItem(pTipoRel,
                                            pTipoNF,
                                            pEntradaSaida,
                                            pStatus,
                                            pNumeroNF,
                                            pNatOp,
                                            pDestRem,
                                            pCliente,
                                            pFornecedor,
                                            pProduto,
                                            pGrupo,
                                            pNumeroSerie,
                                            pMarca: string;
                                            pEmissaoInicial,
                                            pEmissaoFinal: TDate);
var
  SqlPadrao: String;
begin

  DMNotaFiscalEmitida.fdqryREL_NOTA_FISCAL_ITEM.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMNotaFiscalEmitida.fdqryREL_NOTA_FISCAL_ITEM);
  DMNotaFiscalEmitida.fdqryREL_NOTA_FISCAL_ITEM.SQL.Clear;
  DMNotaFiscalEmitida.fdqryREL_NOTA_FISCAL_ITEM.SQL.Add(SqlPadrao);
  DMNotaFiscalEmitida.fdqryREL_NOTA_FISCAL_ITEM.SQL.Add(' where (tb_nota_fiscal_item.nfi_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');

  if (pTipoNF <> 'N') then
  begin
    if (pTipoNF <> EmptyStr) then
      DMNotaFiscalEmitida.fdqryREL_NOTA_FISCAL_ITEM.SQL.Add(' and  (tb_natureza_operacao.nop_emitir_receber = ' + QuotedStr(pTipoNF) + ') ');
  end
  else
  begin
    DMNotaFiscalEmitida.fdqryREL_NOTA_FISCAL_ITEM.SQL.Add(' and  (tb_nota_fiscal.nf_modelo = ''65'') ');
  end;

  if (pEntradaSaida <> EmptyStr) then
    DMNotaFiscalEmitida.fdqryREL_NOTA_FISCAL_ITEM.SQL.Add(' and (tb_nota_fiscal.nf_entrada_saida = ' + QuotedStr(pEntradaSaida) + ')' );

  if (pStatus <> EmptyStr) then
  begin
    // Se status igual a PENDENTE DE RETORNO,  Selecionar tb as NF com Status VALIDADA E ASSINADA
    if (pStatus = 'P') then
      DMNotaFiscalEmitida.fdqryREL_NOTA_FISCAL_ITEM.SQL.Add(' and ((tb_nota_fiscal.nf_status = ''A'') or (tb_nota_fiscal.nf_status = ''V'') or (tb_nota_fiscal.nf_status = ''G'')) ' )
    else
    if (pStatus = 'T') then
      DMNotaFiscalEmitida.fdqryREL_NOTA_FISCAL_ITEM.SQL.Add(' and ((tb_nota_fiscal.nf_status = ''T'') or (tb_nota_fiscal.nf_status = ''E'')) ' )
    else
      DMNotaFiscalEmitida.fdqryREL_NOTA_FISCAL_ITEM.SQL.Add(' and (tb_nota_fiscal.nf_status = ' + QuotedStr(pStatus) + ')' );
  end;

  if (pNumeroNF <> EmptyStr) then
    DMNotaFiscalEmitida.fdqryREL_NOTA_FISCAL_ITEM.SQL.Add(' and (tb_nota_fiscal.nf_numero = ' + pNumeroNF + ')' );

  if (pNatOp <> EmptyStr) then
    DMNotaFiscalEmitida.fdqryREL_NOTA_FISCAL_ITEM.SQL.Add(pNatOp);

  if (pDestRem <> EmptyStr) then
    DMNotaFiscalEmitida.fdqryREL_NOTA_FISCAL_ITEM.SQL.Add(' and (tb_natureza_operacao.nop_destinatario_remetente = ' + QuotedStr(pDestRem) + ')' );

  if (pCliente <> EmptyStr) then
    DMNotaFiscalEmitida.fdqryREL_NOTA_FISCAL_ITEM.SQL.Add(' and (tb_nota_fiscal.nf_cliente = ' + pCliente + ')' );

  if (pFornecedor <> EmptyStr) then
    DMNotaFiscalEmitida.fdqryREL_NOTA_FISCAL_ITEM.SQL.Add(' and (tb_nota_fiscal.nf_fornecedor = ' + pFornecedor + ')' );

  if (pNumeroSerie <> EmptyStr) then
    DMNotaFiscalEmitida.fdqryREL_NOTA_FISCAL_ITEM.SQL.Add(' and (tb_nota_fiscal.nf_serie = ' + pNumeroSerie + ')' );

  //Produto
  if (pProduto <> EmptyStr) or (pGrupo <> EmptyStr) or (pMarca <> EmptyStr) then
  begin
    if (pProduto <> EmptyStr) then
      DMNotaFiscalEmitida.fdqryREL_NOTA_FISCAL_ITEM.SQL.Add('                                     and (tb_nota_fiscal_item.nfi_produto = ' + pProduto + ')                         ');

    if (pGrupo <> EmptyStr) then
      DMNotaFiscalEmitida.fdqryREL_NOTA_FISCAL_ITEM.SQL.Add('                                     and (tb_produto.prd_grupo = ' + pGrupo + ')                                      ');

    if (pMarca <> EmptyStr) then
      DMNotaFiscalEmitida.fdqryREL_NOTA_FISCAL_ITEM.SQL.Add('                                     and (tb_produto.prd_marca = ' + pMarca + ')                                      ');
  end;

  if ((pEmissaoInicial  > 0) and (pEmissaoFinal >= pEmissaoInicial)) then
    DMNotaFiscalEmitida.fdqryREL_NOTA_FISCAL_ITEM.SQL.Add(' and (tb_nota_fiscal.nf_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pEmissaoInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pEmissaoFinal) + ')' );

  DMNotaFiscalEmitida.fdqryREL_NOTA_FISCAL_ITEM.SQL.Add(' order by tb_nota_fiscal.nf_entrada_saida, tb_nota_fiscal.nf_dt_lancamento, tb_nota_fiscal.nf_data_saida, tb_nota_fiscal.nf_numero, tb_nota_fiscal_item.nfi_sequencia');

  DMNotaFiscalEmitida.fdqryREL_NOTA_FISCAL_ITEM.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqlrelnfitens.txt');

  DMNotaFiscalEmitida.fdqryREL_NOTA_FISCAL_ITEM.Open();
end;

procedure AbrirQueryRelatorioNotaFiscalItemVendidos(pTipoRel,
                                                    pTipoNF,
                                                    pEntradaSaida,
                                                    pStatus,
                                                    pNumeroNF,
                                                    pNatOp,
                                                    pDestRem,
                                                    pCliente,
                                                    pFornecedor,
                                                    pProduto,
                                                    pGrupo,
                                                    pNumeroSerie,
                                                    pMarca: string;
                                                    pEmissaoInicial,
                                                    pEmissaoFinal: TDate);
var
  SqlPadrao: String;
begin
  DMNotaFiscalEmitida.fdqryRel_NF_Vendidos.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMNotaFiscalEmitida.fdqryRel_NF_Vendidos);
  DMNotaFiscalEmitida.fdqryRel_NF_Vendidos.SQL.Clear;
  DMNotaFiscalEmitida.fdqryRel_NF_Vendidos.SQL.Add(SqlPadrao);
  DMNotaFiscalEmitida.fdqryRel_NF_Vendidos.SQL.Add(' where (tb_nota_fiscal_item.nfi_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');
//  DMNotaFiscalEmitida.fdqryRel_NF_Vendidos.SQL.Add(' and ((tb_nota_fiscal.nf_status = ''T'') or (tb_nota_fiscal.nf_status = ''E'')) ' );
//  DMNotaFiscalEmitida.fdqryRel_NF_Vendidos.SQL.Add(' and (tb_nota_fiscal.nf_finalidade = 1)                                  ');
//  DMNotaFiscalEmitida.fdqryRel_NF_Vendidos.SQL.Add(' and (tb_natureza_operacao.nop_emitir_receber = ''E'')' );

  if (pTipoNF <> 'N') then
  begin
    if (pTipoNF <> EmptyStr) then
      DMNotaFiscalEmitida.fdqryRel_NF_Vendidos.SQL.Add(' and  (tb_natureza_operacao.nop_emitir_receber = ' + QuotedStr(pTipoNF) + ') ');
  end
  else
  begin
    //DMNotaFiscalEmitida.fdqryRel_Nota_Fiscal.SQL.Add(' and ((tb_nota_fiscal.nf_status = ''T'') or (tb_nota_fiscal.nf_status = ''C'') or (tb_nota_fiscal.nf_status = ''E'')' );
    DMNotaFiscalEmitida.fdqryRel_NF_Vendidos.SQL.Add(' and  (tb_nota_fiscal.nf_modelo = ''65'') ');
  end;

  if (pEntradaSaida <> EmptyStr) then
    DMNotaFiscalEmitida.fdqryRel_NF_Vendidos.SQL.Add(' and (tb_nota_fiscal.nf_entrada_saida = ' + QuotedStr(pEntradaSaida) + ')' );

  if (pStatus <> EmptyStr) then
  begin
    // Se status igual a PENDENTE DE RETORNO,  Selecionar tb as NF com Status VALIDADA E ASSINADA
    if (pStatus = 'P') then
      DMNotaFiscalEmitida.fdqryRel_NF_Vendidos.SQL.Add(' and ((tb_nota_fiscal.nf_status = ''A'') or (tb_nota_fiscal.nf_status = ''V'') or (tb_nota_fiscal.nf_status = ''G'')) ' )
    else
    if (pStatus = 'T') then
      DMNotaFiscalEmitida.fdqryRel_NF_Vendidos.SQL.Add(' and ((tb_nota_fiscal.nf_status = ''T'') or (tb_nota_fiscal.nf_status = ''E'')) ' )
    else
      DMNotaFiscalEmitida.fdqryRel_NF_Vendidos.SQL.Add(' and (tb_nota_fiscal.nf_status = ' + QuotedStr(pStatus) + ')' );
  end;

  if (pNumeroNF <> EmptyStr) then
    DMNotaFiscalEmitida.fdqryRel_NF_Vendidos.SQL.Add(' and (tb_nota_fiscal.nf_numero = ' + pNumeroNF + ')' );

  if (pNatOp <> EmptyStr) then
    DMNotaFiscalEmitida.fdqryRel_NF_Vendidos.SQL.Add(pNatOp);

  if (pDestRem <> EmptyStr) then
    DMNotaFiscalEmitida.fdqryRel_NF_Vendidos.SQL.Add(' and (tb_natureza_operacao.nop_destinatario_remetente = ' + QuotedStr(pDestRem) + ')' );

  if (pCliente <> EmptyStr) then
    DMNotaFiscalEmitida.fdqryRel_NF_Vendidos.SQL.Add(' and (tb_nota_fiscal.nf_cliente = ' + pCliente + ')' );

  if (pFornecedor <> EmptyStr) then
    DMNotaFiscalEmitida.fdqryRel_NF_Vendidos.SQL.Add(' and (tb_nota_fiscal.nf_fornecedor = ' + pFornecedor + ')' );

  if (pNumeroSerie <> EmptyStr) then
    DMNotaFiscalEmitida.fdqryRel_NF_Vendidos.SQL.Add(' and (tb_nota_fiscal.nf_serie = ' + pNumeroSerie + ')' );

  if (pProduto <> EmptyStr) then
    DMNotaFiscalEmitida.fdqryRel_NF_Vendidos.SQL.Add(' and (tb_nota_fiscal_item.nfi_produto = ' + pProduto + ') ');

  if (pGrupo <> EmptyStr) then
    DMNotaFiscalEmitida.fdqryRel_NF_Vendidos.SQL.Add(' and (tb_produto.prd_grupo = ' + pGrupo + ') ');

  if (pMarca <> EmptyStr) then
    DMNotaFiscalEmitida.fdqryRel_NF_Vendidos.SQL.Add(' and (tb_produto.prd_marca = ' + pMarca + ') ');

  if ((pEmissaoInicial  > 0) and (pEmissaoFinal >= pEmissaoInicial)) then
    DMNotaFiscalEmitida.fdqryRel_NF_Vendidos.SQL.Add(' and (tb_nota_fiscal.nf_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pEmissaoInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pEmissaoFinal) + ')' );

  DMNotaFiscalEmitida.fdqryRel_NF_Vendidos.SQL.Add(' group by tb_nota_fiscal.nf_modelo, agrupar,                                    ');
  DMNotaFiscalEmitida.fdqryRel_NF_Vendidos.SQL.Add('          tb_nota_fiscal_item.nfi_produto,                                      ');
  DMNotaFiscalEmitida.fdqryRel_NF_Vendidos.SQL.Add('          tb_nota_fiscal_item.nfi_descricao                                     ');
  DMNotaFiscalEmitida.fdqryRel_NF_Vendidos.SQL.Add(' order by  tb_nota_fiscal.nf_modelo, agrupar, tb_nota_fiscal_item.nfi_descricao ');

  DMNotaFiscalEmitida.fdqryRel_NF_Vendidos.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqlrelnfitens.txt');
  DMNotaFiscalEmitida.fdqryRel_NF_Vendidos.ParamByName('pTipo').AsString := pTipoRel;
  DMNotaFiscalEmitida.fdqryRel_NF_Vendidos.Open();
end;

procedure AbrirQueryRelatorioNotaFiscalInutilizadas(pModelo, pNumeroSerie: string; pEmissaoInicial, pEmissaoFinal: TDate);
var
  SqlPadrao: String;
begin
  DMNotaFiscalEmitida.fdqryREL_NF_INUTILIZADA.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMNotaFiscalEmitida.fdqryREL_NF_INUTILIZADA);
  DMNotaFiscalEmitida.fdqryREL_NF_INUTILIZADA.SQL.Clear;
  DMNotaFiscalEmitida.fdqryREL_NF_INUTILIZADA.SQL.Add(SqlPadrao);
  DMNotaFiscalEmitida.fdqryREL_NF_INUTILIZADA.SQL.Add(' where (tb_nota_fiscal_nfe_inut.nfein_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');

  if (pModelo <> EmptyStr) then
    DMNotaFiscalEmitida.fdqryREL_NF_INUTILIZADA.SQL.Add(' and  (tb_nota_fiscal_nfe_inut.nfein_modelo = ' + QuotedStr(pModelo) + ')' );

  if (pNumeroSerie <> EmptyStr) then
    DMNotaFiscalEmitida.fdqryREL_NF_INUTILIZADA.SQL.Add(' and (tb_nota_fiscal_nfe_inut.nfein_serie = ' + pNumeroSerie + ')' );

  if ((pEmissaoInicial  > 0) and (pEmissaoFinal >= pEmissaoInicial)) then
    DMNotaFiscalEmitida.fdqryREL_NF_INUTILIZADA.SQL.Add(' and (tb_nota_fiscal_nfe_inut.nfein_dt_inutilizacao between ' + TGlobal.GetInstance.DataSQL(pEmissaoInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pEmissaoFinal) + ')' );

  DMNotaFiscalEmitida.fdqryREL_NF_INUTILIZADA.SQL.Add(' order by tb_nota_fiscal_nfe_inut.nfein_modelo, tb_nota_fiscal_nfe_inut.nfein_serie, tb_nota_fiscal_nfe_inut.nfein_nr_inicial, tb_nota_fiscal_nfe_inut.nfein_nr_final ');
  DMNotaFiscalEmitida.fdqryREL_NF_INUTILIZADA.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqlrelnfinut.txt');
  DMNotaFiscalEmitida.fdqryREL_NF_INUTILIZADA.Open();
end;

procedure FecharQueryRelatorioNotaFiscalItem;
begin
  DMNotaFiscalEmitida.fdqryRel_Nota_Fiscal_Item.Close;
  if (DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active) then
    DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Commit;
end;

// Importação de dados
procedure AbrirQueryImportarNF(pNotaId: Integer);
begin
  // Abrir Query para Importação da Nota Fiscal
  DMNotaFiscalEmitida.fdqryIMPORTAR_NF.Close;
  DMNotaFiscalEmitida.fdqryIMPORTAR_NF.ParamByName('nf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaFiscalEmitida.fdqryIMPORTAR_NF.ParamByName('nf_id').AsInteger := pNotaId;
  DMNotaFiscalEmitida.fdqryIMPORTAR_NF.Open;
end;

procedure AbrirQueryImportarNFItens(pNotaId: Integer);
begin
  DMNotaFiscalEmitida.fdqryIMPORTAR_NF_ITENS.Close;
  DMNotaFiscalEmitida.fdqryIMPORTAR_NF_ITENS.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaFiscalEmitida.fdqryIMPORTAR_NF_ITENS.ParamByName('nfi_nota_fiscal').AsInteger := pNotaId;
  DMNotaFiscalEmitida.fdqryIMPORTAR_NF_ITENS.Open();
end;

procedure ImportarDadosNotaFiscalEmitida(pNotaId: Integer; pCFOP: string = '');
begin
  UClassNotaFiscalEmitida.AbrirQueryImportarNF(pNotaId);
  // TB_NOTA_FISCAL recebe Dados da Query importada
  // Se Nat Op for de Emissão para Fornecedor ou Cliente
  if (UClassNaturezaOperacao.RetornarDadosNatOp(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger).NopDestinatarioRemetente = 'F') then
  begin
    if (DMNotaFiscalEmitida.fdqryIMPORTAR_NFNF_FORNECEDOR.AsInteger > 0) then
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_FORNECEDOR.AsInteger    := DMNotaFiscalEmitida.fdqryIMPORTAR_NFNF_FORNECEDOR.AsInteger;
  end
  else
  begin
    if (DMNotaFiscalEmitida.fdqryIMPORTAR_NFNF_CLIENTE.AsInteger > 0) then
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger       := DMNotaFiscalEmitida.fdqryIMPORTAR_NFNF_CLIENTE.AsInteger;
  end;

  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_TRANSPORTADOR.AsInteger := DMNotaFiscalEmitida.fdqryIMPORTAR_NFNF_TRANSPORTADOR.AsInteger;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_TIPO_FRETE.AsInteger    := DMNotaFiscalEmitida.fdqryIMPORTAR_NFNF_TIPO_FRETE.AsInteger;

  // Importar Itens
  UClassNotaFiscalEmitida.ImportarDadosNotaFiscalEmitidaItens(pNotaId, pCFOP);
end;

procedure ImportarDadosNotaFiscalEmitidaItens(pNotaId: Integer; pCFOP: string = '');
var
  i, j, x: Integer;
  vAberturaVeiculo, vAbertuaQueryItens: TParametro;
  objProduto: TProduto;
begin
  vAbertuaQueryItens.pInteger01 := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;

  // Limpar itens já lançados na not atual
//  UClassNotaFiscalEmitida.ExcluirNotaFiscalItem(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger);

  // Abrir itens da nota a ser importada
  UClassNotaFiscalEmitida.AbrirQueryImportarNFItens(pNotaId);
  // Abrir Query de itens da nota fiscal atual
  UClassNotaFiscalEmitida.AbrirQueryItem(vAbertuaQueryItens);

  x := 0;

  DMNotaFiscalEmitida.fdqryIMPORTAR_NF_ITENS.First;
  while not(DMNotaFiscalEmitida.fdqryIMPORTAR_NF_ITENS.Eof) do
  begin
    X := X + 1;

    // Incluir novo registro na query de itens
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM.Insert;
    // Varrer fields query importada
    for I := 0 to Pred(DMNotaFiscalEmitida.fdqryIMPORTAR_NF_ITENS.FieldCount) do
    begin
      // Varrer fields query Nota Fiscal Itens
      for j := 0 to Pred(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM.FieldCount) do
      begin
        // Encontrar Fields de mesmo nomes nas duas querys
        if (DMNotaFiscalEmitida.fdqryIMPORTAR_NF_ITENS.FieldList.Fields[i].FieldName = DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM.FieldList.Fields[j].FieldName) then
        begin
          // Se for o campo que faz referencia ao cabeçalho da Nota Fiscal informa o ID Atual
          if (DMNotaFiscalEmitida.fdqryIMPORTAR_NF_ITENS.FieldList.Fields[i].FieldName = 'NFI_NOTA_FISCAL') then
            DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM.FieldList.Fields[j].Value := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.Value
          else // Atribuir valor do field da query importada para field da query Nota fiscal item
          if (DMNotaFiscalEmitida.fdqryIMPORTAR_NF_ITENS.FieldList.Fields[i].FieldName = 'NFI_SEQUENCIA') then
            DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM.FieldList.Fields[j].Value := UClassNotaFiscalEmitida.SequencialNotaFiscalItem(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger)
          else // Atribuir valor do field da query importada para field da query Nota fiscal item
            DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM.FieldList.Fields[j].Value := DMNotaFiscalEmitida.fdqryIMPORTAR_NF_ITENS.FieldList.Fields[i].Value;

          // Se a Finalidade da Nota for de Devolução
          // Não informar msm CFOP da Nota importada, colocar CFOP da NAT OP informada no cabeçalho da NF
          if ((DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_FINALIDADE.AsInteger = 4)
          and (DMNotaFiscalEmitida.fdqryIMPORTAR_NF_ITENS.FieldList.Fields[i].FieldName = 'NFI_CFOP')) then
            DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM.FieldList.Fields[j].Value := UClassNaturezaOperacao.RetornarDadosNatOp(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger).NopCfop;

          Break;
        end;
      end;
    end;
    // Carregar Tributação do produto
    objProduto := UClassProduto.RetornarDadosProduto(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO.AsInteger);
    try
      UClassNotaFiscalEmitida.CarregarTributacao('I', objProduto, pCFOP);

    finally
      FreeAndNil(objProduto);
    end;
    DMNotaFiscalEmitida.fdqryIMPORTAR_NF_ITENS.Next;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM.Post;
  end;
end;

procedure TratarNFeDenegada();
begin
  if ((DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_COD_RETORNO.AsInteger = 302) and (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString <> 'N')) then
  begin
    MessageDlg('NF-e DENEGADA. Cancelando movimentação dos produtos.', mtWarning, [mbOK], 0);
    // Atualiza Status
    UClassNotaFiscalEmitida.AtualizarStatusNotaFiscal(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger,
                                                    'N',
                                                    DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida);

    // Gravar NFE
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFE.State in [dsEdit, dsInsert]) then
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFE.Post;
    // Comitar e fechar Transação
    if (DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active) then
      DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.CommitRetaining;
    // Se natureza operação da Nota permitir Movimentar Estoque
    if (UClassNaturezaOperacao.RetornarDadosNatOp(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger).NopMovimentaEstoque = 'S') then
      UClassNotaFiscalEmitida.MovimentarEstoque('C');
  end;
end;

procedure LoadXML(RetWS: String; MyWebBrowser: TWebBrowser);
begin
  ACBrUtil.WriteToTXT( PathWithDelim(ExtractFileDir(application.ExeName))+'temp.xml',
                        ACBrUtil.ConverteXMLtoUTF8( RetWS ), False, False);
  MyWebBrowser.Navigate(PathWithDelim(ExtractFileDir(application.ExeName))+'temp.xml');
end;

function RetornarXMLNFe(pIdNota: integer): string;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBase.fdtrnsBase;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                      ');
    Query.SQL.Add('    tb_nota_fiscal_nfe.nfe_xml                               ');
    Query.SQL.Add(' from tb_nota_fiscal_nfe                                     ');
    Query.SQL.Add(' where                                                       ');
    Query.SQL.Add('   (                                                         ');
    Query.SQL.Add('      (tb_nota_fiscal_nfe.nfe_empresa = :nfe_empresa)            ');
    Query.SQL.Add('   and                                                       ');
    Query.SQL.Add('      (tb_nota_fiscal_nfe.nfe_notafiscal = :nfe_id)              ');
    Query.SQL.Add('   )                                                         ');
    Query.ParamByName('nfe_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nfe_id').AsInteger := pIdNota;
    Query.Open();
    Result := Query.FieldByName('nfe_xml').AsString;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AlterarSelecaoNotasFiscais(pValor: string);
var
  registro: TBookmark;
  ParametroAbertura: TParametro;
begin
  if not(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.Active) then
    Exit;
  registro := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.GetBookmark;
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.DisableControls;
  try
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.First;
    while not(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.Eof) do
    begin
      if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNF_SELECIONADO.AsString <> pValor) then
      begin
        DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.Edit;
        DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNF_SELECIONADO.AsString := pValor;
      end;
      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.Next;
    end;
  finally
    if (registro <> nil) and (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.RecordCount > 0) then
    begin
      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.GotoBookmark(registro);
      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.FreeBookmark(registro);
    end;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.EnableControls;
  end;
end;

procedure DesmarcarTodosNotasFiscais(pTransacao: TFDTransaction; pEmpresa: integer = 0);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_NOTA_FISCAL                  ');
    Query.SQL.Add(' set NF_SELECIONADO = ''N''               ');
    Query.SQL.Add(' where (NF_EMPRESA = :NF_EMPRESA) and   ');
    Query.SQL.Add('       ((NF_SELECIONADO = ''S'') or (NF_SELECIONADO IS NULL)) ');

    if (pEmpresa = 0) then
      Query.ParamByName('NF_EMPRESA').AsInteger  := TGlobal.GetInstance.EmpId
    else
      Query.ParamByName('NF_EMPRESA').AsInteger  := pEmpresa;
    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

procedure EnviarEmailNfeSelecionadas(pDestinatario: String);
var
  AberturaNF: TParametro;
  vMensagemErro: string;
  vQtdeNotasEnviadas: Integer;
  vRegistro: Integer;
  vDestinatario: string;
begin
  vQtdeNotasEnviadas := 0;
  vRegistro := 0;

  // Verificar se Conponente esta Configurado
  UClassNotaFiscalEmitida.ConfigurarComponenteNFE;
  vMensagemErro := EmptyStr;
  vRegistro := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNF_ID.AsInteger;
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.DisableControls;
  // Preencher NF-e
  try
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.First;
    while not(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.Eof) do
    begin
      // Se Destinatario veio por parametro manda pra ele, se não mando pro do cadastro do Cliente/Fornecedor
      if (pDestinatario <> EmptyStr) then
        vDestinatario := pDestinatario
      else
        vDestinatario := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNF_EMAIL_DEST.AsString;

      // se  não estiver selecionada ou não foi transmitida ou não possui destinatário não ENVIA EMAIL
      if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNF_SELECIONADO.AsString <> 'S')
       or (vDestinatario = EmptyStr)
       or (
           (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNF_STATUS.AsString <> 'T') and
           (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNF_STATUS.AsString <> 'E') and
           (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNF_STATUS.AsString <> 'C')
          )
      then
      begin
        DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.Next;
        Continue;
      end;
      // Abrir Query TB_NOTA_FISCAL
      AberturaNF.pInteger01 := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNF_ID.AsInteger;
      UClassNotaFiscalEmitida.IniciarCadastro('NFE', AberturaNF);
      try
        // Enviar Email
        UClassNotaFiscalEmitida.EnviarEmailNFe(vDestinatario);
        vQtdeNotasEnviadas := vQtdeNotasEnviadas + 1;
      except
        on E : Exception do
        begin
          if (vMensagemErro = EmptyStr) then
            vMensagemErro := 'Notas Fiscais não enviadas: ' + sLineBreak;
          vMensagemErro := vMensagemErro + 'Nota: ' + DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNF_NUMERO.AsString + ' - ' + E.Message + sLineBreak;
        end;
      end;
      // Fechar Query TB_NOTA_FISCAL
      UClassNotaFiscalEmitida.FinalizarCadastro('CON', 'NFE');

      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.Next;
    end;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.Refresh;
    if (vMensagemErro <> EmptyStr) then
      MessageDlg(vMensagemErro, mtWarning, [mbOk], 0);

    MessageDlg('Notas Enviadas: ' + ifthen((vQtdeNotasEnviadas > 0), IntToStr(vQtdeNotasEnviadas), 'Nenhuma'), mtInformation, [mbOk], 0);
  finally
    if (vRegistro > 0) then
      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.Locate('NF_ID', vRegistro);
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.EnableControls;
  end;
end;

procedure ImprimirNfeSelecionadas();
var
  AberturaNF: TParametro;
  vMensagemErro: string;
  vRegistro, vQtdeSel: Integer;
  vDestinatario: string;
begin
  vRegistro := 0;
  vQtdeSel := 0;

  // Verificar se Conponente esta Configurado
  if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNF_MODELO.AsString <> '65') then
    UClassNotaFiscalEmitida.ConfigurarComponenteNFE
  else
     UClassNotaFiscalEmitida.ConfigurarComponenteNFE('NFCE');

  vMensagemErro := EmptyStr;
  vRegistro := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNF_ID.AsInteger;
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.DisableControls;
  // Preencher NF-e
  try
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.First;
    while not(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.Eof) do
    begin

      if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNF_SELECIONADO.AsString = 'S') then
      begin
        vQtdeSel := vQtdeSel + 1;

        if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNFE_CAMINHO_XML.AsString = EmptyStr) then
        begin
          if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNF_MODELO.AsString <> '65') then
            vMensagemErro := 'NF-e: ' + DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNF_NUMERO.AsString + ' não possui XML para Impressão'
          else
            vMensagemErro := 'NFc-e: ' + DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNF_NUMERO.AsString + ' não possui XML para Impressão';
        end;

        DMNotaFiscalEmitida.ACBrNFeDANFEFast.Cancelada := (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNF_STATUS.AsString = 'C');


        DMNotaFiscalEmitida.ACBrNFeDANFEFast.ExibeCampoFatura := ((DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNOP_GERA_FINANCEIRO.AsString = 'S')
                                                                 and (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNF_FINALIDADE.AsInteger = 1));

        try
          if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNFE_XML.AsString <> EmptyStr) then
            DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.LoadFromString(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNFE_XML.AsString)
          else
            DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.LoadFromFile(TGlobal.GetInstance.EmpnCaminhoLOG + DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNFE_CAMINHO_XML.AsString)
        except
          on E: Exception do
          begin
            if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNF_MODELO.AsString <> '65') then
              vMensagemErro := 'NF-e: ' + DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNF_NUMERO.AsString + ' erro: ' + E.Message
            else
              vMensagemErro := 'NFC-e: ' + DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNF_NUMERO.AsString + ' erro: ' + E.Message;
          end;
        end;
      end;

      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.Next;
    end;

    if (vQtdeSel = 0) then
    begin
      if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNF_MODELO.AsString <> '65') then
        vMensagemErro := 'Nenhuma Nota Fiscal foi selecionado para imprimir - VERIFIQUE!'
      else
        vMensagemErro := 'Nenhuma NFC-e foi selecionado para imprimir - VERIFIQUE!';
    end;

    if (vMensagemErro <> EmptyStr) then
      MessageDlg(vMensagemErro, mtWarning, [mbOk], 0);

    DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Imprimir;
  finally
    if (vRegistro > 0) then
      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.Locate('NF_ID', vRegistro);
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.EnableControls;
    DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Clear;
  end;
end;

procedure AtualizasStatusTodasNotas(pDispararErro: Boolean = True; pXML: string = '');
var
  vAberturaNota: TParametro;
  vFiltro, vMotivo, vMsgErroCancelarOFF: string;
  vRegistro, wsStat, vQtde, vNumNotaSistema, vCodigoRetorno, vIDNota: Integer;
  vXML: String;
  ok, vNotaPreenchida, vNFCeConfig, vNFeConfig: Boolean;
  wsAmbinete, wsChaveAcesso, wsProtocolo, wsMotivo :String;
  wsDataRecebimento, wsDataCancelamento: TDateTime;
  vChaveErro, vReciboErro, vChaveSistema, vModSistema: string;
begin
  vQtde := 0;
  vNumNotaSistema := 0;

  // Gravar e garantir que notas fiscais não estão em edição
  if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.State in [dsEdit, dsInsert]) then
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.Post;

  if (DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active) then
    DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.CommitRetaining;

  try
    vMsgErroCancelarOFF := EmptyStr;
    vRegistro := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNF_ID.AsInteger;
    vFiltro := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.Filter;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.DisableControls;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.Filtered := False;
    //DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.Filter   := 'nf_selecionado = ''S'' and ((nf_status <> ''D'') or (nf_status = ''V''))';
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.Filter   := '(nf_selecionado = ''S'') and (nf_status <> ''C'')';
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.Filtered := True;

    if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.RecordCount > 0) then
    begin
      if not Assigned(FrmLoadingNFe) then
        FrmLoadingNFe := TFrmLoadingNFe.Create(nil, 'Atualizando situação notas pendentes', 'P')
      else
        FrmLoadingNFe.mmoResposta.Lines.Add('Atualizando situação notas pendentes');

      // Preencher NF-e
      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.First;
      while not(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.Eof) do
      begin
        vQtde := vQtde + 1;
        //Tela de Aguarde
        FrmLoadingNFe.lblAguarde.Caption := 'Aguarde... ' +
                                            IntToStr(vQtde) +
                                            ' de ' +
                                            IntToStr(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.RecordCount);
        FrmLoadingNFe.lblAguarde.Refresh;

        if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNF_MODELO.AsString = '65') then
        begin
          if not(vNFCeConfig) then
            vNFCeConfig := UClassNotaFiscalEmitida.ConfigurarComponenteNFE('NFCE')
        end
        else
        begin
          if not(vNFeConfig) then
            vNFeConfig := UClassNotaFiscalEmitida.ConfigurarComponenteNFE('NFE');
        end;

        DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Clear;
        FrmLoadingNFe.mmoResposta.Lines.Add('Consultando Nota Fiscal... Código: ' + DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNF_ID.AsString + ' Número: ' + DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNF_NUMERO.AsString);

        if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNF_STATUS.AsString <> 'C') and
           (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNFE_COD_RETORNO.AsInteger <> 101)
        then
        begin
          vAberturaNota.pInteger01 := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNF_ID.AsInteger;

          vChaveSistema := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNFE_CHAVE_ACESSO.AsString;

          try
            UClassNotaFiscalEmitida.IniciarCadastro('NFE', vAberturaNota);

            if (pXML = EmptyStr) then
            begin
              if (vChaveSistema = EmptyStr) then
              begin
                // Preencher NF-e
                vNotaPreenchida := UClassNotaFiscalEmitida.PreencherDadosNFe();

                DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.GerarNFe;
                // Salvar o XML no caminho especificado
                DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Items[0].GravarXML('', TGlobal.GetInstance.EmpnCaminhoLOG);

                DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CHAVE_ACESSO.AsString := TGlobal.GetInstance.RemovePalavra(UpperCase(DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Items[0].NFe.infNFe.ID), 'NFE');

                vChaveSistema := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CHAVE_ACESSO.AsString;
              end;

              vModSistema := Copy(vChaveSistema, 21, 2);
              vNumNotaSistema := StrToIntDef(Copy(vChaveSistema, 26, 9), 0);

              if ((vModSistema <> DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNF_MODELO.AsString) or
                 (vNumNotaSistema <> DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNF_NUMERO.AsInteger))
              then
              begin
                // Preencher NF-e
                vNotaPreenchida := UClassNotaFiscalEmitida.PreencherDadosNFe();

                DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.GerarNFe;
                // Salvar o XML no caminho especificado
                DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Items[0].GravarXML('', TGlobal.GetInstance.EmpnCaminhoLOG);

                DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CHAVE_ACESSO.AsString := TGlobal.GetInstance.RemovePalavra(UpperCase(DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Items[0].NFe.infNFe.ID), 'NFE');

                vChaveSistema := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CHAVE_ACESSO.AsString;
              end;
            end
            else
            begin
              // Preencher NF-e
              vNotaPreenchida := UClassNotaFiscalEmitida.PreencherDadosNFe();

              // Gerar NF-e
              UClassNotaFiscalEmitida.GerarNotaFiscal();

              vChaveSistema := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CHAVE_ACESSO.AsString;

              //UClassNotaFiscalEmitida.TransmitirNotaFiscal;
            end;

            UClassNotaFiscalEmitida.AtualizarStatusNotaFiscal(vAberturaNota.pInteger01,
                                                              'V',
                                                              DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida);


            try
              UClassNotaFiscalEmitida.ConsultarSituacaoXMLSefaz(vChaveSistema);
            except

            end;

            if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') then
            begin
              // Grava Chave NFe
              wsAmbinete := TGlobal.GetInstance.iif(DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.TpAmb = StrToTpAmb(ok,'1'),'1 - PRODUÇÃO', '2 - HOMOLOGAÇÃO');
              wsStat := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Retorno.NFeRetorno.ProtDFe.Items[0].cStat;
              wsMotivo := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Retorno.NFeRetorno.ProtDFe.Items[0].xMotivo;
              wsChaveAcesso := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Retorno.NFeRetorno.ProtDFe.Items[0].chDFe;

              if not(DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Retorno.NFeRetorno.ProtDFe.Items[0].nProt = EmptyStr) then
                wsProtocolo  := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Retorno.NFeRetorno.ProtDFe.Items[0].nProt
              else
                wsProtocolo  := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Retorno.Protocolo;
              wsDataRecebimento  := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Retorno.NFeRetorno.ProtDFe.Items[0].dhRecbto;
            end
            else
            begin
              wsAmbinete := TGlobal.GetInstance.iif(DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.TpAmb = StrToTpAmb(ok,'1'),'1 - PRODUÇÃO', '2 - HOMOLOGAÇÃO');
              wsStat := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Enviar.cStat;
              wsMotivo := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Enviar.xMotivo;
              wsProtocolo  := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Retorno.Protocolo;
              wsDataRecebimento  := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Enviar.dhRecbto;
              wsChaveAcesso := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.NFeChave;
            end;

            FrmLoadingNFe.mmoResposta.Lines.Add(IntToStr(vQtde) +
                                                ' - ' +
                                                'Retorno: ' +
                                                DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.cStat.ToString +
                                                ' - ' +
                                                wsMotivo);


            if (wsStat = 100) then
            begin
              if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CHAVE_ACESSO.AsString <> Trim(wsChaveAcesso)) then
              begin
                UClassNotaFiscalEmitida.AtualizarDadosNFCeSEFAZ(Trim(wsChaveAcesso),
                                                                Trim(wsProtocolo),
                                                                DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_NOTAFISCAL.AsInteger,
                                                                StrToIntDef(Copy(Trim(wsChaveAcesso), 36, 8), 0));
                DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFE.Refresh;

                if (pXML = EmptyStr) then
                begin
                  // Preencher NF-e
                  vNotaPreenchida := UClassNotaFiscalEmitida.PreencherDadosNFe();

                  if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') then
                    Sleep(2000);

                  // Gerar NF-e
                  UClassNotaFiscalEmitida.GerarNotaFiscal();

                  try
  //                  UClassNotaFiscalEmitida.ConsultarSituacaoXMLSefaz();
                    UClassNotaFiscalEmitida.ConsultarSituacaoXMLSefaz(vChaveSistema);
                  except

                  end;
                end;

                vIDNota := UClassNotaFiscalEmitida.RetornarIDNotaFiscal(IntToStr(DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Items[0].NFe.Ide.modelo),
                                                                        DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Items[0].NFe.Ide.serie,
                                                                        DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Items[0].NFe.Ide.nNF,
                                                                        StrToIntDef(TpAmbToStr(DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Items[0].NFe.Ide.tpAmb), 1));

                // Varre Lista de NFe e Atualiza informações de retorno do Sefaz
                vCodigoRetorno := iif(DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Items[0].NFe.procNFe.cStat > 0,
                                      DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Items[0].NFe.procNFe.cStat,
                                      DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Enviar.cStat);

                UClassNotaFiscalEmitida.AtualizarDadosNFe(vAberturaNota.pInteger01,
                                                          vCodigoRetorno,
                                                          1,
                                                          DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais[0].NFe.procNFe.chNFe,
                                                          DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Enviar.xMotivo,
                                                          DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais[0].NFe.procNFe.nProt,
                                                          DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Enviar.Recibo,
                                                          DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais[0].NomeArq,
                                                          DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais[0].XML,
                                                          DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais[0].NFe.procNFe.dhRecbto,
                                                          DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida);

              end
              else
                UClassNotaFiscalEmitida.AtualizarDadosNFe(vAberturaNota.pInteger01,
                                                          vCodigoRetorno,
                                                          1,
                                                          DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais[0].NFe.procNFe.chNFe,
                                                          DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Enviar.xMotivo,
                                                          DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais[0].NFe.procNFe.nProt,
                                                          DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Enviar.Recibo,
                                                          DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais[0].NomeArq,
                                                          DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais[0].XML,
                                                          DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais[0].NFe.procNFe.dhRecbto,
                                                          DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida);
            end;
          finally
            UClassNotaFiscalEmitida.FinalizarCadastro('CON', 'NFE');
          end;
        end
        else
        begin
          FrmLoadingNFe.mmoResposta.Lines.Add(IntToStr(vQtde) +
                                              ' - ' +
                                              'Retorno: ' +
                                              DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNFE_COD_RETORNO.AsString  +
                                              ' - ' +
                                              DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNFE_MSG_RETORNO.AsString);
        end;

        DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.Next;
      end;
    end;
  finally
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.Filtered := False;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.Filter := vFiltro;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.Filtered := True;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.Locate('nf_id', vRegistro);
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.Refresh;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.EnableControls;
    Application.ProcessMessages;
    if Assigned(FrmLoadingNFe) then
      FreeAndNil(FrmLoadingNFe);
    if (pDispararErro) and (vMsgErroCancelarOFF <> EmptyStr) then
      raise Exception.Create(vMsgErroCancelarOFF);
  end;
end;

function RetornarIdNFCe(pNumero, pSerie: integer): Integer;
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
    Query.SQL.Add('    tb_nota_fiscal.nf_id                                     ');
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
      Result := Query.FieldByName('nf_id').AsInteger
    else
      Result := 0;
  finally
    FreeAndNil(Query);
  end;
end;

//NFCe
procedure AbrirQueryListaNFCe(pECF: Integer);
//begin
//  DMNFCe.fdqryLISTA_NOTA_NFCE.Close;
//  DMNFCe.fdqryLISTA_NOTA_NFCE.ParamByName('nf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
//  DMNFCe.fdqryLISTA_NOTA_NFCE.ParamByName('nf_serie').AsInteger := DMNFCe.fdqryTB_NFCeECF_NFCE_SERIE.AsInteger;
//  DMNFCe.fdqryLISTA_NOTA_NFCE.Open();
var
  SqlPadrao, SqlParcela: String;
begin
  DMNFCe.fdqryLISTA_NOTA_NFCE.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMNFCe.fdqryLISTA_NOTA_NFCE);
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Clear;
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add(SqlPadrao);
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add(' where                                                                                            ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('   (                                                                                              ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('      (tb_nota_fiscal.nf_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )                  ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('   and                                                               ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('      (                                                              ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('        (tb_natureza_operacao.nop_emitir_receber <> ''R'')           ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('        or                                                           ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('        (tb_natureza_operacao.nop_emitir_receber is null)            ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('      )                                                              ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('   and                                                               ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('      (tb_nota_fiscal.nf_modelo = ''65'')                            ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('   and                                                               ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('      (tb_nota_fiscal.nf_serie = ' + IntToStr(pECF) + ')             ');

  if DMNFCe.fdqryTB_NFCeECF_MOSTRAR_VENDAS.AsString = 'S' then
  begin
    DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('   and                                                                                                                        ');
    DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('      ((((tb_nota_fiscal.nf_dt_emissao = ' + TGlobal.GetInstance.DataSQL(getNow) + ') and (tb_nota_fiscal.nf_status = ''C'')) ');
    DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('   or                                                                                                                         ');
    DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('      ((tb_nota_fiscal.nf_dt_emissao = ' + TGlobal.GetInstance.DataSQL(getNow) + ') and (tb_nota_fiscal.nf_status = ''T''))   ');
    DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('   or                                                                                                                         ');
    DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('      ((tb_nota_fiscal.nf_dt_emissao = ' + TGlobal.GetInstance.DataSQL(getNow) + ') and (tb_nota_fiscal.nf_status = ''E'')))  ');
    DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('   or                                                                                                                         ');
    DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('      ((tb_nota_fiscal.nf_status = ''D'')                                                                                     ');
    DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('   or                                                                                                                         ');
    DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('      (tb_nota_fiscal.nf_status = ''G'')                                                                                      ');
    DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('   or                                                                                                                         ');
    DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('      (tb_nota_fiscal.nf_status = ''A'')                                                                                      ');
    DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('   or                                                                                                                         ');
    DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('      (tb_nota_fiscal.nf_status = ''V'')))                                                                                    ');
  end
  else
  begin
    DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('   and                                                                                                                        ');
    DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('      ((tb_nota_fiscal.nf_status = ''D'')                                                                                     ');
    DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('   or                                                                                                                         ');
    DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('      (tb_nota_fiscal.nf_status = ''G'')                                                                                      ');
    DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('   or                                                                                                                         ');
    DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('      (tb_nota_fiscal.nf_status = ''A'')                                                                                      ');
    DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('   or                                                                                                                         ');
    DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('      (tb_nota_fiscal.nf_status = ''V''))                                                                                     ');
  end;

  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('   )                                                                 ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('order by tb_nota_fiscal.nf_id desc                                   ');

  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sql.txt');

  DMNFCe.fdqryLISTA_NOTA_NFCE.Open;
end;

procedure FecharQueryListaNFCe;
begin
  DMNFCe.fdqryLISTA_NOTA_NFCE.Close;
  if (DMNFCe.fdtrnsNFCe.Active) then
    DMNFCe.fdtrnsNFCe.Commit;
end;

procedure AtualizasStatusTodasNFCe(pDispararErro: Boolean = True);
var
  vAberturaNota: TParametro;
  vFiltro, vMotivo, vMsgErroCancelarOFF: string;
  vRegistro, vCodigoRetorno: Integer;
  vXML: String;
begin
  // Gravar e garantir que notas fiscais não estão em edição
  if (DMNFCe.fdqryLISTA_NOTA_NFCE.State in [dsEdit, dsInsert]) then
    DMNFCe.fdqryLISTA_NOTA_NFCE.Post;
  if (DMNFCe.fdtrnsNFCe.Active) then
    DMNFCe.fdtrnsNFCe.CommitRetaining;
  try
    vMsgErroCancelarOFF := EmptyStr;
    vRegistro := DMNFCe.fdqryLISTA_NOTA_NFCENF_ID.AsInteger;
    vFiltro := DMNFCe.fdqryLISTA_NOTA_NFCE.Filter;
    DMNFCe.fdqryLISTA_NOTA_NFCE.DisableControls;
    DMNFCe.fdqryLISTA_NOTA_NFCE.Filtered := False;
    DMNFCe.fdqryLISTA_NOTA_NFCE.Filter   := 'nf_selecionado = ''S'' and ((nf_status = ''D'') or (nf_status = ''P''))';
    DMNFCe.fdqryLISTA_NOTA_NFCE.Filtered := True;
    if (DMNFCe.fdqryLISTA_NOTA_NFCE.RecordCount > 0) then
    begin

      //Tela de Aguarde
      if not Assigned(FrmLoadingNFe) then
        FrmLoadingNFe := TFrmLoadingNFe.Create(nil, 'Atualizando situação NFC-e pendentes', 'P')
      else
        FrmLoadingNFe.mmoResposta.Lines.Add('Atualizando situação NFC-e pendentes');

      UClassNotaFiscalEmitida.ConfigurarComponenteNFE('NFCE');
      // Preencher NF-e
      DMNFCe.fdqryLISTA_NOTA_NFCE.First;
      while not(DMNFCe.fdqryLISTA_NOTA_NFCE.Eof) do
      begin
        DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Clear;
        FrmLoadingNFe.mmoResposta.Lines.Add('Consultando NFC-e... Código: ' +
                                            DMNFCe.fdqryLISTA_NOTA_NFCENF_ID.AsString +
                                            ' Número: ' +
                                            DMNFCe.fdqryLISTA_NOTA_NFCENF_NUMERO.AsString);
        vXML := UClassNotaFiscalEmitida.RetornarXMLNFe(DMNFCe.fdqryLISTA_NOTA_NFCENF_ID.AsInteger);
        if (vXML = EmptyStr) then
        begin
          DMNFCe.fdqryLISTA_NOTA_NFCE.Next;
          continue;
        end;
        DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.LoadFromString(vXML);
        FrmLoadingNFe.mmoResposta.Lines.Add('Retorno: ' +
                                            DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.cStat.ToString +
                                            ' - ' +
                                            DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.XMotivo);
         // Consultar Situação na SEFAZ NF-e
        if (DMNFCe.fdqryLISTA_NOTA_NFCENFE_COD_RETORNO.AsInteger <> DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.cStat) or
           ((DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.cStat in [100, 150]) and (DMNFCe.fdqryLISTA_NOTA_NFCENF_STATUS.AsString <> 'T')) or
           ((DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.cStat in [101]) and (DMNFCe.fdqryLISTA_NOTA_NFCENF_STATUS.AsString <> 'C')) or
           ((DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.cStat = 217))
        then
        begin
          FrmLoadingNFe.mmoResposta.Lines.Add('Atualizando Nota Fiscal... Código: ' + DMNFCe.fdqryLISTA_NOTA_NFCENF_ID.AsString + ' Número: ' + DMNFCe.fdqryLISTA_NOTA_NFCENF_NUMERO.AsString);
          vAberturaNota.pInteger01 := DMNFCe.fdqryLISTA_NOTA_NFCENF_ID.AsInteger;
          try
            UClassNotaFiscalEmitida.IniciarCadastro('NFCE', vAberturaNota);
            UClassNotaFiscalEmitida.AtualizarDadosNFe(vAberturaNota.pInteger01,
                                                      vCodigoRetorno,
                                                      1,
                                                      DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais[0].NFe.procNFe.chNFe,
                                                      DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Enviar.xMotivo,
                                                      DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais[0].NFe.procNFe.nProt,
                                                      DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Enviar.Recibo,
                                                      DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais[0].NomeArq,
                                                      DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais[0].XML,
                                                      DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais[0].NFe.procNFe.dhRecbto,
                                                      DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida);

          finally
            UClassNotaFiscalEmitida.FinalizarCadastro('CON', 'NFE');
          end;
        end;

        DMNFCe.fdqryLISTA_NOTA_NFCE.Next;
      end;
    end;
  finally
    DMNFCe.fdqryLISTA_NOTA_NFCE.Filtered := False;
    DMNFCe.fdqryLISTA_NOTA_NFCE.Filter := vFiltro;
    DMNFCe.fdqryLISTA_NOTA_NFCE.Filtered := True;
    DMNFCe.fdqryLISTA_NOTA_NFCE.Locate('nf_id', vRegistro);
    DMNFCe.fdqryLISTA_NOTA_NFCE.Refresh;
    DMNFCe.fdqryLISTA_NOTA_NFCE.EnableControls;
    Application.ProcessMessages;
    if Assigned(FrmLoadingNFe) then
      FreeAndNil(FrmLoadingNFe);
    if (pDispararErro) and (vMsgErroCancelarOFF <> EmptyStr) then
      raise Exception.Create(vMsgErroCancelarOFF);
  end;
end;

procedure VerificarSelecaoNotasPendentesNFCe(pAcao: string);
var
  registro, vPessoa: Integer;
  vFiltro: String;
  vModelo: integer;
  vExisteOffLine, vExisteErro: Boolean;
begin
  vExisteOffLine := False;
  vExisteErro := False;
  vFiltro := DMNFCe.fdqryLISTA_NOTA_NFCE.Filter;
  registro :=  DMNFCe.fdqryLISTA_NOTA_NFCENF_ID.AsInteger;
  DMNFCe.fdqryLISTA_NOTA_NFCE.DisableControls;
  try
    DMNFCe.fdqryLISTA_NOTA_NFCE.Filtered := False;
    DMNFCe.fdqryLISTA_NOTA_NFCE.Filter := 'nf_selecionado = ''S''';
    DMNFCe.fdqryLISTA_NOTA_NFCE.Filtered := True;
    if not(DMNFCe.fdqryLISTA_NOTA_NFCE.RecordCount > 0) then
      raise Exception.Create('Nenhuma NFC-e foi selecionada.');

    DMNFCe.fdqryLISTA_NOTA_NFCE.First;
    vModelo := DMNFCe.fdqryLISTA_NOTA_NFCENF_MODELO.AsInteger;
    while not(DMNFCe.fdqryLISTA_NOTA_NFCE.Eof) do
    begin
      if (DMNFCe.fdqryLISTA_NOTA_NFCENF_MODELO.AsInteger <> vModelo) then
        raise Exception.Create('Não é possível selecionar NFC-e com modelos diferentes.');

      if (pAcao = 'STATUS') then
      begin
        if (DMNFCe.fdqryLISTA_NOTA_NFCENF_STATUS.AsString <> 'D') and (DMNFCe.fdqryLISTA_NOTA_NFCENF_STATUS.AsString <> 'P') then
          raise Exception.Create('Só é possível atualizar status de NFC-e Digitadas ou Pendentes de Retorno.');
      end;

      if (DMNFCe.fdqryLISTA_NOTA_NFCENF_STATUS.AsString = 'E') then
        vExisteErro := True;


      DMNFCe.fdqryLISTA_NOTA_NFCE.Next;
    end;
  finally
    DMNFCe.fdqryLISTA_NOTA_NFCE.Filtered := False;
    DMNFCe.fdqryLISTA_NOTA_NFCE.Filter := vFiltro;
    DMNFCe.fdqryLISTA_NOTA_NFCE.Filtered := True;
    DMNFCe.fdqryLISTA_NOTA_NFCE.Refresh;
    DMNFCe.fdqryLISTA_NOTA_NFCE.Locate('nf_id', registro);
    DMNFCe.fdqryLISTA_NOTA_NFCE.Refresh;
    DMNFCe.fdqryLISTA_NOTA_NFCE.EnableControls;
  end;
end;

procedure DesmarcarTodosNotasFiscaisNFCe(pTransacao: TFDTransaction; pEmpresa: integer = 0);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_NOTA_FISCAL                  ');
    Query.SQL.Add(' set NF_SELECIONADO = ''N''             ');
    Query.SQL.Add(' where (NF_EMPRESA = :NF_EMPRESA) and   ');
    Query.SQL.Add('       (NF_MODELO = ''65'') and         ');
    Query.SQL.Add('       ((NF_SELECIONADO = ''S'') or (NF_SELECIONADO IS NULL)) ');

    if (pEmpresa = 0) then
      Query.ParamByName('NF_EMPRESA').AsInteger  := TGlobal.GetInstance.EmpId
    else
      Query.ParamByName('NF_EMPRESA').AsInteger  := pEmpresa;
    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AlterarSelecaoNFCe(pValor: string);
var
  registro: TBookmark;
  ParametroAbertura: TParametro;
begin
  if not(DMNFCe.fdqryLISTA_NOTA_NFCE.Active) then
    Exit;
  registro := DMNFCe.fdqryLISTA_NOTA_NFCE.GetBookmark;
  DMNFCe.fdqryLISTA_NOTA_NFCE.DisableControls;
  try
    DMNFCe.fdqryLISTA_NOTA_NFCE.First;
    while not(DMNFCe.fdqryLISTA_NOTA_NFCE.Eof) do
    begin
      if (DMNFCe.fdqryLISTA_NOTA_NFCENF_SELECIONADO.AsString <> pValor) then
      begin
        DMNFCe.fdqryLISTA_NOTA_NFCE.Edit;
        DMNFCe.fdqryLISTA_NOTA_NFCENF_SELECIONADO.AsString := pValor;
      end;
      DMNFCe.fdqryLISTA_NOTA_NFCE.Next;
    end;
  finally
    if (registro <> nil) and (DMNFCe.fdqryLISTA_NOTA_NFCE.RecordCount > 0) then
    begin
      DMNFCe.fdqryLISTA_NOTA_NFCE.GotoBookmark(registro);
      DMNFCe.fdqryLISTA_NOTA_NFCE.FreeBookmark(registro);
    end;
    DMNFCe.fdqryLISTA_NOTA_NFCE.EnableControls;
  end;
end;

procedure ImprimirNFCeSelecionadas();
var
  AberturaNF: TParametro;
  vMensagemErro: string;
  vRegistro, vQtdeSel: Integer;
  vDestinatario: string;
begin
  vRegistro := 0;
  vQtdeSel := 0;

  // Verificar se Conponente esta Configurado
  UClassNotaFiscalEmitida.ConfigurarComponenteNFE('NFCE');

  vMensagemErro := EmptyStr;
  vRegistro := DMNFCe.fdqryLISTA_NOTA_NFCENF_ID.AsInteger;
  DMNFCe.fdqryLISTA_NOTA_NFCE.DisableControls;
  // Preencher NF-e
  try
    DMNFCe.fdqryLISTA_NOTA_NFCE.First;
    while not(DMNFCe.fdqryLISTA_NOTA_NFCE.Eof) do
    begin

      if (DMNFCe.fdqryLISTA_NOTA_NFCENF_SELECIONADO.AsString = 'S') then
      begin
        vQtdeSel := vQtdeSel + 1;

        if (DMNFCe.fdqryLISTA_NOTA_NFCENFE_CAMINHO_XML.AsString = EmptyStr) then
          vMensagemErro := 'NFC-e: ' + DMNFCe.fdqryLISTA_NOTA_NFCENF_NUMERO.AsString + ' não possui XML para Impressão';

        DMNotaFiscalEmitida.ACBrNFeDANFEFast.Cancelada := (DMNFCe.fdqryLISTA_NOTA_NFCENF_STATUS.AsString = 'C');

        DMNotaFiscalEmitida.ACBrNFeDANFEFast.ExibeCampoFatura := ((DMNFCe.fdqryLISTA_NOTA_NFCENOP_GERA_FINANCEIRO.AsString = 'S')
                                                                 and (DMNFCe.fdqryLISTA_NOTA_NFCENF_FINALIDADE.AsInteger = 1));

        try
          if (DMNFCe.fdqryLISTA_NOTA_NFCENFE_XML.AsString <> EmptyStr) then
            DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.LoadFromString(DMNFCe.fdqryLISTA_NOTA_NFCENFE_XML.AsString)
          else
            DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.LoadFromFile(TGlobal.GetInstance.EmpnCaminhoLOG + DMNFCe.fdqryLISTA_NOTA_NFCENFE_CAMINHO_XML.AsString)
        except
          on E: Exception do
            vMensagemErro := 'NFC-e: ' + DMNFCe.fdqryLISTA_NOTA_NFCENF_NUMERO.AsString + ' erro: ' + E.Message;
        end;
      end;

      DMNFCe.fdqryLISTA_NOTA_NFCE.Next;
    end;

    if (vQtdeSel = 0) then
      vMensagemErro := 'Nenhuma NFC-e foi selecionado para imprimir - VERIFIQUE!';

    if (vMensagemErro <> EmptyStr) then
      MessageDlg(vMensagemErro, mtWarning, [mbOk], 0);

    DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Imprimir;
  finally
    if (vRegistro > 0) then
      DMNFCe.fdqryLISTA_NOTA_NFCE.Locate('NF_ID', vRegistro);
    DMNFCe.fdqryLISTA_NOTA_NFCE.EnableControls;
    DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Clear;
  end;
end;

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
    TGlobal.GetInstance.EmpNFCeSerie := vSerieNFCe;

    UClassNotaFiscalEmitida.CarregarConfiguracaoBalanca();
  finally
    FreeAndNil(vArquivoINI);
  end;
end;

procedure AbrirQueryConfigNFCe(pNFCe: Integer);
begin
  DMNFCe.fdqryTB_NFCe.Close;
  DMNFCe.fdqryTB_NFCe.ParamByName('ecf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNFCe.fdqryTB_NFCe.ParamByName('ecf_id').AsInteger := pNFCe;
  DMNFCe.fdqryTB_NFCe.Open();
end;

procedure FecharQueryConfigNFCe();
begin
  DMNFCe.fdqryTB_NFCe.Close;
end;

procedure CarregarConfiguracaoBalanca();
begin
  {Se houver conexão aberta, Fecha a conexão}
  if (DMNotaFiscalEmitida.ECFBuscaPeso.Ativo) then
    DMNotaFiscalEmitida.ECFBuscaPeso.Desativar;
  {Configura porta de comunicação}
  if (DMNFCe.fdqryTB_NFCeECF_BAL_MODELO.AsInteger > 0) then
  begin
    DMNotaFiscalEmitida.ECFBuscaPeso.Modelo           := TACBrBALModelo(DMNFCe.fdqryTB_NFCeECF_BAL_MODELO.AsInteger);
    DMNotaFiscalEmitida.ECFBuscaPeso.Device.Data      := DMNFCe.fdqryTB_NFCeECF_BAL_DATA.AsInteger;
    DMNotaFiscalEmitida.ECFBuscaPeso.Device.Baud      := DMNFCe.fdqryTB_NFCeECF_BAL_VELOCIDADE.AsInteger;
    DMNotaFiscalEmitida.ECFBuscaPeso.Device.Porta     := DMNFCe.fdqryTB_NFCeECF_BAL_PORTA.AsString;
    DMNotaFiscalEmitida.ECFBuscaPeso.MonitorarBalanca := (DMNFCe.fdqryTB_NFCeECF_BAL_MONITORAR.AsString = 'S');
  end;
end;

procedure EnviarXMLContabilidade();
var
  AberturaNF: TParametro;
  vMensagemErro: string;
  vRegistro, vQtdeSel: Integer;
  vDestinatario: string;
begin
  vRegistro := 0;
  vQtdeSel := 0;

  // Verificar se Conponente esta Configurado
  if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNF_MODELO.AsString <> '65') then
    UClassNotaFiscalEmitida.ConfigurarComponenteNFE
  else
     UClassNotaFiscalEmitida.ConfigurarComponenteNFE('NFCE');

  vMensagemErro := EmptyStr;
  vRegistro := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNF_ID.AsInteger;
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.DisableControls;
  // Preencher NF-e
  try
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.First;
    while not(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.Eof) do
    begin

      if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNF_SELECIONADO.AsString = 'S') then
      begin
        vQtdeSel := vQtdeSel + 1;

        if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNFE_CAMINHO_XML.AsString = EmptyStr) then
        begin
          if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNFE_XML.AsString <> EmptyStr) then
            DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.LoadFromString(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNFE_XML.AsString)
          else
            DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.LoadFromFile(TGlobal.GetInstance.EmpnCaminhoLOG + DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNFE_CAMINHO_XML.AsString)
        end;

        DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.Next;
      end;

      if (vQtdeSel = 0) then
      begin
        if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNF_MODELO.AsString <> '65') then
          vMensagemErro := 'Nenhuma Nota Fiscal foi selecionado para imprimir - VERIFIQUE!'
        else
          vMensagemErro := 'Nenhuma NFC-e foi selecionado para imprimir - VERIFIQUE!';
      end;

      if (vMensagemErro <> EmptyStr) then
        MessageDlg(vMensagemErro, mtWarning, [mbOk], 0);
    end;
  finally
    if (vRegistro > 0) then
      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.Locate('NF_ID', vRegistro);
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.EnableControls;
    DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Clear;
  end;
end;

Function VerificaSeProdutoFracionado(pNFCe: Integer; pUnidade: string): Integer;
var
  Query: TFDQuery;
begin
  //Busco o código do produto
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida;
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
    Query.ParamByName('unf_ecf').AsInteger     := pNFCe;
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

function AtualizarNCM(): Boolean;
var

  vProduto: TProduto;

begin

  Result := False;

  try
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.First;

    while not(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.Eof) do

    begin

      if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNCM_STATUS.AsString <> 'A') then

      begin

        vProduto := UClassProduto.RetornarDadosProduto(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_PRODUTO.AsInteger);


        if (vProduto.PrdNCMStatus = 'A') then

        begin

          DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.Edit;

            DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_NCM.AsString := vProduto.PrdNCM;
          DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.Post;

          Result := True;

        end;

      end;

      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.Next;

    end;

  finally
    FreeAndNil(vProduto);
  end;

end;

function AtualizarNCMGeral(pDataInicial, pDataFinal, pSaidaInicial, pSaidaFinal: TDate): Boolean;
var

  Query, QueryEdit: TFDQuery;

  vProduto: TProduto;

  vHintNFe: THintWindow;
  vCsosn, vCfop: string;
  vAbertura: TParametro;
begin

  //Busco o código do produto

  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                       ');
    Query.SQL.Add('    tb_nota_fiscal_item.nfi_produto,                          ');
    Query.SQL.Add('    tb_nota_fiscal_item.nfi_nota_fiscal,                      ');
    Query.SQL.Add('    tb_nota_fiscal_item.nfi_sequencia,                        ');
    Query.SQL.Add('    tb_nota_fiscal_item.nfi_ncm,                              ');
    Query.SQL.Add('    tb_nota_fiscal_item.nfi_icms_csosn,                       ');
    Query.SQL.Add('    tb_nota_fiscal_item.nfi_cfop,                             ');
    Query.SQL.Add('    tb_ncm.ncm_status                                         ');
    Query.SQL.Add(' from tb_nota_fiscal_item                                     ');
    Query.SQL.Add('    left outer join tb_nota_fiscal on (tb_nota_fiscal_item.nfi_empresa = tb_nota_fiscal.nf_empresa) and (tb_nota_fiscal_item.nfi_nota_fiscal = tb_nota_fiscal.nf_id) ');
    Query.SQL.Add('    left outer join tb_produto on (tb_nota_fiscal_item.nfi_empresa = tb_produto.prd_empresa) and (tb_nota_fiscal_item.nfi_produto = tb_produto.prd_id) ');
    Query.SQL.Add('    left outer join tb_ncm on (tb_nota_fiscal_item.nfi_ncm = tb_ncm.ncm_codigo) ');
    Query.SQL.Add(' where                                                        ');
    Query.SQL.Add('   (                                                          ');
    Query.SQL.Add('      (tb_nota_fiscal_item.nfi_empresa = :nfi_empresa)        ');
    Query.SQL.Add('   and                                                        ');
    Query.SQL.Add('      (tb_nota_fiscal.nf_modelo = ''65'')                     ');
    Query.SQL.Add('   and                                                        ');
    Query.SQL.Add('      ((tb_nota_fiscal.nf_status = ''D'')                     ');
    Query.SQL.Add('   or                                                         ');
    Query.SQL.Add('      (tb_nota_fiscal.nf_status = ''G'')                      ');
    Query.SQL.Add('   or                                                         ');
    Query.SQL.Add('      (tb_nota_fiscal.nf_status = ''A'')                      ');
    Query.SQL.Add('   or                                                         ');
    Query.SQL.Add('      (tb_nota_fiscal.nf_status = ''P'')                      ');
    Query.SQL.Add('   or                                                         ');
    Query.SQL.Add('      (tb_nota_fiscal.nf_status = ''V''))                     ');

    if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial)) then
      Query.SQL.Add(' and (tb_nota_fiscal.nf_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );

    if ((pSaidaInicial  > 0) and (pSaidaFinal >= pSaidaInicial)) then
      Query.SQL.Add(' and (tb_nota_fiscal.nf_data_saida between ' + TGlobal.GetInstance.DataSQL(pSaidaInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pSaidaFinal) + ')' );

    Query.SQL.Add('   )                                                          ');
    Query.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      Query.First;
      while not(Query.Eof) do

      begin

        try


          vHintNFe := TGlobal.GetInstance.MensagemAviso('ATUALIZANDO NFC-E: ' + Query.FieldByName('nfi_nota_fiscal').AsString +

                                                        Space(5) +

                                                        'PRODUTO: ' + Query.FieldByName('nfi_produto').AsString, 10);


//          vProduto := UClassProduto.RetornarDadosProduto(Query.FieldByName('nfi_produto').AsInteger);

//

//          if ((TGlobal.GetInstance.EmpCrt = 1) or (TGlobal.GetInstance.EmpCrt = 4)) then

//          begin

//            if (vProduto.PrdProdTributo.PrdtIcmsCsosn = '500') then

//            begin

//              vCsosn := '500';
//              vCfop := '5405';
//            end

//            else

//            begin

//              vCsosn := '102';

//              vCfop := '5102';
//            end;
//          end;

//

//          try

//            QueryEdit := TFDQuery.Create(nil);

//            QueryEdit.Connection := DMBase.fdconBase;

//            QueryEdit.Transaction := DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida;
//            QueryEdit.Close;
//            QueryEdit.SQL.Clear;
//            QueryEdit.SQL.Add(' update TB_NOTA_FISCAL_ITEM               ');

//            QueryEdit.SQL.Add(' set NFI_NCM = :NFI_NCM,                  ');
//            QueryEdit.SQL.Add('     NFI_CEST = :NFI_CEST                 ');
//
//            if ((TGlobal.GetInstance.EmpCrt = 1) or (TGlobal.GetInstance.EmpCrt = 4)) then
//            begin
//              QueryEdit.SQL.Add('    ,NFI_ICMS_CSOSN = :NFI_ICMS_CSOSN,    ');
//              QueryEdit.SQL.Add('     NFI_ICMS_BC = 0,                     ');
//              QueryEdit.SQL.Add('     NFI_ICMS_VALOR = 0,                  ');
//              QueryEdit.SQL.Add('     NFI_ICMS_ALIQ = 0,                   ');
//              QueryEdit.SQL.Add('     NFI_CFOP = :NFI_CFOP                 ');
//              QueryEdit.ParamByName('NFI_ICMS_CSOSN').AsString  := vCsosn;
//              QueryEdit.ParamByName('NFI_CFOP').AsString  := vCfop;
//            end;
//
//            QueryEdit.SQL.Add(' where (NFI_EMPRESA = :NFI_EMPRESA) and   ');
//            QueryEdit.SQL.Add('       (NFI_NOTA_FISCAL  = :NFI_NOTA) and ');
//            QueryEdit.SQL.Add('       (NFI_SEQUENCIA = :NFI_SEQUENCIA)   ');
//            QueryEdit.ParamByName('NFI_EMPRESA').AsInteger  := TGlobal.GetInstance.EmpId;
//            QueryEdit.ParamByName('NFI_NOTA').AsInteger  := Query.FieldByName('nfi_nota_fiscal').AsInteger;
//            QueryEdit.ParamByName('NFI_SEQUENCIA').AsInteger  := Query.FieldByName('nfi_sequencia').AsInteger;
//            QueryEdit.ParamByName('NFI_NCM').AsString  := vProduto.PrdNCM;
//            QueryEdit.ParamByName('NFI_CEST').AsString  := vProduto.PrdProdTributo.PrdtCest;
//            QueryEdit.ExecSQL;
//          finally
//            FreeAndNil(QueryEdit);
//            FreeAndNil(vProduto);
//          end;


          vAbertura.pInteger01 := Query.FieldByName('nfi_nota_fiscal').AsInteger;
          vAbertura.pInteger02 := Query.FieldByName('nfi_sequencia').AsInteger;

          UClassNotaFiscalEmitida.IniciarCadastro('A', vAbertura);
            UClassNotaFiscalEmitida.IniciarCadastroItem('A', vAbertura);
              // Carregar Tributação do produto
              vProduto := UClassProduto.RetornarDadosProduto(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO.AsInteger);
              try
                UClassNotaFiscalEmitida.CarregarTributacao('A', vProduto);

              finally
                FreeAndNil(vProduto);
              end;
            UClassNotaFiscalEmitida.FinalizarCadastroItem('CON', 'A');
          UClassNotaFiscalEmitida.FinalizarCadastro('CON', 'A');


          Result := True;


        finally

          FreeAndNil(vHintNFe);
        end;


        Query.Next;

      end;

    end;
    Query.Close;

    if ((TGlobal.GetInstance.EmpCrt = 1) or (TGlobal.GetInstance.EmpCrt = 4)) then
    begin
      Query.SQL.Clear;
      Query.SQL.Add(' update TB_NOTA_FISCAL                                        ');
      Query.SQL.Add(' set                                                          ');
      Query.SQL.Add('     NF_VALOR_BC_ICMS = 0,                                    ');
      Query.SQL.Add('     NF_VALOR_ICMS = 0                                        ');
      Query.SQL.Add(' where                                                        ');
      Query.SQL.Add('   (                                                          ');
      Query.SQL.Add('      (TB_NOTA_FISCAL.NF_EMPRESA = :nf_empresa)               ');
      Query.SQL.Add('   and                                                        ');
      Query.SQL.Add('      (TB_NOTA_FISCAL.NF_MODELO = ''65'')                     ');
      Query.SQL.Add('   and                                                        ');
      Query.SQL.Add('      ((TB_NOTA_FISCAL.NF_STATUS = ''D'')                     ');
      Query.SQL.Add('   or                                                         ');
      Query.SQL.Add('      (TB_NOTA_FISCAL.NF_STATUS = ''G'')                      ');
      Query.SQL.Add('   or                                                         ');
      Query.SQL.Add('      (TB_NOTA_FISCAL.NF_STATUS = ''A'')                      ');
      Query.SQL.Add('   or                                                         ');
      Query.SQL.Add('      (TB_NOTA_FISCAL.NF_STATUS = ''P'')                      ');
      Query.SQL.Add('   or                                                         ');
      Query.SQL.Add('      (TB_NOTA_FISCAL.NF_STATUS = ''V''))                     ');
      Query.SQL.Add('   )                                                          ');
      Query.ParamByName('nf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
      Query.ExecSQL;
    end;
  finally
    FreeAndNil(Query);
  end;
end;


procedure AbrirQueryListaXMLContador;
begin
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.Close;
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.ParamByName('nf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.ParamByName('nf_dt_emissao').AsDate := getDate;
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.Open();
end;

procedure FecharQueryListaXMLContador;
begin
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.Close;
  if (DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active) then
    DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Commit;
end;

procedure AtualizasQtdeAlterada(pProduto, pSequencia, pOrigem: Integer; pQtde: Currency);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update tb_produto_movimento_nf                                                                                                                    ');
    Query.SQL.Add(' set tb_produto_movimento_nf.pmnf_quantidade = :pmnf_quantidade,                                                                                   ');
    Query.SQL.Add('     tb_produto_movimento_nf.pmnf_custo = round((tb_produto_movimento_nf.pmnf_custo_un * cast(:pmnf_quantidade as numeric(15,4))), 4),             ');
    Query.SQL.Add('     tb_produto_movimento_nf.pmnf_custo_dia_total = round((tb_produto_movimento_nf.pmnf_custo_dia * cast(:pmnf_quantidade as numeric(15,4))), 4)   ');
    Query.SQL.Add(' where (tb_produto_movimento_nf.pmnf_empresa = :pmnf_empresa) and                                                                                  ');
    Query.SQL.Add('       (tb_produto_movimento_nf.pmnf_produto = :pmnf_produto) and                                                                                  ');
    Query.SQL.Add('       (tb_produto_movimento_nf.pmnf_origem_item = :pmnf_origem_item) and                                                                          ');
    Query.SQL.Add('       (tb_produto_movimento_nf.pmnf_origem_movimento = ''NFC-E'') and                                                                             ');
    Query.SQL.Add('       (tb_produto_movimento_nf.pmnf_origem_numero = :pmnf_origem_numero)                                                                          ');

    Query.ParamByName('pmnf_empresa').AsInteger  := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pmnf_produto').AsInteger  := pProduto;
    Query.ParamByName('pmnf_origem_item').AsInteger  := pSequencia;
    Query.ParamByName('pmnf_origem_numero').AsInteger  := pOrigem;
    Query.ParamByName('pmnf_quantidade').AsCurrency  := pQtde;

    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

// Finalizar NFC-e
// Financeiro
procedure AbrirQueryPesquisaClienteNFCe();
begin
  DMNFCe.fdqryPESQUISA_CLIENTE.Close;
  DMNFCe.fdqryPESQUISA_CLIENTE.ParamByName('cli_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNFCe.fdqryPESQUISA_CLIENTE.Open();
end;

procedure FecharQueryPesquisaClienteNFCe();
begin
  DMNFCe.fdqryPESQUISA_CLIENTE.Close;
end;

procedure AbrirQueryListaRecebidosNFCe(pNFCe: integer);
begin
  DMNFCe.fdqryLISTA_NOTA_NFCE_PG.Close;
  DMNFCe.fdqryLISTA_NOTA_NFCE_PG.ParamByName('nfpg_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNFCe.fdqryLISTA_NOTA_NFCE_PG.ParamByName('nfpg_nota_fiscal').AsInteger := pNFCe;
  DMNFCe.fdqryLISTA_NOTA_NFCE_PG.Open();
end;

procedure FecharQueryListaRecebidosNFCe();
begin
  DMNFCe.fdqryLISTA_NOTA_NFCE_PG.Close;
end;

procedure AbrirListaFormaPagtoNFCe();
begin
  DMNFCe.fdqryLISTA_FORMA_PGTO.Close;
  DMNFCe.fdqryLISTA_FORMA_PGTO.ParamByName('fpg_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNFCe.fdqryLISTA_FORMA_PGTO.Open;
end;

function RetornarValorAplicarDescNFCe(pNFCe: Integer): Currency;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select coalesce(sum(tb_nota_fiscal_item.nfi_valor_total), 0) as valor_total                 ');
    Query.SQL.Add(' from tb_nota_fiscal_item                                                                    ');
    Query.SQL.Add('    left outer join tb_produto on (tb_nota_fiscal_item.nfi_empresa = tb_produto.prd_empresa) ');
    Query.SQL.Add('                              and (tb_nota_fiscal_item.nfi_produto = tb_produto.prd_id)      ');
    Query.SQL.Add(' where                                                                                       ');
    Query.SQL.Add('       (tb_nota_fiscal_item.nfi_empresa = :nfi_empresa)                                      ');
    Query.SQL.Add('    and                                                                                      ');
    Query.SQL.Add('       (tb_nota_fiscal_item.nfi_nota_fiscal = :nfi_nota_fiscal)                              ');
    Query.SQL.Add('    and                                                                                      ');
    Query.SQL.Add('    (                                                                                        ');
    Query.SQL.Add('       (tb_nota_fiscal_item.nfi_status = ''A'')                                              ');

    // PREÇO ALTERADO TB APLICA DESCONTO
    Query.SQL.Add('      or (tb_nota_fiscal_item.nfi_status = ''L'')                                            ');

    // Pode dar desconto nos produtos que estão marcado pra não aplicar
    // alteração para Beto ABC 02/03/2021
    if (DMNFCe.fdqryTB_nfceECF_DESCONTO_NFCE.AsString = 'S') then
      Query.SQL.Add('      or (tb_nota_fiscal_item.nfi_status = ''N'')                                            ');

    Query.SQL.Add('    )                                                                                        ');
    Query.ParamByName('nfi_empresa').AsInteger   := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nfi_nota_fiscal').AsInteger := pNFCe;
    Query.Open;
    Result :=  TGlobal.GetInstance.Arredondar(Query.FieldByName('valor_total').AsCurrency, 2);
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AcrescimoDescontoNFCe(pAcresDesc, pIndicador: string; pValor: Currency);
var
  vValor: Currency;
begin
  // Toda vez antes de Calcular Desconto e acrescimodeve calcular primeiro com ZERO para zerar os descontos
  vValor := 0;
  UClassNotaFiscalEmitida.RateiaDescontoItemNFCe(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger, 0);
  UClassNotaFiscalEmitida.RateiaAcrescimoItemNFCe(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger, 0);
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.Refresh;
  UClassNotaFiscalEmitida.CalcularValorNotaFiscal('I');

  if (pAcresDesc = 'A') then
  begin
    UClassNotaFiscalEmitida.CalcularAcrescimoTotalNFCe(pIndicador, pValor);
  end
  else
  if (pAcresDesc = 'D') then
  begin
    if (pIndicador = '%') then
      vValor := TGlobal.GetInstance.Arredondar((UClassNotaFiscalEmitida.RetornarValorAplicarDescNFCe(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger) * pValor / 100), 2)
    else
      vValor := TGlobal.GetInstance.Arredondar(pValor, 2);

    UClassNotaFiscalEmitida.CalcularDescontoTotalNFCe(pIndicador, pValor);
  end;

  UClassNotaFiscalEmitida.CalcularValorNotaFiscal('I');
end;

procedure IncluirRecebimentosNFCe(pEspecie, pFormaNFCe, pFormaPgto: string; pValor, pValorDcto: Currency);
begin
  UClassNotaFiscalEmitida.AbrirQueryListaRecebidosNFCe(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger);

  if (DMNFCe.fdqryLISTA_NOTA_NFCE_PG.Locate('nfpg_especie_moeda', pEspecie)) then
  begin
    DMNFCe.fdqryLISTA_NOTA_NFCE_PG.Edit;
    DMNFCe.fdqryLISTA_NOTA_NFCE_PGNFPG_VALOR_PGTO.AsCurrency := DMNFCe.fdqryLISTA_NOTA_NFCE_PGNFPG_VALOR_PGTO.AsCurrency +
                                                                TGlobal.GetInstance.Arredondar(pValor, 2);

    DMNFCe.fdqryLISTA_NOTA_NFCE_PGNFPG_VALOR_DCTO.AsCurrency := DMNFCe.fdqryLISTA_NOTA_NFCE_PGNFPG_VALOR_DCTO.AsCurrency +
                                                                TGlobal.GetInstance.Arredondar(pValorDcto, 2);
  end
  else
  begin
    DMNFCe.fdqryLISTA_NOTA_NFCE_PG.Insert;
    DMNFCe.fdqryLISTA_NOTA_NFCE_PGNFPG_EMPRESA.AsInteger          := TGlobal.GetInstance.EmpId;
    DMNFCe.fdqryLISTA_NOTA_NFCE_PGNFPG_NOTA_FISCAL.AsInteger      := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
    DMNFCe.fdqryLISTA_NOTA_NFCE_PGNFPG_SEQ_PGTO.AsInteger         := UClassNotaFiscalEmitida.ProximaOrdemPgtoNFCe(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger);
    DMNFCe.fdqryLISTA_NOTA_NFCE_PGNFPG_FORMA_PGTO.AsInteger       := DMNFCe.fdqryLISTA_FORMA_PGTOFPG_ID.AsInteger;
    DMNFCe.fdqryLISTA_NOTA_NFCE_PGNFPG_ESPECIE_MOEDA.AsString     := pEspecie;
    DMNFCe.fdqryLISTA_NOTA_NFCE_PGNFPG_ESPECIE_MOEDA_NFE.AsString := pFormaNFCe;
    DMNFCe.fdqryLISTA_NOTA_NFCE_PGNFPG_VALOR_PGTO.AsCurrency      := TGlobal.GetInstance.Arredondar(pValor, 2);
    DMNFCe.fdqryLISTA_NOTA_NFCE_PGNFPG_VALOR_DCTO.AsCurrency      := TGlobal.GetInstance.Arredondar(pValorDcto, 2);
  end;
   // 5 - Aplicar um commit não cíclico
  DMNFCe.fdqryLISTA_NOTA_NFCE_PG.Post;
  if (DMNFCe.fdtrnsNFCe.Active) then
    DMNFCe.fdtrnsNFCe.CommitRetaining;
end;

function ProximaOrdemPgtoNFCe(pNFCe: Integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select coalesce(max(tb_nota_fiscal_pgto.nfpg_seq_pgto), 0) + 1 sequencial   ');
    Query.SQL.Add(' from tb_nota_fiscal_pgto                                                    ');
    Query.SQL.Add(' where                                                                       ');
    Query.SQL.Add('  (tb_nota_fiscal_pgto.nfpg_empresa   = :nfpg_empresa) and                   ');
    Query.SQL.Add('  (tb_nota_fiscal_pgto.nfpg_nota_fiscal = :nfpg_nota_fiscal)                 ');
    Query.ParamByName('nfpg_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nfpg_nota_fiscal').AsInteger := pNFCe;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

procedure OnCalcFieldsNFCe();
var
  registro, RegistroCheque: TBookmark;
begin
  if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.Active) then
  begin
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_BC_ICMS.asFloat := 0.0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_ICMS.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_ICMS_DESON.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_BC_ST.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_ST.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_TOTAL_PRODUTOS.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_BC_IPI.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_IPI.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_BC_II.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_II.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_PIS.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_COFINS.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_TOTAL_DESC.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_TOTAL_ACREC.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_SEGURO.AsCurrency := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_FRETE.AsCurrency  := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_TOTAL_NOTA.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_PESO_BRUTO.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_PESO_LIQUIDO.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_METRAGEM_CUBICA.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_CRED_ICMS.AsFloat := 0;

    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_FCP.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_FCP_ICMS.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_FCP_ST.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_FCP_ST_RET.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_ICMS_UF_ORIGEM.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_ICMS_UF_DEST.AsFloat := 0;

    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_DESC_RAT.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_ACRES_RAT.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_TOTAL_DESCONTO.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_TOTAL_ACRESC.AsFloat := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_NR_ITENS.AsInteger := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VOLUMES.AsInteger := 0;

    registro := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.GetBookmark;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.DisableControls;
    try
      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.First;
      while not(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.Eof) do
      begin
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_BC_ICMS.AsFloat := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_BC_ICMS.AsFloat +
                                                  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_BC.AsFloat;

        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_ICMS.AsFloat := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_ICMS.AsFloat +
                                                  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_VALOR.AsFloat;

        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_ICMS_DESON.AsFloat := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_ICMS_DESON.AsFloat +
                                                  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_DESON_VALOR.AsFloat;

        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_FCP.AsFloat := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_FCP.AsFloat +
                                                  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_VALOR.AsFloat;

        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_ICMS_UF_ORIGEM.AsFloat := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_ICMS_UF_ORIGEM.AsFloat +
                                                  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_UF_ORIGEM.AsFloat;

        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_ICMS_UF_DEST.AsFloat := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_ICMS_UF_DEST.AsFloat +
                                                  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_UF_DEST.AsFloat;

        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_BC_ST.AsFloat := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_BC_ST.AsFloat +
                                                  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ST_BC.AsFloat;

        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_ST.AsFloat := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_ST.AsFloat +
                                                  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ST_VALOR.AsFloat;

        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_TOTAL_PRODUTOS.AsFloat := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_TOTAL_PRODUTOS.AsFloat +
                                                  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_SUB_TOTAL.AsFloat;

        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_FCP_ICMS.AsFloat := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_FCP_ICMS.AsFloat +
                                                  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_ICMS_VALOR.AsFloat;

        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_FCP_ST.AsFloat := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_FCP_ST.AsFloat +
                                                  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_ST_VALOR.AsFloat;

        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_FCP_ST_RET.AsFloat := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_FCP_ST_RET.AsFloat +
                                                  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_VALOR.AsFloat;

        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_BC_IPI.AsFloat := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_BC_IPI.AsFloat +
                                                  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_IPI_BC.AsFloat;

        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_IPI.AsFloat := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_IPI.AsFloat +
                                                  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_IPI_VALOR.AsFloat;

        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_PIS.AsFloat := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_PIS.AsFloat +
                                                  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_PIS_VALOR.AsFloat;

        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_BC_II.AsFloat := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_BC_II.AsFloat +
                                                  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_BC_II.AsFloat;

        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_II.AsFloat := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_II.AsFloat +
                                                  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_II.AsFloat;

        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_COFINS.AsFloat := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_COFINS.AsFloat +
                                                  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_CONFINS_VALOR.AsFloat;

//        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_TOTAL_DESC.AsFloat := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_TOTAL_DESC.AsFloat +
//                                                  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_DESCONTO.AsFloat;
//
//        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_TOTAL_ACREC.AsFloat := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_TOTAL_ACREC.AsFloat
//                                                   + DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_DESPESAS.AsFloat;

        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_DESC_RAT.AsFloat := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_DESC_RAT.AsFloat
                                                      + DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_DESCONTO_RATEADO.AsFloat;

        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_TOTAL_DESC.AsFloat := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_TOTAL_DESC.AsFloat
                                                      + (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_DESCONTO_RATEADO.AsFloat
                                                      + DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_DESCONTO.AsFloat);

        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_ACRES_RAT.AsFloat := (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_ACRES_RAT.AsFloat
                                                        + DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_DESPESAS_RATEADO.AsFloat);

        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_TOTAL_ACREC.AsFloat := TGlobal.GetInstance.Arredondar(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_TOTAL_ACREC.AsFloat
                                                      + (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_DESPESAS_RATEADO.AsFloat
                                                      + DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_DESPESAS.AsFloat), 2);

        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_SEGURO.AsCurrency := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_SEGURO.AsCurrency
                                                   + DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_SEGURO.AsCurrency;

        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_FRETE.AsCurrency := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_FRETE.AsCurrency
                                                   + DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_FRETE.AsCurrency;

        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_TOTAL_NOTA.AsFloat := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_TOTAL_NOTA.AsFloat +
                                                  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_TOTAL.AsFloat;

        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_CRED_ICMS.AsFloat := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_CRED_ICMS.AsFloat +
                                                  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_CRED_VALOR.AsFloat;

        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_PESO_BRUTO.AsFloat := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_PESO_BRUTO.AsFloat +
                                                  (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_PESO_BRUTO.AsFloat * DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_QUANTIDADE.AsFloat);

        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_PESO_LIQUIDO.AsFloat := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_PESO_LIQUIDO.AsFloat +
                                                  (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_PESO_LIQUIDO.AsFloat * DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_QUANTIDADE.AsFloat);

        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_METRAGEM_CUBICA.AsFloat := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_METRAGEM_CUBICA.AsFloat +
                                                  (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_METRAGEM_CUBICA.AsFloat * DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_QUANTIDADE.AsFloat);

        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_NR_ITENS.AsInteger := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_NR_ITENS.AsInteger + 1;

        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VOLUMES.AsInteger := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VOLUMES.AsInteger + 1;

        DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.Next;
      end;
    finally
      if (Registro <> nil) and (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.RecordCount > 0) then
      begin
        DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.GotoBookmark(Registro);
        DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.FreeBookmark(Registro);
      end;
      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.EnableControls;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_TOTAL_NOTA.AsFloat := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_TOTAL_NOTA.AsFloat;
    end;
  end;

  // Financeiro
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_TOTAL_RECEBIDO.AsFloat := 0;

  // Cheques Recebidos
  if (DMNotaFiscalEmitida.fdqryLISTA_CHEQUE_RECEBIDO.Active) then
  begin
    registro := DMNotaFiscalEmitida.fdqryLISTA_CHEQUE_RECEBIDO.GetBookmark;
    DMNotaFiscalEmitida.fdqryLISTA_CHEQUE_RECEBIDO.DisableControls;
    DMNotaFiscalEmitida.fdqryLISTA_CHEQUE_RECEBIDO.First;
    while not(DMNotaFiscalEmitida.fdqryLISTA_CHEQUE_RECEBIDO.Eof) do
    begin
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_RECEBIDO_CHEQUE.AsFloat := (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_RECEBIDO_CHEQUE.AsFloat
                                                              + DMNotaFiscalEmitida.fdqryLISTA_CHEQUE_RECEBIDOCHR_VALOR_CHEQUE.AsFloat);

      DMNotaFiscalEmitida.fdqryLISTA_CHEQUE_RECEBIDO.Next;
    end;
    DMNotaFiscalEmitida.fdqryLISTA_CHEQUE_RECEBIDO.EnableControls;
    if (Registro <> nil) and (DMNotaFiscalEmitida.fdqryLISTA_CHEQUE_RECEBIDO.RecordCount > 0) then
    begin
      DMNotaFiscalEmitida.fdqryLISTA_CHEQUE_RECEBIDO.GotoBookmark(Registro);
      DMNotaFiscalEmitida.fdqryLISTA_CHEQUE_RECEBIDO.FreeBookmark(Registro);
    end;
  end;

  // Recebidos
  if (DMNFCe.fdqryLISTA_NOTA_NFCE_PG.Active) then
  begin
    registro := DMNFCe.fdqryLISTA_NOTA_NFCE_PG.GetBookmark;
    DMNFCe.fdqryLISTA_NOTA_NFCE_PG.DisableControls;
    DMNFCe.fdqryLISTA_NOTA_NFCE_PG.First;
    while not(DMNFCe.fdqryLISTA_NOTA_NFCE_PG.Eof) do
    begin
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_TOTAL_RECEBIDO.AsFloat := (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_TOTAL_RECEBIDO.AsFloat +
                                                                                 DMNFCe.fdqryLISTA_NOTA_NFCE_PGNFPG_VALOR_PGTO.AsFloat);

      DMNFCe.fdqryLISTA_NOTA_NFCE_PG.Next;
    end;
    DMNFCe.fdqryLISTA_NOTA_NFCE_PG.EnableControls;
    if (Registro <> nil) and (DMNFCe.fdqryLISTA_NOTA_NFCE_PG.RecordCount > 0) then
    begin
      DMNFCe.fdqryLISTA_NOTA_NFCE_PG.GotoBookmark(Registro);
      DMNFCe.fdqryLISTA_NOTA_NFCE_PG.FreeBookmark(Registro);
    end;

    // Total Recebido
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_TOTAL_RECEBIDO.AsFloat := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_TOTAL_RECEBIDO.AsFloat;
    // Valor a Receber à Prazo
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_FALTA.AsFloat := (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_TOTAL_NOTA.AsFloat
                                                                    - DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_TOTAL_RECEBIDO.AsFloat);
  end;
end;

procedure GerarFinanceiroNFCe(pPercComissao: Currency);
var
  objRecebimento: TRecebimento;
  objRecebimentoItem: TRecebimentoItem;
  Query: TFDQuery;
  vValorTotal, vValorRecebimento, vValorComissao : Currency;
  vEspecieMoeda: String;
  Registro: TBookmark;
begin
  // Se valor pago maior ou igual Valor total, pula esse blo e vai para finalizar cupom
  vValorTotal := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsCurrency -
                 DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_RECEBER_APRAZO.AsCurrency;

  vValorcomissao := TGlobal.GetInstance.Arredondar(((vValorTotal * pPercComissao) / 100), 2);
  if not(vValorTotal > 0) then
    Exit;
  objRecebimento := TRecebimento.Create;
  try
    objRecebimento.RecTipo          := 'DP';
    objRecebimento.RecStatus        := 'AB';
    objRecebimento.RecCliente       := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger;
    objRecebimento.RecDtEmissao     := getDate;
    objRecebimento.RecDtVencimento  := getDate; // Verificar Vencimento
    objRecebimento.RecDtLancamento  := getNow();
    objRecebimento.RecDocumento     := 'N' + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsString + '-E';
    objRecebimento.RecValor         := vValorTotal;
    objRecebimento.RecPercComissao  := pPercComissao;
    objRecebimento.RecValorComissao := vValorComissao;
    objRecebimento.RecVendedor      := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VENDEDOR.AsInteger;
    objRecebimento.RecAberto        := 'S';
    objRecebimento.RecUsuario       := TGlobal.GetInstance.UsuId;
    objRecebimento.RecOrigem        := 'NF.EMIT';
    objRecebimento.RecIdOrigem      := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
    objRecebimento.RecObservacao    := 'INCLUSÃO DO RECEBIMENTO PELA NFC-E NUMERO: ' + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsString;
    objRecebimento.RecSistema       := 'S';
    objRecebimento.RecPagoCartao    := 'N';
    objRecebimento.RecVendedor      := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VENDEDOR.AsInteger;
    UClassRecebimento.IncluirRecebimento(objRecebimento, DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida);
  finally
    FreeAndNil(objRecebimento);
  end;

  DMNFCe.fdqryLISTA_NOTA_NFCE_PG.DisableControls;
  Query := TFDQuery.Create(nil);
  try
    // Buscar ID do Recebimento que será baixado
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida;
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
    Query.ParamByName('rec_origem').AsString := 'NF.EMIT';
    Query.ParamByName('rec_id_origem').AsInteger := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
    Query.ParamByName('rec_sistema').AsString := 'S';
    Query.Open();
    DMNFCe.fdqryLISTA_NOTA_NFCE_PG.First;
    while not(DMNFCe.fdqryLISTA_NOTA_NFCE_PG.Eof) do
    begin
      if (DMNFCe.fdqryLISTA_NOTA_NFCE_PGNFPG_ESPECIE_MOEDA.AsString = 'PZ')  then
      begin
        DMNFCe.fdqryLISTA_NOTA_NFCE_PG.Next;
        Continue;
      end;

      vValorRecebimento := (DMNFCe.fdqryLISTA_NOTA_NFCE_PGNFPG_VALOR_DCTO.AsCurrency);

      if (DMNFCe.fdqryLISTA_NOTA_NFCE_PGNFPG_ESPECIE_MOEDA.AsString = 'CD') then
        vEspecieMoeda := 'CC'
      else
        vEspecieMoeda := DMNFCe.fdqryLISTA_NOTA_NFCE_PGNFPG_ESPECIE_MOEDA.AsString;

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
          objRecebimentoItem.RitOrigemMovimento := 'NF.EMIT';
          objRecebimentoItem.RitOrigemNumero    := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
          objRecebimentoItem.RitUsuario         := TGlobal.GetInstance.UsuId;
          objRecebimentoItem.RitEspecieMoeda    := vEspecieMoeda;
          UClassRecebimento.LancarBaixaRecebimento(objRecebimentoItem, DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida);
        end
        else
          raise Exception.Create('Erro ao lançar Entrada do Recebimento.');
      finally
        FreeAndNil(objRecebimentoItem);
      end;
      DMNFCe.fdqryLISTA_NOTA_NFCE_PG.Next;
    end;

    //Se existir valor de troco lnça negativo como Dinheiro
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_TROCO.AsCurrency > 0) then
    begin
      objRecebimentoItem := TRecebimentoItem.Create;
      try
        objRecebimentoItem.RitRecebimento     := Query.FieldByName('rec_id').AsInteger;
        objRecebimentoItem.RitAcao            := 'RC';
        objRecebimentoItem.RitDtAcao          := getDate;
        objRecebimentoItem.RitValor           := (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_TROCO.AsCurrency * -1);
        objRecebimentoItem.RitHistorico       := 'LANCAMENTO DE TROCO EM DINHEIRO';
        objRecebimentoItem.RitDtLancamento    := getNow;
        objRecebimentoItem.RitOrigemMovimento := 'NF.EMIT';
        objRecebimentoItem.RitOrigemNumero    := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
        objRecebimentoItem.RitUsuario         := TGlobal.GetInstance.UsuId;
        objRecebimentoItem.RitEspecieMoeda    := 'DN';
        UClassRecebimento.LancarBaixaRecebimento(objRecebimentoItem, DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida);
      finally
        FreeAndNil(objRecebimentoItem);
      end;
    end;
  finally
    FreeAndNil(Query);
    DMNFCe.fdqryLISTA_NOTA_NFCE_PG.EnableControls;
  end;
end;

procedure CancelarFinanceiroPrazoNFCe();
begin
  // Excluir Recebimentos Gerados para Gerar novamente
  UClassRecebimento.ExcluirRecebimentosGerados('NF.EMIT',
                                               DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger,
                                               DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida);

  if (DMNFCe.fdqryLISTA_NOTA_NFCE_PG.Active) then
    DMNFCe.fdqryLISTA_NOTA_NFCE_PG.Refresh;

//  DMOrcamento.fdqryTB_ORCAMENTOORC_NR_PARCELAS.Clear;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_RECEBER_APRAZO.Clear;
end;

procedure ExcluirRecebimentosGeradosNFCe(pOrigem: string; pIdOrigem: Integer; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;

    // Excluir Movimentações dos Recebimentos
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select tb_recebimento.rec_id from tb_recebimento    ');
    Query.SQL.Add(' where                                               ');
    Query.SQL.Add('       (tb_recebimento.rec_empresa = :rec_empresa)   ');
    Query.SQL.Add('    and                                              ');
    Query.SQL.Add('       (tb_recebimento.rec_origem = :rec_origem)     ');
    Query.SQL.Add('    and                                              ');
    Query.SQL.Add('       (tb_recebimento.rec_status <> ''CN'')         ');   // Alterado por diego 17/08/2016
    Query.SQL.Add('    and                                              ');
    Query.SQL.Add('       (tb_recebimento.rec_id_origem = :rec_id_origem) ');
    Query.SQL.Add(' order by tb_recebimento.rec_id                      ');
    Query.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('rec_Origem').AsString := pOrigem;
    Query.ParamByName('rec_id_origem').AsInteger := pIdOrigem;
    Query.Open();
    Query.First;
    while not(Query.Eof) do
    begin
      UClassRecebimento.ExcluirRecebimentoItem(Query.FieldByName('rec_id').AsInteger, 0, pTransacao);
      Query.Next;
    end;

    // Excluir Recebimentos
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_recebimento    ');
    Query.SQL.Add(' where                                               ');
    Query.SQL.Add('       (tb_recebimento.rec_empresa = :rec_empresa)   ');
    Query.SQL.Add('    and                                              ');
    Query.SQL.Add('       (tb_recebimento.rec_status <> ''CN'')          ');  // Alterado por diego 17/08/2016
    Query.SQL.Add('    and                                              ');
    Query.SQL.Add('       (tb_recebimento.rec_origem = :rec_origem)     ');
    Query.SQL.Add('    and                                              ');
    Query.SQL.Add('       (tb_recebimento.rec_id_origem = :rec_id_origem) ');
    Query.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('rec_origem').AsString := pOrigem;
    Query.ParamByName('rec_id_origem').AsInteger := pIdOrigem;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure GerarFinanceiroPrazoNFCe(pNrParcelas, pIntDias, pEntrada: Integer; pValor, pPercComissao: Currency);
var
  vValorTotalParcelado, vValorParcela, vValorComissao : Currency;
  vParcela: Integer;
  objRecebimento: TRecebimento;
  objCliente: TCliente;
  vDtUltVcto: TDate;
begin
  vValorTotalParcelado := 0;
  vValorComissao := 0;
  vValorParcela := TGlobal.GetInstance.Arredondar((pValor / pNrParcelas), 2);
  vValorcomissao := TGlobal.GetInstance.Arredondar(((vValorParcela * pPercComissao) / 100), 2);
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
      objRecebimento.RecCliente       := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger;
      objRecebimento.RecDtEmissao     := getDate;

      //Se houver entrada
      if ((vParcela = 1) and (pEntrada > 0)) then
        objRecebimento.RecDtVencimento  := getDate + (pEntrada * vParcela)
      else
      if (pEntrada > 0) then
        objRecebimento.RecDtVencimento  := getDate + (pIntDias * (vParcela - 1))
      else
        objRecebimento.RecDtVencimento  := getDate + (pIntDias * vParcela);

      objRecebimento.RecDtLancamento  := getNow();
      objRecebimento.RecDocumento     := 'N' + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsString+ '-' + IntToStr(vParcela);
      objRecebimento.RecValor         :=  vValorParcela;
      objRecebimento.RecPercComissao  :=  pPercComissao;
      objRecebimento.RecValorComissao :=  vValorComissao;
      objRecebimento.RecVendedor      :=  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VENDEDOR.AsInteger;
      objRecebimento.RecAberto        := 'S';
      objRecebimento.RecUsuario       :=  TGlobal.GetInstance.UsuId;
      objRecebimento.RecOrigem        := 'NF.EMIT';
      objRecebimento.RecIdOrigem      := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
      objRecebimento.RecObservacao    := 'INCLUSÃO DO RECEBIMENTO PELA NFC-E NUMERO: ' + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsString;
      objRecebimento.RecSistema       := 'S';
      objRecebimento.RecPagoCartao    := 'N';
      objRecebimento.RecVendedor      := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VENDEDOR.AsInteger;
//      objRecebimento.RecObservacao    := Trim(Copy(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_OBSERVACAO.AsString, 1 ,80));
      objCliente := UClassCliente.RetornarDadosCliente(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger);
      try
        objRecebimento.RecDiasCarencia    := objCliente.CliDiasCarencia;
      finally
        FreeAndNil(objCliente);
      end;
      UClassRecebimento.IncluirRecebimento(objRecebimento, DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida);
    finally
      FreeAndNil(objRecebimento);
    end;
  end;
//  DMOrcamento.fdqryTB_ORCAMENTOORC_NR_PARCELAS.AsInteger := pNrParcelas;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_RECEBER_APRAZO.AsCurrency := vValorTotalParcelado;
end;

procedure GerarFinanceiroCartaoCreditoNFCe(pNrParcelas, pIntDias: Integer; pValor, pPercComissao: Currency);
var
  vValorTotalParcelado, vValorParcela, vValorcomissao : Currency;
  vParcela: Integer;
  objRecebimento: TRecebimento;
begin
  vValorTotalParcelado := 0;
  vValorParcela := TGlobal.GetInstance.Arredondar((pValor / pNrParcelas), 2);
  vValorcomissao := TGlobal.GetInstance.Arredondar(((vValorParcela * pPercComissao) / 100), 2);
  for vParcela := 1 to pNrParcelas do
  begin
    if (vParcela = pNrParcelas) then
      vValorParcela := pValor - vValorTotalParcelado;

    vValorTotalParcelado := vValorTotalParcelado + vValorParcela;

    objRecebimento := TRecebimento.Create;
    try
      objRecebimento.RecTipo          := 'DP';
      objRecebimento.RecStatus        := 'PC';
      objRecebimento.RecCliente       := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger;
      objRecebimento.RecDtEmissao     := getDate;
      objRecebimento.RecDtVencimento  := getDate + (pIntDias * vParcela);
      objRecebimento.RecDtLancamento  := getNow();
      objRecebimento.RecDocumento     := 'N' + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsString+ '-' + IntToStr(vParcela);
      objRecebimento.RecValor         :=  vValorParcela;
      objRecebimento.RecPercComissao  :=  pPercComissao;
      objRecebimento.RecValorComissao :=  vValorComissao;
      objRecebimento.RecVendedor      :=  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VENDEDOR.AsInteger;
      objRecebimento.RecAberto        := 'S';
      objRecebimento.RecUsuario       :=  TGlobal.GetInstance.UsuId;
      objRecebimento.RecOrigem        := 'NF.EMIT';
      objRecebimento.RecIdOrigem      := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
      objRecebimento.RecObservacao    := 'INCLUSÃO DO RECEBIMENTO PELA NFC-E NUMERO: ' + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsString;
      objRecebimento.RecSistema       := 'S';
      objRecebimento.RecPagoCartao    := 'S';
      objRecebimento.RecVendedor      := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VENDEDOR.AsInteger;
      UClassRecebimento.IncluirRecebimento(objRecebimento, DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida);
    finally
      FreeAndNil(objRecebimento);
    end;
  end;
//  DMOrcamento.fdqryTB_ORCAMENTOORC_NR_PARCELAS.AsInteger := pNrParcelas;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_RECEBER_APRAZO.AsCurrency := vValorTotalParcelado;
end;

function VerificarPermissaoNFCe(pPermissao: string): Boolean;
begin
  if (DMNFCe.fdqryTB_NFCeECF_PEDIR_LIBERACAO.AsString = 'N') then
  begin
    Result := True;
    exit;
  end;
  Application.CreateForm(TFrmNFCeLiberaAcao, FrmNFCeLiberaAcao);
  try
    vTipoAcao.pString01 := pPermissao;
    if (FrmNFCeLiberaAcao.ShowModal = mrOk) then
      Result := True
    else
      Result := False;
  finally
    FreeAndNil(FrmNFCeLiberaAcao);
  end;
end;

procedure PesquisarClienteNFCe(pValor: String);
begin
  if (pValor <> EmptyStr) then
  begin
    DMNFCe.fdqryPESQUISA_CLIENTE.Close;
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Clear;
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add(' select                                               ');
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add('    tb_cliente.cli_empresa,                           ');
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add('    tb_cliente.cli_id,                                ');
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add('    tb_cliente.cli_tipo_pessoa,                       ');
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add('    tb_cliente.cli_rsocial_nome,                      ');
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add('    tb_cliente.cli_fantasia_apelido,                  ');
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add('    tb_cliente.cli_cnpj_cpf,                          ');
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add('    tb_cliente.cli_ie_rg,                             ');
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add('    tb_cliente.cli_endereco,                          ');
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add('    tb_cliente.cli_complemento,                       ');
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add('    tb_cliente.cli_numero,                            ');
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add('    tb_cliente.cli_bairro,                            ');
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add('    tb_cliente.cli_cidade,                            ');
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add('    tb_cidade.cid_nome,                               ');
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add('    tb_cliente.cli_cep,                               ');
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add('    tb_estado.est_sigla,                              ');
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add('    tb_cliente.cli_telefone,                          ');
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add('    tb_cliente.cli_celular,                           ');
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add('    tb_cliente.cli_observacao,                        ');
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add('    tb_cliente.cli_comprador_autorizado_1,            ');
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add('    tb_cliente.cli_comprador_autorizado_2,            ');
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add('    tb_cliente.cli_tel_comp_autorizado_1,             ');
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add('    tb_cliente.cli_tel_comp_autorizado_2,             ');
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add('    tb_cliente.cli_limite_credito,                    ');
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add('    tb_cliente.cli_status,                            ');
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add('    tb_cliente.cli_vendedor,                          ');
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add('    coalesce(tb_vendedor.vdr_fantasia_apelido, tb_vendedor.vdr_fantasia_apelido) as vdr_fantasia_apelido, ');
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add('    (select                                           ');
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add('         sum ((select coalesce(valor_aberto, 0) from sp_recebimento_aberto(tb_recebimento.rec_empresa, tb_recebimento.rec_id, current_date))) ');
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add('     from tb_recebimento                              ');
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add('     where                                            ');
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add('        (                                             ');
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add('           (tb_recebimento.rec_empresa = tb_cliente.cli_empresa) ');
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add('         and                                                     ');
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add('           (tb_recebimento.rec_cliente = tb_cliente.cli_id)      ');
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add('         and                                                     ');
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add('           (tb_recebimento.rec_dt_vencimento < current_date)     ');
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add('         and                                                     ');
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add('           ((tb_recebimento.rec_status = ''AB'')                 ');
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add('         or                                                      ');
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add('            (tb_recebimento.rec_status = ''PB'')                 ');
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add('         or                                                      ');
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add('            (tb_recebimento.rec_status = ''BL'')                 ');
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add('           )                                                     ');
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add('          and                                                    ');
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add('            (tb_recebimento.rec_tipo <> ''CR'')                  ');
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add('        )                                                        ');
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add('    ) as Valor_Vencido,                                          ');
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add('    (select                                                      ');
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add('         sum ((select coalesce(valor_aberto, 0) from sp_recebimento_aberto(tb_recebimento.rec_empresa, tb_recebimento.rec_id, current_date))) ');
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add('     from tb_recebimento                                         ');
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add('     where                                                       ');
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add('        (                                                        ');
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add('           (tb_recebimento.rec_empresa = tb_cliente.cli_empresa) ');
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add('         and                                                     ');
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add('           (tb_recebimento.rec_cliente = tb_cliente.cli_id)      ');
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add('         and                                                     ');
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add('           ((tb_recebimento.rec_status = ''AB'')                 ');
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add('         or                                                      ');
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add('            (tb_recebimento.rec_status = ''PB'')                 ');
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add('         or                                                      ');
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add('            (tb_recebimento.rec_status = ''BL'')                 ');
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add('           )                                                     ');
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add('         and                                                     ');
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add('           (tb_recebimento.rec_tipo <> ''CR'')                   ');
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add('        )                                                        ');
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add('    ) as Debito_Cliente                                          ');
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add(' from tb_cliente                                                 ');
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add('   left outer join tb_vendedor on (tb_cliente.cli_empresa = tb_vendedor.vdr_empresa) and (tb_cliente.cli_vendedor = tb_vendedor.vdr_id) ');
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add('   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cidade.cid_id)                                                              ');
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add('   left outer join tb_estado on (tb_cidade.cid_estado = tb_estado.est_id)                                                               ');
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add(' where                                                                        ');
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add('   (                                                                          ');
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add('      (tb_cliente.cli_empresa = :cli_empresa)                                 ');
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add('   and                                                                        ');
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add('      (tb_cliente.cli_status = ''A'' )                                        ');
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add('   and                                                                        ');
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add('      (tb_cliente.cli_rsocial_nome like ' + QuotedStr('%' + pValor + '%') + ')'      );
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add('   or (tb_cliente.cli_fantasia_apelido like ' + QuotedStr('%' + pValor + '%') + ')'  );
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add('   or (tb_cliente.cli_cnpj_cpf like ' + QuotedStr('%' + pValor + '%') + ')'          );
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add('   or (tb_cliente.cli_id like ' + QuotedStr('%' + pValor + '%') + ')'                );
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add('   )                                                                          ');
    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.Add(' order by tb_cliente.cli_rsocial_nome                                         ');

    DMNFCe.fdqryPESQUISA_CLIENTE.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sql.txt');

    DMNFCe.fdqryPESQUISA_CLIENTE.ParamByName('cli_empresa').AsInteger   := TGlobal.GetInstance.EmpId;
    DMNFCe.fdqryPESQUISA_CLIENTE.Open();
  end;
end;

procedure CancelarFinalizacaoNFCe();
begin
  UClassNotaFiscalEmitida.ExcluirRecebimentosNFCe(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger);

  UClassChequeRecebido.ExcluirChequesGerados('NF.EMIT',
                                             DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger,
                                             DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida);

  UClassNotaFiscalEmitida.AbrirQueryListaRecebidosNFCe(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger);

  //  UclassOrcamento.MudarStatusOrcamento('D');

  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_RECEBER_APRAZO.AsCurrency := 0;

  UClassNotaFiscalEmitida.CalcularValorNotaFiscal('I');
end;

procedure ExcluirRecebimentosNFCe(pNFCe: Integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida;
    // Exclui todos os itens
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_nota_fiscal_pgto                                    ');
    Query.SQL.Add(' where (tb_nota_fiscal_pgto.nfpg_empresa = :nfpg_empresa) and       ');
    Query.SQL.Add('       (tb_nota_fiscal_pgto.nfpg_nota_fiscal = :nfpg_nota_fiscal)   ');
    Query.ParamByName('nfpg_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nfpg_nota_fiscal').AsInteger := pNFCe;
    Query.ExecSQL;
    Query.Close;

    if (DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active) then
      DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Commit;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AbrirQueryPesquisaProdutoNFCe();
var
  SqlPadrao: String;
  vObjTabelaPreco: TTabelaPreco;
begin
  DMNFCe.fdqryPESQUISA_PRODUTO.Close;
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Clear;

  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('select                                                                                                                                                       ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('    tb_produto.prd_empresa,                                                                                                                                   ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('    tb_produto.prd_status,                                                                                                                                    ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('    tb_produto.prd_id,                                                                                                                                        ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('    tb_produto.prd_grupo,                                                                                                                                     ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('    tb_produto.prd_utilizar_grade,                                                                                                                            ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('    tb_produto.prd_descricao,                                                                                                                                 ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('    (case when tb_produto.prd_status = ''P'' then Cast(tb_produto.prd_valor_prom as Numeric(15,4))                                                                                       ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('          when (:Tabela_preco = ''A'') then Cast(Round((tb_produto.prd_preco_venda + (tb_produto.prd_preco_venda * (Cast(:Tabela_Valor as Numeric(15,2)) / 100))), 4) as Numeric(15,4))  ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('          when (:Tabela_preco = ''D'') then Cast(Round((tb_produto.prd_preco_venda - (tb_produto.prd_preco_venda * (Cast(:Tabela_Valor as Numeric(15,2)) / 100))), 4) as Numeric(15,4))  ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('          when ((:Tabela_preco = ''A'') or (:Tabela_preco = ''D'') and (tb_produto.prd_especial = ''S'')) then tb_produto.prd_preco_venda_varejo                                         ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('          else Cast(tb_produto.prd_preco_venda as Numeric(15,4))                                                                                                                         ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('    end) as prd_preco_venda,                                                                                                                                                             ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('    tb_produto.prd_un_venda,                                                                                                                                  ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('    case tb_produto.prd_controla_estoque when ''N'' then 0                                                                                                    ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('                                         else coalesce(tb_produto.prd_estoque, 0)                                                                             ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('    end as estoque_produto,                                                                                                                                   ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('    case tb_produto.prd_controla_estoque when ''N'' then 0                                                                                                    ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('                                         else coalesce(tb_produto.prd_estoque_nf, 0)                                                                          ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('    end as estoque_produto_nf,                                                                                                                                ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('    (select first 1 tb_prod_codigo_barras.prdc_cod_barras                                                                                                     ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('     from tb_prod_codigo_barras                                                                                                                               ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('     where                                                                                                                                                    ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('     (tb_prod_codigo_barras.prdc_empresa = :prd_empresa)                                                                                                      ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('     and                                                                                                                                                      ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('     (tb_prod_codigo_barras.prdc_produto = tb_produto.prd_id)                                                                                                 ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('     and                                                                                                                                                      ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('    (tb_prod_codigo_barras.prdc_principal =  ''S'')) as prd_cod_barras,                                                                                       ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('    tb_produto_tributo.prdt_icms_cst,                                                                                                                         ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('    tb_produto_tributo.prdt_icms_aliq                                                                                                                         ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('from tb_produto                                                                                                                                               ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('   left outer join tb_produto_tributo on (tb_produto.prd_empresa = tb_produto_tributo.prdt_empresa) and (tb_produto.prd_id = tb_produto_tributo.prdt_produto) ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('where                                                                                                                                                         ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('  (tb_produto.prd_empresa = :prd_empresa)                                                                                                                     ');

  if (DMNFCe.fdqryTB_NFCeECF_TIPO_CONSULTA.AsString <> 'S') then
  begin
    DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add(' and                                                                                                                                                          ');
    DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('  (tb_produto.prd_status <> ''I'')                                                                                                                            ');
  end;

  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add(' and                                                                                                                                                          ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('  (trim(tb_produto.prd_descricao) <> '''')                                                                                                                    ');

  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add(' order by tb_produto.prd_descricao');

  DMNFCe.fdqryPESQUISA_PRODUTO.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;

  vObjTabelaPreco := UClassTabelaPreco.RetornaDadosTabelaPreco(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_TABELA_PRECO.AsInteger);

  try

    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_TABELA_PRECO.AsInteger > 0) then
    begin
      DMNFCe.fdqryPESQUISA_PRODUTO.ParamByName('Tabela_preco').AsString := vObjTabelaPreco.TbpTipo;
      DMNFCe.fdqryPESQUISA_PRODUTO.ParamByName('Tabela_Valor').AsCurrency := vObjTabelaPreco.TbpValor;
    end
    else
    begin
      DMNFCe.fdqryPESQUISA_PRODUTO.ParamByName('Tabela_preco').AsString := EmptyStr;
      DMNFCe.fdqryPESQUISA_PRODUTO.ParamByName('Tabela_Valor').AsInteger := 0;
    end;

  finally
    FreeAndNil(vObjTabelaPreco);
  end;

  DMNFCe.fdqryPESQUISA_PRODUTO.Open();
end;

procedure FecharQueryPesquisaProdutoNFCe();
begin
  DMNFCe.fdqryPESQUISA_PRODUTO.Close;
end;

// Pesquisa Conv Unidade
procedure AbrirQueryPesquisaConvUNNFCe();
begin
  DMNFCe.fdqryPESQUISA_CONV_UNIDADE.Close;
  DMNFCe.fdqryPESQUISA_CONV_UNIDADE.ParamByName('prdu_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNFCe.fdqryPESQUISA_CONV_UNIDADE.ParamByName('prdu_produto').AsInteger := DMNFCe.fdqryPESQUISA_PRODUTOPRD_ID.AsInteger;
  DMNFCe.fdqryPESQUISA_CONV_UNIDADE.Open();
end;

procedure FecharQueryPesquisaConvUNNFCe();
begin
  DMNFCe.fdqryPESQUISA_CONV_UNIDADE.Close;
end;

procedure PesquisarProdutoNFCe(pValor: String);
var
  SqlPadrao: String;
  vObjTabelaPreco: TTabelaPreco;
begin
  DMNFCe.fdqryPESQUISA_PRODUTO.Close;
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Clear;
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('select                                                                                                                                                       ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('    tb_produto.prd_empresa,                                                                                                                                   ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('    tb_produto.prd_status,                                                                                                                                    ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('    tb_produto.prd_id,                                                                                                                                        ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('    tb_produto.prd_grupo,                                                                                                                                     ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('    tb_produto.prd_utilizar_grade,                                                                                                                            ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('    tb_produto.prd_descricao,                                                                                                                                 ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('    (case when tb_produto.prd_status = ''P'' then Cast(tb_produto.prd_valor_prom as Numeric(15,4))                                                                                       ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('          when (:Tabela_preco = ''A'') then Cast(Round((tb_produto.prd_preco_venda + (tb_produto.prd_preco_venda * (Cast(:Tabela_Valor as Numeric(15,2)) / 100))), 4) as Numeric(15,4))  ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('          when (:Tabela_preco = ''D'') then Cast(Round((tb_produto.prd_preco_venda - (tb_produto.prd_preco_venda * (Cast(:Tabela_Valor as Numeric(15,2)) / 100))), 4) as Numeric(15,4))  ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('          when ((:Tabela_preco = ''A'') or (:Tabela_preco = ''D'') and (tb_produto.prd_especial = ''S'')) then tb_produto.prd_preco_venda_varejo                                         ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('          else Cast(tb_produto.prd_preco_venda as Numeric(15,4))                                                                                                                         ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('    end) as prd_preco_venda,                                                                                                                                                             ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('    tb_produto.prd_un_venda,                                                                                                                                  ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('    case tb_produto.prd_controla_estoque when ''N'' then 0                                                                                                    ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('                                         else coalesce(tb_produto.prd_estoque, 0)                                                                             ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('    end as estoque_produto,                                                                                                                                   ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('    case tb_produto.prd_controla_estoque when ''N'' then 0                                                                                                    ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('                                         else coalesce(tb_produto.prd_estoque_nf, 0)                                                                          ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('    end as estoque_produto_nf,                                                                                                                                ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('    (select first 1 tb_prod_codigo_barras.prdc_cod_barras                                                                                                     ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('     from tb_prod_codigo_barras                                                                                                                               ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('     where                                                                                                                                                    ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('     (tb_prod_codigo_barras.prdc_empresa = :prd_empresa)                                                                                                      ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('     and                                                                                                                                                      ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('     (tb_prod_codigo_barras.prdc_produto = tb_produto.prd_id)                                                                                                 ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('     and                                                                                                                                                      ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('    (tb_prod_codigo_barras.prdc_principal =  ''S'')) as prd_cod_barras,                                                                                       ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('    tb_produto_tributo.prdt_icms_cst,                                                                                                                         ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('    tb_produto_tributo.prdt_icms_aliq                                                                                                                         ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('from tb_produto                                                                                                                                               ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('   left outer join tb_produto_tributo on (tb_produto.prd_empresa = tb_produto_tributo.prdt_empresa) and (tb_produto.prd_id = tb_produto_tributo.prdt_produto) ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('where                                                                                                                                                         ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('  (tb_produto.prd_empresa = :prd_empresa)                                                                                                                     ');

  if (DMNFCe.fdqryTB_NFCeECF_TIPO_CONSULTA.AsString <> 'S') then
  begin
    DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add(' and                                                                                                                                                          ');
    DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('  (tb_produto.prd_status <> ''I'')                                                                                                                            ');
  end;

  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add(' and (tb_produto.prd_descricao <> '''')                                                                                                                       ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add(' and ((tb_produto.prd_descricao like ' + QuotedStr('%' + pValor + '%') + ')                                                                                   ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('  or (tb_produto.prd_id like ' + QuotedStr('%' + pValor + '%') + ')                                                                                           ' );
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('  or ((select first 1 tb_prod_codigo_barras.prdc_cod_barras                                                                                                   ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('      from tb_prod_codigo_barras                                                                                                                              ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('      where                                                                                                                                                   ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('     (tb_prod_codigo_barras.prdc_empresa = :prd_empresa)                                                                                                      ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('      and                                                                                                                                                     ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('     (tb_prod_codigo_barras.prdc_produto = tb_produto.prd_id)                                                                                                 ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('      and                                                                                                                                                     ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('     (tb_prod_codigo_barras.prdc_principal =  ''S'')) like ' + QuotedStr('%' + pValor + '%') + '))                                                            ');

  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add(' order by tb_produto.prd_descricao');

  DMNFCe.fdqryPESQUISA_PRODUTO.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;

  vObjTabelaPreco := UClassTabelaPreco.RetornaDadosTabelaPreco(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_TABELA_PRECO.AsInteger);

  try

    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_TABELA_PRECO.AsInteger > 0) then
    begin
      DMNFCe.fdqryPESQUISA_PRODUTO.ParamByName('Tabela_preco').AsString := vObjTabelaPreco.TbpTipo;
      DMNFCe.fdqryPESQUISA_PRODUTO.ParamByName('Tabela_Valor').AsCurrency := vObjTabelaPreco.TbpValor;
    end
    else
    begin
      DMNFCe.fdqryPESQUISA_PRODUTO.ParamByName('Tabela_preco').AsString := EmptyStr;
      DMNFCe.fdqryPESQUISA_PRODUTO.ParamByName('Tabela_Valor').AsInteger := 0;
    end;

  finally
    FreeAndNil(vObjTabelaPreco);
  end;

  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sql.txt');

  DMNFCe.fdqryPESQUISA_PRODUTO.Open();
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

procedure AcrescimoDescontoNFCeItem(pAcresDesc, pIndicador: string; pValor: Currency);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida;

    // Exclui todos os itens
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_NOTA_FISCAL_ITEM set                       ');

    if (pAcresDesc = 'D') then
    begin
      Query.SQL.Add('   NFI_STATUS = :Status,                            ');
      Query.SQL.Add('   NFI_VALOR_DESCONTO = :Valor,                     ');
      Query.SQL.Add('   NFI_VALOR_DESPESAS = 0,                          ');
      Query.SQL.Add('   NFI_VALOR_TOTAL = (NFI_VALOR_SUB_TOTAL - :Valor) ');
    end
    else
    if (pAcresDesc = 'A') then
    begin
      Query.SQL.Add('   NFI_STATUS = ''A'',                               ');
      Query.SQL.Add('   NFI_VALOR_DESPESAS = :Valor,                      ');
      Query.SQL.Add('   NFI_VALOR_DESCONTO = 0,                           ');
      Query.SQL.Add('   NFI_VALOR_TOTAL = (NFI_VALOR_SUB_TOTAL + :Valor)  ');
    end;

    Query.SQL.Add(' where (NFI_EMPRESA = :NFI_EMPRESA) and                ');
    Query.SQL.Add('       (NFI_NOTA_FISCAL = :NFI_NOTA_FISCAL) and        ');
    Query.SQL.Add('       (NFI_SEQUENCIA = :NFI_SEQUENCIA)               ');

    Query.ParamByName('NFI_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('NFI_NOTA_FISCAL').AsInteger := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
    Query.ParamByName('NFI_SEQUENCIA').AsInteger := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_SEQUENCIA.AsInteger;

    if (pIndicador = '%') then
      Query.ParamByName('valor').AsCurrency := ((DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_SUB_TOTAL.AsCurrency * pValor) / 100)
    else
      Query.ParamByName('valor').AsCurrency := pValor;

    if (pAcresDesc = 'D') then
    begin
      if (pValor > 0) then
        Query.ParamByName('Status').AsString := 'D'
      else
        Query.ParamByName('Status').AsString := 'A';
    end;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  if (DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active) then
    DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.CommitRetaining;
end;

procedure FiltrarQueryCancelarItemNFCe(pValor: String);
var
  SqlPadrao: String;
begin
  DMNotaFiscalEmitida.fdqryPESQUISA_NFCE_ITEM.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMNotaFiscalEmitida.fdqryPESQUISA_NFCE_ITEM);
  DMNotaFiscalEmitida.fdqryPESQUISA_NFCE_ITEM.SQL.Clear;
  DMNotaFiscalEmitida.fdqryPESQUISA_NFCE_ITEM.SQL.Add(SqlPadrao);
  DMNotaFiscalEmitida.fdqryPESQUISA_NFCE_ITEM.SQL.Add(' where                                                               ');
  DMNotaFiscalEmitida.fdqryPESQUISA_NFCE_ITEM.SQL.Add('    (tb_nota_fiscal_item.nfi_empresa = :nfi_empresa)                 ');
  DMNotaFiscalEmitida.fdqryPESQUISA_NFCE_ITEM.SQL.Add('  and                                                                ');
  DMNotaFiscalEmitida.fdqryPESQUISA_NFCE_ITEM.SQL.Add('    (tb_nota_fiscal_item.nfi_nota_fiscal = :nfi_nota_fiscal)         ');
  DMNotaFiscalEmitida.fdqryPESQUISA_NFCE_ITEM.SQL.Add('  and                                                                ');
//  DMNotaFiscalEmitida.fdqryPESQUISA_NFCE_ITEM.SQL.Add('    (tb_nota_fiscal_item.nfi_produto_digitado like :nfi_produto)     ');
  DMNotaFiscalEmitida.fdqryPESQUISA_NFCE_ITEM.SQL.Add('    ((tb_nota_fiscal_item.nfi_produto_digitado like :nfi_produto)    ');
  DMNotaFiscalEmitida.fdqryPESQUISA_NFCE_ITEM.SQL.Add('  or                                                                 ');
  DMNotaFiscalEmitida.fdqryPESQUISA_NFCE_ITEM.SQL.Add('    (tb_nota_fiscal_item.nfi_produto = :nfi_produto))                ');
  DMNotaFiscalEmitida.fdqryPESQUISA_NFCE_ITEM.SQL.Add(' order by tb_nota_fiscal_item.nfi_sequencia desc                     ');

  DMNotaFiscalEmitida.fdqryPESQUISA_NFCE_ITEM.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sql.txt');

  DMNotaFiscalEmitida.fdqryPESQUISA_NFCE_ITEM.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaFiscalEmitida.fdqryPESQUISA_NFCE_ITEM.ParamByName('nfi_nota_fiscal').AsInteger := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
  DMNotaFiscalEmitida.fdqryPESQUISA_NFCE_ITEM.ParamByName('nfi_produto').AsString := pValor;
  DMNotaFiscalEmitida.fdqryPESQUISA_NFCE_ITEM.Open();
end;

//Importação pre-venda
procedure AbrirQueryPesquisaOrcamento(pOrcamento: Integer);
begin
  DMNFCe.fdqryPESQUISA_ORCAMENTO.Close;
  DMNFCe.fdqryPESQUISA_ORCAMENTO.ParamByName('orci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNFCe.fdqryPESQUISA_ORCAMENTO.ParamByName('orci_id').AsInteger := pOrcamento;
  DMNFCe.fdqryPESQUISA_ORCAMENTO.Open();
end;

procedure FecharQueryPesquisaOrcamento();
begin
  DMNFCe.fdqryPESQUISA_ORCAMENTO.Close;
end;

function BuscaDadosComanda(pComanda: Integer; pStatus: string): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida;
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

procedure GerarItensNFCe(pOrcamento: Integer);
var
  pAbertura: TParametro;
  pObjCliente: TCliente;
  pObjNCMTributacao: TNCMTributo;
  vProduto: TProduto;
  vTipoProd: string;
  Query: TFDQuery;
begin
  // Limpar itens já lançados na nota atual
  //UClassNotaFiscalEmitida.ExcluirNotaFiscalItem(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger);
  //   Abrir Query Nota Fiscal Item
  pAbertura.pInteger01 := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
  pAbertura.pInteger02 := 0;

  // Abrir Query e percorrer importando os itens
   Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('  select                                                                                           ');
    Query.SQL.Add('    (select first 1                                                                                ');
    Query.SQL.Add('         tb_orcamento_item_seq.orci_sequencial                                                     ');
    Query.SQL.Add('     from tb_orcamento_item tb_orcamento_item_seq                                                  ');
    Query.SQL.Add('     where                                                                                         ');
    Query.SQL.Add('           (tb_orcamento_item_seq.orci_empresa = :orci_empresa)                                    ');
    Query.SQL.Add('        and                                                                                        ');
    Query.SQL.Add('           (tb_orcamento_item_seq.orci_orcamento = :orci_orcamento)                                ');
    Query.SQL.Add('        and                                                                                        ');
    Query.SQL.Add('           (tb_orcamento_item_seq.orci_produto = tb_orcamento_item.orci_produto)                   ');
    Query.SQL.Add('       and                                                                                         ');
    Query.SQL.Add('           (tb_orcamento_item_seq.orci_selecionado = ''S'')                                        ');
    Query.SQL.Add('     order by tb_orcamento_item_seq.orci_sequencial) as sequencia,                                 ');
    Query.SQL.Add('     tb_orcamento_item.orci_unidade,                                                               ');
    Query.SQL.Add('     tb_produto.prd_ncm,                                                                           ');
    Query.SQL.Add('     tb_produto.prd_descricao,                                                                     ');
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
    Query.SQL.Add('     tb_orcamento_item.orci_acrescimo_rateado,                                                     ');
    Query.SQL.Add('     tb_orcamento_item.orci_desconto_rateado,                                                      ');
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
    Query.SQL.Add(' where                                                                                             ');
    Query.SQL.Add('       (tb_orcamento_item.orci_empresa = :orci_empresa)                                            ');
    Query.SQL.Add('    and                                                                                            ');
    Query.SQL.Add('       (tb_orcamento_item.orci_orcamento = :orci_orcamento)                                        ');
    Query.SQL.Add('    and                                                                                            ');
    Query.SQL.Add('       (coalesce(tb_orcamento_item.orci_importar, ''S'') = ''S'')                                  ');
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
    Query.SQL.Add('         tb_orcamento_item.orci_acrescimo_rateado,                                                 ');
    Query.SQL.Add('         tb_orcamento_item.orci_desconto_rateado,                                                  ');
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
    Query.ParamByName('orci_orcamento').AsInteger := pOrcamento;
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

        // Inserir Nota Fiscal Item
        UClassNotaFiscalEmitida.IniciarCadastroItem('I', pAbertura);
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO.AsInteger         := Query.FieldByName('orci_produto').AsInteger;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_DESCRICAO.AsString        := Query.FieldByName('prd_descricao').AsString;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_QUANTIDADE.AsFloat        := Query.FieldByName('orci_quantidade').AsFloat;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_UNITARIO.AsFloat    := (Query.FieldByName('orci_sub_total').AsFloat / Query.FieldByName('orci_quantidade').AsFloat);
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FATOR_CONVERSAO.AsString  := Query.FieldByName('orci_fator_conversao').AsString;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_CONVERSAO.AsFloat    := Query.FieldByName('orci_qtde_conversao').AsFloat;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_STATUS.AsString           := Query.FieldByName('orci_status').AsString;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO_DIGITADO.AsString := Query.FieldByName('orci_produto_digitado').AsString;

        // Apenas desconto rateado
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESCONTO.AsFloat    := Query.FieldByName('orci_valor_desconto').AsFloat +
                                                                                     Query.FieldByName('orci_desconto_rateado').AsFloat;

        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESPESAS.AsFloat    := Query.FieldByName('orci_valor_acrescimo').AsFloat +
                                                                                     Query.FieldByName('orci_acrescimo_rateado').AsFloat;

        if (Query.FieldByName('orci_unidade').AsString <> EmptyStr) then
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_UNIDADE.AsString        := Query.FieldByName('orci_unidade').AsString;

        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_TIPO_PRODUTO.AsString     := Query.FieldByName('prdt_tipo_produto').AsString;

        if (Query.FieldByName('prd_ncm').AsString <> EmptyStr) then
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_NCM.AsString           := Query.FieldByName('prd_ncm').AsString;

        vProduto := UClassProduto.RetornarDadosProduto(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO.AsInteger);
        try
          // Tributação Produto
          UClassNotaFiscalEmitida.CarregarTributacao('I', vProduto);
        finally
          FreeAndNil(vProduto);
        end;

        UClassNotaFiscalEmitida.CalcularValorNotaFiscalItem('I');

        UClassNotaFiscalEmitida.FinalizarCadastroItem('CON', 'I');

        Query.Next;
      end;
    except
      on E : Exception do
      begin
        raise Exception.Create('Erro ao carregar Tributação produto: ' + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO.AsString + sLineBreak + e.Message);
      end;
    end;
  finally
    Query.Close;
    FreeAndNil(Query);
  end;
end;

procedure IncluirNFCePreVenda(pIdNFCe, pIdPreVenda, pComanda: Integer; pStatusPreVenda: string);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' insert into TB_NOTA_FISCAL_COMANDA (NFC_EMPRESA,          ');
    Query.SQL.Add('                                     NFC_NOTA_FISCAL,      ');
    Query.SQL.Add('                                     NFC_COMANDA,          ');
    Query.SQL.Add('                                     NFC_ORCAMENTO,        ');
    Query.SQL.Add('                                     NFC_STATUS_ANTERIOR)  ');
    Query.SQL.Add('                             values (:NFC_EMPRESA,         ');
    Query.SQL.Add('                                     :NFC_NOTA_FISCAL,     ');
    Query.SQL.Add('                                     :NFC_COMANDA,         ');
    Query.SQL.Add('                                     :NFC_ORCAMENTO,       ');
    Query.SQL.Add('                                     :NFC_STATUS_ANTERIOR) ');
    Query.ParamByName('NFC_EMPRESA').AsInteger        := TGlobal.GetInstance.EmpId;
    Query.ParamByName('NFC_NOTA_FISCAL').AsInteger   := pIdNFCe;
    Query.ParamByName('NFC_ORCAMENTO').AsInteger      := pIdPreVenda;
    Query.ParamByName('NFC_COMANDA').AsInteger        := pComanda;
    Query.ParamByName('NFC_STATUS_ANTERIOR').AsString := pStatusPreVenda;
    Query.ExecSQL;

    //Atualiza o status da comanda
    UClassNotaFiscalEmitida.AlterarStatusPreVenda(pIdPreVenda,
                                                  'I',
                                                  DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida);

    if (DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active) then
      DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.CommitRetaining;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AlterarStatusPreVenda(pIdPreVenda: Integer; pStatus: string; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('update tb_orcamento                              ');
    Query.SQL.Add('set tb_orcamento.orc_status = :orc_status,       ');
    Query.SQL.Add('    tb_orcamento.orc_selecionar_nfce = ''N''     ');
    Query.SQL.Add('where                                            ');
    Query.SQL.Add('  (tb_orcamento.orc_empresa = :orc_empresa)      ');
    Query.SQL.Add('  and (tb_orcamento.orc_id = :orc_id)            ');
    Query.ParamByName('orc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('orc_id').AsInteger := pIdPreVenda;
    Query.ParamByName('orc_status').AsString := pStatus;
    Query.ExecSQL;
    Query.Close;
    if (DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active) then
      DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.CommitRetaining;
  finally
    FreeAndNil(Query);
  end;
end;

procedure RetornarPreVendaImporta(pIdNFCe: Integer);
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                               ');
    Query.SQL.Add('     tb_nota_fiscal_comanda.nfc_nota_fiscal,                          ');
    Query.SQL.Add('     tb_nota_fiscal_comanda.nfc_orcamento,                            ');
    Query.SQL.Add('     tb_nota_fiscal_comanda.nfc_status_anterior                       ');
    Query.SQL.Add(' from tb_nota_fiscal_comanda                                          ');
    Query.SQL.Add(' where                                                                ');
    Query.SQL.Add('    (                                                                 ');
    Query.SQL.Add('       (tb_nota_fiscal_comanda.nfc_empresa = :nfc_empresa)            ');
    Query.SQL.Add('    and                                                               ');
    Query.SQL.Add('       (tb_nota_fiscal_comanda.nfc_nota_fiscal = :nfc_nota_fiscal)    ');
    Query.SQL.Add('    )                                                                 ');
    Query.ParamByName('nfc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nfc_nota_fiscal').AsInteger := pIdNFCe;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      while not(Query.Eof) do
      begin
        //Volto o status da comanda
        UClassNotaFiscalEmitida.AlterarStatusPreVenda(Query.FieldByName('nfc_orcamento').AsInteger,
                                                      Query.FieldByName('nfc_status_anterior').AsString,
                                                      DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida);
        Query.Next;
      end;
    end;

    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_nota_fiscal_comanda                                   ');
    Query.SQL.Add(' where                                                                ');
    Query.SQL.Add('    (                                                                 ');
    Query.SQL.Add('       (tb_nota_fiscal_comanda.nfc_empresa = :nfc_empresa)            ');
    Query.SQL.Add('    and                                                               ');
    Query.SQL.Add('       (tb_nota_fiscal_comanda.nfc_nota_fiscal = :nfc_nota_fiscal)    ');
    Query.SQL.Add('    )                                                                 ');
    Query.ParamByName('nfc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nfc_nota_fiscal').AsInteger := pIdNFCe;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure RateiaDescontoItemNFCe(pIdNota: Integer; pValor : Currency);
var
  QueryRateio: TFDQuery;
begin
  QueryRateio := TFDQuery.Create(nil);
  try
    QueryRateio.Connection := DMBase.fdconBase;
    QueryRateio.Transaction := DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida;
    QueryRateio.Close;
    QueryRateio.SQL.Clear;
    QueryRateio.SQL.Add('  update tb_nota_fiscal_item set                                                                                                                                                                                               ');
    QueryRateio.SQL.Add('  tb_nota_fiscal_item.nfi_valor_desconto_rateado = round(((tb_nota_fiscal_item.nfi_valor_sub_total - tb_nota_fiscal_item.nfi_valor_desconto + tb_nota_fiscal_item.nfi_valor_despesas) * cast(:Desc as numeric(15, 4))), 2),    ');
    QueryRateio.SQL.Add('  tb_nota_fiscal_item.nfi_valor_total = ((tb_nota_fiscal_item.nfi_valor_sub_total - tb_nota_fiscal_item.nfi_valor_desconto + tb_nota_fiscal_item.nfi_valor_despesas) -                                                         ');
    QueryRateio.SQL.Add('                                          round(((tb_nota_fiscal_item.nfi_valor_sub_total - tb_nota_fiscal_item.nfi_valor_desconto + tb_nota_fiscal_item.nfi_valor_despesas) *  cast(:Desc as numeric(15, 4))), 2))            ');
    QueryRateio.SQL.Add('  where                                                                                                                                                                                                                        ');
    QueryRateio.SQL.Add('    (tb_nota_fiscal_item.nfi_empresa = :nfi_empresa)                                                                                                                                                                           ');
    QueryRateio.SQL.Add('  and                                                                                                                                                                                                                          ');
    QueryRateio.SQL.Add('    (tb_nota_fiscal_item.nfi_nota_fiscal = :nfi_nota_fiscal)                                                                                                                                                                   ');
    QueryRateio.SQL.Add('  and                                                                                                                                                                                                                          ');
    QueryRateio.SQL.Add('    (                                                                                                                                                                                                                          ');
    QueryRateio.SQL.Add('    (tb_nota_fiscal_item.nfi_status = ''A'')                                                                                                                                                                                   ');
    QueryRateio.SQL.Add('     or (tb_nota_fiscal_item.nfi_status = ''L'')                                                                                                                                                                               ');

    //Desconto sobre os produtos que não se aplica desconto
    // Beto ABC 02/03/2021
    if (DMNFCe.fdqryTB_NFCeECF_DESCONTO_NFCE.AsString = 'S') then
      QueryRateio.SQL.Add('     or (tb_nota_fiscal_item.nfi_status = ''N'')                                                                                                                                                                             ');

    QueryRateio.SQL.Add('    )                                                                                                                                                                                                                          ');

    QueryRateio.ParamByName('Desc').AsCurrency          := (pValor / 100);
    QueryRateio.ParamByName('nfi_empresa').AsInteger   := TGlobal.GetInstance.EmpId;
    QueryRateio.ParamByName('nfi_nota_fiscal').AsInteger := pIdNota;
    QueryRateio.ExecSQL;
  finally
    if (DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active) then
      DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.CommitRetaining;
    QueryRateio.Close;
    FreeAndNil(QueryRateio);
  end;
end;

procedure RateiaAcrescimoItemNFCe(pIdNota: Integer; pValor : Currency);
var
  QueryRateio: TFDQuery;
begin
  QueryRateio := TFDQuery.Create(nil);
  try
    QueryRateio.Connection := DMBase.fdconBase;
    QueryRateio.Transaction := DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida;
    QueryRateio.Close;
    QueryRateio.SQL.Clear;
    QueryRateio.SQL.Add('   update tb_nota_fiscal_item set                                                                                                                                                                                                 ');
    QueryRateio.SQL.Add('    tb_nota_fiscal_item.nfi_valor_despesas_rateado = round(((tb_nota_fiscal_item.nfi_valor_sub_total - tb_nota_fiscal_item.nfi_valor_desconto + tb_nota_fiscal_item.nfi_valor_despesas) * cast(:Acres as numeric(15, 4))), 2),    ');
    QueryRateio.SQL.Add('    tb_nota_fiscal_item.nfi_valor_total = ((tb_nota_fiscal_item.nfi_valor_sub_total - tb_nota_fiscal_item.nfi_valor_desconto + tb_nota_fiscal_item.nfi_valor_despesas) +                                                          ');
    QueryRateio.SQL.Add('                                            round(((tb_nota_fiscal_item.nfi_valor_sub_total - tb_nota_fiscal_item.nfi_valor_desconto + tb_nota_fiscal_item.nfi_valor_despesas) *  cast(:Acres as numeric(15, 4))), 2))            ');
    QueryRateio.SQL.Add('    where                                                                                                                                                                                                                         ');
    QueryRateio.SQL.Add('      (tb_nota_fiscal_item.nfi_empresa = :nfi_empresa)                                                                                                                                                                            ');
    QueryRateio.SQL.Add('    and                                                                                                                                                                                                                           ');
    QueryRateio.SQL.Add('      (tb_nota_fiscal_item.nfi_nota_fiscal = :nfi_nota_fiscal)                                                                                                                                                                    ');
    QueryRateio.ParamByName('Acres').AsCurrency          := (pValor / 100);
    QueryRateio.ParamByName('nfi_empresa').AsInteger   := TGlobal.GetInstance.EmpId;
    QueryRateio.ParamByName('nfi_nota_fiscal').AsInteger := pIdNota;
    QueryRateio.ExecSQL;
  finally
    if (DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active) then
      DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.CommitRetaining;
    QueryRateio.Close;
    FreeAndNil(QueryRateio);
  end;
end;

procedure CalcularDescontoTotalNFCe(pTipo: string; pValor: Currency);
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
      Query.Transaction := DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida;
      // Exclui todos os itens
      Query.Close;
      Query.SQL.Clear;

      Query.SQL.Add('update tb_nota_fiscal_item set                                                                                                       ');
      Query.SQL.Add('  tb_nota_fiscal_item.nfi_valor_desconto_rateado = (tb_nota_fiscal_item.nfi_valor_desconto_rateado + CAST(:Valor as NUMERIC(15,2))), ');
      Query.SQL.Add('  tb_nota_fiscal_item.nfi_valor_total = (tb_nota_fiscal_item.nfi_valor_sub_total -                                                   ');
      Query.SQL.Add('                                        ((tb_nota_fiscal_item.nfi_valor_desconto_rateado + CAST(:Valor as NUMERIC(15,2))) +                                            ');
      Query.SQL.Add('                                         tb_nota_fiscal_item.nfi_valor_desconto) +                                                   ');
      Query.SQL.Add('                                        (tb_nota_fiscal_item.nfi_valor_despesas_rateado +                                            ');
      Query.SQL.Add('                                         tb_nota_fiscal_item.nfi_valor_despesas))                                                    ');
      Query.SQL.Add('where                                                                                                                                ');
      Query.SQL.Add('       (tb_nota_fiscal_item.nfi_empresa = :nfi_empresa) and                                                                    ');
      Query.SQL.Add('       (tb_nota_fiscal_item.nfi_nota_fiscal = :nfi_nota_fiscal) and                                                            ');
      Query.SQL.Add('       (tb_nota_fiscal_item.nfi_sequencia in (select first 1 MAIOR_ITEM.nfi_sequencia FROM tb_nota_fiscal_item as MAIOR_ITEM   ');
      Query.SQL.Add('                                                where                                                                          ');
      Query.SQL.Add('                                                  (MAIOR_ITEM.NFI_EMPRESA = :nfi_empresa) and                                  ');
      Query.SQL.Add('                                                  (MAIOR_ITEM.NFI_NOTA_FISCAL = :nfi_nota_fiscal) and                          ');
      Query.SQL.Add('                                                  (                                                                            ');
      Query.SQL.Add('                                                   (MAIOR_ITEM.NFI_STATUS = ''A'')                                             ');
      Query.SQL.Add('                                                   OR (MAIOR_ITEM.NFI_STATUS = ''L'')                                          ');

      //Desconto sobre os produtos que não se aplica desconto
      // Beto ABC 02/03/2021
      if (DMNFCe.fdqryTB_NFCeECF_DESCONTO_NFCE.AsString = 'S') then
        Query.SQL.Add('                                                   OR (MAIOR_ITEM.NFI_STATUS = ''N'')                                        ');

      Query.SQL.Add('                                                  )                                                                            ');
      Query.SQL.Add('                                                   order by MAIOR_ITEM.nfi_valor_sub_total))                                   ');

      Query.ParamByName('Valor').AsCurrency          := pValorDesc;
      Query.ParamByName('nfi_empresa').AsInteger     := TGlobal.GetInstance.EmpId;
      Query.ParamByName('nfi_nota_fiscal').AsInteger := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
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
     vPorcentagem := ((pValor * 100) / (UClassNotaFiscalEmitida.RetornarValorAplicarDescNFCe(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger)));
     vValorDesconto := pValor;
  end
  else
  if (pTipo = '%') then
  begin
    vPorcentagem := pValor;
    // Calcular Valor de desconto = Valor Total do orçamento - Desconto dos itens - Valor que deve ser gravado
    vValorDesconto := TGlobal.GetInstance.Arredondar(((UClassNotaFiscalEmitida.RetornarValorAplicarDescNFCe(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger)) * pValor) / 100, 2);
  end
  else
  if (pTipo = 'T') then
  begin
    // Calcular Valor de desconto = Valor Total do orçamento - Desconto dos itens - Valor que deve ser gravado
    vValorDesconto := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsCurrency  - pValor;
    // Encontrar porcentagem equivalente ao valor de desconto informado
    // pValor       esta para  PorcentagemDescnonto  assim como
    // TotalOrçamento  esta para  100%
     vPorcentagem := ((vValorDesconto * 100) / (UClassNotaFiscalEmitida.RetornarValorAplicarDescNFCe(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger)));
  end;

  // Calcular Total Orçamento
  UClassNotaFiscalEmitida.RateiaDescontoItemNFCe(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger, vPorcentagem);
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.Refresh;
  UClassNotaFiscalEmitida.CalcularValorNotaFiscal('I');

  vValorDiferencaDesconto := 0;
  // Se desconto em valor e não deu o valor esperado calcula a diferença e coloca no item de maior valor
  if (pTipo = '$') or (pTipo = '%') then
  begin
    // Diferenca é Desconto Desejável do Desconto total que foi calculado pelo sistema
    vValorDiferencaDesconto := (vValorDesconto - DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_DESC_RAT.AsCurrency);
  end;
  // Se a diferença for maior que zero soma no desconto do maior item
  if (vValorDiferencaDesconto <> 0) then
  begin
    AplicarDiferencaDesconto(vValorDiferencaDesconto);
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.Refresh;
    UClassNotaFiscalEmitida.CalcularValorNotaFiscal('I');
  end;
end;

procedure CalcularAcrescimoTotalNFCe(pTipo: string; pValor: Currency);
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
      Query.Transaction := DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida;
      // Exclui todos os itens
      Query.Close;
      Query.SQL.Clear;

      Query.SQL.Add('update tb_nota_fiscal_item set                                                                                                         ');
      Query.SQL.Add('  tb_nota_fiscal_item.nfi_valor_despesas_rateado = (tb_nota_fiscal_item.nfi_valor_despesas_rateado + CAST(:Valor as NUMERIC(15,2))),   ');
      Query.SQL.Add('  tb_nota_fiscal_item.nfi_valor_total = (tb_nota_fiscal_item.nfi_valor_sub_total +                                                     ');
      Query.SQL.Add('                                        ((tb_nota_fiscal_item.nfi_valor_despesas_rateado + CAST(:Valor as NUMERIC(15,2))) +            ');
      Query.SQL.Add('                                         tb_nota_fiscal_item.nfi_valor_despesas) -                                                     ');
      Query.SQL.Add('                                        (tb_nota_fiscal_item.nfi_valor_desconto_rateado +                                              ');
      Query.SQL.Add('                                         tb_nota_fiscal_item.nfi_valor_desconto))                                                      ');
      Query.SQL.Add('where                                                                                                                                  ');
      Query.SQL.Add('       (tb_nota_fiscal_item.nfi_empresa = :nfi_empresa) and                                                                            ');
      Query.SQL.Add('       (tb_nota_fiscal_item.nfi_nota_fiscal = :nfi_nota_fiscal) and                                                                    ');
      Query.SQL.Add('       (tb_nota_fiscal_item.nfi_sequencia in (select first 1 MAIOR_ITEM.nfi_sequencia FROM tb_nota_fiscal_item as MAIOR_ITEM           ');
      Query.SQL.Add('                                                where                                                                                  ');
      Query.SQL.Add('                                                  (MAIOR_ITEM.NFI_EMPRESA = :nfi_empresa) and                                          ');
      Query.SQL.Add('                                                  (MAIOR_ITEM.NFI_NOTA_FISCAL = :nfi_nota_fiscal) and                                  ');
      Query.SQL.Add('                                                  (                                                                                    ');
      Query.SQL.Add('                                                   (MAIOR_ITEM.NFI_STATUS = ''A'')                                                     ');
      Query.SQL.Add('                                                   OR (MAIOR_ITEM.NFI_STATUS = ''L'')                                                  ');
      Query.SQL.Add('                                                  )                                                                                    ');
      Query.SQL.Add('                                                   order by MAIOR_ITEM.nfi_valor_sub_total))                                           ');

      Query.ParamByName('Valor').AsCurrency         := pValorAcresc;
      Query.ParamByName('nfi_empresa').AsInteger   := TGlobal.GetInstance.EmpId;
      Query.ParamByName('nfi_nota_fiscal').AsInteger := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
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
     vPorcentagem := ((pValor * 100) / (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsCurrency));
     vValorAcrescimo := pValor;
  end
  else
  if (pTipo = '%') then
  begin
    vPorcentagem := pValor;
    vValorAcrescimo := (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsCurrency * vPorcentagem / 100);
  end
  else
  if (pTipo = 'T') then
  begin
    vValorAcrescimo := pValor - DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsCurrency;
    vPorcentagem := ((vValorAcrescimo * 100) / DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsCurrency);
  end;
  // Calcular Total Orçamento
  UClassNotaFiscalEmitida.RateiaAcrescimoItemNFCe(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger, vPorcentagem);
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.Refresh;
  UClassNotaFiscalEmitida.CalcularValorNotaFiscal('I');

  vValorDiferenca := 0;
  // Se desconto em valor e não deu o valor esperado calcula a diferença e coloca no item de maior valor
  if (pTipo = '$') or (pTipo = '%') then
  begin
    // Diferenca é Desconto Desejável do Desconto total que foi calculado pelo sistema
    vValorDiferenca := (vValorAcrescimo - DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_ACRES_RAT.AsCurrency);
  end;
  // Se a diferença for maior que zero soma no desconto do maior item
  if (vValorDiferenca <> 0) then
  begin
    AplicarDiferencaAcrescimo(vValorDiferenca);
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.Refresh;
    UClassNotaFiscalEmitida.CalcularValorNotaFiscal('I');
  end;
end;

procedure EnviarEmailNFCeSelecionadas(pDestinatario: String);
var
  AberturaNF: TParametro;
  vMensagemErro: string;
  vQtdeNotasEnviadas: Integer;
  vRegistro: Integer;
  vDestinatario: string;
begin
  vQtdeNotasEnviadas := 0;
  vRegistro := 0;

  // Verificar se Conponente esta Configurado
  UClassNotaFiscalEmitida.ConfigurarComponenteNFE('NFCE');
  vMensagemErro := EmptyStr;
  vRegistro := DMNFCe.fdqryLISTA_NOTA_NFCENF_ID.AsInteger;
  DMNFCe.fdqryLISTA_NOTA_NFCE.DisableControls;
  // Preencher NF-e
  try
    DMNFCe.fdqryLISTA_NOTA_NFCE.First;
    while not(DMNFCe.fdqryLISTA_NOTA_NFCE.Eof) do
    begin
      // Se Destinatario veio por parametro manda pra ele, se não mando pro do cadastro do Cliente/Fornecedor
      if (pDestinatario <> EmptyStr) then
        vDestinatario := pDestinatario
      else
        vDestinatario := DMNFCe.fdqryLISTA_NOTA_NFCENF_EMAIL_DEST.AsString;

      // se  não estiver selecionada ou não foi transmitida ou não possui destinatário não ENVIA EMAIL
      if (DMNFCe.fdqryLISTA_NOTA_NFCENF_SELECIONADO.AsString <> 'S')
       or (vDestinatario = EmptyStr)
       or (
           (DMNFCe.fdqryLISTA_NOTA_NFCENF_STATUS.AsString <> 'T') and
           (DMNFCe.fdqryLISTA_NOTA_NFCENF_STATUS.AsString <> 'E') and
           (DMNFCe.fdqryLISTA_NOTA_NFCENF_STATUS.AsString <> 'C')
          )
      then
      begin
        DMNFCe.fdqryLISTA_NOTA_NFCE.Next;
        Continue;
      end;
      // Abrir Query TB_NOTA_FISCAL
      AberturaNF.pInteger01 := DMNFCe.fdqryLISTA_NOTA_NFCENF_ID.AsInteger;
      UClassNotaFiscalEmitida.IniciarCadastro('NFE', AberturaNF);
      try
        // Enviar Email
        UClassNotaFiscalEmitida.EnviarEmailNFCe(vDestinatario);
        vQtdeNotasEnviadas := vQtdeNotasEnviadas + 1;
      except
        on E : Exception do
        begin
          if (vMensagemErro = EmptyStr) then
            vMensagemErro := 'NFC-e não enviadas: ' + sLineBreak;
          vMensagemErro := vMensagemErro +
                           'Nota: ' +
                           DMNFCe.fdqryLISTA_NOTA_NFCENF_NUMERO.AsString +
                           ' - ' +
                           E.Message +
                           sLineBreak;
        end;
      end;
      // Fechar Query TB_NOTA_FISCAL
      UClassNotaFiscalEmitida.FinalizarCadastro('CON', 'NFE');

      DMNFCe.fdqryLISTA_NOTA_NFCE.Next;
    end;
    DMNFCe.fdqryLISTA_NOTA_NFCE.Refresh;
    if (vMensagemErro <> EmptyStr) then
      MessageDlg(vMensagemErro, mtWarning, [mbOk], 0);

    MessageDlg('NFC-e Enviadas: ' + ifthen((vQtdeNotasEnviadas > 0), IntToStr(vQtdeNotasEnviadas), 'Nenhuma'), mtInformation, [mbOk], 0);
  finally
    if (vRegistro > 0) then
      DMNFCe.fdqryLISTA_NOTA_NFCE.Locate('NF_ID', vRegistro);
    DMNFCe.fdqryLISTA_NOTA_NFCE.EnableControls;
  end;
end;

procedure EnviarEmailNFCe(pDestinatario: String);
var
 CC: TStringList;
 vAnexos: TStringList;
 vMensagem: TStringList;
 vAssunto: string;

 ACBrMail1: TACBrMail;
begin
  DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Clear;
  CarregarComponenteNFe();
  CC := TstringList.Create;
  vAnexos := TstringList.Create;
  vMensagem := TstringList.Create;
  try
    try
      vMensagem.Add('Segue em anexo XML e PDF da Nota Fiscal de Consumidor Eletrônica (NFC-e) emitida pela empresa: ' + TGlobal.GetInstance.EmpRazao_social);
      vMensagem.Add('Série: ' + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_SERIE.AsString);
      vMensagem.Add('Número: ' + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NUMERO.AsString);

      ConfigurarEnvioEmail;

      DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Items[0].EnviarEmail(pDestinatario
                                               , 'Nota Fiscal de Consumidor Eletrônica (NFC-e) emitida pela empresa ' + TGlobal.GetInstance.EmpRazao_social
                                               , vMensagem
                                               , True //Enviar PDF junto
                                               , CC //Lista com emails que serão enviado cópias - TStrings
                                               , nil ); // Auto TLS

      // Atualizar Status NF
      if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString = 'T') then
        UClassNotaFiscalEmitida.AtualizarStatusNotaFiscal(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger,
                                                    'E',
                                                    DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida);

    except
      on E: Exception do
      begin
        raise Exception.Create(E.Message);
      end;
    end;
  finally
    CC.Free;
    vMensagem.Free;
    vAnexos.Free;
  end;
end;

function RetornaQueryPesquisaPreVenda(): TFDQuery;
begin
  DMNFCE.fdqryPESQUISA_PRE_VENDA.Close;
  DMNFCE.fdqryPESQUISA_PRE_VENDA.ParamByName('orc_empresa').AsInteger := TGlobal.GetInstance.EmpId;  //Jorginho
  Result := DMNFCE.fdqryPESQUISA_PRE_VENDA;                                                          //Jorginho
end;

procedure FiltrarQueryNFCe(pStatus, pTipoEmissao, pNumero, pNumeroPDV, pNatOp, pDestinatario, pCliente,
                           pFornecedor, pTipoProd, pChassi, pProduto, pFormaRecebimento :string; pDataInicial, pDataFinal: TDate);
var
  SqlPadrao: String;
begin
  DMNFCe.fdqryLISTA_NOTA_NFCE.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMNFCe.fdqryLISTA_NOTA_NFCE);
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Clear;
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('select distinct                                                  ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('    tb_nota_fiscal.nf_selecionado,                               ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('    tb_nota_fiscal.nf_empresa,                                   ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('    tb_nota_fiscal.nf_id,                                        ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('    tb_nota_fiscal.nf_finalidade,                                ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('    tb_nota_fiscal.nf_entrada_saida,                             ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('    tb_nota_fiscal.nf_modelo,                                    ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('    tb_nota_fiscal.nf_serie,                                     ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('    tb_nota_fiscal.nf_subserie,                                  ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('    tb_nota_fiscal.nf_numero,                                    ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('    tb_nota_fiscal.nf_dt_emissao,                                ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('    tb_nota_fiscal.nf_dt_lancamento,                             ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('    tb_nota_fiscal.nf_natureza_operacao,                         ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('    tb_nota_fiscal.nf_pedido_venda,                              ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('    tb_nota_fiscal.nf_data_saida,                                ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('    tb_nota_fiscal.nf_hora_saida,                                ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('    tb_nota_fiscal.nf_cliente,                                   ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('    tb_nota_fiscal.nf_fornecedor,                                ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('    tb_nota_fiscal.nf_volume,                                    ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('    tb_nota_fiscal.nf_especie,                                   ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('    tb_nota_fiscal.nf_marca,                                     ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('    tb_nota_fiscal.nf_numeracao,                                 ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('    tb_nota_fiscal.nf_peso_liquido,                              ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('    tb_nota_fiscal.nf_peso_bruto,                                ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('    tb_nota_fiscal.nf_transportador,                             ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('    tb_nota_fiscal.nf_placa,                                     ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('    tb_nota_fiscal.nf_tipo_frete,                                ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('    tb_nota_fiscal.nf_forma_pagto,                               ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('    tb_nota_fiscal.nf_dados_adicionais,                          ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('    tb_nota_fiscal.nf_valor_bc_icms_frete,                       ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('    tb_nota_fiscal.nf_valor_icms_frete,                          ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('    tb_nota_fiscal.nf_valor_produtos,                            ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('    tb_nota_fiscal.nf_valor_bc_icms,                             ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('    tb_nota_fiscal.nf_valor_icms,                                ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('    tb_nota_fiscal.nf_valor_bc_st,                               ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('    tb_nota_fiscal.nf_valor_st,                                  ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('    tb_nota_fiscal.nf_valor_bc_ipi,                              ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('    tb_nota_fiscal.nf_valor_ipi,                                 ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('    tb_nota_fiscal.nf_valor_despesas,                            ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('    tb_nota_fiscal.nf_valor_desconto,                            ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('    tb_nota_fiscal.nf_valor_frete,                               ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('    tb_nota_fiscal.nf_valor_seguro,                              ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('    tb_nota_fiscal.nf_valor_total,                               ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('    tb_nota_fiscal.nf_valor_total_recebido,                      ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('    tb_nota_fiscal.nf_aliq_cred_icms,                            ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('    tb_nota_fiscal.nf_valor_cred_icms,                           ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('    tb_nota_fiscal.nf_valor_troco,                               ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('    tb_nota_fiscal_nfe.nfe_cod_retorno,                          ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('    tb_nota_fiscal_nfe.nfe_caminho_pdf,                          ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('    tb_nota_fiscal_nfe.nfe_caminho_xml,                          ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('    tb_nota_fiscal_nfe.nfe_xml,                                  ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('    tb_nota_fiscal_nfe.nfe_msg_retorno,                          ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('    coalesce(tb_cliente.cli_id, tb_fornecedor.for_id) as nf_cod_dest,                                                                                                     ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('    case when coalesce(tb_nota_fiscal.nf_cliente_avulso, ''N'') <> ''S'' then coalesce(''CLI: ''||tb_cliente.cli_rsocial_nome, ''FOR: ''||tb_fornecedor.for_rsocial_nome) ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('                                                                         else ''CLI: '' || tb_nota_fiscal.nf_avulso_razao                                                 ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('    end as nf_destinatario,                                                                                                                                               ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('    case tb_natureza_operacao.nop_destinatario_remetente when ''C'' then tb_estado_cli.est_sigla                                                                          ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('                                                         when ''F'' then tb_estado_for.est_sigla                                                                          ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('                                                         end as nf_uf_estado_destinatario,                                                                                ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('    tb_fornecedor.for_rsocial_nome,                                                                                                                                       ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('    tb_cliente.cli_rsocial_nome,                                                                                                                                          ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('    case tb_natureza_operacao.nop_destinatario_remetente when ''C'' then tb_cliente.cli_email                                                                             ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('                                                         when ''F'' then tb_fornecedor.for_email                                                                          ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('                                                         end as nf_email_dest,                                                                                            ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('    tb_nota_fiscal.nf_status,                                                                                                                                             ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('    tb_natureza_operacao.nop_descricao_nf,                                                                                                                                ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('    tb_natureza_operacao.nop_cfop,                                                                                                                                        ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('    tb_nota_fiscal.nf_carga,                                                                                                                                              ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('    tb_natureza_operacao.nop_gera_financeiro,                                                                                                                             ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('    tb_nota_fiscal.nf_vendedor,                                                                                                                                           ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('    tb_vendedor.vdr_fantasia_apelido,                                                                                                                                     ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('    tb_nota_fiscal.nf_fechamento_caixa                                                                                                                                    ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add(' from tb_nota_fiscal                                                                                                                                                      ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('   left outer join tb_cliente on (tb_nota_fiscal.nf_empresa = tb_cliente.cli_empresa) and (tb_nota_fiscal.nf_cliente = tb_cliente.cli_id)                                 ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('   left outer join tb_fornecedor on (tb_nota_fiscal.nf_empresa = tb_fornecedor.for_empresa) and (tb_nota_fiscal.nf_fornecedor = tb_fornecedor.for_id)                     ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('   left outer join tb_natureza_operacao on (tb_nota_fiscal.nf_empresa = tb_natureza_operacao.nop_empresa) and (tb_nota_fiscal.nf_natureza_operacao = tb_natureza_operacao.nop_id) ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('   left outer join tb_nota_fiscal_nfe on (tb_nota_fiscal.nf_empresa = tb_nota_fiscal_nfe.nfe_empresa) and (tb_nota_fiscal.nf_id = tb_nota_fiscal_nfe.nfe_notafiscal)      ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('   left outer join tb_vendedor on (tb_nota_fiscal.nf_empresa = tb_vendedor.vdr_empresa) and (tb_nota_fiscal.nf_vendedor = tb_vendedor.vdr_id)                             ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('   left outer join tb_cidade tb_cidade_for on (tb_cliente.cli_cidade = tb_cidade_for.cid_id)                                                                              ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('   left outer join tb_estado tb_estado_for on (tb_cidade_for.cid_estado = tb_estado_for.est_id)                                                                           ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('   left outer join tb_cidade tb_cidade_cli on (tb_cliente.cli_cidade = tb_cidade_cli.cid_id)                                                                              ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('   left outer join tb_estado tb_estado_cli on (tb_cidade_cli.cid_estado = tb_estado_cli.est_id)                                                                           ');

  if (pProduto <> EmptyStr) then
    DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('  left outer join tb_nota_fiscal_item on (tb_nota_fiscal.nf_empresa = tb_nota_fiscal_item.nfi_empresa) and (tb_nota_fiscal.nf_id = tb_nota_fiscal_item.nfi_nota_fiscal)                  ');

  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add(' where                                                                       ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('   (tb_nota_fiscal.nf_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add(' and (tb_nota_fiscal.nf_modelo = ''65'')                  ');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add(' and (tb_nota_fiscal.nf_serie = ' + DMNFCe.fdqryTB_NFCeECF_NFCE_SERIE.AsString + ' )');
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add(' and  ((tb_natureza_operacao.nop_emitir_receber <> ''R'') ');


  // Mostrar tb as notas sem natureza de operação (causadas por eero inesperado fechando sistma antes da escolha da nat op)
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add(' or  (tb_natureza_operacao.nop_emitir_receber is null))');

  if (pStatus <> EmptyStr) then
  begin
    if (pStatus = 'T') then
    begin
      DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add(' and ((tb_nota_fiscal.nf_status = ''T'')' );
      DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add(' or (tb_nota_fiscal.nf_status = ''E''))' );
    end
    else
    if (pStatus = 'P') then
    begin
      DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add(' and ((tb_nota_fiscal.nf_status = ''A'')' );
      DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add(' or (tb_nota_fiscal.nf_status = ''V''))' );
    end
    else
      DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add(' and (tb_nota_fiscal.nf_status = ''' + pStatus + ''')' );
  end;

  if (pTipoEmissao <> EmptyStr) then
    DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add(' and (tb_nota_fiscal_nfe.nfe_forma_emissao = ' + pTipoEmissao + ')' );

  if (pNumero <> EmptyStr) then
    DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add(' and (tb_nota_fiscal.nf_numero = ' + pNumero + ')' );

  if (pNumeroPDV <> EmptyStr) then
    DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add(' and (tb_nota_fiscal.nf_pdv = ' + pNumeroPDV + ')' );

  if (pNatOp <> EmptyStr) then
    DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add(' and (tb_nota_fiscal.nf_natureza_operacao = ' + pNatOp + ')' );

  if (pDestinatario <> EmptyStr) then
    DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add(' and (tb_natureza_operacao.nop_destinatario_remetente = ''' + pDestinatario + ''')' );

  if (pCliente <> EmptyStr) then
    DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add(' and (tb_nota_fiscal.nf_cliente = ' + pCliente + ')' );

  if (pFornecedor <> EmptyStr) then
    DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add(' and (tb_nota_fiscal.nf_fornecedor = ' + pFornecedor + ')' );

  if (pTipoProd <> EmptyStr) then
  begin
    DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add(' and (tb_nota_fiscal.nf_id in( select  tb_nota_fiscal_item.nfi_nota_fiscal                              ');
    DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('                               from tb_nota_fiscal_item                                                 ');
    DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('                                 left outer join tb_nota_fiscal_item_veic on (tb_nota_fiscal_item.nfi_empresa = tb_nota_fiscal_item_veic.nfiv_empresa)                                                   ');
    DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('                                 and (tb_nota_fiscal_item.nfi_nota_fiscal = tb_nota_fiscal_item_veic.nfiv_nota_fiscal) and (tb_nota_fiscal_item.nfi_sequencia = tb_nota_fiscal_item_veic.nfiv_sequencia) ');
    DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('                               where  (tb_nota_fiscal_item.nfi_empresa = tb_nota_fiscal.nf_empresa)                      ');
    DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('                                 and (tb_nota_fiscal_item.nfi_tipo_produto = '+QuotedStr(pTipoProd)+')      ');

    if (pChassi <> EmptyStr ) then
      DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('   and (tb_nota_fiscal_item_veic.nfiv_chassi = '+QuotedStr(pChassi)+')            ');

    DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add(' ))');
  end;

  if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial)) then
    DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add(' and (tb_nota_fiscal.nf_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );

  if (pProduto <> EmptyStr) then
    DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add(pProduto);

  if (pFormaRecebimento <> EmptyStr) then
  begin
    DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add(' and                                                                                 ');
    DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('    (exists (select tb_nota_fiscal_pgto.nfpg_nota_fiscal                             ');
    DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('             from tb_nota_fiscal_pgto                                                ');
    DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('             where                                                                   ');
    DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('                (tb_nota_fiscal_pgto.nfpg_empresa = tb_nota_fiscal.nf_empresa)       ');
    DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('              and                                                                    ');
    DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('                (tb_nota_fiscal_pgto.nfpg_nota_fiscal = tb_nota_fiscal.nf_id)        ');
    DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add(pFormaRecebimento);
    DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add('    ))                                                                               ');
  end;

  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Add(' order by tb_nota_fiscal.nf_id desc');

  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqlnfe.txt');

  DMNFCe.fdqryLISTA_NOTA_NFCE.Open();
end;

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

procedure IncluirSuprimentoSagria(pECF: Integer; pTipo, pEspecieMoeda, pObservacao: string; pValor: Currency; pCaixa: integer);
var
  Query: TFDQuery;
  vId: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' insert into TB_NFCE_SAN_SUP (NFCES_EMPRESA,           ');
    Query.SQL.Add('                              NFCES_ECF,               ');
    Query.SQL.Add('                              NFCES_ID,                ');
    Query.SQL.Add('                              NFCES_TIPO,              ');
    Query.SQL.Add('                              NFCES_DT_EMISSAO,        ');
    Query.SQL.Add('                              NFCES_DT_LANCAMENTO,     ');
    Query.SQL.Add('                              NFCES_ESPECIE_MOEDA,     ');
    Query.SQL.Add('                              NFCES_VALOR,             ');
    Query.SQL.Add('                              NFCES_USUARIO,           ');
    Query.SQL.Add('                              NFCES_OBS,               ');
    Query.SQL.Add('                              NFCES_CAIXA,             ');
    Query.SQL.Add('                              NFCES_STATUS)            ');
    Query.SQL.Add('                           values (:NFCES_EMPRESA,     ');
    Query.SQL.Add('                              :NFCES_ECF,              ');
    Query.SQL.Add('                              :NFCES_ID,               ');
    Query.SQL.Add('                              :NFCES_TIPO,             ');
    Query.SQL.Add('                              :NFCES_DT_EMISSAO,       ');
    Query.SQL.Add('                              :NFCES_DT_LANCAMENTO,    ');
    Query.SQL.Add('                              :NFCES_ESPECIE_MOEDA,    ');
    Query.SQL.Add('                              :NFCES_VALOR,            ');
    Query.SQL.Add('                              :NFCES_USUARIO,          ');
    Query.SQL.Add('                              :NFCES_OBS,              ');
    Query.SQL.Add('                              :NFCES_CAIXA,            ');
    Query.SQL.Add('                              :NFCES_STATUS)           ');

    vId := TGlobal.GetInstance.proximoID('TB_NFCE_SAN_SUP');

    Query.ParamByName('NFCES_EMPRESA').AsInteger          := TGlobal.GetInstance.EmpId;
    Query.ParamByName('NFCES_ECF').AsInteger              := pECF;
    Query.ParamByName('NFCES_ID').AsInteger               := vId;
    Query.ParamByName('NFCES_TIPO').AsString              := pTipo;
    Query.ParamByName('NFCES_DT_EMISSAO').AsDate          := getDate;
    Query.ParamByName('NFCES_DT_LANCAMENTO').AsDateTime   := getNow;
    Query.ParamByName('NFCES_ESPECIE_MOEDA').AsString     := pEspecieMoeda;
    Query.ParamByName('NFCES_VALOR').AsCurrency           := pValor;
    Query.ParamByName('NFCES_USUARIO').AsInteger          := TGlobal.GetInstance.UsuId;
    Query.ParamByName('NFCES_OBS').AsString               := pObservacao;
    Query.ParamByName('NFCES_CAIXA').AsInteger            := pCaixa;
    Query.ParamByName('NFCES_STATUS').AsString            := 'A';
    Query.ExecSQL;

    if (DMNFCe.fdtrnsNFCe.Active) then
      DMNFCe.fdtrnsNFCe.CommitRetaining;

    if (pCaixa > 0) then
      UClassNotaFiscalEmitida.MovimentarCaixa(pEspecieMoeda,
                                              pTipo,
                                              pValor,
                                              vId,
                                              pCaixa);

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
    vDescMoeda := 'CHEQUE';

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

//    if pOrigem = 'S' then
//    begin
//      ObjMovCaixa.MovDebitoCredito := 'D';
//      ObjMovCaixa.MovHistorico     := 'DEBITO REF ' +
//                                      vDescMoeda +
//                                      ' SUPRIMENTO: ' +
//                                      IntToStr(pIdOrigem);
//    end
//    else
//    if pOrigem = 'R' then
//    begin
//      ObjMovCaixa.MovDebitoCredito := 'C';
//      ObjMovCaixa.MovHistorico     := 'CREDITO REF ' +
//                                      vDescMoeda +
//                                      ' SANGRIA: ' +
//                                      IntToStr(pIdOrigem);
//    end;

    if pOrigem = 'S' then
    begin
      ObjMovCaixa.MovDebitoCredito := 'C';
      ObjMovCaixa.MovHistorico     := 'CREDITO REF ' +
                                      vDescMoeda +
                                      ' SUPRIMENTO: ' +
                                      IntToStr(pIdOrigem);
    end
    else
    if pOrigem = 'R' then
    begin
      ObjMovCaixa.MovDebitoCredito := 'D';
      ObjMovCaixa.MovHistorico     := 'DEBITO REF ' +
                                      vDescMoeda +
                                      ' SANGRIA: ' +
                                      IntToStr(pIdOrigem);
    end;

    ObjMovCaixa.MovObservacao    := EmptyStr;
    ObjMovCaixa.MovOrigem        := pOrigem;
    ObjMovCaixa.MovEspecieMoeda  := pMoeda;
    ObjMovCaixa.MovIdOrigem      := pIdOrigem;

    // Lançar movimentação conta bancária
    UClassMovimentoCaixa.IncluirMovimentacaoCaixa(ObjMovCaixa, DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida);
  finally
    FreeAndnil(ObjMovCaixa);
  end;
end;

procedure ImprimirSuprimentoSangria(pECF: Integer; pTipo, pEspecieMoeda, pObservacao: string; pValor: Currency);
begin
  try
    // Abro o arquivo para impressão
    if (pTipo = 'S') then
      DMNFCe.frxSangriaSuprimento.variables['vTitulo'] := QuotedStr('COMPROVANTE SUPRIMENTO')
    else
      DMNFCe.frxSangriaSuprimento.variables['vTitulo'] := QuotedStr('COMPROVANTE SANGRIA');

    DMNFCe.frxSangriaSuprimento.variables['vCaixa'] := QuotedStr(Copy(FormatFloat('000', DMNFCe.fdqryTB_NFCeECF_ID.AsInteger) + ' - ' + DMNFCe.fdqryTB_NFCeECF_DESCRICAO.AsString , 1, 48));
    DMNFCe.frxSangriaSuprimento.variables['vUsuario'] := QuotedStr(Copy(FormatFloat('000', TGlobal.GetInstance.UsuId) + ' - ' + TGlobal.GetInstance.UsuNome , 1, 48));
    DMNFCe.frxSangriaSuprimento.variables['vEspecie'] := QuotedStr(pEspecieMoeda);
    DMNFCe.frxSangriaSuprimento.variables['vValor'] := QuotedStr(FormatCurr('####,0.00', pValor));
    DMNFCe.frxSangriaSuprimento.variables['vDestino'] := QuotedStr(pObservacao);

    // Mostrar opção para escolher a impressora
    DMNFCe.frxSangriaSuprimento.PrintOptions.ShowDialog := True;
    DMNFCe.frxSangriaSuprimento.PrepareReport();
    DMNFCe.frxSangriaSuprimento.Print;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

function RetornaStatusUltimaNFCe(pNFCe: integer): string;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida;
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

function VerificarSeNFCeTemPgto(pNFCe: integer; pEspecieMoeda: string = ''): Integer;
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
    Query.SQL.Add('select count(*) as pQtde                                              ');
    Query.SQL.Add('from tb_nota_fiscal_pgto                                              ');
    Query.SQL.Add('where                                                                 ');
    Query.SQL.Add('  (tb_nota_fiscal_pgto.nfpg_empresa = :nfpg_empresa) and              ');

    if (pEspecieMoeda <> EmptyStr) then
      Query.SQL.Add('  (tb_nota_fiscal_pgto.nfpg_especie_moeda = ''PZ'') and             ');

    Query.SQL.Add('  (tb_nota_fiscal_pgto.nfpg_nota_fiscal = :nfpg_nota_fiscal)          ');

    Query.ParamByName('nfpg_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nfpg_nota_fiscal').AsInteger := pNFCe;
    Query.Open;
    Result := Query.FieldByName('pQtde').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AbrirQueryImpressaoPromissorias(pIdOrigem: Integer);
begin
  DMNFCe.fdqryIMP_PROMISSORIAS.Close;
  DMNFCe.fdqryIMP_PROMISSORIAS.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNFCe.fdqryIMP_PROMISSORIAS.ParamByName('rec_id_origem').AsInteger := pIdOrigem;
  DMNFCe.fdqryIMP_PROMISSORIAS.Open();
end;

procedure AbrirQueryImpressaoPromissoriasNFCe(pIdOrigem: Integer; pDocumento: string);
begin
  DMNFCe.fdqryIMP_PROMISSORIA_NFCE.Close;
  DMNFCe.fdqryIMP_PROMISSORIA_NFCE.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNFCe.fdqryIMP_PROMISSORIA_NFCE.ParamByName('rec_id_origem').AsInteger := pIdOrigem;
  DMNFCe.fdqryIMP_PROMISSORIA_NFCE.ParamByName('rec_documento').AsString := pDocumento;
  DMNFCe.fdqryIMP_PROMISSORIA_NFCE.Open();
end;

//xml contador
procedure AbrirQuerySelecionarXMLContador(pModelo, pSerie: Integer; pDataInicial, pDataFinal: TDate; pTipo: string);
var
  vSqlPadrao: string;
begin
  DMNotaFiscalEmitida.fdqryLISTA_XML_CONTADOR.Close;
  vSqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMNotaFiscalEmitida.fdqryLISTA_XML_CONTADOR);
  DMNotaFiscalEmitida.fdqryLISTA_XML_CONTADOR.SQL.Clear;
  DMNotaFiscalEmitida.fdqryLISTA_XML_CONTADOR.SQL.Add(vSqlPadrao);
  DMNotaFiscalEmitida.fdqryLISTA_XML_CONTADOR.SQL.Add('where (tb_nota_fiscal.nf_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');

  if pTipo = 'R' then
    DMNotaFiscalEmitida.fdqryLISTA_XML_CONTADOR.SQL.Add(' and (tb_natureza_operacao.nop_emitir_receber = ''R'')                           ')
  else
  if pTipo = 'E' then
    DMNotaFiscalEmitida.fdqryLISTA_XML_CONTADOR.SQL.Add(' and ((tb_nota_fiscal.nf_status = ''T'') or (tb_nota_fiscal.nf_status = ''E''))' );

//  DMNotaFiscalEmitida.fdqryLISTA_XML_CONTADOR.SQL.Add(' and ((tb_nota_fiscal.nf_status = ''T'') or (tb_nota_fiscal.nf_status = ''E''))' );

  if (pModelo > 0)then
    DMNotaFiscalEmitida.fdqryLISTA_XML_CONTADOR.SQL.Add(' and (tb_nota_fiscal.nf_modelo = ' + IntToStr(pModelo) + ')');

  if (pSerie > 0)then
    DMNotaFiscalEmitida.fdqryLISTA_XML_CONTADOR.SQL.Add(' and (tb_nota_fiscal.nf_serie = ' + IntToStr(pSerie) + ')');

  if (pDataFinal > 0)then
    DMNotaFiscalEmitida.fdqryLISTA_XML_CONTADOR.SQL.Add(' and (tb_nota_fiscal.nf_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and '+ TGlobal.GetInstance.DataSQL(pDataFinal) + ' ) ');

  DMNotaFiscalEmitida.fdqryLISTA_XML_CONTADOR.SQL.Add(' order by tb_nota_fiscal.nf_serie,  tb_nota_fiscal.nf_numero');

  DMNotaFiscalEmitida.fdqryLISTA_XML_CONTADOR.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sql.txt');

  DMNotaFiscalEmitida.fdqryLISTA_XML_CONTADOR.Open();
end;

procedure SelecionarXMLContador(pSelecao: string; pModelo, pSerie: Integer; pDataInicial, pDataFinal: TDate; pTipo: string);
var
  vQuery: TFDQuery;
begin
  vQuery := TFDQuery.Create(nil);
  try
    vQuery.Connection := DMBase.fdconBase;
    vQuery.Transaction := DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida;
    vQuery.Close;
    vQuery.SQL.Clear;
    vQuery.SQL.Add('   update tb_nota_fiscal set                                      ');
    vQuery.SQL.Add('    tb_nota_fiscal.nf_selecionado = ' + QuotedStr(pSelecao) +    '');
    vQuery.SQL.Add('where (tb_nota_fiscal.nf_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');

    if (pModelo > 0)then
      vQuery.SQL.Add(' and (tb_nota_fiscal.nf_modelo = ' + IntToStr(pModelo) + ')');

    if (pSerie > 0)then
      vQuery.SQL.Add(' and (tb_nota_fiscal.nf_serie = ' + IntToStr(pSerie) + ')');

    if (pDataFinal > 0)then
      vQuery.SQL.Add(' and (tb_nota_fiscal.nf_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and '+ TGlobal.GetInstance.DataSQL(pDataFinal) + ' ) ');

    vQuery.ExecSQL;
  finally
    if (DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active) then
      DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.CommitRetaining;
    vQuery.Close;
    FreeAndNil(vQuery);
  end;
end;

function RetornaTotalXMLContadorSelecionado(pModelo, pSerie: Integer; pDataInicial, pDataFinal: TDate; pTipo: string): Integer;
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
    Query.SQL.Add('select count(*) as pQtde                                              ');
    Query.SQL.Add('from tb_nota_fiscal                                                   ');
    Query.SQL.Add('  left outer join tb_natureza_operacao on (tb_nota_fiscal.nf_empresa = tb_natureza_operacao.nop_empresa) and (tb_nota_fiscal.nf_natureza_operacao = tb_natureza_operacao.nop_id) ');
    Query.SQL.Add('where (tb_nota_fiscal.nf_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');

    if pTipo = 'R' then
      Query.SQL.Add(' and (tb_natureza_operacao.nop_emitir_receber = ''R'')                           ')
    else
    if pTipo = 'E' then
      Query.SQL.Add(' and ((tb_nota_fiscal.nf_status = ''T'') or (tb_nota_fiscal.nf_status = ''E''))' );

    if (pModelo > 0)then
      Query.SQL.Add(' and (tb_nota_fiscal.nf_modelo = ' + IntToStr(pModelo) + ')');

    if (pSerie > 0)then
      Query.SQL.Add(' and (tb_nota_fiscal.nf_serie = ' + IntToStr(pSerie) + ')');

    if (pDataFinal > 0)then
      Query.SQL.Add(' and (tb_nota_fiscal.nf_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and '+ TGlobal.GetInstance.DataSQL(pDataFinal) + ' ) ');

    Query.Open;
    Result := Query.FieldByName('pQtde').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

function VerificaXMLAssinado(pModelo, pSerie: Integer; pDataInicial, pDataFinal: TDate; pTipo: string): Boolean;
var
  vRegistro, i: Integer;
  vProtocolo, vArq: string;
begin
  Result := False;
  // Verificar se Conponente esta Configurado
  if (DMNotaFiscalEmitida.fdqryLISTA_XML_CONTADORNF_MODELO.AsString <> '65') then
    UClassNotaFiscalEmitida.ConfigurarComponenteNFE
  else
     UClassNotaFiscalEmitida.ConfigurarComponenteNFE('NFCE');

  i := 0;

  // Preencher NF-e

  DMNotaFiscalEmitida.fdqryLISTA_XML_CONTADOR.First;
  while not(DMNotaFiscalEmitida.fdqryLISTA_XML_CONTADOR.Eof) do
  begin

    vProtocolo := EmptyStr;
    i := i + 1;

    frmManEnviarXMLContador.lblStatus.Caption := ('AGUARDE... VERIFICANDO SE TODOS OS XML ESTÃO ASSINADOS.' +
                                                  sLineBreak +
                                                  FormatFloat('#######0', i) +
                                                  ' de ' +
                                                  FormatFloat('#######0', DMNotaFiscalEmitida.fdqryLISTA_XML_CONTADOR.RecordCount));
    frmManEnviarXMLContador.lblStatus.Refresh;

    if (vModelo <> 57) then
    begin
      DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.LoadFromString(DMNotaFiscalEmitida.fdqryLISTA_XML_CONTADORNFE_XML.AsString);

      if not(DMNotaFiscalEmitida.fdqryLISTA_XML_CONTADORNFE_XML.AsString = EmptyStr) then
      begin
        with (DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Items[0].NFe) do
          vProtocolo := procNFe.nProt;

        try
          if (DMNotaFiscalEmitida.fdqryLISTA_XML_CONTADORNFE_CAMINHO_XML.AsString = EmptyStr) then
          begin
            DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.GravarXML();
            DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Items[0].GravarXML();

            vArq := DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Items[0].NomeArq;

            UClassNotaFiscalEmitida.AlterarCaminhoXML(DMNotaFiscalEmitida.fdqryLISTA_XML_CONTADORNF_ID.AsInteger,
                                                      vArq,
                                                      DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida);
            Result := True;
          end;

          DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Clear;

          DMNotaFiscalEmitida.fdqryLISTA_XML_CONTADOR.Edit;
            DMNotaFiscalEmitida.fdqryLISTA_XML_CONTADORNF_XML_VALIDADO.AsString := 'S';
          DMNotaFiscalEmitida.fdqryLISTA_XML_CONTADOR.Post;
        except

        end;

        if (Trim(vProtocolo) = EmptyStr) then
        begin
          UClassNotaFiscalEmitida115.AtualizasStatusTodasNotas(DMNotaFiscalEmitida.fdqryLISTA_XML_CONTADORNF_ID.AsInteger);

          DMNotaFiscalEmitida.fdqryLISTA_XML_CONTADOR.Edit;
            DMNotaFiscalEmitida.fdqryLISTA_XML_CONTADORNF_XML_VALIDADO.AsString := 'N';
          DMNotaFiscalEmitida.fdqryLISTA_XML_CONTADOR.Post;
        end;
      end
      else
      begin
        DMNotaFiscalEmitida.fdqryLISTA_XML_CONTADOR.Edit;
          DMNotaFiscalEmitida.fdqryLISTA_XML_CONTADORNF_XML_VALIDADO.AsString := 'N';
        DMNotaFiscalEmitida.fdqryLISTA_XML_CONTADOR.Post;
      end;
    end
    else
    begin
      DMNotaFiscalEmitida.fdqryLISTA_XML_CONTADOR.Edit;
        DMNotaFiscalEmitida.fdqryLISTA_XML_CONTADORNF_XML_VALIDADO.AsString := 'S';
      DMNotaFiscalEmitida.fdqryLISTA_XML_CONTADOR.Post;
    end;

    DMNotaFiscalEmitida.fdqryLISTA_XML_CONTADOR.Next;
  end;
end;

function RetornarDadosDuplicidade(pCampo, pRetorno: string): string;
var
  sPos: Integer;
begin
  sPos  :=  Pos(pCampo, pRetorno);

  if not(TGlobal.GetInstance.EmpnAssincronoSincrono = 'S') then
  begin
    if (pCampo = 'cNF') then
      Result := Copy(Copy(pRetorno, 71 , 44), 36, 8)
    else
    if (pCampo = '[chNFe:') then
      Result := TGlobal.GetInstance.SubstituirCaracterEspecial(Trim(Copy(pRetorno, (sPos + 7) , 45)), False)
    else
    if (pCampo = '[nRec:') then
      Result := Copy(pRetorno, sPos + 6 , 15)
    else
    if (pCampo = 'NF-e') then
      Result := Copy(pRetorno, (sPos + 4) , 44);
  end
  else
  begin
    if (pCampo = 'cNF') then
      Result := Copy(Copy(pRetorno, 71 , 44), 36, 8)
    else
    if (pCampo = '[chNFe:') then
      Result := TGlobal.GetInstance.SubstituirCaracterEspecial(Trim(Copy(pRetorno, (sPos + 7) , 45)), False)
    else
    if (pCampo = '[nRec:') then
      Result := Copy(pRetorno, sPos + 6 , 15)
    else
    if (pCampo = 'NF-e') then
      Result := Copy(pRetorno, (sPos + 6) , 45);
  end;
end;

procedure AlteraValorProdutoNFCeItem(pValor: Currency);
var
  Query: TFDQuery;
  vObjProdutoDes: TProduto;
begin
  Query := TFDQuery.Create(nil);
  try
    vObjProdutoDes := UClassProduto.RetornarDadosProdutoFrenteFiscal(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_PRODUTO.AsInteger);

    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update tb_nota_fiscal_item set                                         ');
    Query.SQL.Add('   tb_nota_fiscal_item.nfi_valor_unitario  = :pValor,                   ');
    Query.SQL.Add('   tb_nota_fiscal_item.nfi_valor_sub_total = :pValorSubTotal,           ');
    Query.SQL.Add('   tb_nota_fiscal_item.nfi_status          = :pStatus,                  ');
    Query.SQL.Add('   tb_nota_fiscal_item.nfi_valor_total     = :pValorTotalItem           ');
    Query.SQL.Add(' where (tb_nota_fiscal_item.nfi_empresa = :nfi_empresa) and             ');
    Query.SQL.Add('       (tb_nota_fiscal_item.nfi_nota_fiscal = :nfi_nota_fiscal) and     ');
    Query.SQL.Add('       (tb_nota_fiscal_item.nfi_sequencia = :nfi_sequencia)             ');
    Query.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;

    Query.ParamByName('nfi_nota_fiscal').AsInteger := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
    Query.ParamByName('nfi_sequencia').AsInteger := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_SEQUENCIA.AsInteger;
    Query.ParamByName('pValor').AsCurrency := pValor;
    Query.ParamByName('pValorTotalItem').AsCurrency := TGlobal.GetInstance.Arredondar(((pValor * DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_QUANTIDADE.AsCurrency)
                                                         - DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_DESCONTO.AsCurrency
                                                         + DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_DESPESAS.AsCurrency), 2);

    Query.ParamByName('pValorSubTotal').AsCurrency  := TGlobal.GetInstance.Arredondar((pValor * DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_QUANTIDADE.AsCurrency), 2);

    if (vObjProdutoDes.PrdAplicaDesconto = 'N') then
      Query.ParamByName('pStatus').AsString           := 'X'
    else
      Query.ParamByName('pStatus').AsString           := 'L';
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
    FreeAndNil(vObjProdutoDes);
  end;
  if (DMOrcamento.fdtrnsOrcamento.Active) then
    DMOrcamento.fdtrnsOrcamento.CommitRetaining;
end;

function VerificaSeTemEstoque(): Currency;
var
  vProduto: TProduto;
begin
  Result := 0;
  vProduto := UClassProduto.RetornarDadosProduto(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO.AsInteger);
  try
    Result := (vProduto.PrdEstoque - DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_ESTOQUE.AsCurrency);
  finally
    FreeAndNil(vProduto);
  end;
end;

function VerificaSeProdutoPodeserFracionado(pQtde: Currency): Boolean;
var
  vProdFracao, vNFCe: Integer;
begin
  Result := True;

  if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ECF.AsInteger > 0) then
    vNFCe := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ECF.AsInteger
  else
    vNFCe := UClassNotaFiscalEmitida.CarregarConfiguracaoECF;

  //Verifico se posso vender fracionado
  vProdFracao := UClassNotaFiscalEmitida.VerificaSeProdutoFracionado(vNFCe,
                                                                     DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_UNIDADE.AsString);

  if ((vProdFracao = 0) and (Frac(pQtde) > 0)) then
  begin
    MostrarMensagem('Produto não pode ser fracionado.');
    Result := False;
  end;
end;

function CarregarConfiguracaoECF(): Integer;
var
  vArquivoINI: TIniFile;
  vCaminhoINI: string;
  vECF, vSerieNFCe: Integer;
begin
  vCaminhoINI := ExtractFilePath(Application.ExeName) + 'ECF\' + TGlobal.GetInstance.EmpCnpj + '\ConfiguraORC.Ini';
  if not FileExists(vCaminhoINI) then
    Exit;
  vArquivoINI := TIniFile.Create(vCaminhoINI);
  try
    Result := vArquivoINI.ReadInteger ('ECF', 'Ecf_ID', vECF);
    if not(DMOrcamento.fdqryTB_ECFECF_ID.AsInteger > 0) then
    begin
      DMOrcamento.fdqryTB_ECF.Close;;
      Exit;
    end;
  finally
    FreeAndNil(vArquivoINI);
  end;
end;

procedure AtualizarDadosNFCeSEFAZ(pChave, pProtocolo: string; pIdNFCe, pCNF: Integer);
var
  vQuery: TFDQuery;
begin
  vQuery := TFDQuery.Create(nil);
  try
    vQuery.Connection := DMBase.fdconBase;
    vQuery.Transaction := DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida;
    vQuery.Close;
    vQuery.SQL.Clear;
    vQuery.SQL.Add('   update tb_nota_fiscal_nfe set                         ');
    vQuery.SQL.Add('    tb_nota_fiscal_nfe.nfe_chave_acesso = :pChave,       ');
    vQuery.SQL.Add('    tb_nota_fiscal_nfe.nfe_protocolo_aut = :pProtocolo,  ');
    vQuery.SQL.Add('    tb_nota_fiscal_nfe.nfe_cnf = :pCNF                   ');
    vQuery.SQL.Add('where (tb_nota_fiscal_nfe.nfe_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');
    vQuery.SQL.Add(' and (tb_nota_fiscal_nfe.nfe_notafiscal = :pNota)       ');
    vQuery.ParamByName('pChave').AsString := pChave;
    vQuery.ParamByName('pProtocolo').AsString := pProtocolo;
    vQuery.ParamByName('pCNF').AsInteger := pCNF;
    vQuery.ParamByName('pNota').AsInteger := pIdNFCe;
    vQuery.ExecSQL;
  finally
    if (DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active) then
      DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.CommitRetaining;
    vQuery.Close;
    FreeAndNil(vQuery);
  end;
end;

procedure AlteraTipoEmissaoNFCe(pTipo: Integer);
var
  Query: TFDQuery;
begin
  try
    Query             := TFDQuery.Create(nil);
    Query.Connection  := DMBase.fdconBase;
    Query.Transaction := DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida;
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_EMP_CONF_NFE                                 ');
    Query.SQL.Add(' set EMPN_GERAL_FORMA_EMISSAO_NFCE = :pTipo             ');
    Query.SQL.Add(' where (EMPN_EMPRESA = :EMPN_EMPRESA)                   ');
    Query.ParamByName('EMPN_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pTipo').AsInteger        := pTipo;
    Query.ExecSQL;
    Query.Close;
    // Comitar
    if (DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active) then
      DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.CommitRetaining;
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
    Query.Transaction := DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida;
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

procedure MovimentarEstoqueItemNF(pAcao : string; pNFCe, pSegItem, pProduto, pGrade: Integer; pQtde: Currency; pCustoDia: Currency = 0);
var
  objProdutoMov: TProdutoItem;
begin
  // Alimentar Objeto ProdutoItem para inclusão do registro de Movimentação
  objProdutoMov := TProdutoItem.Create;
  try
    objProdutoMov.PrdmProduto          := pProduto;

    objProdutoMov.PrdmOrigemMovimento  := 'NFC-E';

    objProdutoMov.PrdmOrigemNumero     := pNFCe;
    objProdutoMov.PrdmOrigemItem       := pSegItem;
    objProdutoMov.PrdmUsuario          := TGlobal.GetInstance.UsuId;
    objProdutoMov.PrdmQuantidade       := pQtde;
    objProdutoMov.PrdmDtLancamento     := getNow();
    objProdutoMov.PrdmCustoDia         := pCustoDia;

    if (pAcao = 'I') or (pAcao = 'A') then
    begin
      objProdutoMov.PrdmDtMovimento      := getNow;
      objProdutoMov.PrdmTipo             := 'SAI';

      objProdutoMov.PrdmHistorico        := 'SAÍDA REFERENTE A NFC-E: '+ IntToStr(pNFCe);
    end
    else
    // Se for Cancelamento
    if (pAcao = 'C') then
    begin
      objProdutoMov.PrdmDtMovimento      := Date;
      // Se for Cancelamento de uma nota de Saída lança movimentação de Entrada
      objProdutoMov.PrdmTipo           := 'ENT';

      objProdutoMov.PrdmHistorico      := 'ENTRADA REFERENTE AO CANCELAMENTO DA NFC-E: '+ IntToStr(pNFCe);
    end;
    // Incluir Movimentação para o Produto
    UClassProduto.IncluirMovimentacaoProdutoNF(objProdutoMov, DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida);
  finally
    FreeAndNil(objProdutoMov);
  end;
end;

function RetornarQtdeTotalItens(pId: Integer): Currency;
var
  Query: TFDQuery;
  vProximoNumero: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBase.fdtrnsBase;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                                           ');
    Query.SQL.Add('     sum(coalesce(tb_nota_fiscal_item.nfi_quantidade, 0)) as nfi_quantidade     ');
    Query.SQL.Add(' from tb_nota_fiscal_item                                                         ');
    Query.SQL.Add(' where                                                                            ');
    Query.SQL.Add('    (                                                                             ');
    Query.SQL.Add('       (tb_nota_fiscal_item.nfi_empresa = :nfi_empresa)                         ');
    Query.SQL.Add('    and                                                                           ');
    Query.SQL.Add('       (tb_nota_fiscal_item.nfi_nota_fiscal = :nfi_nota_fiscal)                 ');
    Query.SQL.Add('    )                                                                             ');
    Query.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nfi_nota_fiscal').AsInteger := pId;
    Query.Open;
    Result := Query.FieldByName('nfi_quantidade').AsCurrency;
  finally
    FreeAndNil(Query);
  end;
end;

function RetornaUltimoNumeroNF(pModelo: string; pSerie: Integer): Integer;
var
  Query: TFDQuery;
  vProximoNumero: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBase.fdtrnsBase;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_nota_fiscal_numero.nfn_numero), 0) + 1 numero ');
    Query.SQL.Add('from tb_nota_fiscal_numero                                           ');
    Query.SQL.Add('where                                                                ');
    Query.SQL.Add('  (tb_nota_fiscal_numero.nfn_empresa = :nfn_empresa)                 ');
    Query.SQL.Add('  and (tb_nota_fiscal_numero.nfn_modelo = :nfn_modelo)               ');
    Query.SQL.Add('  and (tb_nota_fiscal_numero.nfn_serie = :nfn_serie)                 ');
    Query.SQL.Add('  and (tb_nota_fiscal_numero.nfn_ambiente = :nfn_ambiente)           ');

    Query.ParamByName('nfn_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nfn_modelo').AsString := pModelo;
    Query.ParamByName('nfn_serie').AsInteger := pSerie;

    if (pModelo <> '65') then
      Query.ParamByName('nfn_ambiente').AsInteger := TGlobal.GetInstance.EmpnWsAmbiente
    else
      Query.ParamByName('nfn_ambiente').AsInteger := TGlobal.GetInstance.EmpnWsAmbienteNFCe; // Ambiente de Transmissão informado na Configuração da Empresa

    Query.Open;                                                                          // 1 - PRODUÇÃO  2 - HOMOLOGAÇÃO

    if (UClassNotaFiscalEmitida.RetornaNumeroUltimaInutilizacao(pModelo, pSerie) >= Query.FieldByName('numero').AsInteger) then
      vProximoNumero := UClassNotaFiscalEmitida.RetornaNumeroUltimaInutilizacao(pModelo, pSerie) + 1
    else
      vProximoNumero := Query.FieldByName('numero').AsInteger;

   if (DMBase.fdtrnsBase.Active) then
     DMBase.fdtrnsBase.Commit;
  finally
    FreeAndNil(Query);
  end;
  Result := vProximoNumero;
end;

procedure IncluirNotaReferenciada(pNota: Integer; pChave: string);
var
  Query: TFDQuery;
begin
  try
    Query             := TFDQuery.Create(nil);
    Query.Connection  := DMBase.fdconBase;
    Query.Transaction := DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida;
    Query.SQL.Clear;
    Query.SQL.Add(' update or insert into TB_NOTA_FISCAL_REFERENCIADA (NFR_EMPRESA, NFR_NOTA_FISCAL, NFR_CHAVE_ACESSO)     ');
    Query.SQL.Add('                                            values (:NFR_EMPRESA, :NFR_NOTA_FISCAL, :NFR_CHAVE_ACESSO)  ');
    Query.SQL.Add('                                            matching (NFR_EMPRESA, NFR_NOTA_FISCAL, NFR_CHAVE_ACESSO)   ');
    Query.ParamByName('NFR_EMPRESA').AsInteger     := TGlobal.GetInstance.EmpId;
    Query.ParamByName('NFR_NOTA_FISCAL').AsInteger := pNota;
    Query.ParamByName('NFR_CHAVE_ACESSO').AsString := pChave;
    Query.ExecSQL;
    Query.Close;
    // Comitar
    if (DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active) then
      DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.CommitRetaining;
  finally
    FreeAndNil(Query);
  end;
end;

procedure ExcluirNotaReferenciada(pNota: Integer; pChave: string);
var
  Query: TFDQuery;
begin
  try
    Query             := TFDQuery.Create(nil);
    Query.Connection  := DMBase.fdconBase;
    Query.Transaction := DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from TB_NOTA_FISCAL_REFERENCIADA           ');
    Query.SQL.Add(' where (NFR_EMPRESA = :NFR_EMPRESA) and            ');
    Query.SQL.Add('       (NFR_NOTA_FISCAL = :NFR_NOTA_FISCAL) and    ');
    Query.SQL.Add('       (NFR_CHAVE_ACESSO = :NFR_CHAVE_ACESSO)      ');
    Query.ParamByName('NFR_EMPRESA').AsInteger     := TGlobal.GetInstance.EmpId;
    Query.ParamByName('NFR_NOTA_FISCAL').AsInteger := pNota;
    Query.ParamByName('NFR_CHAVE_ACESSO').AsString := pChave;
    Query.ExecSQL;
    Query.Close;
    // Comitar
    if (DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active) then
      DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.CommitRetaining;
  finally
    FreeAndNil(Query);
  end;
end;

// Notas Referenciadas
procedure AbrirQueryListaReferenciada(pAberturaItem: TParametro);
begin
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_REF.Close;
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_REF.ParamByName('nfr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_REF.ParamByName('nfr_nota_fiscal').AsInteger := pAberturaItem.pInteger01;
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_REF.Open();
end;

function RetornarNotasFiscaisReferenciadas(): string;
var
  vNotas: string;
begin
  vNotas := EmptyStr;
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_REF.First;
  while not(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_REF.Eof) do
  begin
    vNotas := vNotas + DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_REFNFR_CHAVE_ACESSO.AsString;

    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_REF.Next;

    if not(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_REF.Eof) then
      vNotas := vNotas + ', ';
  end;

  Result := vNotas;
end;

function BuscarInscricaoST(): string;
var
  Query: TFDQuery;
  ObjCliente: TCliente;
begin
  Result := EmptyStr;
  Query := TFDQuery.Create(nil);
  try
    ObjCliente := UClassCliente.RetornarDadosCliente(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger,
                                                     '',
                                                     DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString);

    if (ObjCliente.CliId > 0) then
    begin
      Query.Connection := DMBase.fdconBase;
      Query.Transaction := DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida;
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add(' select tb_ie_substituto.ies_ie_st                  ');
      Query.SQL.Add(' from tb_ie_substituto                              ');
      Query.SQL.Add(' where                                              ');
      Query.SQL.Add('     (tb_ie_substituto.ies_empresa = :ies_empresa)  ');
      Query.SQL.Add('   and                                              ');
      Query.SQL.Add('     (tb_ie_substituto.ies_estado = :ies_estado)    ');
      Query.ParamByName('ies_empresa').AsInteger := TGlobal.GetInstance.EmpId;
      Query.ParamByName('ies_estado').AsString := ObjCliente.CliCidade.CidUF;
      Query.Open;
      if (Query.RecordCount > 0) then
        Result := Query.FieldByName('ies_ie_st').AsString;
      Query.Close;
    end;
  finally
    FreeAndNil(Query);
    FreeAndNil(ObjCliente);
  end;
end;

//PowerBi
procedure AbrirQueryRelatorioPowerBi(pProduto,
                                     pGrupo,
                                     pSubGrupo,
                                     pMarca: string;
                                     pDtInicial,
                                     pDtFinal: TDate);
begin
  DMNotaFiscalEmitida.fdqryRelPowerBi.Close;
  DMNotaFiscalEmitida.fdqryRelPowerBi.SQL.Clear;
  DMNotaFiscalEmitida.fdqryRelPowerBi.SQL.Add('  select                                                                                         ');
  DMNotaFiscalEmitida.fdqryRelPowerBi.SQL.Add('      tb_nota_fiscal.nf_id,                                                                      ');
  DMNotaFiscalEmitida.fdqryRelPowerBi.SQL.Add('      tb_nota_fiscal.nf_dt_emissao,                                                              ');
  DMNotaFiscalEmitida.fdqryRelPowerBi.SQL.Add('      tb_nota_fiscal.nf_numero,                                                                  ');
  DMNotaFiscalEmitida.fdqryRelPowerBi.SQL.Add('      tb_nota_fiscal.nf_cliente,                                                                 ');
  DMNotaFiscalEmitida.fdqryRelPowerBi.SQL.Add('      tb_cliente.cli_rsocial_nome,                                                               ');
  DMNotaFiscalEmitida.fdqryRelPowerBi.SQL.Add('      tb_cliente.cli_fantasia_apelido,                                                           ');
  DMNotaFiscalEmitida.fdqryRelPowerBi.SQL.Add('      tb_cliente.cli_cnpj_cpf,                                                                   ');
  DMNotaFiscalEmitida.fdqryRelPowerBi.SQL.Add('      tb_cliente.cli_endereco,                                                                   ');
  DMNotaFiscalEmitida.fdqryRelPowerBi.SQL.Add('      tb_cliente.cli_numero,                                                                     ');
  DMNotaFiscalEmitida.fdqryRelPowerBi.SQL.Add('      tb_cidade.cid_nome,                                                                        ');
  DMNotaFiscalEmitida.fdqryRelPowerBi.SQL.Add('      tb_cliente.cli_telefone,                                                                   ');
  DMNotaFiscalEmitida.fdqryRelPowerBi.SQL.Add('      tb_cliente.cli_cep,                                                                        ');
  DMNotaFiscalEmitida.fdqryRelPowerBi.SQL.Add('      tb_estado.est_sigla,                                                                       ');
  DMNotaFiscalEmitida.fdqryRelPowerBi.SQL.Add('      tb_nota_fiscal_item.nfi_produto,                                                           ');
  DMNotaFiscalEmitida.fdqryRelPowerBi.SQL.Add('      tb_nota_fiscal_item.nfi_descricao,                                                         ');
  DMNotaFiscalEmitida.fdqryRelPowerBi.SQL.Add('      (select first 1 tb_prod_codigo_barras.prdc_cod_barras from tb_prod_codigo_barras           ');
  DMNotaFiscalEmitida.fdqryRelPowerBi.SQL.Add('       where (tb_prod_codigo_barras.prdc_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' ) ');
  DMNotaFiscalEmitida.fdqryRelPowerBi.SQL.Add('         and (tb_prod_codigo_barras.prdc_produto = tb_nota_fiscal_item.nfi_produto)              ');
  DMNotaFiscalEmitida.fdqryRelPowerBi.SQL.Add('         and (tb_prod_codigo_barras.prdc_principal =  ''S'')                                     ');
  DMNotaFiscalEmitida.fdqryRelPowerBi.SQL.Add('      ) as prd_cod_barras,                                                                       ');
  DMNotaFiscalEmitida.fdqryRelPowerBi.SQL.Add('      tb_prod_grupo.pgru_descricao,                                                              ');
  DMNotaFiscalEmitida.fdqryRelPowerBi.SQL.Add('      tb_prod_marca.pmar_descricao,                                                              ');
  DMNotaFiscalEmitida.fdqryRelPowerBi.SQL.Add('      tb_vendedor.vdr_fantasia_apelido,                                                          ');
  DMNotaFiscalEmitida.fdqryRelPowerBi.SQL.Add('      tb_cliente_grupo.clig_descricao,                                                           ');
  DMNotaFiscalEmitida.fdqryRelPowerBi.SQL.Add('      avg(tb_nota_fiscal_item.nfi_valor_unitario) as nfi_valor_unitario,                         ');
  DMNotaFiscalEmitida.fdqryRelPowerBi.SQL.Add('      sum(tb_nota_fiscal_item.nfi_valor_total) as nfi_valor_total,                               ');
  DMNotaFiscalEmitida.fdqryRelPowerBi.SQL.Add('      sum(tb_nota_fiscal_item.nfi_quantidade) as nfi_quantidade                                  ');
  DMNotaFiscalEmitida.fdqryRelPowerBi.SQL.Add('  from tb_nota_fiscal_item                                                                       ');
  DMNotaFiscalEmitida.fdqryRelPowerBi.SQL.Add('     left outer join tb_nota_fiscal on (tb_nota_fiscal_item.nfi_empresa = tb_nota_fiscal.nf_empresa) and (tb_nota_fiscal_item.nfi_nota_fiscal = tb_nota_fiscal.nf_id) ');
  DMNotaFiscalEmitida.fdqryRelPowerBi.SQL.Add('     left outer join tb_vendedor on (tb_nota_fiscal.nf_empresa = tb_vendedor.vdr_empresa) and (tb_nota_fiscal.nf_vendedor = tb_vendedor.vdr_id)                       ');
  DMNotaFiscalEmitida.fdqryRelPowerBi.SQL.Add('     left outer join tb_natureza_operacao on (tb_nota_fiscal.nf_empresa = tb_natureza_operacao.nop_empresa) and (tb_nota_fiscal.nf_natureza_operacao = tb_natureza_operacao.nop_id) ');
  DMNotaFiscalEmitida.fdqryRelPowerBi.SQL.Add('     left outer join tb_cliente on (tb_nota_fiscal.nf_empresa = tb_cliente.cli_empresa) and (tb_nota_fiscal.nf_cliente = tb_cliente.cli_id)                           ');
  DMNotaFiscalEmitida.fdqryRelPowerBi.SQL.Add('     left outer join tb_cliente_grupo on (tb_cliente.cli_empresa = tb_cliente_grupo.clig_empresa) and (tb_cliente.cli_grupo = tb_cliente_grupo.clig_id)               ');
  DMNotaFiscalEmitida.fdqryRelPowerBi.SQL.Add('     left outer join tb_produto on (tb_nota_fiscal_item.nfi_empresa = tb_produto.prd_empresa ) and (tb_nota_fiscal_item.nfi_produto = tb_produto.prd_id)              ');
  DMNotaFiscalEmitida.fdqryRelPowerBi.SQL.Add('     left outer join tb_prod_grupo on (tb_produto.prd_empresa = tb_prod_grupo.pgru_empresa) and (tb_produto.prd_grupo = tb_prod_grupo.pgru_id)                        ');
  DMNotaFiscalEmitida.fdqryRelPowerBi.SQL.Add('     left outer join tb_prod_marca on (tb_produto.prd_empresa = tb_prod_marca.pmar_empresa) and (tb_produto.prd_marca = tb_prod_marca.pmar_id)                        ');
  DMNotaFiscalEmitida.fdqryRelPowerBi.SQL.Add('     left outer join tb_cidade on (tb_cidade.cid_id = tb_cliente.cli_cidade)                                                                                          ');
  DMNotaFiscalEmitida.fdqryRelPowerBi.SQL.Add('     left outer join tb_estado on (tb_cidade.cid_estado = tb_estado.est_id)                                                                                           ');

  DMNotaFiscalEmitida.fdqryRelPowerBi.SQL.Add(' where (tb_nota_fiscal_item.nfi_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');
  DMNotaFiscalEmitida.fdqryRelPowerBi.SQL.Add(' and ((tb_nota_fiscal.nf_status = ''T'') or (tb_nota_fiscal.nf_status = ''E''))' );
  DMNotaFiscalEmitida.fdqryRelPowerBi.SQL.Add(' and (tb_nota_fiscal.nf_finalidade = 1)                                  ');
  DMNotaFiscalEmitida.fdqryRelPowerBi.SQL.Add(' and (tb_natureza_operacao.nop_emitir_receber = ''E'')' );
  //DMNotaFiscalEmitida.fdqryRelPowerBi.SQL.Add(' and (tb_nota_fiscal.nf_entrada_saida = ' + QuotedStr('S') + ')' );

  //Produto
  if (pProduto <> EmptyStr) then
    DMNotaFiscalEmitida.fdqryRelPowerBi.SQL.Add('                                     and (tb_nota_fiscal_item.nfi_produto = ' + pProduto + ')                         ');

  if (pGrupo <> EmptyStr) then
    DMNotaFiscalEmitida.fdqryRelPowerBi.SQL.Add('                                     and (tb_produto.prd_grupo = ' + pGrupo + ')                                      ');

  if (pSubGrupo <> EmptyStr) then
    DMNotaFiscalEmitida.fdqryRelPowerBi.SQL.Add('                                     and (tb_produto.prd_subgrupo = ' + pSubGrupo + ')                                      ');

  if (pMarca <> EmptyStr) then
    DMNotaFiscalEmitida.fdqryRelPowerBi.SQL.Add('                                     and (tb_produto.prd_marca = ' + pMarca + ')                                      ');

  if ((pDtInicial  > 0) and (pDtFinal >= pDtInicial)) then
    DMNotaFiscalEmitida.fdqryRelPowerBi.SQL.Add(' and (tb_nota_fiscal.nf_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDtInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDtFinal) + ')' );

  DMNotaFiscalEmitida.fdqryRelPowerBi.SQL.Add(' group by 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20');
  DMNotaFiscalEmitida.fdqryRelPowerBi.SQL.Add(' order by tb_nota_fiscal_item.nfi_produto    ');

  DMNotaFiscalEmitida.fdqryRelPowerBi.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqlrelnfcfop.txt');

  DMNotaFiscalEmitida.fdqryRelPowerBi.Open();
end;

procedure AbrirQueryRelatorioCTe(pDataInicial, pDataFinal: TDate; pNatOp, pTransportador: string);
begin
  DMNotaFiscalEmitida.fdqryRel_NF_Frete.Close;
  DMNotaFiscalEmitida.fdqryRel_NF_Frete.SQL.Clear;

  DMNotaFiscalEmitida.fdqryRel_NF_Frete.SQL.Add(' select                                                                                                    ');
  DMNotaFiscalEmitida.fdqryRel_NF_Frete.SQL.Add('     (select count(*)                                                                                      ');
  DMNotaFiscalEmitida.fdqryRel_NF_Frete.SQL.Add('      from tb_nota_fiscal tb_ref                                                                           ');
  DMNotaFiscalEmitida.fdqryRel_NF_Frete.SQL.Add('      where                                                                                                ');
  DMNotaFiscalEmitida.fdqryRel_NF_Frete.SQL.Add('          (tb_ref.nf_empresa = tb_nota_fiscal.nf_empresa)                                                  ');
  DMNotaFiscalEmitida.fdqryRel_NF_Frete.SQL.Add('        and                                                                                                ');
  DMNotaFiscalEmitida.fdqryRel_NF_Frete.SQL.Add('          (tb_ref.nf_nfe_referenciada = tb_nota_fiscal.nf_nfe_referenciada)                                ');
  DMNotaFiscalEmitida.fdqryRel_NF_Frete.SQL.Add('        and                                                                                                ');
  DMNotaFiscalEmitida.fdqryRel_NF_Frete.SQL.Add('          (tb_ref.nf_modelo = ''57'')                                                                      ');
  DMNotaFiscalEmitida.fdqryRel_NF_Frete.SQL.Add('        and                                                                                                ');
  DMNotaFiscalEmitida.fdqryRel_NF_Frete.SQL.Add('          (tb_ref.nf_data_saida between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );
  DMNotaFiscalEmitida.fdqryRel_NF_Frete.SQL.Add('     ) as qtde_ref,                                                                                        ');
  DMNotaFiscalEmitida.fdqryRel_NF_Frete.SQL.Add('     substring(tb_nota_fiscal.nf_nfe_referenciada from 26 for 9) as num_ref,                               ');
  DMNotaFiscalEmitida.fdqryRel_NF_Frete.SQL.Add('     tb_ref.nf_valor_total as nf_ref_valor_total,                                                          ');
  DMNotaFiscalEmitida.fdqryRel_NF_Frete.SQL.Add('     tb_ref.nf_valor_frete as nf_ref_valor_frete,                                                          ');
  DMNotaFiscalEmitida.fdqryRel_NF_Frete.SQL.Add('     tb_nota_fiscal.nf_id,                                                                                 ');
  DMNotaFiscalEmitida.fdqryRel_NF_Frete.SQL.Add('     tb_cliente.cli_rsocial_nome,                                                                          ');
  DMNotaFiscalEmitida.fdqryRel_NF_Frete.SQL.Add('     coalesce(tb_transportador.transp_rsocial_nome, ''NAO INFORMADO'') as transp_rsocial_nome,             ');
  DMNotaFiscalEmitida.fdqryRel_NF_Frete.SQL.Add('     tb_nota_fiscal.nf_entrada_saida,                                                                      ');
  DMNotaFiscalEmitida.fdqryRel_NF_Frete.SQL.Add('     tb_nota_fiscal.nf_modelo,                                                                             ');
  DMNotaFiscalEmitida.fdqryRel_NF_Frete.SQL.Add('     tb_nota_fiscal.nf_serie,                                                                              ');
  DMNotaFiscalEmitida.fdqryRel_NF_Frete.SQL.Add('     tb_nota_fiscal.nf_subserie,                                                                           ');
  DMNotaFiscalEmitida.fdqryRel_NF_Frete.SQL.Add('     tb_nota_fiscal.nf_numero,                                                                             ');
  DMNotaFiscalEmitida.fdqryRel_NF_Frete.SQL.Add('     tb_nota_fiscal.nf_dt_emissao,                                                                         ');
  DMNotaFiscalEmitida.fdqryRel_NF_Frete.SQL.Add('     tb_nota_fiscal.nf_dt_lancamento,                                                                      ');
  DMNotaFiscalEmitida.fdqryRel_NF_Frete.SQL.Add('     tb_nota_fiscal.nf_natureza_operacao,                                                                  ');
  DMNotaFiscalEmitida.fdqryRel_NF_Frete.SQL.Add('     tb_nota_fiscal.nf_pedido_venda,                                                                       ');
  DMNotaFiscalEmitida.fdqryRel_NF_Frete.SQL.Add('     tb_nota_fiscal.nf_pedido_compra,                                                                      ');
  DMNotaFiscalEmitida.fdqryRel_NF_Frete.SQL.Add('     tb_nota_fiscal.nf_data_saida,                                                                         ');
  DMNotaFiscalEmitida.fdqryRel_NF_Frete.SQL.Add('     tb_nota_fiscal.nf_hora_saida,                                                                         ');
  DMNotaFiscalEmitida.fdqryRel_NF_Frete.SQL.Add('     tb_nota_fiscal.nf_cliente,                                                                            ');
  DMNotaFiscalEmitida.fdqryRel_NF_Frete.SQL.Add('     tb_nota_fiscal.nf_fornecedor,                                                                         ');
  DMNotaFiscalEmitida.fdqryRel_NF_Frete.SQL.Add('     tb_nota_fiscal.nf_transportador,                                                                      ');
  DMNotaFiscalEmitida.fdqryRel_NF_Frete.SQL.Add('     tb_nota_fiscal.nf_tipo_frete,                                                                         ');
  DMNotaFiscalEmitida.fdqryRel_NF_Frete.SQL.Add('     tb_nota_fiscal.nf_forma_pagto,                                                                        ');
  DMNotaFiscalEmitida.fdqryRel_NF_Frete.SQL.Add('     tb_nota_fiscal.nf_valor_total,                                                                        ');
  DMNotaFiscalEmitida.fdqryRel_NF_Frete.SQL.Add('     tb_nota_fiscal_nfe.nfe_caminho_pdf,                                                                   ');
  DMNotaFiscalEmitida.fdqryRel_NF_Frete.SQL.Add('     tb_nota_fiscal.nf_status,                                                                             ');
  DMNotaFiscalEmitida.fdqryRel_NF_Frete.SQL.Add('     tb_natureza_operacao.nop_descricao_nf,                                                                ');
  DMNotaFiscalEmitida.fdqryRel_NF_Frete.SQL.Add('     tb_natureza_operacao.nop_cfop,                                                                        ');
  DMNotaFiscalEmitida.fdqryRel_NF_Frete.SQL.Add('     case when tb_nota_fiscal.nf_finalidade = 1 then ''NORMAL''                                            ');
  DMNotaFiscalEmitida.fdqryRel_NF_Frete.SQL.Add('          when tb_nota_fiscal.nf_finalidade = 4 then ''DEVOLUCAO''                                         ');
  DMNotaFiscalEmitida.fdqryRel_NF_Frete.SQL.Add('                                                else ''NORMAL''                                            ');
  DMNotaFiscalEmitida.fdqryRel_NF_Frete.SQL.Add('     end as nf_finalidade,                                                                                 ');
  DMNotaFiscalEmitida.fdqryRel_NF_Frete.SQL.Add('     est_cli.est_sigla                                                                                     ');
  DMNotaFiscalEmitida.fdqryRel_NF_Frete.SQL.Add(' from tb_nota_fiscal                                                                                       ');
  DMNotaFiscalEmitida.fdqryRel_NF_Frete.SQL.Add('    right outer join tb_nota_fiscal_nfe on (tb_nota_fiscal_nfe.nfe_empresa = tb_nota_fiscal.nf_empresa) and (tb_nota_fiscal_nfe.nfe_chave_acesso = tb_nota_fiscal.nf_nfe_referenciada) ');
  DMNotaFiscalEmitida.fdqryRel_NF_Frete.SQL.Add('    right outer join tb_nota_fiscal tb_ref on (tb_nota_fiscal_nfe.nfe_empresa = tb_ref.nf_empresa) and (tb_nota_fiscal_nfe.nfe_notafiscal = tb_ref.nf_id)                              ');
  DMNotaFiscalEmitida.fdqryRel_NF_Frete.SQL.Add('    left outer join tb_cliente on (tb_ref.nf_empresa = tb_cliente.cli_empresa) and (tb_ref.nf_cliente = tb_cliente.cli_id)                                                             ');
  DMNotaFiscalEmitida.fdqryRel_NF_Frete.SQL.Add('    left outer join tb_transportador on (tb_ref.nf_empresa = tb_transportador.transp_empresa) and (tb_ref.nf_transportador = tb_transportador.transp_id)                               ');
  DMNotaFiscalEmitida.fdqryRel_NF_Frete.SQL.Add('    left outer join tb_natureza_operacao on (tb_ref.nf_empresa = tb_natureza_operacao.nop_empresa) and (tb_ref.nf_natureza_operacao = tb_natureza_operacao.nop_id)                     ');
  DMNotaFiscalEmitida.fdqryRel_NF_Frete.SQL.Add('    left outer join tb_cidade cid_cli on (tb_cliente.cli_cidade = cid_cli.cid_id)                                                                                                      ');
  DMNotaFiscalEmitida.fdqryRel_NF_Frete.SQL.Add('    left outer join tb_estado est_cli on (cid_cli.cid_estado = est_cli.est_id)                                                                                                         ');

  DMNotaFiscalEmitida.fdqryRel_NF_Frete.SQL.Add(' where (tb_nota_fiscal.nf_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');
  DMNotaFiscalEmitida.fdqryRel_NF_Frete.SQL.Add('        and (tb_nota_fiscal.nf_modelo = ''57'')                                  ');

  if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial)) then
    DMNotaFiscalEmitida.fdqryRel_Nota_Fiscal.SQL.Add(' and (tb_nota_fiscal.nf_dt_saida between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );

  if (pNatOp <> EmptyStr) then
    DMNotaFiscalEmitida.fdqryRel_NF_Frete.SQL.Add(pNatOp);

  if (pTransportador <> EmptyStr) then
    DMNotaFiscalEmitida.fdqryRel_NF_Frete.SQL.Add(' and (tb_ref.nf_transportador = ' + pTransportador + ')' );

  DMNotaFiscalEmitida.fdqryRel_NF_Frete.SQL.Add('  order by est_cli.est_sigla, coalesce(tb_transportador.transp_rsocial_nome, ''NAO INFORMADO''),   ');
  DMNotaFiscalEmitida.fdqryRel_NF_Frete.SQL.Add('           substring(tb_nota_fiscal.nf_nfe_referenciada from 26 for 9)          ');

  DMNotaFiscalEmitida.fdqryRel_NF_Frete.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sql.txt');

  DMNotaFiscalEmitida.fdqryRel_NF_Frete.Open();
end;

procedure AbrirQueryListaAtualizarXML(pIdNota: Integer);
var
  SqlPadrao: String;
begin
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL);
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Clear;
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add(SqlPadrao);
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add(' where                                          ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('     (tb_nota_fiscal.nf_empresa = :nf_empresa)  ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('   and                                          ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.SQL.Add('     (tb_nota_fiscal.nf_id = :nf_id)            ');
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.ParamByName('nf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.ParamByName('nf_id').AsInteger := pIdNota;
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.Open();
end;

procedure FecharQueryListaAtualizarXML();
begin
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.Close;
end;

procedure AtualizarAssinado(pIdNota: integer);
var
 ok, vComponenteConfigurado, vNotaPreenchida: Boolean;
 wsAmbinete, wsChaveAcesso, wsProtocolo, wsMotivo :String;
 wsStat, vCodigoRetorno :Integer;
 wsDataRecebimento, wsDataCancelamento: TDateTime;
 vChaveErro, vReciboErro, vArqXML: string;
 vAberturaNota: TParametro;
begin
    // Verificar se Conponente esta Configurado
    if not(vComponenteConfigurado) then
    begin
      if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') then
        vComponenteConfigurado := UClassNotaFiscalEmitida.ConfigurarComponenteNFE
      else
        vComponenteConfigurado := UClassNotaFiscalEmitida.ConfigurarComponenteNFE('NFCE');
    end;

    try
      vAberturaNota.pInteger01 := pIdNota;
      UClassNotaFiscalEmitida.IniciarCadastro('NFE', vAberturaNota);

      //try
//        DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.GerarNFe;
//
//        // Salvar o XML no caminho especificado
//        DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Items[0].GravarXML('', TGlobal.GetInstance.EmpnCaminhoLOG);
//
//        // Salvar apenas Arquivo sem caminho
//        vArqXML := DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Items[0].NomeArq;
//
//        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_XML.AsString := DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Items[0].XML;
//        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_XML.AsString := TGlobal.GetInstance.RemovePalavra(vArqXML, TGlobal.GetInstance.EmpnCaminhoLOG);
//        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CHAVE_ACESSO.AsString := TGlobal.GetInstance.RemovePalavra(UpperCase(DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Items[0].NFe.infNFe.ID), 'NFE');
//        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_USUARIO.AsInteger := TGlobal.GetInstance.UsuId;
//
//        DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Assinar;
//
//        UClassNotaFiscalEmitida.ValidarNotaFiscal;
//
//        DMNotaFiscalEmitida.ACBrNFeNota.Enviar(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_NOTAFISCAL.AsString,
//                                               False,
//                                               True);
//
//        wsStat := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Enviar.cStat;
//        wsMotivo := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Enviar.xMotivo;
//        wsProtocolo  := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Retorno.Protocolo;
     // except

     // end;

      if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') then
      begin
        if (FrmLoadingNFe = nil) then
          FrmLoadingNFe := TFrmLoadingNFe.Create(nil, 'Consultando situação da NF-e', 'P')
        else
          FrmLoadingNFe.mmoResposta.Lines.Add('Consultando situação da NF-e');
      end
      else
      begin
        if (FrmLoadingNFe = nil) then
          FrmLoadingNFe := TFrmLoadingNFe.Create(nil, 'Consultando situação da NFC-e', 'P')
        else
          FrmLoadingNFe.mmoResposta.Lines.Add('Consultando situação da NFC-e');
      end;

      vChaveErro := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CHAVE_ACESSO.AsString;
      vReciboErro := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_RECIBO.AsString;

      try

        if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_COD_RETORNO.AsInteger = 539) then
        begin
          vChaveErro := UClassNotaFiscalEmitida.RetornarDadosDuplicidade('[chNFe:', DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_MSG_RETORNO.AsString);
          vReciboErro := UClassNotaFiscalEmitida.RetornarDadosDuplicidade('[nRec:', DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_MSG_RETORNO.AsString);
        end;

        DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Clear;

        if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') then
          CarregarComponenteNFe()
        else
          CarregarComponenteNFe('NFCE');

        DMNotaFiscalEmitida.ACBrNFeNota.Consultar();

        // Preencher variaveis com retorno da consulta
        wsAmbinete := TGlobal.GetInstance.iif(DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.TpAmb = StrToTpAmb(ok,'1'),'1 - PRODUÇÃO', '2 - HOMOLOGAÇÃO');
        wsChaveAcesso := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.NFeChave;
        wsProtocolo := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.Protocolo;
        wsMotivo := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.XMotivo;
        wsStat := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.cStat;
        wsDataRecebimento := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.DhRecbto;
      finally
        FrmLoadingNFe.Close;
        FreeAndNil(FrmLoadingNFe);
      end;

      if ((wsStat = 100) or (wsStat = 101)) and (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_COD_RETORNO.AsInteger <> wsStat) then
      begin

        if ((DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString <> 'T') or (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString <> 'E')) then
            UClassNotaFiscalEmitida.AtualizarDadosNFe(vAberturaNota.pInteger01,
                                                      vCodigoRetorno,
                                                      1,
                                                      DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais[0].NFe.procNFe.chNFe,
                                                      DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Enviar.xMotivo,
                                                      DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais[0].NFe.procNFe.nProt,
                                                      DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Enviar.Recibo,
                                                      DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais[0].NomeArq,
                                                      DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais[0].XML,
                                                      DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais[0].NFe.procNFe.dhRecbto,
                                                      DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida);

      end
      else
      if (wsStat = 217) and (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString <> 'D')
        and ((DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_FORMA_EMISSAO.AsInteger = 1) or
            (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_FORMA_EMISSAO.AsInteger = 6))
      then
      begin
        MessageDlg('Nota Fiscal não existe no SEFAZ.' + sLineBreak+
                    'Clique no botão atualizar se desejar alterar o status para não transmitida', mtInformation, [mbOk], 0);
      end
      else
      if ((wsStat = 562) or (wsStat = 613)) then
      begin
        // Consultar Situação na SEFAZ NF-e

        DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Clear;

        if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') then
          CarregarComponenteNFe()
        else
          CarregarComponenteNFe('NFCE');

        DMNotaFiscalEmitida.ACBrNFeNota.Consultar(UClassNotaFiscalEmitida.RetornarDadosDuplicidade('NF-e', DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.XMotivo));

        // Preencher variaveis com retorno da consulta
        wsAmbinete := TGlobal.GetInstance.iif(DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.TpAmb = StrToTpAmb(ok,'1'),'1 - PRODUÇÃO', '2 - HOMOLOGAÇÃO');
        wsChaveAcesso := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.NFeChave;
        wsProtocolo := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.Protocolo;
        wsMotivo := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.XMotivo;
        wsStat := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.cStat;
        wsDataRecebimento := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.DhRecbto;
        if (wsStat = 100) then
        begin
          if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CHAVE_ACESSO.AsString <> Trim(wsChaveAcesso)) then
          begin
            UClassNotaFiscalEmitida.AtualizarDadosNFCeSEFAZ(Trim(wsChaveAcesso),
                                                            Trim(wsProtocolo),
                                                            DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_NOTAFISCAL.AsInteger,
                                                            StrToIntDef(Copy(Trim(wsChaveAcesso), 36, 8), 0));

            // Preencher NF-e
            vNotaPreenchida := UClassNotaFiscalEmitida.PreencherDadosNFe();

            if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') then
              Sleep(2000);

            // Gerar NF-e
            UClassNotaFiscalEmitida.GerarNotaFiscal();

            //btnConsultarNFeClick(Self);
          end;
//          else
            //UClassNotaFiscalEmitida.AtualizarDadosNFe(); //Colococar aqui
        end;
//        else
//          UClassNotaFiscalEmitida.AtualizarDadosNFe(); //colocar aqui
      end;
    finally
      UClassNotaFiscalEmitida.FinalizarCadastro('CON', 'NFE');
    end;
end;

Procedure AbrirQueryImportarNFe(pNumero: string; pDataInicial, pDataFinal: TDate);
var
  SqlPadrao: String;
begin
  DMNotaFiscalEmitida.fdqryLISTA_NF_IMPORTAR.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMNotaFiscalEmitida.fdqryLISTA_NF_IMPORTAR);
  DMNotaFiscalEmitida.fdqryLISTA_NF_IMPORTAR.SQL.Clear;
  DMNotaFiscalEmitida.fdqryLISTA_NF_IMPORTAR.SQL.Add(SqlPadrao);
  DMNotaFiscalEmitida.fdqryLISTA_NF_IMPORTAR.SQL.Add(' where (tb_nota_fiscal.nf_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');
  DMNotaFiscalEmitida.fdqryLISTA_NF_IMPORTAR.SQL.Add(' and  (tb_natureza_operacao.nop_emitir_receber = ''E'') ');

  // Se a Query de manutenção estiver ativa não mostrar o registro que está sendo utilizado na tela de pesquisa
  if (pNumero <> EmptyStr) then
    DMNotaFiscalEmitida.fdqryLISTA_NF_IMPORTAR.SQL.Add(' and  (tb_nota_fiscal.nf_id = ' + pNumero + ') ');

  if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial)) then
    DMNotaFiscalEmitida.fdqryLISTA_NF_IMPORTAR.SQL.Add(' and (tb_nota_fiscal.nf_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );

  DMNotaFiscalEmitida.fdqryLISTA_NF_IMPORTAR.SQL.Add(' order by tb_nota_fiscal.nf_id desc ');
  DMNotaFiscalEmitida.fdqryLISTA_NF_IMPORTAR.Open();
end;

procedure AlterarSelecaoNFImportarEmpresa(pValor: string);
var
  registro: TBookmark;
  ParametroAbertura: TParametro;
begin
  if not(DMNotaFiscalEmitida.fdqryLISTA_NF_IMPORTAR.Active) then
    Exit;
  registro := DMNotaFiscalEmitida.fdqryLISTA_NF_IMPORTAR.GetBookmark;
  DMNotaFiscalEmitida.fdqryLISTA_NF_IMPORTAR.DisableControls;
  try
    DMNotaFiscalEmitida.fdqryLISTA_NF_IMPORTAR.First;
    while not(DMNotaFiscalEmitida.fdqryLISTA_NF_IMPORTAR.Eof) do
    begin
      if (DMNotaFiscalEmitida.fdqryLISTA_NF_IMPORTARNF_SELECIONADO.AsString <> pValor) then
      begin
        DMNotaFiscalEmitida.fdqryLISTA_NF_IMPORTAR.Edit;
        DMNotaFiscalEmitida.fdqryLISTA_NF_IMPORTARNF_SELECIONADO.AsString := pValor;
      end;
      DMNotaFiscalEmitida.fdqryLISTA_NF_IMPORTAR.Next;
    end;
  finally
    if (registro <> nil) and (DMNotaFiscalEmitida.fdqryLISTA_NF_IMPORTAR.RecordCount > 0) then
    begin
      DMNotaFiscalEmitida.fdqryLISTA_NF_IMPORTAR.GotoBookmark(registro);
      DMNotaFiscalEmitida.fdqryLISTA_NF_IMPORTAR.FreeBookmark(registro);
    end;
    DMNotaFiscalEmitida.fdqryLISTA_NF_IMPORTAR.EnableControls;
  end;
end;

procedure DesmarcarTodosNFImportarEmpresa(pTransacao: TFDTransaction; pEmpresa: integer = 0);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_NOTA_FISCAL                  ');
    Query.SQL.Add(' set NF_SELECIONADO = ''N''               ');
    Query.SQL.Add(' where (NF_EMPRESA = :NF_EMPRESA) and   ');
    Query.SQL.Add('       ((NF_SELECIONADO = ''S'') or (NF_SELECIONADO IS NULL)) ');

    if (pEmpresa = 0) then
      Query.ParamByName('NF_EMPRESA').AsInteger  := TGlobal.GetInstance.EmpId
    else
      Query.ParamByName('NF_EMPRESA').AsInteger  := pEmpresa;
    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AlterarCaminhoXML(pId: Integer; pCaminho: string; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('update tb_nota_fiscal_nfe                                       ');
    Query.SQL.Add('set tb_nota_fiscal_nfe.nfe_caminho_xml = :nfe_caminho_xml       ');
    Query.SQL.Add('where                                                           ');
    Query.SQL.Add('  (tb_nota_fiscal_nfe.nfe_empresa = :nfe_empresa)               ');
    Query.SQL.Add('  and (tb_nota_fiscal_nfe.nfe_notafiscal = :nfe_notafiscal)     ');
    Query.ParamByName('nfe_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nfe_notafiscal').AsInteger := pId;
    Query.ParamByName('nfe_caminho_xml').AsString := pCaminho;
    Query.ExecSQL;
    Query.Close;
    if (DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active) then
      DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.CommitRetaining;
  finally
    FreeAndNil(Query);
  end;
end;

function ProximoLoteNFe(): integer;
var
  Query: TFDQuery;
  vNumeroLote: integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBase.fdtrnsBase;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' select                                              ');
    Query.SQL.Add('     coalesce(tb_emp_conf_nfe.empn_lote_nfe, 0) empn_lote_nfe ');
    Query.SQL.Add(' from tb_emp_conf_nfe                                ');
    Query.SQL.Add(' where                                               ');
    Query.SQL.Add('      (tb_emp_conf_nfe.empn_empresa = :empn_empresa) ');
    Query.ParamByName('empn_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.Open();
    vNumeroLote := Query.FieldByName('empn_lote_nfe').AsInteger + 1;

    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update tb_emp_conf_nfe set                            ');
    Query.SQL.Add('      tb_emp_conf_nfe.empn_lote_nfe = :empn_lote_nfe   ');
    Query.SQL.Add(' where                                                 ');
    Query.SQL.Add('      (tb_emp_conf_nfe.empn_empresa = :empn_empresa)   ');
    Query.ParamByName('empn_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('empn_lote_nfe').AsInteger := vNumeroLote;
    Query.ExecSQL;

    if (DMBase.fdtrnsBase.Active) then
      DMBase.fdtrnsBase.Commit;

    result := vNumeroLote;
  finally
    FreeAndNil(Query);
  end;
end;

procedure EnviarQtdeGondola(pQualQtde: Integer; pTransacao: TFDTransaction);
var
  vRegistro: TBookmark;
begin
  // Cheques Recebidos
  if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.Active) then
  begin
    vRegistro := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.GetBookmark;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.DisableControls;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.First;
    while not(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.Eof) do
    begin
      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.Edit;
        if (pQualQtde = 0) then
          DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_QTDE_GONDOLA.AsCurrency := 1
        else
          DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_QTDE_GONDOLA.AsCurrency := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_QUANTIDADE.AsCurrency;
      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.Post;

      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.Next;
    end;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.EnableControls;
    if (vRegistro <> nil) and (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.RecordCount > 0) then
    begin
      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.GotoBookmark(vRegistro);
      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.FreeBookmark(vRegistro);
    end;
  end;

end;

function TransmitirNotaFiscalNovo(pTransacao: TFDTransaction; pImprimir: Boolean = False; pSincrono: Boolean = False; pIgnorarEmissaoAtrasada: Boolean = False; pRetransmitirSemProt: Boolean = False): String;
var
  i, vIDNota, vCodigoRetorno, vLote: Integer;
  vMsgErro: string;
begin
  vMsgErro := EmptyStr;
  try
    pSincrono := True;
    if (DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Count = 1) and (DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Items[0].NFe.Ide.modelo = 65) then
      pSincrono := True
    else
    // Configuração que garante que a transmissão será sempre assincrona
//    if (TGlobal.GetInstance.EmpnTransmissaoAssincrona = 'S') then
//      pSincrono := False; colocar aqui

    vLote := ProximoLoteNFe();
    DMNotaFiscalEmitida.ACBrNFeNota.Enviar(vLote, pImprimir, pSincrono);
  finally
    try
      if (pSincrono) then
      begin
        // Gravar XML
        vIDNota := UClassNotaFiscalEmitida.RetornarIDNotaFiscal(IntToStr(DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Items[0].NFe.Ide.modelo),
                                                  DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Items[0].NFe.Ide.serie,
                                                  DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Items[0].NFe.Ide.nNF,
                                                  StrToIntDef(TpAmbToStr(DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Items[0].NFe.Ide.tpAmb), 1));

        UClassNotaFiscalEmitida.AtualizarStatusNotaFiscal(vIDNota, 'S', pTransacao);
        DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Items[0].GravarXML();
        // Varre Lista de NFe e Atualiza informações de retorno do Sefaz
        vCodigoRetorno := iif(DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Items[0].NFe.procNFe.cStat > 0,
                                          DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Items[0].NFe.procNFe.cStat,
                                          DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Enviar.cStat);
        if (vCodigoRetorno > 0) then
          UClassNotaFiscalEmitida.AtualizarDadosNFe(vIDNota,
                                                    vCodigoRetorno,  // Diego 04/03/2021 garantir que vai gravar retorno
                                                    1,
                                                    DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais[0].NFe.procNFe.chNFe,
                                                    DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Enviar.xMotivo,
                                                    DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais[0].NFe.procNFe.nProt,
                                                    DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Enviar.Recibo,
                                                    DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais[0].NomeArq,
                                                    DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais[0].XML,
                                                    DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais[0].NFe.procNFe.dhRecbto,
                                                    pTransacao);

        // Atualizar Status NF
        if (not(pRetransmitirSemProt)) and
          ((vCodigoRetorno = 100) or (vCodigoRetorno = 150)) and
          (Trim(DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais[0].NFe.procNFe.nProt) = EmptyStr)
        then
        begin
          UClassNotaFiscalEmitida.TransmitirNotaFiscalNovo(pTransacao,
                                          pImprimir,
                                          pSincrono,
                                          pIgnorarEmissaoAtrasada,
                                          true);
        end
        else if ((vCodigoRetorno = 100) or (vCodigoRetorno = 150)) and
                (Trim(DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais[0].NFe.procNFe.nProt) <> EmptyStr) then
        begin
          UClassNotaFiscalEmitida.AtualizarStatusNotaFiscal(vIDNota, 'T', pTransacao);
          try
            DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.ImprimirPDF;
          except
          end;
        end
        else
          // Atualizar Status NF
        if (vCodigoRetorno = 110) or
           (vCodigoRetorno = 205) or
           (vCodigoRetorno = 301) or
           (vCodigoRetorno = 303) then
        begin
          UClassNotaFiscalEmitida.AtualizarStatusNotaFiscal(vIDNota, 'D', pTransacao);
          try
            DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.ImprimirPDF;
          except
          end;
        end
        else
        if (vCodigoRetorno > 0) then
            UClassNotaFiscalEmitida.AtualizarStatusNotaFiscal(vIDNota, 'E', pTransacao);
      end
      else
      begin
        for i := 0 to Pred(DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Count) do
        begin
          // Gravar XML
          vIDNota := UClassNotaFiscalEmitida.RetornarIDNotaFiscal(IntToStr(DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Items[i].NFe.Ide.modelo),
                                                  DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Items[i].NFe.Ide.serie,
                                                  DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Items[i].NFe.Ide.nNF,
                                                  StrToIntDef(TpAmbToStr(DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Items[i].NFe.Ide.tpAmb), 1));
          UClassNotaFiscalEmitida.AtualizarStatusNotaFiscal(vIdNota, 'S', pTransacao);
          DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Items[i].GravarXML();

          // Varre Lista de NFe e Atualiza informações de retorno do Sefaz
          if (DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Items[i].NFe.procNFe.cStat > 0) then
            UClassNotaFiscalEmitida.AtualizarDadosNFe(vIdNota,
                                                      DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Items[i].NFe.procNFe.cStat,
                                                      1,
                                                      DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Items[i].NFe.procNFe.chNFe,
                                                      DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Items[i].NFe.procNFe.xMotivo,
                                                      DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Items[i].NFe.procNFe.nProt,
                                                      DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Retorno.Recibo,
                                                      DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Items[i].NomeArq,
                                                      DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Items[i].XML,
                                                      DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Items[i].NFe.procNFe.dhRecbto,
                                                      pTransacao);

          // Atualizar Status NF
          if (DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Items[i].NFe.procNFe.cStat = 100) or (DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Items[i].NFe.procNFe.cStat = 150) then
          begin
            UClassNotaFiscalEmitida.AtualizarStatusNotaFiscal(vIDNota, 'T', pTransacao);
            DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Items[i].ImprimirPDF;
            try
              DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Items[i].ImprimirPDF;
            except
            end;
          end
          else
          // Atualizar Status NF
          if (DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Items[i].NFe.procNFe.cStat = 110) or
             (DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Items[i].NFe.procNFe.cStat = 205) or
             (DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Items[i].NFe.procNFe.cStat = 301) or
             (DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Items[i].NFe.procNFe.cStat = 302) or
             (DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Items[i].NFe.procNFe.cStat = 303) then
          begin
            UClassNotaFiscalEmitida.AtualizarStatusNotaFiscal(vIDNota, 'D', pTransacao);
            try
              DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Items[i].ImprimirPDF;
            except
            end;
          end
          else
          begin
            if (DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Items[i].NFe.procNFe.cStat > 0) then
              UClassNotaFiscalEmitida.AtualizarStatusNotaFiscal(vIDNota, 'E', pTransacao);
            if (pIgnorarEmissaoAtrasada) and (DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Items[i].NFe.procNFe.cStat = 704) then
              continue
            else
            begin
              if (vMsgErro = EmptyStr) then
                vMsgErro := 'Notas fiscais com erro: ';
              vMsgErro := vMsgErro  + sLineBreak + 'Nr: '+  IntToStr(DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Items[i].NFe.Ide.nNF) + ' Valor: ' + CurrToStr(DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Items[i].NFe.Total.ICMSTot.vNF);
            end;
          end;
        end;
      end;
      // em caso de erro garante que grave no banco os dados que já foram obtidos
      if (pTransacao.Active) then
        pTransacao.CommitRetaining;

      Result := vMsgErro;
    except
      on E: Exception do
      begin
        raise Exception.Create('Erro ao tratar retorno transmissão: ' + E.Message);
      end;
    end;
  end;
end;

procedure AtualizarStatusNotaFiscal(pNotaFiscal: Integer; pStatus: String; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update tb_nota_fiscal set                      ');
    Query.SQL.Add(' tb_nota_fiscal.nf_status = :nf_status          ');
    Query.SQL.Add(' where (nf_empresa = :nf_empresa) and          ');
    Query.SQL.Add('       (nf_id = :nf_id)                         ');
    Query.ParamByName('nf_status').AsString := pStatus;
    Query.ParamByName('nf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nf_id').AsInteger := pNotaFiscal;
    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AtualizarDadosNFe(pIdNotaFiscal, pCodRetorno, pLote: Integer; pChaveAcesso, pMsgRetorno, pProtocolo, pRecibo, pCaminhoXML, pXML: string; pDataHora: TDateTime; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' update TB_NOTA_FISCAL_NFE                         ');
    Query.SQL.Add(' set                                               ');
    Query.SQL.Add('     NFE_CHAVE_ACESSO = :NFE_CHAVE_ACESSO,         ');
    if (pProtocolo <> EmptyStr) then
      Query.SQL.Add('     NFE_PROTOCOLO_AUT = :NFE_PROTOCOLO_AUT,       ');
    if (pRecibo <> EmptyStr) then
      Query.SQL.Add('     NFE_RECIBO = :NFE_RECIBO,                     ');
    if (pDataHora > 0) then
      Query.SQL.Add('     NFE_DATA_HORA_TRANS = :NFE_DATA_HORA_TRANS,   ');
    if (pCodRetorno > 0) then
      Query.SQL.Add('     NFE_COD_RETORNO = :NFE_COD_RETORNO,           ');
    if (pMsgRetorno <> EmptyStr) then
      Query.SQL.Add('     NFE_MSG_RETORNO = :NFE_MSG_RETORNO,           ');
    Query.SQL.Add('     NFE_CAMINHO_PDF = :NFE_CAMINHO_PDF,           ');
    Query.SQL.Add('     NFE_CAMINHO_XML = :NFE_CAMINHO_XML,           ');
    Query.SQL.Add('     NFE_USUARIO = :NFE_USUARIO,                   ');
    Query.SQL.Add('     NFE_XML = :NFE_XML,                           ');
    Query.SQL.Add('     NFE_LOTE = :NFE_LOTE                          ');
    Query.SQL.Add(' where (NFE_EMPRESA = :NFE_EMPRESA) and            ');
    Query.SQL.Add('       (NFE_NOTAFISCAL = :NFE_NOTAFISCAL)          ');

    // Salvar apenas Arquivo sem caminho
    Query.ParamByName('NFE_CAMINHO_XML').AsString  := pCaminhoXML;
    Query.ParamByName('NFE_CHAVE_ACESSO').AsString := pChaveAcesso;
    Query.ParamByName('NFE_XML').AsString          := pXML;
    Query.ParamByName('NFE_USUARIO').AsInteger     := TGlobal.GetInstance.UsuId;

    if (pCodRetorno > 0) then
      Query.ParamByName('NFE_COD_RETORNO').AsInteger := pCodRetorno;

    if (pMsgRetorno <> EmptyStr) then
      Query.ParamByName('NFE_MSG_RETORNO').AsString := copy(pMsgRetorno, 1, 200);

    if (pProtocolo <> EmptyStr) then
      Query.ParamByName('NFE_PROTOCOLO_AUT').AsString := pProtocolo;

    if (pRecibo <> EmptyStr) then
      Query.ParamByName('NFE_RECIBO').AsString := pRecibo;

    if (pDataHora > 0) then
      Query.ParamByName('NFE_DATA_HORA_TRANS').AsDateTime := pDataHora;

    // Se tiver Lote Foi transmitido
    if (pLote > 0) then
    begin
      Query.ParamByName('NFE_LOTE').AsInteger := pLote;
      Query.ParamByName('NFE_CAMINHO_PDF').AsString := TGlobal.GetInstance.EmpnCaminhoPDF + '\' + pChaveAcesso + '.PDF';
    end;

    Query.ParamByName('NFE_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('NFE_NOTAFISCAL').AsInteger := pIdNotaFiscal;

    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

function RetornarIDNotaFiscal(pModelo: string; pSerie, pNumero, pAmbiente: Integer): Integer;
begin

end;
end.


