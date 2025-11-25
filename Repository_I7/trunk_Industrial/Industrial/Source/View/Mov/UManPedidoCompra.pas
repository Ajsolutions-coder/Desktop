unit UManPedidoCompra;

interface

uses
  Winapi.Windows, System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxEdit, Data.DB,  cxDBEdit, cxGridLevel,
  cxGridDBTableView, cxGrid, cxTextEdit,
  JvDBCombobox, Vcl.Mask, FireDAC.Comp.Client,
  JvDBControls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, cxDBData, cxImageComboBox, dxGDIPlusClasses, cxCurrencyEdit,
  cxGridCustomTableView, cxGridTableView, cxGridCustomView, JvExStdCtrls,
  JvCombobox, JvExMask, JvToolEdit, cxClasses, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, JvBaseEdits, cxGridCustomPopupMenu, cxGridPopupMenu, Vcl.Menus,
  dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon, cxGridExportLink, Winapi.ShellAPI,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary,
  dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark,
  dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp,
  dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, dxSkinscxPCPainter,
  dxSkinsdxBarPainter, dxSkinsdxRibbonPainter, cxCheckBox, cxMemo, cxGroupBox,
  cxRadioGroup;

type
  TFrmManPedidoCompra = class(TFrmManPadrao)
    grpCabecalho: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    lbl10: TLabel;
    dbedtPDC_DT_EMISSAO: TJvDBDateEdit;
    dbcbbPDC_STATUS: TJvDBComboBox;
    dbedtPDC_ID: TcxDBTextEdit;
    grpProdutos: TGroupBox;
    pnlTituloItens: TPanel;
    dbedtPDCI_PRODUTO: TcxDBTextEdit;
    dbedtPDCI_DESCRICAO: TcxDBTextEdit;
    cxgrdItens: TcxGrid;
    cxgrdbtblvwItens: TcxGridDBTableView;
    cxgrdbclmncxgrdbtblvw1PDCI_SEQUENCIA: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1PDCI_PRODUTO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1PDCI_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1ESTOQUE_PRODUTO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1PRD_ESTOQUE_MINIMO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1PDCI_UNIDADE: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1PDCI_QUANTIDADE: TcxGridDBColumn;
    cxgrdlvl1: TcxGridLevel;
    pnlTotais: TPanel;
    lbl4: TLabel;
    dbedtFC_TOTAL_PEDIDO: TcxDBCurrencyEdit;
    btnIncluirItem: TBitBtn;
    btnAlterarItem: TBitBtn;
    btnExcluirItem: TBitBtn;
    btnVisualizarItem: TBitBtn;
    lbl5: TLabel;
    dbedtPDC_DT_ENVIO: TJvDBDateEdit;
    lbl6: TLabel;
    dbedtPDC_DT_RECEBIMENTO: TJvDBDateEdit;
    cxgrdbclmncxgrdbtblvw1ItensPDCI_VALOR_UNITARIO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1ItensPDCI_VALOR_TOTAL: TcxGridDBColumn;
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
    cxgrdbclmncxgrdbtblvw1ItensPRD_TIPO_PRODUTO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1ItensGRA_DESCRICAO: TcxGridDBColumn;
    dbedtPDC_FORNECEDOR: TJvDBComboEdit;
    edtFor_Nome_RazaoSocial: TcxTextEdit;
    lbl3: TLabel;
    btnIncluirCliente: TSpeedButton;
    btnAlterarCliente: TSpeedButton;
    lbl17: TLabel;
    cxgrdbclmncxgrdbtblvw1ItensPDCI_QTDE_ESTOQUE: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1ItensPDCI_CAIXA_MASTER: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1PDCI_STATUS: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1PDCI_QTDE_RECEBIDA: TcxGridDBColumn;
    dbedtPDC_VALOR_IPI: TcxDBCurrencyEdit;
    lbl8: TLabel;
    lbl11: TLabel;
    btnReceberTudo: TBitBtn;
    btnImportarCatalogo: TBitBtn;
    dbedtPDC_PEDIDO_FORN: TcxDBTextEdit;
    lbl12: TLabel;
    cxgrdbclmnItensPDCI_VALOR_IPI: TcxGridDBColumn;
    cxgrdbclmnItensESTOQUE_RESERVADO: TcxGridDBColumn;
    cxgrdbclmnItensFC_ESTOQUE_DIPONIVEL: TcxGridDBColumn;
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
    cxGridPopupMenu1: TcxGridPopupMenu;
    dxComponentPrinter: TdxComponentPrinter;
    dxComponentPrinterLink1: TdxGridReportLink;
    tsFinanceiro: TTabSheet;
    pnlFinanceiro: TPanel;
    pnlNFeCabecalho: TPanel;
    cxgrdPagamentos: TcxGrid;
    cxgrdbtblvwPagamentosDBTableView1: TcxGridDBTableView;
    cxgrdbclmnRecebimentosDBTableView1REC_STATUS: TcxGridDBColumn;
    cxgrdbclmnPagamentosDBTableView1PAG_ID: TcxGridDBColumn;
    cxgrdbclmnRecebimentosDBTableView1REC_DOCUMENTO: TcxGridDBColumn;
    cxgrdbtblvwPagamentosDBTableView1PARCELA: TcxGridDBColumn;
    cxgrdbclmnPagamentosDBTableView1PAG_DT_EMISSAO: TcxGridDBColumn;
    cxgrdbclmnRecebimentosDBTableView1REC_DT_VENCIMENTO: TcxGridDBColumn;
    cxgrdbclmnRecebimentosDBTableView1VALOR_DOCUMENTO: TcxGridDBColumn;
    cxgrdbclmnRecebimentosDBTableView1VALOR_ABERTO: TcxGridDBColumn;
    cxgrdPagamentosLevel1: TcxGridLevel;
    pnlControleRecebimentos: TPanel;
    Label5: TLabel;
    btnIncluirPag: TBitBtn;
    btnAlterarPag: TBitBtn;
    btnExcluirPag: TBitBtn;
    btnVisualizarPag: TBitBtn;
    dbedtFC_TOTAL_PAGAR: TcxDBCurrencyEdit;
    tsCusto: TTabSheet;
    pnl1: TPanel;
    cxgrdCustoProdutos: TcxGrid;
    cxgrdbtblvw2: TcxGridDBTableView;
    cxgrdbclmnPRDC_SELECIONADO: TcxGridDBColumn;
    cxgrdbtblvw2PRDC_GONDOLA: TcxGridDBColumn;
    cxgrdbtblvw2PRD_STATUS: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw2PRDC_PRODUTO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw2PRD_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw2PRDC_PRECO_CUSTO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw2PRDC_LUCRO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw2PRDC_PRECO_VENDA: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw2PRDC_PRECO_NOTA: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw2PRDC_CUSTO_ADICIONAL: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw2PRDC_PRECO_CUSTO_NOVO: TcxGridDBColumn;
    cxgrdbtblvw2PRDC_PRECO_CUSTO_TOTAL: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw2PRDC_LUCRO_NOVO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw2PRDC_PRECO_VENDA_SUG: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    pnl3: TPanel;
    Label6: TLabel;
    Label7: TLabel;
    btnAlterarCusto: TBitBtn;
    btnVisualizarCusto: TBitBtn;
    dbedtPDC_TOTAL_CUSTO: TcxDBCurrencyEdit;
    btnAtualizarCustos: TBitBtn;
    dbedtPDC_CUSTO_ADICIONAL: TJvDBCalcEdit;
    btnLigacao: TBitBtn;
    btnRefazerCustos: TBitBtn;
    pnl2: TPanel;
    dbedtPRDC_PRODUTO: TcxDBTextEdit;
    dbedtPRD_DESCRICAO: TcxDBTextEdit;
    btnDesmarcar: TBitBtn;
    btnMarcar: TBitBtn;
    dbedtPDC_TOTAL_CUSTO_RECEBIDO: TcxDBCurrencyEdit;
    Label8: TLabel;
    cxgrdbtblvwItensPDCI_VALOR_UNIT_RECEBIDO: TcxGridDBColumn;
    cxgrdbtblvwItensPDCI_VALOR_TOTAL_RECEBIDO: TcxGridDBColumn;
    btnLancarCustos2: TBitBtn;
    Label9: TLabel;
    dbedtFC_TOTAL_RECEBIDO: TcxDBCurrencyEdit;
    btnLancarFinanceiro: TBitBtn;
    tsItensRecebidos: TTabSheet;
    dbedtPDC_VALOR_FRETE: TcxDBCurrencyEdit;
    Panel1: TPanel;
    Panel2: TPanel;
    dbedtRCOI_PRODUTO: TcxDBTextEdit;
    dbedtRCOI_DESCRICAO: TcxDBTextEdit;
    cxGrid2: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxgrdbtblvwItensRCOI_SEQUENCIA: TcxGridDBColumn;
    cxgrdbtblvwItensRCOI_PRODUTO: TcxGridDBColumn;
    cxgrdbtblvwItensRCOI_DESCRICAO: TcxGridDBColumn;
    cxgrdbtblvwItensRCOI_UNIDADE: TcxGridDBColumn;
    cxgrdbtblvwItensRCOI_QUANTIDADE: TcxGridDBColumn;
    cxgrdbtblvwItensRCOI_VALOR_UNITARIO: TcxGridDBColumn;
    cxgrdbtblvwItensRCOI_SUB_TOTAL: TcxGridDBColumn;
    cxgrdbtblvwItensRCOI_VALOR_IPI: TcxGridDBColumn;
    cxgrdbtblvwItensRCOI_VALOR_ST: TcxGridDBColumn;
    cxgrdbtblvwItensRCOI_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdbtblvwItensRCOI_SEQ_PEDIDO: TcxGridDBColumn;
    cxgrdbtblvwItensPDCI_QUANTIDADE: TcxGridDBColumn;
    cxgrdbtblvwItensPDCI_QTDE_RECEBIDA: TcxGridDBColumn;
    cxgrdbtblvwItensRCOI_TIPO_PRODUTO: TcxGridDBColumn;
    cxgrdbtblvwItensRCOI_CAIXA_MASTER: TcxGridDBColumn;
    cxgrdbtblvwItensRCOI_FATOR_CONVERSAO: TcxGridDBColumn;
    cxgrdbtblvwItensRCOI_QTDE_CONVERSAO: TcxGridDBColumn;
    cxgrdbtblvwItensPDCI_VALOR_UNITARIO: TcxGridDBColumn;
    cxGridLevel2: TcxGridLevel;
    cxGridDBTableView1RCOI_RECEPCAO_COMPRA: TcxGridDBColumn;
    cxGridDBTableView1RCOM_DT_RECEBIMENTO: TcxGridDBColumn;
    cxGridDBTableView1NF_NUMERO: TcxGridDBColumn;
    cxGridDBTableView1USU_ID: TcxGridDBColumn;
    cxGridDBTableView1USU_NOME: TcxGridDBColumn;
    lbl7: TLabel;
    JvDBDateEdit1: TJvDBDateEdit;
    lbl18: TLabel;
    DbedtPEV_TRANSPORTADOR1: TJvDBComboEdit;
    btnIncluirTransportador: TSpeedButton;
    btnAlterarTransportador: TSpeedButton;
    edtTransportador: TcxTextEdit;
    lbl15: TLabel;
    lbl9: TLabel;
    cxDBTextEdit1: TcxDBTextEdit;
    lbl13: TLabel;
    cxDBTextEdit2: TcxDBTextEdit;
    gpbOpcoes: TGroupBox;
    dbchkREC_SISTEMA: TcxDBCheckBox;
    cxdbmPDC_OBSERVACAO: TcxDBMemo;
    BalloonHint1: TBalloonHint;
    cxDBRadioGroup1: TcxDBRadioGroup;
    cxDBRadioGroup2: TcxDBRadioGroup;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure dbcbbPDC_DESTINOChange(Sender: TObject);
    procedure btnVisualizarItemClick(Sender: TObject);
    procedure btnIncluirItemClick(Sender: TObject);
    procedure btnAlterarItemClick(Sender: TObject);
    procedure btnExcluirItemClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnPesquisarClienteClick(Sender: TObject);
    procedure btnIncluirClienteClick(Sender: TObject);
    procedure btnAlterarClienteClick(Sender: TObject);
    procedure pgcManutencaoChange(Sender: TObject);
    procedure dbedtPDC_FORNECEDORButtonClick(Sender: TObject);
    procedure dbedtPDC_FORNECEDORExit(Sender: TObject);
    procedure dbedtPDC_FORNECEDORKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnImportarCatalogoClick(Sender: TObject);
    procedure dbedtPDC_VALOR_DESCONTOExit(Sender: TObject);
    procedure dbedtPDC_VALOR_FRETEExit(Sender: TObject);
    procedure dbedtPDC_VALOR_DESPESASExit(Sender: TObject);
    procedure btnReceberTudoClick(Sender: TObject);
    procedure SalvarGrade1Click(Sender: TObject);
    procedure RestaurarGradeDefault1Click(Sender: TObject);
    procedure ExpandirAgrupamentos1Click(Sender: TObject);
    procedure FecharGrupos1Click(Sender: TObject);
    procedure ImprimirDadosClick(Sender: TObject);
    procedure ExportarrExcelClick(Sender: TObject);
    procedure ExportarTexto1Click(Sender: TObject);
    procedure ExportarHTMLClick(Sender: TObject);
    procedure btnIncluirPagClick(Sender: TObject);
    procedure btnVisualizarPagClick(Sender: TObject);
    procedure btnAlterarPagClick(Sender: TObject);
    procedure btnExcluirPagClick(Sender: TObject);
    procedure btnMarcarClick(Sender: TObject);
    procedure btnDesmarcarClick(Sender: TObject);
    procedure btnVisualizarCustoClick(Sender: TObject);
    procedure btnAlterarCustoClick(Sender: TObject);
    procedure btnLigacaoClick(Sender: TObject);
    procedure btnRefazerCustosClick(Sender: TObject);
    procedure btnAtualizarCustosClick(Sender: TObject);
    procedure dbedtPDC_CUSTO_ADICIONALExit(Sender: TObject);
    procedure btnLancarCustos2Click(Sender: TObject);
    procedure btnLancarFinanceiroClick(Sender: TObject);
    procedure cxdbmPDC_OBSERVACAOExit(Sender: TObject);
    procedure DbedtPEV_TRANSPORTADOR1ButtonClick(Sender: TObject);
    procedure DbedtPEV_TRANSPORTADOR1Exit(Sender: TObject);
    procedure DbedtPEV_TRANSPORTADOR1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnIncluirTransportadorClick(Sender: TObject);
    procedure btnAlterarTransportadorClick(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string; pSituacao: string): Boolean;
    procedure AjustarControlesTela(pSituacao: String);
    procedure AbrirFormularioManutencaoItem();
    procedure AbrirFormularioManutencapPag(pAcaoPag: String);
    procedure CarregarDadosFornecedor;
    procedure AbrirFormularioManutencaoCusto();
    procedure CarregarDadosTransportador();

  public
    { Public declarations }
  end;

