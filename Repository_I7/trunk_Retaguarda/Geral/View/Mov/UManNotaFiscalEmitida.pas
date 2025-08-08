unit UManNotaFiscalEmitida;

interface

uses
  Winapi.Windows, System.SysUtils, System.Variants, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls,
  cxContainer, cxEdit, cxTextEdit, JvDBControls,
  cxDBEdit, JvBaseEdits, JvDBCombobox, Vcl.Mask, cxDBLookupComboBox, cxMemo,
  Data.DB, cxGridLevel, cxGridCustomTableView, cxGridDBTableView,
  cxGrid, UManEmpresa, UDMFornecedor, UClassFornecedor,
  UDMTransportador, UManTransportador, UManFormaPagto, System.MaskUtils,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, cxDBData,
  cxImageComboBox, Vcl.ImgList, dxGDIPlusClasses, cxGridTableView,
  cxGridCustomView, cxSpinEdit, cxTimeEdit, JvToolEdit, cxCurrencyEdit,
  JvExStdCtrls, JvCombobox, cxMaskEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, JvExMask, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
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
  dxSkinscxPCPainter, System.ImageList, cxCheckBox, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, Vcl.OleCtrls, SHDocVw, UManBoletoEmitir,
  UManPedidoCompra, UManNotaFiscalEmitidaCusto, UClassPagamento, ACBrDFeUtil;

