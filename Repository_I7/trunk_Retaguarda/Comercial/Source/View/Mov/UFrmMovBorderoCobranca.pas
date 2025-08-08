unit UFrmMovBorderoCobranca;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UMovPadrao, cxGraphics, cxControls,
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
  System.ImageList, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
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
  dxSkinscxPCPainter, dxSkinsdxBarPainter, dxSkinsdxRibbonPainter, cxButtons;

type
  TfrmMovBorderoCobranca = class(TFrmMovPadrao)
    cxgrdCadastroDBTableView1BDC_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDC_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDC_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDC_VALOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDC_MES: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDC_ANO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1USU_LOGIN: TcxGridDBColumn;
    img4: TImage;
    lblAberto: TLabel;
    img5: TImage;
    lbl1: TLabel;
    img7: TImage;
    lbl3: TLabel;
    lbl2: TLabel;
    img2: TImage;
    lbl7: TLabel;
    img1: TImage;
    N1: TMenuItem;
    RefazerFinanceiro1: TMenuItem;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure cxgrdCadastroDBTableView1FocusedRecordChanged(
      Sender: TcxCustomGridTableView; APrevFocusedRecord,
      AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure RefazerFinanceiro1Click(Sender: TObject);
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
  UFtrBorderoCobranca, UClassGlobal;

procedure TfrmMovBorderoCobranca.AbrirFormularioManutencao;
begin
  if (DMBorderoCobranca.fdqryLISTA_BORDERO_COB.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    ParametroAbertura.pInteger01 := DMBorderoCobranca.fdqryLISTA_BORDERO_COBBDC_ID.AsInteger;
    frmManBorderoCobranca := TfrmManBorderoCobranca.Create(Self, vAcaoManutencao, ParametroAbertura);
    frmManBorderoCobranca.ShowModal;
  finally
    frmManBorderoCobranca.Release;
  end;
  DMBorderoCobranca.fdqryLISTA_BORDERO_COB.Refresh;
  DMBorderoCobranca.fdqryLISTA_BORDERO_COB.First;
  cxgrdCadastro.SetFocus;
end;

procedure TfrmMovBorderoCobranca.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmMovBorderoCobranca.btnCancelarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmMovBorderoCobranca.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  frmftrBorderoCobranca.ShowModal;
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

procedure TfrmMovBorderoCobranca.cxgrdCadastroDBTableView1FocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
  inherited;
  btnCancelar.Enabled := (DMBorderoCobranca.fdqryLISTA_BORDERO_COBBDC_STATUS.AsString <> 'C') and
                         (DMBorderoCobranca.fdqryLISTA_BORDERO_COBBDC_STATUS.AsString <> 'D');
  btnAlterar.Enabled := (DMBorderoCobranca.fdqryLISTA_BORDERO_COBBDC_STATUS.AsString <> 'C');
end;

procedure TfrmMovBorderoCobranca.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassBorderoCobranca.FecharQueryLista();
  DMBorderoCobranca.fdqryLISTA_BORDERO_COB.SQL.Text := SqlPadrao;
  FreeAndNil(frmftrBorderoCobranca);
  frmMovBorderoCobranca.Release;
  frmMovBorderoCobranca := nil;
end;

procedure TfrmMovBorderoCobranca.FormShow(Sender: TObject);
begin
  inherited;
  vAction := 'act_Mov_Bordero_Negociacao';
  inherited;
  Self.Height := 660;
  Self.Width := 959;
  // Guarda Sql Query
  SqlPadrao := DMBorderoCobranca.fdqryLISTA_BORDERO_COB.SQL.Text;
  // Criar tela de filtro
  Application.CreateForm(TFrmFtrBorderoCobranca, FrmFtrBorderoCobranca);
  // Abrir a Query que apresenta os dados no GRID
  UClassBorderoCobranca.FecharQueryLista;
  UClassBorderoCobranca.AbrirQueryLista();
  cxgrdcadastro.SetFocus;
end;

procedure TfrmMovBorderoCobranca.RefazerFinanceiro1Click(Sender: TObject);
var
  vHint: THintWindow;
begin
  inherited;
  try
    vHint := TGlobal.GetInstance.MensagemAviso('AGUARDE... GERANDO OS RECEBIMENTOS...', 0);

    // Abrir Query Lista Itens
    ParametroAbertura.pInteger01 := DMBorderoCobranca.fdqryLISTA_BORDERO_COBBDC_ID.AsInteger;
    UClassBorderoCobranca.AbrirQueryListaItem(ParametroAbertura);

    //Gerar registros para o financeiro
    UClassBorderoCobranca.GerarFinanceiro('A');
    FreeAndNil(vHint);
    MessageDlg('Processamento executado com sucesso.', mtInformation, [mbOK], 0);
  finally
    FreeAndNil(vHint);
  end;
end;

end.