var
  FrmManPedidoCompra: TFrmManPedidoCompra;
  vAcaoItem, vAcaoCusto: string;
  vHint: THintWindow;

implementation

{$R *.dfm}

uses UDMPedidoCompra, UClassPedidoCompra, UClassGlobal, UDMFornecedor,
  UManPedidoCompraItem, UntPesquisar, UManFornecedor,
  UClassAuditoria, UClassFornecedor, UManPedidoCompraImportarProdutos, UDMBase,
  UManPagamento, UManProdLigacao, UManPedidoCompraCusto, UManTransportador,
  UClassTransportador, UDMTransportador;

procedure TFrmManPedidoCompra.AbrirFormularioManutencaoCusto;
var
  ParametroCusto: TParametro;
begin
  if (DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.RecordCount = 0) and (vAcaoCusto <> 'I') then
    Exit;
  try
    ParametroCusto.pInteger01 := DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_PRODUTO.AsInteger;
    ParametroCusto.pInteger02 := DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_SEQUENCIA.AsInteger;
    frmManPedidoCompraCusto := TfrmManPedidoCompraCusto.Create(Self, vAcaoCusto, ParametroCusto);
    frmManPedidoCompraCusto.ShowModal;
  finally
    frmManPedidoCompraCusto.Release;
  end;
  DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.Refresh;
  //UClassPedidoCompra.AtualizarQueryListaCusto(DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger);
  UClassPedidoCompra.CalcularValorPedidoCompra(Acao);
  cxgrdCustoProdutos.SetFocus;