type
  TFrmManNotaFiscalEmitida = class(TFrmManPadrao)
    pnlTotais: TPanel;
    grpTotalizadores: TGroupBox;
    Label11: TLabel;
    dbedtFC_BC_ST: TcxDBCurrencyEdit;
    grpVolume: TGroupBox;
    Label23: TLabel;
    Label24: TLabel;
    dbedtNF_ESPECIE: TcxDBTextEdit;
    Label25: TLabel;
    dbedtNF_MARCA: TcxDBTextEdit;
    dbedtNF_VOLUME: TJvDBCalcEdit;
    Label26: TLabel;
    dbedtNF_NUMERACAO: TcxDBTextEdit;
    Label27: TLabel;
    dbedtNF_PESO_BRUTO: TJvDBCalcEdit;
    Label28: TLabel;
    dbedtNF_PESO_LIQUIDO: TJvDBCalcEdit;
    tsItens: TTabSheet;
    grpFrete: TGroupBox;
    Label4: TLabel;
    btnPesquisarTransportador: TSpeedButton;
    dbcbbNF_TRANSPORTADOR: TcxDBLookupComboBox;
    Label7: TLabel;
    dbedtNF_PLACA: TcxDBTextEdit;
    Label29: TLabel;
    pgcDestinatario: TPageControl;
    tsCliente: TTabSheet;
    tsFornecedor: TTabSheet;
    grpCliente: TGroupBox;
    Label22: TLabel;
    btnPesquisarCliente: TSpeedButton;
    dbcbbNF_CLIENTE: TcxDBLookupComboBox;
    grpFornecedor: TGroupBox;
    Label30: TLabel;
    btnPesquisarFornecedor: TSpeedButton;
    dbcbbNF_FORNECEDOR: TcxDBLookupComboBox;
    Label31: TLabel;
    edtCNPJCPF: TcxTextEdit;
    Label32: TLabel;
    edtIERG: TcxTextEdit;
    Label33: TLabel;
    edtNomeFantasiaApelido: TcxTextEdit;
    Label34: TLabel;
    edtEndereco: TcxTextEdit;
    Label35: TLabel;
    edtNumero: TcxTextEdit;
    Label37: TLabel;
    edtBairro: TcxTextEdit;
    Label38: TLabel;
    edtCidade: TcxTextEdit;
    Label39: TLabel;
    edtUF: TcxTextEdit;
    Label40: TLabel;
    edtCEP: TcxTextEdit;
    grpObservacao: TGroupBox;
    dbmmoNF_DADOS_ADICIONAIS: TcxDBMemo;
    Label36: TLabel;
    dbedtFC_VALOR_ST: TcxDBCurrencyEdit;
    Label42: TLabel;
    dbedtNF_VALOR_TOTAL: TcxDBCurrencyEdit;
    Label43: TLabel;
    dbedtFC_VALOR_IPI: TcxDBCurrencyEdit;
    Label44: TLabel;
    dbedtFC_TOTAL_PRODUTOS: TcxDBCurrencyEdit;
    Label45: TLabel;
    dbedtNF_VALOR_DESCONTO: TcxDBCurrencyEdit;
    Label46: TLabel;
    dbedtFC_TOTAL_ACREC: TcxDBCurrencyEdit;
    pnlItens: TPanel;
    cxgrdItensNotaFiscal: TcxGrid;
    cxgrdbtblvwItens: TcxGridDBTableView;
    cxGridLevel1: TcxGridLevel;
    pnlControlesItens: TPanel;
    btnIncluirItem: TBitBtn;
    btnAlterarItem: TBitBtn;
    btnExcluirItem: TBitBtn;
    btnVisualizarItem: TBitBtn;
    btnAlterarTransportador: TSpeedButton;
    btnIncluirTransportador: TSpeedButton;
    cxgrdbclmnItensNFI_SEQUENCIA: TcxGridDBColumn;
    cxgrdbclmnItensNFI_PRODUTO: TcxGridDBColumn;
    cxgrdbclmnItensNFI_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnItensNFI_QUANTIDADE: TcxGridDBColumn;
    cxgrdbclmnItensNFI_VALOR_UNITARIO: TcxGridDBColumn;
    cxgrdbclmnItensNFI_VALOR_DESCONTO: TcxGridDBColumn;
    cxgrdbclmnItensNFI_VALOR_DESPESAS: TcxGridDBColumn;
    cxgrdbclmnItensNFI_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdbclmnItensNFI_CFOP: TcxGridDBColumn;
    cxgrdbclmnItensNFI_NCM: TcxGridDBColumn;
    cxgrdbclmnItensNFI_UNIDADE: TcxGridDBColumn;
    cxgrdbclmnItensNFI_BC_ICMS: TcxGridDBColumn;
    cxgrdbclmnItensNFI_VALOR_ICMS: TcxGridDBColumn;
    cxgrdbclmnItensNFI_ALIQ_ICMS: TcxGridDBColumn;
    cxgrdbclmnItensNFI_VALOR_IPI: TcxGridDBColumn;
    cxgrdbclmnItensNFI_ALIQ_IPI: TcxGridDBColumn;
    cxgrdbclmnItensPRD_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnItensPRD_COD_BARRAS: TcxGridDBColumn;
    tsNFE: TTabSheet;
    tsFinanceiro: TTabSheet;
    pnlNFe: TPanel;
    pnlNFeCabecalho: TPanel;
    pgcNFe: TPageControl;
    tsEmissaoNFe: TTabSheet;
    pnlEmissaoNFe: TPanel;
    pnlControlesEmissaoNFe: TPanel;
    btnGerar: TBitBtn;
    btnValidar: TBitBtn;
    btnAssinar: TBitBtn;
    btnTransmitir: TBitBtn;
    btnImprimir: TBitBtn;
    tsConsultarNFe: TTabSheet;
    tsCancelarNFe: TTabSheet;
    pnlDadosNFe: TPanel;
    lbl1: TLabel;
    grpStatus: TGroupBox;
    btnStatus: TBitBtn;
    Label47: TLabel;
    Label49: TLabel;
    Label54: TLabel;
    Label55: TLabel;
    Label56: TLabel;
    Label57: TLabel;
    dbcbbNF_STATUS_NFE: TJvDBComboBox;
    btnLancarItens: TBitBtn;
    grpCabecalho: TGroupBox;
    Label6: TLabel;
    Label21: TLabel;
    Label3: TLabel;
    Label12: TLabel;
    Label19: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    dbedtNF_DT_EMISSAO: TJvDBDateEdit;
    dbcbbNF_STATUS: TJvDBComboBox;
    dbedtNF_NATUREZA_OPERACAO: TJvDBComboEdit;
    edtDescricaoNatOp: TcxTextEdit;
    dbcbbNF_ENTRADA_SAIDA: TJvDBComboBox;
    dbedtNF_NUMERO: TJvDBComboEdit;
    edtCFOP: TcxTextEdit;
    dbedtNF_SERIE: TcxDBTextEdit;
    grpSaida: TGroupBox;
    Label18: TLabel;
    Label20: TLabel;
    dbedtNF_DATA_SAIDA: TJvDBDateEdit;
    dbtmrNF_HORA_SAIDA: TcxDBTimeEdit;
    Label1: TLabel;
    Label60: TLabel;
    dbedtFC_BC_ICMS: TcxDBCurrencyEdit;
    dbedtFC_VALOR_ICMS: TcxDBCurrencyEdit;
    btnLancarFinanceiro: TBitBtn;
    ilFinanceiro: TImageList;
    dbedtNFE_USUARIO: TcxDBTextEdit;
    dbedtNFE_COD_RETORNO: TcxDBTextEdit;
    dbedtNFE_MSG_RETORNO: TcxDBTextEdit;
    btnEnviarEmail: TBitBtn;
    lblStatus: TLabel;
    Label48: TLabel;
    dbedtNFE_CHAVE_ACESSO: TcxDBTextEdit;
    Label67: TLabel;
    Label71: TLabel;
    Label72: TLabel;
    dbedtNF_MODELO_NFE: TcxDBTextEdit;
    dbedtNF_SERIE_NFE: TcxDBTextEdit;
    dbedtNF_NUMERO_NFE: TcxDBTextEdit;
    Label52: TLabel;
    dbedtNFE_PROTOCOLO_AUT: TcxDBTextEdit;
    pnlConsultarNFe: TPanel;
    pnlCancelarNFe: TPanel;
    grpDadosConsulta: TGroupBox;
    mmoConsultaSituacaoSefaz: TcxMemo;
    grpMoticoCancelamento: TGroupBox;
    Label73: TLabel;
    Label74: TLabel;
    lblAvisoMotivo: TLabel;
    Label75: TLabel;
    dbedtNFE_PROTOCOLO_CANC: TcxDBTextEdit;
    Label76: TLabel;
    dbedtNFE_DATA_HORA_CANC: TcxDBTextEdit;
    Label77: TLabel;
    dbedtNFE_USUARIO_CANCEL: TcxDBTextEdit;
    edtCaminhoXML: TcxTextEdit;
    edtNomeUsuario: TcxTextEdit;
    edtNomeUsuarioCancel: TcxTextEdit;
    pnlControlesConsultarNFe: TPanel;
    btnConsultarNFe: TBitBtn;
    pnlControlesCancelarNFe: TPanel;
    btnCancelarNFe: TBitBtn;
    btnImprimirCancelamento: TBitBtn;
    edtCaminhoNFe: TcxTextEdit;
    edtCaminhoPDF: TcxTextEdit;
    edtCaminhoCanc: TcxTextEdit;
    tsCartaCorrecaoNFe: TTabSheet;
    pnlCartaCorrecao: TPanel;
    Label78: TLabel;
    Label80: TLabel;
    Label81: TLabel;
    grpMotivo: TGroupBox;
    Label82: TLabel;
    dbedtNFE_DATA_HORA_CCE: TcxDBTextEdit;
    dbedtNFE_PROTOCOLO_CCE: TcxDBTextEdit;
    Panel3: TPanel;
    btnEmitirCCe: TBitBtn;
    mmoMotivoCancelamento: TcxMemo;
    mmoCorrecao: TcxMemo;
    Label83: TLabel;
    Label84: TLabel;
    btnConfNFe: TBitBtn;
    dbcbbNFE_AMBIENTE: TJvDBComboBox;
    dbcbbNFE_FORMA_EMISSAO: TJvDBComboBox;
    Label85: TLabel;
    cxMemo1: TcxMemo;
    btnImprimirCCe: TBitBtn;
    lblTipoEmissaoConf: TLabel;
    Label79: TLabel;
    Label86: TLabel;
    Label87: TLabel;
    Label88: TLabel;
    Label89: TLabel;
    Label90: TLabel;
    Label91: TLabel;
    Label92: TLabel;
    Label93: TLabel;
    edtFor_CNPJCPF: TcxTextEdit;
    edtFor_IERG: TcxTextEdit;
    edtFor_FantasiaApelido: TcxTextEdit;
    edtFor_Endereco: TcxTextEdit;
    edtFor_Numero: TcxTextEdit;
    edtFor_Bairro: TcxTextEdit;
    edtFor_Cidade: TcxTextEdit;
    edtFor_UF: TcxTextEdit;
    edtFor_CEP: TcxTextEdit;
    Label17: TLabel;
    dbedtNF_ID: TcxDBTextEdit;
    btnAtualizaDados: TBitBtn;
    edtCaminhoXmlCCe: TcxTextEdit;
    imgVerde: TImage;
    imgVermelho: TImage;
    btnAlterarFornecedor: TSpeedButton;
    btnIncluirFornecedor: TSpeedButton;
    btnAlterarCliente: TSpeedButton;
    btnIncluirCliente: TSpeedButton;
    lbl3: TLabel;
    tsAuditoria: TTabSheet;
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
    lbl8: TLabel;
    dbcbbNF_FINALIDADE: TJvDBComboBox;
    lbl9: TLabel;
    lbl10: TLabel;
    dbcbbNF_UF_PLACA: TJvDBComboBox;
    dbedtFC_VALOR_FRETE: TcxDBCurrencyEdit;
    dbedtFC_VALOR_SEGURO: TcxDBCurrencyEdit;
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
    tsOutrasInformacoes: TTabSheet;
    pnlDocumentoReferenciado: TPanel;
    lbl16: TLabel;
    dbcbbNF_MODELO: TJvDBComboBox;
    grpDocReferenciado: TGroupBox;
    grpImportarDados: TGroupBox;
    pgcImportarDados: TPageControl;
    tsNotaFiscal: TTabSheet;
    pnl1: TPanel;
    lbl18: TLabel;
    btnPesquisaNotaFiscal: TSpeedButton;
    lbl19: TLabel;
    lbl20: TLabel;
    lbl21: TLabel;
    lbl22: TLabel;
    edtModeloNfImp: TcxTextEdit;
    edtSerieNfImp: TcxTextEdit;
    edtNumeroNfImp: TcxTextEdit;
    edtValorTotalNfImp: TJvCalcEdit;
    edtIdNfImp: TcxTextEdit;
    tsXML: TTabSheet;
    btnImportarDados: TBitBtn;
    lbl11: TLabel;
    lbl12: TLabel;
    lbl13: TLabel;
    lbl14: TLabel;
    lbl15: TLabel;
    dbedtNF_NFE_REFERENCIADA: TcxDBTextEdit;
    edtNumeroDocRef: TcxTextEdit;
    edtModeloDocRef: TcxTextEdit;
    edtSerieDocRef: TcxTextEdit;
    edtCNPJDocRef: TcxTextEdit;
    btnPesquisaDocRef: TSpeedButton;
    pnlTituloItens: TPanel;
    dbedtNFI_PRODUTO: TcxDBTextEdit;
    dbedtNFI_DESCRICAO: TcxDBTextEdit;
    cxgrdbclmnItensNFI_ICMS_ST_BC: TcxGridDBColumn;
    cxgrdbclmnItensNFI_ICMS_ST_VALOR: TcxGridDBColumn;
    btnBoleto: TBitBtn;
    btnIncluirCupom: TBitBtn;
    Label2: TLabel;
    dbedtNF_RNTRC: TcxDBTextEdit;
    dbchkNF_ALTERAR_DADOS_VOLUME: TcxDBCheckBox;
    edtCFOPImp: TJvComboEdit;
    Label5: TLabel;
    tsXMLNFe: TTabSheet;
    wbXML: TWebBrowser;
    cxgrdbtblvwItensNFI_VALOR_SEGURO: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_VALOR_FRETE: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_VALOR_SUB_TOTAL: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_TIPO_PRODUTO: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_ICMS_ORIGEM: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_ICMS_CSOSN: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_ICMS_CST: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_ICMS_CRED_ALIQ: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_ICMS_CRED_VALOR: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_ICMS_ST_ALIQ: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_VALOR_IMPOSTOS: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_IPI_CST: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_PIS_CST: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_PIS_BC: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_PIS_ALIQ: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_PIS_VALOR: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_CONFINS_CST: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_CONFINS_BC: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_CONFINS_ALIQ: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_CONFINS_VALOR: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_QTDE_ESTOQUE: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_FATOR_CONVERSAO: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_QTDE_CONVERSAO: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_ICMS_MVA: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_ICMS_RED_BC: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_ICMS_ST_RED_BC: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_PESO_LIQUIDO: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_PESO_BRUTO: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_METRAGEM_CUBICA: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_CEST: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_ICMS_ALIQ_UF_DEST: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_ICMS_PARTILHA: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_ICMS_VALOR_DIFAL: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_ICMS_VALOR_UF_DEST: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_ICMS_VALOR_UF_ORIGEM: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_FCP_ALIQ: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_FCP_VALOR: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_ICMS_BC_UF_DEST: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_ICMS_ALIQ_INTER: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_BC_II: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_VALOR_II: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_VALOR_IOF: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_ALIQ_II: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_DESP_ADUANEIRAS: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_IPI_BC: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_CODIGO_FCI: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_CONTEUDO_IMPORTACAO: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_CODIGO: TcxGridDBColumn;
    cxgrdbtblvwItensNFI_GRADE: TcxGridDBColumn;
    dbcbbNF_TIPO_FRETE: TJvDBComboBox;
    cxgrdbtblvwItensCSOSN: TcxGridDBColumn;
    cxgrdbtblvwItensCST: TcxGridDBColumn;
    btnPedidoCompra: TBitBtn;
    tsCustos: TTabSheet;
    Panel1: TPanel;
    cxgrdCustoProdutos: TcxGrid;
    cxgrdbtblvw2: TcxGridDBTableView;
    cxgrdbclmnPRDC_SELECIONADO: TcxGridDBColumn;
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
    cxgrdbtblvw2PRDC_CUSTO_PRATELEIRA: TcxGridDBColumn;
    cxgrdlvl1: TcxGridLevel;
    pnl3: TPanel;
    Label8: TLabel;
    btnAlterarCusto: TBitBtn;
    dbedtNF_TOTAL_CUSTO: TcxDBCurrencyEdit;
    btnAtualizarCustos: TBitBtn;
    btnRefazerCustos: TBitBtn;
    pnl2: TPanel;
    btnDesmarcar: TBitBtn;
    btnMarcar: TBitBtn;
    Label10: TLabel;
    Label16: TLabel;
    dbedtNF_VALOR_FRETE_EXTERNO: TJvDBCalcEdit;
    dbedtNF_VALOR_ICMS_FRETE: TJvDBCalcEdit;
    Label9: TLabel;
    dbedtNF_CUSTO_ADICIONAL: TJvDBCalcEdit;
    pgcFinanceiro: TPageControl;
    tsFinanceiroCliente: TTabSheet;
    tsFinanceiroFornecedor: TTabSheet;
    pnlFinanceiro: TPanel;
    grpTotalizadorFinanceiro: TGroupBox;
    Label68: TLabel;
    Label69: TLabel;
    Label70: TLabel;
    lbl2: TLabel;
    dbedtFC_TOTAL_RECEBER: TcxDBCurrencyEdit;
    dbedtFC_VALOR_RECEBER_APRAZO: TcxDBCurrencyEdit;
    dbedtFC_VALOR_TOTAL_RECEBIDO: TcxDBCurrencyEdit;
    dbedtFC_TOTAL_FINANCEIRO: TcxDBCurrencyEdit;
    pnlTopoFin: TPanel;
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
    dbedtNF_FORMA_PAGTO: TJvDBComboEdit;
    edtDescricaoFormaPagto: TcxTextEdit;
    grpAVista: TGroupBox;
    Label65: TLabel;
    Label64: TLabel;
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
    dbedtNF_VALOR_RECEBIDO_DINHEIRO: TJvDBCalcEdit;
    edtRecebimentoPresumido: TcxTextEdit;
    Panel2: TPanel;
    Panel4: TPanel;
    Label41: TLabel;
    cxDBTextEdit1: TcxDBTextEdit;
    Label106: TLabel;
    dbedtNFE_CNF: TcxDBTextEdit;
    pnl4: TPanel;
    grp1: TGroupBox;
    dbcbbNF_TIPO_PGTO: TJvDBComboBox;
    btnGerarCredito: TBitBtn;
    btnExcluirCredito: TBitBtn;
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
    pnlPagamento: TPanel;
    btnIncluirPag: TBitBtn;
    btnAlterarPag: TBitBtn;
    btnExcluirPag: TBitBtn;
    btnVisualizarPag: TBitBtn;
    procedure btnCancelarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnIncluirItemClick(Sender: TObject);
    procedure btnVisualizarItemClick(Sender: TObject);
    procedure btnAlterarItemClick(Sender: TObject);
    procedure btnExcluirItemClick(Sender: TObject);
    procedure dbedtNF_NATUREZA_OPERACAOExit(Sender: TObject);
    procedure dbedtNF_NATUREZA_OPERACAOButtonClick(Sender: TObject);
    procedure dbedtNF_NATUREZA_OPERACAOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnPesquisarClienteClick(Sender: TObject);
    procedure dbcbbNF_CLIENTEExit(Sender: TObject);
    procedure dbcbbNF_CLIENTEPropertiesChange(Sender: TObject);
    procedure btnLancarItensClick(Sender: TObject);
    procedure dbedtNF_NUMEROButtonClick(Sender: TObject);
    procedure dbedtNF_NUMEROKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnIncluirChequeClick(Sender: TObject);
    procedure btnAlterarChequeClick(Sender: TObject);
    procedure btnExcluirChequeClick(Sender: TObject);
    procedure btnVisualizarChequeClick(Sender: TObject);
    procedure dbedtNF_FORMA_PAGTOExit(Sender: TObject);
    procedure dbedtNF_FORMA_PAGTOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbedtNF_FORMA_PAGTOButtonClick(Sender: TObject);
    procedure btnFaturarClick(Sender: TObject);
    procedure btnLancarFinanceiroClick(Sender: TObject);
    procedure dbedtNF_VALOR_RECEBIDO_DINHEIROExit(Sender: TObject);
    procedure btnLimparFinanceiroClick(Sender: TObject);
    procedure cxgrdRecebimentosDBTableView1EditValueChanged(
      Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnStatusClick(Sender: TObject);
    procedure btnGerarClick(Sender: TObject);
    procedure btnImprimirClick(Sender: TObject);
    procedure btnValidarClick(Sender: TObject);
    procedure btnAssinarClick(Sender: TObject);
    procedure pgcManutencaoChange(Sender: TObject);
    procedure btnTransmitirClick(Sender: TObject);
    procedure btnConsultarNFeClick(Sender: TObject);
    procedure btnCancelarNFeClick(Sender: TObject);
    procedure btnImprimirCancelamentoClick(Sender: TObject);
    procedure btnEmitirCCeClick(Sender: TObject);
    procedure btnImprimirCCeClick(Sender: TObject);
    procedure btnConfNFeClick(Sender: TObject);
    procedure dbcbbNFE_FORMA_EMISSAOChange(Sender: TObject);
    procedure btnPesquisarFornecedorClick(Sender: TObject);
    procedure dbcbbNF_FORNECEDORExit(Sender: TObject);
    procedure btnEnviarEmailClick(Sender: TObject);
    procedure dbcbbNF_FORNECEDORPropertiesChange(Sender: TObject);
    procedure btnIncluirTransportadorClick(Sender: TObject);
    procedure btnAlterarTransportadorClick(Sender: TObject);
    procedure btnPesquisarTransportadorClick(Sender: TObject);
    procedure btnIncluirFormaPagtoClick(Sender: TObject);
    procedure btnAtualizaDadosClick(Sender: TObject);
    procedure btnIncluirClienteClick(Sender: TObject);
    procedure btnAlterarClienteClick(Sender: TObject);
    procedure btnAlterarFornecedorClick(Sender: TObject);
    procedure btnIncluirFornecedorClick(Sender: TObject);
    procedure btnAlterarFormaPagtoClick(Sender: TObject);
    procedure dbcbbNF_TRANSPORTADORExit(Sender: TObject);
    procedure dbcbbNF_FINALIDADEExit(Sender: TObject);
    procedure dbedtNF_NFE_REFERENCIADAExit(Sender: TObject);
    procedure btnImportarDadosClick(Sender: TObject);
    procedure edtIdNfImpExit(Sender: TObject);
    procedure edtIdNfImpKeyPress(Sender: TObject; var Key: Char);
    procedure btnPesquisaNotaFiscalClick(Sender: TObject);
    procedure btnPesquisaDocRefClick(Sender: TObject);
    procedure btnBoletoClick(Sender: TObject);
    procedure btnFecharClick(Sender: TObject);
    procedure btnIncluirCupomClick(Sender: TObject);
    procedure edtCFOPImpExit(Sender: TObject);
    procedure edtCFOPImpButtonClick(Sender: TObject);
    procedure pgcNFeChange(Sender: TObject);
    procedure btnPedidoCompraClick(Sender: TObject);
    procedure btnRefazerCustosClick(Sender: TObject);
    procedure dbedtNF_VALOR_FRETE_EXTERNOExit(Sender: TObject);
    procedure dbedtNF_VALOR_ICMS_FRETEExit(Sender: TObject);
    procedure dbedtNF_CUSTO_ADICIONALExit(Sender: TObject);
    procedure btnAtualizarCustosClick(Sender: TObject);
    procedure cxgrdbclmnPRDC_SELECIONADOPropertiesChange(Sender: TObject);
    procedure btnMarcarClick(Sender: TObject);
    procedure btnDesmarcarClick(Sender: TObject);
    procedure btnAlterarCustoClick(Sender: TObject);
    procedure dbcbbNF_CLIENTEEnter(Sender: TObject);
    procedure btnGerarCreditoClick(Sender: TObject);
    procedure btnExcluirCreditoClick(Sender: TObject);
    procedure dbcbbNF_TIPO_PGTOChange(Sender: TObject);
    procedure btnIncluirPagClick(Sender: TObject);
    procedure btnAlterarPagClick(Sender: TObject);
    procedure btnExcluirPagClick(Sender: TObject);
    procedure btnVisualizarPagClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencaoItem();
    procedure AbrirFormularioManutencaoCheque();
    procedure AbrirFormularioManutencaoCupom();
    procedure AbrirFormularioManutencaoCusto(pAcao: string);
    procedure AbrirFormularioManutencaoPagamento();
    function ValidarCampos(var mensagem: string; pSituacao: string): Boolean;
    procedure AjustarControlesTela(pSituacao: String);
    procedure CarregarDadosNatOp();
    procedure CarregarDadosCliente();
    procedure CarregarDadosFornecedor();
    procedure CarregarDadosFormaPagto();
    procedure CarregarDadosTransportador();
    procedure CarregarCaminhosNFe();
    procedure CarregarDadosDocReferenciado();
    procedure CarregarDadosNotaimportada();
    procedure CarregarDadosCFOP();
    procedure HabilitaTipoPagamento();
  public
    { Public declarations }
  end;

var
  FrmManNotaFiscalEmitida: TFrmManNotaFiscalEmitida;
  vAcaoItem, vAcaoCheque, vAcaoPag: string;
  vNotaPreenchida, vComponenteConfigurado, vStatusVerificado: Boolean;
  vControleCliente: Integer;
  vAttDadosCliente: Boolean;

implementation

{$R *.dfm}

uses UDMNotaFiscalEmitida, UClassNotaFiscalEmitida, UClassGlobal,
  UManNotaFiscalEmitidaItem, UClassNaturezaOperacao, UntPesquisar, UDMCliente,
  UClassCliente, UManChequeRecebido, UClassFormaPagto, pcnConversao,
  ULoadingNFe, UClassUsuario, ShellApi, UManCliente, UManFornecedor,
  UDMAuditoria, UClassAuditoria, UClassTransportador, UClassBoleto, UDMBoleto,
  UManBoletoConf, UClassPedidoVenda, UCadBoletoConf, UDMNaturezaOperacao,
  UManSelecionarCupons, UClassCFOP, UManPagamento;

var
  vNaturezaOperacao: TNaturezaOperacao;
  vFormaPagto: TFormaPagto;
  FrmLoadingNFe: TFrmLoadingNFe;

procedure TFrmManNotaFiscalEmitida.AbrirFormularioManutencaoCheque;
var
  vAberturaCheque: TParametro;
begin
  if (DMNotaFiscalEmitida.fdqryLISTA_CHEQUE_RECEBIDO.RecordCount = 0) and (vAcaoCheque <> 'I') then
    Exit;
  vAberturaCheque.pInteger01 := DMNotaFiscalEmitida.fdqryLISTA_CHEQUE_RECEBIDOCHR_ID.AsInteger;
  vAberturaCheque.pInteger02 := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger;
  vAberturaCheque.pString01  := 'NF.EMIT';
  vAberturaCheque.pInteger03 := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
  try
    FrmManChequeRecebido := TFrmManChequeRecebido.Create(Self, vAcaoCheque, vAberturaCheque);
    FrmManChequeRecebido.ShowModal;
  finally
    FrmManChequeRecebido.Release;
  end;
  // Abrir LISTA CHEQUES RECEBIDOS
  UClassNotaFiscalEmitida.AtualizarQueryListaCheques(ParametroAbertura);
  // Calcular Bordero
  UClassNotaFiscalEmitida.CalcularValorNotaFiscal(Acao);

  cxgrdCheques.SetFocus;
end;

procedure TFrmManNotaFiscalEmitida.AbrirFormularioManutencaoCupom;
var
  vAberturaCupom: TParametro;
  registro: TBookmark;
begin
  try
    vAberturaCupom.pInteger01 := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_NOTAFISCAL.AsInteger;
    frmManSelecionarCupons := TfrmManSelecionarCupons.Create(Self, 'A', vAberturaCupom);
    frmManSelecionarCupons.ShowModal;
  finally
    frmManSelecionarCupons.Release;
  end;
  cxgrdItensNotaFiscal.Refresh;
  AjustarControlesTela('ITENS');
  cxgrdItensNotaFiscal.SetFocus;
end;

procedure TFrmManNotaFiscalEmitida.AbrirFormularioManutencaoCusto(pAcao: string);
var
  ParametroCusto: TParametro;
begin
  if (DMNotaFiscalEmitida.fdqryLISTA_PRODUTO_CUSTO.RecordCount = 0) and (pAcao <> 'I') then
    Exit;
  try
    ParametroCusto.pInteger01 := DMNotaFiscalEmitida.fdqryLISTA_PRODUTO_CUSTOPRDC_PRODUTO.AsInteger;
    ParametroCusto.pInteger02 := DMNotaFiscalEmitida.fdqryLISTA_PRODUTO_CUSTOPRDC_SEQUENCIA.AsInteger;
    FrmManNotaFiscalEmitidaCusto := TFrmManNotaFiscalEmitidaCusto.Create(Self, pAcao, ParametroCusto);
    FrmManNotaFiscalEmitidaCusto.ShowModal;
  finally
    FrmManNotaFiscalEmitidaCusto.Release;
  end;
  DMNotaFiscalEmitida.fdqryLISTA_PRODUTO_CUSTO.Refresh;

  cxgrdCustoProdutos.SetFocus;
end;

procedure TFrmManNotaFiscalEmitida.AbrirFormularioManutencaoItem;
var
  vAberturaItem: TParametro;
  registro: TBookmark;
begin
  if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.RecordCount = 0) and (vAcaoItem <> 'I') then
    Exit;
  try
    vAberturaItem.pInteger01 := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
    vAberturaItem.pInteger02 := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_SEQUENCIA.AsInteger;
    vAberturaItem.pString01 := vNaturezaOperacao.NopCfop; // Passa CFOP como Parametro para o Item da Nota Fiscal
    FrmManNotaFiscalEmitidaItem := TFrmManNotaFiscalEmitidaItem.Create(Self, vAcaoItem, vAberturaItem);
    FrmManNotaFiscalEmitidaItem.ShowModal;
  finally
    FrmManNotaFiscalEmitidaItem.Release;
  end;
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.Refresh();
 // DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.Refresh;
  if (vAcaoItem = 'I') then
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.Last;

  UClassNotaFiscalEmitida.CalcularValorNotaFiscal(Acao);
  cxgrdItensNotaFiscal.SetFocus;
