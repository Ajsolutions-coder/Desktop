unit UManOrdemServico;

interface

uses
  Winapi.Windows, System.SysUtils, System.Variants, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls,
  cxContainer, cxEdit,
  Data.DB,
  cxDBEdit, JvDBControls, cxTextEdit,
  cxGridLevel, cxGridCustomTableView,
  cxGridDBTableView, cxGrid,
  cxDBLookupComboBox,
  Vcl.Mask, UClassFormaPagto, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, cxDBData, cxImageComboBox, Vcl.ImgList, cxMemo,
  dxGDIPlusClasses, cxCurrencyEdit, JvBaseEdits, cxGridTableView,
  cxGridCustomView, cxSpinEdit, cxTimeEdit, cxMaskEdit, cxDropDownEdit,
  cxLookupEdit, cxDBLookupEdit, JvExMask, JvToolEdit, cxClasses, Vcl.AppEvnts,
  ACBrBase, ACBrEnterTab, JvExStdCtrls, JvCombobox, JvDBCombobox, System.StrUtils,
  System.ImageList, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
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
  dxSkinscxPCPainter, System.IniFiles, cxCheckBox, cxGridCustomPopupMenu, cxGridPopupMenu,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, Vcl.Menus,
  dxDateRanges, dxScrollbarAnnotations, dxBarBuiltInMenu, cxButtons, dxSkinWXI,
  dxUIAClasses, cxPC;

