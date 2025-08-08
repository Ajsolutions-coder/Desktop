unit UManGerenciamento;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB,
  cxDBData, cxImageComboBox, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridCustomView, cxGrid, cxContainer,
  cxCurrencyEdit, cxTextEdit, cxDBEdit, Vcl.Mask, JvExMask, JvToolEdit,
  cxGroupBox, cxTL, cxTLdxBarBuiltInMenu, cxInplaceContainer, cxTLData,
  cxMaskEdit, cxCalendar, cxDBTL, System.DateUtils, cxGridChartView,
  cxGridDBChartView, cxCheckBox, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  dxSkinscxPCPainter, Vcl.Menus, cxButtons, Winapi.ShellAPI, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxSkinsdxBarPainter,
  dxSkinsdxRibbonPainter, cxGridCustomPopupMenu, cxGridPopupMenu, dxPSCore,
  dxPScxCommon, cxGridExportLink;

type
  TFrmManGerenciamento = class(TFrmManPadrao)
    pgcGerenciamento: TPageControl;
    tsResumo: TTabSheet;
    Panel1: TPanel;
    pnlFiltro: TPanel;
    tsFinanceiro: TTabSheet;
    tsContasPagar: TTabSheet;
    tsVendas: TTabSheet;
    tsMovimentoCaixa: TTabSheet;
    tsMovimentoBancario: TTabSheet;
    tsChequesRecebido: TTabSheet;
    tsChequeEmitido: TTabSheet;
    pnlFinanceiro: TPanel;
    Panel2: TPanel;
    Panel4: TPanel;
    Panel5: TPanel;
    Panel6: TPanel;
    Panel7: TPanel;
    cxgrdContasPagar: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxgrdCadastroDBTableView1PAG_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PAG_TIPO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PAG_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PAG_DOCUMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PAG_DT_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PAG_DT_VENCIMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1VALOR_DOCUMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1VALOR_ABERTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PAG_FORNECEDOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FOR_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PLC_CODIGO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PLC_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PAG_ORIGEM: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PAG_ID_ORIGEM: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    Panel8: TPanel;
    GroupBox7: TGroupBox;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    edtPagDebitoAberto: TcxCurrencyEdit;
    edtPagJurosAberto: TcxCurrencyEdit;
    edtPagCreditoAberto: TcxCurrencyEdit;
    edtPagTotalPagar: TcxCurrencyEdit;
    Panel9: TPanel;
    GroupBox8: TGroupBox;
    GroupBox9: TGroupBox;
    Panel10: TPanel;
    GroupBox11: TGroupBox;
    Label35: TLabel;
    Label36: TLabel;
    edtChequesEmitidosAbertos: TcxCurrencyEdit;
    edtChequesEmitidosCompensados: TcxCurrencyEdit;
    cxgrdChequeEmitidos: TcxGrid;
    cxGridDBTableView2: TcxGridDBTableView;
    cxgrdCadastroDBTableView1CHE_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CHE_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CHE_NUMERO_CHEQUE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CHE_CONTA_BANCARIA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CHE_BANCO_AGENCIA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CHE_DT_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CHE_DT_VENCIMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CHE_VALOR_CHEQUE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CHE_BANCO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BCO_NOME_BANCO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CHE_FORNECEDOR: TcxGridDBColumn;
    cxGridDBColumn1: TcxGridDBColumn;
    cxGridLevel2: TcxGridLevel;
    cxgrdChequesRecebidos: TcxGrid;
    cxGridDBTableView3: TcxGridDBTableView;
    cxgrdCadastroDBTableView1CHR_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CHR_SITUACAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CHR_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CHR_NUMERO_CHEQUE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CHR_NUMERO_AGENCIA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CHR_NUMERO_CONTA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CHR_DT_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CHR_DT_VENCIMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CHR_VENCIMENTO_ORIGINAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CHR_VALOR_CHEQUE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CHR_CLIENTE: TcxGridDBColumn;
    cxGridDBColumn2: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CHR_TITULAR: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CHR_TIPO_CHEQUE: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CHR_BANCO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CHR_FECHAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CHR_CAIXA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CAX_DESCRICAO: TcxGridDBColumn;
    cxGridLevel3: TcxGridLevel;
    lbl9: TLabel;
    lbl13: TLabel;
    lbl33: TLabel;
    lbl35: TLabel;
    edtChequeRecebido: TcxCurrencyEdit;
    edtCheque1Devolucao: TcxCurrencyEdit;
    edtCheque2Devolucao: TcxCurrencyEdit;
    edtTotalChequeAberto: TcxCurrencyEdit;
    lbl36: TLabel;
    lbl37: TLabel;
    lbl38: TLabel;
    lbl39: TLabel;
    edtChequeDepositado: TcxCurrencyEdit;
    edtChequePassado: TcxCurrencyEdit;
    edtChequeInadiplente: TcxCurrencyEdit;
    edtTotalChequeBaixado: TcxCurrencyEdit;
    cxgrdMovimentoCaixa: TcxGrid;
    cxGridDBTableView4: TcxGridDBTableView;
    cxGridLevel4: TcxGridLevel;
    btnFiltrar: TBitBtn;
    tsBoletos: TTabSheet;
    Panel12: TPanel;
    Panel13: TPanel;
    GroupBox13: TGroupBox;
    Label18: TLabel;
    Label27: TLabel;
    edtBoletosAberto: TcxCurrencyEdit;
    edtBoletosAntecipados: TcxCurrencyEdit;
    cxgrdBoletos: TcxGrid;
    cxGridDBTableView5: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView1BOL_STATUS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BOL_RECEBIMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BOL_DOCUMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BOL_DT_DOCUMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BOL_DT_VENCIMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BOL_VALOR_DOCUMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1REC_CLIENTE: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BOL_SACADO_NOME: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BOL_SACADO_CNPJ_CPF: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BOL_REMESSA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BOL_DT_BAIXA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BOL_CARTEIRA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BOL_BOLETO_CONF: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BOL_NOSSO_NUMERO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BOL_PARCELA: TcxGridDBColumn;
    cxGridLevel5: TcxGridLevel;
    Label28: TLabel;
    edtBoletosBaixados: TcxCurrencyEdit;
    cxgrdMovimentoBancario: TcxGrid;
    cxGridDBTableView6: TcxGridDBTableView;
    cxgrdCadastroDBTableView1CBC_DT_ABERTURA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CBC_BANCO_AGENCIA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CBC_NUMERO_CONTA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CBC_BANCO: TcxGridDBColumn;
    cxGridDBColumn3: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CBC_TITULAR: TcxGridDBColumn;
    cxGridLevel6: TcxGridLevel;
    cxGridDBTableView6VALOR_SALDO: TcxGridDBColumn;
    Panel14: TPanel;
    GroupBox14: TGroupBox;
    Label29: TLabel;
    Label30: TLabel;
    edtCreditoAgendado: TcxCurrencyEdit;
    edtCreditoCompensado: TcxCurrencyEdit;
    cxgrdMovimentoBancarioDBTableView1: TcxGridDBTableView;
    cxgrdMovimentoBancarioDBTableView1CBCM_ID: TcxGridDBColumn;
    cxgrdMovimentoBancarioDBTableView1CBCM_DEBITO_CREDITO: TcxGridDBColumn;
    cxgrdMovimentoBancarioDBTableView1CBCM_DT_EMISSAO: TcxGridDBColumn;
    cxgrdMovimentoBancarioDBTableView1CBCM_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdMovimentoBancarioDBTableView1CBCM_VALOR: TcxGridDBColumn;
    cxgrdMovimentoBancarioDBTableView1CBCM_COMPENSADO: TcxGridDBColumn;
    cxgrdMovimentoBancarioDBTableView1CBCM_DT_COMPENSADO: TcxGridDBColumn;
    cxgrdMovimentoBancarioDBTableView1CBCM_DT_AGENDADO: TcxGridDBColumn;
    cxgrdMovimentoBancarioDBTableView1CBCM_USUARIO: TcxGridDBColumn;
    cxgrdMovimentoBancarioDBTableView1CBCM_HISTORICO: TcxGridDBColumn;
    cxgrdMovimentoBancarioDBTableView1CBCM_OBSERVACAO: TcxGridDBColumn;
    cxgrdMovimentoBancarioDBTableView1CBCM_ORIGEM: TcxGridDBColumn;
    cxgrdMovimentoBancarioDBTableView1CBCM_ID_ORIGEM: TcxGridDBColumn;
    cxgrdMovimentoBancarioDBTableView1USU_NOME: TcxGridDBColumn;
    cxgrdMovimentoBancarioDBTableView1CBCM_STATUS: TcxGridDBColumn;
    cxgrdMovimentoBancarioDBTableView1FC_VALOR: TcxGridDBColumn;
    cxgrdMovimentoBancarioLevel1: TcxGridLevel;
    cxgrdMovimentoBancarioDBTableView2: TcxGridDBTableView;
    cxgrdMovimentoBancarioDBTableView2CBCM_ID: TcxGridDBColumn;
    cxgrdMovimentoBancarioDBTableView2CBCM_DEBITO_CREDITO: TcxGridDBColumn;
    cxgrdMovimentoBancarioDBTableView2CBCM_DT_EMISSAO: TcxGridDBColumn;
    cxgrdMovimentoBancarioDBTableView2CBCM_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdMovimentoBancarioDBTableView2CBCM_VALOR: TcxGridDBColumn;
    cxgrdMovimentoBancarioDBTableView2CBCM_DT_COMPENSADO: TcxGridDBColumn;
    cxgrdMovimentoBancarioDBTableView2CBCM_DT_AGENDADO: TcxGridDBColumn;
    cxgrdMovimentoBancarioDBTableView2CBCM_USUARIO: TcxGridDBColumn;
    cxgrdMovimentoBancarioDBTableView2CBCM_HISTORICO: TcxGridDBColumn;
    cxgrdMovimentoBancarioDBTableView2CBCM_ORIGEM: TcxGridDBColumn;
    cxgrdMovimentoBancarioDBTableView2CBCM_ID_ORIGEM: TcxGridDBColumn;
    cxgrdMovimentoBancarioDBTableView2USU_NOME: TcxGridDBColumn;
    cxgrdMovimentoBancarioDBTableView2CBCM_STATUS: TcxGridDBColumn;
    Label31: TLabel;
    Label32: TLabel;
    edtDebitoAgendado: TcxCurrencyEdit;
    edtDebitoCompensado: TcxCurrencyEdit;
    Label33: TLabel;
    edtSaldoMovBancario: TcxCurrencyEdit;
    pgcFinanceiro: TPageControl;
    tsContasReceber: TTabSheet;
    tsValoresRecebidos: TTabSheet;
    Panel3: TPanel;
    cxgrdContasReceber: TcxGrid;
    cxgrdContasReceberDBTableView1: TcxGridDBTableView;
    cxgrdContasReceberDBTableView1REC_STATUS: TcxGridDBColumn;
    cxgrdContasReceberDBTableView1REC_TIPO: TcxGridDBColumn;
    cxgrdContasReceberDBTableView1REC_ID: TcxGridDBColumn;
    cxgrdContasReceberDBTableView1REC_DOCUMENTO: TcxGridDBColumn;
    cxgrdContasReceberDBTableView1REC_DT_EMISSAO: TcxGridDBColumn;
    cxgrdContasReceberDBTableView1REC_DT_VENCIMENTO: TcxGridDBColumn;
    cxgrdContasReceberDBTableView1REC_VALOR: TcxGridDBColumn;
    cxgrdContasReceberDBTableView1REC_COBRAR_JUROS: TcxGridDBColumn;
    cxgrdContasReceberDBTableView1JUROS_TOTAL: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1REC_VALOR_MULTA: TcxGridDBColumn;
    cxgrdContasReceberDBTableView1FC_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdContasReceberDBTableView1FC_VALOR_ABERTO: TcxGridDBColumn;
    cxgrdContasReceberDBTableView1REC_CLIENTE: TcxGridDBColumn;
    cxgrdContasReceberDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdContasReceberDBTableView1DATA_ULT_REC: TcxGridDBColumn;
    cxgrdContasReceberDBTableView1REC_VALOR_DESCONTO: TcxGridDBColumn;
    cxgrdContasReceberDBTableView1REC_VALOR_ACRESCIMO: TcxGridDBColumn;
    cxgrdContasReceberDBTableView1REC_USUARIO: TcxGridDBColumn;
    cxgrdContasReceberDBTableView1REC_ABERTO: TcxGridDBColumn;
    cxgrdContasReceberDBTableView1REC_ORIGEM: TcxGridDBColumn;
    cxgrdContasReceberDBTableView1REC_ID_ORIGEM: TcxGridDBColumn;
    cxgrdContasReceberDBTableView1FC_DIAS_ATRASO: TcxGridDBColumn;
    cxgrdContasReceberDBTableView1REC_JUROS: TcxGridDBColumn;
    cxgrdContasReceberDBTableView1JUROS_ABERTO: TcxGridDBColumn;
    cxgrdContasReceberDBTableView1REC_VALOR_JUROS: TcxGridDBColumn;
    cxgrdContasReceberDBTableView1REC_PLANO_CONTAS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1REC_MULTA: TcxGridDBColumn;
    cxgrdContasReceberLevel1: TcxGridLevel;
    Panel15: TPanel;
    pnl3: TPanel;
    GroupBox5: TGroupBox;
    lbl10: TLabel;
    Label8: TLabel;
    lbl20: TLabel;
    lbl21: TLabel;
    Label9: TLabel;
    edtRecAbertoDebito: TcxCurrencyEdit;
    edtRecAbertoJuros: TcxCurrencyEdit;
    edtRecAbertoCredito: TcxCurrencyEdit;
    edtRecAbertoTotal: TcxCurrencyEdit;
    edtRecAbertoBoleto: TcxCurrencyEdit;
    Panel16: TPanel;
    cxgrdValoresRecebidos: TcxGrid;
    cxGridDBTableView7: TcxGridDBTableView;
    cxGridLevel7: TcxGridLevel;
    Panel17: TPanel;
    GroupBox1: TGroupBox;
    lbl8: TLabel;
    lbl7: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    edtRecDinheiro: TcxCurrencyEdit;
    edtRecBoleto: TcxCurrencyEdit;
    edtRecCartao: TcxCurrencyEdit;
    edtRecCheque: TcxCurrencyEdit;
    Label34: TLabel;
    edtRecAbertoPgCartao: TcxCurrencyEdit;
    tsValoresPagos: TTabSheet;
    cxGridDBTableView7RIT_DT_ACAO: TcxGridDBColumn;
    cxGridDBTableView7RIT_ESPECIE_MOEDA: TcxGridDBColumn;
    cxGridDBTableView7RIT_VALOR: TcxGridDBColumn;
    cxGridDBTableView7RIT_HISTORICO: TcxGridDBColumn;
    cxGridDBTableView7RIT_ORIGEM_MOVIMENTO: TcxGridDBColumn;
    cxGridDBTableView7RIT_ORIGEM_NUMERO: TcxGridDBColumn;
    cxGridDBTableView7RIT_USUARIO: TcxGridDBColumn;
    cxGridDBTableView7REC_ID: TcxGridDBColumn;
    cxGridDBTableView7REC_TIPO: TcxGridDBColumn;
    cxGridDBTableView7REC_STATUS: TcxGridDBColumn;
    cxGridDBTableView7REC_CLIENTE: TcxGridDBColumn;
    cxGridDBTableView7REC_DT_EMISSAO: TcxGridDBColumn;
    cxGridDBTableView7REC_DT_VENCIMENTO: TcxGridDBColumn;
    cxGridDBTableView7DIAS_ATRASO: TcxGridDBColumn;
    cxGridDBTableView7REC_COBRAR_JUROS: TcxGridDBColumn;
    cxGridDBTableView7REC_JUROS: TcxGridDBColumn;
    cxGridDBTableView7REC_DT_LANCAMENTO: TcxGridDBColumn;
    cxGridDBTableView7REC_DOCUMENTO: TcxGridDBColumn;
    cxGridDBTableView7VALOR_TOTAL: TcxGridDBColumn;
    cxGridDBTableView7VALOR_ABERTO: TcxGridDBColumn;
    cxGridDBTableView7JUROS_ABERTO: TcxGridDBColumn;
    cxGridDBTableView7JUROS_TOTAL: TcxGridDBColumn;
    cxGridDBTableView7REC_VALOR: TcxGridDBColumn;
    cxGridDBTableView7REC_VALOR_DESCONTO: TcxGridDBColumn;
    cxGridDBTableView7REC_VALOR_ACRESCIMO: TcxGridDBColumn;
    cxGridDBTableView7REC_VALOR_JUROS: TcxGridDBColumn;
    cxGridDBTableView7REC_VALOR_MULTA: TcxGridDBColumn;
    cxGridDBTableView7REC_USUARIO: TcxGridDBColumn;
    cxGridDBTableView7REC_MULTA: TcxGridDBColumn;
    cxGridDBTableView7CLI_RSOCIAL_NOME: TcxGridDBColumn;
    Label37: TLabel;
    edtRecTransfBancaria: TcxCurrencyEdit;
    Label38: TLabel;
    edtRecResiduo: TcxCurrencyEdit;
    Label39: TLabel;
    edtRecCredito: TcxCurrencyEdit;
    cxGridDBTableView7RIT_SEQUENCIAL: TcxGridDBColumn;
    cxGridDBTableView3DATA_BAIXA: TcxGridDBColumn;
    Panel18: TPanel;
    cxgrdValoresPagos: TcxGrid;
    cxGridDBTableView8: TcxGridDBTableView;
    cxGridDBColumn4: TcxGridDBColumn;
    cxGridDBColumn5: TcxGridDBColumn;
    cxGridDBColumn6: TcxGridDBColumn;
    cxGridDBColumn7: TcxGridDBColumn;
    cxGridDBColumn8: TcxGridDBColumn;
    cxGridDBColumn9: TcxGridDBColumn;
    cxGridDBColumn10: TcxGridDBColumn;
    cxGridDBColumn11: TcxGridDBColumn;
    cxGridDBColumn12: TcxGridDBColumn;
    cxGridDBColumn13: TcxGridDBColumn;
    cxGridDBColumn14: TcxGridDBColumn;
    cxGridDBColumn15: TcxGridDBColumn;
    cxGridDBColumn16: TcxGridDBColumn;
    cxGridDBColumn17: TcxGridDBColumn;
    cxGridDBColumn18: TcxGridDBColumn;
    cxGridDBColumn19: TcxGridDBColumn;
    cxGridDBColumn20: TcxGridDBColumn;
    cxGridDBColumn21: TcxGridDBColumn;
    cxGridLevel8: TcxGridLevel;
    Panel19: TPanel;
    GroupBox15: TGroupBox;
    Label40: TLabel;
    Label42: TLabel;
    Label43: TLabel;
    Label44: TLabel;
    Label45: TLabel;
    Label46: TLabel;
    edtPagDinheiro: TcxCurrencyEdit;
    edtPagCartao: TcxCurrencyEdit;
    edtPagCheque: TcxCurrencyEdit;
    edtPagTransfBancaria: TcxCurrencyEdit;
    edtPagResiduo: TcxCurrencyEdit;
    edtPagCredito: TcxCurrencyEdit;
    cxGridDBTableView2CHE_DT_COMPESACAO: TcxGridDBColumn;
    cxGridDBTableView5BOL_DT_ANTECIPACAO: TcxGridDBColumn;
    Panel20: TPanel;
    GroupBox6: TGroupBox;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label41: TLabel;
    Label47: TLabel;
    edtPedidoAberto: TcxCurrencyEdit;
    edtPedidoBloqueado: TcxCurrencyEdit;
    edtPedidoEmCarga: TcxCurrencyEdit;
    edtPedidoFaturado: TcxCurrencyEdit;
    edtTotalDesconto: TcxCurrencyEdit;
    edtPedidoCancelado: TcxCurrencyEdit;
    cxgrdVendas: TcxGrid;
    cxGridDBTableView9: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView1PEV_STATUS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_ID: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_DT_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_DT_ENTREGA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1NOP_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_CLIENTE: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_VENDEDOR: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1VDR_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_NOTA_FISCAL: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1NF_NUMERO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_DT_FATURAMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1FPG_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_USUARIO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_SUB_TOTAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_VALOR_DESCONTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_VALOR_ACRESCIMO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_FORMA_PAGAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_QTDE_ITENS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_VALOR_COMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_COD_PED_CLIENTE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_COD_PED_VENDEDOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_NATUREZA_OPERACAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_PEDIDO_TABLET: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_CAIXA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_CARGA: TcxGridDBColumn;
    cxGridLevel9: TcxGridLevel;
    GroupBox16: TGroupBox;
    Label23: TLabel;
    Label25: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    cxgrdMovimentoCaixaLevel1: TcxGridLevel;
    cxgrdMovimentoCaixaDBTableView1: TcxGridDBTableView;
    cxGroupBox1: TcxGroupBox;
    GroupBox19: TGroupBox;
    Label49: TLabel;
    Label50: TLabel;
    Label51: TLabel;
    cxDBCurrencyEdit1: TcxDBCurrencyEdit;
    cxDBCurrencyEdit2: TcxDBCurrencyEdit;
    dbedtSALDO_TOTAL: TcxDBCurrencyEdit;
    GroupBox20: TGroupBox;
    Label52: TLabel;
    Label53: TLabel;
    Label54: TLabel;
    cxDBCurrencyEdit4: TcxDBCurrencyEdit;
    dbedtTOTAL_RECEBER: TcxDBCurrencyEdit;
    dbedtCONTAS_RECEBER: TcxDBCurrencyEdit;
    GroupBox21: TGroupBox;
    Label55: TLabel;
    Label56: TLabel;
    Label57: TLabel;
    cxDBCurrencyEdit7: TcxDBCurrencyEdit;
    dbedtTOTAL_PAGAR: TcxDBCurrencyEdit;
    cxDBCurrencyEdit9: TcxDBCurrencyEdit;
    GroupBox22: TGroupBox;
    Label58: TLabel;
    dbedtSALDO_PERIODO: TcxDBCurrencyEdit;
    cxGroupBox2: TcxGroupBox;
    Panel21: TPanel;
    GroupBox4: TGroupBox;
    Label65: TLabel;
    Label66: TLabel;
    dbedtDEV_VALOR: TcxDBCurrencyEdit;
    dbedtDEV_QTDE: TcxDBCurrencyEdit;
    GroupBox23: TGroupBox;
    Label69: TLabel;
    Label70: TLabel;
    dbedtPEDIDO_CANC_VALOR: TcxDBCurrencyEdit;
    dbedtPEDIDO_CANC_QTDE: TcxDBCurrencyEdit;
    Panel22: TPanel;
    GroupBox2: TGroupBox;
    Label48: TLabel;
    Label59: TLabel;
    Label60: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    dbedtPEDIDO_AB_VALOR: TcxDBCurrencyEdit;
    dbedtPEDIDO_AB_QTDE: TcxDBCurrencyEdit;
    dbedtPEDIDO_AB_COM: TcxDBCurrencyEdit;
    dbedtPEDIDO_AB_VALOR_COM: TcxDBCurrencyEdit;
    dbedtPEDIDO_AB_DESC: TcxDBCurrencyEdit;
    dbedtPEDIDO_AB_VALOR_DESC: TcxDBCurrencyEdit;
    GroupBox3: TGroupBox;
    Label6: TLabel;
    Label7: TLabel;
    Label61: TLabel;
    Label62: TLabel;
    Label63: TLabel;
    Label64: TLabel;
    dbedtPEDIDO_FAT_VALOR: TcxDBCurrencyEdit;
    dbedtPEDIDO_FAT_QTDE: TcxDBCurrencyEdit;
    dbedtPEDIDO_FAT_COM: TcxDBCurrencyEdit;
    dbedtPEDIDO_FAT_VALOR_COM: TcxDBCurrencyEdit;
    dbedtPEDIDO_FAT_DESC: TcxDBCurrencyEdit;
    dbedtPEDIDO_FAT_VALOR_DESC: TcxDBCurrencyEdit;
    GroupBox24: TGroupBox;
    Label71: TLabel;
    Label72: TLabel;
    Label73: TLabel;
    Label74: TLabel;
    Label75: TLabel;
    Label76: TLabel;
    dbedtPEDIDO_BLOQ_VALOR: TcxDBCurrencyEdit;
    dbedtPEDIDO_BLOQ_QTDE: TcxDBCurrencyEdit;
    dbedtPEDIDO_BLOQ_COM: TcxDBCurrencyEdit;
    dbedtPEDIDO_BLOQ_VALOR_COM: TcxDBCurrencyEdit;
    dbedtPEDIDO_BLOQ_DESC: TcxDBCurrencyEdit;
    dbedtPEDIDO_BLOQ_VALOR_DESC: TcxDBCurrencyEdit;
    GroupBox17: TGroupBox;
    Label67: TLabel;
    Label68: TLabel;
    dbedtBRINDE_VALOR: TcxDBCurrencyEdit;
    dbedtBRINDE_QTDE: TcxDBCurrencyEdit;
    cxGridDBTableView4CAX_ID: TcxGridDBColumn;
    cxGridDBTableView4CAX_DESCRICAO: TcxGridDBColumn;
    cxGridDBTableView4CAX_STATUS: TcxGridDBColumn;
    cxGridDBTableView4CAX_TIPO: TcxGridDBColumn;
    cxGridDBTableView4CAX_USUARIO: TcxGridDBColumn;
    cxGridDBTableView4USU_NOME: TcxGridDBColumn;
    cxGridDBTableView4VALOR_SALDO: TcxGridDBColumn;
    cxgrdMovimentoCaixaDBTableView1MOV_ID: TcxGridDBColumn;
    cxgrdMovimentoCaixaDBTableView1MOV_CAIXA: TcxGridDBColumn;
    cxgrdMovimentoCaixaDBTableView1MOV_DEBITO_CREDITO: TcxGridDBColumn;
    cxgrdMovimentoCaixaDBTableView1MOV_DT_EMISSAO: TcxGridDBColumn;
    cxgrdMovimentoCaixaDBTableView1MOV_VALOR: TcxGridDBColumn;
    cxgrdMovimentoCaixaDBTableView1MOV_COMPENSADO: TcxGridDBColumn;
    cxgrdMovimentoCaixaDBTableView1MOV_DT_COMPENSADO: TcxGridDBColumn;
    cxgrdMovimentoCaixaDBTableView1MOV_DT_AGENDADO: TcxGridDBColumn;
    cxgrdMovimentoCaixaDBTableView1MOV_USUARIO: TcxGridDBColumn;
    cxgrdMovimentoCaixaDBTableView1MOV_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdMovimentoCaixaDBTableView1MOV_HISTORICO: TcxGridDBColumn;
    cxgrdMovimentoCaixaDBTableView1MOV_OBSERVACAO: TcxGridDBColumn;
    cxgrdMovimentoCaixaDBTableView1MOV_STATUS: TcxGridDBColumn;
    cxgrdMovimentoCaixaDBTableView1MOV_PLANO_CONTA: TcxGridDBColumn;
    cxgrdMovimentoCaixaDBTableView1PLC_CODIGO: TcxGridDBColumn;
    cxgrdMovimentoCaixaDBTableView1PLC_DESCRICAO: TcxGridDBColumn;
    cxgrdMovimentoCaixaDBTableView1CAX_DESCRICAO: TcxGridDBColumn;
    cxgrdMovimentoCaixaDBTableView1USU_NOME: TcxGridDBColumn;
    cxgrdMovimentoCaixaDBTableView1MOV_ORIGEM: TcxGridDBColumn;
    cxgrdMovimentoCaixaDBTableView1MOV_ID_ORIGEM: TcxGridDBColumn;
    cxgrdMovimentoCaixaDBTableView1MOV_FECHAMENTO: TcxGridDBColumn;
    tsPlanoContas: TTabSheet;
    pnlPlanoContas: TPanel;
    cxDBTreeList1: TcxDBTreeList;
    cxDBTreeList1CONTA_ID: TcxDBTreeListColumn;
    cxDBTreeList1CONTA_CODIGO: TcxDBTreeListColumn;
    cxDBTreeList1CONTA_DESC: TcxDBTreeListColumn;
    cxDBTreeList1SALDO_ANT: TcxDBTreeListColumn;
    cxDBTreeList1DEBITO: TcxDBTreeListColumn;
    cxDBTreeList1CREDITO: TcxDBTreeListColumn;
    cxDBTreeList1SALDO_PERIODO: TcxDBTreeListColumn;
    cxDBTreeList1CONTA_TIPO: TcxDBTreeListColumn;
    cxstylCor4: TcxStyle;
    pnlPesquisaPlanoContas: TPanel;
    rgFiltrarLocalizar: TRadioGroup;
    grpPesquisa: TGroupBox;
    edtFiltro: TcxTextEdit;
    tsAnaliseVendedor: TTabSheet;
    pgcAnaliseVendedores: TPageControl;
    tsPositivacao: TTabSheet;
    tsComparativoMensal: TTabSheet;
    Panel11: TPanel;
    cxgrdAnaliseVendedor: TcxGrid;
    cxgrdbtblvwAnaliseVendedor: TcxGridDBTableView;
    cxgrdbtblvwAnaliseVendedorVDR_ID: TcxGridDBColumn;
    cxgrdbtblvwAnaliseVendedorVDR_FANTASIA_APELIDO: TcxGridDBColumn;
    cxgrdbtblvwAnaliseVendedorCLIENTES_ATIVOS: TcxGridDBColumn;
    cxgrdbtblvwAnaliseVendedorCLIENTES_ATENDIDOS: TcxGridDBColumn;
    cxgrdbtblvwAnaliseVendedorFC_ATENDIMENTO: TcxGridDBColumn;
    cxgrdbtblvwAnaliseVendedorVALOR_VENDIDO: TcxGridDBColumn;
    cxgrdbtblvwAnaliseVendedorSALDO_FLEX: TcxGridDBColumn;
    cxgrdbtblvwAnaliseVendedorFC_RESUMO: TcxGridDBColumn;
    cxgrdbtblvwAnaliseVendedorCidade: TcxGridDBTableView;
    cxgrdAnaliseVendedorDBTableView1: TcxGridDBTableView;
    cxgrdAnaliseVendedorDBTableView1CID_ID: TcxGridDBColumn;
    cxgrdAnaliseVendedorDBTableView1CID_NOME: TcxGridDBColumn;
    cxgrdAnaliseVendedorDBTableView1CLIENTES_ATIVOS: TcxGridDBColumn;
    cxgrdAnaliseVendedorDBTableView1CLIENTES_ATENDIDOS: TcxGridDBColumn;
    cxgrdAnaliseVendedorDBTableView1FC_ATENDIMENTO: TcxGridDBColumn;
    cxgrdAnaliseVendedorDBTableView1PEV_VENDEDOR: TcxGridDBColumn;
    cxgrdAnaliseVendedorDBTableView1VALOR_TOTAL: TcxGridDBColumn;
    cxgrdAnaliseVendedorDBTableView1FC_RESUMO: TcxGridDBColumn;
    cxGridLevel10: TcxGridLevel;
    cxgrdAnaliseVendedorLevel1: TcxGridLevel;
    pnlAnaliseVendedor: TPanel;
    pnlComparativo: TPanel;
    cxgrdComparativoMensal: TcxGrid;
    cxgrdbtblvwComparativoMensal: TcxGridDBTableView;
    cxGridDBTableView11: TcxGridDBTableView;
    cxGridDBTableView12: TcxGridDBTableView;
    cxGridLevel11: TcxGridLevel;
    cxGridLevel12: TcxGridLevel;
    cxgrdbtblvwComparativoMensalVALOR_MES_1: TcxGridDBColumn;
    cxgrdbtblvwComparativoMensalVALOR_MES_2: TcxGridDBColumn;
    cxgrdbtblvwComparativoMensalVALOR_MES_3: TcxGridDBColumn;
    cxgrdbtblvwComparativoMensalVALOR_MES_4: TcxGridDBColumn;
    cxgrdbtblvwComparativoMensalVALOR_MES_5: TcxGridDBColumn;
    cxGridDBTableView12CLI_CIDADE: TcxGridDBColumn;
    cxGridDBTableView12CID_NOME: TcxGridDBColumn;
    cxGridDBTableView12VALOR_MES_1: TcxGridDBColumn;
    cxGridDBTableView12VALOR_MES_2: TcxGridDBColumn;
    cxGridDBTableView12VALOR_MES_3: TcxGridDBColumn;
    cxGridDBTableView12VALOR_MES_4: TcxGridDBColumn;
    cxGridDBTableView12VALOR_MES_5: TcxGridDBColumn;
    cxgrdbtblvwComparativoMensalVDR_ID: TcxGridDBColumn;
    cxgrdbtblvwComparativoMensalVDR_FANTASIA_APELIDO: TcxGridDBColumn;
    btnGrafico: TBitBtn;
    btnImprimir: TBitBtn;
    cxgrdbtblvwAnaliseVendedorVALOR_DEVOLVIDO: TcxGridDBColumn;
    cxgrdbtblvwAnaliseVendedorFC_TOTAL: TcxGridDBColumn;
    cxgrdAnaliseVendedorDBTableView1VALOR_DEVOLVIDO: TcxGridDBColumn;
    cxgrdAnaliseVendedorDBTableView1FC_TOTAL: TcxGridDBColumn;
    chkMostrarZerados: TcxCheckBox;
    dxComponentPrinter: TdxComponentPrinter;
    dxgrdrprtlnkComponentPrinterLink1: TdxGridReportLink;
    cxGridPopupMenu1: TcxGridPopupMenu;
    procedure btnFiltrarClick(Sender: TObject);
    procedure pgcGerenciamentoChange(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnFecharClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure pgcFinanceiroChange(Sender: TObject);
    procedure dbedtSALDO_PERIODOPropertiesChange(Sender: TObject);
    procedure cxDBTreeList1DblClick(Sender: TObject);
    procedure edtFiltroPropertiesChange(Sender: TObject);
    procedure pgcAnaliseVendedoresChange(Sender: TObject);
    procedure btnGraficoClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnImprimirClick(Sender: TObject);
    procedure chkMostrarZeradosPropertiesEditValueChanged(Sender: TObject);
  private
    { Private declarations }
    procedure TotalizarContasReceber;
    procedure TotalizarValoresRecebidos;

    procedure TotalizarPagamentos;
    procedure TotalizarValoresPagos;
    procedure TotalizarChequesRecebidos;
    procedure TotalizarChequesEmitidos;
    procedure TotalizarBoletos;
    procedure TotalizarMovimentacoesBancarias;
    procedure TotalizarPedidoVenda;

    procedure MontarGraficoPositivacao();
    procedure MontarGraficoComparativoMensal();

    procedure ImprimirPostivacao();
    procedure ImprimirComparativoMensal();
    procedure ImprimirMovimentoBancario();
    procedure ImprimirMovimentoCaixa();

  public
    { Public declarations }
  end;

var
  FrmManGerenciamento: TFrmManGerenciamento;
  vHint: THintWindow;

implementation

{$R *.dfm}

uses UClassGerenciamento, UDMGerenciamento, UDMBase, UClassGlobal,
  UManContaExtrato, UClassPlanoContas, UClassGrafico, UManGrafico;

procedure TFrmManGerenciamento.btnFecharClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TFrmManGerenciamento.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  try
    UClassGerenciamento.IniciarGerenciamento(edtDataInicial.Date, edtDataFinal.Date);
    pgcGerenciamentoChange(Sender);
  finally

  end;
end;

procedure TFrmManGerenciamento.btnGraficoClick(Sender: TObject);
begin
  inherited;
  if (pgcGerenciamento.ActivePage = tsAnaliseVendedor) then
  begin
    if (pgcAnaliseVendedores.ActivePage = tsPositivacao) then
      MontarGraficoPositivacao
    else
    if (pgcAnaliseVendedores.ActivePage = tsComparativoMensal) then
      MontarGraficoComparativoMensal;
  end;
end;

procedure TFrmManGerenciamento.btnImprimirClick(Sender: TObject);
begin
  inherited;
  if (pgcGerenciamento.ActivePage = tsAnaliseVendedor) then
  begin
    if (pgcAnaliseVendedores.ActivePage = tsPositivacao) then
      ImprimirPostivacao
    else
    if (pgcAnaliseVendedores.ActivePage = tsComparativoMensal) then
      ImprimirComparativoMensal;
  end;

  if (pgcGerenciamento.ActivePage = tsFinanceiro) then
  begin
    if (pgcFinanceiro.ActivePage = tsContasReceber) then
    begin
      ExportGridToExcel('Contas_a_Receber' + '.xls', cxgrdContasReceber, False);
      ShellExecute(Handle, 'open', pchar('Contas_a_receber' + '.xls'), nil, nil, SW_SHOW);
    end
    else
    if (pgcFinanceiro.ActivePage = tsValoresRecebidos) then
    begin
      ExportGridToExcel('Valor_Recebido' + '.xls', cxgrdContasReceber, False);
      ShellExecute(Handle, 'open', pchar('Valor_Recebido' + '.xls'), nil, nil, SW_SHOW);
    end
    else
    if (pgcFinanceiro.ActivePage = tsValoresRecebidos) then
    begin
      ExportGridToExcel('Contas_a_pagar' + '.xls', cxgrdContasPagar, False);
      ShellExecute(Handle, 'open', pchar('Contas_a_pagar' + '.xls'), nil, nil, SW_SHOW);
    end
    else
    if (pgcFinanceiro.ActivePage = tsValoresRecebidos) then
    begin
      ExportGridToExcel('Valores_Pagos' + '.xls', cxgrdValoresPagos, False);
      ShellExecute(Handle, 'open', pchar('Valores_Pagos' + '.xls'), nil, nil, SW_SHOW);
    end
    else
    if (pgcFinanceiro.ActivePage = tsChequesRecebido) then
    begin
      ExportGridToExcel('Cheques_Recebidos' + '.xls', cxgrdChequesRecebidos, False);
      ShellExecute(Handle, 'open', pchar('Cheques_Recebidos' + '.xls'), nil, nil, SW_SHOW);
    end
    else
    if (pgcFinanceiro.ActivePage = tsChequeEmitido) then
    begin
      ExportGridToExcel('Cheque_Emitidos' + '.xls', cxgrdChequeEmitidos, False);
      ShellExecute(Handle, 'open', pchar('Cheque_Emitidos' + '.xls'), nil, nil, SW_SHOW);
    end
    else
    if (pgcFinanceiro.ActivePage = tsValoresRecebidos) then
    begin
      ExportGridToExcel('Boletos' + '.xls', cxgrdBoletos, False);
      ShellExecute(Handle, 'open', pchar('Boletos' + '.xls'), nil, nil, SW_SHOW);
    end
  end
  else
  if (pgcGerenciamento.ActivePage = tsVendas) then
  begin
    ExportGridToExcel('Vendas' + '.xls', cxgrdVendas, False);
    ShellExecute(Handle, 'open', pchar('Vendas' + '.xls'), nil, nil, SW_SHOW);
  end
  else
  if (pgcGerenciamento.ActivePage = tsMovimentoCaixa) then
  begin
    DMGerenciamento.fdqryLISTA_CAIXA.Filtered := False;
    DMGerenciamento.fdqryLISTA_CAIXA.Filter := 'cax_id = ' + QuotedStr(DMGerenciamento.fdqryLISTA_CAIXACAX_ID.AsString) + '';
    DMGerenciamento.fdqryLISTA_CAIXA.Filtered := True;
    ImprimirMovimentoCaixa;
    DMGerenciamento.fdqryLISTA_CAIXA.Filtered := False;
  end
  else
  if (pgcGerenciamento.ActivePage = tsMovimentoBancario) then
  begin
    DMGerenciamento.fdqryLISTA_CONTA_BANCARIA.Filtered := False;
    DMGerenciamento.fdqryLISTA_CONTA_BANCARIA.Filter := 'cbc_numero_conta = ' + QuotedStr(DMGerenciamento.fdqryLISTA_CONTA_BANCARIACBC_NUMERO_CONTA.AsString) + '';
    DMGerenciamento.fdqryLISTA_CONTA_BANCARIA.Filtered := True;
    ImprimirMovimentoBancario;
    DMGerenciamento.fdqryLISTA_CONTA_BANCARIA.Filtered := False;
  end;
//  else
//  if (pgcAnaliseVendedores.ActivePage = tsPositivacao) then
//  begin
//    ExportGridToExcel('Positivacao' + '.xls', cxgrdAnaliseVendedor, False);
//    ShellExecute(Handle, 'open', pchar('Positivacao' + '.xls'), nil, nil, SW_SHOW);
//  end
//  else
//  if (pgcAnaliseVendedores.ActivePage = tsComparativoMensal) then
//  begin
//    ExportGridToExcel('Comparativo_Mensal' + '.xls', cxgrdComparativoMensal, False);
//    ShellExecute(Handle, 'open', pchar('Comparativo_Mensal' + '.xls'), nil, nil, SW_SHOW);
//  end;
end;

procedure TFrmManGerenciamento.chkMostrarZeradosPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  if (chkMostrarZerados.Checked) then
    DMGerenciamento.fdqryLISTA_PLANO_CONTAS.Filtered := False
  else
  begin
    DMGerenciamento.fdqryLISTA_PLANO_CONTAS.Filter := '((saldo_ant > 0) or (debito > 0) or (credito > 0) or (saldo_periodo > 0))';
    DMGerenciamento.fdqryLISTA_PLANO_CONTAS.Filtered := True;
  end;
end;

procedure TFrmManGerenciamento.cxDBTreeList1DblClick(Sender: TObject);
var
  vAbertura: TParametro;
begin
  inherited;
  try
    vAbertura.pInteger01 := DMGerenciamento.fdqryLISTA_PLANO_CONTASCONTA_ID.AsInteger;
    vAbertura.pData01 := edtDataInicial.Date;
    vAbertura.pData02 := edtDataFinal.Date;
    FrmManContaExtrato := TFrmManContaExtrato.Create(Self, EmptyStr, vAbertura);
    FrmManContaExtrato.ShowModal;
  finally
    FrmManContaExtrato.Release;
  end;
end;

procedure TFrmManGerenciamento.dbedtSALDO_PERIODOPropertiesChange(
  Sender: TObject);
begin
  inherited;
  if (DMGerenciamento.fdmtbGerenciamentoSALDO_PERIODO.AsCurrency <= 0) then
    dbedtSALDO_PERIODO.StyleDisabled.TextColor := clRed
  else
    dbedtSALDO_PERIODO.StyleDisabled.TextColor := clBlue;
end;

procedure TFrmManGerenciamento.edtFiltroPropertiesChange(Sender: TObject);
begin
  inherited;
  // Filtrar ou Localizar
  if (rgFiltrarLocalizar.ItemIndex = 1) then
  begin
    DMGerenciamento.fdqryLISTA_PLANO_CONTAS.Filtered := False;
    DMGerenciamento.fdqryLISTA_PLANO_CONTAS.Locate('conta_desc', edtFiltro.Text, [loPartialKey])
  end
  else
  begin
    DMGerenciamento.fdqryLISTA_PLANO_CONTAS.FilterOptions := [foCaseInsensitive];
    DMGerenciamento.fdqryLISTA_PLANO_CONTAS.Filter := 'conta_desc like ' + QuotedStr('%' + edtFiltro.Text + '%');
    DMGerenciamento.fdqryLISTA_PLANO_CONTAS.Filtered := True;
  end;
  cxDBTreeList1.FullExpand;
end;

procedure TFrmManGerenciamento.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassGerenciamento.FecharGerenciamento;
//  FreeAndNil(FrmManGerenciamento);
end;

procedure TFrmManGerenciamento.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Key = vk_F10) and (btnGrafico.Visible) then
    btnGrafico.Click
  else
  if (Key = vk_F8) and (btnImprimir.Visible) then
    btnImprimir.Click;
