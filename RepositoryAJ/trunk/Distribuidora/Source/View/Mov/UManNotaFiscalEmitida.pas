unit UManNotaFiscalEmitida;

interface

uses
  Winapi.Windows, System.SysUtils, System.Variants, System.Classes, cxGridExportLink,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls,
  cxContainer, cxEdit, cxTextEdit, JvDBControls,
  cxDBEdit, JvBaseEdits, JvDBCombobox, Vcl.Mask, cxDBLookupComboBox, cxMemo,
  Data.DB, cxGridLevel, cxGridCustomTableView, cxGridDBTableView,
  cxGrid, UDMFornecedor, UClassFornecedor,
  UDMTransportador, UManTransportador, UManFormaPagto, System.MaskUtils,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, cxDBData,
  cxImageComboBox, Vcl.ImgList, dxGDIPlusClasses, cxGridTableView,
  cxGridCustomView, cxSpinEdit, cxTimeEdit, JvToolEdit, cxCurrencyEdit,
  JvExStdCtrls, JvCombobox, cxMaskEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, JvExMask, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  dxSkinscxPCPainter, System.ImageList, cxCheckBox, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, Vcl.OleCtrls, SHDocVw, dxPSGlbl, dxPSUtl, dxPSEngn,
  dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils,
  dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxSkinsdxBarPainter, dxSkinsdxRibbonPainter,
  cxGridCustomPopupMenu, cxGridPopupMenu, dxPSCore, dxPScxCommon, Vcl.Menus, ACBrDFeUtil,
  UDMBase, cxButtons, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxDateRanges, dxScrollbarAnnotations,
  dxBarBuiltInMenu, dxSkinWXI, dxUIAClasses, cxPC;