end;

procedure TFrmManNotaFiscalEmitida.AbrirFormularioManutencaoPagamento;
var
  ParametroPagamento: TParametro;
begin
  if (DMNotaFiscalEmitida.fdqryLISTA_PAGAMENTO.RecordCount = 0) and (vAcaoPag <> 'I') then
    Exit;
  try
    if vAcaoPag = 'I' then
    begin
      ParametroPagamento.pInteger01 := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
      ParametroPagamento.pInteger02 := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_FORNECEDOR.AsInteger;
      ParametroPagamento.pString01 := 'NF.REC';
      ParametroPagamento.pInteger03 := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
      ParametroPagamento.pData01 := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_DT_EMISSAO.AsDateTime;

      if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CONTA_DEBITO.AsInteger > 0) then
        ParametroPagamento.pInteger04 := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CONTA_DEBITO.AsInteger
      else
        ParametroPagamento.pInteger04 :=0;

      if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CONTA_CREDITO.AsInteger > 0) then
        ParametroPagamento.pInteger05 := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CONTA_CREDITO.AsInteger
      else
        ParametroPagamento.pInteger05 := 0;
    end
    else
      ParametroPagamento.pInteger01 := DMNotaFiscalEmitida.fdqryLISTA_PAGAMENTOPAG_ID.AsInteger;

    FrmManPagamento := TFrmManPagamento.Create(Self, vAcaoPag, ParametroPagamento);
    FrmManPagamento.ShowModal;
  finally
    FrmManPagamento.Release;
    DMNotaFiscalEmitida.fdqryLISTA_PAGAMENTO.Refresh;
  end;
end;

procedure TFrmManNotaFiscalEmitida.AjustarControlesTela(pSituacao: String);
var
  vPodeAlterarItens: Boolean;
begin
  // Só pode alterar Itens se não houve acerto de estoque para os produtos da nota com data maior que a da emissao dessa nota
//  vPodeAlterarItens :=  UClassNotaFiscalEmitida.VerificarAcertoEstoque(mensagem,DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger);
  vPodeAlterarItens := True;
  pnlDados.Enabled := True;
  // Dados Principais
  pnlDadosPrincipais.Enabled := True;
  grpCabecalho.Enabled := ((Acao = 'I') or (Acao = 'A') or (Acao = 'DP'));
  grpSaida.Enabled := ((Acao = 'I') or (Acao = 'A') or (Acao = 'DP'));
  pgcDestinatario.Enabled := ((Acao = 'I') or (Acao = 'A') or (Acao = 'DP'));
  grpVolume.Enabled := ((Acao = 'I') or (Acao = 'A') or (Acao = 'DP'));
  grpFrete.Enabled := ((Acao = 'I') or (Acao = 'A') or (Acao = 'DP'));
  dbchkNF_ALTERAR_DADOS_VOLUME.Enabled := ((Acao = 'I') or (Acao = 'A') or (Acao = 'DP'));
  dbmmoNF_DADOS_ADICIONAIS.Properties.ReadOnly := not((Acao = 'I') or (Acao = 'A') or (Acao = 'DP'));
  btnLancarItens.Enabled := ((Acao = 'I') or (Acao = 'A') or (Acao = 'DP'));


//  dbedtNF_NUMERO.Enabled := False;
  dbedtNF_DATA_SAIDA.Enabled := ((Acao = 'I') or (Acao = 'A') or (Acao = 'DP'));
  dbtmrNF_HORA_SAIDA.Enabled := ((Acao = 'I') or (Acao = 'A') or (Acao = 'DP'));
  dbedtNF_NATUREZA_OPERACAO.Enabled := False;

  // Se estiver alteranda só pode alterar data se puder alterar itens
  if (Acao = 'A') then
    dbedtNF_DT_EMISSAO.Enabled := vPodeAlterarItens;

  // Itens
  btnIncluirItem.Enabled  := ((Acao = 'I') or (Acao = 'A') or (Acao = 'DP'));
  btnAlterarItem.Enabled  := ((Acao = 'I') or (Acao = 'A') or (Acao = 'DP'));
  btnExcluirItem.Enabled  := ((Acao = 'I') or (Acao = 'A') or (Acao = 'DP'));
  btnIncluirCupom.Enabled := ((Acao = 'I') or (Acao = 'A') or (Acao = 'DP'));

  // Se Empresa for Simples nacional mostra CSOSN se não mostra CST
  cxgrdbtblvwItensCSOSN.Visible := (TGlobal.GetInstance.EmpCrt = 1);
  cxgrdbtblvwItensCST.Visible := (TGlobal.GetInstance.EmpCrt <> 1);

  // Financeiro
  dbedtNF_FORMA_PAGTO.Enabled := ((Acao = 'I') or (Acao = 'A') or (Acao = 'DP'));
  dbedtNF_VALOR_RECEBIDO_DINHEIRO.Enabled := ((Acao = 'I') or (Acao = 'A') or (Acao = 'DP'));
  btnLimparFinanceiro.Enabled := ((Acao = 'I') or (Acao = 'A') or (Acao = 'DP'));
  btnFaturar.Enabled := ((Acao = 'I') or (Acao = 'A') or (Acao = 'DP'));

  btnIncluirCheque.Enabled := ((Acao = 'I') or (Acao = 'A') or (Acao = 'DP'));
  btnAlterarCheque.Enabled := ((Acao = 'I') or (Acao = 'A') or (Acao = 'DP'));
  btnExcluirCheque.Enabled := ((Acao = 'I') or (Acao = 'A') or (Acao = 'DP'));

  // Habilitar aba de auditoria se Usuário tiver acesso ao formulário de Movimentação de Auditoria
  tsAuditoria.TabVisible := TGlobal.GetInstance.HabilitarFuncoesForm('act_Mov_Auditoria').pNomeAcao <> EmptyStr;

  if (TGlobal.GetInstance.EmpnGeralFormaEmissao = 3) then
    grpStatus.Caption := 'Status de Serviço SEFAZ - SCAN'
  else
    grpStatus.Caption := 'Status de Serviço SEFAZ - '+TGlobal.GetInstance.EmpnWsUf;

  lblTipoEmissaoConf.Visible := TGlobal.GetInstance.EmpnGeralFormaEmissao <> 1;
  case TGlobal.GetInstance.EmpnGeralFormaEmissao of
    1 : lblTipoEmissaoConf.Caption := 'Tipo Emissão Configurada: NORMAL';
    2 : lblTipoEmissaoConf.Caption := 'Tipo Emissão Configurada: CONTIGÊNCIA';
    3 : lblTipoEmissaoConf.Caption := 'Tipo Emissão Configurada: SCAN';
    4 : lblTipoEmissaoConf.Caption := 'Tipo Emissão Configurada: EPEC';
    5 : lblTipoEmissaoConf.Caption := 'Tipo Emissão Configurada: FS_DA';
    6 : lblTipoEmissaoConf.Caption := 'Tipo Emissão Configurada: SVC-AN';
  end;

  if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_PEDIDO_COMPRA.AsString <> EmptyStr) then
    btnPedidoCompra.Caption := 'Visualizar Compra [F11]'
  else
    btnPedidoCompra.Caption := 'Incluir Compra [F11]';
  btnPedidoCompra.Visible := (Acao = 'V') and (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ENTRADA_SAIDA.AsString = 'E')
                             and (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_FORNECEDOR.AsInteger > 0)
                             and ((DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString = 'T') or
                                  (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString = 'E'));

  tsCustos.TabVisible := ((DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ENTRADA_SAIDA.AsString = 'E')
                           and (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_FORNECEDOR.AsInteger > 0));

  if (pSituacao = 'SHOW') then
  begin
    tsFinanceiroCliente.TabVisible := False;
    tsFinanceiroFornecedor.TabVisible := False;
    tsFinanceiroCliente.Visible := True;
    tsFinanceiroFornecedor.Visible := True;
    vNotaPreenchida := False;
    vComponenteConfigurado := False;
    vStatusVerificado := False;
    CarregarDadosNatOp;
    CarregarDadosCliente;
    CarregarDadosFornecedor;
    if (Acao <> 'A') then
      CarregarDadosFormaPagto;
    pgcManutencao.ActivePage := tsDadosPrincipais;
    pnlDadosPrincipais.Enabled := True;
    dbedtNF_NATUREZA_OPERACAO.Enabled := (Acao = 'I') or (Acao = 'DP');
    dbcbbNF_MODELO.Enabled :=False;
    dbedtNF_SERIE.Enabled :=False;
//    dbedtNF_NUMERO.Enabled :=False;
    grpSaida.Enabled := (Acao = 'A') or (Acao = 'DP');
    if Assigned(vNaturezaOperacao) then
    begin
      tsFinanceiro.TabVisible := (vNaturezaOperacao.NopGeraFinanceiro = 'S') and
                                 not(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_FINALIDADE.AsInteger in [2, 3]);
      btnLancarFinanceiro.Visible := (vNaturezaOperacao.NopGeraFinanceiro = 'S') and not(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_FINALIDADE.AsInteger in [2, 3]);
      if (vNaturezaOperacao.NopDestinatarioRemetente = 'C') then
        pgcDestinatario.ActivePage := tsCliente
      else
      if (vNaturezaOperacao.NopDestinatarioRemetente = 'F') then
        pgcDestinatario.ActivePage := tsFornecedor;
    end;
    dbcbbNF_CLIENTE.Enabled := ((Acao = 'I') or (Acao = 'A') or (Acao = 'DP')) and (not(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_PEDIDO_VENDA.AsInteger > 0));
    grpFornecedor.Enabled := (Acao = 'A') or (Acao = 'DP');
    grpVolume.Enabled := (Acao = 'A') or (Acao = 'DP');
    grpFrete.Enabled := (Acao = 'A') or (Acao = 'DP');
    btnLancarItens.Enabled := (Acao <> 'I');
    tsOutrasInformacoes.TabVisible := (Acao <> 'I') and (Acao <> 'DP');
    tsItens.TabVisible := (Acao <> 'I') and (Acao <> 'A') and (Acao <> 'DP');
    tsNFE.TabVisible := (Acao <> 'I') and (Acao <> 'A') and (Acao <> 'DP');
    tsItens.TabVisible := (Acao <> 'I') and (Acao <> 'A') and (Acao <> 'DP');
    btnConfirmar.Enabled := (Acao <> 'I');
    if (Acao = 'I') then
      dbedtNF_NATUREZA_OPERACAO.SetFocus
    else
    if (Acao = 'DP') then
      dbedtNF_NUMERO.SetFocus
    else
    if (Acao = 'A') then
      dbedtNF_DATA_SAIDA.SetFocus
    else
    if (Acao = 'NFE') then
    begin
      AjustarControlesTela('NFE');
      tsNFE.TabVisible := True;
      pgcManutencao.ActivePage := tsNFE;
      pgcNFe.ActivePage := tsEmissaoNFe;
    end;
  end
  else
  if (pSituacao = 'NAT.OP') then
  begin
    if (vNaturezaOperacao.NopDestinatarioRemetente = 'C') then
      pgcDestinatario.ActivePage := tsCliente
    else
    if (vNaturezaOperacao.NopDestinatarioRemetente = 'F') then
      pgcDestinatario.ActivePage := tsFornecedor;
    tsFinanceiro.TabVisible := (vNaturezaOperacao.NopGeraFinanceiro = 'S') and
                               not(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_FINALIDADE.AsInteger in [2, 3]);
    btnLancarFinanceiro.Visible := (vNaturezaOperacao.NopGeraFinanceiro = 'S') and (vNaturezaOperacao.NopDestinatarioRemetente = 'C');

    dbedtNF_NATUREZA_OPERACAO.Enabled := False;
    dbcbbNF_MODELO.Enabled   := True;
    dbedtNF_SERIE.Enabled    := True;
    dbedtNF_NUMERO.Enabled   := True;
    btnLancarItens.Enabled   := True;
    grpSaida.Enabled         := True;
    grpCliente.Enabled       := True;
    grpFornecedor.Enabled    := True;
    grpVolume.Enabled        := True;
    grpFrete.Enabled         := True;
    grpObservacao.Enabled    := True;
    dbcbbNF_FINALIDADE.SetFocus;
    // Outras informações
    tsOutrasInformacoes.TabVisible := True;
    CarregarDadosDocReferenciado;
    pnlDocumentoReferenciado.Enabled := (Acao = 'I') or (Acao = 'A') or (Acao = 'DP');
  end
  else
  if (pSituacao = 'ITENS') then
  begin
    tsItens.TabVisible := True;
    pgcManutencao.ActivePage := tsItens;
    btnIncluirItem.Enabled := ((Acao = 'I') or (Acao = 'A') or (Acao = 'DP')) and vPodeAlterarItens;
    btnAlterarItem.Enabled := ((Acao = 'I') or (Acao = 'A') or (Acao = 'DP'));
    btnExcluirItem.Enabled := ((Acao = 'I') or (Acao = 'A') or (Acao = 'DP')) and vPodeAlterarItens;
    cxgrdItensNotaFiscal.SetFocus;
    btnLancarFinanceiro.Visible := (vNaturezaOperacao.NopGeraFinanceiro = 'S') and not(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_FINALIDADE.AsInteger in [2, 3]);
    btnConfirmar.Enabled := True;
  end
  else
  if (pSituacao = 'FINANCEIRO') then
  begin
    pgcManutencao.ActivePage := tsFinanceiro;
    tsFinanceiro.TabVisible  := True;
    if (vNaturezaOperacao.NopDestinatarioRemetente = 'F') then
    begin
      pgcFinanceiro.ActivePage := tsFinanceiroFornecedor;
      if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_TIPO_PGTO.AsString = EmptyStr) then
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_TIPO_PGTO.AsString := 'D';
      HabilitaTipoPagamento;
    end
    else
    begin
      pgcFinanceiro.ActivePage := tsFinanceiroCliente;
      CarregarDadosFormaPagto;
      dbedtNF_VALOR_RECEBIDO_DINHEIRO.Enabled := False;
      //dbedtNF_VALOR_RECEBIDO_CARTAO.Enabled := False;
      btnIncluirCheque.Enabled := False;
      btnAlterarCheque.Enabled := False;
      btnExcluirCheque.Enabled := False;
      btnFaturar.Enabled := (DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.RecordCount = 0);
      dbedtNF_FORMA_PAGTO.Enabled := (DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.RecordCount = 0);
      btnFaturar.Enabled := dbedtNF_FORMA_PAGTO.Enabled;
      if (dbedtNF_FORMA_PAGTO.Enabled) then
        dbedtNF_FORMA_PAGTO.SetFocus
      else
        cxgrdRecebimentos.SetFocus;
    end;

    pnlDadosPrincipais.Enabled := False;
    btnLancarItens.Enabled := False;
    btnIncluirItem.Enabled := False;
    btnAlterarItem.Enabled := False;
    btnExcluirItem.Enabled := False;
  end
  else
  if (pSituacao = 'FORMA.PAGTO') then
  begin
    pgcManutencao.ActivePage := tsFinanceiro;
    grpAVista.Enabled := (vFormaPagto.FpgEntrada = 'S');
    dbedtNF_VALOR_RECEBIDO_DINHEIRO.Enabled := (vFormaPagto.FpgEntrada = 'S');
    //dbedtNF_VALOR_RECEBIDO_CARTAO.Enabled := (vFormaPagto.FpgEntrada = 'S');
    btnVisualizarCheque.Enabled := (vFormaPagto.FpgEntrada = 'S');
    btnIncluirCheque.Enabled := (vFormaPagto.FpgEntrada = 'S');
    btnAlterarCheque.Enabled := (vFormaPagto.FpgEntrada = 'S');
    btnExcluirCheque.Enabled := (vFormaPagto.FpgEntrada = 'S');
    dbedtNF_FORMA_PAGTO.Enabled := False;
    if (vFormaPagto.FpgEntrada = 'S') and (grpAVista.Enabled)then
       dbedtNF_VALOR_RECEBIDO_DINHEIRO.SetFocus
    else
    if (btnFaturar.Enabled) then
      btnFaturar.SetFocus;

    pnlDadosPrincipais.Enabled := False;
    btnLancarItens.Enabled := False;
    btnIncluirItem.Enabled := False;
    btnAlterarItem.Enabled := False;
    btnExcluirItem.Enabled := False;
  end
  else
  if (pSituacao = 'NFE') then
  begin
    btnCancelar.Visible := False;
    btnConfirmar.Visible := False;
    btnFechar.Visible := True;
    Self.Caption := 'Nota Fiscal Emitida - Comandos NF-e';
    try
      if ((Acao = 'NFE') and not(vStatusVerificado)) then
        btnStatusClick(self);
      if ((Acao = 'NFE') and not(vComponenteConfigurado)) then
        vComponenteConfigurado := UClassNotaFiscalEmitida.ConfigurarComponenteNFE;
    except
      on E : Exception do
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message +#13+'Controles não serão habilitados.', nil), mtInformation, [mbOK], 0);
      end;
    end;
    // Inativar controles das outras abas
    pnlDadosPrincipais.Enabled := False;
    btnLancarItens.Enabled := False;
    btnIncluirItem.Enabled := False;
    btnAlterarItem.Enabled := False;
    btnExcluirItem.Enabled := False;
    btnBoleto.Enabled := (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_PEDIDO_VENDA.AsInteger > 0) and (vNaturezaOperacao.NopGeraFinanceiro = 'S')
                     and ((DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString = 'T') or (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString = 'E'));

    dbedtNF_FORMA_PAGTO.Enabled             := False;
    dbedtNF_VALOR_RECEBIDO_DINHEIRO.Enabled := False;
    //dbedtNF_VALOR_RECEBIDO_CARTAO.Enabled   := False;
    btnLimparFinanceiro.Enabled             := False;
    btnFaturar.Enabled                      := False;

    btnIncluirCheque.Enabled := False;
    btnAlterarCheque.Enabled := False;
    btnExcluirCheque.Enabled := False;

    btnLimparFinanceiro.Enabled := False;
    btnFaturar.Enabled          := False;

    // Ativat Inativar Controles NF-e


    dbcbbNFE_FORMA_EMISSAO.Enabled := ((Acao = 'NFE') and
                                      (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString <> 'P') and
                                      (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString <> 'T') and
                                      (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString <> 'E'));

    pnlControlesEmissaoNFe.Enabled := (Acao = 'NFE') and (vComponenteConfigurado);
    pnlControlesConsultarNFe.Enabled :=  (Acao = 'NFE') and (vComponenteConfigurado);
    pnlControlesCancelarNFe.Enabled := (Acao = 'NFE') and (vComponenteConfigurado);

    // Emissão NF-e
    btnGerar.Enabled       := (Acao = 'NFE') and (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString = 'D') and (vComponenteConfigurado);
    btnValidar.Enabled     := (Acao = 'NFE') and (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString = 'G') and (vComponenteConfigurado);
    btnAssinar.Enabled     := (Acao = 'NFE') and (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString = 'V') and (vComponenteConfigurado);
    btnTransmitir.Enabled  := (Acao = 'NFE') and ((DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString = 'A') or (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString = 'P')) and (vComponenteConfigurado);
    btnEnviarEmail.Enabled := (Acao = 'NFE') and ((DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString = 'T') or (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString = 'E')) and (vComponenteConfigurado);

    // Painel de Consulta
    btnAtualizaDados.Enabled := False;
    // Painel de Cancelamento de NF-e
    btnCancelarNFe.Enabled := ((DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString = 'T') or (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString = 'E')) and (vComponenteConfigurado);
    mmoMotivoCancelamento.Properties.ReadOnly := not (btnCancelarNFe.Enabled);
    btnImprimirCancelamento.Enabled := (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_XML_CANC.AsString <> EmptyStr);

    // Painel CC-e Carta correção
    btnEmitirCCe.Enabled := ((DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString = 'T') or (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString = 'E')) and (vComponenteConfigurado);
    mmoCorrecao.Properties.ReadOnly := not (btnEmitirCCe.Enabled);
    btnImprimirCCe.Enabled := (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_XML_CCE.AsString <> EmptyStr);

    CarregarCaminhosNFe;
  end
  else
  if (pSituacao = 'DOC.REF') then
  begin
    // Só aparece campos de Documento refereniado se inalidade for Complementar ou Retorno Devolução
    grpDocReferenciado.Visible := (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_FINALIDADE.AsInteger in [2, 4]);
    edtIdNfImp.Text := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NOTA_FISCAL_IMPORTADA.AsString;
    CarregarDadosNotaimportada;
  end;