type
  TFrmManOrdemServico = class(TFrmManPadrao)
    grpCabecalho: TGroupBox;
    Label6: TLabel;
    Label17: TLabel;
    dbedtOS_DT_EMISSAO: TJvDBDateEdit;
    dbedtOS_ID: TcxDBTextEdit;
    pnlTotais: TPanel;
    grpTotalizadores: TGroupBox;
    Label42: TLabel;
    Label44: TLabel;
    Label45: TLabel;
    Label46: TLabel;
    dbedtFC_TOTAL_OS: TcxDBCurrencyEdit;
    dbedtFC_TOTAL_PROD_SERV: TcxDBCurrencyEdit;
    dbedtFC_TOTAL_DESC: TcxDBCurrencyEdit;
    dbedtFC_TOTAL_ACREC: TcxDBCurrencyEdit;
    tsFinanceiro: TcxTabSheet;
    pnlFinanceiro: TPanel;
    grpAVista: TGroupBox;
    pnlChequeRecebidos: TPanel;
    pnlTituloChequeRecebido: TPanel;
    cxgrdCheques: TcxGrid;
    cxGridDBTableView2: TcxGridDBTableView;
    cxGridDBTableView1CHR_SITUACAO: TcxGridDBColumn;
    cxGridDBTableView1CHR_STATUS: TcxGridDBColumn;
    cxGridDBTableView1CHR_NUMERO_CHEQUE: TcxGridDBColumn;
    cxGridDBTableView1CHR_VALOR_CHEQUE: TcxGridDBColumn;
    cxGridDBTableView1CHR_DT_VENCIMENTO: TcxGridDBColumn;
    cxGridLevel2: TcxGridLevel;
    pnlControlesCheque: TPanel;
    btnIncluirCheque: TBitBtn;
    btnAlterarCheque: TBitBtn;
    btnExcluirCheque: TBitBtn;
    btnVisualizarCheque: TBitBtn;
    grpTotalizadorFinanceiro: TGroupBox;
    Label68: TLabel;
    Label69: TLabel;
    Label70: TLabel;
    dbedtOS_VALOR_TOTAL_RECEBER: TcxDBCurrencyEdit;
    dbedtFC_VALOR_RECEBER_APRAZO: TcxDBCurrencyEdit;
    dbedtFC_VALOR_TOTAL_RECEBIDO: TcxDBCurrencyEdit;
    grpRecebimentos: TGroupBox;
    Label61: TLabel;
    Label63: TLabel;
    btnAlterarMarca: TSpeedButton;
    btnIncluirMarca: TSpeedButton;
    btnIncluirFormaPagto: TSpeedButton;
    btnAlterarFormaPagto: TSpeedButton;
    pnlRecebimento: TPanel;
    pnlControleRec: TPanel;
    cxgrdRecebimentos: TcxGrid;
    cxgrdRecebimentosDBTableView1: TcxGridDBTableView;
    cxgrdRecebimentosDBTableView1REC_STATUS: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1REC_DOCUMENTO: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1REC_DT_VENCIMENTO: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1REC_VALOR: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1VALOR_ABERTO: TcxGridDBColumn;
    cxgrdRecebimentosLevel1: TcxGridLevel;
    pnlControleRecebimentos: TPanel;
    btnFaturar: TBitBtn;
    btnLimparFinanceiro: TBitBtn;
    dbedtOS_FORMA_PAGTO: TJvDBComboEdit;
    edtDescricaoFormaPagto: TcxTextEdit;
    Label18: TLabel;
    Label20: TLabel;
    dbedtOS_DT_PREVISTA: TJvDBDateEdit;
    dbtmrOS_HR_PREVISTA: TcxDBTimeEdit;
    Label2: TLabel;
    Label3: TLabel;
    dbedtOS_DT_ENTREGA: TJvDBDateEdit;
    dbtmrOS_HR_ENTREGA: TcxDBTimeEdit;
    Label5: TLabel;
    dbedtFC_VALOR_COMISSAO: TcxDBCurrencyEdit;
    grpOutrosValores: TGroupBox;
    Label7: TLabel;
    Label8: TLabel;
    dbedtOS_VALOR_ACRESCIMOOS_VALOR_ACRESCIMO: TJvDBCalcEdit;
    dbedtOS_VALOR_DESCONTO: TJvDBCalcEdit;
    ilFinanceiro: TImageList;
    lbl1: TLabel;
    dbedtFC_TOTAL_PROD: TcxDBCurrencyEdit;
    lbl2: TLabel;
    dbedtFC_TOTAL_SERV: TcxDBCurrencyEdit;
    tsAuditoria: TcxTabSheet;
    pnlAuditoria: TPanel;
    pnlLegenda: TPanel;
    grpLegenda: TGroupBox;
    img7: TImage;
    img1: TImage;
    img2: TImage;
    img3: TImage;
    lbl5: TLabel;
    lbl6: TLabel;
    lbl7: TLabel;
    lbl4: TLabel;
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
    lbl8: TLabel;
    lbl19: TLabel;
    lbl33: TLabel;
    lbl34: TLabel;
    dbedtOS_CLIENTE: TJvDBComboEdit;
    dbedtOS_LIMITE_CREDITO: TcxDBCurrencyEdit;
    dbedtOS_LIMITE_UTILIZADO: TcxDBCurrencyEdit;
    dbedtOS_LIMITE_DISPONIVEL: TcxDBCurrencyEdit;
    lbl12: TLabel;
    dbcbbPEV_STATUS: TJvDBComboBox;
    tsItens: TcxTabSheet;
    pnlItens: TPanel;
    Panel1: TPanel;
    cxgrdItensOS: TcxGrid;
    cxgrdbtblvw2: TcxGridDBTableView;
    cxgrdbclmnOSI_SEQUENCIA: TcxGridDBColumn;
    cxgrdbclmnOSI_PRODUTO: TcxGridDBColumn;
    cxgrdbclmnOSI_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnPRD_LOCAL: TcxGridDBColumn;
    cxgrdbclmnOSI_QUANTIDADE: TcxGridDBColumn;
    cxgrdbclmnOSI_UNIDADE: TcxGridDBColumn;
    cxgrdbclmnOSI_VALOR_UNITARIO: TcxGridDBColumn;
    cxgrdbclmnOSI_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdbclmnOSI_VALOR_DESCONTO: TcxGridDBColumn;
    cxgrdbclmnOSI_VALOR_ACRESCIMO: TcxGridDBColumn;
    cxgrdbclmnOSI_VALOR_SUB_TOTAL: TcxGridDBColumn;
    cxgrdbclmnOSI_COMISSAO_PERC: TcxGridDBColumn;
    cxgrdbclmnOSI_COMISSAO_VALOR: TcxGridDBColumn;
    cxgrdbclmnOSI_TIPO_PRODUTO: TcxGridDBColumn;
    cxgrdbclmnPRD_DESCRICAO: TcxGridDBColumn;
    cxGridLevel4: TcxGridLevel;
    btnVisualizarItem: TBitBtn;
    btnIncluirItem: TBitBtn;
    btnAlterarItem: TBitBtn;
    btnExcluirItem: TBitBtn;
    cxgrdbtblvw2OSI_TECNICO: TcxGridDBColumn;
    cxgrdbtblvw2OSI_TIPO_SERVICO: TcxGridDBColumn;
    cxgrdbtblvw2OSI_PECA_CLIENTE: TcxGridDBColumn;
    cxgrdbtblvw2PCA_DESCRICAO: TcxGridDBColumn;
    cxgrdbtblvw2PCA_NUMERO_SERIE: TcxGridDBColumn;
    cxgrdbtblvw2TPS_DESCRICAO: TcxGridDBColumn;
    cxgrdbtblvw2TEC_NOME: TcxGridDBColumn;
    pnlMensagens: TPanel;
    grpInformacoes: TGroupBox;
    Label1: TLabel;
    Label4: TLabel;
    btnIncluirFormaPagto2: TSpeedButton;
    btnAlterarFormaPagto2: TSpeedButton;
    Label9: TLabel;
    btnAlterarVendedor: TSpeedButton;
    btnIncluirVendedor: TSpeedButton;
    lbl21: TLabel;
    lbl22: TLabel;
    lbl49: TLabel;
    btnIncluirTabelaPreco: TSpeedButton;
    btnAlterarTabelaPreco: TSpeedButton;
    lbl50: TLabel;
    Label13: TLabel;
    dbedtOS_FORMA_PAGTO2: TJvDBComboEdit;
    edtDescricaoFormaPagto2: TcxTextEdit;
    dbedtOS_VENDEDOR: TJvDBComboEdit;
    edtVendedor: TcxTextEdit;
    dbedtOS_COMISSAO_VENDEDOR: TJvDBCalcEdit;
    dbedtOS_TABELA_PRECO: TJvDBComboEdit;
    edtDescricaoTabelaPreco: TcxTextEdit;
    dbcbbOS_GERA_FINANCEIRO: TJvDBComboBox;
    btnAlterarTecnico: TSpeedButton;
    btnIncluirTecnico: TSpeedButton;
    lbl10: TLabel;
    lbl11: TLabel;
    edtNomeTecnico: TcxTextEdit;
    dbedtOS_TECNICO: TJvDBComboEdit;
    Label10: TLabel;
    dbedtOS_COMISSAO_TECNICO: TJvDBCalcEdit;
    Label11: TLabel;
    Label12: TLabel;
    btnAlterarTipoServ: TSpeedButton;
    btnIncluirtipoServ: TSpeedButton;
    dbedtOS_TIPO_SERVICO: TJvDBComboEdit;
    edtDescricaoTipoServico: TcxTextEdit;
    btnOrcamento: TSpeedButton;
    lbl16: TLabel;
    lbl42: TLabel;
    lbl38: TLabel;
    lbl55: TLabel;
    lbl56: TLabel;
    dbedtOS_VALOR_RECEBIDO_DINHEIRO: TJvDBCalcEdit;
    dbedtOS_VALOR_RECEBIDO_CARTAO: TJvDBCalcEdit;
    dbedtOS_VALOR_RECEBIDO_CREDITO: TJvDBCalcEdit;
    dbedtOS_CAIXA: TJvDBComboEdit;
    edtNomeCaixa: TcxTextEdit;
    cxgrdRecebimentosDBTableView1REC_ID: TcxGridDBColumn;
    cxdbcrncydt1: TcxDBCurrencyEdit;
    lbl3: TLabel;
    cxgrdbclmnOSI_COMISSAO_VALOR_VEND: TcxGridDBColumn;
    cxgrdbclmnOSI_COMISSAO_VEND: TcxGridDBColumn;
    cxgrdbclmnVDR_FANTASIA_APELIDO: TcxGridDBColumn;
    cxgrdbclmnOSI_VENDEDOR: TcxGridDBColumn;
    dbedtOS_ISS_PERC: TJvDBCalcEdit;
    lbl13: TLabel;
    cxdbcrncydt2: TcxDBCurrencyEdit;
    lbl14: TLabel;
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
    edtTelefone: TcxDBTextEdit;
    edtObservacao: TcxTextEdit;
    lbl9: TLabel;
    Label14: TLabel;
    pgcDiversos: TcxPageControl;
    tsDiversos: TcxTabSheet;
    tsPreVenda: TcxTabSheet;
    pnl1: TPanel;
    grpObservacao: TGroupBox;
    dbmmoOS_OBSERVACAO: TcxDBMemo;
    grpAlerta: TGroupBox;
    dbmmoPEV_MENSAGEM_ALERTA: TcxDBMemo;
    pnl2: TPanel;
    cxgrdRecebimentos1: TcxGrid;
    cxgrdbtblvw3: TcxGridDBTableView;
    cxgrdlvl1: TcxGridLevel;
    pnl3: TPanel;
    btnIncluirPreVenda: TBitBtn;
    btnExcluirRegistro: TBitBtn;
    edtCodigoPreVenda: TJvComboEdit;
    cxgrdbclmncxgrdbtblvw3ORC_STATUS: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw3ORC_ID: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw3ORC_DT_EMISSAO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw3ORC_VENDEDOR: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw3VDR_FANTASIA_APELIDO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw3ORC_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdbclmnOSI_SETOR_MOV: TcxGridDBColumn;
    cxgrdbclmnTIPM_DESCRICAO: TcxGridDBColumn;
    pnlTituloItens: TPanel;
    lbl15: TLabel;
    cbbAgrupar: TJvComboBox;
    grpFaturarSetor: TGroupBox;
    pnlTituloSetor: TPanel;
    btnMarcar: TBitBtn;
    btnDesmarcar: TBitBtn;
    cxgrdSetor: TcxGrid;
    cxgrdbtblvwSetorFat: TcxGridDBTableView;
    cxgrdbclmnOSS_SELECIONADO: TcxGridDBColumn;
    cxGridDBTableView1: TcxGridDBTableView;
    gridItensDBTableView1CadastroDBTableView2ORCP_PARCELA: TcxGridDBColumn;
    gridItensDBTableView1CadastroDBTableView2ORCP_DESCRICAO: TcxGridDBColumn;
    gridItensDBTableView1CadastroDBTableView2ORCP_VALOR: TcxGridDBColumn;
    cxgrdbtblvwCadastroDBTableView3: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView3ORCP_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView3ORCP_VALOR: TcxGridDBColumn;
    cxgrdlvlLevel1: TcxGridLevel;
    cxgrdbclmnTIPM_DESCRICAO1: TcxGridDBColumn;
    cxgrdbclmnOSS_TOTAL_SETOR: TcxGridDBColumn;
    cxgrdbclmnOSI_OBSERVACAO: TcxGridDBColumn;
    cxGridPopupMenu1: TcxGridPopupMenu;
    cxDBTextEdit1: TcxDBTextEdit;
    btnExpandirGrid: TBitBtn;
    btnRetrairGrid: TBitBtn;
    cxstylGrupo: TcxStyle;
    btnLancarFinanceiro: TcxButton;
    btnLancarItens: TcxButton;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnVisualizarItemClick(Sender: TObject);
    procedure btnIncluirItemClick(Sender: TObject);
    procedure btnAlterarItemClick(Sender: TObject);
    procedure btnExcluirItemClick(Sender: TObject);
    procedure btnPesquisarClienteClick(Sender: TObject);
    procedure btnPesquisaTecnicoClick(Sender: TObject);
    procedure btnIncluirClienteClick(Sender: TObject);
    procedure btnIncluirTecnicoClick(Sender: TObject);
    procedure btnAlterarClienteClick(Sender: TObject);
    procedure btnAlterarTecnicoClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFaturarClick(Sender: TObject);
    procedure btnLimparFinanceiroClick(Sender: TObject);
    procedure btnAlterarChequeClick(Sender: TObject);
    procedure btnIncluirChequeClick(Sender: TObject);
    procedure btnVisualizarChequeClick(Sender: TObject);
    procedure btnExcluirChequeClick(Sender: TObject);
    procedure dbedtOS_FORMA_PAGTOButtonClick(Sender: TObject);
    procedure dbedtOS_FORMA_PAGTOExit(Sender: TObject);
    procedure dbedtOS_FORMA_PAGTOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbedtOS_VALOR_RECEBIDO_DINHEIROExit(Sender: TObject);
    procedure pgcManutencaoChange(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnIncluirFormaPagtoClick(Sender: TObject);
    procedure btnAlterarFormaPagtoClick(Sender: TObject);
    procedure cxgrdRecebimentosDBTableView1EditValueChanged(
      Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem);
    procedure btnLancarFinanceiroClick(Sender: TObject);
    procedure dbedtOS_CLIENTEButtonClick(Sender: TObject);
    procedure dbedtOS_CLIENTEExit(Sender: TObject);
    procedure dbedtOS_CLIENTEKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnPedidoVendaClick(Sender: TObject);
    procedure dbedtOS_TABELA_PRECOExit(Sender: TObject);
    procedure dbedtOS_TABELA_PRECOButtonClick(Sender: TObject);
    procedure dbedtOS_TABELA_PRECOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbedtOS_VENDEDORExit(Sender: TObject);
    procedure dbedtOS_VENDEDORButtonClick(Sender: TObject);
    procedure dbedtOS_VENDEDORKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbedtOS_TECNICOButtonClick(Sender: TObject);
    procedure dbedtOS_TECNICOExit(Sender: TObject);
    procedure dbedtOS_TECNICOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbedtOS_FORMA_PAGTO2ButtonClick(Sender: TObject);
    procedure dbedtOS_FORMA_PAGTO2Exit(Sender: TObject);
    procedure dbedtOS_FORMA_PAGTO2KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnIncluirTabelaPrecoClick(Sender: TObject);
    procedure btnAlterarTabelaPrecoClick(Sender: TObject);
    procedure btnIncluirVendedorClick(Sender: TObject);
    procedure btnAlterarVendedorClick(Sender: TObject);
    procedure dbedtOS_TIPO_SERVICOExit(Sender: TObject);
    procedure dbedtOS_TIPO_SERVICOButtonClick(Sender: TObject);
    procedure dbedtOS_TIPO_SERVICOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnOrcamentoClick(Sender: TObject);
    procedure btnLancarItensClick(Sender: TObject);
    procedure dbedtOS_VALOR_RECEBIDO_CARTAOExit(Sender: TObject);
    procedure btnIncluirtipoServClick(Sender: TObject);
    procedure btnAlterarTipoServClick(Sender: TObject);
    procedure dbedtOS_ISS_PERCExit(Sender: TObject);
    procedure dbcbbOS_GERA_FINANCEIROChange(Sender: TObject);
    procedure dbedtOS_CLIENTEEnter(Sender: TObject);
    procedure edtCodigoPreVendaButtonClick(Sender: TObject);
    procedure btnIncluirPreVendaClick(Sender: TObject);
    procedure btnExcluirRegistroClick(Sender: TObject);
    procedure cbbAgruparChange(Sender: TObject);
    procedure cbbAgruparExit(Sender: TObject);
    procedure cxgrdbclmnOSS_SELECIONADOPropertiesChange(Sender: TObject);
    procedure btnMarcarClick(Sender: TObject);
    procedure btnDesmarcarClick(Sender: TObject);
    procedure btnExpandirGridClick(Sender: TObject);
    procedure btnRetrairGridClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencaoItem();
    procedure CarregarDadosCliente();
    procedure CarregarDadosTipoServico();
    procedure CarregarDadosVendedor();
    procedure CarregarDadosTecnico();
    procedure CarregarDadosTabelaPreco();
    procedure AjustarControlesTela(pSituacao: string);
    function ValidarCampos(var mensagem: string; pSituacao: string): Boolean;
    // Financeiro
    procedure AbrirFormularioManutencaoCheque();
    procedure CarregarDadosFormaPagto();
    procedure CarregarDadosFormaPagto2();
    procedure AbrirFormularioPedidoVenda();

    procedure AjustarControlesTelaConsumidor;
    procedure AjustarControlesTelaNaoConsumidor;

    procedure GravarConfigGrupo();
    procedure LerConfigGrupo();
    procedure PodeLiberarFaturamentoSetor();

  public
    { Public declarations }
  end;

var
  FrmManOrdemServico: TFrmManOrdemServico;
  vAcaoItem, vAcaoCheque, vAcaoGrid: string;
  vFormaPagto: TFormaPagto;
  vClienteAtual: Integer;

implementation

{$R *.dfm}

uses UDMOrdemServico, UClassCliente, UClassGlobal, UManOrdemServicoItem,
  UClassOrdemServico, UDMTecnico, UntPesquisar, UDMCliente,
  UManCliente, UManTecnico, UManChequeRecebido, UClassAuditoria, UDMAuditoria,
  UManFormaPagto, UManPedidoVenda, UClassTipoServico, UClassTecnico,
  UClassVendedor, UClassTabelaPreco, UDMTabelaPreco, UDMVendedor, UDMFormaPagto,
  UManTabelaPreco, UManVendedor, UDMTipoServico, UDMBase, UManTipoServico, UDMDevolucao, UClassDevolucao;

{ TFrmManOrdemServico }

procedure TFrmManOrdemServico.AbrirFormularioManutencaoCheque;
var
  vAberturaCheque: TParametro;
begin
  if (DMOrdemServico.fdqryLISTA_CHEQUE_RECEBIDO.RecordCount = 0) and (vAcaoCheque <> 'I') then
    Exit;
  vAberturaCheque.pInteger01 := DMOrdemServico.fdqryLISTA_CHEQUE_RECEBIDOCHR_ID.AsInteger;
  vAberturaCheque.pInteger02 := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_CLIENTE.AsInteger;
  vAberturaCheque.pString01  := 'O.S';
  vAberturaCheque.pInteger03 := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsInteger;
  vAberturaCheque.pInteger04 := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_CAIXA.AsInteger;
  try
    FrmManChequeRecebido := TFrmManChequeRecebido.Create(Self, vAcaoCheque, vAberturaCheque);
    FrmManChequeRecebido.ShowModal;
  finally
    FrmManChequeRecebido.Release;
  end;
  // Abrir LISTA CHEQUES RECEBIDOS
  UClassOrdemServico.AtualizarQueryListaCheques(ParametroAbertura);
  // Calcular Bordero
  UClassOrdemServico.CalcularValorOrdemServico(Acao);

  cxgrdCheques.SetFocus;
end;

procedure TFrmManOrdemServico.AbrirFormularioManutencaoItem;
var
  vAberturaItem: TParametro;
  registro: TBookmark;
begin
  if (DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_ITEM.RecordCount = 0) and (vAcaoItem <> 'I') then
    Exit;
  try
    vAberturaItem.pInteger01 := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsInteger;
    vAberturaItem.pInteger02 := DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_ITEMOSI_SEQUENCIA.AsInteger;

    if ((DMOrdemServico.fdqryTB_ORDEM_SERVICO_CONFOSC_FATURAR_POR_SETOR.AsString = 'S') and (vAcaoItem = 'I')) then
    begin
      vAberturaItem.pInteger03 := DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_ITEMOSI_SETOR_MOV.AsInteger; //StrToIntDef(UClassOrdemServico.RetornarUltimoSetor('SETOR'), 0);
      vAberturaItem.pString01 := DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_ITEMOSI_MEDIDAS_SETOR.AsString; //UClassOrdemServico.RetornarUltimoSetor('MEDIDA');
    end;

    FrmManOrdemServicoItem := TFrmManOrdemServicoItem.Create(Self, vAcaoItem, vAberturaItem);
    FrmManOrdemServicoItem.ShowModal;
  finally
    FrmManOrdemServicoItem.Release;
    vAberturaItem.pInteger03 := 0;
    vAberturaItem.pString01 := EmptyStr;
  end;
  UClassOrdemServico.AtualizarQueryListaItens(ParametroAbertura);

  if (vAcaoItem = 'I') then
    DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_ITEM.Last;

  UClassOrdemServico.CalcularValorOrdemServico(Acao);

  btnCancelar.Enabled := (Acao <> 'A') and (Acao <> 'V');
  cxgrdItensOS.SetFocus;
end;

procedure TFrmManOrdemServico.AbrirFormularioPedidoVenda;
var
  vAberturaPedido: TParametro;
begin
  try
    vAberturaPedido.pInteger01 := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_PEDIDO_VENDA.AsInteger;
    FrmManPedidoVenda := TFrmManPedidoVenda.Create(Self, 'V', vAberturaPedido);
    FrmManPedidoVenda.ShowModal;
  finally
    FrmManPedidoVenda.Release;
  end;
end;

procedure TFrmManOrdemServico.AjustarControlesTela(pSituacao: string);
begin
  // Dados Principais
  pnlDados.Enabled := True;
  pnlDadosPrincipais.Enabled := True;
  grpCabecalho.Enabled :=  ((Acao = 'I') or (Acao = 'A') or (Acao = 'F'));

  dbedtOS_CLIENTE.Enabled := (DMOrdemServico.fdqryLISTA_RECEBIMENTO.RecordCount = 0);

  dbedtOS_FORMA_PAGTO2.Enabled := (DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_GERA_FINANCEIRO.AsString = 'S');

  // Itens
  btnIncluirItem.Enabled := ((Acao = 'I') or (Acao = 'A'));
  btnAlterarItem.Enabled := ((Acao = 'I') or (Acao = 'A'));
  btnExcluirItem.Enabled := ((Acao = 'I') or (Acao = 'A'));

  // Financeiro
  dbedtOS_FORMA_PAGTO.Enabled := ((Acao = 'F'));
  btnLimparFinanceiro.Enabled := (Acao = 'F');
  btnFaturar.Enabled := (Acao = 'F');

  btnIncluirCheque.Enabled := (Acao = 'F');
  btnAlterarCheque.Enabled := (Acao = 'F');
  btnExcluirCheque.Enabled := (Acao = 'F');

  btnConfirmar.Enabled := (Acao <> 'F') or (DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_GERA_FINANCEIRO.AsString <> 'S');
  btnLancarFinanceiro.Visible := (Acao = 'F') and (DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_GERA_FINANCEIRO.AsString = 'S');

  // Habilitar aba de auditoria se Usuário tiver acesso ao formulário de Movimentação de Auditoria
  tsAuditoria.TabVisible := TGlobal.GetInstance.HabilitarFuncoesForm('act_Mov_Auditoria').pNomeAcao <> EmptyStr;
  tsPreVenda.TabVisible := False;

  //Se for faturar por setor
  if (DMOrdemServico.fdqryTB_ORDEM_SERVICO_CONFOSC_FATURAR_POR_SETOR.AsString = 'S') then
  begin
    grpFaturarSetor.Visible := True;
    //grpRecebimentos.Width := 469;
    grpAVista.Width := 426;
    btnVisualizarCheque.Width := 103;
    btnIncluirCheque.Width := 103;
    btnAlterarCheque.Width := 103;
    btnExcluirCheque.Width := 103;
    btnVisualizarCheque.Caption := 'Vis. [F4]';
    btnIncluirCheque.Caption := 'Inc. [F2]';
    btnAlterarCheque.Caption := 'Alt. [F3]';
    btnExcluirCheque.Caption := 'Exc. [F10]';
    cxgrdRecebimentosDBTableView1VALOR_ABERTO.Visible := False;
    btnExpandirGrid.Visible := True;
    btnRetrairGrid.Visible := True;
  end
  else
  begin
    grpFaturarSetor.Visible := False;
    //grpRecebimentos.Width := 591;
    grpAVista.Width := 480;
    btnVisualizarCheque.Width := 115;
    btnIncluirCheque.Width := 115;
    btnAlterarCheque.Width := 115;
    btnExcluirCheque.Width := 115;
    btnVisualizarCheque.Caption := 'Visualizar [F4]';
    btnIncluirCheque.Caption := 'Incluir [F2]';
    btnAlterarCheque.Caption := 'Alterar [F3]';
    btnExcluirCheque.Caption := 'Excluir [F10]';
    cxgrdRecebimentosDBTableView1VALOR_ABERTO.Visible := True;
    btnExpandirGrid.Visible := False;
    btnRetrairGrid.Visible := False;
  end;

  if (pSituacao = 'SHOW') then
  begin
    CarregarDadosCliente;
    CarregarDadosFormaPagto2;
    CarregarDadosTipoServico;
    CarregarDadosFormaPagto;
    CarregarDadosVendedor;
    CarregarDadosTecnico;
    CarregarDadosTabelaPreco;
    btnLancarItens.Visible := ((Acao = 'I') or (Acao = 'A'));
    btnOrcamento.Enabled := (DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_STATUS.AsString = 'A') or (DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_STATUS.AsString = 'O');
    if (DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_STATUS.AsString = 'A') then
      btnOrcamento.Hint := 'Alterar para Orçamento'
    else
    if (DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_STATUS.AsString = 'O') then
      btnOrcamento.Hint := 'Alterar para Pedido de Venda';

    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtOS_DT_ENTREGA.Enabled := True;
    dbtmrOS_HR_ENTREGA.Enabled := True;
    if (Acao = 'I') then
      dbedtOS_TIPO_SERVICO.SetFocus
    else
    if (Acao = 'F') or (Acao = 'A') then
      dbedtOS_DT_ENTREGA.SetFocus;

    tsFinanceiro.TabVisible := (Acao <> 'I') and (Acao <> 'A') and (Acao <> 'F') and (DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_GERA_FINANCEIRO.AsString = 'S');
  end
  else
  if (pSituacao = 'ITENS') then
  begin
    tsItens.TabVisible := True;
    pgcManutencao.ActivePageIndex := tsItens.PageIndex;
    btnIncluirItem.Enabled := ((Acao = 'I') or (Acao = 'A'));
    btnAlterarItem.Enabled := ((Acao = 'I') or (Acao = 'A'));
    btnExcluirItem.Enabled := ((Acao = 'I') or (Acao = 'A'));
    cxgrdItensOS.SetFocus;
    btnCancelar.Enabled := (Acao <> 'A');
    btnConfirmar.Enabled := True;
    btnLancarItens.Visible := ((Acao = 'I') or (Acao = 'A'));
  end
  else
  if (pSituacao = 'FINANCEIRO') then
  begin
    pgcManutencao.ActivePageIndex := tsFinanceiro.PageIndex;
    tsFinanceiro.TabVisible  := True;
    CarregarDadosFormaPagto;
    btnIncluirCheque.Enabled := False;
    btnAlterarCheque.Enabled := False;
    btnExcluirCheque.Enabled := False;

    dbedtOS_FORMA_PAGTO.Enabled := (DMOrdemServico.fdqryLISTA_RECEBIMENTO.RecordCount = 0);
    dbedtOS_VALOR_RECEBIDO_DINHEIRO.Enabled := (DMOrdemServico.fdqryLISTA_RECEBIMENTO.RecordCount = 0);
    dbedtOS_VALOR_RECEBIDO_CARTAO.Enabled := (DMOrdemServico.fdqryLISTA_RECEBIMENTO.RecordCount = 0);
    dbedtOS_CAIXA.Enabled := (DMOrdemServico.fdqryLISTA_RECEBIMENTO.RecordCount = 0);

    btnFaturar.Enabled := (DMOrdemServico.fdqryLISTA_RECEBIMENTO.RecordCount = 0);
    btnFaturar.Enabled := dbedtOS_FORMA_PAGTO.Enabled;

    if (dbedtOS_FORMA_PAGTO.Enabled) then
      dbedtOs_FORMA_PAGTO.SetFocus
    else
      cxgrdRecebimentos.SetFocus;

    btnIncluirItem.Enabled := False;
    btnAlterarItem.Enabled := False;
    btnExcluirItem.Enabled := False;

    btnConfirmar.Enabled := (DMOrdemServico.fdqryLISTA_RECEBIMENTO.RecordCount > 0);

    if (DMOrdemServico.fdqryTB_ORDEM_SERVICO_CONFOSC_FATURAR_POR_SETOR.AsString = 'S') then
      PodeLiberarFaturamentoSetor;
  end
  else
  if (pSituacao = 'FORMA.PAGTO') then
  begin
    pgcManutencao.ActivePageIndex := tsFinanceiro.PageIndex;
    btnIncluirCheque.Enabled := (DMOrdemServico.fdqryLISTA_RECEBIMENTO.RecordCount = 0);
    btnAlterarCheque.Enabled := (DMOrdemServico.fdqryLISTA_RECEBIMENTO.RecordCount = 0);
    btnExcluirCheque.Enabled := (DMOrdemServico.fdqryLISTA_RECEBIMENTO.RecordCount = 0);
    dbedtOS_FORMA_PAGTO.Enabled := (DMOrdemServico.fdqryLISTA_RECEBIMENTO.RecordCount = 0);
    btnIncluirItem.Enabled := False;
    btnAlterarItem.Enabled := False;
    btnExcluirItem.Enabled := False;
  end;

  if (DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_STATUS.AsString = 'F') then
  begin
    dbcbbOS_GERA_FINANCEIRO.Enabled := False;
    dbedtOS_FORMA_PAGTO.Enabled     := False;
    dbedtOS_FORMA_PAGTO2.Enabled    := False;
    btnIncluirItem.Enabled          := False;
    btnExcluirItem.Enabled          := False;
    btnOrcamento.Enabled            := False;
    grpOutrosValores.Enabled        := False;
  end;
end;

procedure TFrmManOrdemServico.AjustarControlesTelaConsumidor;
begin
  edtRazaoSocial.Clear;
  edtNomeFantasiaApelido.Clear;
  edtCNPJCPF.Clear;
  edtIERG.Clear;
  edtEndereco.Clear;
  edtNumero.Clear;
  edtBairro.Clear;
  edtCep.Clear;
  edtTelefone.Clear;
  edtCidade.Clear;
  edtUF.Clear;
  edtObservacao.Clear;

  edtRazaoSocial.Enabled         := True;
  edtNomeFantasiaApelido.Enabled := True;
  edtCNPJCPF.Enabled             := True;
  edtIERG.Enabled                := True;
  edtEndereco.Enabled            := True;
  edtNumero.Enabled              := True;
  edtBairro.Enabled              := True;
  edtCEP.Enabled                 := True;
  edtTelefone.Enabled            := True;
  edtCidade.Enabled              := True;
  edtUF.Enabled                  := True;
  edtObservacao.Enabled          := True;
  edtRazaoSocial.SetFocus;
end;

procedure TFrmManOrdemServico.AjustarControlesTelaNaoConsumidor;
begin
  edtRazaoSocial.Enabled         := False;
  edtNomeFantasiaApelido.Enabled := False;
  edtCNPJCPF.Enabled             := False;
  edtIERG.Enabled                := False;
  edtEndereco.Enabled            := False;
  edtNumero.Enabled              := False;
  edtBairro.Enabled              := False;
  edtCEP.Enabled                 := False;
  edtTelefone.Enabled            := False;
  edtCidade.Enabled              := False;
  edtUF.Enabled                  := False;
  edtObservacao.Enabled          := False;
end;

procedure TFrmManOrdemServico.btnAlterarChequeClick(Sender: TObject);
begin
  inherited;
  vAcaoCheque := 'A';
  AbrirFormularioManutencaoCheque();
end;

procedure TFrmManOrdemServico.btnAlterarClienteClick(Sender: TObject);
var
  vAberturaCliente: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_CLIENTE.AsInteger > 0))then
    Exit;
  vAberturaCliente.pInteger01 := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_CLIENTE.AsInteger;
  try
    FrmManCliente := TFrmManCliente.Create(Self, 'A', vAberturaCliente);
    FrmManCliente.ShowModal;
  finally
    FrmManCliente.Release;
  end;