type
  TFrmManNotaFiscalEmitida = class(TFrmManPadrao)
    pnlTotais: TPanel;
    grpTotalizadores: TGroupBox;
    Label11: TLabel;
    dbedtFC_BC_ST: TcxDBCurrencyEdit;
    grpVolume: TGroupBox;
    Label23: TLabel;
    Label24: TLabel;
    dbedtNF_ESPECIE: TcxDBTextEdit;
    Label25: TLabel;
    dbedtNF_MARCA: TcxDBTextEdit;
    dbedtNF_VOLUME: TJvDBCalcEdit;
    Label26: TLabel;
    dbedtNF_NUMERACAO: TcxDBTextEdit;
    Label27: TLabel;
    dbedtNF_PESO_BRUTO: TJvDBCalcEdit;
    Label28: TLabel;
    dbedtNF_PESO_LIQUIDO: TJvDBCalcEdit;
    tsItens: TcxTabSheet;
    grpFrete: TGroupBox;
    Label4: TLabel;
    btnPesquisarTransportador: TSpeedButton;
    dbcbbNF_TRANSPORTADOR: TcxDBLookupComboBox;
    Label7: TLabel;
    dbedtNF_PLACA: TcxDBTextEdit;
    grpObservacao: TGroupBox;
    dbmmoNF_DADOS_ADICIONAIS: TcxDBMemo;
    Label36: TLabel;
    dbedtFC_VALOR_ST: TcxDBCurrencyEdit;
    Label42: TLabel;
    dbedtNF_VALOR_TOTAL: TcxDBCurrencyEdit;
    Label43: TLabel;
    dbedtFC_VALOR_IPI: TcxDBCurrencyEdit;
    Label44: TLabel;
    dbedtFC_TOTAL_PRODUTOS: TcxDBCurrencyEdit;
    Label45: TLabel;
    dbedtNF_VALOR_DESCONTO: TcxDBCurrencyEdit;
    Label46: TLabel;
    dbedtFC_TOTAL_ACREC: TcxDBCurrencyEdit;
    pnlItens: TPanel;
    cxgrdItensNotaFiscal: TcxGrid;
    cxgrdbtblvwItens: TcxGridDBTableView;
    cxGridLevel1: TcxGridLevel;
    pnlControlesItens: TPanel;
    btnAlterarTransportador: TSpeedButton;
    btnIncluirTransportador: TSpeedButton;
    cxgrdbclmnItensNFI_SEQUENCIA: TcxGridDBColumn;
    cxgrdbclmnItensNFI_PRODUTO: TcxGridDBColumn;
    cxgrdbclmnItensNFI_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnItensNFI_QUANTIDADE: TcxGridDBColumn;
    cxgrdbclmnItensNFI_VALOR_UNITARIO: TcxGridDBColumn;
    cxgrdbclmnItensNFI_VALOR_DESCONTO: TcxGridDBColumn;
    cxgrdbclmnItensNFI_VALOR_DESPESAS: TcxGridDBColumn;
    cxgrdbclmnItensNFI_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdbclmnItensNFI_CFOP: TcxGridDBColumn;
    cxgrdbclmnItensNFI_NCM: TcxGridDBColumn;
    cxgrdbclmnItensNFI_UNIDADE: TcxGridDBColumn;
    cxgrdbclmnItensNFI_BC_ICMS: TcxGridDBColumn;
    cxgrdbclmnItensNFI_VALOR_ICMS: TcxGridDBColumn;
    cxgrdbclmnItensNFI_ALIQ_ICMS: TcxGridDBColumn;
    cxgrdbclmnItensNFI_VALOR_IPI: TcxGridDBColumn;
    cxgrdbclmnItensNFI_ALIQ_IPI: TcxGridDBColumn;
    cxgrdbclmnItensPRD_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnItensPRD_COD_BARRAS: TcxGridDBColumn;
    tsNFE: TcxTabSheet;
    tsFinanceiro: TcxTabSheet;
    pnlNFe: TPanel;
    pnlNFeCabecalho: TPanel;
    pgcNFe: TcxPageControl;
    tsEmissaoNFe: TcxTabSheet;
    pnlEmissaoNFe: TPanel;
    pnlControlesEmissaoNFe: TPanel;
    btnGerar: TBitBtn;
    btnValidar: TBitBtn;
    btnAssinar: TBitBtn;
    btnTransmitir: TBitBtn;
    btnImprimir: TBitBtn;
    tsConsultarNFe: TcxTabSheet;
    tsCancelarNFe: TcxTabSheet;
    pnlDadosNFe: TPanel;
    lbl1: TLabel;
    grpStatus: TGroupBox;
    btnStatus: TBitBtn;
    Label47: TLabel;
    Label49: TLabel;
    Label54: TLabel;
    Label55: TLabel;
    Label56: TLabel;
    lblStatusNFe: TLabel;
    dbcbbNF_STATUS_NFE: TJvDBComboBox;
    grpCabecalho: TGroupBox;
    Label6: TLabel;
    Label21: TLabel;
    Label3: TLabel;
    Label12: TLabel;
    Label19: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    dbedtNF_DT_EMISSAO: TJvDBDateEdit;
    dbcbbNF_STATUS: TJvDBComboBox;
    dbedtNF_NATUREZA_OPERACAO: TJvDBComboEdit;
    edtDescricaoNatOp: TcxTextEdit;
    dbcbbNF_ENTRADA_SAIDA: TJvDBComboBox;
    edtCFOP: TcxTextEdit;
    dbedtNF_SERIE: TcxDBTextEdit;
    grpSaida: TGroupBox;
    Label18: TLabel;
    Label20: TLabel;
    dbedtNF_DATA_SAIDA: TJvDBDateEdit;
    dbtmrNF_HORA_SAIDA: TcxDBTimeEdit;
    Label1: TLabel;
    Label60: TLabel;
    dbedtFC_BC_ICMS: TcxDBCurrencyEdit;
    dbedtFC_VALOR_ICMS: TcxDBCurrencyEdit;
    pnlFinanceiro: TPanel;
    grpAVista: TGroupBox;
    Label65: TLabel;
    pnlChequeRecebidos: TPanel;
    pnlTituloChequeRecebido: TPanel;
    cxgrdCheques: TcxGrid;
    cxGridDBTableView2: TcxGridDBTableView;
    cxGridDBTableView1CHR_SITUACAO: TcxGridDBColumn;
    cxGridDBTableView1CHR_STATUS: TcxGridDBColumn;
    cxGridDBTableView1CHR_NUMERO_CHEQUE: TcxGridDBColumn;
    cxGridDBTableView1CHR_VALOR_CHEQUE: TcxGridDBColumn;
    cxGridDBTableView1CHR_DT_VENCIMENTO: TcxGridDBColumn;
    cxGridLevel2: TcxGridLevel;
    pnlControlesCheque: TPanel;
    btnIncluirCheque: TBitBtn;
    btnAlterarCheque: TBitBtn;
    btnExcluirCheque: TBitBtn;
    btnVisualizarCheque: TBitBtn;
    grpTotalizadorFinanceiro: TGroupBox;
    Label68: TLabel;
    Label69: TLabel;
    Label70: TLabel;
    dbedtFC_TOTAL_RECEBER: TcxDBCurrencyEdit;
    dbedtFC_VALOR_RECEBER_APRAZO: TcxDBCurrencyEdit;
    dbedtFC_VALOR_TOTAL_RECEBIDO: TcxDBCurrencyEdit;
    grpRecebimentos: TGroupBox;
    pnlRecebimento: TPanel;
    pnlControleRec: TPanel;
    cxgrdRecebimentos: TcxGrid;
    cxgrdRecebimentosDBTableView1: TcxGridDBTableView;
    cxgrdRecebimentosLevel1: TcxGridLevel;
    pnlControleRecebimentos: TPanel;
    Label61: TLabel;
    Label63: TLabel;
    dbedtNF_FORMA_PAGTO: TJvDBComboEdit;
    edtDescricaoFormaPagto: TcxTextEdit;
    btnFaturar: TBitBtn;
    ilFinanceiro: TImageList;
    cxgrdRecebimentosDBTableView1REC_STATUS: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1REC_DT_VENCIMENTO: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1REC_DOCUMENTO: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1VALOR_ABERTO: TcxGridDBColumn;
    dbedtNF_VALOR_RECEBIDO_DINHEIRO: TJvDBCalcEdit;
    btnLimparFinanceiro: TBitBtn;
    dbedtNFE_USUARIO: TcxDBTextEdit;
    dbedtNFE_COD_RETORNO: TcxDBTextEdit;
    dbedtNFE_MSG_RETORNO: TcxDBTextEdit;
    btnEnviarEmail: TBitBtn;
    lblStatus: TLabel;
    Label48: TLabel;
    Label67: TLabel;
    Label71: TLabel;
    Label72: TLabel;
    dbedtNF_MODELO_NFE: TcxDBTextEdit;
    dbedtNF_SERIE_NFE: TcxDBTextEdit;
    dbedtNF_NUMERO_NFE: TcxDBTextEdit;
    Label52: TLabel;
    dbedtNFE_PROTOCOLO_AUT: TcxDBTextEdit;
    pnlConsultarNFe: TPanel;
    pnlCancelarNFe: TPanel;
    grpDadosConsulta: TGroupBox;
    mmoConsultaSituacaoSefaz: TcxMemo;
    grpMoticoCancelamento: TGroupBox;
    Label73: TLabel;
    Label74: TLabel;
    lblAvisoMotivo: TLabel;
    Label75: TLabel;
    dbedtNFE_PROTOCOLO_CANC: TcxDBTextEdit;
    Label76: TLabel;
    dbedtNFE_DATA_HORA_CANC: TcxDBTextEdit;
    Label77: TLabel;
    dbedtNFE_USUARIO_CANCEL: TcxDBTextEdit;
    edtCaminhoXML: TcxTextEdit;
    edtNomeUsuario: TcxTextEdit;
    edtNomeUsuarioCancel: TcxTextEdit;
    pnlControlesConsultarNFe: TPanel;
    btnConsultarNFe: TBitBtn;
    pnlControlesCancelarNFe: TPanel;
    btnCancelarNFe: TBitBtn;
    btnImprimirCancelamento: TBitBtn;
    edtCaminhoNFe: TcxTextEdit;
    edtCaminhoPDF: TcxTextEdit;
    edtCaminhoCanc: TcxTextEdit;
    tsCartaCorrecaoNFe: TcxTabSheet;
    pnlCartaCorrecao: TPanel;
    Label78: TLabel;
    Label80: TLabel;
    Label81: TLabel;
    grpMotivo: TGroupBox;
    Label82: TLabel;
    dbedtNFE_DATA_HORA_CCE: TcxDBTextEdit;
    dbedtNFE_PROTOCOLO_CCE: TcxDBTextEdit;
    Panel3: TPanel;
    btnEmitirCCe: TBitBtn;
    mmoMotivoCancelamento: TcxMemo;
    mmoCorrecao: TcxMemo;
    Label83: TLabel;
    Label84: TLabel;
    dbcbbNFE_AMBIENTE: TJvDBComboBox;
    dbcbbNFE_FORMA_EMISSAO: TJvDBComboBox;
    Label85: TLabel;
    cxMemo1: TcxMemo;
    btnImprimirCCe: TBitBtn;
    lblTipoEmissaoConf: TLabel;
    Label17: TLabel;
    dbedtNF_ID: TcxDBTextEdit;
    btnAlterarMarca: TSpeedButton;
    btnIncluirMarca: TSpeedButton;
    btnIncluirFormaPagto: TSpeedButton;
    btnAtualizaDados: TBitBtn;
    edtCaminhoXmlCCe: TcxTextEdit;
    imgVerde: TImage;
    imgVermelho: TImage;
    Label64: TLabel;
    edtRecebimentoPresumido: TcxTextEdit;
    btnAlterarFormaPagto: TSpeedButton;
    cxgrdRecebimentosDBTableView1REC_VALOR: TcxGridDBColumn;
    lbl2: TLabel;
    dbedtFC_TOTAL_FINANCEIRO: TcxDBCurrencyEdit;
    tsAuditoria: TcxTabSheet;
    pnlAuditoria: TPanel;
    pnlLegenda: TPanel;
    grpLegenda: TGroupBox;
    img7: TImage;
    img1: TImage;
    img2: TImage;
    img3: TImage;
    lbl5: TLabel;
    lbl6: TLabel;
    lbl7: TLabel;
    lbl4: TLabel;
    lbl8: TLabel;
    dbcbbNF_FINALIDADE: TJvDBComboBox;
    cxgrdbclmnGridDBTableView1CST_CSOSN: TcxGridDBColumn;
    lbl10: TLabel;
    dbcbbNF_UF_PLACA: TJvDBComboBox;
    cxGrid1: TcxGrid;
    cxgrdbtblvw1: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView1AUD_ACAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AUD_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1AUD_TABELA_DESC: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1AUD_DESC_REGISTRO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AUD_USUARIO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    cxgrdbtblvwCadastroDBTableView2: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView2AUDI_CAMPO_DESC: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2AUDI_VALOR_ANTIGO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2AUDI_VALOR_NOVO: TcxGridDBColumn;
    cxGridLevel3: TcxGridLevel;
    cxgrdlvlCadastroLevel2: TcxGridLevel;
    tsOutrasInformacoes: TcxTabSheet;
    pnlDocumentoReferenciado: TPanel;
    lbl16: TLabel;
    dbcbbNF_MODELO: TJvDBComboBox;
    grpImportarDados: TGroupBox;
    pgcImportarDados: TcxPageControl;
    tsNotaFiscal: TcxTabSheet;
    pnl1: TPanel;
    lbl18: TLabel;
    btnPesquisaNotaFiscal: TSpeedButton;
    lbl19: TLabel;
    lbl20: TLabel;
    lbl21: TLabel;
    lbl22: TLabel;
    edtModeloNfImp: TcxTextEdit;
    edtSerieNfImp: TcxTextEdit;
    edtNumeroNfImp: TcxTextEdit;
    edtValorTotalNfImp: TJvCalcEdit;
    edtIdNfImp: TcxTextEdit;
    tsXML: TcxTabSheet;
    pnlTituloItens: TPanel;
    dbedtNFI_PRODUTO: TcxDBTextEdit;
    dbedtNFI_DESCRICAO: TcxDBTextEdit;
    cxgrdbclmnItensNFI_ICMS_ST_BC: TcxGridDBColumn;
    cxgrdbclmnItensNFI_ICMS_ST_VALOR: TcxGridDBColumn;
    btnBoleto: TBitBtn;
    Label2: TLabel;
    dbedtNF_RNTRC: TcxDBTextEdit;
    dbchkNF_ALTERAR_DADOS_VOLUME: TcxDBCheckBox;
    edtCFOPImp: TJvComboEdit;
    Label5: TLabel;
    tsXMLNFe: TcxTabSheet;
    wbXML: TWebBrowser;
    cxgrdbtblvwItensNFI_VALOR_SEGURO: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_VALOR_FRETE: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_VALOR_SUB_TOTAL: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_TIPO_PRODUTO: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_ICMS_ORIGEM: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_ICMS_CSOSN: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_ICMS_CST: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_ICMS_CRED_ALIQ: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_ICMS_CRED_VALOR: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_ICMS_ST_ALIQ: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_VALOR_IMPOSTOS: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_IPI_CST: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_PIS_CST: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_PIS_BC: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_PIS_ALIQ: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_PIS_VALOR: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_CONFINS_CST: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_CONFINS_BC: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_CONFINS_ALIQ: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_CONFINS_VALOR: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_QTDE_ESTOQUE: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_FATOR_CONVERSAO: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_QTDE_CONVERSAO: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_ICMS_MVA: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_ICMS_RED_BC: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_ICMS_ST_RED_BC: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_PESO_LIQUIDO: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_PESO_BRUTO: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_METRAGEM_CUBICA: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_CEST: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_ICMS_ALIQ_UF_DEST: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_ICMS_PARTILHA: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_ICMS_VALOR_DIFAL: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_ICMS_VALOR_UF_DEST: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_ICMS_VALOR_UF_ORIGEM: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_FCP_ALIQ: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_FCP_VALOR: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_ICMS_BC_UF_DEST: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_ICMS_ALIQ_INTER: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_BC_II: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_VALOR_II: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_VALOR_IOF: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_ALIQ_II: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_DESP_ADUANEIRAS: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_IPI_BC: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_CODIGO_FCI: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_CONTEUDO_IMPORTACAO: TcxGridDBColumn;
    btnEnviarEmailCancelamento: TBitBtn;
    btnEnviarEmailCC: TBitBtn;
    Label29: TLabel;
    lbl3: TLabel;
    lbl9: TLabel;
    dbedtFC_VALOR_FRETE: TcxDBCurrencyEdit;
    dbedtFC_VALOR_SEGURO: TcxDBCurrencyEdit;
    dbcbbNF_TIPO_FRETE: TJvDBComboBox;
    pmOpcoes: TPopupMenu;
    Exportar1: TMenuItem;
    ImprimirDados: TMenuItem;
    ExportarrExcel: TMenuItem;
    ExportarTexto1: TMenuItem;
    ExportarHTML: TMenuItem;
    ExpandirAgrupamentos1: TMenuItem;
    FecharGrupos1: TMenuItem;
    SalvarGrade1: TMenuItem;
    RestaurarGradeDefault1: TMenuItem;
    dxComponentPrinter: TdxComponentPrinter;
    dxComponentPrinterLink1: TdxGridReportLink;
    cxGridPopupMenu1: TcxGridPopupMenu;
    Label53: TLabel;
    dbedtNFE_RECIBO: TcxDBTextEdit;
    Label106: TLabel;
    gridItensDBTableView1NCM_STATUS: TcxGridDBColumn;
    dbedtNF_XPED: TcxDBTextEdit;
    Label8: TLabel;
    pnlIntermediador: TPanel;
    grpIntermediador: TGroupBox;
    Label9: TLabel;
    btnAlterarIntermediador: TSpeedButton;
    btnIncluirIntermediador: TSpeedButton;
    dbcbbNF_INTERMEDIADOR: TcxDBLookupComboBox;
    grpEmbarque: TGroupBox;
    Label10: TLabel;
    btnAlterarLocalEmbarque: TSpeedButton;
    btnIncluirLocalEmbarque: TSpeedButton;
    dbcbbNF_LOCAL_EMBARQUE: TcxDBLookupComboBox;
    pnlReferenciado: TPanel;
    grpDocReferenciado: TGroupBox;
    lbl11: TLabel;
    btnImportarDados: TBitBtn;
    grpIpiDevolvido: TGroupBox;
    lblMarkup: TLabel;
    lbl44: TLabel;
    dbedtNF_VALOR_IPI_DEVOLV: TJvDBCalcEdit;
    dbedtNF_PERC_IPI_DEVOLVIDO: TJvDBCalcEdit;
    edtPesquisarChaveAcesso: TJvComboEdit;
    btnIncluirRegistro: TBitBtn;
    btnExcluirRegistro: TBitBtn;
    cxgrdCadastro: TcxGrid;
    cxgrdbtblvwCadastroDBTableView1: TcxGridDBTableView;
    cxgrdlvlCadastroLevel1: TcxGridLevel;
    cxgrdbclmnCadastroDBTableView1NF_MODELO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1NF_SERIE: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1NF_NUMERO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1FOR_CNPJ_CPF: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1NFR_CHAVE_ACESSO: TcxGridDBColumn;
    tsLog: TcxTabSheet;
    dbedtNFE_LOG: TcxDBMemo;
    pmOpcoesImportacao: TPopupMenu;
    N1: TMenuItem;
    mniImportarNFCeF81: TMenuItem;
    mniImportarPrVenda1: TMenuItem;
    mniImportarCupomF111: TMenuItem;
    btnOpcoes: TcxButton;
    btnLancarFinanceiro: TcxButton;
    btnAtualizaNCM: TcxButton;
    btnVisualizarItem: TcxButton;
    btnIncluirItem: TcxButton;
    btnAlterarItem: TcxButton;
    btnExcluirItem: TcxButton;
    btnWhatsApp: TcxButton;
    dbedtNFE_CHAVE_ACESSO: TcxDBTextEdit;
    dbedtNFE_CNF: TcxDBTextEdit;
    btnLancarItens: TcxButton;
    dbedtNF_NUMERO: TcxDBTextEdit;
    SpeedButton1: TSpeedButton;
    pgcDestinatario: TcxPageControl;
    tsCliente: TcxTabSheet;
    tsFornecedor: TcxTabSheet;
    grpCliente: TGroupBox;
    Label22: TLabel;
    Label31: TLabel;
    Label32: TLabel;
    Label33: TLabel;
    Label34: TLabel;
    Label35: TLabel;
    Label37: TLabel;
    Label38: TLabel;
    Label39: TLabel;
    Label40: TLabel;
    btnIncluirCliente: TSpeedButton;
    btnAlterarCliente: TSpeedButton;
    edtCNPJCPF: TcxTextEdit;
    edtIERG: TcxTextEdit;
    edtNomeFantasiaApelido: TcxTextEdit;
    edtEndereco: TcxTextEdit;
    edtNumero: TcxTextEdit;
    edtBairro: TcxTextEdit;
    edtCidade: TcxTextEdit;
    edtUF: TcxTextEdit;
    edtCEP: TcxTextEdit;
    dbedtNF_CLIENTE: TJvDBComboEdit;
    edtRazaoSocial: TcxTextEdit;
    grpFornecedor: TGroupBox;
    Label30: TLabel;
    btnPesquisarFornecedor: TSpeedButton;
    Label79: TLabel;
    Label86: TLabel;
    Label87: TLabel;
    Label88: TLabel;
    Label89: TLabel;
    Label90: TLabel;
    Label91: TLabel;
    Label92: TLabel;
    Label93: TLabel;
    btnAlterarFornecedor: TSpeedButton;
    btnIncluirFornecedor: TSpeedButton;
    dbcbbNF_FORNECEDOR: TcxDBLookupComboBox;
    edtFor_CNPJCPF: TcxTextEdit;
    edtFor_IERG: TcxTextEdit;
    edtFor_FantasiaApelido: TcxTextEdit;
    edtFor_Endereco: TcxTextEdit;
    edtFor_Numero: TcxTextEdit;
    edtFor_Bairro: TcxTextEdit;
    edtFor_Cidade: TcxTextEdit;
    edtFor_UF: TcxTextEdit;
    edtFor_CEP: TcxTextEdit;
    procedure btnCancelarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnIncluirItemClick(Sender: TObject);
    procedure btnVisualizarItemClick(Sender: TObject);
    procedure btnAlterarItemClick(Sender: TObject);
    procedure btnExcluirItemClick(Sender: TObject);
    procedure dbedtNF_NATUREZA_OPERACAOExit(Sender: TObject);
    procedure dbedtNF_NATUREZA_OPERACAOButtonClick(Sender: TObject);
    procedure dbedtNF_NATUREZA_OPERACAOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbcbbNF_CLIENTEExit(Sender: TObject);
    procedure dbcbbNF_CLIENTEPropertiesChange(Sender: TObject);
    procedure btnLancarItensClick(Sender: TObject);
    procedure dbedtNF_NUMEROButtonClick(Sender: TObject);
    procedure dbedtNF_NUMEROKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnIncluirChequeClick(Sender: TObject);
    procedure btnAlterarChequeClick(Sender: TObject);
    procedure btnExcluirChequeClick(Sender: TObject);
    procedure btnVisualizarChequeClick(Sender: TObject);
    procedure dbedtNF_FORMA_PAGTOExit(Sender: TObject);
    procedure dbedtNF_FORMA_PAGTOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbedtNF_FORMA_PAGTOButtonClick(Sender: TObject);
    procedure btnFaturarClick(Sender: TObject);
    procedure btnLancarFinanceiroClick(Sender: TObject);
    procedure dbedtNF_VALOR_RECEBIDO_DINHEIROExit(Sender: TObject);
    procedure btnLimparFinanceiroClick(Sender: TObject);
    procedure cxgrdRecebimentosDBTableView1EditValueChanged(
      Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnStatusClick(Sender: TObject);
    procedure btnGerarClick(Sender: TObject);
    procedure btnImprimirClick(Sender: TObject);
    procedure btnValidarClick(Sender: TObject);
    procedure btnAssinarClick(Sender: TObject);
    procedure pgcManutencaoChange(Sender: TObject);
    procedure btnTransmitirClick(Sender: TObject);
    procedure btnCancelarNFeClick(Sender: TObject);
    procedure btnImprimirCancelamentoClick(Sender: TObject);
    procedure btnEmitirCCeClick(Sender: TObject);
    procedure btnImprimirCCeClick(Sender: TObject);
    procedure btnConfNFeClick(Sender: TObject);
    procedure dbcbbNFE_FORMA_EMISSAOChange(Sender: TObject);
    procedure btnPesquisarFornecedorClick(Sender: TObject);
    procedure dbcbbNF_FORNECEDORExit(Sender: TObject);
    procedure btnEnviarEmailClick(Sender: TObject);
    procedure dbcbbNF_FORNECEDORPropertiesChange(Sender: TObject);
    procedure btnIncluirTransportadorClick(Sender: TObject);
    procedure btnAlterarTransportadorClick(Sender: TObject);
    procedure btnPesquisarTransportadorClick(Sender: TObject);
    procedure btnIncluirFormaPagtoClick(Sender: TObject);
    procedure btnAtualizaDadosClick(Sender: TObject);
    procedure btnIncluirClienteClick(Sender: TObject);
    procedure btnAlterarClienteClick(Sender: TObject);
    procedure btnAlterarFornecedorClick(Sender: TObject);
    procedure btnIncluirFornecedorClick(Sender: TObject);
    procedure btnAlterarFormaPagtoClick(Sender: TObject);
    procedure dbcbbNF_TRANSPORTADORExit(Sender: TObject);
    procedure dbcbbNF_FINALIDADEExit(Sender: TObject);
    procedure dbedtNF_NFE_REFERENCIADAExit(Sender: TObject);
    procedure btnImportarDadosClick(Sender: TObject);
    procedure edtIdNfImpExit(Sender: TObject);
    procedure edtIdNfImpKeyPress(Sender: TObject; var Key: Char);
    procedure btnPesquisaNotaFiscalClick(Sender: TObject);
    procedure btnBoletoClick(Sender: TObject);
    procedure btnFecharClick(Sender: TObject);
    procedure edtCFOPImpExit(Sender: TObject);
    procedure edtCFOPImpButtonClick(Sender: TObject);
    procedure pgcNFeChange(Sender: TObject);
    procedure btnEnviarEmailCancelamentoClick(Sender: TObject);
    procedure btnEnviarEmailCCClick(Sender: TObject);
    procedure SalvarGrade1Click(Sender: TObject);
    procedure RestaurarGradeDefault1Click(Sender: TObject);
    procedure ExpandirAgrupamentos1Click(Sender: TObject);
    procedure FecharGrupos1Click(Sender: TObject);
    procedure ImprimirDadosClick(Sender: TObject);
    procedure ExportarrExcelClick(Sender: TObject);
    procedure ExportarTexto1Click(Sender: TObject);
    procedure ExportarHTMLClick(Sender: TObject);
    procedure dbcbbNF_STATUS_NFEExit(Sender: TObject);
    procedure btnAtualizaNCMClick(Sender: TObject);
    procedure cxgrdbclmnItensNFI_NCMCustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure btnIncluirIntermediadorClick(Sender: TObject);
    procedure btnAlterarIntermediadorClick(Sender: TObject);
    procedure btnIncluirLocalEmbarqueClick(Sender: TObject);
    procedure btnAlterarLocalEmbarqueClick(Sender: TObject);
    procedure edtPesquisarChaveAcessoButtonClick(Sender: TObject);
    procedure btnIncluirRegistroClick(Sender: TObject);
    procedure btnExcluirRegistroClick(Sender: TObject);
    procedure edtPesquisarChaveAcessoExit(Sender: TObject);
    procedure mniImportarCupomF111Click(Sender: TObject);
    procedure mniImportarNFCeF81Click(Sender: TObject);
    procedure mniImportarPrVenda1Click(Sender: TObject);
    procedure btnEditarChaveClick(Sender: TObject);
    procedure btnConsultarNFeClick(Sender: TObject);
    procedure btnWhatsAppClick(Sender: TObject);
    procedure dbedtNFE_CNFButtonClick(Sender: TObject);
    procedure dbedtNFE_CHAVE_ACESSOButtonClick(Sender: TObject);
    procedure dbedtNF_CLIENTEButtonClick(Sender: TObject);
    procedure dbedtNF_CLIENTEExit(Sender: TObject);
    procedure dbedtNF_CLIENTEKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbedtNF_NUMEROClick(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencaoItem();
    procedure AbrirFormularioManutencaoCheque();
    procedure AbrirFormularioManutencaoCupom(pTipo: string);
    function ValidarCampos(var mensagem: string; pSituacao: string): Boolean;
    procedure AjustarControlesTela(pSituacao: String);
    procedure CarregarDadosNatOp();
    procedure CarregarDadosCliente();
    procedure CarregarDadosFornecedor();
    procedure CarregarDadosFormaPagto();
    procedure CarregarDadosTransportador();
    procedure CarregarCaminhosNFe();
    procedure CarregarDadosNotaimportada();
    procedure CarregarDadosCFOP();

    procedure ImportarCupomfiscal();
    procedure ImportarNFCe();
    procedure ImportarPreVenda();
    procedure ConsultarNFE(pChave: Boolean = False);

    procedure BuscarNumero;


var
  public
    { Public declarations }
  end;

var
  FrmManNotaFiscalEmitida: TFrmManNotaFiscalEmitida;
  vAcaoItem, vAcaoCheque, vStatusAnt: string;
  vNotaPreenchida, vComponenteConfigurado, vStatusVerificado: Boolean;


implementation

{$R *.dfm}

uses UDMNotaFiscalEmitida, UClassNotaFiscalEmitida, UClassGlobal,
  UManNotaFiscalEmitidaItem, UClassNaturezaOperacao, UntPesquisar, UDMCliente,
  UClassCliente, UManChequeRecebido, UClassFormaPagto, pcnConversao,
  ULoadingNFe, UClassUsuario, ShellApi, UManCliente, UManFornecedor,
  UDMAuditoria, UClassAuditoria, UClassTransportador, UClassBoleto, UDMBoleto,
  UManBoletoConf, UClassPedidoVenda, UCadBoletoConf, UDMNaturezaOperacao,
  UManSelecionarCupons, UClassCFOP, UMovOrcamento, UDMFormaPagto, UManIntermediador, UManLocalEmbarqueExterior, UDMCidade, UPrincipal, UManOrcamentoSel, UDMNFe, UClassNFe, UManEmpresa;

var
  vNaturezaOperacao: TNaturezaOperacao;
  vFormaPagto: TFormaPagto;
  FrmLoadingNFe: TFrmLoadingNFe;

procedure TFrmManNotaFiscalEmitida.AbrirFormularioManutencaoCheque;
var
  vAberturaCheque: TParametro;
begin
  if (DMNotaFiscalEmitida.fdqryLISTA_CHEQUE_RECEBIDO.RecordCount = 0) and (vAcaoCheque <> 'I') then
    Exit;
  vAberturaCheque.pInteger01 := DMNotaFiscalEmitida.fdqryLISTA_CHEQUE_RECEBIDOCHR_ID.AsInteger;
  vAberturaCheque.pInteger02 := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger;
  vAberturaCheque.pString01  := 'NF.EMIT';
  vAberturaCheque.pInteger03 := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
  try
    FrmManChequeRecebido := TFrmManChequeRecebido.Create(Self, vAcaoCheque, vAberturaCheque);
    FrmManChequeRecebido.ShowModal;
  finally
    FrmManChequeRecebido.Release;
  end;
  // Abrir LISTA CHEQUES RECEBIDOS
  UClassNotaFiscalEmitida.AtualizarQueryListaCheques(ParametroAbertura);
  // Calcular Bordero
  UClassNotaFiscalEmitida.CalcularValorNotaFiscal(Acao);

  cxgrdCheques.SetFocus;
end;

procedure TFrmManNotaFiscalEmitida.AbrirFormularioManutencaoCupom(pTipo: string);
var
  vAberturaCupom: TParametro;
  registro: TBookmark;
begin
  try
    vAberturaCupom.pInteger01 := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_NOTAFISCAL.AsInteger;
    vAberturaCupom.pString01 := pTipo;
    frmManSelecionarCupons := TfrmManSelecionarCupons.Create(Self, 'A', vAberturaCupom);
    frmManSelecionarCupons.ShowModal;
  finally
    frmManSelecionarCupons.Release;
  end;
  cxgrdItensNotaFiscal.Refresh;
  AjustarControlesTela('ITENS');
  cxgrdItensNotaFiscal.SetFocus;
end;

procedure TFrmManNotaFiscalEmitida.AbrirFormularioManutencaoItem;
var
  vAberturaItem: TParametro;
  registro: TBookmark;
begin
  if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.RecordCount = 0) and (vAcaoItem <> 'I') then
    Exit;
  try
    vAberturaItem.pInteger01 := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
    vAberturaItem.pInteger02 := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_SEQUENCIA.AsInteger;
    vAberturaItem.pString01 := vNaturezaOperacao.NopCfop; // Passa CFOP como Parametro para o Item da Nota Fiscal
    FrmManNotaFiscalEmitidaItem := TFrmManNotaFiscalEmitidaItem.Create(Self, vAcaoItem, vAberturaItem);
    FrmManNotaFiscalEmitidaItem.ShowModal;
  finally
    FrmManNotaFiscalEmitidaItem.Release;
  end;
  UClassNotaFiscalEmitida.AtualizarQueryListaItens(ParametroAbertura);
 // DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.Refresh;
  if (vAcaoItem = 'I') then
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.Last;
  if (vAcaoItem <> 'V') then
    UClassNotaFiscalEmitida.CalcularValorNotaFiscal(Acao);
  cxgrdItensNotaFiscal.SetFocus;
end;

procedure TFrmManNotaFiscalEmitida.AjustarControlesTela(pSituacao: String);
var
  vPodeAlterarItens: Boolean;
begin
  // Só pode alterar Itens se não houve acerto de estoque para os produtos da nota com data maior que a da emissao dessa nota
//  vPodeAlterarItens :=  UClassNotaFiscalEmitida.VerificarAcertoEstoque(mensagem,DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger);
  vPodeAlterarItens := True;

  pnlDados.Enabled := True;

  btnAtualizaNCM.Visible := False;

  // Dados Principais
  pnlDadosPrincipais.Enabled := ((Acao = 'I') or (Acao = 'A'));

  dbedtNF_DATA_SAIDA.Enabled := ((Acao = 'I') or (Acao = 'A'));
  dbtmrNF_HORA_SAIDA.Enabled := ((Acao = 'I') or (Acao = 'A'));
  pnlDocumentoReferenciado.Enabled := ((Acao = 'I') or (Acao = 'A'));

  if not(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString = '65') then
    dbedtNF_NATUREZA_OPERACAO.Enabled := False;

  // Se estiver alteranda só pode alterar data se puder alterar itens
  if (Acao = 'A') then
    dbedtNF_DT_EMISSAO.Enabled := vPodeAlterarItens;

  // Itens
  btnIncluirItem.Enabled  := ((Acao = 'I') or (Acao = 'A'));
  btnAlterarItem.Enabled  := ((Acao = 'I') or (Acao = 'A'));
  btnExcluirItem.Enabled  := ((Acao = 'I') or (Acao = 'A'));

  // Se Empresa for Simples nacional mostra CSOSN se não mostra CST
  if (TGlobal.GetInstance.EmpCrt = 1) then
    cxgrdbtblvwItens.Columns[4].DataBinding.Field.DisplayLabel := 'CSOSN'
  else
    cxgrdbtblvwItens.Columns[4].DataBinding.Field.DisplayLabel := 'CST';

  // Financeiro
  dbedtNF_FORMA_PAGTO.Enabled := ((Acao = 'I') or (Acao = 'A'));
  dbedtNF_VALOR_RECEBIDO_DINHEIRO.Enabled := ((Acao = 'I') or (Acao = 'A'));
  btnLimparFinanceiro.Enabled := ((Acao = 'I') or (Acao = 'A'));
  btnFaturar.Enabled := ((Acao = 'I') or (Acao = 'A'));

  btnIncluirCheque.Enabled := ((Acao = 'I') or (Acao = 'A'));
  btnAlterarCheque.Enabled := ((Acao = 'I') or (Acao = 'A'));
  btnExcluirCheque.Enabled := ((Acao = 'I') or (Acao = 'A'));

  // Habilitar aba de auditoria se Usuário tiver acesso ao formulário de Movimentação de Auditoria
  tsAuditoria.TabVisible := not (TGlobal.GetInstance.HabilitarFuncoesForm('act_Mov_Auditoria').pNomeAcao <> EmptyStr);

  if (TGlobal.GetInstance.EmpnGeralFormaEmissao = 3) then
    grpStatus.Caption := 'Status de Serviço SEFAZ - SCAN'
  else
    grpStatus.Caption := 'Status de Serviço SEFAZ - '+TGlobal.GetInstance.EmpnWsUf;

  lblTipoEmissaoConf.Visible := TGlobal.GetInstance.EmpnGeralFormaEmissao <> 1;
  case TGlobal.GetInstance.EmpnGeralFormaEmissao of
    1 : lblTipoEmissaoConf.Caption := 'Tipo Emissão Configurada: NORMAL';
    2 : lblTipoEmissaoConf.Caption := 'Tipo Emissão Configurada: CONTIGÊNCIA';
    3 : lblTipoEmissaoConf.Caption := 'Tipo Emissão Configurada: SCAN';
    4 : lblTipoEmissaoConf.Caption := 'Tipo Emissão Configurada: EPEC';
    5 : lblTipoEmissaoConf.Caption := 'Tipo Emissão Configurada: FS_DA';
    6 : lblTipoEmissaoConf.Caption := 'Tipo Emissão Configurada: SVC-AN';
  end;

  if (pSituacao = 'SHOW') then
  begin
    vNotaPreenchida := False;
    vComponenteConfigurado := False;
    vStatusVerificado := False;
    CarregarDadosNatOp;
    CarregarDadosCliente;
    CarregarDadosFornecedor;

    if (Acao <> 'A') then
      CarregarDadosFormaPagto;

    pgcManutencao.ActivePage := tsDadosPrincipais;

    if not(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString = '65') then
      dbedtNF_NATUREZA_OPERACAO.Enabled := (Acao = 'I')
    else
      dbedtNF_NATUREZA_OPERACAO.Enabled := ((Acao = 'I') or (Acao = 'A'));

    dbcbbNF_MODELO.Enabled :=False;
    dbedtNF_SERIE.Enabled :=False;
    dbedtNF_NUMERO.Enabled :=False;
    grpSaida.Enabled := (Acao = 'A');

    if Assigned(vNaturezaOperacao) then
    begin
      if (vNaturezaOperacao.NopDestinatarioRemetente = 'C') then
        pgcDestinatario.ActivePage := tsCliente
      else
      if (vNaturezaOperacao.NopDestinatarioRemetente = 'F') then
        pgcDestinatario.ActivePage := tsFornecedor;
    end;
    dbedtNF_CLIENTE.Enabled := ((Acao = 'I') or (Acao = 'A')) and (not (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_PEDIDO_VENDA.AsInteger > 0));
    grpFornecedor.Enabled := (Acao = 'A');
    grpVolume.Enabled := (Acao = 'A');
    grpFrete.Enabled := (Acao = 'A');
    grpObservacao.Enabled := (Acao = 'A');
    btnLancarItens.Enabled := (Acao <> 'I');
    tsOutrasInformacoes.TabVisible := not (Acao <> 'I');
    tsItens.TabVisible := not ((Acao <> 'I') and (Acao <> 'A'));
    tsFinanceiro.TabVisible := not ((Acao <> 'I') and (Acao <> 'A') and (vNaturezaOperacao.NopGeraFinanceiro = 'S'));
    tsNFE.TabVisible := not ((Acao <> 'I') and (Acao <> 'A'));
    btnLancarFinanceiro.Visible := (Acao <> 'I') and (vNaturezaOperacao.NopGeraFinanceiro = 'S');
    tsItens.TabVisible := not ((Acao <> 'I') and (Acao <> 'A'));
    btnConfirmar.Enabled := (Acao <> 'I');

    if (Acao = 'I') then
      dbedtNF_NATUREZA_OPERACAO.SetFocus
    else
    if (Acao = 'A') then
      dbedtNF_DATA_SAIDA.SetFocus
    else
    if (Acao = 'NFE') then
    begin
      AjustarControlesTela('NFE');
      //tsNFE.TabVisible := False;
      if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') then
      begin
        pgcManutencao.ActivePage := tsNFE;
        pgcNFe.ActivePage := tsEmissaoNFe;
      end
      else
      begin
        Self.Caption := 'Manutenção de NFC-e';
        pnlNFeCabecalho.Caption := 'NFC-e - Nota Fiscal de Consumidor Eletrônica';
        tsNFE.Caption := 'NFC-e';
        lblStatusNFe.Caption := 'Status NFC-e';

        tsDadosPrincipais.TabVisible := True;
        tsOutrasInformacoes.TabVisible := True;
        tsItens.TabVisible := True;
        tsFinanceiro.TabVisible := True;

        btnBoleto.Visible := False;

        if ((DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString = 'T') or
           (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString = 'E'))
        then
        begin
          pgcManutencao.ActivePage := tsNFE;
          pgcNFe.ActivePage := tsCancelarNFe;

          tsEmissaoNFe.TabVisible := True;
          tsCartaCorrecaoNFe.TabVisible := True;
        end
        else
        begin
          pgcManutencao.ActivePage := tsNFE;
          pgcNFe.ActivePage := tsEmissaoNFe;

          tsEmissaoNFe.TabVisible := True;
          tsCartaCorrecaoNFe.TabVisible := True;
        end;
      end;
    end;
  end
  else
  if (pSituacao = 'NAT.OP') then
  begin
    if (vNaturezaOperacao.NopDestinatarioRemetente = 'C') then
      pgcDestinatario.ActivePage := tsCliente
    else
    if (vNaturezaOperacao.NopDestinatarioRemetente = 'F') then
      pgcDestinatario.ActivePage := tsFornecedor;

    if not(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString = '65') then
      dbedtNF_NATUREZA_OPERACAO.Enabled := False;

    dbcbbNF_MODELO.Enabled   := True;
    dbedtNF_SERIE.Enabled    := True;
    dbedtNF_NUMERO.Enabled   := True;
    btnLancarItens.Enabled   := True;
    grpSaida.Enabled         := True;
    grpCliente.Enabled       := True;
    grpFornecedor.Enabled    := True;
    grpVolume.Enabled        := True;
    grpFrete.Enabled         := True;
    grpObservacao.Enabled    := True;
    dbedtNF_XPED.SetFocus;
    // Outras informações
    tsOutrasInformacoes.TabVisible := False;
//    CarregarDadosDocReferenciado;
    pnlDocumentoReferenciado.Enabled := (Acao = 'I') or (Acao = 'A');
  end
  else
  if (pSituacao = 'ITENS') then
  begin
    tsItens.TabVisible := False;
    pgcManutencao.ActivePage := tsItens;
    btnIncluirItem.Enabled := ((Acao = 'I') or (Acao = 'A')) and vPodeAlterarItens;
    btnAlterarItem.Enabled := ((Acao = 'I') or (Acao = 'A'));
    btnExcluirItem.Enabled := ((Acao = 'I') or (Acao = 'A')) and vPodeAlterarItens;
    cxgrdItensNotaFiscal.SetFocus;
    btnLancarFinanceiro.Visible := (vNaturezaOperacao.NopGeraFinanceiro = 'S') and not(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_FINALIDADE.AsInteger in [2, 3]);
    btnConfirmar.Enabled := True;
  end
  else
  if (pSituacao = 'FINANCEIRO') then
  begin
    pgcManutencao.ActivePage := tsFinanceiro;
    tsFinanceiro.TabVisible := False;
    CarregarDadosFormaPagto;
    dbedtNF_VALOR_RECEBIDO_DINHEIRO.Enabled := False;
    //dbedtNF_VALOR_RECEBIDO_CARTAO.Enabled := False;
    btnIncluirCheque.Enabled := False;
    btnAlterarCheque.Enabled := False;
    btnExcluirCheque.Enabled := False;
    btnFaturar.Enabled := (DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.RecordCount = 0);
    dbedtNF_FORMA_PAGTO.Enabled := (DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.RecordCount = 0);
    btnFaturar.Enabled := dbedtNF_FORMA_PAGTO.Enabled;
    if (dbedtNF_FORMA_PAGTO.Enabled) then
      dbedtNF_FORMA_PAGTO.SetFocus
    else
      cxgrdRecebimentos.SetFocus;

    pnlDadosPrincipais.Enabled := False;
    btnLancarItens.Enabled := False;
    btnIncluirItem.Enabled := False;
    btnAlterarItem.Enabled := False;
    btnExcluirItem.Enabled := False;
  end
  else
  if (pSituacao = 'FORMA.PAGTO') then
  begin
    pgcManutencao.ActivePage := tsFinanceiro;
    grpAVista.Enabled := (vFormaPagto.FpgEntrada = 'S');
    dbedtNF_VALOR_RECEBIDO_DINHEIRO.Enabled := (vFormaPagto.FpgEntrada = 'S');
    //dbedtNF_VALOR_RECEBIDO_CARTAO.Enabled := (vFormaPagto.FpgEntrada = 'S');
    btnVisualizarCheque.Enabled := (vFormaPagto.FpgEntrada = 'S');
    btnIncluirCheque.Enabled := (vFormaPagto.FpgEntrada = 'S');
    btnAlterarCheque.Enabled := (vFormaPagto.FpgEntrada = 'S');
    btnExcluirCheque.Enabled := (vFormaPagto.FpgEntrada = 'S');
    dbedtNF_FORMA_PAGTO.Enabled := False;
    if (vFormaPagto.FpgEntrada = 'S') and (grpAVista.Enabled)then
       dbedtNF_VALOR_RECEBIDO_DINHEIRO.SetFocus
    else
    if (btnFaturar.Enabled) then
      btnFaturar.SetFocus;

    pnlDadosPrincipais.Enabled := False;
    btnLancarItens.Enabled := False;
    btnIncluirItem.Enabled := False;
    btnAlterarItem.Enabled := False;
    btnExcluirItem.Enabled := False;
  end
  else
  if (pSituacao = 'NFE') then
  begin
    btnCancelar.Visible := False;

    btnConfirmar.Visible := False;

    btnFechar.Visible := True;

    btnWhatsApp.Visible := ((DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString = 'T') or
                           (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString = 'E') and
                           (pgcManutencao.ActivePage = tsNFE));

    btnWhatsApp.Left := 0;


    Self.Caption := 'Nota Fiscal Emitida - Comandos NF-e';
    try
      if ((Acao = 'NFE') and not(vStatusVerificado)) then
        btnStatusClick(self);
      if ((Acao = 'NFE') and not(vComponenteConfigurado)) then
      begin
        if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') then
          vComponenteConfigurado := UClassNotaFiscalEmitida.ConfigurarComponenteNFE
        else
          vComponenteConfigurado := UClassNotaFiscalEmitida.ConfigurarComponenteNFE('NFCE');
      end;
    except
      on E : Exception do
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message +#13+'Controles não serão habilitados.', nil), mtInformation, [mbOK], 0);
      end;
    end;
    // Inativar controles das outras abas
    pnlDadosPrincipais.Enabled := False;
    btnLancarItens.Enabled := False;
    btnIncluirItem.Enabled := False;
    btnAlterarItem.Enabled := False;
    btnExcluirItem.Enabled := False;

    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') then
      btnBoleto.Enabled := (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_PEDIDO_VENDA.AsInteger > 0) and (vNaturezaOperacao.NopGeraFinanceiro = 'S')
                       and ((DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString = 'T') or (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString = 'E'));

    dbedtNF_FORMA_PAGTO.Enabled             := False;
    dbedtNF_VALOR_RECEBIDO_DINHEIRO.Enabled := False;
    //dbedtNF_VALOR_RECEBIDO_CARTAO.Enabled   := False;
    btnLimparFinanceiro.Enabled             := False;
    btnFaturar.Enabled                      := False;

    btnIncluirCheque.Enabled := False;
    btnAlterarCheque.Enabled := False;
    btnExcluirCheque.Enabled := False;

    btnLimparFinanceiro.Enabled := False;
    btnFaturar.Enabled          := False;

//   dbcbbNF_STATUS_NFE.Enabled := ((DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString = 'D') and
//                                  (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65'));

    // Ativat Inativar Controles NF-e
    dbcbbNFE_FORMA_EMISSAO.Enabled := ((Acao = 'NFE') and
                                      (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString <> 'P') and
                                      (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString <> 'T') and
                                      (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString <> 'E'));

    pnlControlesEmissaoNFe.Enabled := (Acao = 'NFE') and (vComponenteConfigurado);
    pnlControlesConsultarNFe.Enabled :=  (Acao = 'NFE') and (vComponenteConfigurado);
    pnlControlesCancelarNFe.Enabled := (Acao = 'NFE') and (vComponenteConfigurado);

    // Emissão NF-e
    btnGerar.Enabled       := (Acao = 'NFE') and (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString = 'D') and (vComponenteConfigurado);
    btnValidar.Enabled     := (Acao = 'NFE') and (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString = 'A') and (vComponenteConfigurado);
    btnAssinar.Enabled     := (Acao = 'NFE') and (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString = 'G') and (vComponenteConfigurado);
    btnTransmitir.Enabled  := (Acao = 'NFE') and ((DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString = 'V') or (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString = 'P')) and (vComponenteConfigurado);
    btnEnviarEmail.Enabled := (Acao = 'NFE') and ((DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString = 'T') or (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString = 'E')) and (vComponenteConfigurado);

    // Painel de Consulta
    btnAtualizaDados.Enabled := False;
    // Painel de Cancelamento de NF-e
    btnCancelarNFe.Enabled := ((DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString = 'T') or (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString = 'E')) and (vComponenteConfigurado);
    mmoMotivoCancelamento.Properties.ReadOnly := not (btnCancelarNFe.Enabled);
    btnImprimirCancelamento.Enabled := (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_XML_CANC.AsString <> EmptyStr);

    // Painel CC-e Carta correção
    btnEmitirCCe.Enabled := ((DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString = 'T') or (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString = 'E')) and (vComponenteConfigurado);
    mmoCorrecao.Properties.ReadOnly := not (btnEmitirCCe.Enabled);
    btnImprimirCCe.Enabled := (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_XML_CCE.AsString <> EmptyStr);

    CarregarCaminhosNFe;
  end
  else
  if (pSituacao = 'DOC.REF') then
  begin
    // Só aparece campos de Documento refereniado se inalidade for Complementar ou Retorno Devolução
    pnlReferenciado.Visible := (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_FINALIDADE.AsInteger in [2, 4]);
    edtIdNfImp.Text := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NOTA_FISCAL_IMPORTADA.AsString;
    CarregarDadosNotaimportada;
  end;
end;

procedure TFrmManNotaFiscalEmitida.btnLimparFinanceiroClick(Sender: TObject);
begin
  inherited;
//  try
//    if (MessageDlg('Deseja Limpar o Finaceiro da Nota Fiscal para gerá-lo novamente?', mtConfirmation, mbYesNo, 0) = mrNo) then
//        Exit;
//    UClassNotaFiscalEmitida.ExcluiFinanceiro;
//    ParametroAbertura.pInteger02 := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
//    //UClassNotaFiscalEmitida.AtualizarQueryListaRecebimentos(ParametroAbertura);
//    UClassNotaFiscalEmitida.AbrirQueryListaRecebimentos(ParametroAbertura);
//    UClassNotaFiscalEmitida.CalcularValorNotaFiscal(Acao);
//    AjustarControlesTela('FINANCEIRO');
//  except
//    on E : Exception do
//    begin
//      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL), mtWarning, [mbOK], 0);
//    end;
//  end;

  try
    if (MessageDlg('Deseja Limpar o Finaceiro da Nota Fiscal para gerá-lo novamente?', mtConfirmation, mbYesNo, 0) = mrNo) then
        Exit;

    UClassNotaFiscalEmitida.ExcluiFinanceiro;

    // Abrir Query Lista Recebimentos
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_PEDIDO_VENDA.AsInteger > 0) then
    begin
      ParametroAbertura.pString01 := 'VENDA';
      ParametroAbertura.pInteger02 := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_PEDIDO_VENDA.AsInteger;
    end
    else
    begin
      ParametroAbertura.pString01 := 'NF.EMIT';
      ParametroAbertura.pInteger02 := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
    end;

    UClassNotaFiscalEmitida.AtualizarQueryListaRecebimentos(ParametroAbertura);
    UClassNotaFiscalEmitida.CalcularValorNotaFiscal(Acao);
    AjustarControlesTela('FINANCEIRO');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL), mtWarning, [mbOK], 0);
    end;
  end;