end;

procedure TFrmManPedidoCompra.AbrirFormularioManutencaoItem;
var
  vAberturaItem: TParametro;
begin
  if (DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.RecordCount = 0) and (vAcaoItem <> 'I') then
    Exit;
  try
    vAberturaItem.pInteger01 := DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger;
    vAberturaItem.pInteger02 := DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_SEQUENCIA.AsInteger;
    FrmManPedidoCompraItem := TFrmManPedidoCompraItem.Create(Self, vAcaoItem, vAberturaItem);
    FrmManPedidoCompraItem.ShowModal;
  finally
    FrmManPedidoCompraItem.Release;
    UClassPedidoCompra.AbrirQueryListaRecepcaoItens(ParametroAbertura);
  end;
  DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.Refresh;

  if (vAcaoItem = 'I') then
    DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.Last;

  UClassPedidoCompra.CalcularValorPedidoCompra(Acao);
  cxgrdItens.SetFocus;
end;

procedure TFrmManPedidoCompra.AbrirFormularioManutencapPag(pAcaoPag: String);
var
  ParametroPagamento: TParametro;
begin
  if (DMPedidoCompra.fdqryLISTA_PAGAMENTO.RecordCount = 0) and (pAcaoPag <> 'I') then
    Exit;
  try
    ParametroPagamento.pInteger01 := DMPedidoCompra.fdqryLISTA_PAGAMENTOPAG_ID.AsInteger;
    ParametroPagamento.pInteger02 := DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_FORNECEDOR.AsInteger;
    ParametroPagamento.pString01  := 'COMPRA';
    ParametroPagamento.pInteger03 := DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger;
    ParametroPagamento.pInteger04 := 0;
    ParametroPagamento.pInteger05 := 0;
    FrmManPagamento := TFrmManPagamento.Create(Self, pAcaoPag, ParametroPagamento);
    FrmManPagamento.ShowModal;
  finally
    FreeAndNil(FrmManPagamento);
  end;
  // Atualizar Querys de Pagamentos
  UClassPedidoCompra.AtualizarQueryListaPagamentos(ParametroAbertura);
  // Calcular valor da NF
  UClassPedidoCompra.CalcularValorPedidoCompra(Acao);

  cxgrdPagamentos.SetFocus;
