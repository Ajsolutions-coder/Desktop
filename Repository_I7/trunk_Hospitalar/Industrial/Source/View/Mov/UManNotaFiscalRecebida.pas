unit UManNotaFiscalRecebida;

interface

uses
  Winapi.Windows, System.SysUtils, System.Variants, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxContainer, cxEdit, cxDBLookupComboBox,
  cxDBEdit, cxTextEdit, JvDBControls, JvDBCombobox,
  Vcl.Mask, JvBaseEdits, Data.DB, cxGridLevel, cxGridCustomTableView, cxGridDBTableView,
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
  Vcl.OleCtrls, SHDocVw, UDMNaturezaOperacao, UManMovimentoConta, Vcl.Menus,
  cxButtons, UClassConhecimentoTranspPessoa, UManRecepcaoCompraItem,
  UClassRecepcaoCompra, UClassEtiqueta;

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
    pgcDestinatario: TPageControl;
    tsCliente: TTabSheet;
    tsFornecedor: TTabSheet;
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
    grpTotalizadores: TGroupBox;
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
    tsItens: TTabSheet;
    pnlItens: TPanel;
    cxgrdItensNotaFiscal: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridDBTableView1NFI_SEQUENCIA: TcxGridDBColumn;
    cxGridDBTableView1NFI_DESCRICAO: TcxGridDBColumn;
    cxGridDBTableView1NFI_UNIDADE: TcxGridDBColumn;
    cxGridDBTableView1NFI_QUANTIDADE: TcxGridDBColumn;
    cxGridDBTableView1NFI_VALOR_UNITARIO: TcxGridDBColumn;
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
    tsFinanceiro: TTabSheet;
    lblVlrConferencia: TLabel;
    dbedtNF_NUMERO: TJvDBCalcEdit;
    cxGridDBTableView1NFIV_CHASSI: TcxGridDBColumn;
    cxGridDBTableView1NFIV_NUMERO_MOTOR: TcxGridDBColumn;
    Label48: TLabel;
    btnImportarXml: TBitBtn;
    lbl1: TLabel;
    tsAuditoria: TTabSheet;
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
    ilFinanceiro: TImageList;
    dbcbbNF_MODELO: TJvDBComboBox;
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
    tsCusto: TTabSheet;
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
    dbedt2: TcxDBTextEdit;
    dbedt3: TcxDBTextEdit;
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
    btnDesmarcar: TBitBtn;
    btnMarcar: TBitBtn;
    cxgrdbclmnPRDC_SELECIONADO: TcxGridDBColumn;
    btnLancarCustos: TBitBtn;
    cxgrdbclmncxgrdbtblvw2PRDC_LUCRO_NOVO: TcxGridDBColumn;
    dbedtNF_CUSTO_ADICIONAL: TJvDBCalcEdit;
    cxgrdbclmnGridDBTableView1NFI_ICMS_ST_BC: TcxGridDBColumn;
    cxgrdbclmnGridDBTableView1NFI_ICMS_ST_VALOR: TcxGridDBColumn;
    cxgrdbclmnGridDBTableView1NFI_ICMS_ST_ALIQ: TcxGridDBColumn;
    cxgrdbclmnGridDBTableView1NFI_QTDE_ESTOQUE: TcxGridDBColumn;
    cxgrdbtblvw2PRD_STATUS: TcxGridDBColumn;
    btnLigacao: TBitBtn;
    cxStyle1: TcxStyle;
    btnPedidoCompra: TBitBtn;
    cxgrdbtblvw2PRDC_PRECO_CUSTO_TOTAL: TcxGridDBColumn;
    btnRefazerCustos: TBitBtn;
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
    btnLancarItens: TBitBtn;
    tsXML: TTabSheet;
    wbXML: TWebBrowser;
    pnlFinanceiro: TPanel;
    grpPagamentos: TGroupBox;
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
    lbl8: TLabel;
    btnLancarCustos2: TBitBtn;
    btnIncluirPag: TBitBtn;
    btnAlterarPag: TBitBtn;
    btnExcluirPag: TBitBtn;
    btnVisualizarPag: TBitBtn;
    dbedtFC_TOTAL_RECEBER: TcxDBCurrencyEdit;
    tsPlanoContas: TTabSheet;
    pnlPlanoContas: TPanel;
    cxgrdCadastro: TcxGrid;
    cxgrdCadastroDBTableView1: TcxGridDBTableView;
    cxgrdCadastroDBTableView1MOV_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_DT_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_VALOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_CONTA_DEBITO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PLC_CODIGO_DB: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PLC_DESCRICAO_DB: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_CONTA_CREDITO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PLC_CODIGO_CR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PLC_DESCRICAO_CR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_HISTORICO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_DT_COMPENSADO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_DT_AGENDADO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_USUARIO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_ORIGEM: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_ID_ORIGEM: TcxGridDBColumn;
    cxgrdCadastroLevel1: TcxGridLevel;
    Panel1: TPanel;
    btnIncluirMovConta: TBitBtn;
    btnAlterarMovConta: TBitBtn;
    btnExcluirMovConta: TBitBtn;
    btnVisualizarMovConta: TBitBtn;
    dbedtNF_VALOR_CONFERENCIA: TJvDBCalcEdit;
    Label13: TLabel;
    dbedtNF_VALOR_FRETE_EXTERNO: TJvDBCalcEdit;
    Label17: TLabel;
    dbedtNF_VALOR_ICMS_FRETE: TJvDBCalcEdit;
    cxgrdbtblvw2PRDC_CUSTO_PRATELEIRA: TcxGridDBColumn;
    dbchkNF_GERAR_MOV_PLANO: TcxDBCheckBox;
    cxGridDBTableView1NFI_CODIGO: TcxGridDBColumn;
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
    tsRemetente: TTabSheet;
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
    tsDestinatario: TTabSheet;
    tsExpedidor: TTabSheet;
    tsRecebedor: TTabSheet;
    Label102: TLabel;
    SpeedButton3: TSpeedButton;
    SpeedButton4: TSpeedButton;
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
    SpeedButton1: TSpeedButton;
    SpeedButton2: TSpeedButton;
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
    SpeedButton5: TSpeedButton;
    SpeedButton6: TSpeedButton;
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
    SpeedButton7: TSpeedButton;
    SpeedButton8: TSpeedButton;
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
    tsRecepcaoCompra: TTabSheet;
    Panel5: TPanel;
    pnlRecepItens: TPanel;
    btnIncluirRecepcaoItem: TBitBtn;
    btnAlterarRecepcaoItem: TBitBtn;
    btnExcluirRecepcaoItem: TBitBtn;
    btnVisualizarRecepcaoItem: TBitBtn;
    Panel7: TPanel;
    cxgrdRecepcaoItens: TcxGrid;
    cxgrdbtblvwRecepcaoItens: TcxGridDBTableView;
    cxgrdbtblvwRecepcaoItensRCOI_SEQUENCIA: TcxGridDBColumn;
    cxgrdbtblvwRecepcaoItensRCOI_PRODUTO: TcxGridDBColumn;
    cxgrdbtblvwRecepcaoItensRCOI_DESCRICAO: TcxGridDBColumn;
    cxgrdbtblvwRecepcaoItensRCOI_UNIDADE: TcxGridDBColumn;
    cxgrdbtblvwRecepcaoItensRCOI_QUANTIDADE: TcxGridDBColumn;
    cxgrdbtblvwRecepcaoItensRCOI_VALOR_UNITARIO: TcxGridDBColumn;
    cxgrdbtblvwRecepcaoItensRCOI_SUB_TOTAL: TcxGridDBColumn;
    cxgrdbtblvwRecepcaoItensRCOI_VALOR_IPI: TcxGridDBColumn;
    cxgrdbtblvwRecepcaoItensRCOI_VALOR_ST: TcxGridDBColumn;
    cxgrdbtblvwRecepcaoItensRCOI_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdbtblvwRecepcaoItensRCOI_PEDIDO_COMPRA: TcxGridDBColumn;
    cxgrdbtblvwRecepcaoItensRCOI_SEQ_PEDIDO: TcxGridDBColumn;
    cxgrdbtblvwRecepcaoItensPDCI_QUANTIDADE: TcxGridDBColumn;
    cxgrdbtblvwRecepcaoItensPDCI_QTDE_RECEBIDA: TcxGridDBColumn;
    cxgrdbtblvwRecepcaoItensRCOI_TIPO_PRODUTO: TcxGridDBColumn;
    cxgrdbtblvwRecepcaoItensRCOI_CAIXA_MASTER: TcxGridDBColumn;
    cxgrdbtblvwRecepcaoItensRCOI_FATOR_CONVERSAO: TcxGridDBColumn;
    cxgrdbtblvwRecepcaoItensRCOI_QTDE_CONVERSAO: TcxGridDBColumn;
    cxgrdbtblvwRecepcaoItensPDCI_VALOR_UNITARIO: TcxGridDBColumn;
    cxGridLevel3: TcxGridLevel;
    btnReceber: TBitBtn;
    cxDBTextEdit1: TcxDBTextEdit;
    cxDBTextEdit2: TcxDBTextEdit;
    cxgrdbtblvwRecepcaoItensRCOI_RECEPCAO_COMPRA: TcxGridDBColumn;
    CEtiquetaLote: TTabSheet;
    pnl4: TPanel;
    cxGrid2: TcxGrid;
    cxGridDBTableView2: TcxGridDBTableView;
    cxGridLevel4: TcxGridLevel;
    pnl5: TPanel;
    pnl6: TPanel;
    cxDBTextEdit3: TcxDBTextEdit;
    cxDBTextEdit4: TcxDBTextEdit;
    btn6: TBitBtn;
    btn7: TBitBtn;
    btnEtqSimples: TBitBtn;
    cxgrdbclmnGridDBTableView2RCOI_RECEPCAO_COMPRA: TcxGridDBColumn;
    cxgrdbclmnGridDBTableView2RCOI_SEQUENCIA: TcxGridDBColumn;
    cxgrdbclmnGridDBTableView2RCOI_PRODUTO: TcxGridDBColumn;
    cxgrdbclmnGridDBTableView2RCOI_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnGridDBTableView2RCOI_QUANTIDADE: TcxGridDBColumn;
    cxgrdbclmnGridDBTableView2RCOI_LOTE: TcxGridDBColumn;
    cxgrdbclmnGridDBTableView2RCOI_SELECIONADO: TcxGridDBColumn;
    cxgrdbclmnGridDBTableView2RCOI_IMPRESSAO: TcxGridDBColumn;
    btnConfiguracao: TBitBtn;
    ilStatusImpressao: TImageList;
    lbl9: TLabel;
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
    procedure btnMarcarClick(Sender: TObject);
    procedure btnDesmarcarClick(Sender: TObject);
    procedure btnVisualizarCustoClick(Sender: TObject);
    procedure btnAlterarPagClick(Sender: TObject);
    procedure cxgrdbclmnPRDC_SELECIONADOPropertiesChange(Sender: TObject);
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
    procedure btnVisualizarMovContaClick(Sender: TObject);
    procedure btnIncluirMovContaClick(Sender: TObject);
    procedure btnAlterarMovContaClick(Sender: TObject);
    procedure btnExcluirMovContaClick(Sender: TObject);
    procedure dbedtNF_VALOR_FRETE_EXTERNOExit(Sender: TObject);
    procedure dbedtNF_VALOR_ICMS_FRETEExit(Sender: TObject);
    procedure dbcbbNF_MODELOExit(Sender: TObject);
    procedure dbedtNF_REMETENTEExit(Sender: TObject);
    procedure dbedtNF_DESTINATARIOExit(Sender: TObject);
    procedure dbedtNF_EXPEDIDORExit(Sender: TObject);
    procedure dbedtNF_RECEBEDORExit(Sender: TObject);
    procedure btnReceberClick(Sender: TObject);
    procedure btnVisualizarRecepcaoItemClick(Sender: TObject);
    procedure btnIncluirRecepcaoItemClick(Sender: TObject);
    procedure btnAlterarRecepcaoItemClick(Sender: TObject);
    procedure btnExcluirRecepcaoItemClick(Sender: TObject);
    procedure btn7Click(Sender: TObject);
    procedure btn6Click(Sender: TObject);
    procedure btnEtqSimplesClick(Sender: TObject);
    procedure btnReimprimirClick(Sender: TObject);
    procedure btnConfiguracaoClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencaoItem();
    procedure AbrirRecepcaoItem(pAcao: string);
    procedure AbrirFormularioManutencaoPagamento();
    procedure AbrirFormularioManutencaoMovPlanoContas(pAcao: string);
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
  UManPlanoContas, UConfEtiquetaMateriaPrima;