end;

procedure TFrmManNotaFiscalEmitida.btnImportarDadosClick(Sender: TObject);
begin
  inherited;
  try
    if  not(StrToIntDef(edtIdNfImp.Text, 0) > 0) then
      raise Exception.Create('Para importar dados é necessário informar Código da Nota Fiscal Emitida a ser importada!');

    if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.RecordCount > 0)
      and (MessageDlg('Essa Nota fiscal já possui itens. Deseja continuar?', mtConfirmation, mbYesNo, 0) <> mrYes)
    then
      Exit;

    // Se estiver importando da Nota fiscal Emitida cbbTipoDocumento.itemindex = 0;
    UClassNotaFiscalEmitida.ImportarDadosNotaFiscalEmitida(StrToInt(edtIdNfImp.Text), edtCFOPImp.Text);
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NOTA_FISCAL_IMPORTADA.AsInteger := StrToInt(edtIdNfImp.Text);
    UClassNotaFiscalEmitida.AtualizarQueryListaItens(ParametroAbertura);
    CarregarDadosCliente;
    CarregarDadosFornecedor;
    UClassNotaFiscalEmitida.CalcularValorNotaFiscal(Acao);
    MessageDlg('Dados importados com Sucesso!', mtInformation, [mbOK], 0);
    pgcManutencao.ActivePage := tsDadosPrincipais;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitida.btnAlterarChequeClick(Sender: TObject);
begin
  inherited;
  vAcaoCheque := 'A';
  AbrirFormularioManutencaoCheque();
end;

procedure TFrmManNotaFiscalEmitida.btnAlterarTransportadorClick(Sender: TObject);
var
  vAberturaMarca: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (not (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_TRANSPORTADOR.AsInteger > 0))then
      Exit;
    vAberturaMarca.pInteger01 := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_TRANSPORTADOR.AsInteger;
    try
      frmManTransportador := TfrmManTransportador.Create(Self, 'A', vAberturaMarca);
      frmManTransportador.ShowModal;
    finally
      frmManTransportador.Release;
    end;
    DMTransportador.fdqryPESQUISA_TRANSPORTADOR.Refresh;
  finally
    dbcbbNF_TRANSPORTADOR.SetFocus;
  end;
end;

procedure TFrmManNotaFiscalEmitida.btnAlterarIntermediadorClick(Sender: TObject);
var
  vAberturaMarca: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (not (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_INTERMEDIADOR.AsInteger > 0))then
      Exit;
    vAberturaMarca.pInteger01 := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_INTERMEDIADOR.AsInteger;
    try
      frmManIntermediador := TfrmManIntermediador.Create(Self, 'A', vAberturaMarca);
      frmManIntermediador.ShowModal;
    finally
      frmManIntermediador.Release;
    end;
    DMNotaFiscalEmitida.fdqryLISTA_INTERMEDIADOR.Refresh;
  finally
    dbcbbNF_INTERMEDIADOR.SetFocus;
  end;
end;

procedure TFrmManNotaFiscalEmitida.btnAlterarItemClick(Sender: TObject);
begin
  inherited;
  vAcaoItem := 'A';
  AbrirFormularioManutencaoItem;
end;

procedure TFrmManNotaFiscalEmitida.btnAlterarLocalEmbarqueClick(Sender: TObject);
var
  vAberturaEmb: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (not (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_LOCAL_EMBARQUE.AsInteger > 0))then
      Exit;
    vAberturaEmb.pInteger01 := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_LOCAL_EMBARQUE.AsInteger;
    try
      frmManLocalEmbarqueExterior := TfrmManLocalEmbarqueExterior.Create(Self, 'A', vAberturaEmb);
      frmManLocalEmbarqueExterior.ShowModal;
    finally
      frmManLocalEmbarqueExterior.Release;
    end;
    DMNotaFiscalEmitida.fdqryLISTA_LOCAL_EMBARQUE.Refresh;
  finally
    dbcbbNF_LOCAL_EMBARQUE.SetFocus;
  end;