end;

procedure TFrmManOrdemServico.btnAlterarFormaPagtoClick(Sender: TObject);
var
  vAberturaFormaPgto: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_FORMA_PAGTO.AsInteger > 0))then
    Exit;
  vAberturaFormaPgto.pInteger01 := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_FORMA_PAGTO.AsInteger;
  try
    FrmManFormaPagto := TFrmManFormaPagto.Create(Self, 'A', vAberturaFormaPgto);
    FrmManFormaPagto.ShowModal;
  finally
    FrmManFormaPagto.Release;
  end;
end;

procedure TFrmManOrdemServico.btnAlterarItemClick(Sender: TObject);
begin
  inherited;
  vAcaoItem := 'A';
  AbrirFormularioManutencaoItem;
end;

procedure TFrmManOrdemServico.btnAlterarTabelaPrecoClick(Sender: TObject);
var
  vAberturaTabelaPreco: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_TABELA_PRECO.AsInteger > 0))then
    Exit;
  vAberturaTabelaPreco.pInteger01 := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_TABELA_PRECO.AsInteger;
  try
    frmManTabelaPreco := TfrmManTabelaPreco.Create(Self, 'A', vAberturaTabelaPreco);
    frmManTabelaPreco.ShowModal;
  finally
    frmManTabelaPreco.Release;
    dbedtOS_TABELA_PRECO.SetFocus;
  end;
