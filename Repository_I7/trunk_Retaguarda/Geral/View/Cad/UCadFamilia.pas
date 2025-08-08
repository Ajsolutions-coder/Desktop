unit UCadFamilia;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UCadPadrao, cxGraphics, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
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
  cxControls, cxContainer, cxEdit, cxStyles, dxSkinscxPCPainter, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData, dxPSGlbl,
  dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxSkinsdxBarPainter,
  dxSkinsdxRibbonPainter, System.ImageList, Vcl.ImgList, dxPSCore, dxPScxCommon,
  cxGridCustomPopupMenu, cxGridPopupMenu, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  cxClasses, cxGridLevel, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, cxCheckBox, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, Vcl.StdCtrls, cxButtons, Vcl.Buttons, Vcl.ExtCtrls,
  UDMFamilia, UClassFamilia, UClassRegistroUtilizado, UManFamilia;

type
  TFrmCadFamilia = class(TFrmCadPadrao)
    cxgrdCadastroDBTableView1FAM_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FAM_DESCRICAO: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure edtFiltroPropertiesChange(Sender: TObject);
    procedure chkTodaPartePropertiesEditValueChanged(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirManutencao();
  public
    { Public declarations }
  end;

var
  FrmCadFamilia: TFrmCadFamilia;

implementation

{$R *.dfm}

procedure TFrmCadFamilia.AbrirManutencao;
begin
  if (DMFamilia.fdqryLISTA_FAMILIA.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  if (vAcaoManutencao = 'A') or (vAcaoManutencao = 'E') then
  begin
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'FAMILIA', DMFamilia.fdqryLISTA_FAMILIAFAM_ID.AsString)) then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end
    else
      UClassRegistroUtilizado.IncluirRegistroUtilizado('FAMILIA', DMFamilia.fdqryLISTA_FAMILIAFAM_ID.AsString, vAcaoManutencao);
  end;
  try
    ParametroAbertura.pInteger01 := DMFamilia.fdqryLISTA_FAMILIAFAM_ID.AsInteger;
    FrmManFamilia := TFrmManFamilia.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManFamilia.ShowModal;
  finally
    FrmManFamilia.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('FAMILIA', DMFamilia.fdqryLISTA_FAMILIAFAM_ID.AsString);
  end;
  DMFamilia.fdqryLISTA_FAMILIA.Refresh;
  edtFiltro.SetFocus;
end;

procedure TFrmCadFamilia.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirManutencao;
end;

procedure TFrmCadFamilia.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirManutencao;
end;

procedure TFrmCadFamilia.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirManutencao;
end;

procedure TFrmCadFamilia.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirManutencao;
end;

procedure TFrmCadFamilia.chkTodaPartePropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  edtFiltroPropertiesChange(Self);
end;

procedure TFrmCadFamilia.edtFiltroPropertiesChange(Sender: TObject);
var
  vCampo, vValor: String;
  vTodaParte: Boolean;
begin
  inherited;
  if (cbbFiltro.ItemIndex = -1) then
    Exit;
  case cbbFiltro.ItemIndex of
    0: vCampo := 'fam_descricao';
    1: vCampo := 'fam_id';
  end;
  vValor := edtFiltro.Text;
  vTodaParte := chkTodaParte.Checked;
  UClassFamilia.FiltrarQuery(vCampo, vValor, vTodaParte);
end;

procedure TFrmCadFamilia.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  UClassFamilia.FecharQueryLista();
  DMFamilia.fdqryLISTA_FAMILIA.SQL.Text := SqlPadrao;
  FrmCadFamilia.Release;
  FrmCadFamilia := nil;
end;

procedure TFrmCadFamilia.FormShow(Sender: TObject);
begin
  vAction:='act_Cad_Familia';
  inherited;

  // Guarda Sql Query
  SqlPadrao := DMFamilia.fdqryLISTA_FAMILIA.SQL.Text;
  // Abrir a Query que apresenta os dados no GRID
  UClassFamilia.FecharQueryLista;
  UClassFamilia.AbrirQueryLista();
  edtFiltro.SetFocus;
end;

end.