end;

procedure TFrmManNotaFiscalEmitida.btnAssinarClick(Sender: TObject);
begin
  inherited;
  try
    // Verificar se Conponente esta Configurado
    if not(vComponenteConfigurado) then
    begin
      if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') then
        vComponenteConfigurado := UClassNotaFiscalEmitida.ConfigurarComponenteNFE
      else
        vComponenteConfigurado := UClassNotaFiscalEmitida.ConfigurarComponenteNFE('NFCE');
    end;

    // Verificar se Nota Foi Preenchida
    if not(vNotaPreenchida) then
    begin
      btnGerarClick(Sender);
      Exit;
    end;

    // Preencher NF-e
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') then
    begin
      if (FrmLoadingNFe = nil) then
        FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'Assinando NF-e', 'A')
      else
        FrmLoadingNFe.mmoResposta.Lines.Add('Assinando NF-e');
    end
    else
    begin
      if (FrmLoadingNFe = nil) then
        FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'Assinando NFC-e', 'A')
      else
        FrmLoadingNFe.mmoResposta.Lines.Add('Assinando NFC-e');
    end;

    try
      // Validando NF-e
      UClassNotaFiscalEmitida.AssinarNotaFiscal();
    finally
      if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') then
        AjustarControlesTela('NFE');
    end;
    btnValidarClick(Sender);
  except
    on E: Exception do
    begin
      if not(FrmLoadingNFe = nil) then
        FrmLoadingNFe.Close;
      FreeAndNil(FrmLoadingNFe);
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitida.btnAtualizaDadosClick(Sender: TObject);
begin
  inherited;
  try
    // Verificar se Conponente esta Configurado
    if not (vComponenteConfigurado) then
      vComponenteConfigurado := UClassNFe.ConfigurarComponente(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString);

    // Tela de Aguarde
    FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'ATUALIZANDO SITUAÇÃO DA NF-e', 'P');
    try
      // Consultar Situação na SEFAZ NF-e
      TNotaFiscalEmitida.AtualizarDadosNFeNovo();
    finally
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFE.Refresh;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL.Refresh;
      FrmLoadingNFe.Close;
      FreeAndNil(FrmLoadingNFe);
      AjustarControlesTela('NFE');
    end;
    MessageDlg('NOTA ATUALIZADA COM SUCESSO !!!', mtInformation, [mbOK], 0);
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitida.btnAtualizaNCMClick(Sender: TObject);
begin
  inherited;
  if (UClassNotaFiscalEmitida.AtualizarNCM) then
  begin
    btnAtualizaNCM.Visible := False;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.Refresh;
    MessageDlg('Dados Fiscais atualizados com sucesso', mtInformation, [mbOK], 0);
  end;
end;

procedure TFrmManNotaFiscalEmitida.btnBoletoClick(Sender: TObject);
var
  vStatusNF: string;
  vAberturaPedido: TParametro;
  vBoletoConf: Integer;
begin
  inherited;
  try
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString <> 'T') and (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString <> 'E') then
      raise Exception.Create('Não é possível gerar Boleto de Venda vinculada a Nota fiscal que não foi Transmitida.');
    // Boletos
    vBoletoConf := UClassBoleto.RetornarConfiguracaoPadrao();
    if (vBoletoConf = 0) then
    begin
      if (MessageDlg('Configuração padrão de boletos não informada, deseja configura-lo?', mtConfirmation, mbYesNo, 0) = mrYes) then
      begin
        Application.CreateForm(TFrmCadBoletoConf, FrmCadBoletoConf);
        try
          FrmCadBoletoConf.ShowModal;
        finally
          FreeAndNil(FrmCadBoletoConf);
        end;
      end
      else
        Exit;
    end;
    try
      // abrir Query Pedido e Recebimntos
      vAberturaPedido.pInteger01 := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_PEDIDO_VENDA.AsInteger;
      UClassPedidoVenda.AbrirQuery(vAberturaPedido);
      UClassPedidoVenda.GerarBoletos(vBoletoConf);
      // Fechar Query Pedido e Recebimentos
      UClassPedidoVenda.FinalizarCadastro('CON', '');
    except
      on E: Exception do
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
      end;
    end;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitida.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') and (MessageDlg('Deseja cancelar Inclusão da Nota Fiscal?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassNotaFiscalEmitida.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitida.btnCancelarNFeClick(Sender: TObject);
begin
  inherited;
  try
    try
      // Verificar se Conponente esta Configurado
      if not(vComponenteConfigurado) then
      begin
        if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') then
          vComponenteConfigurado := UClassNotaFiscalEmitida.ConfigurarComponenteNFE
        else
          vComponenteConfigurado := UClassNotaFiscalEmitida.ConfigurarComponenteNFE('NFCE');
      end;

      // Validar Motivo do cancelamento
      if (mmoMotivoCancelamento.Text = EmptyStr)
       or (Length(mmoMotivoCancelamento.Text) < 15)
      then
      begin
        mmoMotivoCancelamento.SetFocus;
        raise Exception.Create('É necessário informar o motivo do cancelamento com mínimo de 15 e máximo de 255 caracteres');
      end;

      //Tela de Aguarde
      if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') then
      begin
        if (FrmLoadingNFe = nil) then
          FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'Cancelando NF-e', 'C')
        else
          FrmLoadingNFe.mmoResposta.Lines.Add('Cancelando NF-e');
      end
      else
      begin
        if (FrmLoadingNFe = nil) then
          FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'Cancelando NFC-e', 'P')
        else
          FrmLoadingNFe.mmoResposta.Lines.Add('Cancelando NFC-e');
      end;

      try
        // Cancelar NF-E passando XML e Motivo do Cancelamento
        UClassNotaFiscalEmitida.CancelarNFe(mmoMotivoCancelamento.Text);
      finally
        FrmLoadingNFe.Close;
        FreeAndNil(FrmLoadingNFe);
      end;
      MessageDlg('NOTA CANCELADA COM SUCESSO !!!', mtInformation, [mbOk], 0);
    except
      on E: Exception do
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFE), mtWarning, [mbOk], 0);
      end;
    end;
  finally
    DMNotaFiscalEmitida.ACBrNFeNota.EventoNFe.Evento.Clear;
    DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Clear;
    AjustarControlesTela('NFE');
  end;
end;

procedure TFrmManNotaFiscalEmitida.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem, 'GRAVAR')))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir a Nota Fiscal?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    if ((Acao = 'I')and (MessageDlg('Tem certeza que deseja gravar a Nota Fiscal?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    if ((Acao = 'I') or (Acao = 'A')) then
    begin
      if ((DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString <> 'T') and
         (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString <> 'E') and
         (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString <> 'C'))
      then
      begin
        if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString = '65') then
        begin
          if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_FORMA_EMISSAO.AsString <> '9') then
          begin
//            if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_DATA_SAIDA.AsDateTime <> getDate) then
//              DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_DATA_SAIDA.AsDateTime := getDate;
//
//            if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_DT_EMISSAO.AsDateTime <> getDate) then
//              DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_DT_EMISSAO.AsDateTime := getDate;
//
//            if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_HORA_SAIDA.AsDateTime <> GetTime) then
//              DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_HORA_SAIDA.AsDateTime := GetTime;
          end;
        end;
      end;
    end;

    UClassNotaFiscalEmitida.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitida.btnConfNFeClick(Sender: TObject);
var
  vAberturaEmpresa: TParametro;
begin
  inherited;
  vAberturaEmpresa.pInteger01 := TGlobal.GetInstance.EmpId;
  try
    FrmManEmpresa := TFrmManEmpresa.Create(Self, 'A', vAberturaEmpresa);
    FrmManEmpresa.ShowModal;
  finally
    FrmManEmpresa.Release;
  end;
  vComponenteConfigurado := False;
  AjustarControlesTela('NFE');
end;

procedure TFrmManNotaFiscalEmitida.btnConsultarNFeClick(Sender: TObject);
begin
   ConsultarNFe;
 end;

procedure TFrmManNotaFiscalEmitida.btnEditarChaveClick(Sender: TObject);
var
  vChave: String;
begin
  vChave := '';
  if not(InputQuery('Digite a nova chave', 'Chave da NF-e:', vChave)) then
    exit;

  vChave := StringReplace(vChave, ' ', '', [rfReplaceAll]);

  if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL.State in [dsEdit, dsInsert]) then
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CHAVE_ACESSO.AsString := vChave;
end;

procedure TFrmManNotaFiscalEmitida.btnEmitirCCeClick(Sender: TObject);
begin
  inherited;
  try
    try
      // Verificar se Conponente esta Configurado
      if not(vComponenteConfigurado) then
        vComponenteConfigurado := UClassNotaFiscalEmitida.ConfigurarComponenteNFE;
      // Validar Motivo do cancelamento
      if (mmoCorrecao.Text = EmptyStr)
       or (Length(mmoCorrecao.Text) < 15)
      then
      begin
        mmoCorrecao.SetFocus;
        raise Exception.Create('É necessário informar o motivo do cancelamento com mínimo de 15 e máximo de 255 caracteres');
      end;

      //Tela de Aguarde
      if (FrmLoadingNFe = nil) then
        FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'Enviando carta de correção CC-e', 'E')
      else
        FrmLoadingNFe.mmoResposta.Lines.Add('Enviando carta de correção CC-e');

      try
        // Cancelar NF-E passando XML e Motivo do Cancelamento
        UClassNotaFiscalEmitida.TransmitirCartaCorrecao(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CHAVE_ACESSO.AsString, mmoCorrecao.Text);
      finally
        FrmLoadingNFe.Close;
        FreeAndNil(FrmLoadingNFe);
      end;
      MessageDlg('CARTA DE CORREÇÃO ENVIADA COM SUCESSO !!!', mtInformation, [mbOk], 0);
      // Imprimindo CCE
      UClassNotaFiscalEmitida.ImprimiEvento(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_XML_CCE.AsString);
    except
      on E: Exception do
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFE), mtWarning, [mbOk], 0);
      end;
    end;
  finally
    DMNotaFiscalEmitida.ACBrNFeNota.EventoNFe.Evento.Clear;
    DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Clear;
    AjustarControlesTela('NFE');
  end;
end;

procedure TFrmManNotaFiscalEmitida.btnEnviarEmailCancelamentoClick(
  Sender: TObject);
begin
  inherited;
  try
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_XML_CANC.AsString = EmptyStr) then
    begin
      raise Exception.Create('NF-e não possui XML de Cancelamento vinculado');
    end;
    UClassNotaFiscalEmitida.EnviarEmailEvento('Cancelamento', DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_XML_CANC.AsString);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitida.btnEnviarEmailCCClick(Sender: TObject);
begin
  inherited;
  try
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_XML_CCE.AsString = EmptyStr) then
    begin
      raise Exception.Create('NF-e não possui XML de Carta de Correção vinculado');
    end;
    UClassNotaFiscalEmitida.EnviarEmailEvento('Carta Correção', DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_XML_CCE.AsString);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitida.btnEnviarEmailClick(Sender: TObject);
var
  vDestinatario: string;
  objCliente: TCliente;
  objFornecedor: TFornecedor;
begin
  inherited;
  try
    // Verificar se Conponente esta Configurado
    if not(vComponenteConfigurado) then
    begin
      if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') then
        vComponenteConfigurado := UClassNotaFiscalEmitida.ConfigurarComponenteNFE
      else
        vComponenteConfigurado := UClassNotaFiscalEmitida.ConfigurarComponenteNFE('NFCE');
    end;

    // Se NatOp da NFe for destinada à cliente
    if (UClassNaturezaOperacao.RetornarDadosNatOp(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger).NopDestinatarioRemetente = 'C') then
    begin
      objCliente := UClassCliente.RetornarDadosCliente(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger,
                                                       '',
                                                       DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString);
      try
        if (objCliente.CliEmail = EmptyStr) then
        begin
          Self.SetFocus;
          if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') then
            raise Exception.Create('Cliente não possui email para envio da Nota Fiscal')
          else
            Exit;
        end;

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
        Self.SetFocus;
        if (objFornecedor.ForEmail = EmptyStr) then
          raise Exception.Create('Fornecedor não possui email para envio da Nota Fiscal');
        vDestinatario := objFornecedor.ForEmail;
      finally
        FreeAndNil(objFornecedor);
      end;
    end;

    // Preencher NF-e
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') then
      FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'Enviando NF-e por e-mail', 'E')
    else
      FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'Enviando NFC-e por e-mail', 'E');

    try
      // Validando NF-e
      UClassNotaFiscalEmitida.EnviarEmailNFe(vDestinatario);

    finally
      if not(FrmLoadingNFe = nil) then
        FrmLoadingNFe.Close;
      FreeAndNil(FrmLoadingNFe);
      if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') then
        AjustarControlesTela('NFE');
    end;
    Self.SetFocus;
    MessageDlg('E-mail enviado com sucesso!!!', mtInformation, [mbOk], 0);
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitida.btnExcluirChequeClick(Sender: TObject);
begin
  inherited;
  vAcaoCheque := 'E';
  AbrirFormularioManutencaoCheque();
end;

procedure TFrmManNotaFiscalEmitida.btnExcluirItemClick(Sender: TObject);
begin
  inherited;
  vAcaoItem := 'E';
  AbrirFormularioManutencaoItem;
end;

procedure TFrmManNotaFiscalEmitida.btnExcluirRegistroClick(Sender: TObject);
begin
  inherited;
  try
    if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_REF.RecordCount = 0) then
      Exit;

    if (MessageDlg('Deseja realmente excluir a NF-e/NFC-e referenciada?', mtConfirmation, mbYesNo, 0) = mrNo) then
      Exit;

    //incluo as chaves de acesso referenciada
    UClassNotaFiscalEmitida.ExcluirNotaReferenciada(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_REFNFR_NOTA_FISCAL.AsInteger,
                                                    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_REFNFR_CHAVE_ACESSO.AsString);
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_REF.Refresh;
    edtPesquisarChaveAcesso.Clear;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitida.btnFaturarClick(Sender: TObject);
begin
  inherited;
  try
    if not (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_FORMA_PAGTO.AsInteger > 0) then
    begin
      raise Exception.Create('Forma de Pagamento não informada. VERIFIQUE!');
    end;
    // Se Valor á Receber à Vista Menor que Valor Recebido
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_RECEBER_AVISTA.AsFloat >
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_TOTAL_RECEBIDO.AsFloat)
    then
    begin
      dbedtNF_VALOR_RECEBIDO_DINHEIRO.SetFocus;
      raise Exception.Create('Valor Recebido não pode ser menor que Valor a Receber à Vista. VERIFIQUE!');
    end;

    // Se Forma de Pagto com Entrada e Valor Recebido igual a Zero
   //  if ((vFormaPagto.FpgEntrada = 'S')and (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL_RECEBIDO.AsFloat <= 0)) then
    if ((vFormaPagto.FpgEntrada = 'S')and (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_RECEBIDO_DINHEIRO.AsFloat <= 0)) then
    begin
      dbedtNF_VALOR_RECEBIDO_DINHEIRO.SetFocus;
      raise Exception.Create('Forma de Pagamento  com entrada, é nesessário informar o Valor Recebido. VERIFIQUE!');
    end;

    // Se Forma de Pagto com Entrada e apenas 1 parcela e Valor Recebido menor que Valor Total a Receber
    if ((vFormaPagto.FpgEntrada = 'S') and (vFormaPagto.FpgNrParcelas <= 1) and
       (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL_RECEBIDO.AsFloat <> DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsFloat)) then
    begin
      dbedtNF_VALOR_RECEBIDO_DINHEIRO.SetFocus;
      raise Exception.Create('Forma de Pagamento à Vista, é necessário que o Total Recebido seja igual ao Total da Nota. VERIFIQUE!');
    end;

    if (((Acao = 'I') or (Acao = 'A')) and (MessageDlg('Deseja Gerar Financeiro da Nota Fiscal?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassNotaFiscalEmitida.GerarFinanceiro();
    ParametroAbertura.pString01 := 'NF.EMIT';
    ParametroAbertura.pInteger02 := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
    //UClassNotaFiscalEmitida.AtualizarQueryListaRecebimentos(ParametroAbertura);
    UClassNotaFiscalEmitida.AbrirQueryListaRecebimentos(ParametroAbertura);
    UClassNotaFiscalEmitida.CalcularValorNotaFiscal(Acao);
    AjustarControlesTela('FINANCEIRO');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitida.btnFecharClick(Sender: TObject);
begin
  UClassNotaFiscalEmitida.TratarNFeDenegada();
  inherited;
end;

procedure TFrmManNotaFiscalEmitida.btnGerarClick(Sender: TObject);
begin
  inherited;
  DMNotaFiscalEmitida.vRetornoLog := EmptyStr;
  try
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') then
    begin
      // Se Tipo de Emissão
      if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_FORMA_EMISSAO.AsInteger <> TGlobal.GetInstance.EmpnGeralFormaEmissao) then
      begin
        raise Exception.Create('TIPO DE EMISSÃO da Nota Fiscal é diferente da informada nas configurações da Empresa.' +sLineBreak+
                               'Para Gerar NF-e altere o TIPO DE EMISSÃO na Nota Fiscal ou nas configurações da Empresa');
      end;

      // Verificar se Conponente esta Configurado
      if not(vComponenteConfigurado) then
        vComponenteConfigurado := UClassNotaFiscalEmitida.ConfigurarComponenteNFE;

      //Tela de Aguarde
      if (FrmLoadingNFe = nil) then
        FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'Gerando NF-e', 'G')
      else
        FrmLoadingNFe.mmoResposta.Lines.Add('Gerando NF-e');
    end
    else
    begin
      // Verificar se Conponente esta Configurado
      if not(vComponenteConfigurado) then
        vComponenteConfigurado := UClassNotaFiscalEmitida.ConfigurarComponenteNFE('NFCE');

      //Tela de Aguarde
      if (FrmLoadingNFe = nil) then
        FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'Gerando NFC-e', 'G')
      else
        FrmLoadingNFe.mmoResposta.Lines.Add('Gerando NFC-e');
    end;

    try
      //Preencho o número da nota se não existir
      if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NUMERO.AsString = EmptyStr) then
      begin
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NUMERO.AsInteger := UClassNotaFiscalEmitida.RetornaProximoNumeroNF(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString,
                                                                                                                     DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_SERIE.AsInteger,
                                                                                                                     DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger);

        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CNF.AsInteger := GerarCodigoDFe(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NUMERO.AsInteger);
      end;

      // Preencher NF-e
      vNotaPreenchida := UClassNotaFiscalEmitida.PreencherDadosNFe();

      if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') then
        Sleep(2000);

      // Gerar NF-e
      UClassNotaFiscalEmitida.GerarNotaFiscal();
    finally
      if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') then
        AjustarControlesTela('NFE');
    end;

    btnAssinarClick(Sender);
  except
    on E: Exception do
    begin
      if not(FrmLoadingNFe = nil) then
        FrmLoadingNFe.Close;
      FreeAndNil(FrmLoadingNFe);
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitida.btnLancarFinanceiroClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem, 'FINANCEIRO')))   then
      raise Exception.Create(mensagem);
    AjustarControlesTela('FINANCEIRO');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitida.btnImprimirCancelamentoClick(
  Sender: TObject);
begin
  inherited;
  try
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_XML_CANC.AsString = EmptyStr) then
    begin
      raise Exception.Create('NF-e não possui XML de cancelamento vinculado');
    end;
    UClassNotaFiscalEmitida.ImprimiEvento(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_XML_CANC.AsString);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitida.btnImprimirCCeClick(Sender: TObject);
