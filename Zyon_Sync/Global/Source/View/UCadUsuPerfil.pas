unit UCadUsuPerfil;

interface

uses
  System.Classes,
  Vcl.Controls, Vcl.Forms, UCadPadrao,
  cxContainer,
  Data.DB,

  cxGridDBTableView,
  cxTextEdit, cxDropDownEdit,
  cxCheckBox, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxEdit, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  cxDBData, cxGridCustomTableView, cxGridTableView, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, cxClasses, cxGridLevel, cxGridCustomView, cxGrid, cxMaskEdit,
  Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls, dxSkinsCore, dxSkinBlack, dxSkinBlue,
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
  dxSkinWhiteprint, dxSkinXmas2008Blue, dxSkinscxPCPainter, Vcl.Menus, dxPSGlbl,
  dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, System.ImageList,
  Vcl.ImgList, dxPSCore, dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu,
  cxButtons, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinsdxBarPainter, dxSkinsdxRibbonPainter, system.StrUtils;

type
  TFrmCadUsuPerfil = class(TFrmCadPadrao)
    cxgrdCadastroDBTableView1PERFIL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1UPLF_FORMULARIO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FORM_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1UPLF_INCLUIR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1UPLF_ALTERAR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1UPLF_EXCLUIR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1UPLF_CANCELAR: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure edtFiltroPropertiesChange(Sender: TObject);
    procedure chkTodaPartePropertiesChange(Sender: TObject);
    procedure cbbTodaPartePropertiesChange(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  FrmCadUsuPerfil: TFrmCadUsuPerfil;

implementation

{$R *.dfm}

uses UDMUsuPerfil, UClassUsuPerfil, UManUsuPerfil, UClassGlobal;

procedure TFrmCadUsuPerfil.AbrirFormularioManutencao;
begin
  if (DMUsuarioPerfil.fdqryLISTA_USU_PERFIL.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    ParametroAbertura.pInteger01 := DMUsuarioPerfil.fdqryLISTA_USU_PERFILUPL_ID.AsInteger;
    FrmManUsuPerfil := TFrmManUsuPerfil.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManUsuPerfil.ShowModal;
  finally
    FrmManUsuPerfil.Release;
  end;
  DMUsuarioPerfil.fdqryLISTA_USU_PERFIL.Refresh;
  edtFiltro.SetFocus;
end;

procedure TFrmCadUsuPerfil.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadUsuPerfil.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadUsuPerfil.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadUsuPerfil.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadUsuPerfil.cbbTodaPartePropertiesChange(Sender: TObject);
begin
  inherited;
  edtFiltroPropertiesChange(Self);
end;

procedure TFrmCadUsuPerfil.chkTodaPartePropertiesChange(Sender: TObject);
begin
  inherited;
  edtFiltroPropertiesChange(Self);
end;

procedure TFrmCadUsuPerfil.edtFiltroPropertiesChange(Sender: TObject);
var
  vCampo, vValor: String;
  vTodaParte: Boolean;
begin
  inherited;
  if (cbbFiltro.ItemIndex = -1) then
    Exit;
  case cbbFiltro.ItemIndex of
    0: vCampo := 'upl_descricao';
    1: vCampo := 'form_descricao';
    2: vCampo := 'upl_id';
    3: vCampo := 'uplf_formulario';
  end;
  vValor := edtFiltro.Text;
  vTodaParte := TGlobal.GetInstance.iif(cbbTodaParte.ItemIndex = 0, True, False);
  UClassUsuPerfil.FiltrarQuery(vCampo, vValor, vTodaParte);
end;

procedure TFrmCadUsuPerfil.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  UClassUsuPerfil.FecharQueryLista();
  DMUsuarioPerfil.fdqryLISTA_USU_PERFIL.SQL.Text := SqlPadrao;
  FrmCadUsuPerfil.Release;
  FrmCadUsuPerfil := nil;
end;

procedure TFrmCadUsuPerfil.FormShow(Sender: TObject);
begin
  vAction:='act_Cad_Usu_Perfil';
  inherited;
  Self.Height := 500;
  Self.Width := 833;
  // Guarda Sql Query
  SqlPadrao := DMUsuarioPerfil.fdqryLISTA_USU_PERFIL.SQL.Text;
  // Abrir a Query que apresenta os dados no GRID
  UClassUsuPerfil.FecharQueryLista;
  UClassUsuPerfil.AbrirQueryLista();
  edtFiltro.SetFocus;
end;

end.