end;

procedure TFrmManNotaFiscalEmitida.btnLimparFinanceiroClick(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Deseja Limpar o Finaceiro da Nota Fiscal para gerá-lo novamente?', mtConfirmation, mbYesNo, 0) = mrNo) then
        Exit;
    UClassNotaFiscalEmitida.ExcluiFinanceiro;
    UClassNotaFiscalEmitida.AtualizarQueryListaRecebimentos(ParametroAbertura);
    UClassNotaFiscalEmitida.CalcularValorNotaFiscal(Acao);
    AjustarControlesTela('FINANCEIRO');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitida.btnMarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassNotaFiscalEmitida.MarcarDesmarcarCustos('S');
    DMNotaFiscalEmitida.fdqryLISTA_PRODUTO_CUSTO.Refresh;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitida.btnImportarDadosClick(Sender: TObject);
begin
  inherited;
  try
    if  not(StrToIntDef(edtIdNfImp.Text, 0) > 0) then
      raise Exception.Create('Para importar dados é necessário informar Código da Nota Fiscal Emitida a ser importada!');

    if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.RecordCount > 0)
      and (MessageDlg('Essa Nota fiscal já possui itens. Deseja continuar?', mtConfirmation, mbYesNo, 0) <> mrYes) then
      Exit;

    // Se estiver importando da Nota fiscal Emitida cbbTipoDocumento.itemindex = 0;
    UClassNotaFiscalEmitida.ImportarDadosNotaFiscalEmitida(StrToInt(edtIdNfImp.Text), edtCFOPImp.Text);
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NOTA_FISCAL_IMPORTADA.AsInteger := StrToInt(edtIdNfImp.Text);
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.Refresh();
    CarregarDadosCliente;
    CarregarDadosFornecedor;
    UClassNotaFiscalEmitida.CalcularValorNotaFiscal(Acao);
    MessageDlg('Dados importados com Sucesso!', mtInformation, [mbOK], 0);
    pgcManutencao.ActivePage := tsDadosPrincipais;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitida.btnAlterarChequeClick(Sender: TObject);
begin
  inherited;
  vAcaoCheque := 'A';
  AbrirFormularioManutencaoCheque();
end;

procedure TFrmManNotaFiscalEmitida.btnAlterarTransportadorClick(Sender: TObject);
var
  vAberturaMarca: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (not (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_TRANSPORTADOR.AsInteger > 0))then
      Exit;
    vAberturaMarca.pInteger01 := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_TRANSPORTADOR.AsInteger;
    try
      frmManTransportador := TfrmManTransportador.Create(Self, 'A', vAberturaMarca);
      frmManTransportador.ShowModal;
    finally
      frmManTransportador.Release;
    end;
    UClassNotaFiscalEmitida.AbrirQueryLookups();
  finally
    dbcbbNF_TRANSPORTADOR.SetFocus;
  end;
end;

procedure TFrmManNotaFiscalEmitida.btnAlterarItemClick(Sender: TObject);
begin
  inherited;
  vAcaoItem := 'A';
  AbrirFormularioManutencaoItem;
end;

procedure TFrmManNotaFiscalEmitida.btnAlterarPagClick(Sender: TObject);
begin
  inherited;
  vAcaoPag := 'A';
  AbrirFormularioManutencaoPagamento;
end;

procedure TFrmManNotaFiscalEmitida.btnAssinarClick(Sender: TObject);
begin
  inherited;
  try
    // Verificar se Conponente esta Configurado
    if not(vComponenteConfigurado) then
      vComponenteConfigurado := UClassNotaFiscalEmitida.ConfigurarComponenteNFE;
    // Verificar se Nota Foi Preenchida
    if not(vNotaPreenchida) then
    begin
      btnGerarClick(Sender);
      Exit;
    end;
    // Preencher NF-e
    FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'ASSINANDO NF-e', 'A');
    try
      // Validando NF-e
      UClassNotaFiscalEmitida.AssinarNotaFiscal();
    finally
      FrmLoadingNFe.Close;
      FreeAndNil(FrmLoadingNFe);
      AjustarControlesTela('NFE');
    end;
    btnValidarClick(Sender);
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitida.btnAtualizaDadosClick(Sender: TObject);
begin
  inherited;
  try
    // Verificar se Conponente esta Configurado
    if not(vComponenteConfigurado) then
      vComponenteConfigurado := UClassNotaFiscalEmitida.ConfigurarComponenteNFE;

    //Tela de Aguarde
    FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'ATUALIZANDO SITUAÇÃO DA NF-e', 'P');
    try
      // Consultar Situação na SEFAZ NF-e
      UClassNotaFiscalEmitida.AtualizarDadosNFe();

    finally
      FrmLoadingNFe.Close;
      FreeAndNil(FrmLoadingNFe);
      AjustarControlesTela('NFE');
    end;
    MessageDlg('NOTA ATUALIZADA COM SUCESSO !!!', mtInformation, [mbOk], 0);
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitida.btnAtualizarCustosClick(Sender: TObject);
begin
  inherited;
  try
    UClassNotaFiscalEmitida.AtualizarCustoProdutos();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitida.btnBoletoClick(Sender: TObject);
var
  vStatusNF: string;
  vBoletoConf: integer;
  vFormaPagto: TFormaPagto;
  vAberturaPedido: TParametro;
begin
  inherited;
  try
    // Boletos
    vBoletoConf := 0;
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString <> 'T') and (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString <> 'E') then
      raise Exception.Create('Não é possível gerar Boleto de Nota fiscal que não foi Transmitida.');

    vFormaPagto := UClassFormaPagto.RetornarDadosFormaPagto(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_FORMA_PAGTO.AsInteger);
    try
      vBoletoConf := vFormaPagto.FpgBoletoConf;
      if (vFormaPagto.FpgEspecieMoeda <> 'BL') then
      begin
        if (MessageDlg('Forma de Pagamento da Nota Fiscal não esta configurada como Boleto. Tem certeza que deseja emitir boleto?', mtConfirmation, mbYesNo, 0) <> mrYes) then
          exit;
      end;
    finally
      FreeAndNil(vFormaPagto);
    end;

    Application.CreateForm(TFrmManBoletoEmitir, FrmManBoletoEmitir);
    try
      FrmManBoletoEmitir.vValidarConta := True;
      FrmManBoletoEmitir.vContaFormaPagto := vBoletoConf;
      if (FrmManBoletoEmitir.ShowModal = mrOk) then
        vBoletoConf := FrmManBoletoEmitir.vConta;
    finally
      FrmManBoletoEmitir.Release;
    end;

    try
      if (vBoletoConf > 0) then
      begin
        // abrir Query Pedido e Recebimntos
        vAberturaPedido.pInteger01 := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_PEDIDO_VENDA.AsInteger;
        UClassPedidoVenda.AbrirQuery(vAberturaPedido);
        UClassPedidoVenda.GerarBoletos(vBoletoConf);
        // Fechar Query Pedido e Recebimentos
        UClassPedidoVenda.FinalizarCadastro('CON', '');
      end;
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

procedure TFrmManNotaFiscalEmitida.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') and (MessageDlg('Deseja cancelar Inclusão da Nota Fiscal?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassNotaFiscalEmitida.FinalizarCadastro('CAN', Acao);
    ModalResult := mrCancel;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitida.btnCancelarNFeClick(Sender: TObject);
begin
  inherited;
  try
    try
      // Verificar se Conponente esta Configurado
      if not(vComponenteConfigurado) then
        vComponenteConfigurado := UClassNotaFiscalEmitida.ConfigurarComponenteNFE;
      // Validar Motivo do cancelamento
      if (mmoMotivoCancelamento.Text = EmptyStr)
       or (Length(mmoMotivoCancelamento.Text) < 15)
      then
      begin
        mmoMotivoCancelamento.SetFocus;
        raise Exception.Create('É necessário informar o motivo do cancelamento com mínimo de 15 e máximo de 255 caracteres');
      end;
      //Tela de Aguarde
      FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'CANCELANDO NF-e', 'C');
      try
        // Cancelar NF-E passando XML e Motivo do Cancelamento
        UClassNotaFiscalEmitida.CancelarNFe(mmoMotivoCancelamento.Text);
      finally
        FrmLoadingNFe.Close;
        FreeAndNil(FrmLoadingNFe);
      end;
      MessageDlg('NOTA CANCELADA COM SUCESSO !!!', mtInformation, [mbOk], 0);
    except
      on E: Exception do
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFE), mtWarning, [mbOk], 0);
      end;
    end;
  finally
    DMNotaFiscalEmitida.ACBrNFeNota.EventoNFe.Evento.Clear;
    DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Clear;
    AjustarControlesTela('NFE');
  end;
end;

procedure TFrmManNotaFiscalEmitida.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A') or (Acao = 'DP')) and (not(ValidarCampos(mensagem, 'GRAVAR')))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir a Nota Fiscal?', mtConfirmation, mbYesNo, 0) = mrNo)) then
      Exit;
    if (Acao = 'I') or (Acao = 'A')  then
    begin
      if (vNaturezaOperacao.NopGeraFinanceiro = 'S') and
       (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ENTRADA_SAIDA.AsString = 'S') and
       (vNaturezaOperacao.NopDestinatarioRemetente = 'F') and
       not(DMNotaFiscalEmitida.fdqryLISTA_PAGAMENTO.RecordCount > 0) then
        if (MessageDlg('Financeiro não foi gerado, tem certeza que deseja gravar a Nota Fiscal?', mtConfirmation, mbYesNo, 0) <> mrYes) then
        begin
          AjustarControlesTela('FINANCEIRO');
          Exit;
        end
      else
      if (MessageDlg('Tem certeza que deseja gravar a Nota Fiscal?', mtConfirmation, mbYesNo, 0) <> mrYes) then
        Exit;
    end;

//    // Gerar Crédito para fornecedor
//    if (vNaturezaOperacao.NopGeraFinanceiro = 'S') and
//       (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ENTRADA_SAIDA.AsString = 'E') and
//       (vNaturezaOperacao.NopDestinatarioRemetente = 'F') then
//    begin
//      if (MessageDlg('Deseja gerar Crédito para o Fornecedor?', mtConfirmation, mbYesNo, 0) = mrYes) then
//      begin
//
//      end;
//    end;

    UClassNotaFiscalEmitida.FinalizarCadastro('CON', Acao);
    ModalResult := mrOk;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitida.btnConfNFeClick(Sender: TObject);
var
  vAberturaEmpresa: TParametro;
begin
  inherited;
  vAberturaEmpresa.pInteger01 := TGlobal.GetInstance.EmpId;
  try
    FrmManEmpresa := TFrmManEmpresa.Create(Self, 'A', vAberturaEmpresa);
    FrmManEmpresa.ShowModal;
  finally
    FrmManEmpresa.Release;
  end;
  vComponenteConfigurado := False;
  AjustarControlesTela('NFE');
end;

procedure TFrmManNotaFiscalEmitida.btnConsultarNFeClick(Sender: TObject);
var
 ok: Boolean;
 wsAmbinete, wsChaveAcesso, wsProtocolo, wsMotivo :String;
 wsStat :Integer;
 wsDataRecebimento, wsDataCancelamento: TDateTime;