begin
  inherited;
  try
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_XML_CCE.AsString = EmptyStr) then
    begin
      raise Exception.Create('NF-e não possui XML de Carta de Correção para ser Impressa');
    end;
    UClassNotaFiscalEmitida.ImprimiEvento(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_XML_CCE.AsString);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitida.btnImprimirClick(Sender: TObject);
begin
  inherited;
  if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') then
    UClassNotaFiscalEmitida.ConfigurarComponenteNFE('NFE')
  else
    UClassNotaFiscalEmitida.ConfigurarComponenteNFE('NFCE');

  try
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_XML.AsString = EmptyStr) then
    begin
      if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') then
      begin
        // Se Tipo de Emissão
        if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_FORMA_EMISSAO.AsInteger <> TGlobal.GetInstance.EmpnGeralFormaEmissao) then
        begin
          raise Exception.Create('TIPO DE EMISSÃO da Nota Fiscal é diferente da informada nas configurações da Empresa.' +sLineBreak+
                                 'Para Gerar NF-e altere o TIPO DE EMISSÃO na Nota Fiscal ou nas configurações da Empresa');
        end;

        // Verificar se Conponente esta Configurado
        if not(vComponenteConfigurado) then
          vComponenteConfigurado := UClassNotaFiscalEmitida.ConfigurarComponenteNFE;

        //Tela de Aguarde
        if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') then
        begin
          if (FrmLoadingNFe = nil) then
            FrmLoadingNFe := TFrmLoadingNFe.Create(nil, 'Gerando NF-e', '')
          else
            FrmLoadingNFe.mmoResposta.Lines.Add('Gerando NF-e');
        end
        else
        begin
          if (FrmLoadingNFe = nil) then
            FrmLoadingNFe := TFrmLoadingNFe.Create(nil, 'Gerando NFC-e', '')
          else
            FrmLoadingNFe.mmoResposta.Lines.Add('Gerando NFC-e');
        end;
      end;

      try
        // Preencher NF-e
        vNotaPreenchida := UClassNotaFiscalEmitida.PreencherDadosNFe();

        if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') then
          Sleep(2000);

        // Gerar NF-e
        UClassNotaFiscalEmitida.GerarNotaFiscal(False);
      finally
        if not(FrmLoadingNFe = nil) then
          FrmLoadingNFe.Close;
        FreeAndNil(FrmLoadingNFe);
      end;
    end;

    UClassNotaFiscalEmitida.ImprimeDanfeNotaFiscal();
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFE), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitida.btnIncluirChequeClick(Sender: TObject);
begin
  inherited;
  vAcaoCheque := 'I';
  AbrirFormularioManutencaoCheque();
end;

procedure TFrmManNotaFiscalEmitida.btnIncluirClienteClick(Sender: TObject);
var
  vAberturaCliente: TParametro;
begin
  inherited;

  ActiveControl := nil;

  InitParametro(vAberturaCliente);

  vAberturaCliente.pInteger01 := 0;

  try
    FrmManCliente := TFrmManCliente.Create(Self, 'I', vAberturaCliente);
    try
      if FrmManCliente.ShowModal = mrOk then
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger := FrmManCliente.ParametroAbertura.pInteger01;
    finally
      FrmManCliente.Release;
      FrmManCliente := nil;
    end;


    UClassCliente.RetornaQueryPesquisa;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;

  if dbedtNF_CLIENTE.Enabled then
    dbedtNF_CLIENTE.SetFocus;
end;

procedure TFrmManNotaFiscalEmitida.btnIncluirTransportadorClick(Sender: TObject);
var
  vAberturaMarca: TParametro;
begin
  inherited;
  vAberturaMarca.pInteger01 := 0;
  try
    frmManTransportador := TfrmManTransportador.Create(Self, 'I', vAberturaMarca);
    frmManTransportador.ShowModal;
  finally
    frmManTransportador.Release;
  end;
  // Refresh query pesquisa transportador
  DMTransportador.fdqryPESQUISA_TRANSPORTADOR.Refresh;
end;

procedure TFrmManNotaFiscalEmitida.btnIncluirFormaPagtoClick(Sender: TObject);
var
  vAberturaFormaPagto: TParametro;
begin
  inherited;
  vAberturaFormaPagto.pInteger01 := 0;
  try
    FrmManFormaPagto := TFrmManFormaPagto.Create(Self, 'I', vAberturaFormaPagto);
    FrmManFormaPagto.ShowModal;
  finally
    FrmManFormaPagto.Release;
  end;
end;

procedure TFrmManNotaFiscalEmitida.btnIncluirFornecedorClick(Sender: TObject);
var
  vAberturaFornecedor: TParametro;
begin
  inherited;
  vAberturaFornecedor.pInteger01 := 0;
  try
    FrmManFornecedor := TFrmManFornecedor.Create(Self, 'I', vAberturaFornecedor);
    FrmManFornecedor.ShowModal;
  finally
    FrmManFornecedor.Release;
    dbcbbNF_FORNECEDOR.SetFocus;
  end;
  // Comita Transação Fornecedor para gravar no banco
  // e não dar erro de chave estrangeira ao gravar Pagamento
  if (DMFornecedor.fdtrnsFornecedor.Active) then
    DMFornecedor.fdtrnsFornecedor.CommitRetaining;
  // Refresh Pesquisa Fornecedor para Fornecedor Incluído ficar Acessivel no Pagamento
  DMFornecedor.fdqryPESQUISA_FORNECEDOR.Refresh;
end;

procedure TFrmManNotaFiscalEmitida.btnIncluirIntermediadorClick(Sender: TObject);
var
  vAberturaInt: TParametro;
begin
  inherited;
  vAberturaInt.pInteger01 := 0;
  try
    frmManIntermediador := TfrmManIntermediador.Create(Self, 'I', vAberturaInt);
    frmManIntermediador.ShowModal;
  finally
    frmManIntermediador.Release;
  end;
  // Refresh query pesquisa transportador
  DMNotaFiscalEmitida.fdqryLISTA_INTERMEDIADOR.Refresh;
end;

procedure TFrmManNotaFiscalEmitida.btnIncluirItemClick(Sender: TObject);
begin
  inherited;
  vAcaoItem := 'I';
  AbrirFormularioManutencaoItem;
end;

procedure TFrmManNotaFiscalEmitida.btnIncluirLocalEmbarqueClick(Sender: TObject);
var
  vAberturaEmb: TParametro;
begin
  inherited;
  vAberturaEmb.pInteger01 := 0;
  try
    frmManLocalEmbarqueExterior := TfrmManLocalEmbarqueExterior.Create(Self, 'I', vAberturaEmb);
    frmManLocalEmbarqueExterior.ShowModal;
  finally
    frmManLocalEmbarqueExterior.Release;
  end;
  // Refresh query pesquisa transportador
  DMNotaFiscalEmitida.fdqryLISTA_LOCAL_EMBARQUE.Refresh;
end;

procedure TFrmManNotaFiscalEmitida.btnIncluirRegistroClick(Sender: TObject);
begin
  inherited;
  try
    if (edtPesquisarChaveAcesso.Text = EmptyStr)
     and (Length(edtPesquisarChaveAcesso.Text) <> 44)
    then
    begin
      edtPesquisarChaveAcesso.Clear;
      edtPesquisarChaveAcesso.SetFocus;
      raise Exception.Create('Chave de acesso deve possuir 44 caracteres  - VERIFIQUE');
    end;

    //incluo as chaves de acesso referenciada
    UClassNotaFiscalEmitida.IncluirNotaReferenciada(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger,
                                                    edtPesquisarChaveAcesso.Text);

    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_REF.Refresh;
    edtPesquisarChaveAcesso.Clear;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitida.btnLancarItensClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem, 'ITENS')))   then
      raise Exception.Create(mensagem);

    AjustarControlesTela('ITENS');
    // 5 - Aplicar um commit não cíclico
    // Para Garantir gravação dos dados da capa da Nota fiscal
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL.State in [dsEdit, dsInsert]) then
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL.Post;
    if (DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active) then
      DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.CommitRetaining;
    // 6 - Colocar o dataset em modo de edição
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL.Edit;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitida.btnPesquisaNotaFiscalClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassNotaFiscalEmitida.RetornarQueryPesquisa(EmptyStr), 800, 500);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Nota Fiscal';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtIdNfImp.Text := DMNotaFiscalEmitida.fdqryPESQUISA_NOTA_FISCALNF_ID.AsString;
        CarregarDadosNotaimportada;
      end;
    finally
      FrmPesquisar.Release;
      UClassNotaFiscalEmitida.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitida.btnPesquisarFornecedorClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMFornecedor.fdqryPESQUISA_FORNECEDOR, 800, 600);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Fornecedor';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_FORNECEDOR.AsInteger := DMFornecedor.fdqryPESQUISA_FORNECEDORFOR_ID.AsInteger;
      CarregarDadosFornecedor;
      dbcbbNF_FORNECEDOR.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TFrmManNotaFiscalEmitida.btnPesquisarTransportadorClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMTransportador.fdqryPESQUISA_TRANSPORTADOR, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Transportador';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_TRANSPORTADOR.AsInteger := DMTransportador.fdqryPESQUISA_TRANSPORTADORTRANSP_ID.AsInteger;
      CarregarDadosFornecedor;
      dbcbbNF_TRANSPORTADOR.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TFrmManNotaFiscalEmitida.btnStatusClick(Sender: TObject);
begin
  try
    if (FrmLoadingNFe = nil) then
      FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'Verificando disponibilidade da SEFAZ', '')
    else
      FrmLoadingNFe.mmoResposta.Lines.Add('Verificando disponibilidade da SEFAZ');

    try
      // Verificar se Conponente esta Configurado
      if not(vComponenteConfigurado) then
      begin
        if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') then
          vComponenteConfigurado := UClassNotaFiscalEmitida.ConfigurarComponenteNFE
        else
          vComponenteConfigurado := UClassNotaFiscalEmitida.ConfigurarComponenteNFE('NFCE');
      end;
      imgVerde.Visible := UClassNotaFiscalEmitida.VerificarStatus;
      imgVermelho.Visible := not(imgVerde.Visible);
      lblStatus.Caption := UpperCase(DMNotaFiscalEmitida.ACBrNFeNota.WebServices.StatusServico.xMotivo);
    finally
      vStatusVerificado := True;
      if not(FrmLoadingNFe = nil) then
        FrmLoadingNFe.Close;
      FreeAndNil(FrmLoadingNFe);
    end;
    SetForegroundWindow(Handle);
  except
    on E: Exception do
    begin
      imgVermelho.Visible := True;
      imgVerde.Visible := False;
      lblStatus.Caption := 'Inativo ou Inoperante';
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitida.btnTransmitirClick(Sender: TObject);
begin
  inherited;
  try
    // Verificar se Conponente esta Configurado
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') then
    begin
      if not(vComponenteConfigurado) then
        vComponenteConfigurado := UClassNotaFiscalEmitida.ConfigurarComponenteNFE;
      // Se Tipo de Emissão
      if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_FORMA_EMISSAO.AsInteger <> TGlobal.GetInstance.EmpnGeralFormaEmissao) then
      begin
        Self.SetFocus;
        raise Exception.Create('TIPO DE EMISSÃO da Nota Fiscal é diferente da informada nas configurações da Empresa.' +sLineBreak+
                               'Para Transmitir NF-e altere o TIPO DE EMISSÃO na Nota Fiscal ou nas configurações da Empresa');
      end;
    end
    else
    begin
      if not(vComponenteConfigurado) then
        vComponenteConfigurado := UClassNotaFiscalEmitida.ConfigurarComponenteNFE('NFCE');
    end;

    // Verificar se Status Diferente de PENDENTE DE RETORNO e se  Nota Foi Preenchida
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString <> 'P') and (not(vNotaPreenchida)) then
    begin
      DMNotaFiscalEmitida.vRetornoLog := EmptyStr;
      btnGerarClick(Sender);
      if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_FORMA_EMISSAO.AsInteger in [1, 3, 6, 9]) then
        Exit;
    end;

    // Preencher NF-e
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') then
    begin
      if (FrmLoadingNFe = nil) then
        FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'Transmitindo NF-e', 'A')
      else
        FrmLoadingNFe.mmoResposta.Lines.Add('Transmitindo NF-e');
    end
    else
    begin
      if (FrmLoadingNFe = nil) then
        FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'Transmitindo NFC-e', 'A')
      else
        FrmLoadingNFe.mmoResposta.Lines.Add('Transmitindo NFC-e');
    end;

    try
      // Transmitindo NF-e
      UClassNotaFiscalEmitida.TransmitirNotaFiscal(ParametroAbertura.pString10);
    finally
      if not(FrmLoadingNFe = nil) then
        FrmLoadingNFe.Close;
      FreeAndNil(FrmLoadingNFe);
      AjustarControlesTela('NFE');
    end;

    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') then
    begin
      UClassNotaFiscalEmitida.ImprimeDanfeNotaFiscal();

      if (btnEnviarEmail.Enabled = True) then
        btnEnviarEmailClick(Sender);
    end
    else
    begin
      // Imprimindo NF-e
      if (not(TGlobal.GetInstance.EmpnAssincronoSincrono = 'S') and (ParametroAbertura.pString10 <> 'LOTE')) then
        UClassNotaFiscalEmitida.ImprimeDanfeNotaFiscal();
    end;

  except
    on E: Exception do
    begin
      if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') then
      begin
        Self.SetFocus;
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
      end;

      if not(FrmLoadingNFe = nil) then
        FrmLoadingNFe.Close;

      FreeAndNil(FrmLoadingNFe);
    end;
  end;


  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL.Refresh;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFE.Refresh;
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.Refresh;
end;

procedure TFrmManNotaFiscalEmitida.btnValidarClick(Sender: TObject);
begin
  inherited;
  try
    // Verificar se Conponente esta Configurado
    if not(vComponenteConfigurado) then
    begin
      if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') then
        vComponenteConfigurado := UClassNotaFiscalEmitida.ConfigurarComponenteNFE
      else
        vComponenteConfigurado := UClassNotaFiscalEmitida.ConfigurarComponenteNFE('NFCE');
    end;

    // Verificar se Nota Foi Preenchida
    if not(vNotaPreenchida) then
    begin
      btnGerarClick(Sender);
      Exit;
    end;

    // Preencher NF-e
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') then
    begin
      if (FrmLoadingNFe = nil) then
        FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'Validando NF-e', 'V')
      else
        FrmLoadingNFe.mmoResposta.Lines.Add('Validando NF-e');
    end
    else
    begin
      if (FrmLoadingNFe = nil) then
        FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'Validando NFC-e', 'V')
      else
        FrmLoadingNFe.mmoResposta.Lines.Add('Validando NFC-e');
    end;

    try
      // Validando NF-e
      UClassNotaFiscalEmitida.ValidarNotaFiscal();
    finally
      if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') then
        AjustarControlesTela('NFE');
    end;

    // Manda Transmitir apenas se for Emissão NORMAL ou SCAN ou SVAN
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') then
    begin
      if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_FORMA_EMISSAO.AsInteger in [1, 3, 6, 9]) then
        btnTransmitirClick(Sender)
      else // Contigência(FS) ou FS-DA ou DPEC
      begin
        FrmLoadingNFe := TFrmLoadingNFe.Create(Self, TGlobal.GetInstance.iif(TGlobal.GetInstance.EmpnGeralFormaEmissao = 4, 'TRANSMITINDO EPEC', 'SALVANDO ARQUIVOS DE CONTIGÊNCIA'), 'P');
        try
          // Salvand Arquivo em Contifgência NF-e
          UClassNotaFiscalEmitida.SalvarArquivosContigencia();
        finally
          if not(FrmLoadingNFe = nil) then
            FrmLoadingNFe.Close;
          FreeAndNil(FrmLoadingNFe);
          AjustarControlesTela('NFE');
        end;
      end;
    end
    else
    begin
      if (TGlobal.GetInstance.EmpnGeralFormaEmissaoNFCe in [1, 3, 6, 9]) then
      begin
        btnTransmitirClick(Sender);
        Exit;
      end
      else // Contigência(FS) ou FS-DA ou DPEC
      begin
        //FrmLoadingNFe := TFrmLoadingNFe.Create(Self, TGlobal.GetInstance.iif(TGlobal.GetInstance.EmpnGeralFormaEmissaoNFCe = 9, 'TRANSMITINDO OFF-LINE', 'SALVANDO ARQUIVOS DE CONTIGÊNCIA'), 'P');
        if (FrmLoadingNFe = nil) then
          FrmLoadingNFe := TFrmLoadingNFe.Create(Self, TGlobal.GetInstance.iif(TGlobal.GetInstance.EmpnGeralFormaEmissao = 4, 'TRANSMITINDO EPEC', 'SALVANDO ARQUIVOS DE CONTIGÊNCIA'), 'P')
        else
          FrmLoadingNFe.mmoResposta.Lines.Add('Transmitindo NFC-e modo OFF-LINE.');

        UClassNotaFiscalEmitida.AtualizarStatusNotaFiscal(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger, 'P', DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida);

        try
          // Salvand Arquivo em Contifgência NF-e
          UClassNotaFiscalEmitida.SalvarArquivosContigencia();
        finally
          if not(FrmLoadingNFe = nil) then
            FrmLoadingNFe.Close;
          FreeAndNil(FrmLoadingNFe);
        end;
      end;
    end;

    // Imprimindo NF-e
    //UClassNotaFiscalEmitida.ImprimeDanfeNotaFiscal();
  except
    on E: Exception do
    begin
      if not(FrmLoadingNFe = nil) then
        FrmLoadingNFe.Close;
      FreeAndNil(FrmLoadingNFe);
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitida.btnVisualizarChequeClick(Sender: TObject);
begin
  inherited;
  vAcaoCheque := 'V';
  AbrirFormularioManutencaoCheque();
end;

procedure TFrmManNotaFiscalEmitida.btnVisualizarItemClick(Sender: TObject);
begin
  inherited;
  vAcaoItem := 'V';
  AbrirFormularioManutencaoItem;
end;

procedure TFrmManNotaFiscalEmitida.btnWhatsAppClick(Sender: TObject);
var
  vXML, vModelo: String;
begin
  inherited;
  try
    vModelo := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString;
   // verificar se é SAT
   // se for NFE ou NFCE
   UClassNotaFiscalEmitida.AdicionarNFeSelecionadas(nil, 'MAN');
   UClassNotaFiscalEmitida.EnviarWhatsAppNFeSelecionadas(nil, 'MAN');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitida.BuscarNumero;
var
  vNumero: Integer;
begin
  if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString = EmptyStr) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbcbbNF_MODELO.SetFocus;
    raise Exception.Create('Antes de Carregar NÚMERO informe o MODELO.');
  end;
  if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_SERIE.AsString = EmptyStr) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtNF_SERIE.SetFocus;
    raise Exception.Create('Antes de Carregar NÚMERO informe a SÉRIE.');
  end;
  vNumero := UClassNotaFiscalEmitida.RetornaProximoNumeroNF(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString,
                                                            DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_SERIE.AsInteger,
                                                            DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger);

  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NUMERO.AsInteger := vNumero;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CNF.AsInteger := GerarCodigoDFe(vNumero);

  dbedtNF_NATUREZA_OPERACAO.Enabled := False;

  dbcbbNF_MODELO.Enabled := False;
  dbedtNF_SERIE.Enabled := False;

  // Aplicar um commit não cíclico
  // Para Garantir gravação imediata da NATUREZA DE OPERAÇÃO no BD
  if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL.State in [dsEdit, dsInsert]) then
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL.Post;

  if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFE.State in [dsEdit, dsInsert]) then
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFE.Post;

  if (DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active) then
    DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.CommitRetaining;

  // 6 - Colocar o dataset em modo de edição
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL.Edit;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFE.Edit;
end;

