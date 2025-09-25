unit UMovSpedPisCofins;

interface

uses
  System.Classes,
  Vcl.Controls, Vcl.Forms, UCadPadrao,

  Data.DB,

  cxGridDBTableView, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, cxDBData, cxGridCustomTableView,
  cxGridTableView, cxClasses, ACBrBase, ACBrEnterTab, Vcl.AppEvnts,
  Vcl.StdCtrls, cxGridLevel, cxGridCustomView, cxGrid, Vcl.Buttons, Vcl.ExtCtrls,
  dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, Vcl.Menus, System.ImageList,
  Vcl.ImgList, dxPSCore, dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu,
  cxImageComboBox, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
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
  dxSkinscxPCPainter, dxSkinsdxBarPainter, dxSkinsdxRibbonPainter, cxButtons,
  System.SysUtils, Vcl.Dialogs, UMovPadrao, cxContainer, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls, cxCheckBox, cxTextEdit, cxMaskEdit, cxDropDownEdit,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxDateRanges,
  dxScrollbarAnnotations, dxBarBuiltInMenu, cxImageList;

type
  TFrmMovSpedPisCofins = class(TFrmCadPadrao)
    cxgrdCadastroDBTableView1SPPC_MES: TcxGridDBColumn;
    cxgrdCadastroDBTableView1SPPC_ANO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1SPPC_DT_GERACAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1SPPC_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1SPPC_DT_INICIO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1SPPC_DT_FIM: TcxGridDBColumn;
    cxgrdCadastroDBTableView1SPPC_USUARIO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    N1: TMenuItem;
    PlanodeContasContbeis1: TMenuItem;
    btnConfSped: TBitBtn;
    mniCorrigirAlquotaPisCofinsNFCe1: TMenuItem;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure PlanodeContasContbeis1Click(Sender: TObject);
    procedure mniCorrigirAlquotaPisCofinsNFCe1Click(Sender: TObject);
    procedure btnConfiguraClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  FrmMovSpedPisCofins: TFrmMovSpedPisCofins;

implementation

{$R *.dfm}

uses UDMSpedPisCofins, UManSpedPISCOFINS, UClassSpedPisCofins, UCadSpedPisCofinsPlanoContas, UClassGlobal, UManConfiguraSpedPisCofins;

{ TFrmMovSpedPisCofins }

procedure TFrmMovSpedPisCofins.AbrirFormularioManutencao;
begin
  if (DMSpedPisCofins.fdqryLISTA_SPED_PIS_COFINS.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    ParametroAbertura.pInteger01 := DMSpedPisCofins.fdqryLISTA_SPED_PIS_COFINSSPPC_ID.AsInteger;
    FrmManSpedPisCofins := TFrmManSpedPisCofins.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManSpedPisCofins.ShowModal;
  finally
    FrmManSpedPisCofins.Release;
  end;
  DMSpedPisCofins.fdqryLISTA_SPED_PIS_COFINS.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TFrmMovSpedPisCofins.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao();
end;

procedure TFrmMovSpedPisCofins.btnConfiguraClick(Sender: TObject);
var
  vAberturaConfig: TParametro;
begin
  inherited;
  UClassSpedPisCofins.AbrirQuerySpedPisCofinsConfig();
  try
    if (DMSpedPisCofins.fdqrySPED_PIS_COFINS_CONFIG.RecordCount > 0) then
      frmManConfiguraSpedPisCofins := TfrmManConfiguraSpedPisCofins.Create(Self, 'A', vAberturaConfig)
    else
      frmManConfiguraSpedPisCofins := TfrmManConfiguraSpedPisCofins.Create(Self, 'I', vAberturaConfig);
    frmManConfiguraSpedPisCofins.ShowModal;
  finally
    frmManConfiguraSpedPisCofins.Release;
    UClassSpedPisCofins.FecharQuerySpedFiscalConfig();
  end;
end;

procedure TFrmMovSpedPisCofins.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao();
end;

procedure TFrmMovSpedPisCofins.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao();
end;

procedure TFrmMovSpedPisCofins.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao();
end;

procedure TFrmMovSpedPisCofins.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassSpedPisCofins.FecharQueryLista();
end;

procedure TFrmMovSpedPisCofins.FormShow(Sender: TObject);
begin
  inherited;
  vAction:='act_Mov_Sped_Pis_Cofins';
  inherited;
  // Guarda Sql Query
  SqlPadrao := DMSpedPisCofins.fdqryLISTA_SPED_PIS_COFINS.SQL.Text;
  UClassSpedPisCofins.FecharQueryLista;
  UClassSpedPisCofins.AbrirQueryLista();
  cxgrdcadastro.SetFocus;
end;

procedure TFrmMovSpedPisCofins.mniCorrigirAlquotaPisCofinsNFCe1Click(
  Sender: TObject);
begin
  inherited;
  UClassSpedPisCofins.CorrigirAliquotaPisCofinsNFCe;
  MessageDlg('Processo executado com sucesso.', mtInformation, [mbOK], 0);
end;

procedure TFrmMovSpedPisCofins.PlanodeContasContbeis1Click(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TfrmCadSpedPisCofinsPlanoContas, frmCadSpedPisCofinsPlanoContas);
  try
    frmCadSpedPisCofinsPlanoContas.ShowModal;
  finally
    FreeAndNil(frmCadSpedPisCofinsPlanoContas);
  end;
end;

end.