end;

procedure TFrmManGerenciamento.FormShow(Sender: TObject);
begin
  inherited;
  btnCancelar.Visible  := False;
  btnConfirmar.Visible := False;
  btnFechar.Visible    := True;
  pgcFinanceiro.ActivePage := tsContasReceber;
  pgcGerenciamento.ActivePage := tsResumo;
  edtDataInicial.Date := getDate;
  edtDataFinal.Date := getDate;
  btnFiltrar.Click;
  edtDataInicial.SetFocus;
end;

procedure TFrmManGerenciamento.ImprimirComparativoMensal;
begin
  try
    if (DMGerenciamento.fdqryCOMPARATIVO_MENSAL.RecordCount > 0) then
    begin
      DMGerenciamento.frxREL_COMPRATIVO_MENSAL.variables['vDescFiltros'] := QuotedStr('Período: ' + edtDataInicial.Text + ' até ' + edtDataFinal.Text);
      DMGerenciamento.frxREL_COMPRATIVO_MENSAL.variables['vMes1'] := QuotedStr(DMGerenciamento.fdqryCOMPARATIVO_MENSALVALOR_MES_1.DisplayLabel);
      DMGerenciamento.frxREL_COMPRATIVO_MENSAL.variables['vMes2'] := QuotedStr(DMGerenciamento.fdqryCOMPARATIVO_MENSALVALOR_MES_2.DisplayLabel);
      DMGerenciamento.frxREL_COMPRATIVO_MENSAL.variables['vMes3'] := QuotedStr(DMGerenciamento.fdqryCOMPARATIVO_MENSALVALOR_MES_3.DisplayLabel);
      DMGerenciamento.frxREL_COMPRATIVO_MENSAL.variables['vMes4'] := QuotedStr(DMGerenciamento.fdqryCOMPARATIVO_MENSALVALOR_MES_4.DisplayLabel);
      DMGerenciamento.frxREL_COMPRATIVO_MENSAL.variables['vMes5'] := QuotedStr(DMGerenciamento.fdqryCOMPARATIVO_MENSALVALOR_MES_5.DisplayLabel);

      DMGerenciamento.frxREL_COMPRATIVO_MENSAL.variables['vNomeEmpresa'] := TGlobal.GetInstance.EmpFantasia   + sLineBreak +
                                                                    TGlobal.GetInstance.EmpEndereco + ', ' +
                                                                    TGlobal.GetInstance.EmpNumero   + sLineBreak +
                                                                    TGlobal.GetInstance.CidNome     + ' - ' +
                                                                    TGlobal.GetInstance.EstSigla    + ' - ' +
                                                                    TGlobal.GetInstance.FormatarCampo('CEP', TGlobal.GetInstance.EmpCep) + sLineBreak +
                                                                    TGlobal.GetInstance.FormataTelefone(TGlobal.GetInstance.EmpTelefone);
      DMGerenciamento.frxREL_COMPRATIVO_MENSAL.ShowReport();
    end
    else
      MessageDlg('Nenhum registro encontrado.', mtInformation, [mbOK], 0);
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;
end;

