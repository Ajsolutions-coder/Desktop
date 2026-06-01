unit UManNotaFiscalRecebida;

interface

uses
  Winapi.Windows, System.SysUtils, System.Variants, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls,
  cxContainer, cxEdit,
  cxDBLookupComboBox,
  cxDBEdit, cxTextEdit, JvDBControls, JvDBCombobox,
  Vcl.Mask, JvBaseEdits, Winapi.Messages,
  Data.DB, cxGridLevel,
  cxGridCustomTableView, cxGridDBTableView,
  cxGrid, UDMNotaFiscalRecebida, UClassGlobal, UClassNaturezaOperacao,
  UClassCliente, UManNotaFiscalRecebidaItem, UClassNotaFiscalRecebida,
  UClassFornecedor, UntPesquisar, UDMCliente, UDMFornecedor, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxNavigator, cxDBData, cxImageComboBox,
  cxCheckBox, Vcl.ImgList, dxGDIPlusClasses, cxGridTableView, cxGridCustomView,
  cxCurrencyEdit, cxMemo, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit,
  cxMaskEdit, cxSpinEdit, cxTimeEdit, JvExStdCtrls, JvCombobox, JvExMask,
  JvToolEdit, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, System.ImageList, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp,
  dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, dxSkinscxPCPainter,
  Vcl.OleCtrls, SHDocVw, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, Vcl.Menus, dxDateRanges, dxScrollbarAnnotations,
  cxButtons, JvExExtCtrls, JvShape, cxCalc, dxSkinWXI, dxUIAClasses,
  System.Actions, Vcl.ActnList, cxButtonEdit, dxBarBuiltInMenu, cxPC;