end;

procedure TFrmManPedidoCompra.AjustarControlesTela(pSituacao: String);
begin
  pnlDados.Enabled := True;
  pnlDadosPrincipais.Enabled := True;

  if (pSituacao = 'SHOW') then
  begin
    //tsDadosPrincipais
    btnIncluirItem.Enabled := (Acao = 'I') or (Acao = 'A') or (Acao = 'R') or (Acao = 'N');
    btnAlterarItem.Enabled := (Acao = 'I') or (Acao = 'A') or (Acao = 'R') or (Acao = 'N');
    btnExcluirItem.Enabled := (Acao = 'I') or (Acao = 'A') or (Acao = 'R') or (Acao = 'N');
    btnImportarCatalogo.Visible := (Acao = 'I') or (Acao = 'A') or (Acao = 'R') or (Acao = 'N');
    grpCabecalho.Enabled := (Acao = 'I') or (Acao = 'A') or (Acao = 'R') or (Acao = 'N');

    btnConfirmar.Enabled := (Acao = 'I') or (Acao = 'A') or (Acao = 'N') or (Acao = 'C') or (Acao = 'R');

    btnLancarFinanceiro.Visible := (Acao = 'R');
    btnLancarCustos2.Visible := (Acao = 'R');// or (Acao = 'N');
    btnReceberTudo.Visible := (Acao = 'R');// or (Acao = 'N');
    dbedtPDC_CUSTO_ADICIONAL.Enabled := (Acao = 'R') or (Acao = 'N');

    btnMarcar.Enabled := (Acao = 'R') or (Acao = 'N');
    btnDesmarcar.Enabled := (Acao = 'R') or (Acao = 'N');

    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPDC_DT_RECEBIMENTO.Enabled := (Acao = 'R');

    if (Acao = 'V') then
    begin
      //tsFinanceiro
      btnIncluirPag.Enabled := False;
      btnAlterarPag.Enabled := False;
      btnExcluirPag.Enabled := False;

      //tsCustos
      btnAlterarCusto.Enabled    := False;
      btnLigacao.Enabled         := False;
      btnRefazerCustos.Enabled   := False;
      btnAtualizarCustos.Enabled := False;
    end;

    tsFinanceiro.TabVisible := (Acao = 'R') or (DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_STATUS.AsString = 'R') or (DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_STATUS.AsString = 'P');
    tsCusto.TabVisible := (DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_STATUS.AsString = 'R') or (DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_STATUS.AsString = 'P');

    CarregarDadosFornecedor;
    CarregarDadosTransportador;

    if (Acao = 'I') then
      //dbedtPDC_FORNECEDOR.SetFocus
      dbedtPDC_DT_EMISSAO.SetFocus
    else
    if (Acao = 'A') then
      cxgrdItens.SetFocus
    else
    if (Acao = 'R') or (Acao = 'N') then
    begin
      //tsDadosPrincipais
      btnIncluirItem.Enabled          := False;
//      btnAlterarItem.Enabled          := False;
      btnExcluirItem.Enabled          := False;

      dbedtPDC_FORNECEDOR.Enabled     := False;
      dbedtPDC_DT_RECEBIMENTO.Enabled := True;
      dbedtPDC_DT_RECEBIMENTO.SetFocus;
    end;
  end
  else
  if (pSituacao = 'ITEM') then
  begin
    grpCabecalho.Enabled   := False;
    cxgrdItens.SetFocus
  end
  else
  if (pSituacao = 'FINANCEIRO') then
  begin
    pgcManutencao.ActivePage := tsFinanceiro;
    tsFinanceiro.TabVisible  := True;

    pnlDadosPrincipais.Enabled := False;
    btnIncluirItem.Enabled := False;
    btnAlterarItem.Enabled := False;
    btnExcluirItem.Enabled := False;
    cxgrdPagamentos.SetFocus;
  end
  else
  if (pSituacao = 'CUSTOS') then
  begin
    tsCusto.TabVisible := (Acao = 'R');
    pgcManutencao.ActivePage := tsCusto;
    btnConfirmar.Enabled := True;
  end;
end;

procedure TFrmManPedidoCompra.btnAlterarClienteClick(Sender: TObject);
var
  vAberturaFornecedor: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_FORNECEDOR.AsInteger > 0))then
    Exit;
  vAberturaFornecedor.pInteger01 := DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_FORNECEDOR.AsInteger;
  try
    FrmManFornecedor := TFrmManFornecedor.Create(Self, 'A', vAberturaFornecedor);
    FrmManFornecedor.ShowModal;
  finally
    FrmManFornecedor.Release;
  end;
end;

procedure TFrmManPedidoCompra.btnAlterarCustoClick(Sender: TObject);
begin
  inherited;
  vAcaoCusto := 'A';
  AbrirFormularioManutencaoCusto;
end;

procedure TFrmManPedidoCompra.btnAlterarItemClick(Sender: TObject);
begin
  inherited;
  try
    if (not(ValidarCampos(mensagem, 'ITEM')))   then
      raise Exception.Create(mensagem);

    vAcaoItem := 'A';
    AbrirFormularioManutencaoItem();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoCompra.fdqryTB_PEDIDO_COMPRA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoCompra.btnAlterarPagClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencapPag('A');
