unit UManNotaFiscalServico;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.StdCtrls, cxButtons,
  Vcl.ComCtrls, Vcl.ExtCtrls, cxControls, cxContainer, cxEdit,
  dxSkinscxPCPainter, dxBarBuiltInMenu, JvBaseEdits, JvDBControls,
  cxCurrencyEdit, cxDBEdit, cxPC, cxMemo, JvMaskEdit, JvCheckedMaskEdit,
  JvDatePickerEdit, JvDBDatePickerEdit, JvExStdCtrls, JvCombobox, JvDBCombobox,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, Vcl.Mask, JvExMask, JvToolEdit, Vcl.Buttons, cxCheckBox,
  UDMNotaFiscalServico, UClassNaturezaOperacao, db, UClassCliente,
  UntPesquisar, UDMCliente, UDMNaturezaOperacao, UClassCidade, UDMCidade,
  UClassAuditoria, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  cxDBData, Vcl.OleCtrls, SHDocVw, dxGDIPlusClasses, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridCustomView,
  cxGrid, cxImageComboBox, pnfsConversao, UClassNCM, UDMNcm, IniFiles,
  dxDateRanges, cxImage, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, dxLayoutLookAndFeels,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, dxLayoutContainer,
  cxGridViewLayoutContainer, cxGridLayoutView, cxGridDBLayoutView,
  cxGridCustomLayoutView, dxLayoutControl, ACBrNFSeXConversao, shellapi,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light,
  dxScrollbarAnnotations, dxSkinWXI, UClassClassTrib, dxUIAClasses ;

type
  TFrmManNotaFiscalServico = class(TFrmManPadrao)
    grpCliente: TGroupBox;
    Label22: TLabel;
    Label31: TLabel;
    Label32: TLabel;
    Label33: TLabel;
    Label34: TLabel;
    Label35: TLabel;
    Label37: TLabel;
    Label38: TLabel;
    Label39: TLabel;
    btnAlterarPessoa: TSpeedButton;
    btnIncluirPessoa: TSpeedButton;
    lbl17: TLabel;
    Label41: TLabel;
    dbedtNS_DEST_UF: TcxDBTextEdit;
    dbedtNS_DEST_CIDADE_NOME: TcxDBTextEdit;
    dbedtNS_DEST_BAIRRO: TcxDBTextEdit;
    dbedtNS_DEST_NUMER: TcxDBTextEdit;
    dbedtNS_DEST_LOGRADOURO: TcxDBTextEdit;
    dbedtNS_DEST_IE: TcxDBTextEdit;
    dbedtNS_PESSOA: TJvDBComboEdit;
    edtNomeFantasia: TcxTextEdit;
    dbedtNS_DEST_COD_MUNICIPIO: TcxDBTextEdit;
    dbmskNS_DEST_CNPJ_CPF: TcxDBMaskEdit;
    grpCabecalho: TGroupBox;
    Label21: TLabel;
    Label3: TLabel;
    Label19: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label17: TLabel;
    btnIncluirNatOp: TSpeedButton;
    btnAlterarNatOp: TSpeedButton;
    Label2: TLabel;
    dbcbbNS_STATUS_NFSE: TJvDBComboBox;
    dbedtNS_NATUREZA_OPERACAO: TJvDBComboEdit;
    dbedtNS_NUMERO_RPS: TJvDBComboEdit;
    dbedtNS_SERIE: TcxDBTextEdit;
    dbedtNS_ID: TcxDBTextEdit;
    tsItens: TTabSheet;
    pnlItens: TPanel;
    cxgrdItensNotaFiscal: TcxGrid;
    cxgrdbtblvwItens: TcxGridDBTableView;
    cxGridLevel1: TcxGridLevel;
    pnlControlesItens: TPanel;
    btnVisualizarItem: TcxButton;
    btnAlterarItem: TcxButton;
    btnExcluirItem: TcxButton;
    btnIncluirItem: TcxButton;
    pnlTituloItens: TPanel;
    lbl57: TLabel;
    lbl60: TLabel;
    Label51: TLabel;
    dbedtPRD_CODIGO: TcxDBTextEdit;
    dbedtNFI_DESCRICAO: TcxDBTextEdit;
    edtPesquisa: TcxTextEdit;
    tsNFSe: TTabSheet;
    pnlNFe: TPanel;
    pnlDadosNFe: TPanel;
    lbl1: TLabel;
    Label57: TLabel;
    Label71: TLabel;
    Label72: TLabel;
    grpStatus: TGroupBox;
    lblStatus: TLabel;
    imgVerde: TImage;
    imgVermelho: TImage;
    dbcbbNS_STATUS_NFSE2: TJvDBComboBox;
    dbedtNF_SERIE_NFE: TcxDBTextEdit;
    dbedtNS_NUMERO_NFSE_2: TcxDBTextEdit;
    dbcbbNFSE_AMBIENTE: TJvDBComboBox;
    pgcNFe: TPageControl;
    tsEmissaoNFe: TTabSheet;
    pnlEmissaoNFe: TPanel;
    pnlControlesEmissaoNFe: TPanel;
    btnTransmitir: TcxButton;
    btnEnviarEmail: TcxButton;
    btnImprimir: TcxButton;
    btnPreVisualizar: TcxButton;
    tsConsultarNFe: TTabSheet;
    pnlConsultarNFe: TPanel;
    grpDadosConsulta: TGroupBox;
    mmoConsultaSituacaoSefaz: TcxMemo;
    pnlControlesConsultarNFe: TPanel;
    tsCancelarNFe: TTabSheet;
    pnlCancelarNFe: TPanel;
    pnlControlesCancelarNFe: TPanel;
    btnCancelarNFe: TBitBtn;
    pnlCancelamento: TPanel;
    grpMoticoCancelamento: TGroupBox;
    lblAvisoMotivo: TLabel;
    mmoMotivoCancelamento: TcxMemo;
    tsXMLNFe: TTabSheet;
    wbXML: TWebBrowser;
    pnlNFeCabecalho: TPanel;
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
    pgcAuditoria: TPageControl;
    tsAgrupada: TTabSheet;
    Panel7: TPanel;
    cxGrid1: TcxGrid;
    cxgrdbtblvw1: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView1AUD_ACAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AUD_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1AUD_TABELA_DESC: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1AUD_DESC_REGISTRO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AUD_USUARIO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    cxgrdbtblvwAuditoria: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView2AUDI_CAMPO_DESC: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2AUDI_VALOR_ANTIGO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2AUDI_VALOR_NOVO: TcxGridDBColumn;
    cxGridLevel3: TcxGridLevel;
    cxgrdlvlCadastroLevel2: TcxGridLevel;
    dbmskNS_DT_EMISSAO: TcxDBMaskEdit;
    tsXMLRPS: TTabSheet;
    wbRPS: TWebBrowser;
    Label43: TLabel;
    dbedtNS_NUMERO_2: TcxDBTextEdit;
    wbConsulta: TWebBrowser;
    Label45: TLabel;
    dbedtNS_NUMERO: TcxDBTextEdit;
    pnlCanc: TPanel;
    Label76: TLabel;
    Label77: TLabel;
    Label85: TLabel;
    dbedtNFSE_DATA_HORA_CANC: TcxDBTextEdit;
    dbedtNFSE_USUARIO_CANCEL: TcxDBTextEdit;
    edtNomeUsuarioCancel: TcxTextEdit;
    Label46: TLabel;
    Label48: TLabel;
    dbcbbNFSE_COD_CANCELAMENTO: TJvDBComboBox;
    btnAtualizaStatus: TcxButton;
    btnConsultarNFe: TcxButton;
    cxgrdbtblvwItensNSI_SEQUENCIA: TcxGridDBColumn;
    cxgrdbtblvwItensNSI_QUANTIDADE: TcxGridDBColumn;
    cxgrdbtblvwItensNSI_VALOR_UNITARIO: TcxGridDBColumn;
    cxgrdbtblvwItensNSI_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdbtblvwItensNSI_NCM: TcxGridDBColumn;
    cxgrdbtblvwItensNSI_TIPO_PRODUTO: TcxGridDBColumn;
    cxgrdbtblvwItensNSI_DESCRICAO: TcxGridDBColumn;
    cxgrdbtblvwItensPRD_CODIGO: TcxGridDBColumn;
    dbchkNS_MONTAR_DESCRICAO: TcxDBCheckBox;
    btnConfNFe: TBitBtn;
    btnVerificarProvedor: TSpeedButton;
    pnlEMissaoNFSe: TPanel;
    pnlInfCancelamento: TPanel;
    Label28: TLabel;
    Label29: TLabel;
    dbedtNFSE_USUARIO: TcxDBTextEdit;
    edtNomeUsuario: TcxTextEdit;
    pnlTopEmissao: TPanel;
    Label52: TLabel;
    Label44: TLabel;
    dbedtNFSE_PROTOCOLO_AUT: TcxDBTextEdit;
    dbedtNFSE_COD_VERIFICACAO: TcxDBTextEdit;
    grpMsgRetorno: TGroupBox;
    dbmmoNFSE_MSG_RETORNO: TcxDBMemo;
    Label27: TLabel;
    dbedtNFSE_CAMINHO_XML: TcxDBTextEdit;
    Label47: TLabel;
    dbedtNFSE_LINK: TJvDBComboEdit;
    Label40: TLabel;
    dbedtNS_DEST_INSC_MUNICIPAL: TcxDBTextEdit;
    tsLog: TTabSheet;
    memoLog: TMemo;
    btnConsultaLote: TcxButton;
    Label49: TLabel;
    dbedtNFSE_ID: TcxDBTextEdit;
    btnConsultarPorNumero: TcxButton;
    pgcTributos: TPageControl;
    tsInfTrib: TTabSheet;
    tsReformaTrib: TTabSheet;
    pnlInfTrib: TPanel;
    grpOutras: TGroupBox;
    Label1: TLabel;
    Label13: TLabel;
    Label25: TLabel;
    Label26: TLabel;
    dbcbbNS_EXIGIBILIDADE_ISS: TJvDBComboBox;
    dbcbbNS_REGIME_TRIBUTACAO: TJvDBComboBox;
    dbedtNS_NR_PROCESSO: TcxDBTextEdit;
    dbcbbNS_RESP_RETENCAO: TJvDBComboBox;
    dbchkNS_INCENTIVADOR_CULTURAL: TcxDBCheckBox;
    GroupBox1: TGroupBox;
    Label23: TLabel;
    Label24: TLabel;
    dbedtNS_ALIQ_ISS: TJvDBCalcEdit;
    dbedtNS_VALOR_ISS: TJvDBCalcEdit;
    dbchkNS_ISS_RETIDO: TcxDBCheckBox;
    grpPIS: TGroupBox;
    Label134: TLabel;
    Label135: TLabel;
    dbedtNS_ALIQ_PIS: TJvDBCalcEdit;
    dbedtNS_VALOR_PIS: TJvDBCalcEdit;
    dbchkNS_PIS_RETIDO: TcxDBCheckBox;
    grpCOFINS: TGroupBox;
    Label132: TLabel;
    Label133: TLabel;
    dbedtNS_ALIQ_COFINS: TJvDBCalcEdit;
    dbedtNS_VALOR_COFINS: TJvDBCalcEdit;
    dbchkNS_COFINS_RETIDO: TcxDBCheckBox;
    grpIR: TGroupBox;
    Label130: TLabel;
    Label131: TLabel;
    dbedtNS_ALIQ_IR: TJvDBCalcEdit;
    dbedtNS_VALOR_IR: TJvDBCalcEdit;
    dbchkNS_IR_RETIDO: TcxDBCheckBox;
    grpINSS: TGroupBox;
    Label121: TLabel;
    Label127: TLabel;
    dbedtNS_ALIQ_INSS: TJvDBCalcEdit;
    dbedtNS_VALOR_INSS: TJvDBCalcEdit;
    dbchkNS_INSS_RETIDO: TcxDBCheckBox;
    grpCSLL: TGroupBox;
    Label128: TLabel;
    Label129: TLabel;
    dbedtNS_ALIQ_CSLL: TJvDBCalcEdit;
    dbedtNS_VALOR_CSLL: TJvDBCalcEdit;
    dbchkNS_CSLL_RETIDO: TcxDBCheckBox;
    grpImpostoServico: TGroupBox;
    Label8: TLabel;
    Label10: TLabel;
    Label16: TLabel;
    Label18: TLabel;
    Label20: TLabel;
    Label12: TLabel;
    Label105: TLabel;
    dbedtNS_VALOR_BC_ISS: TJvDBCalcEdit;
    dbedtNS_VALOR_DEDUCOES: TJvDBCalcEdit;
    dbedtNS_VALOR_DESC_CONDIC: TJvDBCalcEdit;
    dbedtNS_VALOR_DESC_INCOND: TJvDBCalcEdit;
    dbedtNS_VALOR_TOTAL: TJvDBCalcEdit;
    dbedtNS_VALOR_OUT_RETENCOES: TJvDBCalcEdit;
    dbchkNS_CALCULAR_MANUAL: TcxDBCheckBox;
    dbedtNS_ALIQ_DEDUCAO: TJvDBCalcEdit;
    Panel6: TPanel;
    grpServico: TGroupBox;
    Label4: TLabel;
    Label5: TLabel;
    Label11: TLabel;
    btnIncluirCidade: TSpeedButton;
    btnAlterarCidade: TSpeedButton;
    Label6: TLabel;
    btnIncluirCidIncidencia: TSpeedButton;
    btnAlterarCidIncidencia: TSpeedButton;
    Label9: TLabel;
    Label30: TLabel;
    Label36: TLabel;
    dbedtNS_SERVICO_COD_MUNICIPAL: TcxDBTextEdit;
    dbcbbNS_CIDADE_SERVICO: TcxDBLookupComboBox;
    dbedtNS_CIDADE_SERVICO: TJvDBComboEdit;
    dbcbbNS_CIDADE_INCIDENCIA: TcxDBLookupComboBox;
    dbedtNS_CIDADE_INCIDENCIA: TJvDBComboEdit;
    dbedtNS_VALOR_SERVICOS: TJvDBCalcEdit;
    dbedtNS_SERVICO_COD_NACIONAL: TJvDBComboEdit;
    edtDescricaoNCM: TcxTextEdit;
    dbedtNS_SERVICO_CNAE: TcxDBTextEdit;
    dbedtNS_NBS: TJvDBComboEdit;
    edtDescricaoNBS: TcxTextEdit;
    pgcDescricao: TPageControl;
    tsDescricao: TTabSheet;
    dbmmoNS_SERVICO_DESCRICAO: TcxDBMemo;
    tsOutrasInf: TTabSheet;
    cxdbmemNS_OUTRAS_INFORMACOES: TcxDBMemo;
    Panel1: TPanel;
    pgcIBSCBS: TPageControl;
    tsIBSCBS: TTabSheet;
    Panel2: TPanel;
    pnlPresumido: TPanel;
    GroupBox17: TGroupBox;
    Label282: TLabel;
    Label283: TLabel;
    Label284: TLabel;
    Label285: TLabel;
    Label286: TLabel;
    Label287: TLabel;
    JvDBCalcEdit76: TJvDBCalcEdit;
    dbedtNST_CPRES_COD: TJvDBComboEdit;
    JvDBCalcEdit77: TJvDBCalcEdit;
    JvDBCalcEdit78: TJvDBCalcEdit;
    dbedtNFT_CBS_CPRES_ALIQ: TJvDBCalcEdit;
    dbedtNFT_CBS_CPRES_VALOR: TJvDBCalcEdit;
    tsTribregular: TTabSheet;
    pnlTribreg: TPanel;
    GroupBox6: TGroupBox;
    Label204: TLabel;
    Label205: TLabel;
    Label206: TLabel;
    dbedtNFT_REG_CLASS_TRIB: TJvDBComboEdit;
    dbedtNFT_REG_CST: TJvDBComboEdit;
    dbcbbNFT_REG_CST: TcxDBLookupComboBox;
    cxMemo1: TcxMemo;
    pnlTribRegIBSCBS: TPanel;
    GroupBox7: TGroupBox;
    Label207: TLabel;
    Label213: TLabel;
    dbedtNFT_REG_CBS_ALIQ: TJvDBCalcEdit;
    dbedtNFT_REG_CBS_VALOR: TJvDBCalcEdit;
    GroupBox8: TGroupBox;
    Label208: TLabel;
    Label209: TLabel;
    dbedtNFT_REG_IBS_UF_ALIQ: TJvDBCalcEdit;
    dbedtNFT_REG_IBS_UF_VALOR: TJvDBCalcEdit;
    GroupBox10: TGroupBox;
    Label210: TLabel;
    Label211: TLabel;
    dbedtNFT_REG_IBS_MUN_ALIQ: TJvDBCalcEdit;
    dbedtNFT_REG_IBS_MUN_VALOR: TJvDBCalcEdit;
    tsCompraGov: TTabSheet;
    pnlCompraGov: TPanel;
    Panel10: TPanel;
    GroupBox18: TGroupBox;
    Label203: TLabel;
    Label212: TLabel;
    dbedtNFT_GOV_CBS_ALIQ: TJvDBCalcEdit;
    dbedtNFT_GOV_CBS_VALOR: TJvDBCalcEdit;
    GroupBox19: TGroupBox;
    Label214: TLabel;
    Label215: TLabel;
    dbedtNFT_GOV_IBS_UF_ALIQ: TJvDBCalcEdit;
    dbedtNFT_GOV_IBS_UF_VALOR: TJvDBCalcEdit;
    GroupBox20: TGroupBox;
    Label216: TLabel;
    Label217: TLabel;
    dbedtNFT_GOV_IBS_MUN_ALIQ: TJvDBCalcEdit;
    dbedtNFT_GOV_IBS_MUN_VALOR: TJvDBCalcEdit;
    tsRegras: TTabSheet;
    pnlREgras: TPanel;
    Label236: TLabel;
    Label237: TLabel;
    dbedtNS_REGRA_NAT2: TcxDBTextEdit;
    btnAlterarRegra: TcxButton;
    dbedtNS_REGRA_APLICADA: TcxDBTextEdit;
    GroupBox4: TGroupBox;
    mmoDescricaoClassTrib: TcxMemo;
    pnlEsq: TPanel;
    GroupBox12: TGroupBox;
    Label243: TLabel;
    Label244: TLabel;
    Label245: TLabel;
    Label246: TLabel;
    Label248: TLabel;
    Label249: TLabel;
    dbedtNFT_CBS_ALIQ: TJvDBCalcEdit;
    dbedtNFT_CBS_DIF_ALIQ: TJvDBCalcEdit;
    dbedtNFT_CBS_RED: TJvDBCalcEdit;
    dbedtNFT_CBS_EFET_ALIQ: TJvDBCalcEdit;
    dbedtNFT_CBS_DIF_VALOR: TJvDBCalcEdit;
    dbedtNFT_CBS_VALOR: TJvDBCalcEdit;
    GroupBox13: TGroupBox;
    Label250: TLabel;
    Label251: TLabel;
    Label252: TLabel;
    Label253: TLabel;
    Label255: TLabel;
    Label256: TLabel;
    dbedtNFT_IBS_MUN_ALIQ: TJvDBCalcEdit;
    dbedtNFT_IBS_MUN_DIF_ALIQ: TJvDBCalcEdit;
    dbedtNFT_IBS_MUN_RED: TJvDBCalcEdit;
    dbedtNFT_IBS_MUN_EFET_ALIQ: TJvDBCalcEdit;
    dbedtNFT_IBS_MUN_DIF_VALOR: TJvDBCalcEdit;
    dbedtNFT_IBS_MUN_VALOR: TJvDBCalcEdit;
    Label279: TLabel;
    Label280: TLabel;
    dbedtNFT_IBS_CPRES_ALIQ: TJvDBCalcEdit;
    dbedtNFT_IBS_CPRES_VALOR: TJvDBCalcEdit;
    Label188: TLabel;
    Label189: TLabel;
    Label190: TLabel;
    edtCSTDescricao: TcxTextEdit;
    Label238: TLabel;
    dbedtNST_IBS_CBS_CST: TcxDBTextEdit;
    dbedtNST_IBS_CBS_CLASS_TRIB: TJvDBComboEdit;
    Label201: TLabel;
    dbedtNST_IBS_CBS_BC: TJvDBCalcEdit;
    dbedtNS_REGRA_NAT: TJvDBComboEdit;
    GroupBox14: TGroupBox;
    Label257: TLabel;
    Label258: TLabel;
    Label259: TLabel;
    Label260: TLabel;
    Label262: TLabel;
    Label263: TLabel;
    dbedtNFT_IBS_UF_ALIQ: TJvDBCalcEdit;
    dbedtNFT_IBS_UF_DIF_ALIQ: TJvDBCalcEdit;
    dbedtNFT_IBS_UF_RED: TJvDBCalcEdit;
    dbedtNFT_IBS_UF_EFET_ALIQ: TJvDBCalcEdit;
    dbedtNFT_IBS_UF_DIF_VALOR: TJvDBCalcEdit;
    dbedtNFT_IBS_UF_VALOR: TJvDBCalcEdit;
    Panel40: TPanel;
    Label187: TLabel;
    Label7: TLabel;
    btnIncluirIndOp: TSpeedButton;
    btnAlterarIndOp: TSpeedButton;
    dbedtNST_IND_OPERACAO: TJvDBComboEdit;
    edtIndOpDescricao: TcxTextEdit;
    btnCancelarNFePadraoNacional: TBitBtn;
    tsObra: TTabSheet;
    Panel3: TPanel;
    Label50: TLabel;
    cxDBTextEdit1: TcxDBTextEdit;
    Label53: TLabel;
    cxDBTextEdit2: TcxDBTextEdit;
    Label54: TLabel;
    cxDBTextEdit3: TcxDBTextEdit;
    Label55: TLabel;
    cxDBTextEdit4: TcxDBTextEdit;
    Label56: TLabel;
    cxDBTextEdit5: TcxDBTextEdit;
    Label58: TLabel;
    cxDBTextEdit6: TcxDBTextEdit;
    Label59: TLabel;
    cxDBTextEdit7: TcxDBTextEdit;
    Label60: TLabel;
    cxDBTextEdit8: TcxDBTextEdit;
    Label61: TLabel;
    JvDBComboBox1: TJvDBComboBox;
    gpObraEndereco: TGroupBox;
    Label62: TLabel;
    JvDBComboBox2: TJvDBComboBox;
    Label63: TLabel;
    JvDBComboBox3: TJvDBComboBox;
    Label64: TLabel;
    cxDBTextEdit9: TcxDBTextEdit;
    Label65: TLabel;
    cxDBTextEdit10: TcxDBTextEdit;
    Label66: TLabel;
    cxDBTextEdit11: TcxDBTextEdit;
    Label67: TLabel;
    Label68: TLabel;
    cxDBTextEdit12: TcxDBTextEdit;
    Label69: TLabel;
    cxDBTextEdit13: TcxDBTextEdit;
    Label70: TLabel;
    dbedtNS_CIDADE_OBRA: TJvDBComboEdit;
    cxDBTextEdit14: TcxDBTextEdit;
    Label73: TLabel;
    cxDBTextEdit15: TcxDBTextEdit;
    Label74: TLabel;
    cxDBTextEdit16: TcxDBTextEdit;
    Label75: TLabel;
    cxDBTextEdit17: TcxDBTextEdit;
    Label78: TLabel;
    cxDBTextEdit18: TcxDBTextEdit;
    Label79: TLabel;
    dbedtREC_DT_EMISSAO: TJvDBDateEdit;
    Label80: TLabel;
    cxDBTextEdit19: TcxDBTextEdit;
    dbcbbNF_ENTE_GOV: TJvDBComboBox;
    Label81: TLabel;
    edtRazaoSocial: TcxTextEdit;
    edtDescricaoNatOp: TcxTextEdit;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure dbedtNS_PESSOAExit(Sender: TObject);
    procedure dbedtNS_PESSOAButtonClick(Sender: TObject);
    procedure dbedtNS_NATUREZA_OPERACAOExit(Sender: TObject);
    procedure dbedtNS_NATUREZA_OPERACAOButtonClick(Sender: TObject);
    procedure dbedtNS_CIDADE_SERVICOExit(Sender: TObject);
    procedure dbedtNS_CIDADE_INCIDENCIAExit(Sender: TObject);
    procedure dbedtNS_CIDADE_SERVICOButtonClick(Sender: TObject);
    procedure dbedtNS_CIDADE_INCIDENCIAButtonClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure dbedtNS_VALOR_SERVICOSExit(Sender: TObject);
    procedure dbedtNS_VALOR_DEDUCOESExit(Sender: TObject);
    procedure dbedtNS_VALOR_DESC_INCONDExit(Sender: TObject);
    procedure dbedtNS_ALIQ_ISSExit(Sender: TObject);
    procedure dbedtNS_VALOR_DESC_CONDICExit(Sender: TObject);
    procedure dbedtNS_NUMERO_RPSButtonClick(Sender: TObject);
    procedure dbedtNS_NUMERO_RPSKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnIncluirCidadeClick(Sender: TObject);
    procedure btnIncluirCidIncidenciaClick(Sender: TObject);
    procedure btnAlterarCidadeClick(Sender: TObject);
    procedure btnAlterarCidIncidenciaClick(Sender: TObject);
    procedure btnIncluirNatOpClick(Sender: TObject);
    procedure btnAlterarNatOpClick(Sender: TObject);
    procedure btnIncluirPessoaClick(Sender: TObject);
    procedure btnAlterarPessoaClick(Sender: TObject);
    procedure btnTransmitirClick(Sender: TObject);
    procedure btnEnviarEmailClick(Sender: TObject);
    procedure btnImprimirClick(Sender: TObject);
    procedure btnConsultarNFeClick(Sender: TObject);
    procedure pgcNFeChange(Sender: TObject);
    procedure btnCancelarNFeClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnAtualizaStatusClick(Sender: TObject);
    procedure dbedtNS_ALIQ_PISExit(Sender: TObject);
    procedure dbedtNS_VALOR_PISExit(Sender: TObject);
    procedure dbchkNS_PIS_RETIDOPropertiesEditValueChanged(Sender: TObject);
    procedure dbchkNS_ISS_RETIDOPropertiesEditValueChanged(Sender: TObject);
    procedure dbchkNS_IR_RETIDOPropertiesEditValueChanged(Sender: TObject);
    procedure dbchkNS_COFINS_RETIDOPropertiesEditValueChanged(Sender: TObject);
    procedure dbchkNS_INSS_RETIDOPropertiesEditValueChanged(Sender: TObject);
    procedure dbchkNS_CSLL_RETIDOPropertiesEditValueChanged(Sender: TObject);
    procedure dbedtNS_VALOR_OUT_RETENCOESExit(Sender: TObject);
    procedure dbedtNS_VALOR_ISSExit(Sender: TObject);
    procedure dbedtNS_VALOR_COFINSExit(Sender: TObject);
    procedure dbedtNS_ALIQ_COFINSExit(Sender: TObject);
    procedure dbedtNS_ALIQ_IRExit(Sender: TObject);
    procedure dbedtNS_VALOR_IRExit(Sender: TObject);
    procedure dbedtNS_ALIQ_INSSExit(Sender: TObject);
    procedure dbedtNS_VALOR_INSSExit(Sender: TObject);
    procedure dbedtNS_ALIQ_CSLLExit(Sender: TObject);
    procedure dbedtNS_VALOR_CSLLExit(Sender: TObject);
    procedure dbchkNS_CALCULAR_MANUALPropertiesEditValueChanged(
      Sender: TObject);
    procedure dbedtNS_VALOR_BC_ISSExit(Sender: TObject);
    procedure btnVisualizarItemClick(Sender: TObject);
    procedure btnIncluirItemClick(Sender: TObject);
    procedure btnAlterarItemClick(Sender: TObject);
    procedure btnExcluirItemClick(Sender: TObject);
    procedure dbedtNS_SERVICO_COD_NACIONALButtonClick(Sender: TObject);
    procedure dbedtNS_SERVICO_COD_NACIONALExit(Sender: TObject);
    procedure dbchkNS_MONTAR_DESCRICAOPropertiesEditValueChanged(
      Sender: TObject);
    procedure pgcManutencaoChange(Sender: TObject);
    procedure dbedtNFSE_LINKButtonClick(Sender: TObject);
    procedure btnVerificarProvedorClick(Sender: TObject);
    procedure btnPreVisualizarClick(Sender: TObject);
    procedure dbedtNS_NBSButtonClick(Sender: TObject);
    procedure dbedtNS_NBSExit(Sender: TObject);
    procedure btnConfNFeClick(Sender: TObject);
    procedure btnConsultaLoteClick(Sender: TObject);
    procedure btnConsultarPorNumeroClick(Sender: TObject);
    procedure dbedtNS_ALIQ_DEDUCAOExit(Sender: TObject);
    procedure dbedtNS_REGRA_NATButtonClick(Sender: TObject);
    procedure dbedtNS_REGRA_NATExit(Sender: TObject);
    procedure dbedtNST_IBS_CBS_CLASS_TRIBExit(Sender: TObject);
    procedure dbedtNST_IBS_CBS_CLASS_TRIBButtonClick(Sender: TObject);
    procedure dbedtNST_IND_OPERACAOButtonClick(Sender: TObject);
    procedure dbedtNST_IND_OPERACAOExit(Sender: TObject);
    procedure btnIncluirIndOpClick(Sender: TObject);
    procedure btnAlterarIndOpClick(Sender: TObject);
    procedure btnCancelarNFePadraoNacionalClick(Sender: TObject);
    procedure dbedtNS_CIDADE_OBRAButtonClick(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string; pSituacao: string): Boolean;
    procedure AjustarControlesTela(pSituacao: String);
    procedure VerificarProvedor();
    procedure CarregarDadosNatOp();
    procedure CarregarDadosCliente;
    procedure CarregarDadosCidadeServico;
    procedure CarregarDadosCidadeIncidencia;
    procedure CarregarDadosUsuarioNFE;
    procedure CarregarDadosUsuarioCancel;
    procedure CarregarDadosLC116();
    procedure CarregarDadosNBS();
    procedure CarregarDadosRegraTributaria();
    procedure CarregarDadosClassTrib();
    procedure CarregarDadosIndOperacao();
    procedure AbrirManutencaoItem(pAcao: string);
    procedure MostrarMsgAlerta(pMsg: String);
    procedure PreencherLog(aMetodo: TMetodo);
    procedure PreencherLogTransmissao();
    procedure PreecherLogConsultarPorRPS();
    procedure CarregarDadosCidadeObra;

    var
      vNaturezaOperacao: TNaturezaOperacao;
      vNotaPreenchida, vComponenteConfigurado, vStatusVerificado: Boolean;
      vClassTrib: TClassTrib;
  public
    procedure ConsultaAtualiza(Sender: TObject);
    { Public declarations }
  end;