type
  TFrmManNotaFiscalRecebida = class(TFrmManPadrao)
    grpCabecalho: TGroupBox;
    Label6: TLabel;
    Label21: TLabel;
    Label3: TLabel;
    Label12: TLabel;
    Label19: TLabel;
    Label16: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    dbedtNF_DT_EMISSAO: TJvDBDateEdit;
    dbcbbNF_STATUS: TJvDBComboBox;
    dbedtNF_NATUREZA_OPERACAO: TJvDBComboEdit;
    edtDescricaoNatOp: TcxTextEdit;
    edtCFOP: TcxTextEdit;
    dbedtNF_SERIE: TcxDBTextEdit;
    grpSaida: TGroupBox;
    Label18: TLabel;
    Label20: TLabel;
    dbedtNF_DATA_SAIDA: TJvDBDateEdit;
    dbtmrNF_HORA_SAIDA: TcxDBTimeEdit;
    Label1: TLabel;
    dbedtNF_ID: TcxDBTextEdit;
    grpObservacao: TGroupBox;
    dbmmoNF_DADOS_ADICIONAIS: TcxDBMemo;
    grpValores: TGroupBox;
    Label51: TLabel;
    Label29: TLabel;
    grpVolume: TGroupBox;
    dbedtNF_PESO_LIQUIDO: TJvDBCalcEdit;
    dbedtNF_PESO_BRUTO: TJvDBCalcEdit;
    Label28: TLabel;
    Label27: TLabel;
    pnlTotais: TPanel;
    tsItens: TcxTabSheet;
    pnlItens: TPanel;
    cxgrdItensNotaFiscal: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridDBTableView1NFI_SEQUENCIA: TcxGridDBColumn;
    cxGridDBTableView1NFI_PRODUTO: TcxGridDBColumn;
    cxGridDBTableView1NFI_DESCRICAO: TcxGridDBColumn;
    cxGridDBTableView1NFI_UNIDADE: TcxGridDBColumn;
    cxGridDBTableView1NFI_QUANTIDADE: TcxGridDBColumn;
    cxGridDBTableView1NFI_VALOR_DESCONTO: TcxGridDBColumn;
    cxGridDBTableView1NFI_VALOR_DESPESAS: TcxGridDBColumn;
    cxGridDBTableView1NFI_VALOR_TOTAL: TcxGridDBColumn;
    cxGridDBTableView1NFI_CFOP: TcxGridDBColumn;
    cxGridDBTableView1NFI_CST: TcxGridDBColumn;
    cxGridDBTableView1NFI_NCM: TcxGridDBColumn;
    cxGridDBTableView1NFI_BC_ICMS: TcxGridDBColumn;
    cxGridDBTableView1NFI_VALOR_ICMS: TcxGridDBColumn;
    cxGridDBTableView1NFI_ALIQ_ICMS: TcxGridDBColumn;
    cxGridDBTableView1NFI_VALOR_IPI: TcxGridDBColumn;
    cxGridDBTableView1NFI_ALIQ_IPI: TcxGridDBColumn;
    cxGridDBTableView1PRD_DESCRICAO: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    pnlControlesItens: TPanel;
    btnIncluirItem: TBitBtn;
    btnAlterarItem: TBitBtn;
    btnExcluirItem: TBitBtn;
    btnVisualizarItem: TBitBtn;
    btnLancarFinanceiro: TBitBtn;
    tsFinanceiro: TcxTabSheet;
    pnlFinanceiro: TPanel;
    lblVlrConferencia: TLabel;
    dbedtNF_NUMERO: TJvDBCalcEdit;
    cxGridDBTableView1NFIV_CHASSI: TcxGridDBColumn;
    cxGridDBTableView1NFIV_NUMERO_MOTOR: TcxGridDBColumn;
    Label48: TLabel;
    lbl1: TLabel;
    tsAuditoria: TcxTabSheet;
    pnlAuditoria: TPanel;
    pnlLegenda: TPanel;
    grpLegenda: TGroupBox;
    img7: TImage;
    img1: TImage;
    img2: TImage;
    img3: TImage;
    lbl5: TLabel;
    lbl2: TLabel;
    lbl3: TLabel;
    lbl4: TLabel;
    dbcbbNF_MODELO: TJvDBComboBox;
    pnlNFeCabecalho: TPanel;
    cxgrdPagamentos: TcxGrid;
    cxgrdbtblvwPagamentosDBTableView1: TcxGridDBTableView;
    cxgrdbclmnRecebimentosDBTableView1REC_STATUS: TcxGridDBColumn;
    cxgrdbclmnRecebimentosDBTableView1REC_DOCUMENTO: TcxGridDBColumn;
    cxgrdbclmnRecebimentosDBTableView1REC_DT_VENCIMENTO: TcxGridDBColumn;
    cxgrdbclmnRecebimentosDBTableView1VALOR_DOCUMENTO: TcxGridDBColumn;
    cxgrdbclmnRecebimentosDBTableView1VALOR_ABERTO: TcxGridDBColumn;
    cxgrdPagamentosLevel1: TcxGridLevel;
    pnlControleRecebimentos: TPanel;
    btnIncluirPag: TBitBtn;
    btnAlterarPag: TBitBtn;
    btnExcluirPag: TBitBtn;
    btnVisualizarPag: TBitBtn;
    cxgrdbclmnPagamentosDBTableView1PAG_ID: TcxGridDBColumn;
    cxgrdbclmnPagamentosDBTableView1PAG_DT_EMISSAO: TcxGridDBColumn;
    lbl8: TLabel;
    dbedtFC_TOTAL_RECEBER: TcxDBCurrencyEdit;
    dbedtFC_VALOR_SEGURO: TcxDBCurrencyEdit;
    dbedtFC_VALOR_FRETE: TcxDBCurrencyEdit;
    dbcbbNF_TIPO_FRETE: TJvDBComboBox;
    dbedtNFE_CHAVE_ACESSO: TcxDBTextEdit;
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
    cxGridLevel2: TcxGridLevel;
    cxgrdlvlCadastroLevel2: TcxGridLevel;
    tsCusto: TcxTabSheet;
    pnlTituloItens: TPanel;
    dbedtNFI_PRODUTO: TcxDBTextEdit;
    dbedtNFI_DESCRICAO: TcxDBTextEdit;
    pnl1: TPanel;
    cxgrdCustoProdutos: TcxGrid;
    cxgrdbtblvw2: TcxGridDBTableView;
    cxgrdlvl1: TcxGridLevel;
    pnl3: TPanel;
    btnAlterarCusto: TBitBtn;
    btnVisualizarCusto: TBitBtn;
    pnl2: TPanel;
    lbl6: TLabel;
    dbedtNF_TOTAL_CUSTO: TcxDBCurrencyEdit;
    lbl7: TLabel;
    cxgrdbclmncxgrdbtblvw2PRDC_PRECO_CUSTO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw2PRDC_CUSTO_ADICIONAL: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw2PRDC_PRECO_NOTA: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw2PRDC_LUCRO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw2PRDC_PRECO_VENDA: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw2PRDC_PRODUTO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw2PRD_DESCRICAO: TcxGridDBColumn;
    btnAtualizarCustos: TBitBtn;
    cxgrdbclmncxgrdbtblvw2PRDC_PRECO_CUSTO_NOVO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw2PRDC_PRECO_VENDA_SUG: TcxGridDBColumn;
    cxgrdbclmnPRDC_SELECIONADO: TcxGridDBColumn;
    btnLancarCustos: TBitBtn;
    cxgrdbclmncxgrdbtblvw2PRDC_LUCRO_NOVO: TcxGridDBColumn;
    dbedtNF_CUSTO_ADICIONAL: TJvDBCalcEdit;
    cxgrdbclmnGridDBTableView1NFI_ICMS_ST_BC: TcxGridDBColumn;
    cxgrdbclmnGridDBTableView1NFI_ICMS_ST_VALOR: TcxGridDBColumn;
    cxgrdbclmnGridDBTableView1NFI_ICMS_ST_ALIQ: TcxGridDBColumn;
    cxgrdbclmnGridDBTableView1NFI_QTDE_ESTOQUE: TcxGridDBColumn;
    cxgrdbtblvw2PRD_STATUS: TcxGridDBColumn;
    cxgrdbtblvw2PRDC_GONDOLA: TcxGridDBColumn;
    btnLigacao: TBitBtn;
    cxStyle1: TcxStyle;
    btnPedidoCompra: TBitBtn;
    cxgrdbtblvw2PRDC_PRECO_CUSTO_TOTAL: TcxGridDBColumn;
    edtCodDebito: TcxTextEdit;
    dbedtNF_CONTA_CREDITO: TJvDBComboEdit;
    edtDescDebito: TcxTextEdit;
    Label7: TLabel;
    btnIncluirContaDebito: TSpeedButton;
    btnAlterarContaDebito: TSpeedButton;
    Label5: TLabel;
    Label4: TLabel;
    dbedtNF_CONTA_DEBITO: TJvDBComboEdit;
    Label8: TLabel;
    Label9: TLabel;
    btnAlterarContaCredito: TSpeedButton;
    btnIncluirContaCredito: TSpeedButton;
    Label10: TLabel;
    edtDescCredito: TcxTextEdit;
    edtCodigoCredito: TcxTextEdit;
    cxgrdbtblvwPagamentosDBTableView1PARCELA: TcxGridDBColumn;
    tsXML: TcxTabSheet;
    wbXML: TWebBrowser;
    cxGridDBTableView1NFI_VALOR_UNITARIO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PagamentosDBTableView1PAG_PRAZO: TcxGridDBColumn;
    ilFinanceiro: TImageList;
    pgcDestinatario: TcxPageControl;
    tsCliente: TcxTabSheet;
    pnlCliente: TPanel;
    Label22: TLabel;
    btnPesquisarCliente: TSpeedButton;
    Label31: TLabel;
    Label32: TLabel;
    Label33: TLabel;
    Label34: TLabel;
    Label35: TLabel;
    Label37: TLabel;
    Label38: TLabel;
    Label39: TLabel;
    Label40: TLabel;
    btnIncluirCliente: TSpeedButton;
    btnAlterarCliente: TSpeedButton;
    dbcbbNF_CLIENTE: TcxDBLookupComboBox;
    edtCNPJCPF: TcxTextEdit;
    edtIERG: TcxTextEdit;
    edtNomeFantasiaApelido: TcxTextEdit;
    edtEndereco: TcxTextEdit;
    edtNumero: TcxTextEdit;
    edtBairro: TcxTextEdit;
    edtCidade: TcxTextEdit;
    edtUF: TcxTextEdit;
    edtCEP: TcxTextEdit;
    tsFornecedor: TcxTabSheet;
    pnlFornecedor: TPanel;
    Label30: TLabel;
    btnPesquisarFornecedor: TSpeedButton;
    Label79: TLabel;
    Label86: TLabel;
    Label87: TLabel;
    Label88: TLabel;
    Label89: TLabel;
    Label90: TLabel;
    Label91: TLabel;
    Label92: TLabel;
    Label93: TLabel;
    btnAlterarFornecedor: TSpeedButton;
    btnIncluirFornecedor: TSpeedButton;
    dbcbbNF_FORNECEDOR: TcxDBLookupComboBox;
    edtFor_CNPJCPF: TcxTextEdit;
    edtFor_IERG: TcxTextEdit;
    edtFor_FantasiaApelido: TcxTextEdit;
    edtFor_Endereco: TcxTextEdit;
    edtFor_Numero: TcxTextEdit;
    edtFor_Bairro: TcxTextEdit;
    edtFor_Cidade: TcxTextEdit;
    edtFor_UF: TcxTextEdit;
    edtFor_CEP: TcxTextEdit;
    tsRemetente: TcxTabSheet;
    pnlRemetente: TPanel;
    Label23: TLabel;
    Label24: TLabel;
    Label25: TLabel;
    Label26: TLabel;
    Label41: TLabel;
    Label47: TLabel;
    Label49: TLabel;
    Label50: TLabel;
    Label52: TLabel;
    Label53: TLabel;
    Label54: TLabel;
    Label55: TLabel;
    Label102: TLabel;
    dbedtNF_REMETENTE: TJvDBComboEdit;
    edtRemNome: TcxTextEdit;
    edtRemCNPJ: TcxTextEdit;
    edtRemIE: TcxTextEdit;
    edtRemEndereco: TcxTextEdit;
    edtRemNumero: TcxTextEdit;
    edtRemComplemento: TcxTextEdit;
    edtRemBairro: TcxTextEdit;
    edtRemCidade: TcxTextEdit;
    edtRemUF: TcxTextEdit;
    edtRemCodMun: TcxTextEdit;
    edtRemCEP: TcxTextEdit;
    edtRemTelefone: TcxTextEdit;
    tsDestinatario: TcxTabSheet;
    Panel2: TPanel;
    Label56: TLabel;
    Label57: TLabel;
    Label58: TLabel;
    Label59: TLabel;
    Label61: TLabel;
    Label62: TLabel;
    Label63: TLabel;
    Label64: TLabel;
    Label65: TLabel;
    Label66: TLabel;
    Label67: TLabel;
    Label68: TLabel;
    Label69: TLabel;
    dbedtNF_DESTINATARIO: TJvDBComboEdit;
    edtDestNome: TcxTextEdit;
    edtDestCNPJ: TcxTextEdit;
    edtDestIE: TcxTextEdit;
    edtDestEndereco: TcxTextEdit;
    edtDestNumero: TcxTextEdit;
    edtDestComplemento: TcxTextEdit;
    edtDestBairro: TcxTextEdit;
    edtDestCidade: TcxTextEdit;
    edtDestUF: TcxTextEdit;
    edtDestCodMunicipio: TcxTextEdit;
    edtDestCEP: TcxTextEdit;
    edtDestTelefone: TcxTextEdit;
    tsExpedidor: TcxTabSheet;
    Panel3: TPanel;
    Label70: TLabel;
    Label71: TLabel;
    Label72: TLabel;
    Label73: TLabel;
    Label74: TLabel;
    Label75: TLabel;
    Label76: TLabel;
    Label77: TLabel;
    Label78: TLabel;
    Label80: TLabel;
    Label81: TLabel;
    Label82: TLabel;
    Label83: TLabel;
    dbedtNF_EXPEDIDOR: TJvDBComboEdit;
    edtExpNome: TcxTextEdit;
    edtExpCNPJ: TcxTextEdit;
    edtEXPIE: TcxTextEdit;
    edtExpEndereco: TcxTextEdit;
    edtExpNumero: TcxTextEdit;
    edtExpComplemento: TcxTextEdit;
    edtExpBairro: TcxTextEdit;
    edtExpCidade: TcxTextEdit;
    edtExpUF: TcxTextEdit;
    edtExpCodMun: TcxTextEdit;
    edtExpCEP: TcxTextEdit;
    edtExpTelefone: TcxTextEdit;
    tsRecebedor: TcxTabSheet;
    Panel4: TPanel;
    Label84: TLabel;
    Label85: TLabel;
    Label94: TLabel;
    Label95: TLabel;
    Label96: TLabel;
    Label97: TLabel;
    Label98: TLabel;
    Label99: TLabel;
    Label100: TLabel;
    Label101: TLabel;
    Label103: TLabel;
    Label104: TLabel;
    Label105: TLabel;
    dbedtNF_RECEBEDOR: TJvDBComboEdit;
    edtRecNome: TcxTextEdit;
    edtRecCNPJ: TcxTextEdit;
    edtRecIE: TcxTextEdit;
    edtRecEndereco: TcxTextEdit;
    edtRecNumero: TcxTextEdit;
    edtRecComplemento: TcxTextEdit;
    edtRecBairro: TcxTextEdit;
    edtRecCidade: TcxTextEdit;
    edtRecUF: TcxTextEdit;
    edtRecCodMun: TcxTextEdit;
    edtRecCEP: TcxTextEdit;
    edtRecTelefone: TcxTextEdit;
    grpObservacao2: TGroupBox;
    cxDBMemo1: TcxDBMemo;
    gridItensDBTableView1NCM_STATUS: TcxGridDBColumn;
    gridItensDBTableView1NCM_CODIGO: TcxGridDBColumn;
    gridItensDBTableView1NFI_ICMS_CSOSN: TcxGridDBColumn;
    gridItensDBTableView1NFI_CEST: TcxGridDBColumn;
    grp1: TGroupBox;
    GroupBox1: TGroupBox;
    grp2: TGroupBox;
    dbedt2: TcxDBTextEdit;
    dbedt3: TcxDBTextEdit;
    cxgrdbclmnPRD_COD_BARRAS: TcxGridDBColumn;
    chkGondola: TCheckBox;
    tsNFReferenciada: TcxTabSheet;
    pnl4: TPanel;
    dbedtNF_NFE_REFERENCIADA: TcxDBTextEdit;
    lbl9: TLabel;
    jvshp1: TJvShape;
    Label11: TLabel;
    Label36: TLabel;
    Label42: TLabel;
    Label43: TLabel;
    Label44: TLabel;
    Label45: TLabel;
    Label46: TLabel;
    Label2: TLabel;
    Label60: TLabel;
    dbedtFC_BC_ST: TcxDBCurrencyEdit;
    dbedtFC_VALOR_ST: TcxDBCurrencyEdit;
    dbedtFC_TOTAL_NOTA: TcxDBCurrencyEdit;
    dbedtFC_VALOR_IPI: TcxDBCurrencyEdit;
    dbedtFC_TOTAL_PRODUTOS: TcxDBCurrencyEdit;
    dbedtFC_TOTAL_DESC: TcxDBCurrencyEdit;
    dbedtFC_TOTAL_ACREC: TcxDBCurrencyEdit;
    dbedtFC_BC_ICMS: TcxDBCurrencyEdit;
    dbedtFC_VALOR_ICMS: TcxDBCurrencyEdit;
    JvShape1: TJvShape;
    JvShape2: TJvShape;
    JvShape3: TJvShape;
    jvshp2: TJvShape;
    jvshp3: TJvShape;
    jvshp4: TJvShape;
    jvshp5: TJvShape;
    jvshp6: TJvShape;
    JvShape4: TJvShape;
    btnLancarItens: TcxButton;
    btnAtualizaDados: TcxButton;
    btnImportarXml: TcxButton;
    jvshp7: TJvShape;
    JvShape5: TJvShape;
    jvshp8: TJvShape;
    btnLancarCustos1: TBitBtn;
    chkAlterar: TcxCheckBox;
    chkGondolaMarcar: TcxCheckBox;
    btnRefazerCustos: TBitBtn;
    edtValorConferencia: TcxCalcEdit;
    actlstProduto: TActionList;
    actAlterarProduto: TAction;
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure dbedtNF_NATUREZA_OPERACAOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbedtNF_NATUREZA_OPERACAOExit(Sender: TObject);
    procedure dbedtNF_NATUREZA_OPERACAOButtonClick(Sender: TObject);
    procedure dbcbbNF_FORNECEDORExit(Sender: TObject);
    procedure dbcbbNF_CLIENTEPropertiesChange(Sender: TObject);
    procedure dbcbbNF_CLIENTEExit(Sender: TObject);
    procedure btnPesquisarClienteClick(Sender: TObject);
    procedure btnPesquisarFornecedorClick(Sender: TObject);
    procedure dbcbbNF_FORNECEDORPropertiesChange(Sender: TObject);
    procedure btnLancarItensClick(Sender: TObject);
    procedure btnIncluirItemClick(Sender: TObject);
    procedure btnLancarFinanceiroClick(Sender: TObject);
    procedure btnExcluirItemClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnAlterarItemClick(Sender: TObject);
    procedure btnVisualizarItemClick(Sender: TObject);
    procedure btnIncluirClienteClick(Sender: TObject);
    procedure btnAlterarClienteClick(Sender: TObject);
    procedure btnIncluirFornecedorClick(Sender: TObject);
    procedure btnAlterarFornecedorClick(Sender: TObject);
    procedure btnImportarXmlClick(Sender: TObject);
    procedure pgcManutencaoChange(Sender: TObject);
    procedure dbedtNF_FORMA_PAGTOButtonClick(Sender: TObject);
    procedure btnLimparFinanceiroClick(Sender: TObject);
    procedure dbedtNF_VALOR_RECEBIDO_DINHEIROExit(Sender: TObject);
    procedure btnIncluirChequeClick(Sender: TObject);
    procedure btnVisualizarChequeClick(Sender: TObject);
    procedure btnAlterarChequeClick(Sender: TObject);
    procedure btnExcluirChequeClick(Sender: TObject);
    procedure cxgrdbtblvwPagamentosDBTableView1EditValueChanged(
      Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem);
    procedure btnVisualizarPagClick(Sender: TObject);
    procedure btnIncluirPagClick(Sender: TObject);
    procedure btnExcluirPagClick(Sender: TObject);
    procedure dbedtNFE_CHAVE_ACESSOExit(Sender: TObject);
    procedure pgcDestinatarioEnter(Sender: TObject);
    procedure btnLancarCustosClick(Sender: TObject);
    procedure btnAlterarCustoClick(Sender: TObject);
    procedure dbedtNF_CUSTO_ADICIONALExit(Sender: TObject);
    procedure btnVisualizarCustoClick(Sender: TObject);
    procedure btnAlterarPagClick(Sender: TObject);
    procedure btnLigacaoClick(Sender: TObject);
    procedure cxgrdbclmncxgrdbtblvw2PRDC_LUCRO_NOVOCustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure btnPedidoCompraClick(Sender: TObject);
    procedure btnRefazerCustosClick(Sender: TObject);
    procedure btnAtualizarCustosClick(Sender: TObject);
    procedure dbedtNF_CONTA_CREDITOExit(Sender: TObject);
    procedure dbedtNF_CONTA_DEBITOExit(Sender: TObject);
    procedure dbedtNF_CONTA_DEBITOButtonClick(Sender: TObject);
    procedure dbedtNF_CONTA_CREDITOButtonClick(Sender: TObject);
    procedure btnIncluirContaDebitoClick(Sender: TObject);
    procedure btnIncluirContaCreditoClick(Sender: TObject);
    procedure btnAlterarContaDebitoClick(Sender: TObject);
    procedure btnAlterarContaCreditoClick(Sender: TObject);
    procedure cxGridDBTableView1NFI_NCMCustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure gridItensDBTableView1NFI_CESTCustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure btnAtualizaDadosClick(Sender: TObject);
    procedure cxgrdbclmncxgrdbtblvw2PRDC_PRECO_VENDACustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure dbcbbNF_MODELOChange(Sender: TObject);
    procedure chkAlterarPropertiesEditValueChanged(Sender: TObject);
    procedure chkGondolaMarcarPropertiesEditValueChanged(Sender: TObject);
    procedure actAlterarProdutoExecute(Sender: TObject);
    procedure cxgrdbclmncxgrdbtblvw2PRDC_PRODUTOPropertiesEditValueChanged(
      Sender: TObject);
    procedure cxgrdbclmnPRDC_SELECIONADOPropertiesChange(Sender: TObject);
    procedure edtValorConferenciaEnter(Sender: TObject);
    procedure btnLancarCustos1Click(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencaoItem();
    procedure AbrirFormularioManutencaoPagamento();
    procedure AbrirFormularioManutencaoCusto();
    function ValidarCampos(var mensagem: string; pSituacao: string): Boolean;
    procedure AjustarControlesTela(pSituacao: String);
    procedure CarregarDadosNatOp();
    procedure CarregarDadosCliente();
    procedure CarregarDadosFornecedor();
    procedure CarregarDadosContaDebito();
    procedure CarregarDadosContaCredito();

    procedure CarregarDadosRemetente();
    procedure CarregarDadosDestinatario();
    procedure CarregarDadosExpedidor();
    procedure CarregarDadosRecebedor();

  public
    { Public declarations }
  end;

var
  FrmManNotaFiscalRecebida: TFrmManNotaFiscalRecebida;

implementation

{$R *.dfm}

uses UManCliente, UManFornecedor, UManNotaFiscalRecebidaImportarXML,
  UClassAuditoria, UDMAuditoria, UClassFormaPagto,
  UManPagamento, UManNotaFiscalRecebidaCusto, UDMBase, UManProdLigacao,
  UManPedidoCompra, UDMPedidoCompra, UClassPlanoContas, UDMPlanoContas,
  UManPlanoContas, UClassConhecimentoTranspPessoa, UManProduto, USplash;

var
  vNaturezaOperacao: TNaturezaOperacao;
  vFormaPagto: TFormaPagto;
  vAcaoItem, vAcaoPag, vAcaoCusto: string;
  vHint: THintWindow;
  vMultiplicador: Currency;

{ TFrmManNotaFiscalRecebida }

procedure TFrmManNotaFiscalRecebida.AbrirFormularioManutencaoPagamento;
var
  ParametroPagamento: TParametro;
begin
  if (DMNotaFiscalRecebida.fdqryLISTA_PAGAMENTO.RecordCount = 0) and (vAcaoPag <> 'I') then
    Exit;
  try
    ParametroPagamento.pTransacao := DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida;
    ParametroPagamento.pInteger01 := DMNotaFiscalRecebida.fdqryLISTA_PAGAMENTOPAG_ID.AsInteger;
    ParametroPagamento.pInteger02 := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_FORNECEDOR.AsInteger;
    ParametroPagamento.pString01 := 'NF.REC';
    ParametroPagamento.pInteger03 := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;

    if (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_CONTA_DEBITO.AsInteger > 0) then
      ParametroPagamento.pInteger04 := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_CONTA_DEBITO.AsInteger;

    if (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_CONTA_CREDITO.AsInteger > 0) then
      ParametroPagamento.pInteger05 := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_CONTA_CREDITO.AsInteger;

    FrmManPagamento := TFrmManPagamento.Create(Self, vAcaoPag, ParametroPagamento);
    FrmManPagamento.ShowModal;
  finally
    FrmManPagamento.Release;
  end;
  // Abrir Query Lokkup pois tela de pagamento fecha a Lookup do fornecedor
  UClassNotaFiscalRecebida.AbrirQueryLookups;
  // Atualizar Querys de Pagamentos
  UClassNotaFiscalRecebida.AtualizarQueryListaPagamentos(ParametroAbertura);
  // Calcular valor da NF
  UClassNotaFiscalRecebida.CalcularValorNotaFiscal(Acao);

  cxgrdPagamentos.SetFocus;
end;

procedure TFrmManNotaFiscalRecebida.actAlterarProdutoExecute(Sender: TObject);
var
  vAberturaProduto: TParametro;
begin
  inherited;
  try
    if (DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTOPRDC_PRODUTO.AsString = EmptyStr) then
      raise Exception.Create('CÓDIGO PRODUTO está vazio. Verfique!!!');

    vAberturaProduto.pInteger01  := DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTOPRDC_PRODUTO.AsInteger;
    vAberturaProduto.pTransacao  := DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida;

    try
      FrmManProduto := TFrmManProduto.Create(Self, 'A', vAberturaProduto);
      FrmManProduto.ShowModal
    finally
      FrmManProduto.Release;
    end;

    DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTO.DisableControls;
    try
      DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTO.Close;
      DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTO.Open;
    finally
      DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTO.EnableControls;
    end;

  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;

end;

procedure TFrmManNotaFiscalRecebida.AbrirFormularioManutencaoCusto;
var
  ParametroCusto: TParametro;
begin
  if (DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTO.RecordCount = 0) and (vAcaoCusto <> 'I') then
    Exit;
  try
    ParametroCusto.pInteger01 := DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTOPRDC_PRODUTO.AsInteger;
    ParametroCusto.pInteger02 := DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTOPRDC_SEQUENCIA.AsInteger;
    FrmManNotaFiscalRecebidaCusto := TFrmManNotaFiscalRecebidaCusto.Create(Self, vAcaoCusto, ParametroCusto);
    FrmManNotaFiscalRecebidaCusto.ShowModal;
  finally
    FrmManNotaFiscalRecebidaCusto.Release;
  end;
  DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTO.Refresh;

  cxgrdCustoProdutos.SetFocus;

end;

procedure TFrmManNotaFiscalRecebida.AbrirFormularioManutencaoItem;
var
  vAberturaItem: TParametro;
  registro: TBookmark;
begin
  if (DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEM.RecordCount = 0) and (vAcaoItem <> 'I') then
    Exit;
  try
    vAberturaItem.pInteger01 := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
    vAberturaItem.pInteger02 := DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_SEQUENCIA.AsInteger;
    vAberturaItem.pString01 := vNaturezaOperacao.NopCfop; // Passa CFOP como Parametro para o Item da Nota Fiscal
    FrmManNotaFiscalRecebidaItem := TFrmManNotaFiscalRecebidaItem.Create(Self, vAcaoItem, vAberturaItem);
    FrmManNotaFiscalRecebidaItem.ShowModal;
  finally
    FrmManNotaFiscalRecebidaItem.Release;
  end;
  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEM.Refresh();
  if (vAcaoItem = 'I') then
    DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEM.Last;

  UClassNotaFiscalRecebida.CalcularValorNotaFiscal(Acao);
  cxgrdItensNotaFiscal.SetFocus;
end;

procedure TFrmManNotaFiscalRecebida.AjustarControlesTela(pSituacao: String);
var
  vPodeAlterarItens: Boolean;
begin
  pnlDados.Enabled := True;
  // Dados Principais
  pnlDadosPrincipais.Enabled := ((Acao = 'I') or (Acao = 'A'));
  dbcbbNF_MODELO.Enabled := True;
  dbedtNF_SERIE.Enabled  := False;
  dbedtNF_NUMERO.Enabled := False;
  dbedtNF_DATA_SAIDA.Enabled := ((Acao = 'I') or (Acao = 'A'));
  dbtmrNF_HORA_SAIDA.Enabled := ((Acao = 'I') or (Acao = 'A'));
  //dbedtNF_NATUREZA_OPERACAO.Enabled := False;

  // Itens
  btnIncluirItem.Enabled := ((Acao = 'I') or (Acao = 'A'));
  btnAlterarItem.Enabled := ((Acao = 'I') or (Acao = 'A'));
  btnExcluirItem.Enabled := ((Acao = 'I') or (Acao = 'A'));

  btnIncluirPag.Enabled := ((Acao = 'I') or (Acao = 'A'));
  btnAlterarPag.Enabled := ((Acao = 'I') or (Acao = 'A'));
  btnExcluirPag.Enabled := ((Acao = 'I') or (Acao = 'A'));

  // Custos
  btnAlterarCusto.Enabled := ((Acao = 'I') or (Acao = 'A'));
  btnAtualizarCustos.Enabled := ((Acao = 'I') or (Acao = 'A'));
  btnLigacao.Enabled := ((Acao = 'I') or (Acao = 'A'));

  // Habilitar aba de auditoria se Usuário tiver acesso ao formulário de Movimentação de Auditoria
  tsAuditoria.TabVisible := TGlobal.GetInstance.HabilitarFuncoesForm('act_Mov_Auditoria').pNomeAcao <> EmptyStr;

  tsRemetente.TabVisible := False;
  tsDestinatario.TabVisible := False;
  tsRecebedor.TabVisible := False;
  tsExpedidor.TabVisible := False;
  btnAtualizaDados.Visible := (pgcManutencao.ActivePage.Name = 'tsItens') and ((Acao = 'I') or (Acao = 'A'));
  dbcbbNF_MODELOChange(Self);

  if (Acao = 'A') then
  begin
    btnPedidoCompra.Visible := True;
    if (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_PEDIDO_COMPRA.AsString <> EmptyStr) then
      btnPedidoCompra.Caption := 'Visualizar Compra [F11]'
    else
      btnPedidoCompra.Caption := 'Incluir Compra [F11]';
  end
  else
    btnPedidoCompra.Visible := False;

  if (pSituacao = 'SHOW') then
  begin
    CarregarDadosNatOp;
    CarregarDadosCliente;
    CarregarDadosFornecedor;
    CarregarDadosContaDebito;
    CarregarDadosContaCredito;
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtNF_NATUREZA_OPERACAO.Enabled := (Acao = 'I');
    grpSaida.Enabled := (Acao = 'A');
    if Assigned(vNaturezaOperacao) then
    begin
      if (vNaturezaOperacao.NopDestinatarioRemetente = 'C') then
        pgcDestinatario.ActivePage := tsCliente
      else
      if (vNaturezaOperacao.NopDestinatarioRemetente = 'F') then
        pgcDestinatario.ActivePage := tsFornecedor;
    end;

    pnlCliente.Enabled := (Acao = 'A');
    pnlFornecedor.Enabled := (Acao = 'A');
    grpVolume.Enabled := (Acao = 'A');
    grpValores.Enabled := (Acao = 'A');
    grpObservacao.Enabled := (Acao = 'A');
    btnLancarItens.Enabled := ((Acao <> 'I') and (Acao <> 'V'));
    tsItens.TabVisible := (Acao <> 'I') and (Acao <> 'A');
    //tsFinanceiro.PageVisible := (Acao <> 'I') and (Acao <> 'A') and (vNaturezaOperacao.NopGeraFinanceiro = 'S');
    btnLancarFinanceiro.Visible := (Acao <> 'I') and (vNaturezaOperacao.NopGeraFinanceiro = 'S');
    tsItens.TabVisible := (Acao <> 'I') and (Acao <> 'A');
    btnImportarXml.Visible := False;

    if (Acao = 'I') then
    begin
      try
        dbedtNF_NATUREZA_OPERACAO.SetFocus;
      except
        dbedtNF_DATA_SAIDA.SetFocus;
      end;
    end
    else
    if (Acao = 'A') then
      dbedtNF_DATA_SAIDA.SetFocus
    else
    if (Acao = 'NFE') then
      AjustarControlesTela('NFE');

    if ((dbedtNF_DT_EMISSAO.Date = 0) and ((Acao = 'A') or (Acao = 'I'))) then
      dbedtNF_DT_EMISSAO.Date := dbedtNF_DATA_SAIDA.Date;

    if (Acao = 'I') and (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger > 0) then
      edtValorConferencia.SetFocus;
  end
  else
  if (pSituacao = 'NAT.OP') then
  begin
    if (vNaturezaOperacao.NopDestinatarioRemetente = 'C') then
      pgcDestinatario.ActivePage := tsCliente
    else
    if (vNaturezaOperacao.NopDestinatarioRemetente = 'F') then
      pgcDestinatario.ActivePage := tsFornecedor;

    tsCliente.TabVisible := (vNaturezaOperacao.NopDestinatarioRemetente = 'C');
    tsFornecedor.TabVisible := (vNaturezaOperacao.NopDestinatarioRemetente = 'F');

    CarregarDadosContaDebito();
    CarregarDadosContaCredito();
    //dbedtNF_NATUREZA_OPERACAO.Enabled := False;
    dbcbbNF_MODELO.Enabled    := True;
    dbedtNF_SERIE.Enabled    := True;
    dbedtNF_NUMERO.Enabled    := True;
    btnLancarItens.Enabled := True;
    grpSaida.Enabled         := True;
    pnlCliente.Enabled       := True;
    pnlFornecedor.Enabled    := True;
    grpVolume.Enabled        := True;
    grpValores.Enabled       := True;
    grpObservacao.Enabled    := True;
    btnImportarXml.Visible := (Acao = 'I');

    try
      dbedtNFE_CHAVE_ACESSO.SetFocus;
    except

    end;
  end
  else
  if (pSituacao = 'ITENS') then
  begin
    tsItens.TabVisible := True;
    vPodeAlterarItens := True;
    pgcManutencao.ActivePageIndex := tsItens.PageIndex;
    btnIncluirItem.Enabled := ((Acao = 'I') or (Acao = 'A')) and vPodeAlterarItens;
    btnAlterarItem.Enabled := ((Acao = 'I') or (Acao = 'A'));
    btnExcluirItem.Enabled := ((Acao = 'I') or (Acao = 'A')) and vPodeAlterarItens;
    cxgrdItensNotaFiscal.SetFocus;
    btnCancelar.Visible := (Acao <> 'A');
    btnImportarXml.Visible := False;
    btnLancarFinanceiro.Visible := (vNaturezaOperacao.NopGeraFinanceiro = 'S');
    btnLancarCustos.Visible := ((Acao = 'I') or (Acao = 'A'));
    tsFinanceiro.Visible := (vNaturezaOperacao.NopGeraFinanceiro = 'S');
    btnAtualizaDados.Visible := (pgcManutencao.ActivePage.Name = 'tsItens') and ((Acao = 'I') or (Acao = 'A'));
    btnLancarItens.Visible := (pgcManutencao.ActivePage = tsDadosPrincipais) and ((Acao = 'I') or (Acao = 'A'));
  end
  else
  if (pSituacao = 'FINANCEIRO') then
  begin
    pgcManutencao.ActivePageIndex := tsFinanceiro.PageIndex;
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
    pgcManutencao.ActivePageIndex := tsCusto.PageIndex;
    tsCusto.TabVisible  := True;
    cxgrdCustoProdutos.SetFocus;
  end
  else
  if (pSituacao = 'MODELO') then
  begin
    tsRemetente.TabVisible := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_MODELO.AsString = '57';
    tsDestinatario.TabVisible := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_MODELO.AsString = '57';
    tsExpedidor.TabVisible := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_MODELO.AsString = '57';
    tsRecebedor.TabVisible := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_MODELO.AsString = '57';
    tsNFReferenciada.TabVisible := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_MODELO.AsString = '57';

    edtValorConferencia.SetFocus;
  end
end;

procedure TFrmManNotaFiscalRecebida.btnPedidoCompraClick(Sender: TObject);
var
  vAcaoPedidoCompra: string;
  vFornecedor: TFornecedor;
  vCodFor: Integer;
begin
  inherited;
  vCodFor := 0;
  //Qual ação devo fazer
  if not(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_PEDIDO_COMPRA.AsInteger > 0) then
  begin
    vAcaoPedidoCompra := 'N';

    if (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger > 0) then
    begin

      vFornecedor := UClassFornecedor.RetornarDadosFornecedor(0, TGlobal.GetInstance.RemoveMascara(edtCNPJCPF.Text));

      try
        if vFornecedor.ForId > 0 then
          vCodFor := vFornecedor.ForId
        else
        begin
          raise Exception.Create('Fornecedor não cadastrado. Verifique!');
        end;
      finally
        FreeAndNil(vFornecedor);
      end;
    end;

    UClassNotaFiscalRecebida.IncluirPedidoCompra(vCodFor);
  end
  else
    vAcaoPedidoCompra := 'V';

  //Apresento a tela de pedido de compra
  ParametroAbertura.pInteger01 := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_PEDIDO_COMPRA.AsInteger;
  FrmManPedidoCompra := TFrmManPedidoCompra.Create(Self, vAcaoPedidoCompra, ParametroAbertura);
  try
    FrmManPedidoCompra.ShowModal;
  finally
    FreeAndNil(FrmManPedidoCompra);
  end;
  // Alterado por Diego 17-06-2016
  // Se não tiver gravado o Pedido de Compra Limpa o Campo
  if not(UClassNotaFiscalRecebida.VerificaSeExistePedidoCompra(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_PEDIDO_COMPRA.AsInteger)) then
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_PEDIDO_COMPRA.Clear;
  DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL.Post;
  DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL.Edit;

  // Abrir Query para Lookup com Fornecedor
  UClassFornecedor.AbrirQueryPesquisa;
  CarregarDadosFornecedor;
  AjustarControlesTela('ITENS');
end;

procedure TFrmManNotaFiscalRecebida.btnAlterarChequeClick(Sender: TObject);
begin
  inherited;
  vAcaoPag := 'A';
  AbrirFormularioManutencaoPagamento();
end;

procedure TFrmManNotaFiscalRecebida.btnAlterarClienteClick(Sender: TObject);
var
  vAberturaCliente: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger > 0))then
    Exit;
  vAberturaCliente.pInteger01 := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger;
  try
    FrmManCliente := TFrmManCliente.Create(Self, 'A', vAberturaCliente);
    FrmManCliente.ShowModal;
  finally
    FrmManCliente.Release;
    dbcbbNF_CLIENTE.SetFocus;
  end;
  DMCliente.fdqryPESQUISA_CLIENTE.Refresh;
