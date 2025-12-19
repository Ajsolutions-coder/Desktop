unit UManPedidoLocacao;

interface

uses
  Winapi.Windows, System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons, Vcl.Graphics,
  Vcl.ExtCtrls,
  cxContainer, cxEdit,
  Data.DB, cxGridLevel,
  cxGridDBTableView, cxGrid, cxMemo,
  cxDBEdit, JvDBControls, JvCombobox,
  JvDBCombobox, Vcl.Mask, cxTextEdit, UManClienteLocacao, UDMCliente, UManVendedor, UManFormaPagto,
  UManTransportador, UDMTransportador, UClassTransportador, UClassNaturezaOperacao,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, cxDBData,
  cxImageComboBox, Vcl.ImgList, dxGDIPlusClasses, cxGridCustomTableView,
  cxGridTableView, cxGridCustomView, JvToolEdit, JvExStdCtrls, JvBaseEdits,
  cxCurrencyEdit, JvExMask, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  dxSkinscxPCPainter, cxGridBandedTableView, cxCheckBox, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  Vcl.Menus, cxGridCustomPopupMenu, cxGridPopupMenu, cxGridExportLink, Winapi.ShellAPI,
  System.ImageList, Vcl.DBCtrls, dxSkinMetropolis, dxSkinMetropolisDark,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinsdxBarPainter,
  dxSkinsdxRibbonPainter, cxButtons, UClassEndereco, UDMEndereco, UManEndereco,
  cxCalendar, cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, UClassGlobal, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxDateRanges, dxScrollbarAnnotations,
  dxBarBuiltInMenu;

