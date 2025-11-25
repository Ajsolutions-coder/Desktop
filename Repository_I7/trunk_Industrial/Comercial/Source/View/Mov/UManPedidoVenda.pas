unit UManPedidoVenda;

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
  JvDBCombobox, Vcl.Mask, cxTextEdit, UManCliente, UDMCliente, UManVendedor, UManFormaPagto,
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
  dxSkinsdxRibbonPainter, cxButtons;

type
  TFrmManPedidoVenda = class(TFrmManPadrao)
    grpCliente: TGroupBox;
    lbl17: TLabel;
    lbl23: TLabel;
    lbl24: TLabel;
    lbl25: TLabel;
    lbl26: TLabel;
    lbl27: TLabel;
    lbl28: TLabel;
    lbl29: TLabel;
    lbl30: TLabel;
    lbl31: TLabel;
    btnAlterarCliente: TSpeedButton;
    btnIncluirCliente: TSpeedButton;
    lbl1: TLabel;
    edtCNPJCPF: TcxTextEdit;
    edtIERG: TcxTextEdit;
    edtNomeFantasiaApelido: TcxTextEdit;
    edtEndereco: TcxTextEdit;
    edtNumero: TcxTextEdit;
    edtBairro: TcxTextEdit;
    edtCidade: TcxTextEdit;
    edtUF: TcxTextEdit;
    edtCEP: TcxTextEdit;
    dbedtPEV_CLIENTE: TJvDBComboEdit;
    edtRazaoSocial: TcxTextEdit;
    edtObservacao: TcxTextEdit;
    lbl2: TLabel;
    pnlTotais: TPanel;
    grpTotalizadores: TGroupBox;
    lbl13: TLabel;
    dbedtFC_TOTAL_NOTA: TcxDBCurrencyEdit;
    grpInformacoes: TGroupBox;
    lbl18: TLabel;
    btnIncluirTransportador: TSpeedButton;
    btnAlterarTransportador: TSpeedButton;
    dbedtPEV_TRANSPORTADOR: TJvDBComboEdit;
    edtTransportador: TcxTextEdit;
    lbl15: TLabel;
    tsItens: TTabSheet;
    pnlItens: TPanel;
    pnlTituloItens: TPanel;
    dbedtNFI_PRODUTO: TcxDBTextEdit;
    dbedtNFI_DESCRICAO: TcxDBTextEdit;
    cxgrdItensPedido: TcxGrid;
    cxgrdbtblvwItens: TcxGridDBTableView;
    cxgrdlvl1: TcxGridLevel;
    pnlControlesItens: TPanel;
    btnIncluirItem: TBitBtn;
    btnAlterarItem: TBitBtn;
    btnExcluirItem: TBitBtn;
    btnVisualizarItem: TBitBtn;
    lbl10: TLabel;
    dbedtPEV_VALOR_DESCONTO: TcxDBCurrencyEdit;
    lbl14: TLabel;
    dbedtPEV_VALOR_ACRESCIMO: TcxDBCurrencyEdit;
    dbedtFC_PEDIDO_SUBTOTAL: TcxDBCurrencyEdit;
    lbl32: TLabel;
    lbl19: TLabel;
    lbl33: TLabel;
    lbl34: TLabel;
    lbl8: TLabel;
    lbl9: TLabel;
    btnIncluirFormaPagto: TSpeedButton;
    btnAlterarFormaPagto: TSpeedButton;
    dbedtPEV_FORMA_PAGAMENTO: TJvDBComboEdit;
    edtDescricaoFormaPagto: TcxTextEdit;
    lbl6: TLabel;
    btnAlterarVendedor: TSpeedButton;
    btnIncluirVendedor: TSpeedButton;
    lbl21: TLabel;
    dbedtPEV_VENDEDOR: TJvDBComboEdit;
    edtVendedor: TcxTextEdit;
    lbl22: TLabel;
    dbedtPEV_COMISSAO: TJvDBCalcEdit;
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
    lbl36: TLabel;
    dbedtPEV_COD_PED_CLIENTE: TcxDBTextEdit;
    lbl37: TLabel;
    dbedtPEV_COD_PED_VENDEDOR: TcxDBTextEdit;
    dbedtPEV_LIMITE_CREDITO: TcxDBCurrencyEdit;
    dbedtPEV_LIMITE_UTILIZADO: TcxDBCurrencyEdit;
    dbedtPEV_LIMITE_DISPONIVEL: TcxDBCurrencyEdit;
    pnlObservacoes: TPanel;
    grpObservacao: TGroupBox;
    dbmmoPEV_OBSERVACAO: TcxDBMemo;
    cxgrdbclmnItensPEVI_SEQUENCIA: TcxGridDBColumn;
    cxgrdbclmnItensPEVI_PRODUTO: TcxGridDBColumn;
    cxgrdbclmnItensPEVI_QUANTIDADE: TcxGridDBColumn;
    cxgrdbclmnItensPEVI_UN_VENDA: TcxGridDBColumn;
    cxgrdbclmnItensPEVI_VALOR_UNITARIO: TcxGridDBColumn;
    cxgrdbclmnItensPEVI_VALOR_DESCONTO: TcxGridDBColumn;
    cxgrdbclmnItensPEVI_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdbclmnItensPEVI_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnItensPEVI_VALOR_ACRESCIMO: TcxGridDBColumn;
    cxgrdbtblvwItensPEVI_VALOR_TOTAL: TcxGridDBColumn;
    btnLancarItens: TBitBtn;
    lbl7: TLabel;
    dbedtPEV_VOLUME: TJvDBCalcEdit;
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
    lbl16: TLabel;
    lbl42: TLabel;
    lbl38: TLabel;
    dbedtPEV_VALOR_RECEBIDO_DINHEIRO: TJvDBCalcEdit;
    dbedtPEV_VALOR_RECEBIDO_CARTAO: TJvDBCalcEdit;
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
    dbedtPEV_VALOR_RECEBIDO_CREDITO: TJvDBCalcEdit;
    grpRecebimentos: TGroupBox;
    lbl39: TLabel;
    lbl40: TLabel;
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
    edtDescricaoFormaPagto2: TcxTextEdit;
    dbedtPEV_FORMA_PAGAMENTO2: TJvDBComboEdit;
    pnlControleRecebimentos: TPanel;
    lbl43: TLabel;
    lbl44: TLabel;
    lbl45: TLabel;
    lbl46: TLabel;
    dbedtPEV_VALOR_TOTAL2: TcxDBCurrencyEdit;
    dbedtFC_VALOR_RECEBER_APRAZO: TcxDBCurrencyEdit;
    dbedtPEV_VALOR_TOTAL_RECEBIDO: TcxDBCurrencyEdit;
    dbedtPEV_VALOR_RECEBER_AVISTA: TcxDBCurrencyEdit;
    lbl41: TLabel;
    lbl48: TLabel;
    dbedtPEV_NATUREZA_OPERACAO: TJvDBComboEdit;
    edtDescricaoNatOp: TcxTextEdit;
    lbl47: TLabel;
    dbedtPEV_VALOR_IMPOSTO: TcxDBCurrencyEdit;
    btnBoleto: TBitBtn;
    lbl49: TLabel;
    dbcbbPEV_TABELA_PRECO: TJvDBComboEdit;
    btnIncluirTabelaPreco: TSpeedButton;
    btnAlterarTabelaPreco: TSpeedButton;
    edtDescricaoTabelaPreco: TcxTextEdit;
    lbl50: TLabel;
    btnAplicarDesconto: TBitBtn;
    cxgrdbclmnItensPEVI_DESC_RATEADO: TcxGridDBColumn;
    cxgrdbclmnItensPEVI_ACRESC_RATEADO: TcxGridDBColumn;
    lbl51: TLabel;
    dbcbbPEV_ACRESC_DESC_NF: TJvDBComboBox;
    btnGerarOS: TBitBtn;
    cxgrdbclmnItensPEVI_COMISSAO: TcxGridDBColumn;
    cxgrdbclmnItensPEVI_VALOR_COMISSAO: TcxGridDBColumn;
    lbl3: TLabel;
    dbedtPEV_AJUSTE: TJvDBCalcEdit;
    lbl54: TLabel;
    dbedtPEV_CARGA: TcxDBTextEdit;
    Label5: TLabel;
    dbcbbPEV_DESTACAR_TRANSP: TJvDBComboBox;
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
    cxgrdbtblvwItensPEVI_PESO_BRUTO: TcxGridDBColumn;
    cxgrdbtblvwItensPEVI_PESO_LIQUIDO: TcxGridDBColumn;
    cxgrdbtblvwItensPEVI_METRAGEM: TcxGridDBColumn;
    lbl55: TLabel;
    lbl56: TLabel;
    dbedtPEV_CAIXA: TJvDBComboEdit;
    edtNomeCaixa: TcxTextEdit;
    cxgrdbndtblvwItensPedidoBandedTableView1: TcxGridBandedTableView;
    cxgrdlvlItensEntrega: TcxGridLevel;
    cxgrdbtblvwItensEntrega: TcxGridDBTableView;
    cxgrdbclmncxgrdbtblvw1ItensPedidoDBTableView1PEVE_QUANTIDADE: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1ItensPedidoDBTableView1PEVE_DATA_ENTREGA: TcxGridDBColumn;
    btnImportar: TBitBtn;
    tsOrdensProducao: TTabSheet;
    Panel1: TPanel;
    Panel2: TPanel;
    dbedtOP_PRODUTO: TcxDBTextEdit;
    cxDBTextEdit2: TcxDBTextEdit;
    cxgrdOP: TcxGrid;
    cxgrdbtblvwOP: TcxGridDBTableView;
    cxGridBandedTableView1: TcxGridBandedTableView;
    cxGridDBTableView2: TcxGridDBTableView;
    cxGridLevel1: TcxGridLevel;
    cxGridLevel2: TcxGridLevel;
    Panel3: TPanel;
    btnAlterarOP: TBitBtn;
    btnExcluirOP: TBitBtn;
    btnVisualizarOP: TBitBtn;
    cxgrdbclmncxgrdbtblvw3OP_ID: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw3OP_PRODUTO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw3OP_DT_EMISSAO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw3OP_QUANTIDADE: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw3OP_STATUS: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw3OP_COLABORADOR: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw3OP_DT_PRODUCAO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw3COL_NOME: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw3PRD_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnItensPEVI_SELECIONADO: TcxGridDBColumn;
    cxgrdbclmnItensPEVI_TIPO_PRODUTO: TcxGridDBColumn;
    cxgrdbclmnGridDBTableView2OPI_SEQUENCIA: TcxGridDBColumn;
    cxgrdbclmnGridDBTableView2OPI_QUANTIDADE: TcxGridDBColumn;
    cxgrdbclmnGridDBTableView2OPI_DT_EMISSAO: TcxGridDBColumn;
    cxgrdbclmnGridDBTableView2OPI_VALOR_UNITARIO: TcxGridDBColumn;
    cxgrdbclmnGridDBTableView2OPI_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdbclmnGridDBTableView2OPI_PRODUTO: TcxGridDBColumn;
    cxgrdbclmnGridDBTableView2PRD_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnGridDBTableView2OPI_UNIDADE: TcxGridDBColumn;
    cxgrdbclmnGridDBTableView2OPI_TIPO_PRODUTO: TcxGridDBColumn;
    cxgrdbclmnOPOP_UNIDADE: TcxGridDBColumn;
    cxgrdbclmnOPOP_TIPO_PRODUTO: TcxGridDBColumn;
    cxgrdbclmnItensESTOQUE_RESERVADO: TcxGridDBColumn;
    cxgrdbclmnItensESTOQUE_PRODUTO: TcxGridDBColumn;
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
    dxComponentPrinter: TdxComponentPrinter;
    dxComponentPrinterLink1: TdxGridReportLink;
    cxgrdbclmnItensPMAR_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnItensPGRU_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnItensFC_ESTOQUE_DISPONIVEL: TcxGridDBColumn;
    cxgrdbclmnItensPEVI_QTDE_ESTOQUE: TcxGridDBColumn;
    btnIncluirEntrega: TBitBtn;
    btnExcluirEntrega: TBitBtn;
    edtEstoqueReservado: TcxTextEdit;
    edtEstoqueIndisponivel: TcxTextEdit;
    edt1: TcxTextEdit;
    btnOrcamento: TSpeedButton;
    img8: TImage;
    lbl58: TLabel;
    lblAberto: TLabel;
    lbl59: TLabel;
    img4: TImage;
    img5: TImage;
    btnProducaoOP: TBitBtn;
    btnImprimirOP: TBitBtn;
    lbl57: TLabel;
    btnDesmarcar: TBitBtn;
    btnMarcar: TBitBtn;
    lbl60: TLabel;
    btnIncluirNatOp: TSpeedButton;
    btnAlterarNatOp: TSpeedButton;
    btnDesbloquear: TBitBtn;
    grpAlerta: TGroupBox;
    dbmmoPEV_MENSAGEM_ALERTA: TcxDBMemo;
    grpDadosLiberacao: TGroupBox;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    dbedtPEV_USUARIO_LIBERACAO: TcxDBTextEdit;
    edtNomeUsuarioBloqueio: TcxTextEdit;
    dbedtPEV_DT_LIBERACAO: TcxDBTextEdit;
    cxgrdbtblvwOPOP_NR_CONTROLE: TcxGridDBColumn;
    edtPEV_DESP_ACESSORIA: TJvDBCalcEdit;
    lbl61: TLabel;
    btnAplicaAcrescimo: TBitBtn;
    tsMovPlanoContas: TTabSheet;
    Panel4: TPanel;
    cxgrdCadastro: TcxGrid;
    cxgrdCadastroDBTableView1: TcxGridDBTableView;
    cxgrdCadastroDBTableView1MOV_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_DT_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_HISTORICO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_VALOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_CONTA_DEBITO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PLC_CODIGO_DB: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PLC_DESCRICAO_DB: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_CONTA_CREDITO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PLC_CODIGO_CR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PLC_DESCRICAO_CR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_DT_COMPENSADO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_DT_AGENDADO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_USUARIO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_ORIGEM: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_ID_ORIGEM: TcxGridDBColumn;
    cxgrdCadastroLevel1: TcxGridLevel;
    Label9: TLabel;
    dbedtPEV_SALDO_FLEX: TcxDBCurrencyEdit;
    cxgrdbtblvwItensPEVI_SALDO_FLEX: TcxGridDBColumn;
    Label30: TLabel;
    dbcbbPEV_PRECO_VENDA_CUSTO: TJvDBComboBox;
    cxgrdbtblvwItensPEVI_DESP_ACESSORIA: TcxGridDBColumn;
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
    lbl52: TLabel;
    lbl53: TLabel;
    Label10: TLabel;
    dbedtPEV_PLACA: TcxDBTextEdit;
    dbedtPEV_PLACA_UF: TcxDBTextEdit;
    dbcbbPEV_TIPO_FRETE: TJvDBComboBox;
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
    procedure btnIncluirTransportadorClick(Sender: TObject);
    procedure btnAlterarVendedorClick(Sender: TObject);
    procedure btnAlterarFormaPagtoClick(Sender: TObject);
    procedure btnAlterarTransportadorClick(Sender: TObject);
    procedure dbedtPEV_TRANSPORTADORButtonClick(Sender: TObject);
    procedure btnVisualizarItemClick(Sender: TObject);
    procedure btnIncluirItemClick(Sender: TObject);
    procedure btnAlterarItemClick(Sender: TObject);
    procedure btnExcluirItemClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure dbedtPEV_TRANSPORTADORExit(Sender: TObject);
    procedure dbedtPEV_TRANSPORTADORKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbedtPEV_NATUREZA_OPERACAOExit(Sender: TObject);
    procedure dbedtPEV_NATUREZA_OPERACAOButtonClick(Sender: TObject);
    procedure dbedtPEV_NATUREZA_OPERACAOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnBoletoClick(Sender: TObject);
    procedure dbcbbPEV_TABELA_PRECOButtonClick(Sender: TObject);
    procedure dbcbbPEV_TABELA_PRECOExit(Sender: TObject);
    procedure dbcbbPEV_TABELA_PRECOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnAplicarDescontoClick(Sender: TObject);
    procedure btnIncluirTabelaPrecoClick(Sender: TObject);
    procedure btnAlterarTabelaPrecoClick(Sender: TObject);
    procedure btnGerarOSClick(Sender: TObject);
    procedure pgcManutencaoChange(Sender: TObject);
    procedure dbedtPEV_CAIXAExit(Sender: TObject);
    procedure dbedtPEV_CAIXAButtonClick(Sender: TObject);
    procedure dbedtPEV_CAIXAKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnIncluirEntregaClick(Sender: TObject);
    procedure btnExcluirEntregaClick(Sender: TObject);
    procedure dbedtPEV_FORMA_PAGAMENTOEnter(Sender: TObject);
    procedure btnImportarClick(Sender: TObject);
    procedure btnVisualizarOPClick(Sender: TObject);
    procedure btnAlterarOPClick(Sender: TObject);
    procedure btnExcluirOPClick(Sender: TObject);
    procedure SalvarGrade1Click(Sender: TObject);
    procedure RestaurarGradeDefault1Click(Sender: TObject);
    procedure ImprimirDadosClick(Sender: TObject);
    procedure ExportarrExcelClick(Sender: TObject);
    procedure ExportarTexto1Click(Sender: TObject);
    procedure ExportarHTMLClick(Sender: TObject);
    procedure ExpandirAgrupamentos1Click(Sender: TObject);
    procedure FecharGrupos1Click(Sender: TObject);
    procedure cxgrdbclmnItensPEVI_QUANTIDADECustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure btnOrcamentoClick(Sender: TObject);
    procedure btnProducaoOPClick(Sender: TObject);
    procedure btnImprimirOPClick(Sender: TObject);
    procedure btnMarcarClick(Sender: TObject);
    procedure btnDesmarcarClick(Sender: TObject);
    procedure cxgrdbclmnItensESTOQUE_PRODUTOCustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure cxgrdbclmnItensFC_ESTOQUE_DISPONIVELCustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure btnIncluirNatOpClick(Sender: TObject);
    procedure btnAlterarNatOpClick(Sender: TObject);
    procedure btnDesbloquearClick(Sender: TObject);
    procedure dbedtPEV_USUARIO_LIBERACAOPropertiesEditValueChanged(
      Sender: TObject);
    procedure btnAplicaAcrescimoClick(Sender: TObject);
    procedure edtPEV_DESP_ACESSORIAExit(Sender: TObject);
    procedure dbedtPEV_SALDO_FLEXPropertiesEditValueChanged(Sender: TObject);
    procedure cxgrdbtblvwItensPEVI_SALDO_FLEXCustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string; pSituacao: string): Boolean;
    procedure AjustarControlesTela(pSituacao: String);
    procedure CarregarDadosNatOp();
    procedure CarregarDadosCliente();
    procedure CarregarDadosFormaPagto();
    procedure CarregarDadosVendedor();
    procedure CarregarDadosTransportador();
    procedure CarregarDadosTabelaPreco;
    procedure CarregarDadosCaixa();
    procedure CarregarDadosUsuario();
    procedure AbrirFormularioManutencaoItem;
    procedure AbrirFormularioManutencaoEntrega;
    procedure AbrirFormularioManutencaoOP;
    procedure PedirLiberacao();

  public
    { Public declarations }
  end;

