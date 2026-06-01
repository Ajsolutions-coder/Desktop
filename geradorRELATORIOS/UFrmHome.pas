unit UFrmHome;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, dxGDIPlusClasses, Vcl.ExtCtrls,
  Vcl.Imaging.jpeg, TDI, VisualizaImagensDasGuiasAbertas, UPrincipal,
  JvExControls, JvGradient, cxGraphics,
  cxControls, cxScrollBox, cxLookAndFeels, cxLookAndFeelPainters, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinMetropolis, dxSkinMetropolisDark,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, JvGIF, Vcl.StdCtrls, UDMBase, Vcl.Menus,
  cxContainer, cxEdit, cxStyles, cxCustomData, Data.DB, cxDBData, Vcl.ComCtrls,
  dxCore, cxDateUtils, cxFilter, cxData, cxDataStorage, cxNavigator,
  cxImageComboBox, dxLayoutControlAdapters,
  dxLayoutcxEditAdapters, dxLayoutContainer, cxCurrencyEdit, cxDropDownEdit,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxMaskEdit, cxCalendar, cxGridLevel,
  cxGridChartView, cxGridDBChartView, cxClasses, cxGridCustomView, cxGrid,
  cxTextEdit, cxDBEdit, cxButtons, dxLayoutControl, dxLayoutLookAndFeels, DateUtils,
  VCLTee.TeEngine, VCLTee.DBChart, VCLTee.TeeDBCrossTab, dxSkinscxPCPainter, ACBrUtil,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxDateRanges,
  dxScrollbarAnnotations, Vcl.ToolWin, JvExExtCtrls, JvExtComponent, JvRollOut,
  System.ImageList, Vcl.ImgList, TDBXTreeRelatorio, dxSkinWXI, dxUIAClasses,
  Vcl.Mask, JvExMask, JvToolEdit, cxButtonEdit, System.Actions, Vcl.ActnList;

