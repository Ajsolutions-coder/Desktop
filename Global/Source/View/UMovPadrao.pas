unit UMovPadrao;

interface

uses
  Winapi.Windows, System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms,
  cxStyles,
  cxGridLevel,
  cxGridCustomTableView,
  cxGridDBTableView, cxGrid, Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls, UClassGlobal,
  ACBrEnterTab, Vcl.AppEvnts, cxControls,
  Data.DB, cxClasses, ACBrBase, cxGridCustomView,
  cxGridTableView, cxGraphics, cxLookAndFeels, cxLookAndFeelPainters,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, cxDBData,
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
  dxSkinscxPCPainter, cxGridCustomPopupMenu, cxGridPopupMenu, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  dxSkinsdxBarPainter, dxSkinsdxRibbonPainter, Vcl.Menus, cxGridExportLink, Winapi.ShellAPI,
  Vcl.ImgList, System.ImageList, dxSkinMetropolis, dxSkinMetropolisDark,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxGDIPlusClasses,
  cxButtons, dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxDateRanges,
  dxScrollbarAnnotations, dxBarBuiltInMenu, cxImageList, dxSkinWXI, dxUIAClasses;

type
  TFrmMovPadrao = class(TForm)
    pnlDados: TPanel;
    pnlControles: TPanel;
    btnFiltrar: TBitBtn;
    btnVisualizar: TBitBtn;
    btnIncluir: TBitBtn;
    btnAlterar: TBitBtn;
    btnExcluir: TBitBtn;
    btnCancelar: TBitBtn;
    btnImprimir: TBitBtn;
    btnSair: TBitBtn;
    cxgrdCadastro: TcxGrid;
    cxgrdCadastroDBTableView1: TcxGridDBTableView;
    cxgrdCadastroLevel1: TcxGridLevel;
    ApplicationEvents: TApplicationEvents;
    ACBrEnterTab: TACBrEnterTab;
    cxstylrpstryCores: TcxStyleRepository;
    cxstylCor1: TcxStyle;
    cxstylCor2: TcxStyle;
    cxstylCor3: TcxStyle;
    pnlLegenda: TPanel;
    grpLegenda: TGroupBox;
    cxGridPopupMenu1: TcxGridPopupMenu;
    dxComponentPrinter: TdxComponentPrinter;
    dxComponentPrinterLink1: TdxGridReportLink;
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
    ilOpcoes: TcxImageList;
    btnOpcoes: TcxButton;
    cxstylCorSel: TcxStyle;
    pnlTitulo: TPanel;
    procedure btnAlterarClick(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnImprimirClick(Sender: TObject);
    procedure btnSairClick(Sender: TObject);
    procedure cxgrdCadastroDBTableView1CellDblClick(
      Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure ExpandirAgrupamentos1Click(Sender: TObject);
    procedure FecharGrupos1Click(Sender: TObject);
    procedure ImprimirDadosClick(Sender: TObject);
    procedure ExportarrExcelClick(Sender: TObject);
    procedure ExportarTexto1Click(Sender: TObject);
    procedure ExportarHTMLClick(Sender: TObject);
    procedure SalvarGrade1Click(Sender: TObject);
    procedure RestaurarGradeDefault1Click(Sender: TObject);
    procedure imgRefreshClick(Sender: TObject);
    procedure imgAttClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    vAcaoManutencao: String;
    vAction: String;
    ParametroAbertura: TParametro;
    SqlPadrao: String;
    vMensagem: string;
    vHint: THintWindow;
    Permissao: TPermissao;

  end;

var
  FrmMovPadrao: TFrmMovPadrao;

implementation

{$R *.dfm}

procedure TFrmMovPadrao.btnAlterarClick(Sender: TObject);
begin
  vAcaoManutencao := 'A';
end;



procedure TFrmMovPadrao.btnCancelarClick(Sender: TObject);
begin
  vAcaoManutencao := 'C';
end;

procedure TFrmMovPadrao.btnExcluirClick(Sender: TObject);
begin
  vAcaoManutencao := 'E';
end;

procedure TFrmMovPadrao.btnImprimirClick(Sender: TObject);
begin
  vAcaoManutencao := 'P';
end;

procedure TFrmMovPadrao.btnIncluirClick(Sender: TObject);
begin
  vAcaoManutencao := 'I';
end;

procedure TFrmMovPadrao.btnSairClick(Sender: TObject);
begin
  Self.Close;
end;

procedure TFrmMovPadrao.btnVisualizarClick(Sender: TObject);
begin
  vAcaoManutencao := 'V';
end;

procedure TFrmMovPadrao.cxgrdCadastroDBTableView1CellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
begin
  btnVisualizar.Click;
end;

procedure TFrmMovPadrao.ExpandirAgrupamentos1Click(Sender: TObject);
begin
  cxgrdCadastroDBTableView1.DataController.Groups.FullExpand;
end;

procedure TFrmMovPadrao.ExportarHTMLClick(Sender: TObject);
begin
  ExportGridToHTML(pnlTitulo.Caption + '.html', cxgrdCadastro, False);
  ShellExecute(Handle, 'open', pchar(pnlTitulo.Caption + '.html'), nil, nil, SW_SHOW);
end;

procedure TFrmMovPadrao.ExportarrExcelClick(Sender: TObject);
begin
  ExportGridToExcel(pnlTitulo.Caption + '.xls', cxgrdCadastro, False);
  ShellExecute(Handle, 'open', pchar(pnlTitulo.Caption + '.xls'), nil, nil, SW_SHOW);
end;

procedure TFrmMovPadrao.ExportarTexto1Click(Sender: TObject);
begin
  ExportGridToText(pnlTitulo.Caption + '.txt', cxgrdCadastro, False);
  ShellExecute(Handle, 'open', pchar(pnlTitulo.Caption + '.txt'), nil, nil, SW_SHOW);
end;

procedure TFrmMovPadrao.FecharGrupos1Click(Sender: TObject);
begin
  cxgrdCadastroDBTableView1.DataController.Groups.FullCollapse;
end;

procedure TFrmMovPadrao.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_F1)and(btnFiltrar.Enabled) then
    btnFiltrar.Click
  else
  if (Key = VK_F4)and(btnVisualizar.Enabled) then
    btnVisualizar.Click
  else
  if (Key = VK_F2)and(btnIncluir.Enabled) then
    btnIncluir.Click
  else
  if (Key = VK_F3)and(btnAlterar.Enabled) then
    btnAlterar.Click
  else
  if (Key = VK_F10)and(btnExcluir.Enabled) then
    btnExcluir.Click
  else
  if (Key = VK_F11)and(btnCancelar.Enabled) then
    btnCancelar.Click
  else
  if (Key = VK_F8)and(btnImprimir.Enabled) then
    btnImprimir.Click
  else
  if (Key = VK_F6)and(btnOpcoes.Enabled) then
    btnOpcoes.Click
  else
  if (Key = VK_F5) then
    cxgrdCadastroDBTableView1.DataController.DataSource.DataSet.Refresh
  else
  if (Key = VK_ESCAPE) then
    btnSair.Click;
end;

procedure TFrmMovPadrao.FormShow(Sender: TObject);
begin
  if FileExists(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini') then
    cxgrdCadastroDBTableView1.RestoreFromIniFile(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini');

  // dimensão padrão
  Self.Height := 600;
  Self.Width := 800;
  if (not(TGlobal.GetInstance.UsuarioSistema) and not(TGlobal.GetInstance.Demo)) then
  begin
    Permissao := TGlobal.GetInstance.HabilitarFuncoesForm(vAction);
    btnIncluir.Enabled := (Permissao.pIncluir = 'S');
    btnExcluir.Enabled := (Permissao.pExcluir = 'S');
    btnAlterar.Enabled := (Permissao.pAlterar = 'S');
    btnCancelar.Enabled := (Permissao.pCancelar = 'S');
  end;
end;

procedure TFrmMovPadrao.imgAttClick(Sender: TObject);
begin
  cxgrdCadastroDBTableView1.DataController.DataSource.DataSet.Refresh;
end;

procedure TFrmMovPadrao.imgRefreshClick(Sender: TObject);
begin
 cxgrdCadastroDBTableView1.DataController.DataSource.DataSet.Refresh;
end;

procedure TFrmMovPadrao.ImprimirDadosClick(Sender: TObject);
begin
  dxComponentPrinterLink1.PrinterPage.PageHeader.CenterTitle.Clear;
  dxComponentPrinterLink1.PrinterPage.PageHeader.Font.Name := 'Times New Roman' ;
  dxComponentPrinterLink1.PrinterPage.PageHeader.Font.Size := 20;
  dxComponentPrinterLink1.PrinterPage.PageHeader.CenterTitle.Add(pnlTitulo.Caption);

  dxComponentPrinterLink1.PDFExportOptions.Title := pnlTitulo.Caption;
  dxComponentPrinterLink1.PDFExportOptions.DefaultFileName := pnlTitulo.Caption;
  dxComponentPrinterLink1.Preview;
end;

procedure TFrmMovPadrao.RestaurarGradeDefault1Click(Sender: TObject);
begin
  try
    vHint := TGlobal.GetInstance.MensagemAviso('ARQUIVO DE CONFIGURAÇÃO DELETADO', 2000);
    DeleteFile(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini');
  finally
    FreeAndNil(vHint);
  end;
end;

procedure TFrmMovPadrao.SalvarGrade1Click(Sender: TObject);
begin
  try
    vHint := TGlobal.GetInstance.MensagemAviso('GRADE SALVA COM SUCESSO', 1500);
    if not(DirectoryExists(ExtractFilePath(Application.ExeName) + '\Grids')) then
      CreateDir(ExtractFilePath(Application.ExeName) + '\Grids');

    cxgrdCadastroDBTableView1.StoreToIniFile(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini', True, [gsoUseSummary]);
  finally
    FreeAndNil(vHint);
  end;
end;

end.