var
  FrmManPedidoVenda: TFrmManPedidoVenda;
  vAcaoItem, vAcaoOP: string;
  vAcaoEntrega: string;
  vAjustarCliente, vAjustarFormaPagto: string;
  vAjusteCliente, vAjusteFormaPagto: Currency;
  vNaturezaOperacao: TNaturezaOperacao;
  vFormaPgto: Integer;
  vClientePermiteDesconto: string;
  vBloquearEstoque: Boolean;

implementation

{$R *.dfm}

uses UClassPedidoVenda, UDMPedidoVenda, UClassGlobal, UClassCliente,
  UntPesquisar, UClassFormaPagto, UClassVendedor, UDMVendedor, UDMFormaPagto,
  UManPedidoVendaItem, UClassBoleto, UDMBoleto, UManBoletoConf,
  UClassTabelaPreco, UDMTabelaPreco, UManPedidoVendaDesAcre, UManTabelaPreco,
  UClassAuditoria, UManPedidoVendaImportarCompra, UClassNotaFiscalEmitida,
  UDMNaturezaOperacao, UCadBoletoConf, UClassCaixa, UDMCaixa, UManPedidoItemEntregue,
  UManOrdemProducao, UDMBase, UManNaturezaOperacao, UManLiberacaoSenha,
  UClassUsuario;