procedure TFrmManGerenciamento.ImprimirMovimentoBancario;
begin
  try
    if (DMGerenciamento.fdqryLISTA_CONTA_BANCARIA.RecordCount > 0) then
    begin
      DMGerenciamento.frxREL_CONTA_BANCARIA.variables['vDescFiltros'] := QuotedStr('Período: ' + edtDataInicial.Text + ' até ' + edtDataFinal.Text);
      DMGerenciamento.frxREL_CONTA_BANCARIA.variables['vNomeEmpresa'] := QuotedStr(TGlobal.GetInstance.EmpFantasia);
      DMGerenciamento.frxREL_CONTA_BANCARIA.ShowReport();
    end
    else
      MessageDlg('Nenhum registro encontrado.', mtInformation, [mbOK], 0);
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;
end;

procedure TFrmManGerenciamento.ImprimirMovimentoCaixa;
begin
  try
    if (DMGerenciamento.fdqryLISTA_CAIXA.RecordCount > 0) then
    begin
      DMGerenciamento.frxREL_CAIXA.variables['vDescFiltros'] := QuotedStr('Período: ' + edtDataInicial.Text + ' até ' + edtDataFinal.Text);
      DMGerenciamento.frxREL_CAIXA.variables['vNomeEmpresa'] := QuotedStr(TGlobal.GetInstance.EmpFantasia);
      DMGerenciamento.frxREL_CAIXA.ShowReport();
    end
    else
      MessageDlg('Nenhum registro encontrado.', mtInformation, [mbOK], 0);
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;
end;

