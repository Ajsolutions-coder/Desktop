unit UClassCupomFiscal;

interface

uses UClassGlobal, db, FireDAC.Comp.Client, UDMBase, System.SysUtils, UClassProduto,
System.Variants, System.Classes, Vcl.Controls, Vcl.Forms, System.Math, System.IniFiles,
ACBrDevice, ACBrConsts, ACBrECF, ACBrUtil, DateUtils, ACBrECFClass, ACBrTEFDClass, StrUtils;

Type
  TCupomFiscal = Class
  Protected

  FCfiEcf                 : Integer;
  FCfiId                  : Integer;
  FCfiDtEmissao           : TDate;
  FCfiDtLancamento        : TDateTime;
  FCfiSituacao            : string;
  FCfiNrcupom             : string;
  FCfiCliente             : Integer;
  FCfiNrItens             : Integer;
  FCfiNrParcelas          : Integer;
  FCfiEcfCfg              : Integer;
  FCfiCcf                 : string;
  FCfiCoo                 : string;
  FCfiStatusPuxada        : string;
  FCfiMd5                 : string;
  FCfiFormaPagto          : Integer;
  FCfiVendedor            : Integer;
  FCfiIndicadorDesconto   : string;
  FCfiIndicadorAcrescimo  : string;
  FCfiSubTotal            : Currency;
  FCfiValorParcela        : Currency;
  FCfiValorParcelado      : Currency;
  FCfiAcrescimoValor      : Currency;
  FCfiDescontoValor       : Currency;
  FCfiValorTotal          : Currency;
  FCfiValorTroco          : Currency;
  FCfiValorPago           : Currency;
  FCfiNr_NF               : Integer;
  FCfiNr_NF_DT            : TDate;

  Published
    property CfiEcf                    : Integer    read FCfiEcf                write FCfiEcf                ;
    property CfiId                     : Integer    read FCfiId                 write FCfiId                 ;
    property CfiDtEmissao              : TDate      read FCfiDtEmissao          write FCfiDtEmissao          ;
    property CfiDtLancamento           : TDateTime  read FCfiDtLancamento       write FCfiDtLancamento       ;
    property CfiSituacao               : string     read FCfiSituacao           write FCfiSituacao           ;
    property CfiNrcupom                : string     read FCfiNrcupom            write FCfiNrcupom            ;
    property CfiCliente                : Integer    read FCfiCliente            write FCfiCliente            ;
    property CfiNrItens                : Integer    read FCfiNrItens            write FCfiNrItens            ;
    property CfiNrParcelas             : Integer    read FCfiNrParcelas         write FCfiNrParcelas         ;
    property CfiEcfCfg                 : Integer    read FCfiEcfCfg             write FCfiEcfCfg             ;
    property CfiCcf                    : string     read FCfiCcf                write FCfiCcf                ;
    property CfiCoo                    : string     read FCfiCoo                write FCfiCoo                ;
    property CfiStatusPuxada           : string     read FCfiStatusPuxada       write FCfiStatusPuxada       ;
    property CfiMd5                    : string     read FCfiMd5                write FCfiMd5                ;
    property CfiFormaPagto             : Integer    read FCfiFormaPagto         write FCfiFormaPagto         ;
    property CfiVendedor               : Integer    read FCfiVendedor           write FCfiVendedor           ;
    property CfiIndicadorDesconto      : string     read FCfiIndicadorDesconto  write FCfiIndicadorDesconto  ;
    property CfiIndicadorAcrescimo     : string     read FCfiIndicadorAcrescimo write FCfiIndicadorAcrescimo ;
    property CfiSubTotal               : Currency   read FCfiSubTotal           write FCfiSubTotal           ;
    property CfiValorParcela           : Currency   read FCfiValorParcela       write FCfiValorParcela       ;
    property CfiValorParcelado         : Currency   read FCfiValorParcelado     write FCfiValorParcelado     ;
    property CfiAcrescimoValor         : Currency   read FCfiAcrescimoValor     write FCfiAcrescimoValor     ;
    property CfiDescontoValor          : Currency   read FCfiDescontoValor      write FCfiDescontoValor      ;
    property CfiValorTotal             : Currency   read FCfiValorTotal         write FCfiValorTotal         ;
    property CfiValorTroco             : Currency   read FCfiValorTroco         write FCfiValorTroco         ;
    property CfiValorPago              : Currency   read FCfiValorPago          write FCfiValorPago          ;
    property CfiNr_NF                  : Integer    read FCfiNr_NF              write FCfiNr_NF              ;
    property CfiNr_NF_DT               : TDate      read FCfiNr_NF_DT           write FCfiNr_NF_DT           ;

  End;

  TCupomFiscalItem = Class
  Protected
    FCfiiECF                   : Integer;
    FCfiiCupomFiscal           : Integer;
    FCfiiSequencial            : Integer;
    FCfiiProduto               : Integer;
    FCfiiUnidade               : String;
    FCfiiQuantidade            : Real;
    FCfiiVolumes               : Integer;
    FCfiiValorUnitario         : Currency;
    FCfiiSituacao              : String;
    FCfiiSubTotal              : Currency;
    FCfiiValorTotal            : Currency;
    FCfiiIndicadorDesconto     : String;
    FCfiiIndicadorAcrescimo    : String;
    FCfiiValorDesconto         : Currency;
    FCfiiValorAcrescimo        : Currency;
    FCfiiTributacao            : String;
    FCfiiAliquota              : Currency;
  Published
    property CfiiECF                   : Integer  read FCfiiECF               write FCfiiECF            ;
    property CfiiCupomFiscal           : Integer  read FCfiiCupomFiscal               write FCfiiCupomFiscal            ;
    property CfiiSequencial            : Integer  read FCfiiSequencial                write FCfiiSequencial             ;
    property CfiiProduto               : Integer  read FCfiiProduto                   write FCfiiProduto                ;
    property CfiiUnidade               : String   read FCfiiUnidade                   write FCfiiUnidade                ;
    property CfiiQuantidade            : Real     read FCfiiQuantidade                write FCfiiQuantidade             ;
    property CfiiVolumes               : Integer  read FCfiiVolumes                   write FCfiiVolumes                ;
    property CfiiValorUnitario         : Currency read FCfiiValorUnitario             write FCfiiValorUnitario          ;
    property CfiiSituacao              : String   read FCfiiSituacao                  write FCfiiSituacao               ;
    property CfiiSubTotal              : Currency read FCfiiSubTotal                  write FCfiiSubTotal               ;
    property CfiiValorTotal            : Currency read FCfiiValorTotal                write FCfiiValorTotal             ;
    property CfiiIndicadorDesconto     : String   read FCfiiIndicadorDesconto         write FCfiiIndicadorDesconto      ;
    property CfiiIndicadorAcrescimo    : String   read FCfiiIndicadorAcrescimo        write FCfiiIndicadorAcrescimo     ;
    property CfiiValorDesconto         : Currency read FCfiiValorDesconto             write FCfiiValorDesconto          ;
    property CfiiValorAcrescimo        : Currency read FCfiiValorAcrescimo            write FCfiiValorAcrescimo         ;
    property CfiiTributacao            : String   read FCfiiTributacao                write FCfiiTributacao             ;
    property CfiiAliquota              : Currency read FCfiiAliquota                  write FCfiiAliquota               ;
  End;

  TCupomFiscalUltimoItem = Class
  Protected
    FCfiiUltimoCodProduto            : Integer;
    FCfiiUltimoSituacao              : String;
    FCfiiUltimoValorTotal            : Currency;
    FCfiiUltimoQtde                  : Currency;
    FCfiiUltimoUnitario              : Currency;
    FCfiiUltimoIndicadorDesconto     : String;
    FCfiiUltimoIndicadorAcrescimo    : String;
  Published
    property CfiiUltimoCodProduto            : Integer  read FCfiiUltimoCodProduto                write FCfiiUltimoCodProduto             ;
    property CfiiUltimoSituacao              : String   read FCfiiUltimoSituacao                  write FCfiiUltimoSituacao               ;
    property CfiiUltimoValorTotal            : Currency read FCfiiUltimoValorTotal                write FCfiiUltimoValorTotal             ;
    property CfiiUltimoQtde                  : Currency read FCfiiUltimoQtde                      write FCfiiUltimoQtde                   ;
    property CfiiUltimoUnitario              : Currency read FCfiiUltimoUnitario                  write FCfiiUltimoUnitario               ;
    property CfiiUltimoIndicadorDesconto     : String   read FCfiiUltimoIndicadorDesconto         write FCfiiUltimoIndicadorDesconto      ;
    property CfiiUltimoIndicadorAcrescimo    : String   read FCfiiUltimoIndicadorAcrescimo        write FCfiiUltimoIndicadorAcrescimo     ;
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

procedure AbrirQuery(pAbertura: TParametro);
procedure AbrirQueryItem(pCupom, pSeq: integer);
procedure AbrirQueryListaItem(pAbertura: TParametro);
procedure AbrirQueryListaItemVendidos(pIdCupom: Integer);
procedure CalcularCupomFiscal();
procedure IniciarCupom(Acao: string; pAbertura: TParametro);
procedure FinalizarCupom(pUF, pMsgFechamento: String; pImposto, pEstadual, pMunicipal: Currency);
function RetornaProdutoID(pCodBarras: string): Integer;
function ProximoIDCupomFiscal(pECF: Integer): Integer;
function RetornarUltimoCupom(pECF: integer; pCOO: string): TCupomFiscal;    // Se ultimo Cupom estiver em Digitação retorna seu ID
procedure MudarStatusCupom(pStatus: String);
procedure GravarFecharTabelas();
procedure CancelarCupomFiscal(pECF: Integer);
procedure EmitirReducaoZ();
procedure AcrescimoDescontoCupomFiscal(pAcresDesc, pIndicador: string; pValor: Currency);
procedure AbrirQuerySangriaSuprimento(pECF: Integer);
procedure FecharQuerySangriaSuprimento();
procedure IncluirSangriaSuprimento(pECF:Integer; pValor: Currency; pEspecieMoeda, pTipoOperacao, pDescricao: string);
function VerificarSePodeGerarFinanceiro(pOrcamento: Integer): Boolean;

//Verifica se está faltando movimento sem redução Z
procedure AbrirQueryVerificaReducaoZ(pECF: Integer);
procedure FecharQueryVerificaReducaoZ();

//Desconto/Acresimo Rateado
procedure CalcularValorRateado(pECF, pIdCupom: Integer);
procedure CalcularValorAlquota(pIdCupom: Integer; pTipo, pPorcentagem: String);
procedure CalcularRateioItem(pIdCupom: Integer; pValor, pTotal: Currency; pTipo, pTributacao: string);
procedure AtualizaValorRateio(pIdCupom, pSequencial: Integer; pTipo: string; pValor: Currency);
function CalcularDiferencaValor(pIdCupom: integer; pValor: Currency; pTipo: string): Currency;
function RetornoMaiorTotalizador(pIdCupom: integer): string;
procedure AplicaValorDiferencaTotalizador(pIdCupom: integer; pValor: Currency; pTipo: string);

//item
procedure IncluirCupomFiscalItem(pObjProduto: TProduto; pQtde: Real; pProdutoDigitado, vStatusItem, pImportado: string; pVendedor: Integer = 0);
function SequencialCupomFiscalItem(pECF, pCupomFiscal: Integer): Integer;
procedure CancelarCupomFiscalItem(pItem: integer);
procedure AcrescimoDescontoCupomFiscalItem(pAcresDesc, pIndicador: string; pValor: Currency; pSeq: Integer = 0);
procedure CalcularTotalCupomItem();
procedure AbrirQueryPesquisaProduto();
procedure FecharQueryPesquisaProduto();
procedure PesquisarProduto(pValor: String);
procedure PesquisarProdutoCodigo(pValor: String);
function VerificaSeProdutoBalanca(pBarras: string): Integer;
procedure MovimentarEstoqueItem(pAcao, pCCF, pImportado: string; pCupomFiscal, pSegItem, pProduto, pGrade: Integer; pQtde: Currency);
procedure AbrirQueryListaCupomFiscalItem(pCupomFiscal: Integer);
procedure FecharQueryListaCupomFiscalItem();
Function VerificaSeProdutoFracionado(pECF: Integer; pUnidade: string): Integer;
procedure FiltrarQuery(pValor: String);

//Cancelamento Item
procedure AbrirQueryPesquisaCupomItem(pCupomFiscal, pProduto: Integer);
procedure FecharQueryPesquisaCupomItem();

//Pagamento Cupom
procedure AbrirQueryFormaPagtoECF(pECF: Integer);
procedure IncluirCupomPagamento(pValor: Currency);
procedure IncluirCupomPagamentoTEF(pIndice, pTEF, pVlrDescAcre: string; pValor: Currency);
procedure IncluirCupomPagamentoEfetuado(pValor: Currency; pSaque: Currency = 0);
function ProximaParcela(pECF, pCupomFiscal: Integer): Integer;
function ProximaPgto(pECF, pCupomFiscal: Integer): Integer;
procedure AbrirQueryCupomParcela(pECF, pCupom: Integer);
procedure AbrirQueryPgtosEfetuados(pECF, pCupom: Integer);
procedure AbrirQueryListaPgtosEfetuados(pECF, pCupom: Integer);
procedure AbrirQueryRealizaPgtos(pECF, pCupom: Integer);
procedure GerarFinanceiro(); // Gerar Financeiro para Clientes
procedure AlterarStatusPgtoEfetuados(pECF, pCupom, pOrdem: Integer; pStatus: string);
function PesquisarFormaPgto(pCodigo: String): string;
procedure ExcluirRecebimentosEfetuados(pECF, pCupom: Integer);
function RetornarValorAplicarDesc(pIdCupom: Integer): Currency;

// Pesquisa Conv Unidade
procedure AbrirQueryPesquisaConvUN();
procedure FecharQueryPesquisaConvUN();

//Pesquisa Cliente
procedure AbrirQueryPesquisaCliente();
procedure FecharQueryPesquisaCliente();
procedure PesquisarCliente(pValor: String);

//Redução Z
procedure IncluirDadosReducaoZ(pMovimento: TDate);
procedure AbrirQueryReducaoZ(pAbertura: TParametro);
procedure AbrirQueryReducaoZItem(pAbertura: TParametro);

//Finalizar
procedure AbrirQueryListaRecebimentos(pCupomFiscal: integer);
procedure CancelarFinanceiroPrazo();
procedure ExcluirRecebimentosGerados(pOrigem: string; pIdOrigem: Integer; pTransacao: TFDTransaction);
procedure GerarFinanceiroPrazo(pNrParcelas, pIntDias: Integer; pValor: Currency);
procedure GerarFinanceiroCartaoCredito(pNrParcelas, pIntDias: Integer; pValor: Currency);

//Menu fiscal
procedure MostrarMenuFiscal(vAbertura: TParametro; pPodeMostrar: Boolean);
procedure AbrirQueryMenuFiscalMesasAbertas;
procedure AbrirQueryMenuFiscalR01;

//Venda de orcamento
procedure AbrirQueryPesquisaOrcamento(pOrcamento: Integer);
procedure FecharQueryPesquisaOrcamento();
procedure AlterarStatusOrcamento(pOrcamento: Integer; pStatus: string; pTransacao: TFDTransaction);

//Vendedor
procedure AbrirQueryPesquisaVendedor();
procedure FecharQueryPesquisaVendedor();

//Fechamento Caixa
procedure ImprimirFechamentoCaixaCupomFiscal(pFechamento: integer);

//Verifica valor do item para dar desconto
function RetornarUltimoItemVendido(pCupomID, pECF: Integer): TCupomFiscalUltimoItem;

//Mensagem de Erro
procedure MostrarMensagem(pMensagem: string; pAltura: Integer = 0);

//Pego modelo da impressora
function PegaModeloECF(pModelo: integer): string;

//Touch
procedure AbrirQueryListaOrcamentoTouch;
function BuscaDadosComanda(pComanda: Integer; pStatus: string): Integer;
function RetornaDadosComanda(pComanda: Integer): TComanda;
function VerificaSeExisteComanda(pComanda: Integer): Integer;
procedure TransferirMesas(pOrcamentoOrigem, pOrcamentoDestino, pOrigem: Integer; pExiste: Boolean);
function SequencialOrcamentoItem(pOrcamento: Integer): Integer;
procedure IncluirOrcamentoItem(pOrcamentoOrigem, pOrcamentoDestino, pOrigem: Integer; pExiste: Boolean);
procedure MovimentarEstoqueOrcamentoItem(pAcao : string; pOrcamento, pSegItem, pProduto, pGrade: Integer; pQtde: Currency);
procedure DeletarVendaOrigem(pId: Integer);
procedure AbrirQueryImpressaoResumoMesa(pOrcamento: Integer);
procedure ImprimirResumoMesa(pOrcamento, pQtdePessoas: integer);
function CalculaPermanenciaMesa(pHora: TDateTime): string;
procedure CalculaOrcamento(vIdOrcamento: Integer);
procedure ImprimirMesasEmAberto();
procedure AtualizarDadosRelatorioGerencial(pOrcamento: Integer);
function RetornarNumCER(): Integer;
procedure AbrirQueryOrcamentoGerencial();
procedure CancelarMovimentacaoOrcamento(pOrcamento: Integer);
procedure MovimentarEstoqueItemOrcamento(pAcao : string; pOrcamento, pSegItem, pProduto, pGrade: Integer; pQtde: Currency);

procedure AbrirQueryCupomComanda(pIdCupom: integer);
Function VerificarCupomComanda(pIdCupom, pIdOrcamento: Integer): Boolean;
procedure IncluirCupomComanda(pIdCupom, pIdOrcamento, pComanda: Integer; pStatusOrc: string);

var
  vMensagemECFDesligado: string;

implementation

uses UDMCupomFiscal, UClassRecebimento, UClassECF, UClassConfiguracao,
  UManMenuFiscal, UClassNCM, UDMFechamentoCaixa, UClassFechamentoCaixa,
  UFrmProdutoNaoCadastrado, UPrincipal, UDMNotaSerieD,
  UClassNotaSerieD;