var
  FrmManNotaFiscalServico: TFrmManNotaFiscalServico;

implementation

{$R *.dfm}

uses UClassNotaFiscalServico, UClassGlobal, UClassNFSe, UManCidade,
  UManNaturezaOperacao, UManCliente, ULoadingNFe, UDMNFSe, UClassUsuario,
  UManNotaFiscalServicoItem, UMsgAlerta, UClassRegistroUtilizado, UManEmpresa,
  UClassNFSeX, UClassRegraTributaria, UClassNotaFiscalServicoTrib,
  UClassIndOperacao, UClassNFSePadraoNacional;

procedure TFrmManNotaFiscalServico.AbrirManutencaoItem(pAcao: string);
var
  vAberturaItem: TParametro;
  registro: TBookmark;
begin
  if (DMNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEM.RecordCount = 0) and (pAcao <> 'I') then
    Exit;
  try
    vAberturaItem.pInteger01 := DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ID.AsInteger;
    vAberturaItem.pInteger02 := DMNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMNSI_SEQUENCIA.AsInteger;
    FrmManNotaFiscalServicoItem := TFrmManNotaFiscalServicoItem.Create(Self, pAcao, vAberturaItem);
    FrmManNotaFiscalServicoItem.ShowModal;
  finally
    FrmManNotaFiscalServicoItem.Release;
  end;
  DMNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEM.Refresh;
  if (pAcao = 'I') then
    DMNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEM.Last;

  UClassNotaFiscalServico.CalcularValorNotaFiscal(Acao);
  AjustarControlesTela('ITENS');
end;

procedure TFrmManNotaFiscalServico.AjustarControlesTela(pSituacao: String);
begin
  pnlDados.Enabled := True;
  // Dados Principais
  pnlDadosPrincipais.Enabled := ((Acao = 'I') or (Acao = 'A') or (Acao = 'DP')) and (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_STATUS_NFSE.AsString <> 'T');
//  pnlFormaPagto.Enabled := ((Acao = 'I') or (Acao = 'A')) and (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_STATUS_NFSE.AsString <> 'T');

  if (TGlobal.GetInstance.EmpnGeralFormaEmissao = 3) then
    grpStatus.Caption := 'Status de Serviço SEFAZ - SCAN'
  else
    grpStatus.Caption := 'Status de Serviço SEFAZ - '+TGlobal.GetInstance.EmpnWsUf;

  dbedtNS_VALOR_SERVICOS.Enabled := not(DMNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEM.RecordCount > 0);
  dbmmoNS_SERVICO_DESCRICAO.Properties.ReadOnly := (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_MONTAR_DESCRICAO.AsString = 'S');

  if (pSituacao = 'SHOW') then
  begin
    vNotaPreenchida := False;
    vComponenteConfigurado := False;
    pgcTributos.TabIndex := 0;
    pgcIBSCBS.TabIndex := 0;
    // Habilitar aba de auditoria se Usuário tiver acesso ao formulário de Movimentação de Auditoria
    tsAuditoria.TabVisible := TGlobal.GetInstance.HabilitarFuncoesForm('act_Mov_Auditoria').pNomeAcao <> EmptyStr;
    vStatusVerificado := False;
    pgcManutencao.ActivePage := tsDadosPrincipais;

    if (Acao <> 'I') then
      CarregarDadosNatOp;

    CarregarDadosCliente;
    CarregarDadosCidadeServico;
    CarregarDadosCidadeIncidencia;
    CarregarDadosRegraTributaria;
    CarregarDadosLC116;
    CarregarDadosNBS;

    if (Acao = 'DP') then
      dbedtNS_NUMERO_RPSButtonClick(Self);

    dbedtNS_VALOR_BC_ISS.Enabled := DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_CALCULAR_MANUAL.AsString = 'S';
    dbedtNS_VALOR_TOTAL.Enabled := DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_CALCULAR_MANUAL.AsString = 'S';
    dbedtNS_NATUREZA_OPERACAO.Enabled := not(DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_NUMERO_RPS.AsInteger > 0);

    dbedtNS_SERIE.Enabled := not(DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_NUMERO_RPS.AsInteger > 0);
    dbedtNS_NUMERO_RPS.Enabled := not(DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_NUMERO_RPS.AsInteger > 0);

    if (Acao = 'I') then
      dbedtNS_NATUREZA_OPERACAO.SetFocus
    else
    if (Acao = 'A') or (Acao = 'DP') then
      dbedtNS_SERVICO_COD_NACIONAL.SetFocus
    else
    if (Acao = 'NFE') then
    begin
      AjustarControlesTela('NFE');
      tsNFSE.TabVisible := True;
      pgcManutencao.ActivePageIndex := tsNFSE.PageIndex;
    end;
    pgcNFe.ActivePageIndex := tsEmissaoNFe.PageIndex;
  end
  else
  if (pSituacao = 'NAT.OP') then
  begin
    dbedtNS_NATUREZA_OPERACAO.Enabled := not(DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_NUMERO_RPS.AsInteger > 0);
    dbedtNS_SERIE.Enabled    := True;
    dbedtNS_NUMERO_RPS.Enabled   := True;
    grpCliente.Enabled       := True;
  end
  else
  if (pSituacao = 'ITENS') then
  begin
    pgcManutencao.ActivePageIndex := tsItens.PageIndex;
    // Itens
    btnIncluirItem.Visible  := ((Acao = 'I') or (Acao = 'A') or (Acao = 'DP'));
    btnAlterarItem.Visible  := ((Acao = 'I') or (Acao = 'A') or (Acao = 'DP'));
    btnExcluirItem.Visible  := ((Acao = 'I') or (Acao = 'A') or (Acao = 'DP'));
    cxgrdItensNotaFiscal.SetFocus;
  end
  else
  if (pSituacao = 'FINANCEIRO') then
  begin
//    pgcManutencao.ActivePage := tsFinanceiro;
//    pgcFinanceiro.ActivePage := tsRecebimentos;
//    pnlReceber.Visible := False;
//    edtValor.value := 0;
//    edtConta.clear;
//    edtConta.Enabled := False;
//    cbbConta.Enabled := False;
//    btnParcelar.Visible := ((Acao = 'I') or (Acao = 'A'));
//    btnLimparFinanceiro.Visible := ((Acao = 'I') or (Acao = 'A'));
//    btnParcelar.Enabled := (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL_RECEBER.AsCurrency > DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_TOTAL_FINANCEIRO.AsCurrency);
//    btnReceber.Enabled := btnParcelar.Enabled;
//    btnExcluirValor.Enabled := btnParcelar.Enabled;
//    dbedtNF_FORMA_PAGTO.Enabled := ((Acao = 'I') or (Acao = 'A')) and (DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.RecordCount = 0);
//    dbcbbNF_FORMA_PAGTO.Enabled := dbedtNF_FORMA_PAGTO.Enabled;
//
////    btnFaturar.Enabled := dbedtNF_FORMA_PAGTO.Enabled;
//    if (dbedtNF_FORMA_PAGTO.Enabled) then
//      dbedtNF_FORMA_PAGTO.SetFocus
//    else
//      cxgrdRecebimentos.SetFocus;
//
//    pnlDadosPrincipais.Enabled := False;
//    btnAlterarCheque.Visible := False;
//    btnAlterarMovCaixa.Visible := False;
//    btnAlterarMovBancaria.Visible := False;
  end
  else
  if (pSituacao = 'FORMA.PAGTO') then
  begin