procedure TFrmManPedidoVenda.AbrirFormularioManutencaoEntrega;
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
  UClassPedidoVenda.AtualizarQueryListaItens(ParametroAbertura);
  cxgrdItensPedido.Refresh;
  AjustarControlesTela('ITENS');
  cxgrdItensPedido.SetFocus;
end;

procedure TFrmManPedidoVenda.AbrirFormularioManutencaoItem();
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
    FrmManPedidoVendaItem := TFrmManPedidoVendaItem.Create(Self, vAcaoItem, vAberturaItem);
    FrmManPedidoVendaItem.ShowModal;
  finally
    FrmManPedidoVendaItem.Release;
  end;

  //Atualizar itens do pedido
  UClassPedidoVenda.AtualizarQueryListaItens(ParametroAbertura);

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

procedure TFrmManPedidoVenda.AbrirFormularioManutencaoOP;
var
  vAberturaOP: TParametro;
  registro: TBookmark;
begin
  if (DMPedidoVenda.fdqryLISTA_ORDEM_PRODUCAO.RecordCount = 0) and (vAcaoOP <> 'I') then
    Exit;
  try
    vAberturaOP.pInteger01 := DMPedidoVenda.fdqryLISTA_ORDEM_PRODUCAOOP_ID.AsInteger;
    FrmManOrdemProducao := TFrmManOrdemProducao.Create(Self, vAcaoOP, vAberturaOP);
    FrmManOrdemProducao.ShowModal;
  finally
    FrmManOrdemProducao.Release;
  end;

  //Atualizar itens do pedido
  DMPedidoVenda.fdqryLISTA_ORDEM_PRODUCAO.Refresh;
  DMPedidoVenda.fdqryLISTA_ORDEM_PRODUCAO_ITEM.Refresh;
  cxgrdOP.SetFocus;
end;

