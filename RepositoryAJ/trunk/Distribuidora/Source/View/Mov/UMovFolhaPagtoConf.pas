unit UMovFolhaPagtoConf;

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
  cxGrid, Vcl.Buttons, Vcl.ExtCtrls, cxCheckBox, cxButtons, dxSkinsCore,
  dxSkinBasic, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkroom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringtime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinTheBezier, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, dxDateRanges, dxScrollbarAnnotations, dxBarBuiltInMenu,
  cxImageList;

type
  TFrmMovFolhaPagtoConf = class(TFrmMovPadrao)
    cxgrdCadastroDBTableView1FLC_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FLC_BANCO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FLC_CONTA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FLC_CONTA_DIG: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FLC_AGENCIA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FLC_AGENCIA_DIG: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FLC_CONVENIO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FLC_EMP_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FLC_PADRAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BCO_NOME_BANCO: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  FrmMovFolhaPagtoConf: TFrmMovFolhaPagtoConf;

implementation

{$R *.dfm}

uses UDMFolhaPagamento, UClassFolhaPagamento, UManFolhaPagtoConf;

procedure TFrmMovFolhaPagtoConf.AbrirFormularioManutencao;
begin
  if (DMFolhaPagamento.fdqryLISTA_FOLHA_PAG_CONF.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    ParametroAbertura.pInteger01 := DMFolhaPagamento.fdqryLISTA_FOLHA_PAG_CONFFLC_ID.AsInteger;
    FrmManFolhaPagtoConf := TFrmManFolhaPagtoConf.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManFolhaPagtoConf.ShowModal;
  finally
    FrmManFolhaPagtoConf.Release;
  end;
  DMFolhaPagamento.fdqryLISTA_FOLHA_PAG_CONF.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TFrmMovFolhaPagtoConf.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovFolhaPagtoConf.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovFolhaPagtoConf.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovFolhaPagtoConf.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovFolhaPagtoConf.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassFolhaPagamento.FecharQueryListaConf();
  DMFolhaPagamento.fdqryLISTA_FOLHA_PAG.SQL.Text := SqlPadrao;
  FrmMovFolhaPagtoConf.Release;
  FrmMovFolhaPagtoConf := nil;
end;

procedure TFrmMovFolhaPagtoConf.FormShow(Sender: TObject);
begin
  vAction := 'act_Mov_Folha_Pagamento';
  inherited;
  Self.Height := 640;
  Self.Width := 895;
  // Guarda Sql Query
  SqlPadrao := DMFolhaPagamento.fdqryLISTA_FOLHA_PAG.SQL.Text;
  // Abrir a Query que apresenta os dados no GRID

  UClassFolhaPagamento.FecharQueryListaConf;
  UClassFolhaPagamento.AbrirQueryListaConf();
  cxgrdcadastro.SetFocus;
end;

end.
