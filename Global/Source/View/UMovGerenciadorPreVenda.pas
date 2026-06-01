unit UMovGerenciadorPreVenda;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UMovPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, cxClasses,
  ACBrBase, ACBrEnterTab, Vcl.AppEvnts, Vcl.StdCtrls, cxGridLevel,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, Vcl.Buttons, Vcl.ExtCtrls, cxImageComboBox, dxGDIPlusClasses,
  cxContainer, cxTextEdit, cxCurrencyEdit, cxDBEdit, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxExtEditorProducers, dxPScxEditorProducers, Vcl.Menus, Vcl.ImgList,
  dxPSCore, dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  dxSkinscxPCPainter, dxSkinsdxBarPainter, dxSkinsdxRibbonPainter, System.ImageList,
  system.IniFiles, dxSkinMetropolis, dxSkinMetropolisDark,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, cxButtons, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinWXI, dxUIAClasses, dxDateRanges,
  dxScrollbarAnnotations, dxBarBuiltInMenu, cxImageList;

type
  TFrmMovGerenciadorPreVenda = class(TFrmMovPadrao)
    cxgrdCadastroDBTableView1ORC_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ORC_NR_ITENS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ORC_DT_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ORC_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ORC_CLIENTE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ORC_STATUS: TcxGridDBColumn;
    lblAberto: TLabel;
    Label3: TLabel;
    Label2: TLabel;
    img4: TImage;
    img5: TImage;
    img7: TImage;
    Label5: TLabel;
    Image2: TImage;
    cxgrdCadastroDBTableView1ECF_DESCRICAO: TcxGridDBColumn;
    grpTroco: TGroupBox;
    dbedtORC_VALOR_TROCO: TcxDBCurrencyEdit;
    cxgrdCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1VDR_FANTASIA_APELIDO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ORC_DESCONTO_VALOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ORC_ACRESCIMO_VALOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ORC_SUB_TOTAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ORC_DT_FATURAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ORC_VALOR_COMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ORC_PERC_COMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ORC_TIPO_MOVIMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ORC_NR_NF: TcxGridDBColumn;
    gridItensDBTableView1ORC_ECF: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();

  public
    { Public declarations }
    vAbrirVenda: Boolean;
  end;

var
  FrmMovGerenciadorPreVenda: TFrmMovGerenciadorPreVenda;

implementation

{$R *.dfm}

uses UDMOrcamento, UManOrcamento, UClassGlobal, UClassOrcamento,
  UClassRegistroUtilizado, UDMBase, UFtrOrcamento, UManFechamentoCaixa,
  UManOrcamentoExportar, UManOrcamentoTipoMovimento, UManConsultaProduto;

{ TFrmMovGerenciadorPreVenda }

procedure TFrmMovGerenciadorPreVenda.AbrirFormularioManutencao;
begin
  try
    try
      ParametroAbertura.pInteger01 := DMOrcamento.fdqryLISTA_ORCAMENTOORC_ID.AsInteger;
      FrmManOrcamento := TFrmManOrcamento.Create(Self, vAcaoManutencao, ParametroAbertura);
      FrmManOrcamento.ShowModal;
    finally
      FrmManOrcamento.Release;
      UClassRegistroUtilizado.ExcluirRegistroUtilizado('ORCAMENTO', DMOrcamento.fdqryLISTA_ORCAMENTOORC_ID.AsString);
    end;

    cxgrdCadastro.SetFocus;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmMovGerenciadorPreVenda.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovGerenciadorPreVenda.btnCancelarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovGerenciadorPreVenda.btnFiltrarClick(Sender: TObject);
begin
  inherited;
//  if not(UClassOrcamento.VerificarPermissao('Filtrar Orçamento')) then
//    exit;
  FrmFtrOrcamento.ShowModal;
end;

procedure TFrmMovGerenciadorPreVenda.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovGerenciadorPreVenda.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  UClassOrcamento.FecharQueryECF;
  UClassOrcamento.FecharQueryLista();
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Text := SqlPadrao;
  FreeAndNil(FrmFtrOrcamento);
  FrmMovGerenciadorPreVenda.Release;
  FrmMovGerenciadorPreVenda := nil;
end;

procedure TFrmMovGerenciadorPreVenda.FormShow(Sender: TObject);
begin
  vAction := 'act_Mov_Gerenciador_Pre_Venda';

  inherited;
  Self.Height := 734;
  Self.Width := 1150;

  SqlPadrao := DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Text;

  //UClassOrcamento.CarregarConfiguracaoECF;
  // Criar tela de filtro
  Application.CreateForm(TFrmFtrOrcamento, FrmFtrOrcamento);
  // Abrir a Query que apresenta os dados no GRID
  UClassOrcamento.FecharQueryLista;

  UClassOrcamento.AbrirQueryLista(0);
  cxgrdcadastro.SetFocus;

  if not(DMOrcamento.fdqryTB_ECF.Active) then
  begin
    btnIncluir.Enabled := False;
    btnAlterar.Enabled := False;
    btnCancelar.Enabled := False;
    btnImprimir.Enabled := False;
  end;
end;

end.