end;

procedure TFrmManNotaFiscalRecebida.btnAlterarContaDebitoClick(Sender: TObject);
var
  vAberturaPlanoContas: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (not (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_CONTA_DEBITO.AsInteger > 0))then
      Exit;
    vAberturaPlanoContas.pInteger01 := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_CONTA_DEBITO.AsInteger;
    try
      FrmManPlanoContas := TFrmManPlanoContas.Create(Self, 'A', vAberturaPlanoContas);
      FrmManPlanoContas.ShowModal;
    finally
      FrmManPlanoContas.Release;
    end;
  finally
    if (dbedtNF_CONTA_DEBITO.Enabled) then
      dbedtNF_CONTA_DEBITO.SetFocus;
  end;
end;

procedure TFrmManNotaFiscalRecebida.btnAlterarCustoClick(Sender: TObject);
begin
  inherited;
  vAcaoCusto := 'A';
  AbrirFormularioManutencaoCusto;
end;

procedure TFrmManNotaFiscalRecebida.btnAlterarFornecedorClick(Sender: TObject);
var
  vAberturaFornecedor: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_FORNECEDOR.AsInteger > 0))then
    Exit;
  vAberturaFornecedor.pInteger01 := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_FORNECEDOR.AsInteger;
  try
    FrmManFornecedor := TFrmManFornecedor.Create(Self, 'A', vAberturaFornecedor);
    FrmManFornecedor.ShowModal;
  finally
    FrmManFornecedor.Release;
    dbcbbNF_FORNECEDOR.SetFocus;
  end;
  DMFornecedor.fdqryPESQUISA_FORNECEDOR.Refresh;
