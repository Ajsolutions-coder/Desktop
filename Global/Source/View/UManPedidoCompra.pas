unit UManPedidoCompra;

interface

uses
  
  UNaturezaOperacaoModel,
  Winapi.Windows, System.SysUtils, System.Classes, StrUtils,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons, Vcl.Graphics,
  Vcl.ExtCtrls, cxEdit, Data.DB,  cxDBEdit, cxGridLevel,
  cxGridDBTableView, cxGrid, cxTextEdit, DateUtils,
  JvDBCombobox, Vcl.Mask, FireDAC.Comp.Client,
  JvDBControls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, cxDBData, cxImageComboBox, dxGDIPlusClasses, cxCurrencyEdit,
  cxGridCustomTableView, cxGridTableView, cxGridCustomView, JvExStdCtrls,
  JvCombobox, JvExMask, JvToolEdit, cxClasses, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, JvBaseEdits, cxGridCustomPopupMenu, cxGridPopupMenu, Vcl.Menus,
  dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon, cxGridExportLink, Winapi.ShellAPI,
  cxButtons, cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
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
  dxSkinscxPCPainter, dxSkinsdxBarPainter, dxSkinsdxRibbonPainter, cxCheckBox,
  cxCalc, System.Actions, Vcl.ActnList, Vcl.PlatformDefaultStyleActnCtrls,
  Vcl.ActnMan, Vcl.ToolWin, Vcl.ActnCtrls, UManNaturezaOperacao,
  UManPagamentoGerar, cxCalendar, dxDateRanges, dxBarBuiltInMenu,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, dxLayoutLookAndFeels,
  dxLayoutContainer, dxLayoutControl, cxImage, cxGridViewLayoutContainer,
  cxGridLayoutView, cxGridDBLayoutView, cxGridCustomLayoutView, cxMemo,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light,
  dxScrollbarAnnotations, dxSkinWXI, cxColorComboBox, cxGridBandedTableView, UParametro;