procedure TFrmManNotaFiscalEmitida.CarregarCaminhosNFe;
begin
  // NFE
  if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') then
  begin
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_XML.AsString <> EmptyStr) then
      edtCaminhoXML.Text := TGlobal.GetInstance.EmpnCaminhoLOG + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_XML.AsString;

    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_XML_AUT.AsString <> EmptyStr) then
      edtCaminhoNFe.Text := TGlobal.GetInstance.EmpnCaminhoNFe + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_XML_AUT.AsString;


    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_PDF.AsString <> EmptyStr) then
      edtCaminhoPDF.Text := TGlobal.GetInstance.EmpnCaminhoPDF + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_PDF.AsString;

    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_USUARIO.AsInteger > 0) then
      edtNomeUsuario.Text := UClassUsuario.RetornarDadosUsuario(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_USUARIO.AsInteger).UsuNome;

    // CANCELAMENTO
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_MOTIVO_CANCELAMENTO.AsString <> EmptyStr) then
      mmoMotivoCancelamento.Text := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_MOTIVO_CANCELAMENTO.AsString;

    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_USUARIO_CANCEL.AsInteger > 0) then
      edtNomeUsuarioCancel.Text := UClassUsuario.RetornarDadosUsuario(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_USUARIO_CANCEL.AsInteger).UsuNome;

    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_XML_CANC.AsString <> EmptyStr) then
      edtCaminhoCanc.Text := TGlobal.GetInstance.EmpnCaminhoCanc + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_XML_CANC.AsString;

    // CCE - Carta Correção Eletrônica
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_XML_CCE.AsString <> EmptyStr) then
      edtCaminhoXmlCCe.Text := TGlobal.GetInstance.EmpnCaminhoCCE + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_XML_CCE.AsString;
  end
  else
  begin
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_XML.AsString <> EmptyStr) then
      edtCaminhoXML.Text := TGlobal.GetInstance.EmpnCaminhoLOGNFCe + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_XML.AsString;

    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_XML_AUT.AsString <> EmptyStr) then
      edtCaminhoNFe.Text := TGlobal.GetInstance.EmpnCaminhoNFCe + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_XML_AUT.AsString;

    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_PDF.AsString <> EmptyStr) then
      edtCaminhoPDF.Text := TGlobal.GetInstance.EmpnCaminhoPDFNFCe + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_PDF.AsString;

    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_USUARIO.AsInteger > 0) then
      edtNomeUsuario.Text := UClassUsuario.RetornarDadosUsuario(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_USUARIO.AsInteger).UsuNome;

    // CANCELAMENTO
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_MOTIVO_CANCELAMENTO.AsString <> EmptyStr) then
      mmoMotivoCancelamento.Text := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_MOTIVO_CANCELAMENTO.AsString;

    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_USUARIO_CANCEL.AsInteger > 0) then
      edtNomeUsuarioCancel.Text := UClassUsuario.RetornarDadosUsuario(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_USUARIO_CANCEL.AsInteger).UsuNome;

    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_XML_CANC.AsString <> EmptyStr) then
      edtCaminhoCanc.Text := TGlobal.GetInstance.EmpnCaminhoCancNFCe + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_XML_CANC.AsString;

    // CCE - Carta Correção Eletrônica
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_XML_CCE.AsString <> EmptyStr) then
      edtCaminhoXmlCCe.Text := TGlobal.GetInstance.EmpnCaminhoCCE + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_XML_CCE.AsString;
  end;
end;

procedure TFrmManNotaFiscalEmitida.CarregarDadosCFOP;
var
  vCFOP: TCFOP;
begin
  if (edtCFOPImp.Text = EmptyStr) then
    Exit;
  vCFOP := UClassCFOP.RetornarDadosCFOP(edtCFOPImp.Text);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vCFOP.CfopCodigo = EmptyStr) then
      begin
        edtCFOPImp.Clear;
        edtCFOPImp.SetFocus;
        raise Exception.Create('CFOP informado não Existe');
      end;
    end;
  finally
    FreeAndNil(vCFOP);
  end;
end;

procedure TFrmManNotaFiscalEmitida.CarregarDadosCliente;
var
  vCliente: TCliente;
begin

  edtRazaoSocial.Clear;

  if (dbedtNF_CLIENTE.Text = EmptyStr) then
    Exit;

  vCliente := UClassCliente.RetornarDadosCliente(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger);
  try
    edtNomeFantasiaApelido.Text := vCliente.CliFantasiaApelido;
    edtCNPJCPF.Text             := TGlobal.GetInstance.FormatarCampo((TGlobal.GetInstance.iif((vCliente.CliTipoPessoa = 'J'), 'CNPJ', 'CPF')), vCliente.CliCnpjCpf);;
    edtIERG.Text                := vCliente.CliIeRg;
    edtEndereco.Text            := vCliente.CliEndereco;
    edtNumero.Text              := vCliente.CliNumero;
    edtBairro.Text              := vCliente.CliBairro;
    edtCidade.Text              := vCliente.CliCidade.CidNome;
    edtUF.Text                  := vCliente.CliCidade.CidUF;
    edtCEP.Text                 := TGlobal.GetInstance.FormatarCampo('CEP', vCliente.CliCep);
    edtRazaoSocial.Text         := vCliente.CliRSocialNome;
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vCliente.CliId = 0) then
      begin
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.Clear;
        dbedtNF_CLIENTE.SetFocus;
        raise Exception.Create('Cliente informado não Existe');
      end;
      if (vCliente.CliStatus = 'I') then
      begin
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.Clear;
        edtNomeFantasiaApelido.Clear;
        edtCNPJCPF.Clear;
        edtIERG.Clear;
        edtEndereco.Clear;
        edtNumero.Clear;
        edtBairro.Clear;
        edtCidade.Clear;
        edtUF.Clear;
        edtCEP.Clear;
        edtRazaoSocial.Clear;
        dbedtNF_CLIENTE.SetFocus;
        raise Exception.Create('Cliente INATIVO não pode ser informado na Nota Fiscal.');
      end;
    end;
  finally
    FreeAndNil(vCliente);
  end;
end;

procedure TFrmManNotaFiscalEmitida.CarregarDadosFormaPagto;
begin
  edtDescricaoFormaPagto.Clear;
  edtRecebimentoPresumido.Clear;
  if (dbedtNF_FORMA_PAGTO.Text = EmptyStr) then
    Exit;
  vFormaPagto := UClassFormaPagto.RetornarDadosFormaPagto(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_FORMA_PAGTO.AsInteger);
  edtDescricaoFormaPagto.Text := vFormaPagto.FpgDescricao;
  edtRecebimentoPresumido.Text := IntToStr(vFormaPagto.FpgNrParcelas) + ' X ' +FormatFloat(',0.00', DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsFloat / vFormaPagto.FpgNrParcelas);
  if (Acao = 'I') or (Acao = 'A') then
  begin

    if (vFormaPagto.FpgId = 0) then
    begin
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_FORMA_PAGTO.Clear;
      dbedtNF_FORMA_PAGTO.SetFocus;
      edtRecebimentoPresumido.Clear;
      raise Exception.Create('Forma de Pagamento informada não Existe');
    end;
    if (vFormaPagto.FpgStatus = 'I') then
    begin
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_FORMA_PAGTO.Clear;
      edtRecebimentoPresumido.Clear;
      edtDescricaoFormaPagto.Clear;
      raise Exception.Create('Forma de Pagamento INATIVA não pode ser informada na Nota Fiscal.');
    end;
    if (vFormaPagto.FpgEntrada = 'N') and (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_RECEBER_AVISTA.AsFloat > 0) then
    begin
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_FORMA_PAGTO.Clear;
      edtRecebimentoPresumido.Clear;
      edtDescricaoFormaPagto.Clear;
      dbedtNF_FORMA_PAGTO.SetFocus;
      raise Exception.Create('Forma de Pagamento informada deve ter ENTRADA. VERIFIQUE!');
    end;
    AjustarControlesTela('FORMA.PAGTO');
  end;
end;

procedure TFrmManNotaFiscalEmitida.CarregarDadosFornecedor;
var
  vFornecedor: TFornecedor;
begin
  if (dbcbbNF_FORNECEDOR.Text = EmptyStr) then
    Exit;
  vFornecedor := UClassFornecedor.RetornarDadosFornecedor(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_FORNECEDOR.AsInteger);
  try
    edtFor_FantasiaApelido.Text := vFornecedor.ForFantasiaApelido;
    edtFor_CNPJCPF.Text  := TGlobal.GetInstance.FormatarCampo((TGlobal.GetInstance.iif((vFornecedor.ForTipoPessoa = 'F'), 'CPF', 'CNPJ')), vFornecedor.ForCnpjCpf);
    edtFor_IERG.Text     := vFornecedor.ForIeRg;
    edtFor_Endereco.Text := vFornecedor.ForEndereco;
    edtFor_Numero.Text   := vFornecedor.ForNumero;
    edtFor_Bairro.Text   := vFornecedor.ForBairro;
    edtFor_Cidade.Text   := vFornecedor.ForCidade.CidNome;
    edtFor_UF.Text       := vFornecedor.ForCidade.CidUF;
    edtFor_CEP.Text      := TGlobal.GetInstance.FormatarCampo('CEP', vFornecedor.ForCep);
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vFornecedor.ForId = 0) then
      begin
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_FORNECEDOR.Clear;
        dbcbbNF_FORNECEDOR.SetFocus;
        raise Exception.Create('Fornecedor informado não Existe');
      end;
      if (vFornecedor.ForStatus = 'I') then
      begin
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.Clear;
        edtFor_FantasiaApelido.Clear;
        edtFor_CNPJCPF.Clear;
        edtFor_IERG.Clear;
        edtFor_Endereco.Clear;
        edtFor_Numero.Clear;
        edtFor_Bairro.Clear;
        edtFor_Cidade.Clear;
        edtFor_UF.Clear;
        edtFor_CEP.Clear;
        dbcbbNF_FORNECEDOR.SetFocus;
        raise Exception.Create('Fornecedor INATIVO não pode ser informado na Nota Fiscal.');
      end;
      // Se fornecedor for do Exterior
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_IMPORTACAO.AsString := vFornecedor.ForExterior;
    end;
  finally
    FreeAndNil(vFornecedor);
  end;
end;

procedure TFrmManNotaFiscalEmitida.CarregarDadosNatOp;
begin
  if (dbedtNF_NATUREZA_OPERACAO.Text = EmptyStr) then
    Exit;

  vNaturezaOperacao := UClassNaturezaOperacao.RetornarDadosNatOp(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger);

  edtCFOP.Text := vNaturezaOperacao.NopCfop;
  edtDescricaoNatOp.Text := vNaturezaOperacao.NopDescricaoNF;

  if (Acao = 'I') then
  begin
    if (vNaturezaOperacao.NopId = 0) then
    begin
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.Clear;
      dbedtNF_NATUREZA_OPERACAO.SetFocus;
      raise Exception.Create('Natureza de operação informada não Existe');
    end;
    if (vNaturezaOperacao.NopEmitirReceber = 'R') then
    begin
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.Clear;
      edtCFOP.Clear;
      edtDescricaoNatOp.Clear;
      dbedtNF_NATUREZA_OPERACAO.SetFocus;
      raise Exception.Create('Natureza de operação informada deve ser de EMISSÃO');
    end;
    if (vNaturezaOperacao.NopStatus = 'I') then
    begin
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.Clear;
      edtCFOP.Clear;
      edtDescricaoNatOp.Clear;
      dbedtNF_NATUREZA_OPERACAO.SetFocus;
      raise Exception.Create('Natureza de operação INATIVA não pode ser informada na Nota Fiscal.');
    end;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ENTRADA_SAIDA.AsString := vNaturezaOperacao.NopTipo;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString := '55';
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ALIQ_CRED_ICMS.AsCurrency := vNaturezaOperacao.NopAliqCreditoIcms;

    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_SERIE.AsString := '1';

    if (TGlobal.GetInstance.EmpnGeralFormaEmissao = 3) then
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_SERIE.AsString := '900'
    else
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_SERIE.AsString := IntToStr(TGlobal.GetInstance.EmpnSerieNFe);

    if (vNaturezaOperacao.NopMensagem <> EmptyStr) then
    begin
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_DADOS_ADICIONAIS.Clear;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_DADOS_ADICIONAIS.AsString := vNaturezaOperacao.NopMensagem;
    end;
    AjustarControlesTela('NAT.OP');

    // Aplicar um commit não cíclico
    // Para Garantir gravação imediata da NATUREZA DE OPERAÇÃO no BD
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL.State in [dsEdit, dsInsert]) then
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL.Post;
    if (DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active) then
      DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.CommitRetaining;
    // 6 - Colocar o dataset em modo de edição
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL.Edit;
  end;
end;

procedure TFrmManNotaFiscalEmitida.CarregarDadosNotaimportada;
var
  vNotaFiscal: TNotaFiscalEmitida;
begin
  edtModeloNfImp.Clear;
  edtSerieNfImp.Clear;
  edtNumeroNfImp.Clear;
  edtValorTotalNfImp.Clear;
  if (edtIdNfImp.Text = EmptyStr) then
    Exit;
  vNotaFiscal := UClassNotaFiscalEmitida.RetornarDadosNotaFiscal(StrToInt(edtIdNfImp.Text) );
  try
    if (vNotaFiscal.NfId = 0) then
    begin
      edtIdNfImp.Clear;
      edtIdNfImp.SetFocus;
      raise Exception.Create('Não existe Nota Fiscal Emitida com o código informado.');
    end;
    edtIdNfImp.Text          := IntToStr(vNotaFiscal.NfId);
    edtModeloNfImp.Text      := vNotaFiscal.NfModelo;
    edtSerieNfImp.Text       := IntToStr(vNotaFiscal.NfSerie);
    edtNumeroNfImp.Text      := FormatFloat(',0', vNotaFiscal.NfNumero);
    edtValorTotalNfImp.Value := vNotaFiscal.NfValorTotal;
    // Se os campos de Doc Referenciado estiverem visiveis e vazios e modelo da Nota for 55 - Eletronica
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NFE_REFERENCIADA.AsString = EmptyStr)
      and (grpDocReferenciado.Visible) and (vNotaFiscal.NfModelo = '55')
    then
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NFE_REFERENCIADA.AsString := vNotaFiscal.NfeChaveAcesso;
    //CarregarDadosDocReferenciado;
  finally
    FreeAndNil(vNotaFiscal);
  end;
end;

procedure TFrmManNotaFiscalEmitida.CarregarDadosTransportador;
var
  vTransportador: TTransportador;
begin
  if (dbcbbNF_TRANSPORTADOR.Text = EmptyStr) then
    Exit;
  vTransportador := UClassTransportador.RetornarDadosTransportador(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_TRANSPORTADOR.AsInteger);
  try
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_PLACA.AsString := vTransportador.TranspPlaca;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_UF_PLACA.AsString := vTransportador.TranspPlacaUF;
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vTransportador.TranspId = 0) then
      begin
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_TRANSPORTADOR.Clear;
        dbcbbNF_TRANSPORTADOR.SetFocus;
        raise Exception.Create('Transportador informado não Existe');
      end;
      if (vTransportador.TranspStatus = 'I') then
      begin
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_TRANSPORTADOR.Clear;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_PLACA.Clear;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_UF_PLACA.Clear;
        dbcbbNF_TRANSPORTADOR.SetFocus;
        raise Exception.Create('Transportador INATIVO não pode ser informado na Nota Fiscal.');
      end;
    end;
  finally
    FreeAndNil(vTransportador);
  end;
end;

procedure TFrmManNotaFiscalEmitida.ConsultarNFE(pChave: Boolean);
var
  ok: Boolean;
  wsAmbinete, wsChaveAcesso, wsProtocolo, wsMotivo: string;
  wsStat: Integer;
  wsDataRecebimento, wsDataCancelamento: TDateTime;
begin
  try
    // Verificar se Conponente esta Configurado

    if not(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString = '65') then
      vComponenteConfigurado := UClassNFe.ConfigurarComponenteNFE
    else
      vComponenteConfigurado := UClassNFe.ConfigurarComponenteNFCe;

    if (pChave) and (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CHAVE_ACESSO.AsString = EmptyStr) then
    begin
      raise Exception.Create('NF-e não CHAVE DE ACESSO para Consulta');
    end
    else
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_XML.AsString = EmptyStr) then
    begin
      raise Exception.Create('NF-e não possui XML para Consulta');
    end;

    // Tela de Aguarde
    FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'CONSULTANDO SITUAÇÃO DA NF-e', 'P');
    try
      mmoConsultaSituacaoSefaz.clear;
      // Consultar Situação na SEFAZ NF-e
      DMNFe.ACBrNFeNota.NotasFiscais.clear;

      if (pChave) then
      begin
        UClassNFe.ConsultarSituacaoChaveNFefaz(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CHAVE_ACESSO.AsString);
      end
      else
      begin
        UClassNFe.ConsultarSituacaoXMLSefaz(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_XML.AsString);
      end;

      // Preencher variaveis com retorno da consulta
      wsAmbinete := iif(DMNFe.ACBrNFeNota.WebServices.Consulta.TpAmb = StrToTpAmb(ok, '1'), '1 - PRODUÇÃO', '2 - HOMOLOGAÇÃO');
      wsChaveAcesso := DMNFe.ACBrNFeNota.WebServices.Consulta.NFeChave;
      wsProtocolo := DMNFe.ACBrNFeNota.WebServices.Consulta.Protocolo;
      wsMotivo := DMNFe.ACBrNFeNota.WebServices.Consulta.XMotivo;
      wsStat := DMNFe.ACBrNFeNota.WebServices.Consulta.cStat;
      wsDataRecebimento := DMNFe.ACBrNFeNota.WebServices.Consulta.DhRecbto;

      // Exibir Dados no Memo
      mmoConsultaSituacaoSefaz.Lines.Add('AMBIENTE: ' + Trim(wsAmbinete));
      mmoConsultaSituacaoSefaz.Lines.Add('CHAVE DE ACESSO: ' + Trim(wsChaveAcesso));
      mmoConsultaSituacaoSefaz.Lines.Add('RETORNO: ' + copy(wsMotivo, (pos('[', wsMotivo) + 1), pos(']', wsMotivo) - pos('[', wsMotivo) - 1));
      mmoConsultaSituacaoSefaz.Lines.Add('PROTOCOLO: ' + Trim(wsProtocolo));
      mmoConsultaSituacaoSefaz.Lines.Add('SITUAÇÃO: ' + Trim(IntToStr(wsStat) + ' - ' + (wsMotivo)));

      if (wsStat = 101) then
        mmoConsultaSituacaoSefaz.Lines.Add('DATA CANCELAMENTO PELA SEFAZ: ' + DateTimeToStr(wsDataRecebimento))
      else
        mmoConsultaSituacaoSefaz.Lines.Add('DATA RECEBIMENTO PELA SEFAZ: ' + DateTimeToStr(wsDataRecebimento));
    finally
      FrmLoadingNFe.Close;
      FreeAndNil(FrmLoadingNFe);
    end;
    if (wsStat = 100) and (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_COD_RETORNO.AsInteger <> wsStat) then
    begin
      btnAtualizaDados.Enabled := True;
      MessageDlg('Status da Nota Fiscal na máquina local diferente do Status da Nota Fiscal na SEFAZ.' + sLineBreak + 'Para atualizar os dados da Nota Fiscal na máquina local, clique no Botão Atualizar Status', mtInformation, [mbOK], 0);
    end
    else
    if ((wsStat = 100) or (wsStat = 150)) and (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString <> 'T') then
    begin
      btnAtualizaDados.Enabled := True;
      MessageDlg('Status da Nota Fiscal na máquina local diferente do Status da Nota Fiscal na SEFAZ.' + sLineBreak + 'Para atualizar os dados da Nota Fiscal na máquina local, clique no Botão Atualizar Status', mtInformation, [mbOK], 0);
    end
    else
    if (wsStat = 217) and ((DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_FORMA_EMISSAO.AsInteger = 1) or (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_FORMA_EMISSAO.AsInteger = 6)) then
    begin
      btnAtualizaDados.Enabled := True;
      MessageDlg('Nota Fiscal não existe no SEFAZ.' + sLineBreak + 'Clique no botão atualizar se desejar alterar o status para não transmitida', mtInformation, [mbOK], 0);
    end
    else
    if (wsStat = 613) and (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString = 'S') and ((DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_FORMA_EMISSAO.AsInteger = 1) or (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_FORMA_EMISSAO.AsInteger = 6)) then
    begin
      btnAtualizaDados.Enabled := True;
      MessageDlg('Nota Fiscal existe porém com chave de acesso diferente.' + sLineBreak + 'Clique no botão atualizar se desejar alterar o status para alterar o status e refazer o XML', mtInformation, [mbOK], 0);
    end
    else
    if (wsStat = 539) then
    begin
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CHAVE_ACESSO.AsString := UClassNotaFiscalEmitida.RetornarDadosDuplicidade('[chNFe:', DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.XMotivo);
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_PROTOCOLO_AUT.AsString := UClassNotaFiscalEmitida.RetornarDadosDuplicidade('[nRec:', DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.XMotivo);
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CNF.AsString := UClassNotaFiscalEmitida.RetornarDadosDuplicidade('cNF', DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.XMotivo);
    end;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitida.cxgrdbclmnItensNFI_NCMCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if (AViewInfo.GridRecord.Values[gridItensDBTableView1NCM_STATUS.Index] <> 'A') then
  begin
    ACanvas.Canvas.Font.Color := $000000B9;
    if ((Acao = 'I') or (Acao = 'A')) then
    begin
      if (btnAtualizaNCM.Visible = False) then
        btnAtualizaNCM.Visible := True;
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitida.cxgrdRecebimentosDBTableView1EditValueChanged(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem);
begin
  inherited;
  if not((DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTOREC_STATUS.AsString = 'AB') or
         (DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTOREC_STATUS.AsString = 'PC'))
  then
  begin
    MessageDlg('Só é possivel alterar Valor de Recebimento com Status ABERTO', mtWarning, [mbOK], 0);
    DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.Cancel;
    cxgrdRecebimentos.SetFocus;
    Exit;
  end;

  if (DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTOREC_STATUS.AsString = 'PC') then
  begin
    DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.Post;
    DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.Edit;
    DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTOREC_VALOR_DESC_CARTAO.AsCurrency := (DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTOREC_VALOR.AsCurrency * vFormaPagto.FpgTaxaCartao) / 100;
  end;

  DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.Post;
  DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.Refresh;
  UClassNotaFiscalEmitida.CalcularValorNotaFiscal(Acao);