end;

procedure TFrmManNotaFiscalRecebida.btnAlterarItemClick(Sender: TObject);
begin
  inherited;
  vAcaoItem := 'A';
  AbrirFormularioManutencaoItem;
end;

procedure TFrmManNotaFiscalRecebida.btnAlterarPagClick(Sender: TObject);
begin
  inherited;
  vAcaoPag := 'A';
  AbrirFormularioManutencaoPagamento;
end;

procedure TFrmManNotaFiscalRecebida.btnAtualizaDadosClick(Sender: TObject);
begin
  inherited;
  try
    UClassNotaFiscalRecebida.AtualizarProdutosNCMRecebidos();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalRecebida.btnAtualizarCustosClick(Sender: TObject);
begin
  inherited;
  try
    UClassNotaFiscalRecebida.AtualizarCustoProdutos(vMultiplicador);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalRecebida.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') and (MessageDlg('Deseja cancelar Inclusão da Nota Fiscal?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassNotaFiscalRecebida.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalRecebida.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem, 'GRAVAR')))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir a Nota Fiscal?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    if ((Acao = 'I')and (MessageDlg('Tem certeza que deseja gravar a Nota Fiscal?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    if not(DirectoryExists(ExtractFilePath(Application.ExeName) + '\Grids')) then
       CreateDir(ExtractFilePath(Application.ExeName) + '\Grids');

    cxGridDBTableView1.StoreToIniFile(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini', True, [gsoUseSummary]);

    UClassNotaFiscalRecebida.FinalizarCadastro('CON', Acao, chkGondola.Checked);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalRecebida.btnRefazerCustosClick(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Os custos serão incluídos novamente e as alterações descartadas.' + sLineBreak+ 'Deseja continuar?', mtConfirmation, mbYesNo, 0) = mrYes) then
    begin
      ConstruiSplash('Aguarde... Incluíndo custos.', 'V');
      try
        UClassNotaFiscalRecebida.IncluirCustoProdutos();
        DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTO.Refresh;
      finally
        DestruirSplash;
      end;
    end;
  except
    on E : Exception do
    begin
      DestruirSplash;
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalRecebida.btnLancarCustos1Click(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Os custos serão incluídos novamente e as alterações descartadas.' + sLineBreak+ 'Deseja continuar?', mtConfirmation, mbYesNo, 0) = mrYes) then
    begin
      ConstruiSplash('Aguarde... Incluíndo custos.', 'V');
      try
        UClassNotaFiscalRecebida.IncluirCustoProdutos();
        DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTO.Refresh;
      finally
        DestruirSplash;
      end;
    end;
  except
    on E : Exception do
    begin
      DestruirSplash;
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalRecebida.btnLancarCustosClick(Sender: TObject);
begin
  inherited;
  try
    // Lançar os custos na tabela TB_PRODUTO_CUSTO
    UClassNotaFiscalRecebida.AbrirQueryListaCusto(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_ID.AsInteger);
    if not(DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTO.RecordCount > 0) then
    begin
      ConstruiSplash('INCLUÍNDO CUSTOS...', 'V');
      try
        UClassNotaFiscalRecebida.IncluirCustoProdutos();
        DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTO.Refresh;
      finally
        DestruirSplash;
      end;
    end;
    // Habilittar aba custos
    AjustarControlesTela('CUSTOS');
  except
    on E : Exception do
    begin
      DestruirSplash;
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalRecebida.btnExcluirChequeClick(Sender: TObject);
begin
  inherited;
  vAcaoPag := 'E';
  AbrirFormularioManutencaoPagamento();
end;

procedure TFrmManNotaFiscalRecebida.btnExcluirItemClick(Sender: TObject);
begin
  inherited;
  vAcaoItem := 'E';
  AbrirFormularioManutencaoItem;
end;

procedure TFrmManNotaFiscalRecebida.btnExcluirPagClick(Sender: TObject);
begin
  inherited;
  vAcaoPag := 'E';
  AbrirFormularioManutencaoPagamento;
end;

procedure TFrmManNotaFiscalRecebida.btnImportarXmlClick(Sender: TObject);
begin
  inherited;

  Application.CreateForm(TFrmManNotaFiscalRecebidaImportarXML, FrmManNotaFiscalRecebidaImportarXML);
  try
    if (ParametroAbertura.pString01 <> EmptyStr) then
      FrmManNotaFiscalRecebidaImportarXML.ParametroAbertura.pString01 := ParametroAbertura.pString01;

    FrmManNotaFiscalRecebidaImportarXML.ShowModal;
    // Atualizar Query Itens
    UClassNotaFiscalRecebida.AtualizarQueryListaItens(ParametroAbertura);
    // Atualizar Query Pagamentos
    UClassNotaFiscalRecebida.AtualizarQueryListaPagamentos(ParametroAbertura);
    // Fechar e Abrir Query Lookups
    UClassNotaFiscalRecebida.FecharQueryLookups;
    UClassNotaFiscalRecebida.AbrirQueryLookups;
    CarregarDadosCliente;
    CarregarDadosFornecedor;
    CarregarDadosRemetente;
    CarregarDadosDestinatario;
    CarregarDadosExpedidor;
    CarregarDadosRecebedor;
    UClassNotaFiscalRecebida.CalcularValorNotaFiscal(Acao);
    btnImportarXml.Visible := not(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_NUMERO.AsInteger > 0);
    AjustarControlesTela('MODELO');
  finally
    FreeAndNil(FrmManNotaFiscalRecebidaImportarXML);
  end;
end;

procedure TFrmManNotaFiscalRecebida.btnIncluirChequeClick(Sender: TObject);
begin
  inherited;
  vAcaoPag := 'I';
  AbrirFormularioManutencaoPagamento();
end;

procedure TFrmManNotaFiscalRecebida.btnIncluirClienteClick(Sender: TObject);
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
    dbcbbNF_CLIENTE.SetFocus;
  end;
  // Comita Transação Cliente para gravar no banco
  // e não dar erro de chave estrangeira ao gravar Recebimento
  if (DMCliente.fdtrnsCliente.Active) then
    DMCliente.fdtrnsCliente.CommitRetaining;
  // Refresh Pesquisa Cliente para Cliente Incluído ficar Acessivel no Recebimento
  DMCliente.fdqryPESQUISA_CLIENTE.Refresh;
end;

procedure TFrmManNotaFiscalRecebida.btnIncluirContaDebitoClick(Sender: TObject);
var
  vAberturaLigacao: TParametro;
begin
  inherited;
  vAberturaLigacao.pInteger01 := 0;
  try
    FrmManPlanoContas := TFrmManPlanoContas.Create(Self, 'I', vAberturaLigacao);
    FrmManPlanoContas.ShowModal;
  finally
    FrmManPlanoContas.Release;
  end;
end;

procedure TFrmManNotaFiscalRecebida.btnIncluirFornecedorClick(Sender: TObject);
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
    dbcbbNF_FORNECEDOR.SetFocus;
  end;
  // Comita Transação Fornecedor para gravar no banco
  // e não dar erro de chave estrangeira ao gravar Pagamento
  if (DMFornecedor.fdtrnsFornecedor.Active) then
    DMFornecedor.fdtrnsFornecedor.CommitRetaining;
  // Refresh Pesquisa Fornecedor para Fornecedor Incluído ficar Acessivel no Pagamento
  DMFornecedor.fdqryPESQUISA_FORNECEDOR.Refresh;
end;

procedure TFrmManNotaFiscalRecebida.btnIncluirItemClick(Sender: TObject);
begin
  inherited;
  vAcaoItem := 'I';
  AbrirFormularioManutencaoItem;
end;

procedure TFrmManNotaFiscalRecebida.btnIncluirPagClick(Sender: TObject);
begin
  inherited;
  vAcaoPag := 'I';
  AbrirFormularioManutencaoPagamento;
end;

procedure TFrmManNotaFiscalRecebida.btnLancarFinanceiroClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem, 'FINANCEIRO')))   then
      raise Exception.Create(mensagem);
    AjustarControlesTela('FINANCEIRO');
  except
    on E : Exception do
    begin
      DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida.RollbackRetaining;
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalRecebida.btnLancarItensClick(Sender: TObject);
var
  vValor: string;
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem, 'ITENS')))   then
      raise Exception.Create(mensagem);

    vValor := StringReplace(edtValorConferencia.Text, '.', '', [rfReplaceAll]);

    if (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsCurrency > 0) then
    begin
      if (StrToCurrDef(vValor, 0) <= 0) then
      begin
         MessageDlg('Antes de lançar os itens informe o VALOR DE CONFERÊNCIA', mtWarning, [mbOK], 0);
         edtValorConferencia.SetFocus;
         Exit;
      end;
    end;

    AjustarControlesTela('ITENS');

    // 5 - Aplicar um commit não cíclico
    // Para Garantir gravação imediata do cabeçalho da Nota no BD
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL.State in [dsEdit, dsInsert]) then
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL.Post;
      if (DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida.Active) then
        DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida.CommitRetaining;
      // 6 - Colocar o dataset em modo de edição
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL.Edit;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalRecebida.btnLigacaoClick(Sender: TObject);
var
  vAberturaLigacao: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (not (DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTOPRD_LIGACAO.AsInteger > 0))then
      Exit;
    vAberturaLigacao.pInteger01 := DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTOPRD_LIGACAO.AsInteger;
    try
      FrmManProdLigacao := TFrmManProdLigacao.Create(Self, 'A', vAberturaLigacao);
      FrmManProdLigacao.ShowModal;
    finally
      FrmManProdLigacao.Release;
    end;
    DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTO.Refresh;
  finally
    cxgrdCustoProdutos.SetFocus;
  end;