type
  TFrmManPedidoLocacao = class(TFrmManPadrao)
    pnlTotais: TPanel;
    grpTotalizadores: TGroupBox;
    lbl13: TLabel;
    dbedtFC_TOTAL_NOTA: TcxDBCurrencyEdit;
    tsItens: TTabSheet;
    pnlItens: TPanel;
    pnlTituloItens: TPanel;
    dbedtNFI_PRODUTO: TcxDBTextEdit;
    dbedtNFI_DESCRICAO: TcxDBTextEdit;
    cxgrdItensPedido: TcxGrid;
    cxgrdbtblvwItens: TcxGridDBTableView;
    cxgrdlvl1: TcxGridLevel;
    lbl10: TLabel;
    dbedtPEV_VALOR_DESCONTO: TcxDBCurrencyEdit;
    dbedtFC_PEDIDO_SUBTOTAL: TcxDBCurrencyEdit;
    lbl32: TLabel;
    grpCabecalho: TGroupBox;
    lbl11: TLabel;
    lbl12: TLabel;
    lbl20: TLabel;
    dbedtPEV_DT_ENTREGA: TJvDBDateEdit;
    dbcbbPEV_STATUS: TJvDBComboBox;
    dbedtPEV_ID: TcxDBTextEdit;
    lbl5: TLabel;
    dbedtPEV_DT_EMISSAO: TJvDBDateEdit;
    lbl35: TLabel;
    dbedtPEV_DT_FATURAMENTO: TJvDBDateEdit;
    cxgrdbclmnItensPEVI_SEQUENCIA: TcxGridDBColumn;
    cxgrdbclmnItensPEVI_PRODUTO: TcxGridDBColumn;
    cxgrdbclmnItensPEVI_QUANTIDADE: TcxGridDBColumn;
    cxgrdbclmnItensPEVI_UN_VENDA: TcxGridDBColumn;
    cxgrdbclmnItensPEVI_VALOR_UNITARIO: TcxGridDBColumn;
    cxgrdbclmnItensPEVI_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdbclmnItensPEVI_DESCRICAO: TcxGridDBColumn;
    cxgrdbtblvwItensPEVI_VALOR_TOTAL: TcxGridDBColumn;
    tsAuditoria: TTabSheet;
    pnlAuditoria: TPanel;
    pnlLegenda: TPanel;
    grpLegenda: TGroupBox;
    img7: TImage;
    img1: TImage;
    img2: TImage;
    img3: TImage;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    tsFinanceiro: TTabSheet;
    pnlFinanceiro: TPanel;
    grpAVista: TGroupBox;
    pnlControleRec2: TPanel;
    cxgrdRecebimentos2: TcxGrid;
    cxgrdbtblvw2: TcxGridDBTableView;
    cxgrdbclmn1: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw2REC_ID: TcxGridDBColumn;
    cxgrdbclmn2: TcxGridDBColumn;
    cxgrdbclmn3: TcxGridDBColumn;
    cxgrdbclmn4: TcxGridDBColumn;
    cxgrdbclmn5: TcxGridDBColumn;
    cxgrdlvl2: TcxGridLevel;
    grpRecebimentos: TGroupBox;
    btnAlterarMarca: TSpeedButton;
    btnIncluirMarca: TSpeedButton;
    pnlRecebimento: TPanel;
    cxgrdRecebimentos: TcxGrid;
    cxgrdbtblvwRecebimentosDBTableView1: TcxGridDBTableView;
    cxgrdbclmnRecebimentosDBTableView1REC_STATUS: TcxGridDBColumn;
    cxgrdbclmnRecebimentosDBTableView1REC_ID: TcxGridDBColumn;
    cxgrdbclmnRecebimentosDBTableView1REC_DOCUMENTO: TcxGridDBColumn;
    cxgrdbclmnRecebimentosDBTableView1REC_DT_VENCIMENTO: TcxGridDBColumn;
    cxgrdbclmnRecebimentosDBTableView1REC_VALOR: TcxGridDBColumn;
    cxgrdbclmnRecebimentosDBTableView1VALOR_ABERTO: TcxGridDBColumn;
    cxgrdlvlRecebimentosLevel1: TcxGridLevel;
    pnlControleRecebimentos: TPanel;
    lbl43: TLabel;
    lbl44: TLabel;
    lbl45: TLabel;
    lbl46: TLabel;
    dbedtPEV_VALOR_TOTAL2: TcxDBCurrencyEdit;
    dbedtFC_VALOR_RECEBER_APRAZO: TcxDBCurrencyEdit;
    dbedtPEV_VALOR_TOTAL_RECEBIDO: TcxDBCurrencyEdit;
    dbedtPEV_VALOR_RECEBER_AVISTA: TcxDBCurrencyEdit;
    btnBoleto: TBitBtn;
    cxGrid1: TcxGrid;
    cxgrdbtblvw1: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView1AUD_ACAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AUD_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1AUD_TABELA_DESC: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1AUD_DESC_REGISTRO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AUD_USUARIO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    cxgrdbtblvwCadastroDBTableView2: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView2AUDI_CAMPO_DESC: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2AUDI_VALOR_ANTIGO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2AUDI_VALOR_NOVO: TcxGridDBColumn;
    cxGridLevel3: TcxGridLevel;
    cxgrdlvlCadastroLevel2: TcxGridLevel;
    cxgrdbndtblvwItensPedidoBandedTableView1: TcxGridBandedTableView;
    cxgrdbclmnItensPEVI_SELECIONADO: TcxGridDBColumn;
    cxgrdbclmnItensPEVI_TIPO_PRODUTO: TcxGridDBColumn;
    cxGridPopupMenu1: TcxGridPopupMenu;
    pmOpcoes: TPopupMenu;
    Exportar1: TMenuItem;
    ImprimirDados: TMenuItem;
    ExportarrExcel: TMenuItem;
    ExportarTexto1: TMenuItem;
    ExportarHTML: TMenuItem;
    ExpandirAgrupamentos1: TMenuItem;
    FecharGrupos1: TMenuItem;
    SalvarGrade1: TMenuItem;
    RestaurarGradeDefault1: TMenuItem;
    ilImagem: TImageList;
    dxComponentPrinter: TdxComponentPrinter;
    dxComponentPrinterLink1: TdxGridReportLink;
    btnOrcamento: TSpeedButton;
    lbl57: TLabel;
    btnDesmarcar: TBitBtn;
    btnMarcar: TBitBtn;
    lbl60: TLabel;
    gpbDadosLocalizacao: TGroupBox;
    lbl62: TLabel;
    dbedtLOC_PEDIDO: TDBEdit;
    lbl63: TLabel;
    dbedtLOC_DATA_HORA: TDBEdit;
    lbl64: TLabel;
    dbedtLOC_ENDERECO: TDBEdit;
    lbl65: TLabel;
    dbedtLOC_LATITUDE: TDBEdit;
    lbl66: TLabel;
    dbedtLOC_LONGITUDE: TDBEdit;
    lbl67: TLabel;
    pnlControlesItens: TPanel;
    btnVisualizarItem: TBitBtn;
    btnIncluirItem: TBitBtn;
    btnAlterarItem: TBitBtn;
    btnExcluirItem: TBitBtn;
    cxgrdbtblvwGrade: TcxGridDBTableView;
    cxgrdbtblvwGradePEVG_GRADE: TcxGridDBColumn;
    cxgrdbtblvwGradePEVG_QUANTIDADE: TcxGridDBColumn;
    cxgrdbtblvwGradeGRA_DESCRICAO: TcxGridDBColumn;
    cxStyleRepository1: TcxStyleRepository;
    cxStyle1: TcxStyle;
    cxgrdbtblvwItensPRD_REFERENCIA: TcxGridDBColumn;
    pgcInformacoes: TPageControl;
    tsObservacao: TTabSheet;
    pnlObservacoes: TPanel;
    dbmmoPEV_OBSERVACAO: TcxDBMemo;
    tsMsgBloqueio: TTabSheet;
    Panel5: TPanel;
    grpDadosLiberacao: TGroupBox;
    Label13: TLabel;
    Label14: TLabel;
    Label17: TLabel;
    dbedtPEV_USUARIO_LIBERACAO: TcxDBTextEdit;
    edtNomeUsuarioBloqueio: TcxTextEdit;
    dbedtPEV_DT_LIBERACAO: TcxDBTextEdit;
    dbmmoPEV_MENSAGEM_ALERTA: TcxDBMemo;
    pgcCliente: TPageControl;
    tsCliente: TTabSheet;
    pnlCliente: TPanel;
    lbl17: TLabel;
    btnAlterarCliente: TSpeedButton;
    btnIncluirCliente: TSpeedButton;
    dbedtPEV_CLIENTE: TJvDBComboEdit;
    tsLocalEntrega: TTabSheet;
    pnlLocalEntrega: TPanel;
    Label33: TLabel;
    Label34: TLabel;
    Label35: TLabel;
    Label36: TLabel;
    Label37: TLabel;
    Label38: TLabel;
    Label40: TLabel;
    Label52: TLabel;
    btnIncluirEnderecoEntrega: TSpeedButton;
    btnalterarEndereco: TSpeedButton;
    Label25: TLabel;
    dbedtPEV_ENDERECO_ENTREGA: TJvDBComboEdit;
    edtEntEndereco: TcxTextEdit;
    edtEntNumero: TcxTextEdit;
    edtEntCompl: TcxTextEdit;
    edtEntBairro: TcxTextEdit;
    edtEntCidade: TcxTextEdit;
    edtEntUF: TcxTextEdit;
    edtEntCodMunicipio: TcxTextEdit;
    edtEntCEP: TcxTextEdit;
    edtEntCNPJ: TcxTextEdit;
    TabSheet1: TTabSheet;
    Panel6: TPanel;
    dbmmoPEV_RELATO_CLIENTE: TcxDBMemo;
    lbl23: TLabel;
    lbl24: TLabel;
    lbl25: TLabel;
    lbl27: TLabel;
    lbl28: TLabel;
    lbl29: TLabel;
    lbl30: TLabel;
    lbl31: TLabel;
    Label10: TLabel;
    lbl9: TLabel;
    edtRazaoSocial: TcxDBTextEdit;
    edtNomeFantasiaApelido: TcxDBTextEdit;
    edtCNPJCPF: TcxDBTextEdit;
    edtIERG: TcxDBTextEdit;
    edtCEP: TcxDBTextEdit;
    edtUF: TcxDBTextEdit;
    edtCidade: TcxDBTextEdit;
    edtBairro: TcxDBTextEdit;
    edtNumero: TcxDBTextEdit;
    edtEndereco: TcxDBTextEdit;
    edtObservacao: TcxTextEdit;
    lbl26: TLabel;
    cxgrdbclmnPEVI_REFERENCIA: TcxGridDBColumn;
    pnl1: TPanel;
    lbl39: TLabel;
    lbl40: TLabel;
    edtDescricaoFormaPagto2: TcxTextEdit;
    dbedtPEV_FORMA_PAGAMENTO2: TJvDBComboEdit;
    pnl2: TPanel;
    lbl16: TLabel;
    lbl42: TLabel;
    lbl38: TLabel;
    lbl55: TLabel;
    lbl56: TLabel;
    dbedtPEV_VALOR_RECEBIDO_DINHEIRO: TJvDBCalcEdit;
    dbedtPEV_VALOR_RECEBIDO_CARTAO: TJvDBCalcEdit;
    dbedtPEV_VALOR_RECEBIDO_CREDITO: TJvDBCalcEdit;
    dbedtPEV_CAIXA: TJvDBComboEdit;
    edtNomeCaixa: TcxTextEdit;
    dbcbbPEV_STATUS1: TJvDBComboBox;
    btnLancarItens: TcxButton;
    btnDesbloquear: TcxButton;
    btnAplicarDesconto: TcxButton;
    btnAplicaAcrescimo: TcxButton;
    lbl8: TLabel;
    dbedtPEV_FORMA_PAGAMENTO: TJvDBComboEdit;
    btnIncluirFormaPagto: TSpeedButton;
    btnAlterarFormaPagto: TSpeedButton;
    edtDescricaoFormaPagto: TcxTextEdit;
    lbl6: TLabel;
    dbedtPEV_VENDEDOR: TJvDBComboEdit;
    btnIncluirVendedor: TSpeedButton;
    btnAlterarVendedor: TSpeedButton;
    edtVendedor: TcxTextEdit;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure dbedtPEV_CLIENTEExit(Sender: TObject);
    procedure dbedtPEV_CLIENTEButtonClick(Sender: TObject);
    procedure dbedtPEV_CLIENTEKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbedtPEV_VENDEDORExit(Sender: TObject);
    procedure dbedtPEV_VENDEDORKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbedtPEV_VENDEDORButtonClick(Sender: TObject);
    procedure dbedtPEV_FORMA_PAGAMENTOButtonClick(Sender: TObject);
    procedure dbedtPEV_FORMA_PAGAMENTOExit(Sender: TObject);
    procedure dbedtPEV_FORMA_PAGAMENTOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnLancarItensClick(Sender: TObject);
    procedure btnIncluirClienteClick(Sender: TObject);
    procedure btnAlterarClienteClick(Sender: TObject);
    procedure btnIncluirVendedorClick(Sender: TObject);
    procedure btnIncluirFormaPagtoClick(Sender: TObject);
    procedure btnAlterarVendedorClick(Sender: TObject);
    procedure btnAlterarFormaPagtoClick(Sender: TObject);
    procedure btnVisualizarItemClick(Sender: TObject);
    procedure btnIncluirItemClick(Sender: TObject);
    procedure btnAlterarItemClick(Sender: TObject);
    procedure btnExcluirItemClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnBoletoClick(Sender: TObject);
    procedure btnAplicarDescontoClick(Sender: TObject);
    procedure btnGerarOSClick(Sender: TObject);
    procedure pgcManutencaoChange(Sender: TObject);
    procedure dbedtPEV_CAIXAButtonClick(Sender: TObject);
    procedure dbedtPEV_CAIXAKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnIncluirEntregaClick(Sender: TObject);
    procedure btnExcluirEntregaClick(Sender: TObject);
    procedure dbedtPEV_FORMA_PAGAMENTOEnter(Sender: TObject);
    procedure btnImportarClick(Sender: TObject);
    procedure btnVisualizarOPClick(Sender: TObject);
    procedure btnExcluirOPClick(Sender: TObject);
    procedure SalvarGrade1Click(Sender: TObject);
    procedure RestaurarGradeDefault1Click(Sender: TObject);
    procedure ImprimirDadosClick(Sender: TObject);
    procedure ExportarrExcelClick(Sender: TObject);
    procedure ExportarTexto1Click(Sender: TObject);
    procedure ExportarHTMLClick(Sender: TObject);
    procedure ExpandirAgrupamentos1Click(Sender: TObject);
    procedure FecharGrupos1Click(Sender: TObject);
    procedure btnOrcamentoClick(Sender: TObject);
    procedure btnProducaoOPClick(Sender: TObject);
    procedure btnImprimirOPClick(Sender: TObject);
    procedure btnMarcarClick(Sender: TObject);
    procedure btnDesmarcarClick(Sender: TObject);
    procedure btnDesbloquearClick(Sender: TObject);
    procedure dbedtPEV_USUARIO_LIBERACAOPropertiesEditValueChanged(
      Sender: TObject);
    procedure btnAplicaAcrescimoClick(Sender: TObject);
    procedure edtPEV_DESP_ACESSORIAExit(Sender: TObject);
    procedure dbedtPEV_CLIENTEEnter(Sender: TObject);
    procedure dbchkPEV_ALTERAR_VOLUMEClick(Sender: TObject);
    procedure dbedtPEV_NATUREZA_OPERACAOEnter(Sender: TObject);
    procedure dbedtPEV_ENDERECO_ENTREGAExit(Sender: TObject);
    procedure dbedtPEV_ENDERECO_ENTREGAButtonClick(Sender: TObject);
    procedure btnIncluirEnderecoEntregaClick(Sender: TObject);
    procedure btnalterarEnderecoClick(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string; pSituacao: string): Boolean;
    procedure AjustarControlesTela(pSituacao: String);

    procedure CarregarDadosCliente();
    procedure CarregarDadosFormaPagto();
    procedure CarregarDadosVendedor();
    procedure CarregarDadosLocalEntrega();
    procedure CarregarDadosCaixa();
    procedure CarregarDadosUsuario();
    procedure AbrirFormularioManutencaoItem;
    procedure AbrirFormularioManutencaoEntrega;
    procedure AbrirFormularioManutencaoOP;
    procedure PedirLiberacao(pMsg: string = '');

    procedure AjustarControlesTelaNaoConsumidor;
  public
    { Public declarations }
  end;

var
  FrmManPedidoLocacao: TFrmManPedidoLocacao;
  vAcaoItem, vAcaoOP: string;
  vAcaoEntrega: string;
  vAjustarCliente, vAjustarFormaPagto: string;
  vAjusteCliente, vAjusteFormaPagto: Currency;
  vFormaPgto: Integer;
  vClientePermiteDesconto: string;
  vBloquearEstoque: Boolean;
  vControleCliente, vControleNatOp: integer;
  vPerUsuario: TPermissao;

