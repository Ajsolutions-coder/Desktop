unit UMovBorderoNegociacao;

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
  cxGrid, Vcl.Buttons, Vcl.ExtCtrls, dxGDIPlusClasses, System.ImageList,
  cxImageComboBox, cxButtons, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle,
  dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, dxSkinscxPCPainter, dxSkinsdxBarPainter,
  dxSkinsdxRibbonPainter, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxDateRanges, dxScrollbarAnnotations,
  dxBarBuiltInMenu, cxImageList, dxSkinWXI, dxUIAClasses;

type
  TfrmMovBorderoNegociacao = class(TFrmMovPadrao)
    cxgrdCadastroDBTableView1BDN_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDN_CLIENTE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDN_DT_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDN_VALOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDN_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1Column1: TcxGridDBColumn;
    img4: TImage;
    lblAberto: TLabel;
    lbl1: TLabel;
    img5: TImage;
    lbl2: TLabel;
    img7: TImage;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure cxgrdCadastroDBTableView1FocusedRecordChanged(
      Sender: TcxCustomGridTableView; APrevFocusedRecord,
      AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  frmMovBorderoNegociacao: TfrmMovBorderoNegociacao;

implementation

{$R *.dfm}

uses UDMBorderoNegociacao, UFrmManBorderoNegociacao, UClassBorderoNegociacao,
  UDMBase, UFtrBorderoNegociacao;

procedure TfrmMovBorderoNegociacao.AbrirFormularioManutencao;
begin
  if (DMBorderoNegociacao.fdqryLISTA_BORDERO_NEG.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    ParametroAbertura.pInteger01 := DMBorderoNegociacao.fdqryLISTA_BORDERO_NEGBDN_ID.AsInteger;
    frmManBorderoNegociacao := TfrmManBorderoNegociacao.Create(Self, vAcaoManutencao, ParametroAbertura);
    frmManBorderoNegociacao.ShowModal;
  finally
    frmManBorderoNegociacao.Release;
  end;
  DMBorderoNegociacao.fdqryLISTA_BORDERO_NEG.Refresh;
  DMBorderoNegociacao.fdqryLISTA_BORDERO_NEG.First;
  cxgrdCadastro.SetFocus;
end;

procedure TfrmMovBorderoNegociacao.btnCancelarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao
end;

procedure TfrmMovBorderoNegociacao.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  frmFtrBorderoNegociacao.ShowModal;
end;

procedure TfrmMovBorderoNegociacao.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao
end;

procedure TfrmMovBorderoNegociacao.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao
end;

procedure TfrmMovBorderoNegociacao.cxgrdCadastroDBTableView1FocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
  inherited;
  btnCancelar.Enabled := (DMBorderoNegociacao.fdqryLISTA_BORDERO_NEGBDN_STATUS.AsString <> 'C');
end;

procedure TfrmMovBorderoNegociacao.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassBorderoNegociacao.FecharQueryLista();
  DMBorderoNegociacao.fdqryLISTA_BORDERO_NEG.SQL.Text := SqlPadrao;
  FreeAndNil(frmFtrBorderoNegociacao);
  frmMovBorderoNegociacao.Release;
  frmMovBorderoNegociacao := nil;
end;

procedure TfrmMovBorderoNegociacao.FormShow(Sender: TObject);
begin
  inherited;
  vAction := 'act_Mov_Bordero_Negociacao';
  inherited;
  Self.Height := 640;
  Self.Width := 1024;
  // Guarda Sql Query
  SqlPadrao := DMBorderoNegociacao.fdqryLISTA_BORDERO_NEG.SQL.Text;
  // Criar tela de filtro
  Application.CreateForm(TfrmFtrBorderoNegociacao, frmFtrBorderoNegociacao);
  // Abrir a Query que apresenta os dados no GRID
  UClassBorderoNegociacao.FecharQueryLista;
  UClassBorderoNegociacao.AbrirQueryLista();
  cxgrdcadastro.SetFocus;
end;

end.