end;

procedure TFrmManNotaFiscalRecebida.btnLimparFinanceiroClick(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Deseja Limpar o Finaceiro da Nota Fiscal para gerá-lo novamente?', mtConfirmation, mbYesNo, 0) = mrNo) then
        Exit;
    UClassNotaFiscalRecebida.ExcluiFinanceiro;
    UClassNotaFiscalRecebida.AtualizarQueryListaPagamentos(ParametroAbertura);
    UClassNotaFiscalRecebida.CalcularValorNotaFiscal(Acao);
    AjustarControlesTela('FINANCEIRO');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalRecebida.btnPesquisarClienteClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMCliente.fdqryPESQUISA_CLIENTE, 800, 600);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Clientes';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger := DMCliente.fdqryPESQUISA_CLIENTECLI_ID.AsInteger;
      CarregarDadosCliente;
      dbcbbNF_CLIENTE.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TFrmManNotaFiscalRecebida.btnPesquisarFornecedorClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMFornecedor.fdqryPESQUISA_FORNECEDOR, 800, 600);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Fornecedor';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_FORNECEDOR.AsInteger := DMFornecedor.fdqryPESQUISA_FORNECEDORFOR_ID.AsInteger;
      CarregarDadosFornecedor;
      dbcbbNF_FORNECEDOR.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TFrmManNotaFiscalRecebida.btnVisualizarChequeClick(Sender: TObject);
begin
  inherited;
  vAcaoPag := 'V';
  AbrirFormularioManutencaoPagamento();
end;

procedure TFrmManNotaFiscalRecebida.btnVisualizarCustoClick(Sender: TObject);
begin
  inherited;
  vAcaoCusto := 'V';
  AbrirFormularioManutencaoCusto;
end;

procedure TFrmManNotaFiscalRecebida.btnVisualizarItemClick(Sender: TObject);
begin
  inherited;
  vAcaoItem := 'V';
  AbrirFormularioManutencaoItem;
end;

procedure TFrmManNotaFiscalRecebida.btnVisualizarPagClick(Sender: TObject);
begin
  inherited;
  vAcaoPag := 'V';
  AbrirFormularioManutencaoPagamento;
end;

procedure TFrmManNotaFiscalRecebida.CarregarDadosCliente;
var
  vCliente: TCliente;
begin
  if (dbcbbNF_CLIENTE.Text = EmptyStr) then
    Exit;
  vCliente := UClassCliente.RetornarDadosCliente(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger);
  try
    edtNomeFantasiaApelido.Text := vCliente.CliFantasiaApelido;
    edtCNPJCPF.Text             := TGlobal.GetInstance.FormatarCampo((TGlobal.GetInstance.iif((vCliente.CliTipoPessoa = 'F'), 'CPF', 'CNPJ')), vCliente.CliCnpjCpf);;
    edtIERG.Text                := vCliente.CliIeRg;
    edtEndereco.Text            := vCliente.CliEndereco;
    edtNumero.Text              := vCliente.CliNumero;
    edtBairro.Text              := vCliente.CliBairro;
    edtCidade.Text              := vCliente.CliCidade.CidNome;
    edtUF.Text                  := vCliente.CliCidade.CidUF;
    edtCEP.Text                 := TGlobal.GetInstance.FormatarCampo('CEP', vCliente.CliCep);
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vCliente.CliId = 0) then
      begin
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_CLIENTE.Clear;
        dbcbbNF_CLIENTE.SetFocus;
        raise Exception.Create('Cliente informado não Existe');
      end;
      if (vCliente.CliStatus = 'I') then
      begin
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_CLIENTE.Clear;
        edtNomeFantasiaApelido.Clear;
        edtCNPJCPF.Clear;
        edtIERG.Clear;
        edtEndereco.Clear;
        edtNumero.Clear;
        edtBairro.Clear;
        edtCidade.Clear;
        edtUF.Clear;
        edtCEP.Clear;
        dbcbbNF_CLIENTE.SetFocus;
        raise Exception.Create('Cliente INATIVO não pode ser informado na Nota Fiscal.');
      end;
    end;
  finally
    FreeAndNil(vCliente);
  end;
end;

procedure TFrmManNotaFiscalRecebida.CarregarDadosContaCredito;
var
  vPlanoContas: TPlanoConta;
begin
  edtCodigoCredito.Clear;
  edtDescCredito.Clear;
  if not(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_CONTA_CREDITO.AsInteger > 0) then
    Exit;

  vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_CONTA_CREDITO.AsInteger, EmptyStr);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vPlanoContas.pId = 0) then
      begin
        MessageDlg('Contas não encontrada, verifique!', mtWarning, [mbOk], 0);
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_CONTA_CREDITO.Clear;
        dbedtNF_CONTA_CREDITO.SetFocus;
        Exit;
      end;
      if (vPlanoContas.pTem_Filho = 'S') then   // Testar se não for ultimo nivel não pode ser informado
      begin
        MessageDlg('O Plano de Contas informado possui Filhos, verifique!', mtWarning, [mbOk], 0);
        if (Acao = 'I') or (Acao = 'A') then
          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_CONTA_CREDITO.Clear;
        dbedtNF_CONTA_CREDITO.SetFocus;
        Exit;
      end;
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_CONTA_CREDITO.AsInteger := vPlanoContas.pId;
    end;
    edtCodigoCredito.Text  := vPlanoContas.pCodigo;
    edtDescCredito.Text := vPlanoContas.pDescricao;
  finally
//    FreeAndNil(vPlanoContas);
  end;
end;

procedure TFrmManNotaFiscalRecebida.CarregarDadosContaDebito;
var
  vPlanoContas: TPlanoConta;
begin
  edtCodDebito.Clear;
  edtDescDebito.Clear;
  if not(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_CONTA_DEBITO.AsInteger > 0) then
    Exit;

  vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_CONTA_DEBITO.AsInteger, EmptyStr);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vPlanoContas.pId = 0) then
      begin
        MessageDlg('Contas não encontrada, verifique!', mtWarning, [mbOk], 0);
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_CONTA_DEBITO.Clear;
        dbedtNF_CONTA_DEBITO.SetFocus;
        Exit;
      end;
      if (vPlanoContas.pTem_Filho = 'S') then   // Testar se não for ultimo nivel não pode ser informado
      begin
        MessageDlg('O Plano de Contas informado possui Filhos, verifique!', mtWarning, [mbOk], 0);
        if (Acao = 'I') or (Acao = 'A') then
          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_CONTA_DEBITO.Clear;
        dbedtNF_CONTA_DEBITO.SetFocus;
        Exit;
      end;
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_CONTA_DEBITO.AsInteger := vPlanoContas.pId;
    end;
    edtCodDebito.Text  := vPlanoContas.pCodigo;
    edtDescDebito.Text := vPlanoContas.pDescricao;
  finally
//    FreeAndNil(vPlanoContas);
  end;
end;

procedure TFrmManNotaFiscalRecebida.CarregarDadosDestinatario;
var
  vPessoa: TConhecimentoTranspPessoa;
begin
  edtDestNome.Clear;
  edtDestCNPJ.Clear;
  edtDestIE.Clear;
  edtDestEndereco.Clear;
  edtDestComplemento.Clear;
  edtDestNumero.Clear;
  edtDestBairro.Clear;
  edtDestCidade.Clear;
  edtDestUF.Clear;
  edtDestCodMunicipio.Clear;
  edtDestCEP.Clear;
  edtDestTelefone.Clear;

  if not(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_DESTINATARIO.AsInteger > 0) then
    Exit;
  vPessoa := UClassConhecimentoTranspPessoa.RetornarDadosTranspPessoa(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_DESTINATARIO.AsInteger);
  try
    edtDestNome.Text        := vPessoa.CtpNome;
    edtDestCNPJ.Text        := vPessoa.CtpCnpjCpf;
    edtDestIE.Text          := vPessoa.CtpIe;
    edtDestEndereco.Text    := vPessoa.CtpEndereco;
    edtDestComplemento.Text := vPessoa.CtpComplemento;
    edtDestNumero.Text      := vPessoa.CtpNumero;
    edtDestBairro.Text      := vPessoa.CtpBairro;
    edtDestCidade.Text      := vPessoa.CtpCidadeNome;
    edtDestUF.Text          := vPessoa.CtpUf;
    edtDestCodMunicipio.Text := IntToStr(vPessoa.CtpCodMunicipio);
    edtDestCEP.Text         := vPessoa.CtpCEP;
    edtDestTelefone.Text    := vPessoa.CtpTelefone;

    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vPessoa.CtpId = 0) then
      begin
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_DESTINATARIO.Clear;
        dbedtNF_DESTINATARIO.SetFocus;
        raise Exception.Create('Destinatário informado não Existe');
      end;
    end;
  finally
    FreeAndNil(vPessoa);
  end;