end;

procedure TFrmManOrdemServico.btnAlterarTecnicoClick(Sender: TObject);
var
  vAberturaTecnico: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_TECNICO.AsInteger > 0))then
    Exit;
  vAberturaTecnico.pInteger01 := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_TECNICO.AsInteger;
  try
    FrmManTecnico := TFrmManTecnico.Create(Self, 'A', vAberturaTecnico);
    FrmManTecnico.ShowModal;
  finally
    FrmManTecnico.Release;
    dbedtOS_TECNICO.SetFocus;
  end;
end;

procedure TFrmManOrdemServico.btnAlterarTipoServClick(Sender: TObject);
var
  vAberturaTipoServ: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_TIPO_SERVICO.AsInteger > 0))then
    Exit;
  vAberturaTipoServ.pInteger01 := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_TIPO_SERVICO.AsInteger;
  try
    FrmManTipoServico := TFrmManTipoServico.Create(Self, 'A', vAberturaTipoServ);
    FrmManTipoServico.ShowModal;
  finally
    FrmManTipoServico.Release;
    dbedtOS_TIPO_SERVICO.SetFocus;
  end;
end;

procedure TFrmManOrdemServico.btnAlterarVendedorClick(Sender: TObject);
var
  vAberturaVendedor: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_VENDEDOR.AsInteger > 0))then
    Exit;
  vAberturaVendedor.pInteger01 := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_VENDEDOR.AsInteger;
  try
    FrmManVendedor := TFrmManVendedor.Create(Self, 'A', vAberturaVendedor);
    FrmManVendedor.ShowModal;
  finally
    FrmManVendedor.Release;
    dbedtOS_VENDEDOR.SetFocus;
  end;
end;