end;

procedure TFrmManNotaFiscalEmitida.dbcbbNFE_FORMA_EMISSAOChange(
  Sender: TObject);
begin
  inherited;
  // Se for SCAN e Série menor q 900 altera Serie e Número
  if (dbcbbNFE_FORMA_EMISSAO.ItemIndex = 2) and (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_SERIE.AsInteger < 900) then
  begin
    if ((MessageDlg('Para Emitir NF-e em Contigência SCAN é necessário que sua Série seja de 900 à 999.'+sLineBreak+'O sistema irá alterar o campo Série e Número. Deseja continuar', mtConfirmation, mbYesNo, 0) = mrNo)) then
    begin
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_FORMA_EMISSAO.AsInteger := 1;
      Exit;
    end;
    // Exclui Registro da Tabela NF_NUMERO
    UClassNotaFiscalEmitida.ExcluirNumeroNotaFiscal(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString,
                                                    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_AMBIENTE.AsInteger,
                                                    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_SERIE.AsInteger);
    // Informa nova Série
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_SERIE.AsInteger := 900;
     // Inclui Novo Número para nova Série
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NUMERO.AsInteger := UClassNotaFiscalEmitida.RetornaProximoNumeroNF(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString,
                                                                                                                 DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_SERIE.AsInteger,
                                                                                                                 DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger);

    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CNF.AsInteger := GerarCodigoDFe(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NUMERO.AsInteger);
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString := 'D';
    MessageDlg('Série, Número e Status da NF-e foram atualizados!'+sLineBreak+'Confira a numeração das notas posteriores para garantir que não pulou nenhum número.', mtInformation, [mbOK], 0);
  end
  else     // Se não for Scan e Série entre 900 e 999 altera série
  if (dbcbbNFE_FORMA_EMISSAO.ItemIndex <> 2) and (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_SERIE.AsInteger > 899) then
  begin
    if ((MessageDlg('Série de 900 à 999 é reservada para Emisão de NF-e em Contigênia SCAN '+sLineBreak+'O sistema irá alterar o campo Série e Número. Deseja continuar', mtConfirmation, mbYesNo, 0) = mrNo)) then
    begin
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_FORMA_EMISSAO.AsInteger := 4;
      Exit;
    end;
    // Exclui Registro da Tabela NF_NUMERO
    UClassNotaFiscalEmitida.ExcluirNumeroNotaFiscal(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString,
                                                    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_AMBIENTE.AsInteger,
                                                    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_SERIE.AsInteger);
    // Informa nova Série
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_SERIE.AsInteger := TGlobal.GetInstance.EmpnSerieNFe;
     // Inclui Novo Número para nova Série
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NUMERO.AsInteger := UClassNotaFiscalEmitida.RetornaProximoNumeroNF(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString,
                                                                                                                 DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_SERIE.AsInteger,
                                                                                                                 DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger);

    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CNF.AsInteger := GerarCodigoDFe(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NUMERO.AsInteger);
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString := 'D';
    MessageDlg('Série, Número e Status da NF-e foram atualizados!'+sLineBreak+'Confira a numeração das notas posteriores para garantir que não pulou nenhum número.', mtInformation, [mbOK], 0);
  end;
  vComponenteConfigurado := False;
  AjustarControlesTela('NFE');
end;

procedure TFrmManNotaFiscalEmitida.dbcbbNF_CLIENTEExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCliente;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitida.dbcbbNF_CLIENTEPropertiesChange(
  Sender: TObject);
begin
  inherited;
  edtNomeFantasiaApelido.Clear;
  edtCNPJCPF.Clear;
  edtIERG.Clear;
  edtEndereco.Clear;
  edtNumero.Clear;
  edtBairro.Clear;
  edtCidade.Clear;
  edtUF.Clear;
  edtCEP.Clear;
end;

procedure TFrmManNotaFiscalEmitida.dbcbbNF_FINALIDADEExit(Sender: TObject);
begin
  inherited;
  AjustarControlesTela('DOC.REF');
end;

procedure TFrmManNotaFiscalEmitida.dbcbbNF_FORNECEDORExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosFornecedor;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitida.dbcbbNF_FORNECEDORPropertiesChange(
  Sender: TObject);
begin
  inherited;
  edtFor_FantasiaApelido.Clear;
  edtFor_CNPJCPF.Clear;
  edtFor_IERG.Clear;
  edtFor_Endereco.Clear;
  edtFor_Numero.Clear;
  edtFor_Bairro.Clear;
  edtFor_Cidade.Clear;
  edtFor_UF.Clear;
  edtFor_CEP.Clear;
end;

procedure TFrmManNotaFiscalEmitida.dbcbbNF_STATUS_NFEExit(Sender: TObject);
begin
  inherited;
  if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNF_MODELO.AsString = '65') then
  begin
    if (vStatusAnt <> DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNF_STATUS.AsString) then
      raise Exception.Create('Operação inválida.');
  end;
end;

procedure TFrmManNotaFiscalEmitida.dbcbbNF_TRANSPORTADORExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosTransportador;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitida.dbedtNFE_CHAVE_ACESSOButtonClick(Sender: TObject);
var
  vChave: string;
  I: Integer;
begin
  vChave := '';
  if not InputQuery('Digite a nova chave', 'Chave da NF-e:', vChave) then
    Exit;

  // mantém SOMENTE números
  vChave := StringReplace(vChave, ' ', '', [rfReplaceAll]);
  for I := Length(vChave) downto 1 do
    if not CharInSet(vChave[I], ['0'..'9']) then
      Delete(vChave, I, 1);

  if vChave = '' then
    Exit;

  // opcional: valida tamanho da chave NF-e (44 dígitos)
  if Length(vChave) <> 44 then
  begin
    MessageDlg('A chave da NF-e deve conter 44 números.', mtWarning, [mbOK], 0);
    Exit;
  end;

  if DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL.State in [dsEdit, dsInsert] then
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CHAVE_ACESSO.AsString := vChave;
end;


procedure TFrmManNotaFiscalEmitida.dbedtNFE_CNFButtonClick(
  Sender: TObject);
var
  vChave: string;
  I: Integer;
begin
  vChave := '';
  if not(InputQuery('Digite o novo Código Chave (cNF)', 'Código Chave (cNF):', vChave)) then
    Exit;

  // mantém SOMENTE números
  vChave := StringReplace(vChave, ' ', '', [rfReplaceAll]);

  for I := Length(vChave) downto 1 do
    if not CharInSet(vChave[I], ['0'..'9']) then
      Delete(vChave, I, 1);

  if vChave = '' then
    Exit;

  if DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL.State in [dsEdit, dsInsert] then
  begin
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CNF.AsString := vChave;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFE.Post;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFE.Edit;
  end;
end;

procedure TFrmManNotaFiscalEmitida.dbedtNF_FORMA_PAGTOButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString = '65') then
      FrmPesquisar := TFrmPesquisar.Create(Self, UClassFormaPagto.RetornarQueryPesquisa('NFCE'), 640, 400)
    else
      FrmPesquisar := TFrmPesquisar.Create(Self, UClassFormaPagto.RetornarQueryPesquisa('NFE'), 640, 400);

    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Forma Pagamento';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_FORMA_PAGTO.AsInteger := DMFormaPagto.fdqryPESQUISA_FORMA_PAGTOFPG_ID.AsInteger;
        CarregarDadosFormaPagto;
      end
      else
         dbedtNF_FORMA_PAGTO.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassFormaPagto.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitida.dbedtNF_FORMA_PAGTOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosFormaPagto;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitida.dbedtNF_FORMA_PAGTOKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((Key = VK_RETURN) and (dbedtNF_FORMA_PAGTO.Text = EmptyStr)) then
    dbedtNF_FORMA_PAGTOButtonClick(self);
end;

procedure TFrmManNotaFiscalEmitida.dbedtNF_NATUREZA_OPERACAOButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassNaturezaOperacao.RetornarQueryPesquisa('E'), 800, 500);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Natureza Operação';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger := DMNaturezaOperacao.fdqryPESQUISA_NAT_OPNOP_ID.AsInteger;
        CarregarDadosNatOp;
      end;
    finally
      FrmPesquisar.Release;
      UClassNaturezaOperacao.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitida.dbedtNF_NATUREZA_OPERACAOExit(
  Sender: TObject);
begin
  inherited;
  try
    CarregarDadosNatOp;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitida.dbedtNF_NATUREZA_OPERACAOKeyDown(
  Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((Key = VK_RETURN) and (dbedtNF_NATUREZA_OPERACAO.Text = EmptyStr)) then
    dbedtNF_NATUREZA_OPERACAOButtonClick(self);
end;

procedure TFrmManNotaFiscalEmitida.dbedtNF_NFE_REFERENCIADAExit(
  Sender: TObject);
begin
  inherited;
  try
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NFE_REFERENCIADA.AsString <> EmptyStr)
     and (Length(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NFE_REFERENCIADA.AsString) <> 44)
    then
    begin
      dbedtNFE_CHAVE_ACESSO.Clear;
      dbedtNFE_CHAVE_ACESSO.SetFocus;
      raise Exception.Create('Chave de acesso deve possuir 44 caracteres  - VERIFIQUE');
    end;
//    CarregarDadosDocReferenciado;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitida.dbedtNF_NUMEROButtonClick(Sender: TObject);
var
  vObjAuditoria: TAuditoria;
  NumeroAnterior: String;
begin
  inherited;
  try
    if (DmNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NUMERO.asString <> '') and (MessageBox(handle, 'Nota Fiscal já possui uma numeração!' + sLineBreak + 'Deseja Buscar um novo Número?', 'Confirmar Alteração de Numeração de Documento Fiscal', mb_yesno + MB_ICONQUESTION + MB_DEFBUTTON2) <> ID_YES) then
        exit;

    NumeroAnterior := DmNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NUMERO.asString;
    BuscarNumero;
    vObjAuditoria := TAuditoria.Create;
    try
        vObjAuditoria.AudTabela      := 'TB_NOTA_FISCAL';
        vObjAuditoria.AudIdRegistro  :=  DmNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.asString;
        vObjAuditoria.AudSeq          := TGlobal.GetInstance.proximoID('TB_AUDITORIA', False);
        vObjAuditoria.AudDescRegistro := 'NF: ' + DmNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.asString;
        vObjAuditoria.AudTabelaDesc  :=  'NOTA FISCAL EMITIDA';
        vObjAuditoria.AudCampo       := 'NF_NUMERO';
        vObjAuditoria.AudCampoDesc   := 'Número Nota Fiscal';
        vObjAuditoria.AudValorAntigo := NumeroAnterior;
        vObjAuditoria.AudValorNovo   := DmNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NUMERO.asString;
        vObjAuditoria.AudAcao        := 'A';
        vObjAuditoria.AudDtAcao      := getDate;
        vObjAuditoria.AudDtLancamento := getNow;
        vObjAuditoria.AudUsuario      := TGlobal.GetInstance.UsuId;
        IncluirRegistroAuditoria(vObjAuditoria, DMBase.fdtrnsBase);
        IncluirRegistroAuditoriaItem(vObjAuditoria, DMBase.fdtrnsBase);
    finally
        FreeAndNil(vObjAuditoria);
    end;

  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitida.dbedtNF_NUMEROClick(Sender: TObject);
var
  vObjAuditoria: TAuditoria;
  NumeroAnterior: String;
begin
  inherited;
  try
    if (DmNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NUMERO.asString <> '') and (MessageBox(handle, 'Nota Fiscal já possui uma numeração!' + sLineBreak + 'Deseja Buscar um novo Número?', 'Confirmar Alteração de Numeração de Documento Fiscal', mb_yesno + MB_ICONQUESTION + MB_DEFBUTTON2) <> ID_YES) then
        exit;

    NumeroAnterior := DmNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NUMERO.asString;
    BuscarNumero;
    vObjAuditoria := TAuditoria.Create;
    try
        vObjAuditoria.AudTabela      := 'TB_NOTA_FISCAL';
        vObjAuditoria.AudIdRegistro  :=  DmNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.asString;
        vObjAuditoria.AudSeq          := TGlobal.GetInstance.proximoID('TB_AUDITORIA', False);
        vObjAuditoria.AudDescRegistro := 'NF: ' + DmNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.asString;
        vObjAuditoria.AudTabelaDesc  :=  'NOTA FISCAL EMITIDA';
        vObjAuditoria.AudCampo       := 'NF_NUMERO';
        vObjAuditoria.AudCampoDesc   := 'Número Nota Fiscal';
        vObjAuditoria.AudValorAntigo := NumeroAnterior;
        vObjAuditoria.AudValorNovo   := DmNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NUMERO.asString;
        vObjAuditoria.AudAcao        := 'A';
        vObjAuditoria.AudDtAcao      := getDate;
        vObjAuditoria.AudDtLancamento := getNow;
        vObjAuditoria.AudUsuario      := TGlobal.GetInstance.UsuId;
        IncluirRegistroAuditoria(vObjAuditoria, DMBase.fdtrnsBase);
        IncluirRegistroAuditoriaItem(vObjAuditoria, DMBase.fdtrnsBase);
    finally
        FreeAndNil(vObjAuditoria);
    end;

  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitida.dbedtNF_NUMEROKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key =  VK_RETURN) and (dbedtNF_NUMERO.Text = EmptyStr) then
    dbedtNF_NUMEROButtonClick(sender);
end;

procedure TFrmManNotaFiscalEmitida.dbedtNF_VALOR_RECEBIDO_DINHEIROExit(
  Sender: TObject);
begin
  inherited;
  UClassNotaFiscalEmitida.CalcularValorNotaFiscal(Acao);
end;

procedure TFrmManNotaFiscalEmitida.dbedtNF_CLIENTEButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassCliente.RetornaQueryPesquisa, 800, 600);
  FrmPesquisar.Caption := Self.Caption + 'Clientes';
  try
    if frmPesquisar.ShowModal = mrOk then
    begin
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger := DMCliente.fdqryPESQUISA_CLIENTECLI_ID.AsInteger;
      CarregarDadosCliente;
    end;
  finally
    FrmPesquisar.Release;
    UClassCliente.FecharQueryPesquisa;
  end;
end;

procedure TFrmManNotaFiscalEmitida.dbedtNF_CLIENTEExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCliente;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitida.dbedtNF_CLIENTEKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtNF_CLIENTE.text = EmptyStr) then
    dbedtNF_CLIENTEButtonClick(self);
end;

procedure TFrmManNotaFiscalEmitida.edtCFOPImpButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassCFOP.RetornarQueryPesquisa(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ENTRADA_SAIDA.AsString), 600, 400);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'CFOP';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCFOPImp.Text := UClassCFOP.RetornarQueryPesquisa(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ENTRADA_SAIDA.AsString).FieldByName('cfop_codigo').AsString;
      end;
    finally
      FrmPesquisar.Release;
      UClassCFOP.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitida.edtCFOPImpExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCFOP;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitida.edtIdNfImpExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosNotaimportada;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitida.edtIdNfImpKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (not(TGlobal.GetInstance.VerificarCaracterNumerais(key))) then
    key := #0;
end;

procedure TFrmManNotaFiscalEmitida.edtPesquisarChaveAcessoButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassNotaFiscalEmitida.RetornarQueryPesquisa(EmptyStr), 800, 500);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Nota Fiscal';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtPesquisarChaveAcesso.Text := DMNotaFiscalEmitida.fdqryPESQUISA_NOTA_FISCALNFE_CHAVE_ACESSO.AsString;
        if ((DMNotaFiscalEmitida.fdqryPESQUISA_NOTA_FISCALNFE_CHAVE_ACESSO.AsString <> EmptyStr) and
           (Length(DMNotaFiscalEmitida.fdqryPESQUISA_NOTA_FISCALNFE_CHAVE_ACESSO.AsString) = 44))
        then
        begin
          //incluo as chaves de acesso referenciada
          UClassNotaFiscalEmitida.IncluirNotaReferenciada(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger,
                                                          DMNotaFiscalEmitida.fdqryPESQUISA_NOTA_FISCALNFE_CHAVE_ACESSO.AsString);

          DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_REF.Refresh;
          edtPesquisarChaveAcesso.Clear;
        end;
      end;
    finally
      FrmPesquisar.Release;
      UClassNotaFiscalEmitida.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitida.edtPesquisarChaveAcessoExit(Sender: TObject);