end;

procedure TFrmManNotaFiscalRecebida.CarregarDadosExpedidor;
var
  vPessoa: TConhecimentoTranspPessoa;
begin
  edtExpNome.Clear;
  edtExpCNPJ.Clear;
  edtExpIE.Clear;
  edtExpEndereco.Clear;
  edtExpComplemento.Clear;
  edtExpNumero.Clear;
  edtExpBairro.Clear;
  edtExpCidade.Clear;
  edtExpUF.Clear;
  edtExpCodMun.Clear;
  edtExpCEP.Clear;
  edtExpTelefone.Clear;

  if not(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_EXPEDIDOR.AsInteger > 0) then
    Exit;

  vPessoa := UClassConhecimentoTranspPessoa.RetornarDadosTranspPessoa(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_EXPEDIDOR.AsInteger);
  try
    edtExpNome.Text        := vPessoa.CtpNome;
    edtExpCNPJ.Text        := vPessoa.CtpCnpjCpf;
    edtExpIE.Text          := vPessoa.CtpIe;
    edtExpEndereco.Text    := vPessoa.CtpEndereco;
    edtExpComplemento.Text := vPessoa.CtpComplemento;
    edtExpNumero.Text      := vPessoa.CtpNumero;
    edtExpBairro.Text      := vPessoa.CtpBairro;
    edtExpCidade.Text      := vPessoa.CtpCidadeNome;
    edtExpUF.Text          := vPessoa.CtpUf;
    edtExpCodMun.Text      := IntToStr(vPessoa.CtpCodMunicipio);
    edtExpCEP.Text         := vPessoa.CtpCEP;
    edtExpTelefone.Text    := vPessoa.CtpTelefone;

    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vPessoa.CtpId = 0) then
      begin
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_EXPEDIDOR.Clear;
        dbedtNF_EXPEDIDOR.SetFocus;
        raise Exception.Create('Expedidor informado não Existe');
      end;
    end;
  finally
    FreeAndNil(vPessoa);
  end;
end;

procedure TFrmManNotaFiscalRecebida.CarregarDadosFornecedor;
var
  vFornecedor: TFornecedor;
begin
  edtFor_FantasiaApelido.Clear;
  edtFor_CNPJCPF.Clear;
  edtFor_IERG.Clear;
  edtFor_Endereco.Clear;
  edtFor_Numero.Clear;
  edtFor_Bairro.Clear;
  edtFor_Cidade.Clear;
  edtFor_UF.Clear;
  edtFor_CEP.Clear;
  if (dbcbbNF_FORNECEDOR.Text = EmptyStr) then
    Exit;

  vFornecedor := UClassFornecedor.RetornarDadosFornecedor(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_FORNECEDOR.AsInteger);
  try
    edtFor_FantasiaApelido.Text := vFornecedor.ForFantasiaApelido;
    edtFor_CNPJCPF.Text  := TGlobal.GetInstance.FormatarCampo((TGlobal.GetInstance.iif((vFornecedor.ForTipoPessoa = 'F'), 'CPF', 'CNPJ')), vFornecedor.ForCnpjCpf);
    edtFor_IERG.Text     := vFornecedor.ForIeRg;
    edtFor_Endereco.Text := vFornecedor.ForEndereco;
    edtFor_Numero.Text   := vFornecedor.ForNumero;
    edtFor_Bairro.Text   := vFornecedor.ForBairro;
    if (vFornecedor.ForCidade.CidId > 0) then
    begin
      edtFor_Cidade.Text   := vFornecedor.ForCidade.CidNome;
      edtFor_UF.Text       := vFornecedor.ForCidade.CidUF;
    end;
    edtFor_CEP.Text      := TGlobal.GetInstance.FormatarCampo('CEP', vFornecedor.ForCep);
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vFornecedor.ForId = 0) then
      begin
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_FORNECEDOR.Clear;
        dbcbbNF_FORNECEDOR.SetFocus;
        raise Exception.Create('Fornecedor informado não Existe');
      end;
      if (vFornecedor.ForStatus = 'I') then
      begin
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.Clear;

        dbcbbNF_FORNECEDOR.SetFocus;
        raise Exception.Create('Fornecedor INATIVO não pode ser informado na Nota Fiscal.');
      end;
      if (vFornecedor.ForCidade.CidId = 0) then
      begin
        if (Acao = 'I') or (Acao = 'A')  then
        begin
          raise Exception.Create('CIDADE do Fornecedor não informada - VERIFIQUE!');
        end;
      end;
      if (vFornecedor.ForCidade.CidUF = EmptyStr) then
      begin
        if (Acao = 'I') or (Acao = 'A')  then
        begin
          raise Exception.Create('UF do FORNECEDOR inválida.');
        end;
      end;
      if (vNaturezaOperacao.NopGeraFinanceiro = 'S') and (vFornecedor.ForPlanoContas > 0) then
      begin
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_CONTA_CREDITO.AsInteger := vFornecedor.ForPlanoContas;
        CarregarDadosContaCredito();
      end;

      vMultiplicador := vFornecedor.ForMultiplicador;
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_DEST_CNPJ_CPF.AsString := vFornecedor.ForCnpjCpf;
    end;
  finally
    FreeAndNil(vFornecedor);
  end;
end;

procedure TFrmManNotaFiscalRecebida.CarregarDadosNatOp;
begin
  if (dbedtNF_NATUREZA_OPERACAO.Text = EmptyStr) then
    Exit;
  vNaturezaOperacao := UClassNaturezaOperacao.RetornarDadosNatOp(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger);
  edtCFOP.Text := vNaturezaOperacao.NopCfop;
  edtDescricaoNatOp.Text := vNaturezaOperacao.NopDescricaoNF;
  if (Acao = 'I') then
  begin
    if (vNaturezaOperacao.NopId = 0) then
    begin
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.Clear;
      dbedtNF_NATUREZA_OPERACAO.SetFocus;
      raise Exception.Create('Natureza de operação informada não Existe');
    end;
    if (vNaturezaOperacao.NopEmitirReceber = 'E') then
    begin
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.Clear;
      edtCFOP.Clear;
      edtDescricaoNatOp.Clear;
      dbedtNF_NATUREZA_OPERACAO.SetFocus;
      raise Exception.Create('Natureza de operação informada deve ser de RECEBIMENTO');
    end;
    if (vNaturezaOperacao.NopStatus = 'I') then
    begin
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.Clear;
      edtCFOP.Clear;
      edtDescricaoNatOp.Clear;
      dbedtNF_NATUREZA_OPERACAO.SetFocus;
      raise Exception.Create('Natureza de operação INATIVA não pode ser informada na Nota Fiscal.');
    end;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_ENTRADA_SAIDA.AsString := vNaturezaOperacao.NopTipo;
    begin
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_DADOS_ADICIONAIS.Clear;
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_DADOS_ADICIONAIS.AsString := vNaturezaOperacao.NopMensagem;
    end;
    if (vNaturezaOperacao.NopContaDebitoAPrazo > 0) then
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_CONTA_DEBITO.AsInteger := vNaturezaOperacao.NopContaDebitoAPrazo;
    if (vNaturezaOperacao.NopContaCreditoAPrazo > 0) then
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_CONTA_CREDITO.AsInteger := vNaturezaOperacao.NopContaCreditoAPrazo;
    AjustarControlesTela('NAT.OP');
    // 5 - Aplicar um commit não cíclico
    // Para Garantir gravação imediata da NATUREZA DE OPERAÇÃO no BD
    if (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL.State in [dsEdit, dsInsert]) then
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL.Post;
    if (DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida.Active) then
      DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida.CommitRetaining;
    // 6 - Colocar o dataset em modo de edição
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL.Edit;
  end;
end;

procedure TFrmManNotaFiscalRecebida.CarregarDadosRecebedor;
var
  vPessoa: TConhecimentoTranspPessoa;
begin
  edtRecNome.Clear;
  edtRecCNPJ.Clear;
  edtRecIE.Clear;
  edtRecEndereco.Clear;
  edtRecComplemento.Clear;
  edtRecNumero.Clear;
  edtRecBairro.Clear;
  edtRecCidade.Clear;
  edtRecUF.Clear;
  edtRecCodMun.Clear;
  edtRecCEP.Clear;
  edtRecTelefone.Clear;

  if not(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_RECEBEDOR.AsInteger > 0) then
    Exit;
  vPessoa := UClassConhecimentoTranspPessoa.RetornarDadosTranspPessoa(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_RECEBEDOR.AsInteger);
  try
    edtRecNome.Text        := vPessoa.CtpNome;
    edtRecCNPJ.Text        := vPessoa.CtpCnpjCpf;
    edtRecIE.Text          := vPessoa.CtpIe;
    edtRecEndereco.Text    := vPessoa.CtpEndereco;
    edtRecComplemento.Text := vPessoa.CtpComplemento;
    edtRecNumero.Text      := vPessoa.CtpNumero;
    edtRecBairro.Text      := vPessoa.CtpBairro;
    edtRecCidade.Text      := vPessoa.CtpCidadeNome;
    edtRecUF.Text          := vPessoa.CtpUf;
    edtRecCodMun.Text      := IntToStr(vPessoa.CtpCodMunicipio);
    edtRecCEP.Text         := vPessoa.CtpCEP;
    edtRecTelefone.Text    := vPessoa.CtpTelefone;

    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vPessoa.CtpId = 0) then
      begin
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_RECEBEDOR.Clear;
        dbedtNF_RECEBEDOR.SetFocus;
        raise Exception.Create('Recebedor informado não Existe');
      end;
    end;
  finally
    FreeAndNil(vPessoa);
  end;
end;

procedure TFrmManNotaFiscalRecebida.CarregarDadosRemetente;
var
  vPessoa: TConhecimentoTranspPessoa;
begin
  edtRemNome.Clear;
  edtRemCNPJ.Clear;
  edtRemIE.Clear;
  edtRemEndereco.Clear;
  edtRemComplemento.Clear;
  edtRemNumero.Clear;
  edtRemBairro.Clear;
  edtRemCidade.Clear;
  edtRemUF.Clear;
  edtRemCodMun.Clear;
  edtRemCEP.Clear;
  edtRemTelefone.Clear;

  if not(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_REMETENTE.AsInteger > 0) then
    Exit;
  vPessoa := UClassConhecimentoTranspPessoa.RetornarDadosTranspPessoa(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_REMETENTE.AsInteger);
  try
    edtRemNome.Text        := vPessoa.CtpNome;
    edtRemCNPJ.Text        := vPessoa.CtpCnpjCpf;
    edtRemIE.Text          := vPessoa.CtpIe;
    edtRemEndereco.Text    := vPessoa.CtpEndereco;
    edtRemComplemento.Text := vPessoa.CtpComplemento;
    edtRemNumero.Text      := vPessoa.CtpNumero;
    edtRemBairro.Text      := vPessoa.CtpBairro;
    edtRemCidade.Text      := vPessoa.CtpCidadeNome;
    edtRemUF.Text          := vPessoa.CtpUf;
    edtRemCodMun.Text      := IntToStr(vPessoa.CtpCodMunicipio);
    edtRemCEP.Text         := vPessoa.CtpCEP;
    edtRemTelefone.Text    := vPessoa.CtpTelefone;

    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vPessoa.CtpId = 0) then
      begin
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_REMETENTE.Clear;
        dbedtNF_REMETENTE.SetFocus;
        raise Exception.Create('Remetente informado não Existe');
      end;
    end;
  finally
    FreeAndNil(vPessoa);
  end;
