unit UMovFolhaPagto;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UMovPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, dxPSGlbl,
  dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, Vcl.Menus, System.ImageList,
  Vcl.ImgList, dxPSCore, dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu,
  cxClasses, ACBrBase, ACBrEnterTab, Vcl.AppEvnts, Vcl.StdCtrls, cxGridLevel,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, Vcl.Buttons, Vcl.ExtCtrls, cxImageComboBox, dxGDIPlusClasses,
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
  TFrmMovFolhaPagto = class(TFrmMovPadrao)
    cxgrdCadastroDBTableView1FLP_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FLP_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FLP_DT_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FLP_COLABORADOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FLP_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FLP_VALOR_DEBITO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FLP_VALOR_CREDITO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FLP_SALARIO_BASE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FLP_MES: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FLP_ANO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1COL_APELIDO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1COL_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1COL_CPF: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CID_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FLP_DT_PAGAMENTO: TcxGridDBColumn;
    lbl1: TLabel;
    lblAberto: TLabel;
    img4: TImage;
    img5: TImage;
    lbl2: TLabel;
    img7: TImage;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  FrmMovFolhaPagto: TFrmMovFolhaPagto;

implementation

{$R *.dfm}

uses UDMFolhaPagamento, UClassFolhaPagamento, UManFolhaPagto, UDMBase, UFtrFolhaPagto;

procedure TFrmMovFolhaPagto.AbrirFormularioManutencao;
begin
  if (DMFolhaPagamento.fdqryLISTA_FOLHA_PAG.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    ParametroAbertura.pInteger01 := DMFolhaPagamento.fdqryLISTA_FOLHA_PAGFLP_ID.AsInteger;
    FrmManFolhaPagto := TFrmManFolhaPagto.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManFolhaPagto.ShowModal;
  finally
    FrmManFolhaPagto.Release;
  end;
  DMFolhaPagamento.fdqryLISTA_FOLHA_PAG.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TFrmMovFolhaPagto.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovFolhaPagto.btnCancelarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovFolhaPagto.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovFolhaPagto.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  FrmFtrFolhaPagto.ShowModal;
end;

procedure TFrmMovFolhaPagto.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovFolhaPagto.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovFolhaPagto.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassFolhaPagamento.FecharQueryLista();
  DMFolhaPagamento.fdqryLISTA_FOLHA_PAG.SQL.Text := SqlPadrao;
  FreeAndNil(FrmFtrFolhaPagto);
  FrmMovFolhaPagto.Release;
  FrmMovFolhaPagto := nil;
end;

procedure TFrmMovFolhaPagto.FormShow(Sender: TObject);
begin
  vAction := 'act_Mov_Folha_Pagamento';
  inherited;
  Self.Height := 640;
  Self.Width := 1050;
  // Guarda Sql Query
  SqlPadrao := DMFolhaPagamento.fdqryLISTA_FOLHA_PAG.SQL.Text;
  // Criar tela de filtro
  Application.CreateForm(TFrmFtrFolhaPagto, FrmFtrFolhaPagto);
  // Abrir a Query que apresenta os dados no GRID
  UClassFolhaPagamento.FecharQueryLista;
  UClassFolhaPagamento.AbrirQueryLista();
  cxgrdcadastro.SetFocus;
end;

end.
