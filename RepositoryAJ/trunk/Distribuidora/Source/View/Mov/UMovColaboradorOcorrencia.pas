unit UMovColaboradorOcorrencia;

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
  System.ImageList, cxCheckBox, cxButtons, dxSkinsCore, dxSkinBasic,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkroom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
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
  cxImageList, dxSkinWXI, dxUIAClasses;

type
  TfrmMovColaboradorOcorrencia = class(TFrmMovPadrao)
    img4: TImage;
    lblAberto: TLabel;
    lbl1: TLabel;
    img5: TImage;
    lbl3: TLabel;
    img7: TImage;
    cxgrdbclmnCadastroDBTableView1COC_STATUS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1COC_DT_EMISSAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1COC_VALOR: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1COL_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1COC_COLABORADOR: TcxGridDBColumn;
    Label5: TLabel;
    Image2: TImage;
    cxgrdCadastroDBTableView1COC_TIPO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1COC_OCORRENCIA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1COC_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1COC_FATOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1COC_JANEIRO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1COC_FEVEREIRO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1COC_MARCO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1COC_ABRIL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1COC_MAIO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1COC_JUNHO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1COC_JULHO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1COC_AGOSTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1COC_SETEMBRO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1COC_OUTUBRO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1COC_NOVEMBRO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1COC_DEZEMBRO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1COC_ID: TcxGridDBColumn;
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnFiltrarClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  frmMovColaboradorOcorrencia: TfrmMovColaboradorOcorrencia;

implementation

{$R *.dfm}

uses UDMColaboradorOcorrencia, UClassColaboradorOcorrencia, UManColaboradorOcorrencia, UDMBase,
  UFtrColaboradorOcorrencia;

procedure TfrmMovColaboradorOcorrencia.AbrirFormularioManutencao;
begin
  if (DMColaboradorOcorrencia.fdqryLISTA_COL_OCOR.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    ParametroAbertura.pInteger01 := DMColaboradorOcorrencia.fdqryLISTA_COL_OCORCOC_ID.AsInteger;
    frmManColaboradorOcorrencia := TfrmManColaboradorOcorrencia.Create(Self, vAcaoManutencao, ParametroAbertura);
    frmManColaboradorOcorrencia.ShowModal;
  finally
    frmManColaboradorOcorrencia.Release;
  end;
  DMColaboradorOcorrencia.fdqryLISTA_COL_OCOR.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TfrmMovColaboradorOcorrencia.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmMovColaboradorOcorrencia.btnCancelarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmMovColaboradorOcorrencia.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  frmFtrColaboradorOcorrencia.ShowModal;
end;

procedure TfrmMovColaboradorOcorrencia.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmMovColaboradorOcorrencia.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmMovColaboradorOcorrencia.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  UClassColaboradorOcorrencia.FecharQueryLista();
  DMColaboradorOcorrencia.fdqryLISTA_COL_OCOR.SQL.Text := SqlPadrao;
  FreeAndNil(frmFtrColaboradorOcorrencia);
  frmMovColaboradorOcorrencia.Release;
  frmMovColaboradorOcorrencia := nil;
end;

procedure TfrmMovColaboradorOcorrencia.FormShow(Sender: TObject);
begin
  vAction := 'act_Mov_Colaborador_Ocorrencia';
  inherited;
  Self.Height := 640;
  Self.Width := 1195;
  // Guarda Sql Query
  SqlPadrao := DMColaboradorOcorrencia.fdqryLISTA_COL_OCOR.SQL.Text;
  // Criar tela de filtro
  Application.CreateForm(TfrmFtrColaboradorOcorrencia, frmFtrColaboradorOcorrencia);
  // Abrir a Query que apresenta os dados no GRID
  UClassColaboradorOcorrencia.FecharQueryLista;
  UClassColaboradorOcorrencia.AbrirQueryLista();
  cxgrdcadastro.SetFocus;
end;

end.