begin
  try
    // Verificar se Conponente esta Configurado
    if not(vComponenteConfigurado) then
      vComponenteConfigurado := UClassNotaFiscalEmitida.ConfigurarComponenteNFE;
    //Tela de Aguarde
    FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'CONSULTANDO SITUAÇÃO DA NF-e', 'P');
    try
      mmoConsultaSituacaoSefaz.Clear;
      // Consultar Situação na SEFAZ NF-e
      UClassNotaFiscalEmitida.ConsultarSituacaoXMLSefaz();

      // Preencher variaveis com retorno da consulta
      wsAmbinete := TGlobal.GetInstance.iif(DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.TpAmb = StrToTpAmb(ok,'1'),'1 - PRODUÇÃO', '2 - HOMOLOGAÇÃO');
      wsChaveAcesso := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.NFeChave;
      wsProtocolo := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.Protocolo;
      wsMotivo := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.XMotivo;
      wsStat := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.cStat;
      wsDataRecebimento := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Consulta.DhRecbto;
      // Exibir Dados no Memo
      mmoConsultaSituacaoSefaz.Lines.Add('AMBIENTE: '+Trim(wsAmbinete));
      mmoConsultaSituacaoSefaz.Lines.Add('CHAVE DE ACESSO: '+Trim(wsChaveAcesso));
      mmoConsultaSituacaoSefaz.Lines.Add('PROTOCOLO: '+Trim(wsProtocolo));
      mmoConsultaSituacaoSefaz.Lines.Add('SITUAÇÃO: '+Trim(IntToStr(wsStat)+' - '+(wsMotivo)));
      if (wsStat = 101) then
        mmoConsultaSituacaoSefaz.Lines.Add('DATA CANCELAMENTO PELA SEFAZ: '+DateTimeToStr(wsDataRecebimento))
      else
        mmoConsultaSituacaoSefaz.Lines.Add('DATA RECEBIMENTO PELA SEFAZ: '+DateTimeToStr(wsDataRecebimento));
    finally
      FrmLoadingNFe.Close;
      FreeAndNil(FrmLoadingNFe);
    end;
    if ((wsStat = 100) or (wsStat = 101)) and (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_COD_RETORNO.AsInteger <> wsStat) then
    begin
      btnAtualizaDados.Enabled := True;
      MessageDlg('Status da Nota Fiscal na máquina local diferente do Status da Nota Fiscal na SEFAZ.' + sLineBreak+
                  'Para atualizar os dados da Nota Fiscal na máquina local, clique no Botão Atualizar Status', mtInformation, [mbOk], 0);
    end;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitida.btnDesmarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassNotaFiscalEmitida.MarcarDesmarcarCustos('N');
    DMNotaFiscalEmitida.fdqryLISTA_PRODUTO_CUSTO.Refresh;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitida.btnIncluirCupomClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencaoCupom;
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.Refresh();
  UClassNotaFiscalEmitida.CalcularValorNotaFiscal(Acao);
end;

procedure TFrmManNotaFiscalEmitida.btnEmitirCCeClick(Sender: TObject);
begin
  inherited;
  try
    try
      // Verificar se Conponente esta Configurado
      if not(vComponenteConfigurado) then
        vComponenteConfigurado := UClassNotaFiscalEmitida.ConfigurarComponenteNFE;
      // Validar Motivo do cancelamento
      if (mmoCorrecao.Text = EmptyStr)
       or (Length(mmoCorrecao.Text) < 15)
      then
      begin
        mmoCorrecao.SetFocus;
        raise Exception.Create('É necessário informar o motivo do cancelamento com mínimo de 15 e máximo de 255 caracteres');
      end;
      //Tela de Aguarde
      FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'ENVIANDO CARTA CORREÇÃO CC-e', 'E');
      try
        // Cancelar NF-E passando XML e Motivo do Cancelamento
        UClassNotaFiscalEmitida.TransmitirCartaCorrecao(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CHAVE_ACESSO.AsString, mmoCorrecao.Text);
      finally
        FrmLoadingNFe.Close;
        FreeAndNil(FrmLoadingNFe);
      end;
      MessageDlg('CARTA DE CORREÇÃO ENVIADA COM SUCESSO !!!', mtInformation, [mbOk], 0);
      // Imprimindo CCE
      UClassNotaFiscalEmitida.ImprimiEvento(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_XML_CCE.AsString);
    except
      on E: Exception do
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFE), mtWarning, [mbOk], 0);
      end;
    end;
  finally
    DMNotaFiscalEmitida.ACBrNFeNota.EventoNFe.Evento.Clear;
    DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Clear;
    AjustarControlesTela('NFE');
  end;
end;

procedure TFrmManNotaFiscalEmitida.btnEnviarEmailClick(Sender: TObject);
var
  vDestinatario: string;
  objCliente: TCliente;
  objFornecedor: TFornecedor;
begin
  inherited;
  try
    // Verificar se Conponente esta Configurado
    if not(vComponenteConfigurado) then
      vComponenteConfigurado := UClassNotaFiscalEmitida.ConfigurarComponenteNFE;

    // Se NatOp da NFe for destinada à cliente
    if (UClassNaturezaOperacao.RetornarDadosNatOp(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger).NopDestinatarioRemetente = 'C') then
    begin
      objCliente := UClassCliente.RetornarDadosCliente(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger);
      try
        if (objCliente.CliEmail = EmptyStr) then
          raise Exception.Create('Cliente não possui email para envio da Nota Fiscal');
        vDestinatario := objCliente.CliEmail;
      finally
        FreeAndNil(objCliente);
      end;
    end
    else
    if (UClassNaturezaOperacao.RetornarDadosNatOp(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger).NopDestinatarioRemetente = 'F') then
    begin
      objFornecedor := UClassFornecedor.RetornarDadosFornecedor(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_FORNECEDOR.AsInteger);
      try
        if (objFornecedor.ForEmail = EmptyStr) then
          raise Exception.Create('Fornecedor não possui email para envio da Nota Fiscal');
        vDestinatario := objFornecedor.ForEmail;
      finally
        FreeAndNil(objFornecedor);
      end;
    end;


    // Preencher NF-e
    FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'ENVIANDO NF-e POR EMAIL', 'E');
    try
      // Validando NF-e
      UClassNotaFiscalEmitida.EnviarEmailNFe(vDestinatario);

    finally
      FrmLoadingNFe.Close;
      FreeAndNil(FrmLoadingNFe);
      AjustarControlesTela('NFE');
    end;
    MessageDlg('EMAIL ENVIADO COM SUCESSO !!!', mtInformation, [mbOk], 0);
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitida.btnExcluirChequeClick(Sender: TObject);
begin
  inherited;
  vAcaoCheque := 'E';
  AbrirFormularioManutencaoCheque();
end;

procedure TFrmManNotaFiscalEmitida.btnExcluirCreditoClick(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Deseja excluir o crédito gerado?', mtConfirmation, mbYesNo, 0) = mrNo) then
        Exit;
    UClassPagamento.ExcluirPagamentosGerados('NF.EMIT', DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger, DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida);
    DMNotaFiscalEmitida.fdqryLISTA_PAGAMENTO.Refresh;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitida.btnExcluirItemClick(Sender: TObject);
begin
  inherited;
  vAcaoItem := 'E';
  AbrirFormularioManutencaoItem;
end;

procedure TFrmManNotaFiscalEmitida.btnExcluirPagClick(Sender: TObject);
begin
  inherited;
  vAcaoPag := 'E';
  AbrirFormularioManutencaoPagamento;
end;

procedure TFrmManNotaFiscalEmitida.btnFaturarClick(Sender: TObject);
begin
  inherited;
  try
    if not (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_FORMA_PAGTO.AsInteger > 0) then
    begin
      raise Exception.Create('Forma de Pagamento não informada. VERIFIQUE!');
    end;
    // Se Valor á Receber à Vista Menor que Valor Recebido
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_RECEBER_AVISTA.AsFloat >
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_TOTAL_RECEBIDO.AsFloat)
    then
    begin
      dbedtNF_VALOR_RECEBIDO_DINHEIRO.SetFocus;
      raise Exception.Create('Valor Recebido não pode ser menor que Valor a Receber à Vista. VERIFIQUE!');
    end;

    // Se Forma de Pagto com Entrada e Valor Recebido igual a Zero
    if ((vFormaPagto.FpgEntrada = 'S')and (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL_RECEBIDO.AsFloat <= 0)) then
    begin
      dbedtNF_VALOR_RECEBIDO_DINHEIRO.SetFocus;
      raise Exception.Create('Forma de Pagamento  com entrada, é nesessário informar o Valor Recebido. VERIFIQUE!');
    end;

    // Se Forma de Pagto com Entrada e apenas 1 parcela e Valor Recebido menor que Valor Total a Receber
    if ((vFormaPagto.FpgEntrada = 'S') and (vFormaPagto.FpgNrParcelas <= 1) and
       (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL_RECEBIDO.AsFloat <> DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsFloat)) then
    begin
      dbedtNF_VALOR_RECEBIDO_DINHEIRO.SetFocus;
      raise Exception.Create('Forma de Pagamento à Vista, é necessário que o Total Recebido seja igual ao Total da Nota. VERIFIQUE!');
    end;

    if (((Acao = 'I') or (Acao = 'A') or (Acao = 'DP')) and (MessageDlg('Deseja Gerar Financeiro da Nota Fiscal?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassNotaFiscalEmitida.GerarFinanceiro();
    ParametroAbertura.pString01 := 'NF.EMIT';
    UClassNotaFiscalEmitida.AtualizarQueryListaRecebimentos(ParametroAbertura);
    UClassNotaFiscalEmitida.CalcularValorNotaFiscal(Acao);
    AjustarControlesTela('FINANCEIRO');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitida.btnFecharClick(Sender: TObject);
begin
  UClassNotaFiscalEmitida.TratarNFeDenegada();
  inherited;
end;

procedure TFrmManNotaFiscalEmitida.btnGerarClick(Sender: TObject);
begin
  inherited;
  try
    // Se Tipo de Emissão
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_FORMA_EMISSAO.AsInteger <> TGlobal.GetInstance.EmpnGeralFormaEmissao) then
    begin
      raise Exception.Create('TIPO DE EMISSÃO da Nota Fiscal é diferente da informada nas configurações da Empresa.' +sLineBreak+
                             'Para Gerar NF-e altere o TIPO DE EMISSÃO na Nota Fiscal ou nas configurações da Empresa');
    end;

    // Verificar se Conponente esta Configurado
    if not(vComponenteConfigurado) then
      vComponenteConfigurado := UClassNotaFiscalEmitida.ConfigurarComponenteNFE;

    //Tela de Aguarde
    FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'GERANDO NF-e', 'G');
    try
      // Preencher NF-e
      vNotaPreenchida := UClassNotaFiscalEmitida.PreencherDadosNFe();
      Sleep(2000);
      // Gerar NF-e
      UClassNotaFiscalEmitida.GerarNotaFiscal();
    finally
      FrmLoadingNFe.Close;
      FreeAndNil(FrmLoadingNFe);
      AjustarControlesTela('NFE');
    end;
    btnAssinarClick(Sender);
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitida.btnGerarCreditoClick(Sender: TObject);
begin
  inherited;
  try
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_TIPO_PGTO.AsString = 'C') then
    begin
      if (DMNotaFiscalEmitida.fdqryLISTA_PAGAMENTO.RecordCount > 0) then
        if (MessageDlg('O Valor gerado será excluído, deseja continuar?', mtConfirmation, mbYesNo, 0) <> mrYes) then
          Exit;
      UClassNotaFiscalEmitida.GerarCreditoPagamento;
    end
    else
      AbrirFormularioManutencaoPagamento;

    DMNotaFiscalEmitida.fdqryLISTA_PAGAMENTO.Refresh;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitida.btnLancarFinanceiroClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A') or (Acao = 'DP')) and (not(ValidarCampos(mensagem, 'FINANCEIRO')))   then
      raise Exception.Create(mensagem);
    AjustarControlesTela('FINANCEIRO');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitida.btnImprimirCancelamentoClick(
  Sender: TObject);
begin
  inherited;
  try
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_XML_CANC.AsString = EmptyStr) then
    begin
      raise Exception.Create('NF-e não possui XML de cancelamento vinculado');
    end;
    UClassNotaFiscalEmitida.ImprimiEvento(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_XML_CANC.AsString);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitida.btnImprimirCCeClick(Sender: TObject);
begin
  inherited;
  try
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_XML_CCE.AsString = EmptyStr) then
    begin
      raise Exception.Create('NF-e não possui XML de Carta de Correção para ser Impressa');
    end;
    UClassNotaFiscalEmitida.ImprimiEvento(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_XML_CCE.AsString);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitida.btnImprimirClick(Sender: TObject);
begin
  inherited;
  try
    UClassNotaFiscalEmitida.ImprimeDanfeNotaFiscal();

    //ShellExecute(Handle, nil, pChar(TGlobal.GetInstance.EmpnCaminhoPDF + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_PDF.AsString), nil, nil, SW_SHOWNORMAL);
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFE), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitida.btnIncluirChequeClick(Sender: TObject);
begin
  inherited;
  vAcaoCheque := 'I';
  AbrirFormularioManutencaoCheque();
end;

procedure TFrmManNotaFiscalEmitida.btnIncluirClienteClick(Sender: TObject);
var
  vAberturaCliente: TParametro;
begin
  inherited;
  vAberturaCliente.pInteger01 := 0;
  try
    FrmManCliente := TFrmManCliente.Create(Self, 'I', vAberturaCliente);
    FrmManCliente.ShowModal;
  finally
    UClassNotaFiscalEmitida.AbrirQueryLookups();
    FrmManCliente.Release;
    dbcbbNF_CLIENTE.SetFocus;
  end;
  // Comita Transação Cliente para gravar no banco
  // e não dar erro de chave estrangeira ao gravar Recebimento
  if (DMCliente.fdtrnsCliente.Active) then
    DMCliente.fdtrnsCliente.CommitRetaining;
end;

procedure TFrmManNotaFiscalEmitida.btnIncluirTransportadorClick(Sender: TObject);
var
  vAberturaMarca: TParametro;
begin
  inherited;
  vAberturaMarca.pInteger01 := 0;
  try
    frmManTransportador := TfrmManTransportador.Create(Self, 'I', vAberturaMarca);
    frmManTransportador.ShowModal;
  finally
    UClassNotaFiscalEmitida.AbrirQueryLookups();
    frmManTransportador.Release;
  end;
end;

procedure TFrmManNotaFiscalEmitida.btnIncluirFormaPagtoClick(Sender: TObject);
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

procedure TFrmManNotaFiscalEmitida.btnIncluirFornecedorClick(Sender: TObject);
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

procedure TFrmManNotaFiscalEmitida.btnIncluirItemClick(Sender: TObject);
begin
  inherited;
  vAcaoItem := 'I';
  AbrirFormularioManutencaoItem;
end;

procedure TFrmManNotaFiscalEmitida.btnIncluirPagClick(Sender: TObject);
begin
  inherited;
  vAcaoPag := 'I';
  AbrirFormularioManutencaoPagamento;
end;

procedure TFrmManNotaFiscalEmitida.btnLancarItensClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A') or (Acao = 'DP')) and (not(ValidarCampos(mensagem, 'ITENS')))   then
      raise Exception.Create(mensagem);
    AjustarControlesTela('ITENS');
    // 5 - Aplicar um commit não cíclico
    // Para Garantir gravação dos dados da capa da Nota fiscal
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL.State in [dsEdit, dsInsert]) then
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL.Post;
    if (DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active) then
      DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.CommitRetaining;
    // 6 - Colocar o dataset em modo de edição
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL.Edit;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitida.btnPedidoCompraClick(Sender: TObject);
var
  vAcaoPedidoCompra: string;