procedure TFrmManGerenciamento.ImprimirPostivacao;
begin
  try
    if (DMGerenciamento.fdqryANALISE_VENDEDOR.RecordCount > 0) then
    begin
      DMGerenciamento.frxREL_POSITIVACAO.variables['vDescFiltros'] := QuotedStr('Período: ' + edtDataInicial.Text + ' até ' + edtDataFinal.Text);

      DMGerenciamento.frxREL_POSITIVACAO.variables['vNomeEmpresa'] := TGlobal.GetInstance.EmpFantasia   + sLineBreak +
                                                                    TGlobal.GetInstance.EmpEndereco + ', ' +
                                                                    TGlobal.GetInstance.EmpNumero   + sLineBreak +
                                                                    TGlobal.GetInstance.CidNome     + ' - ' +
                                                                    TGlobal.GetInstance.EstSigla    + ' - ' +
                                                                    TGlobal.GetInstance.FormatarCampo('CEP', TGlobal.GetInstance.EmpCep) + sLineBreak +
                                                                    TGlobal.GetInstance.FormataTelefone(TGlobal.GetInstance.EmpTelefone);
      DMGerenciamento.frxREL_POSITIVACAO.ShowReport();
    end
    else
      MessageDlg('Nenhum registro encontrado.', mtInformation, [mbOK], 0);
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;
end;

