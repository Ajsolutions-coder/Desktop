unit UMovCupomFiscal;

interface

uses
  System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, UMovPadrao, Data.DB,
  cxGridDBTableView, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, cxDBData, cxGridCustomTableView,
  cxGridTableView, cxClasses, ACBrBase, ACBrEnterTab, Vcl.AppEvnts,
  Vcl.StdCtrls, cxGridLevel, cxGridCustomView, cxGrid, Vcl.Buttons, Vcl.ExtCtrls,
  dxGDIPlusClasses, cxImageComboBox, Vcl.ImgList, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, dxSkinscxPCPainter, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwRibbon, dxPSPrVwAdv,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, Vcl.Menus, dxPSCore,
  dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu, System.ImageList,
  Winapi.Windows, cxButtons, dxSkinMetropolis, dxSkinMetropolisDark,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinsdxBarPainter,
  dxSkinsdxRibbonPainter, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxDateRanges, dxScrollbarAnnotations,
  dxBarBuiltInMenu, cxImageList, dxSkinWXI, dxUIAClasses;

type
  TFrmMovCupomFiscal = class(TFrmMovPadrao)
    img4: TImage;
    lblAberto: TLabel;
    img7: TImage;
    Label3: TLabel;
    img5: TImage;
    lbl3: TLabel;
    cxgrdCadastroDBTableView1CFI_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CFI_NRCUPOM: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CFI_COO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CFI_DT_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CFI_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CFI_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CFI_VALOR_TROCO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CFI_NR_ORCAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CFI_NR_COMANDA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CFI_CLIENTE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CFI_VENDEDOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1VDR_FANTASIA_APELIDO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CFI_ECF: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ECF_NUMERO_SERIE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CFI_SITUACAO: TcxGridDBColumn;
    btnPromissoria: TBitBtn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnImprimirClick(Sender: TObject);
    procedure btnPromissoriaClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  FrmMovCupomFiscal: TFrmMovCupomFiscal;

implementation

{$R *.dfm}

uses UDMCupomFiscal, UClassCupomFiscal, UManCupomFiscal, UFtrCupomFiscal,
  UDMBase, URelCupomFiscal;

{ TFrmMovCupomFiscal }

procedure TFrmMovCupomFiscal.AbrirFormularioManutencao;
begin
  if (DMCupomFiscal.fdqryLISTA_CUPOM_FISCAL.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    ParametroAbertura.pInteger01 := DMCupomFiscal.fdqryLISTA_CUPOM_FISCALCFI_ID.AsInteger;
    FrmManCupomFiscal := TFrmManCupomFiscal.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManCupomFiscal.ShowModal;
  finally
    FrmManCupomFiscal.Release;
  end;
  DMCupomFiscal.fdqryLISTA_CUPOM_FISCAL.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TFrmMovCupomFiscal.btnAlterarClick(Sender: TObject);
begin
  inherited;
  //AbrirFormularioManutencao;
end;

procedure TFrmMovCupomFiscal.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  FrmFtrCupomFiscal.Showmodal;
end;

procedure TFrmMovCupomFiscal.btnImprimirClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TfrmRelCupomFiscal, frmRelCupomFiscal);
  try
    frmRelCupomFiscal.ShowModal;
  finally
    FrmRelCupomFiscal.Release;
  end;
end;

procedure TFrmMovCupomFiscal.btnPromissoriaClick(Sender: TObject);
begin
  inherited;
  UClassCupomFiscal.ImprimirPromissoriasRazao(DMCupomFiscal.fdqryLISTA_CUPOM_FISCALCFI_ID.AsInteger);
end;

procedure TFrmMovCupomFiscal.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  vAcaoManutencao := 'V';
  AbrirFormularioManutencao;
end;

procedure TFrmMovCupomFiscal.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassCupomFiscal.FecharQueryLista();
  DMCupomFiscal.fdqryLISTA_CUPOM_FISCAL.SQL.Text := SqlPadrao;
  FreeAndNil(FrmFtrCupomFiscal);
  FrmMovCupomFiscal.Release;
  FrmMovCupomFiscal := nil;
end;

procedure TFrmMovCupomFiscal.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if Key = VK_F9 then
    btnPromissoria.Click;
end;

procedure TFrmMovCupomFiscal.FormShow(Sender: TObject);
begin
  inherited;
  vAction:='act_Mov_Cupom_Fiscal';
  inherited;
  Self.Height := 665;
  Self.Width := 1065;
  // Guarda Sql Query
  SqlPadrao := DMCupomFiscal.fdqryLISTA_CUPOM_FISCAL.SQL.Text;
  // Criar tela de filtro
  Application.CreateForm(TFrmFtrCupomFiscal, FrmFtrCupomFiscal);
  // Abrir a Query que apresenta os dados no GRID
  UClassCupomFiscal.FecharQueryLista;
  UClassCupomFiscal.AbrirQueryLista();
  cxgrdcadastro.SetFocus;
end;

end.
