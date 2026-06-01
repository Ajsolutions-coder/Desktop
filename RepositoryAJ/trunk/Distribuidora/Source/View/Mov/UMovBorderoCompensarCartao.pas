unit UMovBorderoCompensarCartao;

interface

uses
  System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, UMovPadrao,

  Data.DB,
  Vcl.StdCtrls,
  cxGridDBTableView,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  cxDBData, cxImageComboBox, Vcl.ImgList, dxGDIPlusClasses,
  cxGridCustomTableView, cxGridTableView, cxClasses, ACBrBase, ACBrEnterTab,
  Vcl.AppEvnts, cxGridLevel, cxGridCustomView, cxGrid, Vcl.Buttons, dxPSGlbl,
  dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, Vcl.Menus, dxPSCore,
  dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu, System.ImageList,
  cxButtons, dxSkinsCore, dxSkinBasic, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkroom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringtime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinTheBezier,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, dxDateRanges, dxScrollbarAnnotations,
  dxBarBuiltInMenu, cxImageList, dxSkinWXI, dxUIAClasses;

type
  TFrmMovBorderoCompensarCartao = class(TFrmMovPadrao)
    cxgrdCadastroDBTableView1BDC_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDC_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDC_BANCO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDC_BANCO_AGENCIA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDC_CONTA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDC_DT_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDC_DT_COMPENSADO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDC_QUANTIDADE_RECEBIMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BCO_NOME_BANCO: TcxGridDBColumn;
    Label1: TLabel;
    Label3: TLabel;
    Image1: TImage;
    Image3: TImage;
    cxgrdCadastroDBTableView1BDC_VALOR_COMPENSADO: TcxGridDBColumn;
    ilBorderoCompCartao: TImageList;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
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
  FrmMovBorderoCompensarCartao: TFrmMovBorderoCompensarCartao;

implementation

{$R *.dfm}

uses UDMBorderoCompCartao, UManBorderoCompensarCartao,
  UClassBorderoCompensarCartao, UFtrBorderoCompensarCartao;

{ TFrmMovBorderoCompensarCartao }

procedure TFrmMovBorderoCompensarCartao.AbrirFormularioManutencao;
begin
  if (DMBorderoCompCartao.fdqryLISTA_BD_COMP_CARTAO.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    ParametroAbertura.pInteger01 := DMBorderoCompCartao.fdqryLISTA_BD_COMP_CARTAOBDC_ID.AsInteger;
    FrmManBorderoCompCartao := TFrmManBorderoCompCartao.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManBorderoCompCartao.ShowModal;
  finally
    FrmManBorderoCompCartao.Release;
  end;
  DMBorderoCompCartao.fdqryLISTA_BD_COMP_CARTAO.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TFrmMovBorderoCompensarCartao.btnCancelarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovBorderoCompensarCartao.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  FrmFtrBorderoCompCartao.ShowModal;
end;

procedure TFrmMovBorderoCompensarCartao.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovBorderoCompensarCartao.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovBorderoCompensarCartao.cxgrdCadastroDBTableView1FocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
  inherited;
  btnCancelar.Enabled :=  (Permissao.pCancelar = 'S') and (DMBorderoCompCartao.fdqryLISTA_BD_COMP_CARTAOBDC_STATUS.AsString = 'A');
end;

procedure TFrmMovBorderoCompensarCartao.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassBorderoCompensarCartao.FecharQueryLista();
  DMBorderoCompCartao.fdqryLISTA_BD_COMP_CARTAO.SQL.Text := SqlPadrao;
  FreeAndNil(FrmFtrBorderoCompCartao);
  FrmMovBorderoCompensarCartao.Release;
  FrmMovBorderoCompensarCartao := nil;
end;

procedure TFrmMovBorderoCompensarCartao.FormShow(Sender: TObject);
begin
  inherited;
  vAction:='act_Mov_Bordero_Comp_Cartao';
  inherited;
  Self.Height := 500;
  Self.Width := 920;
  // Guarda Sql Query
  SqlPadrao := DMBorderoCompCartao.fdqryLISTA_BD_COMP_CARTAO.SQL.Text;
  // Criar tela de filtro
  Application.CreateForm(TFrmFtrBorderoCompCartao, FrmFtrBorderoCompCartao);
  // Abrir a Query que apresenta os dados no GRID
  UClassBorderoCompensarCartao.FecharQueryLista;
  UClassBorderoCompensarCartao.AbrirQueryLista();
  cxgrdcadastro.SetFocus;
end;

end.