procedure TFrmManGerenciamento.MontarGraficoComparativoMensal;
begin
  try
    if (DMGerenciamento.fdqryCOMPARATIVO_MENSAL.RecordCount > 0) then
    begin
      //Preparo a tabela do grafico
      UClassGrafico.Grafico_AbrirQuery;
      try
        UClassGrafico.Grafico_Acrescentar_Dados(DMGerenciamento.fdqryCOMPARATIVO_MENSALVALOR_MES_5.DisplayLabel,
                                                DMGerenciamento.fdqryCOMPARATIVO_MENSALVALOR_MES_5.AsCurrency,
                                                DMGerenciamento.fdqryCOMPARATIVO_MENSALVALOR_MES_5.AsCurrency,
                                                DMGerenciamento.fdqryCOMPARATIVO_MENSALVALOR_MES_5.AsCurrency);        

        UClassGrafico.Grafico_Acrescentar_Dados(DMGerenciamento.fdqryCOMPARATIVO_MENSALVALOR_MES_4.DisplayLabel,
                                                0,
                                                DMGerenciamento.fdqryCOMPARATIVO_MENSALVALOR_MES_4.AsCurrency,
                                                DMGerenciamento.fdqryCOMPARATIVO_MENSALVALOR_MES_4.AsCurrency);  

        UClassGrafico.Grafico_Acrescentar_Dados(DMGerenciamento.fdqryCOMPARATIVO_MENSALVALOR_MES_3.DisplayLabel,
                                                0,
                                                DMGerenciamento.fdqryCOMPARATIVO_MENSALVALOR_MES_3.AsCurrency,
                                                DMGerenciamento.fdqryCOMPARATIVO_MENSALVALOR_MES_3.AsCurrency);  

        UClassGrafico.Grafico_Acrescentar_Dados(DMGerenciamento.fdqryCOMPARATIVO_MENSALVALOR_MES_2.DisplayLabel,
                                                0,
                                                DMGerenciamento.fdqryCOMPARATIVO_MENSALVALOR_MES_2.AsCurrency,
                                                DMGerenciamento.fdqryCOMPARATIVO_MENSALVALOR_MES_2.AsCurrency);  

        UClassGrafico.Grafico_Acrescentar_Dados(DMGerenciamento.fdqryCOMPARATIVO_MENSALVALOR_MES_1.DisplayLabel,
                                                0,
                                                DMGerenciamento.fdqryCOMPARATIVO_MENSALVALOR_MES_1.AsCurrency,
                                                DMGerenciamento.fdqryCOMPARATIVO_MENSALVALOR_MES_1.AsCurrency);  

        try
          frmManGrafico := TfrmManGrafico.Create(Self, 'Análise Vendedores - Comparativo Faturamento Mensal', 'Vendedor: ' + DMGerenciamento.fdqryCOMPARATIVO_MENSALVDR_FANTASIA_APELIDO.AsString);
          frmManGrafico.ShowModal;
        finally
          frmManGrafico.Release;
        end;
      finally
        UClassGrafico.Grafico_FecharQuery;
      end;
    end
    else
      MessageDlg('Nenhum registro foi encontrado.', mtError, [mbOK], 0);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManGerenciamento.MontarGraficoPositivacao;