begin
  inherited;
  //Qual ação devo fazer
  if not(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_PEDIDO_COMPRA.AsInteger > 0) then
  begin
    vAcaoPedidoCompra := 'N';
    UClassNotaFiscalEmitida.IncluirPedidoCompra;
  end
  else
    vAcaoPedidoCompra := 'V';

  //Apresento a tela de pedido de compra
  ParametroAbertura.pInteger01 := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_PEDIDO_COMPRA.AsInteger;
  FrmManPedidoCompra := TFrmManPedidoCompra.Create(Self, vAcaoPedidoCompra, ParametroAbertura);
  try
    FrmManPedidoCompra.ShowModal;
  finally
    FreeAndNil(FrmManPedidoCompra);
  end;
  // Alterado por Diego 17-06-2016
  // Se não tiver gravado o Pedido de Compra Limpa o Campo
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL.Edit;
  if not(UClassNotaFiscalEmitida.VerificaSeExistePedidoCompra(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_PEDIDO_COMPRA.AsInteger)) then
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_PEDIDO_COMPRA.Clear;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL.Post;


  // Abrir Query para Lookup com Fornecedor
  UClassFornecedor.AbrirQueryPesquisa;
  CarregarDadosFornecedor;
  AjustarControlesTela('');
end;

procedure TFrmManNotaFiscalEmitida.btnPesquisaDocRefClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassNotaFiscalEmitida.RetornarQueryPesquisa(EmptyStr), 800, 500);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Nota Fiscal';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NFE_REFERENCIADA.AsString := DMNotaFiscalEmitida.fdqryPESQUISA_NOTA_FISCALNFE_CHAVE_ACESSO.AsString;
        CarregarDadosDocReferenciado;
      end;
    finally
      FrmPesquisar.Release;
      UClassNotaFiscalEmitida.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitida.btnPesquisaNotaFiscalClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassNotaFiscalEmitida.RetornarQueryPesquisa(EmptyStr), 800, 500);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Nota Fiscal';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtIdNfImp.Text := DMNotaFiscalEmitida.fdqryPESQUISA_NOTA_FISCALNF_ID.AsString;
        CarregarDadosNotaimportada;
      end;
    finally
      FrmPesquisar.Release;
      UClassNotaFiscalEmitida.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitida.btnPesquisarClienteClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMCliente.fdqryPESQUISA_CLIENTE, 800, 600);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Clientes';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger := DMCliente.fdqryPESQUISA_CLIENTECLI_ID.AsInteger;
      CarregarDadosCliente;
      dbcbbNF_CLIENTE.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TFrmManNotaFiscalEmitida.btnPesquisarFornecedorClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMFornecedor.fdqryPESQUISA_FORNECEDOR, 800, 600);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Fornecedor';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_FORNECEDOR.AsInteger := DMFornecedor.fdqryPESQUISA_FORNECEDORFOR_ID.AsInteger;
      CarregarDadosFornecedor;
      dbcbbNF_FORNECEDOR.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TFrmManNotaFiscalEmitida.btnPesquisarTransportadorClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMTransportador.fdqryPESQUISA_TRANSPORTADOR, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Transportador';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_TRANSPORTADOR.AsInteger := DMTransportador.fdqryPESQUISA_TRANSPORTADORTRANSP_ID.AsInteger;
      CarregarDadosFornecedor;
      dbcbbNF_FORNECEDOR.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TFrmManNotaFiscalEmitida.btnRefazerCustosClick(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Os custos serão incluídos novamente e as alterações descartadas.' + sLineBreak+ 'Deseja continuar?', mtConfirmation, mbYesNo, 0) = mrYes) then
    begin
      vHint := TGlobal.GetInstance.MensagemAviso('INCLUÍNDO CUSTOS...', 0);
      try
        UClassNotaFiscalEmitida.IncluirCustoProdutos();
        UClassNotaFiscalEmitida.CalcularCustoPrateleira();
        UClassNotaFiscalEmitida.CalcularCustoAdicional(DMNotaFiscalEMitida.fdqryTB_NOTA_FISCALNF_CUSTO_ADICIONAL.AsCurrency);
        DMNotaFiscalEMitida.fdqryLISTA_PRODUTO_CUSTO.Refresh;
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

procedure TFrmManNotaFiscalEmitida.btnStatusClick(Sender: TObject);
begin
  try
    FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'VERIFICANDO DISPONIBILIDADE SEFAZ', '');
    try
      // Verificar se Conponente esta Configurado
      if not(vComponenteConfigurado) then
        vComponenteConfigurado := UClassNotaFiscalEmitida.ConfigurarComponenteNFE;
      imgVerde.Visible := UClassNotaFiscalEmitida.VerificarStatus;
      imgVermelho.Visible := not(imgVerde.Visible);
      lblStatus.Caption := UpperCase(DMNotaFiscalEmitida.ACBrNFeNota.WebServices.StatusServico.xMotivo);
    finally
      vStatusVerificado := True;
      FrmLoadingNFe.Close;
      FreeAndNil(FrmLoadingNFe);
    end;
    SetForegroundWindow(Handle);
  except
    on E: Exception do
    begin
      imgVermelho.Visible := True;
      imgVerde.Visible := False;
      lblStatus.Caption := 'INATIVO OU INOPERANTE';
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitida.btnTransmitirClick(Sender: TObject);
begin
  inherited;
  try
    // Verificar se Conponente esta Configurado
    if not(vComponenteConfigurado) then
      vComponenteConfigurado := UClassNotaFiscalEmitida.ConfigurarComponenteNFE;
    // Se Tipo de Emissão
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_FORMA_EMISSAO.AsInteger <> TGlobal.GetInstance.EmpnGeralFormaEmissao) then
    begin
      raise Exception.Create('TIPO DE EMISSÃO da Nota Fiscal é diferente da informada nas configurações da Empresa.' +sLineBreak+
                             'Para Transmitir NF-e altere o TIPO DE EMISSÃO na Nota Fiscal ou nas configurações da Empresa');
    end;
    // Verificar se Status Diferente de PENDENTE DE RETORNO e se  Nota Foi Preenchida
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString <> 'P') and (not(vNotaPreenchida)) then
    begin
      btnGerarClick(Sender);
      if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_FORMA_EMISSAO.AsInteger in [1, 3, 6]) then
        Exit;
    end;
    // Preencher NF-e
    FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'TRANSMITINDO NF-e', 'A');
    try
      // Transmitindo NF-e
      UClassNotaFiscalEmitida.TransmitirNotaFiscal();
    finally
      FrmLoadingNFe.Close;
      FreeAndNil(FrmLoadingNFe);
      AjustarControlesTela('NFE');
    end;
    btnEnviarEmailClick(Sender);
    // Imprimindo NF-e
    UClassNotaFiscalEmitida.ImprimeDanfeNotaFiscal();
   // SetForegroundWindow(Handle);
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitida.btnValidarClick(Sender: TObject);
begin
  inherited;
  try
    // Verificar se Conponente esta Configurado
    if not(vComponenteConfigurado) then
      vComponenteConfigurado := UClassNotaFiscalEmitida.ConfigurarComponenteNFE;
    // Verificar se Nota Foi Preenchida
    if not(vNotaPreenchida) then
    begin
      btnGerarClick(Sender);
      Exit;
    end;
    // Preencher NF-e
    FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'VALIDANDO NF-e', 'V');
    try
      // Validando NF-e
      UClassNotaFiscalEmitida.ValidarNotaFiscal();
    finally
      FrmLoadingNFe.Close;
      FreeAndNil(FrmLoadingNFe);
      AjustarControlesTela('NFE');
    end;

     // Manda Transmitir apenas se for Emissão NORMAL ou SCAN ou SVAN
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_FORMA_EMISSAO.AsInteger in [1, 3, 6]) then
      btnTransmitirClick(Sender)
    else // Contigência(FS) ou FS-DA ou DPEC
    begin
      FrmLoadingNFe := TFrmLoadingNFe.Create(Self, TGlobal.GetInstance.iif(TGlobal.GetInstance.EmpnGeralFormaEmissao = 4, 'TRANSMITINDO EPEC', 'SALVANDO ARQUIVOS DE CONTIGÊNCIA'), 'P');
      try
        // Salvand Arquivo em Contifgência NF-e
        UClassNotaFiscalEmitida.SalvarArquivosContigencia();
      finally
        FrmLoadingNFe.Close;
        FreeAndNil(FrmLoadingNFe);
        AjustarControlesTela('NFE');
      end;
      // Imprimindo NF-e
      UClassNotaFiscalEmitida.ImprimeDanfeNotaFiscal();
    end;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitida.btnVisualizarChequeClick(Sender: TObject);
begin
  inherited;
  vAcaoCheque := 'V';
  AbrirFormularioManutencaoCheque();
end;

procedure TFrmManNotaFiscalEmitida.btnVisualizarItemClick(Sender: TObject);
begin
  inherited;
  vAcaoItem := 'V';
  AbrirFormularioManutencaoItem;
end;

procedure TFrmManNotaFiscalEmitida.btnVisualizarPagClick(Sender: TObject);
begin
  inherited;
  vAcaoPag := 'V';
  AbrirFormularioManutencaoPagamento;
end;

procedure TFrmManNotaFiscalEmitida.CarregarCaminhosNFe;
begin
  // NFE
  if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_XML.AsString <> EmptyStr) then
    edtCaminhoXML.Text := TGlobal.GetInstance.EmpnCaminhoLOG + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_XML.AsString;

  if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_XML_AUT.AsString <> EmptyStr) then
    edtCaminhoNFe.Text := TGlobal.GetInstance.EmpnCaminhoNFe + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_XML_AUT.AsString;


  if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_PDF.AsString <> EmptyStr) then
    edtCaminhoPDF.Text := TGlobal.GetInstance.EmpnCaminhoPDF + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_PDF.AsString;

  if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_USUARIO.AsInteger > 0) then
    edtNomeUsuario.Text := UClassUsuario.RetornarDadosUsuario(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_USUARIO.AsInteger).UsuNome;

  // CANCELAMENTO
  if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_MOTIVO_CANCELAMENTO.AsString <> EmptyStr) then
    mmoMotivoCancelamento.Text := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_MOTIVO_CANCELAMENTO.AsString;

  if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_USUARIO_CANCEL.AsInteger > 0) then
    edtNomeUsuarioCancel.Text := UClassUsuario.RetornarDadosUsuario(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_USUARIO_CANCEL.AsInteger).UsuNome;

  if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_XML_CANC.AsString <> EmptyStr) then
    edtCaminhoCanc.Text := TGlobal.GetInstance.EmpnCaminhoCanc + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_XML_CANC.AsString;

  // CCE - Carta Correção Eletrônica
  if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_XML_CCE.AsString <> EmptyStr) then
    edtCaminhoXmlCCe.Text := TGlobal.GetInstance.EmpnCaminhoCCE + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_XML_CCE.AsString;
end;

procedure TFrmManNotaFiscalEmitida.CarregarDadosCFOP;
var
  vCFOP: TCFOP;
begin
  if (edtCFOPImp.Text = EmptyStr) then
    Exit;
  vCFOP := UClassCFOP.RetornarDadosCFOP(edtCFOPImp.Text);
  try
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'DP')then
    begin
      if (vCFOP.CfopCodigo = EmptyStr) then
      begin
        edtCFOPImp.Clear;
        edtCFOPImp.SetFocus;
        raise Exception.Create('CFOP informado não Existe');
      end;
    end;
  finally
    FreeAndNil(vCFOP);
  end;
end;

procedure TFrmManNotaFiscalEmitida.CarregarDadosCliente;
var
  vCliente: TCliente;
begin
  if (dbcbbNF_CLIENTE.Text = EmptyStr) then
    Exit;
  vCliente := UClassCliente.RetornarDadosCliente(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger);
  try
    edtNomeFantasiaApelido.Text := vCliente.CliFantasiaApelido;
    edtCNPJCPF.Text             := TGlobal.GetInstance.FormatarCampo((TGlobal.GetInstance.iif((vCliente.CliTipoPessoa = 'J'), 'CNPJ', 'CPF')), vCliente.CliCnpjCpf);;
    edtIERG.Text                := vCliente.CliIeRg;
    edtEndereco.Text            := vCliente.CliEndereco;
    edtNumero.Text              := vCliente.CliNumero;
    edtBairro.Text              := vCliente.CliBairro;
    edtCidade.Text              := vCliente.CliCidade.CidNome;
    edtUF.Text                  := vCliente.CliCidade.CidUF;
    edtCEP.Text                 := TGlobal.GetInstance.FormatarCampo('CEP', vCliente.CliCep);
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'DP') then
    begin
      if (vCliente.CliId = 0) then
      begin
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.Clear;
        dbcbbNF_CLIENTE.SetFocus;
        raise Exception.Create('Cliente informado não Existe');
      end;
      if (vCliente.CliStatus = 'I') then
      begin
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.Clear;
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
      // Verificar se cliente foi trocado para atuaizar os dados
      if (vAttDadosCliente) then
      begin
        if (vCliente.CliTransportador > 0) then
        begin
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_TRANSPORTADOR.AsInteger  := vCliente.CliTransportador;
          if (vCliente.CliTipoFrete > 0) then
            DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_TIPO_FRETE.AsInteger  := vCliente.CliTipoFrete;
          CarregarDadosTransportador;
        end
        else
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_TIPO_FRETE.AsInteger  := vCliente.CliTipoFrete;
      end;
    end;
  finally
    FreeAndNil(vCliente);
  end;
end;

procedure TFrmManNotaFiscalEmitida.CarregarDadosDocReferenciado;
begin
  edtModeloDocRef.Clear;
  edtSerieDocRef.Clear;
  edtNumeroDocRef.Clear;
  edtCNPJDocRef.Clear;
  if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NFE_REFERENCIADA.AsString = EmptyStr) then
    Exit;
  edtModeloDocRef.Text := Copy(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NFE_REFERENCIADA.AsString, 21, 02);
  edtSerieDocRef.Text  := Copy(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NFE_REFERENCIADA.AsString, 23, 03);
  edtNumeroDocRef.Text := FormatCurr(',#',StrToInt(Copy(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NFE_REFERENCIADA.AsString, 26, 09)));
  edtCNPJDocRef.Text   := FormatMaskText('99.999.999/9999-99;0', Copy(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NFE_REFERENCIADA.AsString, 07, 14));
end;

procedure TFrmManNotaFiscalEmitida.CarregarDadosFormaPagto;
begin
  edtDescricaoFormaPagto.Clear;
  edtRecebimentoPresumido.Clear;
  if (dbedtNF_FORMA_PAGTO.Text = EmptyStr) then
    Exit;
  vFormaPagto := UClassFormaPagto.RetornarDadosFormaPagto(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_FORMA_PAGTO.AsInteger);
  edtDescricaoFormaPagto.Text := vFormaPagto.FpgDescricao;
  edtRecebimentoPresumido.Text := IntToStr(vFormaPagto.FpgNrParcelas) + ' X ' +FormatFloat(',0.00', DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsFloat / vFormaPagto.FpgNrParcelas);
  if (Acao = 'I') or (Acao = 'A') or (Acao = 'DP') then
  begin

    if (vFormaPagto.FpgId = 0) then
    begin
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_FORMA_PAGTO.Clear;
      dbedtNF_FORMA_PAGTO.SetFocus;
      edtRecebimentoPresumido.Clear;
      raise Exception.Create('Forma de Pagamento informada não Existe');
    end;
    if (vFormaPagto.FpgStatus = 'I') then
    begin
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_FORMA_PAGTO.Clear;
      edtRecebimentoPresumido.Clear;
      edtDescricaoFormaPagto.Clear;
      raise Exception.Create('Forma de Pagamento INATIVA não pode ser informada na Nota Fiscal.');
    end;
    if (vFormaPagto.FpgEntrada = 'N') and (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_RECEBER_AVISTA.AsFloat > 0) then
    begin
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_FORMA_PAGTO.Clear;
      edtRecebimentoPresumido.Clear;
      edtDescricaoFormaPagto.Clear;
      dbedtNF_FORMA_PAGTO.SetFocus;
      raise Exception.Create('Forma de Pagamento informada deve ter ENTRADA. VERIFIQUE!');
    end;
    AjustarControlesTela('FORMA.PAGTO');
  end;
end;

procedure TFrmManNotaFiscalEmitida.CarregarDadosFornecedor;
var
  vFornecedor: TFornecedor;