implementation

{$R *.dfm}

uses UClassPedidoVenda, UDMPedidoVenda, UClassCliente,
  UntPesquisar, UClassFormaPagto, UClassVendedor, UDMVendedor, UDMFormaPagto,
  UClassBoleto, UDMBoleto, UManBoletoConf,
  UClassTabelaPreco, UDMTabelaPreco, UManPedidoVendaDesAcre, UManTabelaPreco,
  UClassAuditoria, UManPedidoVendaImportarCompra, UClassNotaFiscalEmitida,
  UDMNaturezaOperacao, UCadBoletoConf, UClassCaixa, UDMCaixa, UManPedidoItemEntregue,
  UManOrdemProducao, UDMBase, UManNaturezaOperacao, UManLiberacaoSenha,
  UClassUsuario, UClassColaborador, UDMColaborador, UManColaborador, UManIntermediador,
  UDMSetorMov, UClassSetorMov, UManSetorMov, UDMTecnico, UManTecnico, UClassTecnico,
  UManPedidoLocacaoItem;


procedure TFrmManPedidoLocacao.AbrirFormularioManutencaoEntrega;
var
  vAberturaEntrega: TParametro;
  registro: TBookmark;
begin
  if (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.RecordCount = 0) then
    Exit;
  try
    vAberturaEntrega.pInteger01 := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger;
    vAberturaEntrega.pInteger02 := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_SEQUENCIA.AsInteger;
    frmManPedidoItemEntregue := TfrmManPedidoItemEntregue.Create(Self, vAcaoEntrega, vAberturaEntrega);
    frmManPedidoItemEntregue.ShowModal;
  finally
    frmManPedidoItemEntregue.Release;
  end;
  //Atualizar itens do pedido
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Refresh;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_GRADE.Refresh;
  cxgrdItensPedido.Refresh;
  AjustarControlesTela('ITENS');
  cxgrdItensPedido.SetFocus;
end;

procedure TFrmManPedidoLocacao.AbrirFormularioManutencaoItem();
var
  vAberturaItem: TParametro;
  registro: TBookmark;
begin
  if ((vAcaoItem = 'I') or (vAcaoItem = 'A')) then
    vBloquearEstoque := False;

  if (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.RecordCount = 0) and (vAcaoItem <> 'I') then
    Exit;

  try
    vAberturaItem.pInteger01 := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger;
    vAberturaItem.pInteger02 := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_SEQUENCIA.AsInteger;
    vAberturaItem.pString01  := vClientePermiteDesconto;
    FrmManPedidoLocacaoItem := TFrmManPedidoLocacaoItem.Create(Self, vAcaoItem, vAberturaItem);
    FrmManPedidoLocacaoItem.ShowModal;
  finally
    FrmManPedidoLocacaoItem.Release;
  end;

  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Refresh;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_GRADE.Refresh;

  if (vAcaoOP = 'I') then
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Last;

  UClassPedidoVenda.CalcularValorPedidoVenda(Acao);

  if ((Acao = 'I') or (Acao = 'A')) and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DESCONTO.AsCurrency > 0) then
  begin
    UClassPedidoVenda.CalcularDescontoPedido(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TIPO_DESCONTO.AsString, DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DESCONTO.AsCurrency);
  end;

  if ((Acao = 'I') or (Acao = 'A')) and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ACRESCIMO.AsCurrency > 0) then
  begin
    UClassPedidoVenda.CalcularAcrescimoPedido(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TIPO_ACRESCIMO.AsString, DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ACRESCIMO.AsCurrency);
  end;

  if ((Acao = 'I') or (Acao = 'A')) then
  begin
    UClassPedidoVenda.CalculaDespesaAcessoria;
    UClassPedidoVenda.CalcularValorPedidoVenda(Acao);
  end;

  AjustarControlesTela('ITENS');
  cxgrdItensPedido.SetFocus;
end;

procedure TFrmManPedidoLocacao.AbrirFormularioManutencaoOP;
begin
end;

procedure TFrmManPedidoLocacao.AjustarControlesTela(pSituacao: String);
begin
  pnlDados.Enabled := True;
  // Dados Principais
//  pnlDadosPrincipais.Enabled := ((Acao = 'I') or (Acao = 'A')) and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString <> 'F');
  grpCabecalho.Enabled := ((Acao = 'I') or (Acao = 'DP') or (Acao = 'A')) and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString <> 'F');
  pnlCliente.Enabled := ((Acao = 'I') or (Acao = 'DP') or (Acao = 'A')) and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString <> 'F');
  pnlLocalEntrega.Enabled := ((Acao = 'I') or (Acao = 'DP') or (Acao = 'A')) and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString <> 'F');
  pnlObservacoes.Enabled := ((Acao = 'I') or (Acao = 'DP') or (Acao = 'A')) and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString <> 'F');

  // Itens
  btnIncluirItem.Enabled := ((Acao = 'I') or (Acao = 'A')) and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString <> 'F');
  btnAlterarItem.Enabled := ((Acao = 'I') or (Acao = 'A'));
  btnExcluirItem.Enabled := ((Acao = 'I') or (Acao = 'A')) and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString <> 'F');
  btnLancarItens.Visible := ((Acao = 'I') or (Acao = 'A')) and (pgcManutencao.ActivePage = tsDadosPrincipais);
  btnDesbloquear.Visible := (Acao = 'A') and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString = 'B');

  // Habilitar controles conforme Configuração
  cxgrdbclmnItensPEVI_SELECIONADO.Visible      := (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_GERAR_OP.AsString = 'S');
  cxgrdbtblvwItens.OptionsData.Editing         := (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_GERAR_OP.AsString = 'S');
  cxgrdbtblvwItens.OptionsSelection.CellSelect := (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_GERAR_OP.AsString = 'S');
  btnMarcar.Visible    := (cxgrdbclmnItensPEVI_SELECIONADO.Visible);
  btnDesMarcar.Visible := (cxgrdbclmnItensPEVI_SELECIONADO.Visible);

  btnOrcamento.Enabled := (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString = 'A') or (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString = 'O');

  if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString = 'A') then
    btnOrcamento.Hint := 'Alterar para Orçamento'
  else
  if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString = 'O') then
    btnOrcamento.Hint := 'Alterar para Pedido de Venda';

  if (pSituacao = 'SHOW') then
  begin
    vBloquearEstoque := False;

    CarregarDadosCliente;
    CarregarDadosVendedor;
    CarregarDadosFormaPagto;
    CarregarDadosCaixa;
    CarregarDadosUsuario;

    dbedtPEV_CLIENTE.Enabled := (Acao = 'I') or (Acao = 'A');
    btnOrcamento.Enabled := (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString = 'A') or (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString = 'O');

    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString = 'A') then
      btnOrcamento.Hint := 'Alterar para Orçamento'
    else
    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString = 'O') then
      btnOrcamento.Hint := 'Alterar para Pedido de Venda';

    btnLancarItens.Visible := ((Acao = 'I') or (Acao = 'A'));
    btnAplicarDesconto.Visible := ((Acao = 'I') or (Acao = 'A'));
    btnAplicaAcrescimo.Visible := ((Acao = 'I') or (Acao = 'A'));
    pgcManutencao.ActivePage := tsDadosPrincipais;
    pgcCliente.ActivePage := tsCliente;

    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString = 'B') then
      pgcInformacoes.ActivePage := tsMsgBloqueio
    else
      pgcInformacoes.ActivePage := tsObservacao;

    tsFinanceiro.TabVisible := (DMPedidoVenda.fdqryLISTA_RECEBIMENTO.RecordCount > 0) or (DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2.RecordCount > 0);

    if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_BOTAO_IMPRESSAO_OS.AsString <> 'S') then
      btnConfirmar.Enabled := (Acao <> 'I')
    else
      btnConfirmar.Enabled := True;

    if (Acao = 'A') and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString = 'F') then
    begin
      btnAplicarDesconto.Enabled := False;
      btnLancarItens.Left := btnAplicarDesconto.Left;
    end;

    if not(DMPedidoVenda.fdqryLISTA_PERMISSAO_USUUSU_PEDIDO_ALTERAR_VEND.AsString = 'S') then
      dbedtPEV_VENDEDOR.Enabled := ((Acao = 'I') or (Acao = 'A')) and (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.RecordCount = 0)
    else
      dbedtPEV_VENDEDOR.Enabled := ((Acao = 'I') or (Acao = 'A'));

    if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_DESCONTO_CAPA_ITEM.AsString <> 'S') then
    begin
      btnAplicaAcrescimo.Enabled := ((Acao = 'I') or (Acao = 'A')) and
                                    not(UClassPedidoVenda.RetornarValorDesconto(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger, 'A') > 0);
    end;

    if ((Acao = 'I') or (Acao = 'A')) then
      dbedtPEV_DT_ENTREGA.SetFocus;
  end
  else
  if (pSituacao = 'ITENS') then
  begin
    tsItens.TabVisible := True;
    pgcManutencao.ActivePage := tsItens;
    btnIncluirItem.Enabled := ((Acao = 'I') or (Acao = 'A')) and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString <> 'F');
    btnAlterarItem.Enabled := ((Acao = 'I') or (Acao = 'A'));
    btnExcluirItem.Enabled := ((Acao = 'I') or (Acao = 'A')) and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString <> 'F');
    cxgrdItensPedido.SetFocus;
    btnCancelar.Enabled := (Acao <> 'A');
    btnConfirmar.Enabled := True;
    btnLancarItens.Visible := ((Acao = 'I') or (Acao = 'A'));

    if not(DMPedidoVenda.fdqryLISTA_PERMISSAO_USUUSU_PEDIDO_ALTERAR_VEND.AsString = 'S') then
      dbedtPEV_VENDEDOR.Enabled := ((Acao = 'I') or (Acao = 'A')) and (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.RecordCount = 0)
    else
      dbedtPEV_VENDEDOR.Enabled := ((Acao = 'I') or (Acao = 'A'));

    if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_DESCONTO_CAPA_ITEM.AsString <> 'S') then
    begin
      btnAplicarDesconto.Enabled := ((Acao = 'I') or (Acao = 'A')) and
                                    not(UClassPedidoVenda.RetornarValorDesconto(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger, 'D') > 0);

      btnAplicaAcrescimo.Enabled := ((Acao = 'I') or (Acao = 'A')) and
                                    not(UClassPedidoVenda.RetornarValorDesconto(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger, 'A') > 0);
    end;
  end;

  if (Acao = 'I') then
  begin
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_PRECO_VENDA_CUSTO.AsString := 'V';
  end;