var
  vNaturezaOperacao: TNaturezaOperacao;
  vAberturaMovConta: TParametro;
  vFormaPagto: TFormaPagto;
  vAcaoItem, vAcaoPag, vAcaoCusto: string;
  vHint: THintWindow;

{ TFrmManNotaFiscalRecebida }

procedure TFrmManNotaFiscalRecebida.AbrirFormularioManutencaoPagamento;
var
  ParametroPagamento: TParametro;
begin
  if (DMNotaFiscalRecebida.fdqryLISTA_PAGAMENTO.RecordCount = 0) and (vAcaoPag <> 'I') then
    Exit;
  try
    ParametroPagamento.pInteger01 := DMNotaFiscalRecebida.fdqryLISTA_PAGAMENTOPAG_ID.AsInteger;
    ParametroPagamento.pInteger02 := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_FORNECEDOR.AsInteger;
    ParametroPagamento.pString01 := 'NF.REC';
    ParametroPagamento.pInteger03 := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
    ParametroPagamento.pData01 := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_DATA_SAIDA.AsDateTime;

    if (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_CONTA_DEBITO.AsInteger > 0) then
      ParametroPagamento.pInteger04 := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_CONTA_DEBITO.AsInteger
    else
      ParametroPagamento.pInteger04 :=0;

    if (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_CONTA_CREDITO.AsInteger > 0) then
      ParametroPagamento.pInteger05 := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_CONTA_CREDITO.AsInteger
    else
      ParametroPagamento.pInteger05 := 0;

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