type
  TFrmManPedidoCompra = class(TFrmManPadrao)
    grpCabecalho: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    lbl10: TLabel;
    dbedtPDC_DT_EMISSAO: TJvDBDateEdit;
    dbcbbPDC_STATUS: TJvDBComboBox;
    dbedtPDC_ID: TcxDBTextEdit;
    lbl5: TLabel;
    dbedtPDC_DT_ENVIO: TJvDBDateEdit;
    lbl6: TLabel;
    dbedtPDC_DT_RECEBIMENTO: TJvDBDateEdit;
    tsAuditoria: TTabSheet;
    pnlAuditoria: TPanel;
    pnlLegenda: TPanel;
    grpLegenda: TGroupBox;
    img7: TImage;
    img1: TImage;
    img2: TImage;
    img3: TImage;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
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
    dbedtPDC_PEDIDO_FORN: TcxDBTextEdit;
    lbl12: TLabel;
    pmOpcoes: TPopupMenu;
    ImprimirDados: TMenuItem;
    ExportarrExcel: TMenuItem;
    ExportarTexto1: TMenuItem;
    ExportarHTML: TMenuItem;
    cxGridPopupMenu1: TcxGridPopupMenu;
    dxComponentPrinter: TdxComponentPrinter;
    dxComponentPrinterLink1: TdxGridReportLink;
    btnAlterarNatOp: TSpeedButton;
    btnIncluirNatOp: TSpeedButton;
    lbl48: TLabel;
    lbl41: TLabel;
    dbedtPDC_NATUREZA_OPERACAO: TJvDBComboEdit;
    dbcbbPDC_NATUREZA_OPERACAO: TcxDBLookupComboBox;
    grpFornecedor: TGroupBox;
    lbl17: TLabel;
    lbl23: TLabel;
    lbl24: TLabel;
    lbl25: TLabel;
    btnAlterarCliente: TSpeedButton;
    btnIncluirCliente: TSpeedButton;
    Label5: TLabel;
    edtIERG: TcxTextEdit;
    edtNomeFantasiaApelido: TcxTextEdit;
    dbedtPDC_FORNECEDOR: TJvDBComboEdit;
    dbcbbPDC_FORNECEDOR: TcxDBLookupComboBox;
    maskCNPJCPF: TcxMaskEdit;
    Label7: TLabel;
    dbedtPDC_NUMERO_NOTA: TcxDBTextEdit;
    tsFinanceiro: TTabSheet;
    tsCustos: TTabSheet;
    pnl1: TPanel;
    pnl3: TPanel;
    Label8: TLabel;
    lbl7: TLabel;
    dbedtPDC_CUSTO_TOTAL: TcxDBCurrencyEdit;
    dbedtPDC_CUSTO_ADICIONAL: TJvDBCalcEdit;
    btnCalcularCustos: TcxButton;
    btnAtualizarCustos: TcxButton;
    pnlFinanceiro: TPanel;
    pnlControleRecebimentos: TPanel;
    lbl8: TLabel;
    dbedtFC_TOTAL_FINANCEIRO: TcxDBCurrencyEdit;
    btnVisualizarPag: TcxButton;
    btnAlterarPag: TcxButton;
    btnExcluirPag: TcxButton;
    btnIncluirPag: TcxButton;
    Panel1: TPanel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    cxDBTextEdit1: TcxDBTextEdit;
    dbedtPRD_DESCRICAO: TcxDBTextEdit;
    edtPesquisaCusto: TcxTextEdit;
    edtEstoqueReservado: TcxTextEdit;
    edtEstoqueIndisponivel: TcxTextEdit;
    edt1: TcxTextEdit;
    dbedtPDC_VALOR_RECEBIDO2: TcxDBCurrencyEdit;
    Label12: TLabel;
    cxstylCor4: TcxStyle;
    cxgrdPagamentos: TcxGrid;
    cxgrdbtblvwPagamentosDBTableView1: TcxGridDBTableView;
    cxgrdbclmnRecebimentosDBTableView1REC_STATUS: TcxGridDBColumn;
    cxgrdbtblvwPagamentosDBTableView1ESP_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnPagamentosDBTableView1PAG_ID: TcxGridDBColumn;
    cxgrdbclmnRecebimentosDBTableView1REC_DOCUMENTO: TcxGridDBColumn;
    cxgrdbtblvwPagamentosDBTableView1PARCELA: TcxGridDBColumn;
    cxgrdbclmnPagamentosDBTableView1PAG_DT_EMISSAO: TcxGridDBColumn;
    cxgrdbclmnRecebimentosDBTableView1REC_DT_VENCIMENTO: TcxGridDBColumn;
    cxgrdbclmnRecebimentosDBTableView1VALOR_DOCUMENTO: TcxGridDBColumn;
    cxgrdbclmnRecebimentosDBTableView1VALOR_ABERTO: TcxGridDBColumn;
    cxgrdPagamentosLevel1: TcxGridLevel;
    pnlTituloItens: TPanel;
    lbl57: TLabel;
    lbl60: TLabel;
    Label15: TLabel;
    dbedtPRD_CODIGO: TcxDBTextEdit;
    dbedtPDCI_DESCRICAO: TcxDBTextEdit;
    edtPesquisa: TcxTextEdit;
    cxgrdItens: TcxGrid;
    cxgrdbtblvwItens: TcxGridDBTableView;
    cxgrdbclmncxgrdbtblvw1PDCI_STATUS: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1PDCI_SEQUENCIA: TcxGridDBColumn;
    cxgrdbtblvwItensPRD_CODIGO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1PDCI_PRODUTO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1PDCI_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1ItensPRD_TIPO_PRODUTO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1PDCI_UNIDADE: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1PDCI_QUANTIDADE: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1PDCI_QTDE_RECEBIDA: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1ItensPDCI_VALOR_UNITARIO: TcxGridDBColumn;
    cxgrdbtblvwItensPDCI_VALOR_UN_RECEBIDO: TcxGridDBColumn;
    cxgrdbtblvwItensPDCI_VALOR_PEDIDO: TcxGridDBColumn;
    cxgrdbtblvwItensPDCI_VALOR_RECEBIDO: TcxGridDBColumn;
    cxgrdbclmnItensPDCI_VALOR_IPI: TcxGridDBColumn;
    cxgrdbtblvwItensPDCI_VALOR_ST: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1ItensPDCI_QTDE_ESTOQUE: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1ESTOQUE_PRODUTO: TcxGridDBColumn;
    cxgrdbclmnItensESTOQUE_RESERVADO: TcxGridDBColumn;
    cxgrdbclmnItensFC_ESTOQUE_DIPONIVEL: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1PRD_ESTOQUE_MINIMO: TcxGridDBColumn;
    cxgrdbtblvwItensPMAR_DESCRICAO: TcxGridDBColumn;
    cxgrdbtblvwItensPDCI_FATOR_CONVERSAO: TcxGridDBColumn;
    cxgrdbtblvwItensPDCI_QTDE_CONVERSAO: TcxGridDBColumn;
    cxgrdlvl1: TcxGridLevel;
    cxgrdbtblvwItensPDCI_TIPO_PRODUTO: TcxGridDBColumn;
    cxgrdbtblvwItensPDCI_FATOR_VOLUME: TcxGridDBColumn;
    cxgrdbtblvwItensPDCI_VOLUME: TcxGridDBColumn;
    cxgrdbtblvwItensPDCI_VOLUME_ITEM: TcxGridDBColumn;
    cxgrdbtblvwItensPDCI_PESO_BRUTO: TcxGridDBColumn;
    cxgrdbtblvwItensPDCI_PESO_LIQUIDO: TcxGridDBColumn;
    cxgrdbtblvwItensPRD_LUCRO: TcxGridDBColumn;
    cxgrdbtblvwItensPESO_BRUTO: TcxGridDBColumn;
    cxgrdbtblvwItensPESO_LIQUIDO: TcxGridDBColumn;
    cxgrdbtblvwItensMETRAGEM_CUBICA: TcxGridDBColumn;
    Panel2: TPanel;
    btnNotaFiscal: TcxButton;
    btnImportar: TcxButton;
    btnExcluirItem: TcxButton;
    btnAlterarItem: TcxButton;
    btnIncluirItem: TcxButton;
    btnVisualizarItem: TcxButton;
    btnReceberTudo: TcxButton;
    lbl13: TLabel;
    Label6: TLabel;
    dbedtPDC_VALOR_PEDIDO: TcxDBCurrencyEdit;
    dbedtPDC_VALOR_RECEBIDO: TcxDBCurrencyEdit;
    pnlButoon: TPanel;
    lblLayout: TLabel;
    ActionToolBar1: TActionToolBar;
    btnLayouts: TcxButton;
    cbbLayout: TcxLookupComboBox;
    btnSalvarLayout: TcxButton;
    actmgrLegenda: TActionManager;
    actREcebido: TAction;
    actParcRecebido: TAction;
    actAberto: TAction;
    btnComposicaoPreco: TcxButton;
    tsLote: TTabSheet;
    Panel6: TPanel;
    grpItens: TGroupBox;
    cxgrdProdLote: TcxGrid;
    cxgrdbtblvwProdLote: TcxGridDBTableView;
    cxgrdbtblvwProdLoteNFI_PRODUTO: TcxGridDBColumn;
    cxgrdbtblvwProdLotePRD_CODIGO: TcxGridDBColumn;
    cxgrdbtblvwProdLotePRD_DESCRICAO: TcxGridDBColumn;
    cxgrdbtblvwProdLoteNFI_UNIDADE: TcxGridDBColumn;
    cxgrdbtblvwProdLoteNFI_QUANTIDADE: TcxGridDBColumn;
    cxgrdbtblvwProdLoteFC_QTDE_FALTANTE: TcxGridDBColumn;
    cxgrdbtblvwProdLoteNFI_QTDE_ESTOQUE: TcxGridDBColumn;
    cxgrdbtblvwProdLoteNFI_FATOR_CONVERSAO: TcxGridDBColumn;
    cxgrdbtblvwProdLoteNFI_QTDE_CONVERSAO: TcxGridDBColumn;
    cxgrdbtblvwProdLoteQTDE_LOTE: TcxGridDBColumn;
    cxGridLevel4: TcxGridLevel;
    grpLotes: TGroupBox;
    cxgrdLotes: TcxGrid;
    cxgrdbtblvwLotes: TcxGridDBTableView;
    cxgrdbtblvwLotesLOT_LOTE: TcxGridDBColumn;
    cxgrdbtblvwLotesLOT_VALIDADE: TcxGridDBColumn;
    cxgrdbtblvwLotesLMOV_QUANTIDADE: TcxGridDBColumn;
    cxGridLevel5: TcxGridLevel;
    pnlControleLote: TPanel;
    btnExcluirLote: TcxButton;
    btnIncluirLote: TcxButton;
    btnLimparLote: TcxButton;
    cxgrdbtblvwItensPRD_REFERENCIA: TcxGridDBColumn;
    Panel3: TPanel;
    lblLayoutsCustos: TLabel;
    ActionToolBar2: TActionToolBar;
    btnLayoutsCustos: TcxButton;
    cbbLayoutCusto: TcxLookupComboBox;
    btnSalvarLayoutCusto: TcxButton;
    btnVendaSugerido: TcxButton;
    btnGondola: TcxButton;
    actSugerido: TAction;
    actLigacao: TAction;
    actAlterado: TAction;
    actPrecoAtual: TAction;
    cxgrdCustoProdutos: TcxGrid;
    cxgrdbtblvwProdutoCustos: TcxGridDBTableView;
    cxgrdbclmnPRDC_SELECIONADO: TcxGridDBColumn;
    cxgrdbtblvwProdutoCustosPRD_CODIGO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw2PRD_DESCRICAO: TcxGridDBColumn;
    cxgrdbtblvwProdutoCustosPRDC_PRECO_CUSTO: TcxGridDBColumn;
    cxgrdbtblvwProdutoCustosPRDC_LUCRO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw2PRDC_PRECO_VENDA: TcxGridDBColumn;
    cxgrdbtblvwProdutoCustosPRDC_CUSTO_ADICIONAL: TcxGridDBColumn;
    cxgrdbtblvwProdutoCustosPRDC_PRECO_CUSTO_NOVO: TcxGridDBColumn;
    cxgrdbtblvwProdutoCustosPRDC_LUCRO_NOVO: TcxGridDBColumn;
    cxgrdbtblvwProdutoCustosPRDC_PRECO_VENDA_NOVO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw2PRDC_PRECO_VENDA_SUG: TcxGridDBColumn;
    cxgrdbtblvwProdutoCustosPRDC_ORIGEM_ITEM: TcxGridDBColumn;
    cxgrdbtblvwProdutoCustosPRDC_EMPRESA: TcxGridDBColumn;
    cxgrdbtblvwProdutoCustosPRDC_PRODUTO: TcxGridDBColumn;
    cxgrdbtblvwProdutoCustosPRDC_SEQUENCIA: TcxGridDBColumn;
    cxgrdbtblvwProdutoCustosPRDC_DT_MOVIMENTO: TcxGridDBColumn;
    cxgrdbtblvwProdutoCustosPRDC_FORNECEDOR: TcxGridDBColumn;
    cxgrdbtblvwProdutoCustosPRDC_ORIGEM: TcxGridDBColumn;
    cxgrdbtblvwProdutoCustosPRDC_ORIGEM_ID: TcxGridDBColumn;
    cxgrdbtblvwProdutoCustosPRDC_SELECIONADO: TcxGridDBColumn;
    cxgrdbtblvwProdutoCustosPRD_STATUS: TcxGridDBColumn;
    cxgrdbtblvwProdutoCustosPRDC_GONDOLA: TcxGridDBColumn;
    cxgrdbtblvwProdutoCustosPRDC_PRECO_VENDA: TcxGridDBColumn;
    cxgrdbtblvwProdutoCustosPRDC_PRECO_CUSTO_LIQ: TcxGridDBColumn;
    cxgrdbtblvwProdutoCustosPRDC_PRECO_CUSTO_COMPRA: TcxGridDBColumn;
    cxgrdbtblvwProdutoCustosPRDC_CUSTO_UN: TcxGridDBColumn;
    cxgrdbtblvwProdutoCustosPRDC_UN_COMPRA: TcxGridDBColumn;
    cxgrdbtblvwProdutoCustosPRDC_VALOR_ST: TcxGridDBColumn;
    cxgrdbtblvwProdutoCustosPRDC_BC_ST: TcxGridDBColumn;
    cxgrdbtblvwProdutoCustosPRDC_BC_FCP_ST: TcxGridDBColumn;
    cxgrdbtblvwProdutoCustosPRDC_VALOR_FCP_ST: TcxGridDBColumn;
    cxgrdbtblvwProdutoCustosPRDC_BASE_CUSTO: TcxGridDBColumn;
    cxgrdbtblvwProdutoCustosPRDC_TIPO_DESC_CUSTO: TcxGridDBColumn;
    cxgrdbtblvwProdutoCustosPRDC_DESCONTO_CUSTO: TcxGridDBColumn;
    cxgrdbtblvwProdutoCustosPRDC_TIPO_DESP_CUSTO: TcxGridDBColumn;
    cxgrdbtblvwProdutoCustosPRDC_DESPESAS_CUSTO: TcxGridDBColumn;
    cxgrdbtblvwProdutoCustosPRDC_TIPO_ST_CUSTO: TcxGridDBColumn;
    cxgrdbtblvwProdutoCustosPRDC_ICMS_ST_CUSTO: TcxGridDBColumn;
    cxgrdbtblvwProdutoCustosPRDC_TIPO_IPI_CUSTO: TcxGridDBColumn;
    cxgrdbtblvwProdutoCustosPRDC_IPI_CUSTO: TcxGridDBColumn;
    cxgrdbtblvwProdutoCustosPRDC_TIPO_FCP_CUSTO: TcxGridDBColumn;
    cxgrdbtblvwProdutoCustosPRDC_FCP_ST_CUSTO: TcxGridDBColumn;
    cxgrdbtblvwProdutoCustosPRDC_BASE_PRECO: TcxGridDBColumn;
    cxgrdbtblvwProdutoCustosPRDC_DESCONTO_PRECO: TcxGridDBColumn;
    cxgrdbtblvwProdutoCustosPRDC_IMPOSTOS_PRECO: TcxGridDBColumn;
    cxgrdbtblvwProdutoCustosPRDC_DESPESAS_PRECO: TcxGridDBColumn;
    cxgrdbtblvwProdutoCustosPRDC_COMISSAO_VENDA: TcxGridDBColumn;
    cxgrdbtblvwProdutoCustosPRDC_LUCRO_DESEJADO: TcxGridDBColumn;
    cxgrdbtblvwProdutoCustosPRDC_TIPO_CALCULO: TcxGridDBColumn;
    cxgrdbtblvwProdutoCustosPRDC_TIPO_IMPOSTO_CUSTO: TcxGridDBColumn;
    cxgrdbtblvwProdutoCustosPRDC_IMPOSTO_CUSTO: TcxGridDBColumn;
    cxgrdbtblvwProdutoCustosPRDC_ICMS_VENDA: TcxGridDBColumn;
    cxgrdbtblvwProdutoCustosPRDC_CASAS_DECIMAIS: TcxGridDBColumn;
    cxgrdbtblvwProdutoCustosPRDC_BASE_CUSTO_VALOR: TcxGridDBColumn;
    cxgrdbtblvwProdutoCustosPRD_USAR_LIGACAO: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    fdqryLAYOUT_CUSTO: TFDQuery;
    fdqryLAYOUT_CUSTOLAY_ID: TIntegerField;
    fdqryLAYOUT_CUSTOLAY_STATUS: TStringField;
    fdqryLAYOUT_CUSTOLAY_GRID: TStringField;
    fdqryLAYOUT_CUSTOLAY_GRID_DESCRICAO: TStringField;
    fdqryLAYOUT_CUSTOLAY_DESCRICAO: TStringField;
    fdqryLAYOUT_CUSTOLAY_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryLAYOUT_CUSTOLAY_TODOS: TStringField;
    fdqryLAYOUT_CUSTOLAY_IMP_ORIENTACAO: TStringField;
    fdqryLAYOUT_CUSTOLAY_IMP_AJUSTAR: TStringField;
    fdqryLAYOUT_CUSTOLAY_LAYOUT: TBlobField;
    fdqryLAYOUT_CUSTOLAY_USUARIO: TIntegerField;
    fdqryLAYOUT_CUSTOLAY_PADRAO: TStringField;
    fdqryLAYOUT_CUSTOLAY_IMP_TITULO_ESQ: TBlobField;
    fdqryLAYOUT_CUSTOLAY_IMP_TITULO_CENTRO: TBlobField;
    fdqryLAYOUT_CUSTOLAY_IMP_TITULO_DIR: TBlobField;
    fdqryLAYOUT_CUSTOLAY_IMP_FONT: TStringField;
    fdqryLAYOUT_CUSTOLAY_IMP_FONT_SIZE: TIntegerField;
    fdqryLAYOUT_CUSTOLAY_IMP_FONT_STYLE: TIntegerField;
    fdqryLAYOUT_CUSTOLAY_IMP_FONT_COR: TStringField;
    fdqryLAYOUT_CUSTOLAY_IMP_PADRAO: TStringField;
    fdqryLAYOUT_CUSTOLAY_IMP_BACKGROUND: TStringField;
    fdqryLAYOUT_CUSTOLAY_IMP_COR_GRID: TStringField;
    fdqryLAYOUT_CUSTOUSU_NOME: TStringField;
    dsLAYOUT_CUSTO: TDataSource;
    cxgrdbtblvwProdutoCustosPRDC_MOEDA: TcxGridDBColumn;
    cxgrdbtblvwProdutoCustosMD_DESCRICAO: TcxGridDBColumn;
    cxgrdbtblvwProdutoCustosPDCI_QTDE_RECEBIDA: TcxGridDBColumn;
    cxGridPopupMenu2: TcxGridPopupMenu;
    btnIncluirLocal: TSpeedButton;
    btnAlterarLocal: TSpeedButton;
    Label23: TLabel;
    dbedtNF_LOCAL_ESTOQUE: TJvDBComboEdit;
    dbcbbNF_LOCAL_ESTOQUE: TcxDBLookupComboBox;
    pmExcluir: TPopupMenu;
    mniExcluirtodosqtdezerada1: TMenuItem;
    tsObservacao: TTabSheet;
    pnlObservacoes: TPanel;
    dbmmoPDC_OBSERVACAO: TcxDBMemo;
    cxgrdbtblvwProdutoCustosPDCI_VALOR_RECEBIDO: TcxGridDBColumn;
    cxgrdbtblvwProdutoCustosPRD_UN_VENDA: TcxGridDBColumn;
    cxgrdbtblvwProdutoCustosPDCI_QTDE_ESTOQUE: TcxGridDBColumn;
    cxgrdbtblvwProdutoCustosPRD_PRECO_CUSTO: TcxGridDBColumn;
    cxgrdbtblvwProdutoCustosPRD_LUCRO: TcxGridDBColumn;
    pmLote: TPopupMenu;
    mniSelecionarLote1: TMenuItem;
    cxgrdbtblvwItensPDCI_DESCONTO: TcxGridDBColumn;
    pmAlterar: TPopupMenu;
    miDescontoPedido: TMenuItem;
    AbrirCadastrodeProdutos1: TMenuItem;
    cxgrdbtblvwLotesLOT_QUARENTENA_ATE: TcxGridDBColumn;
    btnLigacao: TcxButton;
    cxgrdbtblvwItensPRV_DESCRICAO: TcxGridDBColumn;
    cxgrdbtblvwProdutoCustosPRDC_VARIACAO: TcxGridDBColumn;
    cxgrdbtblvwProdutoCustosPRV_DESCRICAO: TcxGridDBColumn;
    cxgrdbtblvwItensPDCI_VARIACAO: TcxGridDBColumn;
    pmNfe: TPopupMenu;
    ImportarManifestoDestinatrio1: TMenuItem;
    tsSituacao: TTabSheet;
    cxgrdSituacao: TcxGrid;
    cxgrdbtblvwSituacao: TcxGridDBTableView;
    cxgrdbtblvwSituacaoPDCS_DATA: TcxGridDBColumn;
    cxgrdbtblvwSituacaoPDCS_HORA: TcxGridDBColumn;
    cxgrdbtblvwSituacaoPDCS_SITUACAO: TcxGridDBColumn;
    cxgrdbtblvwSituacaoSIT_COR: TcxGridDBColumn;
    cxgrdbtblvwSituacaoSIT_DESCRICAO: TcxGridDBColumn;
    cxgrdbtblvwSituacaoPES_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdbtblvwSituacaoPDCS_USUARIO: TcxGridDBColumn;
    cxgrdbtblvwSituacaoUSU_NOME: TcxGridDBColumn;
    cxGridBandedTableView1: TcxGridBandedTableView;
    cxGridLevel7: TcxGridLevel;
    Panel12: TPanel;
    btnVisualizarSit: TcxButton;
    btnAlterarSit: TcxButton;
    btnExcluirSit: TcxButton;
    btnIncluirSit: TcxButton;
    edtDescricaosituacao: TcxTextEdit;
    Label47: TLabel;
    GerarLotes1: TMenuItem;
    tsControleQualidade: TTabSheet;
    Panel4: TPanel;
    pgcControle: TPageControl;
    tsPedidoCompra: TTabSheet;
    tsQualidade: TTabSheet;
    Panel5: TPanel;
    GroupBox1: TGroupBox;
    cxGrid2: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridDBTableView1PDCI_PRODUTO: TcxGridDBColumn;
    cxGridDBTableView1PRD_CODIGO: TcxGridDBColumn;
    cxGridDBTableView1PRD_DESCRICAO: TcxGridDBColumn;
    cxGridDBTableView1PDCI_UNIDADE: TcxGridDBColumn;
    cxGridDBTableView1PDCI_QUANTIDADE: TcxGridDBColumn;
    cxGridDBTableView1PDCI_FATOR_CONVERSAO: TcxGridDBColumn;
    cxGridDBTableView1PDCI_QTDE_CONVERSAO: TcxGridDBColumn;
    cxGridDBTableView1QTDE_CONTROLE_QUALIDADE: TcxGridDBColumn;
    cxGridLevel2: TcxGridLevel;
    GroupBox2: TGroupBox;
    cxGrid3: TcxGrid;
    cxGridDBTableView2: TcxGridDBTableView;
    cxGridDBTableView2LOT_LOTE: TcxGridDBColumn;
    cxGridDBTableView2LOT_VALIDADE: TcxGridDBColumn;
    cxGridDBTableView2LMOV_QUANTIDADE: TcxGridDBColumn;
    cxGridDBTableView2LOT_QUARENTENA_ATE: TcxGridDBColumn;
    cxGridLevel6: TcxGridLevel;
    Panel7: TPanel;
    btnControleQualidade: TcxButton;
    Panel8: TPanel;
    cxgrdCadastro: TcxGrid;
    cxgrdCadastroDBTableView1: TcxGridDBTableView;
    cxgrdCadastroDBTableView1CLQ_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLQ_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLQ_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLQ_SITUACAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1SIT_COR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1SIT_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLQ_LOTE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLQ_PRODUTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLQ_QUANTIDADE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLQ_VALOR_UNITARIO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLQ_ORIGEM: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLQ_ID_ORIGEM: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLQ_COLABORADOR_DEFEITO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1USU_NOME_DEFEITO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLQ_RESPONSAVEL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLQ_LOCAL_ESTOQUE_ORIGEM: TcxGridDBColumn;
    cxgrdCadastroDBTableView1LOCAL_ORIGEM: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLQ_LOCAL_ESTOQUE_DEFEITO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1LOCAL_DESTINO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLQ_DEFEITO: TcxGridDBColumn;
    cxgrdCadastroLevel1: TcxGridLevel;
    pnlControlesItens: TPanel;
    btnVisualizarControle: TcxButton;
    btnAlterarControle: TcxButton;
    btnExcluirControle: TcxButton;
    actmgrControle: TActionManager;
    act3: TAction;
    Action1: TAction;
    Action2: TAction;
    Action4: TAction;
    Action5: TAction;
    Panel9: TPanel;
    acttb1: TActionToolBar;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnVisualizarItemClick(Sender: TObject);
    procedure btnIncluirItemClick(Sender: TObject);
    procedure btnAlterarItemClick(Sender: TObject);
    procedure btnExcluirItemClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnPesquisarClienteClick(Sender: TObject);
    procedure btnIncluirClienteClick(Sender: TObject);
    procedure btnAlterarClienteClick(Sender: TObject);
    procedure pgcManutencaoChange(Sender: TObject);
    procedure dbedtPDC_FORNECEDORButtonClick(Sender: TObject);
    procedure dbedtPDC_FORNECEDORExit(Sender: TObject);
    procedure btnImportarClick(Sender: TObject);
    procedure dbedtPDC_VALOR_DESCONTOExit(Sender: TObject);
    procedure dbedtPDC_VALOR_FRETEExit(Sender: TObject);
    procedure dbedtPDC_VALOR_DESPESASExit(Sender: TObject);
    procedure btnReceberTudoClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure dbcbbPDC_FORNECEDORExit(Sender: TObject);
    procedure dbedtPDC_NATUREZA_OPERACAOButtonClick(Sender: TObject);
    procedure dbedtPDC_NATUREZA_OPERACAOExit(Sender: TObject);
    procedure edtPesquisaPropertiesChange(Sender: TObject);
    procedure btnNotaFiscalClick(Sender: TObject);
    procedure btnCalcularCustosClick(Sender: TObject);
    procedure btnAtualizarCustosClick(Sender: TObject);
    procedure edtPesquisaCustoPropertiesChange(Sender: TObject);
    procedure btnIncluirPagClick(Sender: TObject);
    procedure btnVisualizarPagClick(Sender: TObject);
    procedure btnAlterarPagClick(Sender: TObject);
    procedure btnExcluirPagClick(Sender: TObject);
    procedure cxgrdbtblvwProdutoCustosPRDC_LUCROCustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure cxgrdbtblvwProdutoCustosPRDC_LUCRO_NOVOCustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure cxgrdbtblvwProdutoCustosPRDC_LUCRO_NOVOPropertiesEditValueChanged(
      Sender: TObject);
    procedure cxgrdbtblvwProdutoCustosPRDC_PRECO_VENDA_NOVOPropertiesEditValueChanged(
      Sender: TObject);
    procedure cxgrdbclmncxgrdbtblvw2PRDC_CUSTO_ADICIONALPropertiesEditValueChanged(
      Sender: TObject);
    procedure cxgrdbclmnPRDC_SELECIONADOPropertiesEditValueChanged(
      Sender: TObject);
    procedure cxgrdbtblvwProdutoCustosFocusedRecordChanged(
      Sender: TcxCustomGridTableView; APrevFocusedRecord,
      AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure actAbertoExecute(Sender: TObject);
    procedure actParcRecebidoExecute(Sender: TObject);
    procedure actREcebidoExecute(Sender: TObject);
    procedure btnIncluirNatOpClick(Sender: TObject);
    procedure btnAlterarNatOpClick(Sender: TObject);
    procedure btnComposicaoPrecoClick(Sender: TObject);
    procedure cxgrdbtblvwProdLoteFocusedRecordChanged(
      Sender: TcxCustomGridTableView; APrevFocusedRecord,
      AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure cxgrdbtblvwProdLoteFC_QTDE_FALTANTECustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure btnIncluirLoteClick(Sender: TObject);
    procedure btnExcluirLoteClick(Sender: TObject);
    procedure btnLimparLoteClick(Sender: TObject);
    procedure cbbLayoutPropertiesEditValueChanged(Sender: TObject);
    procedure btnSalvarLayoutClick(Sender: TObject);
    procedure btnLayoutsClick(Sender: TObject);
    procedure cxgrdbclmncxgrdbtblvw1PDCI_QUANTIDADEPropertiesEditValueChanged(
      Sender: TObject);
    procedure actPrecoAtualExecute(Sender: TObject);
    procedure actAlteradoExecute(Sender: TObject);
    procedure actLigacaoExecute(Sender: TObject);
    procedure actSugeridoExecute(Sender: TObject);
    procedure btnVendaSugeridoClick(Sender: TObject);
    procedure btnGondolaClick(Sender: TObject);
    procedure cxgrdbtblvwProdutoCustosPRDC_CUSTO_ADICIONALPropertiesEditValueChanged(
      Sender: TObject);
    procedure cbbLayoutCustoPropertiesEditValueChanged(Sender: TObject);
    procedure btnSalvarLayoutCustoClick(Sender: TObject);
    procedure btnLayoutsCustosClick(Sender: TObject);
    procedure dbedtPDC_CUSTO_ADICIONALEnter(Sender: TObject);
    procedure dbedtPDC_CUSTO_ADICIONALExit(Sender: TObject);
    procedure dbedtNF_LOCAL_ESTOQUEExit(Sender: TObject);
    procedure dbedtNF_LOCAL_ESTOQUEButtonClick(Sender: TObject);
    procedure btnIncluirLocalClick(Sender: TObject);
    procedure btnAlterarLocalClick(Sender: TObject);
    procedure cxgrdbtblvwProdutoCustosPRDC_PRECO_CUSTO_NOVOCustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure mniExcluirtodosqtdezerada1Click(Sender: TObject);
    procedure mniSelecionarLote1Click(Sender: TObject);
    procedure btnAbrirProdutosClick(Sender: TObject);
    procedure miDescontoPedidoClick(Sender: TObject);
    procedure AbrirCadastrodeProdutos1Click(Sender: TObject);
    procedure ExportarrExcelClick(Sender: TObject);
    procedure ImprimirDadosClick(Sender: TObject);
    procedure ExportarTexto1Click(Sender: TObject);
    procedure ExportarHTMLClick(Sender: TObject);
    procedure btnLigacaoClick(Sender: TObject);
    procedure ImportarManifestoDestinatrio1Click(Sender: TObject);
    procedure btnVisualizarSitClick(Sender: TObject);
    procedure btnIncluirSitClick(Sender: TObject);
    procedure btnAlterarSitClick(Sender: TObject);
    procedure btnExcluirSitClick(Sender: TObject);
    procedure GerarLotes1Click(Sender: TObject);
    procedure cxGridDBTableView1FocusedRecordChanged(
      Sender: TcxCustomGridTableView; APrevFocusedRecord,
      AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure btnControleQualidadeClick(Sender: TObject);
    procedure cxGridDBTableView1QTDE_CONTROLE_QUALIDADECustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure cxGridDBTableView1PDCI_QUANTIDADECustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure btnVisualizarControleClick(Sender: TObject);
    procedure btnAlterarControleClick(Sender: TObject);
    procedure btnExcluirControleClick(Sender: TObject);
    procedure pgcControleChange(Sender: TObject);
    procedure act3Execute(Sender: TObject);
    procedure Action1Execute(Sender: TObject);
    procedure Action2Execute(Sender: TObject);
    procedure Action4Execute(Sender: TObject);
    procedure Action5Execute(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string; pSituacao: string): Boolean;
    procedure AjustarControlesTela(pSituacao: String);
    procedure AbrirFormularioManutencaoItem();
    procedure AbrirManutencaoPagamento(pAcaoPag: string);
    procedure CarregarDadosFornecedor;
    procedure CarregarDadosNatOp();
    procedure CarregarDadosLocalEstoque;
    procedure AbrirComposicaoPreco;
    procedure AbrirLoteProduto(pTipo: string; pLoteAutomatico: Boolean = False);

    procedure IniciarLayout();
    procedure CarregarLayout();
    procedure AtualizarLayoutUsuario;
    procedure IniciarLayoutCusto();
    procedure CarregarLayoutCusto();
    procedure AtualizarLayoutUsuarioCusto;
    procedure AlterarLigacao;

    procedure AbrirFormularioManutencaoSituacao(pAcao: String);
    procedure CarregarDadosSituacao;
    procedure GerarLoteAutomatico;

    procedure EnviarControleQualidade;
    procedure AbrirFormularioManutencaoControle(pAcaoControle: String);

    const
      vNomeGridCusto: string = 'PDC_CUSTO';
      vCapionGridCusto: string = 'Custo Compra';

    var
      vControleCustoAdicional: Currency;

  public
    { Public declarations }
  end;

var
  FrmManPedidoCompra: TFrmManPedidoCompra;
  vAcaoItem: string;
  vHint: THintWindow;

implementation

{$R *.dfm}

uses UDMPedidoCompra, UClassPedidoCompra, UClassGlobal, UDMPessoa,
  UManPedidoCompraItem, UntPesquisar, UManPessoa,
  UClassAuditoria, UClassPessoa, UPessoaModel, UManPedidoCompraImportarProdutos, UDMBase, UDMNaturezaOperacao,
  UDMFornecedor, ACBrAAC, UNaturezaOperacaoCadController, UManPagamento, UClassProduto, UProdutoModel,
  UDMProduto, UManProdutoCusto, UManPedidoJson, UDMLayoutGrid,
  UClassLayoutGrid, UCadLayoutGrid, UClassPedidoCompraCusto, UDMLocalEstoque,
  UClassLocalEstoque, UClassProdutoLote, UClassRegistroUtilizado, UCadProduto, UManPedidoVendaDesAcre, UClassNotaFiscalRecebida,
  UClassNotaFiscalRecebidaCompra, UManProdSubGrupo, UClassPrecificacao,
  UClassProdutoCompPreco, UDMProdutoComposicaoPreco,
  UClassManifestacaoDestinatario, UManNotaFiscalRecebida,
  UDMManifestacaoDestinario, UManPedidoCompraSit, UClassSituacao,
  UDMPedidoCompraControleQualidade, UClassControleQualidade,
  UManControleQualidade, UDMControleQualidade, UManControleQualidadeConf;

procedure TFrmManPedidoCompra.AbrirCadastrodeProdutos1Click(Sender: TObject);
begin
  inherited;
  FrmCadProduto := TFrmCadProduto.Create(self);
  try
    FrmCadProduto.btnSair.Visible := false;
    FrmCadProduto.ShowModal;
  finally
    FreeAndNil(FrmCadProduto);
  end;
end;

procedure TFrmManPedidoCompra.AbrirComposicaoPreco;
var
  vProdCompPreco: TProdutoComposicaoPreco;
  vAcaoCusto: string;
  pAbertura: TParametro;
begin
  try
    if not(DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_PRODUTO.AsInteger > 0) then
      exit;
    pAbertura.pInteger01 := DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_PRODUTO.AsInteger;
    pAbertura.pInteger02 := DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_SEQUENCIA.AsInteger;
    pAbertura.pTransacao := DMPedidoCompra.fdtrnsPedidoCompra;
    vAcaoCusto := iif(MatchStr(Acao, ['R', 'A']), 'A', 'V');
    FrmManProdutoCusto := TFrmManProdutoCusto.Create(Self, vAcaoCusto, pAbertura);
    if (FrmManProdutoCusto.ShowModal = mrOk) then
    begin
      if (vAcaoCusto = 'A') then
      begin
        if (DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.Active) then
          DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.Refresh;
//        UClassPedidoCompra.CalcularValorCustoAdicional;
      end;
    end;
  finally
    FreeAndNil(FrmManProdutoCusto);
  end;
end;

procedure TFrmManPedidoCompra.AbrirFormularioManutencaoControle(pAcaoControle: String);
var
  pAbertura: TParametro;
  pObjControle: TControleQualidade;
begin

  pObjControle := TControleQualidade.Create;

  with pObjControle do
  begin
    try
      //Seto pra fazer a validação da quantidade
      CqlId := DMPedidoCompraControleQualidade.fdqryLISTA_CONTROLE_QUALIDADECLQ_ID.AsInteger;

      TControleQualidade.IncluirControleQualidade(pAcaoControle,
                                                  pObjControle,
                                                  DMPedidoCompra.fdtrnsPedidoCompra);
    finally
      FreeAndNil(pObjControle);
      DMPedidoCompraControleQualidade.fdqryLISTA_CONTROLE_QUALIDADE.Refresh;
      DMPedidoCompraControleQualidade.fdqryLISTA_PRODUTOS.Refresh;
    end;
  end;
end;

procedure TFrmManPedidoCompra.AbrirFormularioManutencaoItem;
var
  vAberturaItem: TParametro;
begin
  if (DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.RecordCount = 0) and (vAcaoItem <> 'I') then
    Exit;
  try
    vAberturaItem.pInteger01 := DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger;
    vAberturaItem.pInteger02 := DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_SEQUENCIA.AsInteger;
    FrmManPedidoCompraItem := TFrmManPedidoCompraItem.Create(Self, vAcaoItem, vAberturaItem);
    FrmManPedidoCompraItem.ShowModal;
  finally
    FrmManPedidoCompraItem.Release;
  end;
  DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.Refresh();
  if (vAcaoItem = 'I') then
    DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.Last;

  UClassPedidoCompra.CalcularValorPedidoCompra(Acao);
  cxgrdItens.SetFocus;
end;

procedure TFrmManPedidoCompra.AbrirFormularioManutencaoSituacao(pAcao: String);
var
  vAberturaItem: TParametro;
  vSituacaoAtual: integer;
  vData: TDate;
  vHora: TTime;
begin
  if (DMPedidoCompra.fdqryLISTA_PED_COMPRA_SIT.RecordCount = 0) and (pAcao <> 'I') then
    Exit;
  try
    vAberturaItem.pInteger01 := DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRAPDC_ID.AsInteger;
    vAberturaItem.pInteger02 := DMPedidoCompra.fdqryLISTA_PED_COMPRA_SITPDCS_SEQUENCIA.AsInteger;
    FrmManPedidoCompraSit := TFrmManPedidoCompraSit.Create(Self, pAcao, vAberturaItem);
    if (FrmManPedidoCompraSit.ShowModal = mrOk) then
    begin
      vData := FrmManPedidoCompraSit.vData;
      vHora := FrmManPedidoCompraSit.vHora;
    end;
  finally
    FrmManPedidoCompraSit.Release;
    UClassPedidoCompra.AbrirQueryLookupsSit(Acao);
  end;
  DMPedidoCompra.fdqryLISTA_PED_COMPRA_SIT.Refresh;

  if (pAcao = 'I') then
    DMPedidoCompra.fdqryLISTA_PED_COMPRA_SIT.First;

  if (pAcao = 'I') or (pAcao = 'A') or (pAcao = 'E') then
  begin
    vSituacaoAtual := UClassPedidoCompra.RetornarSituacaoAtualPedidoCompra(DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRAPDC_ID.AsInteger,
                                                                           DMPedidoCompra.fdtrnsPedidoCompra);
    if (vSituacaoAtual > 0) then
    begin
      // 5 - Aplicar um commit não cíclico
      if not(DMPedidoCompra.fdqryTB_PEDIDO_COMPRA.State in [dsEdit, dsInsert]) then
        DMPedidoCompra.fdqryTB_PEDIDO_COMPRA.Edit;

      DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_SITUACAO.AsInteger := vSituacaoAtual;
      CarregarDadosSituacao;
    end;
  end;
end;

procedure TFrmManPedidoCompra.AbrirLoteProduto(pTipo: string; pLoteAutomatico: Boolean);
var
  vLoteMov: TLoteMov;
  vAberturaLote: TParametro;
  vProduto: TProduto;
  vDataValidade, vDataBase, vQuarentenaAte: TDate;
begin
  vLoteMov := TLoteMov.Create;
  vLoteMov.LmovLote := 0;
  vLoteMov.LmovSequencia := 0;
  vLoteMov.LmovEmpresa := TGlobal.GetInstance.EmpId;
  vLoteMov.LmovTipo := 'ENT';
  vLoteMov.LmovDtMovimento := DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_DT_EMISSAO.AsDateTime;
  vLoteMov.LmovUn := DMPedidoCompra.fdqryLISTA_PRODUTOSPDCI_UNIDADE.AsString;
  vLoteMov.LmovFatorConversao := DMPedidoCompra.fdqryLISTA_PRODUTOSPDCI_FATOR_CONVERSAO.AsString;
  vLoteMov.LmovQtdeConversao := DMPedidoCompra.fdqryLISTA_PRODUTOSPDCI_QTDE_CONVERSAO.AsFloat;
  vLoteMov.LmovQuantidade := DMPedidoCompra.fdqryLISTA_PRODUTOSFC_QTDE_FALTANTE.AsFloat;
  vLoteMov.LmovQtdeLancado := DMPedidoCompra.fdqryLISTA_PRODUTOSPDCI_QUANTIDADE.AsFloat - DMPedidoCompra.fdqryLISTA_PRODUTOSFC_QTDE_FALTANTE.AsFloat;
  vLoteMov.LmovQtdeTotal := DMPedidoCompra.fdqryLISTA_PRODUTOSPDCI_QUANTIDADE.AsFloat;
  vLoteMov.LmovQtdeEstoque := 0;
  vLoteMov.LmovOrigem := 'COMPRA';
  vLoteMov.LmovIdOrigem := DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger;
  vLoteMov.LmovOrigemItem := 0;
  vLoteMov.LmovDtLancamento := getNow;
  vLoteMov.LmovUsuario := TGlobal.GetInstance.UsuId;
  vLoteMov.LmovHistorico := 'ENTRADA LOTE REF A COMPRA: '+ DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsString;
  vLoteMov.LmovPessoa := DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_FORNECEDOR.AsInteger;
  vLoteMov.Lote := TLote.Create;
  vLoteMov.Lote.LotId := 0;
  vLoteMov.Lote.LotEmpresa := TGlobal.GetInstance.EmpId;
  vLoteMov.Lote.LotProduto := DMPedidoCompra.fdqryLISTA_PRODUTOSPDCI_PRODUTO.AsInteger;
  vLoteMov.Lote.LotFornecedor := DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_FORNECEDOR.AsInteger;
  vLoteMov.Lote.LotOrigem := 'COMPRA';
  vLoteMov.Lote.LotIdOrigem := DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger;
  vLoteMov.Lote.LotUsuario := TGlobal.GetInstance.UsuId;
  vLoteMov.Lote.LotDtLancamento := getNow;
  vLoteMov.Lote.LotStatus := 'A';
  vLoteMov.Lote.LotQtdeEstoque := 0;
  vLoteMov.Lote.LotLote := '';
  vLoteMov.Lote.LotValidade := 0;
  vLoteMov.Lote.LotQuarentenaAte := DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_DT_EMISSAO.AsDateTime;

  if pLoteAutomatico then
  begin

    vProduto := UClassProduto.RetornarDadosProduto(DMPedidoCompra.fdqryLISTA_PRODUTOSPDCI_PRODUTO.AsInteger);
    try
      vDataValidade := 0;
      vDataBase := 0;
      vQuarentenaAte := 0;
      vDataBase := DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_DT_RECEBIMENTO.AsDateTime;

      if (vProduto.prdTipoValidade = 'D') then
        vDataValidade := IncDay(vDataBase, vProduto.PrdValorValidade)
      else
      if (vProduto.prdTipoValidade = 'M') then
        vDataValidade := IncMonth(vDataBase, vProduto.PrdValorValidade)
      else
      if (vProduto.prdTipoValidade = 'A') then
        vDataValidade := IncYear(vDataBase, vProduto.PrdValorValidade);

      if vProduto.prdQuarentena = 'S' then
        vQuarentenaAte := IncDay(vDataBase, vProduto.prdQuarentenaDias);

      if ((vProduto.PrdControlaLote = 'E') or (vProduto.PrdControlaLote = 'A')) then
      begin
        vLoteMov.Lote.LotLote := UClassProduto.RetornarNrControle(vProduto.PrdId,
                                                                  vProduto.PrdSqlGerarLote);

        vLoteMov.Lote.LotValidade := vDataValidade;
        vLoteMov.Lote.LotQuarentenaAte := vQuarentenaAte;
      end;
    finally
      FreeAndNil(vProduto);
    end;
  end;

  if (pTipo = 'P') then
    begin
      if (UClassProdutoLote.AbrirTelaPesquisaLoteProduto(vLoteMov, DMPedidoCompra.fdtrnsPedidoCompra, -99999999999)) then
      begin
        DMPedidoCompra.fdqryLISTA_LOTES.Refresh;
        DMPedidoCompra.fdqryLISTA_PRODUTOS.Refresh;
      end;
    end
  else
  begin
    try
      UclassProdutoLote.AbrirTelaLoteProduto('I', vLoteMov, DMPedidoCompra.fdtrnsPedidoCompra, pLoteAutomatico);
      DMPedidoCompra.fdqryLISTA_LOTES.Refresh;
      DMPedidoCompra.fdqryLISTA_PRODUTOS.Refresh;
    finally
      FreeAndNil(vLoteMov);
    end;
  end;
end;

procedure TFrmManPedidoCompra.AbrirManutencaoPagamento(pAcaoPag: string);
var
  ParametroPagamento: TParametro;
  vPessoa: TPessoa;
begin
  if (DMPedidoCompra.fdqryLISTA_PAGAMENTO.RecordCount = 0) and (pAcaoPag <> 'I') then
    Exit;
  ParametroPagamento.pInteger01 := DMPedidoCompra.fdqryLISTA_PAGAMENTOPAG_ID.AsInteger;
  ParametroPagamento.pInteger02 := DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_FORNECEDOR.AsInteger;
  ParametroPagamento.pString01 := 'COMPRA';
  ParametroPagamento.pInteger03 := DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger;

  if (DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_CONTA_DEBITO.AsInteger > 0) then
    ParametroPagamento.pInteger04 := DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_CONTA_DEBITO.AsInteger;
  if (DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_CONTA_CREDITO.AsInteger > 0) then
    ParametroPagamento.pInteger05 := DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_CONTA_CREDITO.AsInteger;

  vPessoa := UClassPessoa.RetornarDadosPessoa(DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_FORNECEDOR.AsInteger);
  try
    if (vPessoa.PesContaDespesas > 0) then
      ParametroPagamento.pInteger06 := vPessoa.PesContaDespesas;
  finally
    FreeAndNil(vPessoa);
  end;

  ParametroPagamento.pTransacao := DMPedidoCompra.fdtrnsPedidoCompra;
  FrmManPagamento := TFrmManPagamento.Create(Self, pAcaoPag, ParametroPagamento);
  try
    FrmManPagamento.ShowModal;
  finally
    FrmManPagamento.Release;
  end;
  UClassPedidoCompra.AbrirQueryLookups(Acao);
  DMPedidoCompra.fdqryLISTA_PAGAMENTO.Refresh;
  UClassPedidoCompra.CalcularValorPedidoCompra(Acao);

  cxgrdPagamentos.SetFocus;
end;

procedure TFrmManPedidoCompra.act3Execute(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmManPedidoCompra.actAbertoExecute(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmManPedidoCompra.actAlteradoExecute(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmManPedidoCompra.Action1Execute(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmManPedidoCompra.Action2Execute(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmManPedidoCompra.Action4Execute(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmManPedidoCompra.Action5Execute(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmManPedidoCompra.actLigacaoExecute(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmManPedidoCompra.actParcRecebidoExecute(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmManPedidoCompra.actPrecoAtualExecute(Sender: TObject);
begin
  inherited;
 //
end;

procedure TFrmManPedidoCompra.actREcebidoExecute(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmManPedidoCompra.actSugeridoExecute(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmManPedidoCompra.AjustarControlesTela(pSituacao: String);
begin
  pnlDados.Enabled := True;
  pnlDadosPrincipais.Enabled := True;
  if (pSituacao = 'SHOW') then
  begin
    btnReceberTudo.Visible  := (Acao = 'R');
    btnReceberTudo.Align    := alLeft;
    btnNotaFiscal.Visible   := (Acao = 'R');
    tsFinanceiro.TabVisible := True;
    tsCustos.TabVisible     := True;

    btnNotaFiscal.Align := alLeft;
    cxgrdbclmncxgrdbtblvw1PDCI_QTDE_RECEBIDA.Visible := True;
    btnIncluirItem.Visible := (Acao = 'I') or (Acao = 'A') or (Acao = 'R') or (Acao = 'N');
    btnAlterarItem.Visible := (Acao = 'I') or (Acao = 'A') or (Acao = 'R') or (Acao = 'N');
    btnExcluirItem.Visible := (Acao = 'I') or (Acao = 'A') or (Acao = 'R') or (Acao = 'N');
    btnImportar.Visible := (Acao = 'I') or (Acao = 'A');
    cxgrdbtblvwItens.OptionsData.Editing := (Acao = 'I') or (Acao = 'A') or (Acao = 'R') or (Acao = 'N');

    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPDC_DT_RECEBIMENTO.Enabled := (Acao = 'I') or (Acao = 'A');

    dbmmoPDC_OBSERVACAO.Properties.ReadOnly := not((Acao = 'I') or (Acao = 'A') or (Acao = 'R') or (Acao = 'N'));

    CarregarDadosFornecedor;
    CarregarDadosNatOp;

    if (Acao = 'I') then
    begin
      if (DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_NATUREZA_OPERACAO.AsInteger > 0) then
        dbedtPDC_FORNECEDOR.SetFocus
      else
        dbedtPDC_NATUREZA_OPERACAO.SetFocus;
    end
    else
    if (Acao = 'A') then
      cxgrdItens.SetFocus
    else
    if (Acao = 'R') or (Acao = 'N') then
    begin
      btnIncluirItem.Visible          := False;
      btnAlterarItem.Visible          := True;
      btnExcluirItem.Visible          := False;
      dbedtPDC_FORNECEDOR.Enabled     := False;
      dbedtPDC_DT_RECEBIMENTO.Enabled := True;

      if not(DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_DT_RECEBIMENTO.AsDateTime > 0) then
        DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_DT_RECEBIMENTO.AsDateTime := getDate;

      dbedtPDC_DT_RECEBIMENTO.SetFocus;
    end;
  end
  else
  if (pSituacao = 'ITEM') then
  begin
    grpCabecalho.Enabled   := False;

    cxgrdItens.SetFocus
  end
  else
  if (pSituacao = 'LOTE') then
  begin
    pgcManutencao.ActivePage := tsLote;
    btnIncluirLote.Visible := ((Acao = 'I') or (Acao = 'A') or (Acao = 'R') or (Acao = 'V'));
    btnExcluirLote.Visible := ((Acao = 'I') or (Acao = 'A') or (Acao = 'R') or (Acao = 'V'));
    pnlControleLote.Visible := ((Acao = 'I') or (Acao = 'A') or (Acao = 'R') or (Acao = 'V'));
  end
  else
  if (pSituacao = 'NAT') then
  begin
    tsFinanceiro.TabVisible := (DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_GERA_FINANCEIRO.AsString = 'S');
  end
  else
  if (pSituacao = 'FINANCEIRO') then
  begin
    pgcManutencao.ActivePage := tsFinanceiro;
    tsFinanceiro.TabVisible  := True;

    pnlDadosPrincipais.Enabled := False;
    btnIncluirPag.Visible := ((Acao = 'I') or (Acao = 'A'));
    btnAlterarPag.Visible := ((Acao = 'I') or (Acao = 'A'));
    btnExcluirPag.Visible := ((Acao = 'I') or (Acao = 'A'));

    cxgrdPagamentos.SetFocus;
  end
  else
  if (pSituacao = 'CUSTOS') then
  begin
    cxgrdbtblvwProdutoCustosPRDC_CUSTO_ADICIONAL.Options.Editing := ((Acao = 'I') or (Acao = 'A') or (Acao ='R'));
    cxgrdbtblvwProdutoCustosPRDC_PRECO_VENDA_NOVO.Options.Editing := ((Acao = 'I') or (Acao = 'A') or (Acao ='R'));
    cxgrdbtblvwProdutoCustosPRDC_PRECO_VENDA_NOVO.Options.Editing := ((Acao = 'I') or (Acao = 'A') or (Acao ='R'));
    cxgrdbtblvwProdutoCustosPRDC_LUCRO_NOVO.Options.Editing       := ((Acao = 'I') or (Acao = 'A') or (Acao ='R'));
    btnAtualizarCustos.Visible := (DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_DT_RECEBIMENTO.AsDateTime > 0);
    btnCalcularCustos.Visible  := (DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_DT_RECEBIMENTO.AsDateTime > 0);
    btnComposicaoPreco.Visible  := (DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_DT_RECEBIMENTO.AsDateTime > 0);
    pgcManutencao.ActivePage   := tsCustos;
    if (DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.RecordCount > 0) then
      btnCalcularCustos.Caption := 'Refaz. Custos [F7]'
    else
      btnCalcularCustos.Caption := 'Calc.Custos [F2]';
    tsCustos.TabVisible  := True;
    cxgrdCustoProdutos.SetFocus;
  end;
end;

procedure TFrmManPedidoCompra.AtualizarLayoutUsuario;
var
  vUsuLayout: TUsuLayout;
begin
  vUsuLayout := TUsuLayout.Create;
  try
    vUsuLayout.ULayUsuario := TGlobal.GetInstance.UsuId;
    vUsuLayout.ULayLayout  := DMLayoutGrid.fdqryLISTA_LAYOUTLAY_ID.AsInteger;
    vUsuLayout.ULayGrid    := Self.Name;
    vUsuLayout.ULayGridDescricao := 'Pedido Compra Itens';
    vUsuLayout.ULayBloquear := '';

    UClassLayoutGrid.IncluirLayoutUsuario(vUsuLayout);
  finally
    FreeAndNil(vUsuLayout);
  end;
end;

procedure TFrmManPedidoCompra.AtualizarLayoutUsuarioCusto;
var
  vUsuLayout: TUsuLayout;
begin
  vUsuLayout := TUsuLayout.Create;
  try
    vUsuLayout.ULayUsuario := TGlobal.GetInstance.UsuId;
    vUsuLayout.ULayLayout  := fdqryLAYOUT_CUSTOLAY_ID.AsInteger;
    vUsuLayout.ULayGrid    := vNomeGridCusto;
    vUsuLayout.ULayGridDescricao := vCapionGridCusto;
    vUsuLayout.ULayBloquear := '';

    UClassLayoutGrid.IncluirLayoutUsuario(vUsuLayout);
  finally
    FreeAndNil(vUsuLayout);
  end;
end;

procedure TFrmManPedidoCompra.btnAbrirProdutosClick(Sender: TObject);
begin
  inherited;
  FrmCadProduto := TFrmCadProduto.Create(self);
  try
    FrmCadProduto.btnSair.Visible := false;
    FrmCadProduto.ShowModal;
  finally
    FreeAndNil(FrmCadProduto);
  end;
end;

procedure TFrmManPedidoCompra.btnAlterarClienteClick(Sender: TObject);
var
  vAberturaFornecedor: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_FORNECEDOR.AsInteger > 0))then
    Exit;
  vAberturaFornecedor.pInteger01 := DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_FORNECEDOR.AsInteger;
  vAberturaFornecedor.pString01  := 'FORNECEDOR';
  try
    UClassPessoa.AbrirManutencaoPessoa(nil, 'A', vAberturaFornecedor);
  finally
    //FrmManPessoa.Release;
  end;
end;

procedure TFrmManPedidoCompra.btnAlterarControleClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencaoControle('A');
end;

procedure TFrmManPedidoCompra.btnAlterarItemClick(Sender: TObject);
begin
  inherited;
  vAcaoItem := 'A';
  AbrirFormularioManutencaoItem();
end;

procedure TFrmManPedidoCompra.btnAlterarLocalClick(Sender: TObject);
var
  vAberturaImp: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (not (DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_LOCAL_ESTOQUE.AsInteger > 0))then
      Exit;
    vAberturaImp.pInteger01 := DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_LOCAL_ESTOQUE.AsInteger;
    vAberturaImp.pInteger01 := UClassLocalEstoque.AbrirManLocalEstoque(Self, 'A', vAberturaImp);
    if (vAberturaImp.pInteger01 > 0) then
    begin
      CarregarDadosLocalEstoque;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtInformation, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoCompra.btnAlterarNatOpClick(Sender: TObject);
var
  vAbertura: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_NATUREZA_OPERACAO.AsInteger > 0))then
    Exit;
  try
    vAbertura.pInteger01 := DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_NATUREZA_OPERACAO.AsInteger;
    TNaturezaOperacaoCadController.AbrirManutencaoNatOp(Self, 'A', vAbertura);
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtInformation, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoCompra.btnAlterarPagClick(Sender: TObject);
begin
  inherited;
  AbrirManutencaoPagamento('A');
end;

procedure TFrmManPedidoCompra.btnAlterarSitClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencaoSituacao('A');
end;

procedure TFrmManPedidoCompra.btnAtualizarCustosClick(Sender: TObject);
begin
  inherited;
  try
    UClassPedidoCompraCusto.AtualizarCustoProdutos();
    MessageDlg('Produtos atualizados com sucesso!', mtConfirmation, mbYesNo, 0);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoCompra.btnCalcularCustosClick(Sender: TObject);
begin
  inherited;
  try
    if (DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.State in [dsInsert, dsEdit]) then
      DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.Post;
    if (DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.RecordCount > 0) and not(MessageDlg('Os custos serão incluídos novamente e as alterações descartadas.' + sLineBreak+ 'Deseja continuará', mtConfirmation, mbYesNo, 0) = mrYes) then
      exit;
    vHint := TGlobal.GetInstance.MensagemAviso('INCLUÍNDO CUSTOS...', 0);
    try
      UClassPedidoCompraCusto.IncluirCustosProdutos();
      DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.Refresh;
      UClassPedidoCompra.CalcularValorPedidoCompra(Acao);
      AjustarControlesTela('CUSTOS');
    finally
      FreeAndNil(vHint);
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoCompra.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I')) and (MessageDlg('Deseja cancelar '+ iif((Acao = 'A'), 'Alteração', 'Inclusão')+' no Pedido de Compra?', mtConfirmation, mbYesNo, 0) <> mrYes)) then
      Exit;
    UClassPedidoCompra.FinalizarCadastro('CAN', Acao);
    ModalResult := mrCancel;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoCompra.fdqryTB_PEDIDO_COMPRA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoCompra.btnComposicaoPrecoClick(Sender: TObject);
begin
  inherited;
  AbrirComposicaoPreco;
end;

procedure TFrmManPedidoCompra.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A') or (Acao = 'R') or (Acao = 'N')) and (not(ValidarCampos(mensagem, 'GRAVAR')))   then
      raise Exception.Create(mensagem);

    if ((Acao = 'R') or (DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_DT_RECEBIMENTO.AsDateTime > 0)) and (DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_GERA_FINANCEIRO.AsString = 'S') and
       (DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_VALOR_RECEBIDO.AsCurrency <> DMPedidoCompra.fdqryTB_PEDIDO_COMPRAFC_TOTAL_FINANCEIRO.AsCurrency) then
    begin
      if (MessageDlg('Valor Total Recebido diferente do Total é Pagar, tem certeza que deseja gravar?', mtConfirmation, mbYesNo, 0) = mrNo) then
        Exit;
    end;

    if ((Acao = 'E')and (MessageDlg('Tem certeza que deseja excluir Pedido de Compra?', mtConfirmation, mbYesNo, 0) <> mrYes)) then
        Exit;
    if ((Acao = 'I')and (MessageDlg('Tem certeza que deseja gravar o Pedido de Compra?', mtConfirmation, mbYesNo, 0) <> mrYes)) then
        Exit;

    if (Acao = 'C') then
    begin
      if ((DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_STATUS.AsString = 'R')and (MessageDlg('Tem certeza que deseja cancelar o recebimento do Pedido de Compra?', mtConfirmation, mbYesNo, 0) <> mrYes)) then
        Exit;
      if (MessageDlg('Tem certeza que deseja cancelar o Pedido de Compra?', mtConfirmation, mbYesNo, 0) <> mrYes) then
        Exit;
    end;

    UClassPedidoCompra.FinalizarCadastro('CON', Acao);
    ModalResult := mrOk;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoCompra.fdqryTB_PEDIDO_COMPRA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoCompra.btnControleQualidadeClick(Sender: TObject);
begin
  inherited;
  EnviarControleQualidade;
end;

procedure TFrmManPedidoCompra.btnExcluirControleClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencaoControle('C');
end;

procedure TFrmManPedidoCompra.btnExcluirItemClick(Sender: TObject);
begin
  inherited;
  vAcaoItem := 'E';
  AbrirFormularioManutencaoItem();
end;

procedure TFrmManPedidoCompra.btnExcluirLoteClick(Sender: TObject);
begin
  inherited;
  try
    if not(DMPedidoCompra.fdqryLISTA_LOTES.Active) or not(DMPedidoCompra.fdqryLISTA_LOTESLMOV_LOTE.AsInteger > 0) or not(DMPedidoCompra.fdqryLISTA_LOTESLMOV_SEQUENCIA.AsInteger > 0)  then
      exit;

    if (MessageDlg('Tem certeza que deseja excluir o lote?', mtConfirmation, mbYesNo, 0) <> mrYes) then
      exit;

    UclassProdutoLote.ExcluirMovLoteProduto(DMPedidoCompra.fdqryLISTA_LOTESLMOV_LOTE.AsInteger,
                                        DMPedidoCompra.fdqryLISTA_LOTESLMOV_SEQUENCIA.AsInteger,
                                        DMPedidoCompra.fdtrnsPedidoCompra);

    DMPedidoCompra.fdqryLISTA_PRODUTOS.Refresh;
    DMPedidoCompra.fdqryLISTA_LOTES.Refresh;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoCompra.btnExcluirPagClick(Sender: TObject);
begin
  inherited;
  AbrirManutencaoPagamento('E');
end;

procedure TFrmManPedidoCompra.btnExcluirSitClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencaoSituacao('E');
end;

procedure TFrmManPedidoCompra.btnGondolaClick(Sender: TObject);
var
  vQtde: Integer;
begin
  inherited;
  try
    if (MessageDlg('Deseja que deseja enviar produtos para gôndola?', mtConfirmation, mbYesNo, 0) <> mrYes) then
      exit;

    vQtde := UClassPedidoCompraCusto.EnviarProdutosGondola(cxgrdbtblvwProdutoCustos);
    if not(vQtde > 0) then
      raise Exception.Create('Nenhum produto marcado para alterar preço')
    else
    if (vQtde = 1) then
      MessageDlg('Produto enviado para gôndola com sucesso!', mtInformation, [mbOk], 0)
    else
      MessageDlg(IntToStr(vQtde) +  ' produtos enviados para gôndola com sucesso!', mtInformation, [mbOk], 0);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoCompra.btnImportarClick(Sender: TObject);
begin
  inherited;
  try
    if (not(ValidarCampos(mensagem, 'ITEM')))   then
      raise Exception.Create(mensagem);

    Application.CreateForm(TFrmManPedidoCompraImportarProdutos, FrmManPedidoCompraImportarProdutos);
    try
      if dbedtPDC_FORNECEDOR.Text <> '' then
      FrmManPedidoCompraImportarProdutos.pFornecedor := strtoint(dbedtPDC_FORNECEDOR.Text)
      else
      FrmManPedidoCompraImportarProdutos.pFornecedor := 0;

      FrmManPedidoCompraImportarProdutos.ShowModal;

    finally
      FreeAndNil(FrmManPedidoCompraImportarProdutos);
      DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.Refresh;
      UClassPedidoCompra.CalcularValorPedidoCompra(Acao);
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoCompra.fdqryTB_PEDIDO_COMPRA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoCompra.btnIncluirClienteClick(Sender: TObject);
var
  vAberturaFornecedor: TParametro;
begin
  inherited;
  vAberturaFornecedor.pInteger01 := 0;
  vAberturaFornecedor.pString01  := 'FORNECEDOR';
  try
    UClassPessoa.AbrirManutencaoPessoa(nil, 'I', vAberturaFornecedor);
  finally
    //FrmManPessoa.Release;
  end;
  UClassPedidoCompra.AbrirQueryLookups(Acao);
end;

procedure TFrmManPedidoCompra.btnIncluirItemClick(Sender: TObject);
begin
  inherited;
  try
    // Garantir que a capa vai ser gravada no BD antes de incluir um item
    if (Acao = 'I') then
    begin
      if (DMPedidoCompra.fdqryTB_PEDIDO_COMPRA.State in [dsEdit, dsInsert]) then
        DMPedidoCompra.fdqryTB_PEDIDO_COMPRA.Post;
      if (DMPedidoCompra.fdtrnsPedidoCompra.Active) then
        DMPedidoCompra.fdtrnsPedidoCompra.CommitRetaining;
          // 6 - Colocar o dataset em modo de edição
      DMPedidoCompra.fdqryTB_PEDIDO_COMPRA.Edit;
    end;
    if (not(ValidarCampos(mensagem, 'ITEM')))   then
      raise Exception.Create(mensagem);
    vAcaoItem := 'I';
    AbrirFormularioManutencaoItem();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoCompra.fdqryTB_PEDIDO_COMPRA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoCompra.btnIncluirLocalClick(Sender: TObject);
var
  vAberturaImp: TParametro;
begin
  inherited;
  vAberturaImp.pInteger01 := 0;
  vAberturaImp.pInteger01 := UClassLocalEstoque.AbrirManLocalEstoque(Self, 'I', vAberturaImp);
  if (vAberturaImp.pInteger01 > 0) then
  begin
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_LOCAL_ESTOQUE.AsInteger := vAberturaImp.pInteger01;
  end;
  UClassPedidoCompra.AbrirQueryLookups(Acao);
end;

procedure TFrmManPedidoCompra.btnIncluirLoteClick(Sender: TObject);
begin
  inherited;
  if not(DMPedidoCompra.fdqryLISTA_PRODUTOSFC_QTDE_FALTANTE.AsCurrency > 0) then
  begin
    MessageDlg('Produto já teve o lote todo informado.', mtInformation, [mbOk], 0);
    exit;
  end;
  AbrirLoteProduto('I');
end;

procedure TFrmManPedidoCompra.btnIncluirNatOpClick(Sender: TObject);
var
  vAberturaNatOp: TParametro;
begin
  inherited;
  try
    vAberturaNatOp.pInteger01 := 0;
    try
      vAberturaNatOp.pInteger01 := TNaturezaOperacaoCadController.AbrirManutencaoNatOp(Self, 'I', vAberturaNatOp);
      if (vAberturaNatOp.pInteger01 > 0) then
      begin
        DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_NATUREZA_OPERACAO.AsInteger := vAberturaNatOp.pInteger01;
        CarregarDadosNatOp;
      end;
    finally
      FreeAndNil(FrmManNaturezaOperacao);
    end;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtInformation, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoCompra.btnIncluirPagClick(Sender: TObject);
var
  ParametroPagamento: TParametro;
  vNatOp : TNaturezaOperacao;
  vPessoa: TPessoa;
begin
  inherited;
//  AbrirManutencaoPagamento('I');
  if (DMPedidoCompra.fdqryLISTA_PAGAMENTO.RecordCount > 0) then
  begin
    if (MessageDlg('Para incluir novamente os pagamento serão excluídos.' + sLineBreak + 'Deseja excluir os pagamentos e continuará', mtConfirmation, mbYesNo, 0) <> mrYes) then
      Exit;
    UClassPedidoCompra.ExcluiFinanceiro;
  end;
  try
    ParametroPagamento.pCurrency01 := DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_VALOR_RECEBIDO.AsCurrency;
    ParametroPagamento.pInteger01  := DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger;
    ParametroPagamento.pString01   := 'COMPRA';
    ParametroPagamento.pInteger02  := DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_FORNECEDOR.AsInteger;

    try
      vPessoa := UClassPessoa.RetornarDadosPessoa(DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_FORNECEDOR.AsInteger);
      if vPessoa.PesContaDespesas > 0 then
         ParametroPagamento.pInteger03 := vPessoa.PesContaDespesas
      else if (DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_CONTA_DEBITO.AsInteger > 0) then
         ParametroPagamento.pInteger03 := DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_CONTA_DEBITO.AsInteger;
    finally
      FreeAndNil(vPessoa);
    end;

    try
      vNatOp := TNaturezaOperacaoCadController.RetornarDadosNatOp(DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_NATUREZA_OPERACAO.AsInteger);
      ParametroPagamento.pInteger05  := vNatOp.NopEspecieMoedaEnt;
    finally
      FreeAndNil(vNatOP);
    end;
    ParametroPagamento.pData01     := DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_DT_RECEBIMENTO.AsDateTime;
    ParametroPagamento.pTransacao  := DMPedidoCompra.fdtrnsPedidoCompra;
    FrmManPagamentoGerar := TFrmManPagamentoGerar.Create(Self, 'I', ParametroPagamento);
    FrmManPagamentoGerar.ShowModal;
  finally
    FrmManPagamentoGerar.Release;
  end;
  DMPedidoCompra.fdqryLISTA_PAGAMENTO.Refresh;
  UClassPedidoCompra.CalcularValorPedidoCompra(Acao);
end;

procedure TFrmManPedidoCompra.btnIncluirSitClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencaoSituacao('I');
end;

procedure TFrmManPedidoCompra.btnLayoutsClick(Sender: TObject);
var
  pAberturaLayout: TParametro;
begin
  FrmCadLayoutGrid := TFrmCadLayoutGrid.Create(Self);
  FrmCadLayoutGrid.vGrid := Self.name;
  FrmCadLayoutGrid.vDescricaoGrid := Self.Caption;
  try
    FrmCadLayoutGrid.ShowModal;
  finally
    FreeAndNil(FrmCadLayoutGrid);
    DMLayoutGrid.fdqryLISTA_LAYOUT.Refresh;
  end;
end;

procedure TFrmManPedidoCompra.btnLayoutsCustosClick(Sender: TObject);
var
  pAberturaLayout: TParametro;
begin
  FrmCadLayoutGrid := TFrmCadLayoutGrid.Create(Self);
  FrmCadLayoutGrid.vGrid := vNomeGridCusto;
  FrmCadLayoutGrid.vDescricaoGrid := vCapionGridCusto;
  try
    FrmCadLayoutGrid.ShowModal;
  finally
    FreeAndNil(FrmCadLayoutGrid);
    fdqryLAYOUT_CUSTO.Refresh;
  end;
end;

procedure TFrmManPedidoCompra.btnLigacaoClick(Sender: TObject);
begin
  inherited;
  try
    AlterarLigacao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoCompra.btnLimparLoteClick(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Tem certeza que deseja excluir todos os lote lançados?', mtConfirmation, mbYesNo, 0) <> mrYes) then
      exit;

    UclassProdutoLote.ExcluirMovLoteOrigem('COMPRA', DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger, 0, DMPedidoCompra.fdtrnsPedidoCompra);

    DMPedidoCompra.fdqryLISTA_PRODUTOS.Refresh;
    DMPedidoCompra.fdqryLISTA_LOTES.Refresh;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;
procedure TFrmManPedidoCompra.btnNotaFiscalClick(Sender: TObject);
var ParametroAberturaNF: TParametro;
vNF: Integer;
begin
  inherited;
  // Incluir Nota Fiscal
  try
    vNF := 0;
    vNF := TNotaFiscalRecebidaCompra.VerificarExistenciaPedidoCompraNF(DMPedidoCompra.fdqryTB_Pedido_COMPRAPDC_ID.asinteger);
    if (vNf > 0 ) then
    begin
      InitParametro(ParametroAberturaNF);
      ParametroAberturaNF.pInteger01 := vNf;
      if not(TRegistroUtilizado.VerificarRegistro('NOTA FISCAL', IntToStr(ParametroAberturaNF.pInteger01), 'A')) then
        Exit;
      try
        TNotaFiscalRecebida.AbrirManutencaoNotaFiscalRecebida('A', ParametroAberturaNF);
        exit;
      finally
        DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.Refresh;
      end;
    end;
    UClassPedidoCompra.IncluirNotaFiscalRecebida;
    UClassPedidoCompra.AbrirQueryLookups(Acao);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
    DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.Refresh;
end;

procedure TFrmManPedidoCompra.btnPesquisarClienteClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMPessoa.fdqryPESQUISA_PESSOA, 800, 600);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Fornecedor';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_FORNECEDOR.AsInteger := DMPessoa.fdqryPESQUISA_PESSOAPES_ID.AsInteger;
      dbedtPDC_FORNECEDOR.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TFrmManPedidoCompra.btnReceberTudoClick(Sender: TObject);
begin
  inherited;
  if (dbedtPDC_DT_RECEBIMENTO.Date > 0) then
  begin
    try
      UClassPedidoCompra.ReceberTudo(DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger);
      DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.Refresh;
      UClassPedidoCompra.CalcularValorPedidoCompra(Acao);
    except
      on E : Exception do
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoCompra.fdqryTB_PEDIDO_COMPRA), mtWarning, [mbOK], 0);
      end;
    end;
  end
  else
  begin
    MessageDlg('Informe a Data de Recebimento.', mtInformation, [mbOK], 0);
    dbedtPDC_DT_RECEBIMENTO.SetFocus;
  end;
end;

procedure TFrmManPedidoCompra.btnSalvarLayoutClick(Sender: TObject);
var
  vLayout: TMemoryStream;
begin
  try
    vHint := TGlobal.GetInstance.MensagemAviso('Salvando Grade', 1500);
    vLayout := TMemoryStream.Create;
    try
      if not(DMLayoutGrid.fdqryLISTA_LAYOUTLAY_ID.AsInteger > 0) then
        raise Exception.Create('Não existe Layout a ser salvo');

      cxgrdbtblvwItens.StoreToStream(vLayout);
      vLayout.Position := 0;
      DMLayoutGrid.fdqryLISTA_LAYOUT.Edit;
      DMLayoutGrid.fdqryLISTA_LAYOUTLAY_LAYOUT.LoadFromStream(vLayout);
      DMLayoutGrid.fdqryLISTA_LAYOUT.Post;

      if (DMLayoutGrid.fdtrnsLayoutGrid.Active) then
        DMLayoutGrid.fdtrnsLayoutGrid.Commit;
    finally
      FreeAndNil(vHint);
      FreeAndNil(vLayout);
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoCompra.btnSalvarLayoutCustoClick(Sender: TObject);
var
  vLayout: TMemoryStream;
begin
  try
    vHint := TGlobal.GetInstance.MensagemAviso('Salvando Grade', 1500);
    vLayout := TMemoryStream.Create;
    try
      if not(fdqryLAYOUT_CUSTOLAY_ID.AsInteger > 0) then
        raise Exception.Create('Não existe Layout a ser salvo');

      cxgrdbtblvwProdutoCustos.StoreToStream(vLayout);
      vLayout.Position := 0;
      fdqryLAYOUT_CUSTO.Edit;
      fdqryLAYOUT_CUSTOLAY_LAYOUT.LoadFromStream(vLayout);
      fdqryLAYOUT_CUSTO.Post;

      if (DMLayoutGrid.fdtrnsLayoutGrid.Active) then
        DMLayoutGrid.fdtrnsLayoutGrid.Commit;
    finally
      FreeAndNil(vHint);
      FreeAndNil(vLayout);
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoCompra.btnVendaSugeridoClick(Sender: TObject);
begin
  inherited;
  try
    UClassPedidoCompraCusto.AplicarPrecoSugerido(cxgrdbtblvwProdutoCustos);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoCompra.btnVisualizarControleClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencaoControle('V');
end;

procedure TFrmManPedidoCompra.btnVisualizarItemClick(Sender: TObject);
begin
  inherited;
  vAcaoItem := 'V';
  AbrirFormularioManutencaoItem();
end;

procedure TFrmManPedidoCompra.btnVisualizarPagClick(Sender: TObject);
begin
  inherited;
  AbrirManutencaoPagamento('V');
end;

procedure TFrmManPedidoCompra.btnVisualizarSitClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencaoSituacao('V');
end;

procedure TFrmManPedidoCompra.CarregarDadosFornecedor;
var
  vFornecedor: TPessoa;
begin
  edtNomeFantasiaApelido.Clear;
  maskCNPJCPF.Clear;
  edtIERG.Clear;
  if not(DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_FORNECEDOR.AsInteger > 0) then
    Exit;
  vFornecedor := UClassPessoa.RetornarDadosPessoa(DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_FORNECEDOR.AsInteger);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vFornecedor.PesId = 0) then
      begin
        DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_FORNECEDOR.Clear;
        dbedtPDC_FORNECEDOR.SetFocus;
        raise Exception.Create('Fornecedor informado não Existe');
      end;
      if (vFornecedor.PesStatus = 'I') then
      begin
        DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_FORNECEDOR.Clear;
        dbedtPDC_FORNECEDOR.SetFocus;
        raise Exception.Create('Fornecedor INATIVO não pode ser informado no Pagamento.');
      end;
      UClassPedidoCompra.PreencherContas;
    end;
    edtNomeFantasiaApelido.Text := vFornecedor.PesFantasiaApelido;
    if (vFornecedor.PesTipoPessoa = 'J') then
      maskCNPJCPF.Properties.EditMask := '00\.000\.000\\0000-00;0;_'
    else
      maskCNPJCPF.Properties.EditMask := '000\.000\.000\-00;0;_';
    maskCNPJCPF.Text := vFornecedor.PesCnpjCpf;
    edtIERG.Text := vFornecedor.PesIeRg;
  finally
    FreeAndNil(vFornecedor);
  end;
end;

procedure TFrmManPedidoCompra.CarregarDadosLocalEstoque;
var
  vLocalEstoque: TLocalEstoque;
begin
  if not(DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_LOCAL_ESTOQUE.AsInteger > 0) then
    Exit;
  vLocalEstoque := UClassLocalEstoque.RetornaDadosLocalEstoque(DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_LOCAL_ESTOQUE.AsInteger);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if not(vLocalEstoque.LocId > 0) then
      begin
        DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_LOCAL_ESTOQUE.Clear;
        dbedtNF_LOCAL_ESTOQUE.SetFocus;
        raise Exception.Create('Local Estoque informado não Existe');
      end;
      if (vLocalEstoque.LocStatus = 'I') then
      begin
        DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_LOCAL_ESTOQUE.Clear;
        dbedtNF_LOCAL_ESTOQUE.SetFocus;
        raise Exception.Create('Local Estoque inativo não pode ser informado');
      end;
    end;
  finally
    FreeAndNil(vLocalEstoque);
  end;
end;

procedure TFrmManPedidoCompra.CarregarDadosNatOp;
var
  vNaturezaoperacao: TNaturezaOperacao;
begin
  if (dbedtPDC_NATUREZA_OPERACAO.Text = EmptyStr) then
    Exit;
  vNaturezaOperacao := TNaturezaOperacaoCadController.RetornarDadosNatOp(DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_NATUREZA_OPERACAO.AsInteger);
  if (Acao = 'I') or (Acao = 'A') then
  begin
    if (vNaturezaOperacao.NopId = 0) then
    begin
      DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_NATUREZA_OPERACAO.Clear;
      dbedtPDC_NATUREZA_OPERACAO.SetFocus;
      raise Exception.Create('Natureza de operação informada não Existe');
    end;
    if (vNaturezaOperacao.NopEmitirReceber = 'E') then
    begin
      DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_NATUREZA_OPERACAO.Clear;
      dbedtPDC_NATUREZA_OPERACAO.SetFocus;
      raise Exception.Create('Natureza de operação informada deve ser de RECEBER');
    end;
    if not(vNaturezaOperacao.NopDestinatarioRemetente = 'F') then
    begin
      DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_NATUREZA_OPERACAO.Clear;
      dbedtPDC_NATUREZA_OPERACAO.SetFocus;
      raise Exception.Create('Natureza de operação informada deve ser destinada a FORNECEDOR');
    end;
    if (vNaturezaOperacao.NopStatus = 'I') then
    begin
      DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_NATUREZA_OPERACAO.Clear;
      dbedtPDC_NATUREZA_OPERACAO.SetFocus;
      raise Exception.Create('Natureza de operação INATIVA não pode ser informada no Pedido.');
    end;

    if (vNaturezaOperacao.NopEmpresa > 0) and (vNaturezaOperacao.NopEmpresa <> TGlobal.GetInstance.EmpId) then
    begin
      DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_NATUREZA_OPERACAO.Clear;
      dbedtPDC_NATUREZA_OPERACAO.SetFocus;
      raise Exception.Create('Natureza de operação inválida para essa EMPRESA.');
    end;

    DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_GERA_FINANCEIRO.AsString   := vNaturezaOperacao.NopGeraFinanceiro;
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ATUALIZAR_CUSTO.AsString   := vNaturezaOperacao.NopAtualizarCusto;
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_TIPO_PRECO.AsString        := vNaturezaOperacao.NopPrecoUtilizar;
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_MOVIMENTA_ESTOQUE.AsString := vNaturezaOperacao.NopMovimentaEstoque;

    if (vNaturezaOperacao.NopLocalEstoque > 0) and ((Acao = 'I') or not(DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_LOCAL_ESTOQUE.AsInteger > 0))then
      DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_LOCAL_ESTOQUE.AsInteger     := vNaturezaOperacao.NopLocalEstoque;

    UClassPedidoCompra.PreencherContas;
    AjustarControlesTela('NAT');
  end;
end;

procedure TFrmManPedidoCompra.CarregarDadosSituacao;
var
  vSituacao: TSituacao;
begin
  edtDescricaosituacao.Style.Color := clWhite;
  edtDescricaosituacao.StyleDisabled.Color := clWhite;
  edtDescricaosituacao.Clear;
  if not(DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_SITUACAO.AsInteger > 0) then
    Exit;
  vSituacao := UClassSituacao.RetornaDadosSituacao(DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_SITUACAO.AsInteger);
  try
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'N') or (Acao = 'P') or (Acao = 'DP') then
    begin
      if (vSituacao.SitId = 0) then
      begin
        MessageDlg('Situação não encontrada, verifique!', mtWarning, [mbOk], 0);
        DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_SITUACAO.Clear;
        Exit;
      end;
      if (vSituacao.SitStatus = 'I') then
      begin
        DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_SITUACAO.Clear;
        raise Exception.Create('Situação INATIVA não pode ser informada.');
      end;
    end;
    edtDescricaosituacao.Text := vSituacao.SitDescricao;
    if (vSituacao.SitCor <> EmptyStr) then
    begin
      edtDescricaosituacao.Style.Color := StringToColor(vSituacao.SitCor);
      edtDescricaosituacao.StyleDisabled.Color := StringToColor(vSituacao.SitCor);
      if (edtDescricaosituacao.StyleDisabled.Color = clWhite) or (edtDescricaosituacao.StyleDisabled.Color = clYellow) then
        edtDescricaosituacao.StyleDisabled.TextColor := clBlack
      else
        edtDescricaosituacao.StyleDisabled.TextColor := clWhite;
    end
    else
    begin
      edtDescricaosituacao.Style.Color := clNone;
      edtDescricaosituacao.StyleDisabled.Color := clNone;
      edtDescricaosituacao.StyleDisabled.TextColor := clBlack;
    end;
  finally
    FreeAndNil(vSituacao);
  end;
end;

procedure TFrmManPedidoCompra.CarregarLayout;
var
  vLayout: TMemoryStream;
begin
  if (DMLayoutGrid.fdqryLISTA_LAYOUTLAY_LAYOUT.AsString = EmptyStr) then
    exit;
  vLayout := TMemoryStream.Create;
  try
    DMLayoutGrid.fdqryLISTA_LAYOUTLAY_LAYOUT.SaveToStream(vLayout);
    vLayout.Position := 0;
    cxgrdbtblvwItens.RestoreFromStream(vLayout);
  finally
    FreeAndNil(vLayout);
  end;
end;

procedure TFrmManPedidoCompra.CarregarLayoutCusto;
var
  vLayout: TMemoryStream;
begin
  if (fdqryLAYOUT_CUSTOLAY_LAYOUT.AsString = EmptyStr) then
    exit;
  vLayout := TMemoryStream.Create;
  try
    fdqryLAYOUT_CUSTOLAY_LAYOUT.SaveToStream(vLayout);
    vLayout.Position := 0;
    cxgrdbtblvwProdutoCustos.RestoreFromStream(vLayout);
  finally
    FreeAndNil(vLayout);
  end;
end;

procedure TFrmManPedidoCompra.cbbLayoutCustoPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  AtualizarLayoutUsuarioCusto;
  CarregarLayoutCusto;
  btnSalvarLayoutCusto.Visible := fdqryLAYOUT_CUSTOLAY_USUARIO.AsInteger = TGlobal.GetInstance.UsuId;
  lblLayoutsCustos.Left := 5000;
  cbbLayoutCusto.Left := 6000;
  btnSalvarLayoutCusto.Left := 7000;
  btnLayoutsCustos.Left := 8000;
end;

procedure TFrmManPedidoCompra.cbbLayoutPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  AtualizarLayoutUsuario;
  CarregarLayout;
  btnSalvarLayout.Visible := DMLayoutGrid.fdqryLISTA_LAYOUTLAY_USUARIO.AsInteger = TGlobal.GetInstance.UsuId;
  lblLayout.Left := 5000;
  cbbLayout.Left := 6000;
  btnSalvarLayout.Left := 7000;
  btnLayouts.Left := 8000;
end;

procedure TFrmManPedidoCompra.cxgrdbclmncxgrdbtblvw1PDCI_QUANTIDADEPropertiesEditValueChanged(
  Sender: TObject);
var
  vValorAntigo: Currency;
  vAberturaAud: TParametro;
begin
  inherited;
  vValorAntigo := DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_QUANTIDADE.AsCurrency;
  vAberturaAud.pInteger01 := DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger;
  vAberturaAud.pInteger02 := DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_SEQUENCIA.AsInteger;
  UClassPedidoCompra.IniciarCadastroItem('A', vAberturaAud);
  DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.Post;
  DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QUANTIDADE.AsCurrency := DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_QUANTIDADE.AsCurrency;
  DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_UN_RECEBIDO.AsCurrency := DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_UNITARIO.AsCurrency;
  if (DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_DT_RECEBIMENTO.AsDateTime > 0) then
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QTDE_RECEBIDA.AsCurrency := DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_QUANTIDADE.AsCurrency;
  UClassPedidoCompra.FinalizarCadastroItem('CON', 'A');
  DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.Refresh;
end;

procedure TFrmManPedidoCompra.cxgrdbclmncxgrdbtblvw2PRDC_CUSTO_ADICIONALPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
//  try
//    DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.Post;
//    DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.Edit;
//    UClassPedidoCompra.CalcularCustonovo;
//    UClassPedidoCompraCusto.CalcularLucroProduto;
//  except
//    on E : Exception do
//    begin
//      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
//    end;
//  end;
end;

procedure TFrmManPedidoCompra.cxgrdbtblvwProdutoCustosPRDC_PRECO_CUSTO_NOVOCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if ((AViewInfo.GridRecord.Values[cxgrdbtblvwProdutoCustosPRDC_PRECO_CUSTO.Index]) < (AViewInfo.GridRecord.Values[cxgrdbtblvwProdutoCustosPRDC_PRECO_CUSTO_NOVO.Index])) then
  begin
    ACanvas.Canvas.Font.Color := clBlack;
    ACanvas.Canvas.Font.Style := [fsBold];
    ACanvas.Canvas.Brush.Color := $009F9FFF;
  end
  else
  begin
    ACanvas.Canvas.Font.Color := clBlack;
    ACanvas.Canvas.Font.Style := [fsBold];
    ACanvas.Canvas.Brush.Color := $00C1FF84;
  end;
end;

procedure TFrmManPedidoCompra.cxgrdbclmnPRDC_SELECIONADOPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  try
    UClassPedidoCompraCusto.CalcularAlterarPrecoVenda;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoCompra.cxgrdbtblvwProdLoteFC_QTDE_FALTANTECustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if (AViewInfo.GridRecord.Values[cxgrdbtblvwProdLoteFC_QTDE_FALTANTE.Index] > 0)then
  begin
    ACanvas.Canvas.Brush.Color := $009F9FFF;
    ACanvas.Canvas.Font.Color := clBlack;
    ACanvas.Canvas.Font.Style := [fsBold];
  end
  else
  begin
    ACanvas.Canvas.Font.Color := clBlack;
    ACanvas.Canvas.Font.Style := [fsBold];
  end;
end;

procedure TFrmManPedidoCompra.cxgrdbtblvwProdLoteFocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
  inherited;
  // Filtrar Query Insumos
  if (DMPedidoCompra.fdqryLISTA_PRODUTOS.Active) then
    UClassPedidoCompra.AbrirMovLote(DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger, DMPedidoCompra.fdqryLISTA_PRODUTOSPDCI_PRODUTO.AsInteger);
end;

procedure TFrmManPedidoCompra.cxgrdbtblvwProdutoCustosFocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
  inherited;
  cxgrdbtblvwProdutoCustosPRDC_LUCRO_NOVO.Options.Editing := DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_ALTERAR_PRECO.AsString = 'S';
  cxgrdbtblvwProdutoCustosPRDC_PRECO_VENDA_NOVO.Options.Editing := DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_ALTERAR_PRECO.AsString = 'S';
end;

procedure TFrmManPedidoCompra.cxgrdbtblvwProdutoCustosPRDC_CUSTO_ADICIONALPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  try
    DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.Post;
    DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.Edit;
    UClassPedidoCompraCusto.CalcularCustonovo;
    UClassPedidoCompraCusto.CalcularLucroNovo;
    UClassPedidoCompraCusto.CalcularValorCustoAdicional;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoCompra.cxgrdbtblvwProdutoCustosPRDC_LUCROCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
    if ((TGlobal.GetInstance.EmpcMarkupMin > 0) and (TGlobal.GetInstance.EmpcMarkupMax > 0)) then
  begin
    if ((AViewInfo.GridRecord.Values[cxgrdbtblvwProdutoCustosPRDC_LUCRO.Index]) > TGlobal.GetInstance.EmpcMarkupMin) and
       ((AViewInfo.GridRecord.Values[cxgrdbtblvwProdutoCustosPRDC_LUCRO.Index]) <= TGlobal.GetInstance.EmpcMarkupMax)
    then
    begin
      ACanvas.Canvas.Font.Color := clBlack;
      ACanvas.Canvas.Font.Style := [fsBold];
      ACanvas.Canvas.Brush.Color := $0000EAEA;
    end
    else
    if (TGlobal.GetInstance.EmpcMarkupMin >= (AViewInfo.GridRecord.Values[cxgrdbtblvwProdutoCustosPRDC_LUCRO.Index])) then
    begin
      ACanvas.Canvas.Font.Color := clBlack;
      ACanvas.Canvas.Font.Style := [fsBold];
      ACanvas.Canvas.Brush.Color := $009F9FFF;
    end
    else
    begin
      ACanvas.Canvas.Font.Color := clBlack;
      ACanvas.Canvas.Font.Style := [fsBold];
      ACanvas.Canvas.Brush.Color := $00C1FF84;
    end;
  end;
end;

procedure TFrmManPedidoCompra.cxgrdbtblvwProdutoCustosPRDC_LUCRO_NOVOCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
    if ((TGlobal.GetInstance.EmpcMarkupMin > 0) and (TGlobal.GetInstance.EmpcMarkupMax > 0)) then
  begin
    if ((AViewInfo.GridRecord.Values[cxgrdbtblvwProdutoCustosPRDC_LUCRO_NOVO.Index]) > TGlobal.GetInstance.EmpcMarkupMin) and
       ((AViewInfo.GridRecord.Values[cxgrdbtblvwProdutoCustosPRDC_LUCRO_NOVO.Index]) <= TGlobal.GetInstance.EmpcMarkupMax)
    then
    begin
      ACanvas.Canvas.Font.Color := clBlack;
      ACanvas.Canvas.Font.Style := [fsBold];
      ACanvas.Canvas.Brush.Color := $0000EAEA;
    end
    else
    if (TGlobal.GetInstance.EmpcMarkupMin >= (AViewInfo.GridRecord.Values[cxgrdbtblvwProdutoCustosPRDC_LUCRO_NOVO.Index])) then
    begin
      ACanvas.Canvas.Font.Color := clBlack;
      ACanvas.Canvas.Font.Style := [fsBold];
      ACanvas.Canvas.Brush.Color := $009F9FFF;
    end
    else
    begin
      ACanvas.Canvas.Font.Color := clBlack;
      ACanvas.Canvas.Font.Style := [fsBold];
      ACanvas.Canvas.Brush.Color := $00C1FF84;
    end;
  end;
end;

procedure TFrmManPedidoCompra.cxgrdbtblvwProdutoCustosPRDC_LUCRO_NOVOPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  try
    UClassPedidoCompraCusto.CalcularAlterarMarkup;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoCompra.cxgrdbtblvwProdutoCustosPRDC_PRECO_VENDA_NOVOPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  try
    UClassPedidoCompraCusto.CalcularAlterarPrecoVenda;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoCompra.cxGridDBTableView1FocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
  inherited;
  // Filtrar Query Insumos
  if (DMPedidoCompraControleQualidade.fdqryLISTA_PRODUTOS.Active) then
    UClassPedidoCompra.AbrirMovLoteContQualidade(DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger,
                                                 DMPedidoCompraControleQualidade.fdqryLISTA_PRODUTOSPDCI_PRODUTO.AsInteger);
end;

procedure TFrmManPedidoCompra.cxGridDBTableView1PDCI_QUANTIDADECustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  btnControleQualidade.Enabled := ((AViewInfo.GridRecord.Values[cxGridDBTableView1PDCI_QUANTIDADE.Index] -
                                    AViewInfo.GridRecord.Values[cxGridDBTableView1QTDE_CONTROLE_QUALIDADE.Index])  > 0);
end;

procedure TFrmManPedidoCompra.cxGridDBTableView1QTDE_CONTROLE_QUALIDADECustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if (AViewInfo.GridRecord.Values[cxGridDBTableView1QTDE_CONTROLE_QUALIDADE.Index] > 0)then
  begin
    ACanvas.Canvas.Brush.Color := $00D8FEC5;
    ACanvas.Canvas.Font.Color := clBlack;
    ACanvas.Canvas.Font.Style := [fsBold];
  end
  else
  begin
    ACanvas.Canvas.Font.Color := clBlack;
    ACanvas.Canvas.Font.Style := [fsBold];
  end;

end;

procedure TFrmManPedidoCompra.dbcbbPDC_FORNECEDORExit(Sender: TObject);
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

procedure TFrmManPedidoCompra.dbedtNF_LOCAL_ESTOQUEButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMLocalEstoque.fdqryPESQUISA_LOCAL_ESTOQUE , 600, 400);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Locais de Estoque';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_LOCAL_ESTOQUE.AsInteger := DMLocalEstoque.fdqryPESQUISA_LOCAL_ESTOQUELOC_ID.AsInteger;
        CarregarDadosLocalEstoque;
      end;
    finally
      FreeAndnil(FrmPesquisar);
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoCompra.dbedtNF_LOCAL_ESTOQUEExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosLocalEstoque;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoCompra.dbedtPDC_CUSTO_ADICIONALEnter(Sender: TObject);
begin
  inherited;
  vControleCustoAdicional := DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_CUSTO_ADICIONAL.AsCurrency;
end;

procedure TFrmManPedidoCompra.dbedtPDC_CUSTO_ADICIONALExit(Sender: TObject);
begin
  inherited;
  if (vControleCustoAdicional <> DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_CUSTO_ADICIONAL.AsCurrency) then
    UClassPedidoCompraCusto.RatearCustoAdicional;
end;

procedure TFrmManPedidoCompra.dbedtPDC_FORNECEDORButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, DMFornecedor.fdqryPESQUISA_FORNECEDOR, 800, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Fornecedores';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_FORNECEDOR.AsInteger := DMFOrnecedor.fdqryPESQUISA_FORNECEDORFOR_PESSOA.AsInteger;
        CarregarDadosFornecedor;
      end;
    finally
      FrmPesquisar.Release;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoCompra.fdqryTB_PEDIDO_COMPRA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoCompra.dbedtPDC_FORNECEDORExit(Sender: TObject);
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

procedure TFrmManPedidoCompra.dbedtPDC_NATUREZA_OPERACAOButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMNaturezaOperacao.fdqryPESQUISA_NAT_OP, 800, 500);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Natureza Operação';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_NATUREZA_OPERACAO.AsInteger := DMNaturezaOperacao.fdqryPESQUISA_NAT_OPNOP_ID.AsInteger;
        CarregarDadosNatOp;
      end;
    finally
      FrmPesquisar.Release;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoCompra.fdqryTB_PEDIDO_COMPRA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoCompra.dbedtPDC_NATUREZA_OPERACAOExit(Sender: TObject);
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

procedure TFrmManPedidoCompra.dbedtPDC_VALOR_DESCONTOExit(Sender: TObject);
begin
  inherited;
  // Calcular totais
//  if (DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_VALOR_DESCONTO.AsCurrency > 0) then
    UClassPedidoCompra.CalcularValorPedidoCompra(Acao);
end;

procedure TFrmManPedidoCompra.dbedtPDC_VALOR_DESPESASExit(Sender: TObject);
begin
  inherited;
  // Calcular totais
//  if (DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_VALOR_DESPESAS.AsCurrency > 0) then
    UClassPedidoCompra.CalcularValorPedidoCompra(Acao);
end;

procedure TFrmManPedidoCompra.dbedtPDC_VALOR_FRETEExit(Sender: TObject);
begin
  inherited;
  // Calcular totais
//  if (DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_VALOR_FRETE.AsCurrency > 0) then
    UClassPedidoCompra.CalcularValorPedidoCompra(Acao);
end;

procedure TFrmManPedidoCompra.edtPesquisaCustoPropertiesChange(Sender: TObject);
begin
  inherited;
  cxgrdbtblvwProdutoCustos.DataController.FindCriteria.text:=(edtPesquisaCusto.Text);
end;

procedure TFrmManPedidoCompra.edtPesquisaPropertiesChange(Sender: TObject);
begin
  inherited;
  cxgrdbtblvwItens.DataController.FindCriteria.text:=(edtPesquisa.Text);
end;

procedure TFrmManPedidoCompra.EnviarControleQualidade;
var
  pAbertura: TParametro;
  vIDControle: integer;
  pObjControle: TControleQualidade;
begin

  vIDControle := 0;

  pObjControle := TControleQualidade.Create;

  with pObjControle do
  begin
    try
      with DMPedidoCompraControleQualidade do
      begin
        CqlProduto    := fdqryLISTA_PRODUTOSPRD_CODIGO.AsInteger;

        if (fdqryLISTA_LOTES.RecordCount > 0) then
        begin
          CqlQuantidade := (fdqryLISTA_LOTESLMOV_QUANTIDADE.AsCurrency -
                            fdqryLISTA_PRODUTOSQTDE_CONTROLE_QUALIDADE.AsCurrency);

          CqlLote :=  fdqryLISTA_LOTESLOT_ID.AsInteger;
          CqlLoteSequencia := fdqryLISTA_LOTESLMOV_SEQUENCIA.AsInteger;
        end
        else
        begin
          CqlQuantidade := (fdqryLISTA_PRODUTOSPDCI_QUANTIDADE.AsCurrency -
                            fdqryLISTA_PRODUTOSQTDE_CONTROLE_QUALIDADE.AsCurrency); //pdci_quantidade_recebida
          CqlLote := 0;
        end;

        CqlOrigem := 'PEDIDO COMPRA';
        CqlIdOrigem := DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger;
        CqlLocalOrigem := DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_LOCAL_ESTOQUE.AsInteger;
        CqlValorUnitario := fdqryLISTA_PRODUTOSPDCI_VALOR_UNITARIO.AsCurrency;
        CqlTipoProduto := fdqryLISTA_PRODUTOSPDCI_TIPO_PRODUTO.AsString;
        CqlUnidade := fdqryLISTA_PRODUTOSPDCI_UNIDADE.AsString;
        CqlTitulo := dbcbbPDC_FORNECEDOR.Text;

        if (fdqryLISTA_PRODUTOSPRD_VALIDAR_QTDE_LOTE.AsString = 'S') then
        begin
          if not((fdqryLISTA_LOTESLMOV_QUANTIDADE.AsCurrency) -
              (fdqryLISTA_PRODUTOSQTDE_CONTROLE_QUALIDADE.AsCurrency) > 0)
          then
          begin
            Application.MessageBox('QUANTIDADE já foi toda enviada para o CONTROLE DE LOTE.', 'Atenção', MB_OK + MB_ICONINFORMATION);
            exit;
          end;
        end;
      end;

      //Seto pra fazer a validação da quantidade
      pAbertura.pCurrency10 := CqlQuantidade;

      //Pego o id para abrir a tela de controle de qualidade
      vIDControle := TControleQualidade.IncluirControleQualidade('I',
                                                                 pObjControle,
                                                                 DMPedidoCompra.fdtrnsPedidoCompra);
    finally
      FreeAndNil(pObjControle);
      DMPedidoCompraControleQualidade.fdqryLISTA_PRODUTOS.Refresh;
    end;
  end;
end;

procedure TFrmManPedidoCompra.ExportarHTMLClick(Sender: TObject);
begin
  inherited;
  ExportGridToHTML('Itens Compra ' + DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsString + '.xls', cxgrdItens, False);
  ShellExecute(Handle, 'open', pchar('Itens Compra ' + DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsString + '.html'), nil, nil, SW_SHOW);
end;

procedure TFrmManPedidoCompra.ExportarrExcelClick(Sender: TObject);
begin
  inherited;
  ExportGridToExcel('Itens Compra ' + DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsString + '.xls', cxgrdItens, False);
  ShellExecute(Handle, 'open', pchar('Itens Compra ' + DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsString + '.xls'), nil, nil, SW_SHOW);

end;

procedure TFrmManPedidoCompra.ExportarTexto1Click(Sender: TObject);
begin
  inherited;
  ExportGridToText('Itens Compra ' + DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsString + '.xls', cxgrdItens, False);
  ShellExecute(Handle, 'open', pchar('Itens Compra ' + DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsString + '.txt'), nil, nil, SW_SHOW);
end;

procedure TFrmManPedidoCompra.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  TRegistroUtilizado.ExcluirRegistroUtilizado('COMPRA', IntToStr(ParametroAbertura.pInteger01), Acao);
  AtualizarLayoutUsuario;
  AtualizarLayoutUsuarioCusto;
  UClassLayoutGrid.FecharQueryLayout;
  UClassPedidoCompra.FecharQueryLookups;
  UClassAuditoria.FecharQueryAuditoriaRegistro;
  UClassPedidoCompra.FecharQueryConf();
end;

procedure TFrmManPedidoCompra.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (pgcManutencao.ActivePage = tsDadosPrincipais) then
  begin
    if (Key = VK_F8) and (btnImportar.Visible) and (btnImportar.Enabled) then
      btnImportar.Click
    else
    if (Key = VK_F2) and (btnIncluirItem.Visible) and (btnIncluirItem.Enabled) then
      btnIncluirItem.Click
    else
    if (Key = VK_F3) and (btnAlterarItem.Visible) and (btnAlterarItem.Enabled)then
      btnAlterarItem.Click
    else
    if (Key = VK_F4) and (btnVisualizarItem.Visible) and (btnVisualizarItem.Enabled) then
      btnVisualizarItem.Click
    else
    if (Key = VK_F5) and (btnReceberTudo.Visible) and (btnReceberTudo.Enabled) then
      btnReceberTudo.Click
    else
    if (Key = VK_F10) and (btnExcluirItem.Visible) and (btnExcluirItem.Enabled) then
      btnExcluirItem.Click;
  end
  else
  if (pgcManutencao.ActivePage = tsLote) then
  begin
    if (Key = VK_F2) and (btnIncluirLote.Visible) then
      btnIncluirLote.Click
    else
    if (Key = VK_F7) and (btnLimparLote.Visible) then
      btnLimparLote.Click
    else
    if (Key = VK_F3) and (btnIncluirLote.Visible) then
      mniSelecionarLote1.Click
    else
    if (Key = VK_F5) and (btnIncluirLote.Visible) then
      GerarLoteAutomatico
    else
    if (Key = VK_F10) and (btnExcluirLote.Visible) then
      btnExcluirLote.Click;
  end
  else
  if (pgcManutencao.ActivePage = tsFinanceiro) then
  begin
    if (Key = VK_F2) and (btnIncluirPag.Enabled) and (btnIncluirPag.Visible) then
      btnIncluirPag.Click
    else
    if (Key = VK_F3) and (btnAlterarPag.Enabled) and (btnAlterarPag.Visible)then
      btnAlterarPag.Click
    else
    if (Key = VK_F4) and (btnVisualizarPag.Enabled) and (btnVisualizarPag.Visible) then
      btnVisualizarPag.Click
    else
    if (Key = VK_F10) and (btnExcluirPag.Enabled) and (btnExcluirPag.Visible) then
      btnExcluirPag.Click
    else
    if ((Shift = [ssCtrl]) and ((Key = 112) or (Key = 80))) then
      edtPesquisa.SetFocus;
  end
  else
  if (pgcManutencao.ActivePage = tsCustos) then
  begin
    if (Key = VK_F2) and (btnCalcularCustos.Visible) then
      btnCalcularCustos.Click
    else
    if (Key = VK_F6) and (btnAtualizarCustos.Visible)then
      btnAtualizarCustos.Click
    else
    if (Key = VK_F5) and (btnVendaSugerido.Visible)then
      btnVendaSugerido.Click
    else
    if (Key = VK_F4) and (btnGondola.Visible) then
      btnGondola.Click
    else
    if (Key = VK_F3) and (btnComposicaoPreco.Visible) then
      btnComposicaoPreco.Click;
  end
  else
  if (pgcManutencao.ActivePage = tsSituacao) then
  begin
    if (Key = VK_F2) and (btnIncluirSit.Visible) then
      btnIncluirSit.Click
    else
    if (Key = VK_F3) and (btnAlterarSit.Visible)then
      btnAlterarSit.Click
    else
    if (Key = VK_F4) and (btnVisualizarSit.Visible) then
      btnVisualizarSit.Click
    else
    if (Key = VK_F10) and (btnExcluirSit.Visible) then
      btnExcluirSit.Click;
  end
  else
  if (pgcManutencao.ActivePage = tsControleQualidade) then
  begin
    if (Key = VK_F2) and (btnControleQualidade.Visible) then
      btnControleQualidade.Click;
  end;
end;

procedure TFrmManPedidoCompra.FormShow(Sender: TObject);
begin
  vAction := 'act_Mov_Pedido_Compra';
  DS := DMPedidoCompra.dsTB_PEDIDO_COMPRA;
  Tabela := 'TB_PEDIDO_COMPRA';
  transacao := DMPedidoCompra.fdtrnsPedidoCompra;
  pEmpresa := true;
  inherited;
  UClassPedidoCompra.AbrirQueryConf;
  IniciarLayout;
  IniciarLayoutCusto;
  if (Acao = 'R') then
  begin
    btnSalvar.Visible := True;
    btnCancelar.Visible := True;
    btnProximo.Left := 0;
  end;  
  try
    UClassPedidoCompra.AbrirQueryLookups(Acao);
    UClassPedidoCompra.IniciarCadastro(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger;
    TRegistroUtilizado.IncluirRegistroUtilizado('COMPRA', DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsString, Acao);
    AjustarControlesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoCompra.fdqryTB_PEDIDO_COMPRA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoCompra.GerarLoteAutomatico;
var
  vProduto: TProduto;
  registro: TBookmark;
  vTemLote: Boolean;
begin
  registro := DMPedidoCompra.fdqryLISTA_PRODUTOS.GetBookmark;
  DMPedidoCompra.fdqryLISTA_PRODUTOS.DisableControls;
  DMPedidoCompra.fdqryLISTA_PRODUTOS.First;
  vTemLote := False;

  while not(DMPedidoCompra.fdqryLISTA_PRODUTOS.Eof) do
  begin
    if (DMPedidoCompra.fdqryLISTA_PRODUTOSPRD_GERAR_LOTE_AUTOMATICO.AsString = 'S') then
    begin
      if not(DMPedidoCompra.fdqryLISTA_PRODUTOSFC_QTDE_FALTANTE.AsCurrency > 0) then
      begin
        DMPedidoCompra.fdqryLISTA_PRODUTOS.Next;
        continue;
      end;

      AbrirLoteProduto('I', True);

      vTemLote := True;
    end;

    DMPedidoCompra.fdqryLISTA_PRODUTOS.Next;
  end;

  DMPedidoCompra.fdqryLISTA_PRODUTOS.EnableControls;

  if (Registro <> nil) and (DMPedidoCompra.fdqryLISTA_PRODUTOS.RecordCount > 0) then
  begin
    DMPedidoCompra.fdqryLISTA_PRODUTOS.GotoBookmark(Registro);
    DMPedidoCompra.fdqryLISTA_PRODUTOS.FreeBookmark(Registro);
  end;

  if vTemLote then
    MessageDlg('LOTE(S) gerado(s) com sucesso.', mtInformation, [mbOK], 0);
end;

procedure TFrmManPedidoCompra.GerarLotes1Click(Sender: TObject);
begin
  inherited;
  GerarLoteAutomatico;
end;

procedure TFrmManPedidoCompra.ImportarManifestoDestinatrio1Click(
  Sender: TObject);
var vAberturaNota: TParametro;
begin
  inherited;
  InitParametro(vAberturaNota);

  UClassManifestacaoDestinatario.FiltrarQuery('', '', '', 0, 0, ' (tb_nota_fiscal_destinada.NFD_NOTA_FISCAL is null ) and (tb_nota_fiscal_destinada.nfd_cnpj_cpf = ' + quotedstr(uClassGlobal.SoNumero(maskCNPJCPF.text)) + ') and (tb_nota_fiscal_destinada.NFD_XML is not null ) ','');
  FrmPesquisar := TFrmPesquisar.Create(Self, DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADA, 800, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Notas Destinadas Fornecedor:' + dbcbbPDC_FORNECEDOR.text;
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        try
            if (DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADANFD_XML.AsString = EmptyStr) then
            begin
              MessageDlg('Nota destinada não possui o XML gravado - VERIFIQUE', mtInformation, [mbOk], 0);
              exit;
            end
            else
            begin
              DMManifestacaoDestinatario.ACBrNFeNota.NotasFiscais.LoadFromString(DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADANFD_XML.AsString);
              if not(DMManifestacaoDestinatario.ACBrNFeNota.NotasFiscais.Count > 0) then
              begin
                DMManifestacaoDestinatario.ACBrNFeNota.NotasFiscais.Clear;
                raise Exception.Create('Não foi possível carregar o XML.' + sLineBreak + 'Tente fazer o download novamente.');
              end;
              DMManifestacaoDestinatario.ACBrNFeNota.NotasFiscais.Clear;
            end;
            vAberturaNota.pString01 := DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADANFD_XML.AsString;
            vAberturaNota.pInteger02 := DmPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger;
            vAberturaNota.pInteger03 := DmPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_NATUREZA_OPERACAO.AsInteger;
            vAberturaNota.pInteger04 := DmPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_FORNECEDOR.AsInteger;


            if TNotaFiscalRecebida.AbrirManutencaoNotaFiscalRecebida('I', vAberturaNota) > 0 then
              begin

                DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADA.Edit;
                DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADANFD_NOTA_FISCAL.AsInteger := FrmManNotaFiscalRecebida.ParametroAbertura.pInteger01;
                DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADA.Post;
             end;
          except
            on E : Exception do
            begin
              MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
            end;
        end;
      end;
    finally
      FrmPesquisar.Release;
      UClassManifestacaoDestinatario.FecharQueryLista();
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoCompra.fdqryTB_PEDIDO_COMPRA), mtWarning, [mbOK], 0);
    end;
  end;

end;

procedure TFrmManPedidoCompra.ImprimirDadosClick(Sender: TObject);
begin
  inherited;
  dxComponentPrinterLink1.PDFExportOptions.Title := 'Itens Compra ' + DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsString;
  dxComponentPrinterLink1.PDFExportOptions.DefaultFileName := 'Itens Compra ' + DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsString;
  dxComponentPrinterLink1.Preview;
end;

procedure TFrmManPedidoCompra.IniciarLayout;
var
  Permissao: TPermissao;
  Aview: TcxGridDBTableView;
  vArquivoGrid: TMemoryStream;
  vTitulo: TStringList;
  vUsuLayout: TUsuLayout;
begin
  UClassLayoutGrid.AbrirQueryLayout(Self.Name);
  vArquivoGrid := TMemoryStream.Create;
  try
    cxgrdbtblvwItens.StoreToStream(vArquivoGrid);
    vArquivoGrid.Position := 0;
    if not(DMLayoutGrid.fdqryLISTA_LAYOUT.RecordCount > 0) then
    begin
      vTitulo := TStringList.Create;
      vTitulo.Add('#NOME_FANTASIA');
      vTitulo.Add(Self.Caption);
      UClassLayoutGrid.IncluirLayoutPadrao(Self.Name, 'Pedido Compra Itens', vArquivoGrid, vTitulo);
      FreeAndNil(vTitulo);
    end
    else
    begin
      UClassLayoutGrid.AtualizarLayoutPadrao(Self.Name, vArquivoGrid);
    end;
  finally
    FreeAndNil(vArquivoGrid);
    AbrirQueryLayout(Self.Name);
  end;

  vUsuLayout := UClassLayoutGrid.RetornarDadosLayoutUsuario(Self.Name);
  try
    if (vUsuLayout.ULayLayout > 0) then
      DMLayoutGrid.fdqryLISTA_LAYOUT.Locate('lay_id', vUsuLayout.ULayLayout, [])
    else
      DMLayoutGrid.fdqryLISTA_LAYOUT.Locate('lay_padrao', 'S', []);
    cbbLayout.Text := DMLayoutGrid.fdqryLISTA_LAYOUTLAY_DESCRICAO.AsString;
    CarregarLayout;
    cbbLayout.Enabled := (vUsuLayout.ULayBloquear <> 'S');
    btnLayouts.Visible := (vUsuLayout.ULayBloquear <> 'S');
    cxgrdbtblvwItens.OptionsCustomize.ColumnsQuickCustomization := (vUsuLayout.ULayBloquear <> 'S');

  finally
    FreeAndNil(vUsuLayout);
  end;

  lblLayout.Left := 5000;
  cbbLayout.Left := 6000;
  btnSalvarLayout.Left := 7000;
  btnLayouts.Left := 8000;
end;

procedure TFrmManPedidoCompra.IniciarLayoutCusto;
var
  Permissao: TPermissao;
  Aview: TcxGridDBTableView;
  vArquivoGrid: TMemoryStream;
  vTitulo: TStringList;
  vUsuLayout: TUsuLayout;
begin
  fdqryLAYOUT_CUSTO.Close;
  fdqryLAYOUT_CUSTO.ParamByName('lay_grid').AsString := vNomeGridCusto;
  fdqryLAYOUT_CUSTO.ParamByName('lay_usuario').AsInteger := TGlobal.GetInstance.UsuId;
  fdqryLAYOUT_CUSTO.Open;
  vArquivoGrid := TMemoryStream.Create;
  try
    cxgrdbtblvwProdutoCustos.StoreToStream(vArquivoGrid);
    vArquivoGrid.Position := 0;
    if not(fdqryLAYOUT_CUSTO.RecordCount > 0) then
    begin
      vTitulo := TStringList.Create;
      vTitulo.Add('#NOME_FANTASIA');
      vTitulo.Add(vCapionGridCusto);
      UClassLayoutGrid.IncluirLayoutPadrao(vNomeGridCusto, vCapionGridCusto, vArquivoGrid, vTitulo);
      FreeAndNil(vTitulo);
    end
    else
    begin
      UClassLayoutGrid.AtualizarLayoutPadrao(vNomeGridCusto, vArquivoGrid);
    end;
  finally
    FreeAndNil(vArquivoGrid);
    fdqryLAYOUT_CUSTO.Refresh;
  end;

  vUsuLayout := UClassLayoutGrid.RetornarDadosLayoutUsuario(vNomeGridCusto);
  try
    if (vUsuLayout.ULayLayout > 0) then
      fdqryLAYOUT_CUSTO.Locate('lay_id', vUsuLayout.ULayLayout, [])
    else
      fdqryLAYOUT_CUSTO.Locate('lay_padrao', 'S', []);
    cbbLayoutCusto.Text := fdqryLAYOUT_CUSTOLAY_DESCRICAO.AsString;
    CarregarLayoutCusto;
    cbbLayoutCusto.Enabled := (vUsuLayout.ULayBloquear <> 'S');
    btnLayoutsCustos.Visible := (vUsuLayout.ULayBloquear <> 'S');
    cxgrdbtblvwProdutoCustos.OptionsCustomize.ColumnsQuickCustomization := (vUsuLayout.ULayBloquear <> 'S');

  finally
    FreeAndNil(vUsuLayout);
  end;

  lblLayoutsCustos.Left := 5000;
  cbbLayoutCusto.Left := 6000;
  btnSalvarLayoutCusto.Left := 7000;
  btnLayoutsCustos.Left := 8000;

end;

procedure TFrmManPedidoCompra.miDescontoPedidoClick(Sender: TObject);
var
  vParametroDesc: TParametro;
begin
  inherited;
  if (DmPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_STATUS.asstring = 'R') then
  begin
    MessageDlg('Pedido já recebido não permite aplicar desconto - VERIFIQUE', mtWarning,[mbOk], 0);
    Exit;
  end;
  vParametroDesc.pString01  := 'D';
  frmManPedidoVendaDesAcre := TfrmManPedidoVendaDesAcre.Create(Self, Acao, vParametroDesc);
  try
    if (frmManPedidoVendaDesAcre.ShowModal = mrOk) then
    begin
      try
        ParametroAbertura.pCurrency01 := 0;
        if (Acao = 'R')  or (Acao = 'A') then
          UClassPedidoCompra.CalcularDescontoPedido(frmManPedidoVendaDesAcre.vTipo, frmManPedidoVendaDesAcre.vValor);
      except
        on E: Exception do
        begin
          MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
        end;
      end;
    end;
  finally
    FreeAndNil(frmManPedidoVendaDesAcre);
  end;
end;


procedure TFrmManPedidoCompra.mniExcluirtodosqtdezerada1Click(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Tem certeza que deseja excluir todos itens com qtde zerada?', mtConfirmation, mbYesNo, 0) <> mrYes) then
      Exit;
    UClassPedidoCompra.ExcluirPedidoCompraItem(DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger, True);
    DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.Refresh();
    UClassPedidoCompra.CalcularValorPedidoCompra(Acao);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoCompra.fdqryTB_PEDIDO_COMPRA), mtWarning, [mbOK], 0);
    end;
  end;
end;


procedure TFrmManPedidoCompra.mniSelecionarLote1Click(Sender: TObject);
begin
  inherited;
  if not(DMPedidoCompra.fdqryLISTA_PRODUTOSFC_QTDE_FALTANTE.AsCurrency > 0) then
  begin
    MessageDlg('Produto já teve o lote todo informado.', mtInformation, [mbOk], 0);
    exit;
  end;
  AbrirLoteProduto('P');
end;


procedure TFrmManPedidoCompra.pgcManutencaoChange(Sender: TObject);
var
  pAbertura: TParametro;
begin
  inherited;
  try
    if (pgcManutencao.ActivePage = tsAuditoria) then
    begin
      // Abrir Query Auditoria
      UClassAuditoria.AbrirQueryAuditoriaRegistro('TB_PEDIDO_COMPRA', DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsString, DMPedidoCompra.fdtrnsPedidoCompra);
    end
    else
    if (pgcManutencao.ActivePage = tsLote) then
    begin
      if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem, 'ITENS')))   then
        raise Exception.Create(mensagem);
      UClassPedidoCompra.AbrirProdutoLote(DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger);
      AjustarControlesTela('LOTE')
    end
    else
    if (pgcManutencao.ActivePage = tsCustos) then
    begin
      // Abrir Query Auditoria
      AjustarControlesTela('CUSTOS');
    end
    else
    if (pgcManutencao.ActivePage = tsSituacao) then
    begin
      pAbertura.pInteger01 := DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger;
      UClassPedidoCompra.AbrirQueryListaSituacoes(pAbertura);
    end
    else
    if (pgcManutencao.ActivePage = tsControleQualidade) then
      UClassPedidoCompra.AbrirProdutoLoteContQualidade(DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoCompra.fdqryTB_PEDIDO_COMPRA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoCompra.pgcControleChange(Sender: TObject);
begin
  inherited;
  if (pgcControle.ActivePage = tsQualidade) then
    UClassPedidoCompra.AbrirControleQualidade(DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger);
end;

function TFrmManPedidoCompra.ValidarCampos(var mensagem: string;
  pSituacao: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'FORNECEDOR', DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_FORNECEDOR.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPDC_FORNECEDOR.SetFocus;
    Result := False;
    Exit;
  end;
  if ((Acao = 'R') or (Acao = 'N')) and not(DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_DT_RECEBIMENTO.AsDateTime > 0) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPDC_DT_RECEBIMENTO.SetFocus;
    Result := False;
    Exit;
  end;
  if (pSituacao = 'GRAVAR') then
  begin
    if not(DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.RecordCount > 0) then
    begin
      mensagem := ' Pedido de Compra não possui itens! - VERIFIQUE';
      pgcManutencao.ActivePage := tsDadosPrincipais;
      cxgrdItens.SetFocus;
      Result := False;
      Exit;
    end;

    if (DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_DT_RECEBIMENTO.AsDateTime > 0) then
    begin
      UClassPedidoCompra.AbrirProdutoLote(DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger);
      if (DMPedidoCompra.fdqryLISTA_PRODUTOS.RecordCount > 0) then
      begin
        DMPedidoCompra.fdqryLISTA_PRODUTOS.Filtered := False;
        DMPedidoCompra.fdqryLISTA_PRODUTOS.Filter := 'FC_QTDE_FALTANTE > 0 and PRD_VALIDAR_QTDE_LOTE = ''S''';
        DMPedidoCompra.fdqryLISTA_PRODUTOS.Filtered := True;
        try
          if (DMPedidoCompra.fdqryLISTA_PRODUTOS.RecordCount > 0) then
          begin
            mensagem := 'Existem produtos com Lotes Faltantes - VERIFIQUE';

            pgcManutencao.ActivePage := tsLote;
            Result := False;
            Exit;
          end;
        finally
          DMPedidoCompra.fdqryLISTA_PRODUTOS.Filtered := False;
          UClassPedidoCompra.AbrirProdutoLote(DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger);
        end;
      end;
    end;
  end;
  Result := True;
end;

procedure TFrmManPedidoCompra.AlterarLigacao();
var
  vAberturaSubGrupo: TParametro;
  vAcao: String;
  Permissao: TPermissao;
begin
  if (not (DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPRD_SUBGRUPO.AsInteger > 0))then
  begin
    MessageDlg('Produto ' + DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPRD_CODIGO.AsString + ' - ' +DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPRD_DESCRICAO.AsString + ' não possui subgrupo ligação.' , mtWarning, [mbOK], 0);
    Exit;
  end;
  InitParametro(vAberturaSubGrupo);
  vAberturaSubGrupo.pInteger01 := DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPRD_SUBGRUPO.AsInteger;
  Permissao := TGlobal.GetInstance.HabilitarFuncoesForm('act_Cad_Prod_Sub_Grupo');
  if (Permissao.pAlterar = 'S') then
    vAcao := 'A'
  else
    vAcao := 'V';
  try
    FrmManProdSubGrupo := TFrmManProdSubGrupo.Create(nil, vAcao, vAberturaSubGrupo);
    if (FrmManProdSubGrupo.ShowModal = mrOk) then
    begin
      if (vAcao = 'A') then
      begin
        DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.Refresh;
        UClassPrecificacao.AtualizarVendaLigacao(DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPRD_SUBGRUPO.AsInteger);
      end;
    end;
  finally
    FreeandNil(FrmManProdSubGrupo);
  end;
end;



end.