end;

procedure TFrmManPedidoCompra.btnAlterarTransportadorClick(Sender: TObject);
var
  vAberturaTransportador: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_TRANSPORTADOR.AsInteger > 0))then
    Exit;
  vAberturaTransportador.pInteger01 := DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_TRANSPORTADOR.AsInteger;
  try
    frmManTransportador := TfrmManTransportador.Create(Self, 'A', vAberturaTransportador);
    frmManTransportador.ShowModal;
  finally
    frmManTransportador.Release;
    DbedtPEV_TRANSPORTADOR1.SetFocus;
  end;
end;

procedure TFrmManPedidoCompra.btnAtualizarCustosClick(Sender: TObject);
begin
  inherited;
  try
    UClassPedidoCompra.AtualizarCustoProdutos();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoCompra.fdqryTB_PEDIDO_COMPRA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoCompra.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') and (MessageDlg('Deseja cancelar Inclusão do Pedido de Compra?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassPedidoCompra.FinalizarCadastro('CAN', Acao);
    ModalResult := mrOk;
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoCompra.fdqryTB_PEDIDO_COMPRA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoCompra.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A') or (Acao = 'R') or (Acao = 'N')) and (not(ValidarCampos(mensagem, 'GRAVAR')))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Tem certeza que deseja excluir Pedido de Compra?', mtConfirmation, mbYesNo, 0) <> mrYes)) then
        Exit;
    if ((Acao = 'I')and (MessageDlg('Tem certeza que deseja gravar o Pedido de Compra?', mtConfirmation, mbYesNo, 0) <> mrYes)) then
        Exit;

    if (Acao = 'C') then
    begin
      if ((DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_STATUS.AsString = 'R')and (MessageDlg('Tem certeza que deseja cancelar o recebimento do Pedido de Compra?', mtConfirmation, mbYesNo, 0) <> mrYes)) then
        Exit;
      if (MessageDlg('Tem certeza que deseja cancelar o Pedido de Compra?', mtConfirmation, mbYesNo, 0) <> mrYes) then
        Exit;
    end;

    UClassPedidoCompra.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoCompra.fdqryTB_PEDIDO_COMPRA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoCompra.btnDesmarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassPedidoCompra.MarcarDesmarcarCustos('N');
    DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.Refresh;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoCompra.btnExcluirItemClick(Sender: TObject);
begin
  inherited;
  try
    if (not(ValidarCampos(mensagem, 'ITEM')))   then
      raise Exception.Create(mensagem);

    vAcaoItem := 'E';
    AbrirFormularioManutencaoItem();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoCompra.fdqryTB_PEDIDO_COMPRA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoCompra.btnExcluirPagClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencapPag('E');
end;

procedure TFrmManPedidoCompra.btnImportarCatalogoClick(Sender: TObject);
begin
  inherited;
  try
    if (not(ValidarCampos(mensagem, 'ITEM')))   then
      raise Exception.Create(mensagem);

    Application.CreateForm(TFrmManPedidoCompraImportarProdutos, FrmManPedidoCompraImportarProdutos);
    try
      FrmManPedidoCompraImportarProdutos.ShowModal;
    finally
      FreeAndNil(FrmManPedidoCompraImportarProdutos);
      DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.Refresh;
      UClassPedidoCompra.CalcularValorPedidoCompra(Acao);
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoCompra.fdqryTB_PEDIDO_COMPRA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoCompra.btnIncluirClienteClick(Sender: TObject);
var
  vAberturaFornecedor: TParametro;
begin
  inherited;
  vAberturaFornecedor.pInteger01 := 0;
  try
    FrmManFornecedor := TFrmManFornecedor.Create(Self, 'I', vAberturaFornecedor);
    FrmManFornecedor.ShowModal;
  finally
    FrmManFornecedor.Release;
  end;
  // Comita Transação Fornecedor para gravar no banco
  // e não dar erro de chave estrangeira ao gravar Pagamento
  if (DMFornecedor.fdtrnsFornecedor.Active) then
    DMFornecedor.fdtrnsFornecedor.CommitRetaining;
end;

procedure TFrmManPedidoCompra.btnIncluirItemClick(Sender: TObject);
begin
  inherited;
  try
    if (not(ValidarCampos(mensagem, 'ITEM')))   then
      raise Exception.Create(mensagem);

    vAcaoItem := 'I';
    AbrirFormularioManutencaoItem();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoCompra.fdqryTB_PEDIDO_COMPRA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoCompra.btnIncluirPagClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencapPag('I');
end;

procedure TFrmManPedidoCompra.btnIncluirTransportadorClick(Sender: TObject);
var
  vAberturaTransportador: TParametro;
begin
  inherited;
  vAberturaTransportador.pInteger01 := 0;
  try
    frmManTransportador := TfrmManTransportador.Create(Self, 'I', vAberturaTransportador);
    frmManTransportador.ShowModal;
  finally
    frmManTransportador.Release;
    dbedtPEV_TRANSPORTADOR1.SetFocus;
  end;
end;

procedure TFrmManPedidoCompra.btnLancarCustos2Click(Sender: TObject);
begin
  inherited;
  UClassPedidoCompra.IncluirCustoProdutos();
  DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.Refresh;
  UClassPedidoCompra.CalcularValorPedidoCompra(Acao);
  AjustarControlesTela('CUSTOS');
end;