end;

procedure TFrmManPedidoLocacao.AjustarControlesTelaNaoConsumidor;
begin
  edtRazaoSocial.Enabled         := False;
  edtNomeFantasiaApelido.Enabled := False;
  edtCNPJCPF.Enabled             := False;
  edtIERG.Enabled                := False;
  edtEndereco.Enabled            := False;
  edtNumero.Enabled              := False;
  edtBairro.Enabled              := False;
  edtCEP.Enabled                 := False;
  //edtTelefone.Enabled            := False;
  edtCidade.Enabled              := False;
  edtUF.Enabled                  := False;
  edtObservacao.Enabled          := False;
end;

procedure TFrmManPedidoLocacao.PedirLiberacao(pMsg: string = '');
begin
  if (Assigned(FrmManLiberacaoSenha)) then
    Exit;

  pgcInformacoes.ActivePage := tsMsgBloqueio;

  Application.CreateForm(TFrmManLiberacaoSenha, FrmManLiberacaoSenha);
  FrmManLiberacaoSenha.lblMsg.Caption := pMsg;
  FrmManLiberacaoSenha.Refresh;
  try
    if (FrmManLiberacaoSenha.ShowModal = mrOk) then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_USUARIO_LIBERACAO.AsInteger  := FrmManLiberacaoSenha.vUsuarioLiberacao;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_SENHA_LIBERACAO.AsInteger    := FrmManLiberacaoSenha.vSenhaId;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DT_LIBERACAO.AsDateTime      := getNow;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString := 'A';
      grpDadosLiberacao.Visible := (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_SENHA_LIBERACAO.AsInteger > 0);
    end
    else
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString := 'B';

    btnDesbloquear.Visible := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString = 'B';
  finally
    FreeAndNil(FrmManLiberacaoSenha);
  end
end;

procedure TFrmManPedidoLocacao.btnVisualizarOPClick(Sender: TObject);
begin
  inherited;
  vAcaoOP := 'V';
  AbrirFormularioManutencaoOP;
end;

procedure TFrmManPedidoLocacao.btnAlterarVendedorClick(Sender: TObject);
var
  vAberturaVendedor: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VENDEDOR.AsInteger > 0))then
    Exit;
  vAberturaVendedor.pInteger01 := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VENDEDOR.AsInteger;
  try
    FrmManVendedor := TFrmManVendedor.Create(Self, 'A', vAberturaVendedor);
    FrmManVendedor.ShowModal;
  finally
    FrmManVendedor.Release;
    dbedtPEV_VENDEDOR.SetFocus;
  end;
end;

procedure TFrmManPedidoLocacao.btnAplicarDescontoClick(Sender: TObject);
var
  vParametroDesc: TParametro;
begin
  inherited;
  if (vClientePermiteDesconto = 'N') then
  begin
    MessageDlg('Cliente não permite aplicar desconto - VERIFIQUE', mtWarning,[mbOk], 0);
    Exit;
  end;
  vParametroDesc.pString01  := 'D';


  frmManPedidoVendaDesAcre := TfrmManPedidoVendaDesAcre.Create(Self, Acao, vParametroDesc);
  try
    if (frmManPedidoVendaDesAcre.ShowModal = mrOk) then
    begin
      try
        if (Acao = 'I') or (Acao = 'A') then
          UClassPedidoVenda.CalcularDescontoPedido(frmManPedidoVendaDesAcre.vTipo, frmManPedidoVendaDesAcre.vValor);
      except
        on E: Exception do
        begin
          MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
        end;
      end;
    end;
  finally
    FreeAndNil(frmManPedidoVendaDesAcre);
  end;
end;

procedure TFrmManPedidoLocacao.btnBoletoClick(Sender: TObject);
var
  vStatusNF: string;
  vBoletoConf: integer;
begin
  inherited;
  try
    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NOTA_FISCAL.AsInteger > 0) then
    begin
      vStatusNF := UClassNotaFiscalEmitida.RetornarStatuNotaFiscal(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NOTA_FISCAL.AsInteger, DMPedidoVenda.fdtrnsPedidoVenda);
      if (vStatusNF <> 'T') and (vStatusNF <> 'E') then
        raise Exception.Create('Não é possível gerar Boleto de Venda vinculada a Nota fiscal que não foi Transmitida.');
    end;
    // Boletos
    vBoletoConf := UClassBoleto.RetornarConfiguracaoPadrao();
    if (vBoletoConf = 0) then
    begin
      if (MessageDlg('Configuração padrão de boletos não informada, deseja configura-lo?', mtConfirmation, mbYesNo, 0) = mrYes) then
      begin
        Application.CreateForm(TFrmCadBoletoConf, FrmCadBoletoConf);
        try
          FrmCadBoletoConf.ShowModal;
        finally
          FreeAndNil(FrmCadBoletoConf);
        end;
      end
      else
        Exit;
    end;
    try
      UClassPedidoVenda.GerarBoletos(vBoletoConf);
    except
      on E: Exception do
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
      end;
    end;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmManPedidoLocacao.btnIncluirVendedorClick(Sender: TObject);
var
  vAberturaVendedor: TParametro;
begin
  inherited;
  vAberturaVendedor.pInteger01 := 0;
  try
    FrmManVendedor := TFrmManVendedor.Create(Self, 'I', vAberturaVendedor);
    FrmManVendedor.ShowModal;
  finally
    FrmManVendedor.Release;
    dbedtPEV_VENDEDOR.SetFocus;
  end;
end;

procedure TFrmManPedidoLocacao.btnAplicaAcrescimoClick(Sender: TObject);
var
  vParametroAcresc: TParametro;
begin
  inherited;
  vParametroAcresc.pString01  := 'A';
  frmManPedidoVendaDesAcre := TfrmManPedidoVendaDesAcre.Create(Self, Acao, vParametroAcresc);
  try
    if (frmManPedidoVendaDesAcre.ShowModal = mrOk) then
    begin
      try
        if (Acao = 'I') or (Acao = 'A') then
          UClassPedidoVenda.CalcularAcrescimoPedido(frmManPedidoVendaDesAcre.vTipo, frmManPedidoVendaDesAcre.vValor);
      except
        on E: Exception do
        begin
          MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
        end;
      end;
    end;
  finally
    FreeAndNil(frmManPedidoVendaDesAcre);
  end;
end;

procedure TFrmManPedidoLocacao.btnAlterarClienteClick(Sender: TObject);
var
  vAberturaCliente: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CLIENTE.AsInteger > 0))then
    Exit;
  vAberturaCliente.pInteger01 := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CLIENTE.AsInteger;
  try
    FrmManClienteLocacao := TFrmManClienteLocacao.Create(Self, 'A', vAberturaCliente);
    FrmManClienteLocacao.ShowModal;
  finally
    FrmManClienteLocacao.Release;
  end;
  CarregarDadosCliente;
end;

procedure TFrmManPedidoLocacao.btnalterarEnderecoClick(Sender: TObject);
var
  vAberturaEnd: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ENDERECO_ENTREGA.AsInteger > 0))then
    Exit;
  vAberturaEnd.pInteger01 := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ENDERECO_ENTREGA.AsInteger;
  try
    FrmManEndereco := TFrmManEndereco.Create(Self, 'A', vAberturaEnd);
    if (FrmManEndereco.ShowModal = mrOk) then
      CarregarDadosLocalEntrega;
  finally
    FrmManEndereco.Release;
    dbedtPEV_ENDERECO_ENTREGA.SetFocus;
  end;
end;

procedure TFrmManPedidoLocacao.btnAlterarFormaPagtoClick(Sender: TObject);
var
  vAberturaFormaPgto: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_FORMA_PAGAMENTO.AsInteger > 0))then
    Exit;
  vAberturaFormaPgto.pInteger01 := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_FORMA_PAGAMENTO.AsInteger;
  try
    FrmManFormaPagto := TFrmManFormaPagto.Create(Self, 'A', vAberturaFormaPgto);
    FrmManFormaPagto.ShowModal;
  finally
    FrmManFormaPagto.Release;
    dbedtPEV_FORMA_PAGAMENTO.SetFocus;
  end;
end;

procedure TFrmManPedidoLocacao.btnAlterarItemClick(Sender: TObject);
begin
  inherited;
  vAcaoItem := 'A';
  AbrirFormularioManutencaoItem;