procedure TFrmManPedidoVenda.AjustarControlesTela(pSituacao: String);
begin
  pnlDados.Enabled := True;
  // Dados Principais
  pnlDadosPrincipais.Enabled := ((Acao = 'I') or (Acao = 'A')) and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString <> 'F');
  // Itens
  btnIncluirItem.Enabled := ((Acao = 'I') or (Acao = 'A')) and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString <> 'F');
  btnAlterarItem.Enabled := ((Acao = 'I') or (Acao = 'A'));
  btnExcluirItem.Enabled := ((Acao = 'I') or (Acao = 'A')) and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString <> 'F');
  btnLancarItens.Visible := ((Acao = 'I') or (Acao = 'A')) and (pgcManutencao.ActivePage = tsDadosPrincipais);
  btnDesbloquear.Visible := (Acao = 'A') and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString = 'B');
  grpDadosLiberacao.Visible := (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_SENHA_LIBERACAO.AsInteger > 0);
  grpDadosLiberacao.Top := 200;

  btnAplicarDesconto.Visible := False;
  btnAplicaAcrescimo.Visible := False;

  // Habilitar controles conforme Configuração
  btnImportar.Visible := (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_IMPORTAR_ITENS.AsString = 'S');
  btnGerarOS.Visible := (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_GERAR_OP.AsString = 'S');
  tsOrdensProducao.TabVisible := (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_GERAR_OP.AsString = 'S');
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

  cxgrdlvlItensEntrega.Visible := (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_ENTREGAR_PARCIAL.AsString = 'S');

  if (pSituacao = 'SHOW') then
  begin
    vBloquearEstoque := False;
    dbedtPEV_FORMA_PAGAMENTO.Enabled := False;
    CarregarDadosNatOp;
    CarregarDadosCliente;
    CarregarDadosVendedor;
    CarregarDadosFormaPagto;
    CarregarDadosTransportador;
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
//    btnAplicarDesconto.Visible := ((Acao = 'I') or (Acao = 'A'));
//    btnAplicaAcrescimo.Visible := ((Acao = 'I') or (Acao = 'A'));
    btnExcluirEntrega.Visible := False;
    btnIncluirEntrega.Visible := False;
    pgcManutencao.ActivePage := tsDadosPrincipais;
    tsFinanceiro.TabVisible := (DMPedidoVenda.fdqryLISTA_RECEBIMENTO.RecordCount > 0) or (DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2.RecordCount > 0);
    btnConfirmar.Enabled := (Acao <> 'I');
    if (Acao = 'I') or (Acao = 'A') and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString <> 'F') then
      dbedtPEV_NATUREZA_OPERACAO.SetFocus;
    if (Acao = 'A') and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString = 'F') then
    begin
      btnAplicarDesconto.Enabled := False;
      btnLancarItens.Left := btnAplicarDesconto.Left;
    end;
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
    btnAplicarDesconto.Visible := ((Acao = 'I') or (Acao = 'A')) and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString <> 'F');

    btnAplicarDesconto.Visible := ((Acao = 'I') or (Acao = 'A'));
    btnAplicaAcrescimo.Visible := ((Acao = 'I') or (Acao = 'A'));
      btnExcluirEntrega.Enabled := (DMPedidoVenda.fdqryLISTA_PED_VENDA_ITEM_ENTREGUE.RecordCount > 0);

    if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_ENTREGAR_PARCIAL.AsString = 'S') and (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.RecordCount > 0) then
    begin
      btnIncluirEntrega.Visible := True;
      btnExcluirEntrega.Visible := True;
    end;
  end
  else
  if (pSituacao = 'OP') then
  begin
    tsItens.TabVisible := True;
    pgcManutencao.ActivePage := tsOrdensProducao;
    btnProducaoOP.Enabled:= ((Acao = 'I') or (Acao = 'A'));
    btnAlterarOP.Enabled := ((Acao = 'I') or (Acao = 'A'));
    btnExcluirOP.Enabled := ((Acao = 'I') or (Acao = 'A'));
    cxgrdOP.SetFocus;
    btnCancelar.Enabled := (Acao <> 'A');
    btnConfirmar.Enabled := True;
  end;
end;

procedure TFrmManPedidoVenda.PedirLiberacao;
begin
  if (Assigned(FrmManLiberacaoSenha)) then
    Exit;
  Application.CreateForm(TFrmManLiberacaoSenha, FrmManLiberacaoSenha);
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
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString := 'B';
    end;
  finally
    FreeAndNil(FrmManLiberacaoSenha);
  end
end;

procedure TFrmManPedidoVenda.btnVisualizarOPClick(Sender: TObject);
begin
  inherited;
  vAcaoOP := 'V';
  AbrirFormularioManutencaoOP;
end;

procedure TFrmManPedidoVenda.btnIncluirTransportadorClick(Sender: TObject);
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
    dbedtPEV_TRANSPORTADOR.SetFocus;
  end;
end;

procedure TFrmManPedidoVenda.btnAlterarTabelaPrecoClick(Sender: TObject);
var
  vAberturaTabelaPreco: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TABELA_PRECO.AsInteger > 0))then
    Exit;
  vAberturaTabelaPreco.pInteger01 := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TABELA_PRECO.AsInteger;
  try
    frmManTabelaPreco := TfrmManTabelaPreco.Create(Self, 'A', vAberturaTabelaPreco);
    frmManTabelaPreco.ShowModal;
  finally
    frmManTabelaPreco.Release;
    dbcbbPEV_TABELA_PRECO.SetFocus;
  end;
end;

procedure TFrmManPedidoVenda.btnAlterarTransportadorClick(Sender: TObject);
var
  vAberturaTransportador: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TRANSPORTADOR.AsInteger > 0))then
    Exit;
  vAberturaTransportador.pInteger01 := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TRANSPORTADOR.AsInteger;
  try
    frmManTransportador := TfrmManTransportador.Create(Self, 'A', vAberturaTransportador);
    frmManTransportador.ShowModal;
  finally
    frmManTransportador.Release;
    dbedtPEV_TRANSPORTADOR.SetFocus;
  end;
end;

procedure TFrmManPedidoVenda.btnAlterarVendedorClick(Sender: TObject);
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

procedure TFrmManPedidoVenda.btnAplicarDescontoClick(Sender: TObject);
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

procedure TFrmManPedidoVenda.btnBoletoClick(Sender: TObject);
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

procedure TFrmManPedidoVenda.btnIncluirVendedorClick(Sender: TObject);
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

procedure TFrmManPedidoVenda.btnIncluirTabelaPrecoClick(Sender: TObject);
var
  vAberturaTabelaPreco: TParametro;
begin
  inherited;
  vAberturaTabelaPreco.pInteger01 := 0;
  try
    frmManTabelaPreco := TfrmManTabelaPreco.Create(Self, 'I', vAberturaTabelaPreco);
    frmManTabelaPreco.ShowModal;
  finally
    frmManTabelaPreco.Release;
    dbcbbPEV_TABELA_PRECO.SetFocus;
  end;
end;

procedure TFrmManPedidoVenda.btnAplicaAcrescimoClick(Sender: TObject);
var
  vParametroAcresc: TParametro;
begin
  inherited;
//  if (vClientePermiteDesconto = 'N') then
//  begin
//    MessageDlg('Cliente não permite aplicar acréscimo - VERIFIQUE', mtWarning,[mbOk], 0);
//    Exit;
//  end;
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

procedure TFrmManPedidoVenda.btnAlterarClienteClick(Sender: TObject);
var
  vAberturaCliente: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CLIENTE.AsInteger > 0))then
    Exit;
  vAberturaCliente.pInteger01 := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CLIENTE.AsInteger;
  try
    FrmManCliente := TFrmManCliente.Create(Self, 'A', vAberturaCliente);
    FrmManCliente.ShowModal;
  finally
    FrmManCliente.Release;
  end;
  CarregarDadosCliente;