//    pnlReceber.Visible := ((Acao = 'I') or (Acao = 'A')) and (vFormaPagto.FpgEntrada = 'S');
//    btnParcelar.Enabled := not((vFormaPagto.FpgEntrada = 'S') and (vFormaPagto.FpgNrParcelas <= 1));
//    //dbedtNF_VALOR_RECEBIDO_CARTAO.Enabled := (vFormaPagto.FpgEntrada = 'S');
//    btnVisualizarCheque.Enabled := (vFormaPagto.FpgEntrada = 'S');
//    btnAlterarCheque.Enabled := (vFormaPagto.FpgEntrada = 'S');
////    btnExcluirCheque.Enabled := (vFormaPagto.FpgEntrada = 'S');
//    dbedtNF_FORMA_PAGTO.Enabled := False;
//    dbcbbNF_FORMA_PAGTO.Enabled := False;
//    if (vFormaPagto.FpgEntrada = 'S') and (pnlReceber.Visible)then
//      cbbEspecieMoeda.SetFocus
//    else
//    if (btnParcelar.Enabled) then
//      btnParcelar.SetFocus;
//
//    pnlDadosPrincipais.Enabled := False;
//    btnIncluirItem.Enabled := False;
//    btnAlterarItem.Enabled := False;
//    btnExcluirItem.Enabled := False;
  end
  else
  if (pSituacao = 'RECEBER') then
  begin
//    edtValor.value := 0;
//    edtConta.clear;
//    edtConta.Enabled := False;
//    cbbConta.Enabled := False;
//    cbbConta.Clear;
//    cbbEspecieMoeda.Clear;
//    cbbEspecieMoeda.SetFocus;
//    btnParcelar.Enabled := (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL_RECEBER.AsCurrency > DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_TOTAL_FINANCEIRO.AsCurrency);
//    btnReceber.Enabled := btnParcelar.Enabled;
//    btnExcluirValor.Enabled := btnParcelar.Enabled;
  end
  else
  if (pSituacao = 'MOEDA') then
  begin
//    edtValor.value := 0;
//    edtConta.clear;
//    cbbConta.Clear;
//    edtConta.Enabled := ((DMNotaFiscalEmitida.fdqryPESQUISAR_ESPECIE_MOEDAESP_MOVIMENTAR.AsString = 'CX') or (DMNotaFiscalEmitida.fdqryPESQUISAR_ESPECIE_MOEDAESP_MOVIMENTAR.AsString = 'CB'));
//    cbbConta.Enabled := edtConta.Enabled;
  end
  else
  if (pSituacao = 'NFE') then
  begin
    btnFechar.Visible := (Acao = 'NFE') or (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_STATUS_NFSE.AsString <> 'A');
    btnCancelar.Visible := not(btnFechar.Visible);

    try
      if (usarNFSeX) then
      begin
        if (not(vComponenteConfigurado)) then
          vComponenteConfigurado := UClassNFSeX.ConfigurarComponente();
      end
      else
      begin
        if (not(vComponenteConfigurado)) then
          vComponenteConfigurado := UClassNFSe.ConfigurarComponente();
      end;
      VerificarProvedor;
    except
      on E : Exception do
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message +#13+'Controles não serão habilitados.', nil), mtInformation, [mbOK], 0);
      end;
    end;

    pnlControlesEmissaoNFe.Enabled := (vComponenteConfigurado);
    pnlControlesConsultarNFe.Enabled := (vComponenteConfigurado);
    pnlControlesCancelarNFe.Enabled := (vComponenteConfigurado);

    // Emissão NF-e
    btnTransmitir.Enabled  := ((DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_STATUS_NFSE.AsString = 'A') or (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_STATUS_NFSE.AsString = 'S'))  and (vComponenteConfigurado);
    btnEnviarEmail.Enabled := (Acao = 'NFE') and (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_STATUS_NFSE.AsString = 'T') and (vComponenteConfigurado);
    btnPreVisualizar.Enabled := ((DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_STATUS_NFSE.AsString = 'A') or (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_STATUS_NFSE.AsString = 'S'))  and (vComponenteConfigurado);

    // Painel de Consulta
    btnAtualizaStatus.Enabled := False;
    // Painel de Cancelamento de NF-e
    btnCancelarNFe.Enabled := (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_STATUS_NFSE.AsString = 'T') and (vComponenteConfigurado);
    mmoMotivoCancelamento.Properties.ReadOnly := not (btnCancelarNFe.Enabled);
    dbcbbNFSE_COD_CANCELAMENTO.Enabled := (btnCancelarNFe.Enabled);

    CarregarDadosUsuarioNFE;
    CarregarDadosUsuarioCancel;
    CarregarDadosCliente;
    CarregarDadosCidadeServico;
    CarregarDadosCidadeIncidencia;
    CarregarDadosRegraTributaria;
    CarregarDadosLC116;
    CarregarDadosNBS;
  end;
end;

procedure TFrmManNotaFiscalServico.btnAlterarCidadeClick(Sender: TObject);
var
  vAberturaEnd: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_CIDADE_SERVICO.AsInteger > 0))then
    Exit;
  vAberturaEnd.pInteger01 := DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_CIDADE_SERVICO.AsInteger;
  try
    FrmManCidade := TFrmManCidade.Create(Self, 'A', vAberturaEnd);
    if (FrmManCidade.ShowModal = mrOk) then
      CarregarDadosCidadeServico;
  finally
    FrmManCidade.Release;
    UClassNotaFiscalServico.AbrirQueryLookups(Acao);
    dbedtNS_CIDADE_SERVICO.SetFocus;
  end;
end;

procedure TFrmManNotaFiscalServico.btnAlterarCidIncidenciaClick(
  Sender: TObject);
var
  vAberturaEnd: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_CIDADE_INCIDENCIA.AsInteger > 0))then
    Exit;
  vAberturaEnd.pInteger01 := DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_CIDADE_INCIDENCIA.AsInteger;
  try
    FrmManCidade := TFrmManCidade.Create(Self, 'A', vAberturaEnd);
    if (FrmManCidade.ShowModal = mrOk) then
      CarregarDadosCidadeIncidencia;
  finally
    FrmManCidade.Release;
    UClassNotaFiscalServico.AbrirQueryLookups(Acao);
    dbedtNS_CIDADE_INCIDENCIA.SetFocus;
  end;
end;

procedure TFrmManNotaFiscalServico.btnAlterarIndOpClick(Sender: TObject);
var
  vAberturaRegra: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_IND_OPERACAO.AsString = EmptyStr) then
    Exit;
  InitParametro(vAberturaRegra);
  vAberturaRegra.pString01 := DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_IND_OPERACAO.AsString;
  TIndOperacaoController.AbrirManutencao(Self, 'A', vAberturaRegra);
end;

procedure TFrmManNotaFiscalServico.btnAlterarItemClick(Sender: TObject);
begin
  inherited;
  AbrirManutencaoItem('A');
end;

procedure TFrmManNotaFiscalServico.btnAlterarNatOpClick(Sender: TObject);
var
  vAbertura: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_NATUREZA_OPERACAO.AsInteger > 0))then
    Exit;
  vAbertura.pInteger01 := DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_NATUREZA_OPERACAO.AsInteger;
  try
    FrmManNaturezaOperacao := TFrmManNaturezaOperacao.Create(Self, 'A', vAbertura);
    FrmManNaturezaOperacao.ShowModal;
  finally
    FrmManNaturezaOperacao.Release;
  end;
  UClassNotaFiscalServico.AbrirQueryLookups(Acao);
end;

procedure TFrmManNotaFiscalServico.btnAlterarPessoaClick(Sender: TObject);
var
  vAberturaCliente: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_PESSOA.AsInteger > 0))then
    Exit;
  vAberturaCliente.pInteger01 := DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_PESSOA.AsInteger;
  vAberturaCliente.pString01  := 'CLIENTE';
  try
    FrmManCliente := TFrmManCliente.Create(Self, 'A', vAberturaCliente);
    FrmManCliente.ShowModal;
  finally
    FrmManCliente.Release;
  end;
  UClassNotaFiscalServico.AbrirQueryLookups(Acao);
  CarregarDadosCliente;
end;

procedure TFrmManNotaFiscalServico.btnAtualizaStatusClick(Sender: TObject);
begin
  inherited;
  try
    // Verificar se Conponente esta Configurado
    if (usarNFSeX) then
    begin
      if not(vComponenteConfigurado) then
        vComponenteConfigurado := UClassNFSeX.ConfigurarComponente();
    end
    else
    begin
      if not(vComponenteConfigurado) then
        vComponenteConfigurado := UClassNFSe.ConfigurarComponente();
    end;

    //Tela de Aguarde
    FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'ATUALIZANDO SITUAÇÃO DA NFS-e', 'P');
    try
      // Consultar Situação na SEFAZ NF-e
      UClassNotaFiscalServico.AtualizarDadosNFSe();
    finally
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICO.Refresh;
      DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSE.Refresh;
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

procedure TFrmManNotaFiscalServico.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'I') or (Acao = 'DP')) and
       (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' da Nota Fiscal de Serviço', mtConfirmation, mbYesNo, 0) = mrNo))
    then
      Exit;

    UClassNotaFiscalServico.FinalizarCadastro('CAN', Acao);

    ModalResult := mrCancel;
  except
    on E : Exception do
    begin
      podeFechar := False;
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalServico.btnCancelarNFeClick(Sender: TObject);
var
  vXML, vNumero, vSerie: String;
begin
  inherited;
  try
    try
      // Verificar se Conponente esta Configurado
      if (usarNFSeX) then
      begin
        if not(vComponenteConfigurado) then
          vComponenteConfigurado := UClassNFSeX.ConfigurarComponente();
      end
      else
      begin
        if not(vComponenteConfigurado) then
          vComponenteConfigurado := UClassNFSe.ConfigurarComponente();
      end;

      // Validar Motivo do cancelamento
      if not(DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSENFSE_COD_CANCELAMENTO.AsInteger > 0) then
      begin
        dbcbbNFSE_COD_CANCELAMENTO.SetFocus;
        raise Exception.Create('É necessário informar o código do cancelamento.');
      end;

      if (DMNFSe.ACBrNFSeX.Configuracoes.Geral.Provedor in [ACBrNFSeXConversao.TnfseProvedor.proIPM, ACBrNFSeXConversao.TnfseProvedor.proSigISS]) then
      begin
        vNumero := DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_NUMERO.AsString;
        vSerie  := DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_SERIE.AsString;
      end
      else
      begin
        vNumero := EmptyStr;
        vSerie  := EmptyStr;
        vXML :=  DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSENFSE_XML.AsString;
        if (vXML = EmptyStr) then
        begin
          raise Exception.Create('NF-e não possui XML para Consulta');
        end;
      end;
      //Tela de Aguarde
      FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'CANCELANDO NF-e', 'C');
      try

        if (usarNFSeX) then
        begin
            // Cancelar NF-E passando XML e Motivo do Cancelamento
            UClassNFSeX.CancelarNFSe(DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ID.AsInteger,
                                    vXML,
                                    DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSENFSE_COD_CANCELAMENTO.AsString,
                                    mmoMotivoCancelamento.Text,
                                    DMNotaFiscalServico.fdtrnsNotaFiscalServico, vNumero, vSerie);
        end
        else
        begin
          UClassNFSe.CancelarNFSe(DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ID.AsInteger,
                                    vXML,
                                    DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSENFSE_COD_CANCELAMENTO.AsString,
                                    mmoMotivoCancelamento.Text,
                                    DMNotaFiscalServico.fdtrnsNotaFiscalServico);
        end;
      finally
        if (usarNFSeX) then
        begin
          PreencherLog(tmCancelarNFSe);
          if (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_STATUS_NFSE.AsString <> 'C') then
            pgcNFe.ActivePage := tsLog;
          DMNFSe.ACBrNFSeX.NotasFiscais.Clear;
        end;
        DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICO.Refresh;
        DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSE.Refresh;
        FrmLoadingNFe.Close;
        FreeAndNil(FrmLoadingNFe);
      end;
      if (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_STATUS_NFSE.AsString = 'C') then
        MessageDlg('NOTA CANCELADA COM SUCESSO !!!', mtInformation, [mbOk], 0);
    except
      on E: Exception do
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSE), mtWarning, [mbOk], 0);
      end;
    end;
  finally
    AjustarControlesTela('NFE');
  end;
end;

procedure TFrmManNotaFiscalServico.btnCancelarNFePadraoNacionalClick(
  Sender: TObject);
var
  vXML, vNumero, vSerie: String;
begin
  inherited;
  try
    try
      if not(vComponenteConfigurado) then
        vComponenteConfigurado := UClassNFSeX.ConfigurarComponente();

     vNumero := EmptyStr;
      vSerie  := EmptyStr;
      vXML :=  DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSENFSE_XML.AsString;
      //Tela de Aguarde
      FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'CANCELANDO NF-e', 'C');
      try
        TNFSePadraoNacional.CancelarNFSe(DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ID.AsInteger,
                                    vXML,
                                    DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSENFSE_COD_VERIFICACAO.AsString,
                                    DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSENFSE_COD_CANCELAMENTO.AsString,
                                    mmoMotivoCancelamento.Text,
                                    DMNotaFiscalServico.fdtrnsNotaFiscalServico);
      finally
        PreencherLog(tmCancelarNFSe);
        if (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_STATUS_NFSE.AsString <> 'C') then
          pgcNFe.ActivePage := tsLog;
        DMNFSe.ACBrNFSeX.NotasFiscais.Clear;

        DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICO.Refresh;
        DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSE.Refresh;
        FrmLoadingNFe.Close;
        FreeAndNil(FrmLoadingNFe);
      end;
      if (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_STATUS_NFSE.AsString = 'C') then
        MessageDlg('NOTA CANCELADA COM SUCESSO !!!', mtInformation, [mbOk], 0);
    except
      on E: Exception do
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSE), mtWarning, [mbOk], 0);
      end;
    end;
  finally
    AjustarControlesTela('NFE');
  end;
end;

procedure TFrmManNotaFiscalServico.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A') or (Acao = 'DP') ) and (not(ValidarCampos(mensagem, 'GRAVAR')))   then
      raise Exception.Create(mensagem);

    if ((Acao = 'E')and (MessageDlg('Deseja excluir a Nota Fiscal de Serviço?', mtConfirmation, mbYesNo, 0) <> mrYes)) then
        Exit;

    if (((Acao = 'I') or (Acao = 'DP')) and (MessageDlg('Tem certeza que deseja gravar a Nota Fiscal de Serviço?', mtConfirmation, mbYesNo, 0) <> mrYes)) then
        Exit;
    UClassNotaFiscalServico.FinalizarCadastro('CON', Acao);
    ModalResult := mrOk;
  except
    on E : Exception do
    begin
      podeFechar := False;
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalServico.btnConfNFeClick(Sender: TObject);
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
  usarNFSeX := (TGlobal.GetInstance.EmpnTipoNFSe = 'NFSeX');
  vComponenteConfigurado := False;
  AjustarControlesTela('NFE');
end;

procedure TFrmManNotaFiscalServico.btnConsultaLoteClick(Sender: TObject);
var
  vStatus: ACBrNFSeXConversao.TStatusNFSe;
  vNumero, vDescricao, vProtocolo, vCodigoVerificacao: String;
begin
  inherited;
  try
    if (usarNFSeX) then
    begin
      FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'Consultado NFS-e', 'G');
      try
        UClassNFSe.LoadXML(UTF8Encode(UClassNFSeX.ConsultarNFSePorLote(DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSENFSE_PROTOCOLO_AUT.AsString,
                                                                     DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ID.AsString)), wbConsulta);
        mmoConsultaSituacaoSefaz.Lines.Clear;
        if (DMNFSe.ACBrNFSeX.WebService.ConsultaLoteRps.Sucesso) then
        begin
          if (DMNFSe.ACBrNFSeX.Configuracoes.Geral.Provedor = proIPM) and (DMNFSe.ACBrNFSeX.Configuracoes.Geral.Versao = ve100) then
          begin
            mmoConsultaSituacaoSefaz.Lines.Add('Número = ' + DMNFSe.ACBrNFSeX.WebService.ConsultaLoteRps.NumeroNota);
            mmoConsultaSituacaoSefaz.Lines.Add('Código Verificacao = ' + DMNFSe.ACBrNFSeX.WebService.ConsultaLoteRps.Protocolo);
            mmoConsultaSituacaoSefaz.Lines.Add(DMNFSe.ACBrNFSeX.WebService.ConsultaLoteRps.DescSituacao);

            if (DMNFSe.ACBrNFSeX.WebService.ConsultaLoteRps.Situacao = '1') then
              vStatus := TStatusNFSe.snNormal
            else
            if (DMNFSe.ACBrNFSeX.WebService.ConsultaLoteRps.Situacao = '2') then
               vStatus := TStatusNFSe.snCancelado
            else
              mmoConsultaSituacaoSefaz.Lines.Add('NFS-e NÃO ENCONTRADO');
          end
          else
          begin
            if (DMNFSe.ACBrNFSeX.WebService.ConsultaLoteRps.Resumos[0].Situacao = '1') then
              vStatus := TStatusNFSe.snNormal
            else
            if (DMNFSe.ACBrNFSeX.WebService.ConsultaLoteRps.Resumos[0].Situacao = '2') then
               vStatus := TStatusNFSe.snCancelado
            else
            begin
              vStatus := DMNFSe.ACBrNFSeX.NotasFiscais.Items[0].NFSe.SituacaoNfse;
            end;

            if (DMNFSe.ACBrNFSeX.WebService.ConsultaLoteRps.Resumos[0].NumeroNota <> EmptyStr) then
              vNumero := DMNFSe.ACBrNFSeX.WebService.ConsultaLoteRps.Resumos[0].NumeroNota
            else
              vNumero := DMNFSe.ACBrNFSeX.NotasFiscais.Items[0].NFSe.Numero;

            if (DMNFSe.ACBrNFSeX.WebService.ConsultaLoteRps.Resumos[0].CodigoVerificacao <> EmptyStr) then
              vCodigoVerificacao := DMNFSe.ACBrNFSeX.WebService.ConsultaLoteRps.Resumos[0].CodigoVerificacao
            else
              vCodigoVerificacao := DMNFSe.ACBrNFSeX.NotasFiscais.Items[0].NFSe.CodigoVerificacao;

            mmoConsultaSituacaoSefaz.Lines.Add('Número = ' + vNumero);
            mmoConsultaSituacaoSefaz.Lines.Add('Código Verificacao = ' + vCodigoVerificacao);

            if (vStatus = TStatusNFSe.snCancelado) then
              mmoConsultaSituacaoSefaz.Lines.Add('NFS-e Cancelado')
            else
            if (vStatus = TStatusNFSe.snNormal) then
               mmoConsultaSituacaoSefaz.Lines.Add('NFS-e Transmitido')
            else
              mmoConsultaSituacaoSefaz.Lines.Add('NFS-e NÃO ENCONTRADO');
          end;

        end
        else
          mmoConsultaSituacaoSefaz.Lines.Add('NFS-e NÃO ENCONTRADO');
      finally
        FreeAndNil(FrmLoadingNFe);
        PreencherLog(tmConsultarNFSePorRps);
      end;

      if (DMNFSe.ACBrNFSeX.WebService.ConsultaLoteRps.Sucesso) then
      begin
        if ((vStatus = TStatusNFSe.snNormal) and (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_STATUS_NFSE.AsString <> 'T')) then
        begin
          btnAtualizaStatus.Enabled := True;
          MessageDlg('Status da Nota Fiscal na máquina local diferente do Status da Nota Fiscal na SEFAZ.' + sLineBreak+
                      'Para atualizar os dados da Nota Fiscal na máquina local, clique no Botão Atualizar Status', mtInformation, [mbOk], 0);
        end
        else
        if ((vStatus = TStatusNFSe.snCancelado) and (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_STATUS_NFSE.AsString <> 'C')) then
        begin
          btnAtualizaStatus.Enabled := True;
          MessageDlg('Status da Nota Fiscal na máquina local diferente do Status da Nota Fiscal na SEFAZ.' + sLineBreak+
                      'Para atualizar os dados da Nota Fiscal na máquina local, clique no Botão Atualizar Status', mtInformation, [mbOk], 0);
        end;
      end;
    end
    else
      MessageDlg('Implementado apenas para tipo emissão NFSeX (Novo)', mtInformation, [mbOk], 0);
  except
    on E: Exception do
    begin
      mmoConsultaSituacaoSefaz.Lines.Text := 'RPS com erro: ' + sLineBreak + E.Message;
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSE), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalServico.btnConsultarNFeClick(Sender: TObject);
var
  vStatus: TStatusNFSe;
