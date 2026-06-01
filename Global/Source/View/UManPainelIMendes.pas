unit UManPainelIMendes;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, dxSkinsCore, dxSkinBasic, dxSkinBlack,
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
  dxSkinWhiteprint, dxSkinXmas2008Blue, Vcl.Menus, cxContainer, cxEdit,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData, cxImage,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, dxLayoutLookAndFeels, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  cxGridLevel, dxLayoutContainer, cxGridViewLayoutContainer, cxGridLayoutView,
  cxGridDBLayoutView, cxGridCustomLayoutView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridCustomView, cxGrid, cxTextEdit,
  Vcl.StdCtrls, cxButtons, dxLayoutControl, Vcl.ComCtrls, Vcl.ExtCtrls,
  DTImendes, cxCheckBox, cxImageComboBox, JvExStdCtrls, JvCombobox,
  System.JSON, UClassGlobal, ACBrValidador, cxGroupBox, cxRadioGroup,
  Vcl.Buttons, dxSkinWXI, dxUIAClasses;

type
  TFrmManPainelIMendes = class(TFrmManPadrao)
    pgcRetorno: TPageControl;
    tsHistorico: TTabSheet;
    tsListaProduto: TTabSheet;
    Memo2: TMemo;
    cxgrdProdutosConsultados: TcxGrid;
    cxgrdProdutosConsultadosDBTableView1: TcxGridDBTableView;
    cxgrdbclmnProdutosConsultadosDBTableView1PRD_STATUS: TcxGridDBColumn;
    cxgrdlvlProdutosConsultadosLevel1: TcxGridLevel;
    tsAlterados: TTabSheet;
    cxgrdbclmnProdutosConsultadosDBTableView1PRD_STATUS_CONSULTA_IMENDES: TcxGridDBColumn;
    tsConsultarDescricao: TTabSheet;
    cxGrid1: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridLevel1: TcxGridLevel;
    cxGridDBTableView1IMENDES_ID: TcxGridDBColumn;
    cxGridDBTableView1IMENDES_DESCRICAO: TcxGridDBColumn;
    cxGridDBTableView1IMENDES_BARRAS: TcxGridDBColumn;
    cxGrid2: TcxGrid;
    cxGridDBTableView2: TcxGridDBTableView;
    cxGridLevel2: TcxGridLevel;
    cxgrdbclmnProdutosConsultadosDBTableView1PRD_ID: TcxGridDBColumn;
    cxgrdbclmnProdutosConsultadosDBTableView1PRD_COD_BARRAS: TcxGridDBColumn;
    cxgrdbclmnProdutosConsultadosDBTableView1PRD_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnProdutosConsultadosDBTableView1PRD_UN_VENDA: TcxGridDBColumn;
    cxgrdbclmnProdutosConsultadosDBTableView1PGRU_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnProdutosConsultadosDBTableView1PSGR_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnProdutosConsultadosDBTableView1PMAR_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnProdutosConsultadosDBTableView1PRD_NCM: TcxGridDBColumn;
    cxgrdbclmnProdutosConsultadosDBTableView1PRD_NCM_NOVO: TcxGridDBColumn;
    cxgrdbclmnProdutosConsultadosDBTableView1PRDT_CEST: TcxGridDBColumn;
    cxgrdbclmnProdutosConsultadosDBTableView1PRDT_CEST_NOVO: TcxGridDBColumn;
    cxgrdbclmnProdutosConsultadosDBTableView1PRDT_PIS_CST_ENT: TcxGridDBColumn;
    cxgrdbclmnProdutosConsultadosDBTableView1PRDT_PIS_CST_ENT_NOVO: TcxGridDBColumn;
    cxgrdbclmnProdutosConsultadosDBTableView1PRDT_PIS_CST_SAI: TcxGridDBColumn;
    cxgrdbclmnProdutosConsultadosDBTableView1PRDT_PIS_CST_SAI_NOVO: TcxGridDBColumn;
    cxgrdbclmnProdutosConsultadosDBTableView1PRDT_PIS_ALIQ_SAI: TcxGridDBColumn;
    cxgrdbclmnProdutosConsultadosDBTableView1PRDT_PIS_ALIQ_SAI_NOVO: TcxGridDBColumn;
    cxgrdbclmnProdutosConsultadosDBTableView1PRDT_CONFINS_ALIQ_SAI: TcxGridDBColumn;
    cxgrdbclmnProdutosConsultadosDBTableView1PRDT_CONFINS_ALIQ_SAI_NOVO: TcxGridDBColumn;
    cxgrdbclmnProdutosConsultadosDBTableView1PRDT_PIS_ALIQ_ENT: TcxGridDBColumn;
    cxgrdbclmnProdutosConsultadosDBTableView1PRDT_PIS_ALIQ_ENT_NOVO: TcxGridDBColumn;
    cxgrdbclmnProdutosConsultadosDBTableView1PRDT_CONFINS_ALIQ_ENT: TcxGridDBColumn;
    cxgrdbclmnProdutosConsultadosDBTableView1PRDT_CONFINS_ALIQ_ENT_NOVO: TcxGridDBColumn;
    cxgrdbclmnProdutosConsultadosDBTableView1PRDT_PIS_NAT: TcxGridDBColumn;
    cxgrdbclmnProdutosConsultadosDBTableView1PRDT_PIS_NAT_NOVO: TcxGridDBColumn;
    cxgrdbclmnProdutosConsultadosDBTableView1PRDT_IPI_CST: TcxGridDBColumn;
    cxgrdbclmnProdutosConsultadosDBTableView1PRDT_IPI_CST_NOVO: TcxGridDBColumn;
    cxgrdbclmnProdutosConsultadosDBTableView1PRDT_IPI_CST_ENT: TcxGridDBColumn;
    cxgrdbclmnProdutosConsultadosDBTableView1PRDT_IPI_CST_ENT_NOVO: TcxGridDBColumn;
    cxgrdbclmnProdutosConsultadosDBTableView1PRDT_IPI_ALIQ: TcxGridDBColumn;
    cxgrdbclmnProdutosConsultadosDBTableView1PRDT_IPI_ALIQ_NOVO: TcxGridDBColumn;
    cxgrdbclmnProdutosConsultadosDBTableView1PRDT_IPI_ENQ: TcxGridDBColumn;
    cxgrdbclmnProdutosConsultadosDBTableView1PRDT_IPI_ENQ_NOVO: TcxGridDBColumn;
    cxgrdbclmnProdutosConsultadosDBTableView1PRDT_ICMS_ORIGEM: TcxGridDBColumn;
    cxgrdbclmnProdutosConsultadosDBTableView1PRDT_ICMS_ORIGEM_NOVO: TcxGridDBColumn;
    cxgrdbclmnProdutosConsultadosDBTableView1PRDT_ICMS_CST: TcxGridDBColumn;
    cxgrdbclmnProdutosConsultadosDBTableView1PRDT_ICMS_CST_NOVO: TcxGridDBColumn;
    cxgrdbclmnProdutosConsultadosDBTableView1PRDT_ICMS_ALIQ: TcxGridDBColumn;
    cxgrdbclmnProdutosConsultadosDBTableView1PRDT_ICMS_ALIQ_NOVO: TcxGridDBColumn;
    cxgrdbclmnProdutosConsultadosDBTableView1PRDT_ICMS_CSOSN: TcxGridDBColumn;
    cxgrdbclmnProdutosConsultadosDBTableView1PRDT_ICMS_CSOSN_NOVO: TcxGridDBColumn;
    cxgrdbclmnProdutosConsultadosDBTableView1PRDT_DIF_ALIQ: TcxGridDBColumn;
    cxgrdbclmnProdutosConsultadosDBTableView1PRDT_DIF_ALIQ_NOVO: TcxGridDBColumn;
    cxgrdbclmnProdutosConsultadosDBTableView1PRDT_COD_BENEF: TcxGridDBColumn;
    cxgrdbclmnProdutosConsultadosDBTableView1PRDT_COD_BENEF_NOVO: TcxGridDBColumn;
    cxgrdbclmnProdutosConsultadosDBTableView1PRDT_ICMS_RED_BC: TcxGridDBColumn;
    cxgrdbclmnProdutosConsultadosDBTableView1PRDT_ICMS_RED_BC_NOVO: TcxGridDBColumn;
    cxgrdbclmnProdutosConsultadosDBTableView1PRDT_FCP_ALIQ: TcxGridDBColumn;
    cxgrdbclmnProdutosConsultadosDBTableView1PRDT_FCP_ALIQ_NOVO: TcxGridDBColumn;
    cxgrdbclmnProdutosConsultadosDBTableView1PRDT_ICMS_ST_RED_BC: TcxGridDBColumn;
    cxgrdbclmnProdutosConsultadosDBTableView1PRDT_ICMS_ST_RED_BC_NOVO: TcxGridDBColumn;
    cxgrdbclmnProdutosConsultadosDBTableView1PRDT_ICMS_ST_ALIQ: TcxGridDBColumn;
    cxgrdbclmnProdutosConsultadosDBTableView1PRDT_ICMS_ST_ALIQ_NOVO: TcxGridDBColumn;
    cxgrdbclmnProdutosConsultadosDBTableView1PRDT_AMPARO_LEGAL_IMENDES: TcxGridDBColumn;
    cxgrdbclmnProdutosConsultadosDBTableView1PRDT_AMPARO_LEGAL_IMENDES_NOVO: TcxGridDBColumn;
    cxgrdbclmnProdutosConsultadosDBTableView1NCM_STATUS: TcxGridDBColumn;
    cxGrid4: TcxGrid;
    cxGridDBTableView4: TcxGridDBTableView;
    cxGridLevel4: TcxGridLevel;
    cxGridDBTableView4IMENDES_DTINCLUSAO: TcxGridDBColumn;
    cxGridDBTableView4IMENDES_DTDEVOLUCAO: TcxGridDBColumn;
    cxGridDBTableView4IMENDES_ID: TcxGridDBColumn;
    cxGridDBTableView4IMENDES_DESCRICAO: TcxGridDBColumn;
    cxGridDBTableView4IMENDES_BARRAS: TcxGridDBColumn;
    cxGridDBTableView4IMENDES_MOTIVODEVOLUCAO: TcxGridDBColumn;
    Memo3: TMemo;
    tsLogEnivo: TTabSheet;
    GroupBox1: TGroupBox;
    Memo4: TMemo;
    Memo1: TMemo;
    GroupBox2: TGroupBox;
    Memo5: TMemo;
    cxGridDBTableView2IMENDES_DESCRICAO: TcxGridDBColumn;
    cxGridDBTableView2IMENDES_DTULTCONS: TcxGridDBColumn;
    cxGridDBTableView2IMENDES_DTREV: TcxGridDBColumn;
    cxGridDBTableView2PRD_COD_BARRAS: TcxGridDBColumn;
    cxGridDBTableView2PRD_ID: TcxGridDBColumn;
    cxgrdbclmnProdutosConsultadosDBTableView1PRD_CODIGO_IMENDES: TcxGridDBColumn;
    btnSituacao: TcxButton;
    btnVisualizar: TcxButton;
    btnAssociar: TcxButton;
    btnSanear: TcxButton;
    btnConsultarIMendes: TcxButton;
    btnDevolvidos: TcxButton;
    Panel1: TPanel;
    lbl1: TLabel;
    Label2: TLabel;
    btnBuscarProduto: TcxButton;
    edtPesquisa: TcxTextEdit;
    cbbTipo: TJvComboBox;
    procedure btnSituacaoClick(Sender: TObject);
    procedure pgcRetornoChange(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnFecharClick(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnBuscarProdutoClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnAssociarClick(Sender: TObject);
    procedure cxgrdbclmnProdutosConsultadosDBTableView1PRD_NCM_NOVOCustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure cxgrdbclmnProdutosConsultadosDBTableView1PRDT_CEST_NOVOCustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure cxgrdbclmnProdutosConsultadosDBTableView1PRDT_PIS_CST_ENT_NOVOCustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure cxgrdbclmnProdutosConsultadosDBTableView1PRDT_PIS_CST_SAI_NOVOCustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure cxgrdbclmnProdutosConsultadosDBTableView1PRDT_PIS_ALIQ_SAI_NOVOCustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure cxgrdbclmnProdutosConsultadosDBTableView1PRDT_CONFINS_ALIQ_SAI_NOVOCustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure cxgrdbclmnProdutosConsultadosDBTableView1PRDT_PIS_ALIQ_ENT_NOVOCustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure cxgrdbclmnProdutosConsultadosDBTableView1PRDT_CONFINS_ALIQ_ENT_NOVOCustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure cxgrdbclmnProdutosConsultadosDBTableView1PRDT_PIS_NAT_NOVOCustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure cxgrdbclmnProdutosConsultadosDBTableView1PRDT_IPI_CST_NOVOCustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure cxgrdbclmnProdutosConsultadosDBTableView1PRDT_IPI_CST_ENT_NOVOCustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure cxgrdbclmnProdutosConsultadosDBTableView1PRDT_IPI_ALIQ_NOVOCustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure cxgrdbclmnProdutosConsultadosDBTableView1PRDT_IPI_ENQ_NOVOCustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure cxgrdbclmnProdutosConsultadosDBTableView1PRDT_ICMS_ORIGEM_NOVOCustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure cxgrdbclmnProdutosConsultadosDBTableView1PRDT_ICMS_CST_NOVOCustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure cxgrdbclmnProdutosConsultadosDBTableView1PRDT_ICMS_ALIQ_NOVOCustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure cxgrdbclmnProdutosConsultadosDBTableView1PRDT_ICMS_CSOSN_NOVOCustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure cxgrdbclmnProdutosConsultadosDBTableView1PRDT_DIF_ALIQ_NOVOCustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure cxgrdbclmnProdutosConsultadosDBTableView1PRDT_COD_BENEF_NOVOCustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure cxgrdbclmnProdutosConsultadosDBTableView1PRDT_ICMS_RED_BC_NOVOCustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure cxgrdbclmnProdutosConsultadosDBTableView1PRDT_FCP_ALIQ_NOVOCustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure cxgrdbclmnProdutosConsultadosDBTableView1PRDT_ICMS_ST_RED_BC_NOVOCustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure cxgrdbclmnProdutosConsultadosDBTableView1PRDT_ICMS_ST_ALIQ_NOVOCustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure cxgrdbclmnProdutosConsultadosDBTableView1PRDT_AMPARO_LEGAL_IMENDES_NOVOCustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure btnConsultarIMendesClick(Sender: TObject);
    procedure btnSanearClick(Sender: TObject);
    procedure btnDevolvidosClick(Sender: TObject);
  private
    { Private declarations }
    procedure AjustarControlesTela(pSituacao: string);
    procedure HistoricoAcesso();
    procedure ListarProdutos();
    procedure RetornarAlterados();
    //procedure RetornarPendentes();
    procedure MostrarJSON();
    function VisualizarDadosProduto(pAcaoMendes: string): integer;

  public
    { Public declarations }
  end;

var
  FrmManPainelIMendes: TFrmManPainelIMendes;
  pAberturaProduto: TParametro;

implementation

{$R *.dfm}

uses UDMBase, UClassIMendesApi, UDMProduto, UClassProduto,
  UManProduto, USplash, UFrmPesquisarProduto, UDMImendes;

procedure TFrmManPainelIMendes.AjustarControlesTela(pSituacao: string);
begin
  pnlDados.Enabled := True;
  pgcManutencao.ActivePage := tsDadosPrincipais;
  pnlDadosPrincipais.Enabled := True;

  btnAssociar.Visible := False;
  btnSituacao.Visible := False;
  btnDevolvidos.Visible := False;
  pgcRetorno.ActivePageIndex := 0;
end;

procedure TFrmManPainelIMendes.btnAssociarClick(Sender: TObject);
var
  pAbertura: TParametro;
begin
  inherited;
  if not(DMImendes.fdmtbRETORNO_PRODUTO.RecordCount > 0) then
    raise Exception.Create('Nenhum registro encontrado.');

  try
    TIMendesApi.AssociarProduto();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPainelIMendes.btnBuscarProdutoClick(Sender: TObject);
var
  i: Integer;
  vTipo: string;
begin
  inherited;

  case cbbTipo.ItemIndex of
    0: vTipo := '0';
  end;

  ConstruiSplash('Aguarde... Consultando produtos!', 'V', False);

  TIMendesApi.ConectarIMendesApi;

  DMBase.DTImendesApi.listaprodutos(edtPesquisa.Text, IntToStr(cbbTipo.ItemIndex));

  MostrarJSON;

  if (DMImendes.fdmtbRETORNO_PRODUTO.RecordCount > 0) then
  begin
    DMImendes.fdmtbRETORNO_PRODUTO.EmptyDataSet;
    DMImendes.fdmtbRETORNO_PRODUTO.Close;
    DMImendes.fdmtbRETORNO_PRODUTO.Open;
  end;

  try
    for I := 0 to Pred(DMBase.DTImendesApi.Retornaprodutos.Count) do
    begin
     DMImendes.fdmtbRETORNO_PRODUTO.Insert;
     DMImendes.fdmtbRETORNO_PRODUTOIMENDES_ID.AsString := DMBase.DTImendesApi.Retornaprodutos[i].id;
     DMImendes.fdmtbRETORNO_PRODUTOIMENDES_DESCRICAO.AsString := DMBase.DTImendesApi.Retornaprodutos[i].descricao;
     DMImendes.fdmtbRETORNO_PRODUTOIMENDES_BARRAS.AsString := DMBase.DTImendesApi.Retornaprodutos[i].ean;
     DMImendes.fdmtbRETORNO_PRODUTO.Post;
    end;
  finally
    DMImendes.fdmtbRETORNO_PRODUTO.Refresh;
    DMImendes.fdmtbRETORNO_PRODUTO.First;
    DestruirSplash();
  end;
end;

procedure TFrmManPainelIMendes.btnFecharClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TFrmManPainelIMendes.btnSanearClick(Sender: TObject);
var
  vParametroAbertura: TParametro;
  i: integer;
begin
  inherited;
  try
    if not(DMImendes.fdmtbLISTA_CONSULTA_IMENDES.RecordCount > 0) then
      raise Exception.Create('nenhum produto para sanear');
    TIMendesApi.SanearProdutos;
    MessageDlg('Produtos saneados com sucesso.', mtWarning, [mbOK], 0);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPainelIMendes.btnSituacaoClick(Sender: TObject);
begin
  inherited;
  TIMendesApi.ConectarIMendesApi;

  if (pgcRetorno.ActivePage = tsHistorico) then
    HistoricoAcesso
  else
  if (pgcRetorno.ActivePage = tsAlterados) then
    RetornarAlterados;

  MostrarJSON;
end;

procedure TFrmManPainelIMendes.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  pAberturaProduto.pInteger01 := DMImendes.fdmtbLISTA_CONSULTA_IMENDESPRD_ID.AsInteger;
  VisualizarDadosProduto('V');
end;

procedure TFrmManPainelIMendes.btnConsultarIMendesClick(Sender: TObject);
begin
  inherited;
  try
    if (pgcRetorno.ActivePage = tsListaProduto) then
    begin
      if not(DMImendes.fdmtbLISTA_CONSULTA_IMENDES.RecordCount > 0) then
      begin
        MessageDlg('Nenhum registro a ser consultado.', mtWarning, [mbOK], 0);
        exit;
      end;

      try
        cxgrdProdutosConsultadosDBTableView1.OptionsSelection.MultiSelect := True;
        cxgrdProdutosConsultadosDBTableView1.OptionsSelection.CheckBoxVisibility := [cbvDataRow, cbvGroupRow ,cbvColumnHeader];
        cxgrdProdutosConsultadosDBTableView1.Controller.SelectAll;

        TIMendesApi.ConsultarTributacaoLoteIMendes(cxgrdProdutosConsultadosDBTableView1);
      finally
        cxgrdProdutosConsultadosDBTableView1.OptionsSelection.MultiSelect := False;
        cxgrdProdutosConsultadosDBTableView1.OptionsSelection.CheckBoxVisibility := [];
      end;

      TIMendesApi.AtualizarDadosRetornoIMendes;
    end;

    if (pgcRetorno.ActivePage = tsAlterados) then
    begin
      if not(DMImendes.fdmtbRETORNO_ALTERADOS.RecordCount > 0) then
      begin
        MessageDlg('Nenhum registro a ser consultado.', mtWarning, [mbOK], 0);
        exit;
      end;
      TIMendesApi.ConsultarTributacaoLoteIMendes(cxGridDBTableView2);
      TIMendesApi.AtualizarDadosRetornoIMendes;
      //Jogo o foco na aba de produtos
      pgcRetorno.ActivePage := tsListaProduto;
      //habilito os botões necessários
      pgcRetornoChange(Self);
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPainelIMendes.btnDevolvidosClick(Sender: TObject);
var
  xLista:TStringList;
  vBarra: String;
  vProduto: TProduto;
  vProdutoBarras: TProdutoCodBarras;
  vCodProd: Integer;
begin
  vBarra := EmptyStr;

  if (DMImendes.fdmtbRETORNO_DEVOLVIDOS.RecordCount > 0) then
  begin
    if (Length(DMImendes.fdmtbRETORNO_DEVOLVIDOSIMENDES_BARRAS.AsString) > 14) then
      vCodProd := StrToIntDef(Copy(DMImendes.fdmtbRETORNO_DEVOLVIDOSIMENDES_BARRAS.AsString, 15, 20), 0)
    else
    if (ValidarGTIN(Copy(DMImendes.fdmtbRETORNO_DEVOLVIDOSIMENDES_BARRAS.AsString, 2, 13)) = EmptyStr) then
      vBarra := Copy(DMImendes.fdmtbRETORNO_DEVOLVIDOSIMENDES_BARRAS.AsString, 2, 13)
    else
      vCodProd := DMImendes.fdmtbRETORNO_DEVOLVIDOSIMENDES_BARRAS.AsInteger;

    if not(vBarra = EmptyStr) then
    begin
      //Procuro pelo código de barras que vem puro com 14 caracteres
      vProdutoBarras := UClassProduto.RetonarProdutoCodBarras(vBarra);

      if (vProdutoBarras.PrdcProduto > 0) then
        vProduto := UClassProduto.RetornarDadosProduto(vProdutoBarras.PrdcProduto);
    end
    else
      vProduto := UClassProduto.RetornarDadosProduto(vCodProd);

    if (vProduto.PrdID > 0) then
    begin
      pAberturaProduto.pInteger01 := vProduto.PrdID;

      if (VisualizarDadosProduto('A') > 0) then
      begin
//        TIMendesApi.AtualizarControleIMendesProduto(vProduto.PrdID,
//                                                    ParametroAbertura.pInteger01,
//                                                    DMProduto.fdtrnsProduto);
        TIMendesApi.AtualizarProdutoTabelaTemporaria(vProduto.PrdID);
        try
          xLista := TStringList.Create;
          xLista.Add(DMImendes.fdmtbRETORNO_DEVOLVIDOSIMENDES_ID.AsString);
          TIMendesApi.RemoveDevolvidos(xLista);
        finally
          xLista.Free;
          DMImendes.fdmtbRETORNO_DEVOLVIDOS.Delete;
          DMImendes.fdmtbRETORNO_DEVOLVIDOS.Refresh;

          MostrarJSON;
        end;
      end;
    end;
  end;
end;

procedure TFrmManPainelIMendes.cxgrdbclmnProdutosConsultadosDBTableView1PRDT_AMPARO_LEGAL_IMENDES_NOVOCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  ACanvas.Canvas.Font.Color := clBlack;
  ACanvas.Canvas.Font.Style := [fsBold];
  ACanvas.Canvas.Brush.Color := $009F9FFF;
end;

procedure TFrmManPainelIMendes.cxgrdbclmnProdutosConsultadosDBTableView1PRDT_CEST_NOVOCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  ACanvas.Canvas.Font.Color := clBlack;
  ACanvas.Canvas.Font.Style := [fsBold];
  ACanvas.Canvas.Brush.Color := $009F9FFF;
end;

procedure TFrmManPainelIMendes.cxgrdbclmnProdutosConsultadosDBTableView1PRDT_COD_BENEF_NOVOCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  ACanvas.Canvas.Font.Color := clBlack;
  ACanvas.Canvas.Font.Style := [fsBold];
  ACanvas.Canvas.Brush.Color := $009F9FFF;
end;

procedure TFrmManPainelIMendes.cxgrdbclmnProdutosConsultadosDBTableView1PRDT_CONFINS_ALIQ_ENT_NOVOCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  ACanvas.Canvas.Font.Color := clBlack;
  ACanvas.Canvas.Font.Style := [fsBold];
  ACanvas.Canvas.Brush.Color := $009F9FFF;
end;

procedure TFrmManPainelIMendes.cxgrdbclmnProdutosConsultadosDBTableView1PRDT_CONFINS_ALIQ_SAI_NOVOCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  ACanvas.Canvas.Font.Color := clBlack;
  ACanvas.Canvas.Font.Style := [fsBold];
  ACanvas.Canvas.Brush.Color := $009F9FFF;
end;

procedure TFrmManPainelIMendes.cxgrdbclmnProdutosConsultadosDBTableView1PRDT_DIF_ALIQ_NOVOCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  ACanvas.Canvas.Font.Color := clBlack;
  ACanvas.Canvas.Font.Style := [fsBold];
  ACanvas.Canvas.Brush.Color := $009F9FFF;
end;

procedure TFrmManPainelIMendes.cxgrdbclmnProdutosConsultadosDBTableView1PRDT_FCP_ALIQ_NOVOCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  ACanvas.Canvas.Font.Color := clBlack;
  ACanvas.Canvas.Font.Style := [fsBold];
  ACanvas.Canvas.Brush.Color := $009F9FFF;
end;

procedure TFrmManPainelIMendes.cxgrdbclmnProdutosConsultadosDBTableView1PRDT_ICMS_ALIQ_NOVOCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  ACanvas.Canvas.Font.Color := clBlack;
  ACanvas.Canvas.Font.Style := [fsBold];
  ACanvas.Canvas.Brush.Color := $009F9FFF;
end;

procedure TFrmManPainelIMendes.cxgrdbclmnProdutosConsultadosDBTableView1PRDT_ICMS_CSOSN_NOVOCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  ACanvas.Canvas.Font.Color := clBlack;
  ACanvas.Canvas.Font.Style := [fsBold];
  ACanvas.Canvas.Brush.Color := $009F9FFF;
end;

procedure TFrmManPainelIMendes.cxgrdbclmnProdutosConsultadosDBTableView1PRDT_ICMS_CST_NOVOCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  ACanvas.Canvas.Font.Color := clBlack;
  ACanvas.Canvas.Font.Style := [fsBold];
  ACanvas.Canvas.Brush.Color := $009F9FFF;
end;

procedure TFrmManPainelIMendes.cxgrdbclmnProdutosConsultadosDBTableView1PRDT_ICMS_ORIGEM_NOVOCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  ACanvas.Canvas.Font.Color := clBlack;
  ACanvas.Canvas.Font.Style := [fsBold];
  ACanvas.Canvas.Brush.Color := $009F9FFF;
end;

procedure TFrmManPainelIMendes.cxgrdbclmnProdutosConsultadosDBTableView1PRDT_ICMS_RED_BC_NOVOCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  ACanvas.Canvas.Font.Color := clBlack;
  ACanvas.Canvas.Font.Style := [fsBold];
  ACanvas.Canvas.Brush.Color := $009F9FFF;
end;

procedure TFrmManPainelIMendes.cxgrdbclmnProdutosConsultadosDBTableView1PRDT_ICMS_ST_ALIQ_NOVOCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  ACanvas.Canvas.Font.Color := clBlack;
  ACanvas.Canvas.Font.Style := [fsBold];
  ACanvas.Canvas.Brush.Color := $009F9FFF;
end;

procedure TFrmManPainelIMendes.cxgrdbclmnProdutosConsultadosDBTableView1PRDT_ICMS_ST_RED_BC_NOVOCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  ACanvas.Canvas.Font.Color := clBlack;
  ACanvas.Canvas.Font.Style := [fsBold];
  ACanvas.Canvas.Brush.Color := $009F9FFF;
end;

procedure TFrmManPainelIMendes.cxgrdbclmnProdutosConsultadosDBTableView1PRDT_IPI_ALIQ_NOVOCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  ACanvas.Canvas.Font.Color := clBlack;
  ACanvas.Canvas.Font.Style := [fsBold];
  ACanvas.Canvas.Brush.Color := $009F9FFF;
end;

procedure TFrmManPainelIMendes.cxgrdbclmnProdutosConsultadosDBTableView1PRDT_IPI_CST_ENT_NOVOCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  ACanvas.Canvas.Font.Color := clBlack;
  ACanvas.Canvas.Font.Style := [fsBold];
  ACanvas.Canvas.Brush.Color := $009F9FFF;
end;

procedure TFrmManPainelIMendes.cxgrdbclmnProdutosConsultadosDBTableView1PRDT_IPI_CST_NOVOCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  ACanvas.Canvas.Font.Color := clBlack;
  ACanvas.Canvas.Font.Style := [fsBold];
  ACanvas.Canvas.Brush.Color := $009F9FFF;
end;

procedure TFrmManPainelIMendes.cxgrdbclmnProdutosConsultadosDBTableView1PRDT_IPI_ENQ_NOVOCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  ACanvas.Canvas.Font.Color := clBlack;
  ACanvas.Canvas.Font.Style := [fsBold];
  ACanvas.Canvas.Brush.Color := $009F9FFF;
end;

procedure TFrmManPainelIMendes.cxgrdbclmnProdutosConsultadosDBTableView1PRDT_PIS_ALIQ_ENT_NOVOCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  ACanvas.Canvas.Font.Color := clBlack;
  ACanvas.Canvas.Font.Style := [fsBold];
  ACanvas.Canvas.Brush.Color := $009F9FFF;
end;

procedure TFrmManPainelIMendes.cxgrdbclmnProdutosConsultadosDBTableView1PRDT_PIS_ALIQ_SAI_NOVOCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  ACanvas.Canvas.Font.Color := clBlack;
  ACanvas.Canvas.Font.Style := [fsBold];
  ACanvas.Canvas.Brush.Color := $009F9FFF;
end;

procedure TFrmManPainelIMendes.cxgrdbclmnProdutosConsultadosDBTableView1PRDT_PIS_CST_ENT_NOVOCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  ACanvas.Canvas.Font.Color := clBlack;
  ACanvas.Canvas.Font.Style := [fsBold];
  ACanvas.Canvas.Brush.Color := $009F9FFF;
end;

procedure TFrmManPainelIMendes.cxgrdbclmnProdutosConsultadosDBTableView1PRDT_PIS_CST_SAI_NOVOCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  ACanvas.Canvas.Font.Color := clBlack;
  ACanvas.Canvas.Font.Style := [fsBold];
  ACanvas.Canvas.Brush.Color := $009F9FFF;
end;

procedure TFrmManPainelIMendes.cxgrdbclmnProdutosConsultadosDBTableView1PRDT_PIS_NAT_NOVOCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  ACanvas.Canvas.Font.Color := clBlack;
  ACanvas.Canvas.Font.Style := [fsBold];
  ACanvas.Canvas.Brush.Color := $009F9FFF;
end;

procedure TFrmManPainelIMendes.cxgrdbclmnProdutosConsultadosDBTableView1PRD_NCM_NOVOCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  ACanvas.Canvas.Font.Color := clBlack;
  ACanvas.Canvas.Font.Style := [fsBold];
  ACanvas.Canvas.Brush.Color := $009F9FFF;
end;

procedure TFrmManPainelIMendes.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  DMBase.DTImendesApi.RetornoTributos.Clear;
  DMImendes.fdmtbRETORNO_PRODUTO.EmptyDataSet;
  DMImendes.fdmtbRETORNO_PRODUTO.Close;
  DMImendes.fdmtbRETORNO_ALTERADOS.EmptyDataSet;
  DMImendes.fdmtbRETORNO_ALTERADOS.Close;
  DMImendes.fdmtbRETORNO_DEVOLVIDOS.EmptyDataSet;
  DMImendes.fdmtbRETORNO_DEVOLVIDOS.Close;
  DMImendes.fdmtbLISTA_CONSULTA_IMENDES.EmptyDataSet;
  DMImendes.fdmtbLISTA_CONSULTA_IMENDES.Open;
end;

procedure TFrmManPainelIMendes.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (pgcRetorno.ActivePage = tsListaProduto) then
  begin
    if ((key = VK_F4) and (btnVisualizar.Visible)) then
      btnVisualizar.Click;

    if ((key = VK_F7) and (btnConsultarIMendes.Visible)) then
      btnConsultarIMendes.Click;

    if ((key = VK_F8) and (btnSanear.Visible)) then
      btnSanear.Click;
  end
  else
  if (pgcRetorno.ActivePage = tsHistorico) then
  begin
    if ((key = VK_F4) and (btnSituacao.Visible)) then
      btnSituacao.Click;

    if ((key = VK_F10) and (btnDevolvidos.Visible)) then
      btnDevolvidos.Click;
  end
  else
  if (pgcRetorno.ActivePage = tsAlterados) then
  begin
    if ((key = VK_F4) and (btnSituacao.Visible)) then
      btnSituacao.Click;

    if ((key = VK_F7) and (btnConsultarIMendes.Visible)) then
      btnConsultarIMendes.Click;

    if ((key = VK_F8) and (btnSanear.Visible)) then
      btnSanear.Click;
  end
  else
  if (pgcRetorno.ActivePage = tsConsultarDescricao) then
  begin
    if ((key = VK_F4) and (btnBuscarProduto.Visible)) then
      btnBuscarProduto.Click;

    if ((key = VK_F6) and (btnAssociar.Visible)) then
      btnAssociar.Click;
  end;
end;

procedure TFrmManPainelIMendes.FormShow(Sender: TObject);
begin
  inherited;
  AjustarControlesTela('SHOW');

//  if (DMImendes.fdmtbLISTA_CONSULTA_IMENDES.RecordCount = 0) then
//  begin
//    TIMendesApi.ConsultarTributacaoLoteIMendes(cxgrdProdutosConsultadosDBTableView1);
//  end;
  DMImendes.fdmtbRETORNO_PRODUTO.Open;
  DMImendes.fdmtbRETORNO_ALTERADOS.Open;
  DMImendes.fdmtbRETORNO_DEVOLVIDOS.Open;
  if not(DMImendes.fdmtbLISTA_CONSULTA_IMENDES.Active) then
    DMImendes.fdmtbLISTA_CONSULTA_IMENDES.Open;

  DMImendes.fdmtbLISTA_CONSULTA_IMENDES.Refresh;
  DMImendes.fdmtbLISTA_CONSULTA_IMENDES.First;
  MostrarJSON;
  btnSanear.Enabled := True;
  Self.WindowState := wsMaximized;
end;

procedure TFrmManPainelIMendes.HistoricoAcesso;
var
  i: integer;
begin
  TIMendesApi.ConectarIMendesApi;
  DMBase.DTImendesApi.ConsultaHistoricodeAcessos;

  Memo2.Lines.Clear;
  for I := 0 to Pred(DMBase.DTImendesApi.RetornoConsulta.Count) do
  begin
     Memo2.Lines.Add('ProdutosPendentes_Interno: ' + DMBase.DTImendesApi.RetornoConsulta[i].ProdutosPendentes_Interno.ToString);
     Memo2.Lines.Add('ProdutosPendentes_EAN: ' + DMBase.DTImendesApi.RetornoConsulta[i].ProdutosPendentes_EAN.ToString);
     Memo2.Lines.Add('ProdutosPendentes_Devolvidos: ' + DMBase.DTImendesApi.RetornoConsulta[i].ProdutosPendentes_Devolvidos.ToString);
     Memo2.Lines.Add('Data Primeiro Consumo: ' + datetostr(DMBase.DTImendesApi.RetornoConsulta[i].ProdutosPendentes_DataInicio));
     Memo2.Lines.Add('Data Ultimo Consumo: ' + datetostr(DMBase.DTImendesApi.RetornoConsulta[i].ProdutosPendentes_DataUltConsumo));

     Memo2.Lines.Add('Requisicoes: ' + DMBase.DTImendesApi.RetornoConsulta[i].Requisicoes.ToString);
     Memo2.Lines.Add('Enviados: ' + DMBase.DTImendesApi.RetornoConsulta[i].Enviados.ToString);
     Memo2.Lines.Add('Retornados: ' + DMBase.DTImendesApi.RetornoConsulta[i].Retornados.ToString);
  end;

  try
    if (DMImendes.fdmtbRETORNO_DEVOLVIDOS.RecordCount > 0) then
    begin
      DMImendes.fdmtbRETORNO_DEVOLVIDOS.EmptyDataSet;
      DMImendes.fdmtbRETORNO_DEVOLVIDOS.Close;
      DMImendes.fdmtbRETORNO_DEVOLVIDOS.Open;
    end;

    for I := 0 to Pred(DMBase.DTImendesApi.retornoproddevolvido.Count) do
    begin
      DMImendes.fdmtbRETORNO_DEVOLVIDOS.Insert;
      DMImendes.fdmtbRETORNO_DEVOLVIDOSIMENDES_ID.AsString := DMBase.DTImendesApi.retornoproddevolvido[i].Dev_ID;
      DMImendes.fdmtbRETORNO_DEVOLVIDOSIMENDES_BARRAS.AsString := DMBase.DTImendesApi.retornoproddevolvido[i].Dev_Codigo;
      DMImendes.fdmtbRETORNO_DEVOLVIDOSIMENDES_DESCRICAO.AsString := DMBase.DTImendesApi.retornoproddevolvido[i].Dev_Descricao;
      DMImendes.fdmtbRETORNO_DEVOLVIDOSIMENDES_MOTIVODEVOLUCAO.AsString := DMBase.DTImendesApi.retornoproddevolvido[i].Dev_motivo;
      DMImendes.fdmtbRETORNO_DEVOLVIDOSIMENDES_DTINCLUSAO.AsDateTime := DMBase.DTImendesApi.retornoproddevolvido[i].Dev_dtinclusao;
      DMImendes.fdmtbRETORNO_DEVOLVIDOSIMENDES_DTDEVOLUCAO.AsDateTime := DMBase.DTImendesApi.retornoproddevolvido[i].Dev_dtdevolucao;
      DMImendes.fdmtbRETORNO_DEVOLVIDOS.Post;
    end;
  finally
    DMImendes.fdmtbRETORNO_DEVOLVIDOS.Refresh;
    DMImendes.fdmtbRETORNO_DEVOLVIDOS.First;
    DestruirSplash();
  end;
end;

procedure TFrmManPainelIMendes.ListarProdutos;
begin
end;

procedure TFrmManPainelIMendes.MostrarJSON();
var
  JSONObj: TJSONObject;
  Formatado: string;
begin
  Memo1.Lines.Clear;
  try
    // Converte a string para um objeto JSON
    JSONObj := TJSONObject.ParseJSONValue(DMBase.DTImendesApi.Retorno.MensagemComp) as TJSONObject;
    if Assigned(JSONObj) then
    begin
      // Formata o JSON com indentação
      Formatado := JSONObj.Format(2); // 2 espaços de indentação

      Memo1.Lines.Text := 'Status: ' + DMBase.DTImendesApi.Retorno.StatusCodeComp.ToString +
                          sLineBreak +
                          'Body: ' + Formatado;

    end
    else
      Memo1.Lines.Add('Erro ao formatar o JSON.');
  except
    on E: Exception do
      Memo1.Lines.Add('Erro ao interpretar o JSON: ' + E.Message);
  end;

  Memo5.Lines.Clear;
  try
    // Converte a string para um objeto JSON
    JSONObj := TJSONObject.ParseJSONValue(DMBase.DTImendesApi.Retorno.RetornoComp) as TJSONObject;
    if Assigned(JSONObj) then
    begin
      // Formata o JSON com indentação
      Formatado := JSONObj.Format(2); // 2 espaços de indentação

      Memo5.Lines.Text := 'Status: ' + DMBase.DTImendesApi.Retorno.StatusCodeComp.ToString +
                          sLineBreak +
                          'Body: ' + Formatado;
    end
    else
      Memo5.Lines.Add('Erro ao formatar o JSON.');
  except
    on E: Exception do
      Memo5.Lines.Add('Erro ao interpretar o JSON: ' + E.Message);
  end;
end;

procedure TFrmManPainelIMendes.pgcRetornoChange(Sender: TObject);
begin
  inherited;
  btnVisualizar.Visible := False;
  btnAssociar.Visible := False;
  btnSanear.Visible := False;
  btnConsultarIMendes.Visible := False;
  btnSituacao.Visible := False;
  btnDevolvidos.Visible := False;

  if (pgcRetorno.ActivePage = tsHistorico) then
  begin
    btnDevolvidos.Visible := True;
    btnSituacao.Visible := True;
  end
  else
  if (pgcRetorno.ActivePage = tsListaProduto) then
  begin
    btnConsultarIMendes.Visible := True;
    btnSanear.Visible := True;
    btnVisualizar.Visible := True;
    ListarProdutos;
  end
  else
  if (pgcRetorno.ActivePage = tsConsultarDescricao) then
    btnAssociar.Visible := True
  else
  if (pgcRetorno.ActivePage = tsAlterados) then
  begin
    btnSanear.Visible := True;
    btnConsultarIMendes.Visible := True;
    btnSituacao.Visible := True;
  end;
end;

procedure TFrmManPainelIMendes.RetornarAlterados;
var
  i: integer;
  vProduto: TProduto;
  vProdutoBarras: TProdutoCodBarras;
begin
  ConstruiSplash('Aguarde... Consultando produtos alterados!', 'V', False);
  try
    TIMendesApi.ConectarIMendesApi;

    DMBase.DTImendesApi.ConsultaHistoricodeAcessos;

    Memo3.Lines.Clear;
    for I := 0 to Pred(DMBase.DTImendesApi.RetornoConsulta.Count) do
    begin
       Memo3.Lines.Add('ProdutosPendentes_Interno: ' + DMBase.DTImendesApi.RetornoConsulta[i].ProdutosPendentes_Interno.ToString);
       Memo3.Lines.Add('ProdutosPendentes_EAN: ' + DMBase.DTImendesApi.RetornoConsulta[i].ProdutosPendentes_EAN.ToString);
       Memo3.Lines.Add('ProdutosPendentes_Devolvidos: ' + DMBase.DTImendesApi.RetornoConsulta[i].ProdutosPendentes_Devolvidos.ToString);
       Memo3.Lines.Add('Data Primeiro Consumo: ' + datetostr(DMBase.DTImendesApi.RetornoConsulta[i].ProdutosPendentes_DataInicio));
       Memo3.Lines.Add('Data Ultimo Consumo: ' + datetostr(DMBase.DTImendesApi.RetornoConsulta[i].ProdutosPendentes_DataUltConsumo));

       Memo3.Lines.Add('Requisicoes: ' + DMBase.DTImendesApi.RetornoConsulta[i].Requisicoes.ToString);
       Memo3.Lines.Add('Enviados: ' + DMBase.DTImendesApi.RetornoConsulta[i].Enviados.ToString);
       Memo3.Lines.Add('Retornados: ' + DMBase.DTImendesApi.RetornoConsulta[i].Retornados.ToString);
    end;

    DMBase.DTImendesApi.AlteraDados;

    if (DMImendes.fdmtbRETORNO_ALTERADOS.RecordCount > 0) then
    begin
      DMImendes.fdmtbRETORNO_ALTERADOS.EmptyDataSet;
      DMImendes.fdmtbRETORNO_ALTERADOS.Close;
      DMImendes.fdmtbRETORNO_ALTERADOS.Open;
    end;

    //Atualizo a última consulta dos alterados na plataforma
    TIMendesApi.AtualizarUltimaConsultaRetornoAlterados;

    for I := 0 to Pred(DMBase.DTImendesApi.RetornaAlterados.Count) do
    begin

      //Procuro pelo código do produto
      vProduto := UClassProduto.RetornarDadosProduto(StrToIntDef(DMBase.DTImendesApi.RetornaAlterados[i].Codigo, 0));

      if (vProduto.PrdID = 0) then
      begin

        //Procuro pelo código de barras que vem puro com 14 caracteres
        vProdutoBarras := UClassProduto.RetonarProdutoCodBarras(DMBase.DTImendesApi.RetornaAlterados[i].Codigo);

        if (vProdutoBarras.PrdcProduto = 0) then
        begin

          vProdutoBarras := UClassProduto.RetonarProdutoCodBarras(DMBase.DTImendesApi.RetornaAlterados[i].Codigo);

          if (vProdutoBarras.PrdcProduto = 0) then
            vProduto := UClassProduto.RetornarDadosProduto(vProdutoBarras.PrdcProduto);

        end;

        //Procuro pelo código de barras que vem puro com 14 caracteres
        vProduto := UClassProduto.RetornarDadosProduto(vProdutoBarras.PrdcProduto);
      end;

      if (vProduto.PrdID > 0) then
      begin
        DMImendes.fdmtbRETORNO_ALTERADOS.Insert;
        DMImendes.fdmtbRETORNO_ALTERADOSPRD_ID.AsString := IntToStr(vProduto.PrdID);
        DMImendes.fdmtbRETORNO_ALTERADOSPRD_DESCRICAO.AsString := vProduto.PrdDescricao;
        DMImendes.fdmtbRETORNO_ALTERADOSPRD_COD_BARRAS.AsString := DMBase.DTImendesApi.RetornaAlterados[i].Codigo;
        DMImendes.fdmtbRETORNO_ALTERADOSIMENDES_DTULTCONS.AsDateTime := DMBase.DTImendesApi.RetornaAlterados[i].dtultcons;
        DMImendes.fdmtbRETORNO_ALTERADOSIMENDES_DTREV.AsDateTime := DMBase.DTImendesApi.RetornaAlterados[i].dtrev;
        DMImendes.fdmtbRETORNO_ALTERADOS.Post;
      end;
    end;
  finally
    DMImendes.fdmtbRETORNO_ALTERADOS.Refresh;
    DMImendes.fdmtbRETORNO_ALTERADOS.First;
    if (DMImendes.fdmtbRETORNO_ALTERADOS.RecordCount > 0) then
      cxGridDBTableView2.Controller.SelectAll;
    DestruirSplash();
  end;
end;

function TFrmManPainelIMendes.VisualizarDadosProduto(pAcaoMendes: string): integer;
var vId: Integer;
begin
  Result := 0;
  vId := UClassProduto.AbrirManutencaoProduto(Nil, pAcaoMendes, pAberturaProduto);
  if (vId > 0) then
  begin
    TIMendesApi.AtualizarProdutoTabelaTemporaria(vId);
    Result := vId;
  end;
end;

end.