end;

procedure TFrmManPedidoVenda.btnAlterarFormaPagtoClick(Sender: TObject);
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

procedure TFrmManPedidoVenda.btnAlterarItemClick(Sender: TObject);
begin
  inherited;
  vAcaoItem := 'A';
  AbrirFormularioManutencaoItem;
end;

procedure TFrmManPedidoVenda.btnAlterarNatOpClick(Sender: TObject);
var
  vAbertura: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NATUREZA_OPERACAO.AsInteger > 0))then
    Exit;
  vAbertura.pInteger01 := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NATUREZA_OPERACAO.AsInteger;
  try
    FrmManNaturezaOperacao := TFrmManNaturezaOperacao.Create(Self, 'A', vAbertura);
    FrmManNaturezaOperacao.ShowModal;
  finally
    FrmManNaturezaOperacao.Release;
    dbedtPEV_NATUREZA_OPERACAO.SetFocus;
  end;
end;

procedure TFrmManPedidoVenda.btnAlterarOPClick(Sender: TObject);
begin
  inherited;
  vAcaoOP := 'A';
  AbrirFormularioManutencaoOP;
end;

procedure TFrmManPedidoVenda.btnCancelarClick(Sender: TObject);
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

procedure TFrmManPedidoVenda.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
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

procedure TFrmManPedidoVenda.btnDesbloquearClick(Sender: TObject);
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

procedure TFrmManPedidoVenda.btnDesmarcarClick(Sender: TObject);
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

procedure TFrmManPedidoVenda.btnIncluirEntregaClick(Sender: TObject);
begin
  inherited;
  vAcaoEntrega := 'I';
  AbrirFormularioManutencaoEntrega;
end;

procedure TFrmManPedidoVenda.btnExcluirEntregaClick(Sender: TObject);
begin
  inherited;
  vAcaoEntrega := 'E';
  AbrirFormularioManutencaoEntrega;
end;

procedure TFrmManPedidoVenda.btnExcluirItemClick(Sender: TObject);
begin
  inherited;
  vAcaoItem := 'E';
  AbrirFormularioManutencaoItem;
end;

procedure TFrmManPedidoVenda.btnExcluirOPClick(Sender: TObject);
begin
  inherited;
  vAcaoOP := 'E';
  AbrirFormularioManutencaoOP;
end;

procedure TFrmManPedidoVenda.btnGerarOSClick(Sender: TObject);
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

procedure TFrmManPedidoVenda.btnImportarClick(Sender: TObject);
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

procedure TFrmManPedidoVenda.btnImprimirOPClick(Sender: TObject);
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

procedure TFrmManPedidoVenda.btnIncluirClienteClick(Sender: TObject);
var
  vAberturaCliente: TParametro;
begin
  inherited;
  vAberturaCliente.pInteger01 := 0;
  try
    FrmManCliente := TFrmManCliente.Create(Self, 'I', vAberturaCliente);
    FrmManCliente.ShowModal;
  finally
    FrmManCliente.Release;
  end;
end;

procedure TFrmManPedidoVenda.btnIncluirFormaPagtoClick(Sender: TObject);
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

procedure TFrmManPedidoVenda.btnIncluirItemClick(Sender: TObject);
begin
  inherited;
  vAcaoItem := 'I';
  AbrirFormularioManutencaoItem;
end;

procedure TFrmManPedidoVenda.btnIncluirNatOpClick(Sender: TObject);
var
  vAberturaNatOp: TParametro;
begin
  inherited;
  vAberturaNatOp.pInteger01 := 0;
  try
    FrmManNaturezaOperacao := TFrmManNaturezaOperacao.Create(Self, 'I', vAberturaNatOp);
    FrmManNaturezaOperacao.ShowModal;
  finally
    FrmManNaturezaOperacao.Release;
    dbedtPEV_NATUREZA_OPERACAO.SetFocus;
  end;
end;

procedure TFrmManPedidoVenda.btnLancarItensClick(Sender: TObject);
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

procedure TFrmManPedidoVenda.btnMarcarClick(Sender: TObject);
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

procedure TFrmManPedidoVenda.btnOrcamentoClick(Sender: TObject);
begin
  inherited;
  if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString = 'O') then
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString := 'A'
  else
  if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString = 'A') then
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString := 'O';
  AjustarControlesTela('');
end;

procedure TFrmManPedidoVenda.btnProducaoOPClick(Sender: TObject);
begin
  inherited;
  vAcaoOP := 'P';
  AbrirFormularioManutencaoOP;
end;

procedure TFrmManPedidoVenda.btnVisualizarItemClick(Sender: TObject);
begin
  inherited;
  vAcaoItem := 'V';
  AbrirFormularioManutencaoItem;;
end;

procedure TFrmManPedidoVenda.CarregarDadosCaixa;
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

procedure TFrmManPedidoVenda.CarregarDadosCliente;
Var
  objCliente : TCliente;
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
  // SE ESTIVER INCLUINDO LIMPA AS DADOS PARA ATUALIZA-LOS
  if (Acao = 'I') then
  begin
    //Carrego os dados da tabela de preco
    CarregarDadosTabelaPreco;
    //Carrego os dados do vendedor se estiver no cadastro do cliente
    CarregarDadosVendedor;
    //Carrego os dados da forma de pagamento se estiver no cadastro do cliente
    CarregarDadosFormaPagto;
  end;

  objCliente := TCliente.Create;
  try
    if (not (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CLIENTE.AsInteger > 0)) then
      exit;
    //Carregando o objeto cliente;
    objCliente := UClassCliente.RetornarDadosCliente(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CLIENTE.AsInteger);
    {Caso não encontrar CLIENTE para o ID informado}
    if (objCliente.CliId = 0) then
    begin

      MessageDlg('Não existe Cliente cadastrado para o ID informado', mtWarning, [mbOK], 0);
      dbedtPEV_CLIENTE.Clear;
      dbedtPEV_CLIENTE.SetFocus;
      Exit;
    end;

    //Carregando os campos
    edtRazaoSocial.Text    := objCliente.CliRSocialNome;
    edtNomeFantasiaApelido.Text := objCliente.CliFantasiaApelido;
    edtCNPJCPF.Text         := objCliente.CliCNPJCPF;
    edtIERG.Text            := objCliente.CliIERG;
    edtEndereco.Text        := objCliente.CliEndereco;
    edtNumero.Text          := objCliente.CliNumero;
    edtBairro.Text          := objCliente.CliBairro;
    edtCep.Text             := objCliente.CliCep;
    edtCidade.Text          := objCliente.CliCidade.CidNome;
    edtUF.Text              := objCliente.CliCidade.CidUF;
    edtObservacao.Text     := objCliente.CliObservacao;

    if ((Acao = 'I') or (Acao = 'A')) and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString <> 'F') then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_LIMITE_CREDITO.AsCurrency    := objCliente.CliLimiteCredito;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_LIMITE_DISPONIVEL.AsCurrency := objCliente.CliLimiteDisponivel;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_LIMITE_UTILIZADO.AsCurrency  := objCliente.CliLimiteCredito - objCliente.CliLimiteDisponivel;

      if DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_PRECO_VENDA_CUSTO.AsString = EmptyStr then
        DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_PRECO_VENDA_CUSTO.AsString := objCliente.CliPrecoVendaCusto;

      //Pego a tabela de preco do cliente
      if (objCliente.CliTabelaPreco > 0) and not(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TABELA_PRECO.AsInteger > 0) then
        DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TABELA_PRECO.AsInteger    := objCliente.CliTabelaPreco;

      //Pego o vendedor do cliente
      if (objCliente.CliVendedor > 0) and not(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VENDEDOR.AsInteger > 0) then
        DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VENDEDOR.AsInteger    := objCliente.CliVendedor;

      if (objCliente.CliFormaPagto > 0) and not(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_FORMA_PAGAMENTO.AsInteger > 0) then
        DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_FORMA_PAGAMENTO.AsInteger    := objCliente.CliFormaPagto;

      // Ajuste busca do cliente mas se forma de pagamento não permitir Ajustar ai o ajuste volta pra 100%
      if (Acao = 'I') and (objCliente.CliAjuste > -1) then
      begin
        DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_AJUSTE.AsCurrency := objCliente.CliAjuste;
        vAjusteCliente := objCliente.CliAjuste;
      end;

      vAjustarCliente := objCliente.CliAjustar;
      vClientePermiteDesconto := objCliente.CliPermiteDesconto;

      // Verificar Mensagem de alerta
      dbmmoPEV_MENSAGEM_ALERTA.Lines := UClassCliente.MensagemAlertaFinanceiro(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CLIENTE.AsInteger);          //
      if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_BLOQUEAR_FINANCEIRO.AsString = 'S')
       and not(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_SENHA_LIBERACAO.AsInteger > 0)
       and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString = 'A') and (dbmmoPEV_MENSAGEM_ALERTA.Text <> Emptystr) then
        PedirLiberacao;

      if (objCliente.CliMsgAlerta <> EmptyStr) then
        Application.MessageBox(PWideChar(objCliente.CliMsgAlerta), 'Mensagem de Alerta do Cliente', mb_iconinformation + mb_ok);

    end;
    //Carrego os dados da tabela de preco
    CarregarDadosTabelaPreco;
    //Carrego os dados do vendedor se estiver no cadastro do cliente
    CarregarDadosVendedor;
    //Carrego os dados da forma de pagamento se estiver no cadastro do cliente
    CarregarDadosFormaPagto;
  finally
    objCliente.Free;
  end;
