unit UFrmPrincipal;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, dxSkinsCore, dxSkinsDefaultPainters,
  Vcl.StdCtrls, cxButtons, Vcl.ComCtrls, Data.DB, Vcl.ExtCtrls, Vcl.Buttons,
  Vcl.Grids, Vcl.DBGrids, cxControls, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, cxDBData,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  dxLayoutContainer, cxGridCustomLayoutView, cxGridLayoutView,
  cxGridDBLayoutView, cxClasses, cxGridCustomView, cxGrid, cxButtonEdit,
  cxGridViewLayoutContainer, dxDateTimeWheelPicker, cxLabel, cxImageComboBox,
  System.Actions, Vcl.ActnList, cxContainer, JvExStdCtrls, JvCombobox,
  cxTextEdit, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls,
  Vcl.PlatformDefaultStyleActnCtrls, Vcl.Mask, JvExMask, JvToolEdit,
  IdBaseComponent, IdComponent, IdTCPConnection, IdTCPClient, IdHTTP,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, Winapi.MMSystem, cxMemo,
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
  dxSkinTheBezier, dxSkinValentine, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, dxScrollbarAnnotations;

type
  TFrmPrincipal = class(TForm)
    statStatus: TStatusBar;
    pgMenu: TPageControl;
    tbRetorno: TTabSheet;
    mRetorno: TMemo;
    tbFila: TTabSheet;
    tbPedido: TTabSheet;
    gbxPedido: TGroupBox;
    lblPedido: TLabel;
    imgPgto: TImage;
    Label2: TLabel;
    btnPedidoVoltar: TButton;
    gbxPedidoAlterarStatus: TGroupBox;
    rgPedidoAlterarStatus: TRadioGroup;
    btnPedidoAlterarStatus: TButton;
    btnAceitar: TButton;
    mPedido: TMemo;
    Panel1: TPanel;
    BtnIntegrar: TBitBtn;
    btnEmPreparo: TBitBtn;
    btnSaiu: TBitBtn;
    btnFim: TBitBtn;
    btnNegar: TBitBtn;
    tbLoja: TTabSheet;
    mLoja: TMemo;
    gbxRestauranteFecharPorTempo: TGroupBox;
    Label3: TLabel;
    btnRestauranteFechar: TButton;
    btnRestauranteAbrir: TButton;
    ComboBox1: TComboBox;
    gbxRestauranteAlterarStatus: TGroupBox;
    Label4: TLabel;
    GroupBox1: TGroupBox;
    Label5: TLabel;
    Label6: TLabel;
    tsCardapio: TTabSheet;
    pnlTopo: TPanel;
    btnConfIFOOD: TcxButton;
    tPolling: TTimer;
    GroupBox2: TGroupBox;
    Panel2: TPanel;
    cxgrdCadastro: TcxGrid;
    cxgrdCadastroDBTableView1: TcxGridDBTableView;
    cxgrdCadastroDBTableView1PEV_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_STATUS_DELIVERY: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_PEDIDO_TABLET: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_DT_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_VALOR_TX_SERV: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_VALOR_DESP_FRETE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_VALOR_DESCONTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_VALOR_ACRESCIMO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_DESP_ACESSORIA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_VALOR_COMPL_ADD: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_VALOR_COMPL_RET: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_CLIENTE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PES_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_TRANSPORTADOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1TRANSP_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_TIPO_ENTREGA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_ENDERECO_APP: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ENDERECO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ESP_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_TIPO_PAGTO_APP: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_TROCO_APP: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_CPF_CNPJ: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_VENDEDOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1VDR_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_USUARIO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_SUB_TOTAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_VENDER_CREDITO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_FORMA_PAGAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FPG_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_QTDE_ITENS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_VALOR_COMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_COD_PED_CLIENTE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_COD_PED_VENDEDOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_NATUREZA_OPERACAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NOP_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_NOTA_FISCAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_DT_ENTREGA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_NUMERO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_DT_FATURAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_CAIXA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_DT_CANCELAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1REG_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1REG_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_TIPO_ACRESCIMO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_ACRESCIMO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_SALDO_FLEX: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_TIPO_TELA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_VALOR_COMISSAO_SUPERVISOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_COMISSAO_SUPERVISOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_FECHAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NFE_FORMA_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NFE_COD_RETORNO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NFE_MSG_RETORNO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_MODELO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_SERIE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_CLASSIFICACAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLA_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_VALOR_DESCARTE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_DELIVERY: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_DT_HR_PRONTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_DT_HR_ENTREGA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_DT_HR_ENTREGUE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_DT_HR_FINALIZADO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_TIPO_VALOR_SERV: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_TOTAL_TX_SERV: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_DESPESAS_FRETE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_TABELA_PRECO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1TBP_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroLevel1: TcxGridLevel;
    cxstylrpstryCores: TcxStyleRepository;
    cxstylCor1: TcxStyle;
    cxstylCor2: TcxStyle;
    cxstylCor3: TcxStyle;
    cxstylInat: TcxStyle;
    cxstylvalortuch: TcxStyle;
    cxstylTouchNegrito: TcxStyle;
    actlstIFOOD: TActionList;
    actAceitar: TAction;
    actNegar: TAction;
    cxgrdCadastroDBTableView1TRANSPORTADOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_AGUARDANDO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PFD_CORRELATIORID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PFD_CREATEDAT: TcxGridDBColumn;
    pnlPesquisa: TPanel;
    lbl1: TLabel;
    Label7: TLabel;
    Label12: TLabel;
    edtPesquisa: TcxTextEdit;
    btnFiltrar: TcxButton;
    cbbStatus: TJvComboBox;
    cbbSituacao: TJvComboBox;
    grpCategorias: TGroupBox;
    Panel3: TPanel;
    btnListaCategorias: TcxButton;
    btnAddCategorias: TcxButton;
    btnExcluirCategorias: TcxButton;
    cxgrdCategorias: TcxGrid;
    cxgrdblytvwCategorias: TcxGridDBLayoutView;
    cxgrdblytvwCategoriasid: TcxGridDBLayoutViewItem;
    cxgrdblytvwCategoriasexternalCode: TcxGridDBLayoutViewItem;
    cxgrdblytvwCategoriasname: TcxGridDBLayoutViewItem;
    cxgrdblytvwCategoriastemplate: TcxGridDBLayoutViewItem;
    cxgrdblytvwCategoriasstatus: TcxGridDBLayoutViewItem;
    cxgrdblytvwCategoriasindex: TcxGridDBLayoutViewItem;
    dxLayoutGroup1: TdxLayoutGroup;
    cxgrdblytvwCategoriasLayoutItem1: TcxGridLayoutItem;
    cxgrdblytvwCategoriasLayoutItem2: TcxGridLayoutItem;
    cxgrdblytvwCategoriasLayoutItem3: TcxGridLayoutItem;
    cxgrdblytvwCategoriasLayoutItem4: TcxGridLayoutItem;
    cxgrdblytvwCategoriasLayoutItem5: TcxGridLayoutItem;
    cxgrdblytvwCategoriasLayoutItem6: TcxGridLayoutItem;
    cxGridLevel1: TcxGridLevel;
    btnExcluirCategoria: TcxButton;
    grpProdutos: TGroupBox;
    Panel4: TPanel;
    btnListarProdutos: TcxButton;
    btnAddProdutos: TcxButton;
    cxgrdProdutos: TcxGrid;
    cxgrdblytvwProdutos: TcxGridDBLayoutView;
    dxLayoutGroup2: TdxLayoutGroup;
    cxGridLevel3: TcxGridLevel;
    cxgrdblytvwProdutosLayoutItem1: TcxGridLayoutItem;
    cxgrdblytvwProdutosid: TcxGridDBLayoutViewItem;
    cxgrdblytvwProdutosLayoutItem2: TcxGridLayoutItem;
    cxgrdblytvwProdutosexternalCode: TcxGridDBLayoutViewItem;
    cxgrdblytvwProdutosLayoutItem3: TcxGridLayoutItem;
    cxgrdblytvwProdutosname: TcxGridDBLayoutViewItem;
    cxgrdblytvwProdutosLayoutItem4: TcxGridLayoutItem;
    cxgrdblytvwProdutosdescription: TcxGridDBLayoutViewItem;
    cxgrdblytvwProdutosLayoutItem5: TcxGridLayoutItem;
    cxgrdblytvwProdutosavailability: TcxGridDBLayoutViewItem;
    cxgrdblytvwProdutosLayoutItem7: TcxGridLayoutItem;
    cxgrdblytvwProdutosprice: TcxGridDBLayoutViewItem;
    btnAttProduto: TcxButton;
    grpComplementos: TGroupBox;
    Panel5: TPanel;
    btnListarComplementos: TcxButton;
    btnAdicionarComplementos: TcxButton;
    btnAtualizarComplementos: TcxButton;
    cxgrdCategoriaComplementos: TcxGrid;
    cxgrdbtblvwCategoriaComplementos: TcxGridDBTableView;
    cxGridLevel7: TcxGridLevel;
    cxgrdbtblvwCategoriaComplementosid: TcxGridDBColumn;
    cxgrdbtblvwCategoriaComplementosname: TcxGridDBColumn;
    cxgrdbtblvwCategoriaComplementosavailability: TcxGridDBColumn;
    cxgrdbtblvwCategoriaComplementossequence: TcxGridDBColumn;
    cxgrdbtblvwCategoriaComplementosminQuantity: TcxGridDBColumn;
    cxgrdbtblvwCategoriaComplementosmaxQuantity: TcxGridDBColumn;
    cxgrdbtblvwCategoriaComplementosexternalCode: TcxGridDBColumn;
    cxgrdbtblvwCategoriaComplementosoptions: TcxGridDBColumn;
    cxgrdComplementos: TcxGrid;
    cxgrdbtblvwComplementos: TcxGridDBTableView;
    cxGridDBColumn1: TcxGridDBColumn;
    cxGridDBColumn2: TcxGridDBColumn;
    cxGridDBColumn3: TcxGridDBColumn;
    cxGridDBColumn4: TcxGridDBColumn;
    cxGridDBColumn5: TcxGridDBColumn;
    cxGridDBColumn6: TcxGridDBColumn;
    cxGridDBColumn7: TcxGridDBColumn;
    cxGridDBColumn8: TcxGridDBColumn;
    cxGridLevel4: TcxGridLevel;
    cxgrdbtblvwComplementosprice: TcxGridDBColumn;
    cxgrdbtblvwComplementosdescription: TcxGridDBColumn;
    tsLog: TTabSheet;
    mCardapio: TMemo;
    ActionManager1: TActionManager;
    actFaturado: TAction;
    actCancelados: TAction;
    actAberto: TAction;
    actOrcamento: TAction;
    actCarga: TAction;
    actInutilizada: TAction;
    actBloqueado: TAction;
    actDigitando: TAction;
    actUnidos: TAction;
    pnlButoon: TPanel;
    ActionToolBar1: TActionToolBar;
    edtEntregando: TcxTextEdit;
    edtEntregue: TcxTextEdit;
    edtAberto: TcxTextEdit;
    edtPronto: TcxTextEdit;
    cxTextEdit1: TcxTextEdit;
    Label1: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    cbbTipoData: TJvComboBox;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    btnCancelar: TcxButton;
    btnAbrirRestaurante: TcxButton;
    btnFecharRestaurante: TcxButton;
    btnRestauranteVisualizarDetalhes: TcxButton;
    btnImprimir: TcxButton;
    btnExcluirProdutos: TcxButton;
    pgcEventos: TPageControl;
    tsNovos: TTabSheet;
    tsTodos: TTabSheet;
    cxgrdPedidos: TcxGrid;
    cxgrdblytvwPedidos: TcxGridDBLayoutView;
    cxgrdblytvwPedidosPFD_ID: TcxGridDBLayoutViewItem;
    cxgrdblytvwPedidosfullCode: TcxGridDBLayoutViewItem;
    cxgrdblytvwPedidosPFD_CODE: TcxGridDBLayoutViewItem;
    cxgrdblytvwPedidosPFD_CORRELATIORID: TcxGridDBLayoutViewItem;
    cxgrdblytvwPedidosPFD_CREATEDAT: TcxGridDBLayoutViewItem;
    cxgrdblytvwPedidosItem2: TcxGridDBLayoutViewItem;
    cxgrdblytvwPedidosGroup_Root: TdxLayoutGroup;
    cxgrdblytvwPedidosLayoutItem5: TcxGridLayoutItem;
    cxgrdblytvwPedidosLayoutItem1: TcxGridLayoutItem;
    cxgrdblytvwPedidosLayoutItem3: TcxGridLayoutItem;
    cxgrdblytvwPedidosLayoutItem4: TcxGridLayoutItem;
    cxgrdblytvwPedidosLayoutItem6: TcxGridLayoutItem;
    cxgrdblytvwPedidosLayoutItem7: TcxGridLayoutItem;
    cxGridLevel2: TcxGridLevel;
    lblBuscarPedidos: TLabel;
    pnlControlePedidos: TPanel;
    btnBuscarPedidos: TcxButton;
    btnDetalharPedido: TcxButton;
    btnLimpar: TcxButton;
    cxGrid1: TcxGrid;
    cxGridDBLayoutView1: TcxGridDBLayoutView;
    cxGridDBLayoutViewItem1: TcxGridDBLayoutViewItem;
    cxGridDBLayoutViewItem2: TcxGridDBLayoutViewItem;
    cxGridDBLayoutViewItem3: TcxGridDBLayoutViewItem;
    cxGridDBLayoutViewItem4: TcxGridDBLayoutViewItem;
    cxGridDBLayoutViewItem5: TcxGridDBLayoutViewItem;
    dxLayoutGroup3: TdxLayoutGroup;
    cxGridLayoutItem2: TcxGridLayoutItem;
    cxGridLayoutItem3: TcxGridLayoutItem;
    cxGridLayoutItem4: TcxGridLayoutItem;
    cxGridLayoutItem5: TcxGridLayoutItem;
    cxGridLayoutItem6: TcxGridLayoutItem;
    cxGridLevel5: TcxGridLevel;
    Panel6: TPanel;
    Label10: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    cxTextEdit2: TcxTextEdit;
    btnFiltrarEventos: TcxButton;
    edtDtinicialEvento: TJvDateEdit;
    edtDtFinalEvento: TJvDateEdit;
    cxGridDBLayoutView1LayoutItem2: TcxGridLayoutItem;
    cxGridDBLayoutView1RESPOSTA: TcxGridDBLayoutViewItem;
    cxGridDBLayoutView1LayoutItem4: TcxGridLayoutItem;
    cxGridDBLayoutView1PEDIDO: TcxGridDBLayoutViewItem;
    cxGridDBLayoutView1LayoutItem6: TcxGridLayoutItem;
    cxGridDBLayoutView1DT_HR_RESPOSTA: TcxGridDBLayoutViewItem;
    cxGridDBLayoutView1LayoutItem8: TcxGridLayoutItem;
    cxGridDBLayoutView1IFE_COD_CANCEL: TcxGridDBLayoutViewItem;
    cxGridDBLayoutView1LayoutItem9: TcxGridLayoutItem;
    cxGridDBLayoutView1IFE_MOTIVO_CANCEL: TcxGridDBLayoutViewItem;
    btnIniciarPreparacao: TcxButton;
    edtPreparando: TcxTextEdit;
    GroupBox3: TGroupBox;
    edtStatusLoja: TcxTextEdit;
    lblMotivo: TLabel;
    btnStatus: TcxButton;
    btnExcluirInterrupcao: TcxButton;
    tsInterrupcoes: TTabSheet;
    Panel7: TPanel;
    btnExcluirInterrupcoes: TcxButton;
    btnIncluirInterrupcao: TcxButton;
    btnListarInterrupcoes: TcxButton;
    cxGrid2: TcxGrid;
    cxgrdbtblvwInterrupcoes: TcxGridDBTableView;
    cxGridLevel6: TcxGridLevel;
    cxgrdbtblvwInterrupcoesid: TcxGridDBColumn;
    cxgrdbtblvwInterrupcoesdescription: TcxGridDBColumn;
    cxgrdbtblvwInterrupcoesstart: TcxGridDBColumn;
    cxgrdbtblvwInterrupcoesend: TcxGridDBColumn;
    btnVisualizarPedido: TcxButton;
    cxgrdCadastroDBTableView1PFD_ORDER_TIMING: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PFD_ORDER_TYPE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PFD_DESC_IFOOD: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PFD_DESC_LOJA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PFD_DISPLAY_ID: TcxGridDBColumn;
    pmDelivery: TPopupMenu;
    Pronto1: TMenuItem;
    Entregar1: TMenuItem;
    Entregue1: TMenuItem;
    Finalizado1: TMenuItem;
    IniciarPreparo1: TMenuItem;
    edtSolicitar: TcxTextEdit;
    mniSolicitarEntregador1: TMenuItem;
    pmImprmir: TPopupMenu;
    mniPedido1: TMenuItem;
    mniItensPreparo1: TMenuItem;
    btnFechar: TcxButton;
    cxgrdblytvwProdutosLayoutItem11: TcxGridLayoutItem;
    cxgrdblytvwProdutosproductId: TcxGridDBLayoutViewItem;
    trycnm: TTrayIcon;
    pmTray: TPopupMenu;
    FecharIntegraoIFOOD1: TMenuItem;
    btnEntrega: TcxButton;
    pmEntrega: TPopupMenu;
    MenuItem3: TMenuItem;
    mniConsultarEntrega1: TMenuItem;
    mniCancelarEntregador1: TMenuItem;
    procedure FormCreate(Sender: TObject);
    procedure btnConfIFOODClick(Sender: TObject);
    procedure tPollingTimer(Sender: TObject);
    procedure btnBuscarPedidosClick(Sender: TObject);
    procedure btnDetalharPedidoClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure actAceitarExecute(Sender: TObject);
    procedure actNegarExecute(Sender: TObject);
    procedure btnLimparClick(Sender: TObject);
    procedure btnListaCategoriasClick(Sender: TObject);
    procedure btnAddCategoriasClick(Sender: TObject);
    procedure btnExcluirCategoriasClick(Sender: TObject);
    procedure btnExcluirCategoriaClick(Sender: TObject);
    procedure btnListarProdutosClick(Sender: TObject);
    procedure btnAddProdutosClick(Sender: TObject);
    procedure btnAttProdutoClick(Sender: TObject);
    procedure btnListarComplementosClick(Sender: TObject);
    procedure btnAdicionarComplementosClick(Sender: TObject);
    procedure btnAtualizarComplementosClick(Sender: TObject);
    procedure cxgrdbtblvwCategoriaComplementosFocusedRecordChanged(
      Sender: TcxCustomGridTableView; APrevFocusedRecord,
      AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure btnFiltrarClick(Sender: TObject);
    procedure actFaturadoExecute(Sender: TObject);
    procedure actCanceladosExecute(Sender: TObject);
    procedure actAbertoExecute(Sender: TObject);
    procedure actOrcamentoExecute(Sender: TObject);
    procedure actBloqueadoExecute(Sender: TObject);
    procedure actCargaExecute(Sender: TObject);
    procedure actUnidosExecute(Sender: TObject);
    procedure actDigitandoExecute(Sender: TObject);
    procedure cxgrdCadastroDBTableView1PEV_STATUS_DELIVERYCustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure btnRestauranteAbrirClick(Sender: TObject);
    procedure btnRestauranteFecharClick(Sender: TObject);
    procedure btnFecharRestauranteClick(Sender: TObject);
    procedure btnRestauranteVisualizarDetalhesClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure cxgrdblytvwCategoriasFocusedRecordChanged(
      Sender: TcxCustomGridTableView; APrevFocusedRecord,
      AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure cxgrdblytvwProdutosFocusedRecordChanged(
      Sender: TcxCustomGridTableView; APrevFocusedRecord,
      AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure btnExcluirProdutosClick(Sender: TObject);
    procedure btnFiltrarEventosClick(Sender: TObject);
    procedure btnStatusClick(Sender: TObject);
    procedure btnExcluirInterrupcaoClick(Sender: TObject);
    procedure btnListarInterrupcoesClick(Sender: TObject);
    procedure btnExcluirInterrupcoesClick(Sender: TObject);
    procedure btnIncluirInterrupcaoClick(Sender: TObject);
    procedure btnVisualizarPedidoClick(Sender: TObject);
    procedure Pronto1Click(Sender: TObject);
    procedure IniciarPreparo1Click(Sender: TObject);
    procedure Entregar1Click(Sender: TObject);
    procedure Entregue1Click(Sender: TObject);
    procedure Finalizado1Click(Sender: TObject);
    procedure mniSolicitarEntregador1Click(Sender: TObject);
    procedure mniPedido1Click(Sender: TObject);
    procedure mniItensPreparo1Click(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure btnFecharClick(Sender: TObject);
    procedure FecharIntegraoIFOOD1Click(Sender: TObject);
    procedure trycnmClick(Sender: TObject);
    procedure trycnmBalloonClick(Sender: TObject);
    procedure mniConsultarEntrega1Click(Sender: TObject);
  private
    { Private declarations }
    procedure IniciarIfood();
    procedure AbrirAlterarEntrega(pAcao: string);
    procedure GravarLog(pComando: String);
    procedure CarregarStatusRestaurante();
    procedure SolicitarEntregador();


    var
      vInterrupcaoID: String;
      vSegParaPolling: Integer;
  public
     { Public declarations }
  end;

var
  FrmPrincipal: TFrmPrincipal;

implementation

{$R *.dfm}

uses UClassGlobal, UConfIFood, UDMIFood, UClassIfood, iFood.Polling, UDMBase,
  iFood.Pedidos, UDetalharPedido, iFood.Types, UClassPedidoVenda,
  UDMPedidoVenda, iFood.Utils, UFrmAlterarPedido, iFood.Restaurante, USplash,
  UFrmMotivo, UFrmInterrupcao;

procedure TFrmPrincipal.AbrirAlterarEntrega(pAcao: string);
var
  vMotivo, vCodCancel: String;
begin
  if not(cxgrdCadastroDBTableView1.Controller.SelectedRecordCount > 0) then
    raise Exception.Create('Nenhum pedido foi selecionado');

  if (DMPedidoVenda.fdqryLISTA_PEDIDO_ENTREGAR.State in [dsEdit]) then
    DMPedidoVenda.fdqryLISTA_PEDIDO_ENTREGAR.Post;

  AbrirQueryConfPedido;
  if (pAcao = 'C') then
  begin
    if (MessageDlg('Certeza que deseja solicitar cancelamento dos pedidos selecionados?', mtInformation, mbYesNo, 0) <> mrYes) then
      exit;

    Application.CreateForm(TFrmManMotivo, FrmManMotivo);
    try
      if (FrmManMotivo.ShowModal = mrOk) then
      begin
        vCodCancel := FrmManMotivo.vCodigoMotivo;
        vMotivo    := FrmManMotivo.vDescricaoMotivo;
      end
      else
        exit;

      if (UClassPedidoVenda.SolicitarCancelamentoIfood(cxgrdCadastroDBTableView1,
                                                        vCodCancel, vMotivo)) then
      begin
        MessageDlg('Cancelamentos Solicitados com sucesso.', mtInformation, [mbok], 0);
      end;
    finally
      FreeAndNil(FrmManMotivo);
    end;
  end
  else
  if (pAcao = 'S') then
  begin
    SolicitarEntregador;
  end
//  else
//  if (pAcao = 'E') then
//  begin
//    Application.CreateForm(TFrmAlterarPedido, FrmAlterarPedido);
//    DMPedidoVenda.fdmtbDelivery.Open;
//    try
//      DMPedidoVenda.fdmtbDelivery.Insert;
//      DMPedidoVenda.fdmtbDELIVERYPEV_DT_HR_ATEDIMENTO.AsDateTime := getNow;
//      DMPedidoVenda.fdmtbDELIVERYPEV_STATUS_DELIVERY.AsString := pAcao;
//      if (pAcao = 'E') and (DMPedidoVenda.fdqryTB_MESA_CONFMSC_ENTREGADOR.AsInteger > 0) then
//        DMPedidoVenda.fdmtbDELIVERYPEV_TRANSPORTADOR.AsInteger := DMPedidoVenda.fdqryTB_MESA_CONFMSC_ENTREGADOR.AsInteger
//      else
//        DMPedidoVenda.fdmtbDELIVERYPEV_TRANSPORTADOR.AsInteger := 0;
//
//      if (FrmAlterarPedido.ShowModal = mrOk)then
//      begin
//        // Validar Selecao
//        UClassPedidoVenda.AlterarDadosEntregaSelecionados(cxgrdCadastroDBTableView1,
//                                                          DMPedidoVenda.fdmtbDELIVERYPEV_STATUS_DELIVERY.AsString,
//                                                          '',
//                                                          DMPedidoVenda.fdmtbDELIVERYPEV_DT_HR_ATEDIMENTO.AsDateTime,
//                                                          DMPedidoVenda.fdmtbDELIVERYPEV_TRANSPORTADOR.AsInteger);
//      end;
//    finally
//      DMPedidoVenda.fdmtbDelivery.Close;
//      FreeAndNil(FrmAlterarPedido);
//      DMPedidoVenda.fdqryLISTA_PEDIDO_ENTREGAR.Refresh;
//    end;
//  end
  else
  begin
    if (cxgrdCadastroDBTableView1.Controller.SelectedRecordCount > 1) then
    begin
      if (pAcao = 'P') and (MessageDlg('Certeza que deseja informar que pedidos estão prontos?', mtInformation, mbYesNo, 0) <> mrYes) then
        exit;

      if (pAcao = 'E') and (MessageDlg('Certeza que deseja informar que pedidos sairam para entrega?', mtInformation, mbYesNo, 0) <> mrYes) then
        exit;

      if (pAcao = 'I') and (MessageDlg('Certeza que deseja informar que pedidos iniciaram o preparo?', mtInformation, mbYesNo, 0) <> mrYes) then
        exit;

      if (pAcao = 'T') and (MessageDlg('Certeza que deseja informar que pedidos foram entregues?', mtInformation, mbYesNo, 0) <> mrYes) then
        exit;

      if (pAcao = 'F') and (MessageDlg('Certeza que deseja informar que pedidos finalizaram?', mtInformation, mbYesNo, 0) <> mrYes) then
        exit;
    end
    else
    begin
      if (pAcao = 'P') and (MessageDlg('Certeza que deseja informar que pedido está pronto?', mtInformation, mbYesNo, 0) <> mrYes) then
        exit;

      if (pAcao = 'E') and (MessageDlg('Certeza que deseja informar que pedido Saiu para entrega?', mtInformation, mbYesNo, 0) <> mrYes) then
        exit;

      if (pAcao = 'I') and (MessageDlg('Certeza que deseja informar que pedido iniciou o preparo?', mtInformation, mbYesNo, 0) <> mrYes) then
        exit;

      if (pAcao = 'T') and (MessageDlg('Certeza que deseja informar que pedido foi entregue?', mtInformation, mbYesNo, 0) <> mrYes) then
        exit;

      if (pAcao = 'F') and (MessageDlg('Certeza que deseja informar que pedido finalizou?', mtInformation, mbYesNo, 0) <> mrYes) then
        exit;
    end;


    UClassPedidoVenda.AlterarDadosEntregaSelecionados(cxgrdCadastroDBTableView1, pAcao, '', Now, 0);
    DMPedidoVenda.fdqryLISTA_PEDIDO_ENTREGAR.Refresh;
  end;
end;


procedure TFrmPrincipal.actAbertoExecute(Sender: TObject);
begin
  cbbStatus.ItemIndex := 1;
  btnFiltrar.Click;
end;

procedure TFrmPrincipal.actAceitarExecute(Sender: TObject);
var
  Pedido: TiFoodPedido;
  idPedido: Integer;
begin
  try
    try
      // Aceitar Pedido
      if DMIFOOD.fdqryIFOOD_EVENTOSIFE_FULLCODE.AsString = 'PLACED' then
      begin
        if DMIFOOD.fdqryIFOOD_EVENTOS.RecordCount > 0 then
        begin
          Pedido := DMIFOOD.MyiFood.PedidoDetalhar(DMIFOOD.fdqryIFOOD_EVENTOSIFE_ORDERID.AsString);
          if assigned(Pedido) then
          begin
            idPedido := UclassPedidoVenda.SalvarPedidoiFood(Pedido);
            UClassIfood.ResponderEvento(DMIFOOD.fdqryIFOOD_EVENTOSIFE_ID.AsString, 'S', '', '', idPedido);
            MessageDlg('Pedido aceito com sucesso.', mtInformation, [mbok], 0);
          end
          else
            raise Exception.Create('Erro ao aceitar Pedido :' + sLineBreak +
                                   intToStr(DMIFOOD.MyiFood.RetornoUltReq.Codigo) + ' - ' +
                                   DMIFOOD.MyiFood.RetornoUltReq.Retorno);
        end;
      end
      else
      if DMIFOOD.fdqryIFOOD_EVENTOSIFE_FULLCODE.AsString = 'CONSUMER_CANCELLATION_REQUESTED' then
      begin
        if DMIFOOD.fdqryIFOOD_EVENTOS.RecordCount > 0 then
        begin
          UClassIfood.ResponderEvento(DMIFOOD.fdqryIFOOD_EVENTOSIFE_ID.AsString, 'S', '', '', idPedido);
          if (UClassIfood.AlteraStatus(spClienteCancelamentoAceito, DMIFOOD.fdqryIFOOD_EVENTOSIFE_ORDERID.AsString, '', '')) then
          begin
            MessageDlg('Cancelamento aceito com sucesso.', mtInformation, [mbok], 0);
            btnBuscarPedidos.click;
          end;
        end;
      end
      else
        MessageDlg('Pedido com status ' + DMIFOOD.fdqryIFOOD_EVENTOSIFE_STATUS.AsString + ' não pode ser aceito.', mtInformation, [mbok], 0);

      DMIFOOD.fdqryIFOOD_EVENTOS.Refresh;
      DMPedidoVenda.fdqryLISTA_PEDIDO_ENTREGAR.Refresh;
    except
      On E: Exception do
      begin
        MessageDlg(E.Message, mtWarning, [mbOk], 0);
      end;
    end;
  finally
    GravarLog('Aceitar Pedido');
  end;
end;

procedure TFrmPrincipal.actBloqueadoExecute(Sender: TObject);
begin
  cbbStatus.ItemIndex := 6;
  btnFiltrar.Click;
end;

procedure TFrmPrincipal.actCanceladosExecute(Sender: TObject);
begin
  cbbStatus.ItemIndex := 5;
  btnFiltrar.Click;
end;

procedure TFrmPrincipal.actCargaExecute(Sender: TObject);
begin
  cbbStatus.ItemIndex := 3;
  btnFiltrar.Click;
end;

procedure TFrmPrincipal.actDigitandoExecute(Sender: TObject);
begin
  //
end;

procedure TFrmPrincipal.actFaturadoExecute(Sender: TObject);
begin
  cbbStatus.ItemIndex := 4;
  btnFiltrar.Click;
end;

procedure TFrmPrincipal.actNegarExecute(Sender: TObject);
var
  vMotivo, vCodCancel: String;
begin
  vCodCancel := EmptyStr;
  vMotivo := EmptyStr;
  try
    try
      // Aceitar Pedido
      if DMIFOOD.fdqryIFOOD_EVENTOSIFE_FULLCODE.AsString = 'PLACED' then
      begin
        if (MessageDlg('Certeza que deseja recusar pedido?', mtInformation, mbYesNo, 0) <> mrYes) then
          exit;

        Application.CreateForm(TFrmManMotivo, FrmManMotivo);
        try
          if (FrmManMotivo.ShowModal = mrOk) then
          begin
            vCodCancel := FrmManMotivo.vCodigoMotivo;
            vMotivo    := FrmManMotivo.vDescricaoMotivo;
          end
          else
            exit;
        finally
          FreeAndNil(FrmManMotivo);
        end;

        UClassPedidoVenda.RejeitarPedidoIfood(vCodCancel, vMotivo);
//        UClassIfood.ResponderEvento(DMIFOOD.fdqryIFOOD_EVENTOSIFE_ID.AsString, 'N', '', '', 0);
      end
      else
      if DMIFOOD.fdqryIFOOD_EVENTOSIFE_FULLCODE.AsString = 'CONSUMER_CANCELLATION_REQUESTED' then
      begin
        UClassIfood.ResponderEvento(DMIFOOD.fdqryIFOOD_EVENTOSIFE_ID.AsString, 'S', '', '', 0);
        if DMIFOOD.fdqryIFOOD_EVENTOS.RecordCount > 0 then
        begin
          if (UClassIfood.AlteraStatus(spClienteCancelamentoNegado, DMIFOOD.fdqryIFOOD_EVENTOSIFE_ORDERID.AsString, '', '')) then
          begin
            MessageDlg('Cancelamento negado.', mtInformation, [mbok], 0);
            btnBuscarPedidos.click;
          end;
        end;
      end;

      UClassIfood.ResponderEvento(DMIFOOD.fdqryIFOOD_EVENTOSIFE_ID.AsString, 'N', vCodCancel, vMotivo, 0);
      DMIFOOD.fdqryIFOOD_EVENTOS.Refresh;
    except
      On E: Exception do
      begin
        MessageDlg(E.Message, mtWarning, [mbOk], 0);
      end;
    end;
  finally
    GravarLog('Recusar Pedido');
  end;
end;

procedure TFrmPrincipal.actOrcamentoExecute(Sender: TObject);
begin
  cbbStatus.ItemIndex := 2;
  btnFiltrar.Click;
end;

procedure TFrmPrincipal.actUnidosExecute(Sender: TObject);
begin
  cbbStatus.ItemIndex := 8;
  btnFiltrar.Click;
end;

procedure TFrmPrincipal.btnAddCategoriasClick(Sender: TObject);
begin
  try
    try
      mCardapio.Lines.Clear;
      if not(UClassIfood.VerificarToken) then
        exit;

      if Trim(DMIFOOD.fdqryTB_IFOOD_CONFIFOOD_MERCHANTID.AsString) = '' then
        raise Exception.Create('Falta informar o código do restaurante no campo MerchantId');

      if (MessageDlg('Tem certeza que deseja adicionar categorias?', mtConfirmation, mbYesNo, 0) <> mrYes) then
        exit;

      if not(DMIFOOD.fdmtbCategorias.Active) then
      begin
        UClassIfood.ListarCatalogo();
        UClassIfood.ListarCategoria();
      end;

      FrmSplash := TFrmSplash.Create(nil, 'Adicionando categorias', 'V');
      try
        UClassIfood.AdicionarCategorias();
        UClassIfood.ListarCategoria();
      finally
        FreeAndNil(FrmSplash);
      end;
    except
      On E: Exception do
      begin
        MessageDlg(E.Message, mtWarning, [mbOk], 0);
      end;
    end;
  finally
    GravarLog('Adicionar Categorias');
  end;
end;

procedure TFrmPrincipal.btnAddProdutosClick(Sender: TObject);
begin
  try
    try
      mCardapio.Lines.Clear;
      if not(UClassIfood.VerificarToken) then
        exit;
      if Trim(DMIFOOD.fdqryTB_IFOOD_CONFIFOOD_MERCHANTID.AsString) = '' then
        raise Exception.Create('Falta informar o código do restaurante no campo MerchantId');

      if (MessageDlg('Tem certeza que deseja adicionar produtos?', mtConfirmation, mbYesNo, 0) <> mrYes) then
        exit;

      if not(DMIFOOD.fdmtbCategorias.Active) then
      begin
        UClassIfood.ListarCatalogo();
        UClassIfood.ListarCategoria();
      end;

      FrmSplash := TFrmSplash.Create(nil, 'Adicionando produtos', 'V');
      try
        UClassIfood.AdicionarProdutos();
        DMIFOOD.fdmtbProdutos.EmptyDataSet;
        UClassIfood.ListarCategoria();
      finally
        FreeAndNil(FrmSplash);
      end;
    except
      On E: Exception do
      begin
        MessageDlg(E.Message, mtWarning, [mbOk], 0);
      end;
    end;
  finally
    GravarLog('Adicionar Produtos');
  end;
end;

procedure TFrmPrincipal.btnAdicionarComplementosClick(Sender: TObject);
begin
  try
    try
      if not(UClassIfood.VerificarToken) then
        exit;
      if Trim(DMIFOOD.fdqryTB_IFOOD_CONFIFOOD_MERCHANTID.AsString) = '' then
        raise Exception.Create('Falta informar o código do restaurante no campo MerchantId');

      if (MessageDlg('Tem certeza que deseja adicionar complementos?', mtConfirmation, mbYesNo, 0) <> mrYes) then
        exit;

      UClassIfood.ExcluirGruposAdicionais;
      UClassIfood.AdicionarComplementosProduto();
      UClassIfood.AdicionarGrupoComplementos();
      UClassIfood.AdicionarComplementos();

      UClassIfood.ListarCategoria();

    except
      On E: Exception do
      begin
        MessageDlg(E.Message, mtWarning, [mbOk], 0);
      end;
    end;
  finally
    GravarLog('Adicionar Complementos');
  end;
end;

procedure TFrmPrincipal.btnAttProdutoClick(Sender: TObject);
begin
  try
    try
      if not(UClassIfood.VerificarToken) then
        exit;
      if Trim(DMIFOOD.fdqryTB_IFOOD_CONFIFOOD_MERCHANTID.AsString) = '' then
        raise Exception.Create('Falta informar o código do restaurante no campo MerchantId');

      if Trim(DMIFOOD.fdmtbProdutosid.AsString) = '' then
        raise Exception.Create('Nenhum produto selecionado');

      if (MessageDlg('Tem certeza que deseja atualizar o produto ' + DMIFOOD.fdmtbProdutosid.AsString + ' - ' + DMIFOOD.fdmtbProdutosname.AsString + '?', mtConfirmation, mbYesNo, 0) <> mrYes) then
        exit;

      UClassIfood.AttProduto(DMIFOOD.fdmtbProdutosproductId.AsString);
      btnListarProdutos.Click;
    except
      On E: Exception do
      begin
        MessageDlg(E.Message, mtWarning, [mbOk], 0);
      end;
    end;
  finally
    GravarLog('Atualizar Produto');
  end;
end;

procedure TFrmPrincipal.btnAtualizarComplementosClick(Sender: TObject);
begin
  try
    try
      if not(UClassIfood.VerificarToken) then
        exit;
      if Trim(DMIFOOD.fdqryTB_IFOOD_CONFIFOOD_MERCHANTID.AsString) = '' then
        raise Exception.Create('Falta informar o código do restaurante no campo MerchantId');

      if (MessageDlg('Tem certeza que deseja adicionar complementos?', mtConfirmation, mbYesNo, 0) <> mrYes) then
        exit;

//      UClassIfood.AdicionarCategoriaComplementos(True);

      if (DMIFOOD.fdmtbComplementos.RecordCount > 0) then
        btnListarComplementos.Click;
    except
      On E: Exception do
      begin
        MessageDlg(E.Message, mtWarning, [mbOk], 0);
      end;
    end;
  finally
    GravarLog('Atualizar Complementos');
  end;
end;

procedure TFrmPrincipal.btnBuscarPedidosClick(Sender: TObject);
begin
  try
    if not(UClassIfood.VerificarToken) then
        exit;
    tPolling.Enabled := False;
    try
      statStatus.Panels[0].Text := 'Fazendo polling';
      if (UClassIfood.BuscarPedidos()) then
        DMPedidoVenda.fdqryLISTA_PEDIDO_ENTREGAR.Refresh;
      UClassIfood.EnviarConfirmacaoEventos;
      CarregarStatusRestaurante;
    finally
      vSegParaPolling := DMIFOOD.fdqryTB_IFOOD_CONFIFOOD_MONITORAR.Asinteger;
      tPolling.Enabled := True;
    end;
  except
    On E: Exception do
    begin
      MessageDlg(E.Message, mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmPrincipal.btnCancelarClick(Sender: TObject);
begin
  AbrirAlterarEntrega('C');
end;

procedure TFrmPrincipal.btnConfIFOODClick(Sender: TObject);
begin
  tPolling.Enabled := False;
  Application.CreateForm(TFrmConfIFood, FrmConfIFood);
  try
    if (FrmConfIFood.ShowModal = mrOk) then
    begin
    end;
  finally
    FreeAndNil(FrmConfIFood);
    UClassIFood.AbrirIFoodConf;
    IniciarIfood;
  end;
end;

procedure TFrmPrincipal.btnDetalharPedidoClick(Sender: TObject);
begin
  try
    UClassIfood.DetalharPedido(DMIFOOD.fdqryIFOOD_EVENTOSIFE_ORDERID.AsString);
  except
    On E: Exception do
    begin
      MessageDlg(E.Message, mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmPrincipal.btnExcluirCategoriaClick(Sender: TObject);
begin
  try
    try
      mCardapio.Lines.Clear;
      if not(UClassIfood.VerificarToken) then
        exit;
      if Trim(DMIFOOD.fdqryTB_IFOOD_CONFIFOOD_MERCHANTID.AsString) = '' then
        raise Exception.Create('Falta informar o código do restaurante no campo MerchantId');

      if (DMIFOOD.fdmtbCategoriasexternalCode.AsString = EmptyStr) then
        exit;

      if MessageDlg('Você tem certeza que deseja excluir categoria ' + DMIFOOD.fdmtbCategoriasname.AsString + '?', mtConfirmation, [mbYes, mbNo], 0) <> mrYes then
        Exit;

      UclassIfood.ExcluirCategoria;
      UClassIfood.ListarCategoria();
    except
      On E: Exception do
      begin
        MessageDlg(E.Message, mtWarning, [mbOk], 0);
      end;
    end;
  finally
    GravarLog('Excluir Categoria');
  end;
end;

procedure TFrmPrincipal.btnExcluirCategoriasClick(Sender: TObject);
begin
  try
    try
      mCardapio.Lines.Clear;
      if not(UClassIfood.VerificarToken) then
        exit;
      if Trim(DMIFOOD.fdqryTB_IFOOD_CONFIFOOD_MERCHANTID.AsString) = '' then
        raise Exception.Create('Falta informar o código do restaurante no campo MerchantId');

      if MessageDlg('Você tem certeza que deseja excluir todas categorias?', mtConfirmation, [mbYes, mbNo], 0) <> mrYes then
        Exit;

      if not(DMIFOOD.fdmtbCategorias.Active) then
      begin
        UClassIfood.ListarCatalogo();
        UClassIfood.ListarCategoria();
      end;
      UclassIfood.ExcluirTodasCategorias;
      UClassIfood.ListarCategoria();
    except
      On E: Exception do
      begin
        MessageDlg(E.Message, mtWarning, [mbOk], 0);
      end;
    end;
  finally
    GravarLog('Excluir Categorias');
  end;
end;

procedure TFrmPrincipal.btnExcluirInterrupcaoClick(Sender: TObject);
begin
  try
    if (Length(Trim(vInterrupcaoID)) = 0) then
      raise Exception.Create('ID de Interrupção não encontrado');
    if not(UClassIfood.VerificarToken) then
      exit;

    if MessageDlg('Você tem certeza que deseja excluir a Pausa Programada?', mtConfirmation, [mbYes, mbNo], 0) <> mrYes then
        Exit;

    if (UClassIfood.ExcluirInterrupcao(vInterrupcaoID)) then
      CarregarStatusRestaurante;

  except
    On E: Exception do
    begin
      ShowMessage(E.Message);
      mRetorno.Lines.Append(IntToStr(DMIFOOD.MyiFood.RetornoUltReq.Codigo) + ' - ' +
        DMIFOOD.MyiFood.RetornoUltReq.Retorno);
    end;
  end;
end;

procedure TFrmPrincipal.btnExcluirProdutosClick(Sender: TObject);
begin
  try
    if not(UClassIfood.VerificarToken) then
      exit;

    if MessageDlg('Você tem certeza que deseja excluir todos produtos?', mtConfirmation, [mbYes, mbNo], 0) <> mrYes then
        Exit;

    UClassIfood.ExcluirTodosProdutos;
    UClassIfood.ExcluirGruposAdicionais;
  except
    On E: Exception do
    begin
      ShowMessage(E.Message);
      mRetorno.Lines.Append(IntToStr(DMIFOOD.MyiFood.RetornoUltReq.Codigo) + ' - ' +
        DMIFOOD.MyiFood.RetornoUltReq.Retorno);
    end;
  end;
end;

procedure TFrmPrincipal.btnFecharClick(Sender: TObject);
begin
  FrmPrincipal.Hide;
  trycnm.Visible := True;
  trycnm.BalloonHint := 'Clique Aqui para Abrir o IFOOD';
  trycnm.ShowBalloonHint;
end;

procedure TFrmPrincipal.btnFecharRestauranteClick(Sender: TObject);
var
  status, Motivo: string;
  ok: Boolean;
begin
  try
    if Trim(DMIFOOD.fdqryTB_IFOOD_CONFIFOOD_MERCHANTID.AsString) = '' then
      raise Exception.Create('Falta informar o código do restaurante no campo MerchantId');

    if not(InputQuery('Fechar Restaurante', 'Motivo', Motivo)) then
      Exit;
    if Motivo = '' then
       raise Exception.Create('Motivo para fechamento deve ser informado.');

    if DMIFOOD.MyiFood.RestauranteAlterarStatus(sfIndisponivel, Motivo)
    then
      mLoja.Lines.Text := 'Status do restaurante fechado com sucesso'
    else
      raise Exception.Create(DMIFOOD.MyiFood.GetRetorno);
  except
    On E: Exception do
    begin
      ShowMessage(E.Message);
      mRetorno.Lines.Append(IntToStr(DMIFOOD.MyiFood.RetornoUltReq.Codigo) + ' - ' +
        DMIFOOD.MyiFood.RetornoUltReq.Retorno);
    end;
  end;
end;

procedure TFrmPrincipal.btnFiltrarClick(Sender: TObject);
var
  ObjPedidoVenda: TPedidoVenda;
begin
  inherited;
  ObjPedidoVenda := TPedidoVenda.Create;
  try
    case (cbbStatus.ItemIndex) of
      0 : ObjPedidoVenda.PevStatus := EmptyStr;
      1 : ObjPedidoVenda.PevStatus := 'A';
      2 : ObjPedidoVenda.PevStatus := 'O';
      3 : ObjPedidoVenda.PevStatus := 'G';
      4 : ObjPedidoVenda.PevStatus := 'F';
      5 : ObjPedidoVenda.PevStatus := 'C';
      6 : ObjPedidoVenda.PevStatus := 'B';
      7 : ObjPedidoVenda.PevStatus := 'D';
      8 : ObjPedidoVenda.PevStatus := 'U';
    end;

    case (cbbSituacao.ItemIndex) of
      0 : ObjPedidoVenda.PevStatusDelivery := 'TODOS';
      1 : ObjPedidoVenda.PevStatusDelivery := EmptyStr;
      2 : ObjPedidoVenda.PevStatusDelivery := 'A';
      3 : ObjPedidoVenda.PevStatusDelivery := 'I';
      4 : ObjPedidoVenda.PevStatusDelivery := 'P';
      5 : ObjPedidoVenda.PevStatusDelivery := 'S';
      6 : ObjPedidoVenda.PevStatusDelivery := 'E';
      7 : ObjPedidoVenda.PevStatusDelivery := 'T';
      8 : ObjPedidoVenda.PevStatusDelivery := 'F';
    end;

    case (cbbTipoData.ItemIndex) of
      0 : ObjPedidoVenda.PevTipoData := 'E';
      1 : ObjPedidoVenda.PevTipoData := 'F';
    end;

    ObjPedidoVenda.PevDtInicial        := edtDataInicial.Date;
    ObjPedidoVenda.PevDtFinal          := edtDataFinal.Date;

    UClassPedidoVenda.FiltrarQueryEntrega(ObjPedidoVenda);
  finally
    FreeAndNil(ObjPedidoVenda);
  end;
end;

procedure TFrmPrincipal.btnFiltrarEventosClick(Sender: TObject);
begin
  UClassIfood.FiltrarTodosEventos(edtDtinicialEvento.Date, edtDtFinalEvento.Date);
end;

procedure TFrmPrincipal.btnIncluirInterrupcaoClick(Sender: TObject);
var
  vInicio, vFinal: TDateTime;
begin
  Application.CreateForm(TFrmInterrupcao, FrmInterrupcao);
  try
    if (FrmInterrupcao.ShowModal = mrOK) then
    begin
      vInicio := FrmInterrupcao.edtDtInicio.Date + FrmInterrupcao.cxtmdtHrInicio.Time;
      vFinal := FrmInterrupcao.edtDtFim.Date + FrmInterrupcao.cxtmdtHrFim.Time;

      if (UClassIfood.IncluirInterrupcao(FrmInterrupcao.edtMotivo.Text, vInicio, vFinal)) then
      begin
        UClassIfood.ListarInterrupcoes;
      end;
    end;
  finally
    FreeAndNil(FrmInterrupcao);
  end;
end;

procedure TFrmPrincipal.btnLimparClick(Sender: TObject);
begin
  if DMIFOOD.cdsPolling.IsEmpty then
    exit;
  if DMIFOOD.cdsPolling.RecordCount > 0 then
  begin
    tPolling.Enabled := False;
    if MessageDlg('Você tem certeza que deseja limpar a fila de eventos pendentes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
    begin
      if (UClassIfood.EnviarConfirmacaoEventos) then
      begin
        // Deleta do dataset os dados que já estão preenchidos
        DMIFOOD.cdsPolling.Close;
        DMIFOOD.cdsPolling.CreateDataSet;
      end
      else
        pgMenu.ActivePage := tbRetorno;

      // Coloca o retorno do envio no memo
      mRetorno.Lines.Append(IntToStr(DMIFOOD.MyiFood.RetornoUltReq.Codigo) + ' - ' + DMIFOOD.MyiFood.RetornoUltReq.Retorno);
    end;
    if (DMIFOOD.fdqryTB_IFOOD_CONFIFOOD_MONITORAR.Asinteger > 0) then
      tPolling.Enabled := True;
  end;
end;

procedure TFrmPrincipal.btnListaCategoriasClick(Sender: TObject);
begin
  try
    mCardapio.Lines.Clear;
    if not(UClassIfood.VerificarToken) then
      exit;

    UClassIfood.ListarCatalogo();
    UClassIfood.ListarCategoria();
  except
    On E: Exception do
    begin
      ShowMessage(E.Message);
      mRetorno.Lines.Append(IntToStr(DMIFOOD.MyiFood.RetornoUltReq.Codigo) + ' - ' +
        DMIFOOD.MyiFood.RetornoUltReq.Retorno);
    end;
  end;
end;

procedure TFrmPrincipal.btnListarComplementosClick(Sender: TObject);
var
  SkuId: string;
begin
  try
    if not(UClassIfood.VerificarToken) then
      exit;
    if Trim(DMIFOOD.fdqryTB_IFOOD_CONFIFOOD_MERCHANTID.AsString) = '' then
      raise Exception.Create('Falta informar o código do restaurante no campo MerchantId');

    if Trim(DMIFOOD.fdmtbProdutosid.AsString) = '' then
    begin
      raise Exception.Create('Nenhuma categoria selecionada');
      DMIFOOD.fdmtbProdutos.EmptyDataSet;
    end;

    grpComplementos.Caption := 'Complementos do produto ' + DMIFOOD.fdmtbProdutosexternalCode.AsString + ' - ' + DMIFOOD.fdmtbProdutosname.AsString;

    if DMIFOOD.MyiFood.CardapioSubItemListar(DMIFOOD.fdmtbProdutosid.AsString) then
      mCardapio.Lines.Text := DMIFOOD.MyiFood.GetRetorno
    else
      raise Exception.Create(DMIFOOD.MyiFood.GetRetorno);

    JsonToDataset(DMIFOOD.fdmtbCategoriaComplementos, mCardapio.Lines.Text);
  except
    On E: Exception do
    begin
      ShowMessage(E.Message);
      mRetorno.Lines.Append(IntToStr(DMIFOOD.MyiFood.RetornoUltReq.Codigo) + ' - ' + DMIFOOD.MyiFood.RetornoUltReq.Retorno);
    end;
  end;
end;

procedure TFrmPrincipal.btnListarInterrupcoesClick(Sender: TObject);
begin
  try
    if not(UClassIfood.VerificarToken) then
      exit;

    UClassIfood.ListarInterrupcoes();
  except
    On E: Exception do
    begin
      ShowMessage(E.Message);
      mRetorno.Lines.Append(IntToStr(DMIFOOD.MyiFood.RetornoUltReq.Codigo) + ' - ' +
        DMIFOOD.MyiFood.RetornoUltReq.Retorno);
    end;
  end;
end;
procedure TFrmPrincipal.btnListarProdutosClick(Sender: TObject);
begin
  try
    mCardapio.Lines.Clear;
    if not(UClassIfood.VerificarToken) then
      exit;
    if Trim(DMIFOOD.fdqryTB_IFOOD_CONFIFOOD_MERCHANTID.AsString) = '' then
      raise Exception.Create('Falta informar o código do restaurante no campo MerchantId');

    if Trim(DMIFOOD.fdmtbCategoriasid.AsString) = '' then
    begin
      raise Exception.Create('Nenhuma categoria selecionada');
      DMIFOOD.fdmtbProdutos.EmptyDataSet;
    end;

//    if DMIFOOD.MyiFood.CardapioItemListar(DMIFOOD.fdqryTB_IFOOD_CONFIFOOD_MERCHANTID.AsString, DMIFOOD.fdmtbCategoriasid.AsString) then

    if DMIFOOD.MyiFood.CardapioCategoriaListar(DMIFOOD.fdmtbCatalogocatalogId.AsString, DMIFOOD.fdmtbCategoriasid.AsString) then
      mCardapio.Lines.Text := DMIFOOD.MyiFood.GetRetorno
    else
      raise Exception.Create(DMIFOOD.MyiFood.GetRetorno);

    grpProdutos.Caption := 'Produtos da categoria ' + DMIFOOD.fdmtbCategoriasexternalCode.AsString + ' - ' + DMIFOOD.fdmtbCategoriasname.AsString;

    JsonToDataset(DMIFOOD.fdmtbCategoriaProdutos, mCardapio.Lines.Text);
    JsonToDataset(DMIFOOD.fdmtbProdutos, DMIFOOD.fdmtbCategoriaProdutositems.AsString);
  except
    On E: Exception do
    begin
      grpProdutos.Caption := '';
      ShowMessage(E.Message);
      mRetorno.Lines.Append(IntToStr(DMIFOOD.MyiFood.RetornoUltReq.Codigo) + ' - ' + DMIFOOD.MyiFood.RetornoUltReq.Retorno);
    end;
  end;
end;

procedure TFrmPrincipal.btnRestauranteAbrirClick(Sender: TObject);
var
  sId, sIdUnavailability: string;
begin
  if not(InputQuery('Fechar restaurante', 'Id do restaurante (Id Longa)', sId))
  then
    exit;

  if not(InputQuery('Fechar restaurante', 'Id Unavailability',
    sIdUnavailability)) then
    exit;

  if DMIFOOD.MyiFood.RestauranteAbrir(sIdUnavailability) then
    mLoja.Lines.Text := 'O restaurante foi aberto com sucesso.'
  else
    mLoja.Lines.Text := IntToStr(DMIFOOD.MyiFood.RetornoUltReq.Codigo) + ' - ' +
      DMIFOOD.MyiFood.RetornoUltReq.Retorno;
end;

procedure TFrmPrincipal.btnRestauranteFecharClick(Sender: TObject);
var
  sId, sMotivo, sMinutos: string;
begin
  if not(InputQuery('Fechar restaurante', 'Id do restaurante (Id Longa)', sId))
  then
    exit;

  if not(InputQuery('Fechar restaurante', 'Motivo', sMotivo)) then
    exit;

  if not(InputQuery('Fechar restaurante', 'Minutos', sMinutos)) then
    exit;

  if DMIFOOD.MyiFood.RestauranteFechar(sId, sMotivo, StrToIntDef(sMinutos, 15)) then
  begin
    mLoja.Lines.Text := 'O restaurante foi fechado com sucesso.';
  end
  else
    mLoja.Lines.Text := IntToStr(DMIFOOD.MyiFood.RetornoUltReq.Codigo) + ' - ' +
      DMIFOOD.MyiFood.RetornoUltReq.Retorno;
end;

procedure TFrmPrincipal.btnRestauranteVisualizarDetalhesClick(Sender: TObject);
var
  vTemp: String;
  fdmtbRestaurante: TFDMemTable;
begin
  if DMIFOOD.MyiFood.BuscarRestaurante() then
  begin
    vTemp := DMIFOOD.MyiFood.GetRetorno;

    fdmtbRestaurante:= TFDMemTable.Create(nil);
    try
      JsonToDataset(fdmtbRestaurante, vTemp);
      mLoja.Lines.Clear;
      with mLoja.Lines, fdmtbRestaurante do
      begin
        Add('ID: ' + FieldByName('id').AsString);
        Add('Nome: ' + FieldByName('name').AsString);
        Add('corporateName: ' + FieldByName('name').AsString);
        Add('description: ' + FieldByName('name').AsString);
        Add('averageTicket: ' + FieldByName('averageTicket').AsString);
        Add('exclusive: ' + FieldByName('exclusive').AsString);
        Add('type: ' + FieldByName('exclusive').AsString);
        Add('status: ' + FieldByName('status').AsString);
        Add('Existem mais campos que podem ser visualizados...');

        Add('...................................................');
        Add(IntToStr(DMIFOOD.MyiFood.RetornoUltReq.Codigo) + ' - ' +
        DMIFOOD.MyiFood.RetornoUltReq.Retorno);
      end;
    finally
      FreeAndNil(fdmtbRestaurante);
    end;
  end
  else
  begin
    mLoja.Lines.Text := IntToStr(DMIFOOD.MyiFood.RetornoUltReq.Codigo) + ' - ' + DMIFOOD.MyiFood.RetornoUltReq.Retorno;
    mRetorno.Lines.Append(IntToStr(DMIFOOD.MyiFood.RetornoUltReq.Codigo) + ' - ' + DMIFOOD.MyiFood.RetornoUltReq.Retorno);
  end;
end;

procedure TFrmPrincipal.btnStatusClick(Sender: TObject);
begin
  CarregarStatusRestaurante();
end;

procedure TFrmPrincipal.btnVisualizarPedidoClick(Sender: TObject);
begin
  try
    UClassIfood.DetalharPedido(DMPedidoVenda.fdqryLISTA_PEDIDO_ENTREGARPFD_CORRELATIORID.AsString);
  except
    On E: Exception do
    begin
      MessageDlg(E.Message, mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmPrincipal.CarregarStatusRestaurante;
var
  vStatus: TRestauranteStatus;
begin
  vStatus := UClassIfood.BuscarStatusRestaurante();
  try
    edtStatusLoja.Text := vStatus.FTitulo;
    if (vStatus.FStatus = 'OK') then
      edtStatusLoja.StyleDisabled.Color := $00C1FF84
    else
    if (vStatus.FStatus = 'WARNING') then
      edtStatusLoja.StyleDisabled.Color := $0000EAEA
    else
    if (vStatus.FStatus = 'CLOSED') then
      edtStatusLoja.StyleDisabled.Color := clGray
    else
    if (vStatus.FStatus = 'ERROR') then
      edtStatusLoja.StyleDisabled.Color := clRed;

    lblMotivo.Caption := iif(vStatus.FSubTitulo <> EmptyStr, vStatus.FSubTitulo + '. ', '') +
                         iif(vStatus.FDescricaoHorario <> EmptyStr, vStatus.FDescricaoHorario + '. ', '') +
                         iif(vStatus.FDescricao <> EmptyStr, vStatus.FDescricao + '. ', '');

    vInterrupcaoID := vStatus.FInterrupcaoID;

    btnExcluirInterrupcao.Visible := ((vStatus.FStatus <> 'OK') and (vStatus.FReabrir));
  finally
    FreeAndnil(vStatus);
  end;
end;

procedure TFrmPrincipal.btnExcluirInterrupcoesClick(Sender: TObject);
begin
  try
    if not(UClassIfood.VerificarToken) then
      exit;

    if MessageDlg('Você tem certeza que deseja excluir as Interrupções selecionadas?', mtConfirmation, [mbYes, mbNo], 0) <> mrYes then
        Exit;

    if (UClassIfood.ExcluirInterrupcoesSelecionadas(cxgrdbtblvwInterrupcoes)) then
    begin
      BuscarPedidos;
      CarregarStatusRestaurante;
    end;

    UClassIfood.ListarInterrupcoes();
  except
    On E: Exception do
    begin
      ShowMessage(E.Message);
      mRetorno.Lines.Append(IntToStr(DMIFOOD.MyiFood.RetornoUltReq.Codigo) + ' - ' +
        DMIFOOD.MyiFood.RetornoUltReq.Retorno);
    end;
  end;
end;

procedure TFrmPrincipal.cxgrdblytvwCategoriasFocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
  if (DMIFOOD.fdmtbProdutos.Active) then
    DMIFOOD.fdmtbProdutos.EmptyDataSet;
  if (DMIFOOD.fdmtbCategoriaComplementos.Active) then
    DMIFOOD.fdmtbCategoriaComplementos.EmptyDataSet;
  if (DMIFOOD.fdmtbComplementos.Active) then
    DMIFOOD.fdmtbComplementos.EmptyDataSet;

  grpProdutos.Caption := 'Produtos da categoria ' + DMIFOOD.fdmtbCategoriasexternalCode.AsString + ' - ' + DMIFOOD.fdmtbCategoriasname.AsString;
  JsonToDataset(DMIFOOD.fdmtbProdutos, DMIFOOD.fdmtbCategoriasitems.AsString);
end;

procedure TFrmPrincipal.cxgrdblytvwProdutosFocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
  if (DMIFOOD.fdmtbCategoriaComplementos.Active) then
    DMIFOOD.fdmtbCategoriaComplementos.EmptyDataSet;
  if (DMIFOOD.fdmtbComplementos.Active) then
    DMIFOOD.fdmtbComplementos.EmptyDataSet;

  grpComplementos.Caption := 'Complementos do produto ' + DMIFOOD.fdmtbProdutosexternalCode.AsString + ' - ' + DMIFOOD.fdmtbProdutosname.AsString;
  JsonToDataset(DMIFOOD.fdmtbCategoriaComplementos, DMIFOOD.fdmtbProdutosoptionGroups.AsString);
end;

procedure TFrmPrincipal.cxgrdbtblvwCategoriaComplementosFocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
  if (DMIFOOD.fdmtbComplementos.Active) then
    DMIFOOD.fdmtbComplementos.EmptyDataSet;
  JsonToDataset(DMIFOOD.fdmtbComplementos, DMIFOOD.fdmtbCategoriaComplementosoptions.AsString);
end;

procedure TFrmPrincipal.cxgrdCadastroDBTableView1PEV_STATUS_DELIVERYCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  try
    if not(DMPedidoVenda.fdqryLISTA_PEDIDO_ENTREGAR.Active) then
      exit;
    if (AViewInfo.GridRecord.Values[cxgrdCadastroDBTableView1PEV_STATUS_DELIVERY.Index] = 'A')  then
    begin
      ACanvas.Canvas.Brush.Color := clWhite;
      ACanvas.Canvas.Font.Color := clNavy;
      ACanvas.Canvas.Font.Style := [fsBold];
    end
    else
    if (AViewInfo.GridRecord.Values[cxgrdCadastroDBTableView1PEV_STATUS_DELIVERY.Index] = 'F')  then
    begin
      ACanvas.Canvas.Brush.Color := clBlack;
      ACanvas.Canvas.Font.Color := clWhite;
      ACanvas.Canvas.Font.Style := [fsBold];
    end
    else
    if (AViewInfo.GridRecord.Values[cxgrdCadastroDBTableView1PEV_STATUS_DELIVERY.Index] = 'I')  then
    begin
      ACanvas.Canvas.Brush.Color := $004AA5FF;
      ACanvas.Canvas.Font.Color := clBlack;
      ACanvas.Canvas.Font.Style := [fsBold];
    end
    else
    if (AViewInfo.GridRecord.Values[cxgrdCadastroDBTableView1PEV_STATUS_DELIVERY.Index] = 'P')  then
    begin
      ACanvas.Canvas.Brush.Color := $0000EAEA;
      ACanvas.Canvas.Font.Color := clBlack;
      ACanvas.Canvas.Font.Style := [fsBold];
    end
    else
    if (AViewInfo.GridRecord.Values[cxgrdCadastroDBTableView1PEV_STATUS_DELIVERY.Index] = 'E')  then
    begin
      ACanvas.Canvas.Brush.Color := $00C1FF84;
      ACanvas.Canvas.Font.Color := clBlack;
      ACanvas.Canvas.Font.Style := [fsBold];
    end
    else
    if (AViewInfo.GridRecord.Values[cxgrdCadastroDBTableView1PEV_STATUS_DELIVERY.Index] = 'R')  then
    begin
      ACanvas.Canvas.Brush.Color := clGray;
      ACanvas.Canvas.Font.Color := clBlack;
      ACanvas.Canvas.Font.Style := [fsBold];
    end
    else
    if (AViewInfo.GridRecord.Values[cxgrdCadastroDBTableView1PEV_STATUS_DELIVERY.Index] = 'S')  then
    begin
      ACanvas.Canvas.Brush.Color := clMaroon;
      ACanvas.Canvas.Font.Color := clWhite;
      ACanvas.Canvas.Font.Style := [fsBold];
    end
    else
    if (AViewInfo.GridRecord.Values[cxgrdCadastroDBTableView1PEV_STATUS_DELIVERY.Index] = 'T')  then
    begin
      ACanvas.Canvas.Brush.Color := $00FF8000;
      ACanvas.Canvas.Font.Color := clBlack;
      ACanvas.Canvas.Font.Style := [fsBold];
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro('Erro ao pintar comanda: ' + E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmPrincipal.Entregar1Click(Sender: TObject);
begin
  AbrirAlterarEntrega('E');
end;

procedure TFrmPrincipal.Entregue1Click(Sender: TObject);
begin
  AbrirAlterarEntrega('T');
end;

procedure TFrmPrincipal.FecharIntegraoIFOOD1Click(Sender: TObject);
begin
   Self.Close;
end;

procedure TFrmPrincipal.Finalizado1Click(Sender: TObject);
begin
  AbrirAlterarEntrega('F');
end;

procedure TFrmPrincipal.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  DMIFOOD.fdqryTB_IFOOD_CONF.Close;
end;

procedure TFrmPrincipal.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if (MessageDlg('Certeza que deseja fechar o sistema', mtConfirmation, mbYesNo, 0) = mrYes) then
    CanClose := True
  else
    CanClose := False;
end;

procedure TFrmPrincipal.FormCreate(Sender: TObject);
var
  handle: Thandle;
begin
  tPolling.Enabled := False;
  if TGlobal.GetInstance.AbrirLoginSistema(Self) then
  begin
    statStatus.Panels[1].Text := 'Versão: ' + TGlobal.GetInstance.VersaoExe;
  end
  else
  begin
    Application.Terminate;
    KillTask(Application.ExeName);
  end;
end;

procedure TFrmPrincipal.FormShow(Sender: TObject);
begin
  try
    tbPedido.TabVisible := False;
    tbLoja.TabVisible := False;
    UClassIfood.AbrirIFoodConf;
    UClassIfood.AbrirListaEventos;
    UClassPedidoVenda.AbrirQueryConfPedido;
    pgMenu.ActivePage := tbFila;
    pgcEventos.ActivePage := tsNovos;
    btnFiltrar.Click;


    if (DMIFOOD.fdqryTB_IFOOD_CONF.RecordCount > 0) then
      IniciarIfood;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;
procedure TFrmPrincipal.GravarLog(pComando: String);
begin
  mRetorno.Lines.Append(pComando + ' - ' + DateTimeToStr(getNow) + SLineBreak +
                        IntToStr(DMIFOOD.MyiFood.RetornoUltReq.Codigo) + ' - ' + DMIFOOD.MyiFood.RetornoUltReq.Retorno + sLineBreak);
end;

procedure TFrmPrincipal.IniciarIfood;
begin
  if (UClassIfood.VerificarToken()) then
  begin
    if (DMIFOOD.fdqryTB_IFOOD_CONFIFOOD_MONITORAR.Asinteger > 0) then
    begin
      lblBuscarPedidos.Caption := 'Pedidos estão sendo capturados a cada ' + DMIFOOD.fdqryTB_IFOOD_CONFIFOOD_MONITORAR.AsString + ' segundos.';
      vSegParaPolling := DMIFOOD.fdqryTB_IFOOD_CONFIFOOD_MONITORAR.Asinteger;
      tPolling.Enabled := True;
    end
    else
      lblBuscarPedidos.Caption := 'Pedidos não estão sendo capturados automaticamente.';

    if not(UClassIfood.IniciarIFOOD) then
      exit;

    UClassIfood.BuscarPedidos();
    UClassIfood.EnviarConfirmacaoEventos;

    Sleep(2000);
    CarregarStatusRestaurante;

    if (DMIFOOD.fdqryIFOOD_EVENTOS.Locate('IFE_FULLCODE', 'PLACED', [])) then
    begin
      if FileExists(ExtractFilePath(Application.ExeName)+'\alerta.wav') then
      begin
        SndPlaySound(pWideChar(ExtractFilePath(Application.ExeName)+'\alerta.wav'),SND_ASYNC);
      end;
    end;
  end
  else
  begin
    statStatus.Panels[0].Text := 'Token não encontrado.';
  end;
end;

procedure TFrmPrincipal.IniciarPreparo1Click(Sender: TObject);
begin
  AbrirAlterarEntrega('I');
end;

procedure TFrmPrincipal.mniConsultarEntrega1Click(Sender: TObject);
begin
  try
    UClassPedidoVenda.ConsultarEntrega(cxgrdCadastroDBTableView1);
  except
    On E: Exception do
    begin
      MessageDlg(E.Message, mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmPrincipal.mniItensPreparo1Click(Sender: TObject);
begin
  if (DMPedidoVenda.fdqryLISTA_PEDIDO_ENTREGARPEV_ID.AsInteger > 0) then
    UClassPedidoVenda.ImprimirItensPedido(DMPedidoVenda.fdqryLISTA_PEDIDO_ENTREGARPEV_ID.AsInteger);
end;

procedure TFrmPrincipal.mniPedido1Click(Sender: TObject);
begin
  if (DMPedidoVenda.fdqryLISTA_PEDIDO_ENTREGARPEV_ID.AsInteger > 0) then
    UClassPedidoVenda.ImprimirPedido(DMPedidoVenda.fdqryLISTA_PEDIDO_ENTREGARPEV_ID.AsInteger);
end;

procedure TFrmPrincipal.mniSolicitarEntregador1Click(Sender: TObject);
begin
  AbrirAlterarEntrega('S');
end;

procedure TFrmPrincipal.Pronto1Click(Sender: TObject);
begin
  AbrirAlterarEntrega('P');
end;

procedure TFrmPrincipal.SolicitarEntregador;
begin
 if (MessageDlg('Certeza que deseja solicitar entregador?', mtInformation, mbYesNo, 0) <> mrYes) then
      exit;

  if (UClassPedidoVenda.SolicitarEntregador(cxgrdCadastroDBTableView1)) then
  begin
    MessageDlg('Entregadores Solicitados com sucesso.', mtInformation, [mbok], 0);
  end;
end;

procedure TFrmPrincipal.tPollingTimer(Sender: TObject);
begin
  statStatus.Panels[0].Text := 'Faltam ' + IntToStr(vSegParaPolling) + ' segundos para próximo polling';
  vSegParaPolling := vSegParaPolling - 1;

  if (vSegParaPolling = - 1) then
  begin
    statStatus.Panels[0].Text := 'Fazendo polling';
    if (UClassIfood.VerificarToken()) then
    begin
      tPolling.Enabled := False;
      try
        if (UClassIfood.BuscarPedidos()) then
          begin
          DMPedidoVenda.fdqryLISTA_PEDIDO_ENTREGAR.Refresh;
           trycnm.Visible := True;
           trycnm.BalloonHint := 'Atenção! Novo Pedido do IFOOD!';
           trycnm.ShowBalloonHint;
          end;
        UClassIfood.EnviarConfirmacaoEventos;
        CarregarStatusRestaurante;
      finally
        vSegParaPolling := DMIFOOD.fdqryTB_IFOOD_CONFIFOOD_MONITORAR.Asinteger;
//        tPolling.Interval := DMIFOOD.fdqryTB_IFOOD_CONFIFOOD_MONITORAR.Asinteger * 1000;
        // Deve ser rodado a cada 30 segundos. Menos que isso pode ser bloqueado pelo iFood
        tPolling.Enabled := True;
      end;
    end;
  end;

end;

procedure TFrmPrincipal.trycnmBalloonClick(Sender: TObject);
begin
   FrmPrincipal.Show;
end;

procedure TFrmPrincipal.trycnmClick(Sender: TObject);
begin
    FrmPrincipal.Show;
end;

end.
