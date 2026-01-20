unit UCadNCM;

interface

uses
  System.Classes, Vcl.Controls, Vcl.Forms, UCadPadrao, cxContainer, Data.DB,
  cxGridDBTableView,  cxCheckBox, cxTextEdit, cxDropDownEdit, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxEdit, cxStyles,
  cxDataStorage, cxNavigator, cxDBData, cxGridCustomTableView,
  cxGridTableView, Vcl.AppEvnts, cxClasses,
  cxGridCustomView, cxGrid, cxMaskEdit, Vcl.Buttons, Vcl.ExtCtrls,
  System.SysUtils, cxGridCustomPopupMenu,
  Winapi.Windows, UManPadrao, dxSkinsCore, dxSkinBlack,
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
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSFillPatterns, dxPSEdgePatterns,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore,
  dxPScxCommon, Vcl.Menus, dxSkinMetropolis, dxSkinMetropolisDark,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,

  dxSkinsdxBarPainter, dxSkinsdxRibbonPainter, cxCustomData, cxFilter, cxData,
  dxPSCompsProvider, dxPSPDFExportCore, dxPSPDFExport, System.ImageList,
  Vcl.ImgList, cxGridPopupMenu, ACBrBase, ACBrEnterTab, cxGridLevel,
  Vcl.StdCtrls, cxButtons, cxImageComboBox, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async,
  FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxSkinWXI,
  dxUIAClasses, dxDateRanges, dxScrollbarAnnotations, dxBarBuiltInMenu,
  cxImageList, cxProgressBar;

type
  TFrmCadNCM = class(TFrmCadPadrao)
    cxgrdCadastroDBTableView1NCM_CODIGO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NCM_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NCM_ALIQ_NAC: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NCM_ALIQ_IMP: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NCM_ALIQ_EST: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NCM_ALIQ_MUN: TcxGridDBColumn;
    gridItensDBTableViewInventarioDBTableView1CadastroDBTableView1Column1: TcxGridDBColumn;
    N1: TMenuItem;
    NCMsendousadonosProdutos1: TMenuItem;
    btnAtualizarNCM: TcxButton;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure edtFiltroPropertiesChange(Sender: TObject);
    procedure chkTodaPartePropertiesChange(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnAtualizarNCMClick(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure NCMsendousadonosProdutos1Click(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  FrmCadNCM: TFrmCadNCM;

implementation

{$R *.dfm}

uses UDMNcm, UClassNCM, UManNCM, UManImportarTabIBPT, UDMBase, UMovNCMUsados;

procedure TFrmCadNCM.AbrirFormularioManutencao;
begin
  if (DMNCM.fdqryLISTA_NCM.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    ParametroAbertura.pString01 := DMNCM.fdqryLISTA_NCMNCM_CODIGO.AsString;
    FrmManNCM := TFrmManNCM.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManNCM.ShowModal;
  finally
    FrmManNCM.Release;
  end;
  DMNCM.fdqryLISTA_NCM.Refresh;
  edtFiltro.SetFocus;
end;

procedure TFrmCadNCM.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadNCM.btnAtualizarNCMClick(Sender: TObject);
begin
  inherited;
//  UClassNCM.AtualizarTabelaIBPT;
  try
    Application.CreateForm(TfrmManImportarTabIBPT, frmManImportarTabIBPT);
    frmManImportarTabIBPT.ShowModal;
  finally
    FreeAndNil(frmManImportarTabIBPT);
  end;

  DMNCM.fdqryLISTA_NCM.Refresh;
end;

procedure TFrmCadNCM.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadNCM.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadNCM.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadNCM.chkTodaPartePropertiesChange(Sender: TObject);
begin
  inherited;
  edtFiltroPropertiesChange(Self);
end;

procedure TFrmCadNCM.edtFiltroPropertiesChange(Sender: TObject);
var
  vCampo, vValor: String;
  vTodaParte: Boolean;
begin
  inherited;
  if (cbbFiltro.ItemIndex = -1) then
    Exit;
  case cbbFiltro.ItemIndex of
    0: vCampo := 'ncm_descricao';
    1: vCampo := 'ncm_codigo';
  end;
  vValor := edtFiltro.Text;
  vTodaParte := chkTodaParte.Checked;
  UClassNCM.FiltrarQuery(vCampo, vValor, vTodaParte);
end;

procedure TFrmCadNCM.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  UClassNCM.FecharQueryLista();
  DMNCM.fdqryLISTA_NCM.SQL.Text := SqlPadrao;
end;

procedure TFrmCadNCM.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  Inherited;
  if (Key = VK_F9) then
  begin
    if (btnAtualizarNCM.Enabled) then
      btnAtualizarNCMClick(Sender);
  end;
end;

procedure TFrmCadNCM.FormShow(Sender: TObject);
begin
  vAction:='act_Cad_NCM';
  inherited;
  // Guarda Sql Query
  SqlPadrao := DMNCM.fdqryLISTA_NCM.SQL.Text;
  // Abrir a Query que apresenta os dados no GRID
  UClassNCM.FecharQueryLista;
  UClassNCM.AbrirQueryLista();
  edtFiltro.SetFocus;
end;

procedure TFrmCadNCM.NCMsendousadonosProdutos1Click(Sender: TObject);
begin
  inherited;
  try
    Application.CreateForm(TfrmMovNCMUsados, frmMovNCMUsados);
    frmMovNCMUsados.ShowModal;
  finally
    FreeAndNil(frmMovNCMUsados);
  end;
  DMNCM.fdqryLISTA_NCM_USADOS.Refresh;
end;

end.