end;

procedure TFrmManPedidoVenda.CarregarDadosFormaPagto;
var
  objFormaPagto: TFormaPagto;
begin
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

      dbedtPEV_AJUSTE.Enabled := (objFormaPagto.FpgAjustar <> 'N') and (vAjustarCliente <> 'N');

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

procedure TFrmManPedidoVenda.CarregarDadosNatOp;
begin
  if (dbedtPEV_NATUREZA_OPERACAO.Text = EmptyStr) then
    Exit;
  vNaturezaOperacao := UClassNaturezaOperacao.RetornarDadosNatOp(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NATUREZA_OPERACAO.AsInteger);
  edtDescricaoNatOp.Text := vNaturezaOperacao.NopDescricao;
  if (Acao = 'I') or (Acao = 'A') then
  begin
    if (vNaturezaOperacao.NopId = 0) then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NATUREZA_OPERACAO.Clear;
      dbedtPEV_NATUREZA_OPERACAO.SetFocus;
      raise Exception.Create('Natureza de operação informada não Existe');
    end;
    if (vNaturezaOperacao.NopEmitirReceber = 'R') then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NATUREZA_OPERACAO.Clear;
      edtDescricaoNatOp.Clear;
      dbedtPEV_NATUREZA_OPERACAO.SetFocus;
      raise Exception.Create('Natureza de operação informada deve ser de EMISSÃO');
    end;
    if not(vNaturezaOperacao.NopDestinatarioRemetente = 'C') then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NATUREZA_OPERACAO.Clear;
      edtDescricaoNatOp.Clear;
      dbedtPEV_NATUREZA_OPERACAO.SetFocus;
      raise Exception.Create('Natureza de operação informada deve ser destinada a CLIENTE');
    end;
    if (vNaturezaOperacao.NopStatus = 'I') then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NATUREZA_OPERACAO.Clear;
      edtDescricaoNatOp.Clear;
      dbedtPEV_NATUREZA_OPERACAO.SetFocus;
      raise Exception.Create('Natureza de operação INATIVA não pode ser informada no Pedido.');
    end;

    if (vNaturezaOperacao.NopPedirLiberacao = 'S')  and
       not(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_SENHA_LIBERACAO.AsInteger > 0)
       and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString = 'A') then
      PedirLiberacao;

    //AjustarControlesTela('NAT');
    dbedtPEV_FORMA_PAGAMENTO.Enabled := (vNaturezaOperacao.NopGeraFinanceiro = 'S');
    btnDesbloquear.Visible := (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString = 'B');
    grpDadosLiberacao.Top := 200;
  end;
end;

procedure TFrmManPedidoVenda.CarregarDadosTabelaPreco;
var
  vTabelaPreco : TTabelaPreco;
begin
  if (dbcbbPEV_TABELA_PRECO.Text = EmptyStr) then
  begin
    dbcbbPEV_TABELA_PRECO.Clear;
    Exit;
  end;
  vTabelaPreco := UClassTabelaPreco.RetornaDadosTabelaPreco(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TABELA_PRECO.AsInteger);
  if (vTabelaPreco.TbpId <> 0)then
    edtDescricaoTabelaPreco.Text := vTabelaPreco.TbpDescricao
  else
    edtDescricaoTabelaPreco.Clear;
  if ((Acao = 'I') or (Acao = 'A')) and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString <> 'F')  then
  begin
    if (vTabelaPreco.TbpId = 0) then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TABELA_PRECO.Clear;
      dbcbbPEV_TABELA_PRECO.SetFocus;
      raise Exception.Create('Tabela de Preço informada não existe.');
    end;
    if (vTabelaPreco.TbpStatus = 'I') then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TABELA_PRECO.Clear;
      dbcbbPEV_TABELA_PRECO.SetFocus;
      raise Exception.Create('Tabela de Preço INATIVA não pode ser informada.');
    end;
  end;
end;

procedure TFrmManPedidoVenda.CarregarDadosTransportador;
var
  vTransportador : TTransportador;
begin
  if not(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TRANSPORTADOR.AsInteger > 0) then
    Exit;
  vTransportador := UClassTransportador.RetornarDadosTransportador(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TRANSPORTADOR.AsInteger);
  edtTransportador.Text := vTransportador.TranspRSocialNome;
  if (Acao = 'I') or (Acao = 'A') then
  begin
    if (vTransportador.TranspId = 0) then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TRANSPORTADOR.Clear;
      edtTransportador.Clear;
      dbedtPEV_TRANSPORTADOR.SetFocus;
      raise Exception.Create('Transportador informada não existe.');
    end;
    if (vTransportador.TranspStatus = 'I') then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TRANSPORTADOR.Clear;
      edtTransportador.Clear;
      dbedtPEV_TRANSPORTADOR.SetFocus;
      raise Exception.Create('Transportador INATIVO não pode ser informado.');
    end;
  end;
end;

procedure TFrmManPedidoVenda.CarregarDadosUsuario;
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

procedure TFrmManPedidoVenda.CarregarDadosVendedor;
var
  vVendedor : TVendedor;
begin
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
    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_COMISSAO.IsNull) and (vNaturezaOperacao.NopGeraFinanceiro = 'S') then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_COMISSAO.AsCurrency := vVendedor.VdrComissao ;
  end;
end;

procedure TFrmManPedidoVenda.cxgrdbclmnItensESTOQUE_PRODUTOCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if (AViewInfo.GridRecord.Values[cxgrdbclmnItensESTOQUE_PRODUTO.Index] < 0)then
  begin
    ACanvas.Canvas.Font.Color := $000000B9;
    ACanvas.Canvas.Font.Style := [fsBold];
  end
end;

