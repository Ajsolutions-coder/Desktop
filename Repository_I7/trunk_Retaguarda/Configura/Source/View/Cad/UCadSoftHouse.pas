unit UCadSoftHouse;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UCadPadrao, dxSkinsCore, dxSkinBlack,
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
  dxSkinWhiteprint, dxSkinXmas2008Blue, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxStyles, dxSkinscxPCPainter,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, cxClasses, cxGridLevel,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, cxCheckBox, cxTextEdit, cxMaskEdit, cxDropDownEdit, Vcl.StdCtrls,
  Vcl.Buttons, Vcl.ExtCtrls, Vcl.Menus, dxSkinMetropolis, dxSkinMetropolisDark,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxSkinsdxBarPainter,
  dxSkinsdxRibbonPainter, System.ImageList, Vcl.ImgList, dxPSCore, dxPScxCommon,
  cxGridCustomPopupMenu, cxGridPopupMenu, cxButtons;

type
  TfrmCadSoftHouse = class(TFrmCadPadrao)
    cxgrdbclmnCadastroDBTableView1SFT_ID: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1SFT_RAZAO_SOCIAL: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure edtFiltroPropertiesChange(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  frmCadSoftHouse: TfrmCadSoftHouse;

implementation

{$R *.dfm}

uses UDMSoftHouse, UClassSoftHouse, UClassRegistroUtilizado, UManSoftHouse;

procedure TfrmCadSoftHouse.AbrirFormularioManutencao;
begin
  if (DMSoftHouse.fdqryLISTA_SOFTHOUSE.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;

  if (vAcaoManutencao = 'A') or (vAcaoManutencao = 'E') then
  begin
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'SOFT HOUSE', DMSoftHouse.fdqryLISTA_SOFTHOUSESFT_ID.AsString)) then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end
    else
      UClassRegistroUtilizado.IncluirRegistroUtilizado('SOFT HOUSE', DMSoftHouse.fdqryLISTA_SOFTHOUSESFT_ID.AsString, vAcaoManutencao);
  end;

  try
    ParametroAbertura.pInteger01 := DMSoftHouse.fdqryLISTA_SOFTHOUSESFT_ID.AsInteger;
    frmManSoftHouse := TfrmManSoftHouse.Create(Self, vAcaoManutencao, ParametroAbertura);
    frmManSoftHouse.ShowModal;
  finally
    frmManSoftHouse.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('SOFT HOUSE', DMSoftHouse.fdqryLISTA_SOFTHOUSESFT_ID.AsString);
  end;
  DMSoftHouse.fdqryLISTA_SOFTHOUSE.Refresh;
  edtFiltro.SetFocus;
end;

procedure TfrmCadSoftHouse.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadSoftHouse.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadSoftHouse.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadSoftHouse.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadSoftHouse.edtFiltroPropertiesChange(Sender: TObject);
var
  vCampo, vValor: String;
  vTodaParte: Boolean;
begin
  inherited;
  if (cbbFiltro.ItemIndex = -1) then
    Exit;
  case cbbFiltro.ItemIndex of
    0: vCampo := 'sft_id';
    1: vCampo := 'sft_razao_social';
  end;
  vValor := edtFiltro.Text;
  vTodaParte := chkTodaParte.Checked;
  UClassSoftHouse.FiltrarQuery(vCampo, vValor, vTodaParte);
end;

procedure TfrmCadSoftHouse.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  UClassSoftHouse.FecharQueryLista();
  DMSoftHouse.fdqryLISTA_SOFTHOUSE.SQL.Text := SqlPadrao;
  frmCadSoftHouse.Release;
  frmCadSoftHouse := nil;
end;

procedure TfrmCadSoftHouse.FormShow(Sender: TObject);
begin
  vAction:='act_Cad_Soft_House';
  inherited;
  Self.Height := 420;
  Self.Width  := 720;
  // Guarda Sql Query
  SqlPadrao := DMSoftHouse.fdqryLISTA_SOFTHOUSE.SQL.Text;
  // Abrir a Query que apresenta os dados no GRID
  UClassSoftHouse.FecharQueryLista;
  UClassSoftHouse.AbrirQueryLista();
  edtFiltro.SetFocus;
end;

end.
