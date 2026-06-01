unit UManPainelIMendesNovo;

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
  System.JSON, UClassGlobal, ACBrValidador, cxGroupBox,
  cxRadioGroup, dxSkinWXI, IniFiles, cxCheckGroup, dxUIAClasses,
  Vcl.Buttons, cxButtonEdit, System.Actions, Vcl.ActnList;

type
  TFrmManPainelIMendesNovo = class(TFrmManPadrao)
    pgcRetorno: TPageControl;
    tsHistorico: TTabSheet;
    tsListaProduto: TTabSheet;
    Memo2: TMemo;
    tsAlterados: TTabSheet;
    cxGrid2: TcxGrid;
    cxGridDBTableView2: TcxGridDBTableView;
    cxGridLevel2: TcxGridLevel;
    cxGrid4: TcxGrid;
    cxGridDBTableView4: TcxGridDBTableView;
    cxGridLevel4: TcxGridLevel;
    cxGridDBTableView4IMENDES_DTINCLUSAO: TcxGridDBColumn;
    cxGridDBTableView4IMENDES_DTDEVOLUCAO: TcxGridDBColumn;
    cxGridDBTableView4IMENDES_ID: TcxGridDBColumn;
    cxGridDBTableView4IMENDES_DESCRICAO: TcxGridDBColumn;
    cxGridDBTableView4IMENDES_BARRAS: TcxGridDBColumn;
    cxGridDBTableView4IMENDES_MOTIVODEVOLUCAO: TcxGridDBColumn;
    tsLogEnivo: TTabSheet;
    //GroupBox1: TGroupBox;
    Memo4: TMemo;
    Memo1: TMemo;
    GroupBox2: TGroupBox;
    Memo5: TMemo;
    cxGridDBTableView2IMENDES_DESCRICAO: TcxGridDBColumn;
    cxGridDBTableView2IMENDES_DTULTCONS: TcxGridDBColumn;
    cxGridDBTableView2IMENDES_DTREV: TcxGridDBColumn;
    cxGridDBTableView2PRD_COD_BARRAS: TcxGridDBColumn;
    cxGridDBTableView2PRD_ID: TcxGridDBColumn;
    tmrFechar: TTimer;
    tmrPesquisa: TTimer;
    pnlPesquisa: TPanel;
    Label1: TLabel;
    edtPesquisaConsultados: TcxTextEdit;
    cxGridDBTableView2PRD_CODIGO_IMENDES: TcxGridDBColumn;
    cxGridDBTableView2PRD_REFEICAO: TcxGridDBColumn;
    tmrSanear: TTimer;
    grpMarcar: TGroupBox;
    btn2: TcxButton;
    cxButton1: TcxButton;
    Panel2: TPanel;
    GroupBox3: TGroupBox;
    cxButton2: TcxButton;
    cxButton3: TcxButton;
    btnSelecionar: TcxButton;
    btnSituacao: TcxButton;
    btnVisualizar: TcxButton;
    btnAssociar: TcxButton;
    btnConsultarIMendes: TcxButton;
    btnSanear: TcxButton;
    btnDevolvidos: TcxButton;
    btnResetar: TcxButton;
    tmrAbrir: TTimer;
    Memo3: TMemo;
    actlstProduto: TActionList;
    actPesquisarProduto: TAction;
    tmrConsultaAssociado: TTimer;
    cxgrdProdutosConsultados: TcxGrid;
    cxgrdProdutosConsultadosDBTableView1: TcxGridDBTableView;
    cxgrdProdutosConsultadosDBTableView1PRD_STATUS_CONSULTA_IMENDES: TcxGridDBColumn;
    cxgrdProdutosConsultadosDBTableView1PRD_DT_CONSULTA_IMENDES: TcxGridDBColumn;
    cxgrdProdutosConsultadosDBTableView1PRD_HR_CONSULTA_IMENDES: TcxGridDBColumn;
    cxgrdProdutosConsultadosDBTableView1PRD_DT_SANEAMENTO: TcxGridDBColumn;
    cxgrdProdutosConsultadosDBTableView1PRD_STATUS: TcxGridDBColumn;
    cxgrdProdutosConsultadosDBTableView1PRD_ID: TcxGridDBColumn;
    cxgrdProdutosConsultadosDBTableView1PRD_CODIGO: TcxGridDBColumn;
    cxgrdProdutosConsultadosDBTableView1PRD_CODIGO_IMENDES: TcxGridDBColumn;
    cxgrdProdutosConsultadosDBTableView1PRD_COD_BARRAS: TcxGridDBColumn;
    cxgrdProdutosConsultadosDBTableView1PRD_DESCRICAO: TcxGridDBColumn;
    cxgrdProdutosConsultadosDBTableView1PRD_UN_VENDA: TcxGridDBColumn;
    cxgrdProdutosConsultadosDBTableView1PGRU_DESCRICAO: TcxGridDBColumn;
    cxgrdProdutosConsultadosDBTableView1PSGR_DESCRICAO: TcxGridDBColumn;
    cxgrdProdutosConsultadosDBTableView1PMAR_DESCRICAO: TcxGridDBColumn;
    cxgrdProdutosConsultadosDBTableView1SET_DESCRICAO: TcxGridDBColumn;
    cxgrdProdutosConsultadosDBTableView1PRD_NCM: TcxGridDBColumn;
    cxgrdProdutosConsultadosDBTableView1PRD_NCM_NOVO: TcxGridDBColumn;
    cxgrdProdutosConsultadosDBTableView1PRDT_CEST: TcxGridDBColumn;
    cxgrdProdutosConsultadosDBTableView1PRDT_CEST_NOVO: TcxGridDBColumn;
    cxgrdProdutosConsultadosDBTableView1RTB_CLASS_TRIB: TcxGridDBColumn;
    cxgrdProdutosConsultadosDBTableView1RTB_CLASS_TRIB_NOVO: TcxGridDBColumn;
    cxgrdProdutosConsultadosDBTableView1PRDT_REGRA_TRIBUTARIA: TcxGridDBColumn;
    cxgrdProdutosConsultadosDBTableView1RTB_DESCRICAO: TcxGridDBColumn;
    cxgrdProdutosConsultadosDBTableView1PRDT_REGRA_TRIBUTARIA_NOVO: TcxGridDBColumn;
    cxgrdProdutosConsultadosDBTableView1RTB_DESCRICAO_NOVO: TcxGridDBColumn;
    cxgrdProdutosConsultadosDBTableView1PRDT_ICMS_ORIGEM: TcxGridDBColumn;
    cxgrdProdutosConsultadosDBTableView1PRDT_ICMS_ORIGEM_NOVO: TcxGridDBColumn;
    cxgrdProdutosConsultadosDBTableView1PRDT_ICMS_CST: TcxGridDBColumn;
    cxgrdProdutosConsultadosDBTableView1PRDT_ICMS_CST_NOVO: TcxGridDBColumn;
    cxgrdProdutosConsultadosDBTableView1PRDT_ICMS_ALIQ: TcxGridDBColumn;
    cxgrdProdutosConsultadosDBTableView1PRDT_ICMS_ALIQ_NOVO: TcxGridDBColumn;
    cxgrdProdutosConsultadosDBTableView1PRDT_ICMS_CSOSN: TcxGridDBColumn;
    cxgrdProdutosConsultadosDBTableView1PRDT_ICMS_CSOSN_NOVO: TcxGridDBColumn;
    cxgrdProdutosConsultadosDBTableView1PRDT_PIS_CST_ENT: TcxGridDBColumn;
    cxgrdProdutosConsultadosDBTableView1PRDT_PIS_CST_ENT_NOVO: TcxGridDBColumn;
    cxgrdProdutosConsultadosDBTableView1PRDT_PIS_CST_SAI: TcxGridDBColumn;
    cxgrdProdutosConsultadosDBTableView1PRDT_PIS_CST_SAI_NOVO: TcxGridDBColumn;
    cxgrdProdutosConsultadosDBTableView1PRDT_PIS_ALIQ_SAI: TcxGridDBColumn;
    cxgrdProdutosConsultadosDBTableView1PRDT_PIS_ALIQ_SAI_NOVO: TcxGridDBColumn;
    cxgrdProdutosConsultadosDBTableView1PRDT_CONFINS_ALIQ_SAI: TcxGridDBColumn;
    cxgrdProdutosConsultadosDBTableView1PRDT_CONFINS_ALIQ_SAI_NOVO: TcxGridDBColumn;
    cxgrdProdutosConsultadosDBTableView1PRDT_PIS_ALIQ_ENT: TcxGridDBColumn;
    cxgrdProdutosConsultadosDBTableView1PRDT_PIS_ALIQ_ENT_NOVO: TcxGridDBColumn;
    cxgrdProdutosConsultadosDBTableView1PRDT_CONFINS_ALIQ_ENT: TcxGridDBColumn;
    cxgrdProdutosConsultadosDBTableView1PRDT_CONFINS_ALIQ_ENT_NOVO: TcxGridDBColumn;
    cxgrdProdutosConsultadosDBTableView1PRDT_PIS_NAT: TcxGridDBColumn;
    cxgrdProdutosConsultadosDBTableView1PRDT_PIS_NAT_NOVO: TcxGridDBColumn;
    cxgrdProdutosConsultadosDBTableView1PRDT_IPI_CST: TcxGridDBColumn;
    cxgrdProdutosConsultadosDBTableView1PRDT_IPI_CST_NOVO: TcxGridDBColumn;
    cxgrdProdutosConsultadosDBTableView1PRDT_IPI_CST_ENT: TcxGridDBColumn;
    cxgrdProdutosConsultadosDBTableView1PRDT_IPI_CST_ENT_NOVO: TcxGridDBColumn;
    cxgrdProdutosConsultadosDBTableView1PRDT_IPI_ALIQ: TcxGridDBColumn;
    cxgrdProdutosConsultadosDBTableView1PRDT_IPI_ALIQ_NOVO: TcxGridDBColumn;
    cxgrdProdutosConsultadosDBTableView1PRDT_IPI_ENQ: TcxGridDBColumn;
    cxgrdProdutosConsultadosDBTableView1PRDT_IPI_ENQ_NOVO: TcxGridDBColumn;
    cxgrdProdutosConsultadosDBTableView1PRDT_DIF_ALIQ: TcxGridDBColumn;
    cxgrdProdutosConsultadosDBTableView1PRDT_DIF_ALIQ_NOVO: TcxGridDBColumn;
    cxgrdProdutosConsultadosDBTableView1PRDT_COD_BENEF: TcxGridDBColumn;
    cxgrdProdutosConsultadosDBTableView1PRDT_COD_BENEF_NOVO: TcxGridDBColumn;
    cxgrdProdutosConsultadosDBTableView1PRDT_ICMS_RED_BC: TcxGridDBColumn;
    cxgrdProdutosConsultadosDBTableView1PRDT_ICMS_RED_BC_NOVO: TcxGridDBColumn;
    cxgrdProdutosConsultadosDBTableView1PRDT_FCP_ALIQ: TcxGridDBColumn;
    cxgrdProdutosConsultadosDBTableView1PRDT_FCP_ALIQ_NOVO: TcxGridDBColumn;
    cxgrdProdutosConsultadosDBTableView1PRDT_ICMS_ST_RED_BC: TcxGridDBColumn;
    cxgrdProdutosConsultadosDBTableView1PRDT_ICMS_ST_RED_BC_NOVO: TcxGridDBColumn;
    cxgrdProdutosConsultadosDBTableView1PRDT_ICMS_ST_ALIQ: TcxGridDBColumn;
    cxgrdProdutosConsultadosDBTableView1PRDT_ICMS_ST_ALIQ_NOVO: TcxGridDBColumn;
    cxgrdProdutosConsultadosDBTableView1PRDT_AMPARO_LEGAL_IMENDES: TcxGridDBColumn;
    cxgrdProdutosConsultadosDBTableView1PRDT_AMPARO_LEGAL_IMENDES_NOVO: TcxGridDBColumn;
    cxgrdProdutosConsultadosDBTableView1NCM_STATUS: TcxGridDBColumn;
    cxgrdProdutosConsultadosDBTableView1PRD_TIPO_PRODUTO: TcxGridDBColumn;
    cxgrdProdutosConsultadosDBTableView1PRD_REFEICAO: TcxGridDBColumn;
    cxgrdProdutosConsultadosLevel1: TcxGridLevel;
    //cxGroupBox1: TcxGroupBox;
    //chkSanearConsultar: TCheckBox;
    procedure btnSituacaoClick(Sender: TObject);
    procedure pgcRetornoChange(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnAssociarClick(Sender: TObject);
    procedure cxgrdProdutosConsultadosDBTableView1PRD_NCM_NOVOCustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure cxgrdProdutosConsultadosDBTableView1PRDT_CEST_NOVOCustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure cxgrdProdutosConsultadosDBTableView1PRDT_PIS_CST_ENT_NOVOCustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure cxgrdProdutosConsultadosDBTableView1PRDT_PIS_CST_SAI_NOVOCustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure cxgrdProdutosConsultadosDBTableView1PRDT_PIS_ALIQ_SAI_NOVOCustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure cxgrdProdutosConsultadosDBTableView1PRDT_CONFINS_ALIQ_SAI_NOVOCustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure cxgrdProdutosConsultadosDBTableView1PRDT_PIS_ALIQ_ENT_NOVOCustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure cxgrdProdutosConsultadosDBTableView1PRDT_CONFINS_ALIQ_ENT_NOVOCustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure cxgrdProdutosConsultadosDBTableView1PRDT_PIS_NAT_NOVOCustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure cxgrdProdutosConsultadosDBTableView1PRDT_IPI_CST_NOVOCustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure cxgrdProdutosConsultadosDBTableView1PRDT_IPI_CST_ENT_NOVOCustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure cxgrdProdutosConsultadosDBTableView1PRDT_IPI_ALIQ_NOVOCustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure cxgrdProdutosConsultadosDBTableView1PRDT_IPI_ENQ_NOVOCustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure cxgrdProdutosConsultadosDBTableView1PRDT_ICMS_ORIGEM_NOVOCustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure cxgrdProdutosConsultadosDBTableView1PRDT_ICMS_CST_NOVOCustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure cxgrdProdutosConsultadosDBTableView1PRDT_ICMS_ALIQ_NOVOCustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure cxgrdProdutosConsultadosDBTableView1PRDT_ICMS_CSOSN_NOVOCustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure cxgrdProdutosConsultadosDBTableView1PRDT_DIF_ALIQ_NOVOCustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure cxgrdProdutosConsultadosDBTableView1PRDT_COD_BENEF_NOVOCustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure cxgrdProdutosConsultadosDBTableView1PRDT_ICMS_RED_BC_NOVOCustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure cxgrdProdutosConsultadosDBTableView1PRDT_FCP_ALIQ_NOVOCustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure cxgrdProdutosConsultadosDBTableView1PRDT_ICMS_ST_RED_BC_NOVOCustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure cxgrdProdutosConsultadosDBTableView1PRDT_ICMS_ST_ALIQ_NOVOCustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure cxgrdProdutosConsultadosDBTableView1PRDT_AMPARO_LEGAL_IMENDES_NOVOCustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure btnConsultarIMendesClick(Sender: TObject);
    procedure btnSanearClick(Sender: TObject);
    procedure btnDevolvidosClick(Sender: TObject);
    procedure tmrFecharTimer(Sender: TObject);
    procedure cxgrdProdutosConsultadosDBTableView1RTB_CLASS_TRIB_NOVOCustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure cxgrdProdutosConsultadosDBTableView1PRDT_REGRA_TRIBUTARIA_NOVOCustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure btnSelecionarClick(Sender: TObject);
    procedure btnResetarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure cxTextEdit1PropertiesChange(Sender: TObject);
    procedure tmrPesquisaTimer(Sender: TObject);
    procedure tmrSanearTimer(Sender: TObject);
    procedure cxButton1Click(Sender: TObject);
    procedure btn2Click(Sender: TObject);
    procedure cxButton2Click(Sender: TObject);
    procedure cxButton3Click(Sender: TObject);
    procedure tmrAbrirTimer(Sender: TObject);
    procedure actPesquisarProdutoExecute(Sender: TObject);
    procedure tmrConsultaAssociadoTimer(Sender: TObject);
  private
    { Private declarations }
    procedure AjustarControlesTela(pSituacao: string);
    procedure HistoricoAcesso();
    procedure RetornarAlterados();
    procedure MostrarJSON();
    function VisualizarDadosProduto(pAcaoMendes: string): integer;
    procedure SelecionarProdutos;

    procedure GravarConfiguracao;
    procedure LerConfiguracao;
  public
    { Public declarations }
  end;

var
  FrmManPainelIMendesNovo: TFrmManPainelIMendesNovo;
  pAberturaProduto: TParametro;
  vTempo: Integer;
  vCaminhoIni: string;

implementation

{$R *.dfm}

uses UDMBase, UClassIMendesApiNovo, UClassProduto,
  UFrmPesquisarProduto, UManProduto, USplash, UDMImendesNovo, UDMProduto,
  UManiMendesSelItens, UManPesquisaIMendesNovo;

procedure TFrmManPainelIMendesNovo.actPesquisarProdutoExecute(Sender: TObject);
var
  pAberturaPesquisa: TParametro;
  registro: TBookmark;
begin
  inherited;
  FrmManPesquisaIMendesNovo := TFrmManPesquisaIMendesNovo.Create(Self, 'A', pAberturaPesquisa);
  try
    if (FrmManPesquisaIMendesNovo.ShowModal = mrOk) then
    begin
      registro := DMImendesNovo.fdqryLISTA_CONSULTA_IMENDES.GetBookmark;
      try
        TIMendesApiNovo.AbrirListaTemporaria;
        tmrConsultaAssociado.Enabled := True;
      finally
        if (registro <> nil) and (DMImendesNovo.fdqryLISTA_CONSULTA_IMENDES.RecordCount > 0) then
        begin
          DMImendesNovo.fdqryLISTA_CONSULTA_IMENDES.GotoBookmark(registro);
          DMImendesNovo.fdqryLISTA_CONSULTA_IMENDES.FreeBookmark(registro);
        end;
        DMImendesNovo.fdqryLISTA_CONSULTA_IMENDES.EnableControls;
      end;
    end;
  finally
    FrmManPesquisaIMendesNovo.Release;
  end;
end;

procedure TFrmManPainelIMendesNovo.AjustarControlesTela(pSituacao: string);
begin
  pnlDados.Enabled := True;
  pgcManutencao.ActivePage := tsDadosPrincipais;
  pnlDadosPrincipais.Enabled := True;

  btnAssociar.Visible := False;
  btnSituacao.Visible := False;
  btnDevolvidos.Visible := False;
  pgcRetorno.ActivePageIndex := 0;

  if (ParametroAbertura.pString01 = 'ABERTURA')  then
  begin
    pgcRetorno.ActivePage := tsAlterados;
    pgcRetornoChange(Self);
    btnSituacaoClick(Self);
    tmrFechar.Enabled := True;
  end;
end;

procedure TFrmManPainelIMendesNovo.btn2Click(Sender: TObject);
begin
  inherited;
  cxgrdProdutosConsultadosDBTableView1.Controller.SelectAll;
end;

procedure TFrmManPainelIMendesNovo.btnAssociarClick(Sender: TObject);
var
  pAbertura: TParametro;
begin
  inherited;
  if not(DMImendesNovo.fdmtbRETORNO_PRODUTO.RecordCount > 0) then
    raise Exception.Create('Nenhum registro encontrado.');

  try
    TIMendesApiNovo.AssociarProduto();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPainelIMendesNovo.btnSanearClick(Sender: TObject);
var
  vParametroAbertura: TParametro;
  i: integer;
begin
  inherited;
  try
    if not(cxgrdProdutosConsultadosDBTableView1.Controller.SelectedRecordCount > 0) then
      raise Exception.Create('Nenhum produto selecionado para sanear');

    try
      TIMendesApiNovo.SanearProdutos(cxgrdProdutosConsultadosDBTableView1);
    finally
      cxgrdProdutosConsultadosDBTableView1.Controller.ClearSelection;
    end;

  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPainelIMendesNovo.btnSelecionarClick(Sender: TObject);
begin
  inherited;
  SelecionarProdutos;
end;

procedure TFrmManPainelIMendesNovo.btnSituacaoClick(Sender: TObject);
begin
  inherited;
  TIMendesApiNovo.ConectarIMendesApi;

  if (pgcRetorno.ActivePage = tsHistorico) then
    HistoricoAcesso
  else
  if (pgcRetorno.ActivePage = tsAlterados) then
    RetornarAlterados;

  MostrarJSON;
end;

procedure TFrmManPainelIMendesNovo.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  pAberturaProduto.pInteger01 := DMImendesNovo.fdqryLISTA_CONSULTA_IMENDESPRD_ID.AsInteger;
  VisualizarDadosProduto('V');
end;

procedure TFrmManPainelIMendesNovo.btnResetarClick(Sender: TObject);
begin
  inherited;
  if (MessageDlg('Deseja realmente resetar os produtos da Zyon Sync?', mtInformation, mbYesNo, 0) = mrYes) then
  begin
    try
      ConstruiSplash('Resetando tabela de consulta Zyon Sync.', 'V', False);
      TIMendesApiNovo.ExcluirDadosDaConsulta;
      DMImendesNovo.fdqryLISTA_CONSULTA_IMENDES.Refresh
    finally
      DestruirSplash;
    end;
  end;
end;

procedure TFrmManPainelIMendesNovo.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TFrmManPainelIMendesNovo.btnConsultarIMendesClick(Sender: TObject);
begin
  inherited;
  try
    if (pgcRetorno.ActivePage = tsListaProduto) then
    begin
      if not(cxgrdProdutosConsultadosDBTableView1.Controller.SelectedRecordCount > 0) then
      begin
        MessageDlg('Nenhum registro a ser consultado.', mtWarning, [mbOK], 0);
        exit;
      end;

      try
        TIMendesApiNovo.ConsultarTributacaoLoteIMendes(cxgrdProdutosConsultadosDBTableView1);
        TIMendesApiNovo.AbrirListaTemporaria;
      finally
        cxgrdProdutosConsultadosDBTableView1.Controller.ClearSelection;
      end;
    end;

    if (pgcRetorno.ActivePage = tsAlterados) then
    begin
      if not(DMImendesNovo.fdmtbRETORNO_ALTERADOS.RecordCount > 0) then
      begin
        MessageDlg('Nenhum registro a ser consultado.', mtWarning, [mbOK], 0);
        exit;
      end;
      TIMendesApiNovo.ConsultarTributacaoLoteIMendes(cxGridDBTableView2);
      TIMendesApiNovo.AtualizarDadosRetornoIMendes;
      //Jogo o foco na aba de produtos
      pgcRetorno.ActivePage := tsListaProduto;
      //habilito os botões necessários
      pgcRetornoChange(Self);
    end;

    TIMendesApiNovo.FecharProgresso;
  except
    on E : Exception do
    begin
      TIMendesApiNovo.FecharProgresso;
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPainelIMendesNovo.btnDevolvidosClick(Sender: TObject);
var
  xLista:TStringList;
  vBarra: String;
  vProduto: TProduto;
  vProdutoBarras: TProdutoCodBarras;
  vCodProd: Integer;
begin
  vBarra := EmptyStr;

  if (DMImendesNovo.fdmtbRETORNO_DEVOLVIDOS.RecordCount > 0) then
  begin
    if (Length(DMImendesNovo.fdmtbRETORNO_DEVOLVIDOSIMENDES_BARRAS.AsString) > 14) then
      vCodProd := StrToIntDef(Copy(DMImendesNovo.fdmtbRETORNO_DEVOLVIDOSIMENDES_BARRAS.AsString, 15, 20), 0)
    else
    if (ValidarGTIN(Copy(DMImendesNovo.fdmtbRETORNO_DEVOLVIDOSIMENDES_BARRAS.AsString, 2, 13)) = EmptyStr) then
      vBarra := Copy(DMImendesNovo.fdmtbRETORNO_DEVOLVIDOSIMENDES_BARRAS.AsString, 2, 13)
    else
      vCodProd := DMImendesNovo.fdmtbRETORNO_DEVOLVIDOSIMENDES_BARRAS.AsInteger;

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
        TIMendesApiNovo.MontarTabelaTemporariaNovo(nil, vProduto.PrdID, False);
        try
          xLista := TStringList.Create;
          xLista.Add(DMImendesNovo.fdmtbRETORNO_DEVOLVIDOSIMENDES_ID.AsString);
          TIMendesApiNovo.RemoveDevolvidos(xLista);
        finally
          xLista.Free;
          DMImendesNovo.fdmtbRETORNO_DEVOLVIDOS.Delete;
          DMImendesNovo.fdmtbRETORNO_DEVOLVIDOS.Refresh;

          MostrarJSON;
        end;
      end;
    end;
  end;
end;

procedure TFrmManPainelIMendesNovo.cxButton1Click(Sender: TObject);
begin
  inherited;
  cxgrdProdutosConsultadosDBTableView1.Controller.ClearSelection;
end;

procedure TFrmManPainelIMendesNovo.cxButton2Click(Sender: TObject);
begin
  inherited;
  cxGridDBTableView2.Controller.SelectAll;
end;

procedure TFrmManPainelIMendesNovo.cxButton3Click(Sender: TObject);
begin
  inherited;
  cxGridDBTableView2.Controller.ClearSelection;
end;

procedure TFrmManPainelIMendesNovo.cxgrdProdutosConsultadosDBTableView1PRDT_AMPARO_LEGAL_IMENDES_NOVOCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if (AViewInfo.GridRecord.Values[cxgrdProdutosConsultadosDBTableView1PRDT_AMPARO_LEGAL_IMENDES_NOVO.Index] <>
  AViewInfo.GridRecord.Values[cxgrdProdutosConsultadosDBTableView1PRDT_AMPARO_LEGAL_IMENDES.Index]) then
  begin
    ACanvas.Canvas.Font.Color := clBlack;
    ACanvas.Canvas.Font.Style := [fsBold];
    ACanvas.Canvas.Brush.Color := $009F9FFF;
  end
  else
  begin
    ACanvas.Canvas.Brush.Color := $00C1FF84;
    ACanvas.Canvas.Font.Color := clBlack;
    ACanvas.Canvas.Font.Style := [fsBold];
  end;
end;

procedure TFrmManPainelIMendesNovo.cxgrdProdutosConsultadosDBTableView1PRDT_CEST_NOVOCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if (AViewInfo.GridRecord.Values[cxgrdProdutosConsultadosDBTableView1PRDT_CEST_NOVO.Index] <>
  AViewInfo.GridRecord.Values[cxgrdProdutosConsultadosDBTableView1PRDT_CEST.Index]) then
  begin
    ACanvas.Canvas.Font.Color := clBlack;
    ACanvas.Canvas.Font.Style := [fsBold];
    ACanvas.Canvas.Brush.Color := $009F9FFF;
  end
  else
  begin
    ACanvas.Canvas.Brush.Color := $00C1FF84;
    ACanvas.Canvas.Font.Color := clBlack;
    ACanvas.Canvas.Font.Style := [fsBold];
  end;
end;

procedure TFrmManPainelIMendesNovo.cxgrdProdutosConsultadosDBTableView1PRDT_COD_BENEF_NOVOCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if (AViewInfo.GridRecord.Values[cxgrdProdutosConsultadosDBTableView1PRDT_COD_BENEF_NOVO.Index] <>
  AViewInfo.GridRecord.Values[cxgrdProdutosConsultadosDBTableView1PRDT_COD_BENEF.Index]) then
  begin
    ACanvas.Canvas.Font.Color := clBlack;
    ACanvas.Canvas.Font.Style := [fsBold];
    ACanvas.Canvas.Brush.Color := $009F9FFF;
  end
  else
  begin
    ACanvas.Canvas.Brush.Color := $00C1FF84;
    ACanvas.Canvas.Font.Color := clBlack;
    ACanvas.Canvas.Font.Style := [fsBold];
  end;
end;

procedure TFrmManPainelIMendesNovo.cxgrdProdutosConsultadosDBTableView1PRDT_CONFINS_ALIQ_ENT_NOVOCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if (AViewInfo.GridRecord.Values[cxgrdProdutosConsultadosDBTableView1PRDT_CONFINS_ALIQ_ENT_NOVO.Index] <>
  AViewInfo.GridRecord.Values[cxgrdProdutosConsultadosDBTableView1PRDT_CONFINS_ALIQ_ENT.Index]) then
  begin
    ACanvas.Canvas.Font.Color := clBlack;
    ACanvas.Canvas.Font.Style := [fsBold];
    ACanvas.Canvas.Brush.Color := $009F9FFF;
  end
  else
  begin
    ACanvas.Canvas.Brush.Color := $00C1FF84;
    ACanvas.Canvas.Font.Color := clBlack;
    ACanvas.Canvas.Font.Style := [fsBold];
  end;
end;

procedure TFrmManPainelIMendesNovo.cxgrdProdutosConsultadosDBTableView1PRDT_CONFINS_ALIQ_SAI_NOVOCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if (AViewInfo.GridRecord.Values[cxgrdProdutosConsultadosDBTableView1PRDT_CONFINS_ALIQ_SAI_NOVO.Index] <>
  AViewInfo.GridRecord.Values[cxgrdProdutosConsultadosDBTableView1PRDT_CONFINS_ALIQ_SAI.Index]) then
  begin
    ACanvas.Canvas.Font.Color := clBlack;
    ACanvas.Canvas.Font.Style := [fsBold];
    ACanvas.Canvas.Brush.Color := $009F9FFF;
  end
  else
  begin
    ACanvas.Canvas.Brush.Color := $00C1FF84;
    ACanvas.Canvas.Font.Color := clBlack;
    ACanvas.Canvas.Font.Style := [fsBold];
  end;
end;

procedure TFrmManPainelIMendesNovo.cxgrdProdutosConsultadosDBTableView1PRDT_DIF_ALIQ_NOVOCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if (AViewInfo.GridRecord.Values[cxgrdProdutosConsultadosDBTableView1PRDT_DIF_ALIQ_NOVO.Index] <>
  AViewInfo.GridRecord.Values[cxgrdProdutosConsultadosDBTableView1PRDT_DIF_ALIQ.Index]) then
  begin
    ACanvas.Canvas.Font.Color := clBlack;
    ACanvas.Canvas.Font.Style := [fsBold];
    ACanvas.Canvas.Brush.Color := $009F9FFF;
  end
  else
  begin
    ACanvas.Canvas.Brush.Color := $00C1FF84;
    ACanvas.Canvas.Font.Color := clBlack;
    ACanvas.Canvas.Font.Style := [fsBold];
  end;
end;

procedure TFrmManPainelIMendesNovo.cxgrdProdutosConsultadosDBTableView1PRDT_FCP_ALIQ_NOVOCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if (AViewInfo.GridRecord.Values[cxgrdProdutosConsultadosDBTableView1PRDT_FCP_ALIQ_NOVO.Index] <>
  AViewInfo.GridRecord.Values[cxgrdProdutosConsultadosDBTableView1PRDT_FCP_ALIQ.Index]) then
  begin
    ACanvas.Canvas.Font.Color := clBlack;
    ACanvas.Canvas.Font.Style := [fsBold];
    ACanvas.Canvas.Brush.Color := $009F9FFF;
  end
  else
  begin
    ACanvas.Canvas.Brush.Color := $00C1FF84;
    ACanvas.Canvas.Font.Color := clBlack;
    ACanvas.Canvas.Font.Style := [fsBold];
  end;
end;

procedure TFrmManPainelIMendesNovo.cxgrdProdutosConsultadosDBTableView1PRDT_ICMS_ALIQ_NOVOCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if (AViewInfo.GridRecord.Values[cxgrdProdutosConsultadosDBTableView1PRDT_ICMS_ALIQ_NOVO.Index] <>
  AViewInfo.GridRecord.Values[cxgrdProdutosConsultadosDBTableView1PRDT_ICMS_ALIQ.Index]) then
  begin
    ACanvas.Canvas.Font.Color := clBlack;
    ACanvas.Canvas.Font.Style := [fsBold];
    ACanvas.Canvas.Brush.Color := $009F9FFF;
  end
  else
  begin
    ACanvas.Canvas.Brush.Color := $00C1FF84;
    ACanvas.Canvas.Font.Color := clBlack;
    ACanvas.Canvas.Font.Style := [fsBold];
  end;
end;

procedure TFrmManPainelIMendesNovo.cxgrdProdutosConsultadosDBTableView1PRDT_ICMS_CSOSN_NOVOCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if (AViewInfo.GridRecord.Values[cxgrdProdutosConsultadosDBTableView1PRDT_ICMS_CSOSN_NOVO.Index] <>
  AViewInfo.GridRecord.Values[cxgrdProdutosConsultadosDBTableView1PRDT_ICMS_CSOSN.Index]) then
  begin
    ACanvas.Canvas.Font.Color := clBlack;
    ACanvas.Canvas.Font.Style := [fsBold];
    ACanvas.Canvas.Brush.Color := $009F9FFF;
  end
  else
  begin
    ACanvas.Canvas.Brush.Color := $00C1FF84;
    ACanvas.Canvas.Font.Color := clBlack;
    ACanvas.Canvas.Font.Style := [fsBold];
  end;
end;

procedure TFrmManPainelIMendesNovo.cxgrdProdutosConsultadosDBTableView1PRDT_ICMS_CST_NOVOCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if (AViewInfo.GridRecord.Values[cxgrdProdutosConsultadosDBTableView1PRDT_ICMS_CST_NOVO.Index] <>
  AViewInfo.GridRecord.Values[cxgrdProdutosConsultadosDBTableView1PRDT_ICMS_CST.Index]) then
  begin
    ACanvas.Canvas.Font.Color := clBlack;
    ACanvas.Canvas.Font.Style := [fsBold];
    ACanvas.Canvas.Brush.Color := $009F9FFF;
  end
  else
  begin
    ACanvas.Canvas.Brush.Color := $00C1FF84;
    ACanvas.Canvas.Font.Color := clBlack;
    ACanvas.Canvas.Font.Style := [fsBold];
  end;
end;

procedure TFrmManPainelIMendesNovo.cxgrdProdutosConsultadosDBTableView1PRDT_ICMS_ORIGEM_NOVOCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if (AViewInfo.GridRecord.Values[cxgrdProdutosConsultadosDBTableView1PRDT_ICMS_ORIGEM_NOVO.Index] <>
  AViewInfo.GridRecord.Values[cxgrdProdutosConsultadosDBTableView1PRDT_ICMS_ORIGEM.Index]) then
  begin
    ACanvas.Canvas.Font.Color := clBlack;
    ACanvas.Canvas.Font.Style := [fsBold];
    ACanvas.Canvas.Brush.Color := $009F9FFF;
  end
  else
  begin
    ACanvas.Canvas.Brush.Color := $00C1FF84;
    ACanvas.Canvas.Font.Color := clBlack;
    ACanvas.Canvas.Font.Style := [fsBold];
  end;
end;

procedure TFrmManPainelIMendesNovo.cxgrdProdutosConsultadosDBTableView1PRDT_ICMS_RED_BC_NOVOCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if (AViewInfo.GridRecord.Values[cxgrdProdutosConsultadosDBTableView1PRDT_ICMS_RED_BC_NOVO.Index] <>
  AViewInfo.GridRecord.Values[cxgrdProdutosConsultadosDBTableView1PRDT_ICMS_RED_BC.Index]) then
  begin
    ACanvas.Canvas.Font.Color := clBlack;
    ACanvas.Canvas.Font.Style := [fsBold];
    ACanvas.Canvas.Brush.Color := $009F9FFF;
  end
  else
  begin
    ACanvas.Canvas.Brush.Color := $00C1FF84;
    ACanvas.Canvas.Font.Color := clBlack;
    ACanvas.Canvas.Font.Style := [fsBold];
  end;
end;

procedure TFrmManPainelIMendesNovo.cxgrdProdutosConsultadosDBTableView1PRDT_ICMS_ST_ALIQ_NOVOCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if (AViewInfo.GridRecord.Values[cxgrdProdutosConsultadosDBTableView1PRDT_ICMS_ST_ALIQ_NOVO.Index] <>
  AViewInfo.GridRecord.Values[cxgrdProdutosConsultadosDBTableView1PRDT_ICMS_ST_ALIQ.Index]) then
  begin
    ACanvas.Canvas.Font.Color := clBlack;
    ACanvas.Canvas.Font.Style := [fsBold];
    ACanvas.Canvas.Brush.Color := $009F9FFF;
  end
  else
  begin
    ACanvas.Canvas.Brush.Color := $00C1FF84;
    ACanvas.Canvas.Font.Color := clBlack;
    ACanvas.Canvas.Font.Style := [fsBold];
  end;
end;

procedure TFrmManPainelIMendesNovo.cxgrdProdutosConsultadosDBTableView1PRDT_ICMS_ST_RED_BC_NOVOCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if (AViewInfo.GridRecord.Values[cxgrdProdutosConsultadosDBTableView1PRDT_ICMS_ST_RED_BC_NOVO.Index] <>
  AViewInfo.GridRecord.Values[cxgrdProdutosConsultadosDBTableView1PRDT_ICMS_ST_RED_BC.Index]) then
  begin
    ACanvas.Canvas.Font.Color := clBlack;
    ACanvas.Canvas.Font.Style := [fsBold];
    ACanvas.Canvas.Brush.Color := $009F9FFF;
  end
  else
  begin
    ACanvas.Canvas.Brush.Color := $00C1FF84;
    ACanvas.Canvas.Font.Color := clBlack;
    ACanvas.Canvas.Font.Style := [fsBold];
  end;
end;

procedure TFrmManPainelIMendesNovo.cxgrdProdutosConsultadosDBTableView1PRDT_IPI_ALIQ_NOVOCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if (AViewInfo.GridRecord.Values[cxgrdProdutosConsultadosDBTableView1PRDT_IPI_ALIQ_NOVO.Index] <>
  AViewInfo.GridRecord.Values[cxgrdProdutosConsultadosDBTableView1PRDT_IPI_ALIQ.Index]) then
  begin
    ACanvas.Canvas.Font.Color := clBlack;
    ACanvas.Canvas.Font.Style := [fsBold];
    ACanvas.Canvas.Brush.Color := $009F9FFF;
  end
  else
  begin
    ACanvas.Canvas.Brush.Color := $00C1FF84;
    ACanvas.Canvas.Font.Color := clBlack;
    ACanvas.Canvas.Font.Style := [fsBold];
  end;
end;

procedure TFrmManPainelIMendesNovo.cxgrdProdutosConsultadosDBTableView1PRDT_IPI_CST_ENT_NOVOCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if (AViewInfo.GridRecord.Values[cxgrdProdutosConsultadosDBTableView1PRDT_IPI_CST_ENT_NOVO.Index] <>
  AViewInfo.GridRecord.Values[cxgrdProdutosConsultadosDBTableView1PRDT_IPI_CST_ENT.Index]) then
  begin
    ACanvas.Canvas.Font.Color := clBlack;
    ACanvas.Canvas.Font.Style := [fsBold];
    ACanvas.Canvas.Brush.Color := $009F9FFF;
  end
  else
  begin
    ACanvas.Canvas.Brush.Color := $00C1FF84;
    ACanvas.Canvas.Font.Color := clBlack;
    ACanvas.Canvas.Font.Style := [fsBold];
  end;
end;

procedure TFrmManPainelIMendesNovo.cxgrdProdutosConsultadosDBTableView1PRDT_IPI_CST_NOVOCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if (AViewInfo.GridRecord.Values[cxgrdProdutosConsultadosDBTableView1PRDT_IPI_CST_NOVO.Index] <>
  AViewInfo.GridRecord.Values[cxgrdProdutosConsultadosDBTableView1PRDT_IPI_CST.Index]) then
  begin
    ACanvas.Canvas.Font.Color := clBlack;
    ACanvas.Canvas.Font.Style := [fsBold];
    ACanvas.Canvas.Brush.Color := $009F9FFF;
  end
  else
  begin
    ACanvas.Canvas.Brush.Color := $00C1FF84;
    ACanvas.Canvas.Font.Color := clBlack;
    ACanvas.Canvas.Font.Style := [fsBold];
  end;
end;

procedure TFrmManPainelIMendesNovo.cxgrdProdutosConsultadosDBTableView1PRDT_IPI_ENQ_NOVOCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if (AViewInfo.GridRecord.Values[cxgrdProdutosConsultadosDBTableView1PRDT_IPI_ENQ_NOVO.Index] <>
  AViewInfo.GridRecord.Values[cxgrdProdutosConsultadosDBTableView1PRDT_IPI_ENQ.Index]) then
  begin
    ACanvas.Canvas.Font.Color := clBlack;
    ACanvas.Canvas.Font.Style := [fsBold];
    ACanvas.Canvas.Brush.Color := $009F9FFF;
  end
  else
  begin
    ACanvas.Canvas.Brush.Color := $00C1FF84;
    ACanvas.Canvas.Font.Color := clBlack;
    ACanvas.Canvas.Font.Style := [fsBold];
  end;
end;

procedure TFrmManPainelIMendesNovo.cxgrdProdutosConsultadosDBTableView1PRDT_PIS_ALIQ_ENT_NOVOCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if (AViewInfo.GridRecord.Values[cxgrdProdutosConsultadosDBTableView1PRDT_PIS_ALIQ_ENT_NOVO.Index] <>
  AViewInfo.GridRecord.Values[cxgrdProdutosConsultadosDBTableView1PRDT_PIS_ALIQ_ENT.Index]) then
  begin
    ACanvas.Canvas.Font.Color := clBlack;
    ACanvas.Canvas.Font.Style := [fsBold];
    ACanvas.Canvas.Brush.Color := $009F9FFF;
  end
  else
  begin
    ACanvas.Canvas.Brush.Color := $00C1FF84;
    ACanvas.Canvas.Font.Color := clBlack;
    ACanvas.Canvas.Font.Style := [fsBold];
  end;
end;

procedure TFrmManPainelIMendesNovo.cxgrdProdutosConsultadosDBTableView1PRDT_PIS_ALIQ_SAI_NOVOCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if (AViewInfo.GridRecord.Values[cxgrdProdutosConsultadosDBTableView1PRDT_PIS_ALIQ_SAI_NOVO.Index] <>
  AViewInfo.GridRecord.Values[cxgrdProdutosConsultadosDBTableView1PRDT_PIS_ALIQ_SAI.Index]) then
  begin
    ACanvas.Canvas.Font.Color := clBlack;
    ACanvas.Canvas.Font.Style := [fsBold];
    ACanvas.Canvas.Brush.Color := $009F9FFF;
  end
  else
  begin
    ACanvas.Canvas.Brush.Color := $00C1FF84;
    ACanvas.Canvas.Font.Color := clBlack;
    ACanvas.Canvas.Font.Style := [fsBold];
  end;
end;

procedure TFrmManPainelIMendesNovo.cxgrdProdutosConsultadosDBTableView1PRDT_PIS_CST_ENT_NOVOCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if (AViewInfo.GridRecord.Values[cxgrdProdutosConsultadosDBTableView1PRDT_PIS_CST_ENT_NOVO.Index] <>
  AViewInfo.GridRecord.Values[cxgrdProdutosConsultadosDBTableView1PRDT_PIS_CST_ENT.Index]) then
  begin
    ACanvas.Canvas.Font.Color := clBlack;
    ACanvas.Canvas.Font.Style := [fsBold];
    ACanvas.Canvas.Brush.Color := $009F9FFF;
  end
  else
  begin
    ACanvas.Canvas.Brush.Color := $00C1FF84;
    ACanvas.Canvas.Font.Color := clBlack;
    ACanvas.Canvas.Font.Style := [fsBold];
  end;
end;

procedure TFrmManPainelIMendesNovo.cxgrdProdutosConsultadosDBTableView1PRDT_PIS_CST_SAI_NOVOCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if (AViewInfo.GridRecord.Values[cxgrdProdutosConsultadosDBTableView1PRDT_PIS_CST_SAI_NOVO.Index] <>
  AViewInfo.GridRecord.Values[cxgrdProdutosConsultadosDBTableView1PRDT_PIS_CST_SAI.Index]) then
  begin
    ACanvas.Canvas.Font.Color := clBlack;
    ACanvas.Canvas.Font.Style := [fsBold];
    ACanvas.Canvas.Brush.Color := $009F9FFF;
  end
  else
  begin
    ACanvas.Canvas.Brush.Color := $00C1FF84;
    ACanvas.Canvas.Font.Color := clBlack;
    ACanvas.Canvas.Font.Style := [fsBold];
  end;
end;

procedure TFrmManPainelIMendesNovo.cxgrdProdutosConsultadosDBTableView1PRDT_PIS_NAT_NOVOCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if (AViewInfo.GridRecord.Values[cxgrdProdutosConsultadosDBTableView1PRDT_PIS_NAT_NOVO.Index] <>
  AViewInfo.GridRecord.Values[cxgrdProdutosConsultadosDBTableView1PRDT_PIS_NAT.Index]) then
  begin
    ACanvas.Canvas.Font.Color := clBlack;
    ACanvas.Canvas.Font.Style := [fsBold];
    ACanvas.Canvas.Brush.Color := $009F9FFF;
  end
  else
  begin
    ACanvas.Canvas.Brush.Color := $00C1FF84;
    ACanvas.Canvas.Font.Color := clBlack;
    ACanvas.Canvas.Font.Style := [fsBold];
  end;
end;

procedure TFrmManPainelIMendesNovo.cxgrdProdutosConsultadosDBTableView1PRDT_REGRA_TRIBUTARIA_NOVOCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if (AViewInfo.GridRecord.Values[cxgrdProdutosConsultadosDBTableView1PRDT_REGRA_TRIBUTARIA_NOVO.Index] <>
  AViewInfo.GridRecord.Values[cxgrdProdutosConsultadosDBTableView1PRDT_REGRA_TRIBUTARIA.Index]) then
  begin
    ACanvas.Canvas.Font.Color := clBlack;
    ACanvas.Canvas.Font.Style := [fsBold];
    ACanvas.Canvas.Brush.Color := $009F9FFF;
  end
  else
  begin
    ACanvas.Canvas.Brush.Color := $00C1FF84;
    ACanvas.Canvas.Font.Color := clBlack;
    ACanvas.Canvas.Font.Style := [fsBold];
  end;
end;

procedure TFrmManPainelIMendesNovo.cxgrdProdutosConsultadosDBTableView1PRD_NCM_NOVOCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if (AViewInfo.GridRecord.Values[cxgrdProdutosConsultadosDBTableView1PRD_NCM_NOVO.Index] <>
  AViewInfo.GridRecord.Values[cxgrdProdutosConsultadosDBTableView1PRD_NCM.Index]) then
  begin
    ACanvas.Canvas.Font.Color := clBlack;
    ACanvas.Canvas.Font.Style := [fsBold];
    ACanvas.Canvas.Brush.Color := $009F9FFF;
  end
  else
  begin
    ACanvas.Canvas.Brush.Color := $00C1FF84;
    ACanvas.Canvas.Font.Color := clBlack;
    ACanvas.Canvas.Font.Style := [fsBold];
  end;
end;

procedure TFrmManPainelIMendesNovo.cxgrdProdutosConsultadosDBTableView1RTB_CLASS_TRIB_NOVOCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if (AViewInfo.GridRecord.Values[cxgrdProdutosConsultadosDBTableView1RTB_CLASS_TRIB_NOVO.Index] <>
  AViewInfo.GridRecord.Values[cxgrdProdutosConsultadosDBTableView1RTB_CLASS_TRIB.Index])
  then
  begin
    ACanvas.Canvas.Font.Color := clBlack;
    ACanvas.Canvas.Font.Style := [fsBold];
    ACanvas.Canvas.Brush.Color := $009F9FFF;
  end
  else
  begin
    ACanvas.Canvas.Brush.Color := $00C1FF84;
    ACanvas.Canvas.Font.Color := clBlack;
    ACanvas.Canvas.Font.Style := [fsBold];
  end;
end;

procedure TFrmManPainelIMendesNovo.cxTextEdit1PropertiesChange(Sender: TObject);
begin
  inherited;
  vTempo := 0;
  tmrPesquisa.Interval := 500;
  tmrPesquisa.Enabled := True;
end;

procedure TFrmManPainelIMendesNovo.FormClose(Sender: TObject;
  var Action: TCloseAction);
var
  I: Integer;
begin
  inherited;
  GravarConfiguracao;

  DMBase.DTImendesApi.RetornoTributos.Clear;
  DMImendesNovo.fdmtbRETORNO_PRODUTO.EmptyDataSet;
  DMImendesNovo.fdmtbRETORNO_PRODUTO.Close;

  DMImendesNovo.fdmtbRETORNO_ALTERADOS.EmptyDataSet;
  DMImendesNovo.fdmtbRETORNO_ALTERADOS.Close;

  DMImendesNovo.fdmtbRETORNO_DEVOLVIDOS.EmptyDataSet;
  DMImendesNovo.fdmtbRETORNO_DEVOLVIDOS.Close;

  if (DMProduto.fdtrnsProduto.Active) then
  begin
    DMImendesNovo.fdqryLISTA_CONSULTA_IMENDES.EmptyDataSet;
    DMImendesNovo.fdqryLISTA_CONSULTA_IMENDES.Close;
  end;
end;

procedure TFrmManPainelIMendesNovo.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (pgcRetorno.ActivePage = tsListaProduto) then
  begin
    if ((key = VK_F2) and (btnSelecionar.Visible)) then
      btnSelecionar.Click;

    if ((key = VK_F4) and (btnVisualizar.Visible)) then
      btnVisualizar.Click;

    if ((key = VK_F7) and (btnConsultarIMendes.Visible)) then
      btnConsultarIMendes.Click;

    if ((key = VK_F8) and (btnSanear.Visible)) then
      btnSanear.Click;

    if (Key = Ord('P')) and (ssCtrl in Shift) then
      edtPesquisaConsultados.SetFocus;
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
  end;
end;

procedure TFrmManPainelIMendesNovo.FormShow(Sender: TObject);
begin
  Acao := 'V';
  inherited;
  vCaminhoIni := ExtractFilePath(Application.ExeName) + 'Conf.INI';

  LerConfiguracao;

  vTempo := 0;

  DMImendesNovo.fdmtbRETORNO_PRODUTO.Open;
  DMImendesNovo.fdmtbRETORNO_ALTERADOS.Open;
  DMImendesNovo.fdmtbRETORNO_DEVOLVIDOS.Open;

  MostrarJSON;
  //btnSanear.Enabled := True;

  AjustarControlesTela('SHOW');

  tmrAbrir.Enabled := True;
end;

procedure TFrmManPainelImendesNovo.GravarConfiguracao;
//var
//  ArquivoINI: TIniFile;
begin
//  ArquivoINI := TIniFile.Create(vCaminhoIni);
//  try
//    ArquivoINI.WriteBool('IMENDES', 'CONSULTAR_SELECIONAR', chkConsultarSelecionar.Checked);
//    ArquivoINI.WriteBool('IMENDES', 'SANEAR_SELECIONAR', chkSanearSelecionar.Checked);
//    ArquivoINI.WriteBool('IMENDES', 'SANEAR_CONSULTAR', chkSanearConsultar.Checked);
//  finally
//    ArquivoINI.Free;
//  end;
end;


procedure TFrmManPainelIMendesNovo.HistoricoAcesso;
var
  i: integer;
begin
  TIMendesApiNovo.ConectarIMendesApi;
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
    if (DMImendesNovo.fdmtbRETORNO_DEVOLVIDOS.RecordCount > 0) then
    begin
      DMImendesNovo.fdmtbRETORNO_DEVOLVIDOS.EmptyDataSet;
      DMImendesNovo.fdmtbRETORNO_DEVOLVIDOS.Close;
      DMImendesNovo.fdmtbRETORNO_DEVOLVIDOS.Open;
    end;

    for I := 0 to Pred(DMBase.DTImendesApi.retornoproddevolvido.Count) do
    begin
      DMImendesNovo.fdmtbRETORNO_DEVOLVIDOS.Insert;
      DMImendesNovo.fdmtbRETORNO_DEVOLVIDOSIMENDES_ID.AsString := DMBase.DTImendesApi.retornoproddevolvido[i].Dev_ID;
      DMImendesNovo.fdmtbRETORNO_DEVOLVIDOSIMENDES_BARRAS.AsString := DMBase.DTImendesApi.retornoproddevolvido[i].Dev_Codigo;
      DMImendesNovo.fdmtbRETORNO_DEVOLVIDOSIMENDES_DESCRICAO.AsString := DMBase.DTImendesApi.retornoproddevolvido[i].Dev_Descricao;
      DMImendesNovo.fdmtbRETORNO_DEVOLVIDOSIMENDES_MOTIVODEVOLUCAO.AsString := DMBase.DTImendesApi.retornoproddevolvido[i].Dev_motivo;
      DMImendesNovo.fdmtbRETORNO_DEVOLVIDOSIMENDES_DTINCLUSAO.AsDateTime := DMBase.DTImendesApi.retornoproddevolvido[i].Dev_dtinclusao;
      DMImendesNovo.fdmtbRETORNO_DEVOLVIDOSIMENDES_DTDEVOLUCAO.AsDateTime := DMBase.DTImendesApi.retornoproddevolvido[i].Dev_dtdevolucao;
      DMImendesNovo.fdmtbRETORNO_DEVOLVIDOS.Post;
    end;
  finally
    DMImendesNovo.fdmtbRETORNO_DEVOLVIDOS.Refresh;
    DMImendesNovo.fdmtbRETORNO_DEVOLVIDOS.First;
    DestruirSplash();
  end;
end;

procedure TFrmManPainelImendesNovo.LerConfiguracao;
//var
//  ArquivoINI: TIniFile;
begin
//  ArquivoINI := TIniFile.Create(vCaminhoIni);
//  try
//    chkConsultarSelecionar.Checked := ArquivoINI.ReadBool('IMENDES', 'CONSULTAR_SELECIONAR', False);
//    chkSanearSelecionar.Checked := ArquivoINI.ReadBool('IMENDES', 'SANEAR_SELECIONAR', False);
//    chkSanearConsultar.Checked := ArquivoINI.ReadBool('IMENDES', 'SANEAR_CONSULTAR', False);
//  finally
//    ArquivoINI.Free;
//  end;
end;


procedure TFrmManPainelIMendesNovo.MostrarJSON();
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

procedure TFrmManPainelIMendesNovo.pgcRetornoChange(Sender: TObject);
begin
  inherited;
  btnSelecionar.Visible := False;
  btnVisualizar.Visible := False;
  btnAssociar.Visible := False;
  btnSanear.Visible := False;
  btnConsultarIMendes.Visible := False;
  btnSituacao.Visible := False;
  btnDevolvidos.Visible := False;
  btnResetar.Visible := False;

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
    btnSelecionar.Visible := True;
    btnResetar.Visible := True;
  end
  else
  if (pgcRetorno.ActivePage = tsAlterados) then
  begin
    btnSanear.Visible := True;
    btnConsultarIMendes.Visible := True;
    btnSituacao.Visible := True;

    //Apelei pq não fica na ordem que eu preciso
    btnConsultarIMendes.Visible := False;
    btnSituacao.Visible := False;

    //So fica na ordem que preciso quando false e true
    btnConsultarIMendes.Visible := True;
    btnSituacao.Visible := True;
  end;
end;

procedure TFrmManPainelIMendesNovo.RetornarAlterados;
var
  i: integer;
  vProduto: TProduto;
  vProdutoBarras: TProdutoCodBarras;
begin
  TIMendesApiNovo.MostrarProgresso('Aguarde... Consultando produtos alterados na Zyon Sync!');
  try
    TIMendesApiNovo.ConectarIMendesApi;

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

    if (DMImendesNovo.fdmtbRETORNO_ALTERADOS.RecordCount > 0) then
    begin
      DMImendesNovo.fdmtbRETORNO_ALTERADOS.EmptyDataSet;
      DMImendesNovo.fdmtbRETORNO_ALTERADOS.Close;
      DMImendesNovo.fdmtbRETORNO_ALTERADOS.Open;
    end;

    //Atualizo a última consulta dos alterados na plataforma
    TIMendesApiNovo.MostrarProgresso('Atualizando a última consulta dos alterados na Zyon Sync.');
    TIMendesApiNovo.AtualizarUltimaConsultaRetornoAlterados;

    TIMendesApiNovo.MostrarProgresso('Atualizando 0 de ' +
                                     FormatFloat('###0', DMBase.DTImendesApi.RetornaAlterados.Count)
                                     + ' produtos alterados');

    for I := 0 to Pred(DMBase.DTImendesApi.RetornaAlterados.Count) do
    begin

      TIMendesApiNovo.MostrarProgresso('Atualizando ' +
                                       FormatFloat('###0', i + 1) +
                                       ' de ' +
                                       FormatFloat('###0', DMBase.DTImendesApi.RetornaAlterados.Count) +
                                       ' produtos alterados', True);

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
        DMImendesNovo.fdmtbRETORNO_ALTERADOS.Insert;
        DMImendesNovo.fdmtbRETORNO_ALTERADOSPRD_ID.AsString := IntToStr(vProduto.PrdID);
        DMImendesNovo.fdmtbRETORNO_ALTERADOSPRD_DESCRICAO.AsString := vProduto.PrdDescricao;
        DMImendesNovo.fdmtbRETORNO_ALTERADOSPRD_COD_BARRAS.AsString := DMBase.DTImendesApi.RetornaAlterados[i].Codigo;
        DMImendesNovo.fdmtbRETORNO_ALTERADOSIMENDES_DTULTCONS.AsDateTime := DMBase.DTImendesApi.RetornaAlterados[i].dtultcons;
        DMImendesNovo.fdmtbRETORNO_ALTERADOSIMENDES_DTREV.AsDateTime := DMBase.DTImendesApi.RetornaAlterados[i].dtrev;
        DMImendesNovo.fdmtbRETORNO_ALTERADOS.Post;
      end;
    end;
  finally
    DMImendesNovo.fdmtbRETORNO_ALTERADOS.Refresh;
    DMImendesNovo.fdmtbRETORNO_ALTERADOS.First;
    if (DMImendesNovo.fdmtbRETORNO_ALTERADOS.RecordCount > 0) then
      cxGridDBTableView2.Controller.SelectAll;
    TIMendesApiNovo.FecharProgresso;
  end;
end;

procedure TFrmManPainelIMendesNovo.SelecionarProdutos;
var
  pAberturaSelItens: TParametro;
  vConsultou: boolean;
begin
  frmManiMendesSelItens := TFrmManiMendesSelItens.Create(Self, '', pAberturaSelItens);
  try
    if (FrmManiMendesSelItens.ShowModal = mrOk) then
      vConsultou := FrmManiMendesSelItens.vConsultou;
  finally
    FrmManiMendesSelItens.Release;
  end;

  TIMendesApiNovo.AbrirListaTemporaria();

//  if chkSanearSelecionar.Checked  then
//    tmrSanear.Enabled := vConsultou;
end;

procedure TFrmManPainelIMendesNovo.tmrAbrirTimer(Sender: TObject);
begin
  inherited;
  TIMendesApiNovo.AbrirListaTemporaria;
  tmrAbrir.Enabled := False;
end;

procedure TFrmManPainelIMendesNovo.tmrConsultaAssociadoTimer(Sender: TObject);
begin
  inherited;
  TIMendesApiNovo.ConsultarTributacaoLoteIMendes(cxgrdProdutosConsultadosDBTableView1);

  tmrConsultaAssociado.Enabled := False;
end;

procedure TFrmManPainelIMendesNovo.tmrFecharTimer(Sender: TObject);
begin
  inherited;
  if not(DMImendesNovo.fdmtbRETORNO_ALTERADOS.RecordCount > 0) then
    btnFecharClick(Self);
  tmrFechar.Enabled := False;
end;

procedure TFrmManPainelIMendesNovo.tmrPesquisaTimer(Sender: TObject);
begin
  inherited;
  vTempo := vTempo + 1;
  if vTempo = 2 then
  begin
    cxgrdProdutosConsultadosDBTableView1.DataController.FindCriteria.text := (edtPesquisaConsultados.Text);
    tmrPesquisa.Enabled := False;
  end;
end;

procedure TFrmManPainelIMendesNovo.tmrSanearTimer(Sender: TObject);
begin
  inherited;
//  if chkSanearSelecionar.Checked  then
//  begin
//    TIMendesApiNovo.SanearProdutosAutomatico;
//    tmrSanear.Enabled := False;
//  end;
end;


function TFrmManPainelIMendesNovo.VisualizarDadosProduto(pAcaoMendes: string): integer;
var vId: Integer;
begin
  Result := 0;
  vId := UClassProduto.AbrirManutencaoProduto(Nil, pAcaoMendes, pAberturaProduto);
  if (vId > 0) then
  begin
    TIMendesApiNovo.MontarTabelaTemporariaNovo(nil, vId, False);
    Result := vId;
  end;
  TIMendesApiNovo.FecharProgresso;
end;

end.
