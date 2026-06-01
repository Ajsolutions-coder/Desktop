unit UMovBorderoFolhaPagto;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UMovPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, dxPSGlbl,
  dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, Vcl.Menus, System.ImageList, Vcl.ImgList,
  dxPSCore, dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu, cxClasses,
  ACBrBase, ACBrEnterTab, Vcl.AppEvnts, Vcl.StdCtrls, cxGridLevel,
  cxGridCustomView, cxGrid, Vcl.Buttons, Vcl.ExtCtrls, cxImageComboBox,
  dxGDIPlusClasses, cxButtons, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle,
  dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, dxSkinscxPCPainter, dxSkinsdxBarPainter,
  dxSkinsdxRibbonPainter, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxDateRanges, dxScrollbarAnnotations,
  dxBarBuiltInMenu, cxImageList, dxSkinWXI, dxUIAClasses;

type
  TFrmMovBorderoFolhaPgto = class(TFrmMovPadrao)
    cxgrdCadastroDBTableView1BFP_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BFP_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BFP_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BFP_DT_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BFP_DT_PAGAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BFP_USUARIO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BFP_VALOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BFP_MES: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BFP_ANO: TcxGridDBColumn;
    lbl1: TLabel;
    lblAberto: TLabel;
    img4: TImage;
    img5: TImage;
    lbl2: TLabel;
    img7: TImage;
    cxgrdCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    btnConfiguracao: TBitBtn;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure btnConfiguracaoClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  FrmMovBorderoFolhaPgto: TFrmMovBorderoFolhaPgto;

implementation

{$R *.dfm}

uses UDMBorderoFolhaPagto, UClassBorderoFolhaPagto, UManBorderoFolhaPagto,
  UDMBase, UFtrBorderoFolhaPagto, UManFolhaPagtoConf, UMovFolhaPagtoConf;

procedure TFrmMovBorderoFolhaPgto.AbrirFormularioManutencao;
begin
  if (DMBorderoFolhaPagto.fdqryLISTA_BORDERO_FOLHA_PGTO.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    ParametroAbertura.pInteger01 := DMBorderoFolhaPagto.fdqryLISTA_BORDERO_FOLHA_PGTOBFP_ID.AsInteger;
    FrmManBorderoFolhaPagto := TFrmManBorderoFolhaPagto.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManBorderoFolhaPagto.ShowModal;
  finally
    FrmManBorderoFolhaPagto.Release;
  end;
  DMBorderoFolhaPagto.fdqryLISTA_BORDERO_FOLHA_PGTO.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TFrmMovBorderoFolhaPgto.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovBorderoFolhaPgto.btnCancelarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovBorderoFolhaPgto.btnConfiguracaoClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TFrmMovFolhaPagtoConf, FrmMovFolhaPagtoConf);
  try
    FrmMovFolhaPagtoConf.ShowModal;
  finally
    FreeAndNil(FrmMovFolhaPagtoConf);
  end;
end;

procedure TFrmMovBorderoFolhaPgto.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovBorderoFolhaPgto.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  FrmFtrBorderoFolhaPagto.ShowModal;
end;

procedure TFrmMovBorderoFolhaPgto.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovBorderoFolhaPgto.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovBorderoFolhaPgto.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassBorderoFolhaPagto.FecharQueryLista();
  DMBorderoFolhaPagto.fdqryLISTA_BORDERO_FOLHA_PGTO.SQL.Text := SqlPadrao;
  FreeAndNil(FrmFtrBorderoFolhaPagto);
  FrmMovBorderoFolhaPgto.Release;
  FrmMovBorderoFolhaPgto := nil;
end;

procedure TFrmMovBorderoFolhaPgto.FormShow(Sender: TObject);
begin
  vAction := 'act_Mov_Bordero_Folha_Pagto';
  inherited;
  Self.Height := 640;
  Self.Width := 1050;
  // Guarda Sql Query
  SqlPadrao := DMBorderoFolhaPagto.fdqryLISTA_BORDERO_FOLHA_PGTO.SQL.Text;
  // Criar tela de filtro
  Application.CreateForm(TFrmFtrBorderoFolhaPagto, FrmFtrBorderoFolhaPagto);
  // Abrir a Query que apresenta os dados no GRID
  UClassBorderoFolhaPagto.FecharQueryLista;
  UClassBorderoFolhaPagto.AbrirQueryLista();
  cxgrdcadastro.SetFocus;

end;

end.