procedure TFrmManPedidoVenda.cxgrdbclmnItensFC_ESTOQUE_DISPONIVELCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if (AViewInfo.GridRecord.Values[cxgrdbclmnItensFC_ESTOQUE_DISPONIVEL.Index] < 0)then
  begin
    ACanvas.Canvas.Font.Color := $000000B9;
    ACanvas.Canvas.Font.Style := [fsBold];
  end
end;

procedure TFrmManPedidoVenda.cxgrdbclmnItensPEVI_QUANTIDADECustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if (AViewInfo.GridRecord.Values[cxgrdbclmnItensPEVI_QTDE_ESTOQUE.Index] > AViewInfo.GridRecord.Values[cxgrdbclmnItensESTOQUE_PRODUTO.Index])then
  begin
    ACanvas.Canvas.Brush.Color := $009F9FFF;
    ACanvas.Canvas.Font.Color := clBlack;
    ACanvas.Canvas.Font.Style := [fsBold];
  end
  else
  if (AViewInfo.GridRecord.Values[cxgrdbclmnItensPEVI_QTDE_ESTOQUE.Index] > AViewInfo.GridRecord.Values[cxgrdbclmnItensFC_ESTOQUE_DISPONIVEL.Index])then
  begin
    ACanvas.Canvas.Brush.Color := $0000EAEA;
    ACanvas.Canvas.Font.Color := clBlack;
    ACanvas.Canvas.Font.Style := [fsBold];
  end
  else
  begin
    ACanvas.Canvas.Brush.Color := $00C1FF84;
    ACanvas.Canvas.Font.Color := clBlack;
    ACanvas.Canvas.Font.Style := [fsBold];
  end;
end;

procedure TFrmManPedidoVenda.cxgrdbtblvwItensPEVI_SALDO_FLEXCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if (AViewInfo.GridRecord.Values[cxgrdbtblvwItensPEVI_SALDO_FLEX.Index] < 0)then
    ACanvas.Canvas.Font.Color := $000000B9
  else
  if (AViewInfo.GridRecord.Values[cxgrdbtblvwItensPEVI_SALDO_FLEX.Index] > 0)then
    ACanvas.Canvas.Font.Color := clBlue;
end;

procedure TFrmManPedidoVenda.dbcbbPEV_TABELA_PRECOButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassTabelaPreco.RetornarQueryPesquisa, 890, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Tabela de Preço';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TABELA_PRECO.AsInteger := DMTabelaPreco.fdqryPESQUISA_TABELA_PRECOTBP_ID.AsInteger;
        CarregarDadosTabelaPreco;
        dbedtPEV_VENDEDOR.SetFocus;
      end
      else
        dbedtPEV_VENDEDOR.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassTabelaPreco.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVenda.dbcbbPEV_TABELA_PRECOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosTabelaPreco;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVenda.dbcbbPEV_TABELA_PRECOKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbcbbPEV_TABELA_PRECO.text = EmptyStr) then
    dbcbbPEV_TABELA_PRECOButtonClick(self);
end;

procedure TFrmManPedidoVenda.dbedtPEV_CAIXAButtonClick(Sender: TObject);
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

procedure TFrmManPedidoVenda.dbedtPEV_CAIXAExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCaixa;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryTB_PEDIDO_VENDA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVenda.dbedtPEV_CAIXAKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtPEV_CAIXA.Text = EmptyStr) then
    dbedtPEV_CAIXAButtonClick(sender);
end;

procedure TFrmManPedidoVenda.dbedtPEV_CLIENTEButtonClick(Sender: TObject);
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

procedure TFrmManPedidoVenda.dbedtPEV_CLIENTEExit(Sender: TObject);
begin
  inherited;
  try
    vAjustarCliente := 'S';
    vAjusteCliente  := -1;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_LIMITE_CREDITO.Clear;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_LIMITE_DISPONIVEL.Clear;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_LIMITE_UTILIZADO.Clear;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TABELA_PRECO.Clear;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VENDEDOR.Clear;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_FORMA_PAGAMENTO.Clear;
    dbedtPEV_AJUSTE.Enabled := True;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_AJUSTE.AsCurrency := DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_PERCENTUAL_AJUSTE.AsCurrency;
    dbmmoPEV_MENSAGEM_ALERTA.Clear;
    if (vNaturezaOperacao.NopPedirLiberacao <> 'S') then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_USUARIO_LIBERACAO.Clear;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_SENHA_LIBERACAO.Clear;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DT_LIBERACAO.Clear;
      grpDadosLiberacao.Visible := (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_SENHA_LIBERACAO.AsInteger > 0);
    end;
    CarregarDadosCliente;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVenda.dbedtPEV_CLIENTEKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtPEV_CLIENTE.text = EmptyStr) then
    dbedtPEV_CLIENTEButtonClick(self);
end;

procedure TFrmManPedidoVenda.edtPEV_DESP_ACESSORIAExit(Sender: TObject);
begin
  inherited;
  //Rateando outras despesas acessórias para os itens do pedido.
  if (Acao = 'I') or (Acao = 'A') then
  begin
    RatearOutrasDespesasAcessorias;
    CalcularValorPedidoVenda(Acao);
  end;
end;

procedure TFrmManPedidoVenda.dbedtPEV_FORMA_PAGAMENTOButtonClick(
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

procedure TFrmManPedidoVenda.dbedtPEV_FORMA_PAGAMENTOEnter(Sender: TObject);
begin
  inherited;
  vFormaPgto := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_FORMA_PAGAMENTO.AsInteger;
end;

procedure TFrmManPedidoVenda.dbedtPEV_FORMA_PAGAMENTOExit(Sender: TObject);
var
  vAlterarAcresDesc: Boolean;
begin
  inherited;
  try
    vAlterarAcresDesc := False;
    vAjustarFormaPagto := 'S';
    vAjusteFormaPagto  := -1;
    if (vAjusteCliente > -1) then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_AJUSTE.AsCurrency := vAjusteCliente
    else
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_AJUSTE.AsCurrency := DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_PERCENTUAL_AJUSTE.AsCurrency;

    CarregarDadosFormaPagto;

    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_FORMA_PAGAMENTO.AsInteger > 0) and
       (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_FORMA_PAGAMENTO.AsInteger <> vFormaPgto) and
       (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.RecordCount > 0)  then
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

procedure TFrmManPedidoVenda.dbedtPEV_FORMA_PAGAMENTOKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtPEV_FORMA_PAGAMENTO.text = EmptyStr) then
    dbedtPEV_FORMA_PAGAMENTOButtonClick(self);
end;

procedure TFrmManPedidoVenda.dbedtPEV_NATUREZA_OPERACAOButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassNaturezaOperacao.RetornarQueryPesquisa('E'), 800, 500);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Natureza Operação';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NATUREZA_OPERACAO.AsInteger := DMNaturezaOperacao.fdqryPESQUISA_NAT_OPNOP_ID.AsInteger;
        CarregarDadosNatOp;
      end;
    finally
      FrmPesquisar.Release;
      UClassNaturezaOperacao.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryTB_PEDIDO_VENDA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVenda.dbedtPEV_NATUREZA_OPERACAOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosNatOp;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVenda.dbedtPEV_NATUREZA_OPERACAOKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((Key = VK_RETURN) and (dbedtPEV_NATUREZA_OPERACAO.Text = EmptyStr)) then
    dbedtPEV_NATUREZA_OPERACAOButtonClick(self);
end;

procedure TFrmManPedidoVenda.dbedtPEV_SALDO_FLEXPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_SALDO_FLEX.AsCurrency > 0) then
    dbedtPEV_SALDO_FLEX.Style.Font.Color := clGreen
  else
  if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_SALDO_FLEX.AsCurrency < 0) then
    dbedtPEV_SALDO_FLEX.Style.Font.Color := clRed
  else
    dbedtPEV_SALDO_FLEX.Style.Font.Color := clBlue;
