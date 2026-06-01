unit UMovBorderoBoleto;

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
  dxPScxEditorProducers, dxPScxExtEditorProducers, Vcl.Menus, Vcl.ImgList,
  dxPSCore, dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu, cxClasses,
  ACBrBase, ACBrEnterTab, Vcl.AppEvnts, Vcl.StdCtrls, cxGridLevel,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, Vcl.Buttons, Vcl.ExtCtrls, dxGDIPlusClasses, cxImageComboBox,
  System.ImageList, cxButtons, dxSkinsCore, dxSkinBasic, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkroom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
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
  TFrmMovBorderoBoleto = class(TFrmMovPadrao)
    cxgrdbclmnCadastroDBTableView1BDB_ID: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BDB_BANCO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BDB_BANCO_AGENCIA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BDB_CONTA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BDB_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BDB_DT_EMISSAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BDB_USUARIO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BDB_STATUS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BDB_QTDE_BOLETOS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BDB_VALOR_BOLETOS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BDB_VALOR_DESCONTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BDB_DESCONTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BCO_NOME_BANCO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    lblAberto: TLabel;
    lbl1: TLabel;
    lbl2: TLabel;
    img4: TImage;
    img5: TImage;
    img7: TImage;
    cxgrdbclmnCadastroDBTableView1BDB_VALOR_TOTAL: TcxGridDBColumn;
    btnDesconto: TBitBtn;
    btnNegociado: TBitBtn;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnFiltrarClick(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure cxgrdCadastroDBTableView1FocusedRecordChanged(
      Sender: TcxCustomGridTableView; APrevFocusedRecord,
      AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure btnNegociadoClick(Sender: TObject);
    procedure btnDescontoClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnImprimirClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  FrmMovBorderoBoleto: TFrmMovBorderoBoleto;

implementation

{$R *.dfm}

uses UDMBorderoBoleto, UFtrBorderoBoleto, UClassBorderoBoleto,
  UManBorderoBoleto, UDMBase, UClassGlobal;

procedure TFrmMovBorderoBoleto.AbrirFormularioManutencao;
begin
  if (DMBorderoBoleto.fdqryLISTA_BORDERO_BOLETO.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    ParametroAbertura.pInteger01 := DMBorderoBoleto.fdqryLISTA_BORDERO_BOLETOBDB_ID.AsInteger;
    FrmManBorderoBoleto := TFrmManBorderoBoleto.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManBorderoBoleto.ShowModal;
  finally
    FrmManBorderoBoleto.Release;
  end;
  DMBorderoBoleto.fdqryLISTA_BORDERO_BOLETO.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TFrmMovBorderoBoleto.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovBorderoBoleto.btnCancelarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovBorderoBoleto.btnDescontoClick(Sender: TObject);
begin
  inherited;
  vAcaoManutencao := 'D';
  AbrirFormularioManutencao;
end;

procedure TFrmMovBorderoBoleto.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovBorderoBoleto.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  FrmFtrBorderoBoleto.ShowModal;
end;

procedure TFrmMovBorderoBoleto.btnImprimirClick(Sender: TObject);
begin
  inherited;
  try
    try
      //Abrir Query Filtrando
      UClassBorderoBoleto.AbrirQueryRelatorioBordero(DMBorderoBoleto.fdqryLISTA_BORDERO_BOLETOBDB_ID.AsInteger);
      //Gerar Relatório
      GerarRelatorio;
    finally
      UClassBorderoBoleto.FecharQueryRelatorioBordero;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovBorderoBoleto.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovBorderoBoleto.btnNegociadoClick(Sender: TObject);
begin
  inherited;
  vAcaoManutencao := 'N';
  AbrirFormularioManutencao;
end;

procedure TFrmMovBorderoBoleto.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovBorderoBoleto.cxgrdCadastroDBTableView1FocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
  inherited;
  btnAlterar.Enabled   := (Permissao.pAlterar = 'S') and (DMBorderoBoleto.fdqryLISTA_BORDERO_BOLETOBDB_STATUS.AsString = 'A');
  btnNegociado.Enabled := (Permissao.pAlterar = 'S') and (DMBorderoBoleto.fdqryLISTA_BORDERO_BOLETOBDB_STATUS.AsString = 'A');
  btnDesconto.Enabled  := (Permissao.pAlterar = 'S') and (DMBorderoBoleto.fdqryLISTA_BORDERO_BOLETOBDB_STATUS.AsString = 'N') and not(DMBorderoBoleto.fdqryLISTA_BORDERO_BOLETOBDB_VALOR_DESCONTO.AsCurrency > 0);
  btnExcluir.Enabled   := (Permissao.pExcluir = 'S') and (DMBorderoBoleto.fdqryLISTA_BORDERO_BOLETOBDB_STATUS.AsString = 'A');
  btnCancelar.Enabled  := (Permissao.pCancelar = 'S') and (DMBorderoBoleto.fdqryLISTA_BORDERO_BOLETOBDB_STATUS.AsString <> 'C');
end;

procedure TFrmMovBorderoBoleto.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassBorderoBoleto.FecharQueryLista();
  DMBorderoBoleto.fdqryLISTA_BORDERO_BOLETO.SQL.Text := SqlPadrao;
  FreeAndNil(FrmFtrBorderoBoleto);
  FrmMovBorderoBoleto.Release;
  FrmMovBorderoBoleto := nil;
end;

procedure TFrmMovBorderoBoleto.FormShow(Sender: TObject);
begin
  vAction:='act_Mov_Bordero_Boleto';
  inherited;
  Self.Height := 600;
  Self.Width := 1130;
  // Guarda Sql Query
  SqlPadrao := DMBorderoBoleto.fdqryLISTA_BORDERO_BOLETO.SQL.Text;
  // Criar tela de filtro
  Application.CreateForm(TFrmFtrBorderoBoleto, FrmFtrBorderoBoleto);
  // Abrir a Query que apresenta os dados no GRID
  UClassBorderoBoleto.FecharQueryLista;
  UClassBorderoBoleto.AbrirQueryLista();
  cxgrdcadastro.SetFocus;
end;

end.
