unit UCadVeiculo;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UCadPadrao, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin,
  dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit,
  cxStyles, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData, Vcl.AppEvnts,
  ACBrBase, ACBrEnterTab, cxClasses, cxGridLevel, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, cxCheckBox, cxTextEdit, cxMaskEdit, cxDropDownEdit, Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls,
  dxGDIPlusClasses, cxImageComboBox, Vcl.Menus, dxPSGlbl, dxPSUtl, dxPSEngn,
  dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils,
  dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, System.ImageList, Vcl.ImgList, dxPSCore,
  dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu, cxButtons, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinsdxBarPainter,
  dxSkinsdxRibbonPainter;

type
  TfrmCadVeiculo = class(TFrmCadPadrao)
    cxgrdCadastroDBTableView1VEI_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1VEI_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1VEI_PLACA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1VEI_PLACA_UF: TcxGridDBColumn;
    cxgrdCadastroDBTableView1VEI_PESO_BRUTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1VEI_PESO_CARGA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1VEI_METRAGEM_CUBICA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1VEI_TIPO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1VEI_STATUS: TcxGridDBColumn;
    grp1: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    img1: TImage;
    img2: TImage;
    bvl1: TBevel;
    cxgrdbclmnCadastroDBTableView1CLI_ID: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure edtFiltroPropertiesChange(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao;
  public
    { Public declarations }
  end;

var
  frmCadVeiculo: TfrmCadVeiculo;

implementation

{$R *.dfm}

uses UDMVeiculo, UManVeiculo, UClassVeiculo, UClassRegistroUtilizado, UDMBase;

procedure TfrmCadVeiculo.AbrirFormularioManutencao;
begin
  if (DMVeiculo.fdqryLISTA_VEICULO.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;

  if (vAcaoManutencao = 'A') or (vAcaoManutencao = 'E') then
  begin
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'VEICULO', DMVeiculo.fdqryLISTA_VEICULOVEI_ID.AsString)) then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end
    else
      UClassRegistroUtilizado.IncluirRegistroUtilizado('VEICULO', DMVeiculo.fdqryLISTA_VEICULOVEI_ID.AsString, vAcaoManutencao);
  end;

  try
    ParametroAbertura.pInteger01 := DMVeiculo.fdqryLISTA_VEICULOVEI_ID.AsInteger;
    FrmManVeiculo := TFrmManVeiculo.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManVeiculo.ShowModal;
  finally
    FrmManVeiculo.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('VEICULO', DMVeiculo.fdqryLISTA_VEICULOVEI_ID.AsString);
  end;
  DMVeiculo.fdqryLISTA_VEICULO.Refresh;
  edtFiltro.SetFocus;
end;

procedure TfrmCadVeiculo.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadVeiculo.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadVeiculo.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadVeiculo.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadVeiculo.edtFiltroPropertiesChange(Sender: TObject);
var
  vCampo, vValor: String;
  vTodaParte: Boolean;
begin
  inherited;
  if (cbbFiltro.ItemIndex = -1) then
    Exit;
  case cbbFiltro.ItemIndex of
    0: vCampo := 'vei_descricao';
    1: vCampo := 'vei_placa';
    2: vCampo := 'vei_id';
  end;
  vValor := edtFiltro.Text;
  vTodaParte := chkTodaParte.Checked;
  UClassVeiculo.FiltrarQuery(vCampo, vValor, vTodaParte);
end;

procedure TfrmCadVeiculo.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  UClassVeiculo.FecharQueryLista();
  DMVeiculo.fdqryLISTA_VEICULO.SQL.Text := SqlPadrao;
  frmCadVeiculo.Release;
  FrmCadVeiculo := nil;
end;

procedure TfrmCadVeiculo.FormShow(Sender: TObject);
begin
  vAction:='act_Cad_Veiculo';
  inherited;
 // Self.Height := 500;
  Self.Width := 1100;
  // Guarda Sql Query
  SqlPadrao := DMVeiculo.fdqryLISTA_VEICULO.SQL.Text;
  // Abrir a Query que apresenta os dados no GRID
  UClassVeiculo.FecharQueryLista;
  UClassVeiculo.AbrirQueryLista();
  edtFiltro.SetFocus;
end;

end.