procedure TFrmManPedidoCompra.btnLancarFinanceiroClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem, 'FINANCEIRO')))   then
      raise Exception.Create(mensagem);
    AjustarControlesTela('FINANCEIRO');
  except
    on E : Exception do
    begin
      DMPedidoCompra.fdtrnsPedidoCompra.RollbackRetaining;
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoCompra.fdqryTB_PEDIDO_COMPRA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoCompra.btnLigacaoClick(Sender: TObject);
var
  vAberturaLigacao: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (not (DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPRD_LIGACAO.AsInteger > 0))then
      Exit;
    vAberturaLigacao.pInteger01 := DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPRD_LIGACAO.AsInteger;
    try
      FrmManProdLigacao := TFrmManProdLigacao.Create(Self, 'A', vAberturaLigacao);
      FrmManProdLigacao.ShowModal;
    finally
      FrmManProdLigacao.Release;
    end;
    DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.Refresh;
  finally
    cxgrdCustoProdutos.SetFocus;
  end;
end;

procedure TFrmManPedidoCompra.btnMarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassPedidoCompra.MarcarDesmarcarCustos('S');
    DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.Refresh;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoCompra.btnPesquisarClienteClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMFornecedor.fdqryPESQUISA_FORNECEDOR, 900, 600);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Fornecedor';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_FORNECEDOR.AsInteger := DMFornecedor.fdqryPESQUISA_FORNECEDORFOR_ID.AsInteger;
      dbedtPDC_FORNECEDOR.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TFrmManPedidoCompra.btnReceberTudoClick(Sender: TObject);
begin
  inherited;
  if (dbedtPDC_DT_RECEBIMENTO.Date > 0) then
  begin
    try
      UClassPedidoCompra.ReceberTudo(DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger);
      DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.Refresh;
      CalcularValorPedidoCompra(Acao);
    except
      on E : Exception do
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoCompra.fdqryTB_PEDIDO_COMPRA), mtWarning, [mbOK], 0);
      end;
    end;
  end
  else
  begin
    MessageDlg('Informe a Data de Recebimento.', mtError, [mbOK], 0);
    dbedtPDC_DT_RECEBIMENTO.SetFocus;
  end;
end;

procedure TFrmManPedidoCompra.btnRefazerCustosClick(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Os custos serão incluídos novamente e as alterações descartadas.' + sLineBreak+ 'Deseja continuar?', mtConfirmation, mbYesNo, 0) = mrYes) then
    begin
      vHint := TGlobal.GetInstance.MensagemAviso('INCLUÍNDO CUSTOS...', 0);
      try
        UClassPedidoCompra.IncluirCustoProdutos();
        DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.Refresh;
        CalcularValorPedidoCompra(Acao);
      finally
        FreeAndNil(vHint);
      end;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoCompra.btnVisualizarCustoClick(Sender: TObject);
begin
  inherited;
  vAcaoCusto := 'V';
  AbrirFormularioManutencaoCusto;
end;

procedure TFrmManPedidoCompra.btnVisualizarItemClick(Sender: TObject);
begin
  inherited;
  vAcaoItem := 'V';
  AbrirFormularioManutencaoItem();
end;

procedure TFrmManPedidoCompra.btnVisualizarPagClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencapPag('V');
end;

procedure TFrmManPedidoCompra.CarregarDadosFornecedor;
var
  vFornecedor: TFornecedor;
begin
  if (dbedtPDC_FORNECEDOR.Text = EmptyStr) then
  begin
    edtFor_Nome_RazaoSocial.Clear;
    Exit;
  end;
  vFornecedor := UClassFornecedor.RetornarDadosFornecedor(DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_FORNECEDOR.AsInteger);
  try
    edtFor_Nome_RazaoSocial.Text := vFornecedor.ForRSocialNome;
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vFornecedor.ForId = 0) then
      begin
        DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_FORNECEDOR.Clear;
        dbedtPDC_FORNECEDOR.SetFocus;
        raise Exception.Create('Fornecedor informado não Existe');
      end;
      if (vFornecedor.ForStatus = 'I') then
      begin
        DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_FORNECEDOR.Clear;
        edtFor_Nome_RazaoSocial.Clear;
        dbedtPDC_FORNECEDOR.SetFocus;
        raise Exception.Create('Fornecedor INATIVO não pode ser informado no Pagamento.');
      end;

      if (vFornecedor.ForMensagemAlerta <> EmptyStr) then
        Application.MessageBox(PWideChar(vFornecedor.ForMensagemAlerta), 'Mensagem de Alerta do Fornecedor', mb_iconinformation + mb_ok);
    end;
  finally
    FreeAndNil(vFornecedor);
  end;
end;

procedure TFrmManPedidoCompra.CarregarDadosTransportador;
var
  vTransportador : TTransportador;
begin
  edtTransportador.Clear;
  if not(DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_TRANSPORTADOR.AsInteger > 0) then
    Exit;
  vTransportador := UClassTransportador.RetornarDadosTransportador(DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_TRANSPORTADOR.AsInteger);
  if ((Acao = 'I') or (Acao = 'DP') or (Acao = 'A')) then
  begin
    if (vTransportador.TranspId = 0) then
    begin
      DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_TRANSPORTADOR.Clear;
      edtTransportador.Clear;
      dbedtPEV_TRANSPORTADOR1.SetFocus;
      raise Exception.Create('Transportador informada não existe.');
    end;
    if (vTransportador.TranspStatus = 'I') then
    begin
      DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_TRANSPORTADOR.Clear;
      edtTransportador.Clear;
      dbedtPEV_TRANSPORTADOR1.SetFocus;
      raise Exception.Create('Transportador INATIVO não pode ser informado.');
    end;
//    if (vTransportador.TranspPlaca <> EmptyStr) then
//    begin
//      if (DMPedidoCompra.fdqryTB_PEDIDO_VENDAPEV_PLACA.AsString = EmptyStr) then
//        DMPedidoCompra.fdqryTB_PEDIDO_VENDAPEV_PLACA.AsString := vTransportador.TranspPlaca;
//      if (DMPedidoCompra.fdqryTB_PEDIDO_VENDAPEV_PLACA_UF.AsString = EmptyStr) then
//        DMPedidoCompra.fdqryTB_PEDIDO_VENDAPEV_PLACA_UF.AsString := vTransportador.TranspPlacaUF;
//    end;
  end;
  edtTransportador.Text := vTransportador.TranspRSocialNome;
end;