procedure TFrmManNotaFiscalRecebida.AbrirRecepcaoItem(pAcao: string);
var
  vAberturaItem: TParametro;
begin
  if (DMNotaFiscalRecebida.fdqryLISTA_RECEPCAO_COMPRA_ITEM.RecordCount = 0) and (pAcao <> 'I') then
    Exit;
  vAberturaItem.pInteger01 := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_RECEPCAO_COMPRA.AsInteger;
  vAberturaItem.pInteger02 := DMNotaFiscalRecebida.fdqryLISTA_RECEPCAO_COMPRA_ITEMRCOI_SEQUENCIA.AsInteger;
  UClassRecepcaoCompra.IniciarCadastro('A', vAberturaItem);
  try
    FrmManRecepcaoCompraItem := TFrmManRecepcaoCompraItem.Create(Self, pAcao, vAberturaItem);
    FrmManRecepcaoCompraItem.ShowModal;
  finally
    FrmManRecepcaoCompraItem.Release;
    UClassRecepcaoCompra.FinalizarCadastro('CON', 'A');
    UClassNotaFiscalRecebida.AbrirQueryLookups();
    DMNotaFiscalRecebida.fdqryLISTA_RECEPCAO_COMPRA_ITEM.Refresh;
    if (pAcao = 'I') then
      DMNotaFiscalRecebida.fdqryLISTA_RECEPCAO_COMPRA_ITEM.Last;
  end;
  cxgrdRecepcaoItens.SetFocus;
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