begin
  if (dbcbbNF_FORNECEDOR.Text = EmptyStr) then
    Exit;
  vFornecedor := UClassFornecedor.RetornarDadosFornecedor(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_FORNECEDOR.AsInteger);
  try
    edtFor_FantasiaApelido.Text := vFornecedor.ForFantasiaApelido;
    edtFor_CNPJCPF.Text  := TGlobal.GetInstance.FormatarCampo((TGlobal.GetInstance.iif((vFornecedor.ForTipoPessoa = 'F'), 'CPF', 'CNPJ')), vFornecedor.ForCnpjCpf);
    edtFor_IERG.Text     := vFornecedor.ForIeRg;
    edtFor_Endereco.Text := vFornecedor.ForEndereco;
    edtFor_Numero.Text   := vFornecedor.ForNumero;
    edtFor_Bairro.Text   := vFornecedor.ForBairro;
    edtFor_Cidade.Text   := vFornecedor.ForCidade.CidNome;
    edtFor_UF.Text       := vFornecedor.ForCidade.CidUF;
    edtFor_CEP.Text      := TGlobal.GetInstance.FormatarCampo('CEP', vFornecedor.ForCep);
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'DP') then
    begin
      if (vFornecedor.ForId = 0) then
      begin
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_FORNECEDOR.Clear;
        dbcbbNF_FORNECEDOR.SetFocus;
        raise Exception.Create('Fornecedor informado não Existe');
      end;
      if (vFornecedor.ForStatus = 'I') then
      begin
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.Clear;
        edtFor_FantasiaApelido.Clear;
        edtFor_CNPJCPF.Clear;
        edtFor_IERG.Clear;
        edtFor_Endereco.Clear;
        edtFor_Numero.Clear;
        edtFor_Bairro.Clear;
        edtFor_Cidade.Clear;
        edtFor_UF.Clear;
        edtFor_CEP.Clear;
        dbcbbNF_FORNECEDOR.SetFocus;
        raise Exception.Create('Fornecedor INATIVO não pode ser informado na Nota Fiscal.');
      end;
      // Se fornecedor for do Exterior
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_IMPORTACAO.AsString := vFornecedor.ForExterior;
    end;
  finally
    FreeAndNil(vFornecedor);
  end;
end;

procedure TFrmManNotaFiscalEmitida.CarregarDadosNatOp;
begin
  if (dbedtNF_NATUREZA_OPERACAO.Text = EmptyStr) then
    Exit;
  vNaturezaOperacao := UClassNaturezaOperacao.RetornarDadosNatOp(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger);
  edtCFOP.Text := vNaturezaOperacao.NopCfop;
  edtDescricaoNatOp.Text := vNaturezaOperacao.NopDescricaoNF;
  if (Acao = 'I') or (Acao = 'DP') then
  begin
    if (vNaturezaOperacao.NopId = 0) then
    begin
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.Clear;
      dbedtNF_NATUREZA_OPERACAO.SetFocus;
      raise Exception.Create('Natureza de operação informada não Existe');
    end;
    if (vNaturezaOperacao.NopEmitirReceber = 'R') then
    begin
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.Clear;
      edtCFOP.Clear;
      edtDescricaoNatOp.Clear;
      dbedtNF_NATUREZA_OPERACAO.SetFocus;
      raise Exception.Create('Natureza de operação informada deve ser de EMISSÃO');
    end;
    if (vNaturezaOperacao.NopStatus = 'I') then
    begin
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.Clear;
      edtCFOP.Clear;
      edtDescricaoNatOp.Clear;
      dbedtNF_NATUREZA_OPERACAO.SetFocus;
      raise Exception.Create('Natureza de operação INATIVA não pode ser informada na Nota Fiscal.');
    end;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ENTRADA_SAIDA.AsString := vNaturezaOperacao.NopTipo;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString := '55';
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MOV_EST_GERENCIAL.AsString := vNaturezaOperacao.NopMovEstGerencial;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ALIQ_CRED_ICMS.AsCurrency := vNaturezaOperacao.NopAliqCreditoIcms;

    if (TGlobal.GetInstance.EmpnGeralFormaEmissao = 3) then
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_SERIE.AsString := '900'
    else
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_SERIE.AsString := '1';
    if (vNaturezaOperacao.NopMensagem <> EmptyStr) then
    begin
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_DADOS_ADICIONAIS.Clear;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_DADOS_ADICIONAIS.AsString := vNaturezaOperacao.NopMensagem;
    end;
    AjustarControlesTela('NAT.OP');

    // Aplicar um commit não cíclico
    // Para Garantir gravação imediata da NATUREZA DE OPERAÇÃO no BD
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL.State in [dsEdit, dsInsert]) then
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL.Post;
    if (DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active) then
      DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.CommitRetaining;
    // 6 - Colocar o dataset em modo de edição
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL.Edit;
  end;
end;

procedure TFrmManNotaFiscalEmitida.CarregarDadosNotaimportada;
var
  vNotaFiscal: TNotaFiscalEmitida;
begin
  edtModeloNfImp.Clear;
  edtSerieNfImp.Clear;
  edtNumeroNfImp.Clear;
  edtValorTotalNfImp.Clear;
  if (edtIdNfImp.Text = EmptyStr) then
    Exit;
  vNotaFiscal := UClassNotaFiscalEmitida.RetornarDadosNotaFiscal(StrToInt(edtIdNfImp.Text) );
  try
    if (vNotaFiscal.NfId = 0) then
    begin
      edtIdNfImp.Clear;
      edtIdNfImp.SetFocus;
      raise Exception.Create('Não existe Nota Fiscal Emitida com o código informado.');
    end;
    edtIdNfImp.Text          := IntToStr(vNotaFiscal.NfId);
    edtModeloNfImp.Text      := vNotaFiscal.NfModelo;
    edtSerieNfImp.Text       := IntToStr(vNotaFiscal.NfSerie);
    edtNumeroNfImp.Text      := FormatFloat(',0', vNotaFiscal.NfNumero);
    edtValorTotalNfImp.Value := vNotaFiscal.NfValorTotal;
    // Se os campos de Doc Referenciado estiverem visiveis e vazios e modelo da Nota for 55 - Eletronica
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NFE_REFERENCIADA.AsString = EmptyStr)
      and (grpDocReferenciado.Visible) and (vNotaFiscal.NfModelo = '55') then
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NFE_REFERENCIADA.AsString := vNotaFiscal.NfeChaveAcesso;
    CarregarDadosDocReferenciado;
  finally
    FreeAndNil(vNotaFiscal);
  end;
end;

procedure TFrmManNotaFiscalEmitida.CarregarDadosTransportador;
var
  vTransportador: TTransportador;
begin
  if (dbcbbNF_TRANSPORTADOR.Text = EmptyStr) then
    Exit;
  vTransportador := UClassTransportador.RetornarDadosTransportador(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_TRANSPORTADOR.AsInteger);
  try
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'DP') then
    begin
      if (vTransportador.TranspId = 0) then
      begin
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_TRANSPORTADOR.Clear;
        dbcbbNF_TRANSPORTADOR.SetFocus;
        raise Exception.Create('Transportador informado não Existe');
      end;
      if (vTransportador.TranspStatus = 'I') then
      begin
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_TRANSPORTADOR.Clear;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_PLACA.Clear;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_UF_PLACA.Clear;
        dbcbbNF_TRANSPORTADOR.SetFocus;
        raise Exception.Create('Transportador INATIVO não pode ser informado na Nota Fiscal.');
      end;
      if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_PLACA.AsString = EmptyStr) then
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_PLACA.AsString := vTransportador.TranspPlaca;

      if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_UF_PLACA.AsString = EmptyStr) then
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_UF_PLACA.AsString := vTransportador.TranspPlacaUF;
    end;
  finally
    FreeAndNil(vTransportador);
  end;
end;

procedure TFrmManNotaFiscalEmitida.cxgrdbclmnPRDC_SELECIONADOPropertiesChange(
  Sender: TObject);
begin
  inherited;
  if (DMNotaFiscalEmitida.fdqryLISTA_PRODUTO_CUSTOPRDC_SELECIONADO.AsString = 'S') and (DMNotaFiscalEmitida.fdqryLISTA_PRODUTO_CUSTOPRD_LIGACAO.AsInteger > 0) then
  begin
    MessageDlg('Não é possível alterar valor de produto em Ligação', mtWarning, [mbOK], 0);
    DMNotaFiscalEmitida.fdqryLISTA_PRODUTO_CUSTOPRDC_SELECIONADO.AsString := 'N';
  end;
end;

procedure TFrmManNotaFiscalEmitida.cxgrdRecebimentosDBTableView1EditValueChanged(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem);
begin
  inherited;
  if not((DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTOREC_STATUS.AsString = 'AB') or
         (DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTOREC_STATUS.AsString = 'PC')) then
  begin
    MessageDlg('Só é possivel alterar Valor de Recebimento com Status ABERTO', mtWarning, [mbOK], 0);
    DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.Cancel;
    cxgrdRecebimentos.SetFocus;
    Exit;
  end;

  if (DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTOREC_STATUS.AsString = 'PC') then
  begin
    DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.Post;
    DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.Edit;
    DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTOREC_VALOR_DESC_CARTAO.AsCurrency := (DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTOREC_VALOR.AsCurrency * vFormaPagto.FpgTaxaCartao) / 100;
  end;

  DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.Post;
  DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.Refresh;
  UClassNotaFiscalEmitida.CalcularValorNotaFiscal(Acao);
end;

procedure TFrmManNotaFiscalEmitida.dbcbbNFE_FORMA_EMISSAOChange(
  Sender: TObject);
begin
  inherited;
  // Se for SCAN e Série menor q 900 altera Serie e Número
  if (dbcbbNFE_FORMA_EMISSAO.ItemIndex = 2) and (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_SERIE.AsInteger < 900) then
  begin
    if ((MessageDlg('Para Emitir NF-e em Contigência SCAN é necessário que sua Série seja de 900 à 999.'+sLineBreak+'O sistema irá alterar o campo Série e Número. Deseja continuar', mtConfirmation, mbYesNo, 0) = mrNo)) then
    begin
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_FORMA_EMISSAO.AsInteger := 1;
      Exit;
    end;
    // Exclui Registro da Tabela NF_NUMERO
    UClassNotaFiscalEmitida.ExcluirNumeroNotaFiscal(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString,
                                                    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_AMBIENTE.AsInteger,
                                                    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_SERIE.AsInteger);
    // Informa nova Série
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_SERIE.AsInteger := 900;
     // Inclui Novo Número para nova Série
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NUMERO.AsInteger := UClassNotaFiscalEmitida.RetornaProximoNumeroNF(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString,
                                                                                                                 DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_SERIE.AsInteger);
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CNF.AsInteger := GerarCodigoDFe(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NUMERO.AsInteger);
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString := 'D';
    MessageDlg('Série, Número e Status da NF-e foram atualizados!'+sLineBreak+'Confira a numeração das notas posteriores para garantir que não pulou nenhum número.', mtInformation, [mbOK], 0);
  end
  else     // Se não for Scan e Série entre 900 e 999 altera série
  if (dbcbbNFE_FORMA_EMISSAO.ItemIndex <> 2) and (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_SERIE.AsInteger > 899) then
  begin
    if ((MessageDlg('Série de 900 à 999 é reservada para Emisão de NF-e em Contigênia SCAN '+sLineBreak+'O sistema irá alterar o campo Série e Número. Deseja continuar', mtConfirmation, mbYesNo, 0) = mrNo)) then
    begin
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_FORMA_EMISSAO.AsInteger := 4;
      Exit;
    end;
    // Exclui Registro da Tabela NF_NUMERO
    UClassNotaFiscalEmitida.ExcluirNumeroNotaFiscal(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString,
                                                    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_AMBIENTE.AsInteger,
                                                    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_SERIE.AsInteger);
    // Informa nova Série
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_SERIE.AsInteger := 1;
     // Inclui Novo Número para nova Série
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NUMERO.AsInteger := UClassNotaFiscalEmitida.RetornaProximoNumeroNF(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString,
                                                                                                                   DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_SERIE.AsInteger);
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CNF.AsInteger := GerarCodigoDFe(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NUMERO.AsInteger);
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString := 'D';
    MessageDlg('Série, Número e Status da NF-e foram atualizados!'+sLineBreak+'Confira a numeração das notas posteriores para garantir que não pulou nenhum número.', mtInformation, [mbOK], 0);
  end;
  vComponenteConfigurado := False;
  AjustarControlesTela('NFE');
end;

procedure TFrmManNotaFiscalEmitida.dbcbbNF_CLIENTEEnter(Sender: TObject);
begin
  inherited;
  vControleCliente := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger;
end;

procedure TFrmManNotaFiscalEmitida.dbcbbNF_CLIENTEExit(Sender: TObject);
begin
  inherited;
   if not(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL.Active) then
    exit;

  try
    if (vControleCliente > 0) and (vControleCliente <> DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger) then
    begin
      if (MessageDlg('Deseja atualizar as demais informações do cliente?', mtInformation, mbYesNo, 0) = mrYes)
      then
      begin
        vAttDadosCliente := True;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_TRANSPORTADOR.Clear;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_TIPO_FRETE.Clear;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_PLACA.Clear;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_UF_PLACA.Clear;
      end
      else
        vAttDadosCliente := False;
    end
    else
    if (vControleCliente = 0) then
      vAttDadosCliente := True
    else
      vAttDadosCliente := False;

    CarregarDadosCliente;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitida.dbcbbNF_CLIENTEPropertiesChange(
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

procedure TFrmManNotaFiscalEmitida.dbcbbNF_FINALIDADEExit(Sender: TObject);
begin
  inherited;
  AjustarControlesTela('DOC.REF');
end;

procedure TFrmManNotaFiscalEmitida.dbcbbNF_FORNECEDORExit(Sender: TObject);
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

procedure TFrmManNotaFiscalEmitida.dbcbbNF_FORNECEDORPropertiesChange(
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

procedure TFrmManNotaFiscalEmitida.dbcbbNF_TIPO_PGTOChange(Sender: TObject);
begin
  inherited;
  HabilitaTipoPagamento;
end;

procedure TFrmManNotaFiscalEmitida.dbcbbNF_TRANSPORTADORExit(Sender: TObject);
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

procedure TFrmManNotaFiscalEmitida.dbedtNF_CUSTO_ADICIONALExit(Sender: TObject);
begin
  inherited;
  // Ratear Custo adicional para os produtos
  try
    vHint := TGlobal.GetInstance.MensagemAviso('CALCULANDO CUSTO ADICIONAL...', 0);
    try
      UClassNotaFiscalEmitida.CalcularCustoAdicional(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CUSTO_ADICIONAL.AsCurrency);
      DMNotaFiscalEmitida.fdqryLISTA_PRODUTO_CUSTO.Refresh;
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

procedure TFrmManNotaFiscalEmitida.dbedtNF_FORMA_PAGTOButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassFormaPagto.RetornarQueryPesquisa, 640, 400);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Forma Pagamento';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_FORMA_PAGTO.AsInteger := UClassFormaPagto.RetornarQueryPesquisa.FieldByName('fpg_id').AsInteger;
        CarregarDadosFormaPagto;
      end
      else
         dbedtNF_FORMA_PAGTO.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassFormaPagto.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitida.dbedtNF_FORMA_PAGTOExit(Sender: TObject);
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

procedure TFrmManNotaFiscalEmitida.dbedtNF_FORMA_PAGTOKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((Key = VK_RETURN) and (dbedtNF_FORMA_PAGTO.Text = EmptyStr)) then
    dbedtNF_FORMA_PAGTOButtonClick(self);
end;

procedure TFrmManNotaFiscalEmitida.dbedtNF_NATUREZA_OPERACAOButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassNaturezaOperacao.RetornarQueryPesquisa('E'), 800, 500);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Natureza Operação';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger := DMNaturezaOperacao.fdqryPESQUISA_NAT_OPNOP_ID.AsInteger;
        CarregarDadosNatOp;
      end;
    finally
      FrmPesquisar.Release;
      UClassNaturezaOperacao.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitida.dbedtNF_NATUREZA_OPERACAOExit(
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

procedure TFrmManNotaFiscalEmitida.dbedtNF_NATUREZA_OPERACAOKeyDown(
  Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((Key = VK_RETURN) and (dbedtNF_NATUREZA_OPERACAO.Text = EmptyStr)) then
    dbedtNF_NATUREZA_OPERACAOButtonClick(self);
end;

procedure TFrmManNotaFiscalEmitida.dbedtNF_NFE_REFERENCIADAExit(
  Sender: TObject);
begin
  inherited;
  try
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NFE_REFERENCIADA.AsString <> EmptyStr)
     and (Length(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NFE_REFERENCIADA.AsString) <> 44) then
    begin
      dbedtNFE_CHAVE_ACESSO.Clear;
      dbedtNFE_CHAVE_ACESSO.SetFocus;
      raise Exception.Create('Chave de acesso deve possuir 44 caracteres  - VERIFIQUE'); 
    end;
    CarregarDadosDocReferenciado;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitida.dbedtNF_NUMEROButtonClick(Sender: TObject);
begin
  inherited;
  try
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString = EmptyStr) then
    begin
      pgcManutencao.ActivePage := tsDadosPrincipais;
      dbcbbNF_MODELO.SetFocus;
      raise Exception.Create('Antes de Carregar NÚMERO informe o MODELO.');
    end;
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_SERIE.AsString = EmptyStr) then
    begin
      pgcManutencao.ActivePage := tsDadosPrincipais;
      dbedtNF_SERIE.SetFocus;
      raise Exception.Create('Antes de Carregar NÚMERO informe a SÉRIE.');
    end;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NUMERO.AsInteger := UClassNotaFiscalEmitida.RetornaProximoNumeroNF(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString,
                                                                                                                 DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_SERIE.AsInteger);
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CNF.AsInteger := GerarCodigoDFe(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NUMERO.AsInteger);
    // Aplicar um commit não cíclico
    // Para Garantir gravação imediata da NATUREZA DE OPERAÇÃO no BD
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL.State in [dsEdit, dsInsert]) then
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL.Post;
    if (DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active) then
      DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.CommitRetaining;
    // 6 - Colocar o dataset em modo de edição
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL.Edit;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitida.dbedtNF_NUMEROKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key =  VK_RETURN) and (dbedtNF_NUMERO.Text = EmptyStr) then
    dbedtNF_NUMEROButtonClick(sender);