type
  TFrmHome = class(TForm)
    imgRevenda: TImage;
    dxlytcntrlDashBoard: TdxLayoutControl;
    dbedtBRINDE_QTDE: TcxDBCurrencyEdit;
    dbedtBRINDE_VALOR: TcxDBCurrencyEdit;
    dbedtPEDIDO_CANC_QTDE: TcxDBCurrencyEdit;
    dbedtPEDIDO_CANC_VALOR: TcxDBCurrencyEdit;
    dbedtDEV_QTDE: TcxDBCurrencyEdit;
    dbedtDEV_VALOR: TcxDBCurrencyEdit;
    dbedtPEDIDO_FAT_QTDE: TcxDBCurrencyEdit;
    dbedtPEDIDO_FAT_COM: TcxDBCurrencyEdit;
    dbedtPEDIDO_FAT_DESC: TcxDBCurrencyEdit;
    dbedtPEDIDO_FAT_VALOR: TcxDBCurrencyEdit;
    dbedtPEDIDO_FAT_VALOR_COM: TcxDBCurrencyEdit;
    dbedtPEDIDO_FAT_VALOR_DESC: TcxDBCurrencyEdit;
    dbedtPEDIDO_AB_QTDE: TcxDBCurrencyEdit;
    dbedtPEDIDO_AB_COM: TcxDBCurrencyEdit;
    dbedtPEDIDO_AB_DESC: TcxDBCurrencyEdit;
    dbedtPEDIDO_AB_VALOR: TcxDBCurrencyEdit;
    dbedtPEDIDO_AB_VALOR_COM: TcxDBCurrencyEdit;
    dbedtPEDIDO_AB_VALOR_DESC: TcxDBCurrencyEdit;
    dbedtPEDIDO_BLOQ_QTDE: TcxDBCurrencyEdit;
    dbedtPEDIDO_BLOQ_COM: TcxDBCurrencyEdit;
    dbedtPEDIDO_BLOQ_DESC: TcxDBCurrencyEdit;
    dbedtPEDIDO_BLOQ_VALOR: TcxDBCurrencyEdit;
    dbedtPEDIDO_BLOQ_VALOR_COM: TcxDBCurrencyEdit;
    dbedtPEDIDO_BLOQ_VALOR_DESC: TcxDBCurrencyEdit;
    cxGrid1: TcxGrid;
    cxgrdbchrtvwFaturamento: TcxGridDBChartView;
    cxgrdbchrtvwFaturamentoDataGroup2: TcxGridDBChartDataGroup;
    cxgrdbchrtvwFaturamentoSeries1: TcxGridDBChartSeries;
    cxgrdbchrtvwFaturamentoSeries2: TcxGridDBChartSeries;
    cxgrdbchrtvwFaturamentoSeries3: TcxGridDBChartSeries;
    cxGridLevel1: TcxGridLevel;
    cxGrid2: TcxGrid;
    cxgrdbchrtvwReceberTipo: TcxGridDBChartView;
    cxGridLevel2: TcxGridLevel;
    dxlytcntrlDashBoardGroup_Root: TdxLayoutGroup;
    dxlytcntrlDashBoardGroup25: TdxLayoutGroup;
    dxlytcntrlDashBoardGroup27: TdxLayoutGroup;
    dxlytcntrlDashBoardItem35: TdxLayoutItem;
    dxlytcntrlDashBoardItem36: TdxLayoutItem;
    dxlytcntrlDashBoardGroup22: TdxLayoutGroup;
    dxlytcntrlDashBoardGroup24: TdxLayoutGroup;
    dxlytcntrlDashBoardItem33: TdxLayoutItem;
    dxlytcntrlDashBoardItem34: TdxLayoutItem;
    dxlytcntrlDashBoardGroup28: TdxLayoutGroup;
    dxlytcntrlDashBoardGroup30: TdxLayoutGroup;
    dxlytcntrlDashBoardItem37: TdxLayoutItem;
    dxlytcntrlDashBoardItem38: TdxLayoutItem;
    dxlytcntrlDashBoardGroup14: TdxLayoutGroup;
    dxlytcntrlDashBoardGroup15: TdxLayoutGroup;
    dxlytcntrlDashBoardItem21: TdxLayoutItem;
    dxlytcntrlDashBoardItem22: TdxLayoutItem;
    dxlytcntrlDashBoardItem23: TdxLayoutItem;
    dxlytcntrlDashBoardGroup16: TdxLayoutGroup;
    dxlytcntrlDashBoardItem24: TdxLayoutItem;
    dxlytcntrlDashBoardItem25: TdxLayoutItem;
    dxlytcntrlDashBoardItem26: TdxLayoutItem;
    dxlytcntrlDashBoardGroup11: TdxLayoutGroup;
    dxlytcntrlDashBoardGroup12: TdxLayoutGroup;
    dxlytcntrlDashBoardItem12: TdxLayoutItem;
    dxlytcntrlDashBoardItem15: TdxLayoutItem;
    dxlytcntrlDashBoardItem17: TdxLayoutItem;
    dxlytcntrlDashBoardGroup13: TdxLayoutGroup;
    dxlytcntrlDashBoardItem18: TdxLayoutItem;
    dxlytcntrlDashBoardItem19: TdxLayoutItem;
    dxlytcntrlDashBoardItem20: TdxLayoutItem;
    dxlytcntrlDashBoardGroup17: TdxLayoutGroup;
    dxlytcntrlDashBoardGroup18: TdxLayoutGroup;
    dxlytcntrlDashBoardItem27: TdxLayoutItem;
    dxlytcntrlDashBoardItem28: TdxLayoutItem;
    dxlytcntrlDashBoardItem29: TdxLayoutItem;
    dxlytcntrlDashBoardGroup19: TdxLayoutGroup;
    dxlytcntrlDashBoardItem30: TdxLayoutItem;
    dxlytcntrlDashBoardItem31: TdxLayoutItem;
    dxlytcntrlDashBoardItem32: TdxLayoutItem;
    dxlytcntrlDashBoardGroup23: TdxLayoutGroup;
    dxlytcntrlDashBoardItem39: TdxLayoutItem;
    dxLayoutItem1: TdxLayoutItem;
    dxlytgrpReceber: TdxLayoutGroup;
    dxLayoutItem27: TdxLayoutItem;
    imgPequena: TImage;
    dxlytgrpPagar: TdxLayoutGroup;
    cxstylrpstryCores: TcxStyleRepository;
    cxstylCor1: TcxStyle;
    cxstylCor2: TcxStyle;
    cxstylCor3: TcxStyle;
    cxstylSel: TcxStyle;
    cxstylInativo: TcxStyle;
    dxLayoutLookAndFeelList1: TdxLayoutLookAndFeelList;
    dxLayoutCxLookAndFeel1: TdxLayoutCxLookAndFeel;
    cxgrdbchrtvwReceberTipoSeries1: TcxGridDBChartSeries;
    cxStyle1: TcxStyle;
    cxstylfooter: TcxStyle;
    pnlDados: TPanel;
    btnAbrirDashBoard: TcxButton;
    dxLayoutGroup1: TdxLayoutGroup;
    dxLayoutGroup4: TdxLayoutGroup;
    dxLayoutItem3: TdxLayoutItem;
    cxGrid4: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridDBColumn1: TcxGridDBColumn;
    cxGridDBColumn2: TcxGridDBColumn;
    cxGridDBColumn3: TcxGridDBColumn;
    cxGridDBColumn4: TcxGridDBColumn;
    cxGridLevel4: TcxGridLevel;
    dxLayoutItem4: TdxLayoutItem;
    cxGrid5: TcxGrid;
    cxGridDBChartView1: TcxGridDBChartView;
    cxgrdbchrtdtgrpPagarMES: TcxGridDBChartDataGroup;
    cxGridDBChartSeries1: TcxGridDBChartSeries;
    cxGridLevel5: TcxGridLevel;
    dxLayoutGroup2: TdxLayoutGroup;
    dxLayoutGroup3: TdxLayoutGroup;
    dxLayoutGroup5: TdxLayoutGroup;
    dxlytgrpFat: TdxLayoutGroup;
    dxlytgrpPedidos: TdxLayoutGroup;
    dxLayoutItem10: TdxLayoutItem;
    cxGrid7: TcxGrid;
    cxGridDBChartView2: TcxGridDBChartView;
    cxGridLevel7: TcxGridLevel;
    dxLayoutItem5: TdxLayoutItem;
    cxGrid6: TcxGrid;
    cxGridDBChartView3: TcxGridDBChartView;
    cxGridLevel6: TcxGridLevel;
    dxlytgrpNotasFiscais: TdxLayoutGroup;
    cxgrdbchrtdtgrpReceberTipoMes: TcxGridDBChartDataGroup;
    cxgrdbchrtvwReceberTipoSeries2: TcxGridDBChartSeries;
    cxGridDBChartView1Series1: TcxGridDBChartSeries;
    cxstyl1: TcxStyle;
    cxGridDBChartView2Series1: TcxGridDBChartSeries;
    cxGridDBChartView2Series2: TcxGridDBChartSeries;
    cxGridDBChartView2Series3: TcxGridDBChartSeries;
    cxgrdbchrtdtgrpPedidoMes: TcxGridDBChartDataGroup;
    cxstyl2: TcxStyle;
    cxstyl3: TcxStyle;
    cxGridDBChartView3Series1: TcxGridDBChartSeries;
    cxGridDBChartView3Series2: TcxGridDBChartSeries;
    cxGridDBChartView3Series5: TcxGridDBChartSeries;
    cxGridDBChartView3Series6: TcxGridDBChartSeries;
    cxgrdbchrtdtgrpNFMes: TcxGridDBChartDataGroup;
    cxStyle2: TcxStyle;
    cxstyldenegado: TcxStyle;
    cxstylinuti: TcxStyle;
    dxLayoutItem2: TdxLayoutItem;
    cxGrid3: TcxGrid;
    cxgrdbtblvwReceberTipo: TcxGridDBTableView;
    cxgrdbtblvwReceberTipoESP_SEQUENCIA: TcxGridDBColumn;
    cxgrdbtblvwReceberTipoESP_ID: TcxGridDBColumn;
    cxgrdbtblvwReceberTipoESP_DESCRICAO: TcxGridDBColumn;
    cxgrdbtblvwReceberTipoVALOR_ABERTO: TcxGridDBColumn;
    cxGridLevel3: TcxGridLevel;
    cxGrid3Level1: TcxGridLevel;
    cxGrid3DBChartView1: TcxGridDBChartView;
    cxGrid3DBChartView1Series1: TcxGridDBChartSeries;
    cxGrid3DBChartView1DataGroup1: TcxGridDBChartDataGroup;
    pnlControleDashboard: TPanel;
    btnFecharDashBoard: TcxButton;
    btnDesfazerAlteracoes: TcxButton;
    btnResetar: TcxButton;
    btnConfigurarDashboard: TcxButton;
    btnPersonalizarTela: TcxButton;
    btnSalvarTela: TcxButton;
    btnExportarLayout: TcxButton;
    btnImportarLayout: TcxButton;
    flsvdlgPEDIDO: TFileSaveDialog;
    dlgOpen1: TOpenDialog;
    dxlytgrpFinanceiro: TdxLayoutGroup;
    dxlytgrpOS: TdxLayoutGroup;
    dxLayoutItem6: TdxLayoutItem;
    cxGrid8: TcxGrid;
    cxGridDBChartView4: TcxGridDBChartView;
    cxGridDBChartDataGroup1: TcxGridDBChartDataGroup;
    cxGridDBChartSeries2: TcxGridDBChartSeries;
    cxGridDBChartSeries4: TcxGridDBChartSeries;
    cxGridLevel8: TcxGridLevel;
    cxGridDBChartView4Series1: TcxGridDBChartSeries;
    cxGridDBChartView4Series2: TcxGridDBChartSeries;
    statPrincipal: TStatusBar;
    ilTreeView: TImageList;
    il_rel: TImageList;
    tmr_VerificaRel: TTimer;
    imglst_rel: TImageList;
    pnlArvoreAniversariantes: TJvRollOut;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    Panel1: TPanel;
    pnl_treerelpasta1: TPanel;
    rdgrpAniversariante: TRadioGroup;
    grpFiltro: TGroupBox;
    lbl3: TLabel;
    lbl4: TLabel;
    edtDataFinal: TJvDateEdit;
    edtDataInicial: TJvDateEdit;
    pnlBotoes: TPanel;
    btnFiltrar: TcxButton;
    btnWhatsApp: TcxButton;
    actlsMensagem: TActionList;
    actEnviarMsg: TAction;
    cxgrdAniversario: TcxGrid;
    cxgrdbtblvwAniversarioDBTableView1: TcxGridDBTableView;
    cxgrdbclmnAniversarioDBTableView1PRD_ID: TcxGridDBColumn;
    cxgrdbclmnAniversarioDBTableView1PRD_CODIGO_IMENDES: TcxGridDBColumn;
    cxgrdbclmnAniversarioDBTableView1PRD_DESCRICAO: TcxGridDBColumn;
    cxgrdlvlAniversarioLevel1: TcxGridLevel;
    rdgrpTipo: TRadioGroup;
    cxgrdbclmnAniversarioDBTableView1Column1: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure btnFecharDashBoardClick(Sender: TObject);
    procedure btnAbrirDashBoardClick(Sender: TObject);
    procedure btnPersonalizarTelaClick(Sender: TObject);
    procedure btnConfigurarDashboardClick(Sender: TObject);
    procedure btnSalvarTelaClick(Sender: TObject);
    procedure btnDesfazerAlteracoesClick(Sender: TObject);
    procedure btnResetarClick(Sender: TObject);
    procedure btnExportarLayoutClick(Sender: TObject);
    procedure btnImportarLayoutClick(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormResize(Sender: TObject);
  private
    { Private declarations }
    Visualizador: IVisualizador;

    procedure MostrarDashBoard;
    procedure CarregarLayout;
    procedure CarregarLayoutPadrao;
    procedure MostrarImagem(pDashBoard: Boolean);
    procedure SalvarLayoutPadrao;

    var
      vHint: THintWindow;

  public
    { Public declarations }
    procedure ConstruirArvoreAniversariante(Filtro: String = '');
    procedure CliqueArvoreAni(Sender: TObject);

  end;

var
  FrmHome: TFrmHome;
  ScrolBox: TScrollBox;
  vDashBoard, vAtualizar: Boolean;

implementation

{$R *.dfm}

uses UClassGerenciamento, UClassGlobal, UDMGeradorRelatorios, UGeradorRelatorio, UnitfrmGeradorRelatorio; //, UManDashboard;

procedure TFrmHome.MostrarDashBoard;
begin
//  imgPequena.Visible := false;
//
//  if FileExists(ExtractFilePath(Application.exename) + 'logoPequena.png') then
//    begin
//       imgPequena.Picture.LoadFromFile(ExtractFilePath(Application.exename) + 'logoPequena.png');
//       imgPequena.Visible := True;
//       imgPequena.BringToFront;
//    end
//  else
//  if FileExists(DMBase.CaminhoImagem) then
//    begin
//      imgPequena.Picture.LoadFromFile(DMBase.CaminhoImagem);
//      imgPequena.Visible := True;
//      imgPequena.BringToFront;
//    end;
//
//    imgRevenda.Visible := False;
//
//    pnlDados.BringToFront;
//    pnlDados.Align := alClient;
//    dxlytcntrlDashBoard.Align := alClient;
//    dxlytcntrlDashBoardGroup_Root.AlignVert := avClient;
//    dxlytcntrlDashBoardGroup_Root.AlignHorz := ahClient;
//    dxlytcntrlDashBoard.Visible := True;
//    dxlytcntrlDashBoard.BringToFront;
////    pnlControleDashboard.Visible := (Tglobal.GetInstance.UsuAdministrador = 'S');
//    pnlControleDashboard.BringToFront;
//
//      //  cxgrdbchrtdtgrpReceberTipoDia.Visible := True;
//    cxgrdbchrtdtgrpReceberTipoMES.Visible :=  DMDashBoard.fdqryTB_DASH_BOARDDSH_TIPO_FILTRO_REC.AsString = 'M';
//    if (cxgrdbchrtdtgrpReceberTipoMES.Visible) then
//      cxgrdbchrtdtgrpReceberTipoMES.Active;
//
//  //  cxgrdbchrtdtgrpPagarDia.Visible := True;
//    cxgrdbchrtdtgrpPagarMES.Visible :=  DMDashBoard.fdqryTB_DASH_BOARDDSH_TIPO_FILTRO_PAG.AsString = 'M';
//    if (cxgrdbchrtdtgrpPagarMES.Visible) then
//      cxgrdbchrtdtgrpPagarMES.Active;
//
//
//  //  cxgrdbchrtdtgrpPedidoData.Visible := True;
//    cxgrdbchrtdtgrpPedidoMes.Visible :=  DMDashBoard.fdqryTB_DASH_BOARDDSH_TIPO_FILTRO_FAT.AsString = 'M';
//    if (cxgrdbchrtdtgrpPedidoMes.Visible) then
//      cxgrdbchrtdtgrpPedidoMes.Active;
//
//    cxgrdbchrtdtgrpNFMes.Visible :=  DMDashBoard.fdqryTB_DASH_BOARDDSH_TIPO_FILTRO_FAT.AsString = 'M';
//    if (cxgrdbchrtdtgrpNFMes.Visible) then
//      cxgrdbchrtdtgrpNFMes.Active;
//
//    if (DMDashBoard.fdqryTB_DASH_BOARDDSH_VALOR_FILTRO_REC.AsInteger = 1) then
//      dxlytgrpReceber.CaptionOptions.Text := 'Contas à receber ' + iif(DMDashBoard.fdqryTB_DASH_BOARDDSH_TIPO_FILTRO_REC.AsString = 'M', ' no próximo Mês', 'até amanhã')
//    else
//    if (DMDashBoard.fdqryTB_DASH_BOARDDSH_VALOR_FILTRO_REC.AsInteger > 0) then
//      dxlytgrpReceber.CaptionOptions.Text := 'Contas à receber nos próximos ' + DMDashBoard.fdqryTB_DASH_BOARDDSH_VALOR_FILTRO_REC.AsString + ' ' + iif(DMDashBoard.fdqryTB_DASH_BOARDDSH_TIPO_FILTRO_REC.AsString = 'M', 'Meses', 'Dias')
//    else
//    if (DMDashBoard.fdqryTB_DASH_BOARDDSH_VALOR_FILTRO_REC.AsInteger = 0) then
//      dxlytgrpReceber.CaptionOptions.Text := 'Contas à receber ' + iif(DMDashBoard.fdqryTB_DASH_BOARDDSH_TIPO_FILTRO_REC.AsString = 'M', 'esse Mês', 'Hoje');
//
//    if (DMDashBoard.fdqryTB_DASH_BOARDDSH_VALOR_FILTRO_PAG.AsInteger = 1) then
//      dxlytgrpPagar.CaptionOptions.Text := 'Contas à pagar ' + iif(DMDashBoard.fdqryTB_DASH_BOARDDSH_TIPO_FILTRO_PAG.AsString = 'M', 'no próximo Mês', 'até amanhã')
//    else
//    if (DMDashBoard.fdqryTB_DASH_BOARDDSH_VALOR_FILTRO_PAG.AsInteger > 0) then
//      dxlytgrpPagar.CaptionOptions.Text := 'Contas à pagar nos próximos ' + DMDashBoard.fdqryTB_DASH_BOARDDSH_VALOR_FILTRO_PAG.AsString + ' ' + iif(DMDashBoard.fdqryTB_DASH_BOARDDSH_TIPO_FILTRO_PAG.AsString = 'M', 'Meses', 'Dias')
//    else
//    if (DMDashBoard.fdqryTB_DASH_BOARDDSH_VALOR_FILTRO_PAG.AsInteger = 0) then
//      dxlytgrpPagar.CaptionOptions.Text := 'Contas à pagar ' + iif(DMDashBoard.fdqryTB_DASH_BOARDDSH_TIPO_FILTRO_PAG.AsString = 'M', 'esse Mês', 'Hoje');
//
//    if (DMDashBoard.fdqryTB_DASH_BOARDDSH_VALOR_FILTRO_FAT.AsInteger = 1) then
//      dxlytgrpPedidos.CaptionOptions.Text := 'Pedidos faturados ' + iif(DMDashBoard.fdqryTB_DASH_BOARDDSH_TIPO_FILTRO_FAT.AsString = 'M', 'no último Mês', 'Ontem')
//    else
//    if (DMDashBoard.fdqryTB_DASH_BOARDDSH_VALOR_FILTRO_FAT.AsInteger > 0) then
//      dxlytgrpPedidos.CaptionOptions.Text := 'Pedidos faturados nos últimos ' + DMDashBoard.fdqryTB_DASH_BOARDDSH_VALOR_FILTRO_FAT.AsString + ' ' + iif(DMDashBoard.fdqryTB_DASH_BOARDDSH_TIPO_FILTRO_FAT.AsString = 'M', 'Meses', 'Dias')
//    else
//    if (DMDashBoard.fdqryTB_DASH_BOARDDSH_VALOR_FILTRO_FAT.AsInteger = 0) then
//      dxlytgrpPedidos.CaptionOptions.Text := 'Pedidos faturados  ' + iif(DMDashBoard.fdqryTB_DASH_BOARDDSH_TIPO_FILTRO_FAT.AsString = 'M', 'esse Mês', 'Hoje');
//
//    if (DMDashBoard.fdqryTB_DASH_BOARDDSH_VALOR_FILTRO_FAT.AsInteger = 1) then
//      dxlytgrpOS.CaptionOptions.Text := 'Ordens Serviço faturadas ' + iif(DMDashBoard.fdqryTB_DASH_BOARDDSH_TIPO_FILTRO_FAT.AsString = 'M', 'no último Mês', 'Ontem')
//    else
//    if (DMDashBoard.fdqryTB_DASH_BOARDDSH_VALOR_FILTRO_FAT.AsInteger > 0) then
//      dxlytgrpOS.CaptionOptions.Text := 'Ordens Serviço faturadas nos últimos ' + DMDashBoard.fdqryTB_DASH_BOARDDSH_VALOR_FILTRO_FAT.AsString + ' ' + iif(DMDashBoard.fdqryTB_DASH_BOARDDSH_TIPO_FILTRO_FAT.AsString = 'M', 'Meses', 'Dias')
//    else
//    if (DMDashBoard.fdqryTB_DASH_BOARDDSH_VALOR_FILTRO_FAT.AsInteger = 0) then
//      dxlytgrpOS.CaptionOptions.Text := 'Ordens Serviço faturadas  ' + iif(DMDashBoard.fdqryTB_DASH_BOARDDSH_TIPO_FILTRO_FAT.AsString = 'M', 'esse Mês', 'Hoje');
//
//    if (DMDashBoard.fdqryTB_DASH_BOARDDSH_VALOR_FILTRO_FAT.AsInteger = 1) then
//      dxlytgrpNotasFiscais.CaptionOptions.Text := 'Notas Fiscais Emitidas ' + iif(DMDashBoard.fdqryTB_DASH_BOARDDSH_TIPO_FILTRO_FAT.AsString = 'M', 'no último Mês', 'Ontem')
//    else
//    if (DMDashBoard.fdqryTB_DASH_BOARDDSH_VALOR_FILTRO_FAT.AsInteger > 0) then
//      dxlytgrpNotasFiscais.CaptionOptions.Text := 'Notas Fiscais Emitidas nos últimos ' + DMDashBoard.fdqryTB_DASH_BOARDDSH_VALOR_FILTRO_FAT.AsString + ' ' + iif(DMDashBoard.fdqryTB_DASH_BOARDDSH_TIPO_FILTRO_FAT.AsString = 'M', 'Meses', 'Dias')
//    else
//    if (DMDashBoard.fdqryTB_DASH_BOARDDSH_VALOR_FILTRO_FAT.AsInteger = 0) then
//      dxlytgrpNotasFiscais.CaptionOptions.Text := 'Notas Fiscais Emitidas  ' + iif(DMDashBoard.fdqryTB_DASH_BOARDDSH_TIPO_FILTRO_FAT.AsString = 'M', 'esse Mês', 'Hoje');
//
//    if (DMDashBoard.fdqryTB_DASH_BOARDDSH_VALOR_FILTRO_FAT.AsInteger = 1) then
//      dxlytgrpFat.CaptionOptions.Text := 'Faturamento ' + iif(DMDashBoard.fdqryTB_DASH_BOARDDSH_TIPO_FILTRO_FAT.AsString = 'M', 'do último Mês', 'de Ontem')
//    else
//    if (DMDashBoard.fdqryTB_DASH_BOARDDSH_VALOR_FILTRO_FAT.AsInteger > 0) then
//      dxlytgrpFat.CaptionOptions.Text := 'Faturamento dos últimos ' + DMDashBoard.fdqryTB_DASH_BOARDDSH_VALOR_FILTRO_FAT.AsString + ' ' + iif(DMDashBoard.fdqryTB_DASH_BOARDDSH_TIPO_FILTRO_FAT.AsString = 'M', 'Meses', 'Dias')
//    else
//    if (DMDashBoard.fdqryTB_DASH_BOARDDSH_VALOR_FILTRO_FAT.AsInteger = 0) then
//      dxlytgrpFat.CaptionOptions.Text := 'Faturamento ' + iif(DMDashBoard.fdqryTB_DASH_BOARDDSH_TIPO_FILTRO_FAT.AsString = 'M', 'esse Mês', 'de Hoje');
//
//    btnPersonalizarTela.Visible := (TGlobal.GetInstance.UsuAdministrador = 'S');
//    btnSalvarTela.Visible := (TGlobal.GetInstance.UsuAdministrador = 'S');
//    btnConfigurarDashboard.Visible := (TGlobal.GetInstance.UsuAdministrador = 'S');
//    btnResetar.Visible := (TGlobal.GetInstance.UsuAdministrador = 'S');
//    btnDesfazerAlteracoes.Visible := (TGlobal.GetInstance.UsuAdministrador = 'S');
//    btnConfigurarDashboard.Visible := (TGlobal.GetInstance.UsuAdministrador = 'S');
//    btnImportarLayout.Visible := (TGlobal.GetInstance.UsuAdministrador = 'S');
//    btnExportarLayout.Visible := (TGlobal.GetInstance.UsuAdministrador = 'S');
end;

procedure TFrmHome.btnAbrirDashBoardClick(Sender: TObject);
begin
  vDashBoard := True;
//  UClassDashboard.AbrirDashBoard;
  Self.MostrarImagem(True);
  CarregarLayout;
end;

procedure TFrmHome.btnFecharDashBoardClick(Sender: TObject);
begin
  vDashBoard := False;
  Self.MostrarImagem(False);
end;

procedure TFrmHome.btnImportarLayoutClick(Sender: TObject);
begin
  inherited;
  dlgOpen1.Title := 'Selecione o Arquivo de Layout do Dashboard';
  dlgOpen1.InitialDir := ExtractFileDir(application.ExeName);
  if dlgOpen1.Execute then
  begin
    dxlytcntrlDashBoard.LoadFromIniFile(dlgOpen1.FileName);
  end;
end;

procedure TFrmHome.btnConfigurarDashboardClick(Sender: TObject);
begin
//  Application.CreateForm(TFrmManDashboard, FrmManDashboard);
//  try
//    if (FrmManDashboard.ShowModal = mrOK) then
//    begin
////      UClassDashboard.AbrirDashBoard;
//      Self.MostrarDashBoard;
//    end;
//  finally
//    FreeAndNil(FrmManDashboard);
//  end;
end;

procedure TFrmHome.btnDesfazerAlteracoesClick(Sender: TObject);
begin
  CarregarLayout;
end;

procedure TFrmHome.btnExportarLayoutClick(Sender: TObject);
begin
  inherited;
  try
    flsvdlgPEDIDO.Title := 'Exportar Layout Dashboard';
    flsvdlgPEDIDO.DefaultFolder := ExtractFileDir(application.ExeName);

    flsvdlgPEDIDO.DefaultExtension := '*.ini';
    flsvdlgPEDIDO.FileName := 'DashboardUP.ini';

    if flsvdlgPEDIDO.Execute then
    begin
      dxlytcntrlDashBoard.SaveToIniFile(flsvdlgPEDIDO.FileName);
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmHome.btnPersonalizarTelaClick(Sender: TObject);
begin
  dxlytcntrlDashBoard.Customization := True;
end;

procedure TFrmHome.btnResetarClick(Sender: TObject);
begin
  if (MessageDlg('Tem certeza que deseja resetar o layout do dashboard?', mtConfirmation, mbYesNo, 0) <> mrYes) then
    exit;
  try
    vHint := TGlobal.GetInstance.MensagemAviso('Resetando Layout', 1500);

//    try
//      DMDashBoard.fdqryTB_DASH_BOARD.Edit;
//      DMDashBoard.fdqryTB_DASH_BOARDDSH_LAYOUT_ATUAL.Clear;
//      DMDashBoard.fdqryTB_DASH_BOARD.Post;
//
//      if (DMDashBoard.fdtrnsDashboard.Active) then
//        DMDashBoard.fdtrnsDashboard.Commit;
//    finally
//      FreeAndNil(vHint);
//    end;
    CarregarLayoutPadrao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmHome.btnSalvarTelaClick(Sender: TObject);
var
  vLayout: TMemoryStream;
begin
  if (MessageDlg('Tem certeza que deseja salvar o layout do dashboard?', mtConfirmation, mbYesNo, 0) <> mrYes) then
    exit;
  try
    vLayout := TMemoryStream.Create;
    try
      dxlytcntrlDashBoard.SaveToStream(vLayout);
      vLayout.Position := 0;
//      DMDashBoard.fdqryTB_DASH_BOARD.Edit;
//      DMDashBoard.fdqryTB_DASH_BOARDDSH_LAYOUT_ATUAL.LoadFromStream(vLayout);
//      DMDashBoard.fdqryTB_DASH_BOARD.Post;
//
//      if (DMDashBoard.fdtrnsDashboard.Active) then
//        DMDashBoard.fdtrnsDashboard.Commit;
    finally
      FreeAndNil(vLayout);
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmHome.CarregarLayout;
var
  vLayout: TMemoryStream;
begin
//  if (DMDashBoard.fdqryTB_DASH_BOARDDSH_LAYOUT_ATUAL.AsString = EmptyStr) then
//  begin
//    MostrarDashBoard;
//    exit;
//  end;
//  vLayout := TMemoryStream.Create;
//  try
//    DMDashBoard.fdqryTB_DASH_BOARDDSH_LAYOUT_ATUAL.SaveToStream(vLayout);
//    vLayout.Position := 0;
//    dxlytcntrlDashBoard.LoadFromStream(vLayout);
//    MostrarDashBoard;
//  finally
//    FreeAndNil(vLayout);
//  end;
end;

procedure TFrmHome.CarregarLayoutPadrao;
var
  vLayout: TMemoryStream;
begin
//  if (DMDashBoard.fdqryTB_DASH_BOARDDSH_LAYOUT_PADRAO.AsString = EmptyStr) then
//  begin
//    MostrarDashBoard;
//    exit;
//  end;
//  vLayout := TMemoryStream.Create;
//  try
//    DMDashBoard.fdqryTB_DASH_BOARDDSH_LAYOUT_PADRAO.SaveToStream(vLayout);
//    vLayout.Position := 0;
//    dxlytcntrlDashBoard.LoadFromStream(vLayout);
//    MostrarDashBoard;
//  finally
//    FreeAndNil(vLayout);
//  end;
end;

procedure TFrmHome.CliqueArvoreAni(Sender: TObject);
begin

end;

procedure TFrmHome.ConstruirArvoreAniversariante(Filtro: String);
begin

end;

procedure TFrmHome.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  vDashBoard := False;
//  UClassDashboard.FecharQueryConf;
end;

procedure TFrmHome.FormDestroy(Sender: TObject);
begin
  vDashBoard := False;
//  UClassDashboard.FecharQueryConf;
end;

procedure TFrmHome.FormResize(Sender: TObject);
begin
  imgRevenda.BringToFront;
  imgRevenda.Align := alClient;
  imgRevenda.Refresh;
end;

procedure TFrmHome.FormShow(Sender: TObject);
var
  Pag: Integer;
  vCaminhoLogo: string;
begin
//  if Assigned(ScrolBox) then
//    ScrolBox.Destroy;
//
//  ScrolBox := TScrollBox.Create(Self);
//  scrlbxForm.Align := alClient;
//  scrlbxForm.Visible := True;


//  Visualizador := TVisualizaImagensDasGuiasAbertas.Create(scrlbxForm, FTDI);
//  FTDI.VisualizarAbas(Visualizador, TFrmHome);
//  scrlbxForm.Visible := (scrlbxForm.ComponentCount > 0);

  try
//    tmrDash.Enabled := True;
//    if (vDashBoard) then
//    begin
//      UClassDashboard.AbrirDashBoard;
//      if not(DMDashBoard.fdqryTB_DASH_BOARDDSH_EMPRESA.AsInteger > 0) then
//      begin
//        UClassDashboard.IniciarCadastroConf;
//        UClassDashboard.FinalizarCadastroConf('CON');
//        UClassDashboard.AbrirDashBoard;
//      end;
//
//      SalvarLayoutPadrao;
//      vDashBoard := (DMDashBoard.fdqryTB_DASH_BOARDDSH_ABERTO.AsString = 'S');
//      Self.MostrarImagem(vDashBoard);
//      if vDashBoard then
//      begin
//        CarregarLayout;
//      end;
//    end
//    else
//      Self.MostrarImagem(vDashBoard);
  finally

  end;

  //Carregar logo tela principal
  vCaminhoLogo := ExtractFilePath(Application.ExeName) + 'Imagens\logo\Home';

  if FilesExists(vCaminhoLogo + '.png') then
    vCaminhoLogo := vCaminhoLogo + '.png'
  else
  if FilesExists(vCaminhoLogo + '.jpg') then
    vCaminhoLogo := vCaminhoLogo + '.jpg'
  else
  if FilesExists(vCaminhoLogo + '.jpeg') then
    vCaminhoLogo := vCaminhoLogo + '.jpeg'
  else
  if FilesExists(vCaminhoLogo + '.bmp') then
    vCaminhoLogo := vCaminhoLogo + '.bmp';

  if FilesExists(vCaminhoLogo) then
  begin
    imgRevenda.Picture := nil;
    imgRevenda.Picture.LoadFromFile(vCaminhoLogo);
    imgRevenda.Stretch := True;
    imgRevenda.Refresh;
    statPrincipal.Visible := False;
  end
  else
    statPrincipal.Visible := True;
end;

procedure TFrmHome.MostrarImagem(pDashBoard: Boolean);
begin
////  LockWindowUpdate(Self.Handle);
//  try
//    pnlDados.Visible := pDashBoard;
//    btnAbrirDashBoard.Visible := not(pnlDados.Visible) and (TGlobal.GetInstance.UsuDashboard = 'S');
//
//    // mostrar dash board
//    if (pnlDados.Visible) then
//    begin
////      MostrarDashBoard;
//    end
//    else
//    begin
//      imgRevenda.Picture := nil;
//
//      if FileExists(ExtractFilePath(Application.exename) + 'logo.png') then
//      begin
//        imgRevenda.Picture.LoadFromFile(ExtractFilePath(Application.exename) + 'logo.png');
//        imgRevenda.Visible := True;
//        imgRevenda.BringToFront;
//        imgRevenda.Align := alClient;
//      end
//      else
//      if FileExists(DMBase.CaminhoImagem) then
//      begin
//        imgRevenda.Picture.LoadFromFile(DMBase.CaminhoImagem);
//        imgRevenda.Visible := True;
//        imgRevenda.BringToFront;
//        imgRevenda.Align := alClient;
//      end;
//    end;
//  finally
////    LockWindowUpdate(0);
//  end;
end;

procedure TFrmHome.SalvarLayoutPadrao;
var
  vArquivoLayout: TMemoryStream;
begin
//  vArquivoLayout := TMemoryStream.Create;
//  try
//    dxlytcntrlDashBoard.SaveToStream(vArquivoLayout);
//    vArquivoLayout.Position := 0;
//    DMDashBoard.fdqryTB_DASH_BOARD.Edit;
//    DMDashBoard.fdqryTB_DASH_BOARDDSH_LAYOUT_PADRAO.LoadFromStream(vArquivoLayout);
//    DMDashBoard.fdqryTB_DASH_BOARD.Post;
//
//    if (DMDashBoard.fdtrnsDashboard.Active) then
//      DMDashBoard.fdtrnsDashboard.Commit;
//  finally
//    FreeAndNil(vArquivoLayout);
//  end;
end;

end.
