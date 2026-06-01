unit UMovAuditoria;

interface

uses
  System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, UMovPadrao,

  Data.DB,
  Vcl.StdCtrls, cxGridLevel,
  cxGridDBTableView,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  cxDBData, cxImageComboBox, Vcl.ImgList, dxGDIPlusClasses,
  cxGridCustomTableView, cxGridTableView, cxClasses, ACBrBase, ACBrEnterTab,
  Vcl.AppEvnts, cxGridCustomView, cxGrid, Vcl.Buttons, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, Vcl.Menus, System.ImageList,
  dxPSCore, dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu, cxButtons,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, dxSkinscxPCPainter, dxSkinsdxBarPainter,
  dxSkinsdxRibbonPainter, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxDateRanges, dxScrollbarAnnotations,
  dxBarBuiltInMenu, cxImageList, dxSkinWXI, dxUIAClasses;

type
  TFrmMovAuditoria = class(TFrmMovPadrao)
    cxgrdbclmnCadastroDBTableView1AUD_ID_REGISTRO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AUD_TABELA_DESC: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AUD_ACAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AUD_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AUD_USUARIO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    img7: TImage;
    img1: TImage;
    img2: TImage;
    img3: TImage;
    lbl1: TLabel;
    lbl2: TLabel;
    lbl3: TLabel;
    lbl4: TLabel;
    ilAuditoria: TImageList;
    cxgrdbclmnCadastroDBTableView1AUD_DESC_REGISTRO: TcxGridDBColumn;
    cxgrdlvlCadastroLevel2: TcxGridLevel;
    cxgrdbtblvwCadastroDBTableView2: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView2AUDI_CAMPO_DESC: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2AUDI_VALOR_ANTIGO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2AUDI_VALOR_NOVO: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure AbrirFormularioManutencao();
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmMovAuditoria: TFrmMovAuditoria;
  SqlPadraoItem: string;

implementation

{$R *.dfm}

uses UDMAuditoria, UClassAuditoria, UManAuditoria, UFtrAuditoria;

procedure TFrmMovAuditoria.AbrirFormularioManutencao;
begin
  if (DMAuditoria.fdqryLISTA_AUDITORIA.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    FrmManAuditoria := TFrmManAuditoria.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManAuditoria.ShowModal;
  finally
    FrmManAuditoria.Release;
  end;
  cxgrdCadastro.SetFocus;
end;

procedure TFrmMovAuditoria.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  FrmFtrAuditoria.ShowModal;
end;

procedure TFrmMovAuditoria.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovAuditoria.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  UClassAuditoria.FecharQueryLista();
  DMAuditoria.fdqryLISTA_AUDITORIA.SQL.Text := SqlPadrao;
  DMAuditoria.fdqryLISTA_AUDITORIA_ITEM.SQL.Text := SqlPadraoItem;
  FreeAndNil(FrmFtrAuditoria);
  FrmMovAuditoria.Release;
  FrmMovAuditoria := nil;
end;

procedure TFrmMovAuditoria.FormShow(Sender: TObject);
begin
  vAction:='act_Mov_Auditoria';
  inherited;
  Self.Height := 600;
  Self.Width := 920;
  // Guarda Sql Query
  SqlPadrao := DMAuditoria.fdqryLISTA_AUDITORIA.SQL.Text;
  SqlPadraoItem := DMAuditoria.fdqryLISTA_AUDITORIA_ITEM.SQL.Text;
  // Criar tela de filtro
  Application.CreateForm(TFrmFtrAuditoria, FrmFtrAuditoria);
  // Abrir a Query que apresenta os dados no GRID
  UClassAuditoria.FecharQueryLista;
  UClassAuditoria.AbrirQueryLista();
  cxgrdcadastro.SetFocus;
end;

end.
