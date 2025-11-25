unit UClassNotaFiscalEmitida115;

interface

uses UClassGlobal, UDMNotaFiscalEmitida115, UClassCliente, System.SysUtils, FireDAC.Comp.Client, UDMBase, DB, ACBrNFe, blcksock,
     ACBrNFeDANFEClass, ACBrNFeConfiguracoes, pcnAuxiliar, ACBrValidador, System.StrUtils,
     XMLIntf, XMLDoc, ACBrNFe.Classes, pcnConversao, UClassFornecedor, pcnConversaoNFe,
     UClassNaturezaOperacao, UClassTransportador, System.Classes, ACBrMail, UClassNCMGrupo,
     UClassProduto, UClassFormaPagto, ACBrUtil, Vcl.Dialogs, Forms, SHDocVw,
     UAvisoCertificado, ULoadingNFe, System.IniFiles, ACBrPosPrinter, ACBrBAL, Vcl.Controls,
     ACBrDFeConfiguracoes, ACBrDFeSSL;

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

  procedure AbrirQueryLista(pIdNota: integer);
  procedure FecharQueryLista();
  function RetornarQueryPesquisa(pEmitirReceber: String; pModelo: string = ''): TFDQuery;
  procedure FecharQueryPesquisa;
  procedure FiltrarQueryNotaFiscal(pStatus, pTipoEmissao, pNumero, pNumeroPDV, pNatOp, pDestinatario, pCliente, pFornecedor, pTipoProd, pChassi, pProduto :string; pDataInicial, pDataFinal: TDate);
  procedure FinalizarCadastro(Botao, Acao: string; pLocal: string = '');
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  procedure AbrirQueryLookups();
  procedure FecharQueryLookups();
  procedure CalcularValorNotaFiscal(Acao: string);
  procedure OnCalcFields();
  function RetornaProximoNumeroNF(pModelo: string; pSerie: Integer): Integer;
  function RetornaNumeroUltimaInutilizacao(pModelo: string; pSerie: Integer): Integer;
  procedure ExcluirNumeroNotaFiscal(pModelo : string; pAmbiente, pSerie : integer);
  procedure AtualizarStatusNotaFiscal(pStatus: String);
  procedure MovimentarEstoque(pAcao : string);
  function RetornarNotaFiscalSaidaChassi(pChassi: string): TNotaFiscalEmitida;
  function MontarDadosAdicionaisObrigatorios(pNotaFiscal, pGrupoCFOP, pRedespacho, pTipoFreteRed: Integer; pValorTotal, pAliqCredIcms, pValorCreditoIcms: Currency; pTipoDest, pUF: string): string;
  function RetornarDadosNotaFiscal(pNotaId: integer): TNotaFiscalEmitida;
  function VerificarAcertoEstoque(var msg: string; pNotaFiscal: integer): Boolean;
  function RetornarStatuNotaFiscal(pNota: integer; pTransacao: TFDTransaction): string;
  function VerificarNumeracaoExiste(pModelo: string; pSerie, pNumero, pId: Integer): Integer;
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
  procedure GerarNotaFiscal();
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
  procedure AtualizarDadosNFe(vChaveConsulta: string = '');
  procedure CancelarNFe(pMotivo: String);
  procedure TransmitirCartaCorrecao(pChave, pCorrecao: String);
  procedure ImprimiEvento(pXMLEvento: string);
  procedure TratarNFeDenegada();

  procedure LoadXML(RetWS: String; MyWebBrowser: TWebBrowser);
  function RetornarXMLNFe(pIdNota: integer): string;

  // Notas Fiscais Inutilizadas
  procedure AbrirQueryNotasInutilizadas(pModelo: string);
  procedure FecharQueryNotasInutilizadas();
  procedure InutilizarNotasFiscais(pSerie, pNrInicial, pNrFinal, pAno, pUsuario, pAmbiente: Integer; pModelo, pJustificativa: string);
  procedure IncluirNotasInutilizadas(pSerie, pNrInicial, pNrFinal, pAno, pUsuario, pAmbiente: Integer; pModelo, pJustificativa: string);

  // Relatorios
  procedure AbrirQueryRelatorioNotaFiscal(pTipoRel, pTipoNF, pEntradaSaida, pStatus, pNumeroNF, pNatOp, pDestRem, pCliente, pFornecedor, pProduto, pGrupo, pNumeroSerie: string; pEmissaoInicial, pEmissaoFinal: TDate);
  procedure FecharQueryRelatorioNotaFiscal;
  procedure AbrirQueryRelatorioNotaFiscalItem(pTipoRel, pTipoNF, pEntradaSaida, pStatus, pNumeroNF, pNatOp, pDestRem, pCliente, pFornecedor, pProduto, pGrupo, pNumeroSerie: string; pEmissaoInicial, pEmissaoFinal: TDate);
  procedure FecharQueryRelatorioNotaFiscalItem;
  procedure AbrirQueryRelatorioNotaFiscalInutilizadas(pModelo, pNumeroSerie: string; pEmissaoInicial, pEmissaoFinal: TDate);

  procedure AbrirQueryRelatorioNotaFiscalResumoCFOP(pTipoRel, pTipoNF, pEntradaSaida, pStatus, pNumeroNF, pNatOp, pDestRem, pCliente, pFornecedor, pProduto, pGrupo, pNumeroSerie: string; pEmissaoInicial, pEmissaoFinal: TDate);
  procedure AbrirQueryRelatorioNotaFiscalResumoPGTO(pTipoRel, pTipoNF, pEntradaSaida, pStatus, pNumeroNF, pNatOp, pDestRem, pCliente, pFornecedor, pProduto, pGrupo, pNumeroSerie: string; pEmissaoInicial, pEmissaoFinal: TDate);

  // Importação de dados
  procedure AbrirQueryImportarNF(pNotaId: Integer);
  procedure AbrirQueryImportarNFItens(pNotaId: Integer);
  procedure ImportarDadosNotaFiscalEmitida(pNotaId: Integer; pCFOP: string = '');
  procedure ImportarDadosNotaFiscalEmitidaItens(pNotaId: Integer; pCFOP: string = '');

  procedure AlterarSelecaoNotasFiscais(pValor: string);
  procedure DesmarcarTodosNotasFiscais(pTransacao: TFDTransaction; pEmpresa: integer = 0);
  procedure EnviarEmailNfeSelecionadas(pDestinatario: String);
  procedure ImprimirNfeSelecionadas();
  procedure AtualizasStatusTodasNotas(pIdNota: Integer);
//  function RetornarIdNFCe(pNumero, pSerie: integer): Integer;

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
  function AtualizarNCMGeral(): Boolean;

  procedure AbrirQueryListaXMLContador;
  procedure FecharQueryListaXMLContador;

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
  procedure AbrirQuerySelecionarXMLContador(pModelo, pSerie: Integer; pDataInicial, pDataFinal: TDate);
  procedure SelecionarXMLContador(pSelecao: string; pModelo, pSerie: Integer; pDataInicial, pDataFinal: TDate);
  function RetornaTotalXMLContadorSelecionado(pModelo, pSerie: Integer; pDataInicial, pDataFinal: TDate): Integer;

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

  var
  // Querys para Lançar a Auditoria
    QryAnterior, QryNovo: TFDQuery;
    QryItemAnterior, QryItemNovo, QryDIAnterior, QryDINovo: TFDQuery;
    vAcaoManutencao: string; // Variavel que vai controlar a Ação do formulario de Manutenção
                             // Importante para verificar se Manutenção Abriu como Edição grava Auditoria dos Itens

implementation

uses UClassRecebimento, UClassChequeRecebido, ShellApi, UClassAuditoria,
  UClassCFOP, UClassNCM, UClassCidade, UDMNFCe, UFrmNFCeLiberaAcao, UFrmProdutoNaoCadastrado, UDMCidade,
  UClassMovimentoCaixa, UClassTabelaPreco, UDMOrcamento, UClassOrcamento, UClassVendedor, UClassIntermediador;


procedure AbrirQueryLista(pIdNota: integer);
begin
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.Close;
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.ParamByName('nf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.ParamByName('nf_id').AsInteger := pIdNota;
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.Open();
end;

procedure FecharQueryLista;
begin
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.Close;
  if (DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida.Active) then
    DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida.Commit;
end;

function RetornarQueryPesquisa(pEmitirReceber: String; pModelo: string = ''): TFDQuery;
var
  SqlPadrao: String;
begin
  DMNotaFiscalEmitida115.fdqryPESQUISA_NOTA_FISCAL.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMNotaFiscalEmitida115.fdqryPESQUISA_NOTA_FISCAL);
  DMNotaFiscalEmitida115.fdqryPESQUISA_NOTA_FISCAL.SQL.Clear;
  DMNotaFiscalEmitida115.fdqryPESQUISA_NOTA_FISCAL.SQL.Add(SqlPadrao);
  DMNotaFiscalEmitida115.fdqryPESQUISA_NOTA_FISCAL.SQL.Add(' where (tb_nota_fiscal.nf_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');

  if (pEmitirReceber <> EmptyStr) then
    DMNotaFiscalEmitida115.fdqryPESQUISA_NOTA_FISCAL.SQL.Add(' and  (tb_natureza_operacao.nop_emitir_receber = ' + QuotedStr(pEmitirReceber) + ') ');

  // Se a Query de manutenção estiver ativa não mostrar o registro que está sendo utilizado na tela de pesquisa
  if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL.Active) then
    DMNotaFiscalEmitida115.fdqryPESQUISA_NOTA_FISCAL.SQL.Add(' and  (tb_nota_fiscal.nf_id <> ' + DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ID.AsString + ') ');

  if (pModelo <> EmptyStr) then
    DMNotaFiscalEmitida115.fdqryPESQUISA_NOTA_FISCAL.SQL.Add(' and  (tb_nota_fiscal.nf_modelo = ' + pModelo + ') ');

  DMNotaFiscalEmitida115.fdqryPESQUISA_NOTA_FISCAL.SQL.Add(' order by tb_nota_fiscal.nf_id desc ');
  Result := DMNotaFiscalEmitida115.fdqryPESQUISA_NOTA_FISCAL;
end;

procedure FecharQueryPesquisa;
begin
  DMNotaFiscalEmitida115.fdqryPESQUISA_NOTA_FISCAL.Close;
end;

procedure FiltrarQueryNotaFiscal(pStatus, pTipoEmissao, pNumero, pNumeroPDV, pNatOp, pDestinatario, pCliente, pFornecedor, pTipoProd, pChassi, pProduto :string; pDataInicial, pDataFinal: TDate);
var
  SqlPadrao: String;
begin
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL);
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Clear;
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('select distinct                                                  ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('    tb_nota_fiscal.nf_selecionado,                               ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('    tb_nota_fiscal.nf_empresa,                                   ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('    tb_nota_fiscal.nf_id,                                        ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('    tb_nota_fiscal.nf_finalidade,                                ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('    tb_nota_fiscal.nf_entrada_saida,                             ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('    tb_nota_fiscal.nf_modelo,                                    ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('    tb_nota_fiscal.nf_serie,                                     ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('    tb_nota_fiscal.nf_subserie,                                  ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('    tb_nota_fiscal.nf_numero,                                    ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('    tb_nota_fiscal.nf_dt_emissao,                                ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('    tb_nota_fiscal.nf_dt_lancamento,                             ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('    tb_nota_fiscal.nf_natureza_operacao,                         ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('    tb_nota_fiscal.nf_pedido_venda,                              ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('    tb_nota_fiscal.nf_pre_venda,                                 ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('    tb_nota_fiscal.nf_data_saida,                                ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('    tb_nota_fiscal.nf_hora_saida,                                ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('    tb_nota_fiscal.nf_cliente,                                   ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('    tb_nota_fiscal.nf_fornecedor,                                ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('    tb_nota_fiscal.nf_volume,                                    ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('   tb_nota_fiscal.nf_especie,                                    ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('   tb_nota_fiscal.nf_marca,                                      ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('   tb_nota_fiscal.nf_numeracao,                                  ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('   tb_nota_fiscal.nf_peso_liquido,                               ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('   tb_nota_fiscal.nf_peso_bruto,                                 ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('   tb_nota_fiscal.nf_transportador,                              ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('   tb_nota_fiscal.nf_placa,                                      ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('   tb_nota_fiscal.nf_tipo_frete,                                 ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('   tb_nota_fiscal.nf_forma_pagto,                                ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('   tb_nota_fiscal.nf_dados_adicionais,                           ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('   tb_nota_fiscal.nf_valor_bc_icms_frete,                        ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('   tb_nota_fiscal.nf_valor_icms_frete,                           ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('   tb_nota_fiscal.nf_valor_produtos,                             ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('   tb_nota_fiscal.nf_valor_bc_icms,                              ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('   tb_nota_fiscal.nf_valor_icms,                                 ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('   tb_nota_fiscal.nf_valor_bc_st,                                ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('   tb_nota_fiscal.nf_valor_st,                                   ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('   tb_nota_fiscal.nf_valor_bc_ipi,                               ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('   tb_nota_fiscal.nf_valor_ipi,                                  ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('   tb_nota_fiscal.nf_valor_despesas,                             ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('   tb_nota_fiscal.nf_valor_desconto,                             ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('   tb_nota_fiscal.nf_valor_frete,                                ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('   tb_nota_fiscal.nf_valor_seguro,                               ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('   tb_nota_fiscal.nf_valor_total,                                ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('   tb_nota_fiscal.nf_aliq_cred_icms,                             ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('   tb_nota_fiscal.nf_valor_cred_icms,                            ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('   tb_nota_fiscal_nfe.nfe_chave_acesso,                          ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('   tb_nota_fiscal_nfe.nfe_cod_retorno,                           ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('   tb_nota_fiscal_nfe.nfe_caminho_pdf,                           ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('   tb_nota_fiscal_nfe.nfe_caminho_xml,                           ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('   tb_nota_fiscal_nfe.nfe_msg_retorno,                           ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('   tb_nota_fiscal_nfe.nfe_xml,                                   ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('   coalesce(tb_cliente.cli_id, tb_fornecedor.for_id) as nf_cod_dest, ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('   case when coalesce(tb_nota_fiscal.nf_cliente_avulso, ''N'') <> ''S'' then coalesce(''CLI: ''||tb_cliente.cli_rsocial_nome, ''FOR: ''||tb_fornecedor.for_rsocial_nome) ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('                                                       else ''CLI: '' || tb_nota_fiscal.nf_avulso_razao                                                 ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('   end as nf_destinatario,                                       ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('   case tb_natureza_operacao.nop_destinatario_remetente when ''C'' then tb_estado_cli.est_sigla                    ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('                                                        when ''F'' then tb_estado_for.est_sigla                    ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('                                                        end as nf_uf_estado_destinatario,                          ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('   tb_fornecedor.for_rsocial_nome,                                                                                 ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('   tb_cliente.cli_rsocial_nome,                                                                                    ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('   case tb_natureza_operacao.nop_destinatario_remetente when ''C'' then tb_cliente.cli_email                       ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('                                                        when ''F'' then tb_fornecedor.for_email                    ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('                                                        end as nf_email_dest,                                      ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('   tb_nota_fiscal.nf_status,                                                                                       ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('   tb_natureza_operacao.nop_descricao_nf,                                                                          ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('   tb_natureza_operacao.nop_cfop,                                                                                  ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('   tb_nota_fiscal.nf_carga,                                                                                        ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('   tb_natureza_operacao.nop_gera_financeiro                                                                        ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add(' from tb_nota_fiscal                                                                                               ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('  left outer join tb_cliente on (tb_nota_fiscal.nf_empresa = tb_cliente.cli_empresa) and (tb_nota_fiscal.nf_cliente = tb_cliente.cli_id)                                                 ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('  left outer join tb_fornecedor on (tb_nota_fiscal.nf_empresa = tb_fornecedor.for_empresa) and (tb_nota_fiscal.nf_fornecedor = tb_fornecedor.for_id)                                     ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('  left outer join tb_natureza_operacao on (tb_nota_fiscal.nf_empresa = tb_natureza_operacao.nop_empresa) and (tb_nota_fiscal.nf_natureza_operacao = tb_natureza_operacao.nop_id)         ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('  left outer join tb_nota_fiscal_nfe on (tb_nota_fiscal.nf_empresa = tb_nota_fiscal_nfe.nfe_empresa) and (tb_nota_fiscal.nf_id = tb_nota_fiscal_nfe.nfe_notafiscal)                      ');

  if (pProduto <> EmptyStr) then
    DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('  left outer join tb_nota_fiscal_item on (tb_nota_fiscal.nf_empresa = tb_nota_fiscal_item.nfi_empresa) and (tb_nota_fiscal.nf_id = tb_nota_fiscal_item.nfi_nota_fiscal)                  ');

  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('  left outer join tb_cidade tb_cidade_for on (tb_cliente.cli_cidade = tb_cidade_for.cid_id)                                                                                              ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('  left outer join tb_estado tb_estado_for on (tb_cidade_for.cid_estado = tb_estado_for.est_id)                                                                                           ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('  left outer join tb_cidade tb_cidade_cli on (tb_cliente.cli_cidade = tb_cidade_cli.cid_id)                                                                                              ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('  left outer join tb_estado tb_estado_cli on (tb_cidade_cli.cid_estado = tb_estado_cli.est_id)                                                                                           ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add(' where                                                                       ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('   (tb_nota_fiscal.nf_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');
//  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add(' and (tb_nota_fiscal.nf_modelo <> ''65'')                  ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add(' and  ((tb_natureza_operacao.nop_emitir_receber <> ''R'') ');

  // Mostrar tb as notas sem natureza de operação (causadas por eero inesperado fechando sistma antes da escolha da nat op)
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add(' or  (tb_natureza_operacao.nop_emitir_receber is null))');

  if (pStatus <> EmptyStr) then
  begin
    if pStatus = 'T' then
    begin
      DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add(' and ((tb_nota_fiscal.nf_status = ''T'')' );
      DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add(' or (tb_nota_fiscal.nf_status = ''E''))' );
    end
    else
      DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add(' and (tb_nota_fiscal.nf_status = ''' + pStatus + ''')' );
  end;

  if (pTipoEmissao <> EmptyStr) then
    DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add(' and (tb_nota_fiscal_nfe.nfe_forma_emissao = ' + pTipoEmissao + ')' );

  if (pNumero <> EmptyStr) then
    DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add(' and (tb_nota_fiscal.nf_numero = ' + pNumero + ')' );

  if (pNumeroPDV <> EmptyStr) then
    DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add(' and (tb_nota_fiscal.nf_pdv = ' + pNumeroPDV + ')' );

  if (pNatOp <> EmptyStr) then
    DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add(' and (tb_nota_fiscal.nf_natureza_operacao = ' + pNatOp + ')' );

  if (pDestinatario <> EmptyStr) then
    DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add(' and (tb_natureza_operacao.nop_destinatario_remetente = ''' + pDestinatario + ''')' );

  if (pCliente <> EmptyStr) then
    DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add(' and (tb_nota_fiscal.nf_cliente = ' + pCliente + ')' );

  if (pFornecedor <> EmptyStr) then
    DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add(' and (tb_nota_fiscal.nf_fornecedor = ' + pFornecedor + ')' );

  if (pTipoProd <> EmptyStr) then
  begin
    DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add(' and (tb_nota_fiscal.nf_id in( select  tb_nota_fiscal_item.nfi_nota_fiscal                              ');
    DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('                               from tb_nota_fiscal_item                                                 ');
    DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('                                 left outer join tb_nota_fiscal_item_veic on (tb_nota_fiscal_item.nfi_empresa = tb_nota_fiscal_item_veic.nfiv_empresa)                                                   ');
    DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('                                 and (tb_nota_fiscal_item.nfi_nota_fiscal = tb_nota_fiscal_item_veic.nfiv_nota_fiscal) and (tb_nota_fiscal_item.nfi_sequencia = tb_nota_fiscal_item_veic.nfiv_sequencia) ');
    DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('                               where  (tb_nota_fiscal_item.nfi_empresa = tb_nota_fiscal.nf_empresa)                      ');
    DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('                                 and (tb_nota_fiscal_item.nfi_tipo_produto = '+QuotedStr(pTipoProd)+')      ');

    if (pChassi <> EmptyStr ) then
      DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add('   and (tb_nota_fiscal_item_veic.nfiv_chassi = '+QuotedStr(pChassi)+')            ');

    DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add(' ))');
  end;

  if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial)) then
    DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add(' and (tb_nota_fiscal.nf_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );

  if (pProduto <> EmptyStr) then
    DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add(pProduto);

  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.Add(' order by tb_nota_fiscal.nf_id desc');

  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqlnfe.txt');

  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
var
  ObjNaturezaOperacao: TNaturezaOperacao;
begin
  // Abrir todas Querys Lookups Necessárias
  UClassNotaFiscalEmitida115.AbrirQueryLookups();

  // Abrir Query Lista Itens
  UClassNotaFiscalEmitida115.AbrirQueryListaItens(pAbertura);

  // Abrir Query Lista Cheques Recebidos
  UClassNotaFiscalEmitida115.AbrirQueryListaCheques(pAbertura);

  // Abrir Query NFe
  UClassNotaFiscalEmitida115.AbrirQueryNFe(pAbertura);

  // Abrir todas Querys Lookups Necessárias
  UClassNotaFiscalEmitida115.AbrirQueryListaIntermediador();

  // Abrir Query para manutenção da Nota Fiscal
  DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL.Close;
  DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL.ParamByName('nf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL.ParamByName('nf_id').AsInteger := pAbertura.pInteger01;
  DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL.Open;

  // Abrir Query Lista Recebimentos
  if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_PEDIDO_VENDA.AsInteger > 0) then
  begin
    pAbertura.pString01 := 'VENDA';
    pAbertura.pInteger02 := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_PEDIDO_VENDA.AsInteger;
  end
  else
  begin
    pAbertura.pString01 := 'NF.EMIT';
    pAbertura.pInteger02 := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
  end;

  if ((DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ORIGEM.AsString <> 'NFCE') and
     (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ORIGEM.AsString <> 'PRE-VENDA'))
  then
  begin
    if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> EmptyStr) then
      UClassNotaFiscalEmitida115.AbrirQueryListaRecebimentos(pAbertura);
  end;

  if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_MODELO.AsString = '65') then
  begin
    //Abrir recebimento de quando vem da pre-venda
    if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ORIGEM.AsString <> 'NFCE') then
      UClassNotaFiscalEmitida115.AbrirQueryListaRecebimentosNFCE();

    // Recebidos NFCe formulario
    UClassNotaFiscalEmitida115.AbrirQueryListaRecebidosNFCe(pAbertura.pInteger01);

    try
      ObjNaturezaOperacao := UClassNaturezaOperacao.RetornarDadosNatOp(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger);

      if ObjNaturezaOperacao.NopGeraFinanceiro = 'S' then
        UClassNotaFiscalEmitida115.AbrirQueryListaRecebimentos(pAbertura);
    finally
      FreeAndNil(ObjNaturezaOperacao);
    end;
  end;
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

procedure FinalizarCadastro(Botao, Acao: string; pLocal: string = '');
var
  mensagem: string;
  vNotaID, vNotaNumero, vLocalNFCe: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vNotaID   := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ID.AsString;
    vNotaNumero := 'NF: ' + DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_NUMERO.AsString;
    vLocalNFCe := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ORIGEM.AsString;
    if (Acao = 'I') or (Acao = 'A') then
    begin
      // Calcular totais NFe
      UClassNotaFiscalEmitida115.CalcularValorNotaFiscal(Acao);

      // Se natureza operação da Nota permitir Baixar Estoque
      // Se os produtos não tiveremq acerto de estoque com data maior que a emissao da nota
      if ((DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') or (pLocal = 'PRE-VENDA'))
      then
      begin
        if (UClassNaturezaOperacao.RetornarDadosNatOp(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger).NopMovimentaEstoque = 'S') then
          UClassNotaFiscalEmitida115.MovimentarEstoque(Acao);
      end;

      // Gravar Nota Fiscal
      if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL.State in [dsEdit, dsInsert]) then
        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL.Post;

      // Gravar NFE
      if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFE.State in [dsEdit, dsInsert]) then
        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFE.Post;

      // Comitar e fechar Transação
      if (DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida.Active) then
        DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida.CommitRetaining;
    end
    else
    if ((Acao = 'V') or (Acao = 'NFE')) then
    begin
      // Gravar Nota Fiscal
      if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL.State in [dsEdit, dsInsert]) then
        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL.Post;

      // Gravar NFE
      if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFE.State in [dsEdit, dsInsert]) then
        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFE.Post;

      // Comitar e fechar Transação
      if (DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida.Active) then
        DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida.CommitRetaining;
    end
    else
    if (Acao = 'E') then
    begin
       // Excluir Financeiro Gerado
      UClassNotaFiscalEmitida115.ExcluiFinanceiro();

      // Excluir Movimentação de Estoque feita pela Nota Fiscal
      UClassNotaFiscalEmitida115.MovimentarEstoque(Acao);

       // Excluir Nota Fiscal Itens
      UClassNotaFiscalEmitida115.ExcluirNotaFiscalItem(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ID.AsInteger);

       // Excluir Nota Fiscal Cupom
      UClassNotaFiscalEmitida115.ExcluirNotaFiscalCupom(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ID.AsInteger);

      // Exclui Numero Nota Fiscal
       UClassNotaFiscalEmitida115.ExcluirNumeroNotaFiscal(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_MODELO.AsString,
                                                       DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_AMBIENTE.AsInteger,
                                                       DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_SERIE.AsInteger);

      // Excluir NFE
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFE.Delete;
      // Excluir Nota Fiscal
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL.Delete;

      // Comitar e fechar Transação
      if (DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida.Active) then
        DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida.CommitRetaining;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      if Acao = 'NFE' then Acao := 'A';
      QryNovo := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL;
      UClassAuditoria.AuditarQuery('TB_NOTA_FISCAL',
                                   'NOTA FISCAL EMITIDA',
                                   vNotaID,
                                   vNotaNumero,
                                   Acao,
                                   getNow,
                                   QryAnterior,
                                   QryNovo,
                                   DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida,
                                   TGlobal.GetInstance.UsuId);
    end;
    // Comitar e fechar Transação
    if (DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida.Active) then
      DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (Acao = 'I') then
    begin
//      if (not(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL.Active)) then
//        Exit;
      // Excluir Bordero Recebimento Itens
      UClassNotaFiscalEmitida115.ExcluirNotaFiscalItem(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ID.AsInteger);
      // Excluir Financeiro que já foram gerados
      UClassNotaFiscalEmitida115.ExcluiFinanceiro();
      // Excluir Numero Nota Fiscal
      UClassNotaFiscalEmitida115.ExcluirNumeroNotaFiscal(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_MODELO.AsString,
                                                      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_AMBIENTE.AsInteger,
                                                      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_SERIE.AsInteger);

      // Excluir NFE
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFE.Delete;
      // Excluir Nota Fiscal
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL.Delete;
      if (DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida.Active) then
        DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida.Commit;
    end
    else
    begin
      if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFE.State in [dsEdit]) then
        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFE.Cancel;
      if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL.State in [dsEdit]) then
        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL.Cancel;
      if (DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida.Active) then
        DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida.Rollback;
    end;
  end;
  // Fechar Query Lista Itens
  UClassNotaFiscalEmitida115.FecharQueryListaItens;
  // Fechar Query Lista Cheques
  UClassNotaFiscalEmitida115.FecharQueryListaCheques;
  // Fechar Query Lista Recebimentos
  UClassNotaFiscalEmitida115.FecharQueryListaRecebimentos;
  // Fechar Query NFE
  DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFE.Close;
  // Fechar Query Manutenção Nota Fiscal
  DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL.Close;
  // Fechar Query Lookup
  UClassNotaFiscalEmitida115.FecharQueryLookups;
  // Fehar Query que mostra auditoria do registro
  UClassAuditoria.FecharQueryAuditoriaRegistro;

  DMNotaFiscalEmitida115.fdmtbMSG_FISCAIS.Close;

  DMNotaFiscalEmitida115.ACBrNFeNota.NotasFiscais.Clear;

  if (DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida.Active) then
    DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida.Commit;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida.StartTransaction;
  DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL.Close;
  vAcaoManutencao := Acao;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    UClassNotaFiscalEmitida115.AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL.Insert;

    // 3 - Buscar o ultimo sequencial
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_NOTA_FISCAL');
    pAbertura.pInteger01 := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ID.AsInteger;

    // 4 - Preecher os campos chave
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_STATUS.AsString := 'D';
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_FINALIDADE.AsInteger := 1;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_DT_LANCAMENTO.AsDateTime := getNow;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_DT_EMISSAO.AsDateTime := getDate;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_DATA_SAIDA.AsDateTime := getDate;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_HORA_SAIDA.AsDateTime := Time;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VOLUME.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_PESO_LIQUIDO.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_PESO_BRUTO.AsFloat := 0;

    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_BC_ICMS_FRETE.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_ICMS_FRETE.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_PRODUTOS.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_BC_ICMS.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_ICMS.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_BC_ST.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_ST.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_BC_IPI.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_IPI.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_DESPESAS.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_DESCONTO.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_TIPO_FRETE.AsInteger := 1; // Frete Padrao FOB - Por conta do Destinatário
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_FRETE.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_SEGURO.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_USUARIO.AsFloat := TGlobal.GetInstance.UsuId;
    // Preencher Financeiro
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_RECEBER_AVISTA.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_RECEBER_APRAZO.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_RECEBIDO_DINHEIRO.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_RECEBIDO_CARTAO.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_RECEBIDO_CHEQUE.AsFloat := 0;

    //a nfce veio direto e não da pré venda
    if (pAbertura.pString01 = 'NFCE') then
    begin
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_MODELO.AsString := '65';

      if (pAbertura.pInteger03 > 0) then
        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_SERIE.AsInteger := pAbertura.pInteger03
      else
        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_SERIE.AsInteger := DMNFCe.fdqryTB_NFCeECF_NFCE_SERIE.AsInteger;

      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_NUMERO.AsInteger := UClassNotaFiscalEmitida115.RetornaProximoNumeroNF(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_MODELO.AsString,
                                                                                                                  DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_SERIE.AsInteger);

      if (DMNFCe.fdqryTB_NFCeECF_CODIGO_CONSUMIDOR.AsInteger > 0) then
        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger       := DMNFCe.fdqryTB_NFCeECF_CODIGO_CONSUMIDOR.AsInteger
      else
        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger       := DMOrcamento.fdqryTB_ECFECF_CODIGO_CONSUMIDOR.AsInteger;

      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_TIPO_FRETE.AsString     := '9';
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ENTRADA_SAIDA.AsString  := 'S';
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_FINALIDADE.AsInteger    := 1;
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_CLIENTE_AVULSO.AsString := 'N';
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ORIGEM.AsString         := 'NFCE';
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ECF.AsInteger           := DMNFCe.fdqryTB_NFCeECF_ID.AsInteger;
    end;

    // 5 - Aplicar um commit não cíclico
    if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL.State in [dsEdit, dsInsert]) then
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL.Post;

    if (DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida.Active) then
      DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida.CommitRetaining;

    // 6 - Colocar o Query NFE em modo de edição
    UClassNotaFiscalEmitida115.AbrirQuery(pAbertura);

    // 6 - Colocar o dataset em modo de edição
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL.Edit;

    // Query NFE
    // 1 - Query NFE Abre junto com Query da Nota Fiscal

    // 2 - Incluir o novo registro
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFE.Insert;

    // 3 - Buscar o ultimo sequencial
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_NOTAFISCAL.AsInteger := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_USUARIO.AsInteger := TGlobal.GetInstance.UsuId;

    if ((pAbertura.pString01 <> 'NFCE') and (pAbertura.pString01 <> 'NOTA')) then
    begin
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_AMBIENTE.AsInteger := TGlobal.GetInstance.EmpnWsAmbiente;
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_FORMA_EMISSAO.AsInteger := TGlobal.GetInstance.EmpnGeralFormaEmissao;
    end
    else
    begin
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_AMBIENTE.AsInteger := TGlobal.GetInstance.EmpnWsAmbienteNFCe;
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_FORMA_EMISSAO.AsInteger := TGlobal.GetInstance.EmpnGeralFormaEmissaoNFCe;
    end;

    // 5 - Aplicar um commit não cíclico
    if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFE.State in [dsEdit, dsInsert]) then
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFE.Post;

    if (DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida.Active) then
      DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida.CommitRetaining;

    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFE.Edit;
  end;
  if (Acao = 'A') or (Acao = 'NFE')then
  begin
    // 1 - Abrir o dataset
    UClassNotaFiscalEmitida115.AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL.Edit;
    // 3 - Colocar o Query NFE em modo de edição
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFE.Edit;

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL.SQL.Text;
    QryAnterior.ParamByName('nf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('nf_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C') then
  begin
    // 1 - Abrir o dataset
    UClassNotaFiscalEmitida115.AbrirQuery(pAbertura);
  end;
end;

procedure CalcularValorNotaFiscal(Acao: string);
begin
  if ((Acao = 'I') or (Acao = 'A') or (Acao = 'NFE')) then
  begin
    // Calcular Valor nOTA fISCAL
    if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ORIGEM.AsString = EmptyStr) then
      UClassNotaFiscalEmitida115.OnCalcFields()
    else
      UClassNotaFiscalEmitida115.OnCalcFieldsNFCe();

    // ICMS
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_BC_ICMS.AsCurrency := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_BC_ICMS.AsCurrency;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_ICMS.AsCurrency := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_ICMS.AsCurrency;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_ICMS_DESON.AsCurrency := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_ICMS_DESON.AsCurrency;

    // FCP
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_FCP_ICMS.AsCurrency := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_FCP_ICMS.AsCurrency;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_FCP_ST.AsCurrency := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_FCP_ST.AsCurrency;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_FCP_ST_RET.AsCurrency := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_FCP_ST_RET.AsCurrency;

    // ICMS Partilha entre UFs
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_FCP.AsCurrency := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_FCP.AsCurrency;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_ICMS_UF_ORIGEM.AsCurrency := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_ICMS_UF_ORIGEM.AsCurrency;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_ICMS_UF_DEST.AsCurrency := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_ICMS_UF_DEST.AsCurrency;

    // ST
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_BC_ST.AsCurrency := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_BC_ST.AsCurrency;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_ST.AsCurrency := TGlobal.GetInstance.Arredondar(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_ST.AsCurrency, 2);

    // IPI
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_BC_IPI.AsCurrency := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_BC_IPI.AsCurrency;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_IPI.AsCurrency := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_IPI.AsCurrency;

    // II
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_BC_II.AsCurrency := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_BC_II.AsCurrency;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_II.AsCurrency := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_II.AsCurrency;

    // PIS
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_PIS.AsCurrency := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_PIS.AsCurrency;

    // COFINS
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_COFINS.AsCurrency := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_COFINS.AsCurrency;

    // Total
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_PRODUTOS.AsCurrency := TGlobal.GetInstance.Arredondar(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_TOTAL_PRODUTOS.AsCurrency, 2);
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_FRETE.AsCurrency    := TGlobal.GetInstance.Arredondar(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_FRETE.AsCurrency, 2);
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_SEGURO.AsCurrency   := TGlobal.GetInstance.Arredondar(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_SEGURO.AsCurrency, 2);

    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_DESCONTO.AsCurrency := TGlobal.GetInstance.Arredondar(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_TOTAL_DESC.AsCurrency, 2);
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_DESPESAS.AsCurrency := TGlobal.GetInstance.Arredondar(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_TOTAL_ACREC.AsCurrency, 2);

    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsCurrency    := TGlobal.GetInstance.Arredondar(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_TOTAL_NOTA.AsCurrency, 2);

    // Peso
    if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ALTERAR_DADOS_VOLUME.AsString <> 'S') then
    begin
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_PESO_BRUTO.AsCurrency    := TGlobal.GetInstance.Arredondar(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_PESO_BRUTO.AsCurrency, 3);
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_PESO_LIQUIDO.AsCurrency    := TGlobal.GetInstance.Arredondar(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_PESO_LIQUIDO.AsCurrency, 3);
    end;

    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL_RECEBIDO.AsCurrency := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_TOTAL_RECEBIDO.AsCurrency;

    if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ORIGEM.AsString = 'NFCE') then
    begin
      //Volume
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VOLUME.AsCurrency := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VOLUMES.AsCurrency;

      // Calcular valor faltante ou troco
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_FALTA.AsCurrency := (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_TOTAL_NOTA.AsCurrency -
                                                                           DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_TOTAL_RECEBIDO.AsCurrency);

      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL_RECEBIDO.AsCurrency := UClassNotaFiscalEmitida115.RetornarValorRecebidoNFCe(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ID.AsInteger);
    end
    else
    begin
      // Calcular Valor Financeiro Nota Fiscal
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL_RECEBER.AsCurrency := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_TOTAL_RECEBER.AsCurrency;
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_RECEBIDO_CHEQUE.AsCurrency := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_RECEBIDO_CHEQUE.AsCurrency;
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_RECEBER_APRAZO.AsCurrency := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_RECEBER_APRAZO.AsCurrency;
    end;
  end;
end;

procedure OnCalcFields();
var
  registro, RegistroCheque: TBookmark;
begin
  if (DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.Active) then
  begin
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_BC_ICMS.asFloat := 0.0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_ICMS.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_ICMS_DESON.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_BC_ST.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_ST.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_TOTAL_PRODUTOS.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_BC_IPI.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_IPI.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_BC_II.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_II.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_PIS.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_COFINS.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_TOTAL_DESC.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_TOTAL_ACREC.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_SEGURO.AsCurrency := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_FRETE.AsCurrency  := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_TOTAL_NOTA.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_PESO_BRUTO.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_PESO_LIQUIDO.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_METRAGEM_CUBICA.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_CRED_ICMS.AsFloat := 0;

    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_FCP.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_FCP_ICMS.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_FCP_ST.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_FCP_ST_RET.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_ICMS_UF_ORIGEM.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_ICMS_UF_DEST.AsFloat := 0;

    registro := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.GetBookmark;
    DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.DisableControls;
    try
      DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.First;
      while not(DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.Eof) do
      begin
        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_BC_ICMS.AsFloat := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_BC_ICMS.AsFloat +
                                                  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_BC.AsFloat;

        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_ICMS.AsFloat := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_ICMS.AsFloat +
                                                  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_VALOR.AsFloat;

        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_ICMS_DESON.AsFloat := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_ICMS_DESON.AsFloat +
                                                  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_DESON_VALOR.AsFloat;

        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_FCP.AsFloat := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_FCP.AsFloat +
                                                  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_VALOR.AsFloat;

        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_ICMS_UF_ORIGEM.AsFloat := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_ICMS_UF_ORIGEM.AsFloat +
                                                  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_UF_ORIGEM.AsFloat;

        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_ICMS_UF_DEST.AsFloat := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_ICMS_UF_DEST.AsFloat +
                                                  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_UF_DEST.AsFloat;

        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_BC_ST.AsFloat := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_BC_ST.AsFloat +
                                                  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ST_BC.AsFloat;

        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_ST.AsFloat := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_ST.AsFloat +
                                                  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ST_VALOR.AsFloat;

        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_TOTAL_PRODUTOS.AsFloat := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_TOTAL_PRODUTOS.AsFloat +
                                                  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_SUB_TOTAL.AsFloat;

        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_FCP_ICMS.AsFloat := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_FCP_ICMS.AsFloat +
                                                  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_ICMS_VALOR.AsFloat;

        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_FCP_ST.AsFloat := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_FCP_ST.AsFloat +
                                                  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_ST_VALOR.AsFloat;

        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_FCP_ST_RET.AsFloat := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_FCP_ST_RET.AsFloat +
                                                  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_VALOR.AsFloat;

        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_BC_IPI.AsFloat := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_BC_IPI.AsFloat +
                                                  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_IPI_BC.AsFloat;

        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_IPI.AsFloat := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_IPI.AsFloat +
                                                  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_IPI_VALOR.AsFloat;

        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_PIS.AsFloat := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_PIS.AsFloat +
                                                  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_PIS_VALOR.AsFloat;

        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_BC_II.AsFloat := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_BC_II.AsFloat +
                                                  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_BC_II.AsFloat;

        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_II.AsFloat := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_II.AsFloat +
                                                  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_II.AsFloat;

        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_COFINS.AsFloat := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_COFINS.AsFloat +
                                                  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_CONFINS_VALOR.AsFloat;

        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_TOTAL_DESC.AsFloat := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_TOTAL_DESC.AsFloat
                                                  + (DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_DESCONTO.AsFloat
                                                  + DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_DESCONTO_RATEADO.AsFloat);

        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_TOTAL_ACREC.AsFloat := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_TOTAL_ACREC.AsFloat
                                                   + (DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_DESPESAS.AsFloat
                                                   + DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_DESPESAS_RATEADO.AsFloat);

        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_SEGURO.AsCurrency := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_SEGURO.AsCurrency
                                                   + DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_SEGURO.AsCurrency;

        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_FRETE.AsCurrency := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_FRETE.AsCurrency
                                                   + DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_FRETE.AsCurrency;

        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_TOTAL_NOTA.AsFloat := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_TOTAL_NOTA.AsFloat +
                                                  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_TOTAL.AsFloat;

        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_CRED_ICMS.AsFloat := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_CRED_ICMS.AsFloat +
                                                  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_CRED_VALOR.AsFloat;

        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_PESO_BRUTO.AsFloat := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_PESO_BRUTO.AsFloat +
                                                  (DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_PESO_BRUTO.AsFloat *DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_QUANTIDADE.AsFloat);

        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_PESO_LIQUIDO.AsFloat := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_PESO_LIQUIDO.AsFloat +
                                                  (DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_PESO_LIQUIDO.AsFloat * DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_QUANTIDADE.AsFloat);

        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_METRAGEM_CUBICA.AsFloat := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_METRAGEM_CUBICA.AsFloat +
                                                  (DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_METRAGEM_CUBICA.AsFloat * DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_QUANTIDADE.AsFloat);

        DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.Next;
      end;
    finally
      if (Registro <> nil) and (DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.RecordCount > 0) then
      begin
        DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.GotoBookmark(Registro);
        DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.FreeBookmark(Registro);
      end;
      DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.EnableControls;
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_TOTAL_NOTA.AsFloat := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_TOTAL_NOTA.AsFloat;
    end;
  end;

  // Financeiro
  DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_RECEBIDO_CHEQUE.AsFloat := 0;
  DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_TOTAL_RECEBIDO.AsFloat := 0;
  DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_RECEBER_APRAZO.AsFloat := 0;
  DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_TOTAL_RECEBER.AsFloat        := 0;
  DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_TOTAL_FINANCEIRO.AsFloat     := 0;

  // Cheques Recebidos
  if (DMNotaFiscalEmitida115.fdqryLISTA_CHEQUE_RECEBIDO.Active) then
  begin
    registro := DMNotaFiscalEmitida115.fdqryLISTA_CHEQUE_RECEBIDO.GetBookmark;
    DMNotaFiscalEmitida115.fdqryLISTA_CHEQUE_RECEBIDO.DisableControls;
    DMNotaFiscalEmitida115.fdqryLISTA_CHEQUE_RECEBIDO.First;
    while not(DMNotaFiscalEmitida115.fdqryLISTA_CHEQUE_RECEBIDO.Eof) do
    begin
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_RECEBIDO_CHEQUE.AsFloat := (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_RECEBIDO_CHEQUE.AsFloat
                                                              + DMNotaFiscalEmitida115.fdqryLISTA_CHEQUE_RECEBIDOCHR_VALOR_CHEQUE.AsFloat);

      DMNotaFiscalEmitida115.fdqryLISTA_CHEQUE_RECEBIDO.Next;
    end;
    DMNotaFiscalEmitida115.fdqryLISTA_CHEQUE_RECEBIDO.EnableControls;
    if (Registro <> nil) and (DMNotaFiscalEmitida115.fdqryLISTA_CHEQUE_RECEBIDO.RecordCount > 0) then
    begin
      DMNotaFiscalEmitida115.fdqryLISTA_CHEQUE_RECEBIDO.GotoBookmark(Registro);
      DMNotaFiscalEmitida115.fdqryLISTA_CHEQUE_RECEBIDO.FreeBookmark(Registro);
    end;
  end;

  // Recebidos
  if (DMNotaFiscalEmitida115.fdqryLISTA_RECEBIMENTO.Active) then
  begin
    registro := DMNotaFiscalEmitida115.fdqryLISTA_RECEBIMENTO.GetBookmark;
    DMNotaFiscalEmitida115.fdqryLISTA_RECEBIMENTO.DisableControls;
    DMNotaFiscalEmitida115.fdqryLISTA_RECEBIMENTO.First;
    while not(DMNotaFiscalEmitida115.fdqryLISTA_RECEBIMENTO.Eof) do
    begin
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_TOTAL_RECEBER.AsFloat := (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_TOTAL_RECEBER.AsFloat
                                                      + DMNotaFiscalEmitida115.fdqryLISTA_RECEBIMENTOVALOR_DOCUMENTO.AsFloat);

      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_TOTAL_FINANCEIRO.AsFloat := (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_TOTAL_FINANCEIRO.AsFloat
                                                      + DMNotaFiscalEmitida115.fdqryLISTA_RECEBIMENTOREC_VALOR.AsFloat);

      DMNotaFiscalEmitida115.fdqryLISTA_RECEBIMENTO.Next;
    end;
    DMNotaFiscalEmitida115.fdqryLISTA_RECEBIMENTO.EnableControls;
    if (Registro <> nil) and (DMNotaFiscalEmitida115.fdqryLISTA_RECEBIMENTO.RecordCount > 0) then
    begin
      DMNotaFiscalEmitida115.fdqryLISTA_RECEBIMENTO.GotoBookmark(Registro);
      DMNotaFiscalEmitida115.fdqryLISTA_RECEBIMENTO.FreeBookmark(Registro);
    end;

    // Total Recebido
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_TOTAL_RECEBIDO.AsFloat := (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_RECEBIDO_CHEQUE.AsFloat
                                                          + DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_RECEBIDO_DINHEIRO.AsFloat
                                                          + DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_RECEBIDO_CARTAO.AsFloat);
    // Valor a Receber à Prazo
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_RECEBER_APRAZO.AsFloat := (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_TOTAL_RECEBER.AsFloat
                                                           - DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_TOTAL_RECEBIDO.AsFloat);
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

    if (UClassNotaFiscalEmitida115.RetornaNumeroUltimaInutilizacao(pModelo, pSerie) >= Query.FieldByName('numero').AsInteger) then
      vProximoNumero := UClassNotaFiscalEmitida115.RetornaNumeroUltimaInutilizacao(pModelo, pSerie) + 1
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
   Query.ParamByName('nfn_nota_fiscal').AsInteger := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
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
    Query.Transaction := DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida;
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
    Query.ParamByName('nfn_nota_fiscal').AsInteger := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
    Query.ParamByName('nfn_modelo').AsString := pModelo;
    Query.ParamByName('nfn_serie').AsInteger := pSerie;
    Query.ParamByName('nfn_numero').AsInteger := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_NUMERO.AsInteger;
    Query.ParamByName('nfn_ambiente').AsInteger := pAmbiente;
    Query.ExecSQL;
    if (DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida.Active) then
     DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida.CommitRetaining;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AtualizarStatusNotaFiscal(pStatus: String);
begin
  if not(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL.State in [dsEdit, dsInsert]) then
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL.Edit;
  DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_STATUS.AsString := pStatus;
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
  if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') then
  begin
    if (pAcao = 'I') or (pAcao = 'A') or (pAcao = 'E')then
    begin
      UClassProduto.ExcluirMovimentacaoEstoqueNF('NOTA',
                                                 DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ID.AsInteger,
                                                 0,
                                                 DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida);
    end;
  end
  else
  begin
    if (pAcao = 'E')then
    begin
      UClassProduto.ExcluirMovimentacaoEstoqueNF('NFC-E',
                                                 DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ID.AsInteger,
                                                 0,
                                                 DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida);
    end;
  end;

  // Se for igual a EXCLUI não processa
  if (pAcao <> 'E') then
  begin
    DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.DisableControls;
    try
      DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.First;
      while not(DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.Eof) do
      begin
        // Alimentar Objeto ProdutoItem para inclusão do registro de Movimentação
        objProdutoMov := TProdutoItem.Create;
        try
          objProdutoMov.PrdmProduto          := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_PRODUTO.AsInteger;
          objProdutoMov.PrdmOrigemMovimento  := 'NOTA';
          objProdutoMov.PrdmOrigemNumero     := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_NOTA_FISCAL.AsInteger;
          objProdutoMov.PrdmUsuario          := TGlobal.GetInstance.UsuId;
          objProdutoMov.PrdmQuantidade       := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_QTDE_ESTOQUE.AsFloat;
          objProdutoMov.PrdmDtLancamento     := getNow();
          objProdutoMov.PrdmCustoDia         := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_CUSTO.AsFloat;
          if (pAcao = 'I') or (pAcao = 'A') then
          begin
            objProdutoMov.PrdmDtMovimento      := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_DT_EMISSAO.AsDateTime;
            // Se for Inclusão de Nota de Saída
            if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ENTRADA_SAIDA.AsString = 'S') then
            begin
              objProdutoMov.PrdmTipo             := 'SAI';
              objProdutoMov.PrdmHistorico        := 'SAÍDA REFERENTE A NOTA FISCAL EMITIDA: '+ DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_NUMERO.AsString +
                                                    ' SERIE: ' + DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_SERIE.AsString;
            end
            else
            if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ENTRADA_SAIDA.AsString = 'E') then
            begin
              objProdutoMov.PrdmCustoUN          := TGlobal.GetInstance.Arredondar(DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_TOTAL.AsFloat / DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_QTDE_ESTOQUE.AsFloat, 4);
              objProdutoMov.PrdmCusto            := TGlobal.GetInstance.Arredondar(DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_TOTAL.AsFloat, 2);

              objProdutoMov.PrdmTipo             := 'ENT';
              objProdutoMov.PrdmHistorico        := 'ENTRADA REFERENTE A NOTA FISCAL EMITIDA: '+ DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_NUMERO.AsString +
                                                    ' SERIE: ' + DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_SERIE.AsString;
            end;
          end;
          // Se for Cancelamento
          if (pAcao = 'C') then
          begin
            if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_DATA_HORA_CANC.AsDateTime > 0) then
              objProdutoMov.PrdmDtMovimento      := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_DATA_HORA_CANC.AsDateTime
            else
              objProdutoMov.PrdmDtMovimento      := getDate;
            // Se for Cancelamento de uma nota de Saída lança movimentação de Entrada
            if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ENTRADA_SAIDA.AsString = 'S') then
            begin
              objProdutoMov.PrdmTipo           := 'ENT';
              objProdutoMov.PrdmHistorico      := 'ENTRADA REFERENTE AO CANCELAMENTO DA NOTA FISCAL DE SAÍDA: '+ DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_NUMERO.AsString +
                                                  ' SERIE: ' + DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_SERIE.AsString;
            end
            else
            // Se for Cancelamento de uma nota de Entrada lança movimentação de Saída
            if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ENTRADA_SAIDA.AsString = 'E') then
            begin
              objProdutoMov.PrdmTipo           := 'SAI';
              objProdutoMov.PrdmHistorico      := 'SAÍDA REFERENTE AO CANCELAMENTO DA NOTA FISCAL DE ENTRADA: '+ DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_NUMERO.AsString +
                                                  ' SERIE: ' + DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_SERIE.AsString;
            end;
          end;
          // Incluir Movimentação para o Produto
          UClassProduto.IncluirMovimentacaoProdutoNF(objProdutoMov, DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida);
        finally
          FreeAndNil(objProdutoMov);
        end;
          DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.Next;
      end;
    finally
      DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.EnableControls;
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
    Query.Transaction := DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida;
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

function MontarDadosAdicionaisObrigatorios(pNotaFiscal, pGrupoCFOP, pRedespacho, pTipoFreteRed: Integer; pValorTotal, pAliqCredIcms, pValorCreditoIcms: Currency; pTipoDest, pUF: string): string;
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
  if (TGlobal.GetInstance.EmpCrt = 1) then
    vDadosAdicionais := 'DOCUMENTO EMITIDO POR EMPRESA OPTANTE PELO SIMPLES NACIONAL.';

  if (TGlobal.GetInstance.EmpCrt = 1) and (pValorCreditoIcms > 0) then
    vDadosAdicionais := vDadosAdicionais + #13 + 'PERMITE O APROVEITAMENTO DO CRÉDITO DE ICMS NO VALOR DE R$' + FormatCurr(',0.00', pValorCreditoIcms) + ' CORRESPONDENTE À ALÍQUOTA DE ' + FormatCurr(',0.00', pAliqCredIcms) + '%, NOS TERMOS DO ART. 23 DA LEI COMPLEMENTAR 123.';



  vDadosAdicionais := vDadosAdicionais + #13 + 'TOTAL APROXIMADOS DE TRIBUTOS FEDERAIS: ' + FormatCurr(',0.00', vValorTributos.vTribNacionais) +  '('+ FormatCurr(',0.00', ((vValorTributos.vTribNacionais * 100) /pValorTotal))+'%)' +
                                                 ', ESTADUAIS: ' +  FormatCurr(',0.00', vValorTributos.vTribEstaduais) +  '('+ FormatCurr(',0.00', ((vValorTributos.vTribEstaduais * 100) /pValorTotal))+'%)' +
                                                 ' E MUNICIPAIS: ' + FormatCurr(',0.00', vValorTributos.vTribMunicipal) + '('+ FormatCurr(',0.00', ((vValorTributos.vTribMunicipal * 100) /pValorTotal))+'%). Fonte: IBPT. ' ;

  // Mensagens de acordo com Tabela de Tributos
  DMNotaFiscalEmitida115.fdmtbMSG_FISCAIS.Open;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida;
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
        if (vObjNCMTributacao.NcmtNcm <> EmptyStr) and (vObjNCMTributacao.NcmtMsg.NMsgId > 0) and not(DMNotaFiscalEmitida115.fdmtbMSG_FISCAIS.Locate('MSG_ID', vObjNCMTributacao.NcmtMsg.NMsgId, [])) then
        begin
          DMNotaFiscalEmitida115.fdmtbMSG_FISCAIS.Insert;
          DMNotaFiscalEmitida115.fdmtbMSG_FISCAISMSG_ID.AsInteger      := vObjNCMTributacao.NcmtMsg.NMsgId;
          DMNotaFiscalEmitida115.fdmtbMSG_FISCAISMSG_MENSAGEM.AsString := vObjNCMTributacao.NcmtMsg.NMsgMensagem;
          DMNotaFiscalEmitida115.fdmtbMSG_FISCAIS.Post;
        end;
      finally
        FreeAndNil(vObjNCMTributacao);
      end;
      Query.Next;
    end;
    Query.Close;

    DMNotaFiscalEmitida115.fdmtbMSG_FISCAIS.First;
    while not(DMNotaFiscalEmitida115.fdmtbMSG_FISCAIS.Eof) do
    begin
      vDadosAdicionais := vDadosAdicionais + #13 + DMNotaFiscalEmitida115.fdmtbMSG_FISCAISMSG_MENSAGEM.AsString;
      DMNotaFiscalEmitida115.fdmtbMSG_FISCAIS.Next;
    end;
  finally
    FreeAndNil(Query);
    DMNotaFiscalEmitida115.fdmtbMSG_FISCAIS.Close;
  end;

  // Valores Agrupados por CFOP
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida;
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
      vDadosAdicionais := vDadosAdicionais + #13 + 'TOTAL CFOP ' + Query.FieldByName('nfi_cfop').AsString +': '
                         +FormatCurr(',0.00', Query.FieldByName('Total_Cfop').AsCurrency) + '.';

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
      vDadosAdicionais := vDadosAdicionais + #13 + 'Redespacho: ' + vTransportador.TranspRSocialNome + ' ' + vTransportador.TranspEndereco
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
    Query.Transaction := DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida;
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
    Query.Transaction := DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida;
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

function VerificarNumeracaoExiste(pModelo: string; pSerie, pNumero, pId: Integer): Integer;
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


    Query.ParamByName('nf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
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
  vFiltro := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.Filter;
  registro :=  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCALNF_ID.AsInteger;
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.DisableControls;
  try
    DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.Filtered := False;
    DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.Filter := 'nf_selecionado = ''S''';
    DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.Filtered := True;
    if not(DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.RecordCount > 0) then
      raise Exception.Create('Nenhuma Nota Fiscal foi selecionada.');


    DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.First;
    vModelo := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCALNF_MODELO.AsInteger;
    while not(DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.Eof) do
    begin
      if (DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCALNF_MODELO.AsInteger <> vModelo) then
        raise Exception.Create('Não é possível selecionar Notas Fiscais com modelos diferentes.');

//      if (pAcao = 'STATUS') then
//      begin
//        if (DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCALNF_STATUS.AsString <> 'D') and (DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCALNF_STATUS.AsString <> 'P') then
//          raise Exception.Create('Só é possível atualizar status de notas Digitadas ou Pendentes de Retorno.');
//      end;

      if (DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCALNF_STATUS.AsString = 'E') then
        vExisteErro := True;


      DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.Next;
    end;
  finally
    DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.Filtered := False;
    DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.Filter := vFiltro;
    DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.Filtered := True;
    DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.Refresh;
    DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.Locate('nf_id', registro);
    DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.Refresh;
    DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.EnableControls;
  end;
end;

// Nota Fiscal Itens
procedure AbrirQueryListaItens(pAberturaItem: TParametro);
begin
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.Close;
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Clear;
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add(' select                                                                                                                                                   ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_empresa,                                                                                                                     ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_nota_fiscal,                                                                                                                 ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_sequencia,                                                                                                                   ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_produto,                                                                                                                     ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_descricao,                                                                                                                   ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_quantidade,                                                                                                                  ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_qtde_estoque,                                                                                                                ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_fator_conversao,                                                                                                             ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_qtde_conversao,                                                                                                              ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_unidade,                                                                                                                     ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_cfop,                                                                                                                        ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_cest,                                                                                                                        ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_ncm,                                                                                                                         ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_status,                                                                                                                      ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_produto_digitado,                                                                                                            ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_valor_unitario,                                                                                                              ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_custo,                                                                                                                       ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_valor_sub_total,                                                                                                             ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_valor_desconto,                                                                                                              ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_valor_despesas,                                                                                                              ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_valor_seguro,                                                                                                                ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_valor_frete,                                                                                                                 ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_valor_total,                                                                                                                 ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_icms_origem,                                                                                                                 ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_icms_csosn,                                                                                                                  ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_icms_cst,                                                                                                                    ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_icms_bc,                                                                                                                     ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_icms_red_bc,                                                                                                                 ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_icms_valor,                                                                                                                  ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_icms_aliq,                                                                                                                   ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_icms_cred_aliq,                                                                                                              ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_icms_cred_valor,                                                                                                             ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_icms_st_bc,                                                                                                                  ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_icms_st_red_bc,                                                                                                              ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_icms_st_valor,                                                                                                               ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_icms_st_aliq,                                                                                                                ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_icms_mva,                                                                                                                    ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_icms_aliq_uf_dest,                                                                                                           ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_icms_partilha,                                                                                                               ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_icms_valor_difal,                                                                                                            ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_icms_valor_uf_dest,                                                                                                          ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_icms_valor_uf_origem,                                                                                                        ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_icms_bc_uf_dest,                                                                                                             ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_icms_aliq_inter,                                                                                                             ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_fcp_aliq,                                                                                                                    ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_fcp_valor,                                                                                                                   ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_ipi_cst,                                                                                                                     ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_ipi_bc,                                                                                                                      ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_ipi_valor,                                                                                                                   ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_ipi_aliq,                                                                                                                    ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_valor_impostos,                                                                                                              ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_tipo_produto,                                                                                                                ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_pis_cst,                                                                                                                     ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_pis_bc,                                                                                                                      ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_pis_aliq,                                                                                                                    ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_pis_valor,                                                                                                                   ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_confins_cst,                                                                                                                 ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_confins_bc,                                                                                                                  ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_confins_aliq,                                                                                                                ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_confins_valor,                                                                                                               ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_peso_liquido,                                                                                                                ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_peso_bruto,                                                                                                                  ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_metragem_cubica,                                                                                                             ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_bc_ii,                                                                                                                       ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_valor_ii,                                                                                                                    ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_valor_iof,                                                                                                                   ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_aliq_ii,                                                                                                                     ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_desp_aduaneiras,                                                                                                             ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_codigo_fci,                                                                                                                  ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_conteudo_importacao,                                                                                                         ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_fcp_bc,                                                                                                                      ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_perc_st,                                                                                                                     ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_fcp_st_ret_valor,                                                                                                            ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_fcp_st_ret_aliq,                                                                                                             ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_fcp_st_ret_bc,                                                                                                               ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_fcp_st_valor,                                                                                                                ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_fcp_st_aliq,                                                                                                                 ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_fcp_st_bc,                                                                                                                   ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_fcp_icms_valor,                                                                                                              ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_fcp_icms_aliq,                                                                                                               ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_fcp_icms_bc,                                                                                                                 ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_icms_substituo,                                                                                                              ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_icms_st_bc_ret,                                                                                                              ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_icms_st_valor_ret,                                                                                                           ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_icms_deson_valor,                                                                                                            ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_icms_valor_op,                                                                                                               ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_icms_dif_aliq,                                                                                                               ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_icms_dif_valor,                                                                                                              ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_mot_deson,                                                                                                                   ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_cod_benef,                                                                                                                   ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_valor_desconto_rateado,                                                                                                      ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_valor_despesas_rateado,                                                                                                      ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_produto.prd_descricao,                                                                                                                            ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     (select first 1 tb_prod_codigo_barras.prdc_cod_barras from tb_prod_codigo_barras                                                                     ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('      where (tb_prod_codigo_barras.prdc_empresa = :nfi_empresa) and                                                                                       ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('            (tb_prod_codigo_barras.prdc_produto = tb_nota_fiscal_item.nfi_produto) and                                                                    ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('            (tb_prod_codigo_barras.prdc_principal =  ''S'')                                                                                               ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('      ) as prd_cod_barras,                                                                                                                                ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     case when (not tb_nota_fiscal_item.nfi_icms_csosn is null) then tb_nota_fiscal_item.nfi_icms_origem ||tb_nota_fiscal_item.nfi_icms_csosn             ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('          when (not tb_nota_fiscal_item.nfi_icms_cst is null) then tb_nota_fiscal_item.nfi_icms_origem ||tb_nota_fiscal_item.nfi_icms_cst                 ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     end as CST_CSOSN,                                                                                                                                    ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_ncm.ncm_status,                                                                                                                                   ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_pedido_venda.pev_cod_ped_cliente,                                                                                                                 ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_produto.prd_codigo_anp,                                                                                                                           ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_produto.prd_percentual_glp,                                                                                                                       ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_produto.prd_percentual_gas_nacional,                                                                                                              ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_produto.prd_percentual_gas_importado,                                                                                                             ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_produto.prd_preco_kg_icms,                                                                                                                        ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_produto.prd_kg_unid_glp,                                                                                                                          ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_produto.prd_desc_prod_anp,                                                                                                                        ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_pedido,                                                                                                                      ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('     tb_nota_fiscal_item.nfi_pedido_item                                                                                                                  ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add(' from tb_nota_fiscal_item                                                                                                                                 ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('    left outer join tb_nota_fiscal on (tb_nota_fiscal_item.nfi_empresa = tb_nota_fiscal.nf_empresa) and (tb_nota_fiscal_item.nfi_nota_fiscal = tb_nota_fiscal.nf_id) ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('    left outer join tb_pedido_venda on (tb_nota_fiscal.nf_empresa = tb_pedido_venda.pev_empresa) and (tb_nota_fiscal.nf_pedido_venda = tb_pedido_venda.pev_id)       ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('    left outer join tb_produto on (tb_nota_fiscal_item.nfi_empresa = tb_produto.prd_empresa) and (tb_nota_fiscal_item.nfi_produto = tb_produto.prd_id)    ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('    left outer join tb_ncm on (tb_nota_fiscal_item.nfi_ncm = tb_ncm.ncm_codigo)  ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add(' where                                                            ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('    (                                                             ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('       (tb_nota_fiscal_item.nfi_empresa = :nfi_empresa)           ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('    and                                                           ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('       (tb_nota_fiscal_item.nfi_nota_fiscal = :nfi_nota_fiscal)   ');
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('    )                                                             ');

  if (pAberturaItem.pString01 <> 'NFCE') then
    DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('   order by tb_nota_fiscal_item.nfi_sequencia                     ')
  else
    DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.SQL.Add('   order by tb_nota_fiscal_item.nfi_sequencia desc                ');

  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.ParamByName('nfi_nota_fiscal').AsInteger := pAberturaItem.pInteger01;
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.Open();
end;

// Nota Fiscal Itens
procedure AtualizarQueryListaItens(pAberturaItem: TParametro);
begin
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.ParamByName('nfi_nota_fiscal').AsInteger := pAberturaItem.pInteger01;
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.Refresh();
end;

procedure FecharQueryListaItens();
begin
   DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.Close;
end;

procedure AbrirQueryListaIntermediador;
begin
  DMNotaFiscalEmitida115.fdqryLISTA_INTERMEDIADOR.Close;
  //DMNotaFiscalEmitida115.fdqryLISTA_INTERMEDIADOR.ParamByName('int_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaFiscalEmitida115.fdqryLISTA_INTERMEDIADOR.Open();
end;

procedure FinalizarCadastroItem(Botao, Acao: string);
var
  mensagem: string;
  vNotaID, vNotaItem: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vNotaID   := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ID.AsString;
    vNotaItem := 'Item: ' + DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO.AsString + ' - ' + DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_DESCRICAO.AsString;
    if (Acao = 'I') then
    begin
      // Calcular totais Bordero
      UClassNotaFiscalEmitida115.CalcularValorNotaFiscalItem(Acao);

      // Gravar Nota Item
      if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEM.State in [dsEdit, dsInsert]) then
        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEM.Post;

      // Gravar DI
      if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEM_DI.Active) then
      begin
        if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEM_DI.State in [dsEdit, dsInsert]) then
          DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEM_DI.Post;
      end;
    end
    else
    if (Acao = 'V') or (Acao = 'A') then
    begin
      if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEM.State in [dsEdit, dsInsert]) then
        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEM.Post;

      // Gravar DI
      if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEM_DI.Active) then
      begin
        if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEM_DI.State in [dsEdit, dsInsert]) then
          DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEM_DI.Post;
      end;
    end
    else
    if (Acao = 'E') then
    begin
      // Gravar DI
      if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEM_DI.Active) then
        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEM_DI.Delete;

      // Excluir Nota Fiscal
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEM.Delete;
    end;
    // Auditar se Estiver Alterando OS e Ação do Item for diferente de Visualizar
    if (vAcaoManutencao = 'A') and (Acao <> 'V') then
    begin
      QryItemNovo := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEM;
      UClassAuditoria.AuditarQuery('TB_NOTA_FISCAL', 'NOTA FISCAL EMITIDA ITEM', vNotaID, vNotaItem, Acao, getNow, QryItemAnterior, QryItemNovo, DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida, TGlobal.GetInstance.UsuId);

      QryDINovo := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEM_DI;
      UClassAuditoria.AuditarQuery('TB_NOTA_FISCAL', 'NOTA FISCAL ITEM DI', vNotaID, vNotaItem, Acao, getNow, QryDIAnterior, QryDINovo, DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida, TGlobal.GetInstance.UsuId);
    end;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEM.State in [dsEdit, dsInsert]) then
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEM.Cancel;

    if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEM_DI.State in [dsEdit, dsInsert]) then
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEM_DI.Cancel;
  end;
  DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEM.Close;
  DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEM_DI.Close;
end;

procedure IniciarCadastroItem(Acao: string; pAbertura: TParametro);
begin
  DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEM.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger02 := 0;
    AbrirQueryItem(pAbertura);

    // 2 - Incluir o novo registro
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEM.Insert;

    // 3 - Buscar o ultimo sequencial
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_NOTA_FISCAL.AsInteger := pAbertura.pInteger01;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_SEQUENCIA.AsInteger := UClassNotaFiscalEmitida115.SequencialNotaFiscalItem(pAbertura.pInteger01);
    pAbertura.pInteger02 := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_SEQUENCIA.AsInteger;

    // 4 - Preecher os campos chave
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_CFOP.AsString := pAbertura.pString01;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CST.AsString := '00';
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_QUANTIDADE.AsInteger := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_UNITARIO.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESCONTO.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESPESAS.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_TOTAL.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_BC.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_VALOR.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_ALIQ.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_BC.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_ALIQ.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_VALOR.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_BC.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_ALIQ.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_VALOR.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_BC.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_ALIQ.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_VALOR.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_SUB_TOTAL.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_IMPOSTOS.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_CALCULA_IMPOSTO.AsString := 'S';

    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_BC_UF_DEST.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ_UF_DEST.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ_INTER.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_PARTILHA.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_DIFAL.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_UF_ORIGEM.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_BC_UF_DEST.AsFloat := 0;

    if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_IMPORTACAO.AsString = 'S')  then
    begin
      AbrirQueryDI(pAbertura);
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEM_DI.Insert;
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEM_DINFDI_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEM_DINFDI_NOTA_FISCAL.AsInteger := pAbertura.pInteger01;
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEM_DINFDI_ITEM.AsInteger := pAbertura.pInteger02;
    end;

    // Abrir Memory Table de Observacoes fiscais
    DMNotaFiscalEmitida115.fdmtbMSG_FISCAIS.Open;
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryItem(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEM.Edit;

    // Copiar Query para Auditar
    QryItemAnterior := TFDQuery.Create(nil);
    QryItemAnterior.Connection := DMBase.fdconBase;
    QryItemAnterior.Transaction := DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida;
    QryItemAnterior.Close;
    QryItemAnterior.SQL.Clear;
    QryItemAnterior.SQL.Text := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEM.SQL.Text;
    QryItemAnterior.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryItemAnterior.ParamByName('nfi_nota_fiscal').AsInteger := pAbertura.pInteger01;
    QryItemAnterior.ParamByName('nfi_sequencia').AsInteger := pAbertura.pInteger02;
    QryItemAnterior.Open;

    if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_IMPORTACAO.AsString = 'S') then
    begin
      // 1 - Abrir o dataset
      AbrirQueryDI(pAbertura);
      // 2 - Colocar o dataset em modo de edição
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEM_DI.Edit;

      if not(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEM_DINFDI_EMPRESA.AsInteger > 0) then
        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEM_DINFDI_EMPRESA.AsInteger := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_EMPRESA.AsInteger;

      if not(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEM_DINFDI_NOTA_FISCAL.AsInteger > 0) then
        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEM_DINFDI_NOTA_FISCAL.AsInteger := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_NOTA_FISCAL.AsInteger;

      // Copiar Query para Auditar
      QryDIAnterior := TFDQuery.Create(nil);
      QryDIAnterior.Connection := DMBase.fdconBase;
      QryDIAnterior.Transaction := DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida;
      QryDIAnterior.Close;
      QryDIAnterior.SQL.Clear;
      QryDIAnterior.SQL.Text := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEM_DI.SQL.Text;
      QryDIAnterior.ParamByName('nfdi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
      QryDIAnterior.ParamByName('nfdi_nota_fiscal').AsInteger := pAbertura.pInteger01;
      QryDIAnterior.ParamByName('nfdi_item').AsInteger := pAbertura.pInteger02;
      QryDIAnterior.Open;
    end;

    // Abrir Memory Table de Observacoes fiscais
    DMNotaFiscalEmitida115.fdmtbMSG_FISCAIS.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C')  then
  begin
    // 1 - Abrir o dataset
    AbrirQueryItem(pAbertura);
    if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_IMPORTACAO.AsString = 'S')  then
      AbrirQueryDI(pAbertura);
  end;
end;

procedure AbrirQueryItem(pAbertura: TParametro);
begin
  // Abrir Query para manutenção do Item Nf
  DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEM.Close;
  DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEM.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEM.ParamByName('nfi_nota_fiscal').AsInteger := pAbertura.pInteger01;
  DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEM.ParamByName('nfi_sequencia').AsInteger := pAbertura.pInteger02;
  DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEM.Open;
end;

function SequencialNotaFiscalItem(pNotaFiscal: Integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida;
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
    Query.Transaction := DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida;

    // Exclui todos os Veiculos
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_nota_fiscal_item_veic       ');
    Query.SQL.Add(' where (nfiv_empresa = :nfiv_empresa) and     ');
    Query.SQL.Add('      (nfiv_nota_fiscal = :nfiv_nota_fiscal)  ');
    Query.ParamByName('nfiv_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nfiv_nota_fiscal').AsInteger := pNotaFiscal;
    Query.ExecSQL;
    if (DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida.Active) then
      DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida.CommitRetaining;

    // Exclui todos os itens
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_nota_fiscal_item            ');
    Query.SQL.Add(' where (nfi_empresa = :nfi_empresa) and     ');
    Query.SQL.Add('      (nfi_nota_fiscal = :nfi_nota_fiscal)  ');
    Query.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nfi_nota_fiscal').AsInteger := pNotaFiscal;
    Query.ExecSQL;
    if (DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida.Active) then
      DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida.CommitRetaining;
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
    Query.Transaction := DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida;
    // Exclui Cupom
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_nota_fiscal_cupom           ');
    Query.SQL.Add(' where (nfc_empresa = :nfc_empresa) and     ');
    Query.SQL.Add('      (nfc_nota_fiscal = :nfc_nota_fiscal)  ');
    Query.ParamByName('nfc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nfc_nota_fiscal').AsInteger := pNotaFiscal;
    Query.ExecSQL;
    if (DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida.Active) then
      DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida.CommitRetaining;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure CalcularICMSItem();
var
  vBaseICMS: Currency;
begin
  vBaseICMS := TGlobal.GetInstance.Arredondar((DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_SUB_TOTAL.AsCurrency
                                                       - DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESCONTO.AsCurrency
                                                       + DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESPESAS.AsCurrency
                                                       + DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_SEGURO.AsCurrency
                                                       + DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_FRETE.AsCurrency), 2);
  // Se não calcula impostos não calcula BC
  if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_CALCULA_IMPOSTO.AsString <> 'N') Then
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_BC.AsCurrency := vBaseICMS;
  // Calcular Redução da BC se existir
  if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_RED_BC.AsCurrency > 0) then
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_BC.AsCurrency := (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_BC.AsCurrency - (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_BC.AsCurrency * DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_RED_BC.AsCurrency / 100));


  DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR.AsCurrency := TGlobal.GetInstance.Arredondar((DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_BC.AsCurrency
                                                                                                      * (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ.AsCurrency / 100)), 2);

  // Se tiver ICMS Diferido
  if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_DIF_ALIQ.AsCurrency > 0) then
  begin
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_OP.AsCurrency := TGlobal.GetInstance.Arredondar((DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_BC.AsCurrency
                                                                                                          * (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ.AsCurrency / 100)), 2);

    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_DIF_VALOR.AsCurrency := TGlobal.GetInstance.Arredondar((DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_OP.AsCurrency
                                                                                                          * (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_DIF_ALIQ.AsCurrency / 100)), 2);


    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR.AsCurrency := TGlobal.GetInstance.Arredondar((DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_OP.AsCurrency
                                                                                                           - DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_DIF_VALOR.AsCurrency), 2);

    if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR.AsCurrency < 0) then
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR.AsCurrency := 0;
  end
  else
  begin // Icms sem diferimento
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR.AsCurrency := TGlobal.GetInstance.Arredondar((DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_BC.AsCurrency
                                                                                                          * (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ.AsCurrency / 100)), 2);

    if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR.AsCurrency < 0) then
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR.AsCurrency := 0;

    // Calcular ICMS Desonerado
    if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_MOT_DESON.AsInteger > 0) then
    begin
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_DESON_VALOR.AsCurrency := (TGlobal.GetInstance.Arredondar((vBaseICMS * (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ.AsCurrency / 100)), 2)
                                                                                     - DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR.AsCurrency);
    end;

    if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_DESON_VALOR.AsCurrency < 0) then
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_DESON_VALOR.AsCurrency := 0;
  end;

 // Calcular FCP
  if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ICMS_ALIQ.AsCurrency = 0) then
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ICMS_BC.AsCurrency := 0
  else
  begin
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ICMS_BC.AsCurrency := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_BC.AsCurrency;
  end;
  DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ICMS_VALOR.AsCurrency := TGlobal.GetInstance.Arredondar((DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ICMS_BC.AsCurrency
                                                                                                       * (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ICMS_ALIQ.AsCurrency / 100)), 2);
  if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ICMS_VALOR.AsCurrency < 0) then
   DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ICMS_VALOR.AsCurrency := 0;
end;

procedure CalcularSTItem();
var
  vBaseICMSST: Currency;
vValorICMS, vBaseICMS: Currency;
begin
  // Se não for simples nacional valor icms já foi calculado
  // Se for Simples Nacional calcula valor de ICMS para chegar ao valor de ST
  if (TGlobal.GetInstance.EmpCrt <>1) then
    vValorICMS := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR.AsCurrency
  else
  begin
    vBaseICMS := TGlobal.GetInstance.Arredondar((DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_SUB_TOTAL.AsCurrency
                                                       - DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESCONTO.AsCurrency
                                                       + DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESPESAS.AsCurrency
                                                       + DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_SEGURO.AsCurrency
                                                       + DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_FRETE.AsCurrency), 2);

    vValorICMS := TGlobal.GetInstance.Arredondar((vBaseICMS * (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ.AsCurrency / 100)), 2);


  end;

  vBaseICMSST := 0;
  // IPI Compõem base de calculo de ST
  if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_ALIQ.AsCurrency > 0) then
    vBaseICMSST := TGlobal.GetInstance.Arredondar((DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_SUB_TOTAL.AsCurrency
                                                 - DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESCONTO.AsCurrency
                                                 + DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESPESAS.AsCurrency
                                                 + DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_SEGURO.AsCurrency
                                                 + DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_VALOR.AsCurrency
                                                 + DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_FRETE.AsCurrency), 2);


  // Se não calcula impostos não calcula BC
  if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_CALCULA_IMPOSTO.AsString <> 'N') Then
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_BC.AsCurrency := vBaseICMSST + (vBaseICMSST * DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_MVA.AsCurrency / 100);

  // Calcular Redução da BC se existir
  if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_RED_BC.AsCurrency > 0) then
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_BC.AsCurrency := (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_BC.AsCurrency - (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_BC.AsCurrency * DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_RED_BC.AsCurrency / 100));


  // Calcular ST ((SubTotal * Aliquota ICMS ST / 100)-
  DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_VALOR.AsFloat := TGlobal.GetInstance.Arredondar((DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_BC.AsFloat
                                                                        * (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_ALIQ.AsFloat / 100))
                                                                        - vValorICMS, 2);

  if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_VALOR.AsCurrency < 0) then
   DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_VALOR.AsCurrency := 0;

  // Calcular FCP ST
  if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_ALIQ.AsCurrency = 0) then
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_BC.AsCurrency := 0
  else
  begin
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_BC.AsCurrency := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_BC.AsCurrency;
  end;
  DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_VALOR.AsCurrency := TGlobal.GetInstance.Arredondar((DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_BC.AsCurrency
                                                                                                       * (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_ALIQ.AsCurrency / 100))
                                                                                                       - DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_VALOR.AsCurrency, 2);
  if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_VALOR.AsCurrency < 0) then
   DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_VALOR.AsCurrency := 0;

  // Alíquota suportada pelo Consumidor Final (Aliquota ST * Aliq FCP ST)
  DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_PERC_ST.AsCurrency :=DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_ALIQ.AsCurrency
                                                                          +DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_ALIQ.AsCurrency;

end;

procedure CalcularPIS;
begin
  // Calcular PIS ((SubTotal + Outras Despezas) * (Aliquota PIS / 100))
  if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_ALIQ.AsCurrency = 0) then
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_BC.AsCurrency := 0
  else
  if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_CALCULA_IMPOSTO.AsString <> 'N') Then
  begin
    if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_IMPORTACAO.AsString = 'S') then
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_BC.AsCurrency := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_SUB_TOTAL.AsCurrency
    else
    begin
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_BC.AsCurrency := TGlobal.GetInstance.Arredondar((DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_SUB_TOTAL.AsCurrency
                                                                                                          - DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESCONTO.AsCurrency
                                                                                                          + DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESPESAS.AsCurrency
                                                                                                          + DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_SEGURO.AsCurrency
                                                                                                          + DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_FRETE.AsCurrency), 2);
      if (TGlobal.GetInstance.EmpcExcluirCMSBC = 'S') then
        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_BC.AsCurrency := TGlobal.GetInstance.Arredondar(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_BC.AsCurrency
                                                                                                            - DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR.AsCurrency, 2);
    end;
  end;

  DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_VALOR.AsCurrency := TGlobal.GetInstance.Arredondar((DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_BC.AsCurrency
                                                                                                       * (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_ALIQ.AsCurrency / 100)), 2);

end;

procedure CalcularCOFINS;
begin
  // Calcular COFINS ((SubTotal + Outras Despezas) * (Aliquota COFINS / 100))
  if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_ALIQ.AsCurrency = 0) then
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_BC.AsCurrency := 0
  else
  if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_CALCULA_IMPOSTO.AsString <> 'N') Then
  begin
    if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_IMPORTACAO.AsString = 'S') then
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_BC.AsCurrency := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_SUB_TOTAL.AsCurrency
    else
    begin
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_BC.AsCurrency :=  TGlobal.GetInstance.Arredondar((DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_SUB_TOTAL.AsCurrency
                                                                                                         - DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESCONTO.AsCurrency
                                                                                                         + DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESPESAS.AsCurrency
                                                                                                         + DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_SEGURO.AsCurrency
                                                                                                         + DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_FRETE.AsCurrency), 2);
      if (TGlobal.GetInstance.EmpcExcluirCMSBC = 'S') then
        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_BC.AsCurrency := TGlobal.GetInstance.Arredondar(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_BC.AsCurrency
                                                                                                                - DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR.AsCurrency, 2);
    end;
  end;
  DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_VALOR.AsCurrency := TGlobal.GetInstance.Arredondar((DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_BC.AsCurrency
                                                                                                           * (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_ALIQ.AsCurrency / 100)), 2);

end;

procedure CalcularPartilhaICMS;
begin
  // Calcular Partilha de ICMS em operações para consumidor Final não contrinbuinte
  if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_PARTILHA.AsCurrency > 0) then
  begin
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_BC_UF_DEST.AsCurrency := TGlobal.GetInstance.Arredondar((DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_SUB_TOTAL.AsCurrency
                                                                                - DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESCONTO.AsCurrency
                                                                                + DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESPESAS.AsCurrency
                                                                                + DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_SEGURO.AsCurrency
                                                                                + DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_FRETE.AsCurrency), 2);

    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_BC.AsCurrency := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_BC_UF_DEST.AsCurrency;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_VALOR.AsCurrency :=  TGlobal.GetInstance.Arredondar((DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_BC_UF_DEST.AsCurrency
                                                                                                            * (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ALIQ.AsCurrency / 100)), 2);

    if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ_UF_DEST.AsCurrency > DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ.AsCurrency) then
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_DIFAL.AsCurrency :=  TGlobal.GetInstance.Arredondar((DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_BC_UF_DEST.AsCurrency
                                                                                                            * ((DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ_UF_DEST.AsCurrency - DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ_INTER.AsCurrency) / 100)), 2)
    else
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_DIFAL.AsCurrency :=  0;

    if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_DIFAL.AsCurrency > 0) then
    begin
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_UF_ORIGEM.AsCurrency := TGlobal.GetInstance.Arredondar((DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_DIFAL.AsCurrency
                                                                                                            * ((100 - DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_PARTILHA.AsCurrency) / 100)), 2);
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_UF_DEST.AsCurrency := TGlobal.GetInstance.Arredondar((DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_DIFAL.AsCurrency
                                                                                                            * ((DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_PARTILHA.AsCurrency) / 100)), 2)
    end;
  end
  else
  begin
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ_UF_DEST.AsCurrency :=  0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ALIQ.AsCurrency  :=  0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_VALOR.AsCurrency :=  0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_DIFAL.AsCurrency :=  0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_UF_ORIGEM.AsCurrency :=  0;
  end;
end;

procedure CalcularQtdeMovEstoque();
begin
  // Se fator de conversão for Multiplicar
  if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_FATOR_CONVERSAO.AsString = 'M') then
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_ESTOQUE.AsFloat := (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_QUANTIDADE.AsFloat
                                                                                * DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_CONVERSAO.AsFloat)
  else // Se for Dividir
  if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_FATOR_CONVERSAO.AsString = 'D') then
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_ESTOQUE.AsFloat := (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_QUANTIDADE.AsFloat
                                                                                / DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_CONVERSAO.AsFloat)
  else
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_ESTOQUE.AsFloat := (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_QUANTIDADE.AsFloat);

  // Garantir quantidade a baixar no estoque
  if not (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_ESTOQUE.AsFloat > 0) then
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_ESTOQUE.AsFloat := (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_QUANTIDADE.AsFloat);

end;

procedure CalcularGrupoRetencaoICMS();
var
  vProdTributo: TProdutoTributo;
  vObjCliente: TCliente;
  vRegime: string;
begin
  if (tglobal.GetInstance.EmpnGerarTagRepasseICMS <> 'S') then
  begin
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_SUBSTITUO.AsCurrency    := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_BC_RET.AsCurrency    := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_VALOR_RET.AsCurrency := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_BC.AsCurrency     := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_ALIQ.AsCurrency   := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_VALOR.AsCurrency  := 0;
    exit;
  end;

  try
    vObjCliente := UClassCliente.RetornarDadosCliente(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger,
                                                      '',
                                                      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_MODELO.AsString);

    vRegime := vObjCliente.CliRegime;
  finally
    FreeAndNil(vObjCliente);
  end;
  if (vRegime = 'C') then
    exit;

  // ST Retido
  vProdTributo := UClassProduto.RetornarDadosProdutoTributo(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO.AsInteger);
  try
    // Se CRT 1 - SIMPLES NACIONAL
    if (tglobal.GetInstance.EmpCrt = 1) then
    begin
      if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CSOSN.AsString = '500') then
      begin
        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_SUBSTITUO.AsCurrency    := TGlobal.GetInstance.Arredondar(vProdTributo.PrdtICMSValorRet * DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_ESTOQUE.AsFloat, 2);
        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_BC_RET.AsCurrency    := TGlobal.GetInstance.Arredondar(vProdTributo.PrdtSTBCRet * DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_ESTOQUE.AsFloat, 2);
        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_VALOR_RET.AsCurrency := TGlobal.GetInstance.Arredondar(vProdTributo.PrdtSTValorRet * DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_ESTOQUE.AsFloat, 2);

        if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') then
        begin
          DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_BC.AsCurrency     := TGlobal.GetInstance.Arredondar(vProdTributo.PrdtFCPSTBCRet * DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_ESTOQUE.AsFloat, 2);
          DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_ALIQ.AsCurrency   := TGlobal.GetInstance.Arredondar(vProdTributo.PrdtFCPSTAliqRet * DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_ESTOQUE.AsFloat, 2);
          DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_VALOR.AsCurrency  := TGlobal.GetInstance.Arredondar(vProdTributo.PrdtFCPSTValorRet * DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_ESTOQUE.AsFloat, 2);
        end
        else
        begin
          DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_BC.AsCurrency     := 0;
          DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_ALIQ.AsCurrency   := 0;
          DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_VALOR.AsCurrency  := 0;
        end;
      end;
    end
    else
    begin
      if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CST.AsInteger = 60) then
      begin
        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_SUBSTITUO.AsCurrency    := TGlobal.GetInstance.Arredondar(vProdTributo.PrdtICMSValorRet * DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_ESTOQUE.AsFloat, 2);
        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_BC_RET.AsCurrency    := TGlobal.GetInstance.Arredondar(vProdTributo.PrdtSTBCRet * DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_ESTOQUE.AsFloat, 2);
        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_VALOR_RET.AsCurrency := TGlobal.GetInstance.Arredondar(vProdTributo.PrdtSTValorRet * DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_ESTOQUE.AsFloat, 2);

        if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') then
        begin
          DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_BC.AsCurrency     := TGlobal.GetInstance.Arredondar(vProdTributo.PrdtFCPSTBCRet * DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_ESTOQUE.AsFloat, 2);
          DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_ALIQ.AsCurrency   := TGlobal.GetInstance.Arredondar(vProdTributo.PrdtFCPSTAliqRet * DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_ESTOQUE.AsFloat, 2);
          DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_VALOR.AsCurrency  := TGlobal.GetInstance.Arredondar(vProdTributo.PrdtFCPSTValorRet * DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_ESTOQUE.AsFloat, 2);
        end
        else
        begin
          DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_BC.AsCurrency     := 0;
          DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_ALIQ.AsCurrency   := 0;
          DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_VALOR.AsCurrency  := 0;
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
    vCSOSN := StrToIntDef(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CSOSN.AsString, 500);

    // Calcular Valor Produtos ou SubTotal (Qtde * Unitário)
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_SUB_TOTAL.AsCurrency := TGlobal.GetInstance.Arredondar((DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_QUANTIDADE.AsFloat * DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_UNITARIO.AsFloat), 2);

    if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_CALCULA_IMPOSTO.AsString <> 'N') Then
    begin
      // Calcular Valores de impostos apenas se não for nota de Complemento
      if not(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_FINALIDADE.AsInteger in [2, 3]) then
      begin
        if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_IMPORTACAO.AsString = 'S') then
        begin
          DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_BC_II.AsCurrency := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_SUB_TOTAL.AsCurrency;
          DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_II.AsCurrency := TGlobal.GetInstance.Arredondar((DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_BC_II.AsCurrency
                                                                                                               * (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ALIQ_II.AsCurrency / 100)), 2);
        end;

        // Calcular IPI  (SubTotal * AliquotaIPI / 100)
        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_BC.AsCurrency := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_SUB_TOTAL.AsCurrency + DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_II.AsCurrency;
        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_VALOR.AsCurrency := TGlobal.GetInstance.Arredondar((DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_BC.AsCurrency
                                                                                                             * (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_ALIQ.AsCurrency / 100)), 2);

        // Se Empresa Não for Simples Nacional
        if ((TGlobal.GetInstance.EmpCrt <> 1) and (TGlobal.GetInstance.EmpCrt <> 4)) then
        begin
          if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CST.AsInteger in [00, 10, 20, 51, 70, 90]) then
          begin
            // Calcular ICMS
            UClassNotaFiscalEmitida115.CalcularICMSItem();
            // Calcula ST
            if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CST.AsInteger in [10, 70, 90]) then
              UClassNotaFiscalEmitida115.CalcularSTItem();
          end
          else
          if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CST.AsInteger = 30) then
          begin
            // Calcula ST
            UClassNotaFiscalEmitida115.CalcularSTItem();
          end
          else
          begin
            DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_BC.AsCurrency := 0;
            DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ.AsCurrency := 0;
            DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR.AsCurrency := 0;
            DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_RED_BC.AsCurrency := 0;
            DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_BC.AsCurrency := 0;
            DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_ALIQ.AsCurrency := 0;
            DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_VALOR.AsCurrency := 0;
            DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_RED_BC.AsCurrency := 0;
          end;
        end
        else
          // Se Empresa for CRT = 1 - Simples Nacional
        if (TGlobal.GetInstance.EmpCrt = 1) then
        begin
          // Se CSOCN 900 calcula ICMS
          if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CSOSN.AsString = '900') then
          begin
            // Calcular ICMS
            UClassNotaFiscalEmitida115.CalcularICMSItem();
            // Calcula ST
            UClassNotaFiscalEmitida115.CalcularSTItem();
          end
          else
          if (vCSOSN in [201, 202, 203]) then
          begin
            UClassNotaFiscalEmitida115.CalcularSTItem();
          end
          else
          begin
            DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_BC.AsCurrency := 0;
            DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ.AsCurrency := 0;
            DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR.AsCurrency := 0;
            DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_RED_BC.AsCurrency := 0;
            DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_BC.AsCurrency := 0;
            DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_ALIQ.AsCurrency := 0;
            DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_VALOR.AsCurrency := 0;
            DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_RED_BC.AsCurrency := 0;
          end;
        end;
        // Partilha ICMS
        UClassNotaFiscalEmitida115.CalcularPartilhaICMS;
        // PIS
        UClassNotaFiscalEmitida115.CalcularPIS;
        // COFINS
        UClassNotaFiscalEmitida115.CalcularCOFINS;
      end;
    end;

    // Soma dos Impostos do Item (ICMS + ST + IPI)
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_IMPOSTOS.AsCurrency := TGlobal.GetInstance.Arredondar((DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_VALOR.AsCurrency
                                                                                                               + DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_VALOR.AsCurrency
                                                                                                               + DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_VALOR.AsCurrency
                                                                                                               + DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_II.AsCurrency
                                                                                                               + DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_DESP_ADUANEIRAS.AsCurrency), 2);
    // Total Item (SubItem + IPI + ST - Desconto + Outras Despezas)
//    vBaseICMS
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_TOTAL.AsCurrency := TGlobal.GetInstance.Arredondar((DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_SUB_TOTAL.AsCurrency
                                                                                                              + DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_VALOR.AsCurrency
                                                                                                              + DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_II.AsCurrency
                                                                                                              + DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_VALOR.AsCurrency
                                                                                                              + DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_VALOR.AsCurrency
                                                                                                              - DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESCONTO.AsCurrency
                                                                                                              + DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESPESAS.AsCurrency
                                                                                                              + DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_SEGURO.AsCurrency
                                                                                                              + DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_DESP_ADUANEIRAS.AsCurrency
                                                                                                              + DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_FRETE.AsCurrency), 2);

     // Se nota for de importação demais impostos compoem a base de calculo do icms
    if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_IMPORTACAO.AsString = 'S') then
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_TOTAL.AsCurrency := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_TOTAL.AsCurrency
                                                                                + DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_VALOR.AsCurrency
                                                                                + DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_VALOR.AsCurrency;

    // Calcular Valor de Crédito de ICMS SN
    if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CRED_ALIQ.AsCurrency > 0) then
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CRED_VALOR.AsCurrency := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_TOTAL.AsCurrency *
                                                                                    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CRED_ALIQ.AsCurrency / 100;


    // Calcular Qtde que irá movimentar o estoque
    UClassNotaFiscalEmitida115.CalcularQtdeMovEstoque;

    // Calcular Retenção ICMS
    UClassNotaFiscalEmitida115.CalcularGrupoRetencaoICMS();
  end;
end;

procedure TributosComercio(pNatOp: TNaturezaOperacao; pProduto: TProduto; pUFDest, pRegime: String);
var
  vObjEstado: TEstado;
begin
  // Tributação
  if (TGlobal.GetInstance.EmpCrt = 1) then
  begin
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CSOSN.AsString := pProduto.PrdProdTributo.PrdtIcmsCsosn;

    // Buscar CFOP
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_CFOP.AsString := UClassCFOP.RetornarCFOP(pNatOp, pProduto, pUFDest);

    if ((DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_CFOP.AsString = '5102') and
       (pRegime = 'C'))
    then
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CSOSN.AsString := '102';

    //Se for nfc-e converto pra 5405
    if ((DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_MODELO.AsString = '65') and
       (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_CFOP.AsString = '5403'))
    then
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_CFOP.AsString := '5405';

    if (pProduto.PrdProdTributo.PrdtIcmsCsosn = '201') or
       (pProduto.PrdProdTributo.PrdtIcmsCsosn = '202') or
       (pProduto.PrdProdTributo.PrdtIcmsCsosn = '203')
    then
    begin
      vObjEstado := UClassCidade.RetornaDadosEstado(0, pUFDest);
      try
        if (vObjEstado.EstICMSAliq > 0) then
          DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ.AsFloat    := vObjEstado.EstICMSAliq
        else
          DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ.AsFloat    := pProduto.PrdProdTributo.PrdtIcmsStAliq;

        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_ALIQ.AsFloat := pProduto.PrdProdTributo.PrdtIcmsStAliq;
        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_MVA.AsFloat     := pProduto.PrdProdTributo.PrdtIcmsMVA;
        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_ALIQ.AsFloat  := pProduto.PrdProdTributo.PrdtFCPSTAliq;
      finally
        FreeAndNil(vObjEstado);
      end;
    end;
  end
  else
  begin
    // Tributação
    if (pProduto.PrdNCM <> EmptyStr) then
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_NCM.AsString    := pProduto.PrdNCM;

    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_CFOP.AsString     := UClassCFOP.RetornarCFOP(pNatOp, pProduto, pUFDest);

    //Se for nfc-e converto pra 5405
    if ((DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_MODELO.AsString = '65') and
       (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_CFOP.AsString = '5403'))
    then
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_CFOP.AsString := '5405';

    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CST.AsString := pProduto.PrdProdTributo.PrdtIcmsCst;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_COD_BENEF.AsString   := pProduto.PrdProdTributo.PrdtCodBenef;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_MOT_DESON.AsInteger  := pProduto.PrdProdTributo.PrdtMotDeson;

    // Erro se não houver CST
    if (pProduto.PrdProdTributo.PrdtIcmsCst = EmptyStr) and (tglobal.GetInstance.EmpCrt <> 1) then
      raise Exception.Create('Produto: ' + IntToStr(pProduto.PrdID) + ' - ' + pProduto.PrdDescricao + sLineBreak +
                             'não possui CST cadastrada.');

    // ICMS
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ORIGEM.AsString      := pProduto.PrdProdTributo.PrdtIcmsOrigem;

    // Tributados
    if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CST.AsInteger in [00, 10, 20, 30, 51, 70, 90]) then
    begin
      if (pUFDest <> TGlobal.GetInstance.EstSigla) then
      begin
        vObjEstado := UClassCidade.RetornaDadosEstado(0, pUFDest);
        try
          // Se calcula FCI
          if (StrToIntDef(pProduto.PrdProdTributo.PrdtIcmsOrigem, 0) in [1, 2, 3, 8])  then
          begin
            DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ.AsFloat    := 4;
          end
          else
          begin
            if (vObjEstado.EstICMSAliq > 0) then
              DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ.AsFloat    := vObjEstado.EstICMSAliq
            else
              DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ.AsFloat    := pProduto.PrdProdTributo.PrdtIcmsAliq;
          end;
          if (pRegime = 'C') and (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ICMS_ALIQ.AsFloat > 0) then
          begin
            DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ICMS_ALIQ.AsFloat := vObjEstado.EstFCPAliq;
            // Importante pasa aliquota FCP ST ser a do cadastro de ESTADO
            pProduto.PrdProdTributo.PrdtFCPSTAliq := vObjEstado.EstFCPAliq;
          end;
        finally
          FreeAndNil(vObjEstado);
        end;
      end
      else
        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ.AsFloat    := pProduto.PrdProdTributo.PrdtIcmsAliq;
     // FCP
      if (pRegime = 'C') then
        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ICMS_ALIQ.AsFloat := pProduto.PrdProdTributo.PrdtFCPAliq
      else
        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ICMS_ALIQ.AsFloat := 0;

      // Diferimento
      if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CST.AsInteger = 51) then
      begin
        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_DIF_ALIQ.AsFloat    := pProduto.PrdProdTributo.PrdtDifAliq;
      end;
      // Só tem Reducao de BC se for cst 20, 51, 70 ou 90
      if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CST.AsInteger in [20, 51, 70, 90]) then
      begin
        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_RED_BC.AsFloat     := pProduto.PrdProdTributo.PrdtIcmsRedBC;
      end;

      // Só tem aliquota de ST se for cst 10 ou 70
      if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CST.AsInteger in [10, 30, 70, 90]) then
      begin
        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_ALIQ.AsFloat     := pProduto.PrdProdTributo.PrdtIcmsStAliq;
        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_MVA.AsFloat         := pProduto.PrdProdTributo.PrdtIcmsMVA;
        if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CST.AsInteger in [70, 90]) then
          DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_RED_BC.AsFloat := pProduto.PrdProdTributo.PrdtIcmsStRedBC;
        if (pRegime = 'C') then
          DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_ALIQ.AsFloat    := pProduto.PrdProdTributo.PrdtFCPSTAliq
        else
          DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_ALIQ.AsFloat    := 0;
      end;
    end;
  end;
end;


procedure TributosIndustria(pObjNCMTributacao: TNCMTributo; pProduto: TProduto; pRegime, pUF: String);
var
  vObjEstado: TEstado;
begin
  // Se CRT 1 - SIMPLES NACIONAL
  if (tglobal.GetInstance.EmpCrt = 1) then
  begin
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CSOSN.AsString  := pObjNCMTributacao.NcmtIcmsCsosn;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_CFOP.AsString        := pObjNCMTributacao.NcmtCfop;
    if (pObjNCMTributacao.NcmtIcmsCsosn = '201') or
       (pObjNCMTributacao.NcmtIcmsCsosn = '202') or
       (pObjNCMTributacao.NcmtIcmsCsosn = '203') or
       (pObjNCMTributacao.NcmtIcmsCsosn = '900') then
    begin
      vObjEstado := UClassCidade.RetornaDadosEstado(0, pUF);
      try
        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ.AsFloat    := vObjEstado.EstICMSAliq;
      finally
        FreeAndNil(vObjEstado);
      end;

      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_ALIQ.AsFloat   := pObjNCMTributacao.NcmtIcmsStAliq;
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_MVA.AsFloat       := pObjNCMTributacao.NcmtIcmsSTMVA;
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_ALIQ.AsFloat  := pObjNCMTributacao.NcmtFCPStAliq;
    end;
  end
  else
  begin
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CST.AsString    := pObjNCMTributacao.NcmtIcmsCst;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_CFOP.AsString        := pObjNCMTributacao.NcmtCfop;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_COD_BENEF.AsString   := pObjNCMTributacao.NcmtCodBenef;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_MOT_DESON.AsInteger  := pObjNCMTributacao.NcmtMotDeson;
    // Tributados
    if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CST.AsInteger in [00, 10, 20, 30, 51, 70, 90]) then
    begin
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ.AsFloat    := pObjNCMTributacao.NcmtIcmsAliq;

      if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CST.AsInteger in [20, 51, 70, 90]) then
        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_RED_BC.AsFloat     := pObjNCMTributacao.NcmtIcmsRedBc;

      // Diferimento
      if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CST.AsInteger = 51) then
      begin
        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_DIF_ALIQ.AsFloat    := pObjNCMTributacao.NcmtDifAliq;
      end;

      // ST se for cst 10, 30, 70 ou 90
      if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CST.AsInteger in [10, 30, 70, 90]) then
      begin
        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_ALIQ.AsFloat := pObjNCMTributacao.NcmtIcmsStAliq;
        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_MVA.AsFloat     := pObjNCMTributacao.NcmtIcmsStMva;
        if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CST.AsInteger in [30, 70, 90]) then
          DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_RED_BC.AsFloat     := pObjNCMTributacao.NcmtIcmsStRedBc;
        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_ALIQ.AsFloat  := pObjNCMTributacao.NcmtFCPStAliq;
      end;
      // Recebe Aliq FCP
      if (pRegime = 'C') then
        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ICMS_ALIQ.AsFloat := pObjNCMTributacao.NcmtFCPAliq
      else
        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ICMS_ALIQ.AsFloat := 0;
    end;

    if not(DMNotaFiscalEmitida115.fdmtbMSG_FISCAIS.Active) then
      DMNotaFiscalEmitida115.fdmtbMSG_FISCAIS.Open;

    // Adicionar Mensagens Fiscais
    if not(DMNotaFiscalEmitida115.fdmtbMSG_FISCAIS.Locate('MSG_ID', pObjNCMTributacao.NcmtMsg.NMsgId, [])) then
    begin
      //o q acontece se existir
      DMNotaFiscalEmitida115.fdmtbMSG_FISCAIS.Insert;
      DMNotaFiscalEmitida115.fdmtbMSG_FISCAISMSG_ID.AsInteger      := pObjNCMTributacao.NcmtMsg.NMsgId;
      DMNotaFiscalEmitida115.fdmtbMSG_FISCAISMSG_MENSAGEM.AsString := pObjNCMTributacao.NcmtMsg.NMsgMensagem;
      DMNotaFiscalEmitida115.fdmtbMSG_FISCAIS.Post;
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
  vObjNatOp := UClassNaturezaOperacao.RetornarDadosNatOp(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger);
  try
    if (vObjNatOp.NopDestinatarioRemetente = 'C') then
    begin
      try
        vObjCliente := UClassCliente.RetornarDadosCliente(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger,
                                                          '',
                                                          DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_MODELO.AsString);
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
        vObjFornecedor := UClassFornecedor.RetornarDadosFornecedor(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_FORNECEDOR.AsInteger);
        vUFDestinatario := vObjFornecedor.ForCidade.CidUF;
        vEstadoID := vObjFornecedor.ForCidade.CidEstado;
        vRegime := 'T';
      finally
        FreeAndNil(vObjFornecedor);
      end;
    end;

    // Impostos do produto
    // ICMS
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ORIGEM.AsString := pProduto.PrdProdTributo.PrdtIcmsOrigem;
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
      vObjNCMTributacao := UClassNCMGrupo.RetornarDadosTributo(vGrupoTrib, vObjNatOp.NopCfopGrupo, DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_NCM.AsString, vUFDestinatario, vRegime, vTipoProd);
      // Tributação por Regime Dest especico e todos tipo Produto
      if (vObjNCMTributacao.NcmtNcm = EmptyStr) then
        vObjNCMTributacao := UClassNCMGrupo.RetornarDadosTributo(vGrupoTrib, vObjNatOp.NopCfopGrupo, DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_NCM.AsString, vUFDestinatario, vRegime, 'T');
      // Tributação por todos Regime Dest e tipo Produto especico
      if (vObjNCMTributacao.NcmtNcm = EmptyStr) then
        vObjNCMTributacao := UClassNCMGrupo.RetornarDadosTributo(vGrupoTrib, vObjNatOp.NopCfopGrupo, DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_NCM.AsString, vUFDestinatario, 'T', vTipoProd);
      // Tributação por todos Regime Dest e todos Produto especico
      if (vObjNCMTributacao.NcmtNcm = EmptyStr) then
        vObjNCMTributacao := UClassNCMGrupo.RetornarDadosTributo(vGrupoTrib, vObjNatOp.NopCfopGrupo, DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_NCM.AsString, vUFDestinatario);
    end;

    try
      // Tributação de Industria (Busca das Transações Fiscais)
      if (TGlobal.GetInstance.EmpTipoEmpresa = 'I') then
      begin
        // Não existe Tributação cadastrada
        if not(Assigned(vObjNCMTributacao)) or (vObjNCMTributacao.NcmtNcm = EmptyStr) then
          raise Exception.Create('Não existe tributação cadastrada para esta Operação ' + sLineBreak +
                                 'PRODUTO: ' + DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO.AsString + ' - ' + DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_DESCRICAO.AsString + sLineBreak +
                                 'NCM: ' + DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_NCM.AsString + sLineBreak +
                                 'UF: ' + vUFDestinatario);
        UClassNotaFiscalEmitida115.TributosIndustria(vObjNCMTributacao, pProduto, vRegime, vUFDestinatario);
      end
      else
      begin
        // Se for Comercio e Não Tiver Tributação cadastrada preenche com dados do cadastro do Produto e converte CFOP
        if Assigned(vObjNCMTributacao) and (vObjNCMTributacao.NcmtNcm <> EmptyStr) then
          UClassNotaFiscalEmitida115.TributosIndustria(vObjNCMTributacao, pProduto, vRegime, vUFDestinatario)
        else
          UClassNotaFiscalEmitida115.TributosComercio(vObjNatOp, pProduto, vUFDestinatario, vRegime);
      end;
    finally
      if Assigned(vObjNCMTributacao) then
        FreeAndNil(vObjNCMTributacao);
    end;

    if (pCFOP <> EmptyStr) then
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_CFOP.AsString := pCFOP;

    vCSOSN := StrToIntDef(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CSOSN.AsString, 500);

    // Se CRT 1 - SIMPLES NACIONAL
    if (tglobal.GetInstance.EmpCrt = 1) then
    begin
      if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_MODELO.AsString = '65') then
      begin
        if not(vCSOSN > 0) then
          vCSOSN := 500;
      end;

      if (vCSOSN in [201, 202, 203])
      or (vCSOSN = 500)
      or (vCSOSN = 900)
      then
        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_CEST.AsString := pProduto.PrdProdTributo.PrdtCest;

      // Aliquota de Crédito ICMS SN
      if ((vCSOSN in [101, 201]) or
         (vCSOSN = 900)) and
        (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_CFOP.AsString <> '5902')
        and (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_CFOP.AsString <> '6902')
      then
        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CRED_ALIQ.AsCurrency := vObjNatOp.NopAliqCreditoIcms
      else
        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CRED_ALIQ.AsCurrency := 0;

      if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_MODELO.AsString = '65') then
      begin
        if (vCSOSN = 500) then
          DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_CFOP.AsString := '5405'
        else
        if (vCSOSN = 400) then
          DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_CFOP.AsString := '5102'
        else
        if (vCSOSN = 900) then
          DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_CFOP.AsString := '5102'
        else
        begin
          vCSOSN := 102;
          DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_CFOP.AsString := '5102';
        end;
      end;
    end
    else
    begin
      if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CST.AsInteger in [10, 30, 60, 70, 90]) then
        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_CEST.AsString := pProduto.PrdProdTributo.PrdtCest;
    end;
  finally
    FreeAndNil(vObjNatOp);
  end;

    // IPI
  if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ENTRADA_SAIDA.AsString = 'S') then
  begin
    if (Copy(pProduto.PrdProdTributo.PrdtIpiCst, 01, 01) = '0') then
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_CST.AsString :=  '5' + Copy(pProduto.PrdProdTributo.PrdtIpiCst, 02, 01)
    else
    if (Copy(pProduto.PrdProdTributo.PrdtIpiCst, 01, 01) = '4') then
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_CST.AsString :=  '9' + Copy(pProduto.PrdProdTributo.PrdtIpiCst, 02, 01)
    else
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_CST.AsString :=  pProduto.PrdProdTributo.PrdtIpiCst;

    if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_MODELO.AsString = '65') then
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_CST.AsString :=  '53';

    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_ALIQ.AsCurrency := pProduto.PrdProdTributo.PrdtIpiAliq;
    // PIS
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_CST.AsString := pProduto.PrdProdTributo.PrdtPisCstSai;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_ALIQ.AsCurrency := pProduto.PrdProdTributo.PrdtPisAliqSai;

    // CONFINS
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_CST.AsString := pProduto.PrdProdTributo.PrdtConfinsCstSai;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_ALIQ.AsCurrency := pProduto.PrdProdTributo.PrdtConfinsAliqSai;

    if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_MODELO.AsString = '65') then
    begin
      if (TGlobal.GetInstance.EmpnCalcPisCofinsNFCe = 'N') then
      begin
        if (TGlobal.GetInstance.EmpnPisCofinsPadraoNFCe <> EmptyStr)  then
        begin
          DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_CST.AsString := TGlobal.GetInstance.EmpnPisCofinsPadraoNFCe;
          DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_CST.AsString := TGlobal.GetInstance.EmpnPisCofinsPadraoNFCe;
          DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_ALIQ.AsCurrency := 0;
          DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_ALIQ.AsCurrency := 0;
        end
        else
        begin
          DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_CST.AsString := '99';
          DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_CST.AsString := '99';
          DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_ALIQ.AsCurrency := 0;
          DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_ALIQ.AsCurrency := 0;
        end;
      end;
    end;
  end
  else
  begin
    if (Copy(pProduto.PrdProdTributo.PrdtIpiCst, 01, 01) = '5') then
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_CST.AsString :=  '0' + Copy(pProduto.PrdProdTributo.PrdtIpiCst, 02, 01)
    else
    if (Copy(pProduto.PrdProdTributo.PrdtIpiCst, 01, 01) = '9') then
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_CST.AsString :=  '4' + Copy(pProduto.PrdProdTributo.PrdtIpiCst, 02, 01)
    else
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_CST.AsString :=  pProduto.PrdProdTributo.PrdtIpiCst;

    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_ALIQ.AsCurrency := pProduto.PrdProdTributo.PrdtIpiAliq;
    // PIS
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_CST.AsString := pProduto.PrdProdTributo.PrdtPisCstEnt;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_ALIQ.AsCurrency := pProduto.PrdProdTributo.PrdtPisAliqEnt;
    // CONFINS
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_CST.AsString := pProduto.PrdProdTributo.PrdtConfinsCstEnt;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_ALIQ.AsCurrency := pProduto.PrdProdTributo.PrdtConfinsAliqEnt;
  end;

  if ((TGlobal.GetInstance.EmpCrt <> 1) and (TGlobal.GetInstance.EmpCrt <> 4)) then
  begin
    // Se For operação Inter Estadual
    if (vUFDestinatario <> TGlobal.GetInstance.EstSigla) and (vRegime = 'C') and (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ENTRADA_SAIDA.AsString = 'S')
      and (((tglobal.GetInstance.EmpCrt = 1) and (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CST.AsString <> '41')) or
           ((tglobal.GetInstance.EmpCrt <> 1) and (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CSOSN.AsString <> '300')))
    then
    begin
      vObjEstado := UClassCidade.RetornaDadosEstado(vEstadoID);
      try
        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_PARTILHA.AsCurrency      := TGlobal.GetInstance.EmpnICMSPartilhaUfDest;
        // Se tiver Aliquota de ICMS usa ela na Aliquota InterEstadual, se não pega a do cadastro de Estado
        if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ.AsCurrency > 0) then
          DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ_INTER.AsCurrency  := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ.AsCurrency
        else
          DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ_INTER.AsCurrency  := vObjEstado.EstICMSAliq;

        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ_UF_DEST.AsCurrency  := vObjEstado.EstICMSAliqConsFinal;

        // FCP informado no campo da UF destino
        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ALIQ.AsCurrency  := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ICMS_ALIQ.AsCurrency;
        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ICMS_ALIQ.AsCurrency := 0;
      finally
        FreeAndNil(vObjEstado);
      end;
    end;
  end;

  if (pProduto.PrdProdTributo.PrdtCodigoFCI <> EmptyStr) then
  begin
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_CODIGO_FCI.AsString   := pProduto.PrdProdTributo.PrdtCodigoFCI;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_CONTEUDO_IMPORTACAO.AsCurrency   := pProduto.PrdProdTributo.PrdtConteudoImportacao;
  end;

  UClassNotaFiscalEmitida115.CalcularValorNotaFiscalItem(pAcao);
end;

// Informações DI - Produtos Importados
procedure  AbrirQueryDI(pAbertura: TParametro);
begin
  DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEM_DI.Close;
  DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEM_DI.ParamByName('nfdi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEM_DI.ParamByName('nfdi_nota_fiscal').AsInteger := pAbertura.pInteger01;
  DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEM_DI.ParamByName('nfdi_item').AsInteger := pAbertura.pInteger02;
  DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEM_DI.Open;
end;

// Financeiro

// Cheques
procedure AbrirQueryListaCheques(pAberturaItem: TParametro);
begin
  DMNotaFiscalEmitida115.fdqryLISTA_CHEQUE_RECEBIDO.Close;
  DMNotaFiscalEmitida115.fdqryLISTA_CHEQUE_RECEBIDO.ParamByName('chr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaFiscalEmitida115.fdqryLISTA_CHEQUE_RECEBIDO.ParamByName('nota_fiscal').AsInteger := pAberturaItem.pInteger01;
  DMNotaFiscalEmitida115.fdqryLISTA_CHEQUE_RECEBIDO.Open();
end;

procedure AtualizarQueryListaCheques(pAberturaItem: TParametro);
begin
  DMNotaFiscalEmitida115.fdqryLISTA_CHEQUE_RECEBIDO.ParamByName('chr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaFiscalEmitida115.fdqryLISTA_CHEQUE_RECEBIDO.ParamByName('nota_fiscal').AsInteger := pAberturaItem.pInteger01;
  DMNotaFiscalEmitida115.fdqryLISTA_CHEQUE_RECEBIDO.Refresh();
end;

procedure FecharQueryListaCheques();
begin
  DMNotaFiscalEmitida115.fdqryLISTA_CHEQUE_RECEBIDO.Close;
end;

// Recebimentos
procedure AbrirQueryListaRecebimentos(pAberturaItem: TParametro);
begin
  DMNotaFiscalEmitida115.fdqryLISTA_RECEBIMENTO.Close();
  DMNotaFiscalEmitida115.fdqryLISTA_RECEBIMENTO.ParamByName('rec_empresa').AsInteger     := TGlobal.GetInstance.EmpId;
  DMNotaFiscalEmitida115.fdqryLISTA_RECEBIMENTO.ParamByName('rec_nota_fiscal').AsInteger := pAberturaItem.pInteger01;
  DMNotaFiscalEmitida115.fdqryLISTA_RECEBIMENTO.ParamByName('origem').AsString           := pAberturaItem.pString01;
  DMNotaFiscalEmitida115.fdqryLISTA_RECEBIMENTO.ParamByName('id_origem').AsInteger       := pAberturaItem.pInteger02;
  DMNotaFiscalEmitida115.fdqryLISTA_RECEBIMENTO.Open();
end;

procedure AbrirQueryListaRecebimentosNFCe();
begin
  DMNotaFiscalEmitida115.fdqryLISTA_NFCE_PGTO.Close();
  DMNotaFiscalEmitida115.fdqryLISTA_NFCE_PGTO.ParamByName('pev_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaFiscalEmitida115.fdqryLISTA_NFCE_PGTO.ParamByName('pev_nota_fiscal').AsInteger := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
  DMNotaFiscalEmitida115.fdqryLISTA_NFCE_PGTO.Open();
end;

procedure AtualizarQueryListaRecebimentos(pAberturaItem: TParametro);
begin
  DMNotaFiscalEmitida115.fdqryLISTA_RECEBIMENTO.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaFiscalEmitida115.fdqryLISTA_RECEBIMENTO.ParamByName('rec_nota_fiscal').AsInteger := pAberturaItem.pInteger01;
  DMNotaFiscalEmitida115.fdqryLISTA_RECEBIMENTO.ParamByName('origem').AsString           := pAberturaItem.pString01;
  DMNotaFiscalEmitida115.fdqryLISTA_RECEBIMENTO.ParamByName('id_origem').AsInteger       := pAberturaItem.pInteger02;
  DMNotaFiscalEmitida115.fdqryLISTA_RECEBIMENTO.Refresh();
end;

procedure FecharQueryListaRecebimentos();
begin
   DMNotaFiscalEmitida115.fdqryLISTA_RECEBIMENTO.Close;
end;

procedure GerarFinanceiro();
var
  vObjTipoMoedaSistemaS: Array of TEspecieMoeda;
  i : Integer;
begin
  // Separar o o valor a ser baixado em cada especie de pagamento DINHEIRO, CARTAO, CHEQUE  no recebimentos Sistema N
  i := 0;
  if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_RECEBIDO_DINHEIRO.AsCurrency > 0) then
  begin
    SetLength(vObjTipoMoedaSistemaS, i + 1);
    vObjTipoMoedaSistemaS[i].EspMoeda := 'DN';
    vObjTipoMoedaSistemaS[i].EspValor := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_RECEBIDO_DINHEIRO.AsCurrency;
    i := i + 1;
  end;
  if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_RECEBIDO_CARTAO.AsCurrency > 0) then
  begin
    SetLength(vObjTipoMoedaSistemaS, i + 1);
    vObjTipoMoedaSistemaS[i].EspMoeda   := 'CC';
    vObjTipoMoedaSistemaS[i].EspValor := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_RECEBIDO_CARTAO.AsCurrency;
    i := i + 1;
  end;
  if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_RECEBIDO_CHEQUE.AsCurrency > 0) then
  begin
    SetLength(vObjTipoMoedaSistemaS, i + 1);
    vObjTipoMoedaSistemaS[i].EspMoeda   := 'CH';
    vObjTipoMoedaSistemaS[i].EspValor := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_RECEBIDO_CHEQUE.AsCurrency;
    i := i + 1;
  end;

  UClassRecebimento.GerarRecebimentos(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_FORMA_PAGTO.AsInteger,
                                      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ID.AsInteger,
                                      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ID.AsInteger,
                                      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger,
                                      0,
                                      0,
                                      0,
                                      'NF.EMIT',
                                      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_NUMERO.AsString,
                                      'INCLUSÃO DO RECEBIMENTO PELA NOTA FISCAL NÙMERO:' + DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_NUMERO.AsString,
                                      'S',
                                      vObjTipoMoedaSistemaS,
                                      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsFloat, //- DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_IRRF.AsCurrency),
                                      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_RECEBIDO_DINHEIRO.AsFloat,    //AQUI ESTAVA COM TOTAL RECEBIDO
                                      0,                                                                            //TROQUEI PARA O VALOR DA ENTRADA 24/05/2022 ADRIANO
                                      0,
                                      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_DATA_SAIDA.AsDateTime,
                                      DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida);
end;

procedure ExcluiFinanceiro();
var
  registro: TBookmark;
begin
  // Excluir Recebimentos
  try
    if (DMNotaFiscalEmitida115.fdqryLISTA_RECEBIMENTO.RecordCount > 0) then
    begin
      // Abrir Query Lista Recebimentos
        UClassRecebimento.ExcluirRecebimentosGerados('VENDA',
                                                     DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_PEDIDO_VENDA.AsInteger,
                                                     DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida);

        UClassRecebimento.ExcluirRecebimentosGerados('NF.EMIT',
                                                     DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ID.AsInteger,
                                                     DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida);
    end;

    // Excluir Cheques
    if (DMNotaFiscalEmitida115.fdqryLISTA_CHEQUE_RECEBIDO.RecordCount > 0) then
    begin
      DMNotaFiscalEmitida115.fdqryLISTA_CHEQUE_RECEBIDO.First;
      while not(DMNotaFiscalEmitida115.fdqryLISTA_CHEQUE_RECEBIDO.Eof) do
      begin
        UClassChequeRecebido.ExcluirChequeRecebidoItem(DMNotaFiscalEmitida115.fdqryLISTA_CHEQUE_RECEBIDOCHR_ID.AsInteger, DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida);
        DMNotaFiscalEmitida115.fdqryLISTA_CHEQUE_RECEBIDO.Delete;
      end;
    end;
    // Limpar Valor Recebido Dinheiro e Cartão se Query estiver em Edição ou inserção
    if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL.State in [dsEdit, dsInsert]) then
    begin
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_RECEBIDO_DINHEIRO.AsFloat := 0;
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_RECEBIDO_CARTAO.AsFloat := 0;
    end;
  except
    on E: Exception do
    begin
      DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida.RollbackRetaining;
      raise Exception.Create('Erro ao Excluir Financeiro: ' + E.Message);
    end;
  end;
end;

// NFe

procedure AbrirQueryNFE(pAbertura: TParametro);
begin
    // Abrir Query para manutenção da Nota Fiscal
  DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFE.Close;
  DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFE.ParamByName('nfe_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFE.ParamByName('nfe_nota_fiscal').AsInteger := pAbertura.pInteger01;
  DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFE.Open;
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

      DMNotaFiscalEmitida115.ACBrNFeNota.Configuracoes.Certificados.VerificarValidade := True;

      // Repassa Dados para componente AcBrNFe
      DMNotaFiscalEmitida115.ACBrNFeNota.Configuracoes.Certificados.ArquivoPFX    := TGlobal.GetInstance.EmpnCertificadoCaminho;
      DMNotaFiscalEmitida115.ACBrNFeNota.Configuracoes.Certificados.NumeroSerie   := TGlobal.GetInstance.EmpnCertificadoSerial;
      DMNotaFiscalEmitida115.ACBrNFeNota.Configuracoes.Certificados.Senha         := TGlobal.GetInstance.EmpnCertificadoSenha;

      // Geral
      DMNotaFiscalEmitida115.ACBrNFeNota.Configuracoes.Geral.ModeloDF             := moNFe;
      // Versão 3.1  //
       DMNotaFiscalEmitida115.ACBrNFeNota.Configuracoes.Geral.VersaoDF            := ve400;
      // Versão 2.0
      // DMNotaFiscalEmitida115.ACBrNFeNota.Configuracoes.Geral.VersaoDF             := ve200;
      DMNotaFiscalEmitida115.ACBrNFeNota.Configuracoes.Geral.FormaEmissao          := StrToTpEmis(ok, IntToStr(TGlobal.GetInstance.EmpnGeralFormaEmissao));
      DMNotaFiscalEmitida115.ACBrNFeNota.Configuracoes.Geral.Salvar                := (TGlobal.GetInstance.EmpnGeralSalvarResposta = 'S');

      DMNotaFiscalEmitida115.ACBrNFeNota.Configuracoes.Geral.AtualizarXMLCancelado := True;
      DMNotaFiscalEmitida115.ACBrNFeNota.Configuracoes.Geral.ExibirErroSchema      := True;
      DMNotaFiscalEmitida115.ACBrNFeNota.Configuracoes.Geral.CamposFatObrigatorios := (TGlobal.GetInstance.EmpnCamposFatObrig = 'S');

      if (TGlobal.GetInstance.EmpnGerarTagRepasseICMS = 'S') then
        DMNotaFiscalEmitida115.ACBrNFeNota.Configuracoes.Geral.ForcarGerarTagRejeicao938 := fgtSempre
      else
        DMNotaFiscalEmitida115.ACBrNFeNota.Configuracoes.Geral.ForcarGerarTagRejeicao938 := fgtNunca;

      // WebServices
      DMNotaFiscalEmitida115.ACBrNFeNota.Configuracoes.WebServices.UF             := TGlobal.GetInstance.EmpnWsUf;
      DMNotaFiscalEmitida115.ACBrNFeNota.Configuracoes.WebServices.Ambiente       := StrToTpAmb(ok, IntToStr(TGlobal.GetInstance.EmpnWsAmbiente));

      DMNotaFiscalEmitida115.ACBrNFeNota.Configuracoes.WebServices.Visualizar     := False;
      DMNotaFiscalEmitida115.ACBrNFeNota.Configuracoes.WebServices.ProxyHost      := TGlobal.GetInstance.EmpnWsProxyHost;
      DMNotaFiscalEmitida115.ACBrNFeNota.Configuracoes.WebServices.ProxyPort      := TGlobal.GetInstance.EmpnWsProxyPorta;
      DMNotaFiscalEmitida115.ACBrNFeNota.Configuracoes.WebServices.ProxyUser      := TGlobal.GetInstance.EmpnWsProxyUsuario;
      DMNotaFiscalEmitida115.ACBrNFeNota.Configuracoes.WebServices.ProxyPass      := TGlobal.GetInstance.EmpnWsProxySenha;
      DMNotaFiscalEmitida115.ACBrNFeNota.Configuracoes.WebServices.Salvar         := True;

      if (UpperCase(TGlobal.GetInstance.EmpnWsSSLType) = UpperCase('LT_all')) then
        DMNotaFiscalEmitida115.ACBrNFeNota.Configuracoes.WebServices.SSLType := LT_all
      else
      if (UpperCase(TGlobal.GetInstance.EmpnWsSSLType) = UpperCase('LT_SSHv2')) then
        DMNotaFiscalEmitida115.ACBrNFeNota.Configuracoes.WebServices.SSLType := LT_SSHv2
      else
      if (UpperCase(TGlobal.GetInstance.EmpnWsSSLType) = UpperCase('LT_SSLv2')) then
        DMNotaFiscalEmitida115.ACBrNFeNota.Configuracoes.WebServices.SSLType := LT_SSLv2
      else
      if (UpperCase(TGlobal.GetInstance.EmpnWsSSLType) = UpperCase('LT_SSLv3')) then
        DMNotaFiscalEmitida115.ACBrNFeNota.Configuracoes.WebServices.SSLType := LT_SSLv3
      else
      if (UpperCase(TGlobal.GetInstance.EmpnWsSSLType) = UpperCase('LT_TLSv1')) then
        DMNotaFiscalEmitida115.ACBrNFeNota.Configuracoes.WebServices.SSLType := LT_TLSv1
      else
      if (UpperCase(TGlobal.GetInstance.EmpnWsSSLType) = UpperCase('LT_TLSv1_1')) then
        DMNotaFiscalEmitida115.ACBrNFeNota.Configuracoes.WebServices.SSLType := LT_TLSv1_1
      else
      if (UpperCase(TGlobal.GetInstance.EmpnWsSSLType) = UpperCase('LT_TLSv1_2')) then
        DMNotaFiscalEmitida115.ACBrNFeNota.Configuracoes.WebServices.SSLType := LT_TLSv1_2
      else
      if (UpperCase(TGlobal.GetInstance.EmpnWsSSLType) = UpperCase('LT_TLSv1_3')) then
        DMNotaFiscalEmitida115.ACBrNFeNota.Configuracoes.WebServices.SSLType := LT_TLSv1_3;

      DMNotaFiscalEmitida115.ACBrNFeNota.Configuracoes.Geral.SSLLib        := TSSLLib(TGlobal.GetInstance.EmpnCertificadoSSLLib);
      DMNotaFiscalEmitida115.ACBrNFeNota.Configuracoes.Geral.SSLCryptLib   := TSSLCryptLib(TGlobal.GetInstance.EmpnCertificadoSSLCryptLib);
      DMNotaFiscalEmitida115.ACBrNFeNota.Configuracoes.Geral.SSLHttpLib    := TSSLHttpLib(TGlobal.GetInstance.EmpnCertificadoSSLHttpLib);
      DMNotaFiscalEmitida115.ACBrNFeNota.Configuracoes.Geral.SSLXmlSignLib := TSSLXmlSignLib(TGlobal.GetInstance.EmpnCertificadoSSLXmlSignLib);

      with DMNotaFiscalEmitida115.ACBrNFeNota.Configuracoes.Arquivos do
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
      DMNotaFiscalEmitida115.ACBrNFeNota.Configuracoes.WebServices.AjustaAguardaConsultaRet := True;
      DMNotaFiscalEmitida115.ACBrNFeNota.Configuracoes.WebServices.AguardarConsultaRet := 4000;
      DMNotaFiscalEmitida115.ACBrNFeNota.DANFE := DMNotaFiscalEmitida115.ACBrNFeDANFEFast;

      // Danfe
      if (DMNotaFiscalEmitida115.ACBrNFeNota.DANFE <> nil) then
      begin
        // Danfe Retrato
        DMNotaFiscalEmitida115.ACBrNFeNota.DANFE.TipoDANFE := StrToTpImp(ok, '1');

        // Mostrar Preview ao transmitir a NFe
        DMNotaFiscalEmitida115.ACBrNFeDANFEFast.MostraPreview := (TGlobal.GetInstance.EmpnNFePreview <> 'N');

        // Mostrar setup
        DMNotaFiscalEmitida115.ACBrNFeDANFEFast.MostraSetup := (TGlobal.GetInstance.EmpnNFeEscolherImpressora <> 'N');

        // Impressora padrão
        DMNotaFiscalEmitida115.ACBrNFeDANFEFast.Impressora := TGlobal.GetInstance.EmpnNFeImpressoraPadrao;

        //DMNotaFiscalEmitida115.ACBrNFeDANFEFast.ShowDialog     := True;
        if (TGlobal.GetInstance.EmpnNFeNrVias > 0) then
          DMNotaFiscalEmitida115.ACBrNFeDANFEFast.NumCopias := TGlobal.GetInstance.EmpnNFeNrVias
        else
          DMNotaFiscalEmitida115.ACBrNFeDANFEFast.NumCopias := 1;

        DMNotaFiscalEmitida115.ACBrNFeDANFEFast.ExibeResumoCanhoto := True;

        // Logo
        DMNotaFiscalEmitida115.ACBrNFeDANFEFast.Logo    := TGlobal.GetInstance.EmpnGeralLogo;
        DMNotaFiscalEmitida115.ACBrNFeDANFEFast.ExpandeLogoMarca := True;
        DMNotaFiscalEmitida115.ACBrNFeDANFEFast.PathPDF := TGlobal.GetInstance.EmpnCaminhoPDF;
        DMNotaFiscalEmitida115.ACBrNFeDANFEFast.FastFile := TGlobal.GetInstance.EmpnGeralArquivosResposta + '\Report\DANFeRetratoNovo.fr3';
        DMNotaFiscalEmitida115.ACBrNFeDANFEFast.FastFileEvento := TGlobal.GetInstance.EmpnGeralArquivosResposta + '\Report\EVENTOS.fr3';

        DMNotaFiscalEmitida115.ACBrNFeDANFEFast.MargemInferior := 0;
        DMNotaFiscalEmitida115.ACBrNFeDANFEFast.MargemSuperior := 0;
        DMNotaFiscalEmitida115.ACBrNFeDANFEFast.MargemEsquerda := 0;
        DMNotaFiscalEmitida115.ACBrNFeDANFEFast.MargemDireita := 0;

        if (not (DirectoryExists(TGlobal.GetInstance.EmpnCaminhoPDF))) then
          CreateDir(TGlobal.GetInstance.EmpnCaminhoPDF);
      end;
    end
    else
    begin
      if not(DirectoryExists(TGlobal.GetInstance.EmpnGeralArquivosRespostaNFCe)) then
        raise Exception.Create('Diretório de Arquivos de Resposta não encontrado - VERIFIQUE');

      DMNotaFiscalEmitida115.ACBrNFeNota.Configuracoes.Certificados.VerificarValidade := True;
      // Repassa Dados para componente AcBrNFe
      DMNotaFiscalEmitida115.ACBrNFeNota.Configuracoes.Certificados.ArquivoPFX     := TGlobal.GetInstance.EmpnCertificadoCaminho;
      DMNotaFiscalEmitida115.ACBrNFeNota.Configuracoes.Certificados.NumeroSerie    := TGlobal.GetInstance.EmpnCertificadoSerial;
      DMNotaFiscalEmitida115.ACBrNFeNota.Configuracoes.Certificados.Senha          := TGlobal.GetInstance.EmpnCertificadoSenha;
      //CSC
      DMNotaFiscalEmitida115.ACBrNFeNota.Configuracoes.Geral.CSC                   := TGlobal.GetInstance.EmpnCSCNFCe;
      //ID CSC
      DMNotaFiscalEmitida115.ACBrNFeNota.Configuracoes.Geral.IdCSC                 := TGlobal.GetInstance.EmpnIdCSCNFCe;
      // Geral
      DMNotaFiscalEmitida115.ACBrNFeNota.Configuracoes.Geral.ModeloDF              := moNFCe;
      // Versão 3.1  //
       DMNotaFiscalEmitida115.ACBrNFeNota.Configuracoes.Geral.VersaoDF             := ve400;
      // Versão 2.0
       DMNotaFiscalEmitida115.ACBrNFeNota.Configuracoes.Geral.VersaoQRCode         := veqr200;
      DMNotaFiscalEmitida115.ACBrNFeNota.Configuracoes.Geral.FormaEmissao          := StrToTpEmis(ok, IntToStr(TGlobal.GetInstance.EmpnGeralFormaEmissaoNFCe));
      DMNotaFiscalEmitida115.ACBrNFeNota.Configuracoes.Geral.Salvar                := (TGlobal.GetInstance.EmpnGeralSalvarRespostaNFCe = 'S');

      DMNotaFiscalEmitida115.ACBrNFeNota.Configuracoes.Geral.AtualizarXMLCancelado := True;
      DMNotaFiscalEmitida115.ACBrNFeNota.Configuracoes.Geral.ExibirErroSchema      := True;
      DMNotaFiscalEmitida115.ACBrNFeNota.Configuracoes.Geral.CamposFatObrigatorios := (TGlobal.GetInstance.EmpnCamposFatObrigNFCe = 'S');

      // WebServices
      DMNotaFiscalEmitida115.ACBrNFeNota.Configuracoes.WebServices.UF             := TGlobal.GetInstance.EmpnWsUfNFCe;
      DMNotaFiscalEmitida115.ACBrNFeNota.Configuracoes.WebServices.Ambiente       := StrToTpAmb(ok, IntToStr(TGlobal.GetInstance.EmpnWsAmbienteNFCe));

      DMNotaFiscalEmitida115.ACBrNFeNota.Configuracoes.WebServices.Visualizar     := False;
      DMNotaFiscalEmitida115.ACBrNFeNota.Configuracoes.WebServices.ProxyHost      := TGlobal.GetInstance.EmpnWsProxyHost;
      DMNotaFiscalEmitida115.ACBrNFeNota.Configuracoes.WebServices.ProxyPort      := TGlobal.GetInstance.EmpnWsProxyPorta;
      DMNotaFiscalEmitida115.ACBrNFeNota.Configuracoes.WebServices.ProxyUser      := TGlobal.GetInstance.EmpnWsProxyUsuario;
      DMNotaFiscalEmitida115.ACBrNFeNota.Configuracoes.WebServices.ProxyPass      := TGlobal.GetInstance.EmpnWsProxySenha;
      DMNotaFiscalEmitida115.ACBrNFeNota.Configuracoes.WebServices.Salvar         := True;

      if (UpperCase(TGlobal.GetInstance.EmpnWsSSLTypeNFCe) = UpperCase('LT_all')) then
        DMNotaFiscalEmitida115.ACBrNFeNota.Configuracoes.WebServices.SSLType := LT_all
      else
      if (UpperCase(TGlobal.GetInstance.EmpnWsSSLTypeNFCe) = UpperCase('LT_SSHv2')) then
        DMNotaFiscalEmitida115.ACBrNFeNota.Configuracoes.WebServices.SSLType := LT_SSHv2
      else
      if (UpperCase(TGlobal.GetInstance.EmpnWsSSLTypeNFCe) = UpperCase('LT_SSLv2')) then
        DMNotaFiscalEmitida115.ACBrNFeNota.Configuracoes.WebServices.SSLType := LT_SSLv2
      else
      if (UpperCase(TGlobal.GetInstance.EmpnWsSSLTypeNFCe) = UpperCase('LT_SSLv3')) then
        DMNotaFiscalEmitida115.ACBrNFeNota.Configuracoes.WebServices.SSLType := LT_SSLv3
      else
      if (UpperCase(TGlobal.GetInstance.EmpnWsSSLTypeNFCe) = UpperCase('LT_TLSv1')) then
        DMNotaFiscalEmitida115.ACBrNFeNota.Configuracoes.WebServices.SSLType := LT_TLSv1
      else
      if (UpperCase(TGlobal.GetInstance.EmpnWsSSLTypeNFCe) = UpperCase('LT_TLSv1_1')) then
        DMNotaFiscalEmitida115.ACBrNFeNota.Configuracoes.WebServices.SSLType := LT_TLSv1_1
      else
      if (UpperCase(TGlobal.GetInstance.EmpnWsSSLTypeNFCe) = UpperCase('LT_TLSv1_2')) then
        DMNotaFiscalEmitida115.ACBrNFeNota.Configuracoes.WebServices.SSLType := LT_TLSv1_2
      else
      if (UpperCase(TGlobal.GetInstance.EmpnWsSSLTypeNFCe) = UpperCase('LT_TLSv1_3')) then
        DMNotaFiscalEmitida115.ACBrNFeNota.Configuracoes.WebServices.SSLType := LT_TLSv1_3;

      DMNotaFiscalEmitida115.ACBrNFeNota.Configuracoes.WebServices.TimeOut := TGlobal.GetInstance.EmpnCertificadoTimeOut;

      DMNotaFiscalEmitida115.ACBrNFeNota.Configuracoes.Geral.SSLLib        := TSSLLib(TGlobal.GetInstance.EmpnCertificadoSSLLib);
      DMNotaFiscalEmitida115.ACBrNFeNota.Configuracoes.Geral.SSLCryptLib   := TSSLCryptLib(TGlobal.GetInstance.EmpnCertificadoSSLCryptLib);
      DMNotaFiscalEmitida115.ACBrNFeNota.Configuracoes.Geral.SSLHttpLib    := TSSLHttpLib(TGlobal.GetInstance.EmpnCertificadoSSLHttpLib);
      DMNotaFiscalEmitida115.ACBrNFeNota.Configuracoes.Geral.SSLXmlSignLib := TSSLXmlSignLib(TGlobal.GetInstance.EmpnCertificadoSSLXmlSignLib);

      with DMNotaFiscalEmitida115.ACBrNFeNota.Configuracoes.Arquivos do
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
        PathSchemas        := TGlobal.GetInstance.EmpnGeralArquivosSchema + '\NFE';
        PathNFe            := TGlobal.GetInstance.EmpnCaminhoNFCe;
        PathInu            := TGlobal.GetInstance.EmpnCaminhoInu;
        PathEvento         := TGlobal.GetInstance.EmpnCaminhoEVENTONFCe;
      end;

      // tempo de retorno
      DMNotaFiscalEmitida115.ACBrNFeNota.Configuracoes.WebServices.AjustaAguardaConsultaRet := True;
      DMNotaFiscalEmitida115.ACBrNFeNota.Configuracoes.WebServices.AguardarConsultaRet := 4000;
      DMNotaFiscalEmitida115.ACBrNFeNota.DANFE := DMNotaFiscalEmitida115.ACBrNFeDANFCEFR;

      // Danfe
      if (DMNotaFiscalEmitida115.ACBrNFeNota.DANFE <> nil) then
      begin
        // Danfe Retrato
        DMNotaFiscalEmitida115.ACBrNFeNota.DANFE.TipoDANFE := StrToTpImp(ok, '4');
        // Mostrar Preview ao transmitir a NFe
        DMNotaFiscalEmitida115.ACBrNFeDANFCEFR.MostraPreview := (TGlobal.GetInstance.EmpnNFCePreview <> 'N');
        DMNotaFiscalEmitida115.ACBrNFeDANFCEFR.MostraSetup   := (TGlobal.GetInstance.EmpnNFCeSetup <> 'N');

        if (TGlobal.GetInstance.EmpnNFeNrVias > 0) then
          DMNotaFiscalEmitida115.ACBrNFeDANFCEFR.NumCopias := TGlobal.GetInstance.EmpnNFeNrVias
        else
          DMNotaFiscalEmitida115.ACBrNFeDANFCEFR.NumCopias := 1;

        //DMNotaFiscalEmitida115.ACBrNFeDANFCEFR.ExibeResumoCanhoto := True;
        // Logo
        DMNotaFiscalEmitida115.ACBrNFeDANFCEFR.Logo    := TGlobal.GetInstance.EmpnGeralLogo;
        DMNotaFiscalEmitida115.ACBrNFeDANFCEFR.PathPDF := TGlobal.GetInstance.EmpnCaminhoPDFNFCe;
        DMNotaFiscalEmitida115.ACBrNFeDANFCEFR.FastFile := TGlobal.GetInstance.EmpnGeralArquivosRespostaNFCe + '\Report\DANFeNFCe.fr3';
        DMNotaFiscalEmitida115.ACBrNFeDANFCEFR.FastFileEvento := TGlobal.GetInstance.EmpnGeralArquivosRespostaNFCe + '\Report\EventosNFCe.fr3';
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
  Result := DMNotaFiscalEmitida115.ACBrNFeNota.WebServices.StatusServico.Executar;
//  if ((TDate(DMNotaFiscalEmitida115.ACBrNFeNota.SSL.CertDataVenc) - getDate) < 45) then
//  begin
//    Application.CreateForm(TFrmAvisoCertificado, FrmAvisoCertificado);
//    try
//      FrmAvisoCertificado.ShowModal;
//      // Enviar E-mail
//      vMensagem := 'Certificado Vencendo dia: ' + FormatDateTime('dd/mm/yyyy', DMNotaFiscalEmitida115.ACBrNFeNota.SSL.CertDataVenc) + #13 +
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
  ok, vOpInterEstadual, vOpInterna, vOpMunicipal: Boolean;
  ObjCliente: TCliente;
  ObjFornecedor: TFornecedor;
  ObjTransportador: TTransportador;
  ObjNaturezaOperacao: TNaturezaOperacao;
  ObjFormaPagto: TFormaPagto;
  ObjCidade: TCidade;
  vSeqItens, vSeqParcela: Integer;
  vQtdeItens: Integer;
  vAberturaDI: TParametro;
  vDadosAdicionais, vCodigoEAN, vMensagemPedidoCliente: string;
  vDesconto: Currency;
  vTipoDest, vUFDest, vGrupoCFOP: string;
  ObjVendedor: TVendedor;
  ObjIntermediador: TIntermediador;
begin
  vOpMunicipal := False;
  vDesconto := 0;
  vSeqParcela := 0;
  vMensagemPedidoCliente := EmptyStr;
  Result := False;
  try
    DMNotaFiscalEmitida115.ACBrNFeNota.NotasFiscais.Clear;
    with DMNotaFiscalEmitida115.ACBrNFeNota.NotasFiscais.Add.NFe do
    begin

      // Cabeçalho da Nota Fiscal
      // -----------------------------------------------------------------------------------------------------------------------------

      // Versão
      // Ambiente
      if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') then
        Ide.tpAmb := StrToTpAmb(ok, IntToStr(TGlobal.GetInstance.EmpnWsAmbiente))
      else
        Ide.tpAmb := StrToTpAmb(ok, IntToStr(TGlobal.GetInstance.EmpnWsAmbienteNFCe));

      Ide.finNFe := StrToFinNFe(ok, DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_FINALIDADE.AsString);

      // Se a finalidade for de Devolução ou Complementar informar NFe referenciada
      if (StrToFinNFe(ok, DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_FINALIDADE.AsString) = fnDevolucao)
       or (StrToFinNFe(ok, DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_FINALIDADE.AsString) = fnComplementar)
      then
      begin
        with Ide.NFref.Add do
        begin
          refNFe := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_NFE_REFERENCIADA.AsString;
        end;
      end;

      // Verificar se nota fiscal possui cupons importados
      DMNotaFiscalEmitida115.fdqryLISTA_CUPONS.Close;
      DMNotaFiscalEmitida115.fdqryLISTA_CUPONS.ParamByName('nfc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
      DMNotaFiscalEmitida115.fdqryLISTA_CUPONS.ParamByName('nfc_nota_fiscal').AsInteger := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
      DMNotaFiscalEmitida115.fdqryLISTA_CUPONS.Open();
      if (DMNotaFiscalEmitida115.fdqryLISTA_CUPONS.RecordCount > 0) then
      begin
        DMNotaFiscalEmitida115.fdqryLISTA_CUPONS.First;
        while not(DMNotaFiscalEmitida115.fdqryLISTA_CUPONS.Eof) do
        begin
          with Ide.NFref.Add do
          begin
            RefECF.nECF := DMNotaFiscalEmitida115.fdqryLISTA_CUPONSECF_NUMERO_CX.AsString;
            RefECF.nCOO := DMNotaFiscalEmitida115.fdqryLISTA_CUPONSNFC_COO.AsString;
            RefECF.modelo := ECFModRef2D;
          end;
          DMNotaFiscalEmitida115.fdqryLISTA_CUPONS.Next;
        end;
      end;

      // Verificar se nota fiscal possui nfc-e
      DMNotaFiscalEmitida115.fdqryLISTA_NFCe.Close;
      DMNotaFiscalEmitida115.fdqryLISTA_NFCe.ParamByName('nfc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
      DMNotaFiscalEmitida115.fdqryLISTA_NFCe.ParamByName('nfc_nota_fiscal').AsInteger := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
      DMNotaFiscalEmitida115.fdqryLISTA_NFCe.Open();
      if (DMNotaFiscalEmitida115.fdqryLISTA_NFCe.RecordCount > 0) then
      begin
        DMNotaFiscalEmitida115.fdqryLISTA_NFCe.First;
        while not(DMNotaFiscalEmitida115.fdqryLISTA_NFCe.Eof) do
        begin
          with Ide.NFref.Add do
          begin
            RefECF.nECF := DMNotaFiscalEmitida115.fdqryLISTA_NFCeNF_SERIE.AsString;
            RefECF.nCOO := DMNotaFiscalEmitida115.fdqryLISTA_NFCeNFC_NUM_NFCE.AsString;
            RefECF.modelo := ECFModRef2B;
          end;
          DMNotaFiscalEmitida115.fdqryLISTA_NFCe.Next;
        end;
      end;

      // Tipo emissão 1 - teNormal, 2 - teContingencia, 3 - teSCAN, 4 - teDPEC, 5 - teFSDA
      //              6 - teSVCAN, 7 - teSVCRS, 8 - teSVCSP, 9 - teOffLine
      if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') then
      begin
        Ide.tpEmis := StrToTpEmis(ok, InttoStr(TGlobal.GetInstance.EmpnGeralFormaEmissao));
        // Garantir que a Nota vai receber a Forma de emissão configurada na empresa
        // Gravar o caminho do XML
        if not(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFE.State in [dsEdit, dsInsert]) then
          DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFE.Edit;
        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_FORMA_EMISSAO.AsInteger := TGlobal.GetInstance.EmpnGeralFormaEmissao;
        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFE.Post;
      end
      else
      begin
        Ide.tpEmis := StrToTpEmis(ok, DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_FORMA_EMISSAO.AsString)
      end;

      if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') then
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
        if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_FORMA_EMISSAO.AsInteger > 1) then
        begin
          Ide.dhCont := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_DT_EMISSAO.AsDateTime +
                        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_HORA_SAIDA.AsDateTime;

          Ide.xJust := TGlobal.GetInstance.EmpnMotivoContNFCe;

          if not(Length(Trim(TGlobal.GetInstance.EmpnMotivoContNFCe)) > 15) then
            raise Exception.Create('Para emissão de NF-e em contigência é necessário uma justificativa com mais de 15 caracteres.');
        end;
      end;

      // UF Ambiente WS
      if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') then
        Ide.cUF := UFparaCodigo(TGlobal.GetInstance.EmpnWsUf)
      else
        Ide.cUF := UFparaCodigo(TGlobal.GetInstance.EmpnWsUfNFCe);

      // Código Municipio
      if ((TGlobal.GetInstance.CidCodigoMunicipio = EmptyStr) or (Length(TGlobal.GetInstance.CidCodigoMunicipio) <> 7)) then
        raise Exception.Create('Código Município do Emitente inválido. VERIFIQUE!');
      Ide.cMunFG := StrToInt(TGlobal.GetInstance.CidCodigoMunicipio);

      // cNFe
      Ide.cNF := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_CNF.AsInteger;

      // Versão do aplicativo
      Ide.verProc := '1.0';

      // Tipo NFe
      Ide.tpNF := TGlobal.GetInstance.iif(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ENTRADA_SAIDA.AsString = 'S',tnSaida, tnEntrada);

      if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') then
      begin
        // Data Emissão
        Ide.dEmi := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_DT_EMISSAO.AsDateTime;

        // Data Saída/Entada
        Ide.dSaiEnt := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_DATA_SAIDA.AsDateTime +
                       DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_HORA_SAIDA.AsDateTime ;

        if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_HORA_SAIDA.AsDateTime > 0) then
          Ide.hSaiEnt := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_HORA_SAIDA.AsDateTime;
      end
      else
      begin
        // Data Emissão
        Ide.dEmi := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_DT_EMISSAO.AsDateTime +
                    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_HORA_SAIDA.AsDateTime ;
        // Data Saída/Entada
        Ide.dSaiEnt := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_DATA_SAIDA.AsDateTime +
                       DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_HORA_SAIDA.AsDateTime ;
      end;

      // Modelo (NF-e = 55) (Formulário = 1)
      Ide.modelo := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_MODELO.AsInteger;
      // Serie
      Ide.serie := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_SERIE.AsInteger;
      // Número NFe
      Ide.nNF := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_NUMERO.AsInteger;
      // Natureza Operação
      ObjNaturezaOperacao := UClassNaturezaOperacao.RetornarDadosNatOp(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger);
      try
        Ide.natOp := ObjNaturezaOperacao.NopDescricaoNF;
        if (ObjNaturezaOperacao.NopGeraFinanceiro = 'S') and (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_FINALIDADE.AsInteger = 1) then
        begin
          ObjFormaPagto := UClassFormaPagto.RetornarDadosFormaPagto(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_FORMA_PAGTO.AsInteger);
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
        Emit.CRT               := StrToCRT(ok, IntToStr(TGlobal.GetInstance.EmpCrt));                   // Colocar opção no Cadastro de Empresa
        Emit.CNPJCPF           := TGlobal.GetInstance.EmpCnpj;
        Emit.IE                := TGlobal.GetInstance.EmpIe;
        Emit.IEST              := '';                                   // Colocar opção no Cadastro de Empresa ????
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
          ObjFornecedor := UClassFornecedor.RetornarDadosFornecedor(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_FORNECEDOR.AsInteger);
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
                  Dest.IE        :=  ObjFornecedor.ForIeRg;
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
          finally
            FreeAndNil(ObjFornecedor);
          end;
        end
        else    //Se for Saída o Destinatario é o Cliente
        if (ObjNaturezaOperacao.NopDestinatarioRemetente = 'C') then // Se Destinatário for Cliente
        begin
          ObjCliente := UClassCliente.RetornarDadosCliente(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger,
                                                           '',
                                                           DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_MODELO.AsString);
          try
            if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_CLIENTE_AVULSO.AsString <> 'S') then
            begin
              Dest.CNPJCPF           := objCliente.CliCNPJCPF;
              // Se for pessoa fisica não é contribuinte
              if (ObjCliente.CliTipoPessoa = 'F') then
                Dest.indIEDest := inNaoContribuinte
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
                  Dest.IE        :=  ObjCliente.CliIeRg;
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
              Dest.EnderDest.cPais   := 1058;
              Dest.EnderDest.xPais   := 'BRASIL';
              Dest.EnderDest.fone    := ObjCliente.CliTelefone;
              vUFDest   := ObjCliente.CliCidade.CidUF;
              vTipoDest := ObjCliente.CliRegime;
            end
            else
            begin
              Dest.indIEDest         := inNaoContribuinte;
              Dest.xNome             := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_AVULSO_RAZAO.AsString;
              Dest.ISUF              := '';

              if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_AVULSO_CNPJ_CPF.AsString <> EmptyStr) then
                Dest.CNPJCPF := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_AVULSO_CNPJ_CPF.AsString;

              if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_AVULSO_ENDERECO.AsString <> EmptyStr) then
                Dest.EnderDest.xLgr := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_AVULSO_ENDERECO.AsString;

              if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_AVULSO_NUMERO.AsString <> EmptyStr) then
                Dest.EnderDest.nro := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_AVULSO_NUMERO.AsString;

              if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_AVULSO_COMPLEMENTO.AsString <> EmptyStr) then
                Dest.EnderDest.xCpl := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_AVULSO_COMPLEMENTO.AsString;

              if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_AVULSO_BAIRRO.AsString <> EmptyStr) then
                Dest.EnderDest.xBairro := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_AVULSO_BAIRRO.AsString;

              try
                ObjCidade := UClassCidade.RetornarDadosCidade(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_AVULSO_COD_CIDADE.AsInteger);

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

              Dest.EnderDest.UF   := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_AVULSO_ESTADO.AsString;

              if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_AVULSO_CEP.AsString <> EmptyStr) then
                Dest.EnderDest.CEP := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_AVULSO_CEP.AsInteger;

              if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_AVULSO_ENDERECO.AsString <> EmptyStr) then
                Dest.EnderDest.fone := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_AVULSO_TELEFONE.AsString;;

              Dest.EnderDest.cPais   := 1058;
              Dest.EnderDest.xPais   := 'BRASIL';
              vUFDest                := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_AVULSO_ESTADO.AsString;
              vTipoDest              := ObjCliente.CliRegime;
            end;
          finally
            FreeAndNil(ObjCliente);
          end;
        end;

        if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') then
        begin
          vOpMunicipal := (Emit.EnderEmit.cMun = Dest.EnderDest.cMun);
          if (Dest.idEstrangeiro <> EmptyStr) then
          begin
            vOpInterEstadual := False;
            vOpInterna := False;
            Ide.idDest := doExterior;
          end
          else
          if (Emit.EnderEmit.UF = Dest.EnderDest.UF) then
          begin
            vOpInterEstadual := False;
            vOpInterna := True;
            Ide.idDest := doInterna;
          end
          else
          begin
            vOpInterEstadual := True;
            vOpInterna := False;
            Ide.idDest := doInterestadual;
          end;
        end
        else
        begin
          vOpInterEstadual := False;
          vOpInterna := True;
          Ide.idDest := doInterna;
        end;

        if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_MODELO.AsString = '65') then
        begin
          Ide.idDest := doInterna;
          Ide.indPres := pcPresencial;
          Ide.indFinal := cfConsumidorFinal;
          Dest.indIEDest := inNaoContribuinte;
          vOpInterna := True;
        end;

        if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_INTERMEDIADOR.AsInteger > 0) then
        begin
          Ide.indPres := pcInternet;

          try
            ObjIntermediador := UClassIntermediador.RetornaDadosIntermediador(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_INTERMEDIADOR.AsInteger);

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
        DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.FetchAll;
        vQtdeItens := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.RecordCount;

        DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.First;
        while not(DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.Eof) do
        begin
          Inc(vSeqItens);

          with Det.Add do
          begin
            Prod.nItem    := vSeqItens;
            // Validar e informar cod barras
            if (ValidarGTIN(DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMPRD_COD_BARRAS.AsString) = EmptyStr) then
            begin
              if (Copy(DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMPRD_COD_BARRAS.AsString, 1, 1) = '0') and
                 (Length(DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMPRD_COD_BARRAS.AsString) > 13)
              then
                Prod.cEAN := copy(DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMPRD_COD_BARRAS.AsString, 2, Length(DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMPRD_COD_BARRAS.AsString))
              else
                Prod.cEAN := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMPRD_COD_BARRAS.AsString
            end
            else
            begin
              if (DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMPRD_COD_BARRAS.AsString <> EmptyStr) then
              begin
                vCodigoEAN := TGlobal.GetInstance.PreencherEspacoEsquerda(DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMPRD_COD_BARRAS.AsString, '0', 13);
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

            Prod.cProd    := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_PRODUTO.AsString;
            Prod.xProd    := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_DESCRICAO.AsString;
            if (DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_NCM.AsString <> EmptyStr) then
              Prod.NCM      := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_NCM.AsString;
            Prod.CFOP     := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_CFOP.AsString;
            Prod.uCom     := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_UNIDADE.AsString;
            Prod.qCom     := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_QUANTIDADE.AsFloat;
            Prod.vUnCom   := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_UNITARIO.AsFloat;
            Prod.vProd    := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_SUB_TOTAL.AsFloat;
            Prod.uTrib    := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_UNIDADE.AsString;
            Prod.qTrib    := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_QUANTIDADE.AsFloat;
            Prod.vUnTrib  := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_UNITARIO.AsFloat;

            Prod.vDesc    := TGlobal.GetInstance.Arredondar(DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_DESCONTO.AsFloat +
                                                            DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_DESCONTO_RATEADO.AsFloat, 2);

            // Outras Despezas Item +  o Valor de outras despezas / Qtde Itens
            Prod.vOutro   := (DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_DESPESAS.AsFloat +
                              DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_DESPESAS_RATEADO.AsFloat);

            // Dividindo o Valor de frete entre os itens
            Prod.vFrete   := (DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_FRETE.AsFloat);
            // Dividindo o Valor de seguro entre os itens
            Prod.vSeg     := (DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_SEGURO.AsFloat);
            // Cest
            if (DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_CEST.AsString <> EmptyStr) then
              Prod.CEST     := (DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_CEST.AsString);

            // FCI
            if (DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_CODIGO_FCI.AsString <> EmptyStr) then
              Prod.nFCI    := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_CODIGO_FCI.AsString;

            Prod.cBenef   := Trim(DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_COD_BENEF.AsString);

            vDesconto := vDesconto + Prod.vDesc;

//            if (Trim(DMNotaFiscalEmitida115.fdqrytb_NOTA_FISCAL_nf_xped.AsString) <> EmptyStr) then
//            begin
//              Prod.xPed := Copy(Trim(DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMPEV_COD_PED_CLIENTE.AsString), 1, 15);
//              Prod.nItemPed := Trim(DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_SEQUENCIA.AsString);
//              vMensagemPedidoCliente := Trim(DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMPEV_COD_PED_CLIENTE.AsString);
//            end;

            if ((Trim(DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMPEV_COD_PED_CLIENTE.AsString) <> EmptyStr) or
               (Trim(DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_PEDIDO.AsString) <> EmptyStr))
            then
            begin
              if (Trim(DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMPEV_COD_PED_CLIENTE.AsString) <> EmptyStr) then
                Prod.xPed := Copy(Trim(DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMPEV_COD_PED_CLIENTE.AsString), 1, 15)
              else
                Prod.xPed := Copy(Trim(DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_PEDIDO.AsString), 1, 15);

              if (DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_PEDIDO_ITEM.AsInteger > 0) then
                Prod.nItemPed := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_PEDIDO_ITEM.AsString
              else
                Prod.nItemPed := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_SEQUENCIA.AsString;

              vMensagemPedidoCliente := Trim(DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMPEV_COD_PED_CLIENTE.AsString);
            end;

            if (DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMPRD_CODIGO_ANP.AsInteger > 0) then
            begin
              Prod.uTrib := 'KG';
              Prod.comb.cProdANP := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMPRD_CODIGO_ANP.AsInteger;
              Prod.comb.descANP := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMPRD_DESC_PROD_ANP.AsString;
              Prod.comb.pGLP := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMPRD_PERCENTUAL_GLP.AsCurrency;
              Prod.comb.pGNn := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMPRD_PERCENTUAL_GAS_NACIONAL.AsCurrency;
              Prod.comb.pGNi := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMPRD_PERCENTUAL_GAS_IMPORTADO.AsCurrency;
              Prod.comb.UFcons := vUFDest;
            end;

            if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_IMPORTACAO.AsString = 'S') then
            begin
              vAberturaDI.pInteger01 := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_NOTA_FISCAL.AsInteger;
              vAberturaDI.pInteger02 := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_SEQUENCIA.AsInteger;
              UClassNotaFiscalEmitida115.AbrirQueryDI(vAberturaDI);
              with Prod.DI.Add do
              begin
                // Numero DI
                nDi := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEM_DINFDI_NUMERO.AsString;
                // Data DI
                dDi := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEM_DINFDI_DT_DI.AsDateTime;
                // Local Desembarque
                xLocDesemb := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEM_DINFDI_LOCAL_DESEMB.AsString;
                // UF Desmbarque
                UFDesemb := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEM_DINFDI_UF_DESEMB.AsString;
                // Data DI
                dDesemb := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEM_DINFDI_DT_DESEMB.AsDateTime;
                // Via de transporte 1 - Marítima; 2 - Fluvial; 3 - Lacustre; 4 - Aérea; 5 - Postal 6 - Ferroviária; 7 - Rodoviária; 8 - Conduto / Rede Transmissão; 9 - Meios Próprios; 10 - Entrada / Saída ficta.
                tpViaTransp := StrToTipoViaTransp(ok, DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEM_DINFDI_VIA_TRANSP.AsString);
                // valor da AFRMM - Adicional ao Frete para Renovação da Marinha Mercante no caso da via de transporte marítima.
                vAFRMM := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEM_DINFDI_VALOR_AFRMM.AsCurrency;
                // Forma de importação quanto a intermediação: 1 - Importação por conta própria; 2 - Importação por conta e ordem; 3 - Importação por encomenda;
                tpIntermedio := StrToTipoIntermedio(ok, DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEM_DINFDI_INTERMEDIO.AsString);
                // CNPJ do adquirente ou do encomendante no caso de importação por conta e ordem ou por encomenda.
                CNPJ := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEM_DINFDI_CNPJ_ADQ.AsString;
                // Sigla da UF do CNPJ do adquirente ou do encomendante no caso de importação por conta e ordem ou por encomenda.
                UFTerceiro := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEM_DINFDI_UF_ADQ.AsString;
                // informar o código do exportador, usado nos sistemas internos de informação do emitente da NF-e
                cExportador := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEM_DINFDI_EXPORTADOR.AsString;

                with adi.Add do
                begin
                  // Número Adição
                  nAdicao := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEM_DINFDI_ADICAO.AsInteger;
                  // Sequencia Adição
                  nSeqAdi := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEM_DINFDI_ITEM.AsInteger;
                  // Código fabricante estrangeiro
                  cFabricante := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEM_DINFDI_COD_FABRICANTE.AsString;
                  // Valor desconto DI
                  vDescDI := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEM_DINFDI_VALOR_DESC.AsCurrency;
                  // Número do ato concessório de Drawback quando aplicáve
                  nDraw := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEM_DINFDI_DRAWBACK.AsString;
                end;
              end;
              DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEM_DI.Close;
            end;

            with Imposto do
            begin
              // ICMS
              ICMS.orig        := StrToOrig(ok, DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ORIGEM.AsString);
              // Se CRT = 1 - SIMPLES NACIONAL
              if (TGlobal.GetInstance.EmpCrt = 1) then
              begin
                ICMS.CSOSN       := StrToCSOSNIcms(ok, DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_CSOSN.AsString);
                ICMS.pCredSN     := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_CRED_ALIQ.AsFloat;
                ICMS.vCredICMSSN := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_CRED_VALOR.AsFloat;
              end
              // Se CRT  2 - SIMPLES NACIONAL EXCESSO DO SUBLIMITE DA RECEITA BRUTA  ou 3 - TRIBUTAÇÃO NORMAL
              else
              begin
                ICMS.CST         := StrToCSTICMS(ok, DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_CST.AsString);
                ICMS.pCredSN       := 0;
                ICMS.vCredICMSSN   := 0;
              end;

              ICMS.modBC       := dbiValorOperacao;
              ICMS.vBC         := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_BC.AsFloat;
              ICMS.pICMS       := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ.AsFloat;
              ICMS.vICMS       := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_VALOR.AsFloat;
              ICMS.pRedBC      := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_RED_BC.AsFloat;

              // ICMS ST
              ICMS.modBCST       := dbisMargemValorAgregado;
              ICMS.vBCST         := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ST_BC.AsFloat;
              ICMS.pICMSST       := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ST_ALIQ.AsFloat;
              ICMS.vICMSST       := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ST_VALOR.AsFloat;
              ICMS.pMVAST        := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_MVA.AsFloat;
              ICMS.pRedBCST      := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ST_RED_BC.AsFloat;

              // ST REtido
              ICMS.vBCSTRet         := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ST_BC_RET.AsFloat;
              ICMS.vICMSSTRet       := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ST_VALOR_RET.AsFloat;
              ICMS.vICMSSubstituto  := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_SUBSTITUO.AsFloat;

              // FCP
              ICMS.vBCFCP := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_ICMS_BC.AsFloat;
              ICMS.pFCP   := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_ICMS_ALIQ.AsFloat;
              ICMS.vFCP   := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_ICMS_VALOR.AsFloat;

              ICMS.vBCFCPST := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_ST_BC.AsFloat;
              ICMS.pFCPST   := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_ST_ALIQ.AsFloat;
              ICMS.vFCPST   := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_ST_VALOR.AsFloat;

              ICMS.vBCFCPSTRet := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_BC.AsFloat;
              ICMS.pFCPSTRet   := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_ALIQ.AsFloat;
              ICMS.vFCPSTRet   := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_VALOR.AsFloat;

              ICMS.pST := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_PERC_ST.AsFloat;

              // Icms Desonerado
              if (DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_DESON_VALOR.AsCurrency > 0) then
              begin
                ICMS.vICMSDeson := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_DESON_VALOR.AsCurrency;
                ICMS.motDesICMS := StrTomotDesICMS(ok, DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_MOT_DESON.AsString);
              end;

              // Icms Diferido
              if (DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_DIF_VALOR.AsCurrency > 0) then
              begin
                ICMS.pDif     := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_DIF_ALIQ.AsCurrency;
                ICMS.vICMSOp  := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_OP.AsCurrency;
                ICMS.vICMSDif := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_DIF_VALOR.AsCurrency;
              end;

              // Partilha ICMS
              if (vUFDest <> TGlobal.GetInstance.EstSigla) and (vTipoDest = 'C') then
              begin
                ICMSUFDest.vBCUFDest      := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_BC_UF_DEST.AsFloat;
                ICMSUFDest.pICMSUFDest    := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ_UF_DEST.AsFloat;
                ICMSUFDest.pICMSInter     := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ_INTER.AsFloat;
                ICMSUFDest.vICMSUFDest    := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_UF_DEST.AsFloat;
                ICMSUFDest.vICMSUFRemet   := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_UF_ORIGEM.AsFloat;
                ICMSUFDest.pICMSInterPart := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_PARTILHA.AsFloat;
                ICMSUFDest.vBCFCPUFDest   := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_BC.AsFloat;
                ICMSUFDest.pFCPUFDest     := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_ALIQ.AsFloat;
                ICMSUFDest.vFCPUFDest     := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_VALOR.AsFloat;
              end;

              // IPI
              if (DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_IPI_CST.AsString <> EmptyStr) then
              begin
                IPI.CST          := StrToCSTIPI(ok, DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_IPI_CST.AsString);
                IPI.vBC          := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_SUB_TOTAL.AsFloat;
                IPI.pIPI         := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_IPI_ALIQ.AsFloat;
                IPI.vIPI         := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_IPI_VALOR.AsFloat;
              end;
              // PIS CONFINS
              if (DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_PIS_CST.AsString <> EmptyStr) then
              begin
                PIS.CST          := StrToCSTPIS(ok, DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_PIS_CST.AsString);
                PIS.vBC          := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_PIS_BC.AsFloat;
                PIS.pPIS         := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_PIS_ALIQ.AsFloat;
                PIS.vPIS         := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_PIS_VALOR.AsFloat;
              end;
              if (DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_CONFINS_CST.AsString <> EmptyStr) then
              begin
                COFINS.CST       := StrToCSTCOFINS(ok, DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_CONFINS_CST.AsString);
                COFINS.vBC       := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_CONFINS_BC.AsFloat;
                COFINS.pCOFINS   := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_CONFINS_ALIQ.AsFloat;
                COFINS.vCOFINS   := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_CONFINS_VALOR.AsFloat;
              end;

              // Se for nota de importação
              if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_IMPORTACAO.AsString = 'S') then
              begin
                II.vBc      := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_BC_II.AsCurrency;
                II.vDespAdu := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_DESP_ADUANEIRAS.AsCurrency;
                II.vII      := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_II.AsCurrency;
                II.vIOF     := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_IOF.AsCurrency;
              end;
            end;
          end;
          DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.Next;
        end;

        if (ObjNaturezaOperacao.NopGeraFinanceiro = 'S') then
        begin
          // Informações de fatura e duplicata se não for NFC-e
          if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') then
          begin
            DMNotaFiscalEmitida115.ACBrNFeDANFEFast.ExibeCampoFatura := True;
            //5 - Financeiro
            if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_PEDIDO_VENDA.AsInteger > 0) then
              Cobr.Fat.nFat  := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_PEDIDO_VENDA.AsString
            else
              Cobr.Fat.nFat  := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ID.AsString;

            Cobr.Fat.vOrig := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsFloat;
            Cobr.Fat.vDesc := 0;
            Cobr.Fat.vLiq  := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsFloat;
            ObjFormaPagto := UClassFormaPagto.RetornarDadosFormaPagto(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_FORMA_PAGTO.AsInteger);
            if (ObjFormaPagto.FpgNotaFiscal = 'P') then
            begin
              while not(DMNotaFiscalEmitida115.fdqryLISTA_RECEBIMENTO.Eof) do
              begin
                with Cobr.Dup.Add do
                begin
                  vSeqParcela := vSeqParcela + 1;
                  nDup  := FormatFloat('000', vSeqParcela);
                  dVenc := DMNotaFiscalEmitida115.fdqryLISTA_RECEBIMENTOREC_DT_VENCIMENTO.AsDateTime;
                  vDup  := DMNotaFiscalEmitida115.fdqryLISTA_RECEBIMENTOREC_VALOR.AsFloat;
                end;
                DMNotaFiscalEmitida115.fdqryLISTA_RECEBIMENTO.Next;
              end;
            end;

            //  NFE 4.0 - Informações de Pagamento
            //  Obrigatório o preenchimento do Grupo Informações de Pagamento para NF-e e NFC-e.
            //  Para as notas com finalidade de Ajuste ou Devolução o
            //  campo Forma de Pagamento deve ser preenchido com 90=Sem Pagamento.
            // Abrir Query Lista Recebimentos
            if (DMNotaFiscalEmitida115.ACBrNFeNota.Configuracoes.Geral.VersaoDF = ve400) then
            begin
              DMNotaFiscalEmitida115.fdqryLISTA_RECEBIMENTO.FetchAll;
              DMNotaFiscalEmitida115.fdqryLISTA_RECEBIMENTO.First;
              while not(DMNotaFiscalEmitida115.fdqryLISTA_RECEBIMENTO.Eof) do
              begin
                with pag.Add do
                begin
                  tPag  := StrToFormaPagamento(ok, FormatFloat('00', DMNotaFiscalEmitida115.fdqryLISTA_RECEBIMENTOFPG_FORMA_PAGTO_NFE.AsInteger));
                  vPag  := DMNotaFiscalEmitida115.fdqryLISTA_RECEBIMENTOREC_VALOR.AsFloat;
                  //Indico o tipo de integração
                  //1 - TEF
                  //2 - Máquininha
                  if ((DMNotaFiscalEmitida115.fdqryLISTA_RECEBIMENTOFPG_FORMA_PAGTO_NFE.AsInteger = 3) or
                     (DMNotaFiscalEmitida115.fdqryLISTA_RECEBIMENTOFPG_FORMA_PAGTO_NFE.AsInteger = 4))
                  then
                  begin
                    tpIntegra := StrTotpIntegra(ok, '2');
                  end;
                end;
                DMNotaFiscalEmitida115.fdqryLISTA_RECEBIMENTO.Next;
              end;
              pag.vTroco := 0;
            end;
          end
          else
          begin
            if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ORIGEM.AsString <> 'NFCE') then
            begin
              DMNotaFiscalEmitida115.fdqryLISTA_RECEBIMENTO.FetchAll;
              DMNotaFiscalEmitida115.fdqryLISTA_RECEBIMENTO.First;
              while not(DMNotaFiscalEmitida115.fdqryLISTA_RECEBIMENTO.Eof) do
              begin
                with pag.Add do
                begin
                  tPag  := StrToFormaPagamento(ok, FormatFloat('00', DMNotaFiscalEmitida115.fdqryLISTA_RECEBIMENTOFPG_FORMA_PAGTO_NFE.AsInteger));
                  vPag  := DMNotaFiscalEmitida115.fdqryLISTA_RECEBIMENTOREC_VALOR.AsFloat;
                  //Indico o tipo de integração
                  //1 - TEF
                  //2 - Máquininha
                  if ((DMNotaFiscalEmitida115.fdqryLISTA_RECEBIMENTOFPG_FORMA_PAGTO_NFE.AsInteger = 3) or
                     (DMNotaFiscalEmitida115.fdqryLISTA_RECEBIMENTOFPG_FORMA_PAGTO_NFE.AsInteger = 4))
                  then
                    tpIntegra := StrTotpIntegra(ok, '2');
                end;
                DMNotaFiscalEmitida115.fdqryLISTA_RECEBIMENTO.Next;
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
                       (DMNFCe.fdqryLISTA_NOTA_NFCE_PGNFPG_ESPECIE_MOEDA_NFE.AsString = '04'))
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
          if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_MODELO.AsString = '65') then
          begin
            if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ORIGEM.AsString <> 'NFCE') then
            begin
              if (DMNotaFiscalEmitida115.fdqryLISTA_NFCE_PGTO.RecordCount > 0) then
              begin
                DMNotaFiscalEmitida115.fdqryLISTA_NFCE_PGTO.FetchAll;
                DMNotaFiscalEmitida115.fdqryLISTA_NFCE_PGTO.First;
                pag.vTroco := DMNotaFiscalEmitida115.fdqryLISTA_NFCE_PGTOORC_VALOR_TROCO.AsFloat;
                while not(DMNotaFiscalEmitida115.fdqryLISTA_NFCE_PGTO.Eof) do
                begin
                  with pag.Add do
                  begin
                    if ((DMNotaFiscalEmitida115.fdqryLISTA_NFCE_PGTOORCP_FORMA_PAGTO_NFE.AsString = '03') or
                       ( DMNotaFiscalEmitida115.fdqryLISTA_NFCE_PGTOORCP_FORMA_PAGTO_NFE.AsString = '04'))
                    then
                       tpIntegra := StrTotpIntegra(ok, '2');
                    tPag  := StrToFormaPagamento(ok, DMNotaFiscalEmitida115.fdqryLISTA_NFCE_PGTOORCP_FORMA_PAGTO_NFE.AsString);
                    vPag  := DMNotaFiscalEmitida115.fdqryLISTA_NFCE_PGTOORCP_VALOR.AsFloat;
                  end;
                  DMNotaFiscalEmitida115.fdqryLISTA_NFCE_PGTO.Next;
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
                       (DMNFCe.fdqryLISTA_NOTA_NFCE_PGNFPG_ESPECIE_MOEDA_NFE.AsString = '04'))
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
        if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') then
        begin
          Transp.modFrete := StrTomodFrete(ok, DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_TIPO_FRETE.AsString);
          // Transportadora - Volume
          with Transp.Vol.Add do
          begin
            qVol  := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VOLUME.AsInteger;
            esp   := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ESPECIE.AsString;
            marca := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_MARCA.AsString;
            nVol  := '';
            pesoL := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_PESO_LIQUIDO.AsFloat;
            pesoB := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_PESO_BRUTO.AsFloat;
          end;

          // Transportadora - Dados Transportador
          if not(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_TRANSPORTADOR.AsInteger > 0) then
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
              ObjTransportador := UClassTransportador.RetornarDadosTransportador(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_TRANSPORTADOR.AsInteger);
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

        if (Trim(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_PLACA.AsString) <> EmptyStr) and (vOpMunicipal = True) then
        begin
          Transp.veicTransp.placa   := Trim(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_PLACA.AsString);
          Transp.veicTransp.UF      := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_UF_PLACA.AsString;
          Transp.veicTransp.RNTC    := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_RNTRC.AsString;
        end;

        // Informação de importação
        // 7 - Informações finais da NFe
        // ---------------------------------------------------------------------------
        // ICMS
        Total.ICMSTot.vBC     := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_BC_ICMS.AsFloat;
        Total.ICMSTot.vICMS   := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_ICMS.AsFloat;
        Total.ICMSTot.vICMSDeson := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_ICMS_DESON.AsFloat;
        // Partilha ICMS e FCP
        Total.ICMSTot.vFCPUFDest   := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_FCP.AsFloat;
        Total.ICMSTot.vICMSUFRemet := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_ICMS_UF_ORIGEM.AsFloat;
        Total.ICMSTot.vICMSUFDest  := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_ICMS_UF_DEST.AsFloat;
        // ST
        Total.ICMSTot.vBCST   := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_BC_ST.AsFloat;
        Total.ICMSTot.vST     := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_ST.AsFloat;
        // FCP
        Total.ICMSTot.vFCP      := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_FCP_ICMS.AsFloat;
        Total.ICMSTot.vFCPST    := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_FCP_ST.AsFloat;
        Total.ICMSTot.vFCPSTRet := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_FCP_ST_RET.AsFloat;
        // Produtos
        Total.ICMSTot.vProd   := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_PRODUTOS.AsFloat;
        Total.ICMSTot.vFrete  := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_FRETE.AsFloat;
        Total.ICMSTot.vSeg    := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_SEGURO.AsFloat;

        if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ORIGEM.AsString = 'PRE-VENDA')  then
          Total.ICMSTot.vDesc   := vDesconto //DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_DESCONTO.AsFloat;
        else
          Total.ICMSTot.vDesc   := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_DESCONTO.AsFloat;

        Total.ICMSTot.vOutro  := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_DESPESAS.AsFloat;
        // IPI PIS COFINS
        Total.ICMSTot.vIPI    := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_IPI.AsFloat;
        Total.ICMSTot.vPIS    := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_PIS.AsFloat;
        Total.ICMSTot.vCOFINS := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_COFINS.AsFloat;
        // II
        Total.ICMSTot.vII :=  DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_II.AsFloat;
        // TOTAL
        Total.ICMSTot.vNF     := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsFloat;

        // Observações adicionais contábeis
        // Montar Dados Adicionais com informações de tributos obrigátoria Se finalidade da NF for 1 - NORMAL
        if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_FINALIDADE.AsInteger = 1) then
          vDadosAdicionais := UClassNotaFiscalEmitida115.MontarDadosAdicionaisObrigatorios(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ID.AsInteger,
                                                                                        ObjNaturezaOperacao.NopCfopGrupo,
                                                                                        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_REDESPACHO.AsInteger,
                                                                                        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_TIPO_FRETE_RED.AsInteger,
                                                                                        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsCurrency,
                                                                                        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ALIQ_CRED_ICMS.AsCurrency,
                                                                                        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_CRED_ICMS.AsCurrency,
                                                                                        vTipoDest,
                                                                                        vUFDest);

        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL.Edit;
          DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_DADOS_FISCAIS.AsString := vDadosAdicionais;
        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL.Post;

        if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_DADOS_ADICIONAIS.AsString <> EmptyStr) then
        begin
          vDadosAdicionais := vDadosAdicionais + #13 + DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_DADOS_ADICIONAIS.AsString;
        end;

        if vMensagemPedidoCliente <> EmptyStr then
          vDadosAdicionais := vDadosAdicionais + #13 + ' NUMERO PEDIDO: ' + vMensagemPedidoCliente;

        if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_MODELO.AsString = '65') then
        begin
          if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ORIGEM.AsString <> 'NFCE') then
          begin
            //Carrega configuração pré-venda
            UClassOrcamento.CarregarConfiguracaoECF;

            //Imprime o nome do vendedor
            if (DMOrcamento.fdqryTB_ECFECF_IMPRIMIR_VENDEDOR.AsString = 'S') then
            begin
              ObjVendedor := UClassVendedor.RetornarDadosVendedor(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VENDEDOR.AsInteger);
              try
                if (ObjVendedor.VdrId > 0) then
                begin
                  vDadosAdicionais := vDadosAdicionais +
                                      #13 +
                                      'VENDEDOR: ' +
                                      IntToStr(ObjVendedor.VdrId) +
                                      ' - ' +
                                      ObjVendedor.VdrApelido;
                end;
              finally
                FreeAndNil(ObjVendedor);
              end;
            end;

            //Imprime o débido do cliente
            if (DMOrcamento.fdqryTB_ECFECF_CODIGO_CONSUMIDOR.AsInteger <> DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger) then
            begin
              if (DMOrcamento.fdqryTB_ECFECF_IMPRIMIR_DEBITO.AsString = 'S') then
              begin
                UClassOrcamento.AbrirQueryValorAbertoCliente(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger);
                vDadosAdicionais := vDadosAdicionais +
                                    sLineBreak +
                                    'DEBITO ATUAL: R$' +
                                    FormatFloat('###,##0.00', DMOrcamento.fdqryValorAbertoClienteVALOR_ABERTO.AsCurrency);
              end;
            end;
          end
          else
          begin
            //Carrega Configuração do NFC-e
            UClassNotaFiscalEmitida115.CarregarConfiguracaoNFCe;

            //Imprime o débido do cliente
            if (DMNFCe.fdqryTB_NFCeECF_CODIGO_CONSUMIDOR.AsInteger <> DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger) then
            begin
              if (DMNFCe.fdqryTB_NFCeECF_IMPRIMIR_DEBITO.AsString = 'S') then
              begin
                UClassOrcamento.AbrirQueryValorAbertoCliente(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger);
                vDadosAdicionais := vDadosAdicionais +
                                    sLineBreak +
                                    'DEBITO ATUAL: R$' +
                                    FormatFloat('###,##0.00', DMOrcamento.fdqryValorAbertoClienteVALOR_ABERTO.AsCurrency);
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

        if (Trim(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_XPED.AsString) <> EmptyStr) then
          compra.xPed := Trim(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_XPED.AsString);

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
    Query.Transaction := DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida;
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

procedure GerarNotaFiscal();
var
  pArq: string;
begin
  DMNotaFiscalEmitida115.ACBrNFeNota.NotasFiscais.GerarNFe;
  // Salvar o XML no caminho especificado
  DMNotaFiscalEmitida115.ACBrNFeNota.NotasFiscais.Items[0].GravarXML('', TGlobal.GetInstance.EmpnCaminhoLOG);
  // Gravar o caminho do XML
  if not(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFE.State in [dsEdit, dsInsert]) then
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFE.Edit;
  // Salvar apenas Arquivo sem caminho
  pArq := DMNotaFiscalEmitida115.ACBrNFeNota.NotasFiscais.Items[0].NomeArq;
  DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_XML.AsString := DMNotaFiscalEmitida115.ACBrNFeNota.NotasFiscais.Items[0].XML;
  DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_XML.AsString := TGlobal.GetInstance.RemovePalavra(pArq, TGlobal.GetInstance.EmpnCaminhoLOG);
  DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_CHAVE_ACESSO.AsString := TGlobal.GetInstance.RemovePalavra(UpperCase(DMNotaFiscalEmitida115.ACBrNFeNota.NotasFiscais.Items[0].NFe.infNFe.ID), 'NFE');
  DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_USUARIO.AsInteger := TGlobal.GetInstance.UsuId;

  DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFE.Post;
  // Atualizar Status NF
  UClassNotaFiscalEmitida115.AtualizarStatusNotaFiscal('G');
  // Comitar para subir alteração para o bd
  if (DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida.Active) then
    DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida.CommitRetaining;
end;

procedure ValidarNotaFiscal();
begin
  DMNotaFiscalEmitida115.ACBrNFeNota.NotasFiscais.Validar;
  // Atualizar Status NF
  UClassNotaFiscalEmitida115.AtualizarStatusNotaFiscal('V');
  // Comitar para subir alteração para o bd
  if (DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida.Active) then
    DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida.CommitRetaining;
end;

procedure AssinarNotaFiscal();
begin
  DMNotaFiscalEmitida115.ACBrNFeNota.NotasFiscais.Assinar;

  // Atualizar Status NF
  UClassNotaFiscalEmitida115.AtualizarStatusNotaFiscal('A');
  // Comitar para subir alteração para o bd
  if (DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida.Active) then
    DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida.CommitRetaining;
end;

procedure TransmitirNotaFiscal(pLote: string = '');
var
  vChaveNfe, vRecibo, vProcolo, vCaminhoXML, vMsgRetorno : String;
  vCodigoRetorno: Integer;
  vDataHora: TDateTime;
begin
  if (not(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_XML.IsNull)) then
  begin
    DMNotaFiscalEmitida115.ACBrNFeNota.NotasFiscais.Clear;

    if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') then
      CarregarComponenteNFe
    else
      CarregarComponenteNFe('NFCE');

    try
      try
        if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') then
          DMNotaFiscalEmitida115.ACBrNFeNota.Enviar(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_NOTAFISCAL.AsString, False, False)
        else
        begin
          if (TGlobal.GetInstance.EmpnAssincronoSincrono = 'S') then
            DMNotaFiscalEmitida115.ACBrNFeNota.Enviar(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_NOTAFISCAL.AsString,
                                                   True,
                                                   True)
          else
            DMNotaFiscalEmitida115.ACBrNFeNota.Enviar(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_NOTAFISCAL.AsString,
                                                               False,
                                                               False);
        end;

        if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') then
        begin
            // Grava Chave NFe
            vCodigoRetorno := DMNotaFiscalEmitida115.ACBrNFeNota.WebServices.Retorno.NFeRetorno.ProtDFe.Items[0].cStat;
            vMsgRetorno := DMNotaFiscalEmitida115.ACBrNFeNota.WebServices.Retorno.NFeRetorno.ProtDFe.Items[0].xMotivo;
            vChaveNfe := DMNotaFiscalEmitida115.ACBrNFeNota.WebServices.Retorno.NFeRetorno.ProtDFe.Items[0].chDFe;
            vProcolo  := DMNotaFiscalEmitida115.ACBrNFeNota.WebServices.Retorno.NFeRetorno.ProtDFe.Items[0].nProt;
            vRecibo   := DMNotaFiscalEmitida115.ACBrNFeNota.WebServices.Retorno.NFeRetorno.nRec;
            vCaminhoXML := DMNotaFiscalEmitida115.ACBrNFeNota.NotasFiscais.Items[0].NomeArq;
            vDataHora  := DMNotaFiscalEmitida115.ACBrNFeNota.WebServices.Retorno.NFeRetorno.ProtDFe.Items[0].dhRecbto;
        end
        else
        begin
          if not(TGlobal.GetInstance.EmpnAssincronoSincrono = 'S') then
          begin
            // Grava Chave NFe
            vCodigoRetorno := DMNotaFiscalEmitida115.ACBrNFeNota.WebServices.Retorno.NFeRetorno.ProtDFe.Items[0].cStat;
            vMsgRetorno := DMNotaFiscalEmitida115.ACBrNFeNota.WebServices.Retorno.NFeRetorno.ProtDFe.Items[0].xMotivo;
            vChaveNfe := DMNotaFiscalEmitida115.ACBrNFeNota.WebServices.Retorno.NFeRetorno.ProtDFe.Items[0].chDFe;
            vProcolo  := DMNotaFiscalEmitida115.ACBrNFeNota.WebServices.Retorno.NFeRetorno.ProtDFe.Items[0].nProt;
            vRecibo   := DMNotaFiscalEmitida115.ACBrNFeNota.WebServices.Retorno.NFeRetorno.nRec;
            vCaminhoXML := DMNotaFiscalEmitida115.ACBrNFeNota.NotasFiscais.Items[0].NomeArq;
            vDataHora  := DMNotaFiscalEmitida115.ACBrNFeNota.WebServices.Retorno.NFeRetorno.ProtDFe.Items[0].dhRecbto;
          end
          else
          begin
            vCodigoRetorno := DMNotaFiscalEmitida115.ACBrNFeNota.WebServices.Enviar.cStat;
            vMsgRetorno := DMNotaFiscalEmitida115.ACBrNFeNota.WebServices.Enviar.xMotivo;
//            vChaveNfe := DMNotaFiscalEmitida115.ACBrNFeNota.WebServices.Retorno.chDFe;
            vProcolo  := DMNotaFiscalEmitida115.ACBrNFeNota.WebServices.Retorno.Protocolo;
            vRecibo   := DMNotaFiscalEmitida115.ACBrNFeNota.WebServices.Enviar.Recibo;
            vCaminhoXML := DMNotaFiscalEmitida115.ACBrNFeNota.NotasFiscais.Items[0].NomeArq;
            vDataHora  := DMNotaFiscalEmitida115.ACBrNFeNota.WebServices.Enviar.dhRecbto;
          end;
        end;

        if not(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFE.State in [dsEdit, dsInsert]) then
          DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFE.Edit;

        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_COD_RETORNO.AsInteger := vCodigoRetorno;
        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_MSG_RETORNO.AsString := vMsgRetorno;

        if (vChaveNfe <> EmptyStr) then
          DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_CHAVE_ACESSO.AsString := vChaveNfe;

        if (vProcolo <> EmptyStr) then
          DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_PROTOCOLO_AUT.AsString := vProcolo;

        if (vRecibo <> EmptyStr) then
          DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_RECIBO.AsString := vRecibo;

        if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') then
          DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_XML_AUT.AsString := (FormatDateTime('yyyymm',getNow) + '\NFe\' + ExtractFileName(vCaminhoXML))
        else
          DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_XML_AUT.AsString := (FormatDateTime('yyyymm',getNow) + '\NFCe\' + ExtractFileName(vCaminhoXML));

        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_DATA_HORA_TRANS.AsDateTime := vDataHora;
        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_XML.AsString := DMNotaFiscalEmitida115.ACBrNFeNota.NotasFiscais.Items[0].XML;

        // Salvar XML
        if not(DirectoryExists(TGlobal.GetInstance.EmpnCaminhoNFe + FormatDateTime('yyyymm',getNow) + '\NFe\')) then
          CreateDir(TGlobal.GetInstance.EmpnCaminhoNFe + FormatDateTime('yyyymm',getNow) + '\NFe\');

        DMNotaFiscalEmitida115.ACBrNFeNota.NotasFiscais.Items[0].GravarXML('', TGlobal.GetInstance.EmpnCaminhoLOG);

        // Atualizar Status NF
        if (vCodigoRetorno > 0) then
          UClassNotaFiscalEmitida115.AtualizarStatusNotaFiscal('T')
        else
          UClassNotaFiscalEmitida115.AtualizarStatusNotaFiscal('P');

        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_PDF.AsString := vChaveNfe + '.PDF';

         // Salvar PDF
        DMNotaFiscalEmitida115.ACBrNFeNota.NotasFiscais.ImprimirPDF;

      except
        on E: Exception do
        begin
          // Gravar Codigo erro
          if (DMNotaFiscalEmitida115.ACBrNFeNota.WebServices.Retorno.NFeRetorno.ProtDFe.Count > 0) then
          begin
            if not(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFE.State in [dsEdit, dsInsert]) then
              DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFE.Edit;
            DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_COD_RETORNO.AsInteger := DMNotaFiscalEmitida115.ACBrNFeNota.WebServices.Retorno.NFeRetorno.ProtDFe.Items[0].cStat;
            DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_MSG_RETORNO.AsString := DMNotaFiscalEmitida115.ACBrNFeNota.WebServices.Retorno.NFeRetorno.ProtDFe.Items[0].xMotivo;
          end;

          raise Exception.Create(E.Message);
        end;
      end;
    finally // em caso de erro garante que grave no banco os dados que já foram obtidos
      if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFE.State in [dsEdit, dsInsert]) then
        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFE.Post;
      if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL.State in [dsEdit, dsInsert]) then
        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL.Post;
      if (DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida.Active) then
        DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida.CommitRetaining;
      DMNotaFiscalEmitida115.ACBrNFeNota.NotasFiscais.Clear;
    end;
  end;
end;

procedure SalvarArquivosContigencia();
var
  vEmpnGeralFormaEmissao: Integer;
begin
  try
    if not(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFE.State in [dsEdit, dsInsert]) then
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFE.Edit;

    if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') then
      vEmpnGeralFormaEmissao := TGlobal.GetInstance.EmpnGeralFormaEmissao
    else
       vEmpnGeralFormaEmissao := TGlobal.GetInstance.EmpnGeralFormaEmissaoNFCe;

    // Se for DPEC Envia Resumo da NOTA FISCAL
    if (vEmpnGeralFormaEmissao = 4) then
    begin
      with DMNotaFiscalEmitida115.ACBrNFeNota.EventoNFe.Evento.Add do
      begin
        infEvento.dhEvento := getNow;
        infEvento.tpEvento := teEPECNFe;
        infEvento.chNFe    := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_CHAVE_ACESSO.AsString;
      end;
      try
        try
          if (DMNotaFiscalEmitida115.ACBrNFeNota.EnviarEvento(1)) then
          begin
           // Atualizar Status NF
            UClassNotaFiscalEmitida115.AtualizarStatusNotaFiscal('P');
            DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_PDF.AsString := Copy(DMNotaFiscalEmitida115.ACBrNFeNota.NotasFiscais.Items[0].NFe.infNFe.ID, 4, 44) + '.PDF';
            // Salvar PDF
            DMNotaFiscalEmitida115.ACBrNFeNota.NotasFiscais.ImprimirPDF;
          end;
        except
          on E: Exception do
          begin
            raise Exception.Create(E.Message);
          end;
        end;
      finally
        if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFE.State in [dsEdit, dsInsert]) then
          DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFE.Post;
        if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL.State in [dsEdit, dsInsert]) then
          DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL.Post;
        if (DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida.Active) then
          DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida.CommitRetaining;
        DMNotaFiscalEmitida115.ACBrNFeNota.NotasFiscais.Clear;
      end;
    end;

  finally // em caso de erro garante que grave no banco os dados que já foram obtidos
    if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFE.State in [dsEdit, dsInsert]) then
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFE.Post;
    if (DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida.Active) then
      DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida.CommitRetaining;
    DMNotaFiscalEmitida115.ACBrNFeNota.NotasFiscais.Clear;
  end;
end;

procedure ImprimeDanfeNotaFiscal(pTipo: string);
var
  vArquivoXml: string;
  ObjNaturezaOperacao: TNaturezaOperacao;
begin
  ObjNaturezaOperacao := UClassNaturezaOperacao.RetornarDadosNatOp(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger);
  try
    if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL.Active) then
      DMNotaFiscalEmitida115.ACBrNFeDANFEFast.Cancelada := (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_STATUS.AsString = 'C');

    DMNotaFiscalEmitida115.ACBrNFeDANFEFast.ExibeCampoFatura := ((ObjNaturezaOperacao.NopGeraFinanceiro = 'S') and (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_FINALIDADE.AsInteger = 1));

    DMNotaFiscalEmitida115.ACBrNFeNota.NotasFiscais.Clear;
    CarregarComponenteNFe();
    DMNotaFiscalEmitida115.ACBrNFeNota.NotasFiscais.Imprimir;
  finally
    FreeAndNil(ObjNaturezaOperacao);
  end;
end;

procedure ConfigurarEnvioEmail();
begin
  if (TGlobal.GetInstance.EmpnEmailUsuario <> EmptyStr) then
  begin
    DMNotaFiscalEmitida115.ACBrMail.Host     := TGlobal.GetInstance.EmpnEmailHost;                         //'smtp.gmail.com';
    DMNotaFiscalEmitida115.ACBrMail.Port     := TGlobal.GetInstance.EmpnEmailPorta;                        //'465';
    DMNotaFiscalEmitida115.ACBrMail.Username := TGlobal.GetInstance.EmpnEmailUsuario;                      //'controlenfeparmasoft@gmail.com';
    DMNotaFiscalEmitida115.ACBrMail.Password := TGlobal.GetInstance.EmpnEmailSenha;                        //'PARMA123';
    DMNotaFiscalEmitida115.ACBrMail.From     := TGlobal.GetInstance.EmpnEmailUsuario;                      //'controlenfeparmasoft@gmail.com';
    DMNotaFiscalEmitida115.ACBrMail.SetSSL   := (TGlobal.GetInstance.EmpnEmailSSL = 'S');                  //True; // SSL - ConexÃ£o Segura
    DMNotaFiscalEmitida115.ACBrMail.SetTLS   := (TGlobal.GetInstance.EmpnEmailTSL = 'S');                  //True; // Auto TLS
    DMNotaFiscalEmitida115.ACBrMail.ReadingConfirmation := (TGlobal.GetInstance.EmpnEmailConfirma = 'S');  //False; //Pede confirmaÃ§Ã£o de leitura do email
    DMNotaFiscalEmitida115.ACBrMail.UseThread := (TGlobal.GetInstance.EmpnEmailThread = 'S');              //False;           //Aguarda Envio do Email(nÃ£o usa thread)
    DMNotaFiscalEmitida115.ACBrMail.FromName := TGlobal.GetInstance.EmpFantasia;
    DMNotaFiscalEmitida115.ACBrMail.Subject  := TGlobal.GetInstance.EmpnEmailAssunto;                     //'Nota Fiscal Eletrônica emitida pela empresa ' + TGlobal.GetInstance.EmpRazao_social;
  end
  else
  begin
    DMNotaFiscalEmitida115.ACBrMail.Host := 'smtp.gmail.com';
    DMNotaFiscalEmitida115.ACBrMail.Port := '465';
    DMNotaFiscalEmitida115.ACBrMail.Username := 'controlenfeparmasoft@gmail.com';
    DMNotaFiscalEmitida115.ACBrMail.Password := 'PARMASOFT7797';
    DMNotaFiscalEmitida115.ACBrMail.From := 'controlenfeparmasoft@gmail.com';
    DMNotaFiscalEmitida115.ACBrMail.SetSSL := True; // SSL - ConexÃ£o Segura
    DMNotaFiscalEmitida115.ACBrMail.SetTLS := False; // Auto TLS
    DMNotaFiscalEmitida115.ACBrMail.ReadingConfirmation := False; //Pede confirmaÃ§Ã£o de leitura do email
    DMNotaFiscalEmitida115.ACBrMail.UseThread := False;           //Aguarda Envio do Email(nÃ£o usa thread)
    DMNotaFiscalEmitida115.ACBrMail.FromName := TGlobal.GetInstance.EmpFantasia;
    DMNotaFiscalEmitida115.ACBrMail.Subject := 'Nota Fiscal Eletrônica emitida pela empresa ' + TGlobal.GetInstance.EmpRazao_social;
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
  DMNotaFiscalEmitida115.ACBrNFeNota.NotasFiscais.Clear;
  CarregarComponenteNFe();
  CC := TstringList.Create;
  vAnexos := TstringList.Create;
  vMensagem := TstringList.Create;
  try
    try

     // CC.Add(vDestinatario);    //especifique um email válido
     // vAnexos.Add(TGlobal.GetInstance.EmpnCaminhoPDF + DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_PDF.AsString);
      vMensagem.Add('Segue em anexo XML e PDF da Nota Fiscal Eletrônica emitida pela empresa: ' + TGlobal.GetInstance.EmpRazao_social);
      vMensagem.Add('Série: ' + DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_SERIE.AsString);
      vMensagem.Add('Número: ' + DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_NUMERO.AsString);

      ConfigurarEnvioEmail;

      DMNotaFiscalEmitida115.ACBrNFeNota.NotasFiscais.Items[0].EnviarEmail(pDestinatario
                                               , 'Nota Fiscal Eletrônica emitida pela empresa ' + TGlobal.GetInstance.EmpRazao_social
                                               , vMensagem
                                               , True //Enviar PDF junto
                                               , CC //Lista com emails que serão enviado cópias - TStrings
                                               , nil ); // Auto TLS

      // Atualizar Status NF
      if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_STATUS.AsString = 'T') then
        UClassNotaFiscalEmitida115.AtualizarStatusNotaFiscal('E');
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
  if (UClassNaturezaOperacao.RetornarDadosNatOp(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger).NopDestinatarioRemetente = 'C') then
  begin
    objCliente := UClassCliente.RetornarDadosCliente(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger);
    try
      vDestinatario := objCliente.CliEmail;
    finally
      FreeAndNil(objCliente);
    end;
  end
  else
  if (UClassNaturezaOperacao.RetornarDadosNatOp(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger).NopDestinatarioRemetente = 'F') then
  begin
    objFornecedor := UClassFornecedor.RetornarDadosFornecedor(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_FORNECEDOR.AsInteger);
    try
      vDestinatario := objFornecedor.ForEmail;
    finally
      FreeAndNil(objFornecedor);
    end;
  end;

  if (vDestinatario = EmptyStr) then
    exit;


  DMNotaFiscalEmitida115.ACBrNFeNota.NotasFiscais.Clear;
  CarregarComponenteNFe();
  DMNotaFiscalEmitida115.ACBrNFeNota.EventoNFe.Evento.Clear;
  DMNotaFiscalEmitida115.ACBrNFeNota.EventoNFe.LerXMLFromString(pXMLEvento);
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
     // vAnexos.Add(TGlobal.GetInstance.EmpnCaminhoPDF + DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_PDF.AsString);
      vMensagem.Add('Segue em anexo ' + pTipoEvento + ' da Nota Fiscal Eletrônica emitida pela empresa: ' + TGlobal.GetInstance.EmpRazao_social);
      vMensagem.Add('Série: ' + DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_SERIE.AsString);
      vMensagem.Add('Número: ' + DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_NUMERO.AsString);

      ConfigurarEnvioEmail;

      DMNotaFiscalEmitida115.ACBrNFeNota.EnviarEmailEvento(vDestinatario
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
  vArqXML := TGlobal.GetInstance.EmpnCaminhoNFe + DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_XML_AUT.AsString;
  if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_XML.AsString = EmptyStr) and FilesExists(vArqXML) then
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_XML.LoadFromFile(vArqXML);

  if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_XML.AsString = EmptyStr)  then
    raise Exception.Create('XML está vazio');

  DMNotaFiscalEmitida115.ACBrNFeNota.NotasFiscais.LoadFromString(Trim(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_XML.AsString));
end;

procedure ConsultarSituacaoXMLSefaz(pChave: string = '');
begin
  DMNotaFiscalEmitida115.ACBrNFeNota.NotasFiscais.Clear;

  if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') then
    CarregarComponenteNFe()
  else
    CarregarComponenteNFe('NFCE');

  DMNotaFiscalEmitida115.ACBrNFeNota.Consultar(pChave);
end;

procedure AtualizarDadosNFe(vChaveConsulta: string = '');
var
  vNotoStatus, vTeste: string;
begin
  // Consultar Situação na SEFAZ NF-e
  try
    UClassNotaFiscalEmitida115.ConsultarSituacaoXMLSefaz(vChaveConsulta);
  except

  end;

  try
    // Gravar Dados Consulta
    if not(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFE.State in [dsEdit, dsInsert]) then
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFE.Edit;

    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_CHAVE_ACESSO.AsString := DMNotaFiscalEmitida115.ACBrNFeNota.WebServices.Consulta.NFeChave;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_COD_RETORNO.AsInteger := DMNotaFiscalEmitida115.ACBrNFeNota.WebServices.Consulta.cStat;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_MSG_RETORNO.AsString := DMNotaFiscalEmitida115.ACBrNFeNota.WebServices.Consulta.XMotivo;

    //if (vChaveConsulta = EmptyStr) then
    if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_XML.AsString = EmptyStr)  then
      raise Exception.Create('XML está vazio');

    DMNotaFiscalEmitida115.ACBrNFeNota.NotasFiscais.LoadFromString(Trim(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_XML.AsString));
    DMNotaFiscalEmitida115.ACBrNFeNota.NotasFiscais.GravarXML();
    DMNotaFiscalEmitida115.ACBrNFeNota.NotasFiscais.Items[0].GravarXML();

    vTeste := DMNotaFiscalEmitida115.ACBrNFeNota.NotasFiscais.Items[0].XML;
    // não pode tirar esse assinado pq ele é necessario para carregar o xml em DMNFe.ACBrNFeNota.NotasFiscais.Items[0].XML;
    vTeste := DMNotaFiscalEmitida115.ACBrNFeNota.NotasFiscais.Items[0].XMLAssinado;

    // Atualizar Status NF
    if (DMNotaFiscalEmitida115.ACBrNFeNota.WebServices.Consulta.cStat = 100) then
    begin
      vNotoStatus := 'T';
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_PROTOCOLO_AUT.AsString := DMNotaFiscalEmitida115.ACBrNFeNota.WebServices.Consulta.Protocolo;
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_DATA_HORA_TRANS.AsDateTime := DMNotaFiscalEmitida115.ACBrNFeNota.WebServices.Consulta.DhRecbto;

      // Salvar PDF
      if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') then
        CarregarComponenteNFe()
      else
        ConfigurarComponenteNFE('NFCE');

      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_PDF.AsString := DMNotaFiscalEmitida115.ACBrNFeNota.WebServices.Consulta.NFeChave + '.PDF';
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_XML_AUT.AsString := FormatDateTime('yyyymm', DMNotaFiscalEmitida115.ACBrNFeNota.WebServices.Consulta.DhRecbto)+'\'+ DMNotaFiscalEmitida115.ACBrNFeNota.WebServices.Consulta.NFeChave + '.XML';
    end
    else
    if (DMNotaFiscalEmitida115.ACBrNFeNota.WebServices.Consulta.cStat = 101) then
    begin
      vNotoStatus := 'C';
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_PROTOCOLO_CANC.AsString := DMNotaFiscalEmitida115.ACBrNFeNota.WebServices.Consulta.Protocolo;
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_DATA_HORA_CANC.AsDateTime := DMNotaFiscalEmitida115.ACBrNFeNota.WebServices.Consulta.DhRecbto;
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_XML_CANC.AsString := FormatDateTime('yyyymm', DMNotaFiscalEmitida115.ACBrNFeNota.WebServices.Consulta.DhRecbto)+'\'
                                                                              + DMNotaFiscalEmitida115.ACBrNFeNota.WebServices.Consulta.NFeChave + '1101111-procEventoNFe.XML';
      // Se natureza operação da Nota permitir Movimentar Estoque
      if (UClassNaturezaOperacao.RetornarDadosNatOp(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger).NopMovimentaEstoque = 'S') then
        UClassNotaFiscalEmitida115.MovimentarEstoque('C');
    end
    else
    if (DMNotaFiscalEmitida115.ACBrNFeNota.WebServices.Consulta.cStat = 217) then
    begin
      vNotoStatus := 'D';
    end
    else
    if (DMNotaFiscalEmitida115.ACBrNFeNota.WebServices.Consulta.cStat = 539) then
    begin
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_CHAVE_ACESSO.AsString := UClassNotaFiscalEmitida115.RetornarDadosDuplicidade('[chNFe:', DMNotaFiscalEmitida115.ACBrNFeNota.WebServices.Consulta.XMotivo);
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_PROTOCOLO_AUT.AsString := UClassNotaFiscalEmitida115.RetornarDadosDuplicidade('[nRec:', DMNotaFiscalEmitida115.ACBrNFeNota.WebServices.Consulta.XMotivo);
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_CNF.AsString := UClassNotaFiscalEmitida115.RetornarDadosDuplicidade('cNF', DMNotaFiscalEmitida115.ACBrNFeNota.WebServices.Consulta.XMotivo);
    end;

    UClassNotaFiscalEmitida115.AtualizarStatusNotaFiscal(vNotoStatus);

    // Salvar PDF
    if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') then
      CarregarComponenteNFe()
    else
      ConfigurarComponenteNFE('NFCE');

    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_PDF.AsString := DMNotaFiscalEmitida115.ACBrNFeNota.WebServices.Consulta.NFeChave + '.PDF';
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_XML_AUT.AsString := FormatDateTime('yyyymm', DMNotaFiscalEmitida115.ACBrNFeNota.WebServices.Consulta.DhRecbto)+'\'+ DMNotaFiscalEmitida115.ACBrNFeNota.WebServices.Consulta.NFeChave + '.XML';

//    if (vChaveConsulta = EmptyStr) then
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_XML.AsString := DMNotaFiscalEmitida115.ACBrNFeNota.NotasFiscais[0].XML;

    DMNotaFiscalEmitida115.ACBrNFeNota.NotasFiscais.ImprimirPDF;

  finally
    if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFE.State in [dsEdit, dsInsert]) then
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFE.Post;
    if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL.State in [dsEdit, dsInsert]) then
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL.Post;
    if (DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida.Active) then
      DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida.CommitRetaining;
    DMNotaFiscalEmitida115.ACBrNFeNota.NotasFiscais.Clear;
  end;

end;

procedure CancelarNFe(pMotivo: String);
begin
  DMNotaFiscalEmitida115.ACBrNFeNota.NotasFiscais.Clear;
  CarregarComponenteNFe();
  DMNotaFiscalEmitida115.ACBrNFeNota.EventoNFe.Evento.Clear;
  DMNotaFiscalEmitida115.ACBrNFeNota.EventoNFe.idLote := 1;
  with DMNotaFiscalEmitida115.ACBrNFeNota.EventoNFe.Evento.Add do
  begin
    infEvento.dhEvento := getNow;
    infEvento.tpEvento := teCancelamento;
    infEvento.detEvento.xJust := pMotivo;
  end;
  try
    try
      if (DMNotaFiscalEmitida115.ACBrNFeNota.EnviarEvento(1)) then
      begin
        // Consulta situação e grava os dados de retorno
        UClassNotaFiscalEmitida115.ConsultarSituacaoXMLSefaz();
        if (DMNotaFiscalEmitida115.ACBrNFeNota.WebServices.Consulta.cStat <> 101) then
          raise Exception.Create('Nota Fiscal não foi Cancelada: ' + LineBreak + DMNotaFiscalEmitida115.ACBrNFeNota.WebServices.EnvEvento.EventoRetorno.retEvento.Items[0].RetInfEvento.XMotivo);

        // Gravar Dados Cancelamento
        if not(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFE.State in [dsEdit, dsInsert]) then
            DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFE.Edit;
        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_USUARIO_CANCEL.AsInteger := TGlobal.GetInstance.UsuId;
        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_DATA_HORA_CANC.AsDateTime  := DMNotaFiscalEmitida115.ACBrNFeNota.WebServices.EnvEvento.EventoRetorno.retEvento.Items[0].RetInfEvento.dhRegEvento;
        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_PROTOCOLO_CANC.AsString := DMNotaFiscalEmitida115.ACBrNFeNota.WebServices.EnvEvento.EventoRetorno.retEvento.Items[0].RetInfEvento.nProt;
        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_XML_CANC.AsString := FormatDateTime('yyyymm',getNow)+ '\Evento\Cancelamento\' + '110111'
                                                                                    +DMNotaFiscalEmitida115.ACBrNFeNota.WebServices.EnvEvento.EventoRetorno.retEvento.Items[0].RetInfEvento.chNFe+'01-procEventoNFe.XML';
        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_XML_CANC.AsString := DMNotaFiscalEmitida115.ACBrNFeNota.WebServices.EnvEvento.EventoRetorno.retEvento.Items[0].RetInfEvento.XML;
        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_MOTIVO_CANCELAMENTO.AsString := pMotivo;

        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_COD_RETORNO.AsInteger := DMNotaFiscalEmitida115.ACBrNFeNota.WebServices.Consulta.cStat;
        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_MSG_RETORNO.AsString := DMNotaFiscalEmitida115.ACBrNFeNota.WebServices.Consulta.XMotivo;
        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_XML.AsString := DMNotaFiscalEmitida115.ACBrNFeNota.NotasFiscais.Items[0].XML;
        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFE.Post;
        // Atualiza Status
        UClassNotaFiscalEmitida115.AtualizarStatusNotaFiscal('C');
        // Se natureza operação da Nota permitir Movimentar Estoque
        if (UClassNaturezaOperacao.RetornarDadosNatOp(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger).NopMovimentaEstoque = 'S') then
          UClassNotaFiscalEmitida115.MovimentarEstoque('C');
        // Atualizar status pré_vendas importadas
        UClassNotaFiscalEmitida115.RetornarPreVendaImporta(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ID.AsInteger);
        // Salvar PDF
        DMNotaFiscalEmitida115.ACBrNFeNota.ImprimirEventoPDF;
      end;
    except
      on E: Exception do
      begin
        raise Exception.Create(E.Message);
      end;
    end;
  finally
    if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFE.State in [dsEdit, dsInsert]) then
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFE.Post;
    if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL.State in [dsEdit, dsInsert]) then
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL.Post;
    if (DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida.Active) then
      DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida.CommitRetaining;
    DMNotaFiscalEmitida115.ACBrNFeNota.NotasFiscais.Clear;
  end;
end;

procedure TransmitirCartaCorrecao(pChave, pCorrecao: String);
begin
  DMNotaFiscalEmitida115.ACBrNFeDANFEFast.MostraPreview := True;
  DMNotaFiscalEmitida115.ACBrNFeNota.EventoNFe.Evento.Clear;
//  DMNotaFiscalEmitida115.ACBrNFeNota.EnvEvento.EnvEventoNFe.idLote := StrToInt(idLote) ;
  // Carregar XML Nota
  CarregarComponenteNFe();

  with DMNotaFiscalEmitida115.ACBrNFeNota.EventoNFe.Evento.Add do
   begin
     infEvento.chNFe := pChave;
     infEvento.CNPJ   := TGlobal.GetInstance.EmpCnpj;
     infEvento.dhEvento := getNow;
     infEvento.tpEvento := teCCe;
     infEvento.nSeqEvento := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_SEQUENCIA_CCE.AsInteger + 1;
     infEvento.detEvento.xCorrecao := pCorrecao;
   end;
  if (DMNotaFiscalEmitida115.ACBrNFeNota.EnviarEvento(1)) then
  begin
    with DMNotaFiscalEmitida115.ACBrNFeNota.WebServices.EnvEvento do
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
      if not(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFE.State in [dsEdit, dsInsert]) then
        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFE.Edit;
      // Salvar Retornos
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_XML_CCE.AsString := FormatDateTime('yyyymm',getNow) + '\Evento\CCe\' + '110110'
                                                                              + EventoRetorno.retEvento.Items[0].RetInfEvento.chNFe + '0' + IntToStr(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_SEQUENCIA_CCE.AsInteger + 1) + '-procEventoNFe.XML';
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_XML_CCE.AsString := EventoRetorno.retEvento.Items[0].RetInfEvento.XML;
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_DATA_HORA_CCE.AsDateTime := EventoRetorno.retEvento.Items[0].RetInfEvento.dhRegEvento;
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_PROTOCOLO_CCE.AsString := EventoRetorno.retEvento.Items[0].RetInfEvento.nProt;
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_SEQUENCIA_CCE.AsInteger := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_SEQUENCIA_CCE.AsInteger + 1;
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_XML.AsString := DMNotaFiscalEmitida115.ACBrNFeNota.NotasFiscais.Items[0].XML;
      // Gravar retornos
      if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFE.State in [dsEdit, dsInsert]) then
        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFE.Post;
      if (DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida.Active) then
        DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida.CommitRetaining;
      // Salvar PDF
      DMNotaFiscalEmitida115.ACBrNFeNota.ImprimirEventoPDF;

      UClassNotaFiscalEmitida115.EnviarEmailEvento('CARTA CORREÇÃO', DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_XML_CCE.AsString);
    end;
  end;
end;

procedure ImprimiEvento(pXMLEvento: string);
begin
  DMNotaFiscalEmitida115.ACBrNFeNota.NotasFiscais.Clear;
  CarregarComponenteNFe();

  DMNotaFiscalEmitida115.ACBrNFeNota.EventoNFe.Evento.Clear;
  DMNotaFiscalEmitida115.ACBrNFeNota.EventoNFe.LerXMLFromString(pXMLEvento);

  DMNotaFiscalEmitida115.ACBrNFeNota.ImprimirEvento;
end;

// Notas Fiscais Inutilizadas
procedure AbrirQueryNotasInutilizadas(pModelo: string);
begin
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_NFE_INUT.Close;
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_NFE_INUT.ParamByName('nfein_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_NFE_INUT.ParamByName('nfein_modelo').AsString := pModelo;
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_NFE_INUT.Open;
end;

procedure FecharQueryNotasInutilizadas();
begin
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_NFE_INUT.Close;
  if (DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida.Active) then
    DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida.Commit;
end;

procedure IncluirNotasInutilizadas(pSerie, pNrInicial, pNrFinal, pAno, pUsuario, pAmbiente: Integer; pModelo, pJustificativa: string);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida;
    Query.Close;
    Query.SQL.Clear;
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
    Query.SQL.Add('                                     NFEIN_AMBIENTE)        ');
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
    Query.SQL.Add('                                    :NFEIN_AMBIENTE)        ');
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
    Query.ExecSQL;

    if (DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida.Active) then
      DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida.CommitRetaining;
  finally
    FreeAndNil(Query);
  end;
end;

procedure InutilizarNotasFiscais(pSerie, pNrInicial, pNrFinal, pAno, pUsuario, pAmbiente: Integer; pModelo, pJustificativa: string);
begin
  // inutiliza na Sefaz
  DMNotaFiscalEmitida115.ACBrNFeNota.WebServices.Inutiliza(TGlobal.GetInstance.EmpCnpj,
                                                        pJustificativa,
                                                        pAno,
                                                        StrToInt(pModelo),
                                                        pSerie,
                                                        pNrInicial,
                                                        pNrFinal);
  // Grava notas inutilizadas no bd
  UClassNotaFiscalEmitida115.IncluirNotasInutilizadas(pSerie,
                                                   pNrInicial,
                                                   pNrFinal,
                                                   pAno,
                                                   TGlobal.GetInstance.UsuId,
                                                   pAmbiente,
                                                   pModelo,
                                                   pJustificativa);
end;

// Relatorios
procedure AbrirQueryRelatorioNotaFiscal(pTipoRel, pTipoNF, pEntradaSaida, pStatus, pNumeroNF, pNatOp, pDestRem, pCliente, pFornecedor, pProduto, pGrupo, pNumeroSerie: string; pEmissaoInicial, pEmissaoFinal: TDate);
var
  SqlPadrao: String;
begin
  DMNotaFiscalEmitida115.fdqryRel_Nota_Fiscal.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMNotaFiscalEmitida115.fdqryRel_Nota_Fiscal);
  DMNotaFiscalEmitida115.fdqryRel_Nota_Fiscal.SQL.Clear;
  DMNotaFiscalEmitida115.fdqryRel_Nota_Fiscal.SQL.Add(SqlPadrao);
  DMNotaFiscalEmitida115.fdqryRel_Nota_Fiscal.SQL.Add(' where (tb_nota_fiscal.nf_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');

  if (pTipoNF <> 'N') then
  begin
    if (pTipoNF <> EmptyStr) then
      DMNotaFiscalEmitida115.fdqryRel_Nota_Fiscal.SQL.Add(' and  (tb_natureza_operacao.nop_emitir_receber = ' + QuotedStr(pTipoNF) + ') ');
  end
  else
  begin
    DMNotaFiscalEmitida115.fdqryRel_Nota_Fiscal.SQL.Add(' and ((tb_nota_fiscal.nf_status = ''T'') or (tb_nota_fiscal.nf_status = ''C'') or (tb_nota_fiscal.nf_status = ''E'')' );
    DMNotaFiscalEmitida115.fdqryRel_Nota_Fiscal.SQL.Add(' and  (tb_nota_fiscal.nf_modelo = ''65'')) ');
  end;

  if (pEntradaSaida <> EmptyStr) then
    DMNotaFiscalEmitida115.fdqryRel_Nota_Fiscal.SQL.Add(' and (tb_nota_fiscal.nf_entrada_saida = ' + QuotedStr(pEntradaSaida) + ')' );

  if (pStatus <> EmptyStr) then
  begin
    DMNotaFiscalEmitida115.fdqryRel_Nota_Fiscal.SQL.Add(' and (tb_nota_fiscal.nf_status = ' + QuotedStr(pStatus) + ')' );
    // Se status igual a PENDENTE DE RETORNO,  Selecionar tb as NF com Status VALIDADA E ASSINADA
    if (pStatus = 'P') then
    begin
      DMNotaFiscalEmitida115.fdqryRel_Nota_Fiscal.SQL.Add(' or (tb_nota_fiscal.nf_status = ''A'') or (tb_nota_fiscal.nf_status = ''V'') ' );
    end;
  end;

  if (pNumeroNF <> EmptyStr) then
    DMNotaFiscalEmitida115.fdqryRel_Nota_Fiscal.SQL.Add(' and (tb_nota_fiscal.nf_numero = ' + pNumeroNF + ')' );

  if (pNatOp <> EmptyStr) then
    DMNotaFiscalEmitida115.fdqryRel_Nota_Fiscal.SQL.Add(' and (tb_nota_fiscal.nf_natureza_operacao = ' + pNatOp + ')' );

  if (pDestRem <> EmptyStr) then
    DMNotaFiscalEmitida115.fdqryRel_Nota_Fiscal.SQL.Add(' and (tb_natureza_operacao.nop_destinatario_remetente = ' + QuotedStr(pDestRem) + ')' );

  if (pCliente <> EmptyStr) then
    DMNotaFiscalEmitida115.fdqryRel_Nota_Fiscal.SQL.Add(' and (tb_nota_fiscal.nf_cliente = ' + pCliente + ')' );

  if (pFornecedor <> EmptyStr) then
    DMNotaFiscalEmitida115.fdqryRel_Nota_Fiscal.SQL.Add(' and (tb_nota_fiscal.nf_fornecedor = ' + pFornecedor + ')' );

  if (pNumeroSerie <> EmptyStr) then
    DMNotaFiscalEmitida115.fdqryRel_Nota_Fiscal.SQL.Add(' and (tb_nota_fiscal.nf_serie = ' + pNumeroSerie + ')' );

  //Produto
  if (pProduto <> EmptyStr) or (pGrupo <> EmptyStr) then
  begin
    DMNotaFiscalEmitida115.fdqryRel_Nota_Fiscal.SQL.Add(' and (tb_nota_fiscal.nf_id in (select tb_nota_fiscal_item.nfi_nota_fiscal                                               ');
    DMNotaFiscalEmitida115.fdqryRel_Nota_Fiscal.SQL.Add('                                   from tb_nota_fiscal_item                                                             ');
    DMNotaFiscalEmitida115.fdqryRel_Nota_Fiscal.SQL.Add('                                   left outer join tb_produto on (tb_nota_fiscal_item.nfi_empresa = tb_produto.prd_empresa) and (tb_nota_fiscal_item.nfi_produto = tb_produto.prd_id) ');
    DMNotaFiscalEmitida115.fdqryRel_Nota_Fiscal.SQL.Add('                                   where                                                                                ');
    DMNotaFiscalEmitida115.fdqryRel_Nota_Fiscal.SQL.Add('                                     (tb_nota_fiscal_item.nfi_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')    ');

    if (pProduto <> EmptyStr) then
      DMNotaFiscalEmitida115.fdqryRel_Nota_Fiscal.SQL.Add('                                     and (tb_nota_fiscal_item.nfi_produto = ' + pProduto + ')                         ');

    if (pGrupo <> EmptyStr) then
      DMNotaFiscalEmitida115.fdqryRel_Nota_Fiscal.SQL.Add('                                     and (tb_produto.prd_grupo = ' + pGrupo + ')                                      ');

    DMNotaFiscalEmitida115.fdqryRel_Nota_Fiscal.SQL.Add('                                )                                                                                       ');
    DMNotaFiscalEmitida115.fdqryRel_Nota_Fiscal.SQL.Add('     )                                                                                                                  ');
  end;

  if ((pEmissaoInicial  > 0) and (pEmissaoFinal >= pEmissaoInicial)) then
    DMNotaFiscalEmitida115.fdqryRel_Nota_Fiscal.SQL.Add(' and (tb_nota_fiscal.nf_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pEmissaoInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pEmissaoFinal) + ')' );

  DMNotaFiscalEmitida115.fdqryRel_Nota_Fiscal.SQL.Add(' order by tb_nota_fiscal.nf_entrada_saida, tb_nota_fiscal.nf_dt_lancamento, tb_nota_fiscal.nf_data_saida');

  DMNotaFiscalEmitida115.fdqryRel_Nota_Fiscal.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqlrelnotafiscal.txt');

  DMNotaFiscalEmitida115.fdqryRel_Nota_Fiscal.Open();
end;

procedure AbrirQueryRelatorioNotaFiscalResumoCFOP(pTipoRel, pTipoNF, pEntradaSaida, pStatus, pNumeroNF, pNatOp, pDestRem, pCliente, pFornecedor, pProduto, pGrupo, pNumeroSerie: string; pEmissaoInicial, pEmissaoFinal: TDate);
var
  SqlPadrao: String;
begin
  DMNotaFiscalEmitida115.fdqryREL_NF_RESUMO_CFOP.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMNotaFiscalEmitida115.fdqryREL_NF_RESUMO_CFOP);
  DMNotaFiscalEmitida115.fdqryREL_NF_RESUMO_CFOP.SQL.Clear;
  DMNotaFiscalEmitida115.fdqryREL_NF_RESUMO_CFOP.SQL.Add(SqlPadrao);

//  if (pTipoNF <> 'N') then
//    DMNotaFiscalEmitida115.fdqryREL_NF_RESUMO_CFOP.SQL.Add(' where (tb_nota_fiscal.nf_empresa = 0)')
//  else
    DMNotaFiscalEmitida115.fdqryREL_NF_RESUMO_CFOP.SQL.Add(' where (tb_nota_fiscal.nf_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');

    DMNotaFiscalEmitida115.fdqryREL_NF_RESUMO_CFOP.SQL.Add(' and ((tb_nota_fiscal.nf_status = ''T'') or (tb_nota_fiscal.nf_status = ''E''))' );
//  DMNotaFiscalEmitida115.fdqryREL_NF_RESUMO_CFOP.SQL.Add(' and  (tb_nota_fiscal.nf_modelo = ''65'') ');

  if (pTipoNF <> 'N') then
  begin
    if (pTipoNF <> EmptyStr) then
      DMNotaFiscalEmitida115.fdqryREL_NF_RESUMO_CFOP.SQL.Add(' and  (tb_natureza_operacao.nop_emitir_receber = ' + QuotedStr(pTipoNF) + ') ');
  end
  else
  begin
    DMNotaFiscalEmitida115.fdqryREL_NF_RESUMO_CFOP.SQL.Add(' and ((tb_nota_fiscal.nf_status = ''T'') or (tb_nota_fiscal.nf_status = ''C'') or (tb_nota_fiscal.nf_status = ''E'')' );
    DMNotaFiscalEmitida115.fdqryREL_NF_RESUMO_CFOP.SQL.Add(' and  (tb_nota_fiscal.nf_modelo = ''65'')) ');
  end;

  if (pEntradaSaida <> EmptyStr) then
    DMNotaFiscalEmitida115.fdqryREL_NF_RESUMO_CFOP.SQL.Add(' and (tb_nota_fiscal.nf_entrada_saida = ' + QuotedStr(pEntradaSaida) + ')' );

  if (pNumeroNF <> EmptyStr) then
    DMNotaFiscalEmitida115.fdqryREL_NF_RESUMO_CFOP.SQL.Add(' and (tb_nota_fiscal.nf_numero = ' + pNumeroNF + ')' );

  if (pNatOp <> EmptyStr) then
    DMNotaFiscalEmitida115.fdqryREL_NF_RESUMO_CFOP.SQL.Add(' and (tb_nota_fiscal.nf_natureza_operacao = ' + pNatOp + ')' );

  if (pDestRem <> EmptyStr) then
    DMNotaFiscalEmitida115.fdqryREL_NF_RESUMO_CFOP.SQL.Add(' and (tb_natureza_operacao.nop_destinatario_remetente = ' + QuotedStr(pDestRem) + ')' );

  if (pCliente <> EmptyStr) then
    DMNotaFiscalEmitida115.fdqryREL_NF_RESUMO_CFOP.SQL.Add(' and (tb_nota_fiscal.nf_cliente = ' + pCliente + ')' );

  if (pFornecedor <> EmptyStr) then
    DMNotaFiscalEmitida115.fdqryREL_NF_RESUMO_CFOP.SQL.Add(' and (tb_nota_fiscal.nf_fornecedor = ' + pFornecedor + ')' );

  if (pNumeroSerie <> EmptyStr) then
    DMNotaFiscalEmitida115.fdqryREL_NF_RESUMO_CFOP.SQL.Add(' and (tb_nota_fiscal.nf_serie = ' + pNumeroSerie + ')' );

  //Produto
  if (pProduto <> EmptyStr) or (pGrupo <> EmptyStr) then
  begin
    DMNotaFiscalEmitida115.fdqryREL_NF_RESUMO_CFOP.SQL.Add(' and (tb_nota_fiscal.nf_id in (select tb_nota_fiscal_item.nfi_nota_fiscal                                               ');
    DMNotaFiscalEmitida115.fdqryREL_NF_RESUMO_CFOP.SQL.Add('                                   from tb_nota_fiscal_item                                                             ');
    DMNotaFiscalEmitida115.fdqryREL_NF_RESUMO_CFOP.SQL.Add('                                   left outer join tb_produto on (tb_nota_fiscal_item.nfi_empresa = tb_produto.prd_empresa) and (tb_nota_fiscal_item.nfi_produto = tb_produto.prd_id) ');
    DMNotaFiscalEmitida115.fdqryREL_NF_RESUMO_CFOP.SQL.Add('                                   where                                                                                ');
    DMNotaFiscalEmitida115.fdqryREL_NF_RESUMO_CFOP.SQL.Add('                                     (tb_nota_fiscal_item.nfi_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')    ');

    if (pProduto <> EmptyStr) then
      DMNotaFiscalEmitida115.fdqryREL_NF_RESUMO_CFOP.SQL.Add('                                     and (tb_nota_fiscal_item.nfi_produto = ' + pProduto + ')                         ');

    if (pGrupo <> EmptyStr) then
      DMNotaFiscalEmitida115.fdqryREL_NF_RESUMO_CFOP.SQL.Add('                                     and (tb_produto.prd_grupo = ' + pGrupo + ')                                      ');

    DMNotaFiscalEmitida115.fdqryREL_NF_RESUMO_CFOP.SQL.Add('                                )                                                                                       ');
    DMNotaFiscalEmitida115.fdqryREL_NF_RESUMO_CFOP.SQL.Add('     )                                                                                                                  ');
  end;

  if ((pEmissaoInicial  > 0) and (pEmissaoFinal >= pEmissaoInicial)) then
    DMNotaFiscalEmitida115.fdqryREL_NF_RESUMO_CFOP.SQL.Add(' and (tb_nota_fiscal.nf_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pEmissaoInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pEmissaoFinal) + ')' );

  DMNotaFiscalEmitida115.fdqryREL_NF_RESUMO_CFOP.SQL.Add(' group by tb_nota_fiscal_item.nfi_cfop, cst_csosn, tb_nota_fiscal_item.nfi_icms_aliq ');
  DMNotaFiscalEmitida115.fdqryREL_NF_RESUMO_CFOP.SQL.Add(' order by tb_nota_fiscal_item.nfi_cfop, cst_csosn, tb_nota_fiscal_item.nfi_icms_aliq ');

  DMNotaFiscalEmitida115.fdqryREL_NF_RESUMO_CFOP.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqlrelnfcfop.txt');

  DMNotaFiscalEmitida115.fdqryREL_NF_RESUMO_CFOP.Open();
end;

procedure AbrirQueryRelatorioNotaFiscalResumoPGTO(pTipoRel, pTipoNF, pEntradaSaida, pStatus, pNumeroNF, pNatOp, pDestRem, pCliente, pFornecedor, pProduto, pGrupo, pNumeroSerie: string; pEmissaoInicial, pEmissaoFinal: TDate);
var
  SqlPadrao: String;
begin
  DMNotaFiscalEmitida115.fdqryREL_NF_RESUMO_PGTO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMNotaFiscalEmitida115.fdqryREL_NF_RESUMO_PGTO);
  DMNotaFiscalEmitida115.fdqryREL_NF_RESUMO_PGTO.SQL.Clear;
  DMNotaFiscalEmitida115.fdqryREL_NF_RESUMO_PGTO.SQL.Add(SqlPadrao);

  if (pTipoNF <> 'N') then
    DMNotaFiscalEmitida115.fdqryREL_NF_RESUMO_PGTO.ParamByName('pempresa').AsInteger := 0
  else
    DMNotaFiscalEmitida115.fdqryREL_NF_RESUMO_PGTO.ParamByName('pempresa').AsInteger := TGlobal.GetInstance.EmpId;

  DMNotaFiscalEmitida115.fdqryREL_NF_RESUMO_PGTO.ParamByName('pentradasaida').AsInteger := StrToIntDef(pEntradaSaida, -1);
  DMNotaFiscalEmitida115.fdqryREL_NF_RESUMO_PGTO.ParamByName('pnumeronf').AsInteger := StrToIntDef(pNumeroNF, -1);
  DMNotaFiscalEmitida115.fdqryREL_NF_RESUMO_PGTO.ParamByName('pnatop').AsInteger := StrToIntDef(pNatOp, -1);
  DMNotaFiscalEmitida115.fdqryREL_NF_RESUMO_PGTO.ParamByName('pdestrem').AsInteger := StrToIntDef(pDestRem, -1);
  DMNotaFiscalEmitida115.fdqryREL_NF_RESUMO_PGTO.ParamByName('pcliente').AsInteger := StrToIntDef(pCliente, -1);
  DMNotaFiscalEmitida115.fdqryREL_NF_RESUMO_PGTO.ParamByName('pfornecedor').AsInteger := StrToIntDef(pFornecedor, -1);
  DMNotaFiscalEmitida115.fdqryREL_NF_RESUMO_PGTO.ParamByName('pproduto').AsInteger := StrToIntDef(pProduto, -1);
  DMNotaFiscalEmitida115.fdqryREL_NF_RESUMO_PGTO.ParamByName('pgrupo').AsInteger := StrToIntDef(pGrupo, -1);
  DMNotaFiscalEmitida115.fdqryREL_NF_RESUMO_PGTO.ParamByName('pnumeroserie').AsInteger := StrToIntDef(pNumeroSerie, -1);
  DMNotaFiscalEmitida115.fdqryREL_NF_RESUMO_PGTO.ParamByName('pemissaoinicial').AsDate := pEmissaoInicial;
  DMNotaFiscalEmitida115.fdqryREL_NF_RESUMO_PGTO.ParamByName('pemissaofinal').AsDate := pEmissaoFinal;
  DMNotaFiscalEmitida115.fdqryREL_NF_RESUMO_PGTO.Open;
end;

procedure FecharQueryRelatorioNotaFiscal;
begin
  DMNotaFiscalEmitida115.fdqryRel_Nota_Fiscal.Close;
  DMNotaFiscalEmitida115.fdqryREL_NF_RESUMO_CFOP.Close;
  DMNotaFiscalEmitida115.fdqryREL_NF_RESUMO_PGTO.Close;
  if (DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida.Active) then
    DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida.Commit;
end;

procedure AbrirQueryRelatorioNotaFiscalItem(pTipoRel, pTipoNF, pEntradaSaida, pStatus, pNumeroNF, pNatOp, pDestRem, pCliente, pFornecedor, pProduto, pGrupo, pNumeroSerie: string; pEmissaoInicial, pEmissaoFinal: TDate);
var
  SqlPadrao: String;
begin

  DMNotaFiscalEmitida115.fdqryREL_NOTA_FISCAL_ITEM.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMNotaFiscalEmitida115.fdqryREL_NOTA_FISCAL_ITEM);
  DMNotaFiscalEmitida115.fdqryREL_NOTA_FISCAL_ITEM.SQL.Clear;
  DMNotaFiscalEmitida115.fdqryREL_NOTA_FISCAL_ITEM.SQL.Add(SqlPadrao);
  DMNotaFiscalEmitida115.fdqryREL_NOTA_FISCAL_ITEM.SQL.Add(' where (tb_nota_fiscal.nf_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');

  if (pTipoNF <> 'N') then
  begin
  if (pTipoNF <> EmptyStr) then
    DMNotaFiscalEmitida115.fdqryREL_NOTA_FISCAL_ITEM.SQL.Add(' and  (tb_natureza_operacao.nop_emitir_receber = ' + QuotedStr(pTipoNF) + ') ');
  end
  else
  begin
    DMNotaFiscalEmitida115.fdqryREL_NOTA_FISCAL_ITEM.SQL.Add(' and ((tb_nota_fiscal.nf_status = ''T'') or (tb_nota_fiscal.nf_status = ''C'') or (tb_nota_fiscal.nf_status = ''E'')' );
    DMNotaFiscalEmitida115.fdqryREL_NOTA_FISCAL_ITEM.SQL.Add(' and  (tb_nota_fiscal.nf_modelo = ''65'')) ');
  end;

  if (pEntradaSaida <> EmptyStr) then
    DMNotaFiscalEmitida115.fdqryREL_NOTA_FISCAL_ITEM.SQL.Add(' and (tb_nota_fiscal.nf_entrada_saida = ' + QuotedStr(pEntradaSaida) + ')' );

  if (pStatus <> EmptyStr) then
  begin
    DMNotaFiscalEmitida115.fdqryREL_NOTA_FISCAL_ITEM.SQL.Add(' and (tb_nota_fiscal.nf_status = ' + QuotedStr(pStatus) + ')' );
    // Se status igual a PENDENTE DE RETORNO,  Selecionar tb as NF com Status VALIDADA E ASSINADA
    if (pStatus = 'P') then
    begin
      DMNotaFiscalEmitida115.fdqryREL_NOTA_FISCAL_ITEM.SQL.Add(' or (tb_nota_fiscal.nf_status = ''A'') or (tb_nota_fiscal.nf_status = ''V'') ' );
    end;
  end;

  if (pNumeroNF <> EmptyStr) then
    DMNotaFiscalEmitida115.fdqryREL_NOTA_FISCAL_ITEM.SQL.Add(' and (tb_nota_fiscal.nf_numero = ' + pNumeroNF + ')' );

  if (pNatOp <> EmptyStr) then
    DMNotaFiscalEmitida115.fdqryREL_NOTA_FISCAL_ITEM.SQL.Add(' and (tb_nota_fiscal.nf_natureza_operacao = ' + pNatOp + ')' );

  if (pDestRem <> EmptyStr) then
    DMNotaFiscalEmitida115.fdqryREL_NOTA_FISCAL_ITEM.SQL.Add(' and (tb_natureza_operacao.nop_destinatario_remetente = ' + QuotedStr(pDestRem) + ')' );

  if (pCliente <> EmptyStr) then
    DMNotaFiscalEmitida115.fdqryREL_NOTA_FISCAL_ITEM.SQL.Add(' and (tb_nota_fiscal.nf_cliente = ' + pCliente + ')' );

  if (pFornecedor <> EmptyStr) then
    DMNotaFiscalEmitida115.fdqryREL_NOTA_FISCAL_ITEM.SQL.Add(' and (tb_nota_fiscal.nf_fornecedor = ' + pFornecedor + ')' );

  if (pNumeroSerie <> EmptyStr) then
    DMNotaFiscalEmitida115.fdqryREL_NOTA_FISCAL_ITEM.SQL.Add(' and (tb_nota_fiscal.nf_serie = ' + pNumeroSerie + ')' );

  //Produto
  if (pProduto <> EmptyStr) or (pGrupo <> EmptyStr) then
  begin
    DMNotaFiscalEmitida115.fdqryREL_NOTA_FISCAL_ITEM.SQL.Add(' and (tb_nota_fiscal.nf_id in (select tb_nota_fiscal_item.nfi_nota_fiscal                                               ');
    DMNotaFiscalEmitida115.fdqryREL_NOTA_FISCAL_ITEM.SQL.Add('                                   from tb_nota_fiscal_item                                                             ');
    DMNotaFiscalEmitida115.fdqryREL_NOTA_FISCAL_ITEM.SQL.Add('                                   left outer join tb_produto on (tb_nota_fiscal_item.nfi_empresa = tb_produto.prd_empresa) and (tb_nota_fiscal_item.nfi_produto = tb_produto.prd_id) ');
    DMNotaFiscalEmitida115.fdqryREL_NOTA_FISCAL_ITEM.SQL.Add('                                   where                                                                                ');
    DMNotaFiscalEmitida115.fdqryREL_NOTA_FISCAL_ITEM.SQL.Add('                                     (tb_nota_fiscal_item.nfi_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')    ');
    if (pProduto <> EmptyStr) then
      DMNotaFiscalEmitida115.fdqryREL_NOTA_FISCAL_ITEM.SQL.Add('                                     and (tb_nota_fiscal_item.nfi_produto = ' + pProduto + ')                         ');
    if (pGrupo <> EmptyStr) then
      DMNotaFiscalEmitida115.fdqryREL_NOTA_FISCAL_ITEM.SQL.Add('                                     and (tb_produto.prd_grupo = ' + pGrupo + ')                                      ');
    DMNotaFiscalEmitida115.fdqryREL_NOTA_FISCAL_ITEM.SQL.Add('                                )                                                                                       ');
    DMNotaFiscalEmitida115.fdqryREL_NOTA_FISCAL_ITEM.SQL.Add('     )                                                                                                                  ');
  end;

  if ((pEmissaoInicial  > 0) and (pEmissaoFinal >= pEmissaoInicial)) then
    DMNotaFiscalEmitida115.fdqryREL_NOTA_FISCAL_ITEM.SQL.Add(' and (tb_nota_fiscal.nf_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pEmissaoInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pEmissaoFinal) + ')' );

  DMNotaFiscalEmitida115.fdqryREL_NOTA_FISCAL_ITEM.SQL.Add(' order by tb_nota_fiscal.nf_entrada_saida, tb_nota_fiscal.nf_dt_lancamento, tb_nota_fiscal.nf_data_saida, tb_nota_fiscal.nf_numero, tb_nota_fiscal_item.nfi_sequencia');

  DMNotaFiscalEmitida115.fdqryREL_NOTA_FISCAL_ITEM.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqlrelnfcfop.txt');

  DMNotaFiscalEmitida115.fdqryREL_NOTA_FISCAL_ITEM.Open();
end;

procedure AbrirQueryRelatorioNotaFiscalInutilizadas(pModelo, pNumeroSerie: string; pEmissaoInicial, pEmissaoFinal: TDate);
var
  SqlPadrao: String;
begin
  DMNotaFiscalEmitida115.fdqryREL_NF_INUTILIZADA.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMNotaFiscalEmitida115.fdqryREL_NF_INUTILIZADA);
  DMNotaFiscalEmitida115.fdqryREL_NF_INUTILIZADA.SQL.Clear;
  DMNotaFiscalEmitida115.fdqryREL_NF_INUTILIZADA.SQL.Add(SqlPadrao);
  DMNotaFiscalEmitida115.fdqryREL_NF_INUTILIZADA.SQL.Add(' where (tb_nota_fiscal_nfe_inut.nfein_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');

  if (pModelo <> EmptyStr) then
    DMNotaFiscalEmitida115.fdqryREL_NF_INUTILIZADA.SQL.Add(' and  (tb_nota_fiscal_nfe_inut.nfein_modelo = ' + QuotedStr(pModelo) + ')' );

  if (pNumeroSerie <> EmptyStr) then
    DMNotaFiscalEmitida115.fdqryREL_NF_INUTILIZADA.SQL.Add(' and (tb_nota_fiscal_nfe_inut.nfein_serie = ' + pNumeroSerie + ')' );

  if ((pEmissaoInicial  > 0) and (pEmissaoFinal >= pEmissaoInicial)) then
    DMNotaFiscalEmitida115.fdqryREL_NF_INUTILIZADA.SQL.Add(' and (tb_nota_fiscal_nfe_inut.nfein_dt_inutilizacao between ' + TGlobal.GetInstance.DataSQL(pEmissaoInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pEmissaoFinal) + ')' );

  DMNotaFiscalEmitida115.fdqryREL_NF_INUTILIZADA.SQL.Add(' order by tb_nota_fiscal_nfe_inut.nfein_modelo, tb_nota_fiscal_nfe_inut.nfein_serie, tb_nota_fiscal_nfe_inut.nfein_nr_inicial, tb_nota_fiscal_nfe_inut.nfein_nr_final ');
  DMNotaFiscalEmitida115.fdqryREL_NF_INUTILIZADA.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqlrelnfinut.txt');
  DMNotaFiscalEmitida115.fdqryREL_NF_INUTILIZADA.Open();
end;

procedure FecharQueryRelatorioNotaFiscalItem;
begin
  DMNotaFiscalEmitida115.fdqryRel_Nota_Fiscal_Item.Close;
  if (DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida.Active) then
    DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida.Commit;
end;

// Importação de dados
procedure AbrirQueryImportarNF(pNotaId: Integer);
begin
  // Abrir Query para Importação da Nota Fiscal
  DMNotaFiscalEmitida115.fdqryIMPORTAR_NF.Close;
  DMNotaFiscalEmitida115.fdqryIMPORTAR_NF.ParamByName('nf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaFiscalEmitida115.fdqryIMPORTAR_NF.ParamByName('nf_id').AsInteger := pNotaId;
  DMNotaFiscalEmitida115.fdqryIMPORTAR_NF.Open;
end;

procedure AbrirQueryImportarNFItens(pNotaId: Integer);
begin
  DMNotaFiscalEmitida115.fdqryIMPORTAR_NF_ITENS.Close;
  DMNotaFiscalEmitida115.fdqryIMPORTAR_NF_ITENS.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaFiscalEmitida115.fdqryIMPORTAR_NF_ITENS.ParamByName('nfi_nota_fiscal').AsInteger := pNotaId;
  DMNotaFiscalEmitida115.fdqryIMPORTAR_NF_ITENS.Open();
end;

procedure ImportarDadosNotaFiscalEmitida(pNotaId: Integer; pCFOP: string = '');
begin
  UClassNotaFiscalEmitida115.AbrirQueryImportarNF(pNotaId);
  // TB_NOTA_FISCAL recebe Dados da Query importada
  // Se Nat Op for de Emissão para Fornecedor ou Cliente
  if (UClassNaturezaOperacao.RetornarDadosNatOp(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger).NopDestinatarioRemetente = 'F') then
  begin
    if (DMNotaFiscalEmitida115.fdqryIMPORTAR_NFNF_FORNECEDOR.AsInteger > 0) then
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_FORNECEDOR.AsInteger    := DMNotaFiscalEmitida115.fdqryIMPORTAR_NFNF_FORNECEDOR.AsInteger;
  end
  else
  begin
    if (DMNotaFiscalEmitida115.fdqryIMPORTAR_NFNF_CLIENTE.AsInteger > 0) then
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger       := DMNotaFiscalEmitida115.fdqryIMPORTAR_NFNF_CLIENTE.AsInteger;
  end;

  DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_TRANSPORTADOR.AsInteger := DMNotaFiscalEmitida115.fdqryIMPORTAR_NFNF_TRANSPORTADOR.AsInteger;
  DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_TIPO_FRETE.AsInteger    := DMNotaFiscalEmitida115.fdqryIMPORTAR_NFNF_TIPO_FRETE.AsInteger;

  // Importar Itens
  UClassNotaFiscalEmitida115.ImportarDadosNotaFiscalEmitidaItens(pNotaId, pCFOP);
end;

procedure ImportarDadosNotaFiscalEmitidaItens(pNotaId: Integer; pCFOP: string = '');
var
  i, j, x: Integer;
  vAberturaVeiculo, vAbertuaQueryItens: TParametro;
  objProduto: TProduto;
begin
  vAbertuaQueryItens.pInteger01 := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ID.AsInteger;

  // Limpar itens já lançados na not atual
//  UClassNotaFiscalEmitida115.ExcluirNotaFiscalItem(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ID.AsInteger);

  // Abrir itens da nota a ser importada
  UClassNotaFiscalEmitida115.AbrirQueryImportarNFItens(pNotaId);
  // Abrir Query de itens da nota fiscal atual
  UClassNotaFiscalEmitida115.AbrirQueryItem(vAbertuaQueryItens);

  x := 0;

  DMNotaFiscalEmitida115.fdqryIMPORTAR_NF_ITENS.First;
  while not(DMNotaFiscalEmitida115.fdqryIMPORTAR_NF_ITENS.Eof) do
  begin
    X := X + 1;

    // Incluir novo registro na query de itens
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEM.Insert;
    // Varrer fields query importada
    for I := 0 to Pred(DMNotaFiscalEmitida115.fdqryIMPORTAR_NF_ITENS.FieldCount) do
    begin
      // Varrer fields query Nota Fiscal Itens
      for j := 0 to Pred(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEM.FieldCount) do
      begin
        // Encontrar Fields de mesmo nomes nas duas querys
        if (DMNotaFiscalEmitida115.fdqryIMPORTAR_NF_ITENS.FieldList.Fields[i].FieldName = DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEM.FieldList.Fields[j].FieldName) then
        begin
          // Se for o campo que faz referencia ao cabeçalho da Nota Fiscal informa o ID Atual
          if (DMNotaFiscalEmitida115.fdqryIMPORTAR_NF_ITENS.FieldList.Fields[i].FieldName = 'NFI_NOTA_FISCAL') then
            DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEM.FieldList.Fields[j].Value := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ID.Value
          else // Atribuir valor do field da query importada para field da query Nota fiscal item
          if (DMNotaFiscalEmitida115.fdqryIMPORTAR_NF_ITENS.FieldList.Fields[i].FieldName = 'NFI_SEQUENCIA') then
            DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEM.FieldList.Fields[j].Value := UClassNotaFiscalEmitida115.SequencialNotaFiscalItem(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ID.AsInteger)
          else // Atribuir valor do field da query importada para field da query Nota fiscal item
            DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEM.FieldList.Fields[j].Value := DMNotaFiscalEmitida115.fdqryIMPORTAR_NF_ITENS.FieldList.Fields[i].Value;

          // Se a Finalidade da Nota for de Devolução
          // Não informar msm CFOP da Nota importada, colocar CFOP da NAT OP informada no cabeçalho da NF
          if ((DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_FINALIDADE.AsInteger = 4)
          and (DMNotaFiscalEmitida115.fdqryIMPORTAR_NF_ITENS.FieldList.Fields[i].FieldName = 'NFI_CFOP')) then
            DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEM.FieldList.Fields[j].Value := UClassNaturezaOperacao.RetornarDadosNatOp(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger).NopCfop;

          Break;
        end;
      end;
    end;
    // Carregar Tributação do produto
    objProduto := UClassProduto.RetornarDadosProduto(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO.AsInteger);
    try
      UClassNotaFiscalEmitida115.CarregarTributacao('I', objProduto, pCFOP);

    finally
      FreeAndNil(objProduto);
    end;
    DMNotaFiscalEmitida115.fdqryIMPORTAR_NF_ITENS.Next;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEM.Post;
  end;
end;

procedure TratarNFeDenegada();
begin
  if ((DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_COD_RETORNO.AsInteger = 302) and (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_STATUS.AsString <> 'N')) then
  begin
    MessageDlg('NF-e DENEGADA. Cancelando movimentação dos produtos.', mtWarning, [mbOK], 0);
    // Atualiza Status
    UClassNotaFiscalEmitida115.AtualizarStatusNotaFiscal('N');
    // Gravar NFE
    if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFE.State in [dsEdit, dsInsert]) then
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFE.Post;
    // Comitar e fechar Transação
    if (DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida.Active) then
      DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida.CommitRetaining;
    // Se natureza operação da Nota permitir Movimentar Estoque
    if (UClassNaturezaOperacao.RetornarDadosNatOp(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger).NopMovimentaEstoque = 'S') then
      UClassNotaFiscalEmitida115.MovimentarEstoque('C');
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
  if not(DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.Active) then
    Exit;
  registro := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.GetBookmark;
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.DisableControls;
  try
    DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.First;
    while not(DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.Eof) do
    begin
      if (DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCALNF_SELECIONADO.AsString <> pValor) then
      begin
        DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.Edit;
        DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCALNF_SELECIONADO.AsString := pValor;
      end;
      DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.Next;
    end;
  finally
    if (registro <> nil) and (DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.RecordCount > 0) then
    begin
      DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.GotoBookmark(registro);
      DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.FreeBookmark(registro);
    end;
    DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.EnableControls;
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
  UClassNotaFiscalEmitida115.ConfigurarComponenteNFE;
  vMensagemErro := EmptyStr;
  vRegistro := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCALNF_ID.AsInteger;
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.DisableControls;
  // Preencher NF-e
  try
    DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.First;
    while not(DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.Eof) do
    begin
      // Se Destinatario veio por parametro manda pra ele, se não mando pro do cadastro do Cliente/Fornecedor
      if (pDestinatario <> EmptyStr) then
        vDestinatario := pDestinatario
      else
        vDestinatario := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCALNF_EMAIL_DEST.AsString;

      // se  não estiver selecionada ou não foi transmitida ou não possui destinatário não ENVIA EMAIL
      if (DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCALNF_SELECIONADO.AsString <> 'S')
       or (vDestinatario = EmptyStr)
       or (
           (DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCALNF_STATUS.AsString <> 'T') and
           (DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCALNF_STATUS.AsString <> 'E') and
           (DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCALNF_STATUS.AsString <> 'C')
          )
      then
      begin
        DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.Next;
        Continue;
      end;
      // Abrir Query TB_NOTA_FISCAL
      AberturaNF.pInteger01 := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCALNF_ID.AsInteger;
      UClassNotaFiscalEmitida115.IniciarCadastro('NFE', AberturaNF);
      try
        // Enviar Email
        UClassNotaFiscalEmitida115.EnviarEmailNFe(vDestinatario);
        vQtdeNotasEnviadas := vQtdeNotasEnviadas + 1;
      except
        on E : Exception do
        begin
          if (vMensagemErro = EmptyStr) then
            vMensagemErro := 'Notas Fiscais não enviadas: ' + sLineBreak;
          vMensagemErro := vMensagemErro + 'Nota: ' + DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCALNF_NUMERO.AsString + ' - ' + E.Message + sLineBreak;
        end;
      end;
      // Fechar Query TB_NOTA_FISCAL
      UClassNotaFiscalEmitida115.FinalizarCadastro('CON', 'NFE');

      DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.Next;
    end;
    DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.Refresh;
    if (vMensagemErro <> EmptyStr) then
      MessageDlg(vMensagemErro, mtWarning, [mbOk], 0);

    MessageDlg('Notas Enviadas: ' + ifthen((vQtdeNotasEnviadas > 0), IntToStr(vQtdeNotasEnviadas), 'Nenhuma'), mtInformation, [mbOk], 0);
  finally
    if (vRegistro > 0) then
      DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.Locate('NF_ID', vRegistro);
    DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.EnableControls;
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
  if (DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCALNF_MODELO.AsString <> '65') then
    UClassNotaFiscalEmitida115.ConfigurarComponenteNFE
  else
     UClassNotaFiscalEmitida115.ConfigurarComponenteNFE('NFCE');

  vMensagemErro := EmptyStr;
  vRegistro := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCALNF_ID.AsInteger;
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.DisableControls;
  // Preencher NF-e
  try
    DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.First;
    while not(DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.Eof) do
    begin

      if (DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCALNF_SELECIONADO.AsString = 'S') then
      begin
        vQtdeSel := vQtdeSel + 1;

        if (DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCALNFE_CAMINHO_XML.AsString = EmptyStr) then
        begin
          if (DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCALNF_MODELO.AsString <> '65') then
            vMensagemErro := 'NF-e: ' + DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCALNF_NUMERO.AsString + ' não possui XML para Impressão'
          else
            vMensagemErro := 'NFc-e: ' + DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCALNF_NUMERO.AsString + ' não possui XML para Impressão';
        end;

        DMNotaFiscalEmitida115.ACBrNFeDANFEFast.Cancelada := (DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCALNF_STATUS.AsString = 'C');


        DMNotaFiscalEmitida115.ACBrNFeDANFEFast.ExibeCampoFatura := ((DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCALNOP_GERA_FINANCEIRO.AsString = 'S')
                                                                 and (DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCALNF_FINALIDADE.AsInteger = 1));

        try
          if (DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCALNFE_XML.AsString <> EmptyStr) then
            DMNotaFiscalEmitida115.ACBrNFeNota.NotasFiscais.LoadFromString(DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCALNFE_XML.AsString)
          else
            DMNotaFiscalEmitida115.ACBrNFeNota.NotasFiscais.LoadFromFile(TGlobal.GetInstance.EmpnCaminhoLOG + DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCALNFE_CAMINHO_XML.AsString)
        except
          on E: Exception do
          begin
            if (DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCALNF_MODELO.AsString <> '65') then
              vMensagemErro := 'NF-e: ' + DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCALNF_NUMERO.AsString + ' erro: ' + E.Message
            else
              vMensagemErro := 'NFC-e: ' + DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCALNF_NUMERO.AsString + ' erro: ' + E.Message;
          end;
        end;
      end;

      DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.Next;
    end;

    if (vQtdeSel = 0) then
    begin
      if (DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCALNF_MODELO.AsString <> '65') then
        vMensagemErro := 'Nenhuma Nota Fiscal foi selecionado para imprimir - VERIFIQUE!'
      else
        vMensagemErro := 'Nenhuma NFC-e foi selecionado para imprimir - VERIFIQUE!';
    end;

    if (vMensagemErro <> EmptyStr) then
      MessageDlg(vMensagemErro, mtWarning, [mbOk], 0);

    DMNotaFiscalEmitida115.ACBrNFeNota.NotasFiscais.Imprimir;
  finally
    if (vRegistro > 0) then
      DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.Locate('NF_ID', vRegistro);
    DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.EnableControls;
    DMNotaFiscalEmitida115.ACBrNFeNota.NotasFiscais.Clear;
  end;
end;

procedure AtualizasStatusTodasNotas(pIdNota: Integer);
var
  vAberturaNota: TParametro;
  vFiltro, vMotivo, vMsgErroCancelarOFF: string;
  vRegistro, wsStat, vQtde: Integer;
  vXML: String;
  ok, vNotaPreenchida, vNFCeConfig, vNFeConfig, vComponenteConfigurado: Boolean;
  wsAmbinete, wsChaveAcesso, wsProtocolo, wsMotivo :String;
  wsDataRecebimento, wsDataCancelamento: TDateTime;
  vChaveErro, vReciboErro: string;
  pAbertura: TParametro;
begin
  vQtde := 0;

  try
    pAbertura.pInteger01 := pIdNota;
    UClassNotaFiscalEmitida115.IniciarCadastro('NFE', pAbertura);

    // Verificar se Conponente esta Configurado
    if not(vComponenteConfigurado) then
    begin
      if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') then
        vComponenteConfigurado := UClassNotaFiscalEmitida115.ConfigurarComponenteNFE
      else
        vComponenteConfigurado := UClassNotaFiscalEmitida115.ConfigurarComponenteNFE('NFCE');
    end;

    vChaveErro := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_CHAVE_ACESSO.AsString;
    vReciboErro := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_RECIBO.AsString;

    if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_COD_RETORNO.AsInteger = 539) then
    begin
      vChaveErro := UClassNotaFiscalEmitida115.RetornarDadosDuplicidade('[chNFe:', DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_MSG_RETORNO.AsString);
      vReciboErro := UClassNotaFiscalEmitida115.RetornarDadosDuplicidade('[nRec:', DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_MSG_RETORNO.AsString);
    end;

    // Consultar Situação na SEFAZ NF-e
    UClassNotaFiscalEmitida115.ConsultarSituacaoXMLSefaz();

    // Preencher variaveis com retorno da consulta
    wsAmbinete := TGlobal.GetInstance.iif(DMNotaFiscalEmitida115.ACBrNFeNota.WebServices.Consulta.TpAmb = StrToTpAmb(ok,'1'),'1 - PRODUÇÃO', '2 - HOMOLOGAÇÃO');
    wsChaveAcesso := DMNotaFiscalEmitida115.ACBrNFeNota.WebServices.Consulta.NFeChave;
    wsProtocolo := DMNotaFiscalEmitida115.ACBrNFeNota.WebServices.Consulta.Protocolo;
    wsMotivo := DMNotaFiscalEmitida115.ACBrNFeNota.WebServices.Consulta.XMotivo;
    wsStat := DMNotaFiscalEmitida115.ACBrNFeNota.WebServices.Consulta.cStat;
    wsDataRecebimento := DMNotaFiscalEmitida115.ACBrNFeNota.WebServices.Consulta.DhRecbto;

    if ((wsStat = 100) or (wsStat = 101)) and (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_COD_RETORNO.AsInteger <> wsStat) then
    begin

      if ((DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_STATUS.AsString <> 'T') or (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_STATUS.AsString <> 'E')) then
      begin
        try
          // Consultar Situação na SEFAZ NF-e
          UClassNotaFiscalEmitida115.AtualizarDadosNFe();
        finally

        end;
      end;

    end
    else
    if (wsStat = 217) and (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_STATUS.AsString <> 'D')
      and ((DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_FORMA_EMISSAO.AsInteger = 1) or
          (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_FORMA_EMISSAO.AsInteger = 6))
    then
    begin
      MessageDlg('Nota Fiscal não existe no SEFAZ.' + sLineBreak+
                  'Clique no botão atualizar se desejar alterar o status para não transmitida', mtInformation, [mbOk], 0);
    end
    else
    if ((wsStat = 562) or (wsStat = 613)) then
    begin
      // Consultar Situação na SEFAZ NF-e
      UClassNotaFiscalEmitida115.ConsultarSituacaoXMLSefaz(UClassNotaFiscalEmitida115.RetornarDadosDuplicidade('NF-e', DMNotaFiscalEmitida115.ACBrNFeNota.WebServices.Consulta.XMotivo));

      // Preencher variaveis com retorno da consulta
      wsAmbinete := TGlobal.GetInstance.iif(DMNotaFiscalEmitida115.ACBrNFeNota.WebServices.Consulta.TpAmb = StrToTpAmb(ok,'1'),'1 - PRODUÇÃO', '2 - HOMOLOGAÇÃO');
      wsChaveAcesso := DMNotaFiscalEmitida115.ACBrNFeNota.WebServices.Consulta.NFeChave;
      wsProtocolo := DMNotaFiscalEmitida115.ACBrNFeNota.WebServices.Consulta.Protocolo;
      wsMotivo := DMNotaFiscalEmitida115.ACBrNFeNota.WebServices.Consulta.XMotivo;
      wsStat := DMNotaFiscalEmitida115.ACBrNFeNota.WebServices.Consulta.cStat;
      wsDataRecebimento := DMNotaFiscalEmitida115.ACBrNFeNota.WebServices.Consulta.DhRecbto;

      if (wsStat = 100) then
      begin
        if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_CHAVE_ACESSO.AsString <> Trim(wsChaveAcesso)) then
        begin
          UClassNotaFiscalEmitida115.AtualizarDadosNFCeSEFAZ(Trim(wsChaveAcesso),
                                                          Trim(wsProtocolo),
                                                          DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_NOTAFISCAL.AsInteger,
                                                          StrToIntDef(Copy(Trim(wsChaveAcesso), 36, 8), 0));
          DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFE.Refresh;

          // Preencher NF-e
          vNotaPreenchida := UClassNotaFiscalEmitida115.PreencherDadosNFe();

          if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') then
            Sleep(2000);

          // Gerar NF-e
          UClassNotaFiscalEmitida115.GerarNotaFiscal();

          UClassNotaFiscalEmitida115.AtualizasStatusTodasNotas(pIdNota)
        end
        else
          UClassNotaFiscalEmitida115.AtualizarDadosNFe();
      end
      else
        UClassNotaFiscalEmitida115.AtualizarDadosNFe();
    end;

    try
      UClassNotaFiscalEmitida115.AbrirQueryLista(pIdNota);

      vMsgErroCancelarOFF := EmptyStr;
      vRegistro := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCALNF_ID.AsInteger;

      DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.DisableControls;

      if (DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.RecordCount > 0) then
      begin
        if not Assigned(FrmLoadingNFe) then
          FrmLoadingNFe := TFrmLoadingNFe.Create(nil, 'Atualizando situação notas pendentes', 'P')
        else
          FrmLoadingNFe.mmoResposta.Lines.Add('Atualizando situação notas pendentes');

        // Preencher NF-e
        DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.First;
        while not(DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.Eof) do
        begin
          vQtde := vQtde + 1;
          //Tela de Aguarde
          FrmLoadingNFe.lblAguarde.Caption := 'Aguarde... ' +
                                              IntToStr(vQtde) +
                                              ' de ' +
                                              IntToStr(DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.RecordCount);
          FrmLoadingNFe.lblAguarde.Refresh;

          if (DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCALNF_MODELO.AsString = '65') then
          begin
            if not(vNFCeConfig) then
              vNFCeConfig := UClassNotaFiscalEmitida115.ConfigurarComponenteNFE('NFCE')
          end
          else
          begin
            if not(vNFeConfig) then
              vNFeConfig := UClassNotaFiscalEmitida115.ConfigurarComponenteNFE('NFE');
          end;

          DMNotaFiscalEmitida115.ACBrNFeNota.NotasFiscais.Clear;
          FrmLoadingNFe.mmoResposta.Lines.Add('Consultando Nota Fiscal... Código: ' +
                                              DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCALNF_ID.AsString +
                                              ' Número: ' +
                                              DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCALNF_NUMERO.AsString);

          if (DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCALNF_STATUS.AsString <> 'C') and
             (DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCALNFE_COD_RETORNO.AsInteger <> 101)
          then

          begin
            vAberturaNota.pInteger01 := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCALNF_ID.AsInteger;

            try
              UClassNotaFiscalEmitida115.IniciarCadastro('NFE', vAberturaNota);

              UclassNotaFiscalEmitida115.AtualizarStatusNotaFiscal('V');

              try
                UClassNotaFiscalEmitida115.ConsultarSituacaoXMLSefaz();
              except

              end;

              wsAmbinete := TGlobal.GetInstance.iif(DMNotaFiscalEmitida115.ACBrNFeNota.WebServices.Consulta.TpAmb = StrToTpAmb(ok,'1'),'1 - PRODUÇÃO', '2 - HOMOLOGAÇÃO');
              wsChaveAcesso := DMNotaFiscalEmitida115.ACBrNFeNota.WebServices.Consulta.NFeChave;
              wsProtocolo := DMNotaFiscalEmitida115.ACBrNFeNota.WebServices.Consulta.Protocolo;
              wsMotivo := DMNotaFiscalEmitida115.ACBrNFeNota.WebServices.Consulta.XMotivo;
              wsStat := DMNotaFiscalEmitida115.ACBrNFeNota.WebServices.Consulta.cStat;
              wsDataRecebimento := DMNotaFiscalEmitida115.ACBrNFeNota.WebServices.Consulta.DhRecbto;

              FrmLoadingNFe.mmoResposta.Lines.Add(IntToStr(vQtde) +
                                                  ' - ' +
                                                  'Retorno: ' +
                                                  DMNotaFiscalEmitida115.ACBrNFeNota.WebServices.Consulta.cStat.ToString +
                                                  ' - ' +
                                                  wsMotivo);

              if (wsStat = 100) then
              begin
                if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_CHAVE_ACESSO.AsString <> Trim(wsChaveAcesso)) then
                begin
                  UClassNotaFiscalEmitida115.AtualizarDadosNFCeSEFAZ(Trim(wsChaveAcesso),
                                                                  Trim(wsProtocolo),
                                                                  DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFENFE_NOTAFISCAL.AsInteger,
                                                                  StrToIntDef(Copy(Trim(wsChaveAcesso), 36, 8), 0));
                  DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_NFE.Refresh;


                  // Preencher NF-e
                  vNotaPreenchida := UClassNotaFiscalEmitida115.PreencherDadosNFe();

                  if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') then
                    Sleep(2000);

                  // Gerar NF-e
                  UClassNotaFiscalEmitida115.GerarNotaFiscal();

                  try
                    UClassNotaFiscalEmitida115.ConsultarSituacaoXMLSefaz();
                  except

                  end;

                  UClassNotaFiscalEmitida115.AtualizarDadosNFe();
                end
                else
                  UClassNotaFiscalEmitida115.AtualizarDadosNFe();
              end;
            finally
              UClassNotaFiscalEmitida115.FinalizarCadastro('CON', 'NFE');
            end;
          end;

          DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.Next;
        end;
      end;
    finally
      if Assigned(FrmLoadingNFe) then
        FreeAndNil(FrmLoadingNFe);
    end;
  except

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
  vRegistro: Integer;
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

      UClassNotaFiscalEmitida115.ConfigurarComponenteNFE('NFCE');
      // Preencher NF-e
      DMNFCe.fdqryLISTA_NOTA_NFCE.First;
      while not(DMNFCe.fdqryLISTA_NOTA_NFCE.Eof) do
      begin
        DMNotaFiscalEmitida115.ACBrNFeNota.NotasFiscais.Clear;
        FrmLoadingNFe.mmoResposta.Lines.Add('Consultando NFC-e... Código: ' +
                                            DMNFCe.fdqryLISTA_NOTA_NFCENF_ID.AsString +
                                            ' Número: ' +
                                            DMNFCe.fdqryLISTA_NOTA_NFCENF_NUMERO.AsString);
        vXML := UClassNotaFiscalEmitida115.RetornarXMLNFe(DMNFCe.fdqryLISTA_NOTA_NFCENF_ID.AsInteger);
        if (vXML = EmptyStr) then
        begin
          DMNFCe.fdqryLISTA_NOTA_NFCE.Next;
          continue;
        end;
        DMNotaFiscalEmitida115.ACBrNFeNota.NotasFiscais.LoadFromString(vXML);
        FrmLoadingNFe.mmoResposta.Lines.Add('Retorno: ' +
                                            DMNotaFiscalEmitida115.ACBrNFeNota.WebServices.Consulta.cStat.ToString +
                                            ' - ' +
                                            DMNotaFiscalEmitida115.ACBrNFeNota.WebServices.Consulta.XMotivo);
         // Consultar Situação na SEFAZ NF-e
        if (DMNFCe.fdqryLISTA_NOTA_NFCENFE_COD_RETORNO.AsInteger <> DMNotaFiscalEmitida115.ACBrNFeNota.WebServices.Consulta.cStat) or
           ((DMNotaFiscalEmitida115.ACBrNFeNota.WebServices.Consulta.cStat in [100, 150]) and (DMNFCe.fdqryLISTA_NOTA_NFCENF_STATUS.AsString <> 'T')) or
           ((DMNotaFiscalEmitida115.ACBrNFeNota.WebServices.Consulta.cStat in [101]) and (DMNFCe.fdqryLISTA_NOTA_NFCENF_STATUS.AsString <> 'C')) or
           ((DMNotaFiscalEmitida115.ACBrNFeNota.WebServices.Consulta.cStat = 217))
        then
        begin
          FrmLoadingNFe.mmoResposta.Lines.Add('Atualizando Nota Fiscal... Código: ' + DMNFCe.fdqryLISTA_NOTA_NFCENF_ID.AsString + ' Número: ' + DMNFCe.fdqryLISTA_NOTA_NFCENF_NUMERO.AsString);
          vAberturaNota.pInteger01 := DMNFCe.fdqryLISTA_NOTA_NFCENF_ID.AsInteger;
          try
            UClassNotaFiscalEmitida115.IniciarCadastro('NFCE', vAberturaNota);
            UClassNotaFiscalEmitida115.AtualizarDadosNFe();
          finally
            UClassNotaFiscalEmitida115.FinalizarCadastro('CON', 'NFE');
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
  UClassNotaFiscalEmitida115.ConfigurarComponenteNFE('NFCE');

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

        DMNotaFiscalEmitida115.ACBrNFeDANFEFast.Cancelada := (DMNFCe.fdqryLISTA_NOTA_NFCENF_STATUS.AsString = 'C');

        DMNotaFiscalEmitida115.ACBrNFeDANFEFast.ExibeCampoFatura := ((DMNFCe.fdqryLISTA_NOTA_NFCENOP_GERA_FINANCEIRO.AsString = 'S')
                                                                 and (DMNFCe.fdqryLISTA_NOTA_NFCENF_FINALIDADE.AsInteger = 1));

        try
          if (DMNFCe.fdqryLISTA_NOTA_NFCENFE_XML.AsString <> EmptyStr) then
            DMNotaFiscalEmitida115.ACBrNFeNota.NotasFiscais.LoadFromString(DMNFCe.fdqryLISTA_NOTA_NFCENFE_XML.AsString)
          else
            DMNotaFiscalEmitida115.ACBrNFeNota.NotasFiscais.LoadFromFile(TGlobal.GetInstance.EmpnCaminhoLOG + DMNFCe.fdqryLISTA_NOTA_NFCENFE_CAMINHO_XML.AsString)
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

    DMNotaFiscalEmitida115.ACBrNFeNota.NotasFiscais.Imprimir;
  finally
    if (vRegistro > 0) then
      DMNFCe.fdqryLISTA_NOTA_NFCE.Locate('NF_ID', vRegistro);
    DMNFCe.fdqryLISTA_NOTA_NFCE.EnableControls;
    DMNotaFiscalEmitida115.ACBrNFeNota.NotasFiscais.Clear;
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
    UClassNotaFiscalEmitida115.AbrirQueryConfigNFCe(vNFCe);
    if not(DMNFCe.fdqryTB_NFCeECF_ID.AsInteger > 0) then
    begin
      UClassNotaFiscalEmitida115.FecharQueryConfigNFCe;
      Exit;
    end;
    TGlobal.GetInstance.EmpNFCeSerie := vSerieNFCe;

    UClassNotaFiscalEmitida115.CarregarConfiguracaoBalanca();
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
  if (DMNotaFiscalEmitida115.ECFBuscaPeso.Ativo) then
    DMNotaFiscalEmitida115.ECFBuscaPeso.Desativar;
  {Configura porta de comunicação}
  if (DMNFCe.fdqryTB_NFCeECF_BAL_MODELO.AsInteger > 0) then
  begin
    DMNotaFiscalEmitida115.ECFBuscaPeso.Modelo           := TACBrBALModelo(DMNFCe.fdqryTB_NFCeECF_BAL_MODELO.AsInteger);
    DMNotaFiscalEmitida115.ECFBuscaPeso.Device.Data      := DMNFCe.fdqryTB_NFCeECF_BAL_DATA.AsInteger;
    DMNotaFiscalEmitida115.ECFBuscaPeso.Device.Baud      := DMNFCe.fdqryTB_NFCeECF_BAL_VELOCIDADE.AsInteger;
    DMNotaFiscalEmitida115.ECFBuscaPeso.Device.Porta     := DMNFCe.fdqryTB_NFCeECF_BAL_PORTA.AsString;
    DMNotaFiscalEmitida115.ECFBuscaPeso.MonitorarBalanca := (DMNFCe.fdqryTB_NFCeECF_BAL_MONITORAR.AsString = 'S');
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
  if (DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCALNF_MODELO.AsString <> '65') then
    UClassNotaFiscalEmitida115.ConfigurarComponenteNFE
  else
     UClassNotaFiscalEmitida115.ConfigurarComponenteNFE('NFCE');

  vMensagemErro := EmptyStr;
  vRegistro := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCALNF_ID.AsInteger;
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.DisableControls;
  // Preencher NF-e
  try
    DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.First;
    while not(DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.Eof) do
    begin

      if (DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCALNF_SELECIONADO.AsString = 'S') then
      begin
        vQtdeSel := vQtdeSel + 1;

        if (DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCALNFE_CAMINHO_XML.AsString = EmptyStr) then
        begin
          if (DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCALNFE_XML.AsString <> EmptyStr) then
            DMNotaFiscalEmitida115.ACBrNFeNota.NotasFiscais.LoadFromString(DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCALNFE_XML.AsString)
          else
            DMNotaFiscalEmitida115.ACBrNFeNota.NotasFiscais.LoadFromFile(TGlobal.GetInstance.EmpnCaminhoLOG + DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCALNFE_CAMINHO_XML.AsString)
        end;

        DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.Next;
      end;

      if (vQtdeSel = 0) then
      begin
        if (DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCALNF_MODELO.AsString <> '65') then
          vMensagemErro := 'Nenhuma Nota Fiscal foi selecionado para imprimir - VERIFIQUE!'
        else
          vMensagemErro := 'Nenhuma NFC-e foi selecionado para imprimir - VERIFIQUE!';
      end;

      if (vMensagemErro <> EmptyStr) then
        MessageDlg(vMensagemErro, mtWarning, [mbOk], 0);
    end;
  finally
    if (vRegistro > 0) then
      DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.Locate('NF_ID', vRegistro);
    DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.EnableControls;
    DMNotaFiscalEmitida115.ACBrNFeNota.NotasFiscais.Clear;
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
    Query.Transaction := DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida;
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
    DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.First;
    while not(DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.Eof) do
    begin
      if (DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNCM_STATUS.AsString <> 'A') then
      begin
        vProduto := UClassProduto.RetornarDadosProduto(DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_PRODUTO.AsInteger);

        if (vProduto.PrdNCMStatus = 'A') then
        begin
          DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.Edit;
            DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_NCM.AsString := vProduto.PrdNCM;
          DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.Post;
          Result := True;
        end;
      end;
      DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.Next;
    end;
  finally
    FreeAndNil(vProduto);
  end;
end;

function AtualizarNCMGeral(): Boolean;
var
  Query, QueryEdit: TFDQuery;
  vProduto: TProduto;
  vHintNFe: THintWindow;
  vCsosn, vCfop: string;
begin
  //Busco o código do produto
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida;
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
//    Query.SQL.Add('   and                                                        ');
//    Query.SQL.Add('      (tb_ncm.ncm_status = ''I'')                             ');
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

          vProduto := UClassProduto.RetornarDadosProduto(Query.FieldByName('nfi_produto').AsInteger);

          if (TGlobal.GetInstance.EmpCrt = 1) then
          begin
            if (vProduto.PrdProdTributo.PrdtIcmsCsosn = '500') then
            begin
              vCsosn := '500';
              vCfop := '5405';
            end
            else
            begin
              vCsosn := '102';
              vCfop := '5102';
            end;
          end;

          try
            QueryEdit := TFDQuery.Create(nil);
            QueryEdit.Connection := DMBase.fdconBase;
            QueryEdit.Transaction := DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida;
            QueryEdit.Close;
            QueryEdit.SQL.Clear;
            QueryEdit.SQL.Add(' update TB_NOTA_FISCAL_ITEM               ');
            QueryEdit.SQL.Add(' set NFI_NCM = :NFI_NCM,                  ');
            QueryEdit.SQL.Add('     NFI_CEST = :NFI_CEST                 ');

            if (TGlobal.GetInstance.EmpCrt = 1) then
            begin
              QueryEdit.SQL.Add('    ,NFI_ICMS_CSOSN = :NFI_ICMS_CSOSN,    ');
              QueryEdit.SQL.Add('     NFI_ICMS_BC = 0,                     ');
              QueryEdit.SQL.Add('     NFI_ICMS_VALOR = 0,                  ');
              QueryEdit.SQL.Add('     NFI_ICMS_ALIQ = 0,                   ');
              QueryEdit.SQL.Add('     NFI_CFOP = :NFI_CFOP                 ');
              QueryEdit.ParamByName('NFI_ICMS_CSOSN').AsString  := vCsosn;
              QueryEdit.ParamByName('NFI_CFOP').AsString  := vCfop;
            end;

            QueryEdit.SQL.Add(' where (NFI_EMPRESA = :NFI_EMPRESA) and   ');
            QueryEdit.SQL.Add('       (NFI_NOTA_FISCAL  = :NFI_NOTA) and ');
            QueryEdit.SQL.Add('       (NFI_SEQUENCIA = :NFI_SEQUENCIA)   ');
            QueryEdit.ParamByName('NFI_EMPRESA').AsInteger  := TGlobal.GetInstance.EmpId;
            QueryEdit.ParamByName('NFI_NOTA').AsInteger  := Query.FieldByName('nfi_nota_fiscal').AsInteger;
            QueryEdit.ParamByName('NFI_SEQUENCIA').AsInteger  := Query.FieldByName('nfi_sequencia').AsInteger;
            QueryEdit.ParamByName('NFI_NCM').AsString  := vProduto.PrdNCM;
            QueryEdit.ParamByName('NFI_CEST').AsString  := vProduto.PrdProdTributo.PrdtCest;
            QueryEdit.ExecSQL;
          finally
            FreeAndNil(QueryEdit);
          end;

          Result := True;

        finally
          FreeAndNil(vHintNFe);
        end;

        Query.Next;
      end;
    end;
    Query.Close;

    if (TGlobal.GetInstance.EmpCrt = 1) then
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
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.Close;
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.ParamByName('nf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.ParamByName('nf_dt_emissao').AsDate := getDate;
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.Open();
end;

procedure FecharQueryListaXMLContador;
begin
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL.Close;
  if (DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida.Active) then
    DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida.Commit;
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
    Query.Transaction := DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida;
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
  UClassNotaFiscalEmitida115.RateiaDescontoItemNFCe(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ID.AsInteger, 0);
  UClassNotaFiscalEmitida115.RateiaAcrescimoItemNFCe(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ID.AsInteger, 0);
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.Refresh;
  UClassNotaFiscalEmitida115.CalcularValorNotaFiscal('I');

  if (pAcresDesc = 'A') then
  begin
    UClassNotaFiscalEmitida115.CalcularAcrescimoTotalNFCe(pIndicador, pValor);
  end
  else
  if (pAcresDesc = 'D') then
  begin
    if (pIndicador = '%') then
      vValor := TGlobal.GetInstance.Arredondar((UClassNotaFiscalEmitida115.RetornarValorAplicarDescNFCe(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ID.AsInteger) * pValor / 100), 2)
    else
      vValor := TGlobal.GetInstance.Arredondar(pValor, 2);

    UClassNotaFiscalEmitida115.CalcularDescontoTotalNFCe(pIndicador, pValor);
  end;

  UClassNotaFiscalEmitida115.CalcularValorNotaFiscal('I');
end;

procedure IncluirRecebimentosNFCe(pEspecie, pFormaNFCe, pFormaPgto: string; pValor, pValorDcto: Currency);
begin
  UClassNotaFiscalEmitida115.AbrirQueryListaRecebidosNFCe(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ID.AsInteger);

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
    DMNFCe.fdqryLISTA_NOTA_NFCE_PGNFPG_NOTA_FISCAL.AsInteger      := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
    DMNFCe.fdqryLISTA_NOTA_NFCE_PGNFPG_SEQ_PGTO.AsInteger         := UClassNotaFiscalEmitida115.ProximaOrdemPgtoNFCe(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ID.AsInteger);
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
    Query.Transaction := DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida;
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
  if (DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.Active) then
  begin
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_BC_ICMS.asFloat := 0.0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_ICMS.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_ICMS_DESON.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_BC_ST.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_ST.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_TOTAL_PRODUTOS.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_BC_IPI.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_IPI.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_BC_II.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_II.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_PIS.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_COFINS.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_TOTAL_DESC.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_TOTAL_ACREC.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_SEGURO.AsCurrency := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_FRETE.AsCurrency  := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_TOTAL_NOTA.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_PESO_BRUTO.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_PESO_LIQUIDO.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_METRAGEM_CUBICA.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_CRED_ICMS.AsFloat := 0;

    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_FCP.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_FCP_ICMS.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_FCP_ST.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_FCP_ST_RET.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_ICMS_UF_ORIGEM.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_ICMS_UF_DEST.AsFloat := 0;

    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_DESC_RAT.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_ACRES_RAT.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_TOTAL_DESCONTO.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_TOTAL_ACRESC.AsFloat := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_NR_ITENS.AsInteger := 0;
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VOLUMES.AsInteger := 0;

    registro := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.GetBookmark;
    DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.DisableControls;
    try
      DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.First;
      while not(DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.Eof) do
      begin
        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_BC_ICMS.AsFloat := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_BC_ICMS.AsFloat +
                                                  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_BC.AsFloat;

        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_ICMS.AsFloat := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_ICMS.AsFloat +
                                                  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_VALOR.AsFloat;

        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_ICMS_DESON.AsFloat := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_ICMS_DESON.AsFloat +
                                                  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_DESON_VALOR.AsFloat;

        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_FCP.AsFloat := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_FCP.AsFloat +
                                                  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_VALOR.AsFloat;

        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_ICMS_UF_ORIGEM.AsFloat := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_ICMS_UF_ORIGEM.AsFloat +
                                                  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_UF_ORIGEM.AsFloat;

        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_ICMS_UF_DEST.AsFloat := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_ICMS_UF_DEST.AsFloat +
                                                  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_UF_DEST.AsFloat;

        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_BC_ST.AsFloat := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_BC_ST.AsFloat +
                                                  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ST_BC.AsFloat;

        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_ST.AsFloat := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_ST.AsFloat +
                                                  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ST_VALOR.AsFloat;

        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_TOTAL_PRODUTOS.AsFloat := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_TOTAL_PRODUTOS.AsFloat +
                                                  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_SUB_TOTAL.AsFloat;

        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_FCP_ICMS.AsFloat := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_FCP_ICMS.AsFloat +
                                                  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_ICMS_VALOR.AsFloat;

        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_FCP_ST.AsFloat := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_FCP_ST.AsFloat +
                                                  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_ST_VALOR.AsFloat;

        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_FCP_ST_RET.AsFloat := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_FCP_ST_RET.AsFloat +
                                                  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_VALOR.AsFloat;

        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_BC_IPI.AsFloat := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_BC_IPI.AsFloat +
                                                  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_IPI_BC.AsFloat;

        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_IPI.AsFloat := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_IPI.AsFloat +
                                                  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_IPI_VALOR.AsFloat;

        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_PIS.AsFloat := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_PIS.AsFloat +
                                                  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_PIS_VALOR.AsFloat;

        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_BC_II.AsFloat := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_BC_II.AsFloat +
                                                  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_BC_II.AsFloat;

        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_II.AsFloat := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_II.AsFloat +
                                                  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_II.AsFloat;

        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_COFINS.AsFloat := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_COFINS.AsFloat +
                                                  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_CONFINS_VALOR.AsFloat;

//        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_TOTAL_DESC.AsFloat := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_TOTAL_DESC.AsFloat +
//                                                  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_DESCONTO.AsFloat;
//
//        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_TOTAL_ACREC.AsFloat := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_TOTAL_ACREC.AsFloat
//                                                   + DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_DESPESAS.AsFloat;

        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_DESC_RAT.AsFloat := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_DESC_RAT.AsFloat
                                                      + DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_DESCONTO_RATEADO.AsFloat;

        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_TOTAL_DESC.AsFloat := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_TOTAL_DESC.AsFloat
                                                      + (DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_DESCONTO_RATEADO.AsFloat
                                                      + DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_DESCONTO.AsFloat);

        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_ACRES_RAT.AsFloat := (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_ACRES_RAT.AsFloat
                                                        + DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_DESPESAS_RATEADO.AsFloat);

        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_TOTAL_ACREC.AsFloat := TGlobal.GetInstance.Arredondar(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_TOTAL_ACREC.AsFloat
                                                      + (DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_DESPESAS_RATEADO.AsFloat
                                                      + DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_DESPESAS.AsFloat), 2);

        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_SEGURO.AsCurrency := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_SEGURO.AsCurrency
                                                   + DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_SEGURO.AsCurrency;

        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_FRETE.AsCurrency := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_FRETE.AsCurrency
                                                   + DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_FRETE.AsCurrency;

        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_TOTAL_NOTA.AsFloat := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_TOTAL_NOTA.AsFloat +
                                                  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_TOTAL.AsFloat;

        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_CRED_ICMS.AsFloat := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_CRED_ICMS.AsFloat +
                                                  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_CRED_VALOR.AsFloat;

        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_PESO_BRUTO.AsFloat := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_PESO_BRUTO.AsFloat +
                                                  (DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_PESO_BRUTO.AsFloat * DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_QUANTIDADE.AsFloat);

        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_PESO_LIQUIDO.AsFloat := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_PESO_LIQUIDO.AsFloat +
                                                  (DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_PESO_LIQUIDO.AsFloat * DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_QUANTIDADE.AsFloat);

        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_METRAGEM_CUBICA.AsFloat := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_METRAGEM_CUBICA.AsFloat +
                                                  (DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_METRAGEM_CUBICA.AsFloat * DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_QUANTIDADE.AsFloat);

        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_NR_ITENS.AsInteger := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_NR_ITENS.AsInteger + 1;

        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VOLUMES.AsInteger := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VOLUMES.AsInteger + 1;

        DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.Next;
      end;
    finally
      if (Registro <> nil) and (DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.RecordCount > 0) then
      begin
        DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.GotoBookmark(Registro);
        DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.FreeBookmark(Registro);
      end;
      DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.EnableControls;
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_TOTAL_NOTA.AsFloat := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_TOTAL_NOTA.AsFloat;
    end;
  end;

  // Financeiro
  DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_TOTAL_RECEBIDO.AsFloat := 0;

  // Cheques Recebidos
  if (DMNotaFiscalEmitida115.fdqryLISTA_CHEQUE_RECEBIDO.Active) then
  begin
    registro := DMNotaFiscalEmitida115.fdqryLISTA_CHEQUE_RECEBIDO.GetBookmark;
    DMNotaFiscalEmitida115.fdqryLISTA_CHEQUE_RECEBIDO.DisableControls;
    DMNotaFiscalEmitida115.fdqryLISTA_CHEQUE_RECEBIDO.First;
    while not(DMNotaFiscalEmitida115.fdqryLISTA_CHEQUE_RECEBIDO.Eof) do
    begin
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_RECEBIDO_CHEQUE.AsFloat := (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_RECEBIDO_CHEQUE.AsFloat
                                                              + DMNotaFiscalEmitida115.fdqryLISTA_CHEQUE_RECEBIDOCHR_VALOR_CHEQUE.AsFloat);

      DMNotaFiscalEmitida115.fdqryLISTA_CHEQUE_RECEBIDO.Next;
    end;
    DMNotaFiscalEmitida115.fdqryLISTA_CHEQUE_RECEBIDO.EnableControls;
    if (Registro <> nil) and (DMNotaFiscalEmitida115.fdqryLISTA_CHEQUE_RECEBIDO.RecordCount > 0) then
    begin
      DMNotaFiscalEmitida115.fdqryLISTA_CHEQUE_RECEBIDO.GotoBookmark(Registro);
      DMNotaFiscalEmitida115.fdqryLISTA_CHEQUE_RECEBIDO.FreeBookmark(Registro);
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
      DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_TOTAL_RECEBIDO.AsFloat := (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_TOTAL_RECEBIDO.AsFloat +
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
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_TOTAL_RECEBIDO.AsFloat := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_TOTAL_RECEBIDO.AsFloat;
    // Valor a Receber à Prazo
    DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_FALTA.AsFloat := (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_TOTAL_NOTA.AsFloat
                                                                    - DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_TOTAL_RECEBIDO.AsFloat);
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
  vValorTotal := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsCurrency -
                 DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_RECEBER_APRAZO.AsCurrency;

  vValorcomissao := TGlobal.GetInstance.Arredondar(((vValorTotal * pPercComissao) / 100), 2);
  if not(vValorTotal > 0) then
    Exit;
  objRecebimento := TRecebimento.Create;
  try
    objRecebimento.RecTipo          := 'DP';
    objRecebimento.RecStatus        := 'AB';
    objRecebimento.RecCliente       := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger;
    objRecebimento.RecDtEmissao     := getDate;
    objRecebimento.RecDtVencimento  := getDate; // Verificar Vencimento
    objRecebimento.RecDtLancamento  := getNow();
    objRecebimento.RecDocumento     := 'N' + DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ID.AsString + '-E';
    objRecebimento.RecValor         := vValorTotal;
    objRecebimento.RecPercComissao  := pPercComissao;
    objRecebimento.RecValorComissao := vValorComissao;
    objRecebimento.RecVendedor      := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VENDEDOR.AsInteger;
    objRecebimento.RecAberto        := 'S';
    objRecebimento.RecUsuario       := TGlobal.GetInstance.UsuId;
    objRecebimento.RecOrigem        := 'NF.EMIT';
    objRecebimento.RecIdOrigem      := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
    objRecebimento.RecObservacao    := 'INCLUSÃO DO RECEBIMENTO PELA NFC-E NUMERO: ' + DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ID.AsString;
    objRecebimento.RecSistema       := 'S';
    objRecebimento.RecPagoCartao    := 'N';
    objRecebimento.RecVendedor      := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VENDEDOR.AsInteger;
    UClassRecebimento.IncluirRecebimento(objRecebimento, DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida);
  finally
    FreeAndNil(objRecebimento);
  end;

  DMNFCe.fdqryLISTA_NOTA_NFCE_PG.DisableControls;
  Query := TFDQuery.Create(nil);
  try
    // Buscar ID do Recebimento que será baixado
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida;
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
    Query.ParamByName('rec_id_origem').AsInteger := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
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
          objRecebimentoItem.RitOrigemNumero    := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
          objRecebimentoItem.RitUsuario         := TGlobal.GetInstance.UsuId;
          objRecebimentoItem.RitEspecieMoeda    := vEspecieMoeda;
          UClassRecebimento.LancarBaixaRecebimento(objRecebimentoItem, DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida);
        end
        else
          raise Exception.Create('Erro ao lançar Entrada do Recebimento.');
      finally
        FreeAndNil(objRecebimentoItem);
      end;
      DMNFCe.fdqryLISTA_NOTA_NFCE_PG.Next;
    end;

    //Se existir valor de troco lnça negativo como Dinheiro
    if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_TROCO.AsCurrency > 0) then
    begin
      objRecebimentoItem := TRecebimentoItem.Create;
      try
        objRecebimentoItem.RitRecebimento     := Query.FieldByName('rec_id').AsInteger;
        objRecebimentoItem.RitAcao            := 'RC';
        objRecebimentoItem.RitDtAcao          := getDate;
        objRecebimentoItem.RitValor           := (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_TROCO.AsCurrency * -1);
        objRecebimentoItem.RitHistorico       := 'LANCAMENTO DE TROCO EM DINHEIRO';
        objRecebimentoItem.RitDtLancamento    := getNow;
        objRecebimentoItem.RitOrigemMovimento := 'NF.EMIT';
        objRecebimentoItem.RitOrigemNumero    := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
        objRecebimentoItem.RitUsuario         := TGlobal.GetInstance.UsuId;
        objRecebimentoItem.RitEspecieMoeda    := 'DN';
        UClassRecebimento.LancarBaixaRecebimento(objRecebimentoItem, DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida);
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
                                               DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ID.AsInteger,
                                               DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida);

  if (DMNFCe.fdqryLISTA_NOTA_NFCE_PG.Active) then
    DMNFCe.fdqryLISTA_NOTA_NFCE_PG.Refresh;

//  DMOrcamento.fdqryTB_ORCAMENTOORC_NR_PARCELAS.Clear;
  DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_RECEBER_APRAZO.Clear;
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
      objRecebimento.RecCliente       := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger;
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
      objRecebimento.RecDocumento     := 'N' + DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ID.AsString+ '-' + IntToStr(vParcela);
      objRecebimento.RecValor         :=  vValorParcela;
      objRecebimento.RecPercComissao  :=  pPercComissao;
      objRecebimento.RecValorComissao :=  vValorComissao;
      objRecebimento.RecVendedor      :=  DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VENDEDOR.AsInteger;
      objRecebimento.RecAberto        := 'S';
      objRecebimento.RecUsuario       :=  TGlobal.GetInstance.UsuId;
      objRecebimento.RecOrigem        := 'NF.EMIT';
      objRecebimento.RecIdOrigem      := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
      objRecebimento.RecObservacao    := 'INCLUSÃO DO RECEBIMENTO PELA NFC-E NUMERO: ' + DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ID.AsString;
      objRecebimento.RecSistema       := 'S';
      objRecebimento.RecPagoCartao    := 'N';
      objRecebimento.RecVendedor      := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VENDEDOR.AsInteger;
//      objRecebimento.RecObservacao    := Trim(Copy(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_OBSERVACAO.AsString, 1 ,80));
      objCliente := UClassCliente.RetornarDadosCliente(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger);
      try
        objRecebimento.RecDiasCarencia    := objCliente.CliDiasCarencia;
      finally
        FreeAndNil(objCliente);
      end;
      UClassRecebimento.IncluirRecebimento(objRecebimento, DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida);
    finally
      FreeAndNil(objRecebimento);
    end;
  end;
//  DMOrcamento.fdqryTB_ORCAMENTOORC_NR_PARCELAS.AsInteger := pNrParcelas;
  DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_RECEBER_APRAZO.AsCurrency := vValorTotalParcelado;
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
      objRecebimento.RecCliente       := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger;
      objRecebimento.RecDtEmissao     := getDate;
      objRecebimento.RecDtVencimento  := getDate + (pIntDias * vParcela);
      objRecebimento.RecDtLancamento  := getNow();
      objRecebimento.RecDocumento     := 'N' + DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ID.AsString+ '-' + IntToStr(vParcela);
      objRecebimento.RecValor         :=  vValorParcela;
      objRecebimento.RecPercComissao  :=  pPercComissao;
      objRecebimento.RecValorComissao :=  vValorComissao;
      objRecebimento.RecVendedor      :=  DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VENDEDOR.AsInteger;
      objRecebimento.RecAberto        := 'S';
      objRecebimento.RecUsuario       :=  TGlobal.GetInstance.UsuId;
      objRecebimento.RecOrigem        := 'NF.EMIT';
      objRecebimento.RecIdOrigem      := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
      objRecebimento.RecObservacao    := 'INCLUSÃO DO RECEBIMENTO PELA NFC-E NUMERO: ' + DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ID.AsString;
      objRecebimento.RecSistema       := 'S';
      objRecebimento.RecPagoCartao    := 'S';
      objRecebimento.RecVendedor      := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VENDEDOR.AsInteger;
      UClassRecebimento.IncluirRecebimento(objRecebimento, DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida);
    finally
      FreeAndNil(objRecebimento);
    end;
  end;
//  DMOrcamento.fdqryTB_ORCAMENTOORC_NR_PARCELAS.AsInteger := pNrParcelas;
  DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_RECEBER_APRAZO.AsCurrency := vValorTotalParcelado;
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
  UClassNotaFiscalEmitida115.ExcluirRecebimentosNFCe(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ID.AsInteger);

  UClassChequeRecebido.ExcluirChequesGerados('NF.EMIT',
                                             DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ID.AsInteger,
                                             DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida);

  UClassNotaFiscalEmitida115.AbrirQueryListaRecebidosNFCe(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ID.AsInteger);

  //  UclassOrcamento.MudarStatusOrcamento('D');

  DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_RECEBER_APRAZO.AsCurrency := 0;

  UClassNotaFiscalEmitida115.CalcularValorNotaFiscal('I');
end;

procedure ExcluirRecebimentosNFCe(pNFCe: Integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida;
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

    if (DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida.Active) then
      DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida.Commit;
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
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('    (case :Tabela_preco when ''A'' then Cast(Round((tb_produto.prd_preco_venda + (tb_produto.prd_preco_venda * (Cast(:Tabela_Valor as Numeric(15,2)) / 100))), 2) as Numeric(15,2)) ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('                        when ''D'' then Cast(Round((tb_produto.prd_preco_venda - (tb_produto.prd_preco_venda * (Cast(:Tabela_Valor as Numeric(15,2)) / 100))), 2) as Numeric(15,2)) ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('                        else Cast(tb_produto.prd_preco_venda as Numeric(15,2))                                                                                                      ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('    end) as prd_preco_venda,                                                                                                                                                        ');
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

  vObjTabelaPreco := UClassTabelaPreco.RetornaDadosTabelaPreco(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_TABELA_PRECO.AsInteger);

  try

    if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_TABELA_PRECO.AsInteger > 0) then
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
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('    (case :Tabela_preco when ''A'' then Cast(Round((tb_produto.prd_preco_venda + (tb_produto.prd_preco_venda * (Cast(:Tabela_Valor as Numeric(15,2)) / 100))), 2) as Numeric(15,2)) ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('                        when ''D'' then Cast(Round((tb_produto.prd_preco_venda - (tb_produto.prd_preco_venda * (Cast(:Tabela_Valor as Numeric(15,2)) / 100))), 2) as Numeric(15,2)) ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('                        else Cast(tb_produto.prd_preco_venda as Numeric(15,2))                                                                                                      ');
  DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Add('    end) as prd_preco_venda,                                                                                                                                                        ');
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

  vObjTabelaPreco := UClassTabelaPreco.RetornaDadosTabelaPreco(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_TABELA_PRECO.AsInteger);

  try

    if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_TABELA_PRECO.AsInteger > 0) then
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
    Query.Transaction := DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida;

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
    Query.ParamByName('NFI_NOTA_FISCAL').AsInteger := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
    Query.ParamByName('NFI_SEQUENCIA').AsInteger := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_SEQUENCIA.AsInteger;

    if (pIndicador = '%') then
      Query.ParamByName('valor').AsCurrency := ((DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_SUB_TOTAL.AsCurrency * pValor) / 100)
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
  if (DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida.Active) then
    DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida.CommitRetaining;
end;

procedure FiltrarQueryCancelarItemNFCe(pValor: String);
var
  SqlPadrao: String;
begin
  DMNotaFiscalEmitida115.fdqryPESQUISA_NFCE_ITEM.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMNotaFiscalEmitida115.fdqryPESQUISA_NFCE_ITEM);
  DMNotaFiscalEmitida115.fdqryPESQUISA_NFCE_ITEM.SQL.Clear;
  DMNotaFiscalEmitida115.fdqryPESQUISA_NFCE_ITEM.SQL.Add(SqlPadrao);
  DMNotaFiscalEmitida115.fdqryPESQUISA_NFCE_ITEM.SQL.Add(' where                                                               ');
  DMNotaFiscalEmitida115.fdqryPESQUISA_NFCE_ITEM.SQL.Add('    (tb_nota_fiscal_item.nfi_empresa = :nfi_empresa)                 ');
  DMNotaFiscalEmitida115.fdqryPESQUISA_NFCE_ITEM.SQL.Add('  and                                                                ');
  DMNotaFiscalEmitida115.fdqryPESQUISA_NFCE_ITEM.SQL.Add('    (tb_nota_fiscal_item.nfi_nota_fiscal = :nfi_nota_fiscal)         ');
  DMNotaFiscalEmitida115.fdqryPESQUISA_NFCE_ITEM.SQL.Add('  and                                                                ');
  DMNotaFiscalEmitida115.fdqryPESQUISA_NFCE_ITEM.SQL.Add('    (tb_nota_fiscal_item.nfi_produto_digitado like :nfi_produto)     ');

  DMNotaFiscalEmitida115.fdqryPESQUISA_NFCE_ITEM.SQL.Add(' order by tb_nota_fiscal_item.nfi_sequencia desc                     ');

  DMNotaFiscalEmitida115.fdqryPESQUISA_NFCE_ITEM.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sql.txt');

  DMNotaFiscalEmitida115.fdqryPESQUISA_NFCE_ITEM.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaFiscalEmitida115.fdqryPESQUISA_NFCE_ITEM.ParamByName('nfi_nota_fiscal').AsInteger := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
  DMNotaFiscalEmitida115.fdqryPESQUISA_NFCE_ITEM.ParamByName('nfi_produto').AsString := pValor;
  DMNotaFiscalEmitida115.fdqryPESQUISA_NFCE_ITEM.Open();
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
    Query.Transaction := DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida;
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
  //UClassNotaFiscalEmitida115.ExcluirNotaFiscalItem(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ID.AsInteger);
  //   Abrir Query Nota Fiscal Item
  pAbertura.pInteger01 := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
  pAbertura.pInteger02 := 0;

  // Abrir Query e percorrer importando os itens
   Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida;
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
        if (Query.FieldByName('prdt_icms_csosn').AsString = EmptyStr) and (tglobal.GetInstance.EmpCrt = 1) then
          raise Exception.Create('Produto: ' + Query.FieldByName('orci_produto').AsString + ' - ' + Query.FieldByName('prd_descricao').AsString + sLineBreak +
                                 'não possui CSOSN cadastrada.');

        // Inserir Nota Fiscal Item
        UClassNotaFiscalEmitida115.IniciarCadastroItem('I', pAbertura);
        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO.AsInteger         := Query.FieldByName('orci_produto').AsInteger;
        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_DESCRICAO.AsString        := Query.FieldByName('prd_descricao').AsString;
        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_QUANTIDADE.AsFloat        := Query.FieldByName('orci_quantidade').AsFloat;
        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_UNITARIO.AsFloat    := (Query.FieldByName('orci_sub_total').AsFloat / Query.FieldByName('orci_quantidade').AsFloat);
        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_FATOR_CONVERSAO.AsString  := Query.FieldByName('orci_fator_conversao').AsString;
        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_CONVERSAO.AsFloat    := Query.FieldByName('orci_qtde_conversao').AsFloat;
        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_STATUS.AsString           := Query.FieldByName('orci_status').AsString;
        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO_DIGITADO.AsString := Query.FieldByName('orci_produto_digitado').AsString;

        // Apenas desconto rateado
        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESCONTO.AsFloat    := Query.FieldByName('orci_valor_desconto').AsFloat +
                                                                                     Query.FieldByName('orci_desconto_rateado').AsFloat;

        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESPESAS.AsFloat    := Query.FieldByName('orci_valor_acrescimo').AsFloat +
                                                                                     Query.FieldByName('orci_acrescimo_rateado').AsFloat;

        if (Query.FieldByName('orci_unidade').AsString <> EmptyStr) then
          DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_UNIDADE.AsString        := Query.FieldByName('orci_unidade').AsString;

        DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_TIPO_PRODUTO.AsString     := Query.FieldByName('prdt_tipo_produto').AsString;

        if (Query.FieldByName('prd_ncm').AsString <> EmptyStr) then
          DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_NCM.AsString           := Query.FieldByName('prd_ncm').AsString;

        vProduto := UClassProduto.RetornarDadosProduto(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO.AsInteger);
        try
          // Tributação Produto
          UClassNotaFiscalEmitida115.CarregarTributacao('I', vProduto);
        finally
          FreeAndNil(vProduto);
        end;

        UClassNotaFiscalEmitida115.CalcularValorNotaFiscalItem('I');

        UClassNotaFiscalEmitida115.FinalizarCadastroItem('CON', 'I');

        Query.Next;
      end;
    except
      on E : Exception do
      begin
        raise Exception.Create('Erro ao carregar Tributação produto: ' + DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO.AsString + sLineBreak + e.Message);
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
    Query.Transaction := DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida;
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
    UClassNotaFiscalEmitida115.AlterarStatusPreVenda(pIdPreVenda,
                                                  'I',
                                                  DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida);

    if (DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida.Active) then
      DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida.CommitRetaining;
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
    if (DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida.Active) then
      DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida.CommitRetaining;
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
    Query.Transaction := DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida;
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
        UClassNotaFiscalEmitida115.AlterarStatusPreVenda(Query.FieldByName('nfc_orcamento').AsInteger,
                                                      Query.FieldByName('nfc_status_anterior').AsString,
                                                      DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida);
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
    QueryRateio.Transaction := DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida;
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
    if (DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida.Active) then
      DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida.CommitRetaining;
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
    QueryRateio.Transaction := DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida;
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
    if (DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida.Active) then
      DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida.CommitRetaining;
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
      Query.Transaction := DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida;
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
      Query.ParamByName('nfi_nota_fiscal').AsInteger := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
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
     vPorcentagem := ((pValor * 100) / (UClassNotaFiscalEmitida115.RetornarValorAplicarDescNFCe(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ID.AsInteger)));
     vValorDesconto := pValor;
  end
  else
  if (pTipo = '%') then
  begin
    vPorcentagem := pValor;
    // Calcular Valor de desconto = Valor Total do orçamento - Desconto dos itens - Valor que deve ser gravado
    vValorDesconto := TGlobal.GetInstance.Arredondar(((UClassNotaFiscalEmitida115.RetornarValorAplicarDescNFCe(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ID.AsInteger)) * pValor) / 100, 2);
  end
  else
  if (pTipo = 'T') then
  begin
    // Calcular Valor de desconto = Valor Total do orçamento - Desconto dos itens - Valor que deve ser gravado
    vValorDesconto := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsCurrency  - pValor;
    // Encontrar porcentagem equivalente ao valor de desconto informado
    // pValor       esta para  PorcentagemDescnonto  assim como
    // TotalOrçamento  esta para  100%
     vPorcentagem := ((vValorDesconto * 100) / (UClassNotaFiscalEmitida115.RetornarValorAplicarDescNFCe(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ID.AsInteger)));
  end;

  // Calcular Total Orçamento
  UClassNotaFiscalEmitida115.RateiaDescontoItemNFCe(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ID.AsInteger, vPorcentagem);
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.Refresh;
  UClassNotaFiscalEmitida115.CalcularValorNotaFiscal('I');

  vValorDiferencaDesconto := 0;
  // Se desconto em valor e não deu o valor esperado calcula a diferença e coloca no item de maior valor
  if (pTipo = '$') or (pTipo = '%') then
  begin
    // Diferenca é Desconto Desejável do Desconto total que foi calculado pelo sistema
    vValorDiferencaDesconto := (vValorDesconto - DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_DESC_RAT.AsCurrency);
  end;
  // Se a diferença for maior que zero soma no desconto do maior item
  if (vValorDiferencaDesconto <> 0) then
  begin
    AplicarDiferencaDesconto(vValorDiferencaDesconto);
    DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.Refresh;
    UClassNotaFiscalEmitida115.CalcularValorNotaFiscal('I');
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
      Query.Transaction := DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida;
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
      Query.ParamByName('nfi_nota_fiscal').AsInteger := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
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
     vPorcentagem := ((pValor * 100) / (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsCurrency));
     vValorAcrescimo := pValor;
  end
  else
  if (pTipo = '%') then
  begin
    vPorcentagem := pValor;
    vValorAcrescimo := (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsCurrency * vPorcentagem / 100);
  end
  else
  if (pTipo = 'T') then
  begin
    vValorAcrescimo := pValor - DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsCurrency;
    vPorcentagem := ((vValorAcrescimo * 100) / DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsCurrency);
  end;
  // Calcular Total Orçamento
  UClassNotaFiscalEmitida115.RateiaAcrescimoItemNFCe(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ID.AsInteger, vPorcentagem);
  DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.Refresh;
  UClassNotaFiscalEmitida115.CalcularValorNotaFiscal('I');

  vValorDiferenca := 0;
  // Se desconto em valor e não deu o valor esperado calcula a diferença e coloca no item de maior valor
  if (pTipo = '$') or (pTipo = '%') then
  begin
    // Diferenca é Desconto Desejável do Desconto total que foi calculado pelo sistema
    vValorDiferenca := (vValorAcrescimo - DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALFC_VALOR_ACRES_RAT.AsCurrency);
  end;
  // Se a diferença for maior que zero soma no desconto do maior item
  if (vValorDiferenca <> 0) then
  begin
    AplicarDiferencaAcrescimo(vValorDiferenca);
    DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEM.Refresh;
    UClassNotaFiscalEmitida115.CalcularValorNotaFiscal('I');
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
  UClassNotaFiscalEmitida115.ConfigurarComponenteNFE('NFCE');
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
      UClassNotaFiscalEmitida115.IniciarCadastro('NFE', AberturaNF);
      try
        // Enviar Email
        UClassNotaFiscalEmitida115.EnviarEmailNFCe(vDestinatario);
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
      UClassNotaFiscalEmitida115.FinalizarCadastro('CON', 'NFE');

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
  DMNotaFiscalEmitida115.ACBrNFeNota.NotasFiscais.Clear;
  CarregarComponenteNFe();
  CC := TstringList.Create;
  vAnexos := TstringList.Create;
  vMensagem := TstringList.Create;
  try
    try
      vMensagem.Add('Segue em anexo XML e PDF da Nota Fiscal de Consumidor Eletrônica (NFC-e) emitida pela empresa: ' + TGlobal.GetInstance.EmpRazao_social);
      vMensagem.Add('Série: ' + DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_SERIE.AsString);
      vMensagem.Add('Número: ' + DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_NUMERO.AsString);

      ConfigurarEnvioEmail;

      DMNotaFiscalEmitida115.ACBrNFeNota.NotasFiscais.Items[0].EnviarEmail(pDestinatario
                                               , 'Nota Fiscal de Consumidor Eletrônica (NFC-e) emitida pela empresa ' + TGlobal.GetInstance.EmpRazao_social
                                               , vMensagem
                                               , True //Enviar PDF junto
                                               , CC //Lista com emails que serão enviado cópias - TStrings
                                               , nil ); // Auto TLS

      // Atualizar Status NF
      if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_STATUS.AsString = 'T') then
        UClassNotaFiscalEmitida115.AtualizarStatusNotaFiscal('E');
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
    Query.Transaction := DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida;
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
      UClassNotaFiscalEmitida115.MovimentarCaixa(pEspecieMoeda,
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
    UClassMovimentoCaixa.IncluirMovimentacaoCaixa(ObjMovCaixa, DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida);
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
    Query.Transaction := DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida;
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
procedure AbrirQuerySelecionarXMLContador(pModelo, pSerie: Integer; pDataInicial, pDataFinal: TDate);
var
  vSqlPadrao: string;
begin
  DMNotaFiscalEmitida115.fdqryLISTA_XML_CONTADOR.Close;
  vSqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMNotaFiscalEmitida115.fdqryLISTA_XML_CONTADOR);
  DMNotaFiscalEmitida115.fdqryLISTA_XML_CONTADOR.SQL.Clear;
  DMNotaFiscalEmitida115.fdqryLISTA_XML_CONTADOR.SQL.Add(vSqlPadrao);
  DMNotaFiscalEmitida115.fdqryLISTA_XML_CONTADOR.SQL.Add('where (tb_nota_fiscal.nf_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');
  DMNotaFiscalEmitida115.fdqryLISTA_XML_CONTADOR.SQL.Add(' and ((tb_nota_fiscal.nf_status = ''T'') or (tb_nota_fiscal.nf_status = ''E''))' );

  if (pModelo > 0)then
    DMNotaFiscalEmitida115.fdqryLISTA_XML_CONTADOR.SQL.Add(' and (tb_nota_fiscal.nf_modelo = ' + IntToStr(pModelo) + ')');

  if (pSerie > 0)then
    DMNotaFiscalEmitida115.fdqryLISTA_XML_CONTADOR.SQL.Add(' and (tb_nota_fiscal.nf_serie = ' + IntToStr(pSerie) + ')');

  if (pDataFinal > 0)then
    DMNotaFiscalEmitida115.fdqryLISTA_XML_CONTADOR.SQL.Add(' and (tb_nota_fiscal.nf_data_saida between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and '+ TGlobal.GetInstance.DataSQL(pDataFinal) + ' ) ');

  DMNotaFiscalEmitida115.fdqryLISTA_XML_CONTADOR.SQL.Add(' order by tb_nota_fiscal.nf_serie,  tb_nota_fiscal.nf_numero');
  DMNotaFiscalEmitida115.fdqryLISTA_XML_CONTADOR.Open();
end;

procedure SelecionarXMLContador(pSelecao: string; pModelo, pSerie: Integer; pDataInicial, pDataFinal: TDate);
var
  vQuery: TFDQuery;
begin
  vQuery := TFDQuery.Create(nil);
  try
    vQuery.Connection := DMBase.fdconBase;
    vQuery.Transaction := DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida;
    vQuery.Close;
    vQuery.SQL.Clear;
    vQuery.SQL.Add('   update tb_nota_fiscal set                                      ');
    vQuery.SQL.Add('    tb_nota_fiscal.nf_selecionado = ' + QuotedStr(pSelecao) +    '');
    vQuery.SQL.Add('where (tb_nota_fiscal.nf_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');
    vQuery.SQL.Add(' and ((tb_nota_fiscal.nf_status = ''T'') or (tb_nota_fiscal.nf_status = ''E''))' );

    if (pModelo > 0)then
      vQuery.SQL.Add(' and (tb_nota_fiscal.nf_modelo = ' + IntToStr(pModelo) + ')');

    if (pSerie > 0)then
      vQuery.SQL.Add(' and (tb_nota_fiscal.nf_serie = ' + IntToStr(pSerie) + ')');

    if (pDataFinal > 0)then
      vQuery.SQL.Add(' and (tb_nota_fiscal.nf_data_saida between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and '+ TGlobal.GetInstance.DataSQL(pDataFinal) + ' ) ');

    vQuery.ExecSQL;
  finally
    if (DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida.Active) then
      DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida.CommitRetaining;
    vQuery.Close;
    FreeAndNil(vQuery);
  end;
end;

function RetornaTotalXMLContadorSelecionado(pModelo, pSerie: Integer; pDataInicial, pDataFinal: TDate): Integer;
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
    Query.SQL.Add('where (tb_nota_fiscal.nf_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');
    Query.SQL.Add(' and ((tb_nota_fiscal.nf_status = ''T'') or (tb_nota_fiscal.nf_status = ''E''))' );

    if (pModelo > 0)then
      Query.SQL.Add(' and (tb_nota_fiscal.nf_modelo = ' + IntToStr(pModelo) + ')');

    if (pSerie > 0)then
      Query.SQL.Add(' and (tb_nota_fiscal.nf_serie = ' + IntToStr(pSerie) + ')');

    if (pDataFinal > 0)then
      Query.SQL.Add(' and (tb_nota_fiscal.nf_data_saida between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and '+ TGlobal.GetInstance.DataSQL(pDataFinal) + ' ) ');

    Query.Open;
    Result := Query.FieldByName('pQtde').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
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
      Result := Copy(pRetorno, (sPos + 7) , 44)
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
      Result := Copy(pRetorno, (sPos + 7) , 44)
    else
    if (pCampo = '[nRec:') then
      Result := Copy(pRetorno, sPos + 6 , 15)
    else
    if (pCampo = 'NF-e') then
      Result := Copy(pRetorno, (sPos + 6) , 44);
  end;
end;

procedure AlteraValorProdutoNFCeItem(pValor: Currency);
var
  Query: TFDQuery;
  vObjProdutoDes: TProduto;
begin
  Query := TFDQuery.Create(nil);
  try
    vObjProdutoDes := UClassProduto.RetornarDadosProdutoFrenteFiscal(DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_PRODUTO.AsInteger);

    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida;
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

    Query.ParamByName('nfi_nota_fiscal').AsInteger := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
    Query.ParamByName('nfi_sequencia').AsInteger := DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_SEQUENCIA.AsInteger;
    Query.ParamByName('pValor').AsCurrency := pValor;
    Query.ParamByName('pValorTotalItem').AsCurrency := TGlobal.GetInstance.Arredondar(((pValor * DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_QUANTIDADE.AsCurrency)
                                                         - DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_DESCONTO.AsCurrency
                                                         + DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_DESPESAS.AsCurrency), 2);

    Query.ParamByName('pValorSubTotal').AsCurrency  := TGlobal.GetInstance.Arredondar((pValor * DMNotaFiscalEmitida115.fdqryLISTA_NOTA_FISCAL_ITEMNFI_QUANTIDADE.AsCurrency), 2);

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
  vProduto := UClassProduto.RetornarDadosProduto(DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO.AsInteger);
  try
    Result := (vProduto.PrdEstoque - DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_ESTOQUE.AsCurrency);
  finally
    FreeAndNil(vProduto);
  end;
end;

function VerificaSeProdutoPodeserFracionado(pQtde: Currency): Boolean;
var
  vProdFracao, vNFCe: Integer;
begin
  Result := True;

  if (DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ECF.AsInteger > 0) then
    vNFCe := DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCALNF_ECF.AsInteger
  else
    vNFCe := UClassNotaFiscalEmitida115.CarregarConfiguracaoECF;

  //Verifico se posso vender fracionado
  vProdFracao := UClassNotaFiscalEmitida115.VerificaSeProdutoFracionado(vNFCe,
                                                                     DMNotaFiscalEmitida115.fdqryTB_NOTA_FISCAL_ITEMNFI_UNIDADE.AsString);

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
    vQuery.Transaction := DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida;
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
    if (DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida.Active) then
      DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida.CommitRetaining;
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
    Query.Transaction := DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida;
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_EMP_CONF_NFE                                 ');
    Query.SQL.Add(' set EMPN_GERAL_FORMA_EMISSAO_NFCE = :pTipo             ');
    Query.SQL.Add(' where (EMPN_EMPRESA = :EMPN_EMPRESA)                   ');
    Query.ParamByName('EMPN_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pTipo').AsInteger        := pTipo;
    Query.ExecSQL;
    Query.Close;
    // Comitar
    if (DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida.Active) then
      DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida.CommitRetaining;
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
    Query.Transaction := DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida;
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
    UClassProduto.IncluirMovimentacaoProdutoNF(objProdutoMov, DMNotaFiscalEmitida115.fdtrnsNotaFiscalEmitida);
  finally
    FreeAndNil(objProdutoMov);
  end;
end;

end.


