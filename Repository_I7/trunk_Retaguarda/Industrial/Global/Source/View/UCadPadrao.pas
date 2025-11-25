unit UCadPadrao;

interface

uses
  Winapi.Windows, System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.ExtCtrls,
  cxStyles,
  Vcl.StdCtrls,
  Vcl.Buttons, cxGridLevel, cxGridCustomTableView,
  cxGridDBTableView, cxGrid, cxTextEdit,
  cxDropDownEdit, UClassGlobal, Vcl.AppEvnts, ACBrEnterTab,
  cxCheckBox, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, cxCustomData, cxDataStorage,
  cxNavigator, Data.DB, cxDBData, ACBrBase, cxClasses, cxGridCustomView,
  cxGridTableView, cxMaskEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, dxSkinscxPCPainter,
  cxGridCustomPopupMenu, cxGridPopupMenu, cxGridExportLink, Winapi.ShellAPI,
  Vcl.Menus, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSFillPatterns, dxPSEdgePatterns,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  dxPSContainerLnk, Vcl.ImgList, System.ImageList, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinsdxBarPainter, dxSkinsdxRibbonPainter, cxFilter, cxData,
  dxPSCompsProvider, dxPSPDFExportCore, dxPSPDFExport, cxButtons;

type
  TFrmCadPadrao = class(TForm)
    pnlDados: TPanel;
    pnlControles: TPanel;
    btnFiltrar: TBitBtn;
    btnVisualizar: TBitBtn;
    btnIncluir: TBitBtn;
    btnAlterar: TBitBtn;
    btnExcluir: TBitBtn;
    btnSair: TBitBtn;
    pnlTitulo: TPanel;
    pnlFiltro: TPanel;
    cbbFiltro: TcxComboBox;
    edtFiltro: TcxTextEdit;
    lb1: TLabel;
    lb2: TLabel;
    btnCancelar: TBitBtn;
    btnImprimir: TBitBtn;
    cxstylrpstryCores: TcxStyleRepository;
    cxstylCor1: TcxStyle;
    cxstylCor2: TcxStyle;
    cxstylCor3: TcxStyle;
    ACBrEnterTab: TACBrEnterTab;
    ApplicationEvents: TApplicationEvents;
    cxgrdCadastroDBTableView1: TcxGridDBTableView;
    cxgrdCadastroLevel1: TcxGridLevel;
    cxgrdCadastro: TcxGrid;
    chkTodaParte: TcxCheckBox;
    cxGridPopupMenu1: TcxGridPopupMenu;
    pmOpcoes: TPopupMenu;
    ExportarrExcel: TMenuItem;
    ExportarHTML: TMenuItem;
    ExpandirAgrupamentos1: TMenuItem;
    FecharGrupos1: TMenuItem;
    ExportarTexto1: TMenuItem;
    Exportar1: TMenuItem;
    ImprimirDados: TMenuItem;
    dxComponentPrinter: TdxComponentPrinter;
    dxComponentPrinterLink1: TdxGridReportLink;
    SalvarGrade1: TMenuItem;
    RestaurarGradeDefault1: TMenuItem;
    btnOpcoes: TcxButton;
    ilOpcoes: TcxImageList;
    cxstylCorSel: TcxStyle;
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure cxgrdCadastroDBTableView1CellDblClick(
      Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure btnSairClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure ExportarrExcelClick(Sender: TObject);
    procedure ExportarHTMLClick(Sender: TObject);
    procedure ExportarTexto1Click(Sender: TObject);
    procedure ImprimirDadosClick(Sender: TObject);
    procedure ExpandirAgrupamentos1Click(Sender: TObject);
    procedure FecharGrupos1Click(Sender: TObject);
    procedure SalvarGrade1Click(Sender: TObject);
    procedure RestaurarGradeDefault1Click(Sender: TObject);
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
  end;

var
  FrmCadPadrao: TFrmCadPadrao;

implementation

{$R *.dfm}

procedure TFrmCadPadrao.btnAlterarClick(Sender: TObject);
begin
  vAcaoManutencao := 'A';
end;

procedure TFrmCadPadrao.btnExcluirClick(Sender: TObject);
begin
  vAcaoManutencao := 'E';
end;

procedure TFrmCadPadrao.btnIncluirClick(Sender: TObject);
begin
  vAcaoManutencao := 'I';
end;

procedure TFrmCadPadrao.btnSairClick(Sender: TObject);
begin
  Self.Close;
end;

procedure TFrmCadPadrao.btnVisualizarClick(Sender: TObject);
begin
  vAcaoManutencao := 'V';
end;

procedure TFrmCadPadrao.cxgrdCadastroDBTableView1CellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
begin
  btnVisualizar.Click;
end;

procedure TFrmCadPadrao.FecharGrupos1Click(Sender: TObject);
begin
  cxgrdCadastroDBTableView1.DataController.Groups.FullCollapse;
end;

procedure TFrmCadPadrao.FormActivate(Sender: TObject);
begin
  Self.WindowState := wsNormal;
end;

procedure TFrmCadPadrao.FormKeyDown(Sender: TObject; var Key: Word;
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
  if (key = vk_F6)and(btnOpcoes.Enabled) then
    btnOpcoes.Click
  else
  if (Key = VK_F5) then
    cxgrdCadastroDBTableView1.DataController.DataSource.DataSet.Refresh
  else
  if (Key = VK_ESCAPE) then
    btnSair.Click;

end;

procedure TFrmCadPadrao.FormShow(Sender: TObject);
var
  Permissao: TPermissao;
begin
  if FileExists(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini') then
    cxgrdCadastroDBTableView1.RestoreFromIniFile(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini');

  // dimensão padrão
  Self.Height := 600;
  Self.Width := 800;
  if (not(TGlobal.GetInstance.UsuarioParmasoft) and not(TGlobal.GetInstance.Demo)) then
  begin
    Permissao := TGlobal.GetInstance.HabilitarFuncoesForm(vAction);
    btnIncluir.Enabled := (Permissao.pIncluir = 'S');
    btnExcluir.Enabled := (Permissao.pExcluir = 'S');
    btnAlterar.Enabled := (Permissao.pAlterar = 'S');
    btnCancelar.Enabled := (Permissao.pCancelar = 'S');
  end;
  Self.WindowState := wsNormal;
  Self.BringToFront;
end;

procedure TFrmCadPadrao.ExpandirAgrupamentos1Click(Sender: TObject);
begin
  cxgrdCadastroDBTableView1.DataController.Groups.FullExpand;
end;

procedure TFrmCadPadrao.ExportarHTMLClick(Sender: TObject);
begin
  ExportGridToHTML(pnlTitulo.Caption + '.html', cxgrdCadastro, False);
  ShellExecute(Handle, 'open', pchar(pnlTitulo.Caption + '.html'), nil, nil, SW_SHOW);
end;

procedure TFrmCadPadrao.ImprimirDadosClick(Sender: TObject);
begin
  dxComponentPrinterLink1.PrinterPage.PageHeader.CenterTitle.Clear;
  dxComponentPrinterLink1.PrinterPage.PageHeader.Font.Name := 'Times New Roman' ;
  dxComponentPrinterLink1.PrinterPage.PageHeader.Font.Size := 20;
  dxComponentPrinterLink1.PrinterPage.PageHeader.CenterTitle.Add(pnlTitulo.Caption);

  dxComponentPrinterLink1.PDFExportOptions.Title := pnlTitulo.Caption;
  dxComponentPrinterLink1.PDFExportOptions.DefaultFileName := pnlTitulo.Caption;
  dxComponentPrinterLink1.Preview;
end;

procedure TFrmCadPadrao.RestaurarGradeDefault1Click(Sender: TObject);
begin
  try
    vHint := TGlobal.GetInstance.MensagemAviso('ARQUIVO DE CONFIGURAÇÃO DELETADO', 2000);
    DeleteFile(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini');
  finally
    FreeAndNil(vHint);
  end;
end;

procedure TFrmCadPadrao.SalvarGrade1Click(Sender: TObject);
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

procedure TFrmCadPadrao.ExportarrExcelClick(Sender: TObject);
begin
  ExportGridToExcel(pnlTitulo.Caption + '.xls', cxgrdCadastro, False);
  ShellExecute(Handle, 'open', pchar(pnlTitulo.Caption + '.xls'), nil, nil, SW_SHOW);
end;

procedure TFrmCadPadrao.ExportarTexto1Click(Sender: TObject);
begin
  ExportGridToText(pnlTitulo.Caption + '.txt', cxgrdCadastro, False);
  ShellExecute(Handle, 'open', pchar(pnlTitulo.Caption + '.txt'), nil, nil, SW_SHOW);
end;

end.


