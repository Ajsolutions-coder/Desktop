unit UCadConvenio;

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
  cxMaskEdit, cxDropDownEdit, Vcl.StdCtrls, cxButtons, Vcl.Buttons, Vcl.ExtCtrls;

type
  TfrmCadConvenio = class(TFrmCadPadrao)
    gridItensDBTableViewCadastroDBTableView1CON_ID: TcxGridDBColumn;
    gridItensDBTableViewCadastroDBTableView1CON_DESCRICAO: TcxGridDBColumn;
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure edtFiltroPropertiesChange(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  frmCadConvenio: TfrmCadConvenio;

implementation

uses
  UDMConvenio, UClassConvenio, UManConvenio, UClassRegistroUtilizado;

{$R *.dfm}

{ TfrmCadConvenio }

procedure TfrmCadConvenio.AbrirFormularioManutencao;
begin
  if (DMConvenio.fdqryLISTA_CONVENIO.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;

  if (vAcaoManutencao = 'A') or (vAcaoManutencao = 'E') then
  begin
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'CONVÊNIO', DMConvenio.fdqryLISTA_CONVENIOCON_ID.AsString)) then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end
    else
      UClassRegistroUtilizado.IncluirRegistroUtilizado('CONVÊNIO', DMConvenio.fdqryLISTA_CONVENIOCON_ID.AsString, vAcaoManutencao);
  end;
  try
    ParametroAbertura.pInteger01 := DMConvenio.fdqryLISTA_CONVENIOCON_ID.AsInteger;
    frmManConvenio := TfrmManConvenio.Create(Self, vAcaoManutencao, ParametroAbertura);
    frmManConvenio.ShowModal;
  finally
    frmManConvenio.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('CONVÊNIO', DMConvenio.fdqryLISTA_CONVENIOCON_ID.AsString);
  end;
  DMConvenio.fdqryLISTA_CONVENIO.Refresh;
  edtFiltro.SetFocus;
end;

procedure TfrmCadConvenio.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadConvenio.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadConvenio.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadConvenio.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadConvenio.edtFiltroPropertiesChange(Sender: TObject);
var
  vCampo, vValor: String;
  vTodaParte: Boolean;
begin
  inherited;
  if (cbbFiltro.ItemIndex = -1) then
    Exit;
  case cbbFiltro.ItemIndex of
    0: vCampo := 'con_id';
    1: vCampo := 'con_descricao';
  end;
  vValor := edtFiltro.Text;
  vTodaParte := chkTodaParte.Checked;
  UClassConvenio.FiltrarQuery(vCampo, vValor, vTodaParte);
end;

procedure TfrmCadConvenio.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  UClassConvenio.FecharQueryLista();
  DMConvenio.fdqryLISTA_CONVENIO.SQL.Text := SqlPadrao;
  frmCadConvenio.Release;
  frmCadConvenio := nil;
end;

procedure TfrmCadConvenio.FormShow(Sender: TObject);
begin
  inherited;
  vAction:='act_Cad_Convenio';
  inherited;

  Self.Height := 430;
  Self.Width := 630;

  // Guarda Sql Query
  SqlPadrao := DMConvenio.fdqryLISTA_CONVENIO.SQL.Text;
  // Abrir a Query que apresenta os dados no GRID
  UClassConvenio.FecharQueryLista;
  UClassConvenio.AbrirQueryLista();
  edtFiltro.SetFocus;
end;

end.