begin
  try
    if (DMGerenciamento.fdqryANALISE_VENDEDOR.RecordCount > 0) then
    begin
      //Preparo a tabela do grafico
      UClassGrafico.Grafico_AbrirQuery;
      try
        DMGerenciamento.fdqryANALISE_VENDEDOR.First;
        while not(DMGerenciamento.fdqryANALISE_VENDEDOR.Eof) do
        begin
          UClassGrafico.Grafico_Acrescentar_Dados(DMGerenciamento.fdqryANALISE_VENDEDORVDR_ID.AsString + ' - ' +
                                                  DMGerenciamento.fdqryANALISE_VENDEDORVDR_FANTASIA_APELIDO.AsString,
                                                  0,
                                                  DMGerenciamento.fdqryANALISE_VENDEDORFC_ATENDIMENTO.AsCurrency,
                                                  DMGerenciamento.fdqryANALISE_VENDEDORFC_ATENDIMENTO.AsCurrency);
          DMGerenciamento.fdqryANALISE_VENDEDOR.Next;
        end;
        DMGerenciamento.fdqryANALISE_VENDEDOR.First;
        try
          frmManGrafico := TfrmManGrafico.Create(Self, 'Análise Vendedores - Positivação de Clientes (%)', 'Período de ' + edtDataInicial.Text + ' à ' + edtDataFinal.Text);
          frmManGrafico.ShowModal;
        finally
          frmManGrafico.Release;
        end;
      finally
        UClassGrafico.Grafico_FecharQuery;
      end;
    end
    else
      MessageDlg('Nenhum registro foi encontrado.', mtError, [mbOK], 0);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManGerenciamento.pgcAnaliseVendedoresChange(Sender: TObject);