procedure TFrmManOrdemServico.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') and (MessageDlg('Deseja cancelar Inclusão da Ordem de Serviço?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassOrdemServico.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOrdemServico.fdqryTB_ORDEM_SERVICO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOrdemServico.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem, 'GRAVAR')))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir a Ordem de Serviço?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    if ((Acao = 'I')and (MessageDlg('Tem certeza que deseja gravar a Ordem de Serviço?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassOrdemServico.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOrdemServico.fdqryTB_ORDEM_SERVICO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOrdemServico.btnDesmarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassOrdemServico.MarcarSetorFaturar('N');
    UClassOrdemServico.AlterarSelecaoSetorFaturar();
    DMOrdemServico.fdqryLISTA_SETOR_FAT.Refresh;
    PodeLiberarFaturamentoSetor;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOrdemServico.btnExcluirChequeClick(Sender: TObject);
begin
  inherited;
  vAcaoCheque := 'E';
  AbrirFormularioManutencaoCheque();
end;

procedure TFrmManOrdemServico.btnExcluirItemClick(Sender: TObject);
begin
  inherited;
  vAcaoItem := 'E';
  AbrirFormularioManutencaoItem;
end;

procedure TFrmManOrdemServico.btnExcluirRegistroClick(Sender: TObject);
begin
  inherited;
  if (DMOrdemServico.fdqryLISTA_PRE_VENDA.RecordCount > 0) then
  begin
    if (MessageDlg('Deseja excluir o registro selecionado?', mtConfirmation, mbYesNo, 0) = mrYes) then
    begin
      DeletarRegistroTabelaPreVenda(DMOrdemServico.fdqryLISTA_PRE_VENDAORC_ID.AsInteger);
      DMOrdemServico.fdqryLISTA_PRE_VENDA.Refresh;
    end;
  end;
end;

procedure TFrmManOrdemServico.btnExpandirGridClick(Sender: TObject);
begin
  inherited;
  cxgrdbtblvw2.DataController.Groups.FullExpand;
  vAcaoGrid := 'EXPANDIR';
  GravarConfigGrupo;
end;

procedure TFrmManOrdemServico.btnFaturarClick(Sender: TObject);
begin
  inherited;
  try
    if not (DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_FORMA_PAGTO.AsInteger > 0) then
    begin
      raise Exception.Create('Forma de Pagamento não informada. VERIFIQUE!');
    end;
    // Se Forma de Pagto com Entrada e Valor Recebido igual a Zero
    if ((vFormaPagto.FpgEntrada = 'S') and (DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_VALOR_TOTAL_RECEBIDO.AsFloat <= 0)) then
    begin
      dbedtOS_VALOR_RECEBIDO_DINHEIRO.SetFocus;
      raise Exception.Create('Forma de Pagamento  com entrada, é nesessário informar o Valor Recebido. VERIFIQUE!');
    end;

    // Se Forma de Pagto com Entrada e apenas 1 parcela e Valor Recebido menor que Valor Total a Receber
    if ((vFormaPagto.FpgEntrada = 'S') and (vFormaPagto.FpgNrParcelas <= 1) and
       (DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_VALOR_TOTAL_RECEBIDO.AsFloat <> DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_VALOR_TOTAL.AsFloat)) then
    begin
      dbedtOS_VALOR_RECEBIDO_DINHEIRO.SetFocus;
      raise Exception.Create('Forma de Pagamento à Vista, é necessário que o Total Recebido seja igual ao Total à Receber. VERIFIQUE!');
    end;

    if (((Acao = 'F')) and (MessageDlg('Deseja Gerar Financeiro da Ordem de Serviço?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassOrdemServico.GerarFinanceiro();
    UClassOrdemServico.AtualizarQueryListaRecebimentos(ParametroAbertura);
    UClassOrdemServico.CalcularValorOrdemServico(Acao);
    AjustarControlesTela('FINANCEIRO');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOrdemServico.fdqryTB_ORDEM_SERVICO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOrdemServico.btnIncluirChequeClick(Sender: TObject);
begin
  inherited;
  vAcaoCheque := 'I';
  AbrirFormularioManutencaoCheque();
end;

procedure TFrmManOrdemServico.btnIncluirClienteClick(Sender: TObject);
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

procedure TFrmManOrdemServico.btnIncluirFormaPagtoClick(Sender: TObject);
var
  vAberturaFormaPagto: TParametro;
begin
  inherited;
  vAberturaFormaPagto.pInteger01 := 0;
  try
    FrmManFormaPagto := TFrmManFormaPagto.Create(Self, 'I', vAberturaFormaPagto);
    FrmManFormaPagto.ShowModal;
  finally
    FrmManFormaPagto.Release;
  end;
end;

procedure TFrmManOrdemServico.btnIncluirItemClick(Sender: TObject);
begin
  inherited;
  vAcaoItem := 'I';
  AbrirFormularioManutencaoItem;
  LerConfigGrupo;
//  cbbAgruparChange(Self);
end;

procedure TFrmManOrdemServico.btnIncluirPreVendaClick(Sender: TObject);
var
  vPreVenda: TParametro;
begin
  inherited;

  vPreVenda.pInteger01 := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsInteger;

  if (Trim(edtCodigoPreVenda.Text) = EmptyStr) then
  begin
    edtCodigoPreVenda.SetFocus;
    raise Exception.Create('NÚMERO PRÉ-VENDA não pode ser vazio.');
  end;

  if not(UClassOrdemServico.VerificaSeExistePreVenda(StrToIntDef(edtCodigoPreVenda.Text, 0))) then
  begin
    UClassOrdemServico.InserirTabelaPreVenda(StrToIntDef(edtCodigoPreVenda.Text, 0));
    edtCodigoPreVenda.Clear;
  end;

  UClassOrdemServico.AbrirQueryListaPreVenda(vPreVenda);

  edtCodigoPreVenda.SetFocus;
end;

procedure TFrmManOrdemServico.btnIncluirTabelaPrecoClick(Sender: TObject);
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
    dbedtOS_TABELA_PRECO.SetFocus;
  end;
end;

procedure TFrmManOrdemServico.btnIncluirTecnicoClick(Sender: TObject);
var
  vAberturaTecnico: TParametro;
begin
  inherited;
  vAberturaTecnico.pInteger01 := 0;
  try
    FrmManTecnico := TFrmManTecnico.Create(Self, 'I', vAberturaTecnico);
    FrmManTecnico.ShowModal;
  finally
    FrmManTecnico.Release;
    dbedtOS_TECNICO.SetFocus;
  end;
end;

procedure TFrmManOrdemServico.btnIncluirtipoServClick(Sender: TObject);
var
  vAberturaTipoServ: TParametro;
begin
  inherited;
  vAberturaTipoServ.pInteger01 := 0;
  try
    FrmManTipoServico := TFrmManTipoServico.Create(Self, 'I', vAberturaTipoServ);
    FrmManTipoServico.ShowModal;
  finally
    FrmManTipoServico.Release;
    dbedtOS_TIPO_SERVICO.SetFocus;
  end;
end;

procedure TFrmManOrdemServico.btnIncluirVendedorClick(Sender: TObject);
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
    dbedtOS_VENDEDOR.SetFocus;
  end;
end;

procedure TFrmManOrdemServico.btnLancarFinanceiroClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem, 'FINANCEIRO')))   then
      raise Exception.Create(mensagem);
    AjustarControlesTela('FINANCEIRO');

    if (DMOrdemServico.fdqryTB_ORDEM_SERVICO_CONFOSC_FATURAR_POR_SETOR.AsString = 'S') then
    begin
      CarregarSetorFaturar;
      cxgrdbclmnOSS_SELECIONADOPropertiesChange(Self);
      DMOrdemServico.fdqryLISTA_SETOR_FAT.Refresh;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOrdemServico.fdqryTB_ORDEM_SERVICO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOrdemServico.btnLancarItensClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem, '')))   then
      raise Exception.Create(mensagem);
    //Abro a tela de lancamento de itens
    AjustarControlesTela('ITENS');
    // Para Garantir gravação dos dados da capa da Nota fiscal
    if (DMOrdemServico.fdqryTB_ORDEM_SERVICO.State in [dsEdit, dsInsert]) then
      DMOrdemServico.fdqryTB_ORDEM_SERVICO.Post;
    if (DMOrdemServico.fdtrnsOrdemServico.Active) then
      DMOrdemServico.fdtrnsOrdemServico.CommitRetaining;
    // 6 - Colocar o dataset em modo de edição
    DMOrdemServico.fdqryTB_ORDEM_SERVICO.Edit;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOrdemServico.btnLimparFinanceiroClick(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Deseja Limpar o Finaceiro da Ordem se Serviço para gerá-lo novamente?', mtConfirmation, mbYesNo, 0) = mrNo) then
        Exit;
    UClassOrdemServico.ExcluiFinanceiro;
    UClassOrdemServico.AtualizarQueryListaRecebimentos(ParametroAbertura);
    UClassOrdemServico.CalcularValorOrdemServico(Acao);
    AjustarControlesTela('FINANCEIRO');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOrdemServico.fdqryTB_ORDEM_SERVICO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOrdemServico.btnMarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassOrdemServico.MarcarSetorFaturar('S');
    UClassOrdemServico.AlterarSelecaoSetorFaturar();
    DMOrdemServico.fdqryLISTA_SETOR_FAT.Refresh;
    PodeLiberarFaturamentoSetor;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOrdemServico.btnOrcamentoClick(Sender: TObject);
begin
  inherited;
  if (DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_STATUS.AsString = 'O') then
    DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_STATUS.AsString := 'A'
  else
  if (DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_STATUS.AsString = 'A') then
    DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_STATUS.AsString := 'O';
  AjustarControlesTela('');
end;

procedure TFrmManOrdemServico.btnPedidoVendaClick(Sender: TObject);
begin
  inherited;
  try
    if (DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_PEDIDO_VENDA.AsInteger > 0) then
      AbrirFormularioPedidoVenda
    else
    begin
       if (MessageDlg('Tem Certeza que deseja inclui Pedido de Venda?', mtConfirmation, mbYesNo, 0) = mrNo) then
        Exit;
      UClassOrdemServico.GerarPedidoVenda;
      MessageDlg('Pedido Gerado Com Sucesso!', mtInformation, [mbOk], 0);
    end;
    AjustarControlesTela('');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOrdemServico.fdqryTB_ORDEM_SERVICO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOrdemServico.btnPesquisarClienteClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMCliente.fdqryPESQUISA_CLIENTE, 800, 600);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Clientes';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_CLIENTE.AsInteger := DMCliente.fdqryPESQUISA_CLIENTECLI_ID.AsInteger;
      CarregarDadosCliente;
      dbedtOS_CLIENTE.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TFrmManOrdemServico.btnPesquisaTecnicoClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMTecnico.fdqryPESQUISA_TECNICO, 800, 600);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Técnico';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_TECNICO.AsInteger := DMTecnico.fdqryPESQUISA_TECNICOTEC_ID.AsInteger;
      CarregarDadosCliente;
      dbedtOS_TECNICO.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TFrmManOrdemServico.btnRetrairGridClick(Sender: TObject);
