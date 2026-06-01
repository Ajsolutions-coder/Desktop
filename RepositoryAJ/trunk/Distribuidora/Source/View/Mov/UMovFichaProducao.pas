unit UMovFichaProducao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UMovPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, cxClasses,
  ACBrBase, ACBrEnterTab, Vcl.AppEvnts, Vcl.StdCtrls, cxGridLevel,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, Vcl.Buttons, Vcl.ExtCtrls, Vcl.ImgList, dxGDIPlusClasses,
  cxImageComboBox, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap,
  dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv,
  dxPSPrVwRibbon, dxPScxPageControlProducer, dxPScxGridLnk,
  dxPScxGridLayoutViewLnk, dxPScxEditorProducers, dxPScxExtEditorProducers,
  Vcl.Menus, dxPSCore, dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu,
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
  dxSkinscxPCPainter, dxSkinsdxBarPainter, dxSkinsdxRibbonPainter, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxDateRanges, dxScrollbarAnnotations,
  dxBarBuiltInMenu, cxImageList, dxSkinWXI, dxUIAClasses;

type
  TFrmMovFichaProducao = class(TFrmMovPadrao)
    cxgrdbclmnCadastroDBTableView1FPRD_ID: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1FPRD_STATUS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1FPRD_DT_EMISSAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1FPRD_QTDE_PRODUTOS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1FPRD_COLABORADOR: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1COL_NOME: TcxGridDBColumn;
    lbl1: TLabel;
    lbl2: TLabel;
    img1: TImage;
    img2: TImage;
    ilFichaProducao: TImageList;
    cxgrdbclmnCadastroDBTableView1FPRD_DT_PRODUCAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1FPRD_PESO_BRUTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1FPRD_PESO_LIQUIDO: TcxGridDBColumn;
    gridItensDBTableView1FPRD_TIPO_BAIXA: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnFiltrarClick(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure cxgrdCadastroDBTableView1FocusedRecordChanged(
      Sender: TcxCustomGridTableView; APrevFocusedRecord,
      AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure btnImprimirClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  FrmMovFichaProducao: TFrmMovFichaProducao;

implementation

{$R *.dfm}

uses UDMFichaProducao, UFtrFichaProducao, UClassFichaProducao,
  UManFichaProducao, UClassGlobal;

procedure TFrmMovFichaProducao.AbrirFormularioManutencao;
begin
  if (DMFichaProducao.fdqryLISTA_FICHA_PRODUCAO.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    ParametroAbertura.pInteger01 := DMFichaProducao.fdqryLISTA_FICHA_PRODUCAOFPRD_ID.AsInteger;
    FrmManFichaProducao := TFrmManFichaProducao.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManFichaProducao.ShowModal;
  finally
    FrmManFichaProducao.Release;
  end;
  DMFichaProducao.fdqryLISTA_FICHA_PRODUCAO.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TFrmMovFichaProducao.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovFichaProducao.btnCancelarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovFichaProducao.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  FrmFtrFichaProducao.ShowModal;
end;

procedure TFrmMovFichaProducao.btnImprimirClick(Sender: TObject);
begin
  inherited;
  try
    ParametroAbertura.pInteger01 := DMFichaProducao.fdqryLISTA_FICHA_PRODUCAOFPRD_ID.AsInteger;
    UClassFichaProducao.ImprimirFichaProducao(ParametroAbertura);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TFrmMovFichaProducao.btnIncluirClick(Sender: TObject);
begin
  inherited;
  try
    TGlobal.GetInstance.VerificarRegistrosDemo('TB_FICHA_PRODUCAO', 'fprd_empresa');
    AbrirFormularioManutencao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovFichaProducao.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovFichaProducao.cxgrdCadastroDBTableView1FocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
  inherited;
  btnAlterar.Enabled := (DMFichaProducao.fdqryLISTA_FICHA_PRODUCAOFPRD_STATUS.AsString = 'A');
  btnCancelar.Enabled := (DMFichaProducao.fdqryLISTA_FICHA_PRODUCAOFPRD_STATUS.AsString <> 'C');
end;

procedure TFrmMovFichaProducao.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassFichaProducao.FecharQueryLista();
  DMFichaProducao.fdqryLISTA_FICHA_PRODUCAO.SQL.Text := SqlPadrao;
  FreeAndNil(FrmFtrFichaProducao);
  FrmMovFichaProducao.Release;
  FrmMovFichaProducao := nil;
end;

procedure TFrmMovFichaProducao.FormShow(Sender: TObject);
begin
  vAction:='act_Mov_Ficha_Producao';
  inherited;
  Self.Height := 650;
  Self.Width := 980;
  // Guarda Sql Query
  SqlPadrao := DMFichaProducao.fdqryLISTA_FICHA_PRODUCAO.SQL.Text;
  // Criar tela de filtro
  Application.CreateForm(TFrmFtrFichaProducao, FrmFtrFichaProducao);
  // Abrir a Query que apresenta os dados no GRID
  UClassFichaProducao.FecharQueryLista;
  UClassFichaProducao.AbrirQueryLista();
  cxgrdcadastro.SetFocus;
end;

end.