begin
  inherited;
  try
    if ((edtPesquisarChaveAcesso.Text <> EmptyStr)
     and (Length(edtPesquisarChaveAcesso.Text) = 44))
    then
    begin
      //incluo as chaves de acesso referenciada
      UClassNotaFiscalEmitida.IncluirNotaReferenciada(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger,
                                                      edtPesquisarChaveAcesso.Text);

      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_REF.Refresh;
      edtPesquisarChaveAcesso.Clear;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitida.ExpandirAgrupamentos1Click(Sender: TObject);
begin
  inherited;
  cxgrdbtblvwItens.DataController.Groups.FullExpand;
  cxgrdbtblvwItens.ViewData.Expand(True);
end;

procedure TFrmManNotaFiscalEmitida.ExportarHTMLClick(Sender: TObject);
begin
  inherited;
  ExportGridToHTML('Itens Nota Fiscal: ' + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsString + '.html', cxgrdItensNotaFiscal, False);
  ShellExecute(Handle, 'open', pchar('Itens Nota Fiscal: ' + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsString + '.html'), nil, nil, SW_SHOW);
end;


procedure TFrmManNotaFiscalEmitida.ExportarrExcelClick(Sender: TObject);
begin
  inherited;
  ExportGridToExcel('Itens Nota Fiscal: ' + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsString + '.xls', cxgrdItensNotaFiscal, False);
  ShellExecute(Handle, 'open', pchar('Itens Nota Fiscal: ' + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsString + '.xls'), nil, nil, SW_SHOW);
end;

procedure TFrmManNotaFiscalEmitida.ExportarTexto1Click(Sender: TObject);
begin
  inherited;
  ExportGridToText('Itens Nota Fiscal: ' + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsString + '.txt', cxgrdItensNotaFiscal, False);
  ShellExecute(Handle, 'open', pchar('Itens Nota Fiscal: ' + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsString + '.txt'), nil, nil, SW_SHOW);
end;

procedure TFrmManNotaFiscalEmitida.FecharGrupos1Click(Sender: TObject);
begin
  inherited;
  cxgrdbtblvwItens.DataController.Groups.FullCollapse;
  cxgrdbtblvwItens.ViewData.Collapse(True);
end;

procedure TFrmManNotaFiscalEmitida.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  FreeAndNil(vNaturezaOperacao);
  FreeAndNil(vFormaPagto);
  if (DMAuditoria.fdqryAUDITORIA_REGISTRO.Active) then
    DMAuditoria.fdqryAUDITORIA_REGISTRO.Close;
  DMNotaFiscalEmitida.fdqryLISTA_INTERMEDIADOR.Close;
  DMNotaFiscalEmitida.fdqryLISTA_LOCAL_EMBARQUE.Close;
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_REF.Close;
  DMCidade.fdqryLISTA_ESTADO.Close;
end;

procedure TFrmManNotaFiscalEmitida.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (pgcManutencao.ActivePage = tsDadosPrincipais) then
  begin
    if (Key = VK_F9) and (btnLancarItens.Enabled) then
      btnLancarItens.Click;
  end
  else
  if (pgcManutencao.ActivePage = tsItens) then
  begin
    if (Key = VK_F2) and (btnIncluirItem.Enabled) then
      btnIncluirItem.Click
    else
    if (Key = VK_F3) and (btnAlterarItem.Enabled)then
      btnAlterarItem.Click
    else
    if (Key = VK_F4) and (btnVisualizarItem.Enabled) then
      btnVisualizarItem.Click
    else
    if (Key = VK_F5) and (btnAtualizaNCM.Enabled) then
      btnAtualizaNCM.Click
    else
    if (Key = VK_F10) and (btnExcluirItem.Enabled) then
      btnExcluirItem.Click
    else
    if (Key = VK_F8) then //and pgcNFe. then
      ImportarNFCe
    else
    if (Key = VK_F11) then
      ImportarCupomfiscal
    else
    if (Key = VK_F7) then
      ImportarPreVenda
    else
    if (Key = VK_F9) and (btnLancarFinanceiro.Visible) then
      btnLancarFinanceiro.Click;
  end
  else
  if (pgcManutencao.ActivePage = tsFinanceiro) then
  begin
    if (Key = VK_F2) and (btnIncluirCheque.Enabled) then
    begin
      btnIncluirCheque.SetFocus;
      btnIncluirCheque.Click;
    end
    else
    if (Key = VK_F3) and (btnAlterarCheque.Enabled)then
    begin
      btnAlterarCheque.SetFocus;
      btnAlterarCheque.Click;
    end
    else
    if (Key = VK_F4) and (btnVisualizarCheque.Enabled) then
    begin
      btnVisualizarCheque.SetFocus;
      btnVisualizarCheque.Click;
    end
    else
    if (Key = VK_F10) and (btnExcluirCheque.Enabled) then
    begin
      btnExcluirCheque.SetFocus;
      btnExcluirCheque.Click;
    end
    else
    if (Key = VK_F7) and (btnLimparFinanceiro.Enabled) then
    begin
      btnLimparFinanceiro.SetFocus;
      btnLimparFinanceiro.Click;
    end
    else
    if (Key = VK_F8) and (btnFaturar.Enabled) then
    begin
      btnFaturar.SetFocus;
      btnFaturar.Click;
    end;
  end
  else
  if (pgcManutencao.ActivePage = tsNFE) then
  begin
    if (Shift = [ssAlt]) and (UpperCase(char(key)) = 'G')then
    begin
      dbcbbNF_STATUS_NFE.Enabled := not(dbcbbNF_STATUS_NFE.Enabled);
    end
    else
    if (Key = VK_F2) and (btnGerar.Enabled) then
    begin
      btnGerar.SetFocus;
      btnGerar.Click;
    end
    else
    if (Key = VK_F3) and (btnAssinar.Enabled)then
    begin
      btnAssinar.SetFocus;
      btnAssinar.Click;
    end
    else
    if (Key = VK_F4) and (btnValidar.Enabled) then
    begin
      btnValidar.SetFocus;
      btnValidar.Click;
    end
    else
    if (Key = VK_F5) and (btnTransmitir.Enabled) then
    begin
      btnTransmitir.SetFocus;
      btnTransmitir.Click;
    end
    else
    if (Key = VK_F8) and (btnImprimir.Enabled) then
    begin
      btnImprimir.SetFocus;
      btnImprimir.Click;
    end
    else
    if (Key = VK_F9) and (btnEnviarEmail.Enabled) then
    begin
      btnEnviarEmail.SetFocus;
      btnEnviarEmail.Click;
    end
    else
    if (Key = VK_F11) and (btnBoleto.Enabled) then
    begin
      btnBoleto.SetFocus;
      btnBoleto.Click;
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitida.FormShow(Sender: TObject);
begin
  inherited;
  try
    // Abrir layout Grade Salva
    if FileExists(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini') then
      cxgrdbtblvwItens.RestoreFromIniFile(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini');
    //    .......................................................................................................................
    UClassNotaFiscalEmitida.IniciarCadastro(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
    AjustarControlesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitida.ImportarCupomfiscal;
begin
  AbrirFormularioManutencaoCupom('ECF');
  UClassNotaFiscalEmitida.AtualizarQueryListaItens(ParametroAbertura);
  UClassNotaFiscalEmitida.CalcularValorNotaFiscal(Acao);
end;

procedure TFrmManNotaFiscalEmitida.ImportarNFCe;
begin
  AbrirFormularioManutencaoCupom('NFCE');
  UClassNotaFiscalEmitida.AtualizarQueryListaItens(ParametroAbertura);
  UClassNotaFiscalEmitida.CalcularValorNotaFiscal(Acao);
end;

procedure TFrmManNotaFiscalEmitida.ImportarPreVenda;
var
  pAberturaSelRecebimentos: TParametro;
begin
  inherited;
  // Verifica se Cliente foi informado
  if (not(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger > 0)) then
  begin
    MessageDlg('Antes de Selecionar as Pré-Venda informe o Cliente!', mtInformation, [mbYes], 0);
    Exit;
  end;

  // Abre Formulário de Seleção de Recebimentos
  pAberturaSelRecebimentos.pInteger01 := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
  pAberturaSelRecebimentos.pInteger02 := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger;
  frmManOrcamentoSel := TfrmManOrcamentoSel.Create(Self, '', pAberturaSelRecebimentos);
  try
    frmManOrcamentoSel.ShowModal;
    // Abrir Query dos ítens
    UClassNotaFiscalEmitida.AbrirQueryListaItens(ParametroAbertura);
    // Atualizar os valores do bordero
    UClassNotaFiscalEmitida.CalcularValorNotaFiscal(Acao);
  finally
    frmManOrcamentoSel.Release;
  end;
  //cxgrdRecebimentos.SetFocus;
end;

procedure TFrmManNotaFiscalEmitida.ImprimirDadosClick(Sender: TObject);
begin
  inherited;
  dxComponentPrinterLink1.PDFExportOptions.Title := 'Itens Nota Fiscal: ' + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsString;
  dxComponentPrinterLink1.PDFExportOptions.DefaultFileName := 'Itens Nota Fiscal: ' + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsString;
  dxComponentPrinterLink1.Preview;
end;

procedure TFrmManNotaFiscalEmitida.mniImportarCupomF111Click(Sender: TObject);
begin
  inherited;
  ImportarCupomfiscal;
end;

procedure TFrmManNotaFiscalEmitida.mniImportarNFCeF81Click(Sender: TObject);
begin
  inherited;
  ImportarNFCe;
end;

procedure TFrmManNotaFiscalEmitida.mniImportarPrVenda1Click(Sender: TObject);
begin
  inherited;
  ImportarPreVenda;
end;

procedure TFrmManNotaFiscalEmitida.pgcManutencaoChange(Sender: TObject);
begin
  inherited;
  try
    btnAtualizaNCM.Visible := False;
    if (pgcManutencao.ActivePage = tsNFE) then
    begin
      AjustarControlesTela('NFE')
    end
    else
    if (pgcManutencao.ActivePage = tsAuditoria) then
    begin
      // Abrir Query Auditoria
      UClassAuditoria.AbrirQueryAuditoriaRegistro('TB_NOTA_FISCAL', DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsString, DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida);
    end;
    if (pgcManutencao.ActivePage = tsOutrasInformacoes) then
    begin
      AjustarControlesTela('DOC.REF');
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitida.pgcNFeChange(Sender: TObject);
begin
  inherited;
  if (pgcNFe.ActivePage = tsXMLNFe) and (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_XML.AsString <> EmptyStr) then
  begin
    UClassNotaFiscalEmitida.LoadXML(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_XML.AsString, wbXML);
  end;
end;

procedure TFrmManNotaFiscalEmitida.RestaurarGradeDefault1Click(Sender: TObject);
begin
  inherited;
  try
    vHint := TGlobal.GetInstance.MensagemAviso('ARQUIVO DE CONFIGURAÇÃO DELETADO', 2000);
    DeleteFile(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini');
  finally
    FreeAndNil(vHint);
  end;
end;

procedure TFrmManNotaFiscalEmitida.SalvarGrade1Click(Sender: TObject);
begin
  inherited;
  try
    vHint := TGlobal.GetInstance.MensagemAviso('GRADE SALVA COM SUCESSO', 1500);
    if not(DirectoryExists(ExtractFilePath(Application.ExeName) + '\Grids')) then
      CreateDir(ExtractFilePath(Application.ExeName) + '\Grids');

    cxgrdbtblvwItens.StoreToIniFile(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini');
  finally
    FreeAndNil(vHint);
  end;
end;

procedure TFrmManNotaFiscalEmitida.SpeedButton1Click(Sender: TObject);
var
  vObjAuditoria: TAuditoria;
  NumeroAnterior: String;
begin
  inherited;
  try
    if (DmNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NUMERO.asString <> '') and (MessageBox(handle, 'Nota Fiscal já possui uma numeração!' + sLineBreak + 'Deseja Buscar um novo Número?', 'Confirmar Alteração de Numeração de Documento Fiscal', mb_yesno + MB_ICONQUESTION + MB_DEFBUTTON2) <> ID_YES) then
        exit;

    NumeroAnterior := DmNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NUMERO.asString;
    BuscarNumero;
    vObjAuditoria := TAuditoria.Create;
    try
        vObjAuditoria.AudTabela      := 'TB_NOTA_FISCAL';
        vObjAuditoria.AudIdRegistro  :=  DmNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.asString;
        vObjAuditoria.AudSeq          := TGlobal.GetInstance.proximoID('TB_AUDITORIA', False);
        vObjAuditoria.AudDescRegistro := 'NF: ' + DmNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.asString;
        vObjAuditoria.AudTabelaDesc  :=  'NOTA FISCAL EMITIDA';
        vObjAuditoria.AudCampo       := 'NF_NUMERO';
        vObjAuditoria.AudCampoDesc   := 'Número Nota Fiscal';
        vObjAuditoria.AudValorAntigo := NumeroAnterior;
        vObjAuditoria.AudValorNovo   := DmNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NUMERO.asString;
        vObjAuditoria.AudAcao        := 'A';
        vObjAuditoria.AudDtAcao      := getDate;
        vObjAuditoria.AudDtLancamento := getNow;
        vObjAuditoria.AudUsuario      := TGlobal.GetInstance.UsuId;
        IncluirRegistroAuditoria(vObjAuditoria, DMBase.fdtrnsBase);
        IncluirRegistroAuditoriaItem(vObjAuditoria, DMBase.fdtrnsBase);
    finally
        FreeAndNil(vObjAuditoria);
    end;

  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitida.btnAlterarClienteClick(Sender: TObject);
var
  vAberturaCliente: TParametro;
begin
  inherited;

  ActiveControl := nil;

  if not (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger > 0) then
    Exit;

  vAberturaCliente.pInteger01 := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger;

  try
    FrmManCliente := TFrmManCliente.Create(Self, 'A', vAberturaCliente);
    try
      FrmManCliente.ShowModal;
    finally
      FrmManCliente.Release;
      FrmManCliente := nil;
    end;

    // Não use Refresh com a query fechada.
    UClassCliente.RetornaQueryPesquisa;

    CarregarDadosCliente;

  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;

  if dbedtNF_CLIENTE.Enabled then
    dbedtNF_CLIENTE.SetFocus;
end;

procedure TFrmManNotaFiscalEmitida.btnAlterarFormaPagtoClick(Sender: TObject);
var
  vAberturaFormaPgto: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_FORMA_PAGTO.AsInteger > 0))then
    Exit;
  vAberturaFormaPgto.pInteger01 := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_FORMA_PAGTO.AsInteger;
  try
    FrmManFormaPagto := TFrmManFormaPagto.Create(Self, 'A', vAberturaFormaPgto);
    FrmManFormaPagto.ShowModal;
  finally
    FrmManFormaPagto.Release;
  end;
end;

procedure TFrmManNotaFiscalEmitida.btnAlterarFornecedorClick(Sender: TObject);
var
  vAberturaFornecedor: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_FORNECEDOR.AsInteger > 0))then
    Exit;
  vAberturaFornecedor.pInteger01 := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_FORNECEDOR.AsInteger;
  try
    FrmManFornecedor := TFrmManFornecedor.Create(Self, 'A', vAberturaFornecedor);
    FrmManFornecedor.ShowModal;
  finally
    FrmManFornecedor.Release;
    dbcbbNF_FORNECEDOR.SetFocus;
  end;
  DMFornecedor.fdqryPESQUISA_FORNECEDOR.Refresh;
end;

function TFrmManNotaFiscalEmitida.ValidarCampos(var mensagem: string; pSituacao: string): Boolean;
begin
  if (pSituacao = 'ITENS') then
  begin
    if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'NUMERO', DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NUMERO.AsString)) then
    begin
      pgcManutencao.ActivePage := tsDadosPrincipais;
      dbedtNF_NUMERO.SetFocus;
      Result := False;
      Exit;
    end;
    if (vNaturezaOperacao.NopDestinatarioRemetente = 'C')
     and not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CLIENTE', DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsString)) then
    begin
      pgcManutencao.ActivePage := tsDadosPrincipais;
      dbedtNF_CLIENTE.SetFocus;
      Result := False;
      Exit;
    end;
    if (vNaturezaOperacao.NopDestinatarioRemetente = 'F')
     and not(TGlobal.GetInstance.ValidarCampos(mensagem, 'FORNECEDOR', DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_FORNECEDOR.AsString)) then
    begin
      pgcManutencao.ActivePage := tsDadosPrincipais;
      dbcbbNF_FORNECEDOR.SetFocus;
      Result := False;
      Exit;
    end;
  end;
  if (pSituacao = 'GRAVAR') or (pSituacao = 'FINANCEIRO') then
  begin
    if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.RecordCount = 0) then
    begin
      mensagem := 'Não lançado nenhum Item na Nota Fiscal - VERIFIQUE';
      AjustarControlesTela('ITENS');
      Result := False;
      Exit;
    end;
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_FINALIDADE.AsInteger = 1) and (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsFloat <= 0) then
    begin
      mensagem := 'Nota Fiscal não pode ter valor menor ou igual a zero - VERIFIQUE';
      pgcManutencao.ActivePage := tsDadosPrincipais;
      Result := False;
      Exit;
    end;
    if (vNaturezaOperacao.NopDestinatarioRemetente = 'C')
     and not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CLIENTE', DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsString)) then
    begin
      pgcManutencao.ActivePage := tsDadosPrincipais;
      dbedtNF_CLIENTE.SetFocus;
      Result := False;
      Exit;
    end;
    if (vNaturezaOperacao.NopDestinatarioRemetente = 'F')
     and not(TGlobal.GetInstance.ValidarCampos(mensagem, 'FORNECEDOR', DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_FORNECEDOR.AsString)) then
    begin
      pgcManutencao.ActivePage := tsDadosPrincipais;
      dbcbbNF_FORNECEDOR.SetFocus;
      Result := False;
      Exit;
    end;
  end;
  if (pSituacao = 'GRAVAR') then
  begin
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_FINALIDADE.AsInteger = 1)
       and (vNaturezaOperacao.NopGeraFinanceiro = 'S')
       and (DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.RecordCount = 0)
    then
    begin
      AjustarControlesTela('FINANCEIRO');
      mensagem := 'Não gerado financeiro da Nota Fiscal - VERIFIQUE';
      Result := False;
      Exit;
    end;

    if (Copy(vNaturezaOperacao.NopCfop, 1, 1) = '7') then
    begin
      if not(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_PESO_BRUTO.AsCurrency > 0) then
      begin
        mensagem := 'PESO BRUTO não pode ser vazio para NF-e do EXTERIOR. Verifique!';
        pgcManutencao.ActivePage := tsDadosPrincipais;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ALTERAR_DADOS_VOLUME.AsString := 'S';
        dbedtNF_PESO_BRUTO.SetFocus;
        Result := False;
        Exit;
      end;

      if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'LOCAL DE EMBARQUE EXTERIOR', DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_LOCAL_EMBARQUE.AsString)) then
      begin
        pgcManutencao.ActivePage := tsOutrasInformacoes;
        dbcbbNF_LOCAL_EMBARQUE.SetFocus;
        Result := False;
        Exit;
      end;
    end;

//    if (vNaturezaOperacao.NopGeraFinanceiro = 'S') and (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsCurrency <> DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_TOTAL_FINANCEIRO.AsCurrency) then
//    begin
//      mensagem := 'Valor Total da Nota Fiscal diferente do Total de Financeiro - VERIFIQUE';
//      AjustarControlesTela('FINANCEIRO');
//      Result := False;
//      Exit;
//    end;
  end;
  Result := True;
end;

end.