end;

procedure TFrmManPedidoVenda.dbedtPEV_TRANSPORTADORButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassTransportador.RetornaQueryPesquisa, 895, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Transportador';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TRANSPORTADOR.AsString := DMTransportador.fdqryPESQUISA_TRANSPORTADORTRANSP_ID.AsString;
        CarregarDadosTransportador;
      end;
      dbedtPEV_TRANSPORTADOR.SetFocus;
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

procedure TFrmManPedidoVenda.dbedtPEV_TRANSPORTADORExit(Sender: TObject);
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

procedure TFrmManPedidoVenda.dbedtPEV_TRANSPORTADORKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtPEV_TRANSPORTADOR.text = EmptyStr) then
    dbedtPEV_TRANSPORTADORButtonClick(self);
end;

procedure TFrmManPedidoVenda.dbedtPEV_USUARIO_LIBERACAOPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  CarregarDadosUsuario;
end;

procedure TFrmManPedidoVenda.dbedtPEV_VENDEDORButtonClick(Sender: TObject);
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

procedure TFrmManPedidoVenda.dbedtPEV_VENDEDORExit(Sender: TObject);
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

procedure TFrmManPedidoVenda.dbedtPEV_VENDEDORKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtPEV_VENDEDOR.text = EmptyStr) then
    dbedtPEV_VENDEDORButtonClick(self);
end;

procedure TFrmManPedidoVenda.ExpandirAgrupamentos1Click(Sender: TObject);
begin
  inherited;
  cxgrdbtblvwItens.DataController.Groups.FullExpand;
end;

procedure TFrmManPedidoVenda.ExportarHTMLClick(Sender: TObject);
begin
  inherited;
  ExportGridToHTML('Itens Pedido: ' + DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsString + '.html', cxgrdItensPedido, False);
  ShellExecute(Handle, 'open', pchar('Itens Pedido: ' + DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsString + '.html'), nil, nil, SW_SHOW);
end;

procedure TFrmManPedidoVenda.ExportarrExcelClick(Sender: TObject);
begin
  inherited;
  ExportGridToExcel('Itens Pedido: ' + DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsString + '.xls', cxgrdItensPedido, False);
  ShellExecute(Handle, 'open', pchar('Itens Pedido: ' + DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsString + '.xls'), nil, nil, SW_SHOW);
end;

procedure TFrmManPedidoVenda.ExportarTexto1Click(Sender: TObject);
begin
  inherited;
  ExportGridToText('Itens Pedido: ' + DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsString + '.txt', cxgrdItensPedido, False);
  ShellExecute(Handle, 'open', pchar('Itens Pedido: ' + DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsString + '.txt'), nil, nil, SW_SHOW);
end;

procedure TFrmManPedidoVenda.FecharGrupos1Click(Sender: TObject);
begin
  inherited;
  cxgrdbtblvwItens.DataController.Groups.FullCollapse;
end;

procedure TFrmManPedidoVenda.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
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
    if (Key = VK_F5) and (btnGerarOS.Enabled) and (btnGerarOS.Visible) then
      btnGerarOS.Click
    else
    if (Key = VK_F6) and (btnAplicaAcrescimo.Enabled) and (btnAplicaAcrescimo.Visible) then
      btnAplicaAcrescimo.Click
    else
    if (Key = VK_F7) and (btnAplicarDesconto.Enabled) and (btnAplicarDesconto.Visible) then
      btnAplicarDesconto.Click
    else
    if (Key = VK_F9) and (btnIncluirEntrega.Enabled) and (btnIncluirEntrega.Visible) then
      btnIncluirEntrega.Click
    else
    if (Key = VK_F10) and (btnExcluirItem.Enabled) and (btnExcluirItem.Visible)  then
      btnExcluirItem.Click
    else
    if (Key = VK_F11) and (btnExcluirEntrega.Enabled) and (btnExcluirEntrega.Visible) then
      btnExcluirEntrega.Click;
  end
  else
  if (pgcManutencao.ActivePage = tsOrdensProducao) then
  begin
    if (Key = VK_F3) and (btnAlterarOP.Enabled)then
      btnAlterarOP.Click
    else
    if (Key = VK_F4) and (btnVisualizarOP.Enabled) then
      btnVisualizarOP.Click
    else
    if (Key = VK_F10) and (btnExcluirOP.Enabled) then
      btnExcluirOP.Click
    else
    if (Key = VK_F5) and (btnProducaoOP.Enabled) then
      btnProducaoOP.Click
    else
    if (Key = VK_F8) and (btnImprimirOP.Enabled) then
      btnImprimirOP.Click;
  end;
end;

procedure TFrmManPedidoVenda.FormShow(Sender: TObject);
begin
  inherited;
  try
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

procedure TFrmManPedidoVenda.ImprimirDadosClick(Sender: TObject);
begin
  inherited;
  dxComponentPrinterLink1.PDFExportOptions.Title := 'Itens Pedido: ' + DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsString;
  dxComponentPrinterLink1.PDFExportOptions.DefaultFileName := 'Itens Pedido: ' + DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsString;
  dxComponentPrinterLink1.Preview;
end;

procedure TFrmManPedidoVenda.pgcManutencaoChange(Sender: TObject);
begin
  inherited;
  if (pgcManutencao.ActivePage = tsDadosPrincipais) then
    AjustarControlesTela('SHOW')
  else
  if (pgcManutencao.ActivePage = tsItens) then
  begin
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Refresh;
    AjustarControlesTela('ITENS')
  end
  else
  if (pgcManutencao.ActivePage = tsOrdensProducao) then
  begin
    UClassPedidoVenda.AbrirQueryOP(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger);
    AjustarControlesTela('OP');
  end
  else
  if (pgcManutencao.ActivePage = tsMovPlanoContas) then
  begin
    UClassPedidoVenda.AbrirQueryMovPlanoContas();
  end
  else
  if (pgcManutencao.ActivePage = tsAuditoria) then
    UClassAuditoria.AbrirQueryAuditoriaRegistro('TB_PEDIDO_VENDA', DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsString, DMPedidoVenda.fdtrnsPedidoVenda);
end;

procedure TFrmManPedidoVenda.RestaurarGradeDefault1Click(Sender: TObject);
begin
  inherited;
  try
    vHint := TGlobal.GetInstance.MensagemAviso('ARQUIVO DE CONFIGURAÇÃO DELETADO', 2000);
    DeleteFile(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini');
  finally
    FreeAndNil(vHint);
  end;
end;

procedure TFrmManPedidoVenda.SalvarGrade1Click(Sender: TObject);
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

function TFrmManPedidoVenda.ValidarCampos(var mensagem: string; pSituacao: string): Boolean;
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
  if (vNaturezaOperacao.NopGeraFinanceiro = 'S') and not(TGlobal.GetInstance.ValidarCampos(mensagem, 'FORMA DE PGTO', dbedtPEV_FORMA_PAGAMENTO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPEV_FORMA_PAGAMENTO.SetFocus;
    Result := False;
    Exit;
  end;
  //if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'TRANSPORTADOR', dbedtPEV_TRANSPORTADOR.Text)) then
  //begin
  //  pgcManutencao.ActivePage := tsDadosPrincipais;
  //  dbedtPEV_TRANSPORTADOR.SetFocus;
  //  Result := False;
  //  Exit;
  //end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'TIPO FRETE', dbcbbPEV_TIPO_FRETE.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbcbbPEV_TIPO_FRETE.SetFocus;
    Result := False;
    Exit;
  end;
  if (pSituacao = 'GRAVAR') then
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
  Result := True;
end;

end.