procedure TFrmManNotaFiscalRecebida.AbrirFormularioManutencaoMovPlanoContas(
  pAcao: string);
begin
  try
    vAberturaMovConta.pInteger01 := DMNotaFiscalRecebida.fdqryLISTA_MOVIMENTO_CONTAMOV_ID.AsInteger;
    vAberturaMovConta.pString01 := 'NF.REC';
    vAberturaMovConta.pString02 := 'MOVIMENTO REF NF.REC: ' + DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_ID.AsString + ' NR: ' + DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_NUMERO.AsString;
    vAberturaMovConta.pInteger02 := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
    vAberturaMovConta.pInteger03 := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_CONTA_DEBITO.AsInteger;
    vAberturaMovConta.pInteger04 := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_CONTA_CREDITO.AsInteger;
    FrmManMovimentoConta := TFrmManMovimentoConta.Create(Self, pAcao, vAberturaMovConta);
    if (FrmManMovimentoConta.ShowModal = mrOk) then
    begin
      if (pAcao = 'I') or (pAcao = 'A') or (pAcao = 'E') then
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_GERAR_MOV_PLANO.AsString := 'N';
    end;
  finally
    FrmManMovimentoConta.Release;
  end;
  DMNotaFiscalRecebida.fdqryLISTA_MOVIMENTO_CONTA.Refresh;
  UClassNotaFiscalRecebida.CalcularValorNotaFiscal(Acao);
end;

procedure TFrmManNotaFiscalRecebida.AjustarControlesTela(pSituacao: String);
var
  vPodeAlterarItens: Boolean;
begin
  pnlDados.Enabled := True;
  // Dados Principais
  pnlDadosPrincipais.Enabled := ((Acao = 'I') or (Acao = 'A'));
  dbedtNF_DATA_SAIDA.Enabled := ((Acao = 'I') or (Acao = 'A'));
  dbtmrNF_HORA_SAIDA.Enabled := ((Acao = 'I') or (Acao = 'A'));
  dbedtNF_NATUREZA_OPERACAO.Enabled := False;
//  // Se estiver alteranda só pode alterar data se puder alterar itens
//  if (Acao = 'A') then
//    dbedtNF_DT_EMISSAO.Enabled := UClassNotaFiscalRecebida.VerificarAcertoEstoque(mensagem,DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_ID.AsInteger);

  // Itens
  btnIncluirItem.Enabled := ((Acao = 'I') or (Acao = 'A'));
  btnAlterarItem.Enabled := ((Acao = 'I') or (Acao = 'A'));
  btnExcluirItem.Enabled := ((Acao = 'I') or (Acao = 'A'));

  // Financeiro
//  dbedtNF_FORMA_PAGTO.Enabled := ((Acao = 'I') or (Acao = 'A'));
//  dbedtNF_VALOR_RECEBIDO_DINHEIRO.Enabled := ((Acao = 'I') or (Acao = 'A'));
// // dbedtNF_VALOR_RECEBIDO_CARTAO.Enabled := ((Acao = 'I') or (Acao = 'A'));
//  btnLimparFinanceiro.Enabled := ((Acao = 'I') or (Acao = 'A'));
//  btnFaturar.Enabled := ((Acao = 'I') or (Acao = 'A'));

  btnIncluirPag.Enabled := ((Acao = 'I') or (Acao = 'A'));
  btnAlterarPag.Enabled := ((Acao = 'I') or (Acao = 'A'));
  btnExcluirPag.Enabled := ((Acao = 'I') or (Acao = 'A'));

  btnIncluirRecepcaoItem.Enabled := ((Acao = 'I') or (Acao = 'A'));
  btnAlterarRecepcaoItem.Enabled := ((Acao = 'I') or (Acao = 'A'));
  btnExcluirRecepcaoItem.Enabled := ((Acao = 'I') or (Acao = 'A'));

  // Custos
  btnAlterarCusto.Enabled := ((Acao = 'I') or (Acao = 'A'));
  btnAtualizarCustos.Enabled := ((Acao = 'I') or (Acao = 'A'));
  btnLigacao.Enabled := ((Acao = 'I') or (Acao = 'A'));

  // Habilitar aba de auditoria se Usuário tiver acesso ao formulário de Movimentação de Auditoria
  tsAuditoria.TabVisible := TGlobal.GetInstance.HabilitarFuncoesForm('act_Mov_Auditoria').pNomeAcao <> EmptyStr;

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
    pgcDestinatario.ActivePage := tsCliente;
    CarregarDadosNatOp;
    CarregarDadosCliente;
    CarregarDadosFornecedor;
    CarregarDadosContaDebito;
    CarregarDadosContaCredito;
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbcbbNF_MODELO.Enabled := True;
    dbedtNF_SERIE.Enabled  := False;
    dbedtNF_NUMERO.Enabled := False;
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
    btnLancarItens.Enabled := (Acao <> 'I');
    tsItens.TabVisible := (Acao <> 'I') and (Acao <> 'A');
    tsFinanceiro.TabVisible := (Acao <> 'I') and (Acao <> 'A') and (vNaturezaOperacao.NopGeraFinanceiro = 'S');
    tsPlanoContas.TabVisible := (Acao <> 'I') and (Acao <> 'A');
    btnLancarFinanceiro.Visible := (Acao <> 'I') and (vNaturezaOperacao.NopGeraFinanceiro = 'S');
    tsItens.TabVisible := (Acao <> 'I') and (Acao <> 'A');
    btnImportarXml.Visible := False;

    if (Acao = 'I') then
      dbedtNF_NATUREZA_OPERACAO.SetFocus
    else
    if (Acao = 'A') then
      dbedtNF_DATA_SAIDA.SetFocus
    else
    if (Acao = 'NFE') then
      AjustarControlesTela('NFE');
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
    dbedtNF_NATUREZA_OPERACAO.Enabled := False;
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

    dbcbbNF_MODELO.SetFocus;
  end
  else
  if (pSituacao = 'ITENS') then
  begin
    tsItens.TabVisible := True;
    tsPlanoContas.TabVisible := True;
    // Só pode alterar Itens se Chassis não foram vendidos e não houve acerto de estoque para os produtos da nota com data maior que a da emissao dessa nota