begin
  inherited;
  if (pgcAnaliseVendedores.ActivePage = tsPositivacao) then
  begin
    if not(DMGerenciamento.fdqryANALISE_VENDEDOR.Active) then
    begin
      UClassGerenciamento.AbrirQueryAnaliseVendedor(edtDataInicial.Date, edtDataFinal.Date);
    end;
  end
  else
  if (pgcAnaliseVendedores.ActivePage = tsComparativoMensal) then
  begin
    if not(DMGerenciamento.fdqryCOMPARATIVO_MENSAL.Active) then
    begin
      vHint := TGlobal.GetInstance.MensagemAviso('CALCULANDO VALOR FATURAMENTO MENSAL...', 0);
      try
        UClassGerenciamento.AbrirQueryComparativoMensal(edtDataFinal.Date);
        DMGerenciamento.fdqryCOMPARATIVO_MENSALVALOR_MES_1.DisplayLabel := TGlobal.GetInstance.RetornaMesPorExtenso(MonthOf(edtDataFinal.Date));
        DMGerenciamento.fdqryCOMPARATIVO_MENSALVALOR_MES_2.DisplayLabel := TGlobal.GetInstance.RetornaMesPorExtenso(MonthOf(IncMonth(edtDataFinal.Date, -1)));
        DMGerenciamento.fdqryCOMPARATIVO_MENSALVALOR_MES_3.DisplayLabel := TGlobal.GetInstance.RetornaMesPorExtenso(MonthOf(IncMonth(edtDataFinal.Date, -2)));
        DMGerenciamento.fdqryCOMPARATIVO_MENSALVALOR_MES_4.DisplayLabel := TGlobal.GetInstance.RetornaMesPorExtenso(MonthOf(IncMonth(edtDataFinal.Date, -3)));
        DMGerenciamento.fdqryCOMPARATIVO_MENSALVALOR_MES_5.DisplayLabel := TGlobal.GetInstance.RetornaMesPorExtenso(MonthOf(IncMonth(edtDataFinal.Date, -4))); 

        DMGerenciamento.fdqryCOMPARATIVO_MENSAL_CIDADEVALOR_MES_1.DisplayLabel := TGlobal.GetInstance.RetornaMesPorExtenso(MonthOf(edtDataFinal.Date));
        DMGerenciamento.fdqryCOMPARATIVO_MENSAL_CIDADEVALOR_MES_2.DisplayLabel := TGlobal.GetInstance.RetornaMesPorExtenso(MonthOf(IncMonth(edtDataFinal.Date, -1)));
        DMGerenciamento.fdqryCOMPARATIVO_MENSAL_CIDADEVALOR_MES_3.DisplayLabel := TGlobal.GetInstance.RetornaMesPorExtenso(MonthOf(IncMonth(edtDataFinal.Date, -2)));
        DMGerenciamento.fdqryCOMPARATIVO_MENSAL_CIDADEVALOR_MES_4.DisplayLabel := TGlobal.GetInstance.RetornaMesPorExtenso(MonthOf(IncMonth(edtDataFinal.Date, -3)));
        DMGerenciamento.fdqryCOMPARATIVO_MENSAL_CIDADEVALOR_MES_5.DisplayLabel := TGlobal.GetInstance.RetornaMesPorExtenso(MonthOf(IncMonth(edtDataFinal.Date, -4)));   
        cxgrdComparativoMensal.SetFocus;
      finally
        FreeAndNil(vHint);
      end;                            
    end;
  end;
end;

procedure TFrmManGerenciamento.pgcFinanceiroChange(Sender: TObject);
begin
  inherited;
  try
    if (pgcFinanceiro.ActivePage = tsContasReceber) then
    begin
      if not(DMGerenciamento.fdqryLISTA_RECEBIMENTO_AB.Active) then
      begin
        UClassGerenciamento.AbrirQueryRecebimentos(edtDataInicial.Date, edtDataFinal.Date);
        TotalizarContasReceber;
      end;
    end
    else
    if (pgcFinanceiro.ActivePage = tsValoresRecebidos) then
    begin
      if not(DMGerenciamento.fdqryLISTA_RECEBIMENTO_BX.Active) then
      begin
        UClassGerenciamento.AbrirQueryRecebimentosBx(edtDataInicial.Date, edtDataFinal.Date);
        TotalizarValoresRecebidos;
      end;
    end
    else
    if (pgcFinanceiro.ActivePage = tsChequesRecebido) then
    begin
      if not(DMGerenciamento.fdqryLISTA_CHEQUE_RECEBIDO.Active) then
      begin
        UClassGerenciamento.AbrirQueryChequesRecebidos(edtDataInicial.Date, edtDataFinal.Date);
        TotalizarChequesRecebidos;
      end;
    end
    else
    if (pgcFinanceiro.ActivePage = tsContasPagar) then
    begin
      if not(DMGerenciamento.fdqryLISTA_PAGAMENTO_AB.Active) then
      begin
        UClassGerenciamento.AbrirQueryPagamentos(edtDataInicial.Date, edtDataFinal.Date);
        TotalizarPagamentos;
      end;
    end
    else
    if (pgcFinanceiro.ActivePage = tsValoresPagos) then
    begin
      if not(DMGerenciamento.fdqryLISTA_PAGAMENTO_BX.Active) then
      begin
        UClassGerenciamento.AbrirQueryPagamentosBx(edtDataInicial.Date, edtDataFinal.Date);
        TotalizarValoresPagos;
      end;
    end
    else
    if (pgcFinanceiro.ActivePage = tsChequeEmitido) then
    begin
      if not(DMGerenciamento.fdqryLISTA_CHEQUE_EMITIDO.Active) then
      begin
        UClassGerenciamento.AbrirQueryChequesEmitidos(edtDataInicial.Date, edtDataFinal.Date);
        TotalizarChequesEmitidos;
      end;
    end
    else
    if (pgcFinanceiro.ActivePage = tsBoletos) then
    begin
      if not(DMGerenciamento.fdqryLISTA_BOLETO.Active) then
      begin
        UClassGerenciamento.AbrirQueryBoletos(edtDataInicial.Date, edtDataFinal.Date);
        TotalizarBoletos;
      end;
    end;
  finally

  end;
end;

procedure TFrmManGerenciamento.pgcGerenciamentoChange(Sender: TObject);
begin
  inherited;
  try
    if (pgcGerenciamento.ActivePage = tsFinanceiro) then
    begin
      pgcFinanceiroChange(Sender);
    end
    else
    if (pgcGerenciamento.ActivePage = tsMovimentoCaixa) then
    begin
      if not(DMGerenciamento.fdqryLISTA_CAIXA.Active) then
      begin
        UClassGerenciamento.AbrirQueryContaCaixa(edtDataInicial.Date, edtDataFinal.Date);
        TotalizarMovimentacoesBancarias;
      end;
    end
    else
    if (pgcGerenciamento.ActivePage = tsMovimentoBancario) then
    begin
      if not(DMGerenciamento.fdqryLISTA_CONTA_BANCARIA.Active) then
      begin
        UClassGerenciamento.AbrirQueryContaBancaria(edtDataInicial.Date, edtDataFinal.Date);
        TotalizarMovimentacoesBancarias;
      end;
    end
    else
    if (pgcGerenciamento.ActivePage = tsVendas) then
    begin
      if not(DMGerenciamento.fdqryLISTA_PEDIDO_VENDA.Active) then
      begin
        UClassGerenciamento.AbrirQueryPedidoVenda(edtDataInicial.Date, edtDataFinal.Date);
        TotalizarPedidoVenda;
      end;
    end
    else
    if (pgcGerenciamento.ActivePage = tsPlanoContas) then
    begin
      if not(DMGerenciamento.fdqryLISTA_PLANO_CONTAS.Active) then
      begin
        vHint := TGlobal.GetInstance.MensagemAviso('CALCULANDO VALORES PLANO CONTAS...', 0);
        try
          UClassGerenciamento.AbrirQueryPlanoContas(edtDataInicial.Date, edtDataFinal.Date);
          cxDBTreeList1.FullExpand;
        finally
          FreeAndNil(vHint);
        end;
      end;
    end
    else
    if (pgcGerenciamento.ActivePage = tsAnaliseVendedor) then
    begin
      pgcAnaliseVendedores.ActivePage := tsPositivacao;
      pgcAnaliseVendedoresChange(Sender);                       
    end;

    btnGrafico.Visible := (pgcGerenciamento.ActivePage = tsAnaliseVendedor);
    //btnImprimir.Visible := btnGrafico.Visible;
  finally

  end;