procedure TFrmManPedidoCompra.cxdbmPDC_OBSERVACAOExit(Sender: TObject);
begin
  inherited;
  if (DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_DT_RECEBIMENTO.AsDateTime > 0) then
  begin
    btnIncluirItem.Enabled          := False;
    btnAlterarItem.Enabled          := True;
    btnExcluirItem.Enabled          := False;
    btnImportarCatalogo.Enabled     := False;
    btnReceberTudo.Enabled          := True;
  end;
end;

procedure TFrmManPedidoCompra.dbcbbPDC_DESTINOChange(Sender: TObject);
begin
  inherited;
  AjustarControlesTela('DESTINO');
end;

procedure TFrmManPedidoCompra.dbedtPDC_CUSTO_ADICIONALExit(Sender: TObject);
begin
  inherited;
  // Ratear Custo adicional para os produtos
  try
    vHint := TGlobal.GetInstance.MensagemAviso('CALCULANDO CUSTO ADICIONAL...', 0);
    try
      UClassPedidoCompra.CalcularCustoAdicional(DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_CUSTO_ADICIONAL.AsCurrency);
      DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.Refresh;
    finally
      FreeAndNil(vHint);
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoCompra.dbedtPDC_FORNECEDORButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassFornecedor.RetornaQueryPesquisa, 800, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Fornecedores';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_FORNECEDOR.AsInteger := UClassFornecedor.RetornaQueryPesquisa.FieldByName('FOR_ID').AsInteger;
        CarregarDadosFornecedor;
      end;
    finally
      FrmPesquisar.Release;
      UClassFornecedor.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoCompra.fdqryTB_PEDIDO_COMPRA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoCompra.dbedtPDC_FORNECEDORExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosFornecedor;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoCompra.dbedtPDC_FORNECEDORKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtPDC_FORNECEDOR.text = EmptyStr) then
    dbedtPDC_FORNECEDORButtonClick(self);
end;

procedure TFrmManPedidoCompra.dbedtPDC_VALOR_DESCONTOExit(Sender: TObject);
begin
  inherited;
  // Calcular totais
//  if (DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_VALOR_DESCONTO.AsCurrency > 0) then
    UClassPedidoCompra.CalcularValorPedidoCompra(Acao);
end;

procedure TFrmManPedidoCompra.dbedtPDC_VALOR_DESPESASExit(Sender: TObject);
begin
  inherited;
  // Calcular totais
//  if (DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_VALOR_DESPESAS.AsCurrency > 0) then
    UClassPedidoCompra.CalcularValorPedidoCompra(Acao);
end;

procedure TFrmManPedidoCompra.dbedtPDC_VALOR_FRETEExit(Sender: TObject);
begin
  inherited;
  // Calcular totais
//  if (DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_VALOR_FRETE.AsCurrency > 0) then
    UClassPedidoCompra.CalcularValorPedidoCompra(Acao);
end;

procedure TFrmManPedidoCompra.DbedtPEV_TRANSPORTADOR1ButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassTransportador.RetornaQueryPesquisa, 895, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Transportador';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_TRANSPORTADOR.AsString := DMTransportador.fdqryPESQUISA_TRANSPORTADORTRANSP_ID.AsString;
        CarregarDadosTransportador;
      end;
      dbedtPEV_TRANSPORTADOR1.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassTransportador.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoCompra.DbedtPEV_TRANSPORTADOR1Exit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosTransportador;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoCompra.DbedtPEV_TRANSPORTADOR1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtPEV_TRANSPORTADOR1.text = EmptyStr) then
    dbedtPEV_TRANSPORTADOR1ButtonClick(self);
end;

procedure TFrmManPedidoCompra.ExpandirAgrupamentos1Click(Sender: TObject);
begin
  inherited;
  cxgrdbtblvwItens.DataController.Groups.FullExpand;
end;

procedure TFrmManPedidoCompra.ExportarHTMLClick(Sender: TObject);
begin
  inherited;
  ExportGridToHTML('Itens Pedido: ' + DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsString + '.html', cxgrdItens, False);
  ShellExecute(Handle, 'open', pchar('Itens Pedido: ' + DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsString + '.html'), nil, nil, SW_SHOW);
end;

procedure TFrmManPedidoCompra.ExportarrExcelClick(Sender: TObject);
begin
  inherited;
  ExportGridToExcel('Itens Pedido: ' + DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsString + '.xls', cxgrdItens, False);
  ShellExecute(Handle, 'open', pchar('Itens Pedido: ' + DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsString + '.xls'), nil, nil, SW_SHOW);
end;

procedure TFrmManPedidoCompra.ExportarTexto1Click(Sender: TObject);
begin
  inherited;
  ExportGridToText('Itens Pedido: ' + DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsString + '.txt', cxgrdItens, False);
  ShellExecute(Handle, 'open', pchar('Itens Pedido: ' + DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsString + '.txt'), nil, nil, SW_SHOW);
end;

procedure TFrmManPedidoCompra.FecharGrupos1Click(Sender: TObject);
begin
  inherited;
  cxgrdbtblvwItens.DataController.Groups.FullCollapse;
end;