//    vPodeAlterarItens := UClassNotaFiscalRecebida.VerificarChassisDisponiveis(mensagem,DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_ID.AsInteger)
//                      and UClassNotaFiscalRecebida.VerificarAcertoEstoque(mensagem,DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_ID.AsInteger);
    vPodeAlterarItens := True;
    pgcManutencao.ActivePage := tsItens;
    btnIncluirItem.Enabled := ((Acao = 'I') or (Acao = 'A')) and vPodeAlterarItens;
    btnAlterarItem.Enabled := ((Acao = 'I') or (Acao = 'A'));
    btnExcluirItem.Enabled := ((Acao = 'I') or (Acao = 'A')) and vPodeAlterarItens;
    cxgrdItensNotaFiscal.SetFocus;
    btnCancelar.Visible := (Acao <> 'A');
    btnImportarXml.Visible := False;

    btnLancarFinanceiro.Visible := (vNaturezaOperacao.NopGeraFinanceiro = 'S');
    btnLancarCustos.Visible := ((Acao = 'I') or (Acao = 'A'));
    tsFinanceiro.Visible := (vNaturezaOperacao.NopGeraFinanceiro = 'S');
  end
  else
  if (pSituacao = 'FINANCEIRO') then
  begin
    pgcManutencao.ActivePage := tsFinanceiro;
    tsFinanceiro.TabVisible  := True;

    pnlDadosPrincipais.Enabled := False;
   // btnLancarItens.Enabled := False;
    btnIncluirItem.Enabled := False;
    btnAlterarItem.Enabled := False;
    btnExcluirItem.Enabled := False;
    cxgrdPagamentos.SetFocus;
  end
  else
  if (pSituacao = 'CUSTOS') then
  begin
    pgcManutencao.ActivePage := tsCusto;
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
  end
end;

procedure TFrmManNotaFiscalRecebida.btnPedidoCompraClick(Sender: TObject);
var
  vAcaoPedidoCompra: string;
begin
  inherited;
  //Qual ação devo fazer
  if not(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_PEDIDO_COMPRA.AsInteger > 0) then
  begin
    vAcaoPedidoCompra := 'N';
    UClassNotaFiscalRecebida.IncluirPedidoCompra;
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

procedure TFrmManNotaFiscalRecebida.btn6Click(Sender: TObject);
begin
  inherited;
  try
    UClassNOtaFiscalRecebida.AlterarSelecaoEtiquetas('N');

  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalRecebida.btn7Click(Sender: TObject);
begin
  inherited;
  try
    UClassNOtaFiscalRecebida.AlterarSelecaoEtiquetas('S');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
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

procedure TFrmManNotaFiscalRecebida.btnAlterarMovContaClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencaoMovPlanoContas('A');
end;

procedure TFrmManNotaFiscalRecebida.btnAlterarPagClick(Sender: TObject);
begin
  inherited;
  vAcaoPag := 'A';
  AbrirFormularioManutencaoPagamento;
end;

procedure TFrmManNotaFiscalRecebida.btnAlterarRecepcaoItemClick(
  Sender: TObject);
begin
  inherited;
  AbrirRecepcaoItem('A');
end;

procedure TFrmManNotaFiscalRecebida.btnAtualizarCustosClick(Sender: TObject);
begin
  inherited;
  try
    UClassNotaFiscalRecebida.AtualizarCustoProdutos();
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

