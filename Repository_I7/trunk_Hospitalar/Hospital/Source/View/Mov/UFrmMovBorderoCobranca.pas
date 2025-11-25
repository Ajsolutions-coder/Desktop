unit UFrmMovBorderoCobranca;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UCadPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, dxPSGlbl,
  dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwRibbon, dxPSPrVwAdv,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, Vcl.Menus, Vcl.ImgList,
  dxPSCore, dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu, cxClasses,
  ACBrBase, ACBrEnterTab, Vcl.AppEvnts, Vcl.StdCtrls, cxGridLevel,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, Vcl.Buttons, Vcl.ExtCtrls, dxGDIPlusClasses, cxImageComboBox,
  System.ImageList, cxButtons, dxSkinsCore, dxSkinBlack, dxSkinBlue,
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
  dxSkinscxPCPainter, dxSkinsdxBarPainter, dxSkinsdxRibbonPainter, UMovPadrao,
  cxContainer, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxProgressBar, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls, cxCheckBox,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, System.Actions, Vcl.ActnList,
  Vcl.PlatformDefaultStyleActnCtrls, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxDateRanges, dxScrollbarAnnotations,
  dxBarBuiltInMenu, cxImageList;

type
  TfrmMovBorderoCobranca = class(TFrmCadPadrao)
    cxgrdCadastroDBTableView1BDC_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDC_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDC_STATUS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BDC_DATA_REF: TcxGridDBColumn;
    cxgrdCadastroDBTableView1USU_LOGIN: TcxGridDBColumn;
    actmgrLegenda: TActionManager;
    act: TAction;
    act3: TAction;
    act_Finalizado: TAction;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure actExecute(Sender: TObject);
    procedure act3Execute(Sender: TObject);
    procedure act_FinalizadoExecute(Sender: TObject);
    procedure btnImprimirClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  frmMovBorderoCobranca: TfrmMovBorderoCobranca;

implementation

{$R *.dfm}

uses UDMBorderoCobranca, UDMBase, UClassBorderoCobranca, UFrmManBorderoCobranca,
  UFtrBorderoCobranca, URelImprimirBoletoCarne;

procedure TfrmMovBorderoCobranca.AbrirFormularioManutencao;
begin
  if (DMBorderoCobranca.fdqryLISTA_BORDERO_COB.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    ParametroAbertura.pInteger01 := DMBorderoCobranca.fdqryLISTA_BORDERO_COBBDC_ID.AsInteger;
    ParametroAbertura.pString01 := 'P';
    frmManBorderoCobranca := TfrmManBorderoCobranca.Create(Self, vAcaoManutencao, ParametroAbertura);
    frmManBorderoCobranca.ShowModal;
  finally
    frmManBorderoCobranca.Release;
  end;
  DMBorderoCobranca.fdqryLISTA_BORDERO_COB.Refresh;
  DMBorderoCobranca.fdqryLISTA_BORDERO_COB.First;
  cxgrdCadastro.SetFocus;
end;

procedure TfrmMovBorderoCobranca.act3Execute(Sender: TObject);
begin
  inherited;
//
end;

procedure TfrmMovBorderoCobranca.actExecute(Sender: TObject);
begin
  inherited;
//
end;

procedure TfrmMovBorderoCobranca.act_FinalizadoExecute(Sender: TObject);
begin
  inherited;
//
end;

procedure TfrmMovBorderoCobranca.btnAlterarClick(Sender: TObject);
begin
  inherited;
  if (DMBorderoCobranca.fdqryLISTA_BORDERO_COBBDC_STATUS.AsString = 'F') then
    raise Exception.Create('Cobrança já foi finalizada.');

  AbrirFormularioManutencao;
end;

procedure TfrmMovBorderoCobranca.btnCancelarClick(Sender: TObject);
begin
  inherited;
  if ((DMBorderoCobranca.fdqryLISTA_BORDERO_COBBDC_STATUS.AsString = 'B') or
     (DMBorderoCobranca.fdqryLISTA_BORDERO_COBBDC_STATUS.AsString = 'E'))
  then
    MessageDlg('Cobrança possui boletos vinculados. Impossível cancelar.' , mtWarning, [mbOK], 0)
  else
    AbrirFormularioManutencao;
end;

procedure TfrmMovBorderoCobranca.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  frmftrBorderoCobranca.ShowModal;
end;

procedure TfrmMovBorderoCobranca.btnImprimirClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TfrmRelImprimirBoletoCarne, frmRelImprimirBoletoCarne);
  try
    frmRelImprimirBoletoCarne.ShowModal
  finally
    FreeAndNil(frmRelImprimirBoletoCarne);
  end;
end;

procedure TfrmMovBorderoCobranca.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmMovBorderoCobranca.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmMovBorderoCobranca.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassBorderoCobranca.FecharQueryLista();
  DMBorderoCobranca.fdqryLISTA_BORDERO_COB.SQL.Text := SqlPadrao;
//  FreeAndNil(frmftrBorderoCobranca);
//  frmMovBorderoCobranca.Release;
//  frmMovBorderoCobranca := nil;
end;

procedure TfrmMovBorderoCobranca.FormShow(Sender: TObject);
begin
  vAction := 'act_Mov_Bordero_Negociacao';
  inherited;
//  Self.Height := 545;
//  Self.Width := 959;
  // Guarda Sql Query
  SqlPadrao := DMBorderoCobranca.fdqryLISTA_BORDERO_COB.SQL.Text;
  // Criar tela de filtro
  Application.CreateForm(TFrmFtrBorderoCobranca, FrmFtrBorderoCobranca);
  // Abrir a Query que apresenta os dados no GRID
  UClassBorderoCobranca.FecharQueryLista;
  UClassBorderoCobranca.AbrirQueryLista();
  cxgrdcadastro.SetFocus;
end;

end.