end;

procedure TFrmManNotaFiscalRecebida.chkAlterarPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  try
    if chkAlterar.Checked then
      UClassNotaFiscalRecebida.MarcarDesmarcarCustos('S')
    else
      UClassNotaFiscalRecebida.MarcarDesmarcarCustos('N');

    DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTO.Refresh;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalRecebida.chkGondolaMarcarPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  try
    if chkGondolaMarcar.Checked then
      UClassNotaFiscalRecebida.MarcarDesmarcarGondola('S')
    else
      UClassNotaFiscalRecebida.MarcarDesmarcarGondola('N');

    DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTO.Refresh;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;

end;

procedure TFrmManNotaFiscalRecebida.cxgrdbclmncxgrdbtblvw2PRDC_LUCRO_NOVOCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if ((TGlobal.GetInstance.EmpcMarkupMin > 0) and (TGlobal.GetInstance.EmpcMarkupMax > 0)) then
  begin
    if (AViewInfo.GridRecord.Values[cxgrdbclmncxgrdbtblvw2PRDC_LUCRO_NOVO.Index] > TGlobal.GetInstance.EmpcMarkupMin) and
       (AViewInfo.GridRecord.Values[cxgrdbclmncxgrdbtblvw2PRDC_LUCRO_NOVO.Index] <= TGlobal.GetInstance.EmpcMarkupMax)
    then
    begin
      ACanvas.Canvas.Brush.Color:= $0000EAEA;
    end
    else
    if (TGlobal.GetInstance.EmpcMarkupMin >= AViewInfo.GridRecord.Values[cxgrdbclmncxgrdbtblvw2PRDC_LUCRO_NOVO.Index]) then
    begin
      ACanvas.Canvas.Brush.Color := $009F9FFF;
    end
    else
      ACanvas.Canvas.Brush.Color := $00C1FF84;
  end;
end;

procedure TFrmManNotaFiscalRecebida.cxgrdbclmncxgrdbtblvw2PRDC_PRECO_VENDACustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
  var ADone: Boolean);
begin
  inherited;
  if (AViewInfo.GridRecord.Values[cxgrdbclmncxgrdbtblvw2PRDC_PRECO_VENDA_SUG.Index] >
      AViewInfo.GridRecord.Values[cxgrdbclmncxgrdbtblvw2PRDC_PRECO_VENDA.Index])
  then
    ACanvas.Canvas.Brush.Color := $009F9FFF
  else
    ACanvas.Canvas.Brush.Color := $00C1FF84;

  //ACanvas.Canvas.Brush.Color:= $0000EAEA;
end;

procedure TFrmManNotaFiscalRecebida.cxgrdbclmncxgrdbtblvw2PRDC_PRODUTOPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  if (DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTO.State in [dsEdit, dsInsert]) then
    DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTO.Cancel;
end;

procedure TFrmManNotaFiscalRecebida.cxgrdbclmnPRDC_SELECIONADOPropertiesChange(
  Sender: TObject);
begin
  inherited;
  if (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_CONFIGNFC_ALTERAR_LIGACAO.AsString <> 'S') then
  begin
    if (DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTOPRDC_SELECIONADO.AsString = 'S') and
       (DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTOPRD_LIGACAO.AsInteger > 0)
    then
    begin
      MessageDlg('Não é possível alterar valor de produto em Ligação', mtWarning, [mbOK], 0);
      DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTOPRDC_SELECIONADO.AsString := 'N';
    end;
  end;
end;

procedure TFrmManNotaFiscalRecebida.cxgrdbtblvwPagamentosDBTableView1EditValueChanged(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem);
begin
  inherited;
  if not (DMNotaFiscalRecebida.fdqryLISTA_PAGAMENTOPAG_STATUS.AsString = 'AB') then
  begin
    MessageDlg('Só é possivel alterar Valor de Pagamento com Status ABERTO', mtWarning, [mbOK], 0);
    DMNotaFiscalRecebida.fdqryLISTA_PAGAMENTO.Cancel;
    cxgrdPagamentos.SetFocus;
    Exit;
  end;
  DMNotaFiscalRecebida.fdqryLISTA_PAGAMENTO.Post;
  DMNotaFiscalRecebida.fdqryLISTA_PAGAMENTO.Refresh;
  UClassNotaFiscalRecebida.CalcularValorNotaFiscal(acao);
end;

procedure TFrmManNotaFiscalRecebida.cxGridDBTableView1NFI_NCMCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if ((DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEMNCM_STATUS.AsString = 'I') or
      (DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_NCM.AsString <> DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEMPRD_NCM.AsString))
  then
  begin
    ACanvas.Canvas.Font.Color := $000000B9;
  end;
end;

procedure TFrmManNotaFiscalRecebida.dbcbbNF_CLIENTEExit(Sender: TObject);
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

procedure TFrmManNotaFiscalRecebida.dbcbbNF_CLIENTEPropertiesChange(
  Sender: TObject);
begin
  inherited;
  edtNomeFantasiaApelido.Clear;
  edtCNPJCPF.Clear;
  edtIERG.Clear;
  edtEndereco.Clear;
  edtNumero.Clear;
  edtBairro.Clear;
  edtCidade.Clear;
  edtUF.Clear;
  edtCEP.Clear;
end;