procedure TFrmManNotaFiscalRecebida.btnConfiguracaoClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TFrmConfEtiquetaMateriaPrima, FrmConfEtiquetaMateriaPrima);
  try
    FrmConfEtiquetaMateriaPrima.ShowModal;
  finally
    FreeAndNil(FrmConfEtiquetaMateriaPrima);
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
    UClassNotaFiscalRecebida.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalRecebida.btnDesmarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassNotaFiscalRecebida.MarcarDesmarcarCustos('N');
    DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTO.Refresh;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalRecebida.btnReceberClick(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Tem certeza que deseja incluir Recepção de Pedido de Compra?', mtConfirmation, mbYesNo, 0) = mrYes) then
    begin
      vHint := TGlobal.GetInstance.MensagemAviso('INCLUÍNDO RECEPÇÃO DE COMPRA...', 0);
      try
        UClassNotaFiscalRecebida.IncluirRecepcaoCompra();
        DMNotaFiscalRecebida.fdqryLISTA_RECEPCAO_COMPRA_ITEM.Refresh;
      finally
        UClassNotaFiscalRecebida.AbrirQueryLookups;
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

procedure TFrmManNotaFiscalRecebida.btnRefazerCustosClick(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Os custos serão incluídos novamente e as alterações descartadas.' + sLineBreak+ 'Deseja continuar?', mtConfirmation, mbYesNo, 0) = mrYes) then
    begin
      vHint := TGlobal.GetInstance.MensagemAviso('INCLUÍNDO CUSTOS...', 0);
      try
        UClassNotaFiscalRecebida.IncluirCustoProdutos();
        UClassNotaFiscalRecebida.CalcularCustoPrateleira();
        UClassNotaFiscalRecebida.CalcularCustoAdicional(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_CUSTO_ADICIONAL.AsCurrency);
        DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTO.Refresh;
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

procedure TFrmManNotaFiscalRecebida.btnReimprimirClick(Sender: TObject);
begin
end;
//  Vou deixar aqui o esquema do Botão de Reimpressão, pois, por enquanto não precisa, mas, quem sabe no futuro !!!
//procedure TFrmManNotaFiscalRecebida.btnReimprimirClick(Sender: TObject);
////  var
////  idEtiqueta  : Integer;
////  registro    : Integer;
////  vImpressora : string;
////  vGondola : TGondolaConf;
//begin
//  inherited;
//
//  vGondola := UClassEtiqueta.RetornarConfGondolaMateriaPrima();
//
//  if (vGondola.Modelo = 0) then
//    vImpressora := 'Zebra'
//  else
//    vImpressora := 'Argox';
//
//  if (DMNotaFiscalRecebida.fdqryIMP_ETQ_MAT_PRIMA.State in [dsEdit]) then
//    DMNotaFiscalRecebida.fdqryIMP_ETQ_MAT_PRIMA.Post;
//  try
// //   registro := DMEtiquetaItens.fdqryLISTA_RECEPCAO_PEDIDO.GetBookmark;
//    DMNotaFiscalRecebida.fdqryIMP_ETQ_MAT_PRIMA.DisableControls;
//    try
//      DMNotaFiscalRecebida.fdqryIMP_ETQ_MAT_PRIMA.First;
//      while not(DMNotaFiscalRecebida.fdqryIMP_ETQ_MAT_PRIMA.Eof) do
//      begin
//        if (DMNotaFiscalRecebida.fdqryIMP_ETQ_MAT_PRIMARCOI_SELECIONADO.AsString <> 'S') then
//        begin
//          DMNotaFiscalRecebida.fdqryIMP_ETQ_MAT_PRIMA.Next;
//          continue;
//        end;
//
//        //vHint := TGlobal.GetInstance.MensagemAviso('IMPRIMINDO ETIQUETA Nº ' + DMNotaFiscalRecebida.fdqryIMP_ETQ_MAT_PRIMAETQTI_ETIQUETA.AsString, 0);
//        try
//          UClassEtiqueta.ReimprimirEitquetaMateriaPrima(UClassEtiqueta.RetornarConfGondolaMateriaPrima(), vImpressora);
//        finally
//          //FreeAndNil(vHint);
//        end;
//        DMNotaFiscalRecebida.fdqryIMP_ETQ_MAT_PRIMA.Next;
//      end;
//
//    finally
//      DMNotaFiscalRecebida.fdqryIMP_ETQ_MAT_PRIMA.Refresh;
//      DMNotaFiscalRecebida.fdqryIMP_ETQ_MAT_PRIMA.EnableControls;
//    end;
//      MessageDlg('Etiquetas impressas com Sucesso!',  mtInformation, [mbOK], 0);
//  except
//    on E : Exception do
//    begin
//      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtInformation, [mbOK], 0);
//    end;
//  end;
//end;





procedure TFrmManNotaFiscalRecebida.btnLancarCustosClick(Sender: TObject);
begin
  inherited;
  try
    // Lançar os custos na tabela TB_PRODUTO_CUSTO
    UClassNotaFiscalRecebida.AbrirQueryListaCusto(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_ID.AsInteger);
    if not(DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTO.RecordCount > 0) then
    begin
      vHint := TGlobal.GetInstance.MensagemAviso('INCLUÍNDO CUSTOS...', 0);
      try
        UClassNotaFiscalRecebida.IncluirCustoProdutos();
        DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTO.Refresh;
      finally
        FreeAndNil(vHint);
      end;
    end;
    // Habilittar aba custos
    AjustarControlesTela('CUSTOS');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalRecebida.btnEtqSimplesClick(Sender: TObject);
var
  vEtiqueta   : string;
  vImpressora : string;
  vGondola : TGondolaConf;
begin
  inherited;
  vEtiqueta := EmptyStr;
  vGondola := UClassEtiqueta.RetornarConfGondolaMateriaPrima();

  if (vGondola.Modelo = 0) then
    vImpressora := 'Zebra'
  else
    vImpressora := 'Argox';

  try
    UClassEtiqueta.ImprimirEtiquetaMateriaPrima(vGondola, vImpressora, DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_RECEPCAO_COMPRA.AsInteger);
    MessageDlg('Etiquetas impressas com Sucesso!',  mtInformation, [mbOK], 0);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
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

procedure TFrmManNotaFiscalRecebida.btnExcluirMovContaClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencaoMovPlanoContas('E');
end;

procedure TFrmManNotaFiscalRecebida.btnExcluirPagClick(Sender: TObject);
begin
  inherited;
  vAcaoPag := 'E';
  AbrirFormularioManutencaoPagamento;
end;

procedure TFrmManNotaFiscalRecebida.btnExcluirRecepcaoItemClick(
  Sender: TObject);
begin
  inherited;
  AbrirRecepcaoItem('E');
end;

procedure TFrmManNotaFiscalRecebida.btnImportarXmlClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TFrmManNotaFiscalRecebidaImportarXML, FrmManNotaFiscalRecebidaImportarXML);
  try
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
    btnImportarXml.Visible := False;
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

procedure TFrmManNotaFiscalRecebida.btnIncluirMovContaClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencaoMovPlanoContas('I');
end;

procedure TFrmManNotaFiscalRecebida.btnIncluirPagClick(Sender: TObject);
begin
  inherited;
  vAcaoPag := 'I';
  AbrirFormularioManutencaoPagamento;
end;

procedure TFrmManNotaFiscalRecebida.btnIncluirRecepcaoItemClick(
  Sender: TObject);
begin
  inherited;
  AbrirRecepcaoItem('I');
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
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalRecebida.btnLancarItensClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem, 'ITENS')))   then
      raise Exception.Create(mensagem);

    if (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_VALOR_CONFERENCIA.AsCurrency <= 0) then
    begin
       MessageDlg('Antes de lançar os itens informe o VALOR DE CONFERÊNCIA', mtWarning, [mbOK], 0);
       dbedtNF_VALOR_CONFERENCIA.SetFocus;
       Exit;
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