end;

procedure TFrmManPedidoLocacao.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') and (MessageDlg('Deseja cancelar Inclusão do Pedido de Venda?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassPedidoVenda.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryTB_PEDIDO_VENDA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoLocacao.btnConfirmarClick(Sender: TObject);
var
  objFormaPagto: TFormaPagto;
begin
  inherited;
  try
    objFormaPagto := UClassFormaPagto.RetornarDadosFormaPagto(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_FORMA_PAGAMENTO.AsInteger);

    try
      if (UClassPedidoVenda.VerificaSeExisteFormaPgtoLiberada(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_FORMA_PAGAMENTO.AsInteger) = False) then
      begin
        if ((Acao = 'I') or (Acao = 'A')) then
        begin
          // Verificar Mensagem de alerta
          dbmmoPEV_MENSAGEM_ALERTA.Lines := UClassCliente.MensagemAlertaFinanceiro(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CLIENTE.AsInteger,
                                                                                   (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_LIMITE_DISPONIVEL.AsCurrency -
                                                                                   DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_TOTAL.AsCurrency));

          if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_BLOQUEAR_FINANCEIRO.AsString = 'S')
           and not(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_SENHA_LIBERACAO.AsInteger > 0)
           and (dbmmoPEV_MENSAGEM_ALERTA.GetTextLen > 0)
          then
          begin
            pgcManutencao.ActivePage := tsDadosPrincipais;
            pgcInformacoes.ActivePage := tsMsgBloqueio;
            PedirLiberacao;
          end;
        end;
      end;
    finally
      FreeAndNil(objFormaPagto);
    end;

    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TIPO_FRETE.AsString = EmptyStr) then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TIPO_FRETE.AsString := DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_TIPO_FRETE.AsString;

    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem, 'GRAVAR'))) then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Pedido de Venda?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    if ((Acao = 'I')and (MessageDlg('Tem certeza que deseja gravar o Pedido de Venda?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassPedidoVenda.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryTB_PEDIDO_VENDA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoLocacao.btnDesbloquearClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TFrmManLiberacaoSenha, FrmManLiberacaoSenha);
  try
    if (FrmManLiberacaoSenha.ShowModal = mrOk) then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_USUARIO_LIBERACAO.AsInteger  := FrmManLiberacaoSenha.vUsuarioLiberacao;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_SENHA_LIBERACAO.AsInteger    := FrmManLiberacaoSenha.vSenhaId;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DT_LIBERACAO.AsDateTime      := getNow;
      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CARGA.AsInteger > 0) then
        DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString := 'G'
      else
        DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString := 'A';
      MessageDlg('Pedido desbloqueado com sucesso!?', mtInformation, [mbOK], 0);
      btnDesbloquear.Visible := False;
      grpDadosLiberacao.Visible := (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_SENHA_LIBERACAO.AsInteger > 0);
      grpDadosLiberacao.Top := 200;
    end;
  finally
    FreeAndNil(FrmManLiberacaoSenha);
  end;
end;

procedure TFrmManPedidoLocacao.btnDesmarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassPedidoVenda.AlterarSelecaoItens(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger, 'N');
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Refresh;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoLocacao.btnIncluirEnderecoEntregaClick(Sender: TObject);
var
  vAberturaEnd: TParametro;
begin
  inherited;
  vAberturaEnd.pInteger01 := 0;
  try
    FrmManEndereco := TFrmManEndereco.Create(Self, 'I', vAberturaEnd);
    if (FrmManEndereco.ShowModal = mrOk) then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ENDERECO_ENTREGA.AsInteger := FrmManEndereco.vIDEndereco;
      CarregarDadosLocalEntrega;
    end;
  finally
    FrmManEndereco.Release;
  end;
end;

procedure TFrmManPedidoLocacao.btnIncluirEntregaClick(Sender: TObject);
begin
  inherited;
  vAcaoEntrega := 'I';
  AbrirFormularioManutencaoEntrega;
end;

procedure TFrmManPedidoLocacao.btnExcluirEntregaClick(Sender: TObject);
begin
  inherited;
  vAcaoEntrega := 'E';
  AbrirFormularioManutencaoEntrega;
end;

procedure TFrmManPedidoLocacao.btnExcluirItemClick(Sender: TObject);
begin
  inherited;
  vAcaoItem := 'E';
  AbrirFormularioManutencaoItem;
end;

procedure TFrmManPedidoLocacao.btnExcluirOPClick(Sender: TObject);
begin
  inherited;
  vAcaoOP := 'E';
  AbrirFormularioManutencaoOP;
end;

procedure TFrmManPedidoLocacao.btnGerarOSClick(Sender: TObject);
begin
  inherited;
  // Gerar Ordem de Produção dos produtos selecionados
  try
    if (MessageDlg('Tem certeza que deseja gerar Ordem de Produção para os Produtos/Serviços selecionados?', mtConfirmation, mbYesNo, 0) <> mrYes ) then
      Exit;
    UClassPedidoVenda.GerarOrdensProducao;
    UClassPedidoVenda.AbrirQueryOP(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger);
    MessageDlg('Ordens de Produção geradas com Sucesso!', mtInformation, mbYesNo, 0);
    UClassPedidoVenda.AlterarSelecaoItens(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger, 'N');
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Refresh;
    AjustarControlesTela('OP');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryTB_PEDIDO_VENDA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoLocacao.btnImportarClick(Sender: TObject);
begin
  inherited;
  if (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.RecordCount > 0) then
  begin
    if (MessageDlg('Ao importar itens todos os itens existentes serõ excluídos. Deseja continuar?', mtConfirmation, mbYesNo, 0) <> mrYes ) then
      Exit;
  end;
  try
    Application.CreateForm(TFrmManPedidoVendaImportarCompra, FrmManPedidoVendaImportarCompra);
    try
      FrmManPedidoVendaImportarCompra.ShowModal;
    finally
      FreeAndNil(FrmManPedidoVendaImportarCompra);
      UClassPedidoVenda.AbrirQueryListaItens(ParametroAbertura);
      UClassPedidoVenda.CalcularValorPedidoVenda(Acao);
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryTB_PEDIDO_VENDA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoLocacao.btnImprimirOPClick(Sender: TObject);
begin
  inherited;
  try
    UClassPedidoVenda.ImprimirOrdemProducao(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoLocacao.btnIncluirClienteClick(Sender: TObject);
var
  vAberturaCliente: TParametro;
begin
  inherited;
  vAberturaCliente.pInteger01 := 0;
  try
    FrmManClienteLocacao := TFrmManClienteLocacao.Create(Self, 'I', vAberturaCliente);
    FrmManClienteLocacao.ShowModal;
  finally
    FrmManClienteLocacao.Release;
  end;
end;

procedure TFrmManPedidoLocacao.btnIncluirFormaPagtoClick(Sender: TObject);
var
  vAberturaFormaPgto: TParametro;
begin
  inherited;
  vAberturaFormaPgto.pInteger01 := 0;
  try
    FrmManFormaPagto := TFrmManFormaPagto.Create(Self, 'I', vAberturaFormaPgto);
    FrmManFormaPagto.ShowModal;
  finally
    FrmManFormaPagto.Release;
    dbedtPEV_FORMA_PAGAMENTO.SetFocus;
  end;
end;

procedure TFrmManPedidoLocacao.btnIncluirItemClick(Sender: TObject);
begin
  inherited;
  vAcaoItem := 'I';
  AbrirFormularioManutencaoItem;
end;

procedure TFrmManPedidoLocacao.btnLancarItensClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem, 'ITENS')))   then
      raise Exception.Create(mensagem);

    //Abro a tela de lancamento de itens
    AjustarControlesTela('ITENS');

    // Para Garantir gravação dos dados da capa da Nota fiscal
    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA.State in [dsEdit, dsInsert]) then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Post;

    if (DMPedidoVenda.fdtrnsPedidoVenda.Active) then
      DMPedidoVenda.fdtrnsPedidoVenda.CommitRetaining;

    // 6 - Colocar o dataset em modo de edição
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Edit;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoLocacao.btnMarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassPedidoVenda.AlterarSelecaoItens(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger, 'S');
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Refresh;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoLocacao.btnOrcamentoClick(Sender: TObject);
begin
  inherited;
  //PASSO PARA CONSIGNADO
  DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CONSIGNADO.AsString := 'N';
  dbcbbPEV_STATUS1.Visible := False;
  dbcbbPEV_STATUS.Visible := True;

  if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString = 'O') then
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString := 'A'
  else
  if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString = 'A') then
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString := 'O';

  if (TGlobal.GetInstance.EmpTipoEmpresa = 'B') then
  begin
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CONSIGNADO.AsString := 'S';
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString := 'O';
    dbcbbPEV_STATUS1.Visible := True;
    dbcbbPEV_STATUS.Visible := False;
  end;

  AjustarControlesTela('');
end;

procedure TFrmManPedidoLocacao.btnProducaoOPClick(Sender: TObject);
begin
  inherited;
  vAcaoOP := 'P';
  AbrirFormularioManutencaoOP;
end;

procedure TFrmManPedidoLocacao.btnVisualizarItemClick(Sender: TObject);
begin
  inherited;
  vAcaoItem := 'V';
  AbrirFormularioManutencaoItem;;
end;

procedure TFrmManPedidoLocacao.CarregarDadosCaixa;
var
  vCaixa: TCaixa;