begin
  inherited;
  try
    if (usarNFSeX) then
    begin
      FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'Consultado NFS-e', 'G');
      try
        UClassNFSe.LoadXML(UTF8Encode(UClassNFSeX.ConsultarNFSePorRPS(DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSENFSE_XML_RPS.AsString,
                                                                     DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSENFSE_COD_VERIFICACAO.AsString)), wbConsulta);
        mmoConsultaSituacaoSefaz.Lines.Clear;

        if (DMNFSe.ACBrNFSeX.WebService.ConsultaNFSeporRps.Sucesso) or (DMNFSe.ACBrNFSeX.WebService.ConsultaNFSe.Sucesso) then
        begin
          if (DMNFSe.ACBrNFSeX.Configuracoes.Geral.Provedor = proIPM) and (DMNFSe.ACBrNFSeX.Configuracoes.Geral.Versao = ve100) then
          begin
            mmoConsultaSituacaoSefaz.Lines.Add('Número = ' + DMNFSe.ACBrNFSeX.WebService.ConsultaNFSeporRps.NumeroNota);
            mmoConsultaSituacaoSefaz.Lines.Add('Código Verificacao = ' + DMNFSe.ACBrNFSeX.WebService.ConsultaNFSeporRps.Protocolo);
            mmoConsultaSituacaoSefaz.Lines.Add(DMNFSe.ACBrNFSeX.WebService.ConsultaNFSeporRps.DescSituacao);

            if (UpperCase(DMNFSe.ACBrNFSeX.WebService.ConsultaNFSeporRps.DescSituacao) =
                UpperCase('Convertido em Nota Fiscal Eletronica')) then
              vStatus := TStatusNFSe.snNormal
            else
              DMNFSe.ACBrNFSeX.WebService.ConsultaNFSeporRps.Sucesso := False;
          end
          else
          begin
            vStatus := DMNFSe.ACBrNFSeX.NotasFiscais.Items[0].NFSe.SituacaoNfse;
            if (DMNFSe.ACBrNFSeX.NotasFiscais.Items[0].NFSe.SituacaoNfse = TStatusNFSe.snCancelado) then
              mmoConsultaSituacaoSefaz.Lines.Add('NFS-e Cancelado')
            else
            if (DMNFSe.ACBrNFSeX.NotasFiscais.Items[0].NFSe.SituacaoNfse = TStatusNFSe.snNormal) then
               mmoConsultaSituacaoSefaz.Lines.Add('NFS-e Transmitido')
            else
              mmoConsultaSituacaoSefaz.Lines.Add('NFS-e NÃO ENCONTRADO');
            mmoConsultaSituacaoSefaz.Lines.Add('Número = ' + DMNFSe.ACBrNFSeX.NotasFiscais.Items[0].NFSe.Numero);
            mmoConsultaSituacaoSefaz.Lines.Add('Código Verificacao = ' + DMNFSe.ACBrNFSeX.NotasFiscais.Items[0].NFSe.CodigoVerificacao);
          end;

        end
        else
          mmoConsultaSituacaoSefaz.Lines.Add('NFS-e NÃO ENCONTRADO');
      finally
        FreeAndNil(FrmLoadingNFe);
        PreencherLog(tmConsultarNFSePorRps);
      end;

      if (DMNFSe.ACBrNFSeX.WebService.ConsultaNFSeporRps.Sucesso) or (DMNFSe.ACBrNFSeX.WebService.ConsultaNFSe.Sucesso) then
      begin
        if ((vStatus = TStatusNFSe.snNormal) and (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_STATUS_NFSE.AsString <> 'T')) then
        begin
          btnAtualizaStatus.Enabled := True;
          MessageDlg('Status da Nota Fiscal na máquina local diferente do Status da Nota Fiscal na SEFAZ.' + sLineBreak+
                      'Para atualizar os dados da Nota Fiscal na máquina local, clique no Botão Atualizar Status', mtInformation, [mbOk], 0);
        end
        else
        if ((vStatus = TStatusNFSe.snCancelado) and (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_STATUS_NFSE.AsString <> 'C')) then
        begin
          btnAtualizaStatus.Enabled := True;
          MessageDlg('Status da Nota Fiscal na máquina local diferente do Status da Nota Fiscal na SEFAZ.' + sLineBreak+
                      'Para atualizar os dados da Nota Fiscal na máquina local, clique no Botão Atualizar Status', mtInformation, [mbOk], 0);
        end;
      end;
    end
    else
    begin
      FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'Consultado NF-e', 'G');
      try
        UClassNFSe.LoadXML(UTF8Encode(UClassNFSe.ConsultarNFSePorRPS(DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSENFSE_XML_RPS.AsString,
                                                                   DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ID.AsInteger)), wbConsulta);
        mmoConsultaSituacaoSefaz.Lines.Clear;
        if (DMNFSe.ACBrNFSe.NotasFiscais.Items[0].NFSe.Status = TnfseStatusRPS.srNormal) then
          mmoConsultaSituacaoSefaz.Lines.Add('NFS-e Transmitido')
        else
        if (DMNFSe.ACBrNFSe.NotasFiscais.Items[0].NFSe.Status = TnfseStatusRPS.srCancelado) then
           mmoConsultaSituacaoSefaz.Lines.Add('NFS-e Cancelado')
        else
          mmoConsultaSituacaoSefaz.Lines.Add('NFS-e NÃO ENCONTRADO');

        mmoConsultaSituacaoSefaz.Lines.Add('Número = ' + DMNFSe.ACBrNFSe.NotasFiscais.Items[0].NFSe.Numero);
        mmoConsultaSituacaoSefaz.Lines.Add('Código Verificacao = ' + DMNFSe.ACBrNFSe.NotasFiscais.Items[0].NFSe.CodigoVerificacao);
      finally
        FreeAndNil(FrmLoadingNFe);
      end;

      if ((DMNFSe.ACBrNFSe.NotasFiscais.Items[0].NFSe.Status = TnfseStatusRPS.srNormal) and (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_STATUS_NFSE.AsString <> 'T')) then
      begin
        btnAtualizaStatus.Enabled := True;
        MessageDlg('Status da Nota Fiscal na máquina local diferente do Status da Nota Fiscal na SEFAZ.' + sLineBreak+
                    'Para atualizar os dados da Nota Fiscal na máquina local, clique no Botão Atualizar Status', mtInformation, [mbOk], 0);
      end
      else
      if ((DMNFSe.ACBrNFSe.NotasFiscais.Items[0].NFSe.Status = TnfseStatusRPS.srCancelado) and (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_STATUS_NFSE.AsString <> 'C')) then
      begin
        btnAtualizaStatus.Enabled := True;
        MessageDlg('Status da Nota Fiscal na máquina local diferente do Status da Nota Fiscal na SEFAZ.' + sLineBreak+
                    'Para atualizar os dados da Nota Fiscal na máquina local, clique no Botão Atualizar Status', mtInformation, [mbOk], 0);
      end;
    end;
  except
    on E: Exception do
    begin
      mmoConsultaSituacaoSefaz.Lines.Text := 'RPS com erro: ' + sLineBreak + E.Message;
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSE), mtWarning, [mbOk], 0);
    end;
  end;
end;
//
procedure TFrmManNotaFiscalServico.ConsultaAtualiza(Sender: TObject);
var
  vStatus: TStatusNFSe;
  vStatusRPS: TnfseStatusRPS;
begin
  inherited;
  try
    if (usarNFSeX) then
    begin
      FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'Consultado NFS-e', 'G');
      try
        if (DMNFSe.ACBrNFSeX.Configuracoes.Geral.Provedor = proGiss) then
        begin
           UClassNFSe.LoadXML(UTF8Encode(UClassNFSeX.ConsultarNFSePorLote(DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSENFSE_PROTOCOLO_AUT.AsString,
                                                                     DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ID.AsString)), wbConsulta);
        end
        else
        begin
           UClassNFSe.LoadXML(UTF8Encode(UClassNFSeX.ConsultarNFSePorRPS(DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSENFSE_XML_RPS.AsString,
                                                                     DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSENFSE_COD_VERIFICACAO.AsString)), wbConsulta);
        end;
        mmoConsultaSituacaoSefaz.Lines.Clear;
        if (DMNFSe.ACBrNFSeX.WebService.ConsultaLoteRps.Sucesso) then
        begin
          if (DMNFSe.ACBrNFSeX.Configuracoes.Geral.Provedor = proIPM) and (DMNFSe.ACBrNFSeX.Configuracoes.Geral.Versao = ve100) then
          begin
            mmoConsultaSituacaoSefaz.Lines.Add('Número = ' + DMNFSe.ACBrNFSeX.WebService.ConsultaNFSeporRps.NumeroNota);
            mmoConsultaSituacaoSefaz.Lines.Add('Código Verificacao = ' + DMNFSe.ACBrNFSeX.WebService.ConsultaNFSeporRps.Protocolo);
            mmoConsultaSituacaoSefaz.Lines.Add(DMNFSe.ACBrNFSeX.WebService.ConsultaNFSeporRps.DescSituacao);

            if (UpperCase(DMNFSe.ACBrNFSeX.WebService.ConsultaNFSeporRps.DescSituacao) =
                UpperCase('Convertido em Nota Fiscal Eletronica')) then
              vStatus := TStatusNFSe.snNormal
            else
              DMNFSe.ACBrNFSeX.WebService.ConsultaNFSeporRps.Sucesso := False;
          end
          else
          begin
            vStatus := DMNFSe.ACBrNFSeX.NotasFiscais.Items[0].NFSe.SituacaoNfse;
            if (vStatus = TStatusNFSe.snCancelado) then
              mmoConsultaSituacaoSefaz.Lines.Add('NFS-e Cancelado')
            else
            if (vStatus = TStatusNFSe.snNormal) then
               mmoConsultaSituacaoSefaz.Lines.Add('NFS-e Transmitido')
            else
              mmoConsultaSituacaoSefaz.Lines.Add('NFS-e NÃO ENCONTRADO');
            mmoConsultaSituacaoSefaz.Lines.Add('Número = ' + DMNFSe.ACBrNFSeX.NotasFiscais.Items[0].NFSe.Numero);
            mmoConsultaSituacaoSefaz.Lines.Add('Código Verificacao = ' + DMNFSe.ACBrNFSeX.NotasFiscais.Items[0].NFSe.CodigoVerificacao);
          end;

        end
        else
          mmoConsultaSituacaoSefaz.Lines.Add('NFS-e NÃO ENCONTRADO');
      finally
        FreeAndNil(FrmLoadingNFe);
        PreencherLog(tmConsultarNFSePorRps);
      end;

      if (DMNFSe.ACBrNFSeX.WebService.ConsultaNFSeporRps.Sucesso) or (DMNFSe.ACBrNFSeX.WebService.ConsultaLoteRps.Sucesso) then
      begin
        if ((vStatus = TStatusNFSe.snNormal) and (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_STATUS_NFSE.AsString <> 'T')) then
        begin
          btnAtualizaStatus.Enabled := True;
          btnAtualizaStatus.click;
        end
        else
        if ((vStatus = TStatusNFSe.snCancelado) and (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_STATUS_NFSE.AsString <> 'C')) then
        begin
          btnAtualizaStatus.Enabled := True;
          btnAtualizaStatus.click;
        end;
      end;
    end
    else
    begin
      FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'Consultado NF-e', 'G');
      try
        UClassNFSe.LoadXML(UTF8Encode(UClassNFSe.ConsultarNFSePorRPS(DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSENFSE_XML_RPS.AsString,
                                                                   DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ID.AsInteger)), wbConsulta);
        mmoConsultaSituacaoSefaz.Lines.Clear;
        vStatusRPS := DMNFSe.ACBrNFSe.NotasFiscais.Items[0].NFSe.Status;
        if (vStatusRPS = TnfseStatusRPS.srNormal) then
          mmoConsultaSituacaoSefaz.Lines.Add('NFS-e Transmitido')
        else
        if (vStatusRPS = TnfseStatusRPS.srCancelado) then
           mmoConsultaSituacaoSefaz.Lines.Add('NFS-e Cancelado')
        else
          mmoConsultaSituacaoSefaz.Lines.Add('NFS-e NÃO ENCONTRADO');

        mmoConsultaSituacaoSefaz.Lines.Add('Número = ' + DMNFSe.ACBrNFSe.NotasFiscais.Items[0].NFSe.Numero);
        mmoConsultaSituacaoSefaz.Lines.Add('Código Verificacao = ' + DMNFSe.ACBrNFSe.NotasFiscais.Items[0].NFSe.CodigoVerificacao);
      finally
        FreeAndNil(FrmLoadingNFe);
      end;

      if ((DMNFSe.ACBrNFSe.NotasFiscais.Items[0].NFSe.Status = TnfseStatusRPS.srNormal) and (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_STATUS_NFSE.AsString <> 'T')) then
      begin
        btnAtualizaStatus.Enabled := True;
        btnAtualizaStatus.click;
      end
      else
      if ((DMNFSe.ACBrNFSe.NotasFiscais.Items[0].NFSe.Status = TnfseStatusRPS.srCancelado) and (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_STATUS_NFSE.AsString <> 'C')) then
      begin
        btnAtualizaStatus.Enabled := True;
        btnAtualizaStatus.click;
      end;
    end;
  except
    on E: Exception do
    begin
      mmoConsultaSituacaoSefaz.Lines.Text := 'RPS com erro: ' + sLineBreak + E.Message;
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSE), mtWarning, [mbOk], 0);
    end;
  end;
end;


procedure TFrmManNotaFiscalServico.btnConsultarPorNumeroClick(Sender: TObject);
var
  vStatus: TStatusNFSe;
begin
  inherited;
  if (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_NUMERO.AsString = EmptyStr) then
  begin
    MessageDlg('Nota não tem número para consultar.', mtWarning, [mbOk], 0);
    exit;
  end;
  try

    if (usarNFSeX) then
    begin
      FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'Consultado NFS-e por Número', 'G');
      try
        UClassNFSe.LoadXML(UTF8Encode(UClassNFSeX.ConsultarNFSePornumero(DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_NUMERO.AsString,
                                                                         DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_SERIE.AsString,
                                                                         DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ID.AsString)), wbConsulta);
        mmoConsultaSituacaoSefaz.Lines.Clear;

        if (DMNFSe.ACBrNFSeX.WebService.ConsultaNFSe.Sucesso) then
        begin
          if (DMNFSe.ACBrNFSeX.WebService.ConsultaNFSe.Situacao = '2') then
            vStatus := TStatusNFSe.snNormal
          else
          if (DMNFSe.ACBrNFSeX.WebService.ConsultaNFSe.Situacao = '1') then
             vStatus := TStatusNFSe.snCancelado
          else
          begin
            vStatus := DMNFSe.ACBrNFSeX.NotasFiscais.Items[0].NFSe.SituacaoNfse;
          end;

          if (vStatus = TStatusNFSe.snCancelado) then
            mmoConsultaSituacaoSefaz.Lines.Add('NFS-e Cancelado')
          else
          if (vStatus = TStatusNFSe.snNormal) then
             mmoConsultaSituacaoSefaz.Lines.Add('NFS-e Transmitido')
          else
            mmoConsultaSituacaoSefaz.Lines.Add('NFS-e NÃO ENCONTRADO');

          mmoConsultaSituacaoSefaz.Lines.Add('Número = ' + DMNFSe.ACBrNFSeX.NotasFiscais.Items[0].NFSe.Numero);
          mmoConsultaSituacaoSefaz.Lines.Add('Código Verificacao = ' + DMNFSe.ACBrNFSeX.NotasFiscais.Items[0].NFSe.CodigoVerificacao);
        end
        else
          mmoConsultaSituacaoSefaz.Lines.Add('NFS-e NÃO ENCONTRADO');
      finally
        FreeAndNil(FrmLoadingNFe);
        PreencherLog(tmConsultarNFSePorFaixa);
      end;

      if (DMNFSe.ACBrNFSeX.WebService.ConsultaNFSe.Sucesso) then
      begin
        if ((vStatus = TStatusNFSe.snNormal) and (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_STATUS_NFSE.AsString <> 'T')) then
        begin
          btnAtualizaStatus.Enabled := True;
          MessageDlg('Status da Nota Fiscal na máquina local diferente do Status da Nota Fiscal na SEFAZ.' + sLineBreak+
                      'Para atualizar os dados da Nota Fiscal na máquina local, clique no Botão Atualizar Status', mtInformation, [mbOk], 0);
        end
        else
        if ((vStatus = TStatusNFSe.snCancelado) and (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_STATUS_NFSE.AsString <> 'C')) then
        begin
          btnAtualizaStatus.Enabled := True;
          MessageDlg('Status da Nota Fiscal na máquina local diferente do Status da Nota Fiscal na SEFAZ.' + sLineBreak+
                      'Para atualizar os dados da Nota Fiscal na máquina local, clique no Botão Atualizar Status', mtInformation, [mbOk], 0);
        end;
      end;
    end
    else
      MessageDlg('Implementado apenas para NFSeX', mtInformation, [mbOK], 0)

  except
    on E: Exception do
    begin
      mmoConsultaSituacaoSefaz.Lines.Text := 'RPS com erro: ' + sLineBreak + E.Message;
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSE), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalServico.btnEnviarEmailClick(Sender: TObject);
var
  vDestinatario: string;
  objCliente: TCliente;
begin
  inherited;
  try
    objCliente := UClassCliente.RetornarDadosCliente(DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_PESSOA.AsInteger);
    try
      if (objCliente.CliEmail = EmptyStr) then
        Exit;
      vDestinatario := objCliente.CliEmail
    finally
      FreeAndNil(objCliente);
    end;

    // Preencher NF-e
    FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'ENVIANDO NFS-e POR EMAIL', 'E');
    try
      if (usarNFSeX) then
      begin
        DMNFSe.ACBrNFSeX.NotasFiscais.Clear;
        UClassNFSeX.CarregarComponenteNFeComXML(DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSENFSE_XML.AsString);
        UClassNFSeX.EnviarEmailNFe(DMNotaFiscalServico.fdtrnsNotaFiscalServico, vDestinatario);
      end
      else
      begin
        DMNFSe.ACBrNFSe.NotasFiscais.Clear;
        UClassNFSe.CarregarComponenteNFeComXML(DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSENFSE_XML.AsString);
        UClassNFSe.EnviarEmailNFe(DMNotaFiscalServico.fdtrnsNotaFiscalServico, vDestinatario);
      end;

    finally
      DMNFSe.ACBrNFSe.NotasFiscais.Clear;
      DMNFSe.ACBrNFSeX.NotasFiscais.Clear;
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

