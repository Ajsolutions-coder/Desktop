unit UCadProdMarca;

interface

uses
  System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UCadPadrao,
  cxContainer,
  Data.DB,

  cxGridDBTableView,
  cxTextEdit, cxDropDownEdit,
  cxCheckBox, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxEdit, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  cxDBData, cxGridCustomTableView, cxGridTableView, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, cxClasses, cxGridLevel, cxGridCustomView, cxGrid, cxMaskEdit,
  Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls, cxGridCustomPopupMenu,
  cxGridPopupMenu, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap,
  dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd,
  dxPSPrVwRibbon, dxPSPrVwAdv, dxPScxPageControlProducer, dxPScxGridLnk,
  dxPScxGridLayoutViewLnk, dxPScxEditorProducers, dxPScxExtEditorProducers,
  Vcl.ImgList, dxPSCore, dxPScxCommon, Vcl.Menus, System.ImageList, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, dxSkinscxPCPainter, dxSkinsdxBarPainter,
  dxSkinsdxRibbonPainter, cxButtons, system.StrUtils, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinWXI, dxUIAClasses, dxDateRanges,
  dxScrollbarAnnotations, dxBarBuiltInMenu, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxImageList, cxProgressBar,
  Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls;

type
  TFrmCadProdMarca = class(TFrmCadPadrao)
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure edtFiltroPropertiesChange(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure chkTodaPartePropertiesChange(Sender: TObject);
    procedure cbbTodaPartePropertiesChange(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  FrmCadProdMarca: TFrmCadProdMarca;

implementation

{$R *.dfm}

uses UDMProdMarca, UClassProdMarca, UManProdMarca, UClassRegistroUtilizado,
  UClassGlobal;

procedure TFrmCadProdMarca.AbrirFormularioManutencao;
begin
  if (DMProdMarca.fdqryLISTA_MARCA.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;

  if (vAcaoManutencao = 'A') or (vAcaoManutencao = 'E') then
  begin
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'MARCA PRODUTO', DMProdMarca.fdqryLISTA_MARCAPMAR_ID.AsString)) then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end
    else
      UClassRegistroUtilizado.IncluirRegistroUtilizado('MARCA PRODUTO', DMProdMarca.fdqryLISTA_MARCAPMAR_ID.AsString, vAcaoManutencao);
  end;
  try
    ParametroAbertura.pInteger01 := DMProdMarca.fdqryLISTA_MARCAPMAR_ID.AsInteger;
    FrmManProdMarca := TFrmManProdMarca.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManProdMarca.ShowModal;
  finally
    FrmManProdMarca.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('MARCA PRODUTO', DMProdMarca.fdqryLISTA_MARCAPMAR_ID.AsString);
  end;
  DMProdMarca.fdqryLISTA_MARCA.Refresh;
  edtFiltro.SetFocus;
end;

procedure TFrmCadProdMarca.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadProdMarca.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadProdMarca.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadProdMarca.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadProdMarca.cbbTodaPartePropertiesChange(Sender: TObject);
begin
  inherited;
  edtFiltroPropertiesChange(Self);
end;

procedure TFrmCadProdMarca.chkTodaPartePropertiesChange(Sender: TObject);
begin
  inherited;
  edtFiltroPropertiesChange(Self);
end;

procedure TFrmCadProdMarca.edtFiltroPropertiesChange(Sender: TObject);
var
  vCampo, vValor: String;
  vTodaParte: Boolean;
begin
  inherited;
  if (cbbFiltro.ItemIndex = -1) then
    Exit;
  case cbbFiltro.ItemIndex of
    0: vCampo := 'pmar_descricao';
    1: vCampo := 'pmar_id';
  end;
  vValor := edtFiltro.Text;
  vTodaParte := TGlobal.GetInstance.iif(cbbTodaParte.ItemIndex = 0, True, False);
  UClassProdMarca.FiltrarQuery(vCampo, vValor, vTodaParte);
end;

procedure TFrmCadProdMarca.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  UClassProdMarca.FecharQueryLista();
  DMProdMarca.fdqryLISTA_MARCA.SQL.Text := SqlPadrao;
  FrmCadProdMarca.Release;
  FrmCadProdMarca := nil;
end;

procedure TFrmCadProdMarca.FormShow(Sender: TObject);
begin
  vAction:='act_Cad_Prod_Marca';
  inherited;
  Self.Height := 500;
  Self.Width := 660;
  // Guarda Sql Query
  SqlPadrao := DMProdMarca.fdqryLISTA_MARCA.SQL.Text;
  // Abrir a Query que apresenta os dados no GRID
  UClassProdMarca.FecharQueryLista;
  UClassProdMarca.AbrirQueryLista();
  edtFiltro.SetFocus;
end;

end.