begin
  if (dbedtPEV_CAIXA.Text = EmptyStr) then
  begin
    edtNomeCaixa.Clear;
    Exit;
  end;
  vCaixa := UClassCaixa.RetornaDadosCaixa(StrToInt(dbedtPEV_CAIXA.Text));
  try
    if (Acao = 'I') and (vCaixa.PCaxId = 0) then
    begin
      MessageDlg('Caixa não encontrada, verifique!', mtWarning, [mbOk], 0);
      dbedtPEV_CAIXA.Clear;
      dbedtPEV_CAIXA.SetFocus;
      Exit;
    end;
    edtNomeCaixa.Text := vCaixa.PCaxNome;
    dbedtPEV_CAIXA.Enabled := False;//(vCaixa.PCaxTipo <> 'P');
  finally
    FreeAndNil(vCaixa);
  end;
end;

procedure TFrmManPedidoLocacao.CarregarDadosCliente;
Var
  objCliente : TCliente;
begin
  vPerUsuario := TGlobal.GetInstance.HabilitarFuncoesForm('act_Cad_Cliente');
  btnIncluirCliente.Enabled := (vPerUsuario.pIncluir = 'S');
  btnAlterarCliente.Enabled := (vPerUsuario.pAlterar = 'S');

  objCliente := TCliente.Create;
  try
    if (not (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CLIENTE.AsInteger > 0)) then
      exit;
    //Carregando o objeto cliente;
    objCliente := UClassCliente.RetornarDadosCliente(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CLIENTE.AsInteger);
    {Caso não encontrar CLIENTE para o ID informado}
    if (objCliente.CliId = 0) then
    begin
      edtRazaoSocial.Clear;
      edtNomeFantasiaApelido.Clear;
      edtCNPJCPF.Clear;
      edtIERG.Clear;
      edtEndereco.Clear;
      edtNumero.Clear;
      edtBairro.Clear;
      edtCep.Clear;
      edtCidade.Clear;
      edtUF.Clear;
      edtObservacao.Clear;
      vClientePermiteDesconto := '';
      MessageDlg('Não existe Cliente cadastrado para o ID informado', mtWarning, [mbOK], 0);
      dbedtPEV_CLIENTE.Clear;
      dbedtPEV_CLIENTE.SetFocus;
      Exit;
    end;

    //Carregando os campos
    if (objCliente.CliTipoPessoa <> 'C') then
    begin
      edtRazaoSocial.Text         := objCliente.CliRSocialNome;
      edtNomeFantasiaApelido.Text := objCliente.CliFantasiaApelido;
      edtCNPJCPF.Text             := objCliente.CliCNPJCPF;
      edtIERG.Text                := objCliente.CliIERG;
      edtEndereco.Text            := objCliente.CliEndereco;
      edtNumero.Text              := objCliente.CliNumero;
      edtBairro.Text              := objCliente.CliBairro;
      edtCep.Text                 := objCliente.CliCep;
      edtCidade.Text              := objCliente.CliCidade.CidNome;
      edtUF.Text                  := objCliente.CliCidade.CidUF;
      edtObservacao.Text          := objCliente.CliObservacao;
      AjustarControlesTelaNaoConsumidor;
    end;

    // SE ESTIVER INCLUINDO LIMPA AS DADOS PARA ATUALIZA-LOS
    if (Acao = 'I') then
    begin
      //Carrego os dados do vendedor se estiver no cadastro do cliente
      CarregarDadosVendedor;
      //Carrego os dados da forma de pagamento se estiver no cadastro do cliente
      CarregarDadosFormaPagto;
    end;

    if ((Acao = 'I') or (Acao = 'A')) and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString <> 'F') then
    begin
      if (objCliente.CliStatus = 'I') then
      begin
        MessageDlg('Cliente INATIVO não pode ser informado - VERIFIQUE!', mtWarning, [mbOK], 0);
        dbedtPEV_CLIENTE.Clear;
        dbedtPEV_CLIENTE.SetFocus;
        Exit;
      end;

      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_LIMITE_CREDITO.AsCurrency    := objCliente.CliLimiteCredito;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_LIMITE_DISPONIVEL.AsCurrency := objCliente.CliLimiteDisponivel;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_LIMITE_UTILIZADO.AsCurrency  := objCliente.CliLimiteCredito - objCliente.CliLimiteDisponivel;

      if DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_PRECO_VENDA_CUSTO.AsString = EmptyStr then
        DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_PRECO_VENDA_CUSTO.AsString := objCliente.CliPrecoVendaCusto;

        //Local de Entrega
      if (objCliente.CliEndEntrega > 0) and not(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ENDERECO_ENTREGA.AsInteger > 0) then
        DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ENDERECO_ENTREGA.AsInteger    := objCliente.CliEndEntrega;

      //Local de Cobrança
      if (objCliente.CliEndCobranca > 0) and not(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ENDERECO_COBRANCA.AsInteger > 0) then
        DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ENDERECO_COBRANCA.AsInteger   := objCliente.CliEndCobranca;

      //Pego o vendedor do cliente
      if (objCliente.CliVendedor > 0) and not(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VENDEDOR.AsInteger > 0) then
      begin
        DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VENDEDOR.AsInteger    := objCliente.CliVendedor;
        dbedtPEV_VENDEDOR.Enabled := not(objCliente.CliVendedor > 0);
      end;

      //Pego o supervisor do cliente
      if (objCliente.CliSupervisor > 0) and not(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_SUPERVISOR.AsInteger > 0) then
        DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_SUPERVISOR.AsInteger    := objCliente.CliSupervisor;

      if (objCliente.CliRedespacho > 0) and not(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_REDESPACHO.AsInteger > 0) then
      begin
        DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_REDESPACHO.AsInteger  := objCliente.CliRedespacho;
        DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TIPO_FRETE_RED.AsInteger  := objCliente.CliTipoFreteRed;
      end;

      if (objCliente.CliFormaPagto > 0) then
      begin
        if not(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_FORMA_PAGAMENTO.AsInteger > 0) or (objCliente.CliAlterarFormaPagto = 'N') then
          DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_FORMA_PAGAMENTO.AsInteger    := objCliente.CliFormaPagto;
        vAjustarFormaPagto := objCliente.CliAlterarFormaPagto;
      end;

      // Ajuste busca do cliente mas se forma de pagamento não permitir Ajustar ai o ajuste volta pra 100%
      if (Acao = 'I') and (objCliente.CliAjuste > -1) then
      begin
        DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_AJUSTE.AsCurrency := objCliente.CliAjuste;
        vAjusteCliente := objCliente.CliAjuste;
      end;

      vAjustarCliente := objCliente.CliAjustar;
      vClientePermiteDesconto := objCliente.CliPermiteDesconto;

      // Verificar Mensagem de alerta
      dbmmoPEV_MENSAGEM_ALERTA.Lines := UClassCliente.MensagemAlertaFinanceiro(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CLIENTE.AsInteger,
                                                                               DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_LIMITE_DISPONIVEL.AsCurrency);

      if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_BLOQUEAR_FINANCEIRO.AsString = 'S')
       and not(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_SENHA_LIBERACAO.AsInteger > 0)
       and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString = 'A') and (dbmmoPEV_MENSAGEM_ALERTA.Text <> Emptystr)
      then
      begin
        if not(DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_VALIDAR_FINANCA_GRAVAR.AsString = 'S') then
          PedirLiberacao;

        pgcInformacoes.ActivePage := tsMsgBloqueio;
      end
      else
        pgcInformacoes.ActivePage := tsMsgBloqueio;

      if (objCliente.CliMsgAlerta <> EmptyStr) then
        Application.MessageBox(PWideChar(objCliente.CliMsgAlerta), 'Mensagem de Alerta do Cliente', mb_iconinformation + mb_ok);
    end;

    //Carrego Local de Entrega
    CarregarDadosLocalEntrega;
    //Carrego os dados do vendedor se estiver no cadastro do cliente
    CarregarDadosVendedor;
    //Carrego os dados da forma de pagamento se estiver no cadastro do cliente
    CarregarDadosFormaPagto;

  finally
    objCliente.Free;
  end;
end;

procedure TFrmManPedidoLocacao.CarregarDadosFormaPagto;
var
  objFormaPagto: TFormaPagto;