begin
  inherited;
  cxgrdbtblvw2.DataController.Groups.FullCollapse;
  vAcaoGrid := 'RETRAIR';
  GravarConfigGrupo;
end;

procedure TFrmManOrdemServico.btnVisualizarChequeClick(Sender: TObject);
begin
  inherited;
  vAcaoCheque := 'V';
  AbrirFormularioManutencaoCheque();
end;

procedure TFrmManOrdemServico.btnVisualizarItemClick(Sender: TObject);
begin
  inherited;
  vAcaoItem := 'V';
  AbrirFormularioManutencaoItem;
end;

procedure TFrmManOrdemServico.CarregarDadosCliente;
Var
  objCliente : TCliente;
begin
  objCliente := TCliente.Create;
  try
    if (not (DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_CLIENTE.AsInteger > 0)) then
      exit;
    //Carregando o objeto cliente;
    objCliente := UClassCliente.RetornarDadosCliente(DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_CLIENTE.AsInteger);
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
      edtTelefone.Clear;
      edtUF.Clear;
      edtObservacao.Clear;
      MessageDlg('Não existe Cliente cadastrado para o ID informado', mtWarning, [mbOK], 0);
      dbedtOS_CLIENTE.Clear;
      dbedtOS_CLIENTE.SetFocus;
      Exit;
    end;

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
      edtTelefone.Text            := objCliente.CliTelefone;

      AjustarControlesTelaNaoConsumidor;
    end;

    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vClienteAtual <> DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_CLIENTE.AsInteger) then
      begin
        DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_TABELA_PRECO.Clear;
        DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_VENDEDOR.Clear;
        DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_FORMA_PAGTO.Clear;
        DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_GERA_FINANCEIRO.Clear;
        vClienteAtual := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_CLIENTE.AsInteger
      end;

      DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_LIMITE_CREDITO.AsCurrency    := objCliente.CliLimiteCredito;
      DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_LIMITE_DISPONIVEL.AsCurrency := objCliente.CliLimiteDisponivel;
      DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_LIMITE_UTILIZADO.AsCurrency  := objCliente.CliLimiteCredito - objCliente.CliLimiteDisponivel;

      //Pego a tabela de preco do cliente
      if (objCliente.CliTabelaPreco > 0) and not(DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_TABELA_PRECO.AsInteger > 0) then
        DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_TABELA_PRECO.AsInteger    := objCliente.CliTabelaPreco;

      //Pego o vendedor do cliente
      if (objCliente.CliVendedor > 0) and not(DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_VENDEDOR.AsInteger > 0) then
        DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_VENDEDOR.AsInteger    := objCliente.CliVendedor;

      if (objCliente.CliFormaPagto > 0) and not(DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_FORMA_PAGTO.AsInteger > 0) then
        DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_FORMA_PAGTO.AsInteger    := objCliente.CliFormaPagto;

      if (objCliente.CliValorMensalidade > 0) and (DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_GERA_FINANCEIRO.IsNull) then
        DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_GERA_FINANCEIRO.AsString := 'M';

      // Verificar Mensagem de alerta
      dbmmoPEV_MENSAGEM_ALERTA.Lines := UClassCliente.MensagemAlertaFinanceiro(DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_CLIENTE.AsInteger);

      if (dbmmoPEV_MENSAGEM_ALERTA.Text <> Emptystr) then
        pgcDiversos.ActivePage := tsDiversos;

      //Carrego os dados da forma de pagamento se estiver no cadastro do cliente
      CarregarDadosTabelaPreco;
      CarregarDadosVendedor;
      CarregarDadosFormaPagto2;
    end;
  finally
    objCliente.Free;
  end;
end;

procedure TFrmManOrdemServico.CarregarDadosFormaPagto;
begin
  if (dbedtOS_FORMA_PAGTO.Text = EmptyStr) then
    Exit;
  vFormaPagto := UClassFormaPagto.RetornarDadosFormaPagto(DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_FORMA_PAGTO.AsInteger);
  edtDescricaoFormaPagto.Text := vFormaPagto.FpgDescricao;
//  edtRecebimentoPresumido.Text := IntToStr(vFormaPagto.FpgNrParcelas) + ' X ' +FormatFloat(',0.00', DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_VALOR_TOTAL.AsFloat / vFormaPagto.FpgNrParcelas);
  if (Acao = 'F') then
  begin
    if (vFormaPagto.FpgId = 0) then
    begin
      DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_FORMA_PAGTO.Clear;
      dbedtOS_FORMA_PAGTO.SetFocus;
//      edtRecebimentoPresumido.Clear;
      raise Exception.Create('Forma de Pagamento informada não Existe');
    end;
    if (vFormaPagto.FpgStatus = 'I') then
    begin
      DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_FORMA_PAGTO.Clear;
//      edtRecebimentoPresumido.Clear;
      edtDescricaoFormaPagto.Clear;
      raise Exception.Create('Forma de Pagamento INATIVA não pode ser informada na Ordem de Serviço.');
    end;
    UClassOrdemServico.CalcularValorOrdemServico(Acao);
    AjustarControlesTela('FORMA.PAGTO');
  end;
end;

procedure TFrmManOrdemServico.CarregarDadosFormaPagto2;
begin
  edtDescricaoFormaPagto.Clear;
  if (dbedtOS_FORMA_PAGTO2.Text = EmptyStr) then
    Exit;
  vFormaPagto := UClassFormaPagto.RetornarDadosFormaPagto(DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_FORMA_PAGTO.AsInteger);
  edtDescricaoFormaPagto2.Text := vFormaPagto.FpgDescricao;
  if (Acao = 'I') or (Acao = 'A') then
  begin
    if (vFormaPagto.FpgId = 0) then
    begin
      DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_FORMA_PAGTO.Clear;
      dbedtOS_FORMA_PAGTO2.SetFocus;
      raise Exception.Create('Forma de Pagamento informada não Existe');
    end;
    if (vFormaPagto.FpgStatus = 'I') then
    begin
      DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_FORMA_PAGTO.Clear;
      edtDescricaoFormaPagto.Clear;
      raise Exception.Create('Forma de Pagamento INATIVA não pode ser informada na Ordem de Serviço.');
    end;
  end;
end;

procedure TFrmManOrdemServico.CarregarDadosTabelaPreco;
var
  vTabelaPreco : TTabelaPreco;
begin
  edtDescricaoTabelaPreco.Clear;
  if (dbedtOS_TABELA_PRECO.Text = EmptyStr) then
    Exit;
  vTabelaPreco := UClassTabelaPreco.RetornaDadosTabelaPreco(DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_TABELA_PRECO.AsInteger);
  if (vTabelaPreco.TbpId <> 0)then
    edtDescricaoTabelaPreco.Text := vTabelaPreco.TbpDescricao
  else
    edtDescricaoTabelaPreco.Clear;
  if (Acao = 'I') or (Acao = 'A') then
  begin
    if (vTabelaPreco.TbpId = 0) then
    begin
      DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_TABELA_PRECO.Clear;
      dbedtOS_TABELA_PRECO.SetFocus;
      raise Exception.Create('Tabela de Preço informada não existe.');
    end;
    if (vTabelaPreco.TbpStatus = 'I') then
    begin
      DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_TABELA_PRECO.Clear;
      dbedtOS_TABELA_PRECO.SetFocus;
      raise Exception.Create('Tabela de Preço INATIVA não pode ser informada.');
    end;
  end;
end;

procedure TFrmManOrdemServico.CarregarDadosTecnico;
var
  vTecnico: TTecnico;
begin
  edtNomeTecnico.Clear;
  if (dbedtOS_TECNICO.Text = EmptyStr) then
    Exit;
  vTecnico := UClassTecnico.RetornarDadosTecnico(DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_TECNICO.AsInteger);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vTecnico.TecId = 0) then
      begin
        DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_TECNICO.Clear;
        dbedtOS_TECNICO.SetFocus;
        raise Exception.Create('Técnico informado não cadastrado');
      end;
      if not(DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_COMISSAO_TECNICO.AsCurrency > 0) then
        DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_COMISSAO_TECNICO.AsCurrency := vTecnico.TecComissaoPerc;
    end;
    edtNomeTecnico.Text := vTecnico.TeclNome;
  finally
    FreeAndNil(vTecnico);
  end;
end;

procedure TFrmManOrdemServico.CarregarDadosTipoServico;
var
  vTipoServico: TTipoServico;
begin
  edtDescricaoTipoServico.Clear;
  if (dbedtOS_TIPO_SERVICO.Text = EmptyStr) then
    Exit;
  vTipoServico := UClassTipoServico.RetornaDadosTipoServico(DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_TIPO_SERVICO.AsInteger);
  try
    if (Acao = 'I') or (Acao = 'A')then
    begin
      if (vTipoServico.TpsID = 0) then
      begin
        DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_TIPO_SERVICO.Clear;
        dbedtOS_TIPO_SERVICO.SetFocus;
        raise Exception.Create('Tipo Serviço informado não cadastrado');
      end;
    end;
    edtDescricaoTipoServico.Text := vTipoServico.TpsDescricao;
  finally
    FreeAndNil(vTipoServico);
  end;
