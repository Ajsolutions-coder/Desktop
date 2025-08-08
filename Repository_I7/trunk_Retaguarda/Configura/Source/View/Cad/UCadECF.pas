unit UCadECF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UCadPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, cxClasses, cxGridLevel,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, cxCheckBox, cxTextEdit, cxMaskEdit, cxDropDownEdit, Vcl.StdCtrls,
  Vcl.Buttons, Vcl.ExtCtrls, cxImageComboBox, Vcl.ImgList, dxGDIPlusClasses,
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
  dxSkinscxPCPainter, dxSkinMetropolis, dxSkinMetropolisDark,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxSkinsdxBarPainter,
  dxSkinsdxRibbonPainter, System.ImageList, dxPSCore, dxPScxCommon, Vcl.Menus,
  cxGridCustomPopupMenu, cxGridPopupMenu, cxButtons;

type
  TfrmCadECF = class(TFrmCadPadrao)
    cxgrdCadastroDBTableView1ECFS_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ECFS_NUM_SERIE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ECFS_MODELO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ECFS_MARCA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ECFS_SEQUENCIAL_AF: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ECFS_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ECFS_DATA_CADASTRO: TcxGridDBColumn;
    ilECF: TImageList;
    grp1: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    img1: TImage;
    img2: TImage;
    cxgrdCadastroDBTableView1ECF_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ECF_RESTAURANTE: TcxGridDBColumn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure edtFiltroPropertiesChange(Sender: TObject);
    procedure chkTodaPartePropertiesChange(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  frmCadECF: TfrmCadECF;

implementation

{$R *.dfm}

uses UDMECF, UClassRegistroUtilizado, UManECF, UClassECF;

procedure TfrmCadECF.AbrirFormularioManutencao;
begin
  if (DMECF.fdqryLISTA_ECF.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;

  if (vAcaoManutencao = 'A') or (vAcaoManutencao = 'E') then
  begin
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'ECF', DMECF.fdqryLISTA_ECFECF_ID.AsString)) then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end
    else
      UClassRegistroUtilizado.IncluirRegistroUtilizado('ECF', DMECF.fdqryLISTA_ECFECF_ID.AsString, vAcaoManutencao);
  end;

  try
    ParametroAbertura.pInteger01 := DMECF.fdqryLISTA_ECFECF_ID.AsInteger;
    frmManECF := TfrmManECF.Create(Self, vAcaoManutencao, ParametroAbertura);
    frmManECF.ShowModal;
  finally
    frmManECF.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('ECF', DMECF.fdqryLISTA_ECFECF_ID.AsString);
  end;
  DMECF.fdqryLISTA_ECF.Refresh;
  edtFiltro.SetFocus;
end;

procedure TfrmCadECF.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadECF.btnCancelarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadECF.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadECF.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadECF.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadECF.chkTodaPartePropertiesChange(Sender: TObject);
begin
  inherited;
  edtFiltroPropertiesChange(self);
end;

procedure TfrmCadECF.edtFiltroPropertiesChange(Sender: TObject);
var
  vCampo, vValor: String;
  vTodaParte: Boolean;
begin
  inherited;
  if (cbbFiltro.ItemIndex = -1) then
    Exit;
  case cbbFiltro.ItemIndex of
    0: vCampo := 'ecf_id';
    1: vCampo := 'ecf_descricao';
    2: vCampo := 'ecf_numero_serie';
    3: vCampo := 'ecf_modelo';
    4: vCampo := 'ecf_marca';
    5: vCampo := 'ecf_numero_cx';
  end;
  vValor := edtFiltro.Text;
  vTodaParte := chkTodaParte.Checked;
  UClassECF.FiltrarQuery(vCampo, vValor, vTodaParte);
end;

procedure TfrmCadECF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  UClassECF.FecharQueryLista();
  DMECF.fdqryLISTA_ECF.SQL.Text := SqlPadrao;
  frmCadECF.Release;
  frmCadECF := nil;
end;

procedure TfrmCadECF.FormShow(Sender: TObject);
begin
  vAction:='act_Cad_Ecf';
  inherited;
  Self.Height := 560;
  Self.Width := 1010;
  // Guarda Sql Query
  SqlPadrao := DMECF.fdqryLISTA_ECF.SQL.Text;
  // Abrir a Query que apresenta os dados no GRID
  UClassECF.FecharQueryLista;
  UClassECF.AbrirQueryLista();
  edtFiltro.SetFocus;
end;

end.
