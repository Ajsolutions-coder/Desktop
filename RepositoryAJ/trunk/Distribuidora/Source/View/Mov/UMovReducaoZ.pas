unit UMovReducaoZ;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UMovPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, cxClasses,
  ACBrBase, ACBrEnterTab, Vcl.AppEvnts, Vcl.StdCtrls, cxGridLevel,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, Vcl.Buttons, Vcl.ExtCtrls, dxGDIPlusClasses, cxImageComboBox,
  dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwRibbon, dxPSPrVwAdv,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  cxGridCustomPopupMenu, cxGridPopupMenu, Vcl.Menus, Vcl.ImgList,
  System.ImageList, cxButtons, dxSkinsCore, dxSkinBasic, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkroom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringtime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinTheBezier, dxSkinValentine,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinVS2010, dxSkinWhiteprint, dxSkinWXI,
  dxSkinXmas2008Blue, dxUIAClasses, dxDateRanges, dxScrollbarAnnotations,
  dxBarBuiltInMenu, cxImageList;

type
  TfrmMovReducaoZ = class(TFrmMovPadrao)
    img4: TImage;
    lblAberto: TLabel;
    img7: TImage;
    lbl2: TLabel;
    cxgrdbclmnCadastroDBTableView1RDZ_ID: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1RDZ_ECF: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1RDZ_CRZ: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1RDZ_DATA_MOVIMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1RDZ_GRANDE_TOTAL: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1RDZ_VENDA_BRUTA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1RDZ_VENDA_LIQUIDA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1ECF_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1ECF_NUMERO_SERIE: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1ECF_MODELO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1ECF_STATUS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1RDZ_ICMS_TOTAL: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1RDZ_ICMS_CANCELAMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1RDZ_ICMS_DESCONTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1RDZ_COO_INICIAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1RDZ_COO_FINAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1RDZ_COO: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  frmMovReducaoZ: TfrmMovReducaoZ;

implementation

{$R *.dfm}

uses UDMReducaoZ, UClassReducaoZ, UDMBase, UManReducaoZ, UFtrReducaoZ;

procedure TfrmMovReducaoZ.AbrirFormularioManutencao;
begin
  try
    ParametroAbertura.pInteger01 := DMReducaoZ.fdqryLISTA_REDUCAO_ZRDZ_ID.AsInteger;
    frmManReducaoZ := TfrmManReducaoZ.Create(Self, vAcaoManutencao, ParametroAbertura);
    frmManReducaoZ.ShowModal;
  finally
    frmManReducaoZ.Release;
  end;
  DMReducaoZ.fdqryLISTA_REDUCAO_Z.Refresh;
  DMReducaoZ.fdqryLISTA_REDUCAO_Z.First;
  cxgrdCadastro.SetFocus;
end;

procedure TfrmMovReducaoZ.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmMovReducaoZ.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmMovReducaoZ.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  frmFtrReducaoZ.ShowModal;
end;

procedure TfrmMovReducaoZ.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmMovReducaoZ.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmMovReducaoZ.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  UClassReducaoZ.FecharQueryLista();
  UClassReducaoZ.FecharQueryListaECF();
  DMReducaoZ.fdqryLISTA_REDUCAO_Z.SQL.Text := SqlPadrao;
  FreeAndNil(frmFtrReducaoZ);
  frmMovReducaoZ.Release;
  frmMovReducaoZ := nil;
end;

procedure TfrmMovReducaoZ.FormShow(Sender: TObject);
begin
  vAction:='act_Mov_Reducao_Z';
  inherited;
  // Guarda Sql Query
  Self.Height := 650;
  Self.Width := 1180;
  SqlPadrao := DMReducaoZ.fdqryLISTA_REDUCAO_Z.SQL.Text;
  // Criar tela de filtro
  Application.CreateForm(TfrmFtrReducaoZ, frmFtrReducaoZ);
  //Abrir a Query que apresenta os dados no GRID
  UClassReducaoZ.FecharQueryLista;
  UClassReducaoZ.AbrirQueryLista();
  cxgrdcadastro.SetFocus;
end;

end.