procedure AbrirQueryListaCupomFiscalItem(pCupomFiscal: Integer);
begin
  DMCupomFiscal.fdqryLISTA_CUPOM_FISCAL_ITEM.Close;
  DMCupomFiscal.fdqryLISTA_CUPOM_FISCAL_ITEM.ParamByName('cfii_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCupomFiscal.fdqryLISTA_CUPOM_FISCAL_ITEM.ParamByName('cfii_cupom_fiscal').AsInteger := pCupomFiscal;
  DMCupomFiscal.fdqryLISTA_CUPOM_FISCAL_ITEM.Open;
end;

procedure AbrirQueryListaRecebimentos(pCupomFiscal: integer);
begin
  DMCupomFiscal.fdqryLISTA_RECEBIMENTO.Close;
  DMCupomFiscal.fdqryLISTA_RECEBIMENTO.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCupomFiscal.fdqryLISTA_RECEBIMENTO.ParamByName('rec_id_origem').AsInteger := pCupomFiscal;
  DMCupomFiscal.fdqryLISTA_RECEBIMENTO.Open();
end;

procedure CancelarFinanceiroPrazo();
begin
  // Excluir Recebimentos Gerados para Gerar novamente
  UClassRecebimento.ExcluirRecebimentosGerados('CP.FISCAL', DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ID.AsInteger, DMCupomFiscal.fdtrnsCupomFiscal);
  DMCupomFiscal.fdqryLISTA_RECEBIMENTO.Refresh;
  DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_NR_PARCELAS.Clear;
  DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_VALOR_PARCELADO.Clear;
end;

procedure ExcluirRecebimentosGerados(pOrigem: string; pIdOrigem: Integer; pTransacao: TFDTransaction);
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

procedure AbrirQuery(pAbertura: TParametro);
begin
  // AbrirQuery Itens
  UClassCupomFiscal.AbrirQueryItem(pAbertura.pInteger02, 0);

  // Abrir query Parcelas
  UClassCupomFiscal.AbrirQueryCupomParcela(pAbertura.pInteger01, pAbertura.pInteger02);

  // Abrir query Pgto Efetuados
  UClassCupomFiscal.AbrirQueryPgtosEfetuados(pAbertura.pInteger01, pAbertura.pInteger02);

  UClassCupomFiscal.AbrirQueryListaItemVendidos(pAbertura.pInteger02);

  // Abrir Query para manutenção de Cupom Fiscal
  DMCupomfiscal.fdqryTB_CUPOM_FISCAL.Close;
  DMCupomfiscal.fdqryTB_CUPOM_FISCAL.ParamByName('cfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCupomfiscal.fdqryTB_CUPOM_FISCAL.ParamByName('cfi_ecf').AsInteger := pAbertura.pInteger01;
  DMCupomfiscal.fdqryTB_CUPOM_FISCAL.ParamByName('cfi_id').AsInteger := pAbertura.pInteger02;
  DMCupomfiscal.fdqryTB_CUPOM_FISCAL.Open;
end;

procedure IniciarCupom(Acao: string; pAbertura: TParametro);
begin
  // Para garatir que não ficou nada pendente
  UClassCupomFiscal.GravarFecharTabelas;

  //Inicio uma nova transação
  DMCupomfiscal.fdtrnsCupomFiscal.StartTransaction;
  DMCupomfiscal.fdqryTB_CUPOM_FISCAL.Close;
  if (Acao = 'I') then
  begin
    // Abre Cupom na impressora Fiscal
    if (FrmPrincipal.vStatusECF <> estVenda) then
      UClassECF.AbreCupomFiscal;

    // 1 - Abrir o dataset
    pAbertura.pInteger02 := 0;
    UClassCupomFiscal.AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMCupomfiscal.fdqryTB_CUPOM_FISCAL.Insert;

    // 3 - Buscar o ultimo sequencial
    DMCupomfiscal.fdqryTB_CUPOM_FISCALCFI_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMCupomfiscal.fdqryTB_CUPOM_FISCALCFI_ECF.AsInteger := pAbertura.pInteger01;
    DMCupomfiscal.fdqryTB_CUPOM_FISCALCFI_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_CUPOM_FISCAL');
    DMCupomfiscal.fdqryTB_CUPOM_FISCALCFI_NR_NF.AsInteger := pAbertura.pInteger04;
    DMCupomfiscal.fdqryTB_CUPOM_FISCALCFI_NR_NF_DATA.AsDateTime := pAbertura.pData01;

    // 4 - Preecher os campos chave
    // ECF
    DMCupomfiscal.fdqryTB_CUPOM_FISCALCFI_NRCUPOM.AsString  := DMCupomfiscal.ECFImpressora.NumCOO; // nr Cupom
    DMCupomfiscal.fdqryTB_CUPOM_FISCALCFI_COO.AsString      := DMCupomfiscal.ECFImpressora.NumCOO;
    DMCupomfiscal.fdqryTB_CUPOM_FISCALCFI_CCF.AsString      := DMCupomfiscal.ECFImpressora.NumCCF;
    DMCupomfiscal.fdqryTB_CUPOM_FISCALCFI_DT_EMISSAO.AsDateTime      := DMCupomfiscal.ECFImpressora.DataMovimento;
    DMCupomfiscal.fdqryTB_CUPOM_FISCALCFI_DT_LANCAMENTO.AsDateTime   := DMCupomfiscal.ECFImpressora.DataHora;
    DMCupomfiscal.fdqryTB_CUPOM_FISCALCFI_SITUACAO.AsString          := 'D';
    DMCupomfiscal.fdqryTB_CUPOM_FISCALCFI_VALOR_TOTAL.AsCurrency     := 0;
    DMCupomfiscal.fdqryTB_CUPOM_FISCALCFI_VALOR_TROCO.AsCurrency     := 0;
    DMCupomfiscal.fdqryTB_CUPOM_FISCALCFI_VALOR_PAGO.AsCurrency      := 0;
    DMCupomfiscal.fdqryTB_CUPOM_FISCALCFI_STATUS_IMPORTACAO.AsString := 'N';
    DMCupomfiscal.fdqryTB_CUPOM_FISCALCFI_USUARIO.AsInteger          := TGlobal.GetInstance.UsuId;

    // Preencher Financeiro
    DMCupomfiscal.fdqryTB_CUPOM_FISCALCFI_VALOR_PARCELA.AsCurrency   := 0;
    DMCupomfiscal.fdqryTB_CUPOM_FISCALCFI_VALOR_PARCELADO.AsCurrency := 0;

    // 5 - Aplicar um commit não cíclico
    if (DMCupomfiscal.fdqryTB_CUPOM_FISCAL.State in [dsEdit, dsInsert]) then
      DMCupomfiscal.fdqryTB_CUPOM_FISCAL.Post;

    if (DMCupomfiscal.fdtrnsCupomFiscal.Active) then
      DMCupomfiscal.fdtrnsCupomFiscal.CommitRetaining;

    // 6 - Colocar o dataset em modo de edição
    DMCupomfiscal.fdqryTB_CUPOM_FISCAL.Edit;

//    // AbrirQuery Itens
//    UClassCupomFiscal.AbrirQueryItem(pAbertura);
  end;

  if (Acao = 'A')then
  begin
    // 1 - Abrir o dataset
    UClassCupomFiscal.AbrirQuery(pAbertura);

    // 2 - Colocar o dataset em modo de edição
    DMCupomfiscal.fdqryTB_CUPOM_FISCAL.Edit;
  end;
end;

procedure FinalizarCupom(pUF, pMsgFechamento: String; pImposto, pEstadual, pMunicipal: Currency);
var
  vIdCupom: Integer;
begin
  vIdCupom := 0;
  // Fechar Cupom na ECF
  UClassECF.FecharCupom(pUF, pMsgFechamento, pImposto, pEstadual, pMunicipal);

  // Gerar Financeiro
  if (DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_NR_ORCAMENTO.AsInteger = 0) then
    UClassCupomFiscal.GerarFinanceiro;

  //Gravo o cliente
  if (DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_CLIENTE.AsInteger = 0) then
    DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_CLIENTE.AsInteger := TConfiguracaoECF.GetInstance.ECFConsumidorFinal;

  // Alterar Status Cupom para
  UClassCupomFiscal.MudarStatusCupom('F');

  //Abro a tabela de comandas
  UClassCupomFiscal.AbrirQueryCupomComanda(DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ID.AsInteger);
  if (DMCupomFiscal.fdqryTB_CUPOM_FISCAL_COMANDA.RecordCount > 0) then
  begin
    DMCupomFiscal.fdqryTB_CUPOM_FISCAL_COMANDA.First;
    while not(DMCupomFiscal.fdqryTB_CUPOM_FISCAL_COMANDA.Eof) do
    begin
      //se deu tudo certo eu passo o status do orcamento para importado
      UClassCupomFiscal.AlterarStatusOrcamento(DMCupomFiscal.fdqryTB_CUPOM_FISCAL_COMANDACFIC_ORCAMENTO.AsInteger, 'I', DMCupomFiscal.fdtrnsCupomFiscal);

      DMCupomFiscal.fdqryTB_CUPOM_FISCAL_COMANDA.Next
    end;

    DMCupomFiscal.fdqryTB_CUPOM_FISCAL_COMANDA.Close;
  end;

  //Pego o id do cupom
  if (DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_DESCONTO_TOTAL.AsCurrency > 0) or (DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ACRESCIMO_TOTAL.AsCurrency > 0) then
    vIdCupom := DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ID.AsInteger;

  // Gravar e Fechar todas as tabelas
  UClassCupomFiscal.GravarFecharTabelas();

  //Rateio desconto e acrescimo da capa nos itens
  UClassCupomFiscal.CalcularValorRateado(TConfiguracaoECF.GetInstance.ECF_ID, vIdCupom);
end;

function RetornaProdutoID(pCodBarras: string): Integer;
var
  Query: TFDQuery;
  vProdID: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCupomFiscal.fdtrnsCupomFiscal;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select tb_produto.prd_id from tb_produto                  ');
    Query.SQL.Add('where (tb_produto.prd_empresa = :prd_empresa)             ');
    Query.SQL.Add('   and (tb_produto.prd_cod_barras = :prd_cod_barras)      ');
    Query.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('prd_cod_barras').AsString := pCodBarras;
    Query.Open;
    if (Query.RecordCount > 0) then
      vProdID := Query.FieldByName('prd_id').AsInteger
    else
      vProdID := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vProdID;
end;

procedure CalcularCupomFiscal();
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCupomFiscal.fdtrnsCupomFiscal;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                                                        ');
    Query.SQL.Add('     count(*) as Qtde_itens,                                                                   ');
    Query.SQL.Add('     sum(coalesce(tb_cupom_fiscal_item.cfii_valor_total, 0)) as cfii_valor_total,              ');
    Query.SQL.Add('     sum(coalesce( tb_cupom_fiscal_item.cfii_imposto_valor, 0)) as cfii_imposto_valor,         ');
    Query.SQL.Add('     sum(coalesce( tb_cupom_fiscal_item.cfii_imposto_estadual, 0)) as cfii_imposto_estadual,   ');
    Query.SQL.Add('     sum(coalesce( tb_cupom_fiscal_item.cfii_imposto_municipal, 0)) as cfii_imposto_municipal  ');
    Query.SQL.Add(' from tb_cupom_fiscal_item                                                                     ');
    Query.SQL.Add(' where                                                                                         ');
    Query.SQL.Add('    (                                                                                          ');
    Query.SQL.Add('       (tb_cupom_fiscal_item.cfii_empresa = :cfii_empresa)                                     ');
    Query.SQL.Add('    and                                                                                        ');
    Query.SQL.Add('       (tb_cupom_fiscal_item.cfii_cupom_fiscal = :cfii_cupom_fiscal)                           ');
    Query.SQL.Add('    and                                                                                        ');
    Query.SQL.Add('       (tb_cupom_fiscal_item.cfii_situacao <> ''C'')                                           ');
    Query.SQL.Add('    )                                                                                          ');
    Query.ParamByName('cfii_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('cfii_cupom_fiscal').AsInteger := DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ID.AsInteger;
    Query.Open;

    DMCupomFiscal.fdqryTB_CUPOM_FISCALFC_TOTAL_IMPOSTO.AsCurrency   := 0;
    DMCupomFiscal.fdqryTB_CUPOM_FISCALFC_TOTAL_ESTADUAL.AsCurrency  := 0;
    DMCupomFiscal.fdqryTB_CUPOM_FISCALFC_TOTAL_MUNICIPAL.AsCurrency := 0;

    DMCupomFiscal.fdqryTB_CUPOM_FISCALFC_SUBTOTAL_CUPOM.AsCurrency  := TGlobal.GetInstance.Arredondar(Query.FieldByName('cfii_valor_total').AsCurrency, 2);
    DMCupomFiscal.fdqryTB_CUPOM_FISCALFC_TOTAL_IMPOSTO.AsCurrency   := TGlobal.GetInstance.Arredondar(Query.FieldByName('cfii_imposto_valor').AsCurrency, 2);
    DMCupomFiscal.fdqryTB_CUPOM_FISCALFC_TOTAL_ESTADUAL.AsCurrency  := TGlobal.GetInstance.Arredondar(Query.FieldByName('cfii_imposto_estadual').AsCurrency, 2);
    DMCupomFiscal.fdqryTB_CUPOM_FISCALFC_TOTAL_MUNICIPAL.AsCurrency := TGlobal.GetInstance.Arredondar(Query.FieldByName('cfii_imposto_municipal').AsCurrency, 2);
    DMCupomFiscal.fdqryTB_CUPOM_FISCALFC_VOLUME.AsInteger           := Query.FieldByName('Qtde_itens').AsInteger;

    DMCupomFiscal.fdqryTB_CUPOM_FISCALCalcFields(DMCupomFiscal.fdqryTB_CUPOM_FISCAL);

    if (DMCupomFiscal.fdqryTB_CUPOM_FISCAL.State in [dsInsert, dsEdit]) then
    begin
      DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_SUB_TOTAL.AsCurrency := TGlobal.GetInstance.Arredondar(DMCupomFiscal.fdqryTB_CUPOM_FISCALFC_SUBTOTAL_CUPOM.AsCurrency, 2);
      DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_VALOR_TOTAL.AsCurrency := TGlobal.GetInstance.Arredondar(DMCupomFiscal.fdqryTB_CUPOM_FISCALFC_TOTAL_CUPOM.AsCurrency, 2);
      DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_VALOR_PAGO.AsCurrency := TGlobal.GetInstance.Arredondar(DMCupomFiscal.fdqryTB_CUPOM_FISCALFC_TOTAL_PAGO.AsCurrency, 2);
      DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_VALOR_TROCO.AsCurrency := TGlobal.GetInstance.Arredondar(DMCupomFiscal.fdqryTB_CUPOM_FISCALFC_VALOR_TROCO.AsCurrency, 2);

      DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_IMPOSTO_TOTAL.AsCurrency := TGlobal.GetInstance.Arredondar(DMCupomFiscal.fdqryTB_CUPOM_FISCALFC_TOTAL_IMPOSTO.AsCurrency, 2);
      DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_IMPOSTO_ESTADUAL.AsCurrency := TGlobal.GetInstance.Arredondar(DMCupomFiscal.fdqryTB_CUPOM_FISCALFC_TOTAL_ESTADUAL.AsCurrency, 2);
      DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_IMPOSTO_MUNICIPAL.AsCurrency := TGlobal.GetInstance.Arredondar(DMCupomFiscal.fdqryTB_CUPOM_FISCALFC_TOTAL_MUNICIPAL.AsCurrency, 2);
      DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_NR_ITENS.AsInteger := DMCupomFiscal.fdqryTB_CUPOM_FISCALFC_VOLUME.AsInteger;
    end;
  finally
    Query.Close;
    FreeAndNil(Query);
  end;
end;

function ProximoIDCupomFiscal(pECF: Integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCupomFiscal.fdtrnsCupomFiscal;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_cupom_fiscal.cfi_id), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_cupom_fiscal                                                   ');
    Query.SQL.Add('where                                                                              ');
    Query.SQL.Add('  (tb_cupom_fiscal.cfi_empresa = :cfi_empresa) and                     ');
    Query.SQL.Add('  (tb_cupom_fiscal.cfi_ecf     = :cfi_ecf)                      ');
    Query.ParamByName('cfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('cfi_ecf').AsInteger := pECF;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

function RetornarUltimoCupom(pECF: integer; pCOO: string): TCupomFiscal;    // Se ultimo Cupom estiver em Digitação retorna seu ID
var
  Query: TFDQuery;
  vObjCupomFiscal: TCupomFiscal;
begin
  vObjCupomFiscal := TCupomFiscal.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCupomFiscal.fdtrnsCupomFiscal;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select first 1                                     ');
    Query.SQL.Add('    tb_cupom_fiscal.cfi_empresa,                   ');
    Query.SQL.Add('    tb_cupom_fiscal.cfi_ecf,                       ');
    Query.SQL.Add('    tb_cupom_fiscal.cfi_id,                        ');
    Query.SQL.Add('    tb_cupom_fiscal.cfi_dt_emissao,                ');
    Query.SQL.Add('    tb_cupom_fiscal.cfi_dt_lancamento,             ');
    Query.SQL.Add('    tb_cupom_fiscal.cfi_situacao,                  ');
    Query.SQL.Add('    tb_cupom_fiscal.cfi_nrcupom,                   ');
    Query.SQL.Add('    tb_cupom_fiscal.cfi_cliente,                   ');
    Query.SQL.Add('    tb_cupom_fiscal.cfi_nr_itens,                  ');
    Query.SQL.Add('    tb_cupom_fiscal.cfi_nr_parcelas,               ');
    Query.SQL.Add('    tb_cupom_fiscal.cfi_observacao,                ');
    Query.SQL.Add('    tb_cupom_fiscal.cfi_ccf,                       ');
    Query.SQL.Add('    tb_cupom_fiscal.cfi_coo,                       ');
    Query.SQL.Add('    tb_cupom_fiscal.cfi_md5,                       ');
    Query.SQL.Add('    tb_cupom_fiscal.cfi_vendedor,                  ');
    Query.SQL.Add('    tb_cupom_fiscal.cfi_indicador_desconto,        ');
    Query.SQL.Add('    tb_cupom_fiscal.cfi_indicador_acrescimo,       ');
    Query.SQL.Add('    tb_cupom_fiscal.cfi_sub_total,                 ');
    Query.SQL.Add('    tb_cupom_fiscal.cfi_valor_parcela,             ');
    Query.SQL.Add('    tb_cupom_fiscal.cfi_valor_parcelado,           ');
    Query.SQL.Add('    tb_cupom_fiscal.cfi_acrescimo_valor,           ');
    Query.SQL.Add('    tb_cupom_fiscal.cfi_desconto_valor,            ');
    Query.SQL.Add('    tb_cupom_fiscal.cfi_valor_total,               ');
    Query.SQL.Add('    tb_cupom_fiscal.cfi_valor_troco,               ');
    Query.SQL.Add('    tb_cupom_fiscal.cfi_valor_pago,                ');
    Query.SQL.Add('    tb_cupom_fiscal.cfi_nr_nf,                     ');
    Query.SQL.Add('    tb_cupom_fiscal.cfi_nr_nf_data                 ');
    Query.SQL.Add('from tb_cupom_fiscal                               ');
    Query.SQL.Add('where                                              ');
    Query.SQL.Add('      (tb_cupom_fiscal.cfi_empresa = :cfi_empresa) ');
    Query.SQL.Add('   and (tb_cupom_fiscal.cfi_ecf = :cfi_ecf)        ');
    Query.SQL.Add('   and (tb_cupom_fiscal.cfi_coo = :cfi_coo)        ');
    Query.SQL.Add('   order by tb_cupom_fiscal.cfi_id desc            ');
    Query.ParamByName('cfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('cfi_ecf').AsInteger := pECF;
    Query.ParamByName('cfi_coo').AsString :=  pCOO;
    Query.Open();
    if (Query.RecordCount > 0) then
    begin
      vObjCupomFiscal.FCfiId       := Query.FieldByName('cfi_id').AsInteger;
      vObjCupomFiscal.FCfiSituacao := Query.FieldByName('cfi_situacao').AsString;
      vObjCupomFiscal.FCfiNr_NF    := Query.FieldByName('cfi_nr_nf').AsInteger;
      vObjCupomFiscal.FCfiNr_NF_DT := Query.FieldByName('cfi_nr_nf_data').AsDateTime;
    end
    else
      vObjCupomFiscal.FCfiId := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vObjCupomFiscal;
end;

procedure MudarStatusCupom(pStatus: String);
begin
  if not(DMCupomFiscal.fdqryTB_CUPOM_FISCAL.State in [dsInsert, dsEdit]) then
    DMCupomFiscal.fdqryTB_CUPOM_FISCAL.Edit;

  DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_SITUACAO.AsString := pStatus;
  DMCupomfiscal.fdqryTB_CUPOM_FISCAL.Post;

  // 5 - Aplicar um commit não cíclico
  if (DMCupomfiscal.fdtrnsCupomFiscal.Active) then
    DMCupomfiscal.fdtrnsCupomFiscal.CommitRetaining;

  // Voltar query para Edição
  DMCupomfiscal.fdqryTB_CUPOM_FISCAL.Edit;
end;

procedure GravarFecharTabelas();
var
  ArquivoINI: TIniFile;
begin
//  try
//    ArquivoINI := TIniFile.Create(ExtractFilePath(Application.ExeName) + 'PDV.INI');
//    ArquivoINI.WriteString('BASE', 'LOCAL', 'N');
//  finally
//    ArquivoINI.Free;
//  end;

  // Nota Fiscal de venda a consumidor (Série D)
  if (DMNotaSerieD.fdqryTB_NOTA_SERIE_D.State in [dsEdit, dsInsert]) then
    DMNotaSerieD.fdqryTB_NOTA_SERIE_D.Post;

  if (DMNotaSerieD.fdqryTB_NOTA_SERIE_D_ITEM.State in [dsEdit, dsInsert]) then
    DMNotaSerieD.fdqryTB_NOTA_SERIE_D_ITEM.Post;

  // Comitar transação
  if (DMNotaSerieD.fdtrnsNotaSerieD.Active) then
    DMNotaSerieD.fdtrnsNotaSerieD.Commit;

  DMNotaSerieD.fdqryTB_NOTA_SERIE_D.Close;
  DMNotaSerieD.fdqryTB_NOTA_SERIE_D_ITEM.Close;

  // Cupom Fiscal
  if (DMCupomFiscal.fdqryTB_CUPOM_FISCAL.State in [dsEdit, dsInsert]) then
    DMCupomFiscal.fdqryTB_CUPOM_FISCAL.Post;

  if (DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEM.State in [dsEdit, dsInsert]) then
    DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEM.Post;

  if (DMCupomFiscal.fdqryTB_CUPOM_FISCAL_PARCELA.State in [dsEdit, dsInsert]) then
    DMCupomFiscal.fdqryTB_CUPOM_FISCAL_PARCELA.Post;

  DMCupomFiscal.fdqryTB_CUPOM_FISCAL.Close;
  DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEM.Close;
  DMCupomFiscal.fdqryTB_CUPOM_FISCAL_PARCELA.Close;
  DMCupomFiscal.fdqryTB_PGTO_EFETUADOS.Close;
  DMCupomFiscal.fdqryLISTA_ITENS_VENDIDOS.Close;

  // Comitar transação
  if (DMCupomfiscal.fdtrnsCupomFiscal.Active) then
    DMCupomfiscal.fdtrnsCupomFiscal.Commit;
end;

procedure CancelarCupomFiscal(pECF: Integer);
var
  vObjCupomFiscal: TCupomFiscal;
  vAbertura: TParametro;
  vOldTimeOut: Integer;
  vCancCOO: string;
begin
  // aumentar o timeout para evitar erros durante a impressão da redução Z
  // geralmente causados na impressão da fita de codigos 3D no final
  vOldTimeOut := DMCupomFiscal.ECFImpressora.TimeOut;

  // Cancelar Cupom na ECF
  DMCupomFiscal.ECFImpressora.TimeOut := 300; // 5 minutos

  UClassECF.CancelarCupomFiscal();

  // Se Query não estiver aberta abre ultimo Cupom
  try

    if not(DMCupomFiscal.fdqryTB_CUPOM_FISCAL.Active) then
    begin
      vCancCOO := TGlobal.GetInstance.PreencherEspacoEsquerda(IntToStr(StrToInt(DMCupomFiscal.ECFImpressora.NumCOO) - 1), '0', 6);
      vObjCupomFiscal := UClassCupomFiscal.RetornarUltimoCupom(pECF, vCancCOO);
      vAbertura.pInteger01 := pECF;
      vAbertura.pInteger02 := vObjCupomFiscal.CfiId;
      UClassCupomFiscal.AbrirQuery(vAbertura);
    end;

    if (DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_SITUACAO.AsString = 'C') then
      MostrarMensagem('Cupom já cancelado!');

    // Cancela Recebimentos gerados
    UClassRecebimento.CancelarRecebimentoCriado('CP.FISCAL', DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ID.AsInteger, DMCupomFiscal.fdtrnsCupomFiscal);

    // Cancela Pagamentos Efetuados
    UClassCupomFiscal.AlterarStatusPgtoEfetuados(TConfiguracaoECF.GetInstance.ECF_ID, DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ID.AsInteger, 0, 'C');

    //Abro a tabela de comandas
    UClassCupomFiscal.AbrirQueryCupomComanda(DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ID.AsInteger);
    if (DMCupomFiscal.fdqryTB_CUPOM_FISCAL_COMANDA.RecordCount > 0) then
    begin
      DMCupomFiscal.fdqryTB_CUPOM_FISCAL_COMANDA.First;
      while not(DMCupomFiscal.fdqryTB_CUPOM_FISCAL_COMANDA.Eof) do
      begin
          UClassCupomFiscal.AlterarStatusOrcamento(DMCupomFiscal.fdqryTB_CUPOM_FISCAL_COMANDACFIC_ORCAMENTO.AsInteger,
                                                   DMCupomFiscal.fdqryTB_CUPOM_FISCAL_COMANDACFIC_STATUS_ANTERIOR.AsString,
                                                   DMCupomFiscal.fdtrnsCupomFiscal);
        DMCupomFiscal.fdqryTB_CUPOM_FISCAL_COMANDA.Next
      end;

      DMCupomFiscal.fdqryTB_CUPOM_FISCAL_COMANDA.Close;
    end;

    if (DMCupomfiscal.fdqryTB_CUPOM_FISCAL.RecordCount > 0) then
    begin
      // Muda Status do cupom para cancelado
      UClassCUpomFiscal.MudarStatusCupom('C');

      if (DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_NR_NF.AsInteger > 0) then
      begin
        vAbertura.pInteger01 := DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_NR_NF.AsInteger;
        UClassNotaSerieD.AbrirQuery(vAbertura);
        // Muda Status da série para cancelado
        UClassNotaSerieD.MudarStatusSerieD('C');
      end;
    end;

    try
      //Abro a query com os itens do cupom que foi cancelado
      UClassCupomFiscal.AbrirQueryListaCupomFiscalItem(DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ID.AsInteger);

      if (DMCupomFiscal.fdqryLISTA_CUPOM_FISCAL_ITEM.RecordCount > 0) then
      begin
        //Posiciona no primeiro regitro
        DMCupomFiscal.fdqryLISTA_CUPOM_FISCAL_ITEM.First;
        while not(DMCupomFiscal.fdqryLISTA_CUPOM_FISCAL_ITEM.Eof) do
        begin
          UClassCupomFiscal.MovimentarEstoqueItem('C',
                                                  DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_CCF.AsString,
                                                  DMCupomFiscal.fdqryLISTA_CUPOM_FISCAL_ITEMCFII_ITEM_IMPORTADO.AsString,
                                                  DMCupomFiscal.fdqryLISTA_CUPOM_FISCAL_ITEMCFII_CUPOM_FISCAL.AsInteger,
                                                  DMCupomFiscal.fdqryLISTA_CUPOM_FISCAL_ITEMCFII_SEQUENCIAL.AsInteger,
                                                  DMCupomFiscal.fdqryLISTA_CUPOM_FISCAL_ITEMCFII_PRODUTO.AsInteger,
                                                  0,
                                                  DMCupomFiscal.fdqryLISTA_CUPOM_FISCAL_ITEMCFII_QUANTIDADE.AsCurrency);
          DMCupomFiscal.fdqryLISTA_CUPOM_FISCAL_ITEM.Next;
        end;
      end;
    finally
      UClassCupomFiscal.FecharQueryListaCupomFiscalItem();
    end;

  finally

    //Volto o timeout para o configurado
    DMCupomFiscal.ECFImpressora.TimeOut := vOldTimeOut;

    // Fechar e gravar
    UClassCupomFiscal.GravarFecharTabelas;
  end;
end;

procedure EmitirReducaoZ();
begin
  // Emitir Redução Z na ECF
  UClassECF.EmitirReducaoZ();
end;

// Item
procedure AbrirQueryItem(pCupom, pSeq: integer);
begin
  // Abrir Query para manutenção de Cupom Fiscal
  DMCupomfiscal.fdqryTB_CUPOM_FISCAL_ITEM.Close;
  DMCupomfiscal.fdqryTB_CUPOM_FISCAL_ITEM.SQL.Clear;
  DMCupomfiscal.fdqryTB_CUPOM_FISCAL_ITEM.SQL.Add(' select                                                                             ');
  DMCupomfiscal.fdqryTB_CUPOM_FISCAL_ITEM.SQL.Add('     tb_cupom_fiscal_item.cfii_empresa,                                             ');
  DMCupomfiscal.fdqryTB_CUPOM_FISCAL_ITEM.SQL.Add('     tb_cupom_fiscal_item.cfii_cupom_fiscal,                                        ');
  DMCupomfiscal.fdqryTB_CUPOM_FISCAL_ITEM.SQL.Add('     tb_cupom_fiscal_item.cfii_sequencial,                                          ');
  DMCupomfiscal.fdqryTB_CUPOM_FISCAL_ITEM.SQL.Add('     tb_cupom_fiscal_item.cfii_produto,                                             ');
  DMCupomfiscal.fdqryTB_CUPOM_FISCAL_ITEM.SQL.Add('     tb_cupom_fiscal_item.cfii_unidade,                                             ');
  DMCupomfiscal.fdqryTB_CUPOM_FISCAL_ITEM.SQL.Add('     tb_cupom_fiscal_item.cfii_quantidade,                                          ');
  DMCupomfiscal.fdqryTB_CUPOM_FISCAL_ITEM.SQL.Add('     tb_cupom_fiscal_item.cfii_volumes,                                             ');
  DMCupomfiscal.fdqryTB_CUPOM_FISCAL_ITEM.SQL.Add('     tb_cupom_fiscal_item.cfii_valor_unitario,                                      ');
  DMCupomfiscal.fdqryTB_CUPOM_FISCAL_ITEM.SQL.Add('     tb_cupom_fiscal_item.cfii_situacao,                                            ');
  DMCupomfiscal.fdqryTB_CUPOM_FISCAL_ITEM.SQL.Add('     tb_cupom_fiscal_item.cfii_sub_total,                                           ');
  DMCupomfiscal.fdqryTB_CUPOM_FISCAL_ITEM.SQL.Add('     tb_cupom_fiscal_item.cfii_valor_total,                                         ');
  DMCupomfiscal.fdqryTB_CUPOM_FISCAL_ITEM.SQL.Add('     tb_cupom_fiscal_item.cfii_indicador_desconto,                                  ');
  DMCupomfiscal.fdqryTB_CUPOM_FISCAL_ITEM.SQL.Add('     tb_cupom_fiscal_item.cfii_indicador_acrescimo,                                 ');
  DMCupomfiscal.fdqryTB_CUPOM_FISCAL_ITEM.SQL.Add('     tb_cupom_fiscal_item.cfii_valor_desconto,                                      ');
  DMCupomfiscal.fdqryTB_CUPOM_FISCAL_ITEM.SQL.Add('     tb_cupom_fiscal_item.cfii_valor_acrescimo,                                     ');
  DMCupomfiscal.fdqryTB_CUPOM_FISCAL_ITEM.SQL.Add('     tb_cupom_fiscal_item.cfii_tributacao,                                          ');
  DMCupomfiscal.fdqryTB_CUPOM_FISCAL_ITEM.SQL.Add('     tb_cupom_fiscal_item.cfii_aliquota,                                            ');
  DMCupomfiscal.fdqryTB_CUPOM_FISCAL_ITEM.SQL.Add('     tb_cupom_fiscal_item.cfii_produto_digitado,                                    ');
  DMCupomfiscal.fdqryTB_CUPOM_FISCAL_ITEM.SQL.Add('     tb_cupom_fiscal_item.cfii_imposto_valor,                                       ');
  DMCupomfiscal.fdqryTB_CUPOM_FISCAL_ITEM.SQL.Add('     tb_cupom_fiscal_item.cfii_imposto_estadual,                                    ');
  DMCupomfiscal.fdqryTB_CUPOM_FISCAL_ITEM.SQL.Add('     tb_cupom_fiscal_item.cfii_imposto_municipal,                                   ');
  DMCupomfiscal.fdqryTB_CUPOM_FISCAL_ITEM.SQL.Add('     tb_cupom_fiscal_item.cfii_status_item,                                         ');
  DMCupomfiscal.fdqryTB_CUPOM_FISCAL_ITEM.SQL.Add('     tb_cupom_fiscal_item.cfii_icms_valor                                           ');
  DMCupomfiscal.fdqryTB_CUPOM_FISCAL_ITEM.SQL.Add(' from tb_cupom_fiscal_item                                                          ');
  DMCupomfiscal.fdqryTB_CUPOM_FISCAL_ITEM.SQL.Add(' where                                                                              ');
  DMCupomfiscal.fdqryTB_CUPOM_FISCAL_ITEM.SQL.Add('    (                                                                               ');
  DMCupomfiscal.fdqryTB_CUPOM_FISCAL_ITEM.SQL.Add('       (tb_cupom_fiscal_item.cfii_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')');
  DMCupomfiscal.fdqryTB_CUPOM_FISCAL_ITEM.SQL.Add('    and                                                                                 ');
  DMCupomfiscal.fdqryTB_CUPOM_FISCAL_ITEM.SQL.Add('       (tb_cupom_fiscal_item.cfii_cupom_fiscal = ' + IntToStr(pCupom) + ')');

  if (pSeq > 0) then
  begin
    DMCupomfiscal.fdqryTB_CUPOM_FISCAL_ITEM.SQL.Add('    and                                                                               ');
    DMCupomfiscal.fdqryTB_CUPOM_FISCAL_ITEM.SQL.Add('       (tb_cupom_fiscal_item.cfii_sequencial = ' + IntToStr(pSeq) + ')');
  end;

  DMCupomfiscal.fdqryTB_CUPOM_FISCAL_ITEM.SQL.Add('    )                                                                               ');
  DMCupomfiscal.fdqryTB_CUPOM_FISCAL_ITEM.Open();
end;

procedure AbrirQueryListaItem(pAbertura: TParametro);
begin
  // Abrir Query para manutenção de Cupom Fiscal
  DMCupomfiscal.fdqryLISTA_CUPOM_ITENS.Close;
  DMCupomfiscal.fdqryLISTA_CUPOM_ITENS.ParamByName('cfii_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCupomfiscal.fdqryLISTA_CUPOM_ITENS.ParamByName('cfii_cupom_fiscal').AsInteger := pAbertura.pInteger01;
  DMCupomfiscal.fdqryLISTA_CUPOM_ITENS.Open;
end;

procedure AbrirQueryListaItemVendidos(pIdCupom: Integer);
begin
  // Abrir Query para manutenção de Cupom Fiscal
  DMCupomfiscal.fdqryLISTA_ITENS_VENDIDOS.Close;
  DMCupomfiscal.fdqryLISTA_ITENS_VENDIDOS.ParamByName('cfii_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCupomfiscal.fdqryLISTA_ITENS_VENDIDOS.ParamByName('cfii_cupom_fiscal').AsInteger := pIdCupom;
  DMCupomfiscal.fdqryLISTA_ITENS_VENDIDOS.Open;
end;

procedure IncluirCupomFiscalItem(pObjProduto: TProduto; pQtde: Real; pProdutoDigitado, vStatusItem, pImportado: string; pVendedor: Integer = 0);
var
  vSeqItem: Integer;
  vValorICMS, vImposto, vValorImposto, vImpostoEst, vValorImpostoEst, vImpostoMun, vValorImpostoMun: Currency;
  vNCM : TNCM;
  vPrdCest, vPrdNCM: string;
  Query: TFDQuery;
  ParametroAberturaItens: TParametro;
begin
  vSeqItem         := 0;
  vValorICMS       := 0;
  vImposto         := 0;
  vValorImposto    := 0;
  vImpostoEst      := 0;
  vValorImpostoEst := 0;
  vImpostoMun      := 0;
  vValorImpostoMun := 0;
  vPrdCest         := EmptyStr;
  vPrdNCM          := EmptyStr;
  Try
    if (pObjProduto.PrdProdTributo.PrdtCest <> EmptyStr) then
      vPrdCest := '#' + pObjProduto.PrdProdTributo.PrdtCest + '#';

    if (pObjProduto.PrdNCM <> EmptyStr) then
    begin
      if (vPrdCest = EmptyStr) then
        vPrdNCM := '#' + pObjProduto.PrdNCM + '#'
      else
        vPrdNCM := pObjProduto.PrdNCM + '#';
    end;

    UClassECF.VenderItemCupomFiscal(Copy(Trim(pProdutoDigitado),1,13),
                                    (vPrdCest + vPrdNCM + Trim(pObjProduto.PrdDescricao)),
                                    pObjProduto.PrdProdTributo.PrdtTributacaoECF,
                                    pObjProduto.PrdUNVenda,
                                    '$',
                                    'D',
                                    pQtde,
                                    TGlobal.GetInstance.Arredondar(pObjProduto.PrdPrecoVenda, 2),
                                    0
                                   );

    //Busco os dados do NCM
    vNCM := UClassNCM.RetornarDadosNCM(pObjProduto.PrdNCM);
    //Pego a aliquota do imposto aproximado se não achar eu jogo 32.09%
    if (vNCM.NcmCodigo <> EmptyStr) then
    begin
      vImposto    := vNCM.NcmAliqNac;
      vImpostoEst := vNCM.NcmAliqEst;
      vImpostoMun := vNCM.NcmAliqMun;
    end
    else
    begin
      vImposto := 32.09;
      vImpostoEst := 18;
      vImpostoMun := 0;
    end;

    //Calculo o imposto aproximado
    if (vImposto > 0) then
      vValorImposto    := TGlobal.GetInstance.Arredondar(((((pQtde * pObjProduto.PrdPrecoVenda) * vImposto) / 100) - 0.005), 2);
    if (vImpostoEst > 0) then
      vValorImpostoEst := TGlobal.GetInstance.Arredondar(((((pQtde * pObjProduto.PrdPrecoVenda) * vImpostoEst) / 100) - 0.005), 2);
    if (vImpostoMun > 0) then
      vValorImpostoMun := TGlobal.GetInstance.Arredondar(((((pQtde * pObjProduto.PrdPrecoVenda) * vImpostoMun) / 100) - 0.005), 2);
    //Calculo o valor do icms
    if (pObjProduto.PrdProdTributo.PrdtIcmsAliq > 0) then
      vValorICMS    := TGlobal.GetInstance.Arredondar(((((pQtde * pObjProduto.PrdPrecoVenda) * pObjProduto.PrdProdTributo.PrdtIcmsAliq) / 100) - 0.005), 2);

    //Pego a sequencia do item no cupom
    vSeqItem := UClassCupomFiscal.SequencialCupomFiscalItem(DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ECF.AsInteger, DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ID.AsInteger);

    Query := TFDQuery.Create(nil);

      Query.Connection := DMBase.fdconBase;
      Query.Transaction := DMCupomFiscal.fdtrnsCupomFiscal;
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add(' Insert into TB_CUPOM_FISCAL_ITEM(CFII_EMPRESA,               ');
      Query.SQL.Add('                                  CFII_CUPOM_FISCAL,          ');
      Query.SQL.Add('                                  CFII_SEQUENCIAL,            ');
      Query.SQL.Add('                                  CFII_PRODUTO,               ');
      Query.SQL.Add('                                  CFII_UNIDADE,               ');
      Query.SQL.Add('                                  CFII_QUANTIDADE,            ');
      Query.SQL.Add('                                  CFII_VOLUMES,               ');
      Query.SQL.Add('                                  CFII_VALOR_UNITARIO,        ');
      Query.SQL.Add('                                  CFII_SITUACAO,              ');
      Query.SQL.Add('                                  CFII_SUB_TOTAL,             ');
      Query.SQL.Add('                                  CFII_VALOR_TOTAL,           ');
      Query.SQL.Add('                                  CFII_TRIBUTACAO,            ');
      Query.SQL.Add('                                  CFII_ALIQUOTA,              ');
      Query.SQL.Add('                                  CFII_PRODUTO_DIGITADO,      ');
      Query.SQL.Add('                                  CFII_ICMS_VALOR,            ');
      Query.SQL.Add('                                  CFII_IMPOSTO_VALOR,         ');
      Query.SQL.Add('                                  CFII_IMPOSTO_ESTADUAL,      ');

      if (TConfiguracaoECF.GetInstance.ECFRestaurante = 'S') then
        Query.SQL.Add('                                  CFII_VENDEDOR,            ');

      Query.SQL.Add('                                  CFII_STATUS_ITEM,           ');
      Query.SQL.Add('                                  CFII_ITEM_IMPORTADO,        ');
      Query.SQL.Add('                                  CFII_IMPOSTO_MUNICIPAL)     ');
      Query.SQL.Add('                           values (:CFII_EMPRESA,             ');
      Query.SQL.Add('                                  :CFII_CUPOM_FISCAL,         ');
      Query.SQL.Add('                                  :CFII_SEQUENCIAL,           ');
      Query.SQL.Add('                                  :CFII_PRODUTO,              ');
      Query.SQL.Add('                                  :CFII_UNIDADE,              ');
      Query.SQL.Add('                                  :CFII_QUANTIDADE,           ');
      Query.SQL.Add('                                  :CFII_VOLUMES,              ');
      Query.SQL.Add('                                  :CFII_VALOR_UNITARIO,       ');
      Query.SQL.Add('                                  :CFII_SITUACAO,             ');
      Query.SQL.Add('                                  :CFII_SUB_TOTAL,            ');
      Query.SQL.Add('                                  :CFII_VALOR_TOTAL,          ');
      Query.SQL.Add('                                  :CFII_TRIBUTACAO,           ');
      Query.SQL.Add('                                  :CFII_ALIQUOTA,             ');
      Query.SQL.Add('                                  :CFII_PRODUTO_DIGITADO,     ');
      Query.SQL.Add('                                  :CFII_ICMS_VALOR,           ');
      Query.SQL.Add('                                  :CFII_IMPOSTO_VALOR,        ');
      Query.SQL.Add('                                  :CFII_IMPOSTO_ESTADUAL,     ');

      if (TConfiguracaoECF.GetInstance.ECFRestaurante = 'S') then
        Query.SQL.Add('                                  :CFII_VENDEDOR,           ');

      Query.SQL.Add('                                  :CFII_STATUS_ITEM,          ');
      Query.SQL.Add('                                  :CFII_ITEM_IMPORTADO,       ');
      Query.SQL.Add('                                  :CFII_IMPOSTO_MUNICIPAL)    ');

      // Prencher Parametros
      Query.ParamByName('CFII_EMPRESA').AsInteger            := TGlobal.GetInstance.EmpId;
      Query.ParamByName('CFII_CUPOM_FISCAL').AsInteger       := DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ID.AsInteger;
      Query.ParamByName('CFII_SEQUENCIAL').AsInteger         := vSeqItem;
      Query.ParamByName('CFII_PRODUTO').AsInteger            := pObjProduto.PrdID;
      Query.ParamByName('CFII_UNIDADE').AsString             := pObjProduto.PrdUNVenda;
      Query.ParamByName('CFII_QUANTIDADE').AsCurrency        := pQtde;
      Query.ParamByName('CFII_VOLUMES').AsInteger            := 1;
      Query.ParamByName('CFII_VALOR_UNITARIO').AsCurrency    := TGlobal.GetInstance.Arredondar(pObjProduto.PrdPrecoVenda, 2);
      Query.ParamByName('CFII_SITUACAO').AsString            := 'A';

      if (TConfiguracaoECF.GetInstance.ECFModelo = 12) or (TConfiguracaoECF.GetInstance.ECFModelo = 13) then
      begin
        Query.ParamByName('CFII_SUB_TOTAL').AsCurrency   := TGlobal.GetInstance.Arredondar((((pQtde * TGlobal.GetInstance.Arredondar(pObjProduto.PrdPrecoVenda, 2)))), 2);
        Query.ParamByName('CFII_VALOR_TOTAL').AsCurrency := TGlobal.GetInstance.Arredondar((((pQtde * TGlobal.GetInstance.Arredondar(pObjProduto.PrdPrecoVenda, 2)))), 2);
      end
      else
      begin
        Query.ParamByName('CFII_SUB_TOTAL').AsCurrency   := TGlobal.GetInstance.Arredondar((((pQtde * TGlobal.GetInstance.Arredondar(pObjProduto.PrdPrecoVenda, 2))) - 0.005), 2);
        Query.ParamByName('CFII_VALOR_TOTAL').AsCurrency := TGlobal.GetInstance.Arredondar((((pQtde * TGlobal.GetInstance.Arredondar(pObjProduto.PrdPrecoVenda, 2))) - 0.005), 2);
      end;

      Query.ParamByName('CFII_TRIBUTACAO').AsString           := pObjProduto.PrdProdTributo.PrdtTributacaoECF;
      Query.ParamByName('CFII_ALIQUOTA').AsCurrency           := pObjProduto.PrdProdTributo.PrdtIcmsAliq;
      Query.ParamByName('CFII_PRODUTO_DIGITADO').AsString     := pProdutoDigitado;
      Query.ParamByName('CFII_ICMS_VALOR').AsCurrency         := vValorICMS;
      Query.ParamByName('CFII_IMPOSTO_VALOR').AsCurrency      := vValorImposto;
      Query.ParamByName('CFII_IMPOSTO_ESTADUAL').AsCurrency   := vValorImpostoEst;
      Query.ParamByName('CFII_STATUS_ITEM').AsString          := vStatusItem;
      Query.ParamByName('CFII_ITEM_IMPORTADO').AsString       := pImportado;
      Query.ParamByName('CFII_IMPOSTO_MUNICIPAL').AsCurrency  := vValorImpostoMun;

      if (TConfiguracaoECF.GetInstance.ECFRestaurante = 'S') then
        Query.ParamByName('CFII_VENDEDOR').AsInteger  := pVendedor;

//    raise Exception.Create(Query.SQL.Text);

    Query.ExecSQL;
    Query.Close;

    DMCupomfiscal.fdqryTB_CUPOM_FISCAL.Post;

    //Abrir query de itens de cupons
    ParametroAberturaItens.pInteger02 := DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ID.AsInteger;
    ParametroAberturaItens.pInteger03 := vSeqItem;

    //Abrir query itens
    AbrirQueryItem(DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ID.AsInteger,
                   vSeqItem);

    DMCupomfiscal.fdqryTB_CUPOM_FISCAL.Edit;

    //Incluir itens no nota de venda a consumidor
    if (DMCupomfiscal.fdqryTB_CUPOM_FISCALCFI_NR_NF.AsInteger > 0) then
    begin
      DMNotaSerieD.fdqryTB_NOTA_SERIE_D_ITEM.Insert;
        DMNotaSerieD.fdqryTB_NOTA_SERIE_D_ITEMNFCI_EMPRESA.AsInteger            := TGlobal.GetInstance.EmpId;
        DMNotaSerieD.fdqryTB_NOTA_SERIE_D_ITEMNFCI_NUMERO_NOTA.AsInteger        := DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_NR_NF.AsInteger;
        DMNotaSerieD.fdqryTB_NOTA_SERIE_D_ITEMNFCI_SEQUENCIA.AsInteger          := vSeqItem;
        DMNotaSerieD.fdqryTB_NOTA_SERIE_D_ITEMNFCI_PRODUTO.AsInteger            := pObjProduto.PrdID;
        DMNotaSerieD.fdqryTB_NOTA_SERIE_D_ITEMNFCI_UNIDADE.AsString             := pObjProduto.PrdUNVenda;
        DMNotaSerieD.fdqryTB_NOTA_SERIE_D_ITEMNFCI_QUANTIDADE.AsFloat           := pQtde;
        DMNotaSerieD.fdqryTB_NOTA_SERIE_D_ITEMNFCI_VALOR_UNITARIO.AsCurrency    := TGlobal.GetInstance.Arredondar(pObjProduto.PrdPrecoVenda, 2);
        DMNotaSerieD.fdqryTB_NOTA_SERIE_D_ITEMNFCI_SITUACAO.AsString            := 'A';
        DMNotaSerieD.fdqryTB_NOTA_SERIE_D_ITEMNFCI_SUB_TOTAL.AsCurrency         := TGlobal.GetInstance.Arredondar((((pQtde * TGlobal.GetInstance.Arredondar(pObjProduto.PrdPrecoVenda, 2))) - 0.005), 2);
        DMNotaSerieD.fdqryTB_NOTA_SERIE_D_ITEMNFCI_VALOR_TOTAL.AsCurrency       := TGlobal.GetInstance.Arredondar((((pQtde * TGlobal.GetInstance.Arredondar(pObjProduto.PrdPrecoVenda, 2))) - 0.005), 2);
        DMNotaSerieD.fdqryTB_NOTA_SERIE_D_ITEMNFCI_TRIBUTACAO.AsString          := pObjProduto.PrdProdTributo.PrdtTributacaoECF;
        DMNotaSerieD.fdqryTB_NOTA_SERIE_D_ITEMNFCI_ALIQUOTA.AsCurrency          := pObjProduto.PrdProdTributo.PrdtIcmsAliq;
        DMNotaSerieD.fdqryTB_NOTA_SERIE_D_ITEMNFCI_ICMS_VALOR.AsCurrency        := vValorICMS;
      DMNotaSerieD.fdqryTB_NOTA_SERIE_D_ITEM.Post;
      DMNotaSerieD.fdqryTB_NOTA_SERIE_D.Post;
      DMNotaSerieD.fdqryTB_NOTA_SERIE_D.Edit;
      UClassNotaSerieD.CalcularSerieD;
    end;

    // Movimentar Estoque
    UClassCupomFiscal.MovimentarEstoqueItem('I',
                                            DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_CCF.AsString,
                                            pImportado,
                                            DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ID.AsInteger,
                                            vSeqItem,
                                            pObjProduto.PrdID,
                                            0,
                                            pObjProduto.PrdQtdeEstoque);

    // 5 - Aplicar um commit não cíclico
    if (DMCupomfiscal.fdtrnsCupomFiscal.Active) then
      DMCupomfiscal.fdtrnsCupomFiscal.CommitRetaining;
  finally
    FreeAndNil(vNCM);
  end;
end;

function SequencialCupomFiscalItem(pECF, pCupomFiscal: Integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCupomFiscal.fdtrnsCupomFiscal;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_cupom_fiscal_item.cfii_sequencial), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_cupom_fiscal_item                                                   ');
    Query.SQL.Add('where                                                                              ');
    Query.SQL.Add('  (tb_cupom_fiscal_item.cfii_empresa = :cfii_empresa) and                     ');
    Query.SQL.Add('  (tb_cupom_fiscal_item.cfii_cupom_fiscal = :cfii_cupom_fiscal) ');
    Query.ParamByName('cfii_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('cfii_cupom_fiscal').AsInteger := pCupomFiscal;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

procedure CancelarCupomFiscalItem(pItem: integer);
begin
  // Cancelar Item na ECF
  UClassECF.CancelaItemCupomFiscal(pItem);

  DMCupomFiscal.fdqryLISTA_CUPOM_ITENS.Edit;
    DMCupomFiscal.fdqryLISTA_CUPOM_ITENSCFII_SITUACAO.AsString := 'C';
  DMCupomFiscal.fdqryLISTA_CUPOM_ITENS.Post;

  // Movimentar Estoque
  UClassCupomFiscal.MovimentarEstoqueItem('C',
                                          DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_CCF.AsString,
                                          DMCupomFiscal.fdqryLISTA_CUPOM_ITENSCFII_ITEM_IMPORTADO.AsString,
                                          DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ID.AsInteger,
                                          pItem,
                                          DMCupomFiscal.fdqryLISTA_CUPOM_ITENSCFII_PRODUTO.AsInteger,
                                          0,
                                          DMCupomFiscal.fdqryLISTA_CUPOM_ITENSCFII_QUANTIDADE.AsFloat);

  DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEM.Filtered := False;
end;

procedure AcrescimoDescontoCupomFiscalItem(pAcresDesc, pIndicador: string; pValor: Currency; pSeq: Integer = 0);
var
  vValorAcreDesc: Currency;
begin
  vValorAcreDesc := 0;

  if (pIndicador = '%') then
    vValorAcreDesc := TGlobal.GetInstance.Arredondar((((DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEMCFII_VALOR_TOTAL.AsCurrency * pValor) / 100) - 0.005), 2)
  else
    vValorAcreDesc := TGlobal.GetInstance.Arredondar(pValor, 2);

  // Aplicar Acrescimo ou Desconto no item
  UClassECF.AcrescimoDescontoUltimoItem(pAcresDesc, '$', vValorAcreDesc);
  // Abrir Query itens
  UClassCupomFiscal.AbrirQueryItem(DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ID.AsInteger,
                                   pSeq);
  // Garantir que ponteiro esteja no ultimo Registro da Query (Ultimo item incluso)
  if (DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEM.Locate('CFII_EMPRESA; CFII_CUPOM_FISCAL; CFII_SEQUENCIAL', VarArrayOf([TGlobal.GetInstance.EmpId,
                                                                                                                     DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ID.AsInteger,
                                                                                                                     pSeq]), []))
  then
  begin
    //Atualiza dados desconto acrescimo
    DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEM.Edit;

    // Se for um desconto
    if (pAcresDesc = 'D') then
    begin
      DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEMCFII_INDICADOR_DESCONTO.AsString := '$';
      DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEMCFII_VALOR_DESCONTO.AsCurrency   := vValorAcreDesc;
      DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEMCFII_VALOR_TOTAL.AsCurrency      := TGlobal.GetInstance.Arredondar(DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEMCFII_SUB_TOTAL.AsCurrency - vValorAcreDesc, 2);

      //Desconto Serie D
      if (DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_NR_NF.AsInteger > 0) then
      begin
        if (DMNotaSerieD.fdqryTB_NOTA_SERIE_D_ITEM.Locate('NFCI_EMPRESA; NFCI_NUMERO_NOTA; NFCI_SEQUENCIA', VarArrayOf([TGlobal.GetInstance.EmpId,
                                                                                                                           DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_NR_NF.AsInteger,
                                                                                                                           DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEMCFII_SEQUENCIAL.AsInteger]), []))
        then
        begin
          DMNotaSerieD.fdqryTB_NOTA_SERIE_D_ITEM.Edit;
            DMNotaSerieD.fdqryTB_NOTA_SERIE_D_ITEMNFCI_VALOR_DESCONTO.AsCurrency   := vValorAcreDesc;
          DMNotaSerieD.fdqryTB_NOTA_SERIE_D_ITEM.Post;
        end;
      end;
    end
    else
    // Se for um Acréscimo
    if (pAcresDesc = 'A') then
    begin
      DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEMCFII_INDICADOR_ACRESCIMO.AsString := '$';
      DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEMCFII_VALOR_ACRESCIMO.AsCurrency   := vValorAcreDesc;
      DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEMCFII_VALOR_TOTAL.AsCurrency      := TGlobal.GetInstance.Arredondar(DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEMCFII_SUB_TOTAL.AsCurrency + vValorAcreDesc, 2);

      //Desconto Serie D
      if (DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_NR_NF.AsInteger > 0) then
      begin
        if (DMNotaSerieD.fdqryTB_NOTA_SERIE_D_ITEM.Locate('NFCI_EMPRESA; NFCI_NUMERO_NOTA; NFCI_SEQUENCIA', VarArrayOf([TGlobal.GetInstance.EmpId,
                                                                                                                           DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_NR_NF.AsInteger,
                                                                                                                           DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEMCFII_SEQUENCIAL.AsInteger]), []))
        then
        begin
          DMNotaSerieD.fdqryTB_NOTA_SERIE_D_ITEM.Edit;
            DMNotaSerieD.fdqryTB_NOTA_SERIE_D_ITEMNFCI_VALOR_ACRESCIMO.AsCurrency   := vValorAcreDesc;
          DMNotaSerieD.fdqryTB_NOTA_SERIE_D_ITEM.Post;
        end;
      end;
    end;
    // Calcular Cupom Item
    UClassCupomFiscal.CalcularTotalCupomItem();

    // 5 - Aplicar um commit não cíclico
    DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEM.Post;

    if (DMCupomfiscal.fdtrnsCupomFiscal.Active) then
      DMCupomfiscal.fdtrnsCupomFiscal.CommitRetaining;
  end;
  // Calculat total do cupom
  UClassCupomFiscal.CalcularCupomFiscal;
  // Calcula total serie d
  if (DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_NR_NF.AsInteger > 0) then
    UClassNotaSerieD.CalcularSerieD;
end;

procedure AcrescimoDescontoCupomFiscal(pAcresDesc, pIndicador: string; pValor: Currency);
var
  vValorAcreDesc, vPorcentoValor: Currency;
begin
  vValorAcreDesc := 0;
  vPorcentoValor := 0;
  // Aplicar Acrescimo ou Desconto na ECF
  DMCupomFiscal.fdqryTB_CUPOM_FISCAL.Edit;
  // Alimento as novas variaveis, para calculos posteriores
  vPorcentoValor := pValor;
  vValorAcreDesc := pValor;
  // Se for um desconto
  if (pAcresDesc = 'D') then
  begin
    if (pIndicador = '%') then
      vValorAcreDesc := TGlobal.GetInstance.Arredondar((((DMCupomFiscal.fdqryTB_CUPOM_FISCALFC_SUBTOTAL_CUPOM.AsCurrency * pValor) / 100) - 0.005), 2);
    DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_INDICADOR_DESCONTO.AsString := pIndicador;
    DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_DESCONTO_VALOR.AsCurrency   := vPorcentoValor;
    DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_VALOR_TOTAL.AsCurrency      := (DMCupomFiscal.fdqryTB_CUPOM_FISCALFC_SUBTOTAL_CUPOM.AsCurrency - vValorAcreDesc);
    DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_DESCONTO_TOTAL.AsCurrency   := vValorAcreDesc;
  end
  else
  // Se for um Acréscimo
  if (pAcresDesc = 'A') then
  begin
    if (pIndicador = '%') then
      vValorAcreDesc := TGlobal.GetInstance.Arredondar((((DMCupomFiscal.fdqryTB_CUPOM_FISCALFC_SUBTOTAL_CUPOM.AsCurrency * pValor) / 100) - 0.005), 2);
    DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_INDICADOR_ACRESCIMO.AsString := pIndicador;
    DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ACRESCIMO_VALOR.AsCurrency   := vPorcentoValor;
    DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_VALOR_TOTAL.AsCurrency       := (DMCupomFiscal.fdqryTB_CUPOM_FISCALFC_SUBTOTAL_CUPOM.AsCurrency + vValorAcreDesc);
    DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ACRESCIMO_TOTAL.AsCurrency   := vValorAcreDesc;
  end;
  // informo que o cupom está subtotalizado
  DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_SITUACAO.AsString := 'S';
  // Gravo para garantir os valores
  DMCupomFiscal.fdqryTB_CUPOM_FISCAL.Post;
  // Volto editando por causa do OnCalcField
  DMCupomFiscal.fdqryTB_CUPOM_FISCAL.Edit;
  // Aplicar um commit não cíclico
  if (DMCupomFiscal.fdtrnsCupomFiscal.Active) then
    DMCupomfiscal.fdtrnsCupomFiscal.CommitRetaining;
end;

procedure AbrirQuerySangriaSuprimento(pECF: Integer);
begin
  DMCupomfiscal.fdqryTB_ECF_SANGRIA_SUPRIMENTO.Close;
  DMCupomfiscal.fdqryTB_ECF_SANGRIA_SUPRIMENTO.ParamByName('cfss_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCupomfiscal.fdqryTB_ECF_SANGRIA_SUPRIMENTO.ParamByName('cfss_ecf').AsInteger := pECF;
  DMCupomfiscal.fdqryTB_ECF_SANGRIA_SUPRIMENTO.Open;
end;

procedure FecharQuerySangriaSuprimento();
begin
  DMCupomFiscal.fdqryTB_ECF_SANGRIA_SUPRIMENTO.Close;
end;

procedure IncluirSangriaSuprimento(pECF:Integer; pValor: Currency; pEspecieMoeda, pTipoOperacao, pDescricao: string);
begin
  // Abrir query
  AbrirQuerySangriaSuprimento(pECF);
  // Lanço os dados na tabela
  DMCupomfiscal.fdqryTB_ECF_SANGRIA_SUPRIMENTO.Insert;
    DMCupomfiscal.fdqryTB_ECF_SANGRIA_SUPRIMENTOCFSS_EMPRESA.AsInteger           := TGlobal.GetInstance.EmpId;
    DMCupomfiscal.fdqryTB_ECF_SANGRIA_SUPRIMENTOCFSS_ECF.AsInteger               := pECF;
    DMCupomfiscal.fdqryTB_ECF_SANGRIA_SUPRIMENTOCFSS_ID.AsInteger                := TGlobal.GetInstance.proximoID('TB_CUPOM_FISCAL_SAN_SUP');
    DMCupomfiscal.fdqryTB_ECF_SANGRIA_SUPRIMENTOCFSS_DATA_EMISSAO.AsDateTime     := DMCupomFiscal.ECFImpressora.DataMovimento;
    DMCupomfiscal.fdqryTB_ECF_SANGRIA_SUPRIMENTOCFSS_DT_LANCAMENTO.AsDateTime    := getNow;
    DMCupomfiscal.fdqryTB_ECF_SANGRIA_SUPRIMENTOCFSS_TIPO.AsString               := pTipoOperacao;
    DMCupomfiscal.fdqryTB_ECF_SANGRIA_SUPRIMENTOCFSS_ESPECIE_MOEDA.AsString      := pEspecieMoeda;
    DMCupomfiscal.fdqryTB_ECF_SANGRIA_SUPRIMENTOCFSS_VALOR.AsCurrency            := pValor;
    DMCupomfiscal.fdqryTB_ECF_SANGRIA_SUPRIMENTOCFSS_COO.AsString                := DMCupomFiscal.ECFImpressora.NumCOO;
    DMCupomfiscal.fdqryTB_ECF_SANGRIA_SUPRIMENTOCFSS_GNF.AsString                := DMCupomFiscal.ECFImpressora.NumGNF;
    DMCupomfiscal.fdqryTB_ECF_SANGRIA_SUPRIMENTOCFSS_CON.AsString                := DMCupomFiscal.ECFImpressora.NumGNFC;
    DMCupomfiscal.fdqryTB_ECF_SANGRIA_SUPRIMENTOCFSS_USUARIO.AsInteger           := TGlobal.GetInstance.UsuId;
    DMCupomfiscal.fdqryTB_ECF_SANGRIA_SUPRIMENTOCFSS_STATUS.AsString             := 'A';
    DMCupomfiscal.fdqryTB_ECF_SANGRIA_SUPRIMENTOCFSS_OBS.AsString                := pDescricao;
  DMCupomfiscal.fdqryTB_ECF_SANGRIA_SUPRIMENTO.Post;
end;

procedure CalcularTotalCupomItem();
var
  vValorAcrescimo, vValorDesconto: Currency;
begin
   vValorAcrescimo := 0;
  // Sub Total
  DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEMCFII_SUB_TOTAL.AsCurrency := TGlobal.GetInstance.Arredondar(((DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEMCFII_QUANTIDADE.AsFloat
                                                                      * DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEMCFII_VALOR_UNITARIO.AsCurrency) - 0.005), 2);
  // Calcular Desconto em porcentagem '%' - Percentual
  if (DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEMCFII_INDICADOR_DESCONTO.AsString = '%') then
    vValorDesconto := TGlobal.GetInstance.Arredondar((((DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEMCFII_SUB_TOTAL.AsCurrency
                      * DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEMCFII_VALOR_DESCONTO.AsCurrency) / 100) - 0.005), 2)
  else // Desconto em valor '$' - Valor
    vValorDesconto := DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEMCFII_VALOR_DESCONTO.AsCurrency;
  // Calcular Acrescimo em porcentagem '%' - Percentual
  if (DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEMCFII_INDICADOR_ACRESCIMO.AsString = '%') then
    vValorAcrescimo := TGlobal.GetInstance.Arredondar((((DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEMCFII_SUB_TOTAL.AsCurrency
                      * DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEMCFII_VALOR_ACRESCIMO.AsCurrency) / 100) - 0.005), 2)
  else // Acrescimo em Valor '$' - Valor
    vValorAcrescimo := DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEMCFII_VALOR_ACRESCIMO.AsCurrency;
  // Valor Total = Sub Total + Acrescimo - Dsconto
  DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEMCFII_VALOR_TOTAL.AsCurrency := (DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEMCFII_SUB_TOTAL.AsCurrency + vValorAcrescimo - vValorDesconto);
end;

procedure AbrirQueryPesquisaProduto();
begin
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.Close;
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.ParamByName('pPreoPadrao').AsString := TConfiguracaoECF.GetInstance.ECFPrecoPadrao;
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.Open();
end;

procedure FecharQueryPesquisaProduto();
begin
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.Close;
end;

procedure PesquisarProduto(pValor: String);
begin
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.Close;
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.SQL.Clear;
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.SQL.Add(' select                                                                                                                                                       ');
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.SQL.Add('    tb_produto.prd_empresa,                                                                                                                                   ');
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.SQL.Add('    tb_produto.prd_status,                                                                                                                                    ');
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.SQL.Add('    tb_produto.prd_id,                                                                                                                                        ');
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.SQL.Add('    tb_produto.prd_descricao,                                                                                                                                 ');
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.SQL.Add('    tb_produto.prd_preco_venda,                                                                                                                               ');
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.SQL.Add('    tb_produto.prd_un_venda,                                                                                                                                  ');
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.SQL.Add('    case when (select coalesce (produto_estoque, 0) from sp_produto_estoque_nf (tb_produto.prd_empresa, tb_produto.prd_id, current_date)) >= 0                ');
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.SQL.Add('         then (select coalesce (produto_estoque, 0) from sp_produto_estoque_nf (tb_produto.prd_empresa, tb_produto.prd_id, current_date))                     ');
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.SQL.Add('         else 0                                                                                                                                               ');
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.SQL.Add('    end as estoque_produto,                                                                                                                                   ');
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.SQL.Add('    (select first 1 tb_prod_codigo_barras.prdc_cod_barras                                                                                                     ');
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.SQL.Add('     from tb_prod_codigo_barras                                                                                                                               ');
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.SQL.Add('     where                                                                                                                                                    ');
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.SQL.Add('     (tb_prod_codigo_barras.prdc_empresa = :prd_empresa)                                                                                                      ');
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.SQL.Add('     and                                                                                                                                                      ');
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.SQL.Add('     (tb_prod_codigo_barras.prdc_produto = tb_produto.prd_id)                                                                                                 ');
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.SQL.Add('     and                                                                                                                                                      ');
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.SQL.Add('    (tb_prod_codigo_barras.prdc_principal =  ''S'')) as prd_cod_barras,                                                                                       ');
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.SQL.Add('    tb_produto_tributo.prdt_icms_cst,                                                                                                                         ');
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.SQL.Add('    tb_produto_tributo.prdt_icms_aliq,                                                                                                                        ');
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.SQL.Add('    case :pPrecoPadrao when ''C'' then tb_produto.prd_preco_custo                                                                                             ');
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.SQL.Add('                                  else tb_produto.prd_preco_venda                                                                                              ');
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.SQL.Add('    end as prd_preco_padrao                                                                                                                                   ');
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.SQL.Add('from tb_produto                                                                                                                                               ');
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.SQL.Add('   left outer join tb_produto_tributo on (tb_produto.prd_empresa = tb_produto_tributo.prdt_empresa) and (tb_produto.prd_id = tb_produto_tributo.prdt_produto) ');
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.SQL.Add('where                                                                                                                                                         ');
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.SQL.Add('  (tb_produto.prd_empresa = :prd_empresa)                                                                                                                     ');
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.SQL.Add(' and                                                                                                                                                          ');
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.SQL.Add('  (tb_produto.prd_status <> ''I'')                                                                                                                            ');
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.SQL.Add(' and (                                                                                                                                                        ');
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.SQL.Add('      (tb_produto.prd_descricao like ' + QuotedStr('%' + pValor + '%') + ')                                                                                   ');
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.SQL.Add(' or (tb_produto.prd_id like ' + QuotedStr('%' + pValor + '%') + ')                                                                                            ' );
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.SQL.Add(' or ((select first 1 tb_prod_codigo_barras.prdc_cod_barras                                                                                                    ');
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.SQL.Add('      from tb_prod_codigo_barras                                                                                                                              ');
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.SQL.Add('      where                                                                                                                                                   ');
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.SQL.Add('     (tb_prod_codigo_barras.prdc_empresa = :prd_empresa)                                                                                                      ');
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.SQL.Add('      and                                                                                                                                                     ');
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.SQL.Add('     (tb_prod_codigo_barras.prdc_produto = tb_produto.prd_id)                                                                                                 ');
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.SQL.Add('      and                                                                                                                                                     ');
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.SQL.Add('     (tb_prod_codigo_barras.prdc_principal =  ''S'')) like ' + QuotedStr('%' + pValor + '%') + ')                                                             ');
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.SQL.Add(' )                                                                                                                                                            ');
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.SQL.Add(' order by tb_produto.prd_descricao');
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.ParamByName('pPrecoPadrao').AsString := TConfiguracaoECF.GetInstance.ECFPrecoPadrao;
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.Open();
end;

procedure PesquisarProdutoCodigo(pValor: String);
begin
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.Close;
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.SQL.Clear;
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.SQL.Add(' select                                                                                                                                                       ');
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.SQL.Add('    tb_produto.prd_empresa,                                                                                                                                   ');
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.SQL.Add('    tb_produto.prd_status,                                                                                                                                    ');
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.SQL.Add('    tb_produto.prd_id,                                                                                                                                        ');
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.SQL.Add('    tb_produto.prd_descricao,                                                                                                                                 ');
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.SQL.Add('    tb_produto.prd_preco_venda,                                                                                                                               ');
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.SQL.Add('    tb_produto.prd_un_venda,                                                                                                                                  ');
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.SQL.Add('    case when (select coalesce (produto_estoque, 0) from sp_produto_estoque_nf (tb_produto.prd_empresa, tb_produto.prd_id, current_date)) >= 0                ');
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.SQL.Add('         then (select coalesce (produto_estoque, 0) from sp_produto_estoque_nf (tb_produto.prd_empresa, tb_produto.prd_id, current_date))                     ');
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.SQL.Add('         else 0                                                                                                                                               ');
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.SQL.Add('    end as estoque_produto,                                                                                                                                   ');
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.SQL.Add('    (select first 1 tb_prod_codigo_barras.prdc_cod_barras                                                                                                     ');
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.SQL.Add('     from tb_prod_codigo_barras                                                                                                                               ');
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.SQL.Add('     where                                                                                                                                                    ');
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.SQL.Add('     (tb_prod_codigo_barras.prdc_empresa = :prd_empresa)                                                                                                      ');
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.SQL.Add('     and                                                                                                                                                      ');
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.SQL.Add('     (tb_prod_codigo_barras.prdc_produto = tb_produto.prd_id)                                                                                                 ');
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.SQL.Add('     and                                                                                                                                                      ');
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.SQL.Add('    (tb_prod_codigo_barras.prdc_principal =  ''S'')) as prd_cod_barras,                                                                                       ');
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.SQL.Add('    tb_produto_tributo.prdt_icms_cst,                                                                                                                         ');
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.SQL.Add('    tb_produto_tributo.prdt_icms_aliq,                                                                                                                        ');
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.SQL.Add('    case :pPrecoPadrao when ''C'' then tb_produto.prd_preco_custo                                                                                             ');
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.SQL.Add('                                  else tb_produto.prd_preco_venda                                                                                             ');
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.SQL.Add('    end as prd_preco_padrao                                                                                                                                   ');
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.SQL.Add('from tb_produto                                                                                                                                               ');
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.SQL.Add('   left outer join tb_produto_tributo on (tb_produto.prd_empresa = tb_produto_tributo.prdt_empresa) and (tb_produto.prd_id = tb_produto_tributo.prdt_produto) ');
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.SQL.Add('where                                                                                                                                                         ');
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.SQL.Add('  (tb_produto.prd_empresa = :prd_empresa)                                                                                                                     ');
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.SQL.Add(' and                                                                                                                                                          ');
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.SQL.Add('  (tb_produto.prd_status <> ''I'')                                                                                                                            ');

  if (pValor <> EmptyStr) then
  begin
    DMCupomFiscal.fdqryPESQUISAR_PRODUTO.SQL.Add(' and                                                                                                                                                          ');
    DMCupomFiscal.fdqryPESQUISAR_PRODUTO.SQL.Add('  (tb_produto.prd_id = ' + QuotedStr(pValor) + ')                                                                                              ' );
  end;

  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.SQL.Add(' order by tb_produto.prd_descricao');
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.ParamByName('pPrecoPadrao').AsString := TConfiguracaoECF.GetInstance.ECFPrecoPadrao;
  DMCupomFiscal.fdqryPESQUISAR_PRODUTO.Open();
end;

// Finalizar Cupom
procedure AbrirQueryFormaPagtoECF(pECF: Integer);
begin
  DMCupomFiscal.fdqryPESQUISA_FORMA_PGTO.Close;
  DMCupomFiscal.fdqryPESQUISA_FORMA_PGTO.ParamByName('ecff_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCupomFiscal.fdqryPESQUISA_FORMA_PGTO.ParamByName('ecff_ecf').AsInteger := pECF;
  DMCupomFiscal.fdqryPESQUISA_FORMA_PGTO.Open;
end;

procedure AbrirQueryCupomParcela(pECF, pCupom: Integer);
begin
  DMCupomFiscal.fdqryTB_CUPOM_FISCAL_PARCELA.Close;
  DMCupomFiscal.fdqryTB_CUPOM_FISCAL_PARCELA.ParamByName('cfip_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCupomFiscal.fdqryTB_CUPOM_FISCAL_PARCELA.ParamByName('cfip_ecf').AsInteger := pECF;
  DMCupomFiscal.fdqryTB_CUPOM_FISCAL_PARCELA.ParamByName('cfip_cupom_fiscal').AsInteger := pCupom;
  DMCupomFiscal.fdqryTB_CUPOM_FISCAL_PARCELA.Open;
end;

procedure AbrirQueryPgtosEfetuados(pECF, pCupom: Integer);
begin
  DMCupomFiscal.fdqryTB_PGTO_EFETUADOS.Close;
    DMCupomFiscal.fdqryTB_PGTO_EFETUADOS.ParamByName('cfpg_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    DMCupomFiscal.fdqryTB_PGTO_EFETUADOS.ParamByName('cfpg_ecf').AsInteger := pECF;
    DMCupomFiscal.fdqryTB_PGTO_EFETUADOS.ParamByName('cfpg_cupom').AsInteger := pCupom;
  DMCupomFiscal.fdqryTB_PGTO_EFETUADOS.Open;
end;

procedure AbrirQueryListaPgtosEfetuados(pECF, pCupom: Integer);
begin
  DMCupomFiscal.fdqryLISTA_PGTO_EFETUADOS.Close;
    DMCupomFiscal.fdqryLISTA_PGTO_EFETUADOS.ParamByName('cfpg_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    DMCupomFiscal.fdqryLISTA_PGTO_EFETUADOS.ParamByName('cfpg_ecf').AsInteger := pECF;
    DMCupomFiscal.fdqryLISTA_PGTO_EFETUADOS.ParamByName('cfpg_cupom').AsInteger := pCupom;
  DMCupomFiscal.fdqryLISTA_PGTO_EFETUADOS.Open;
end;

procedure AbrirQueryRealizaPgtos(pECF, pCupom: Integer);
begin
  DMCupomFiscal.fdqryREALIZA_PGTO.Close;
    DMCupomFiscal.fdqryREALIZA_PGTO.ParamByName('cfpg_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    DMCupomFiscal.fdqryREALIZA_PGTO.ParamByName('cfpg_ecf').AsInteger := pECF;
    DMCupomFiscal.fdqryREALIZA_PGTO.ParamByName('cfpg_cupom').AsInteger := pCupom;
  DMCupomFiscal.fdqryREALIZA_PGTO.Open;
end;

procedure IncluirCupomPagamento(pValor: Currency);
var
  vPgtoIndice: string;
  vPgtoTEF: Boolean;
begin
  if (TConfiguracaoECF.GetInstance.ECFModelo = 12) or (TConfiguracaoECF.GetInstance.ECFModelo = 13) then
    vPgtoIndice := DMCupomFiscal.fdqryPESQUISA_FORMA_PGTOECFF_INDICE.AsString
  else
    vPgtoIndice :=  TGlobal.GetInstance.PreencherEspacoEsquerda(DMCupomFiscal.fdqryPESQUISA_FORMA_PGTOECFF_INDICE.AsString, '0', 2);

  if (DMCupomFiscal.fdqryPESQUISA_FORMA_PGTOECFF_TEF.AsString = 'S') then
    vPgtoTEF    := True
  else
    vPgtoTEF    := False;

  UClassECF.EfetuarPagamento(vPgtoIndice, '', pValor, vPgtoTEF);

  if not(DMCupomFiscal.fdqryTB_CUPOM_FISCAL_PARCELA.Active) then
    UClassCupomFiscal.AbrirQueryCupomParcela(DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ECF.AsInteger, DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ID.AsInteger);

  DMCupomFiscal.fdqryTB_CUPOM_FISCAL_PARCELA.Insert;
  DMCupomFiscal.fdqryTB_CUPOM_FISCAL_PARCELACFIP_EMPRESA.AsInteger      := TGlobal.GetInstance.EmpId;
  DMCupomFiscal.fdqryTB_CUPOM_FISCAL_PARCELACFIP_ECF.AsInteger          := DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ECF.AsInteger;
  DMCupomFiscal.fdqryTB_CUPOM_FISCAL_PARCELACFIP_CUPOM_FISCAL.AsInteger := DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ID.AsInteger;
  DMCupomFiscal.fdqryTB_CUPOM_FISCAL_PARCELACFIP_PARCELA.AsInteger      := UClassCupomFiscal.ProximaParcela(DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ECF.AsInteger, DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ID.AsInteger);
  DMCupomFiscal.fdqryTB_CUPOM_FISCAL_PARCELACFIP_FORMA_PAGTO.AsInteger  := DMCupomFiscal.fdqryPESQUISA_FORMA_PGTOECFF_ID.AsInteger;
  DMCupomFiscal.fdqryTB_CUPOM_FISCAL_PARCELACFIP_VALOR.AsCurrency       := TGlobal.GetInstance.Arredondar(pValor, 2);
  DMCupomFiscal.fdqryTB_CUPOM_FISCAL_PARCELACFIP_ESPECIE_MOEDA.AsString := DMCupomFiscal.fdqryPESQUISA_FORMA_PGTOECFF_ESPECIE_MOEDA.AsString;

   // 5 - Aplicar um commit não cíclico
  DMCupomFiscal.fdqryTB_CUPOM_FISCAL_PARCELA.Post;
  if (DMCupomfiscal.fdtrnsCupomFiscal.Active) then
    DMCupomfiscal.fdtrnsCupomFiscal.CommitRetaining;
end;

procedure IncluirCupomPagamentoTEF(pIndice, pTEF, pVlrDescAcre: string; pValor: Currency);
var
  vTEF: Boolean;
  vVlrDescAcre: Currency;
begin

  vTEF := False;

  if (pTEF = 'S') then
    vTEF := True;

  vVlrDescAcre := StrToCurr(TGlobal.GetInstance.RemovePalavra(pVlrDescAcre, '.'));

  UClassECF.EfetuarPagamento(pIndice, '', pValor, vTEF, vVlrDescAcre);

  if not(DMCupomFiscal.fdqryTB_CUPOM_FISCAL_PARCELA.Active) then
    UClassCupomFiscal.AbrirQueryCupomParcela(DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ECF.AsInteger, DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ID.AsInteger);

  DMCupomFiscal.fdqryTB_CUPOM_FISCAL_PARCELA.Insert;
    DMCupomFiscal.fdqryTB_CUPOM_FISCAL_PARCELACFIP_EMPRESA.AsInteger      := TGlobal.GetInstance.EmpId;
    DMCupomFiscal.fdqryTB_CUPOM_FISCAL_PARCELACFIP_ECF.AsInteger          := DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ECF.AsInteger;
    DMCupomFiscal.fdqryTB_CUPOM_FISCAL_PARCELACFIP_CUPOM_FISCAL.AsInteger := DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ID.AsInteger;
    DMCupomFiscal.fdqryTB_CUPOM_FISCAL_PARCELACFIP_PARCELA.AsInteger      := UClassCupomFiscal.ProximaParcela(DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ECF.AsInteger, DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ID.AsInteger);
    DMCupomFiscal.fdqryTB_CUPOM_FISCAL_PARCELACFIP_FORMA_PAGTO.AsInteger  := DMCupomFiscal.fdqryPESQUISA_FORMA_PGTOECFF_ID.AsInteger;
    DMCupomFiscal.fdqryTB_CUPOM_FISCAL_PARCELACFIP_VALOR.AsCurrency       := TGlobal.GetInstance.Arredondar(pValor, 2);
    DMCupomFiscal.fdqryTB_CUPOM_FISCAL_PARCELACFIP_ESPECIE_MOEDA.AsString := DMCupomFiscal.fdqryREALIZA_PGTOCFPG_ESPECIE_MOEDA.AsString;
  DMCupomFiscal.fdqryTB_CUPOM_FISCAL_PARCELA.Post;

  if (DMCupomfiscal.fdtrnsCupomFiscal.Active) then
    DMCupomfiscal.fdtrnsCupomFiscal.CommitRetaining;
end;

procedure IncluirCupomPagamentoEfetuado(pValor: Currency; pSaque: Currency);
begin
  try
    DMCupomFiscal.fdqryTB_PGTO_EFETUADOS.Insert;
      DMCupomFiscal.fdqryTB_PGTO_EFETUADOSCFPG_EMPRESA.AsInteger            := TGlobal.GetInstance.EmpId;
      DMCupomFiscal.fdqryTB_PGTO_EFETUADOSCFPG_ECF.AsInteger                := DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ECF.AsInteger;
      DMCupomFiscal.fdqryTB_PGTO_EFETUADOSCFPG_CUPOM_FISCAL.AsInteger       := DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ID.AsInteger;
      DMCupomFiscal.fdqryTB_PGTO_EFETUADOSCFPG_ORDEM.AsInteger              := UClassCupomFiscal.ProximaPgto(DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ECF.AsInteger, DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ID.AsInteger);
      DMCupomFiscal.fdqryTB_PGTO_EFETUADOSCFPG_FORMA_PGTO.AsInteger         := DMCupomFiscal.fdqryPESQUISA_FORMA_PGTOECFF_ID.AsInteger;
      DMCupomFiscal.fdqryTB_PGTO_EFETUADOSCFPG_ESPECIE_MOEDA.AsString       := DMCupomFiscal.fdqryPESQUISA_FORMA_PGTOECFF_ESPECIE_MOEDA.AsString;
      DMCupomFiscal.fdqryTB_PGTO_EFETUADOSCFPG_TEF.AsString                 := DMCupomFiscal.fdqryPESQUISA_FORMA_PGTOECFF_TEF.AsString;
      DMCupomFiscal.fdqryTB_PGTO_EFETUADOSCFPG_VALOR.AsCurrency             := DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_VALOR_TOTAL.AsCurrency;
      DMCupomFiscal.fdqryTB_PGTO_EFETUADOSCFPG_STATUS_TRANSACAO.AsString    := 'A';
      DMCupomFiscal.fdqryTB_PGTO_EFETUADOSCFPG_VALOR_TRANSACAO.AsCurrency   := TGlobal.GetInstance.Arredondar(pValor, 2);
      DMCupomFiscal.fdqryTB_PGTO_EFETUADOSCFPG_VALOR_SAQUE.AsCurrency       := TGlobal.GetInstance.Arredondar(pSaque, 2);
    DMCupomFiscal.fdqryTB_PGTO_EFETUADOS.Post;
  finally
    if (DMCupomfiscal.fdtrnsCupomFiscal.Active) then
      DMCupomfiscal.fdtrnsCupomFiscal.CommitRetaining;
    // Calcular Total
    UClassCupomFiscal.CalcularCupomFiscal;
    //Atualiza tabela
    UClassCupomFiscal.AbrirQueryListaPgtosEfetuados(TConfiguracaoECF.GetInstance.ECF_ID, DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ID.AsInteger);
  end;
end;

function ProximaParcela(pECF, pCupomFiscal: Integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCupomFiscal.fdtrnsCupomFiscal;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_cupom_fiscal_parcela.cfip_parcela), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_cupom_fiscal_parcela                                                  ');
    Query.SQL.Add('where                                                                              ');
    Query.SQL.Add('  (tb_cupom_fiscal_parcela.cfip_empresa = :cfip_empresa) and                     ');
    Query.SQL.Add('  (tb_cupom_fiscal_parcela.cfip_ecf     = :cfip_ecf) and                     ');
    Query.SQL.Add('  (tb_cupom_fiscal_parcela.cfip_cupom_fiscal = :cfip_cupom_fiscal) ');
    Query.ParamByName('cfip_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('cfip_ecf').AsInteger := pECF;
    Query.ParamByName('cfip_cupom_fiscal').AsInteger := pCupomFiscal;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

function ProximaPgto(pECF, pCupomFiscal: Integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCupomFiscal.fdtrnsCupomFiscal;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_cupom_fiscal_pgto.cfpg_ordem), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_cupom_fiscal_pgto                                               ');
    Query.SQL.Add('where                                                                   ');
    Query.SQL.Add('  (tb_cupom_fiscal_pgto.cfpg_empresa = :cfpg_empresa) and               ');
    Query.SQL.Add('  (tb_cupom_fiscal_pgto.cfpg_ecf     = :cfpg_ecf) and                   ');
    Query.SQL.Add('  (tb_cupom_fiscal_pgto.cfpg_cupom_fiscal = :cfpg_cupom)                ');
    Query.ParamByName('cfpg_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('cfpg_ecf').AsInteger     := pECF;
    Query.ParamByName('cfpg_cupom').AsInteger   := pCupomFiscal;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

procedure GerarFinanceiro(); // Gerar Financeiro para Clientes
var
  objRecebimento: TRecebimento;
  objRecebimentoItem: TRecebimentoItem;
  Query: TFDQuery;
  vValorTotal, vValorRecebimento : Currency;
  Registro: TBookmark;
begin
  vValorTotal := (DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_VALOR_TOTAL.AsCurrency - DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_VALOR_PARCELADO.AsCurrency);
  if not(vValorTotal > 0) then
    Exit;
  objRecebimento := TRecebimento.Create;
  try
    objRecebimento.RecTipo         := 'DP';
    objRecebimento.RecStatus       := 'AB';

    if (DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_CLIENTE.AsInteger = 0) then
      objRecebimento.RecCliente      := TConfiguracaoECF.GetInstance.ECFConsumidorFinal
    else
      objRecebimento.RecCliente      := DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_CLIENTE.AsInteger;

    objRecebimento.RecDtEmissao    := getDate;
    objRecebimento.RecDtVencimento := getDate; // Verificar Vencimento
    objRecebimento.RecDtLancamento := getNow();
    objRecebimento.RecDocumento    := 'C' + DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_COO.AsString + '-E';
    objRecebimento.RecValor        :=  vValorTotal;
    objRecebimento.RecAberto       := 'S';
    objRecebimento.RecUsuario      :=  TGlobal.GetInstance.UsuId;
    objRecebimento.RecOrigem       := 'CP.FISCAL';
    objRecebimento.RecIdOrigem     := DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ID.AsInteger;
    objRecebimento.RecObservacao   := 'INCLUSÃO DO RECEBIMENTO PELO CUPOM FISCAL: ' + DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_COO.AsString;
    objRecebimento.RecSistema      := 'N';
    objRecebimento.RecPagoCartao   := 'N';
    UClassRecebimento.IncluirRecebimento(objRecebimento, DMCupomFiscal.fdtrnsCupomFiscal);
  finally
    FreeAndNil(objRecebimento);
  end;

  Query := TFDQuery.Create(nil);
  try
    // Buscar ID do Recebimento que será baixado
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCupomFiscal.fdtrnsCupomFiscal;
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
    Query.ParamByName('rec_origem').AsString := 'CP.FISCAL';
    Query.ParamByName('rec_id_origem').AsInteger := DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ID.AsInteger;
    Query.ParamByName('rec_sistema').AsString := 'N';
    Query.Open();

    DMCupomFiscal.fdqryTB_CUPOM_FISCAL_PARCELA.First;
    while not(DMCupomFiscal.fdqryTB_CUPOM_FISCAL_PARCELA.Eof) do
    begin
      if (DMCupomFiscal.fdqryTB_CUPOM_FISCAL_PARCELACFIP_ESPECIE_MOEDA.AsString = 'PZ') then
      begin
        DMCupomFiscal.fdqryTB_CUPOM_FISCAL_PARCELA.Next;
        Continue;
      end;

      vValorRecebimento := (DMCupomFiscal.fdqryTB_CUPOM_FISCAL_PARCELACFIP_VALOR.AsCurrency);

      // Incluir Baixar Recebimento com Entrada
      objRecebimentoItem := TRecebimentoItem.Create;
      try
        if (Query.RecordCount > 0) then
        begin
          objRecebimentoItem.RitRecebimento     := Query.FieldByName('rec_id').AsInteger;
          objRecebimentoItem.RitAcao            := 'RC';
          objRecebimentoItem.RitDtAcao          := getDate;
          objRecebimentoItem.RitValor           := vValorRecebimento;

          case AnsiIndexStr(DMCupomFiscal.fdqryTB_CUPOM_FISCAL_PARCELACFIP_ESPECIE_MOEDA.AsString, ['IN','DN','PZ','CC','CH']) of
             0 : objRecebimentoItem.RitHistorico       := 'BAIXA REFERENTE A RECEBIMENTO INDEFINIDO';
             1 : objRecebimentoItem.RitHistorico       := 'BAIXA REFERENTE A RECEBIMENTO DINHEIRO';
             2 : objRecebimentoItem.RitHistorico       := 'BAIXA REFERENTE A RECEBIMENTO PRAZO';
             3 : objRecebimentoItem.RitHistorico       := 'BAIXA REFERENTE A RECEBIMENTO CARTAO';
             4 : objRecebimentoItem.RitHistorico       := 'BAIXA REFERENTE A RECEBIMENTO CHEQUE';
          end;

          objRecebimentoItem.RitDtLancamento    := getNow;
          objRecebimentoItem.RitOrigemMovimento := 'CP.FISCAL';
          objRecebimentoItem.RitOrigemNumero    := DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_COO.AsInteger;
          objRecebimentoItem.RitUsuario         := TGlobal.GetInstance.UsuId;
          objRecebimentoItem.RitEspecieMoeda    := DMCupomFiscal.fdqryTB_CUPOM_FISCAL_PARCELACFIP_ESPECIE_MOEDA.AsString;
          UClassRecebimento.LancarBaixaRecebimento(objRecebimentoItem, DMCupomFiscal.fdtrnsCupomFiscal);
        end
        else
          raise Exception.Create('Erro ao lançar Entrada do Recebimento.');
      finally
        FreeAndNil(objRecebimentoItem);
      end;
      DMCupomFiscal.fdqryTB_CUPOM_FISCAL_PARCELA.Next;
    end;

    //Se existir valor de troco lnça negativo como Dinheiro
    if (DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_VALOR_TROCO.AsCurrency > 0) then
    begin
      objRecebimentoItem := TRecebimentoItem.Create;
      try
        objRecebimentoItem.RitRecebimento     := Query.FieldByName('rec_id').AsInteger;
        objRecebimentoItem.RitAcao            := 'RC';
        objRecebimentoItem.RitDtAcao          := getDate;
        objRecebimentoItem.RitValor           := (DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_VALOR_TROCO.AsCurrency * -1);
        objRecebimentoItem.RitHistorico       := 'LANCAMENTO DE TROCO EM DINHEIRO';
        objRecebimentoItem.RitDtLancamento    := getNow;
        objRecebimentoItem.RitOrigemMovimento := 'CP.FISCAL';
        objRecebimentoItem.RitOrigemNumero    := DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_COO.AsInteger;
        objRecebimentoItem.RitUsuario         := TGlobal.GetInstance.UsuId;
        objRecebimentoItem.RitEspecieMoeda    := 'DN';
        UClassRecebimento.LancarBaixaRecebimento(objRecebimentoItem, DMCupomFiscal.fdtrnsCupomFiscal);
      finally
        FreeAndNil(objRecebimentoItem);
      end;
    end;
  finally
    FreeAndNil(Query);
  end;
end;

procedure GerarFinanceiroPrazo(pNrParcelas, pIntDias: Integer; pValor: Currency);
var
  vValorTotalParcelado, vValorParcela : Currency;
  vParcela: Integer;
  objRecebimento: TRecebimento;
begin
  vValorTotalParcelado := 0;
  vValorParcela := TGlobal.GetInstance.Arredondar((pValor / pNrParcelas), 2);
  for vParcela := 1 to pNrParcelas do
  begin
    if (vParcela = pNrParcelas) then
      vValorParcela := pValor - vValorTotalParcelado;

    vValorTotalParcelado := vValorTotalParcelado + vValorParcela;

    objRecebimento := TRecebimento.Create;
    try
      objRecebimento.RecTipo         := 'DP';
      objRecebimento.RecStatus       := 'AB';
      objRecebimento.RecCliente      := DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_CLIENTE.AsInteger;
      objRecebimento.RecDtEmissao    := getDate;
      objRecebimento.RecDtVencimento := getDate + (pIntDias * vParcela);
      objRecebimento.RecDtLancamento := getNow();
      objRecebimento.RecDocumento    := 'C' + DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_COO.AsString + '-' + IntToStr(vParcela);
      objRecebimento.RecValor        :=  vValorParcela;
      objRecebimento.RecAberto       := 'S';
      objRecebimento.RecUsuario      :=  TGlobal.GetInstance.UsuId;
      objRecebimento.RecOrigem       := 'CP.FISCAL';
      objRecebimento.RecIdOrigem     := DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ID.AsInteger;
      objRecebimento.RecObservacao   := 'INCLUSÃO DO RECEBIMENTO PELO CUPOM FISCAL: ' + DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_COO.AsString;
      objRecebimento.RecSistema      := 'N';
      objRecebimento.RecPagoCartao   := 'N';
      objRecebimento.RecVendedor     := DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_VENDEDOR.AsInteger;
      UClassRecebimento.IncluirRecebimento(objRecebimento, DMCupomFiscal.fdtrnsCupomFiscal);
    finally
      FreeAndNil(objRecebimento);
    end;
  end;

  DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_NR_PARCELAS.AsInteger := pNrParcelas;
  DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_VALOR_PARCELADO.AsCurrency := vValorTotalParcelado;
end;

procedure GerarFinanceiroCartaoCredito(pNrParcelas, pIntDias: Integer; pValor: Currency);
var
  vValorTotalParcelado, vValorParcela, vValorcomissao : Currency;
  vParcela: Integer;
  objRecebimento: TRecebimento;
begin
  vValorTotalParcelado := 0;
  vValorParcela := TGlobal.GetInstance.Arredondar((pValor / pNrParcelas), 2);
  for vParcela := 1 to pNrParcelas do
  begin
    if (vParcela = pNrParcelas) then
      vValorParcela := pValor - vValorTotalParcelado;

    vValorTotalParcelado := vValorTotalParcelado + vValorParcela;

    objRecebimento := TRecebimento.Create;
    try
      objRecebimento.RecTipo         := 'DP';
      objRecebimento.RecStatus       := 'PC';
      objRecebimento.RecCliente      := DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_CLIENTE.AsInteger;
      objRecebimento.RecDtEmissao    := getDate;
      objRecebimento.RecDtVencimento := getDate + (pIntDias * vParcela);
      objRecebimento.RecDtLancamento := getNow();
      objRecebimento.RecDocumento    := 'C' + DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_COO.AsString + '-' + IntToStr(vParcela);
      objRecebimento.RecValor        :=  vValorParcela;
      objRecebimento.RecAberto       := 'S';
      objRecebimento.RecUsuario      :=  TGlobal.GetInstance.UsuId;
      objRecebimento.RecOrigem       := 'CP.FISCAL';
      objRecebimento.RecIdOrigem     := DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ID.AsInteger;
      objRecebimento.RecObservacao   := 'INCLUSÃO DO RECEBIMENTO PELO CUPOM FISCAL: ' + DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_COO.AsString;
      objRecebimento.RecSistema      := 'N';
      objRecebimento.RecPagoCartao   := 'S';
      objRecebimento.RecVendedor     := DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_VENDEDOR.AsInteger;
      UClassRecebimento.IncluirRecebimento(objRecebimento, DMCupomFiscal.fdtrnsCupomFiscal);
    finally
      FreeAndNil(objRecebimento);
    end;
  end;

  DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_NR_PARCELAS.AsInteger := pNrParcelas;
  DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_VALOR_PARCELADO.AsCurrency := vValorTotalParcelado;
end;

//Cancelamento Item do cupom
procedure AbrirQueryPesquisaCupomItem(pCupomFiscal, pProduto: Integer);
begin
  DMCupomFiscal.fdqryPESQUISA_CUPOM_ITEM.Close;
  DMCupomFiscal.fdqryPESQUISA_CUPOM_ITEM.ParamByName('cfii_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCupomFiscal.fdqryPESQUISA_CUPOM_ITEM.ParamByName('cfii_cupom_fiscal').AsInteger := pCupomFiscal;
  DMCupomFiscal.fdqryPESQUISA_CUPOM_ITEM.ParamByName('cfii_produto').AsInteger := pProduto;
  DMCupomFiscal.fdqryPESQUISA_CUPOM_ITEM.Open;
end;

procedure FecharQueryPesquisaCupomItem();
begin
  DMCupomFiscal.fdqryPESQUISA_CUPOM_ITEM.Close;
end;

procedure FecharQueryListaCupomFiscalItem();
begin
  DMCupomFiscal.fdqryLISTA_CUPOM_FISCAL_ITEM.Close;
end;

procedure AbrirQueryPesquisaCliente();
begin
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.Close;
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Clear;
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add(' select                                                                                                                      ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('     tb_cliente.cli_empresa,                                                                                                 ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('     tb_cliente.cli_id,                                                                                                      ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('     tb_cliente.cli_tipo_pessoa,                                                                                             ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('     tb_cliente.cli_rsocial_nome,                                                                                            ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('     tb_cliente.cli_fantasia_apelido,                                                                                        ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('     tb_cliente.cli_cnpj_cpf,                                                                                                ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('     tb_cliente.cli_ie_rg,                                                                                                   ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('     tb_cliente.cli_endereco,                                                                                                ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('     tb_cliente.cli_complemento,                                                                                             ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('     tb_cliente.cli_numero,                                                                                                  ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('     tb_cliente.cli_bairro,                                                                                                  ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('     tb_cliente.cli_cidade,                                                                                                  ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('     tb_cidade.cid_nome,                                                                                                     ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('     tb_cliente.cli_cep,                                                                                                     ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('     tb_estado.est_sigla,                                                                                                    ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('     tb_cliente.cli_telefone,                                                                                                ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('     tb_cliente.cli_celular,                                                                                                 ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('     tb_cliente.cli_observacao,                                                                                              ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('     tb_cliente.cli_comprador_autorizado_1,                                                                                  ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('     tb_cliente.cli_comprador_autorizado_2,                                                                                  ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('     tb_cliente.cli_tel_comp_autorizado_1,                                                                                   ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('     tb_cliente.cli_tel_comp_autorizado_2,                                                                                   ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('     tb_cliente.cli_limite_credito,                                                                                          ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('     tb_cliente.cli_status,                                                                                                  ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('     tb_cliente.cli_vendedor,                                                                                                ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('     tb_cliente.cli_especial,                                                                                                ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('     tb_cliente.cli_esp_percentual_desconto,                                                                                 ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('     coalesce(tb_vendedor.vdr_fantasia_apelido, tb_vendedor.vdr_fantasia_apelido) as vdr_fantasia_apelido,                   ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('     (select                                                                                                                 ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('          sum(tb_recebimento.rec_valor)                                                                                      ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('      from tb_recebimento                                                                                                    ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('      where                                                                                                                  ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('         (                                                                                                                   ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('            (tb_recebimento.rec_empresa = tb_cliente.cli_empresa)                                                            ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('          and                                                                                                                ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('            (tb_recebimento.rec_cliente = tb_cliente.cli_id)                                                                 ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('          and                                                                                                                ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('            (tb_recebimento.rec_dt_vencimento < current_date)                                                                ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('          and                                                                                                                ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('            ((tb_recebimento.rec_status = ''AB'')                                                                              ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('          or                                                                                                                 ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('             (tb_recebimento.rec_status = ''PB'')                                                                              ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('          or                                                                                                                 ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('             (tb_recebimento.rec_status = ''BL'')                                                                              ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('            )                                                                                                                ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('         )                                                                                                                   ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('     ) as Valor_Vencido,                                                                                                     ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('     (select                                                                                                                 ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('          sum(tb_recebimento.rec_valor)                                                                                      ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('      from tb_recebimento                                                                                                    ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('      where                                                                                                                  ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('         (                                                                                                                   ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('            (tb_recebimento.rec_empresa = tb_cliente.cli_empresa)                                                            ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('          and                                                                                                                ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('            (tb_recebimento.rec_cliente = tb_cliente.cli_id)                                                                 ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('          and                                                                                                                ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('            ((tb_recebimento.rec_status = ''AB'')                                                                            ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('          or                                                                                                                 ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('             (tb_recebimento.rec_status = ''PB'')                                                                            ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('          or                                                                                                                 ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('             (tb_recebimento.rec_status = ''BL'')                                                                            ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('            )                                                                                                                ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('         )                                                                                                                   ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('     ) as Debito_Cliente                                                                                                     ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add(' from tb_cliente                                                                                                             ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('    left outer join tb_vendedor on (tb_cliente.cli_empresa = tb_vendedor.vdr_empresa) and (tb_cliente.cli_vendedor = tb_vendedor.vdr_id) ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('    left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cidade.cid_id)                                                  ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('    left outer join tb_estado on (tb_cidade.cid_estado = tb_estado.est_id)                                                   ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add(' where                                                                                                                       ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('    (                                                                                                                        ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('       (tb_cliente.cli_empresa = :cli_empresa)                                                                               ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('    and                                                                                                                      ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('       (tb_cliente.cli_status = ''A'')                                                                                       ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('    and                                                                                                                      ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('       (tb_cliente.cli_id <> ' + QuotedStr(IntToStr(TConfiguracaoECF.GetInstance.ECFConsumidorFinal)) + ')                   ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('    )                                                                                                                        ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add(' order by tb_cliente.cli_rsocial_nome                                                                                        ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.ParamByName('cli_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.Open();
end;

procedure FecharQueryPesquisaCliente();
begin
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.Close;
end;

procedure PesquisarCliente(pValor: String);
begin
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.Close;
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Clear;
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add(' select                                                                                                                      ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('     tb_cliente.cli_empresa,                                                                                                 ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('     tb_cliente.cli_id,                                                                                                      ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('     tb_cliente.cli_tipo_pessoa,                                                                                             ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('     tb_cliente.cli_rsocial_nome,                                                                                            ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('     tb_cliente.cli_fantasia_apelido,                                                                                        ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('     tb_cliente.cli_cnpj_cpf,                                                                                                ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('     tb_cliente.cli_ie_rg,                                                                                                   ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('     tb_cliente.cli_endereco,                                                                                                ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('     tb_cliente.cli_complemento,                                                                                             ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('     tb_cliente.cli_numero,                                                                                                  ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('     tb_cliente.cli_bairro,                                                                                                  ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('     tb_cliente.cli_cidade,                                                                                                  ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('     tb_cidade.cid_nome,                                                                                                     ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('     tb_cliente.cli_cep,                                                                                                     ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('     tb_estado.est_sigla,                                                                                                    ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('     tb_cliente.cli_telefone,                                                                                                ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('     tb_cliente.cli_celular,                                                                                                 ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('     tb_cliente.cli_observacao,                                                                                              ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('     tb_cliente.cli_comprador_autorizado_1,                                                                                  ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('     tb_cliente.cli_comprador_autorizado_2,                                                                                  ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('     tb_cliente.cli_tel_comp_autorizado_1,                                                                                   ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('     tb_cliente.cli_tel_comp_autorizado_2,                                                                                   ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('     tb_cliente.cli_limite_credito,                                                                                          ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('     tb_cliente.cli_status,                                                                                                  ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('     tb_cliente.cli_vendedor,                                                                                                ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('     tb_cliente.cli_especial,                                                                                                ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('     tb_cliente.cli_esp_percentual_desconto,                                                                                 ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('     coalesce(tb_vendedor.vdr_fantasia_apelido, tb_vendedor.vdr_fantasia_apelido) as vdr_fantasia_apelido,                   ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('     (select                                                                                                                 ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('          sum(tb_recebimento.rec_valor)                                                                                      ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('      from tb_recebimento                                                                                                    ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('      where                                                                                                                  ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('         (                                                                                                                   ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('            (tb_recebimento.rec_empresa = tb_cliente.cli_empresa)                                                            ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('          and                                                                                                                ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('            (tb_recebimento.rec_cliente = tb_cliente.cli_id)                                                                 ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('          and                                                                                                                ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('            (tb_recebimento.rec_dt_vencimento < current_date)                                                                ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('          and                                                                                                                ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('            ((tb_recebimento.rec_status = ''AB'')                                                                              ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('          or                                                                                                                 ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('             (tb_recebimento.rec_status = ''PB'')                                                                              ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('          or                                                                                                                 ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('             (tb_recebimento.rec_status = ''BL'')                                                                              ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('            )                                                                                                                ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('         )                                                                                                                   ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('     ) as Valor_Vencido,                                                                                                     ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('     (select                                                                                                                 ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('          sum(tb_recebimento.rec_valor)                                                                                      ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('      from tb_recebimento                                                                                                    ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('      where                                                                                                                  ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('         (                                                                                                                   ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('            (tb_recebimento.rec_empresa = tb_cliente.cli_empresa)                                                            ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('          and                                                                                                                ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('            (tb_recebimento.rec_cliente = tb_cliente.cli_id)                                                                 ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('          and                                                                                                                ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('            ((tb_recebimento.rec_status = ''AB'')                                                                            ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('          or                                                                                                                 ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('             (tb_recebimento.rec_status = ''PB'')                                                                            ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('          or                                                                                                                 ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('             (tb_recebimento.rec_status = ''BL'')                                                                            ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('            )                                                                                                                ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('         )                                                                                                                   ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('     ) as Debito_Cliente                                                                                                     ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add(' from tb_cliente                                                                                                             ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('    left outer join tb_vendedor on (tb_cliente.cli_empresa = tb_vendedor.vdr_empresa) and (tb_cliente.cli_vendedor = tb_vendedor.vdr_id) ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('    left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cidade.cid_id)                                                  ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('    left outer join tb_estado on (tb_cidade.cid_estado = tb_estado.est_id)                                                   ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add(' where                                                                                                                       ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('    (                                                                                                                        ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('       (tb_cliente.cli_empresa = :cli_empresa)                                                                               ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('    and                                                                                                                      ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('       (tb_cliente.cli_status = ''A'')                                                                                       ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('    and                                                                                                                      ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('       ((tb_cliente.cli_rsocial_nome like ' + QuotedStr('%' + pValor + '%') + ')                                             ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('    or                                                                                                                       ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('       (tb_cliente.cli_fantasia_apelido like ' + QuotedStr('%' + pValor + '%') + ')                                          ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('    or                                                                                                                       ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('       (tb_cliente.cli_cnpj_cpf like ' + QuotedStr('%' + pValor + '%') + ')                                                  ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('    or                                                                                                                       ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('       (tb_cliente.cli_id like ' + QuotedStr('%' + pValor + '%') + '))                                                       ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add('    )                                                                                                                        ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.SQL.Add(' order by tb_cliente.cli_rsocial_nome                                                                                        ');
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.ParamByName('cli_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCupomFiscal.fdqryPESQUISA_CLIENTE.Open();
end;

//Redução Z
procedure AbrirQueryReducaoZ(pAbertura: TParametro);
begin
  // AbrirQuery Reducao Z Itens
  UClassCupomFiscal.AbrirQueryReducaoZItem(pAbertura);

  // Abrir Query para manutenção Redução Z
  DMCupomfiscal.fdqryTB_REDUCAO_Z.Close;
  DMCupomfiscal.fdqryTB_REDUCAO_Z.ParamByName('rdz_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCupomfiscal.fdqryTB_REDUCAO_Z.Open;
end;

procedure AbrirQueryReducaoZItem(pAbertura: TParametro);
begin
  // Abrir Query para manutenção Redução Z Itens
  DMCupomfiscal.fdqryTB_REDUCAO_Z_ITEM.Close;
  DMCupomfiscal.fdqryTB_REDUCAO_Z_ITEM.ParamByName('rdzi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCupomfiscal.fdqryTB_REDUCAO_Z_ITEM.Open;
end;

procedure IncluirDadosReducaoZ(pMovimento: TDate);
var
  pAbertura: TParametro;
  vReducaoZId, i: Integer;

begin
  //Abrir a Query da Redução Z
  UClassCupomFiscal.AbrirQueryReducaoZ(pAbertura);
  //Incluo a redução Z no banco
  vReducaoZId := TGlobal.GetInstance.proximoID('TB_ECF_REDUCAO_Z');
  DMCupomFiscal.fdqryTB_REDUCAO_Z.Insert;
    DMCupomFiscal.fdqryTB_REDUCAO_ZRDZ_EMPRESA.AsInteger                  := TGlobal.GetInstance.EmpId;
    DMCupomFiscal.fdqryTB_REDUCAO_ZRDZ_ID.AsInteger                       := vReducaoZId;
    DMCupomFiscal.fdqryTB_REDUCAO_ZRDZ_ECF.AsInteger                      := TConfiguracaoECF.GetInstance.ECF_ID;
    DMCupomFiscal.fdqryTB_REDUCAO_ZRDZ_DATA_MOVIMENTO.AsDateTime          := pMovimento;
    DMCupomFiscal.fdqryTB_REDUCAO_ZRDZ_DATA_EMISSAO.AsDateTime            := getDate;
    DMCupomFiscal.fdqryTB_REDUCAO_ZRDZ_HORA_EMISSAO.AsDateTime            := GetTime;

    if (Formatdatetime('dd/mm/yyyy', pMovimento) <> Formatdatetime('dd/mm/yyyy', DMCupomFiscal.ECFImpressora.DataMovimento)) then
    begin
      DMCupomFiscal.fdqryTB_REDUCAO_ZRDZ_CRZ.AsInteger                      := (DMCupomFiscal.ECFImpressora.DadosReducaoZClass.CRZ);
      DMCupomFiscal.fdqryTB_REDUCAO_ZRDZ_COO_INICIAL.AsString               := DMCupomFiscal.ECFImpressora.DadosReducaoZClass.NumeroCOOInicial;
      DMCupomFiscal.fdqryTB_REDUCAO_ZRDZ_COO_FINAL.AsInteger                := (DMCupomFiscal.ECFImpressora.DadosReducaoZClass.COO);
      DMCupomFiscal.fdqryTB_REDUCAO_ZRDZ_COO.AsInteger                      := (DMCupomFiscal.ECFImpressora.DadosReducaoZClass.COO);
    end
    else
    begin
      DMCupomFiscal.fdqryTB_REDUCAO_ZRDZ_CRZ.AsInteger                      := (DMCupomFiscal.ECFImpressora.DadosReducaoZClass.CRZ + 1);
      DMCupomFiscal.fdqryTB_REDUCAO_ZRDZ_COO_INICIAL.AsString               := DMCupomFiscal.ECFImpressora.DadosReducaoZClass.NumeroCOOInicial;
      DMCupomFiscal.fdqryTB_REDUCAO_ZRDZ_COO_FINAL.AsInteger                := (DMCupomFiscal.ECFImpressora.DadosReducaoZClass.COO + 1);
      DMCupomFiscal.fdqryTB_REDUCAO_ZRDZ_COO.AsInteger                      := (DMCupomFiscal.ECFImpressora.DadosReducaoZClass.COO + 1);
    end;

    DMCupomFiscal.fdqryTB_REDUCAO_ZRDZ_GNF.AsInteger                      := DMCupomFiscal.ECFImpressora.DadosReducaoZClass.GNF;
    DMCupomFiscal.fdqryTB_REDUCAO_ZRDZ_CRO.AsInteger                      := DMCupomFiscal.ECFImpressora.DadosReducaoZClass.CRO;
    DMCupomFiscal.fdqryTB_REDUCAO_ZRDZ_CCF.AsInteger                      := DMCupomFiscal.ECFImpressora.DadosReducaoZClass.CCF;
    DMCupomFiscal.fdqryTB_REDUCAO_ZRDZ_CFD.AsInteger                      := DMCupomFiscal.ECFImpressora.DadosReducaoZClass.CFD;
    DMCupomFiscal.fdqryTB_REDUCAO_ZRDZ_CDC.AsInteger                      := DMCupomFiscal.ECFImpressora.DadosReducaoZClass.CDC;
    DMCupomFiscal.fdqryTB_REDUCAO_ZRDZ_GRG.AsInteger                      := DMCupomFiscal.ECFImpressora.DadosReducaoZClass.GRG;
    DMCupomFiscal.fdqryTB_REDUCAO_ZRDZ_GNFC.AsInteger                     := DMCupomFiscal.ECFImpressora.DadosReducaoZClass.GNFC;
    DMCupomFiscal.fdqryTB_REDUCAO_ZRDZ_CFC.AsInteger                      := DMCupomFiscal.ECFImpressora.DadosReducaoZClass.CFC;
    DMCupomFiscal.fdqryTB_REDUCAO_ZRDZ_NCN.AsInteger                      := DMCupomFiscal.ECFImpressora.DadosReducaoZClass.NCN;
    DMCupomFiscal.fdqryTB_REDUCAO_ZRDZ_CCDC.AsInteger                     := DMCupomFiscal.ECFImpressora.DadosReducaoZClass.CCDC;
    DMCupomFiscal.fdqryTB_REDUCAO_ZRDZ_GRANDE_TOTAL.AsCurrency            := DMCupomFiscal.ECFImpressora.DadosReducaoZClass.ValorGrandeTotal;
    DMCupomFiscal.fdqryTB_REDUCAO_ZRDZ_VENDA_BRUTA.AsCurrency             := DMCupomFiscal.ECFImpressora.DadosReducaoZClass.ValorVendaBruta;
    DMCupomFiscal.fdqryTB_REDUCAO_ZRDZ_VENDA_LIQUIDA.AsCurrency           := DMCupomFiscal.ECFImpressora.DadosReducaoZClass.VendaLiquida;
    //ICMS
    DMCupomFiscal.fdqryTB_REDUCAO_ZRDZ_ICMS_TOTAL.AsCurrency              := DMCupomFiscal.ECFImpressora.DadosReducaoZClass.TotalICMS;
    DMCupomFiscal.fdqryTB_REDUCAO_ZRDZ_ICMS_CANCELAMENTO.AsCurrency       := DMCupomFiscal.ECFImpressora.DadosReducaoZClass.CancelamentoICMS;
    DMCupomFiscal.fdqryTB_REDUCAO_ZRDZ_ICMS_DESCONTO.AsCurrency           := DMCupomFiscal.ECFImpressora.DadosReducaoZClass.DescontoICMS;
    DMCupomFiscal.fdqryTB_REDUCAO_ZRDZ_ICMS_ACRESCIMO.AsCurrency          := DMCupomFiscal.ECFImpressora.DadosReducaoZClass.AcrescimoICMS;
    //ISSQN
    DMCupomFiscal.fdqryTB_REDUCAO_ZRDZ_ISSQN_TOTAL.AsCurrency             := DMCupomFiscal.ECFImpressora.DadosReducaoZClass.TotalISSQN;
    DMCupomFiscal.fdqryTB_REDUCAO_ZRDZ_ISSQN_CANCELAMENTO.AsCurrency      := DMCupomFiscal.ECFImpressora.DadosReducaoZClass.CancelamentoISSQN;
    DMCupomFiscal.fdqryTB_REDUCAO_ZRDZ_ISSQN_DESCONTO.AsCurrency          := DMCupomFiscal.ECFImpressora.DadosReducaoZClass.DescontoISSQN;
    DMCupomFiscal.fdqryTB_REDUCAO_ZRDZ_ISSQN_ACRESCIMO.AsCurrency         := DMCupomFiscal.ECFImpressora.DadosReducaoZClass.AcrescimoISSQN;
    //Operadores Não Fiscais
    DMCupomFiscal.fdqryTB_REDUCAO_ZRDZ_OPFN_TOTAL.AsCurrency              := DMCupomFiscal.ECFImpressora.DadosReducaoZClass.TotalOperacaoNaoFiscal;
    DMCupomFiscal.fdqryTB_REDUCAO_ZRDZ_OPFN_CANCELAMENTO.AsCurrency       := DMCupomFiscal.ECFImpressora.DadosReducaoZClass.CancelamentoOPNF;
    DMCupomFiscal.fdqryTB_REDUCAO_ZRDZ_OPFN_DESCONTO.AsCurrency           := DMCupomFiscal.ECFImpressora.DadosReducaoZClass.DescontoOPNF;
    DMCupomFiscal.fdqryTB_REDUCAO_ZRDZ_OPFN_ACRESCIMO.AsCurrency          := DMCupomFiscal.ECFImpressora.DadosReducaoZClass.AcrescimoOPNF;
    DMCupomFiscal.fdqryTB_REDUCAO_ZRDZ_TROCO_TOTAL.AsCurrency             := DMCupomFiscal.ECFImpressora.DadosReducaoZClass.TotalTroco;
  DMCupomFiscal.fdqryTB_REDUCAO_Z.Post;

  //Incluo a Reducao Z Itens no banco
  //Incluo total das aliquotas de icms
  for i := 0 to (DMCupomFiscal.ECFImpressora.DadosReducaoZClass.ICMS.Count -1) do
  begin
    DMCupomFiscal.fdqryTB_REDUCAO_Z_ITEM.Insert;
      DMCupomFiscal.fdqryTB_REDUCAO_Z_ITEMRDZI_EMPRESA.AsInteger               := TGlobal.GetInstance.EmpId;
      DMCupomFiscal.fdqryTB_REDUCAO_Z_ITEMRDZI_RED.AsInteger                   := vReducaoZId;
      DMCupomFiscal.fdqryTB_REDUCAO_Z_ITEMRDZI_ID.AsInteger                    := TGlobal.GetInstance.proximoID('TB_ECF_REDUCAO_Z_ITEM');;
      DMCupomFiscal.fdqryTB_REDUCAO_Z_ITEMRDZI_INDICE.AsString                 := DMCupomFiscal.ECFImpressora.DadosReducaoZClass.ICMS[i].Indice;
      DMCupomFiscal.fdqryTB_REDUCAO_Z_ITEMRDZI_TIPO.AsString                   := DMCupomFiscal.ECFImpressora.DadosReducaoZClass.ICMS[i].Tipo;
      DMCupomFiscal.fdqryTB_REDUCAO_Z_ITEMRDZI_ALIQUOTA.AsCurrency             := DMCupomFiscal.ECFImpressora.DadosReducaoZClass.ICMS[i].Aliquota;
      DMCupomFiscal.fdqryTB_REDUCAO_Z_ITEMRDZI_TOTAL.AsCurrency                := DMCupomFiscal.ECFImpressora.DadosReducaoZClass.ICMS[i].Total;
      DMCupomFiscal.fdqryTB_REDUCAO_Z_ITEMRDZI_DESCRICAO.AsString              := 'ALIQUOTA';
    DMCupomFiscal.fdqryTB_REDUCAO_Z_ITEM.Post;
  end;

  //Incluo total da substituição tributária
  DMCupomFiscal.fdqryTB_REDUCAO_Z_ITEM.Insert;
    DMCupomFiscal.fdqryTB_REDUCAO_Z_ITEMRDZI_EMPRESA.AsInteger               := TGlobal.GetInstance.EmpId;
    DMCupomFiscal.fdqryTB_REDUCAO_Z_ITEMRDZI_ID.AsInteger                    := TGlobal.GetInstance.proximoID('TB_ECF_REDUCAO_Z_ITEM');;
    DMCupomFiscal.fdqryTB_REDUCAO_Z_ITEMRDZI_RED.AsInteger                   := vReducaoZId;
    DMCupomFiscal.fdqryTB_REDUCAO_Z_ITEMRDZI_INDICE.AsString                 := 'FF';
    DMCupomFiscal.fdqryTB_REDUCAO_Z_ITEMRDZI_TIPO.AsString                   := 'Substituicao';
    DMCupomFiscal.fdqryTB_REDUCAO_Z_ITEMRDZI_ALIQUOTA.AsCurrency             := 0;
    DMCupomFiscal.fdqryTB_REDUCAO_Z_ITEMRDZI_TOTAL.AsCurrency                := DMCupomFiscal.ECFImpressora.DadosReducaoZClass.SubstituicaoTributariaICMS;
    DMCupomFiscal.fdqryTB_REDUCAO_Z_ITEMRDZI_DESCRICAO.AsString              := 'ALIQUOTA';
  DMCupomFiscal.fdqryTB_REDUCAO_Z_ITEM.Post;

  //Incluo total do Isento
  DMCupomFiscal.fdqryTB_REDUCAO_Z_ITEM.Insert;
    DMCupomFiscal.fdqryTB_REDUCAO_Z_ITEMRDZI_EMPRESA.AsInteger               := TGlobal.GetInstance.EmpId;
    DMCupomFiscal.fdqryTB_REDUCAO_Z_ITEMRDZI_RED.AsInteger                   := vReducaoZId;
    DMCupomFiscal.fdqryTB_REDUCAO_Z_ITEMRDZI_ID.AsInteger                    := TGlobal.GetInstance.proximoID('TB_ECF_REDUCAO_Z_ITEM');;
    DMCupomFiscal.fdqryTB_REDUCAO_Z_ITEMRDZI_INDICE.AsString                 := 'II';
    DMCupomFiscal.fdqryTB_REDUCAO_Z_ITEMRDZI_TIPO.AsString                   := 'Isento';
    DMCupomFiscal.fdqryTB_REDUCAO_Z_ITEMRDZI_ALIQUOTA.AsCurrency             := 0;
    DMCupomFiscal.fdqryTB_REDUCAO_Z_ITEMRDZI_TOTAL.AsCurrency                := DMCupomFiscal.ECFImpressora.DadosReducaoZClass.IsentoICMS;
    DMCupomFiscal.fdqryTB_REDUCAO_Z_ITEMRDZI_DESCRICAO.AsString              := 'ALIQUOTA';
  DMCupomFiscal.fdqryTB_REDUCAO_Z_ITEM.Post;

  //Incluo total do Não Tributado
  DMCupomFiscal.fdqryTB_REDUCAO_Z_ITEM.Insert;
    DMCupomFiscal.fdqryTB_REDUCAO_Z_ITEMRDZI_EMPRESA.AsInteger               := TGlobal.GetInstance.EmpId;
    DMCupomFiscal.fdqryTB_REDUCAO_Z_ITEMRDZI_RED.AsInteger                   := vReducaoZId;
    DMCupomFiscal.fdqryTB_REDUCAO_Z_ITEMRDZI_ID.AsInteger                    := TGlobal.GetInstance.proximoID('TB_ECF_REDUCAO_Z_ITEM');;
    DMCupomFiscal.fdqryTB_REDUCAO_Z_ITEMRDZI_INDICE.AsString                 := 'NN';
    DMCupomFiscal.fdqryTB_REDUCAO_Z_ITEMRDZI_TIPO.AsString                   := 'Nao Tributado';
    DMCupomFiscal.fdqryTB_REDUCAO_Z_ITEMRDZI_ALIQUOTA.AsCurrency             := 0;
    DMCupomFiscal.fdqryTB_REDUCAO_Z_ITEMRDZI_TOTAL.AsCurrency                := DMCupomFiscal.ECFImpressora.DadosReducaoZClass.NaoTributadoICMS;
    DMCupomFiscal.fdqryTB_REDUCAO_Z_ITEMRDZI_DESCRICAO.AsString              := 'ALIQUOTA';
  DMCupomFiscal.fdqryTB_REDUCAO_Z_ITEM.Post;

  //Incluo total das aliquotas de ISSQN
  for i := 0 to (DMCupomFiscal.ECFImpressora.DadosReducaoZClass.ISSQN.Count -1) do
  begin
    DMCupomFiscal.fdqryTB_REDUCAO_Z_ITEM.Insert;
      DMCupomFiscal.fdqryTB_REDUCAO_Z_ITEMRDZI_EMPRESA.AsInteger               := TGlobal.GetInstance.EmpId;
      DMCupomFiscal.fdqryTB_REDUCAO_Z_ITEMRDZI_RED.AsInteger                   := vReducaoZId;
      DMCupomFiscal.fdqryTB_REDUCAO_Z_ITEMRDZI_ID.AsInteger                    := TGlobal.GetInstance.proximoID('TB_ECF_REDUCAO_Z_ITEM');;
      DMCupomFiscal.fdqryTB_REDUCAO_Z_ITEMRDZI_INDICE.AsString                 := DMCupomFiscal.ECFImpressora.DadosReducaoZClass.ISSQN[i].Indice;
      DMCupomFiscal.fdqryTB_REDUCAO_Z_ITEMRDZI_TIPO.AsString                   := DMCupomFiscal.ECFImpressora.DadosReducaoZClass.ISSQN[i].Tipo;
      DMCupomFiscal.fdqryTB_REDUCAO_Z_ITEMRDZI_ALIQUOTA.AsCurrency             := DMCupomFiscal.ECFImpressora.DadosReducaoZClass.ISSQN[i].Aliquota;
      DMCupomFiscal.fdqryTB_REDUCAO_Z_ITEMRDZI_TOTAL.AsCurrency                := DMCupomFiscal.ECFImpressora.DadosReducaoZClass.ISSQN[i].Total;
      DMCupomFiscal.fdqryTB_REDUCAO_Z_ITEMRDZI_DESCRICAO.AsString              := 'ALIQUOTA';
    DMCupomFiscal.fdqryTB_REDUCAO_Z_ITEM.Post;
  end;

  //Incluo total dos totalizadores não fiscais
  for i := 0 to (DMCupomFiscal.ECFImpressora.DadosReducaoZClass.TotalizadoresNaoFiscais.Count -1) do
  begin
    DMCupomFiscal.fdqryTB_REDUCAO_Z_ITEM.Insert;
      DMCupomFiscal.fdqryTB_REDUCAO_Z_ITEMRDZI_EMPRESA.AsInteger               := TGlobal.GetInstance.EmpId;
      DMCupomFiscal.fdqryTB_REDUCAO_Z_ITEMRDZI_RED.AsInteger                   := vReducaoZId;
      DMCupomFiscal.fdqryTB_REDUCAO_Z_ITEMRDZI_ID.AsInteger                    := TGlobal.GetInstance.proximoID('TB_ECF_REDUCAO_Z_ITEM');;
      DMCupomFiscal.fdqryTB_REDUCAO_Z_ITEMRDZI_INDICE.AsString                 := DMCupomFiscal.ECFImpressora.DadosReducaoZClass.TotalizadoresNaoFiscais[i].Indice;
      DMCupomFiscal.fdqryTB_REDUCAO_Z_ITEMRDZI_TIPO.AsString                   := DMCupomFiscal.ECFImpressora.DadosReducaoZClass.TotalizadoresNaoFiscais[i].Descricao;
      DMCupomFiscal.fdqryTB_REDUCAO_Z_ITEMRDZI_ALIQUOTA.AsCurrency             := 0;
      DMCupomFiscal.fdqryTB_REDUCAO_Z_ITEMRDZI_TOTAL.AsCurrency                := DMCupomFiscal.ECFImpressora.DadosReducaoZClass.TotalizadoresNaoFiscais[i].Total;
      DMCupomFiscal.fdqryTB_REDUCAO_Z_ITEMRDZI_DESCRICAO.AsString              := 'TOTALIZADORES NAO FISCAIS';
    DMCupomFiscal.fdqryTB_REDUCAO_Z_ITEM.Post;
  end;

  //Incluo total dos meios de pagamento
  for i := 0 to (DMCupomFiscal.ECFImpressora.DadosReducaoZClass.MeiosDePagamento.Count -1) do
  begin
    DMCupomFiscal.fdqryTB_REDUCAO_Z_ITEM.Insert;
      DMCupomFiscal.fdqryTB_REDUCAO_Z_ITEMRDZI_EMPRESA.AsInteger               := TGlobal.GetInstance.EmpId;
      DMCupomFiscal.fdqryTB_REDUCAO_Z_ITEMRDZI_RED.AsInteger                   := vReducaoZId;
      DMCupomFiscal.fdqryTB_REDUCAO_Z_ITEMRDZI_ID.AsInteger                    := TGlobal.GetInstance.proximoID('TB_ECF_REDUCAO_Z_ITEM');;
      DMCupomFiscal.fdqryTB_REDUCAO_Z_ITEMRDZI_INDICE.AsString                 := DMCupomFiscal.ECFImpressora.DadosReducaoZClass.MeiosDePagamento[i].Indice;
      DMCupomFiscal.fdqryTB_REDUCAO_Z_ITEMRDZI_TIPO.AsString                   := DMCupomFiscal.ECFImpressora.DadosReducaoZClass.MeiosDePagamento[i].Descricao;
      DMCupomFiscal.fdqryTB_REDUCAO_Z_ITEMRDZI_ALIQUOTA.AsCurrency             := 0;
      DMCupomFiscal.fdqryTB_REDUCAO_Z_ITEMRDZI_TOTAL.AsCurrency                := DMCupomFiscal.ECFImpressora.DadosReducaoZClass.MeiosDePagamento[i].Total;
      DMCupomFiscal.fdqryTB_REDUCAO_Z_ITEMRDZI_DESCRICAO.AsString              := 'PAGAMENTOS';
    DMCupomFiscal.fdqryTB_REDUCAO_Z_ITEM.Post;
  end;

end;

function VerificaSeProdutoBalanca(pBarras: string): Integer;
var
  Query: TFDQuery;
  vVerificador, vCodigoBalanca: integer;
begin
  //Pego o primeiro digito do código
  vVerificador := StrToInt(Copy(pBarras,1,1));
  //Verifico se é o mesmo verificador da balança
  if (vVerificador = TConfiguracaoECF.GetInstance.BALVerificador) then
    //Obtenho o código da balança
    vCodigoBalanca := StrToInt(Copy(pBarras,TConfiguracaoECF.GetInstance.BALInicioCodigo,TConfiguracaoECF.GetInstance.BALTamanhoCodigo))
  else
  begin
    Result := 0;
    Exit;
  end;
  //Busco o código do produto
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCupomFiscal.fdtrnsCupomFiscal;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                       ');
    Query.SQL.Add('    tb_produto.prd_id                                        ');
    Query.SQL.Add('from tb_produto                                              ');
    Query.SQL.Add('where                                                        ');
    Query.SQL.Add('   (                                                         ');
    Query.SQL.Add('      (tb_produto.prd_empresa = :prd_empresa)                ');
    Query.SQL.Add('   and                                                       ');
    Query.SQL.Add('      (tb_produto.prd_balanca_codigo = :prd_cod_balanca)     ');
    Query.SQL.Add('   )                                                         ');
    Query.ParamByName('prd_empresa').AsInteger     := TGlobal.GetInstance.EmpId;
    Query.ParamByName('prd_cod_balanca').AsInteger := vCodigoBalanca;
    Query.Open;
    if (Query.RecordCount > 0) then
      Result := Query.FieldByName('prd_id').AsInteger
    else
      Result := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure MovimentarEstoqueItem(pAcao, pCCF, pImportado: string; pCupomFiscal, pSegItem, pProduto, pGrade: Integer; pQtde: Currency);
var
  objProdutoMov: TProdutoItem;
  vCaixa: TECF;
begin
  vCaixa := UClassECF.RetornarDadosECF(TConfiguracaoECF.GetInstance.ECF_ID);
  // Alimentar Objeto ProdutoItem para inclusão do registro de Movimentação
  objProdutoMov := TProdutoItem.Create;
  try
    objProdutoMov.PrdmProduto          := pProduto;
    objProdutoMov.PrdmOrigemMovimento  := 'CP.FISCAL';
    objProdutoMov.PrdmOrigemNumero     := pCupomFiscal;
    objProdutoMov.PrdmOrigemItem       := pSegItem;
    objProdutoMov.PrdmUsuario          := TGlobal.GetInstance.UsuId;
    objProdutoMov.PrdmQuantidade       := pQtde;
    objProdutoMov.PrdmDtLancamento     := getNow();
    if (pAcao = 'I') or (pAcao = 'A') then
    begin
      objProdutoMov.PrdmDtMovimento      := getNow;
      objProdutoMov.PrdmTipo             := 'SAI';
      objProdutoMov.PrdmHistorico        := 'SAÍDA REF AO CP.FISCAL: ' + pCCF + ' ' + vCaixa.ECFDescricao;
    end
    else
    // Se for Cancelamento
    if (pAcao = 'C') then
    begin
      objProdutoMov.PrdmDtMovimento      := Date;
      // Se for Cancelamento de uma nota de Saída lança movimentação de Entrada
      objProdutoMov.PrdmTipo           := 'ENT';
      objProdutoMov.PrdmHistorico      := 'ENTRADA REF AO CANC CP.FISCAL: ' + pCCF + ' ' + vCaixa.ECFDescricao;
    end;

    //Se for para baixar o estoque padrão
    if (TConfiguracaoECF.GetInstance.ECFQualEstoqueBaixar = 'P') or (TConfiguracaoECF.GetInstance.ECFQualEstoqueBaixar = EmptyStr) then
    begin
      // Incluir Movimentação para o Produto loja
      UClassProduto.IncluirMovimentacaoProdutoNF(objProdutoMov, DMCupomFiscal.fdtrnsCupomFiscal);

      if (pImportado <> 'S') then
        UClassProduto.IncluirMovimentacaoProduto(objProdutoMov, DMCupomFiscal.fdtrnsCupomFiscal);
    end
    else //Se for para baixar o estoque só na loja
    begin
      // Incluir Movimentação para o Produto loja
      UClassProduto.IncluirMovimentacaoProdutoNF(objProdutoMov, DMCupomFiscal.fdtrnsCupomFiscal);
    end;
  finally
    FreeAndNil(objProdutoMov);
  end;
end;

procedure MostrarMenuFiscal(vAbertura: TParametro; pPodeMostrar: Boolean);
begin
  if not(pPodeMostrar) then
    exit;
  try
    frmManMenuFiscal := TfrmManMenuFiscal.Create(nil, '', vAbertura);
    if (frmManMenuFiscal.ShowModal = mrOk) then
    begin
      // Caixa Livre
    end;
  finally
    FreeAndNil(frmManMenuFiscal);
  end;
end;

procedure AbrirQueryMenuFiscalMesasAbertas;
begin
  //Tabela S2
  DMCupomFiscal.fdqryMENU_FISCAL_S2.Close;
  DMCupomFiscal.fdqryMENU_FISCAL_S2.ParamByName('orc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCupomFiscal.fdqryMENU_FISCAL_S2.Open();
  //Tabela S3
  DMCupomFiscal.fdqryMENU_FISCAL_S3.Close;
  DMCupomFiscal.fdqryMENU_FISCAL_S3.ParamByName('orci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCupomFiscal.fdqryMENU_FISCAL_S3.Open();
end;

procedure AbrirQueryMenuFiscalR01;
begin
  DMCupomFiscal.fdqryMENU_FISCAL_R01.Close;
  DMCupomFiscal.fdqryMENU_FISCAL_R01.ParamByName('r01_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCupomFiscal.fdqryMENU_FISCAL_R01.Open();
end;

Function VerificaSeProdutoFracionado(pECF: Integer; pUnidade: string): Integer;
var
  Query: TFDQuery;
begin
  //Busco o código do produto
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCupomFiscal.fdtrnsCupomFiscal;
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

procedure FiltrarQuery(pValor: String);
var
  SqlPadrao: String;
begin
  DMCupomFiscal.fdqryLISTA_CUPOM_ITENS.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMCupomFiscal.fdqryLISTA_CUPOM_ITENS);
  DMCupomFiscal.fdqryLISTA_CUPOM_ITENS.SQL.Clear;
  DMCupomFiscal.fdqryLISTA_CUPOM_ITENS.SQL.Add(SqlPadrao);
  DMCupomFiscal.fdqryLISTA_CUPOM_ITENS.SQL.Add(' where                                                               ');
  DMCupomFiscal.fdqryLISTA_CUPOM_ITENS.SQL.Add('    (tb_cupom_fiscal_item.cfii_empresa = :cfii_empresa)              ');
  DMCupomFiscal.fdqryLISTA_CUPOM_ITENS.SQL.Add('  and                                                                ');
  DMCupomFiscal.fdqryLISTA_CUPOM_ITENS.SQL.Add('    (tb_cupom_fiscal_item.cfii_cupom_fiscal = :cfii_cupom_fiscal)    ');
  DMCupomFiscal.fdqryLISTA_CUPOM_ITENS.SQL.Add('  and                                                                ');
  DMCupomFiscal.fdqryLISTA_CUPOM_ITENS.SQL.Add('    (tb_cupom_fiscal_item.cfii_situacao = ''A'')                     ');

  if (pValor <> EmptyStr) then
  begin
    DMCupomFiscal.fdqryLISTA_CUPOM_ITENS.SQL.Add('  and                                                                 ');
    DMCupomFiscal.fdqryLISTA_CUPOM_ITENS.SQL.Add('    ((tb_cupom_fiscal_item.cfii_produto_digitado = :cfii_produto)  ');
    DMCupomFiscal.fdqryLISTA_CUPOM_ITENS.SQL.Add('  or                                                                  ');
    DMCupomFiscal.fdqryLISTA_CUPOM_ITENS.SQL.Add('    (tb_cupom_fiscal_item.cfii_produto_digitado = :cfii_Produto))           ');
    DMCupomFiscal.fdqryLISTA_CUPOM_ITENS.ParamByName('cfii_produto').AsString := pValor;
  end;

  DMCupomFiscal.fdqryLISTA_CUPOM_ITENS.SQL.Add(' order by tb_cupom_fiscal_item.cfii_sequencial                       ');

  DMCupomFiscal.fdqryLISTA_CUPOM_ITENS.ParamByName('cfii_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCupomFiscal.fdqryLISTA_CUPOM_ITENS.ParamByName('cfii_cupom_fiscal').AsInteger := ParametroAbertura.pInteger01;
  DMCupomFiscal.fdqryLISTA_CUPOM_ITENS.Open();
end;

procedure AbrirQueryPesquisaOrcamento(pOrcamento: Integer);
begin
  DMCupomFiscal.fdqryPESQUISA_ORCAMENTO.Close;
  DMCupomFiscal.fdqryPESQUISA_ORCAMENTO.ParamByName('orci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCupomFiscal.fdqryPESQUISA_ORCAMENTO.ParamByName('orci_id').AsInteger := pOrcamento;
  DMCupomFiscal.fdqryPESQUISA_ORCAMENTO.Open();
end;

procedure FecharQueryPesquisaOrcamento();
begin
  DMCupomFiscal.fdqryPESQUISA_ORCAMENTO.Close;
end;

procedure AlterarStatusOrcamento(pOrcamento: Integer; pStatus: string; pTransacao: TFDTransaction);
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
    Query.SQL.Add('set tb_orcamento.orc_status = :orc_status        ');
    Query.SQL.Add('where                                            ');
    Query.SQL.Add('  (tb_orcamento.orc_empresa = :orc_empresa)      ');
    Query.SQL.Add('  and (tb_orcamento.orc_id = :orc_id)            ');
    Query.ParamByName('orc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('orc_id').AsInteger := pOrcamento;
    Query.ParamByName('orc_status').AsString := pStatus;
    Query.ExecSQL;
    Query.Close;
    if (DMCupomfiscal.fdtrnsCupomFiscal.Active) then
      DMCupomfiscal.fdtrnsCupomFiscal.CommitRetaining;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AlterarStatusPgtoEfetuados(pECF, pCupom, pOrdem: Integer; pStatus: string);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCupomFiscal.fdtrnsCupomFiscal;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('update tb_cupom_fiscal_pgto                                    ');
    Query.SQL.Add(' set tb_cupom_fiscal_pgto.cfpg_status_transacao = :cfpg_Status ');
    Query.SQL.Add(' where                                                         ');
    Query.SQL.Add('  (                                                            ');
    Query.SQL.Add('    (tb_cupom_fiscal_pgto.cfpg_empresa = :cfpg_empresa)        ');
    Query.SQL.Add('  and                                                          ');
    Query.SQL.Add('    (tb_cupom_fiscal_pgto.cfpg_ecf = :cfpg_ecf)                ');
    Query.SQL.Add('  and                                                          ');
    Query.SQL.Add('    (tb_cupom_fiscal_pgto.cfpg_cupom_fiscal = :cfpg_cupom)     ');
    if (pOrdem > 0) then
    begin
      Query.SQL.Add('  and                                                        ');
      Query.SQL.Add('    (tb_cupom_fiscal_pgto.cfpg_ordem = :cfpg_ordem)          ');
      Query.ParamByName('cfpg_ordem').AsInteger := pOrdem;
    end;
    Query.SQL.Add('  )                                                            ');
    Query.ParamByName('cfpg_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('cfpg_ecf').AsInteger := pECF;
    Query.ParamByName('cfpg_cupom').AsInteger := pCupom;
    Query.ParamByName('cfpg_status').AsString := pStatus;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

function PesquisarFormaPgto(pCodigo: String): string;
var
  Query: TFDQuery;
begin
  Result := EmptyStr;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCupomFiscal.fdtrnsCupomFiscal;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                                 ');
    Query.SQL.Add('     tb_ecf_forma_pgto.ecff_descricao                                   ');
    Query.SQL.Add(' from tb_ecf_forma_pgto                                                 ');
    Query.SQL.Add(' where                                                                  ');
    Query.SQL.Add('  (tb_ecf_forma_pgto.ecff_empresa = :ecff_empresa) and                  ');
    Query.SQL.Add('  (tb_ecf_forma_pgto.ecff_ecf     = :ecff_ecf) and                      ');
    Query.SQL.Add('  (tb_ecf_forma_pgto.ecff_id      = :ecff_id)                           ');
    Query.ParamByName('ecff_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('ecff_ecf').AsInteger := TConfiguracaoECF.GetInstance.ECF_ID;
    Query.ParamByName('ecff_id').AsString := pCodigo;
    Query.Open;
    Result := Query.FieldByName('ecff_descricao').AsString;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

//Abrir query Vendedor
procedure AbrirQueryPesquisaVendedor();
begin
  DMCupomFiscal.fdqryPESQUISA_VENDEDOR.Close;
  DMCupomFiscal.fdqryPESQUISA_VENDEDOR.ParamByName('vdr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCupomFiscal.fdqryPESQUISA_VENDEDOR.Open;
end;

procedure FecharQueryPesquisaVendedor();
begin
  DMCupomFiscal.fdqryPESQUISA_VENDEDOR.Close;
end;

procedure ImprimirFechamentoCaixaCupomFiscal(pFechamento: integer);
var
  vLinha: Integer;
  vFechamentoCaixa: TStrings;
begin
  DMFechamentoCaixa.rdprtCAIXA.OpcoesPreview.Preview := True;
  UClassFechamentoCaixa.AbrirQueryImpressao(pFechamento);
  vFechamentoCaixa := TStringList.Create;
  try
    vFechamentoCaixa.Clear;
    vFechamentoCaixa.Add('------------------------------------------------');
    vFechamentoCaixa.Add('                FECHAMENTO CAIXA                ');
    if (DMFechamentoCaixa.fdqryIMPRIMIR_FECHAMENTO_CAIXAFHC_STATUS.AsString = 'C') then
    vFechamentoCaixa.Add('                   (CANCELADO)                  ');
    vFechamentoCaixa.Add('------------------------------------------------');
    vFechamentoCaixa.Add('CODIGO.: ' + TGlobal.GetInstance.PreencherEspacoEsquerda(DMFechamentoCaixa.fdqryIMPRIMIR_FECHAMENTO_CAIXAFHC_ID.AsString, '0', 7) + '   ' + 'DATA: ' + FormatDateTime('DD/MM/YYYY', DMFechamentoCaixa.fdqryIMPRIMIR_FECHAMENTO_CAIXAFHC_DT_FECHAMENTO.AsDateTime) + '  ' + 'HORA: ' + FormatDateTime('HH:MM', DMFechamentoCaixa.fdqryIMPRIMIR_FECHAMENTO_CAIXAFHC_DT_LANCAMENTO.AsDateTime));
    vFechamentoCaixa.Add(Copy('CAIXA..: ' + TGlobal.GetInstance.PreencherEspacoEsquerda(DMFechamentoCaixa.fdqryIMPRIMIR_FECHAMENTO_CAIXAFHC_ECF.AsString, '0', 3) + ' - ' + DMFechamentoCaixa.fdqryIMPRIMIR_FECHAMENTO_CAIXAECF_DESCRICAO.AsString , 1, 48));
    vFechamentoCaixa.Add(Copy('USUARIO: ' + TGlobal.GetInstance.PreencherEspacoEsquerda(DMFechamentoCaixa.fdqryIMPRIMIR_FECHAMENTO_CAIXAFHC_USUARIO.AsString, '0', 3) + ' - ' + DMFechamentoCaixa.fdqryIMPRIMIR_FECHAMENTO_CAIXAUSU_NOME.AsString , 1, 48));
    vFechamentoCaixa.Add('------------------------------------------------');
    vFechamentoCaixa.Add('TP.MOEDA         TOT.CAIXA     GAVETA  DIFERENCA');
    vFechamentoCaixa.Add('------------------------------------------------');
    DMFechamentoCaixa.fdqryIMPRIMIR_FECHAMENTO_ITEM.First;
    while not(DMFechamentoCaixa.fdqryIMPRIMIR_FECHAMENTO_ITEM.Eof) do
    begin
      vFechamentoCaixa.Add(TGlobal.GetInstance.PreencherEspacoDireita(Copy(DMFechamentoCaixa.fdqryIMPRIMIR_FECHAMENTO_ITEMFHCI_ESPECIE_MOEDA.AsString, 1, 14), ' ', 15) +
                           TGlobal.GetInstance.PreencherEspacoEsquerda(formatfloat('###,##0.00', DMFechamentoCaixa.fdqryIMPRIMIR_FECHAMENTO_ITEMFHCI_TOTAL_MOEDA.AsCurrency), ' ', 11) +
                           TGlobal.GetInstance.PreencherEspacoEsquerda(formatfloat('###,##0.00', DMFechamentoCaixa.fdqryIMPRIMIR_FECHAMENTO_ITEMFHCI_VALOR_GAVETA.AsCurrency), ' ', 11) +
                           TGlobal.GetInstance.PreencherEspacoEsquerda(formatfloat('###,##0.00', DMFechamentoCaixa.fdqryIMPRIMIR_FECHAMENTO_ITEMFHCI_DIFERENCA.AsCurrency), ' ', 11));
      DMFechamentoCaixa.fdqryIMPRIMIR_FECHAMENTO_ITEM.Next;
    end;
    vFechamentoCaixa.Add('------------------------------------------------');
    vFechamentoCaixa.Add('QTDE VENDAS ........................: ' +
                         TGlobal.GetInstance.PreencherEspacoEsquerda(FormatFloat('##########', DMFechamentoCaixa.fdqryIMPRIMIR_FECHAMENTO_CAIXAFHC_QTDE_VENDA.AsInteger), ' ', 10));
    vFechamentoCaixa.Add('TOTAL VENDAS (R$) ..................: ' +
                         TGlobal.GetInstance.PreencherEspacoEsquerda(FormatFloat('###,##0.00', DMFechamentoCaixa.fdqryIMPRIMIR_FECHAMENTO_CAIXAFHC_VALOR_VENDA.AsCurrency), ' ', 10));
    vFechamentoCaixa.Add('TOTAL SANGRIA ......................: ' +
                         TGlobal.GetInstance.PreencherEspacoEsquerda(FormatFloat('###,##0.00', DMFechamentoCaixa.fdqryIMPRIMIR_FECHAMENTO_CAIXAFHC_VALOR_SAN.AsCurrency), ' ', 10));
    vFechamentoCaixa.Add('TOTAL SUPRIMENTO ...................: ' +
                         TGlobal.GetInstance.PreencherEspacoEsquerda(FormatFloat('###,##0.00', DMFechamentoCaixa.fdqryIMPRIMIR_FECHAMENTO_CAIXAFHC_VALOR_SUP.AsCurrency), ' ', 10));
    vFechamentoCaixa.Add('TOTAL CAIXA (R$) ...................: ' +
                         TGlobal.GetInstance.PreencherEspacoEsquerda(FormatFloat('###,##0.00', DMFechamentoCaixa.fdqryIMPRIMIR_FECHAMENTO_CAIXAFHC_VALOR_TOTAL.AsCurrency), ' ', 10));
    vFechamentoCaixa.Add('TOTAL GAVETA (R$) ..................: ' +
                         TGlobal.GetInstance.PreencherEspacoEsquerda(FormatFloat('###,##0.00', DMFechamentoCaixa.fdqryIMPRIMIR_FECHAMENTO_CAIXAFHC_VALOR_GAVETA.AsCurrency), ' ', 10));
    vFechamentoCaixa.Add('DIFERENCA (R$) .....................: ' +
                         TGlobal.GetInstance.PreencherEspacoEsquerda(FormatFloat('###,##0.00', DMFechamentoCaixa.fdqryIMPRIMIR_FECHAMENTO_CAIXAFHC_VALOR_DIFERENCA.AsCurrency), ' ', 10));
    vFechamentoCaixa.Add('------------------------------------------------');
    vFechamentoCaixa.Add(' ');
    vFechamentoCaixa.Add('ASS: ___________________________________________');
    //Imprime o relatório
    DMCupomFiscal.ECFImpressora.RelatorioGerencial(vFechamentoCaixa, 1, 0);
  finally
    DMFechamentoCaixa.fdqryIMPRIMIR_FECHAMENTO_CAIXA.Close;
    DMFechamentoCaixa.fdqryIMPRIMIR_FECHAMENTO_ITEM.Close;
  end;
end;

procedure CalcularValorRateado(pECF, pIdCupom: Integer);
var
  QueryCupom: TFDQuery;
  vTipo, vPercAplicado, vTributacao: string;
  vValor, vDiferenca: Currency;
begin
  vTipo         := EmptyStr;
  vPercAplicado := EmptyStr;
  vTributacao   := EmptyStr;
  vValor        := 0;
  QueryCupom         := TFDQuery.Create(nil);
  QueryCupom.Connection  := DMBase.fdconBase;
  QueryCupom.Transaction := DMCupomFiscal.fdtrnsCupomFiscal;
  QueryCupom.SQL.Clear;
  QueryCupom.SQL.Add(' Select                                                                                                                                              ');
  QueryCupom.SQL.Add('  tb_cupom_fiscal.cfi_id,                                                                                                                            ');
  QueryCupom.SQL.Add('  tb_cupom_fiscal.cfi_desconto_total,                                                                                                                ');
  QueryCupom.SQL.Add('  tb_cupom_fiscal.cfi_acrescimo_total,                                                                                                               ');
  QueryCupom.SQL.Add('  tb_cupom_fiscal.cfi_valor_total,                                                                                                                   ');
  QueryCupom.SQL.Add('  tb_cupom_fiscal.cfi_sub_total                                                                                                                      ');
  QueryCupom.SQL.Add(' from tb_cupom_fiscal                                                                                                                                ');
  QueryCupom.SQL.Add(' where                                                                                                                                               ');
  QueryCupom.SQL.Add('     ((tb_cupom_fiscal.cfi_empresa = :cfi_empresa)                                                                                                   ');
  QueryCupom.SQL.Add('   and                                                                                                                                               ');
  QueryCupom.SQL.Add('     (tb_cupom_fiscal.cfi_id = :cfi_id)                                                                                                              ');
  QueryCupom.SQL.Add('   and                                                                                                                                               ');
  QueryCupom.SQL.Add('     (tb_cupom_fiscal.cfi_ecf = :cfi_ecf))                                                                                                           ');
  QueryCupom.ParamByName('cfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  QueryCupom.ParamByName('cfi_id').AsInteger      := pIdCupom;
  QueryCupom.ParamByName('cfi_ecf').AsInteger     := pECF;
  QueryCupom.Open;
  if (QueryCupom.RecordCount > 0) then
  begin
    QueryCupom.First;
    while not(QueryCupom.Eof) do
    begin
      //Calculo porcentagem de desconto
      if (QueryCupom.FieldByName('cfi_desconto_total').AsCurrency > 0) then
      begin
        vTipo := 'D';
        vValor := QueryCupom.FieldByName('cfi_desconto_total').AsCurrency;
        vPercAplicado := FormatFloat('#########0.00000000000000', QueryCupom.FieldByName('cfi_desconto_total').AsCurrency /
                                                                  QueryCupom.FieldByName('cfi_sub_total').AsCurrency);
      end;

      //Calculo porcentagem de acrescimo
      if (QueryCupom.FieldByName('cfi_acrescimo_total').AsCurrency > 0) then
      begin
        vTipo := 'A';
        vValor := QueryCupom.FieldByName('cfi_acrescimo_total').AsCurrency;
        vPercAplicado := FormatFloat('#########0.00000000000000', QueryCupom.FieldByName('cfi_acrescimo_total').AsCurrency /
                                                                  QueryCupom.FieldByName('cfi_sub_total').AsCurrency);
      end;

      //Rateio os valores nos itens
      UClassCupomFiscal.CalcularValorAlquota(QueryCupom.FieldByName('cfi_id').AsInteger,
                                             vTipo,
                                             vPercAplicado);
      //Verifica se tem diferença no valor e aplica na maior aliquota
      vDiferenca := UClassCupomFiscal.CalcularDiferencaValor(QueryCupom.FieldByName('cfi_id').AsInteger,
                                                             vValor,
                                                             vTipo);
      //Verifica qual o maior valor do totalizador
      vTributacao := UClassCupomFiscal.RetornoMaiorTotalizador(QueryCupom.FieldByName('cfi_id').AsInteger);
      //Aplico a diferença no maior totalizador
      UClassCupomFiscal.AplicaValorDiferencaTotalizador(QueryCupom.FieldByName('cfi_id').AsInteger,
                                                        vDiferenca,
                                                        vTipo);
      QueryCupom.Next;
    end;
  end;
  QueryCupom.Close;
end;

procedure CalcularValorAlquota(pIdCupom: Integer; pTipo, pPorcentagem: String);
var
  QueryAliq: TFDQuery;
  vValorCalculado: Double;
begin
  QueryAliq         := TFDQuery.Create(nil);
  QueryAliq.Connection  := DMBase.fdconBase;
  QueryAliq.Transaction := DMCupomFiscal.fdtrnsCupomFiscal;
  QueryAliq.SQL.Clear;
  QueryAliq.SQL.Add('Select                                                                   ');
  QueryAliq.SQL.Add('    tb_cupom_fiscal_item.cfii_tributacao,                                ');
  QueryAliq.SQL.Add('    Sum(tb_cupom_fiscal_item.cfii_valor_total) as total_item             ');
  QueryAliq.SQL.Add('from tb_cupom_fiscal_item                                                ');
  QueryAliq.SQL.Add('where                                                                    ');
  QueryAliq.SQL.Add('    (                                                                    ');
  QueryAliq.SQL.Add('       (tb_cupom_fiscal_item.cfii_empresa = :cfi_empresa)                ');
  QueryAliq.SQL.Add('     and                                                                 ');
  QueryAliq.SQL.Add('       (tb_cupom_fiscal_item.cfii_cupom_fiscal = :cfii_id)               ');
  QueryAliq.SQL.Add('     and                                                                 ');
  QueryAliq.SQL.Add('       (tb_cupom_fiscal_item.cfii_situacao <> ''C'')                     ');
  QueryAliq.SQL.Add('    )                                                                    ');
  QueryAliq.SQL.Add('group by tb_cupom_fiscal_item.cfii_tributacao                            ');
  QueryAliq.ParamByName('cfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  QueryAliq.ParamByName('cfii_id').AsInteger     := pIdCupom;
  QueryAliq.Open;
  if (QueryAliq.RecordCount > 0) then
  begin
    QueryAliq.First;
    while not(QueryAliq.Eof) do
    begin
      //Calculo o valor
      vValorCalculado := TruncTo((StrToFloat(pPorcentagem) * QueryAliq.FieldByName('total_item').AsCurrency), 2);
      //Aplico o calculo nos itens
      UClassCupomFiscal.CalcularRateioItem(pIdCupom,
                                           vValorCalculado,
                                           QueryAliq.FieldByName('total_item').AsCurrency,
                                           pTipo,
                                           QueryAliq.FieldByName('cfii_tributacao').AsString);
      QueryAliq.Next;
    end;
  end;
  QueryAliq.Close;
end;

procedure CalcularRateioItem(pIdCupom: Integer; pValor, pTotal: Currency; pTipo, pTributacao: string);
var
  QueryItem: TFDQuery;
  vPercentagem: Double;
  vValor, vAcumulado, vDiferenca: Currency;
  vContador: Integer;
begin
  vValor       := 0;
  vAcumulado   := 0;
  vPercentagem := 0;
  vContador    := 0;
  QueryItem         := TFDQuery.Create(nil);
  QueryItem.Connection  := DMBase.fdconBase;
  QueryItem.Transaction := DMCupomFiscal.fdtrnsCupomFiscal;
  QueryItem.SQL.Clear;
  QueryItem.SQL.Add('Select                                                                   ');
  QueryItem.SQL.Add('    tb_cupom_fiscal_item.cfii_tributacao,                                ');
  QueryItem.SQL.Add('    tb_cupom_fiscal_item.cfii_sequencial,                                ');
  QueryItem.SQL.Add('    tb_cupom_fiscal_item.cfii_valor_total                                ');
  QueryItem.SQL.Add('from tb_cupom_fiscal_item                                                ');
  QueryItem.SQL.Add('where                                                                    ');
  QueryItem.SQL.Add('    (                                                                    ');
  QueryItem.SQL.Add('       (tb_cupom_fiscal_item.cfii_empresa = :cfi_empresa)                ');
  QueryItem.SQL.Add('     and                                                                 ');
  QueryItem.SQL.Add('       (tb_cupom_fiscal_item.cfii_cupom_fiscal = :cfii_id)               ');
  QueryItem.SQL.Add('     and                                                                 ');
  QueryItem.SQL.Add('       (tb_cupom_fiscal_item.cfii_tributacao = :cfii_tributacao)         ');
  QueryItem.SQL.Add('     and                                                                 ');
  QueryItem.SQL.Add('       (tb_cupom_fiscal_item.cfii_situacao <> ''C'')                     ');
  QueryItem.SQL.Add('    )                                                                    ');
  QueryItem.SQL.Add(' order by tb_cupom_fiscal_item.cfii_valor_total                          ');

  QueryItem.ParamByName('cfi_empresa').AsInteger    := TGlobal.GetInstance.EmpId;
  QueryItem.ParamByName('cfii_id').AsInteger        := pIdCupom;
  QueryItem.ParamByName('cfii_tributacao').AsString := pTributacao;
  QueryItem.Open;
  if (QueryItem.RecordCount > 0) then
  begin
    QueryItem.Last;
    QueryItem.First;
    //Calculo a porcentagem
    vPercentagem := pValor / pTotal;
    while not(QueryItem.Eof) do
    begin
      //Contador de registros
      vContador := vContador + 1;
      //Calculo o valor da operação
      vValor := tglobal.GetInstance.Arredondar((vPercentagem *
                                                QueryItem.FieldByName('cfii_valor_total').AsCurrency), 2);
      //Acumulo o valor aplicado
      vAcumulado := vAcumulado + vValor;
      //Verifico se a diferença do acumulado para o valor calculado
      if (vContador = QueryItem.RecordCount) then
      begin
        if (vAcumulado > pValor) then
        begin
          vDiferenca := (vAcumulado - pValor);
          vValor := vValor - vDiferenca;
        end
        else
        if (vAcumulado < pValor) then
        begin
          vDiferenca := (pValor - vAcumulado);
          vValor := vValor + vDiferenca;
        end;
      end;
      //Salvo o valor no item
      UClassCupomFiscal.AtualizaValorRateio(pIdCupom,
                                            QueryItem.FieldByName('cfii_sequencial').AsInteger,
                                            pTipo,
                                            vValor);
      QueryItem.Next;
    end;
  end;
end;

procedure AtualizaValorRateio(pIdCupom, pSequencial: Integer; pTipo: string; pValor: Currency);
var
  QueryRateio: TFDQuery;
begin
  QueryRateio         := TFDQuery.Create(nil);
  QueryRateio.Connection  := DMBase.fdconBase;
  QueryRateio.Transaction := DMCupomFiscal.fdtrnsCupomFiscal;
  QueryRateio.SQL.Clear;
  QueryRateio             := TFDQuery.Create(nil);
  QueryRateio.Connection  := DMBase.fdconBase;
  QueryRateio.Transaction := DMCupomFiscal.fdtrnsCupomFiscal;
  QueryRateio.SQL.Clear;
  QueryRateio.SQL.Add(' UPDATE tb_cupom_fiscal_item                                   ');

  if (pTipo = 'D') then
    QueryRateio.SQL.Add('    SET tb_cupom_fiscal_item.cfii_desconto_rateado = :pValor   ')
  else
    QueryRateio.SQL.Add('    SET tb_cupom_fiscal_item.cfii_acrescimo_rateado = :pValor   ');

  QueryRateio.SQL.Add(' where                                                         ');
  QueryRateio.SQL.Add('     (tb_cupom_fiscal_item.cfii_empresa = :cfii_empresa)       ');
  QueryRateio.SQL.Add('   and                                                         ');
  QueryRateio.SQL.Add('     (tb_cupom_fiscal_item.cfii_cupom_fiscal = :cfii_id)       ');
  QueryRateio.SQL.Add('   and                                                         ');
  QueryRateio.SQL.Add('     (tb_cupom_fiscal_item.cfii_sequencial = :cfii_sequencial) ');
  QueryRateio.ParamByName('cfii_empresa').AsInteger    := TGlobal.GetInstance.EmpId;
  QueryRateio.ParamByName('cfii_id').AsInteger         := pIdCupom;
  QueryRateio.ParamByName('cfii_sequencial').AsInteger := pSequencial;
  QueryRateio.ParamByName('pValor').AsCurrency         := pValor;
  QueryRateio.ExecSQL;
  QueryRateio.Close;
end;

Function CalcularDiferencaValor(pIdCupom: integer; pValor: Currency; pTipo: string): Currency;
var
  QueryValor, QueryAliq, QueryItem, QueryRateio: TFDQuery;
  vDiferenca: Currency;
begin
  QueryValor             := TFDQuery.Create(nil);
  QueryValor.Connection  := DMBase.fdconBase;
  QueryValor.Transaction := DMCupomFiscal.fdtrnsCupomFiscal;
  //Somo o valor rateado no cupom
  QueryValor.SQL.Clear;
  QueryValor.SQL.Add(' select                                                                                    ');

  if (pTipo = 'D') then
    QueryValor.SQL.Add('     Sum(coalesce(tb_cupom_fiscal_item.cfii_desconto_rateado, 0)) as Total_rateado       ')
  else
    QueryValor.SQL.Add('     Sum(coalesce(tb_cupom_fiscal_item.cfii_acrescimo_rateado, 0)) as Total_rateado      ');

  QueryValor.SQL.Add(' from tb_cupom_fiscal_item                                                                 ');
  QueryValor.SQL.Add(' where                                                                                     ');
  QueryValor.SQL.Add('    ((tb_cupom_fiscal_item.cfii_empresa = :cfii_empresa)                                   ');
  QueryValor.SQL.Add(' and                                                                                       ');
  QueryValor.SQL.Add('    (tb_cupom_fiscal_item.cfii_cupom_fiscal = :cfii_id))                                   ');
  QueryValor.ParamByName('cfii_empresa').AsInteger   := TGlobal.GetInstance.EmpId;
  QueryValor.ParamByName('cfii_id').AsInteger        := pIdCupom;
  QueryValor.Open;

  if (QueryValor.RecordCount > 0) then
    Result := (pValor - QueryValor.FieldByName('Total_rateado').AsCurrency)
  else
    Result := 0;
end;

function RetornoMaiorTotalizador(pIdCupom: integer): string;
var
  QueryAliq: TFDQuery;
begin
  QueryAliq             := TFDQuery.Create(nil);
  QueryAliq.Connection  := DMBase.fdconBase;
  QueryAliq.Transaction := DMCupomFiscal.fdtrnsCupomFiscal;
  //Pego a maior totalizador
  QueryAliq.SQL.Clear;
  QueryAliq.SQL.Add(' select first 1                                                                      ');
  QueryAliq.SQL.Add('  tb_cupom_fiscal_item.cfii_aliquota,                                                ');
  QueryAliq.SQL.Add('  tb_cupom_fiscal_item.cfii_tributacao,                                              ');
  QueryAliq.SQL.Add('  sum((coalesce(tb_cupom_fiscal_item.cfii_valor_total, 0) -                          ');
  QueryAliq.SQL.Add('      coalesce(tb_cupom_fiscal_item.cfii_desconto_rateado, 0)) +                     ');
  QueryAliq.SQL.Add('      coalesce(tb_cupom_fiscal_item.cfii_acrescimo_rateado, 0))                      ');
  QueryAliq.SQL.Add('  as total_item                                                                      ');
  QueryAliq.SQL.Add(' from tb_cupom_fiscal_item                                                           ');
  QueryAliq.SQL.Add(' where                                                                               ');
  QueryAliq.SQL.Add('   (                                                                                 ');
  QueryAliq.SQL.Add('     (tb_cupom_fiscal_item.cfii_empresa = :cfii_empresa)                             ');
  QueryAliq.SQL.Add('    and                                                                              ');
  QueryAliq.SQL.Add('     (tb_cupom_fiscal_item.cfii_situacao <> ''C'')                                   ');
  QueryAliq.SQL.Add('    and                                                                              ');
  QueryAliq.SQL.Add('     (tb_cupom_fiscal_item.cfii_aliquota > 0)                                        ');
  QueryAliq.SQL.Add('    and                                                                              ');
  QueryAliq.SQL.Add('     (tb_cupom_fiscal_item.cfii_cupom_fiscal = :cfii_id)                             ');
  QueryAliq.SQL.Add('    and                                                                              ');
  QueryAliq.SQL.Add('     (tb_cupom_fiscal_item.cfii_aliquota > 0)                                        ');
  QueryAliq.SQL.Add('   )                                                                                 ');
  QueryAliq.SQL.Add(' group by tb_cupom_fiscal_item.cfii_tributacao, tb_cupom_fiscal_item.cfii_aliquota   ');
  QueryAliq.SQL.Add(' order by total_item desc, tb_cupom_fiscal_item.cfii_aliquota                        ');
  QueryAliq.ParamByName('cfii_empresa').AsInteger   := TGlobal.GetInstance.EmpId;
  QueryAliq.ParamByName('cfii_id').AsInteger        := pIdCupom;
  QueryAliq.Open;
  if (QueryAliq.RecordCount > 0) then
    Result := QueryAliq.FieldByName('cfii_tributacao').AsString
  else
    Result := EmptyStr;
  QueryAliq.Close;
end;

procedure AplicaValorDiferencaTotalizador(pIdCupom: integer; pValor: Currency; pTipo: string);
var
  QueryAliq: TFDQuery;
  vValor: Currency;
begin
  QueryAliq             := TFDQuery.Create(nil);
  QueryAliq.Connection  := DMBase.fdconBase;
  QueryAliq.Transaction := DMCupomFiscal.fdtrnsCupomFiscal;
  //Pego o item com maior valor para calcular com a diferença
  QueryAliq.SQL.Clear;
  QueryAliq.SQL.Add('  select first 1                                                                         ');
  QueryAliq.SQL.Add('  tb_cupom_fiscal_item.cfii_sequencial,                                                  ');
  QueryAliq.SQL.Add('  tb_cupom_fiscal_item.cfii_valor_total,                                                 ');
  QueryAliq.SQL.Add('  coalesce(tb_cupom_fiscal_item.cfii_desconto_rateado, 0) as cfii_desconto_rateado,      ');
  QueryAliq.SQL.Add('  coalesce(tb_cupom_fiscal_item.cfii_acrescimo_rateado, 0) as cfii_acrescimo_rateado     ');
  QueryAliq.SQL.Add(' from tb_cupom_fiscal_item                                                               ');
  QueryAliq.SQL.Add(' where                                                                                   ');
  QueryAliq.SQL.Add('   (                                                                                     ');
  QueryAliq.SQL.Add('     (tb_cupom_fiscal_item.cfii_empresa = :cfii_empresa)                                 ');
  QueryAliq.SQL.Add('    and                                                                                  ');
  QueryAliq.SQL.Add('     (tb_cupom_fiscal_item.cfii_situacao <> ''C'')                                       ');
  QueryAliq.SQL.Add('    and                                                                                  ');
  QueryAliq.SQL.Add('     (tb_cupom_fiscal_item.cfii_cupom_fiscal = :cfii_id)                                 ');
  QueryAliq.SQL.Add('    and                                                                                  ');
  QueryAliq.SQL.Add('     (tb_cupom_fiscal_item.cfii_tributacao = :cfii_tributacao)                           ');
  QueryAliq.SQL.Add('   )                                                                                     ');
  QueryAliq.SQL.Add(' order by tb_cupom_fiscal_item.cfii_valor_total desc                                     ');
  QueryAliq.ParamByName('cfii_empresa').AsInteger   := TGlobal.GetInstance.EmpId;
  QueryAliq.ParamByName('cfii_id').AsInteger        := pIdCupom;
  QueryAliq.ParamByName('cfii_tributacao').AsString := UClassCupomFiscal.RetornoMaiorTotalizador(pIdCupom);
  QueryAliq.Open;
  if (QueryAliq.RecordCount > 0) then
  begin
    if pTipo = 'D' then
      vValor := QueryAliq.FieldByName('cfii_desconto_rateado').AsCurrency + pValor
    else
    if pTipo = 'A' then
      vValor := QueryAliq.FieldByName('cfii_acrescimo_rateado').AsCurrency + pValor;
    //Lanço o valor no item
    UClassCupomFiscal.AtualizaValorRateio(pIdCupom,
                                          QueryAliq.FieldByName('cfii_sequencial').AsInteger,
                                          pTipo,
                                          vValor);
  end;
end;

function RetornarUltimoItemVendido(pCupomID, pECF: Integer): TCupomFiscalUltimoItem;
var
  vObjUltimoItem: TCupomFiscalUltimoItem;
  Query: TFDQuery;
begin
  vObjUltimoItem := TCupomFiscalUltimoItem.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCupomFiscal.fdtrnsCupomFiscal;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select first 1                                                                                                                                                                 ');
    Query.SQL.Add('   tb_cupom_fiscal_item.cfii_produto,                                                                                                                                          ');
    Query.SQL.Add('   tb_cupom_fiscal_item.cfii_situacao,                                                                                                                                         ');
    Query.SQL.Add('   tb_cupom_fiscal_item.cfii_quantidade,                                                                                                                                       ');
    Query.SQL.Add('   tb_cupom_fiscal_item.cfii_valor_unitario,                                                                                                                                   ');
    Query.SQL.Add('   tb_cupom_fiscal_item.cfii_valor_total,                                                                                                                                      ');
    Query.SQL.Add('   tb_cupom_fiscal_item.cfii_indicador_desconto,                                                                                                                               ');
    Query.SQL.Add('   tb_cupom_fiscal_item.cfii_indicador_acrescimo                                                                                                                               ');
    Query.SQL.Add('from tb_cupom_fiscal                                                                                                                                                           ');
    Query.SQL.Add('   inner join tb_cupom_fiscal_item on (tb_cupom_fiscal.cfi_empresa = tb_cupom_fiscal_item.cfii_empresa) and (tb_cupom_fiscal.cfi_id = tb_cupom_fiscal_item.cfii_cupom_fiscal)  ');
    Query.SQL.Add('where                                                                                                                                                                          ');
    Query.SQL.Add('   (                                                                                                                                                                           ');
    Query.SQL.Add('       (tb_cupom_fiscal.cfi_empresa = :cfi_empresa)                                                                                                                            ');
    Query.SQL.Add('    and                                                                                                                                                                        ');
    Query.SQL.Add('       (tb_cupom_fiscal.cfi_id = :cfi_id)                                                                                                                                      ');
    Query.SQL.Add('    and                                                                                                                                                                        ');
    Query.SQL.Add('       (tb_cupom_fiscal.cfi_ecf = :cfi_ecf)                                                                                                                                    ');
    Query.SQL.Add('   )                                                                                                                                                                           ');
    Query.SQL.Add('order by tb_cupom_fiscal_item.cfii_sequencial desc                                                                                                                             ');
    Query.ParamByName('cfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('cfi_id').AsInteger := pCupomID;
    Query.ParamByName('cfi_ecf').AsInteger := pECF;
    Query.Open;
    vObjUltimoItem.CfiiUltimoCodProduto         := Query.FieldByName('cfii_produto').AsInteger;
    vObjUltimoItem.CfiiUltimoSituacao           := Query.FieldByName('cfii_situacao').AsString;
    vObjUltimoItem.CfiiUltimoQtde               := Query.FieldByName('cfii_quantidade').AsCurrency;
    vObjUltimoItem.CfiiUltimoUnitario           := Query.FieldByName('cfii_valor_unitario').AsCurrency;
    vObjUltimoItem.CfiiUltimoValorTotal         := Query.FieldByName('cfii_valor_total').AsCurrency;
    vObjUltimoItem.CfiiUltimoIndicadorDesconto  := Query.FieldByName('cfii_indicador_desconto').AsString;
    vObjUltimoItem.CfiiUltimoIndicadorAcrescimo := Query.FieldByName('cfii_indicador_acrescimo').AsString;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vObjUltimoItem;
end;

procedure MostrarMensagem(pMensagem: string; pAltura: Integer);
begin
  Application.CreateForm(TFrmProdutoNaoCadastrado, FrmProdutoNaoCadastrado);
  try
    if (pAltura > 0) then
      FrmProdutoNaoCadastrado.Height := pAltura;
    FrmProdutoNaoCadastrado.vDescricao := pMensagem;
    FrmProdutoNaoCadastrado.ShowModal;
  finally
    FreeAndNil(FrmProdutoNaoCadastrado);
  end;
end;

function PegaModeloECF(pModelo: integer): string;
begin
  case pModelo of
    0  : Result := 'Nenhum';
    1  : Result := 'NaoFiscal';
    2  : Result := 'Bematech';
    3  : Result := 'Sweda';
    4  : Result := 'Daruma';
    5  : Result := 'Schalter';
    6  : Result := 'Mecaf';
    7  : Result := 'Yanco';
    8  : Result := 'DataRegis';
    9  : Result := 'Urano';
    10 : Result := 'Cash';
    11 : Result := 'Quattro';
    12 : Result := 'FiscNET';
    13 : Result := 'Epson';
    14 : Result := 'NCR';
    15 : Result := 'SwedaSTX';
  end;
end;

//Verifica se está faltando movimento sem redução Z
procedure AbrirQueryVerificaReducaoZ(pECF: Integer);
begin
  // Abrir Query para manutenção de Cupom Fiscal
  DMCupomfiscal.fdqryVerificaUltimoZ.Close;
  DMCupomfiscal.fdqryVerificaUltimoZ.ParamByName('cfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCupomfiscal.fdqryVerificaUltimoZ.ParamByName('cfi_ecf').AsInteger := pECF;
  DMCupomfiscal.fdqryVerificaUltimoZ.Open;
end;

procedure FecharQueryVerificaReducaoZ();
begin
  DMCupomfiscal.fdqryVerificaUltimoZ.Close;
end;

function VerificarSePodeGerarFinanceiro(pOrcamento: Integer): Boolean;
var
  Query: TFDQuery;
begin
  Result := True;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCupomFiscal.fdtrnsCupomFiscal;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                             ');
    Query.SQL.Add('     tb_orcamento.orc_status                        ');
    Query.SQL.Add(' from tb_orcamento                                  ');
    Query.SQL.Add(' where                                              ');
    Query.SQL.Add('    (                                               ');
    Query.SQL.Add('       (tb_orcamento.orc_empresa = :orc_empresa)    ');
    Query.SQL.Add('    and                                             ');
    Query.SQL.Add('       (tb_orcamento.orc_id = :orc_id)              ');
    Query.SQL.Add('    )                                               ');
    Query.ParamByName('orc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('orc_id').AsInteger := pOrcamento;
    Query.Open;
    if (Query.RecordCount) > 0 then
    begin
      if (Query.FieldByName('orc_status').AsString = 'D') then      
        Result := True
      else
      begin
        Result := False;  
        UClassCupomFiscal.MostrarMensagem('Financeiro gerado em outro processo.');
      end;
    end;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure ExcluirRecebimentosEfetuados(pECF, pCupom: Integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCupomFiscal.fdtrnsCupomFiscal;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' Delete                                                                 ');
    Query.SQL.Add(' from tb_cupom_fiscal_pgto                                              ');
    Query.SQL.Add(' where                                                                  ');
    Query.SQL.Add('  (tb_cupom_fiscal_pgto.cfpg_empresa      = :cfpg_empresa) and          ');
    Query.SQL.Add('  (tb_cupom_fiscal_pgto.cfpg_ecf          = :cfpg_ecf) and              ');
    Query.SQL.Add('  (tb_cupom_fiscal_pgto.cfpg_cupom_fiscal = :cfpg_cupom_fiscal)         ');
    Query.ParamByName('cfpg_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('cfpg_ecf').AsInteger := TConfiguracaoECF.GetInstance.ECF_ID;
    Query.ParamByName('cfpg_cupom_fiscal').AsInteger := pCupom;
    Query.ExecSQL;
    Query.Close;
    //
    DMCupomFiscal.fdqryTB_PGTO_EFETUADOS.Refresh;
  finally
    FreeAndNil(Query);
  end;
end;

// Pesquisa Conv Unidade
procedure AbrirQueryPesquisaConvUN();
begin
  DMCupomFiscal.fdqryPESQUISA_CONV_UNIDADE.Close;
  DMCupomFiscal.fdqryPESQUISA_CONV_UNIDADE.ParamByName('prdu_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCupomFiscal.fdqryPESQUISA_CONV_UNIDADE.ParamByName('prdu_produto').AsInteger := DMCupomFiscal.fdqryPESQUISAR_PRODUTOPRD_ID.AsInteger;
  DMCupomFiscal.fdqryPESQUISA_CONV_UNIDADE.Open();
end;

procedure FecharQueryPesquisaConvUN();
begin
  DMCupomFiscal.fdqryPESQUISA_CONV_UNIDADE.Close;
end;

//Touch
procedure AbrirQueryListaOrcamentoTouch;
begin
  DMCupomFiscal.fdqryLISTA_ORCAMENTO_TOUCH.Close;
  DMCupomFiscal.fdqryLISTA_ORCAMENTO_TOUCH.ParamByName('orc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCupomFiscal.fdqryLISTA_ORCAMENTO_TOUCH.Open();
end;

function BuscaDadosComanda(pComanda: Integer; pStatus: string): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCupomFiscal.fdtrnsCupomFiscal;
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

function RetornaDadosComanda(pComanda: Integer): TComanda;
var
  Query: TFDQuery;
  vComanda: TComanda;
begin
  vComanda := TComanda.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCupomFiscal.fdtrnsCupomFiscal;
    Query.Close;
    Query.SQL.Clear;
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
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vComanda;
end;

function VerificaSeExisteComanda(pComanda: Integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCupomFiscal.fdtrnsCupomFiscal;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                         ');
    Query.SQL.Add('     tb_orcamento.orc_id                        ');
    Query.SQL.Add(' from tb_orcamento                              ');
    Query.SQL.Add(' where                                          ');
    Query.SQL.Add('     (tb_orcamento.orc_empresa = :orc_empresa)  ');
    Query.SQL.Add('   and                                          ');
    Query.SQL.Add('     (tb_orcamento.orc_comanda = :orc_comanda)  ');
    Query.SQL.Add('   and                                          ');
    Query.SQL.Add('     (tb_orcamento.orc_status = ''D'')          ');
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

procedure TransferirMesas(pOrcamentoOrigem, pOrcamentoDestino, pOrigem: Integer; pExiste: Boolean);
var
  Query, QueryOrc: TFDQuery;
  vNumOrc: Integer;
begin
  //Query
  Query := TFDQuery.Create(nil);
  Query.Connection := DMBase.fdconBase;
  Query.Transaction := DMCupomFiscal.fdtrnsCupomFiscal;
  Query.Close;
  Query.SQL.Clear;
  Query.SQL.Add(' select * from tb_orcamento                        ');
  Query.SQL.Add(' where                                             ');
  Query.SQL.Add('     (tb_orcamento.orc_empresa = :orc_empresa)     ');
  Query.SQL.Add('   and                                  ');
  Query.SQL.Add('     (tb_orcamento.orc_id = :orc_id)         ');
  Query.ParamByName('orc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  Query.ParamByName('orc_id').AsInteger := pOrcamentoOrigem;
  Query.Open();
  if (Query.RecordCount > 0) then
  begin
    if (pExiste = True) then
    begin
      //Incluir item
      IncluirOrcamentoItem(pOrcamentoOrigem, pOrcamentoDestino, pOrigem, pExiste);
      DeletarVendaOrigem(pOrcamentoOrigem);
      CalculaOrcamento(pOrcamentoDestino);
    end
    else
    begin
      vNumOrc := TGlobal.GetInstance.proximoID('TB_ORCAMENTO');
      //Query orçamento
      QueryOrc := TFDQuery.Create(nil);
      QueryOrc.Connection := DMBase.fdconBase;
      QueryOrc.Transaction := DMCupomFiscal.fdtrnsCupomFiscal;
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
      QueryOrc.ParamByName('ORC_COMANDA').AsInteger            := pOrigem;
      QueryOrc.ExecSQL;
      QueryOrc.Close;

      //Incluir item
      IncluirOrcamentoItem(pOrcamentoOrigem, vNumOrc, pOrigem, pExiste);

      DeletarVendaOrigem(pOrcamentoOrigem);
    end;
  end;
end;

function SequencialOrcamentoItem(pOrcamento: Integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCupomFiscal.fdtrnsCupomFiscal;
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

procedure IncluirOrcamentoItem(pOrcamentoOrigem, pOrcamentoDestino, pOrigem: Integer; pExiste: Boolean);
var
  Query, QueryItens, QueryCompl: TFDQuery;
  vSeqItem: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    //Query ação
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCupomFiscal.fdtrnsCupomFiscal;
    //Query Itens
    QueryItens := TFDQuery.Create(nil);
    QueryItens.Connection := DMBase.fdconBase;
    QueryItens.Transaction := DMCupomFiscal.fdtrnsCupomFiscal;
    //Query complemento
    QueryCompl := TFDQuery.Create(nil);
    QueryCompl.Connection := DMBase.fdconBase;
    QueryCompl.Transaction := DMCupomFiscal.fdtrnsCupomFiscal;

    QueryItens.Close;
    QueryItens.SQL.Clear;
    QueryItens.SQL.Add(' select                            ');
    QueryItens.SQL.Add('   ORCI_EMPRESA,                   ');
    QueryItens.SQL.Add('   ORCI_ORCAMENTO,                 ');
    QueryItens.SQL.Add('   ORCI_SEQUENCIAL,                ');
    QueryItens.SQL.Add('   ORCI_PRODUTO,                   ');
    QueryItens.SQL.Add('   ORCI_OBS_ITEM,                  ');
    QueryItens.SQL.Add('   ORCI_UNIDADE,                   ');
    QueryItens.SQL.Add('   ORCI_QUANTIDADE,                ');
    QueryItens.SQL.Add('   ORCI_VOLUMES,                   ');
    QueryItens.SQL.Add('   ORCI_VALOR_UNITARIO,            ');
    QueryItens.SQL.Add('   ORCI_VALOR_UNITARIO_PRODUTO,    ');
    QueryItens.SQL.Add('   ORCI_STATUS,                    ');
    QueryItens.SQL.Add('   ORCI_SUB_TOTAL,                 ');
    QueryItens.SQL.Add('   ORCI_VALOR_TOTAL,               ');
    QueryItens.SQL.Add('   ORCI_VALOR_DESCONTO,            ');
    QueryItens.SQL.Add('   ORCI_VALOR_ACRESCIMO,           ');
    QueryItens.SQL.Add('   ORCI_TRIBUTACAO,                ');
    QueryItens.SQL.Add('   ORCI_ALIQUOTA,                  ');
    QueryItens.SQL.Add('   ORCI_FATOR_CONVERSAO,           ');
    QueryItens.SQL.Add('   ORCI_QTDE_CONVERSAO,            ');
    QueryItens.SQL.Add('   ORCI_QTDE_ESTOQUE,              ');
    QueryItens.SQL.Add('   ORCI_PRODUTO_DIGITADO,          ');
    QueryItens.SQL.Add('   ORCI_LOCAL_PREPARO,             ');
    QueryItens.SQL.Add('   ORCI_LOCAL_VENDA,               ');
    QueryItens.SQL.Add('   ORCI_COMISSAO                   ');
    QueryItens.SQL.Add(' from tb_orcamento_item      ');
    QueryItens.SQL.Add(' where                                                  ');
    QueryItens.SQL.Add('     (tb_orcamento_item.orci_empresa = :orci_empresa)   ');
    QueryItens.SQL.Add('   and                                                  ');
    QueryItens.SQL.Add('     (tb_orcamento_item.orci_orcamento = :orci_id)      ');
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
        vSeqItem     := UClassCupomFiscal.SequencialOrcamentoItem(pOrcamentoDestino);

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
        UClassCupomFiscal.MovimentarEstoqueOrcamentoItem('C',
                                                         pOrcamentoOrigem,
                                                         Query.ParamByName('ORCI_SEQUENCIAL').AsInteger,
                                                         QueryItens.FieldByName('ORCI_PRODUTO').AsInteger,
                                                         0,
                                                         QueryItens.FieldByName('ORCI_QUANTIDADE').AsCurrency);

        //Baixar Estoque orçamento novo
        UClassCupomFiscal.MovimentarEstoqueOrcamentoItem('I',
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

        QueryItens.Next;
      end;
    end;
    if (DMCupomFiscal.fdtrnsCupomFiscal.Active) then
      DMCupomFiscal.fdtrnsCupomFiscal.CommitRetaining;
  finally
    FreeAndNil(Query);
  end;
end;

procedure MovimentarEstoqueOrcamentoItem(pAcao : string; pOrcamento, pSegItem, pProduto, pGrade: Integer; pQtde: Currency);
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
    if (pAcao = 'I') or (pAcao = 'A') then
    begin
      objProdutoMov.PrdmDtMovimento      := getNow;
      objProdutoMov.PrdmTipo             := 'SAI';
      objProdutoMov.PrdmHistorico        := 'SAÍDA REFERENTE A ORCAMENTO: '+ IntToStr(pOrcamento);
    end
    else
    // Se for Cancelamento
    if (pAcao = 'C') then
    begin
      objProdutoMov.PrdmDtMovimento      := Date;
      // Se for Cancelamento de uma nota de Saída lança movimentação de Entrada
      objProdutoMov.PrdmTipo           := 'ENT';
      objProdutoMov.PrdmHistorico      := 'ENTRADA REFERENTE AO CANCELAMENTO DO ORCAMENTO: '+ IntToStr(pOrcamento);
    end;
    // Incluir Movimentação para o Produto
    UClassProduto.IncluirMovimentacaoProduto(objProdutoMov, DMCupomFiscal.fdtrnsCupomFiscal);
  finally
    FreeAndNil(objProdutoMov);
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
    Query.Transaction := DMCupomFiscal.fdtrnsCupomFiscal;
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
    if (DMCupomFiscal.fdtrnsCupomFiscal.Active) then
      DMCupomFiscal.fdtrnsCupomFiscal.CommitRetaining;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AbrirQueryImpressaoResumoMesa(pOrcamento: Integer);
begin
  DMCupomFiscal.fdqryIMP_CONF_MESA.Close;
  DMCupomFiscal.fdqryIMP_CONF_MESA.ParamByName('orci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCupomFiscal.fdqryIMP_CONF_MESA.ParamByName('orci_id').AsInteger := pOrcamento;
  DMCupomFiscal.fdqryIMP_CONF_MESA.Open;
end;

procedure ImprimirResumoMesa(pOrcamento, pQtdePessoas: integer);
var
  vLinha, vIdOrcamento: Integer;
  vFechamentoCaixa: TStrings;
  vTransferido: string;
begin
  vIdOrcamento := 0;
  vTransferido := EmptyStr;
  vIdOrcamento := UClassCupomFiscal.BuscaDadosComanda(pOrcamento, 'D');
  UClassCupomFiscal.AbrirQueryImpressaoResumoMesa(vIdOrcamento);
  vFechamentoCaixa := TStringList.Create;
  try
    DMCupomFiscal.fdqryIMP_CONF_MESA.First;
    if (DMCupomFiscal.fdqryIMP_CONF_MESA.RecordCount > 0) then
    begin
      vFechamentoCaixa.Clear;
      vFechamentoCaixa.Add('------------------------------------------------');
      vFechamentoCaixa.Add('              CONFERENCIA DE MESA               ');
      vFechamentoCaixa.Add('------------------------------------------------');
      vFechamentoCaixa.Add('       AGUARDE A EMISSAO DO CUPOM FISCAL.       ');
      vFechamentoCaixa.Add('------------------------------------------------');

      vFechamentoCaixa.Add('MESA: ' + FormatFloat('000', DMCupomFiscal.fdqryIMP_CONF_MESAORC_COMANDA.AsInteger) +
                           '        ' +
                           'GARCOM: ' + Copy(DMCupomFiscal.fdqryIMP_CONF_MESAVDR_FANTASIA_APELIDO.AsString, 1, 15));

      vFechamentoCaixa.Add('DATA: ' + DMCupomFiscal.fdqryIMP_CONF_MESAORC_DT_LANCAMENTO.AsString);
      vFechamentoCaixa.Add('VENDA: ' + TGlobal.GetInstance.PreencherEspacoEsquerda(DMCupomFiscal.fdqryIMP_CONF_MESAORC_ID.AsString, '0', 6));

      vFechamentoCaixa.Add('------------------------------------------------');
      vFechamentoCaixa.Add('CODIGO DESCRICAO PRODUTO                        ');
      vFechamentoCaixa.Add('UNID X QUANTIDADE            UNITARIO   TOT ITEM');
      vFechamentoCaixa.Add('------------------------------------------------');

      while not(DMCupomFiscal.fdqryIMP_CONF_MESA.Eof) do
      begin
        //Se foi transferido completa descrição
        if (DMCupomFiscal.fdqryIMP_CONF_MESAORCI_COMANDA.AsInteger > 0) then
          vTransferido := ' Transf. da mesa ' + FormatFloat('000', DMCupomFiscal.fdqryIMP_CONF_MESAORCI_COMANDA.AsInteger);
        //Imprime a linha
        vFechamentoCaixa.Add(TGlobal.GetInstance.PreencherEspacoEsquerda(formatfloat('#####0', DMCupomFiscal.fdqryIMP_CONF_MESAORCI_PRODUTO.AsInteger), ' ', 6) + ' ' +
                             DMCupomFiscal.fdqryIMP_CONF_MESAPRD_DESCRICAO.AsString + vTransferido + sLineBreak +
                             TGlobal.GetInstance.PreencherEspacoEsquerda(DMCupomFiscal.fdqryIMP_CONF_MESAORCI_UNIDADE.AsString, ' ', 4) +
                             ' X ' +
                             TGlobal.GetInstance.PreencherEspacoEsquerda(formatfloat('#,##0.000', DMCupomFiscal.fdqryIMP_CONF_MESAORCI_QUANTIDADE.AsCurrency), ' ', 10) +
                             TGlobal.GetInstance.PreencherEspacoEsquerda(formatfloat('#,##0.00', DMCupomFiscal.fdqryIMP_CONF_MESAORCI_VALOR_TOTAL.AsCurrency / DMCupomFiscal.fdqryIMP_CONF_MESAORCI_QUANTIDADE.AsCurrency), ' ', 20) +
                             TGlobal.GetInstance.PreencherEspacoEsquerda(formatfloat('#,##0.00', DMCupomFiscal.fdqryIMP_CONF_MESAORCI_VALOR_TOTAL.AsCurrency), ' ', 11));

        DMCupomFiscal.fdqryIMP_CONF_MESA.Next;
      end;

      vFechamentoCaixa.Add('------------------------------------------------');
      vFechamentoCaixa.Add('TOTAL DA CONTA (R$) ................: ' +
                           TGlobal.GetInstance.PreencherEspacoEsquerda(FormatFloat('###,##0.00', DMCupomFiscal.fdqryIMP_CONF_MESAORC_VALOR_TOTAL.AsCurrency), ' ', 10));
      vFechamentoCaixa.Add('------------------------------------------------');
      vFechamentoCaixa.Add(' ');
      vFechamentoCaixa.Add('QTDE PESSOAS: ' + FormatFloat('##0', pQtdePessoas) +
                           '     ' +
                           'VALOR POR PESSOA: ' + TGlobal.GetInstance.PreencherEspacoEsquerda(FormatFloat('###,##0.00', DMCupomFiscal.fdqryIMP_CONF_MESAORC_VALOR_TOTAL.AsCurrency / pQtdePessoas), ' ', 10));
      vFechamentoCaixa.Add('PERMANENCIA: ' + CalculaPermanenciaMesa(DMCupomFiscal.fdqryIMP_CONF_MESAORC_DT_LANCAMENTO.AsDateTime));
      vFechamentoCaixa.Add('------------------------------------------------');
      vFechamentoCaixa.Add('          PARMASOFT LTDA (32) 3532-7797         ');
      vFechamentoCaixa.Add('  O SOFTWARE NA MEDIDA CERTA PARA SUA EMPRESA.  ');

      //Imprime o relatório
      DMCupomFiscal.ECFImpressora.RelatorioGerencial(vFechamentoCaixa, 1, TConfiguracaoECF.GetInstance.ECFIndice_Conf_Mesas);
      //Atualiza dados Orçamento
      UClassCupomFiscal.AtualizarDadosRelatorioGerencial(DMCupomFiscal.fdqryIMP_CONF_MESAORC_ID.AsInteger);
    end;
  finally
    DMCupomFiscal.fdqryIMP_CONF_MESA.Close;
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
    QueryItens.Transaction := DMCupomFiscal.fdtrnsCupomFiscal;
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
      QueryOrc.Transaction := DMCupomFiscal.fdtrnsCupomFiscal;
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
      if (DMCupomFiscal.fdtrnsCupomFiscal.Active) then
        DMCupomFiscal.fdtrnsCupomFiscal.CommitRetaining;
    end;
  finally
    FreeAndNil(QueryItens);
  end;
end;

procedure ImprimirMesasEmAberto();
var
  vLinha, vIdOrcamento: Integer;
  vMesasAbertas: TStrings;
  vTransferido: string;
begin
  vMesasAbertas := TStringList.Create;
  try
    UClassCupomFiscal.AbrirQueryListaOrcamentoTouch();
    DMCupomFiscal.fdqryLISTA_ORCAMENTO_TOUCH.First;
    if (DMCupomFiscal.fdqryLISTA_ORCAMENTO_TOUCH.RecordCount > 0) then
    begin
      vMesasAbertas.Clear;
      vMesasAbertas.Add('------------------------------------------------');
      vMesasAbertas.Add('            LISTAGEM MESAS EM ABERTO            ');
      vMesasAbertas.Add('------------------------------------------------');
      vMesasAbertas.Add('MESA DATA HORA DE ABERTURA           VALOR TOTAL');
      vMesasAbertas.Add('------------------------------------------------');

      while not(DMCupomFiscal.fdqryLISTA_ORCAMENTO_TOUCH.Eof) do
      begin
        vMesasAbertas.Add(' ' + FormatFloat('000', DMCupomFiscal.fdqryLISTA_ORCAMENTO_TOUCHORC_COMANDA.AsInteger) + ' ' +
                          TGlobal.GetInstance.PreencherEspacoDireita(DMCupomFiscal.fdqryLISTA_ORCAMENTO_TOUCHORC_DT_LANCAMENTO.AsString, ' ', 32) +
                          TGlobal.GetInstance.PreencherEspacoEsquerda(FormatFloat('##,##0.00', DMCupomFiscal.fdqryLISTA_ORCAMENTO_TOUCHORC_VALOR_TOTAL.AsCurrency), ' ', 11));
        DMCupomFiscal.fdqryLISTA_ORCAMENTO_TOUCH.Next;
      end;

      vMesasAbertas.Add('------------------------------------------------');
      //Imprime o relatório
      DMCupomFiscal.ECFImpressora.RelatorioGerencial(vMesasAbertas, 1, TConfiguracaoECF.GetInstance.ECFIndice_Mesas_Abertas);
    end;
  finally
    DMCupomFiscal.fdqryLISTA_ORCAMENTO_TOUCH.Close;
  end;
end;

procedure AtualizarDadosRelatorioGerencial(pOrcamento: Integer);
var
  QueryOrc: TFDQuery;
begin
  try
    //Query
    QueryOrc := TFDQuery.Create(nil);
    QueryOrc.Connection := DMBase.fdconBase;
    QueryOrc.Transaction := DMCupomFiscal.fdtrnsCupomFiscal;
    QueryOrc.Close;
    QueryOrc.SQL.Clear;
    QueryOrc.SQL.Add(' update TB_ORCAMENTO set ORC_REL_GERENCIAL = :ORC_REL_GERENCIAL,          ');
    QueryOrc.SQL.Add('                         ORC_REL_GERENCIAL_COO = :ORC_REL_GERENCIAL_COO,  ');
    QueryOrc.SQL.Add('                         ORC_REL_GERENCIAL_CER = :ORC_REL_GERENCIAL_CER   ');
    QueryOrc.SQL.Add(' where                                                                ');
    QueryOrc.SQL.Add('     (ORC_EMPRESA = :ORC_EMPRESA)                                     ');
    QueryOrc.SQL.Add('   and                                                                ');
    QueryOrc.SQL.Add('     (ORC_ID = :ORC_ID)                                               ');
    QueryOrc.ParamByName('ORC_EMPRESA').AsInteger            := TGlobal.GetInstance.EmpId;
    QueryOrc.ParamByName('ORC_ID').AsInteger                 := pOrcamento;
    QueryOrc.ParamByName('ORC_REL_GERENCIAL').AsString       := 'S';
    QueryOrc.ParamByName('ORC_REL_GERENCIAL_COO').AsString   := DMCupomFiscal.ECFImpressora.NumCOO;
    QueryOrc.ParamByName('ORC_REL_GERENCIAL_CER').AsInteger  := UClassCupomFiscal.RetornarNumCER;
    QueryOrc.ExecSQL;
  finally
    FreeAndNil(QueryOrc);
  end;
end;

function RetornarNumCER(): Integer;
var
  CNF: TACBrECFRelatorioGerencial;
  I, Resp: INTEGER;
begin
  Resp := 0;
  DMCupomFiscal.ECFImpressora.CarregaRelatoriosGerenciais;
  for I := 0 to DMCupomFiscal.ECFImpressora.RelatoriosGerenciais.Count - 1 do
  Begin
     CNF := DMCupomFiscal.ECFImpressora.RelatoriosGerenciais.Objects[I];
     if (DMCupomFiscal.ECFImpressora.RelatoriosGerenciais.Objects[I].Indice =
         FormatFloat('00', TConfiguracaoECF.GetInstance.ECFIndice_Conf_Mesas))
     then
     begin
       Resp := CNF.Contador;
     end;
  End;
 Result := Resp;
end;

procedure AbrirQueryOrcamentoGerencial();
begin
  DMCupomFiscal.fdqryINFO_ORCAMENTO_GER.Close;
  DMCupomFiscal.fdqryINFO_ORCAMENTO_GER.ParamByName('orc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCupomFiscal.fdqryINFO_ORCAMENTO_GER.ParamByName('orc_id').AsInteger := DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_NR_ORCAMENTO.AsInteger;
  DMCupomFiscal.fdqryINFO_ORCAMENTO_GER.Open();
end;

procedure CancelarMovimentacaoOrcamento(pOrcamento: Integer);
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCupomFiscal.fdtrnsCupomFiscal;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                    ');
    Query.SQL.Add('     tb_orcamento_item.orci_orcamento,                     ');
    Query.SQL.Add('     tb_orcamento_item.orci_sequencial,                    ');
    Query.SQL.Add('     tb_orcamento_item.orci_produto,                       ');
    Query.SQL.Add('     tb_orcamento_item.orci_grade,                         ');
    Query.SQL.Add('     tb_orcamento_item.orci_qtde_estoque                   ');
    Query.SQL.Add(' from tb_orcamento_item                                    ');
    Query.SQL.Add(' where                                                     ');
    Query.SQL.Add('     (tb_orcamento_item.orci_empresa = :orci_empresa)      ');
    Query.SQL.Add('   and                                                     ');
    Query.SQL.Add('     (tb_orcamento_item.orci_orcamento = :orci_orcamento)  ');
    Query.ParamByName('orci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('orci_orcamento').AsInteger := pOrcamento;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      Query.First;
      while not(Query.Eof) do
      begin
        UClassCupomFiscal.MovimentarEstoqueItemOrcamento('C',
                                                         Query.FieldByName('orci_orcamento').AsInteger,
                                                         Query.FieldByName('orci_sequencial').AsInteger,
                                                         Query.FieldByName('orci_produto').AsInteger,
                                                         Query.FieldByName('orci_grade').AsInteger,
                                                         Query.FieldByName('orci_qtde_estoque').AsInteger);
        Query.Next;
      end;
    end;
    Query.Close;
    if (DMCupomfiscal.fdtrnsCupomFiscal.Active) then
      DMCupomfiscal.fdtrnsCupomFiscal.CommitRetaining;
  finally
    FreeAndNil(Query);
  end;
end;

procedure MovimentarEstoqueItemOrcamento(pAcao : string; pOrcamento, pSegItem, pProduto, pGrade: Integer; pQtde: Currency);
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
    if (pAcao = 'I') or (pAcao = 'A') then
    begin
      objProdutoMov.PrdmDtMovimento      := getNow;
      objProdutoMov.PrdmTipo             := 'SAI';
      objProdutoMov.PrdmHistorico        := 'SAÍDA REFERENTE A ORCAMENTO: '+ IntToStr(pOrcamento);
    end
    else
    // Se for Cancelamento
    if (pAcao = 'C') then
    begin
      objProdutoMov.PrdmDtMovimento      := Date;
      // Se for Cancelamento de uma nota de Saída lança movimentação de Entrada
      objProdutoMov.PrdmTipo           := 'ENT';
      objProdutoMov.PrdmHistorico      := 'ENTRADA REFERENTE AO CANCELAMENTO DO ORCAMENTO: '+ IntToStr(pOrcamento);
    end;
    // Incluir Movimentação para o Produto
    UClassProduto.IncluirMovimentacaoProduto(objProdutoMov, DMCupomFiscal.fdtrnsCupomFiscal);
  finally
    FreeAndNil(objProdutoMov);
  end;
end;

function RetornarValorAplicarDesc(pIdCupom: Integer): Currency;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCupomFiscal.fdtrnsCupomFiscal;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                                                                  ');
    Query.SQL.Add('  coalesce(sum(tb_cupom_fiscal_item.cfii_valor_total), 0) as valor_total                                 ');
    Query.SQL.Add(' from tb_cupom_fiscal_item                                                                               ');
    Query.SQL.Add('   left outer join tb_produto on (tb_cupom_fiscal_item.cfii_empresa = tb_produto.prd_empresa) and        ');
    Query.SQL.Add('                                 (tb_cupom_fiscal_item.cfii_produto = tb_produto.prd_id)                 ');
    Query.SQL.Add(' where                                                                                                   ');
    Query.SQL.Add('      (tb_cupom_fiscal_item.cfii_empresa = :cfii_empresa)                                                ');
    Query.SQL.Add('   and                                                                                                   ');
    Query.SQL.Add('      (tb_cupom_fiscal_item.cfii_cupom_fiscal = :cfii_cupom_fiscal)                                      ');
    Query.SQL.Add('   and                                                                                                   ');
    Query.SQL.Add('      (tb_cupom_fiscal_item.cfii_status_item = ''A'')                                                    ');
    Query.SQL.Add('   and                                                                                                   ');
    Query.SQL.Add('      (tb_cupom_fiscal_item.cfii_situacao <> ''C'')                                                      ');
    Query.ParamByName('cfii_empresa').AsInteger   := TGlobal.GetInstance.EmpId;
    Query.ParamByName('cfii_cupom_fiscal').AsInteger := pIdCupom;
    Query.Open;
    Result :=  TGlobal.GetInstance.Arredondar(Query.FieldByName('valor_total').AsCurrency, 2);
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AbrirQueryCupomComanda(pIdCupom: integer);
begin
  DMCupomFiscal.fdqryTB_CUPOM_FISCAL_COMANDA.Close;
  DMCupomFiscal.fdqryTB_CUPOM_FISCAL_COMANDA.ParamByName('cfic_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCupomFiscal.fdqryTB_CUPOM_FISCAL_COMANDA.ParamByName('cfic_cupom_fiscal').AsInteger := pIdCupom;
  DMCupomFiscal.fdqryTB_CUPOM_FISCAL_COMANDA.Open();
end;

Function VerificarCupomComanda(pIdCupom, pIdOrcamento: Integer): Boolean;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCupomFiscal.fdtrnsCupomFiscal;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                                 ');
    Query.SQL.Add('    tb_cupom_fiscal_comanda.cfic_orcamento                              ');
    Query.SQL.Add(' from tb_cupom_fiscal_comanda                                           ');
    Query.SQL.Add(' where                                                                  ');
    Query.SQL.Add('      (tb_cupom_fiscal_comanda.cfic_empresa = :cfic_empresa)            ');
    Query.SQL.Add('   and                                                                  ');
    Query.SQL.Add('      (tb_cupom_fiscal_comanda.cfic_cupom_fiscal = :cfic_cupom_fiscal)  ');
    Query.SQL.Add('   and                                                                  ');
    Query.SQL.Add('      (tb_cupom_fiscal_comanda.cfic_orcamento = :cfic_orcamento)        ');
    Query.ParamByName('cfic_empresa').AsInteger   := TGlobal.GetInstance.EmpId;
    Query.ParamByName('cfic_cupom_fiscal').AsInteger := pIdCupom;
    Query.ParamByName('cfic_orcamento').AsInteger := pIdOrcamento;
    Query.Open;
    Result := (Query.RecordCount > 0);
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure IncluirCupomComanda(pIdCupom, pIdOrcamento, pComanda: Integer; pStatusOrc: string);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCupomFiscal.fdtrnsCupomFiscal;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' insert into TB_CUPOM_FISCAL_COMANDA (CFIC_EMPRESA,          ');
    Query.SQL.Add('                                      CFIC_CUPOM_FISCAL,     ');
    Query.SQL.Add('                                      CFIC_COMANDA,          ');
    Query.SQL.Add('                                      CFIC_ORCAMENTO,        ');
    Query.SQL.Add('                                      CFIC_STATUS_ANTERIOR)  ');
    Query.SQL.Add('                              values (:CFIC_EMPRESA,         ');
    Query.SQL.Add('                                      :CFIC_CUPOM_FISCAL,    ');
    Query.SQL.Add('                                      :CFIC_COMANDA,         ');
    Query.SQL.Add('                                      :CFIC_ORCAMENTO,       ');
    Query.SQL.Add('                                      :CFIC_STATUS_ANTERIOR) ');
    Query.ParamByName('CFIC_EMPRESA').AsInteger        := TGlobal.GetInstance.EmpId;
    Query.ParamByName('CFIC_CUPOM_FISCAL').AsInteger   := pIdCupom;
    Query.ParamByName('CFIC_ORCAMENTO').AsInteger      := pIdOrcamento;
    Query.ParamByName('CFIC_COMANDA').AsInteger        := pComanda;
    Query.ParamByName('CFIC_STATUS_ANTERIOR').AsString := pStatusOrc;
    Query.ExecSQL;
    if (DMCupomFiscal.fdtrnsCupomFiscal.Active) then
      DMCupomFiscal.fdtrnsCupomFiscal.CommitRetaining;
  finally
    FreeAndNil(Query);
  end;
end;

end.