begin
  vPerUsuario := TGlobal.GetInstance.HabilitarFuncoesForm('act_Cad_Forma_Pagto');

  btnIncluirFormaPagto.Enabled := (vPerUsuario.pIncluir = 'S');
  btnAlterarFormaPagto.Enabled := (vPerUsuario.pAlterar = 'S');

  edtDescricaoFormaPagto.Clear;
  edtDescricaoFormaPagto2.Clear;

  if not(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_FORMA_PAGAMENTO.AsInteger > 0) then
    Exit;
  objFormaPagto := UClassFormaPagto.RetornarDadosFormaPagto(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_FORMA_PAGAMENTO.AsInteger);
  try
    edtDescricaoFormaPagto.Text := objFormaPagto.FpgDescricao;
    edtDescricaoFormaPagto2.Text := objFormaPagto.FpgDescricao;
    if ((Acao = 'I') or (Acao = 'A')) and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString <> 'F')  then
    begin
      if (objFormaPagto.FpgId = 0) then
      begin
        DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_FORMA_PAGAMENTO.Clear;
        dbedtPEV_FORMA_PAGAMENTO.SetFocus;
        edtDescricaoFormaPagto.Clear;
        edtDescricaoFormaPagto2.Clear;
        raise Exception.Create('Forma de Pagamento informada não Existe');
      end;
      if (objFormaPagto.FpgStatus = 'I') then
      begin
        DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_FORMA_PAGAMENTO.Clear;
        dbedtPEV_FORMA_PAGAMENTO.SetFocus;
        edtDescricaoFormaPagto.Clear;
        edtDescricaoFormaPagto2.Clear;
        raise Exception.Create('Forma de Pagamento INATIVA não pode ser informada no Pedido.');
      end;

      if (Acao = 'I') and (objFormaPagto.FpgAjuste > -1) then
        DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_AJUSTE.AsCurrency := objFormaPagto.FpgAjuste;

      if (Acao = 'A') and (objFormaPagto.FpgAjustar = 'N') and (objFormaPagto.FpgAjuste > -1) then
        DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_AJUSTE.AsCurrency := objFormaPagto.FpgAjuste;

      //Despesa acessória
      if (objFormaPagto.FpgAplicarDespesa = 'S') and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_TOTAL.AsCurrency <= objFormaPagto.FpgValorPedidoDespesa) then
      begin
        DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DESP_ACESSORIA.AsCurrency := objFormaPagto.FpgValorDespesa;
        UClassPedidoVenda.CalcularValorPedidoVenda(Acao);
      end;

    end;
  finally
    FreeAndNil(objFormaPagto);
  end;
end;

procedure TFrmManPedidoLocacao.CarregarDadosLocalEntrega;
var
  vEndereco: TEndereco;
begin
  edtEntEndereco.Clear;
  edtEntNumero.Clear;
  edtEntCompl.Clear;
  edtEntBairro.Clear;
  edtEntCidade.Clear;
  edtEntUF.Clear;
  edtEntCodMunicipio.Clear;
  edtEntCEP.Clear;
  edtEntCNPJ.Clear;

  if not(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ENDERECO_ENTREGA.AsInteger > 0) then
    Exit;
  vEndereco := UClassEndereco.RetornarDadosEndereco(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ENDERECO_ENTREGA.AsInteger);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vEndereco.EndId = 0) then
      begin
        pgcManutencao.ActivePage := tsDadosPrincipais;
        pgcCliente.ActivePage := tsLocalEntrega;
        DMCliente.fdqryTB_CLIENTECLI_ENDERECO_ENTREGA.Clear;
        dbedtPEV_ENDERECO_ENTREGA.SetFocus;
        raise Exception.Create('Região informada não Existe');
      end;
    end;
    edtEntEndereco.Text     := vEndereco.EndEndereco;
    edtEntNumero.Text       := vEndereco.EndNumero;
    edtEntCompl.Text        := vEndereco.EndComplemento;
    edtEntBairro.Text       := vEndereco.EndBairro;
    edtEntCidade.Text       := vEndereco.EndCidade.CidNome;
    edtEntUF.Text           := vEndereco.EndCidade.CidUF;
    edtEntCodMunicipio.Text := vEndereco.EndCidade.CidCodMunicipio;
    edtEntCEP.Text          := vEndereco.EndCep;
    edtEntCNPJ.Text         := vEndereco.EndCNPJ;
  finally
    FreeAndNil(vEndereco);
  end;
end;

procedure TFrmManPedidoLocacao.CarregarDadosUsuario;
var
  vUsuario: TUsuario;
begin
  edtNomeUsuarioBloqueio.Clear;
  if (dbedtPEV_USUARIO_LIBERACAO.Text = EmptyStr) then
    Exit;
  vUsuario := UClassUsuario.RetornarDadosUsuario(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_USUARIO_LIBERACAO.AsInteger);
  try
    edtNomeUsuarioBloqueio.Text := vUsuario.UsuNome;
  finally
    FreeAndNil(vUsuario);
  end;
end;

procedure TFrmManPedidoLocacao.CarregarDadosVendedor;
var
  vVendedor : TVendedor;
begin
  vPerUsuario := TGlobal.GetInstance.HabilitarFuncoesForm('act_Cad_Vendedor');
  btnIncluirVendedor.Enabled := (vPerUsuario.pIncluir = 'S');
  btnAlterarVendedor.Enabled := (vPerUsuario.pAlterar = 'S');

  if (Acao = 'A') then
    dbedtPEV_VENDEDOR.Enabled := (DMPedidoVenda.fdqryLISTA_PERMISSAO_USUUSU_PEDIDO_ALTERAR_VEND.AsString = 'S');

  if not(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VENDEDOR.AsInteger > 0) then
    Exit;

  vVendedor := UClassVendedor.RetornarDadosVendedor(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VENDEDOR.AsInteger);

  if (vVendedor.VdrApelido <> EmptyStr) then
    edtVendedor.Text := vVendedor.VdrApelido
  else
    edtVendedor.Text := vVendedor.VdrRSocialNome;

  if ((Acao = 'I') or (Acao = 'A')) and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString <> 'F') then
  begin
    if (vVendedor.VdrId = 0) then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VENDEDOR.Clear;
      edtVendedor.Clear;
      dbedtPEV_VENDEDOR.SetFocus;
      raise Exception.Create('Vendedor informada não Existe');
    end;
    if (vVendedor.VdrStatus = 'I') then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VENDEDOR.Clear;
      edtVendedor.Clear;
      dbedtPEV_VENDEDOR.SetFocus;
      raise Exception.Create('Vendedor INATIVO não pode ser informado');
    end;

    //Pego comissão se o campo estiver vazio
    if not(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_COMISSAO.AsCurrency > 0) then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_COMISSAO.AsCurrency := vVendedor.VdrComissao ;

    //Pego o supervisor do cliente
    if (vVendedor.VdrCodSupervisor > 0) and not(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_SUPERVISOR.AsInteger > 0) then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_SUPERVISOR.AsInteger := vVendedor.VdrCodSupervisor;
  end;
end;

procedure TFrmManPedidoLocacao.dbchkPEV_ALTERAR_VOLUMEClick(Sender: TObject);
begin
  inherited;
  try
    if (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.RecordCount > 0) then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Post;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Edit;
      UClassPedidoVenda.CalcularValorPedidoVenda(Acao);
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryTB_PEDIDO_VENDA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoLocacao.dbedtPEV_CAIXAButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassCaixa.RetornarQueryPesquisa, 900, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Caixas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CAIXA.AsInteger := DMCaixa.fdqryPESQUISA_CAIXACAX_ID.AsInteger;
      CarregarDadosCaixa;
      dbedtPEV_CAIXA.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassCaixa.FecharQueryPesquisa;
  end;
end;

procedure TFrmManPedidoLocacao.dbedtPEV_CAIXAKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtPEV_CAIXA.Text = EmptyStr) then
    dbedtPEV_CAIXAButtonClick(sender);
end;

procedure TFrmManPedidoLocacao.dbedtPEV_CLIENTEButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassCliente.RetornaQueryPesquisa, 800, 600);
  FrmPesquisar.Caption := Self.Caption + 'Clientes';
  try
    if frmPesquisar.ShowModal = mrOk then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CLIENTE.AsInteger := DMCliente.fdqryPESQUISA_CLIENTECLI_ID.AsInteger;
      CarregarDadosCliente;
    end;
  finally
    FrmPesquisar.Release;
    UClassCliente.FecharQueryPesquisa;
  end;
end;

procedure TFrmManPedidoLocacao.dbedtPEV_CLIENTEEnter(Sender: TObject);
begin
  inherited;
  vControleCliente := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CLIENTE.AsInteger;
end;

procedure TFrmManPedidoLocacao.dbedtPEV_CLIENTEExit(Sender: TObject);
begin
  inherited;
  if not(DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Active) then
    exit;

  try
    CarregarDadosCliente;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoLocacao.dbedtPEV_CLIENTEKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtPEV_CLIENTE.text = EmptyStr) then
    dbedtPEV_CLIENTEButtonClick(self);
end;

procedure TFrmManPedidoLocacao.dbedtPEV_ENDERECO_ENTREGAButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassEndereco.RetornarQueryPesquisa, 890, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Endereço';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ENDERECO_ENTREGA.AsInteger := DMEndereco.fdqryPESQUISA_ENDERECOEND_ID.AsInteger;
        CarregarDadosLocalEntrega;
        dbedtPEV_ENDERECO_ENTREGA.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
      UClassEndereco.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoLocacao.dbedtPEV_ENDERECO_ENTREGAExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosLocalEntrega;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoLocacao.edtPEV_DESP_ACESSORIAExit(Sender: TObject);
begin
  inherited;
  //Rateando outras despesas acessórias para os itens do pedido.
  if (Acao = 'I') or (Acao = 'A') then
  begin
    RatearOutrasDespesasAcessorias;
    CalcularValorPedidoVenda(Acao);
  end;
end;

procedure TFrmManPedidoLocacao.dbedtPEV_FORMA_PAGAMENTOButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassFormaPagto.RetornarQueryPesquisa, 640, 400);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Forma Pagamento';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_FORMA_PAGAMENTO.AsInteger := DMFormaPagto.fdqryPESQUISA_FORMA_PAGTOFPG_ID.AsInteger;
        CarregarDadosFormaPagto;
      end;
      dbedtPEV_FORMA_PAGAMENTO.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassFormaPagto.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryTB_PEDIDO_VENDA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoLocacao.dbedtPEV_FORMA_PAGAMENTOEnter(Sender: TObject);