end;

procedure TFrmManOrdemServico.CarregarDadosVendedor;
var
  vVendedor : TVendedor;
begin
  edtVendedor.Clear;
  if not(DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_VENDEDOR.AsInteger > 0) then
    Exit;

  vVendedor := UClassVendedor.RetornarDadosVendedor(DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_VENDEDOR.AsInteger);

  if (vVendedor.VdrApelido <> EmptyStr) then
    edtVendedor.Text := vVendedor.VdrApelido
  else
    edtVendedor.Text := vVendedor.VdrRSocialNome;

  if (Acao = 'I') or (Acao = 'A') then
  begin
    if (vVendedor.VdrId = 0) then
    begin
      DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_VENDEDOR.Clear;
      edtVendedor.Clear;
      dbedtOS_VENDEDOR.SetFocus;
      raise Exception.Create('Vendedor informada não Existe');
    end;
    if (vVendedor.VdrStatus = 'I') then
    begin
      DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_VENDEDOR.Clear;
      edtVendedor.Clear;
      dbedtOS_VENDEDOR.SetFocus;
      raise Exception.Create('Vendedor INATIVO não pode ser informado');
    end;
    //Pego comissão se o campo estiver vazio
    if (DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_COMISSAO_VENDEDOR.IsNull) then
    DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_COMISSAO_VENDEDOR.AsCurrency := vVendedor.VdrComissao ;
  end;
end;

procedure TFrmManOrdemServico.cbbAgruparChange(Sender: TObject);
begin
  inherited;

  cxgrdbtblvw2OSI_TIPO_SERVICO.GroupIndex := -1;
  cxgrdbtblvw2TPS_DESCRICAO.GroupIndex := -1;
  cxgrdbtblvw2PCA_DESCRICAO.GroupIndex := -1;
  cxgrdbclmnTIPM_DESCRICAO.GroupIndex := -1;
  cxgrdbtblvw2TEC_NOME.GroupIndex := -1;

  if (DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_ITEM.RecordCount > 0) then
  begin
    if (cbbAgrupar.ItemIndex = 1) then
      cxgrdbtblvw2OSI_TIPO_SERVICO.GroupIndex := 0
    else
    if (cbbAgrupar.ItemIndex = 2) then
      cxgrdbtblvw2TPS_DESCRICAO.GroupIndex := 0
    else
    if (cbbAgrupar.ItemIndex = 3) then
      cxgrdbtblvw2PCA_DESCRICAO.GroupIndex := 0
    else
    if (cbbAgrupar.ItemIndex = 4) then
      cxgrdbclmnTIPM_DESCRICAO.GroupIndex := 0
    else
    if (cbbAgrupar.ItemIndex = 5) then
      cxgrdbtblvw2TEC_NOME.GroupIndex := 0
  end;
end;

procedure TFrmManOrdemServico.cbbAgruparExit(Sender: TObject);
begin
  inherited;
  GravarConfigGrupo;
end;

procedure TFrmManOrdemServico.cxgrdbclmnOSS_SELECIONADOPropertiesChange(Sender: TObject);
begin
  inherited;
  // Gravar selecao
  if (DMOrdemServico.fdqryLISTA_SETOR_FAT.State in [dsEdit, dsInsert]) then
  begin
    DMOrdemServico.fdqryLISTA_SETOR_FAT.Post;

    UClassOrdemServico.AlterarSelecaoSetorFaturar();

    PodeLiberarFaturamentoSetor;
  end;
end;

procedure TFrmManOrdemServico.cxgrdRecebimentosDBTableView1EditValueChanged(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem);
begin
  inherited;
  if not (DMOrdemServico.fdqryLISTA_RECEBIMENTOREC_STATUS.AsString = 'AB') then
  begin
    MessageDlg('Só é possivel alterar Valor de Recebimento com Status ABERTO', mtWarning, [mbOK], 0);
    DMOrdemServico.fdqryLISTA_RECEBIMENTO.Cancel;
    cxgrdRecebimentos.SetFocus;
    Exit;
  end;
  DMOrdemServico.fdqryLISTA_RECEBIMENTO.Post;
  DMOrdemServico.fdqryLISTA_RECEBIMENTO.Refresh;
  UClassOrdemServico.CalcularValorOrdemServico(Acao);
end;

procedure TFrmManOrdemServico.dbcbbOS_GERA_FINANCEIROChange(Sender: TObject);
begin
  inherited;
  AjustarControlesTela('');
end;

procedure TFrmManOrdemServico.dbedtOS_CLIENTEButtonClick(Sender: TObject);
begin
  inherited;
  UClassCliente.FecharQueryPesquisa;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassCliente.RetornaQueryPesquisa, 800, 600);
  FrmPesquisar.Caption := Self.Caption + 'Clientes';
  try
    if frmPesquisar.ShowModal = mrOk then
    begin
      DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_CLIENTE.AsInteger := DMCliente.fdqryPESQUISA_CLIENTECLI_ID.AsInteger;
      CarregarDadosCliente;
      if (DMCliente.fdqryPESQUISA_CLIENTECLI_TIPO_PESSOA.AsString = 'C') then
      begin
        DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_GERA_FINANCEIRO.AsString := 'M';
        AjustarControlesTelaConsumidor
      end;

    end;
  finally
    FrmPesquisar.Release;
    UClassCliente.FecharQueryPesquisa;
  end;
end;

procedure TFrmManOrdemServico.dbedtOS_CLIENTEEnter(Sender: TObject);
begin
  inherited;
  if (DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_CLIENTE.AsInteger > 0) then
    vClienteAtual := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_CLIENTE.AsInteger;
end;

procedure TFrmManOrdemServico.dbedtOS_CLIENTEExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCliente;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOrdemServico.dbedtOS_CLIENTEKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtOS_CLIENTE.text = EmptyStr) then
    dbedtOS_CLIENTEButtonClick(self);
end;

procedure TFrmManOrdemServico.dbedtOS_FORMA_PAGTO2ButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassFormaPagto.RetornarQueryPesquisa, 640, 400);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Forma Pagamento';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_FORMA_PAGTO.AsInteger := DMFormaPagto.fdqryPESQUISA_FORMA_PAGTOFPG_ID.AsInteger;
        CarregarDadosFormaPagto2;
      end;
    finally
      FrmPesquisar.Release;
      UClassFormaPagto.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOrdemServico.fdqryTB_ORDEM_SERVICO), mtWarning, [mbOK], 0);
    end;
  end;

end;

procedure TFrmManOrdemServico.dbedtOS_FORMA_PAGTO2Exit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosFormaPagto2;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOrdemServico.dbedtOS_FORMA_PAGTO2KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((Key = VK_RETURN) and (dbedtOS_FORMA_PAGTO2.Text = EmptyStr)) then
    dbedtOS_FORMA_PAGTO2ButtonClick(self);
end;

procedure TFrmManOrdemServico.dbedtOS_FORMA_PAGTOButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassFormaPagto.RetornarQueryPesquisa, 640, 400);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Forma Pagamento';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_FORMA_PAGTO.AsInteger := DMFormaPagto.fdqryPESQUISA_FORMA_PAGTOFPG_ID.AsInteger; //UClassFormaPagto.RetornarQueryPesquisa.FieldByName('fpg_id').AsInteger;
        CarregarDadosFormaPagto;
      end
      else
         dbedtOS_FORMA_PAGTO.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassFormaPagto.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOrdemServico.fdqryTB_ORDEM_SERVICO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOrdemServico.dbedtOS_FORMA_PAGTOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosFormaPagto;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOrdemServico.dbedtOS_FORMA_PAGTOKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((Key = VK_RETURN) and (dbedtOS_FORMA_PAGTO.Text = EmptyStr)) then
    dbedtOS_FORMA_PAGTOButtonClick(self);
end;

procedure TFrmManOrdemServico.dbedtOS_ISS_PERCExit(Sender: TObject);
begin
  inherited;
  try
    CalcularValorOrdemServico(Acao);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOrdemServico.dbedtOS_TABELA_PRECOButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassTabelaPreco.RetornarQueryPesquisa, 890, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Tabela de Preço';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_TABELA_PRECO.AsInteger := DMTabelaPreco.fdqryPESQUISA_TABELA_PRECOTBP_ID.AsInteger;
        CarregarDadosTabelaPreco;
      end;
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

procedure TFrmManOrdemServico.dbedtOS_TABELA_PRECOExit(Sender: TObject);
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

procedure TFrmManOrdemServico.dbedtOS_TABELA_PRECOKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtOS_TABELA_PRECO.text = EmptyStr) then
    dbedtOS_TABELA_PRECOButtonClick(self);
end;

procedure TFrmManOrdemServico.dbedtOS_TECNICOButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassTecnico.RetornaQueryPesquisa(), 780, 500);
    FrmPesquisar.Caption := Self.Caption + 'Técnico';
    try
      if frmPesquisar.ShowModal = mrOk then
      begin
        DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_TECNICO.AsInteger := DMTecnico.fdqryPESQUISA_TECNICOTEC_ID.AsInteger;
        CarregarDadosTecnico;
      end;
    finally
      FrmPesquisar.Release;
      UClassTecnico.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOrdemServico.dbedtOS_TECNICOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosTecnico;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOrdemServico.dbedtOS_TECNICOKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((dbedtOS_TECNICO.Text = EmptyStr) and (key = VK_RETURN)) then
    dbedtOS_TECNICOButtonClick(Sender);
end;