procedure TFrmManNotaFiscalServico.btnExcluirItemClick(Sender: TObject);
begin
  inherited;
  AbrirManutencaoItem('E');
end;

procedure TFrmManNotaFiscalServico.btnImprimirClick(Sender: TObject);
begin
  inherited;
  try
    if (usarNFSeX) then
    begin
      if ((DMNFSe.ACBrNFSeX.Configuracoes.Geral.Provedor = ACBrNFSeXConversao.TnfseProvedor.proIPM) and
         (DMNFSe.ACBrNFSeX.Configuracoes.Geral.Versao = ACBrNFSeXConversao.TVersaoNFSe.ve100)) or
         (DMNFSe.ACBrNFSeX.Configuracoes.Geral.Provedor = proSigISS) then
      begin
        ShellExecute(Application.Handle, nil, PChar(DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSENFSE_LINK.AsString), nil, nil, SW_SHOWNORMAL);
      end
      else
      begin
        DMNFSe.ACBrNFSeX.NotasFiscais.Clear;
        UClassNFSeX.ConfigurarEnvioEmailRelatorios(DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_PESSOA.AsInteger);

        if (DMNFSe.ACBrNFSeX.Configuracoes.Geral.Provedor = proBetha)  then
        begin
           UClassNFSeX.CarregarComponenteNFeComXML(DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSENFSE_XML.AsString);
           UClassNFSeX.AtualizarDadosNFSe(DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ID.asInteger, DmNotaFiscalServico.fdtrnsNotaFiscalServico);
        end
        else
        begin
           UClassNFSeX.CarregarComponenteNFeComXML(DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSENFSE_XML.AsString);
        end;

        if (DMNFSe.ACBrNFSeX.NotasFiscais.Items[0].NFSe.Link = EmptyStr) then
          DMNFSe.ACBrNFSeX.NotasFiscais.Items[0].NFSe.Link := DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSENFSE_ID.AsString;

        UClassNFSeX.ImprimeDanfeNotaFiscal();
        DMNFSe.ACBrNFSeX.NotasFiscais.Clear;
      end;
    end
    else
    begin
      DMNFSe.ACBrNFSe.NotasFiscais.Clear;
      UClassNFSe.CarregarComponenteNFeComXML(DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSENFSE_XML.AsString);
      UClassNFSe.ConfigurarEnvioEmailRelatorios(DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_PESSOA.AsInteger);
      UClassNFSe.ImprimeDanfeNotaFiscal();
      DMNFSe.ACBrNFSe.NotasFiscais.Clear;
    end;
    //ShellExecute(Handle, nil, pChar(TGlobal.GetInstance.EmpnCaminhoPDF + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_PDF.AsString), nil, nil, SW_SHOWNORMAL);
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSE), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalServico.btnIncluirCidadeClick(Sender: TObject);
var
  vAberturaEnd: TParametro;
begin
  inherited;
  vAberturaEnd.pInteger01 := 0;
  try
    FrmManCidade := TFrmManCidade.Create(Self, 'I', vAberturaEnd);
    if (FrmManCidade.ShowModal = mrOk) then
    begin
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_CIDADE_SERVICO.AsInteger := FrmManCidade.ParametroAbertura.pInteger01;
      CarregarDadosCidadeServico;
    end;
  finally
    FrmManCidade.Release;
    UClassNotaFiscalServico.AbrirQueryLookups(Acao);
  end;
end;

procedure TFrmManNotaFiscalServico.btnIncluirCidIncidenciaClick(
  Sender: TObject);
var
  vAberturaEnd: TParametro;
begin
  inherited;
  vAberturaEnd.pInteger01 := 0;
  try
    FrmManCidade := TFrmManCidade.Create(Self, 'I', vAberturaEnd);
    if (FrmManCidade.ShowModal = mrOk) then
    begin
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_CIDADE_INCIDENCIA.AsInteger := FrmManCidade.ParametroAbertura.pInteger01;
      CarregarDadosCidadeIncidencia;
    end;
  finally
    FrmManCidade.Release;
    UClassNotaFiscalServico.AbrirQueryLookups(Acao);
  end;
end;

procedure TFrmManNotaFiscalServico.btnIncluirIndOpClick(Sender: TObject);
var
  vAberturaRegra: TParametro;
begin
  inherited;
   InitParametro(vAberturaRegra);
   TIndOperacaoController.AbrirManutencao(Self, 'I', vAberturaRegra);
end;

procedure TFrmManNotaFiscalServico.btnIncluirItemClick(Sender: TObject);
begin
  inherited;
  AbrirManutencaoItem('I');
end;

procedure TFrmManNotaFiscalServico.btnIncluirNatOpClick(Sender: TObject);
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
  end;
  UClassNotaFiscalServico.AbrirQueryLookups(Acao);
end;

procedure TFrmManNotaFiscalServico.btnIncluirPessoaClick(Sender: TObject);
var
  vAberturaCliente: TParametro;
begin
  inherited;
  vAberturaCliente.pInteger01 := 0;
  vAberturaCliente.pString01  := 'CLIENTE';
  try
    FrmManCliente := TFrmManCliente.Create(Self, 'I', vAberturaCliente);
    FrmManCliente.ShowModal;
  finally
    FrmManCliente.Release;
  end;
  UClassNotaFiscalServico.AbrirQueryLookups(Acao);
end;

procedure TFrmManNotaFiscalServico.btnPreVisualizarClick(Sender: TObject);
begin
  inherited;
  try
    if (usarNFSeX) then
    begin
      DMNFSe.ACBrNFSeX.NotasFiscais.Clear;
      UClassNFSeX.PreVisualizarDANFE(DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ID.AsInteger, DMNotaFiscalServico.fdtrnsNotaFiscalServico);
    end
    else
    begin
      DMNFSe.ACBrNFSe.NotasFiscais.Clear;
      UClassNFSe.PreVisualizarDANFE(DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ID.AsInteger, DMNotaFiscalServico.fdtrnsNotaFiscalServico);
    end
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalServico.btnTransmitirClick(Sender: TObject);
var
i : integer;
begin
  inherited;
  try
    if (not(ValidarCampos(mensagem, 'TRANSMITIR'))) then
    exit;

    // Se estiver em edição Grava Query
    if (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICO.State in [dsInsert, dsEdit]) then
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICO.Post;

    if (DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSE.State in [dsInsert, dsEdit]) then
      DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSE.Post;

    FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'Transmitindo NFS-e', 'G');
    try
      if (usarNFSeX) then
      begin
        vComponenteConfigurado := UClassNFSeX.ConfigurarComponente();
      end
      else
      begin
        vComponenteConfigurado := UClassNFSe.ConfigurarComponente();
      end;
      // Gerando
      try
        FrmLoadingNFe.mmoResposta.Lines.Add('Gerando XML');
        UClassNotaFiscalServico.GerarNotaFiscal();
      finally
        DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICO.Refresh;
        DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSE.Refresh;
      end;

      // Assinando
      FrmLoadingNFe.mmoResposta.Lines.Add('Assinando XML');
      UClassNotaFiscalServico.AssinarNotaFiscal();

      // Validando NF-e
//      FrmLoadingNFe.mmoResposta.Lines.Add('Validando Schemas');
//      UClassNotaFiscalServico.ValidarSchemaNotaFiscal();

      // Validando Regras de negocio
//      FrmLoadingNFe.mmoResposta.Lines.Add('Validando Regras de Negócio');
//      mensagem := EmptyStr;
//      if not(DMNFSe.ACBrNFSe.NotasFiscais.ValidarRegrasdeNegocios(mensagem)) then
//      begin
//        raise Exception.Create('Erro Validar Regras: ' + sLineBreak + mensagem);
//      end;

      // Transmitindo NF-e
      FrmLoadingNFe.mmoResposta.Lines.Add('Transmitindo XML');
      try
        UClassNotaFiscalServico.TransmitirNotaFiscal();
      finally
        if (usarNFSeX) then
        begin
          DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICO.Refresh;
          DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSE.Refresh;
          PreencherLog(tmRecepcionar);
          if (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_STATUS_NFSE.AsString <> 'T') then
            pgcNFe.ActivePage := tsLog;
          DMNFSe.ACBrNFSeX.NotasFiscais.Clear;
        end;
      end;

    finally
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICO.Refresh;
      DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSE.Refresh;
      FreeAndNil(FrmLoadingNFe);
      AjustarControlesTela('NFE');
    end;

    if (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_STATUS_NFSE.AsString = 'T') then
      btnEnviarEmailClick(Sender);

    SetForegroundWindow(Handle);

    if (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_STATUS_NFSE.AsString = 'T') then
      btnImprimir.Click;
  except
    on E: Exception do
    begin
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICO.Refresh;
      DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSE.Refresh;
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalServico.btnVerificarProvedorClick(Sender: TObject);
begin
  inherited;
  VerificarProvedor;
end;

procedure TFrmManNotaFiscalServico.btnVisualizarItemClick(Sender: TObject);
begin
  inherited;
  AbrirManutencaoItem('V');
end;

procedure TFrmManNotaFiscalServico.CarregarDadosCidadeIncidencia;
var
  vCidade: TCidade;
begin
  if (not (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_CIDADE_INCIDENCIA.AsInteger > 0)) then
    exit;
  try
    vCidade := UClassCidade.RetornarDadosCidade(DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_CIDADE_INCIDENCIA.AsInteger, EmptyStr);

    if ((Acao = 'I') or (Acao = 'A') or (Acao = 'DP')) then
    begin
      if (vCidade.CidId = 0) then
      begin
        MessageDlg('Não existe Cidade Cadastrada para o ID informado', mtWarning, [mbOK], 0);
        DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_CIDADE_INCIDENCIA.Clear;
        DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_CIDADE_INCID_NOME.Clear;
        DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_COD_MUNICIPIO_INCID.Clear;
        dbedtNS_CIDADE_INCIDENCIA.SetFocus;
      end;

      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_CIDADE_INCID_NOME.AsString := vCidade.CidNome;
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_COD_MUNICIPIO_INCID.AsString := vCidade.CidCodNFSe;
    end;
  finally
    FreeAndNil(vCidade);
  end;
end;

procedure TFrmManNotaFiscalServico.CarregarDadosCidadeObra;
var
  vCidade: TCidade;
begin
  if (not (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_OBRA_MUNICIPIO.AsInteger > 0)) then
    exit;
  try
    vCidade := UClassCidade.RetornarDadosCidade(DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_OBRA_MUNICIPIO.AsInteger, EmptyStr);

    if ((Acao = 'I') or (Acao = 'A') or (Acao = 'DP')) then
    begin
      if (vCidade.CidId = 0) then
      begin
        MessageDlg('Não existe Cidade Cadastrada para o ID informado', mtWarning, [mbOK], 0);
        DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_OBRA_MUNICIPIO.Clear;
        DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_OBRA_END_MUNICIPIO.Clear;
        DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_OBRA_END_COD_MUNICIPIO.Clear;
        DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_OBRA_END_UF.clear;
        DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_OBRA_END_CODIGO_PAIS.clear;
        DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_OBRA_END_PAIS.clear;
        dbedtNS_CIDADE_OBRA.SetFocus;
      end;

      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_OBRA_END_MUNICIPIO.AsString := vCidade.CidNome;
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_OBRA_END_COD_MUNICIPIO.AsString := vCidade.CidCodNFSe;
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_OBRA_END_UF.AsString := vCidade.CidUF;
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_OBRA_END_CODIGO_PAIS.AsString := '1058';
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_OBRA_END_PAIS.AsString := 'BRASIL';
    end;
  finally
    FreeAndNil(vCidade);
  end;
end;


procedure TFrmManNotaFiscalServico.CarregarDadosCidadeServico;
var
  vCidade: TCidade;
begin
  if (not (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_CIDADE_SERVICO.AsInteger > 0)) then
    exit;
  try
    vCidade := UClassCidade.RetornarDadosCidade(DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_CIDADE_SERVICO.AsInteger, EmptyStr);

    if ((Acao = 'I') or (Acao = 'A') or (Acao = 'DP')) then
    begin
      if (vCidade.CidId = 0) then
      begin
        MessageDlg('Não existe Cidade Cadastrada para o ID informado', mtWarning, [mbOK], 0);
        DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_CIDADE_SERVICO.Clear;
        DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_CIDADE_SERV_NOME.Clear;
        DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_COD_MUNICIPIO_SERV.Clear;
        dbedtNS_CIDADE_SERVICO.SetFocus;
      end;

      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_CIDADE_SERV_NOME.AsString := vCidade.CidNome;
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_COD_MUNICIPIO_SERV.AsString := vCidade.CidCodNFSe;
    end;
  finally
    FreeAndNil(vCidade);
  end;
end;

procedure TFrmManNotaFiscalServico.CarregarDadosClassTrib;
begin
  try
    if (DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_IBS_CBS_CLASS_TRIB.AsString = EmptyStr) then
    begin
      if (Assigned(vClassTrib)) then
        FreeAndNil(vClassTrib);
      Exit;
    end;
    vClassTrib := TClassTribController.RetornarDadosClassTrib(DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_IBS_CBS_CLASS_TRIB.AsString);

    if (Acao = 'I') or (Acao = 'A') or (Acao = 'DP') then
    begin
      if (vClassTrib.CtrbCodigo = EmptyStr) then
      begin
        DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_IBS_CBS_CLASS_TRIB.Clear;
        dbedtNST_IBS_CBS_CLASS_TRIB.SetFocus;
        raise Exception.Create('cClassTrib informado não Existe');
      end;

      if (vClassTrib.CtrbCst <> DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_IBS_CBS_CST.AsString) then
      begin
        DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_IBS_CBS_CLASS_TRIB.Clear;
        dbedtNST_IBS_CBS_CLASS_TRIB.SetFocus;
        raise Exception.Create('CST da Classisficação Tributária diferente do CST informado na Regra Tributária');
      end;
    end;
    mmoDescricaoClassTrib.Lines.Text := vClassTrib.CtrbDescricao;
    edtCSTDescricao.Text := vClassTrib.CST.CstDescricao;
  finally
    AjustarcontrolesTela('CLASSTRIB');
  end;
end;

procedure TFrmManNotaFiscalServico.CarregarDadosCliente;
var
  objCliente: TCliente;
begin
  edtNomeFantasia.Clear;
  edtRazaoSocial.Clear;

  if not(DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_PESSOA.AsInteger > 0) then
  begin
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'DP') then
    begin
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_CNPJ_CPF.Clear;
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_IE.Clear;
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_INSC_MUNICIPAL.Clear;
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_DOC_EXTERIOR.Clear;
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_NOME.Clear;
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_LOGRADOURO.Clear;
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_NUMERO.Clear;
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_COMPLEMENTO.Clear;
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_CIDADE.Clear;
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_CIDADE_NOME.Clear;
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_BAIRRO.Clear;
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_COD_MUNICIPIO.Clear;
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_UF.Clear;
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_CEP.Clear;
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_FONE.Clear;
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_PESSOA.Clear;
    end;
    Exit;
  end;

  objCliente := UClassCliente.RetornarDadosCliente(DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_PESSOA.AsInteger);

  if (objCliente.CliTipoPessoa = 'J') then
    dbmskNS_DEST_CNPJ_CPF.Properties.EditMask := '00\.000\.000/0000\-00;0;_'
  else
    dbmskNS_DEST_CNPJ_CPF.Properties.EditMask := '000\.000\.000\-00;0;_';

  try
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'DP') then
    begin
      if (objCliente.CliId = 0) then
      begin
        DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_CNPJ_CPF.Clear;
        DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_IE.Clear;
        DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_INSC_MUNICIPAL.Clear;
        DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_DOC_EXTERIOR.Clear;
        DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_NOME.Clear;
        DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_LOGRADOURO.Clear;
        DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_NUMERO.Clear;
        DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_COMPLEMENTO.Clear;
        DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_CIDADE.Clear;
        DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_CIDADE_NOME.Clear;
        DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_BAIRRO.Clear;
        DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_COD_MUNICIPIO.Clear;
        DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_UF.Clear;
        DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_CEP.Clear;
        DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_FONE.Clear;
        DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_PESSOA.Clear;
        dbedtNS_PESSOA.SetFocus;
        raise Exception.Create('Pessoa informado não Existe');
      end;
      if (objCliente.CliStatus = 'I') then
      begin
        DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_CNPJ_CPF.Clear;
        DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_IE.Clear;
        DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_INSC_MUNICIPAL.Clear;
        DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_DOC_EXTERIOR.Clear;
        DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_NOME.Clear;
        DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_LOGRADOURO.Clear;
        DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_NUMERO.Clear;
        DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_COMPLEMENTO.Clear;
        DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_CIDADE.Clear;
        DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_CIDADE_NOME.Clear;
        DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_BAIRRO.Clear;
        DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_COD_MUNICIPIO.Clear;
        DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_UF.Clear;
        DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_CEP.Clear;
        DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_FONE.Clear;
        DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_PESSOA.Clear;
        dbedtNS_PESSOA.SetFocus;
        raise Exception.Create('Pessoa INATIVA não pode ser informado na Nota Fiscal.');
      end;
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_CNPJ_CPF.AsString      := objCliente.CliCnpjCpf;

      if ((objCliente.CliTipoPessoa = 'J') or (objCliente.CliTipoPessoa = 'P')) and (Trim(objCliente.CliIeRg) <> 'ISENTO') and (Trim(objCliente.CliIeRg) <> '') then
        DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_IE.AsString  := Trim(objCliente.CliIeRg)
      else
        DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_IE.AsString  := EmptyStr;

      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_INSC_MUNICIPAL.AsString  := Trim(objCliente.CliInscMunicipal);
      //DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_DOC_EXTERIOR.AsString  := Trim(objCliente.CliDocExterior);
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_NOME.AsString          := objCliente.CliRSocialNome;
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_LOGRADOURO.AsString    := objCliente.CliEndereco;
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_NUMERO.AsString        := objCliente.CliNumero;
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_COMPLEMENTO.AsString   := objCliente.CliComplemento;
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_CIDADE.AsInteger       := objCliente.CliCidade.CidId;
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_CIDADE_NOME.AsString   := objCliente.CliCidade.CidNome;
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_BAIRRO.AsString        := objCliente.CliBairro;
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_COD_MUNICIPIO.AsString := objCliente.CliCidade.CidCodNFSe;
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_UF.AsString            := objCliente.CliCidade.CidUF;
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_CEP.AsString           := objCliente.CliCep;
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_FONE.AsString          := objCliente.CliTelefone;
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_EMAIL_DEST.AsString         := objCliente.CliEmail;

      try
        if ((Acao = 'I') or (Acao = 'A') or (Acao = 'DP')) then
        begin
          if (objCliente.CliServBuscar = 'S') then
          begin
            DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_RESP_RETENCAO.AsInteger           := objCliente.CliServRespRetencao;
            DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_EXIGIBILIDADE_ISS.AsInteger       := objCliente.CliServExigenciaISS;
            DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_NR_PROCESSO.AsString              := objCliente.CliServNrProcesso;
            DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_ISS.AsCurrency               := objCliente.CliServAliqISS;
            DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ISS_RETIDO.AsString               := objCliente.CliServIssRetido;
            DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_PIS.AsCurrency               := objCliente.CliServAliqPis;
            DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_PIS_RETIDO.AsString               := objCliente.CliServPisRetido;
            DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_COFINS.AsCurrency            := objCliente.CliServAliqCofins;
            DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_COFINS_RETIDO.AsString            := objCliente.CliServCofinsRetido;
            DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_CSLL.AsCurrency              := objCliente.CliServAliqCsll;
            DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_CSLL_RETIDO.AsString              := objCliente.CliServCsllRetido;
            DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_IR.AsCurrency                := objCliente.CliServAliqIr;
            DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_IR_RETIDO.AsString                := objCliente.CliServIrRetido;
            DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_INSS.AsCurrency              := objCliente.CliServAliqInss;
            DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_INSS_RETIDO.AsString              := objCliente.CliServInssRetido;
            DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_INCENTIVADOR_CULTURAL.AsString    := objCliente.CliIncentivadorCultural;
            DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_DEDUCAO.AsCurrency           := objCliente.CliServAliqDeducao;

            DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_LOCAL_TRIB_NFSE.AsString := 'C';
          end;

          if (objCliente.CliMsgAlerta <> EmptyStr) then
            MostrarMsgAlerta(PWideChar(objCliente.CliMsgAlerta));

          edtNomeFantasia.Text := objCliente.CliFantasiaApelido;
          edtRazaoSocial.Text := objCliente.CliRSocialNome;
        end;
      finally
          FreeAndNil(objCliente);
      end;
    end;
  finally
    FreeAndNil(objCliente);
  end;
