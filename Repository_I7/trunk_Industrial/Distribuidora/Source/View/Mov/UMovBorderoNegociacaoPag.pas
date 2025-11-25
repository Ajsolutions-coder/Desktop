unit UMovBorderoNegociacaoPag;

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
  dxSkinsdxRibbonPainter;

type
  TfrmMovBorderoNegociacaoPag = class(TFrmMovPadrao)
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
  frmMovBorderoNegociacaoPag: TfrmMovBorderoNegociacaoPag;

implementation

{$R *.dfm}

uses UDMBorderoNegociacaoPag, UFrmManBorderoNegociacaoPag, UClassBorderoNegociacaoPag,
  UDMBase, UFtrBorderoNegociacaoPag;

procedure TfrmMovBorderoNegociacaoPag.AbrirFormularioManutencao;
begin
  if (DMBorderoNegociacaoPag.fdqryLISTA_BORDERO_NEG.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    ParametroAbertura.pInteger01 := DMBorderoNegociacaoPag.fdqryLISTA_BORDERO_NEGBDN_ID.AsInteger;
    frmManBorderoNegociacaoPag := TFrmManBorderoNegociacaoPag.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManBorderoNegociacaoPag.ShowModal;
  finally
    FrmManBorderoNegociacaoPag.Release;
  end;
  DMBorderoNegociacaoPag.fdqryLISTA_BORDERO_NEG.Refresh;
  DMBorderoNegociacaoPag.fdqryLISTA_BORDERO_NEG.First;
  cxgrdCadastro.SetFocus;
end;

procedure TfrmMovBorderoNegociacaoPag.btnCancelarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao
end;

procedure TfrmMovBorderoNegociacaoPag.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  frmFtrBorderoNegociacaoPag.ShowModal;
end;

procedure TfrmMovBorderoNegociacaoPag.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao
end;

procedure TfrmMovBorderoNegociacaoPag.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao
end;

procedure TfrmMovBorderoNegociacaoPag.cxgrdCadastroDBTableView1FocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
  inherited;
  btnCancelar.Enabled := (DMBorderoNegociacaoPag.fdqryLISTA_BORDERO_NEGBDN_STATUS.AsString <> 'C');
end;

procedure TfrmMovBorderoNegociacaoPag.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassBorderoNegociacaoPag.FecharQueryLista();
  DMBorderoNegociacaoPag.fdqryLISTA_BORDERO_NEG.SQL.Text := SqlPadrao;
  FreeAndNil(frmFtrBorderoNegociacaoPag);
  frmMovBorderoNegociacaoPag.Release;
  frmMovBorderoNegociacaoPag := nil;
end;

procedure TfrmMovBorderoNegociacaoPag.FormShow(Sender: TObject);
begin
  inherited;
  vAction := 'act_Mov_Bordero_Negociacao_Pag';
  inherited;
  Self.Height := 640;
  Self.Width := 1024;
  // Guarda Sql Query
  SqlPadrao := DMBorderoNegociacaoPag.fdqryLISTA_BORDERO_NEG.SQL.Text;
  // Criar tela de filtro
  Application.CreateForm(TfrmFtrBorderoNegociacaoPag, frmFtrBorderoNegociacaoPag);
  // Abrir a Query que apresenta os dados no GRID
  UClassBorderoNegociacaoPag.FecharQueryLista;
  UClassBorderoNegociacaoPag.AbrirQueryLista();
  cxgrdcadastro.SetFocus;
end;

end.