procedure TFrmManPedidoCompra.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (pgcManutencao.ActivePage = tsDadosPrincipais) then
  begin
    if (Key = VK_F1) and (btnImportarCatalogo.Enabled) then
      btnImportarCatalogo.Click
    else
    if (Key = VK_F2) and (btnIncluirItem.Enabled) then
      btnIncluirItem.Click
    else
    if (Key = VK_F3) and (btnAlterarItem.Enabled)then
      btnAlterarItem.Click
    else
    if (Key = VK_F4) and (btnVisualizarItem.Enabled) then
      btnVisualizarItem.Click
    else
    if (Key = VK_F5) and (btnReceberTudo.Enabled) then
      btnReceberTudo.Click
    else
    if (Key = VK_F8) and (btnLancarCustos2.Enabled) then
      btnLancarCustos2.Click
    else
    if (Key = VK_F9) and (btnLancarFinanceiro.Enabled) then
      btnLancarFinanceiro.Click
    else
    if (Key = VK_F10) and (btnExcluirItem.Enabled) then
      btnExcluirItem.Click;
  end
  else
  if (pgcManutencao.ActivePage = tsCusto) then
  begin
    if (Key = VK_F3) and (btnAlterarCusto.Enabled)then
      btnAlterarCusto.Click
    else
    if (Key = VK_F4) and (btnVisualizarCusto.Enabled) then
      btnVisualizarCusto.Click
    else
    if (Key = VK_F6) and (btnLigacao.Visible) then
      btnLigacao.Click
    else
    if (Key = VK_F7) and (btnRefazerCustos.Visible) then
      btnRefazerCustos.Click
    else
    if (Key = VK_F9) and (btnAtualizarCustos.Visible) then
      btnAtualizarCustos.Click;
  end
  else
  if (pgcManutencao.ActivePage = tsFinanceiro) then
  begin
    if (Key = VK_F2) and (btnIncluirPag.Enabled)then
      btnIncluirPag.Click
    else
    if (Key = VK_F3) and (btnAlterarPag.Enabled)then
      btnAlterarPag.Click
    else
    if (Key = VK_F4) and (btnVisualizarPag.Enabled) then
      btnVisualizarPag.Click
    else
    if (Key = VK_F10) and (btnExcluirPag.Enabled)then
      btnExcluirPag.Click;
  end
end;

procedure TFrmManPedidoCompra.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassPedidoCompra.IniciarCadastro(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger;
    AjustarControlesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoCompra.fdqryTB_PEDIDO_COMPRA), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TFrmManPedidoCompra.ImprimirDadosClick(Sender: TObject);
begin
  inherited;
  dxComponentPrinterLink1.PDFExportOptions.Title := 'Itens Pedido: ' + DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsString;
  dxComponentPrinterLink1.PDFExportOptions.DefaultFileName := 'Itens Pedido: ' + DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsString;
  dxComponentPrinterLink1.Preview;
end;

procedure TFrmManPedidoCompra.pgcManutencaoChange(Sender: TObject);
begin
  inherited;
  try
    if (pgcManutencao.ActivePage = tsAuditoria) then
    begin
      // Abrir Query Auditoria
      UClassAuditoria.AbrirQueryAuditoriaRegistro('TB_PEDIDO_COMPRA', DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsString, DMPedidoCompra.fdtrnsPedidoCompra);
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoCompra.fdqryTB_PEDIDO_COMPRA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoCompra.RestaurarGradeDefault1Click(Sender: TObject);
begin
  inherited;
  try
    vHint := TGlobal.GetInstance.MensagemAviso('ARQUIVO DE CONFIGURAÇÃO DELETADO', 2000);
    DeleteFile(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini');
  finally
    FreeAndNil(vHint);
  end;
end;

procedure TFrmManPedidoCompra.SalvarGrade1Click(Sender: TObject);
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

function TFrmManPedidoCompra.ValidarCampos(var mensagem: string;
  pSituacao: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'FORNECEDOR', DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_FORNECEDOR.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPDC_FORNECEDOR.SetFocus;
    Result := False;
    Exit;
  end;

  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'TIPO PEDIDO', DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_TIPO_PEDIDO.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    cxDBRadioGroup1.SetFocus;
    Result := False;
    Exit;
  end;

  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'TIPO FRETE', DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_TIPO_FRETE.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    cxDBRadioGroup2.SetFocus;
    Result := False;
    Exit;
  end;

  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'TRANSPORTADOR', DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_TRANSPORTADOR.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    DbedtPEV_TRANSPORTADOR1.SetFocus;
    Result := False;
    Exit;
  end;

  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'FORMA DE PAGAMENTO', DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_FORMA_PAGAMENTO.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    cxDBTextEdit1.SetFocus;
    Result := False;
    Exit;
  end;

  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CONDIÇÕES DE PAGAMENTO', DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_CONDICAO_PAGAMENTO.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    cxDBTextEdit2.SetFocus;
    Result := False;
    Exit;
  end;

//  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'SISTEMA', DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_SISTEMA.AsString)) then
//  begin
//    pgcManutencao.ActivePage := tsDadosPrincipais;
//    dbchkREC_SISTEMA.SetFocus;
//    Result := False;
//    Exit;
//  end;

  if ((Acao = 'R') or (Acao = 'N')) and not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DATA DE RECEBIMENTO', DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_DT_RECEBIMENTO.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPDC_DT_RECEBIMENTO.SetFocus;
    Result := False;
    Exit;
  end;
  if (pSituacao = 'GRAVAR') then
  begin
    if not(DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.RecordCount > 0) then
    begin
      mensagem := ' Pedido de Compra não possui itens! - VERIFIQUE';
      pgcManutencao.ActivePage := tsDadosPrincipais;
      cxgrdItens.SetFocus;
      Result := False;
      Exit;
    end;

    if (Acao = 'R') and (DMPedidoCompra.fdqryLISTA_PAGAMENTO.RecordCount = 0) then
    begin
      if (MessageDlg('Não foi lançado financeiro do Pedido de Compra, tem certeza que deseja gravar?', mtConfirmation, mbYesNo, 0) = mrNo) then
      begin
        mensagem := 'Não gerado financeiro do Pedido de Compra - VERIFIQUE';
        AjustarControlesTela('FINANCEIRO');
        Result := False;
        Exit;
      end;
    end;

    if (Acao = 'R') and (DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_VALOR_TOTAL.AsCurrency <> DMPedidoCompra.fdqryTB_PEDIDO_COMPRAFC_TOTAL_PAGAR.AsCurrency) then
    begin
      if (MessageDlg('Valor Total do Pedido de Compra difere do Total a Pagar. Tem certeza que deseja gravar?', mtConfirmation, mbYesNo, 0) = mrNo) then
      begin
        mensagem := 'Valor Total do Pedido de Compra diferente do Total à Pagar - VERIFIQUE';
        AjustarControlesTela('FINANCEIRO');
        Result := False;
        Exit;
      end;
    end;
  end;
  Result := True;
end;

end.