end;

procedure TFrmManNotaFiscalServico.CarregarDadosIndOperacao;
var
  vIndOp: TIndOperacao;
begin
  edtIndOpDescricao.Clear;
  if (DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_IND_OPERACAO.AsString = EmptyStr) then
  begin
    Exit;
  end;
  vIndOp := TIndOperacaoController.RetornarDadosIndOperacao(DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_IND_OPERACAO.AsString);
  try
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'DP') then
    begin
      if (vIndOp.IndCodigo = EmptyStr) then
      begin
        DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_IND_OPERACAO.Clear;
        dbedtNST_IND_OPERACAO.SetFocus;
        raise Exception.Create('Indicador Operação informada não Existe');
      end;
      if (vIndOp.IndStatus = 'I') then
      begin
        DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_IND_OPERACAO.Clear;
        dbedtNST_IND_OPERACAO.SetFocus;
        raise Exception.Create('Indicador Operação INATIVO não pode ser informado.');
      end;
    end;
    edtIndOpDescricao.Text := vIndOp.IndNome;
  finally
    FreeAndnil(vIndOp);
  end;
end;

procedure TFrmManNotaFiscalServico.CarregarDadosNatOp;
begin
  edtDescricaoNatOp.Clear;

  if (dbedtNS_NATUREZA_OPERACAO.Text = EmptyStr) then
    Exit;

  vNaturezaOperacao := UClassNaturezaOperacao.RetornarDadosNatOp(DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_NATUREZA_OPERACAO.AsInteger);

  if (Acao = 'I') or (Acao = 'A') or (Acao = 'DP') then
  begin
    if (vNaturezaOperacao.NopId = 0) then
    begin
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_NATUREZA_OPERACAO.Clear;
      dbedtNS_NATUREZA_OPERACAO.SetFocus;
      raise Exception.Create('Natureza de operação informada não Existe');
    end;
    if (vNaturezaOperacao.NopEmitirReceber = 'R') then
    begin
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_NATUREZA_OPERACAO.Clear;
      dbedtNS_NATUREZA_OPERACAO.SetFocus;
      raise Exception.Create('Natureza de operação informada deve ser de EMISSÃO');
    end;
    if (vNaturezaOperacao.NopStatus = 'I') then
    begin
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_NATUREZA_OPERACAO.Clear;
      dbedtNS_NATUREZA_OPERACAO.SetFocus;
      raise Exception.Create('Natureza de operação INATIVA não pode ser informada na Nota Fiscal.');
    end;

    edtDescricaoNatOp.Text := vNaturezaOperacao.NopDescricaoNF;

    if (Acao = 'I') then
    begin
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_OUTRAS_INFORMACOES.Asstring    := vNaturezaOperacao.NopMensagem;

      CarregarDadosLC116;
      AjustarControlesTela('NAT.OP');

      if (vNaturezaOperacao.NopRegraTributaria > 0) then
      begin
        DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_REGRA_NAT.AsInteger := vNaturezaOperacao.NopRegraTributaria;
        CarregarDadosRegraTributaria();
      end
      else
        DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_REGRA_NAT.Clear;

      // Aplicar um commit não cíclico
      // Para Garantir gravação imediata da NATUREZA DE OPERAÇÃO no BD
      if (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICO.State in [dsEdit, dsInsert]) then
        DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICO.Post;

      if (DMNotaFiscalServico.fdtrnsNotaFiscalServico.Active) then
        DMNotaFiscalServico.fdtrnsNotaFiscalServico.CommitRetaining;

      // 6 - Colocar o dataset em modo de edição
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICO.Edit;
    end;
  end;
end;

procedure TFrmManNotaFiscalServico.CarregarDadosNBS;
var
  vNCM: TNCM;
begin
  edtDescricaoNBS.Clear;
  if (Trim(DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_NBS.AsString) = EmptyStr) then
    exit;
  vNCM := UClassNCM.RetornarDadosNCM(DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_NBS.AsString);
  try
    if ((Acao = 'I') or (Acao = 'A')  or (Acao = 'DP')) then
    begin
      if (vNCM.NcmCodigo = EmptyStr) then
      begin
        DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_NBS.Clear;
        dbedtNS_SERVICO_COD_NACIONAL.SetFocus;
        raise Exception.Create('O código informado não encontrado na tabela IBPT.');
      end;
      if (vNCM.NcmStatus = 'I') then
      begin
        DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_NBS.Clear;
        dbedtNS_SERVICO_COD_NACIONAL.SetFocus;
        raise Exception.Create('Código INATIVO não pode ser informado.');
      end;
      if (vNCM.NcmTipo <> '1') and (vNCM.NcmTipo <> '2') then
      begin
        DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_NBS.Clear;
        dbedtNS_SERVICO_COD_NACIONAL.SetFocus;
        raise Exception.Create('Apenas códigos do tipo NBS e LC116 podem ser informados na Nota de Serviço.');
      end;
    end;
    edtDescricaoNBS.Text := vNCM.NcmDescricao;
  finally
    FreeAndNil(vNCM);
  end;
end;

procedure TFrmManNotaFiscalServico.CarregarDadosRegraTributaria;
var
  vRegra: TRegraTributaria;
begin
  if not(DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_REGRA_NAT.AsInteger > 0) then
  begin
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'DP') then
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_REGRA_NAT.Clear;
    Exit;
  end;
  vRegra := TRegraTributariaController.RetornarDadosRegraTributaria(DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_REGRA_NAT.AsInteger);
  try
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'DP')  then
    begin
      if (vRegra.RtbId = 0) then
      begin
        DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_REGRA_NAT.Clear;
        dbedtNS_REGRA_NAT.SetFocus;
        raise Exception.Create('Regra Tributária informada não Existe');
      end;
      TNotaFiscalServicoTrib.CarregarRegraTributaria;
      TNotaFiscalServicoTrib.CalcularValorRegraTributaria;
    end;
    CarregarDadosClassTrib;
  finally
    FreeAndnil(vRegra);
  end;
end;

procedure TFrmManNotaFiscalServico.CarregarDadosLC116;
var
  vNCM: TNCM;
begin
  edtDescricaoNCM.Clear;
  if (Trim(DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_SERVICO_COD_NACIONAL.AsString) = EmptyStr) then
    exit;
  vNCM := UClassNCM.RetornarDadosNCM(DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_SERVICO_COD_NACIONAL.AsString);
  try
    if ((Acao = 'I') or (Acao = 'A') or (Acao = 'DP')) then
    begin
      if (vNCM.NcmCodigo = EmptyStr) then
      begin
        DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_SERVICO_COD_NACIONAL.Clear;
        dbedtNS_SERVICO_COD_NACIONAL.SetFocus;
        raise Exception.Create('O código informado não encontrado na tabela IBPT.');
      end;
      if (vNCM.NcmStatus = 'I') then
      begin
        DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_SERVICO_COD_NACIONAL.Clear;
        dbedtNS_SERVICO_COD_NACIONAL.SetFocus;
        raise Exception.Create('Código INATIVO não pode ser informado.');
      end;
      if (vNCM.NcmTipo <> '1') and (vNCM.NcmTipo <> '2') then
      begin
        DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_SERVICO_COD_NACIONAL.Clear;
        dbedtNS_SERVICO_COD_NACIONAL.SetFocus;
        raise Exception.Create('Apenas códigos do tipo NBS e LC116 podem ser informados na Nota de Serviço.');
      end;
    end;
    edtDescricaoNCM.Text := vNCM.NcmDescricao;
  finally
    FreeAndNil(vNCM);
  end;
end;

procedure TFrmManNotaFiscalServico.CarregarDadosUsuarioCancel;
var
  vUsuario: TUsuario;
begin
  edtNomeUsuarioCancel.Clear;
  if not(DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSENFSE_USUARIO_CANCEL.AsInteger > 0) then
    exit;
  vUsuario := UClassUsuario.RetornarDadosUsuario(DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSENFSE_USUARIO_CANCEL.AsInteger);
  try
    edtNomeUsuarioCancel.Text := vUsuario.UsuNome;
  finally
    FreeAndNil(vUsuario);
  end;
end;

procedure TFrmManNotaFiscalServico.CarregarDadosUsuarioNFE;
var
  vUsuario: TUsuario;
begin
  edtNomeUsuario.Clear;
  if not(DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSENFSE_USUARIO.AsInteger > 0) then
    exit;
  vUsuario := UClassUsuario.RetornarDadosUsuario(DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSENFSE_USUARIO.AsInteger);
  try
    edtNomeUsuario.Text := vUsuario.UsuNome;
  finally
    FreeAndNil(vUsuario);
  end;
end;

procedure TFrmManNotaFiscalServico.dbchkNS_CALCULAR_MANUALPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  try
    UClassNotaFiscalServico.CalcularValorNotaFiscal(Acao);
    dbedtNS_VALOR_BC_ISS.Enabled := DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_CALCULAR_MANUAL.AsString = 'S';
    dbedtNS_VALOR_TOTAL.Enabled := DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_CALCULAR_MANUAL.AsString = 'S';
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalServico.dbchkNS_COFINS_RETIDOPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  try
    UClassNotaFiscalServico.CalcularValorNotaFiscal(Acao);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalServico.dbchkNS_CSLL_RETIDOPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  try
    UClassNotaFiscalServico.CalcularValorNotaFiscal(Acao);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalServico.dbchkNS_INSS_RETIDOPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  try
    UClassNotaFiscalServico.CalcularValorNotaFiscal(Acao);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalServico.dbchkNS_IR_RETIDOPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  try
    UClassNotaFiscalServico.CalcularValorNotaFiscal(Acao);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalServico.dbchkNS_ISS_RETIDOPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  try
    UClassNotaFiscalServico.CalcularValorNotaFiscal(Acao);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalServico.dbchkNS_MONTAR_DESCRICAOPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  try
    UClassNotaFiscalServico.CalcularValorNotaFiscal(Acao);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalServico.dbchkNS_PIS_RETIDOPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  try
    UClassNotaFiscalServico.CalcularValorNotaFiscal(Acao);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalServico.dbedtNFSE_LINKButtonClick(Sender: TObject);
begin
  inherited;
  // GerarLink
  try
    if not(DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSE.State = dsEdit) then
      DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSE.Edit;
    if (usarNFSeX) then
    begin
      if (MessageDlg('Tem certeza que deseja gerar link?', mtConfirmation, mbYesNo, 0) = mrYes) then
      begin
        DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSENFSE_LINK.AsString := UClassNFSeX.GerarLink(DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_NUMERO.AsString,
                                                                                              DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSENFSE_COD_VERIFICACAO.AsString);
      end;
    end
    else
      DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSENFSE_LINK.AsString := UClassNFSe.GerarLink(DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_NUMERO.AsString,
                                                                                              DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSENFSE_COD_VERIFICACAO.AsString);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalServico.dbedtNST_IBS_CBS_CLASS_TRIBButtonClick(
  Sender: TObject);
var
 vClassTribTemp: string;
begin
  inherited;
  try
    vClassTribTemp := TClassTribController.AbrirTelaPesquisa(Self, '');
    if (vClassTribTEmp <> EmptyStr) then
    begin
      DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_IBS_CBS_CLASS_TRIB.AsString := vClassTribTemp;
      CarregarDadosClassTrib;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalServico.dbedtNST_IBS_CBS_CLASS_TRIBExit(
  Sender: TObject);
begin
  inherited;
  try
    CarregarDadosClassTrib;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalServico.dbedtNST_IND_OPERACAOButtonClick(
  Sender: TObject);
var
  vIndOp: String;
begin
  inherited;
  try
    vIndOp := TIndOperacaoController.AbrirTelaPesquisa(Self);
    if (vIndOp <> EmptyStr) then
    begin
      DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_TRIBNST_IND_OPERACAO.AsString := vIndOp;
      CarregarDadosIndOperacao();
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;


procedure TFrmManNotaFiscalServico.dbedtNST_IND_OPERACAOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosIndOperacao();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalServico.dbedtNS_ALIQ_COFINSExit(Sender: TObject);
begin
  inherited;
  try
    UClassNotaFiscalServico.CalcularCOFINS('%');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalServico.dbedtNS_ALIQ_CSLLExit(Sender: TObject);
begin
  inherited;
  try
    UClassNotaFiscalServico.CalcularCSLL('%');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalServico.dbedtNS_ALIQ_DEDUCAOExit(Sender: TObject);
begin
  inherited;
  try
    CalcularValorNotaFiscal(Acao);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalServico.dbedtNS_ALIQ_INSSExit(Sender: TObject);
begin
  inherited;
  try
    UClassNotaFiscalServico.CalcularINSS('%');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalServico.dbedtNS_ALIQ_IRExit(Sender: TObject);
begin
  inherited;
  try
    UClassNotaFiscalServico.CalcularIR('%');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalServico.dbedtNS_ALIQ_ISSExit(Sender: TObject);
begin
  inherited;
  try
    UClassNotaFiscalServico.CalcularISS('%');
    try
      dbedtNS_ALIQ_PIS.setfocus;
    except
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalServico.dbedtNS_ALIQ_PISExit(Sender: TObject);
begin
  inherited;
  try
    UClassNotaFiscalServico.CalcularPIS('%');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalServico.dbedtNS_CIDADE_INCIDENCIAButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    try
      FrmPesquisar := TFrmPesquisar.Create(Self, DMCidade.fdqryPESQUISA_CIDADE, 740, 500);
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Cidade';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_CIDADE_INCIDENCIA.AsInteger := DMCidade.fdqryPESQUISA_CIDADECID_ID.AsInteger;
        CarregarDadosCidadeIncidencia;
        dbedtNS_CIDADE_INCIDENCIA.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalServico.dbedtNS_CIDADE_INCIDENCIAExit(
  Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCidadeIncidencia();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalServico.dbedtNS_CIDADE_SERVICOButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    try
      FrmPesquisar := TFrmPesquisar.Create(Self, DMCidade.fdqryPESQUISA_CIDADE, 740, 500);
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Cidade';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_CIDADE_SERVICO.AsInteger := DMCidade.fdqryPESQUISA_CIDADECID_ID.AsInteger;
        CarregarDadosCidadeServico;
        dbedtNS_CIDADE_SERVICO.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalServico.dbedtNS_CIDADE_SERVICOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCidadeServico();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalServico.dbedtNS_NATUREZA_OPERACAOButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, uClassNaturezaOperacao.RetornarQueryPesquisa('E'), 800, 500);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Natureza Operação';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_NATUREZA_OPERACAO.AsInteger := DMNaturezaOperacao.fdqryPESQUISA_NAT_OPNOP_ID.AsInteger;
        CarregarDadosNatOp;
      end;
    finally
      FrmPesquisar.Release;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalServico.dbedtNS_NATUREZA_OPERACAOExit(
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

procedure TFrmManNotaFiscalServico.dbedtNS_NBSButtonClick(Sender: TObject);
begin
  inherited;
  try
    UclassNCM.AbrirQueryPesquisa('S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DMNCM.fdqryPESQUISA_NCM, 600, 400);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'NBS / LC116';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_NBS.AsString := DMNCM.fdqryPESQUISA_NCMNCM_CODIGO.AsString;
        CarregarDadosNBS;
      end;
    finally
      FrmPesquisar.Release;
      UClassNCM.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalServico.dbedtNS_NBSExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosNBS();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalServico.dbedtNS_NUMERO_RPSButtonClick(Sender: TObject);
begin
  inherited;
  try
    if not(DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_NATUREZA_OPERACAO.AsInteger > 0) then
    begin
      pgcManutencao.ActivePage := tsDadosPrincipais;
      dbedtNS_NATUREZA_OPERACAO.SetFocus;
      raise Exception.Create('Antes de Carregar NÚMERO informe a Natureza de Operação.');
    end;
    if (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_SERIE.AsString = EmptyStr) then
    begin
      pgcManutencao.ActivePage := tsDadosPrincipais;
      dbedtNS_SERIE.SetFocus;
      raise Exception.Create('Antes de Carregar NÚMERO informe a SÉRIE.');
    end;
    DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_NUMERO_RPS.AsInteger := UClassNotaFiscalServico.RetornaProximoNumeroNFSe(DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ID.AsInteger,
                                                                                                                 DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_SERIE.AsInteger);

    dbedtNS_NATUREZA_OPERACAO.Enabled := False;
    // Aplicar um commit não cíclico
    // Para Garantir gravação imediata da NATUREZA DE OPERAÇÃO no BD
    if (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICO.State in [dsEdit, dsInsert]) then
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICO.Post;
    if (DMNotaFiscalServico.fdtrnsNotaFiscalServico.Active) then
      DMNotaFiscalServico.fdtrnsNotaFiscalServico.CommitRetaining;
    // 6 - Colocar o dataset em modo de edição
    DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICO.Edit;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalServico.dbedtNS_NUMERO_RPSKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key =  VK_RETURN) and (dbedtNS_NUMERO_RPS.Text = EmptyStr) then
    dbedtNS_NUMERO_RPSButtonClick(sender);
end;

procedure TFrmManNotaFiscalServico.dbedtNS_PESSOAButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassCliente.RetornaQueryPesquisa, 800, 600);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Clientes';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_PESSOA.AsInteger := DMCliente.fdqryPESQUISA_CLIENTECLI_ID.AsInteger;
      CarregarDadosCliente;
      dbedtNS_PESSOA.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TFrmManNotaFiscalServico.dbedtNS_PESSOAExit(Sender: TObject);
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

procedure TFrmManNotaFiscalServico.dbedtNS_REGRA_NATButtonClick(
  Sender: TObject);
var
  vRegra: Integer;