procedure TFrmManOrdemServico.dbedtOS_TIPO_SERVICOButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassTipoServico.RetornarQueryPesquisa(), 600, 500);
  FrmPesquisar.Caption := Self.Caption + 'Tipo Serviço';
  try
    if frmPesquisar.ShowModal = mrOk then
    begin
      DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_TIPO_SERVICO.AsInteger := DMTipoServico.fdqryPESQUISA_TIPO_SERVICOTPS_ID.AsInteger;
      CarregarDadosTipoServico;
    end;
  finally
    FrmPesquisar.Release;
    UClassTipoServico.FecharQueryPesquisa;
  end;
end;

procedure TFrmManOrdemServico.dbedtOS_TIPO_SERVICOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosTipoServico;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOrdemServico.dbedtOS_TIPO_SERVICOKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((dbedtOS_TIPO_SERVICO.Text = EmptyStr) and (key = VK_RETURN)) then
    dbedtOS_TIPO_SERVICOButtonClick(Sender);
end;

procedure TFrmManOrdemServico.dbedtOS_VALOR_RECEBIDO_CARTAOExit(
  Sender: TObject);
begin
  inherited;
  UClassOrdemServico.CalcularValorOrdemServico(Acao);
end;

procedure TFrmManOrdemServico.dbedtOS_VALOR_RECEBIDO_DINHEIROExit(
  Sender: TObject);
begin
  inherited;
  UClassOrdemServico.CalcularValorOrdemServico(Acao);
end;

procedure TFrmManOrdemServico.dbedtOS_VENDEDORButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassVendedor.RetornarQueryPesquisa(), 830, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Vendedor';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_VENDEDOR.AsString := DMVendedor.fdqryPESQUISA_VENDEDORVDR_ID.AsString;
        CarregarDadosVendedor;
      end;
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

procedure TFrmManOrdemServico.dbedtOS_VENDEDORExit(Sender: TObject);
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

procedure TFrmManOrdemServico.dbedtOS_VENDEDORKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtOS_VENDEDOR.text = EmptyStr) then
    dbedtOS_VENDEDORButtonClick(self);
end;

procedure TFrmManOrdemServico.edtCodigoPreVendaButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassDevolucao.RetornarQueryPesquisaOrcamento, 1200, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Pré-Venda';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoPreVenda.Text := DMDevolucao.fdqryPESQUISA_ORCAMENTOORC_ID.AsString;
        btnIncluirPreVenda.Click;
        edtCodigoPreVenda.Clear;
        edtCodigoPreVenda.SetFocus;
      end
      else
        edtCodigoPreVenda.SetFocus;
    finally
      FrmPesquisar.Release;
      FecharQueryPesquisaOrcamento;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOrdemServico.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  if (DMAuditoria.fdqryAUDITORIA_REGISTRO.Active) then
    DMAuditoria.fdqryAUDITORIA_REGISTRO.Close;

  // Gravar Grid
  if not(DirectoryExists(ExtractFilePath(Application.ExeName) + '\Grids')) then
    CreateDir(ExtractFilePath(Application.ExeName) + '\Grids');

  cxgrdbtblvw2.StoreToIniFile(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini');
end;

procedure TFrmManOrdemServico.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (pgcManutencao.ActivePage.Name = 'tsItens') then
  begin
    if (Key = VK_F2) and (btnIncluirItem.Enabled) then
      btnIncluirItem.Click
    else
    if (Key = VK_F3) and (btnAlterarItem.Enabled)then
      btnAlterarItem.Click
    else
    if (Key = VK_F4) and (btnVisualizarItem.Enabled) then
      btnVisualizarItem.Click
    else
    if (Key = VK_F10) and (btnExcluirItem.Enabled) then
      btnExcluirItem.Click;
  end
  else
  if (pgcManutencao.ActivePage.Name = 'tsFinanceiro') then
  begin
    if (Key = VK_F2) and (btnIncluirCheque.Enabled) then
      btnIncluirCheque.Click
    else
    if (Key = VK_F3) and (btnAlterarCheque.Enabled)then
      btnAlterarCheque.Click
    else
    if (Key = VK_F4) and (btnVisualizarCheque.Enabled) then
      btnVisualizarCheque.Click
    else
    if (Key = VK_F10) and (btnExcluirCheque.Enabled) then
      btnExcluirCheque.Click
    else
    if (Key = VK_F7) and (btnLimparFinanceiro.Enabled) then
      btnLimparFinanceiro.Click
    else
    if (Key = VK_F6) and (btnFaturar.Enabled) then
      btnFaturar.Click;
  end;
  if (Key = VK_F9) and (btnLancarItens.Visible) then
    btnLancarItens.Click;
  if (Key = VK_F8) and (btnLancarFinanceiro.Visible) then
    btnLancarFinanceiro.Click;
end;

procedure TFrmManOrdemServico.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassOrdemServico.IniciarCadastro(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsInteger;

    if (Acao = 'A') then
      vClienteAtual := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_CLIENTE.AsInteger;

    AjustarControlesTela('SHOW');

    // Carregar Configuração do grid
    if FileExists(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini') then
      cxgrdbtblvw2.RestoreFromIniFile(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini');

    // Leio o último grupo que foi salvo
    LerConfigGrupo;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOrdemServico.fdqryTB_ORDEM_SERVICO), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TFrmManOrdemServico.GravarConfigGrupo;
var
  ArqINI: string;
  INI : TIniFile ;
begin
  inherited;
  ArqINI := (ExtractFilePath(Application.ExeName) + '\Conf.ini');

  INI := TIniFile.Create(ArqINI);
  try
    INI.WriteInteger('CONSULTA', 'ORDEM SERVICO', cbbAgrupar.ItemIndex);
    INI.WriteString('CONSULTA', 'GRID', vAcaoGrid);
  finally
    INI.Free ;
  end;
end;

procedure TFrmManOrdemServico.LerConfigGrupo;
var
  ArquivoINI : TIniFile;
  caminhoINI: String;
  vGrupo: Integer;
begin
  vGrupo := 0;
  caminhoINI := ExtractFilePath(Application.ExeName) + 'Conf.INI';
  ArquivoINI := TIniFile.Create(caminhoINI);
  try
    vGrupo := ArquivoINI.ReadInteger('CONSULTA', 'ORDEM SERVICO', vGrupo);
    vAcaoGrid := ArquivoINI.ReadString('CONSULTA', 'GRID', vAcaoGrid);
  finally
    ArquivoINI.Free;
  end;

  cbbAgrupar.ItemIndex := vGrupo;
  cbbAgruparChange(Self);

  //Pego configuração grid
  if (vAcaoGrid = 'RETRAIR') then
    btnRetrairGridClick(Self)
  else
    btnExpandirGridClick(Self);
end;

procedure TFrmManOrdemServico.pgcManutencaoChange(Sender: TObject);
begin
  inherited;
  if (pgcManutencao.ActivePage.Name = 'tsAuditoria') then
  begin
    // Abrir Query Auditoria
    UClassAuditoria.AbrirQueryAuditoriaRegistro('TB_ORDEM_SERVICO', DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsString, DMOrdemServico.fdtrnsOrdemServico);
  end;
end;

procedure TFrmManOrdemServico.PodeLiberarFaturamentoSetor();
begin
  if (DMOrdemServico.fdqryLISTA_SETOR_FAT.Locate('oss_selecionado', 'S', [])) then
  begin
    btnFaturar.Enabled := True;
    btnLimparFinanceiro.Enabled := True;
  end
  else
  begin
    btnFaturar.Enabled := False;
    btnLimparFinanceiro.Enabled := False;
  end;

  grpFaturarSetor.Enabled := not(DMOrdemServico.fdqryLISTA_RECEBIMENTO.RecordCount > 0);
end;

function TFrmManOrdemServico.ValidarCampos(var mensagem: string;
  pSituacao: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CLIENTE', DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_CLIENTE.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtOS_CLIENTE.SetFocus;
    Result := False;
    Exit;
  end;

  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'GERAR FINANCEIRO', DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_GERA_FINANCEIRO.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbcbbOS_GERA_FINANCEIRO.SetFocus;
    Result := False;
    Exit;
  end;

//  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'FORMA DE PAGAMENTO', DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_FORMA_PAGTO.AsString)) then
//  begin
//    pgcManutencao.ActivePage := tsDadosPrincipais;
//    dbedtOS_FORMA_PAGTO2.SetFocus;
//    Result := False;
//    Exit;
//  end;

  if (pSituacao = 'GRAVAR') or (pSituacao = 'FINANCEIRO') then
  begin
//    if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DATA PREVISTA', DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_DT_PREVISTA.AsString)) then
//    begin
//      pgcManutencao.ActivePage := tsDadosPrincipais;
//      dbedtOS_DT_PREVISTA.SetFocus;
//      Result := False;
//      Exit;
//    end;
    if (DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_ITEM.RecordCount = 0) then
    begin
      mensagem := 'Não lançado nenhum Item na Ordem de Serviço - VERIFIQUE';
      AjustarControlesTela('ITENS');
      Result := False;
      Exit;
    end;
    if (DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_VALOR_TOTAL.AsCurrency < 0) then
    begin
      mensagem := 'Ordem Seriço não pode ter valor menor que zero - VERIFIQUE';
      pgcManutencao.ActivePage := tsDadosPrincipais;
      Result := False;
      Exit;
    end;
    if (DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_GERA_FINANCEIRO.AsString = 'S') and (DMOrdemServico.fdqryLISTA_RECEBIMENTO.RecordCount > 0)
    and (DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_VALOR_TOTAL.AsCurrency <> DMOrdemServico.fdqryTB_ORDEM_SERVICOFC_TOTAL_FINANCEIRO.AsCurrency) then
    begin
      mensagem := 'Valor Total daOrdem de Serviço diferente do Total de Financeiro - VERIFIQUE';
      AjustarControlesTela('FINANCEIRO');
      Result := False;
      Exit;
    end;
  end;
  Result := True;
end;

end.