procedure TFrmManNotaFiscalRecebida.dbcbbNF_FORNECEDORExit(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and(vNaturezaOperacao.NopContaCreditoAPrazo > 0) then
    begin
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_CONTA_CREDITO.AsInteger := vNaturezaOperacao.NopContaCreditoAPrazo;
      CarregarDadosContaCredito();
    end;
    CarregarDadosFornecedor;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalRecebida.dbcbbNF_FORNECEDORPropertiesChange(
  Sender: TObject);
begin
  inherited;
  edtFor_FantasiaApelido.Clear;
  edtFor_CNPJCPF.Clear;
  edtFor_IERG.Clear;
  edtFor_Endereco.Clear;
  edtFor_Numero.Clear;
  edtFor_Bairro.Clear;
  edtFor_Cidade.Clear;
  edtFor_UF.Clear;
  edtFor_CEP.Clear;
end;

procedure TFrmManNotaFiscalRecebida.dbcbbNF_MODELOChange(Sender: TObject);
begin
  inherited;
  if (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_MODELO.AsString = '57') then
    tsNFReferenciada.TabVisible := True
  else
    tsNFReferenciada.TabVisible := False;
end;

procedure TFrmManNotaFiscalRecebida.dbedtNFE_CHAVE_ACESSOExit(Sender: TObject);
var
  vModeloNFe, vSerieNFe, vNumNFe, vCNPJNFe: string;
  vFornecedorChave: TFornecedor;
begin
  inherited;
  vModeloNFe := EmptyStr;
  vSerieNFe := EmptyStr;
  vNumNFe := EmptyStr;
  vCNPJNFe := EmptyStr;
  // Verificar existencia Chave de acesso
  try
    if (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_NFENFE_CHAVE_ACESSO.AsString <> EmptyStr) then
    begin
      if (UClassNotaFiscalRecebida.VerificarExistenciaChaveAcesso(mensagem, DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_ID.AsInteger, DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_NFENFE_CHAVE_ACESSO.AsString)) then
      begin
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_NFENFE_CHAVE_ACESSO.Clear;
        dbedtNFE_CHAVE_ACESSO.SetFocus;
        raise Exception.Create(mensagem);
        Exit;
      end;

      if not(Length(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_NFENFE_CHAVE_ACESSO.AsString) = 44) then
        raise Exception.Create('Chave de acesso inválida. Verifique!')
      else
      begin
        vModeloNFe := Copy(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_NFENFE_CHAVE_ACESSO.AsString, 21, 2);
        vSerieNFe := Copy(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_NFENFE_CHAVE_ACESSO.AsString, 23, 3);
        vNumNFe := Copy(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_NFENFE_CHAVE_ACESSO.AsString, 26, 9);
        vCNPJNFe := Copy(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_NFENFE_CHAVE_ACESSO.AsString, 7, 14);

        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_MODELO.AsString := vModeloNFe;
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_SERIE.AsString := vSerieNFe;
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_NUMERO.AsString := vNumNFe;

        try
          vFornecedorChave := UClassFornecedor.RetornarDadosFornecedor(0, vCNPJNFe);
          if (vFornecedorChave.ForId > 0) then
          begin
            DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_FORNECEDOR.AsInteger := vFornecedorChave.ForId;
            dbcbbNF_FORNECEDORExit(Self);
          end;
        finally
          FreeAndNil(vFornecedorChave);
        end;
      end;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalRecebida.dbedtNF_CONTA_CREDITOButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    UClassPlanoContas.AbrirQueryPesquisa(EmptyStr, 'S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_CONTA_CREDITO.AsInteger := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsInteger;
      CarregarDadosContaCredito;
      dbedtNF_CONTA_CREDITO.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;

procedure TFrmManNotaFiscalRecebida.dbedtNF_CONTA_CREDITOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosContaCredito;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TFrmManNotaFiscalRecebida.dbedtNF_CONTA_DEBITOButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    UClassPlanoContas.AbrirQueryPesquisa(EmptyStr, 'S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_CONTA_DEBITO.AsInteger := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsInteger;
      CarregarDadosContaDebito;
      dbedtNF_CONTA_DEBITO.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;

procedure TFrmManNotaFiscalRecebida.dbedtNF_CONTA_DEBITOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosContaDebito;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TFrmManNotaFiscalRecebida.dbedtNF_CUSTO_ADICIONALExit(
  Sender: TObject);
begin
  inherited;
  // Ratear Custo adicional para os produtos
  try
    vHint := TGlobal.GetInstance.MensagemAviso('CALCULANDO CUSTO ADICIONAL...', 0);
    try
      UClassNotaFiscalRecebida.CalcularCustoAdicional(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_CUSTO_ADICIONAL.AsCurrency);
      DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTO.Refresh;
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

procedure TFrmManNotaFiscalRecebida.dbedtNF_FORMA_PAGTOButtonClick(
  Sender: TObject);
begin
  inherited;
//  try
//    FrmPesquisar := TFrmPesquisar.Create(Self, UClassFormaPagto.RetornarQueryPesquisa, 640, 400);
//    try
//      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Forma Pagamento';
//      if (FrmPesquisar.ShowModal = mrOk) then
//      begin
//        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_FORMA_PAGTO.AsInteger := UClassFormaPagto.RetornarQueryPesquisa.FieldByName('fpg_id').AsInteger;
//        CarregarDadosFormaPagto;
//      end
//      else
//         dbedtNF_FORMA_PAGTO.SetFocus;
//    finally
//      FrmPesquisar.Release;
//      UClassFormaPagto.FecharQueryPesquisa
//    end;
//  except
//    on E : Exception do
//    begin
//      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL), mtWarning, [mbOK], 0);
//    end;
//  end;
end;

procedure TFrmManNotaFiscalRecebida.dbedtNF_NATUREZA_OPERACAOButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassNaturezaOperacao.RetornarQueryPesquisa('R'), 800, 500);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Natureza Operação';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger := UClassNaturezaOperacao.RetornarQueryPesquisa('R').FieldByName('nop_id').AsInteger;
        CarregarDadosNatOp;
      end;
    finally
      FrmPesquisar.Release;
      UClassNaturezaOperacao.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalRecebida.dbedtNF_NATUREZA_OPERACAOExit(
  Sender: TObject);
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

procedure TFrmManNotaFiscalRecebida.dbedtNF_NATUREZA_OPERACAOKeyDown(
  Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((Key = VK_RETURN) and (dbedtNF_NATUREZA_OPERACAO.Text = EmptyStr)) then
    dbedtNF_NATUREZA_OPERACAOButtonClick(self);
end;

procedure TFrmManNotaFiscalRecebida.dbedtNF_VALOR_RECEBIDO_DINHEIROExit(
  Sender: TObject);
begin
  inherited;
  UClassNotaFiscalRecebida.CalcularValorNotaFiscal(Acao);
end;

procedure TFrmManNotaFiscalRecebida.edtValorConferenciaEnter(Sender: TObject);
var
  vValor: string;
begin
  inherited;

  vValor := StringReplace(edtValorConferencia.Text, '.', '', [rfReplaceAll]);

  if not(StrToCurrDef(vValor, 0) > 0) then
    edtValorConferencia.Text := '';
end;

procedure TFrmManNotaFiscalRecebida.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  FreeAndNil(vNaturezaOperacao);
  if (DMAuditoria.fdqryAUDITORIA_REGISTRO.Active) then
    DMAuditoria.fdqryAUDITORIA_REGISTRO.Close;
end;

procedure TFrmManNotaFiscalRecebida.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (pgcManutencao.ActivePage = tsDadosPrincipais) then
  begin
    if (Key = VK_F8) and (edtValorConferencia.Enabled) then
      edtValorConferencia.SetFocus;
    if (Key = VK_F9) and (btnLancarItens.Enabled) then
      btnLancarItens.Click;
    if (Key = VK_F1) and (btnImportarXml.Visible) then
      btnImportarXml.Click;
  end
  else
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
      btnExcluirItem.Click
    else
    if (Key = VK_F7) and (btnLancarCustos.Visible) then
      btnLancarCustos.Click
    else
    if (Key = VK_F11) and (btnPedidoCompra.Visible) then
      btnPedidoCompra.Click
    else
    if (Key = VK_F9) and (btnLancarFinanceiro.Visible) then
      btnLancarFinanceiro.Click;
  end
  else
  if (pgcManutencao.ActivePage.Name = 'tsFinanceiro') then
  begin
    if (Key = VK_F2) and (btnIncluirPag.Enabled) then
    begin
      btnIncluirPag.SetFocus;
      btnIncluirPag.Click
    end
    else
    if (Key = VK_F3) and (btnAlterarPag.Enabled)then
    begin
      btnAlterarPag.SetFocus;
      btnAlterarPag.Click;
    end
    else
    if (Key = VK_F4) and (btnVisualizarPag.Enabled) then
    begin
      btnVisualizarPag.SetFocus;
      btnVisualizarPag.Click;
    end
    else
    if (Key = VK_F10) and (btnExcluirPag.Enabled) then
    begin
      btnExcluirPag.SetFocus;
      btnExcluirPag.Click;
    end
    else
    if (Key = VK_F7) and (btnRefazerCustos.Visible) then
    begin
      btnRefazerCustos.SetFocus;
      btnRefazerCustos.Click
    end;
  end
  else
  if (pgcManutencao.ActivePage.Name = 'tsCusto') then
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
end;

procedure TFrmManNotaFiscalRecebida.FormShow(Sender: TObject);
begin
  inherited;
  if FileExists(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini') then
    cxGridDBTableView1.RestoreFromIniFile(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini');
  try
    vMultiplicador := 0;
    UClassNotaFiscalRecebida.IniciarCadastro(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;

    // Se XML veio como parametro chamaa tela de importar xml
    if (Acao = 'I') and (ParametroAbertura.pXML <> EmptyStr) then
    begin
      if not(Assigned(FrmManNotaFiscalRecebidaImportarXML)) then
        Application.CreateForm(TFrmManNotaFiscalRecebidaImportarXML, FrmManNotaFiscalRecebidaImportarXML);
      try
        if (FrmManNotaFiscalRecebidaImportarXML.ShowModal = MrOk) then
        begin
          DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEM.Refresh;
          DMNotaFiscalRecebida.fdqryLISTA_PAGAMENTO.Refresh;
          UclassNotaFiscalRecebida.CalcularValorNotaFiscal(Acao);
          btnImportarXml.Visible := False;
          // Fechar e Abrir Query Lookups
          UClassNotaFiscalRecebida.AbrirQueryLookups;
          CarregarDadosNatOp;
          CarregarDadosFornecedor;
        end
        else
        begin
          UClassNotaFiscalRecebida.FinalizarCadastro('CAN', Acao);
          podeFechar := True;
          PostMessage(Self.Handle, WM_CLOSE, 0, 0);
          exit;
        end;
        // Fechar e Abrir Query Lookups
        UClassNotaFiscalRecebida.AbrirQueryLookups;
        CarregarDadosFornecedor;
      finally
        //FreeAndNil(FrmManNotaFiscalRecebidaImportarXML);
      end;
    end;

    AjustarControlesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TFrmManNotaFiscalRecebida.gridItensDBTableView1NFI_CESTCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if (DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_CEST.AsString <> DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEMPRDT_CEST.AsString) then
    ACanvas.Canvas.Font.Color := $000000B9;
end;

procedure TFrmManNotaFiscalRecebida.pgcDestinatarioEnter(Sender: TObject);
begin
  inherited;
  if (pgcDestinatario.ActivePage = tsCliente) and dbcbbNF_CLIENTE.Enabled then
    dbcbbNF_CLIENTE.SetFocus
  else
  if (pgcDestinatario.ActivePage = tsFornecedor) and dbcbbNF_FORNECEDOR.Enabled then
    dbcbbNF_FORNECEDOR.SetFocus;

end;

procedure TFrmManNotaFiscalRecebida.pgcManutencaoChange(Sender: TObject);
begin
  inherited;
  if (pgcManutencao.ActivePage.Name = 'tsAuditoria') then
  begin
    // Abrir Query Auditoria
    UClassAuditoria.AbrirQueryAuditoriaRegistro('TB_NOTA_FISCAL', DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_ID.AsString, DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida);
  end;
  if (pgcManutencao.ActivePage.Name = 'tsItens') then
  begin
    // Abrir Query Auditoria
    AjustarControlesTela('ITENS');
  end
  else
  if (pgcManutencao.ActivePage.Name = 'XML') then
  begin
    if (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_NFENFE_XML.AsString = EmptyStr) and (FileExists(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_XML.AsString)) then
    begin
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_NFE.Edit;
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_NFENFE_XML.LoadFromFile(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_XML.AsString);
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_NFE.Post;
    end;
    if (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_NFENFE_XML.AsString <> EmptyStr) then
      UClassNotaFiscalRecebida.LoadXML(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_NFENFE_XML.AsString, wbXML);
  end;
  btnLancarItens.Visible := (pgcManutencao.ActivePage = tsDadosPrincipais) and ((Acao = 'I') or (Acao = 'A'));
  btnAtualizaDados.Visible := (pgcManutencao.ActivePage.Name = 'tsItens') and ((Acao = 'I') or (Acao = 'A'));
end;

procedure TFrmManNotaFiscalRecebida.btnAlterarContaCreditoClick(Sender: TObject);
var
  vAberturaPlanoContas: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (not (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_CONTA_CREDITO.AsInteger > 0))then
      Exit;
    vAberturaPlanoContas.pInteger01 := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_CONTA_CREDITO.AsInteger;
    try
      FrmManPlanoContas := TFrmManPlanoContas.Create(Self, 'A', vAberturaPlanoContas);
      FrmManPlanoContas.ShowModal;
    finally
      FrmManPlanoContas.Release;
    end;
  finally
    if (dbedtNF_CONTA_CREDITO.Enabled) then
      dbedtNF_CONTA_CREDITO.SetFocus;
  end;
end;

procedure TFrmManNotaFiscalRecebida.btnIncluirContaCreditoClick(Sender: TObject);
var
  vAberturaLigacao: TParametro;
begin
  inherited;
  vAberturaLigacao.pInteger01 := 0;
  try
    FrmManPlanoContas := TFrmManPlanoContas.Create(Self, 'I', vAberturaLigacao);
    FrmManPlanoContas.ShowModal;
  finally
    FrmManPlanoContas.Release;
  end;
end;

function TFrmManNotaFiscalRecebida.ValidarCampos(var mensagem: string; pSituacao: string): Boolean;
begin
  if (pSituacao = 'ITENS') then
  begin
    if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'NÚMERO NOTA', DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_NUMERO.AsString)) then
    begin
      pgcManutencao.ActivePage := tsDadosPrincipais;
      dbedtNF_NUMERO.SetFocus;
      Result := False;
      Exit;
    end;
    if (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_MODELO.AsString = '55') and (Length(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_NFENFE_CHAVE_ACESSO.AsString) <> 44) then
    begin
      mensagem := 'Nota Fiscal MODELO: 55 deve possuir CHAVE DE ACESSO de 44 caracteres  - VERIFIQUE';
      pgcManutencao.ActivePage := tsDadosPrincipais;
      dbedtNFE_CHAVE_ACESSO.SetFocus;
      Result := False;
      Exit;
    end;
    if (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_MODELO.AsString = '55') and
       (UClassNotaFiscalRecebida.VerificarExistenciaChaveAcesso(mensagem, DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_ID.AsInteger, DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_NFENFE_CHAVE_ACESSO.AsString)) then
    begin
      pgcManutencao.ActivePage := tsDadosPrincipais;
      dbedtNFE_CHAVE_ACESSO.SetFocus;
      Result := False;
      Exit;
    end;
    if (vNaturezaOperacao.NopDestinatarioRemetente = 'C') then
    begin
      if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CLIENTE', DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsString)) then
      begin
        pgcManutencao.ActivePage := tsDadosPrincipais;
        dbcbbNF_CLIENTE.SetFocus;
        Result := False;
        Exit;
      end;
    end;
    if (vNaturezaOperacao.NopDestinatarioRemetente = 'F') then
    begin
      if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'FORNECEDOR', DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_FORNECEDOR.AsString)) then
      begin
        pgcManutencao.ActivePage := tsDadosPrincipais;
        dbcbbNF_FORNECEDOR.SetFocus;
        Result := False;
        Exit;
      end;
      if (edtFor_Cidade.Text = EmptyStr) then
      begin
        mensagem := 'CIDADE do FORNECEDOR inválida.';
        pgcManutencao.ActivePage := tsDadosPrincipais;
        Result := False;
        Exit;
      end;
      if (edtFor_UF.Text = EmptyStr) then
      begin
        mensagem := 'UF do FORNECEDOR inválida.';
        pgcManutencao.ActivePage := tsDadosPrincipais;
        Result := False;
        Exit;
      end;
    end;
  end;
  if (pSituacao = 'GRAVAR') or (pSituacao = 'FINANCEIRO') then
  begin
    if (DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEM.RecordCount = 0) then
    begin
      mensagem := 'Não lançado nenhum Item na Nota Fiscal - VERIFIQUE';
      pgcManutencao.ActivePageIndex := tsItens.PageIndex;
      cxgrdItensNotaFiscal.SetFocus;
      Result := False;
      Exit;
    end;
    if (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '57') then
    begin
      if (dbedtFC_TOTAL_NOTA.Text <> edtValorConferencia.Text) then
      begin
        mensagem := 'Nota Fiscal não pode ser gravada. Total da Nota difere do VALOR DE CONFERÊNCIA - VERIFIQUE!';
        pgcManutencao.ActivePage := tsDadosPrincipais;
        edtValorConferencia.SetFocus;
        Result := False;
        Exit;
      end;
//      if (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsFloat <= 0) then
//      begin
//        mensagem := 'Nota Fiscal não pode ter valor menor ou igual a zero - VERIFIQUE';
//        pgcManutencao.ActivePage := tsDadosPrincipais;
//        Result := False;
//        Exit;
//      end;
    end;
    if (vNaturezaOperacao.NopGeraFinanceiro = 'S') and (DMNotaFiscalRecebida.fdqryLISTA_PAGAMENTO.RecordCount = 0) then
    begin
      if (MessageDlg('Não foi lançado financeiro da Nota Fiscal, tem certeza que deseja gravar?', mtConfirmation, mbYesNo, 0) = mrNo) then
      begin
        mensagem := 'Não gerado financeiro da Nota Fiscal - VERIFIQUE';
        AjustarControlesTela('FINANCEIRO');
        Result := False;
        Exit;
      end;
    end;
    if (vNaturezaOperacao.NopGeraFinanceiro = 'S') and (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsCurrency <> DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALFC_TOTAL_RECEBER.AsCurrency) then
    begin
      if (MessageDlg('Valor Total da Nota Fiscal diferente do Total à Pagar, tem certeza que deseja gravar?', mtConfirmation, mbYesNo, 0) = mrNo) then
      begin
        mensagem := 'Valor Total da Nota Fiscal diferente do Total à Pagar - VERIFIQUE';
        AjustarControlesTela('FINANCEIRO');
        Result := False;
        Exit;
      end;
    end;
  end;
  Result := True;
end;

end.