end;

procedure TFrmManGerenciamento.TotalizarBoletos;
begin
  edtBoletosAberto.Value := UClassGerenciamento.RetornarTotalBoletos('A', edtDataInicial.Date, edtDataFinal.Date);
  edtBoletosAntecipados.Value := UClassGerenciamento.RetornarTotalBoletos('T', edtDataInicial.Date, edtDataFinal.Date);
  edtBoletosBaixados.Value := UClassGerenciamento.RetornarTotalBoletos('B', edtDataInicial.Date, edtDataFinal.Date);
end;

procedure TFrmManGerenciamento.TotalizarChequesEmitidos;
begin
  edtChequesEmitidosAbertos.Value := UClassGerenciamento.RetornarTotalChequeEmitido('AB', edtDataInicial.Date, edtDataFinal.Date);
  edtChequesEmitidosCompensados.Value := UClassGerenciamento.RetornarTotalChequeEmitido('CP', edtDataInicial.Date, edtDataFinal.Date);
end;

procedure TFrmManGerenciamento.TotalizarChequesRecebidos;
begin
  edtChequeRecebido.Value := UClassGerenciamento.RetornarTotalChequeRecebido('CR', edtDataInicial.Date, edtDataFinal.Date);
  edtCheque1Devolucao.Value := UClassGerenciamento.RetornarTotalChequeRecebido('C1', edtDataInicial.Date, edtDataFinal.Date);
  edtCheque2Devolucao.Value := UClassGerenciamento.RetornarTotalChequeRecebido('C2', edtDataInicial.Date, edtDataFinal.Date);
  edtTotalChequeAberto.Value := edtChequeRecebido.Value + edtCheque1Devolucao.Value + edtCheque2Devolucao.Value;

  edtChequeDepositado.Value := UClassGerenciamento.RetornarTotalChequeRecebido('CD', edtDataInicial.Date, edtDataFinal.Date);
  edtChequePassado.Value := UClassGerenciamento.RetornarTotalChequeRecebido('CP', edtDataInicial.Date, edtDataFinal.Date);
  edtChequeInadiplente.Value := UClassGerenciamento.RetornarTotalChequeRecebido('CI', edtDataInicial.Date, edtDataFinal.Date);
  edtTotalChequeBaixado.Value := edtChequeDepositado.Value + edtChequePassado.Value;

end;

procedure TFrmManGerenciamento.TotalizarMovimentacoesBancarias;
begin
  edtCreditoAgendado.Value   := UClassGerenciamento.RetornarTotalContaBancaria('C', 'A', edtDataInicial.Date, edtDataFinal.Date);
  edtCreditoCompensado.Value := UClassGerenciamento.RetornarTotalContaBancaria('C', 'P', edtDataInicial.Date, edtDataFinal.Date);
  edtDebitoAgendado.Value    := UClassGerenciamento.RetornarTotalContaBancaria('D', 'A', edtDataInicial.Date, edtDataFinal.Date);
  edtDebitoCompensado.Value  := UClassGerenciamento.RetornarTotalContaBancaria('D', 'P', edtDataInicial.Date, edtDataFinal.Date);
  edtSaldoMovBancario.Value  := edtCreditoCompensado.Value - edtDebitoCompensado.Value;
end;

procedure TFrmManGerenciamento.TotalizarPagamentos;
begin
  edtPagDebitoAberto.Value := UClassGerenciamento.RetornarTotalPagamentos('AB', edtDataInicial.Date, edtDataFinal.Date);
  edtPagJurosAberto.Value := UClassGerenciamento.RetornarTotalPagamentos('JR', edtDataInicial.Date, edtDataFinal.Date);
  edtPagCreditoAberto.Value := UClassGerenciamento.RetornarTotalPagamentos('CR', edtDataInicial.Date, edtDataFinal.Date);
  edtPagTotalPagar.Value := edtPagDebitoAberto.Value + edtPagJurosAberto.Value - edtPagCreditoAberto.Value;
end;

procedure TFrmManGerenciamento.TotalizarPedidoVenda;
begin
  edtPedidoAberto.Value    := UClassGerenciamento.RetornarTotalPedidoVenda('A', edtDataInicial.Date, edtDataFinal.Date);
  edtPedidoEmCarga.Value   := UClassGerenciamento.RetornarTotalPedidoVenda('G', edtDataInicial.Date, edtDataFinal.Date);
  edtPedidoBloqueado.Value := UClassGerenciamento.RetornarTotalPedidoVenda('B', edtDataInicial.Date, edtDataFinal.Date);
  edtPedidoFaturado.Value  := UClassGerenciamento.RetornarTotalPedidoVenda('F', edtDataInicial.Date, edtDataFinal.Date);
  edtPedidoCancelado.Value := UClassGerenciamento.RetornarTotalPedidoVenda('C', edtDataInicial.Date, edtDataFinal.Date);
  edtTotalDesconto.Value   := UClassGerenciamento.RetornarTotalPedidoVenda('D', edtDataInicial.Date, edtDataFinal.Date);
end;

procedure TFrmManGerenciamento.TotalizarValoresPagos;
begin
  edtPagDinheiro.Value       := UClassGerenciamento.RetornarTotalPagamentosBaixados('DN', edtDataInicial.Date, edtDataFinal.Date);
  edtPagCheque.Value         := UClassGerenciamento.RetornarTotalPagamentosBaixados('CH', edtDataInicial.Date, edtDataFinal.Date);
  edtPagCartao.Value         := UClassGerenciamento.RetornarTotalPagamentosBaixados('CC', edtDataInicial.Date, edtDataFinal.Date);
  edtPagTransfBancaria.Value := UClassGerenciamento.RetornarTotalPagamentosBaixados('TB', edtDataInicial.Date, edtDataFinal.Date);
  edtPagCredito.Value        := UClassGerenciamento.RetornarTotalPagamentosBaixados('CR', edtDataInicial.Date, edtDataFinal.Date);
  edtPagResiduo.Value        := UClassGerenciamento.RetornarTotalPagamentosBaixados('RS', edtDataInicial.Date, edtDataFinal.Date);
end;

procedure TFrmManGerenciamento.TotalizarValoresRecebidos;
begin
  edtRecDinheiro.Value := UClassGerenciamento.RetornarTotalRecebimentosBaixados('DN', edtDataInicial.Date, edtDataFinal.Date);
  edtRecCheque.Value   := UClassGerenciamento.RetornarTotalRecebimentosBaixados('CH', edtDataInicial.Date, edtDataFinal.Date);
  edtRecCartao.Value   := UClassGerenciamento.RetornarTotalRecebimentosBaixados('CC', edtDataInicial.Date, edtDataFinal.Date);
  edtRecBoleto.Value   := UClassGerenciamento.RetornarTotalRecebimentosBaixados('BL', edtDataInicial.Date, edtDataFinal.Date);
  edtRecTransfBancaria.Value   := UClassGerenciamento.RetornarTotalRecebimentosBaixados('TB', edtDataInicial.Date, edtDataFinal.Date);
  edtRecCredito.Value   := UClassGerenciamento.RetornarTotalRecebimentosBaixados('CR', edtDataInicial.Date, edtDataFinal.Date);
  edtRecResiduo.Value   := UClassGerenciamento.RetornarTotalRecebimentosBaixados('RS', edtDataInicial.Date, edtDataFinal.Date);
end;

procedure TFrmManGerenciamento.TotalizarContasReceber;
begin
  edtRecAbertoDebito.Value   := UClassGerenciamento.RetornarTotalRecebimentosAbertos('AB', edtDataInicial.Date, edtDataFinal.Date);
  edtRecAbertoBoleto.Value   := UClassGerenciamento.RetornarTotalRecebimentosAbertos('BL', edtDataInicial.Date, edtDataFinal.Date);
  edtRecAbertoPgCartao.Value := UClassGerenciamento.RetornarTotalRecebimentosAbertos('PC', edtDataInicial.Date, edtDataFinal.Date);
  edtRecAbertoJuros.Value    := UClassGerenciamento.RetornarTotalRecebimentosAbertos('JR', edtDataInicial.Date, edtDataFinal.Date);
  edtRecAbertoCredito.Value  := UClassGerenciamento.RetornarTotalRecebimentosAbertos('CR', edtDataInicial.Date, edtDataFinal.Date);
  edtRecAbertoTotal.Value    := edtRecAbertoDebito.Value + edtRecAbertoBoleto.Value + edtRecAbertoJuros.Value + edtRecAbertoPgCartao.Value - edtRecAbertoCredito.Value;
end;

end.