procedure TFrmManNotaFiscalRecebida.btnMarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassNotaFiscalRecebida.MarcarDesmarcarCustos('S');
    DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTO.Refresh;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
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

procedure TFrmManNotaFiscalRecebida.btnVisualizarMovContaClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencaoMovPlanoContas('V');
end;

procedure TFrmManNotaFiscalRecebida.btnVisualizarPagClick(Sender: TObject);
begin
  inherited;
  vAcaoPag := 'V';
  AbrirFormularioManutencaoPagamento;
end;

procedure TFrmManNotaFiscalRecebida.btnVisualizarRecepcaoItemClick(
  Sender: TObject);
begin
  inherited;
  AbrirRecepcaoItem('V');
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
      if (vNaturezaOperacao.NopGeraFinanceiro = 'S') then
      begin
        if (vFornecedor.ForPlanoContas > 0) then
          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_CONTA_CREDITO.AsInteger := vFornecedor.ForPlanoContas
        else
        begin
          UClassPlanoContas.AbrirConfPlanoContas;
          try
            DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_CONTA_CREDITO.AsInteger := DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CONTA_PAGAR.AsInteger;
          finally
            UClassPlanoContas.FecharConfPlanoContas;
          end;
        end;
        CarregarDadosContaCredito();

        if (vFornecedor.ForPlanoContasDesp > 0) and not(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_CONTA_DEBITO.AsInteger > 0) then
        begin
          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_CONTA_DEBITO.AsInteger := vFornecedor.ForPlanoContasDesp;
          CarregarDadosContaDebito;
        end;
      end;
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
    if (vNaturezaOperacao.NopPlanoContas > 0) then
    begin
      if (vNaturezaOperacao.NopGeraFinanceiro = 'S') then
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_CONTA_DEBITO.AsInteger := vNaturezaOperacao.NopPlanoContas
      else
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_CONTA_CREDITO.AsInteger := vNaturezaOperacao.NopPlanoContas;
    end;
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

procedure TFrmManNotaFiscalRecebida.cxgrdbclmnPRDC_SELECIONADOPropertiesChange(
  Sender: TObject);
begin
  inherited;
  if (DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTOPRDC_SELECIONADO.AsString = 'S') and (DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTOPRD_LIGACAO.AsInteger > 0) then
  begin
    MessageDlg('Não é possível alterar valor de produto em Ligação', mtWarning, [mbOK], 0);
    DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTOPRDC_SELECIONADO.AsString := 'N';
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

procedure TFrmManNotaFiscalRecebida.dbcbbNF_MODELOExit(Sender: TObject);
begin
  inherited;
  AjustarControlesTela('MODELO');
end;

procedure TFrmManNotaFiscalRecebida.dbedtNFE_CHAVE_ACESSOExit(Sender: TObject);
begin
  inherited;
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

procedure TFrmManNotaFiscalRecebida.dbedtNF_DESTINATARIOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosDestinatario;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalRecebida.dbedtNF_EXPEDIDORExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosExpedidor;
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
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger := DMNaturezaOperacao.fdqryPESQUISA_NAT_OPNOP_ID.AsInteger;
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

procedure TFrmManNotaFiscalRecebida.dbedtNF_RECEBEDORExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosRecebedor;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalRecebida.dbedtNF_REMETENTEExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosRemetente;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalRecebida.dbedtNF_VALOR_FRETE_EXTERNOExit(
  Sender: TObject);
begin
  inherited;
  // Ratear Custo adicional para os produtos
  try
    vHint := TGlobal.GetInstance.MensagemAviso('CALCULANDO CUSTO PRATELEIRA...', 0);
    try
      UClassNotaFiscalRecebida.CalcularCustoPrateleira();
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

