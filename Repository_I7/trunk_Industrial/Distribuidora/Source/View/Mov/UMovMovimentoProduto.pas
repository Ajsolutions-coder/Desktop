unit UMovMovimentoProduto;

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
  cxButtons, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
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
  dxSkinscxPCPainter, dxSkinsdxBarPainter, dxSkinsdxRibbonPainter;

type
  TFrmMovMovimentoProduto = class(TFrmMovPadrao)
    cxgrdCadastroDBTableView1MVP_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MVP_DT_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MVP_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MVP_VALOR_ENTRADA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MVP_VALOR_SAIDA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MVP_VALOR_DIFERENCA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MVP_STATUS: TcxGridDBColumn;
    lbl1: TLabel;
    img5: TImage;
    lbl2: TLabel;
    img7: TImage;
    cxgrdCadastroDBTableView1MVP_TIPO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MVPT_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MVP_DESTINATARIO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MVP_DEST_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MVP_DEST_NOME: TcxGridDBColumn;
    btnConfiguracao: TBitBtn;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnFiltrarClick(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnImprimirClick(Sender: TObject);
    procedure btnConfiguracaoClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  FrmMovMovimentoProduto: TFrmMovMovimentoProduto;

implementation

{$R *.dfm}

uses UDMMovProduto, UFtrMovimentoProduto, UClassMovimentoProduto,
  UManMovimentoProduto, UDMBase, UClassGlobal, URelMovimentacaoProduto, UManMovProdutoConfig;

procedure TFrmMovMovimentoProduto.AbrirFormularioManutencao;
begin
  if (DMMovProduto.fdqryLISTA_MOV_PRODUTO.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    ParametroAbertura.pInteger01 := DMMovProduto.fdqryLISTA_MOV_PRODUTOMVP_ID.AsInteger;
    FrmManMovimentoProduto := TFrmManMovimentoProduto.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManMovimentoProduto.ShowModal;
  finally
    FrmManMovimentoProduto.Release;
  end;
  DMMovProduto.fdqryLISTA_MOV_PRODUTO.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TFrmMovMovimentoProduto.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovMovimentoProduto.btnCancelarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovMovimentoProduto.btnConfiguracaoClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TfrmManMovProdutoConfig, frmManMovProdutoConfig);
  try
    frmManMovProdutoConfig.ShowModal;
  finally
    FreeAndNil(frmManMovProdutoConfig);
  end;
  UClassMovimentoProduto.AbrirQueryConf;
end;

procedure TFrmMovMovimentoProduto.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovMovimentoProduto.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  FrmFtrMovimentoProduto.ShowModal;
end;

procedure TFrmMovMovimentoProduto.btnImprimirClick(Sender: TObject);
begin
  inherited;
  try
    try
      //Abrir Query Filtrando
      UClassMovimentoProduto.AbrirQueryImpressaoOutrasMovimentacoes(DMMovProduto.fdqryLISTA_MOV_PRODUTOMVP_ID.AsInteger);
      //Gerar Relatório
      if (DMMovProduto.fdqryREL_OUTRAS_MOV.RecordCount > 0) then
        DMMovProduto.frxREL_OUTRAS_MOV.ShowReport()
      else
        MessageDlg('Nenhum registro encontrado!', mtInformation, [mbOK], 0)

    finally
      DMMovProduto.fdqryREL_OUTRAS_MOV.Close;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovMovimentoProduto.btnIncluirClick(Sender: TObject);
begin
  inherited;
  try
    TGlobal.GetInstance.VerificarRegistrosDemo('TB_MOV_PRODUTO', 'mvp_empresa');
    AbrirFormularioManutencao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovMovimentoProduto.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovMovimentoProduto.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassMovimentoProduto.FecharQueryLista();
  DMMovProduto.fdqryLISTA_MOV_PRODUTO.SQL.Text := SqlPadrao;
  FreeAndNil(FrmFtrMovimentoProduto);
  FrmMovMovimentoProduto.Release;
  FrmMovMovimentoProduto := nil;
end;

procedure TFrmMovMovimentoProduto.FormShow(Sender: TObject);
begin
  vAction:='act_Mov_Movimentacao_Produtos';
  inherited;
  Self.Height := 600;
  Self.Width := 1130;
  // Guarda Sql Query
  SqlPadrao := DMMovProduto.fdqryLISTA_MOV_PRODUTO.SQL.Text;
  // Criar tela de filtro
  Application.CreateForm(TFrmFtrMovimentoProduto, FrmFtrMovimentoProduto);
  // Abrir a Query que apresenta os dados no GRID
  UClassMovimentoProduto.FecharQueryLista;
  UClassMovimentoProduto.AbrirQueryLista();
  cxgrdcadastro.SetFocus;
end;

end.