begin
  inherited;
  vFormaPgto := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_FORMA_PAGAMENTO.AsInteger;
end;

procedure TFrmManPedidoLocacao.dbedtPEV_FORMA_PAGAMENTOExit(Sender: TObject);
var
  vAlterarAcresDesc: Boolean;
begin
  inherited;
  if not(DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Active) then
    exit;
  try
    vAlterarAcresDesc := False;
    vAjustarFormaPagto := 'S';
    vAjusteFormaPagto  := -1;
    if (vAjusteCliente > -1) then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_AJUSTE.AsCurrency := vAjusteCliente
    else
    if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_PERCENTUAL_AJUSTE.AsCurrency > 0) then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_AJUSTE.AsCurrency := DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_PERCENTUAL_AJUSTE.AsCurrency;

    CarregarDadosFormaPagto;

    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_FORMA_PAGAMENTO.AsInteger > 0) and
       (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_FORMA_PAGAMENTO.AsInteger <> vFormaPgto) and
       (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.RecordCount > 0)
    then
    begin
      if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_RECALCULAR_FORMA_PAGTO.AsString = 'S') then
        vAlterarAcresDesc := True
      else
      if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_RECALCULAR_FORMA_PAGTO.AsString = 'N') then
        vAlterarAcresDesc := False
      else
      if (MessageDlg('Deseja recalcular os itens do pedido com o Desconto / Acrèscimo configurado na Forma de Pagamento informada?', mtConfirmation, mbYesNo, 0) = mrYes) then
        vAlterarAcresDesc := True;
      // Recalcular itens
      UClassPedidoVenda.RacalcularItensPedido(vAlterarAcresDesc)
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoLocacao.dbedtPEV_FORMA_PAGAMENTOKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtPEV_FORMA_PAGAMENTO.text = EmptyStr) then
    dbedtPEV_FORMA_PAGAMENTOButtonClick(self);
end;

procedure TFrmManPedidoLocacao.dbedtPEV_NATUREZA_OPERACAOEnter(Sender: TObject);
begin
  inherited;
  vControleNatOp := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NATUREZA_OPERACAO.AsInteger;
end;

procedure TFrmManPedidoLocacao.dbedtPEV_USUARIO_LIBERACAOPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  CarregarDadosUsuario;
end;

procedure TFrmManPedidoLocacao.dbedtPEV_VENDEDORButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassVendedor.RetornarQueryPesquisa(), 830, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Vendedor';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VENDEDOR.AsString := DMVendedor.fdqryPESQUISA_VENDEDORVDR_ID.AsString;
        CarregarDadosVendedor;
      end;
      dbedtPEV_VENDEDOR.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassVendedor.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoLocacao.dbedtPEV_VENDEDORExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosVendedor;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoLocacao.dbedtPEV_VENDEDORKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtPEV_VENDEDOR.text = EmptyStr) then
    dbedtPEV_VENDEDORButtonClick(self);
end;

procedure TFrmManPedidoLocacao.ExpandirAgrupamentos1Click(Sender: TObject);
begin
  inherited;
  cxgrdbtblvwItens.DataController.Groups.FullExpand;
  cxgrdbtblvwItens.ViewData.Expand(True);
end;

procedure TFrmManPedidoLocacao.ExportarHTMLClick(Sender: TObject);
begin
  inherited;
  ExportGridToHTML('Itens Pedido ' + DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsString + '.html', cxgrdItensPedido, False);
  ShellExecute(Handle, 'open', pchar('Itens Pedido ' + DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsString + '.html'), nil, nil, SW_SHOW);
end;

procedure TFrmManPedidoLocacao.ExportarrExcelClick(Sender: TObject);
begin
  inherited;
  ExportGridToExcel('Itens Pedido ' + DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsString + '.xls', cxgrdItensPedido, False);
  ShellExecute(Handle, 'open', pchar('Itens Pedido ' + DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsString + '.xls'), nil, nil, SW_SHOW);
end;

procedure TFrmManPedidoLocacao.ExportarTexto1Click(Sender: TObject);
begin
  inherited;
  ExportGridToText('Itens Pedido ' + DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsString + '.txt', cxgrdItensPedido, False);
  ShellExecute(Handle, 'open', pchar('Itens Pedido ' + DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsString + '.txt'), nil, nil, SW_SHOW);
end;

procedure TFrmManPedidoLocacao.FecharGrupos1Click(Sender: TObject);
begin
  inherited;
  cxgrdbtblvwItens.DataController.Groups.FullCollapse;
  cxgrdbtblvwItens.ViewData.Collapse(True);
end;

procedure TFrmManPedidoLocacao.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  //Inibir alt+f4
  if (key = vk_f4) and (ssAlt in Shift) then
    Key:=0;

  if (pgcManutencao.ActivePage = tsDadosPrincipais) then
  begin
    if (Key = VK_F9) and (btnLancarItens.Visible) then
      btnLancarItens.Click;
  end
  else
  if (pgcManutencao.ActivePage = tsItens) then
  begin
    if (Key = VK_F2) and (btnIncluirItem.Enabled) and (btnIncluirItem.Visible)  then
      btnIncluirItem.Click
    else
    if (Key = VK_F3) and (btnAlterarItem.Enabled) and (btnAlterarItem.Visible) then
      btnAlterarItem.Click
    else
    if (Key = VK_F4) and (btnVisualizarItem.Enabled) and (btnVisualizarItem.Visible) then
      btnVisualizarItem.Click
    else
    if (Key = VK_F6) and (btnAplicaAcrescimo.Enabled) and (btnAplicaAcrescimo.Visible) then
      btnAplicaAcrescimo.Click
    else
    if (Key = VK_F7) and (btnAplicarDesconto.Enabled) and (btnAplicarDesconto.Visible) then
      btnAplicarDesconto.Click
    else
    if (Key = VK_F10) and (btnExcluirItem.Enabled) and (btnExcluirItem.Visible)  then
      btnExcluirItem.Click;
  end;
end;

procedure TFrmManPedidoLocacao.FormShow(Sender: TObject);
begin
  inherited;
  try
    dbcbbPEV_STATUS.Visible := False;
    dbcbbPEV_STATUS1.Visible := True;

    // Abrir layout Grade Salva
    if FileExists(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini') then
      cxgrdbtblvwItens.RestoreFromIniFile(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini');
    //    .......................................................................................................................
    UClassPedidoVenda.IniciarCadastro(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger;
    AjustarControlesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryTB_PEDIDO_VENDA), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TFrmManPedidoLocacao.ImprimirDadosClick(Sender: TObject);
begin
  inherited;
  dxComponentPrinterLink1.PDFExportOptions.Title := 'Itens Pedido: ' + DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsString;
  dxComponentPrinterLink1.PDFExportOptions.DefaultFileName := 'Itens Pedido: ' + DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsString;
  dxComponentPrinterLink1.Preview;
end;

procedure TFrmManPedidoLocacao.pgcManutencaoChange(Sender: TObject);
begin
  inherited;
  if (pgcManutencao.ActivePage = tsDadosPrincipais) then
    AjustarControlesTela('')
  else
  if (pgcManutencao.ActivePage = tsItens) then
    btnLancarItensClick(Self)
  else
  if (pgcManutencao.ActivePage = tsAuditoria) then
    UClassAuditoria.AbrirQueryAuditoriaRegistro('TB_PEDIDO_VENDA', DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsString, DMPedidoVenda.fdtrnsPedidoVenda);
end;

procedure TFrmManPedidoLocacao.RestaurarGradeDefault1Click(Sender: TObject);
begin
  inherited;
  try
    vHint := TGlobal.GetInstance.MensagemAviso('ARQUIVO DE CONFIGURAÇÃO DELETADO', 2000);
    DeleteFile(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini');
  finally
    FreeAndNil(vHint);
  end;
end;

procedure TFrmManPedidoLocacao.SalvarGrade1Click(Sender: TObject);
begin
  inherited;
  try
    vHint := TGlobal.GetInstance.MensagemAviso('GRADE SALVA COM SUCESSO', 1500);
    if not(DirectoryExists(ExtractFilePath(Application.ExeName) + '\Grids')) then
      CreateDir(ExtractFilePath(Application.ExeName) + '\Grids');

    cxgrdbtblvwItens.StoreToIniFile(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini');
  finally
    FreeAndNil(vHint);
  end;
end;

function TFrmManPedidoLocacao.ValidarCampos(var mensagem: string; pSituacao: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CÓDIGO', dbedtPEV_ID.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPEV_ID.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CLIENTE', dbedtPEV_CLIENTE.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPEV_CLIENTE.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'VENDEDOR', dbedtPEV_VENDEDOR.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPEV_VENDEDOR.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'PAGAMENTO', dbedtPEV_FORMA_PAGAMENTO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPEV_FORMA_PAGAMENTO.SetFocus;
    Result := False;
    Exit;
  end;

  if (pSituacao = 'GRAVAR') then
  begin
    if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_BOTAO_IMPRESSAO_OS.AsString <> 'S') then
    begin
      if not(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.RecordCount > 0) then
      begin
        mensagem := 'Pedido de venda deve possuir itens - VERIFIQUE';
        Result := False;
        Exit;
      end;

      if not(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_TOTAL.AsCurrency > 0) then
      begin
        mensagem := 'Valor total do pedido de venda deve ser maior que zero - VERIFIQUE';
        Result := False;
        Exit;
      end;
    end;
  end;
  Result := True;
end;

end.