procedure TFrmManNotaFiscalRecebida.dbedtNF_VALOR_ICMS_FRETEExit(
  Sender: TObject);
begin
  inherited;
  try
    vHint := TGlobal.GetInstance.MensagemAviso('CALCULANDO CUSTO PRATELEIRA...', 0);
    try
      UClassNotaFiscalRecebida.CalcularCustoPrateleira();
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

procedure TFrmManNotaFiscalRecebida.dbedtNF_VALOR_RECEBIDO_DINHEIROExit(
  Sender: TObject);
begin
  inherited;
  UClassNotaFiscalRecebida.CalcularValorNotaFiscal(Acao);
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
    if (Key = VK_F9) and (btnLancarItens.Enabled) then
      btnLancarItens.Click;
    if (Key = VK_F1) and (btnImportarXml.Visible) then
      btnImportarXml.Click;
  end
  else
  if (pgcManutencao.ActivePage = tsItens) then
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
  if (pgcManutencao.ActivePage = tsRecepcaoCompra) then
  begin
    if (Key = VK_F2) and (btnIncluirRecepcaoItem.Enabled) then
      btnIncluirRecepcaoItem.Click
    else
    if (Key = VK_F3) and (btnAlterarRecepcaoItem.Enabled)then
      btnAlterarRecepcaoItem.Click
    else
    if (Key = VK_F4) and (btnVisualizarRecepcaoItem.Enabled) then
      btnVisualizarRecepcaoItem.Click
    else
    if (Key = VK_F10) and (btnExcluirRecepcaoItem.Enabled) then
      btnExcluirRecepcaoItem.Click
    else
    if (Key = VK_F7) and (btnReceber.Visible) then
      btnReceber.Click;
  end
  else
  if (pgcManutencao.ActivePage = tsFinanceiro) then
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
    if (Key = VK_F7) and (btnLancarCustos.Visible) then
    begin
      btnLancarCustos.SetFocus;
      btnLancarCustos.Click
    end;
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
  if (pgcManutencao.ActivePage = tsPlanoContas) then
  begin
    if (Key = VK_F2) and (btnIncluirMovConta.Enabled) then
      btnIncluirMovConta.Click
    else
    if (Key = VK_F3) and (btnAlterarMovConta.Enabled)then
      btnAlterarMovConta.Click
    else
    if (Key = VK_F4) and (btnVisualizarMovConta.Enabled) then
      btnVisualizarMovConta.Click
    else
    if (Key = VK_F10) and (btnExcluirMovConta.Enabled) then
      btnExcluirMovConta.Click;
  end
end;

procedure TFrmManNotaFiscalRecebida.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassNotaFiscalRecebida.IniciarCadastro(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
    AjustarControlesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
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
  if (pgcManutencao.ActivePage = tsAuditoria) then
  begin
    // Abrir Query Auditoria
    UClassAuditoria.AbrirQueryAuditoriaRegistro('TB_NOTA_FISCAL', DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_ID.AsString, DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida);
  end;
  if (pgcManutencao.ActivePage = tsItens) then
  begin
    // Abrir Query Auditoria
    AjustarControlesTela('ITENS');
  end
  else
  if (pgcManutencao.ActivePage = tsXML) then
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

  if (pgcManutencao.ActivePage = CEtiquetaLote) then
  begin
    UClassNotaFiscalRecebida.AbrirQueryImpressaoEtiqueta(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_RECEPCAO_COMPRA.AsInteger);
    AjustarControlesTela('IMPRIMIR_ETIQUETA');
  end;

  btnLancarItens.Visible := (pgcManutencao.ActivePage = tsDadosPrincipais) and ((Acao = 'I') or (Acao = 'A'));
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
      pgcManutencao.ActivePage := tsItens;
      cxgrdItensNotaFiscal.SetFocus;
      Result := False;
      Exit;
    end;
    if (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALFC_TOTAL_NOTA.AsCurrency <> DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_VALOR_CONFERENCIA.AsCurrency) then
    begin
      mensagem := 'Nota Fiscal não pode ser gravada. Total da Nota difere do VALOR DE CONFERÊNCIA - VERIFIQUE!';
      pgcManutencao.ActivePage := tsDadosPrincipais;
      dbedtNF_VALOR_CONFERENCIA.SetFocus;
      Result := False;
      Exit;
    end;
    if (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsFloat <= 0) then
    begin
      mensagem := 'Nota Fiscal não pode ter valor menor ou igual a zero - VERIFIQUE';
      pgcManutencao.ActivePage := tsDadosPrincipais;
      Result := False;
      Exit;
    end;
  end;

  if (pSituacao = 'GRAVAR') then
  begin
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
    if (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_GERAR_MOV_PLANO.AsString = 'N') and (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALFC_TOTAL_PLANO_CONTAS.AsCurrency > 0) and
       (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALFC_TOTAL_PLANO_CONTAS.AsCurrency <> DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsCurrency) then
    begin
      mensagem := 'Total de Plano de Contas lançado diferente do Total da Nota Fiscal - VERIFIQUE';
      pgcManutencao.ActivePage := tsPlanoContas;
      Result := False;
      Exit;
    end;
  end;
  Result := True;
end;

end.