end;

procedure TFrmManNotaFiscalEmitida.dbedtNF_VALOR_FRETE_EXTERNOExit(
  Sender: TObject);
begin
  inherited;
  // Ratear Custo adicional para os produtos
  try
    vHint := TGlobal.GetInstance.MensagemAviso('CALCULANDO CUSTO PRATELEIRA...', 0);
    try
      UClassNotaFiscalEmitida.CalcularCustoPrateleira();
      DMNotaFiscalEmitida.fdqryLISTA_PRODUTO_CUSTO.Refresh;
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

procedure TFrmManNotaFiscalEmitida.dbedtNF_VALOR_ICMS_FRETEExit(
  Sender: TObject);
begin
  inherited;
  try
    vHint := TGlobal.GetInstance.MensagemAviso('CALCULANDO CUSTO PRATELEIRA...', 0);
    try
      UClassNotaFiscalEmitida.CalcularCustoPrateleira();
      DMNotaFiscalEmitida.fdqryLISTA_PRODUTO_CUSTO.Refresh;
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

procedure TFrmManNotaFiscalEmitida.dbedtNF_VALOR_RECEBIDO_DINHEIROExit(
  Sender: TObject);
begin
  inherited;
  UClassNotaFiscalEmitida.CalcularValorNotaFiscal(Acao);
end;

procedure TFrmManNotaFiscalEmitida.edtCFOPImpButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassCFOP.RetornarQueryPesquisa(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ENTRADA_SAIDA.AsString), 600, 400);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'CFOP';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCFOPImp.Text := UClassCFOP.RetornarQueryPesquisa(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ENTRADA_SAIDA.AsString).FieldByName('cfop_codigo').AsString;
      end;
    finally
      FrmPesquisar.Release;
      UClassCFOP.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitida.edtCFOPImpExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCFOP;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitida.edtIdNfImpExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosNotaimportada;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitida.edtIdNfImpKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (not(TGlobal.GetInstance.VerificarCaracterNumerais(key))) then
    key := #0;
end;

procedure TFrmManNotaFiscalEmitida.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  FreeAndNil(vNaturezaOperacao);
  FreeAndNil(vFormaPagto);
  if (DMAuditoria.fdqryAUDITORIA_REGISTRO.Active) then
    DMAuditoria.fdqryAUDITORIA_REGISTRO.Close;
end;

procedure TFrmManNotaFiscalEmitida.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (pgcManutencao.ActivePage = tsDadosPrincipais) then
  begin
    if (Key = VK_F9) and (btnLancarItens.Enabled) then
      btnLancarItens.Click;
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
    if (Key = VK_F11) and (btnIncluirCupom.Enabled) then
      btnIncluirCupom.Click
    else
    if (Key = VK_F9) and (btnLancarFinanceiro.Visible) then
      btnLancarFinanceiro.Click;
  end
  else
  if (pgcManutencao.ActivePage = tsFinanceiro) then
  begin
    if (pgcFinanceiro.ActivePage = tsFinanceiroCliente) then
    begin
      if (Key = VK_F2) and (btnIncluirCheque.Enabled) then
      begin
        btnIncluirCheque.SetFocus;
        btnIncluirCheque.Click;
      end
      else
      if (Key = VK_F3) and (btnAlterarCheque.Enabled)then
      begin
        btnAlterarCheque.SetFocus;
        btnAlterarCheque.Click;
      end
      else
      if (Key = VK_F4) and (btnVisualizarCheque.Enabled) then
      begin
        btnVisualizarCheque.SetFocus;
        btnVisualizarCheque.Click;
      end
      else
      if (Key = VK_F10) and (btnExcluirCheque.Enabled) then
      begin
        btnExcluirCheque.SetFocus;
        btnExcluirCheque.Click;
      end
      else
      if (Key = VK_F7) and (btnLimparFinanceiro.Enabled) then
      begin
        btnLimparFinanceiro.SetFocus;
        btnLimparFinanceiro.Click;
      end
      else
      if (Key = VK_F8) and (btnFaturar.Enabled) then
      begin
        btnFaturar.SetFocus;
        btnFaturar.Click;
      end;
    end
    else
    if (pgcFinanceiro.ActivePage = tsFinanceiroFornecedor) then
    begin
      if (Key = VK_F8) and (btnGerarCredito.Enabled) then
      begin
        btnGerarCredito.SetFocus;
        btnGerarCredito.Click;
      end
      else
      if (Key = VK_F10) and (btnExcluirItem.Enabled) then
      begin
        btnExcluirCredito.SetFocus;
        btnExcluirCredito.Click;
      end;

      if (Key = VK_F2) and (btnIncluirPag.Enabled) then
      begin
        btnIncluirPag.SetFocus;
        btnIncluirPag.Click;
      end
      else
      if (Key = VK_F3) and (btnAlterarPag.Enabled) then
      begin
        btnAlterarPag.SetFocus;
        btnAlterarPag.Click;
      end;
      if (Key = VK_F4) and (btnVisualizarPag.Enabled) then
      begin
        btnVisualizarPag.SetFocus;
        btnVisualizarPag.Click;
      end;
      if (Key = VK_F10) and (btnExcluirPag.Enabled) then
      begin
        btnExcluirPag.SetFocus;
        btnExcluirPag.Click;
      end;
    end;
  end
  else
  if (pgcManutencao.ActivePage = tsCustos) then
  begin
    if (Key = VK_F3) and (btnAlterarCusto.Enabled)then
      btnAlterarCusto.Click
    else
    if (Key = VK_F7) and (btnRefazerCustos.Visible) then
      btnRefazerCustos.Click
    else
    if (Key = VK_F9) and (btnAtualizarCustos.Visible) then
      btnAtualizarCustos.Click;
  end;
  if (Key = VK_F11) and (btnPedidoCompra.Visible) then
    btnPedidoCompra.Click
end;

procedure TFrmManNotaFiscalEmitida.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassNotaFiscalEmitida.IniciarCadastro(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
    AjustarControlesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitida.HabilitaTipoPagamento;
begin
  if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_TIPO_PGTO.AsString = 'C') then
  begin
    btnGerarCredito.Visible := True;
    btnExcluirCredito.Visible := True;
    pnlPagamento.Visible := False;
    btnGerarCredito.Enabled := True;
    btnExcluirCredito.Enabled := True;
    btnVisualizarPag.Enabled := False;
    btnIncluirPag.Enabled := False;
    btnAlterarPag.Enabled := False;
    btnExcluirPag.Enabled := False;
  end
  else
  begin
    btnGerarCredito.Visible := False;
    btnExcluirCredito.Visible := False;
    pnlPagamento.Visible := True;
    btnGerarCredito.Enabled := False;
    btnExcluirCredito.Enabled := False;
    btnVisualizarPag.Enabled := True;
    btnIncluirPag.Enabled := True;
    btnAlterarPag.Enabled := True;
    btnExcluirPag.Enabled := True;
  end;
end;

procedure TFrmManNotaFiscalEmitida.pgcManutencaoChange(Sender: TObject);
begin
  inherited;
  try
    if (pgcManutencao.ActivePage = tsNFE) then
    begin
      AjustarControlesTela('NFE');
    end
    else
    if (pgcManutencao.ActivePage = tsFinanceiro) then
    begin
      AjustarControlesTela('FINANCEIRO');
    end
    else
    if (pgcManutencao.ActivePage = tsAuditoria) then
    begin
      // Abrir Query Auditoria
      UClassAuditoria.AbrirQueryAuditoriaRegistro('TB_NOTA_FISCAL', DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsString, DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida);
    end;
    if (pgcManutencao.ActivePage = tsOutrasInformacoes) then
    begin
      AjustarControlesTela('DOC.REF');
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitida.pgcNFeChange(Sender: TObject);
begin
  inherited;
  if (pgcNFe.ActivePage = tsXMLNFe) and (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_XML.AsString <> EmptyStr) then
  begin
    UClassNotaFiscalEmitida.LoadXML(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_XML.AsString, wbXML);
  end;
end;

procedure TFrmManNotaFiscalEmitida.btnAlterarClienteClick(Sender: TObject);
var
  vAberturaCliente: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger > 0))then
    Exit;
  vAberturaCliente.pInteger01 := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger;
  try
    FrmManCliente := TFrmManCliente.Create(Self, 'A', vAberturaCliente);
    if (FrmManCliente.ShowModal = mrOK) then
    begin
      vControleCliente := 0;
      vAttDadosCliente := True;
      CarregarDadosCliente;
    end;
  finally
    UClassNotaFiscalEmitida.AbrirQueryLookups();
    FrmManCliente.Release;
    if (dbcbbNF_CLIENTE.Enabled) then
      dbcbbNF_CLIENTE.SetFocus;
  end;
end;

procedure TFrmManNotaFiscalEmitida.btnAlterarCustoClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencaoCusto('A');
end;

procedure TFrmManNotaFiscalEmitida.btnAlterarFormaPagtoClick(Sender: TObject);
var
  vAberturaFormaPgto: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_FORMA_PAGTO.AsInteger > 0))then
    Exit;
  vAberturaFormaPgto.pInteger01 := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_FORMA_PAGTO.AsInteger;
  try
    FrmManFormaPagto := TFrmManFormaPagto.Create(Self, 'A', vAberturaFormaPgto);
    FrmManFormaPagto.ShowModal;
  finally
    FrmManFormaPagto.Release;
  end;
end;

procedure TFrmManNotaFiscalEmitida.btnAlterarFornecedorClick(Sender: TObject);
var
  vAberturaFornecedor: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_FORNECEDOR.AsInteger > 0))then
    Exit;
  vAberturaFornecedor.pInteger01 := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_FORNECEDOR.AsInteger;
  try
    FrmManFornecedor := TFrmManFornecedor.Create(Self, 'A', vAberturaFornecedor);
    FrmManFornecedor.ShowModal;
  finally
    FrmManFornecedor.Release;
    dbcbbNF_FORNECEDOR.SetFocus;
  end;
  DMFornecedor.fdqryPESQUISA_FORNECEDOR.Refresh;
end;

function TFrmManNotaFiscalEmitida.ValidarCampos(var mensagem: string; pSituacao: string): Boolean;
begin
  if (pSituacao = 'ITENS') then
  begin
    if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'NUMERO', DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NUMERO.AsString)) then
    begin
      pgcManutencao.ActivePage := tsDadosPrincipais;
      dbedtNF_NUMERO.SetFocus;
      Result := False;
      Exit;
    end;
    if (vNaturezaOperacao.NopDestinatarioRemetente = 'C')
     and not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CLIENTE', DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsString)) then
    begin
      pgcManutencao.ActivePage := tsDadosPrincipais;
      dbcbbNF_CLIENTE.SetFocus;
      Result := False;
      Exit;
    end;
    if (vNaturezaOperacao.NopDestinatarioRemetente = 'F')
     and not(TGlobal.GetInstance.ValidarCampos(mensagem, 'FORNECEDOR', DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_FORNECEDOR.AsString)) then
    begin
      pgcManutencao.ActivePage := tsDadosPrincipais;
      dbcbbNF_FORNECEDOR.SetFocus;
      Result := False;
      Exit;
    end;
  end;
  if (pSituacao = 'GRAVAR') or (pSituacao = 'FINANCEIRO') then
  begin
    if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'NUMERO', DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NUMERO.AsString)) then
    begin
      pgcManutencao.ActivePage := tsDadosPrincipais;
      dbedtNF_NUMERO.SetFocus;
      Result := False;
      Exit;
    end;
    if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.RecordCount = 0) then
    begin
      mensagem := 'Não lançado nenhum Item na Nota Fiscal - VERIFIQUE';
      AjustarControlesTela('ITENS');
      Result := False;
      Exit;
    end;
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_FINALIDADE.AsInteger = 1) and (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsFloat <= 0) then
    begin
      mensagem := 'Nota Fiscal não pode ter valor menor ou igual a zero - VERIFIQUE';
      pgcManutencao.ActivePage := tsDadosPrincipais;
      Result := False;
      Exit;
    end;
    if (vNaturezaOperacao.NopDestinatarioRemetente = 'C')
     and not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CLIENTE', DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsString)) then
    begin
      pgcManutencao.ActivePage := tsDadosPrincipais;
      dbcbbNF_CLIENTE.SetFocus;
      Result := False;
      Exit;
    end;
    if (vNaturezaOperacao.NopDestinatarioRemetente = 'F')
     and not(TGlobal.GetInstance.ValidarCampos(mensagem, 'FORNECEDOR', DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_FORNECEDOR.AsString)) then
    begin
      pgcManutencao.ActivePage := tsDadosPrincipais;
      dbcbbNF_FORNECEDOR.SetFocus;
      Result := False;
      Exit;
    end;
  end;
  if (pSituacao = 'GRAVAR') then
  begin
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_FINALIDADE.AsInteger = 1)
       and (vNaturezaOperacao.NopGeraFinanceiro = 'S')
       and (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ENTRADA_SAIDA.AsString = 'S')
       and (vNaturezaOperacao.NopDestinatarioRemetente = 'C')
       and (DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.RecordCount = 0) then
    begin
      AjustarControlesTela('FINANCEIRO');
      mensagem := 'Não gerado financeiro da Nota Fiscal - VERIFIQUE';
      Result := False;
      Exit;
    end;
//    if (vNaturezaOperacao.NopGeraFinanceiro = 'S') and (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsCurrency <> DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_TOTAL_FINANCEIRO.AsCurrency) then
//    begin
//      mensagem := 'Valor Total da Nota Fiscal diferente do Total de Financeiro - VERIFIQUE';
//      AjustarControlesTela('FINANCEIRO');
//      Result := False;
//      Exit;
//    end;
  end;
  Result := True;
end;

end.