begin
  inherited;
  try
    vRegra := TRegraTRibutariaController.AbrirTelaPesquisa(Self);;
    if (vRegra > 0) then
    begin
      DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_REGRA_NAT.AsInteger := vRegra;
      CarregarDadosRegraTributaria;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalServico.dbedtNS_REGRA_NATExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosRegraTributaria;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalServico.dbedtNS_SERVICO_COD_NACIONALButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    UclassNCM.AbrirQueryPesquisa('S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DMNCM.fdqryPESQUISA_NCM, 600, 400);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'NBS / LC116';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_SERVICO_COD_NACIONAL.AsString := DMNCM.fdqryPESQUISA_NCMNCM_CODIGO.AsString;
        CarregarDadosLC116;
      end;
    finally
      FrmPesquisar.Release;
      UClassNCM.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalServico.dbedtNS_SERVICO_COD_NACIONALExit(
  Sender: TObject);
begin
  inherited;
  try
    CarregarDadosLC116();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalServico.dbedtNS_VALOR_BC_ISSExit(Sender: TObject);
begin
  inherited;
  try
    CalcularValorNotaFiscal(Acao);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalServico.dbedtNS_VALOR_COFINSExit(Sender: TObject);
begin
  inherited;
  try
    UClassNotaFiscalServico.CalcularCOFINS('V');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalServico.dbedtNS_VALOR_CSLLExit(Sender: TObject);
begin
  inherited;
  try
    UClassNotaFiscalServico.CalcularCSLL('V');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalServico.dbedtNS_VALOR_DEDUCOESExit(Sender: TObject);
begin
  inherited;
  try
    CalcularValorNotaFiscal(Acao);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalServico.dbedtNS_VALOR_DESC_CONDICExit(
  Sender: TObject);
begin
  inherited;
  try
    CalcularValorNotaFiscal(Acao);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalServico.dbedtNS_VALOR_DESC_INCONDExit(
  Sender: TObject);
begin
  inherited;
  try
    CalcularValorNotaFiscal(Acao);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalServico.dbedtNS_VALOR_INSSExit(Sender: TObject);
begin
  inherited;
  try
    UClassNotaFiscalServico.CalcularCOFINS('%');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalServico.dbedtNS_VALOR_IRExit(Sender: TObject);
begin
  inherited;
  try
    UClassNotaFiscalServico.CalcularIr('V');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalServico.dbedtNS_VALOR_ISSExit(Sender: TObject);
begin
  inherited;
  try
    UClassNotaFiscalServico.CalcularISS('V');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalServico.dbedtNS_VALOR_OUT_RETENCOESExit(
  Sender: TObject);
begin
  inherited;
  try
    UClassNotaFiscalServico.CalcularValorNotaFiscal(Acao);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalServico.dbedtNS_VALOR_PISExit(Sender: TObject);
begin
  inherited;
  try
    UClassNotaFiscalServico.CalcularPIS('V');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalServico.dbedtNS_VALOR_SERVICOSExit(Sender: TObject);
begin
  inherited;
  try
    CalcularValorNotaFiscal(Acao);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalServico.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassRegistroUtilizado.ExcluirRegistroUtilizado('NOTA SERVICO', IntToStr(ParametroAbertura.pInteger01));
  FreeAndNil(vNaturezaOperacao);
  UClassNotaFiscalServico.FecharQueryLookups;
  UClassAuditoria.FecharQueryAuditoriaRegistro;
  if (DMNotaFiscalServico.fdtrnsNotaFiscalServico.Active) then
    DMNotaFiscalServico.fdtrnsNotaFiscalServico.Commit;
end;

procedure TFrmManNotaFiscalServico.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (pgcManutencao.ActivePage.Name = 'tsNFSE') then
  begin
    if (Shift = [ssAlt]) and (UpperCase(char(key)) = 'G')then
    begin
      dbcbbNS_STATUS_NFSE2.Enabled := not(dbcbbNS_STATUS_NFSE2.Enabled);
    end;
  end;
end;

procedure TFrmManNotaFiscalServico.FormShow(Sender: TObject);
begin
  inherited;
  // 10-07-2025 - DIEGO - Não sei pq isso estava aqui,
  // mas abria a tela sem carregar os dados qdo dava algum erro ao configurar como caminho da pasta
  // separei o try except
  try
    usarNFSeX := (TGlobal.GetInstance.EmpnTipoNFSe = 'NFSeX');
    if UsarNfsex then
      UClassNFSeX.ConfigurarComponenteNFSE
    else
      UClassNFSe.ConfigurarComponenteNFSE;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICO), mtWarning, [mbOK], 0);
    end;
  end;

  try
    // Abrir todas Querys Lookups Necessárias
    UClassNotaFiscalServico.AbrirQueryLookups(Acao);
    UClassNotaFiscalServico.IniciarCadastro(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_ID.AsInteger;
    UClassRegistroUtilizado.IncluirRegistroUtilizado('NOTA SERVICO', IntToStr(ParametroAbertura.pInteger01), Acao);

    AjustarControlesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalServico.dbedtNS_CIDADE_OBRAButtonClick(Sender: TObject);
begin
  inherited;
  try
    try
      FrmPesquisar := TFrmPesquisar.Create(Self, DMCidade.fdqryPESQUISA_CIDADE, 740, 500);
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Cidade';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_OBRA_MUNICIPIO.AsInteger := DMCidade.fdqryPESQUISA_CIDADECID_ID.AsInteger;
        CarregarDadosCidadeObra;
        dbedtNS_CIDADE_OBRA.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalServico.MostrarMsgAlerta(pMsg: String);
begin
  FrmMsgAlerta := TFrmMsgAlerta.Create(Self, pMsg, 'ALERTA');
  try
    FrmMsgAlerta.ShowModal;
  finally
    FreeAndNil(FrmMsgAlerta);
  end;
end;

procedure TFrmManNotaFiscalServico.pgcManutencaoChange(Sender: TObject);
begin
  inherited;
  if (pgcManutencao.ActivePage.Name = 'tsItens') then
  begin
    AjustarControlesTela('ITENS');
  end
  else
  if (pgcManutencao.ActivePage.Name = 'tsNFSe') then
  begin
    if ((Acao = 'I') or (Acao = 'A') or (Acao = 'DP')) and (not(ValidarCampos(mensagem, 'GRAVAR'))) then
      raise Exception.Create(mensagem);
    AjustarControlesTela('NFE')
  end;
end;

procedure TFrmManNotaFiscalServico.pgcNFeChange(Sender: TObject);
begin
  inherited;
  if (pgcNFe.ActivePage = tsXMLNFe) and (DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSENFSE_XML.AsString <> EmptyStr) then
  begin
    UClassNFSe.LoadXML(DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSENFSE_XML.AsString, wbXML);
  end
  else
  if (pgcNFe.ActivePage = tsXMLRPS) and (DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSENFSE_XML_RPS.AsString <> EmptyStr) then
  begin
    UClassNFSe.LoadXML(DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSENFSE_XML_RPS.AsString, wbRPS);
  end;
end;

procedure TFrmManNotaFiscalServico.PreecherLogConsultarPorRPS;
var
  i: integer;
begin
  with DMNFSe.ACBrNFSeX.WebService do
  begin
    with ConsultaNFSeporRps do
    begin
      memoLog.Lines.Add('Método Executado: ' + MetodoToStr(tmConsultarNFSePorRps));
      memoLog.Lines.Add(' ');
      memoLog.Lines.Add('Parâmetros de Envio');
      memoLog.Lines.Add('Numero do Rps : ' + NumeroRps);
      memoLog.Lines.Add('Série do Rps  : ' + SerieRps);
      memoLog.Lines.Add('Numero nota : ' + NumeroNota);
      memoLog.Lines.Add(' ');
      memoLog.Lines.Add('Parâmetros de Retorno');
      memoLog.Lines.Add('Numero do Lote: ' + NumeroLote);
      memoLog.Lines.Add('Numero do Prot: ' + Protocolo);
      memoLog.Lines.Add('Situação      : ' + Situacao);
      memoLog.Lines.Add('Data          : ' + DateToStr(Data));
      memoLog.Lines.Add('Desc. Situação: ' + DescSituacao);
      memoLog.Lines.Add('ID Nota       : ' + idNota);
      memoLog.Lines.Add('Link          : ' + Link);
      memoLog.Lines.Add('Sucesso       : ' + BoolToStr(Sucesso, True));

//            LoadXML(XmlEnvio, WBXmlEnvio, 'temp1.xml');
//            LoadXML(XmlRetorno, WBXmlRetorno, 'temp2.xml');

      if Erros.Count > 0 then
      begin
        memoLog.Lines.Add(' ');
        memoLog.Lines.Add('Erro(s):');
        for i := 0 to Erros.Count -1 do
        begin
          memoLog.Lines.Add('Código  : ' + Erros[i].Codigo);
          memoLog.Lines.Add('Mensagem: ' + Erros[i].Descricao);
          memoLog.Lines.Add('Correção: ' + Erros[i].Correcao);
          memoLog.Lines.Add('---------');
        end;
      end;

      if Alertas.Count > 0 then
      begin
        memoLog.Lines.Add(' ');
        memoLog.Lines.Add('Alerta(s):');
        for i := 0 to Alertas.Count -1 do
        begin
          memoLog.Lines.Add('Código  : ' + Alertas[i].Codigo);
          memoLog.Lines.Add('Mensagem: ' + Alertas[i].Descricao);
          memoLog.Lines.Add('Correção: ' + Alertas[i].Correcao);
          memoLog.Lines.Add('---------');
        end;
      end;
    end;
  end;
end;

procedure TFrmManNotaFiscalServico.PreencherLog(aMetodo: TMetodo);
var
  i: Integer;
begin
  memoLog.Clear;
  memoLog.Lines.Clear;
  memoLog.Update;

  with DMNFSe.ACBrNFSeX.WebService do
  begin
    case aMetodo of
      tmRecepcionar,
      tmTeste:
        begin
          PreencherLogTransmissao;
        end;

      tmRecepcionarSincrono,
      tmGerar:
        begin
          with Emite do
          begin
            memoLog.Lines.Add('Método Executado: ' + ModoEnvioToStr(ModoEnvio));
            memoLog.Lines.Add(' ');
            memoLog.Lines.Add('Parâmetros de Envio');
            memoLog.Lines.Add('Numero do Lote: ' + NumeroLote);
            memoLog.Lines.Add(' ');
            memoLog.Lines.Add('Parâmetros de Retorno');
            memoLog.Lines.Add('Data de Envio : ' + DateToStr(Data));
            memoLog.Lines.Add('Numero do Prot: ' + Protocolo);
            memoLog.Lines.Add('Numero da Nota: ' + NumeroNota);
            memoLog.Lines.Add('Link          : ' + Link);
            memoLog.Lines.Add('Código Verif. : ' + CodigoVerificacao);
            memoLog.Lines.Add('Sucesso       : ' + BoolToStr(Sucesso, True));

//            LoadXML(XmlEnvio, WBXmlEnvio, 'temp1.xml');
//            LoadXML(XmlRetorno, WBXmlRetorno, 'temp2.xml');

            if Erros.Count > 0 then
            begin
              memoLog.Lines.Add(' ');
              memoLog.Lines.Add('Erro(s):');
              for i := 0 to Erros.Count -1 do
              begin
                memoLog.Lines.Add('Código  : ' + Erros[i].Codigo);
                memoLog.Lines.Add('Mensagem: ' + Erros[i].Descricao);
                memoLog.Lines.Add('Correção: ' + Erros[i].Correcao);
                memoLog.Lines.Add('---------');
              end;
            end;

            if Alertas.Count > 0 then
            begin
              memoLog.Lines.Add(' ');
              memoLog.Lines.Add('Alerta(s):');
              for i := 0 to Alertas.Count -1 do
              begin
                memoLog.Lines.Add('Código  : ' + Alertas[i].Codigo);
                memoLog.Lines.Add('Mensagem: ' + Alertas[i].Descricao);
                memoLog.Lines.Add('Correção: ' + Alertas[i].Correcao);
                memoLog.Lines.Add('---------');
              end;
            end;
          end;
        end;

      tmConsultarSituacao:
        begin
          with ConsultaSituacao do
          begin
            memoLog.Lines.Add('Método Executado: ' + MetodoToStr(tmConsultarSituacao));
            memoLog.Lines.Add(' ');
            memoLog.Lines.Add('Parâmetros de Envio');
            memoLog.Lines.Add('Numero do Prot: ' + Protocolo);
            memoLog.Lines.Add('Numero do Lote: ' + NumeroLote);
            memoLog.Lines.Add(' ');
            memoLog.Lines.Add('Parâmetros de Retorno');
            memoLog.Lines.Add('Situação Lote : ' + Situacao);
            memoLog.Lines.Add('Sucesso       : ' + BoolToStr(Sucesso, True));

//            LoadXML(XmlEnvio, WBXmlEnvio, 'temp1.xml');
//            LoadXML(XmlRetorno, WBXmlRetorno, 'temp2.xml');

            if Erros.Count > 0 then
            begin
              memoLog.Lines.Add(' ');
              memoLog.Lines.Add('Erro(s):');
              for i := 0 to Erros.Count -1 do
              begin
                memoLog.Lines.Add('Código  : ' + Erros[i].Codigo);
                memoLog.Lines.Add('Mensagem: ' + Erros[i].Descricao);
                memoLog.Lines.Add('Correção: ' + Erros[i].Correcao);
                memoLog.Lines.Add('---------');
              end;
            end;

            if Alertas.Count > 0 then
            begin
              memoLog.Lines.Add(' ');
              memoLog.Lines.Add('Alerta(s):');
              for i := 0 to Alertas.Count -1 do
              begin
                memoLog.Lines.Add('Código  : ' + Alertas[i].Codigo);
                memoLog.Lines.Add('Mensagem: ' + Alertas[i].Descricao);
                memoLog.Lines.Add('Correção: ' + Alertas[i].Correcao);
                memoLog.Lines.Add('---------');
              end;
            end;
          end;
        end;

      tmConsultarLote:
        begin
          with ConsultaLoteRps do
          begin
            memoLog.Lines.Add('Método Executado: ' + MetodoToStr(tmConsultarLote));
            memoLog.Lines.Add(' ');
            memoLog.Lines.Add('Parâmetros de Envio');
            memoLog.Lines.Add('Numero do Prot: ' + Protocolo);
            memoLog.Lines.Add('Numero do Lote: ' + NumeroLote);
            memoLog.Lines.Add(' ');
            memoLog.Lines.Add('Parâmetros de Retorno');
            memoLog.Lines.Add('Situação Lote : ' + Situacao);
            memoLog.Lines.Add('Sucesso       : ' + BoolToStr(Sucesso, True));

//            LoadXML(XmlEnvio, WBXmlEnvio, 'temp1.xml');
//            LoadXML(XmlRetorno, WBXmlRetorno, 'temp2.xml');

            if Erros.Count > 0 then
            begin
              memoLog.Lines.Add(' ');
              memoLog.Lines.Add('Erro(s):');
              for i := 0 to Erros.Count -1 do
              begin
                memoLog.Lines.Add('Código  : ' + Erros[i].Codigo);
                memoLog.Lines.Add('Mensagem: ' + Erros[i].Descricao);
                memoLog.Lines.Add('Correção: ' + Erros[i].Correcao);
                memoLog.Lines.Add('---------');
              end;
            end;

            if Alertas.Count > 0 then
            begin
              memoLog.Lines.Add(' ');
              memoLog.Lines.Add('Alerta(s):');
              for i := 0 to Alertas.Count -1 do
              begin
                memoLog.Lines.Add('Código  : ' + Alertas[i].Codigo);
                memoLog.Lines.Add('Mensagem: ' + Alertas[i].Descricao);
                memoLog.Lines.Add('Correção: ' + Alertas[i].Correcao);
                memoLog.Lines.Add('---------');
              end;
            end;
          end;
        end;

      tmConsultarNFSePorRps:
        begin
          PreecherLogConsultarPorRPS
        end;

      tmConsultarNFSe,
      tmConsultarNFSePorFaixa,
      tmConsultarNFSeServicoPrestado,
      tmConsultarNFSeServicoTomado:
        begin
          with ConsultaNFSe do
          begin
            memoLog.Lines.Add('Método Executado: ' + MetodoToStr(Metodo));
            memoLog.Lines.Add(' ');
            memoLog.Lines.Add('Parâmetros de Envio');
            memoLog.Lines.Add('Num. Ini. NFSe: ' + InfConsultaNFSe.NumeroIniNFSe);
            memoLog.Lines.Add('Num. Fin. NFSe: ' + InfConsultaNFSe.NumeroFinNFSe);
            memoLog.Lines.Add('Data Inicial  : ' + DateToStr(InfConsultaNFSe.DataInicial));
            memoLog.Lines.Add('Data Final    : ' + DateToStr(InfConsultaNFSe.DataFinal));
            memoLog.Lines.Add(' ');
            memoLog.Lines.Add('Parâmetros de Retorno');
            memoLog.Lines.Add('Sucesso       : ' + BoolToStr(Sucesso, True));

//            LoadXML(XmlEnvio, WBXmlEnvio, 'temp1.xml');
//            LoadXML(XmlRetorno, WBXmlRetorno, 'temp2.xml');

            if Erros.Count > 0 then
            begin
              memoLog.Lines.Add(' ');
              memoLog.Lines.Add('Erro(s):');
              for i := 0 to Erros.Count -1 do
              begin
                memoLog.Lines.Add('Código  : ' + Erros[i].Codigo);
                memoLog.Lines.Add('Mensagem: ' + Erros[i].Descricao);
                memoLog.Lines.Add('Correção: ' + Erros[i].Correcao);
                memoLog.Lines.Add('---------');
              end;
            end;

            if Alertas.Count > 0 then
            begin
              memoLog.Lines.Add(' ');
              memoLog.Lines.Add('Alerta(s):');
              for i := 0 to Alertas.Count -1 do
              begin
                memoLog.Lines.Add('Código  : ' + Alertas[i].Codigo);
                memoLog.Lines.Add('Mensagem: ' + Alertas[i].Descricao);
                memoLog.Lines.Add('Correção: ' + Alertas[i].Correcao);
                memoLog.Lines.Add('---------');
              end;
            end;
          end;
        end;

      tmCancelarNFSe:
        begin
          with CancelaNFSe do
          begin
            memoLog.Lines.Add('Método Executado: ' + MetodoToStr(tmCancelarNFSe));
            memoLog.Lines.Add(' ');
            memoLog.Lines.Add('Parâmetros de Envio');
            memoLog.Lines.Add('Numero da NFSe: ' + InfCancelamento.NumeroNFSe);
            memoLog.Lines.Add('Série da NFSe : ' + InfCancelamento.SerieNFSe);
            memoLog.Lines.Add(' ');
            memoLog.Lines.Add('Parâmetros de Retorno');
            memoLog.Lines.Add('Situação: ' + Situacao);
            memoLog.Lines.Add('Link    : ' + Link);
            memoLog.Lines.Add('Sucesso : ' + BoolToStr(Sucesso, True));
            memoLog.Lines.Add(' ');
            memoLog.Lines.Add('Retorno do Pedido de Cancelamento:');
            memoLog.Lines.Add('Situação : ' + RetCancelamento.Situacao);
            memoLog.Lines.Add('Data/Hora: ' + DateToStr(RetCancelamento.DataHora));
            memoLog.Lines.Add('Mensagem : ' + RetCancelamento.MsgCanc);
            memoLog.Lines.Add('Sucesso  : ' + RetCancelamento.Sucesso);
            memoLog.Lines.Add('Link     : ' + RetCancelamento.Link);

//            LoadXML(XmlEnvio, WBXmlEnvio, 'temp1.xml');
//            LoadXML(XmlRetorno, WBXmlRetorno, 'temp2.xml');

            if Erros.Count > 0 then
            begin
              memoLog.Lines.Add(' ');
              memoLog.Lines.Add('Erro(s):');
              for i := 0 to Erros.Count -1 do
              begin
                memoLog.Lines.Add('Código  : ' + Erros[i].Codigo);
                memoLog.Lines.Add('Mensagem: ' + Erros[i].Descricao);
                memoLog.Lines.Add('Correção: ' + Erros[i].Correcao);
                memoLog.Lines.Add('---------');
              end;
            end;

            if Alertas.Count > 0 then
            begin
              memoLog.Lines.Add(' ');
              memoLog.Lines.Add('Alerta(s):');
              for i := 0 to Alertas.Count -1 do
              begin
                memoLog.Lines.Add('Código  : ' + Alertas[i].Codigo);
                memoLog.Lines.Add('Mensagem: ' + Alertas[i].Descricao);
                memoLog.Lines.Add('Correção: ' + Alertas[i].Correcao);
                memoLog.Lines.Add('---------');
              end;
            end;
          end;

          if DMNFSe.ACBrNFSeX.Configuracoes.Geral.ConsultaAposCancelar and
             DMNFSe.ACBrNFSeX.Provider.ConfigGeral.ConsultaNFSe then
          begin
            with ConsultaNFSe do
            begin
              memoLog.Lines.Add(' ');
              memoLog.Lines.Add(' ');
              memoLog.Lines.Add('Método Executado: ' + MetodoToStr(Metodo));
              memoLog.Lines.Add('Parâmetros de Envio');
              memoLog.Lines.Add('Num. Ini. NFSe: ' + InfConsultaNFSe.NumeroIniNFSe);
              memoLog.Lines.Add('Num. Fin. NFSe: ' + InfConsultaNFSe.NumeroFinNFSe);
              memoLog.Lines.Add(' ');
              memoLog.Lines.Add('Parâmetros de Retorno');
              memoLog.Lines.Add('Sucesso       : ' + BoolToStr(Sucesso, True));

//              LoadXML(XmlEnvio, WBXmlEnvio, 'temp1.xml', 1000);
//              LoadXML(XmlRetorno, WBXmlRetorno, 'temp2.xml', 1000);

              if Erros.Count > 0 then
              begin
                memoLog.Lines.Add(' ');
                memoLog.Lines.Add('Erro(s):');
                for i := 0 to Erros.Count -1 do
                begin
                  memoLog.Lines.Add('Código  : ' + Erros[i].Codigo);
                  memoLog.Lines.Add('Mensagem: ' + Erros[i].Descricao);
                  memoLog.Lines.Add('Correção: ' + Erros[i].Correcao);
                  memoLog.Lines.Add('---------');
                end;
              end;

              if Alertas.Count > 0 then
              begin
                memoLog.Lines.Add(' ');
                memoLog.Lines.Add('Alerta(s):');
                for i := 0 to Alertas.Count -1 do
                begin
                  memoLog.Lines.Add('Código  : ' + Alertas[i].Codigo);
                  memoLog.Lines.Add('Mensagem: ' + Alertas[i].Descricao);
                  memoLog.Lines.Add('Correção: ' + Alertas[i].Correcao);
                  memoLog.Lines.Add('---------');
                end;
              end;
            end;
          end;
        end;

      tmSubstituirNFSe:
        begin
          with SubstituiNFSe do
          begin
            memoLog.Lines.Add('Método Executado: ' + MetodoToStr(tmSubstituirNFSe));
            memoLog.Lines.Add(' ');
            memoLog.Lines.Add('Parâmetros de Envio');
            memoLog.Lines.Add('Numero da NFSe: ' + InfCancelamento.NumeroNFSe);
            memoLog.Lines.Add('Série da NFSe : ' + InfCancelamento.SerieNFSe);
            memoLog.Lines.Add(' ');
            memoLog.Lines.Add('Parâmetros de Retorno');
            memoLog.Lines.Add('Situação: ' + Situacao);
            memoLog.Lines.Add('Link    : ' + Link);
            memoLog.Lines.Add('Sucesso : ' + BoolToStr(Sucesso, True));
            memoLog.Lines.Add('Numero da NFSe Substituida  : ' + NumNotaSubstituida);
            memoLog.Lines.Add('Numero da NFSe Substituidora: ' + NumNotaSubstituidora);
            memoLog.Lines.Add(' ');
            memoLog.Lines.Add('Retorno do Pedido de Cancelamento:');
            memoLog.Lines.Add('Situação : ' + RetCancelamento.Situacao);
            memoLog.Lines.Add('Data/Hora: ' + DateToStr(RetCancelamento.DataHora));
            memoLog.Lines.Add('Mensagem : ' + RetCancelamento.MsgCanc);
            memoLog.Lines.Add('Sucesso  : ' + RetCancelamento.Sucesso);
            memoLog.Lines.Add('Link     : ' + RetCancelamento.Link);

//            LoadXML(XmlEnvio, WBXmlEnvio, 'temp1.xml');
//            LoadXML(XmlRetorno, WBXmlRetorno, 'temp2.xml');

            if Erros.Count > 0 then
            begin
              memoLog.Lines.Add(' ');
              memoLog.Lines.Add('Erro(s):');
              for i := 0 to Erros.Count -1 do
              begin
                memoLog.Lines.Add('Código  : ' + Erros[i].Codigo);
                memoLog.Lines.Add('Mensagem: ' + Erros[i].Descricao);
                memoLog.Lines.Add('Correção: ' + Erros[i].Correcao);
                memoLog.Lines.Add('---------');
              end;
            end;

            if Alertas.Count > 0 then
            begin
              memoLog.Lines.Add(' ');
              memoLog.Lines.Add('Alerta(s):');
              for i := 0 to Alertas.Count -1 do
              begin
                memoLog.Lines.Add('Código  : ' + Alertas[i].Codigo);
                memoLog.Lines.Add('Mensagem: ' + Alertas[i].Descricao);
                memoLog.Lines.Add('Correção: ' + Alertas[i].Correcao);
                memoLog.Lines.Add('---------');
              end;
            end;
          end;
        end;

      tmGerarLote:
        begin
          with Gerar do
          begin
            memoLog.Lines.Add('Método Executado: ' + ModoEnvioToStr(ModoEnvio));
            memoLog.Lines.Add(' ');
            memoLog.Lines.Add('Parâmetros de Envio');
            memoLog.Lines.Add('Numero do Lote: ' + NumeroLote);
            memoLog.Lines.Add(' ');
            memoLog.Lines.Add('Parâmetros de Retorno');
            memoLog.Lines.Add('Nome Arquivo : ' + NomeArq);

//            LoadXML(XmlEnvio, WBXmlEnvio, 'temp1.xml');
//            LoadXML(XmlRetorno, WBXmlRetorno, 'temp2.xml');

            if Erros.Count > 0 then
            begin
              memoLog.Lines.Add(' ');
              memoLog.Lines.Add('Erro(s):');
              for i := 0 to Erros.Count -1 do
              begin
                memoLog.Lines.Add('Código  : ' + Erros[i].Codigo);
                memoLog.Lines.Add('Mensagem: ' + Erros[i].Descricao);
                memoLog.Lines.Add('Correção: ' + Erros[i].Correcao);
                memoLog.Lines.Add('---------');
              end;
            end;

            if Alertas.Count > 0 then
            begin
              memoLog.Lines.Add(' ');
              memoLog.Lines.Add('Alerta(s):');
              for i := 0 to Alertas.Count -1 do
              begin
                memoLog.Lines.Add('Código  : ' + Alertas[i].Codigo);
                memoLog.Lines.Add('Mensagem: ' + Alertas[i].Descricao);
                memoLog.Lines.Add('Correção: ' + Alertas[i].Correcao);
                memoLog.Lines.Add('---------');
              end;
            end;
          end;
        end;

      tmAbrirSessao:
        begin
        end;

      tmFecharSessao:
        begin
        end;
    end;

  end;

  for i := 0 to DMNFSe.ACBrNFSeX.NotasFiscais.Count -1 do
  begin
    memoLog.Lines.Add(' ');
    memoLog.Lines.Add('NFS-e Numero....: ' + DMNFSe.ACBrNFSeX.NotasFiscais.Items[i].NFSe.Numero);
    memoLog.Lines.Add('Cod. Verificacao: ' + DMNFSe.ACBrNFSeX.NotasFiscais.Items[i].NFSe.CodigoVerificacao);
    memoLog.Lines.Add('Prestador.......: ' + DMNFSe.ACBrNFSeX.NotasFiscais.Items[i].NFSe.Prestador.RazaoSocial);
    memoLog.Lines.Add('Tomador.........: ' + DMNFSe.ACBrNFSeX.NotasFiscais.Items[i].NFSe.Tomador.RazaoSocial);
    memoLog.Lines.Add('Status.........: ' + IntToStr(DMNFSe.ACBrNFSeX.NotasFiscais.Items[i].NFSe.Situacao));

    if DMNFSe.ACBrNFSeX.NotasFiscais.Items[i].NFSe.SituacaoNfse = ACBrNFSeXConversao.snCancelado then
      memoLog.Lines.Add('A Nota encontra-se Cancelada.');

    if DMNFSe.ACBrNFSeX.NotasFiscais.Items[i].NomeArq <> '' then
    begin
      memoLog.Lines.Add('Nome do arquivo.: ' + DMNFSe.ACBrNFSeX.Configuracoes.Arquivos.GetPathNFSe() + '\' +
                                               DMNFSe.ACBrNFSeX.NotasFiscais.Items[i].NomeArq);
      if DMNFSe.ACBrNFSeX.Configuracoes.Arquivos.Salvar then
        memoLog.Lines.Add('==> Xml da nota salvo na pasta e com o nome informado acima.')
      else
        memoLog.Lines.Add('==> Xml da nota não salvo em disco.');

      // Na propriedade XmlNfse temos o XML da NFS-e
//      LoadXML(DMNFSe.ACBrNFSeX.NotasFiscais.Items[i].XmlNfse, WBXmlNotas);
    end;
  end;

//  pgRespostas.ActivePageIndex := 0;
end;


procedure TFrmManNotaFiscalServico.PreencherLogTransmissao;
var
  i: integer;
begin
  with DMNFSe.ACBrNFSeX.WebService do
  begin
    with Emite do
    begin
      memoLog.Lines.Add('Método Executado: ' + ModoEnvioToStr(ModoEnvio));
      memoLog.Lines.Add(' ');
      memoLog.Lines.Add('Parâmetros de Envio');
      memoLog.Lines.Add('Numero do Lote: ' + NumeroLote);
      memoLog.Lines.Add(' ');
      memoLog.Lines.Add('Parâmetros de Retorno');
      memoLog.Lines.Add('Data de Envio : ' + DateToStr(Data));
      memoLog.Lines.Add('Numero do Prot: ' + Protocolo);
      memoLog.Lines.Add('Numero da Nota: ' + NumeroNota);
      memoLog.Lines.Add('Link          : ' + Link);
      memoLog.Lines.Add('Código Verif. : ' + CodigoVerificacao);
      memoLog.Lines.Add('Sucesso       : ' + BoolToStr(Sucesso, True));

//            LoadXML(XmlEnvio, WBXmlEnvio, 'temp1.xml');
//            LoadXML(XmlRetorno, WBXmlRetorno, 'temp2.xml');

      if Erros.Count > 0 then
      begin
        memoLog.Lines.Add(' ');
        memoLog.Lines.Add('Erro(s):');
        for i := 0 to Erros.Count -1 do
        begin
          memoLog.Lines.Add('Código  : ' + Erros[i].Codigo);
          memoLog.Lines.Add('Mensagem: ' + Erros[i].Descricao);
          memoLog.Lines.Add('Correção: ' + Erros[i].Correcao);
          memoLog.Lines.Add('---------');
        end;
      end;

      if Alertas.Count > 0 then
      begin
        memoLog.Lines.Add(' ');
        memoLog.Lines.Add('Alerta(s):');
        for i := 0 to Alertas.Count -1 do
        begin
          memoLog.Lines.Add('Código  : ' + Alertas[i].Codigo);
          memoLog.Lines.Add('Mensagem: ' + Alertas[i].Descricao);
          memoLog.Lines.Add('Correção: ' + Alertas[i].Correcao);
          memoLog.Lines.Add('---------');
        end;
      end;
    end;

    if DMNFSe.ACBrNFSeX.Configuracoes.Geral.ConsultaLoteAposEnvio and
       (Emite.Protocolo <> '') then
    begin
      if DMNFSe.ACBrNFSeX.Provider.ConfigGeral.ConsultaSitLote then
      begin
        with ConsultaSituacao do
        begin
          memoLog.Lines.Add(' ');
          memoLog.Lines.Add(' ');
          memoLog.Lines.Add('Método Executado: ' + MetodoToStr(tmConsultarSituacao));
          memoLog.Lines.Add(' ');
          memoLog.Lines.Add('Parâmetros de Envio');
          memoLog.Lines.Add('Numero do Prot: ' + Protocolo);
          memoLog.Lines.Add('Numero do Lote: ' + NumeroLote);
          memoLog.Lines.Add(' ');
          memoLog.Lines.Add('Parâmetros de Retorno');
          memoLog.Lines.Add('Situação Lote : ' + Situacao);
          memoLog.Lines.Add('Sucesso       : ' + BoolToStr(Sucesso, True));

//                LoadXML(XmlEnvio, WBXmlEnvio, 'temp1.xml', 1000);
//                LoadXML(XmlRetorno, WBXmlRetorno, 'temp2.xml', 1000);

          if Erros.Count > 0 then
          begin
            memoLog.Lines.Add(' ');
            memoLog.Lines.Add('Erro(s):');
            for i := 0 to Erros.Count -1 do
            begin
              memoLog.Lines.Add('Código  : ' + Erros[i].Codigo);
              memoLog.Lines.Add('Mensagem: ' + Erros[i].Descricao);
              memoLog.Lines.Add('Correção: ' + Erros[i].Correcao);
              memoLog.Lines.Add('---------');
            end;
          end;

          if Alertas.Count > 0 then
          begin
            memoLog.Lines.Add(' ');
            memoLog.Lines.Add('Alerta(s):');
            for i := 0 to Alertas.Count -1 do
            begin
              memoLog.Lines.Add('Código  : ' + Alertas[i].Codigo);
              memoLog.Lines.Add('Mensagem: ' + Alertas[i].Descricao);
              memoLog.Lines.Add('Correção: ' + Alertas[i].Correcao);
              memoLog.Lines.Add('---------');
            end;
          end;
        end;
      end;

      if DMNFSe.ACBrNFSeX.Provider.ConfigGeral.ConsultaLote then
      begin
        with ConsultaLoteRps do
        begin
          memoLog.Lines.Add(' ');
          memoLog.Lines.Add(' ');
          memoLog.Lines.Add('Método Executado: ' + MetodoToStr(tmConsultarLote));
          memoLog.Lines.Add(' ');
          memoLog.Lines.Add('Parâmetros de Envio');
          memoLog.Lines.Add('Numero do Prot: ' + Protocolo);
          memoLog.Lines.Add('Numero do Lote: ' + NumeroLote);
          memoLog.Lines.Add(' ');
          memoLog.Lines.Add('Parâmetros de Retorno');
          memoLog.Lines.Add('Situação Lote : ' + Situacao);
          memoLog.Lines.Add('Sucesso       : ' + BoolToStr(Sucesso, True));

//                LoadXML(XmlEnvio, WBXmlEnvio, 'temp1.xml', 1000);
//                LoadXML(XmlRetorno, WBXmlRetorno, 'temp2.xml', 1000);

          if Erros.Count > 0 then
          begin
            memoLog.Lines.Add(' ');
            memoLog.Lines.Add('Erro(s):');
            for i := 0 to Erros.Count -1 do
            begin
              memoLog.Lines.Add('Código  : ' + Erros[i].Codigo);
              memoLog.Lines.Add('Mensagem: ' + Erros[i].Descricao);
              memoLog.Lines.Add('Correção: ' + Erros[i].Correcao);
              memoLog.Lines.Add('---------');
            end;
          end;

          if Alertas.Count > 0 then
          begin
            memoLog.Lines.Add(' ');
            memoLog.Lines.Add('Alerta(s):');
            for i := 0 to Alertas.Count -1 do
            begin
              memoLog.Lines.Add('Código  : ' + Alertas[i].Codigo);
              memoLog.Lines.Add('Mensagem: ' + Alertas[i].Descricao);
              memoLog.Lines.Add('Correção: ' + Alertas[i].Correcao);
              memoLog.Lines.Add('---------');
            end;
          end;
        end;
      end;
    end;
  end;
end;

function TFrmManNotaFiscalServico.ValidarCampos(var mensagem: string;
  pSituacao: string): Boolean;
begin
  Result := True;

  {if (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_CIDADE_NOME.AsString = 'MURIAE')
     AND (TGlobal.getInstance.EmpCidadeNome = 'MURIAE')
     and (length(DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_CNPJ_CPF.asstring ) > 11)
     and (DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICONS_DEST_INSC_MUNICIPAL.asstring = '') then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    mensagem := 'Cliente Pessoa Jurídica de Muriaé precisa estar com a inscrição Municipal Preenchida!';
    Result := False;
    Exit;
  end;}

end;

procedure TFrmManNotaFiscalServico.VerificarProvedor;
var
  NomeArqParams: String;
  IniParams: TMemIniFile;
  provedor: String;
  vProvedorEncontrado: Boolean;
begin
  try
    grpStatus.Caption := 'Servidor NFS-e ' + TGLobal.GetInstance.CidNome + ' - ' + TGLobal.GetInstance.EstSigla;

    if (usarNFSeX) then
    begin
      provedor := DMNFSe.ACBrNFSeX.Configuracoes.Geral.xProvedor + ' - ' + VersaoNFSeToStr(DMNFSe.ACBrNFSeX.Configuracoes.Geral.Versao);
    end
    else
    begin
      NomeArqParams := TGLobal.GetInstance.EmpnArqIniNfse + '\Cidades.ini';
      if not FileExists(NomeArqParams) then
        provedor := 'Arquivo de Provedores não encontrado'
      else
      begin
        IniParams := TMemIniFile.Create(NomeArqParams);
        try
          provedor := IniParams.ReadString(TGLobal.GetInstance.CidCodigoMunicipio, 'Provedor', '');

        finally
          IniParams.Free;
        end;
      end;
    end;
    vProvedorEncontrado := (trim(provedor) <> EmptyStr);
    if not(vProvedorEncontrado) then
      provedor := 'Provedor Não Encontrado'
    else
      provedor := 'Provedor: ' + provedor;

    imgVermelho.Visible := not(vProvedorEncontrado);
    imgVerde.Visible := (vProvedorEncontrado);

    lblStatus.Caption := provedor;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

end.
