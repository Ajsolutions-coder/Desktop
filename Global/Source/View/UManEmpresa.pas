unit UManEmpresa;

interface

uses
  System.SysUtils, System.Variants, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.ComCtrls, Vcl.StdCtrls, Vcl.ExtCtrls, UClassGlobal, UClassEmpresa,
  cxContainer, cxDBEdit, cxTextEdit,  cxDBLookupComboBox, Vcl.Mask,
  JvDBControls, JvDBCombobox, FireDAC.Comp.Client,
  JvSelectDirectory, UPrincipal, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxEdit, JvBaseDlg, cxMaskEdit, cxDropDownEdit,
  cxLookupEdit, cxDBLookupEdit, JvExStdCtrls, JvCombobox, JvExMask, JvToolEdit,
  cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.Buttons,
  cxCheckBox, JvBaseEdits, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, cxPCdxBarPopupMenu, cxPC,
  dxBarBuiltInMenu, dxSkinMetropolis, dxSkinMetropolisDark,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinscxPCPainter,
  System.IniFiles, System.StrUtils, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, Data.DB, cxDBData, cxImageComboBox, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridCustomView, cxGrid, cxSpinEdit, cxTimeEdit, JvSpin, JvDBSpinEdit, ACBrCEP, Vcl.Menus, cxButtons,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxSkinWXI,
  dxUIAClasses, ACBrNFSeXConversao;
type
  TFrmManEmpresa = class(TFrmManPadrao)
    grpEmpresa: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    dbedtEMP_FANTASIA: TcxDBTextEdit;
    Label3: TLabel;
    dbedtEMP_RAZAO_SOCIAL: TcxDBTextEdit;
    Label4: TLabel;
    dbedtEMP_CNPJ: TcxDBTextEdit;
    Label5: TLabel;
    dbedtEMP_IE: TcxDBTextEdit;
    Label17: TLabel;
    grpEndereco: TGroupBox;
    Label6: TLabel;
    dbedtEMP_ENDERECO: TcxDBTextEdit;
    Label7: TLabel;
    dbedtEMP_COMPLEMENTO: TcxDBTextEdit;
    Label8: TLabel;
    dbedtEMP_NUMERO: TcxDBTextEdit;
    Label9: TLabel;
    dbedtEMP_BAIRRO: TcxDBTextEdit;
    Label10: TLabel;
    Label11: TLabel;
    dbedtEMP_CEP: TcxDBTextEdit;
    grpContato: TGroupBox;
    Label12: TLabel;
    dbedtEMP_TELEFONE: TcxDBTextEdit;
    Label13: TLabel;
    dbedtEMP_FAX: TcxDBTextEdit;
    Label14: TLabel;
    dbedtEMP_CELULAR: TcxDBTextEdit;
    Label15: TLabel;
    dbedtEMP_EMAIL: TcxDBTextEdit;
    Label16: TLabel;
    dbedtEMP_CONTATO: TcxDBTextEdit;
    dbedtEMP_ID: TcxDBTextEdit;
    cbbEMP_CIDADE: TcxDBLookupComboBox;
    Label18: TLabel;
    lbUF: TLabel;
    Label19: TLabel;
    lbCodMunicipio: TLabel;
    dbedtEMP_DT_INSTITUICAO: TJvDBDateEdit;
    tsConfNFe: TcxTabSheet;
    pnlConfNFe: TPanel;
    grpWebService: TGroupBox;
    Label26: TLabel;
    Label27: TLabel;
    dbcbbEMPN_WS_AMBIENTE: TJvDBComboBox;
    dbcbbEMPN_WS_UF: TJvDBComboBox;
    dlgOpen: TOpenDialog;
    Label32: TLabel;
    dbcbbEMP_CRT: TJvDBComboBox;
    dbcbbEMP_TIPO: TJvDBComboBox;
    Label33: TLabel;
    tsDadosContador: TcxTabSheet;
    pnlDadosContabilidade: TPanel;
    GroupBox1: TGroupBox;
    Label36: TLabel;
    Label37: TLabel;
    dbedtECON_NOME: TcxDBTextEdit;
    dbedtECON_CNPJ: TcxDBTextEdit;
    GroupBox2: TGroupBox;
    Label42: TLabel;
    Label43: TLabel;
    Label44: TLabel;
    Label45: TLabel;
    Label46: TLabel;
    Label47: TLabel;
    Label48: TLabel;
    Label49: TLabel;
    Label50: TLabel;
    Label51: TLabel;
    dbedtECON_ENDERECO: TcxDBTextEdit;
    dbedtECON_COMPLEMENTO: TcxDBTextEdit;
    dbedtECON_NUMERO: TcxDBTextEdit;
    dbedtECON_BAIRRO: TcxDBTextEdit;
    dbedtECON_CEP: TcxDBTextEdit;
    dbcbbECON_CIDADE: TcxDBLookupComboBox;
    GroupBox3: TGroupBox;
    Label52: TLabel;
    Label53: TLabel;
    Label55: TLabel;
    dbedtECON_TELEFONE: TcxDBTextEdit;
    dbedtECON_FAX: TcxDBTextEdit;
    dbedtECON_EMAIL: TcxDBTextEdit;
    Label38: TLabel;
    dbedtECON_CRC: TcxDBTextEdit;
    Label34: TLabel;
    dbedtECON_CPF: TcxDBTextEdit;
    lblMatriz: TLabel;
    dbcbbEMP_EMPRESA_MATRIZ: TcxDBLookupComboBox;
    grp1: TGroupBox;
    lbl3: TLabel;
    dbedtEMP_CAMINHO_DOC_FISCAIS: TJvDBComboEdit;
    tsConfiguracoesCadastros: TcxTabSheet;
    pnlConfCadastros: TPanel;
    tsConfFinanceiro: TcxTabSheet;
    pnlConfFinanceiro: TPanel;
    grpPagamentos: TGroupBox;
    Label41: TLabel;
    Label54: TLabel;
    Label40: TLabel;
    Label35: TLabel;
    edtDescricaoCaixaPag: TcxTextEdit;
    dbedtEMPC_PAG_CAIXA: TJvDBComboEdit;
    edtDescricaoPlanoPag: TcxTextEdit;
    edtPlanoContasPag: TJvComboEdit;
    grpRecebimentos: TGroupBox;
    btnAplicarCaixaPag: TBitBtn;
    btnAplicarPlanoPag: TBitBtn;
    edtDescricaoPlanoContasRec: TcxTextEdit;
    edtPlanoContasRec: TJvComboEdit;
    Label56: TLabel;
    Label57: TLabel;
    Label58: TLabel;
    Label59: TLabel;
    edtDescricaoCaixaRec: TcxTextEdit;
    dbedtEMPC_REC_CAIXA: TJvDBComboEdit;
    btnAplicarCaixaRec: TBitBtn;
    btnAplicarPlanoRec: TBitBtn;
    grpEstoque: TGroupBox;
    dbchkEMPC_ESTOQUE_LOJA: TcxDBCheckBox;
    dbchkEMPC_ESTOQUE_DEPOSITO: TcxDBCheckBox;
    dbchkEMPC_VALIDAR_DADOS_FISCAIS: TcxDBCheckBox;
    Label39: TLabel;
    dbedtEMPC_AUMENTO_TABLET: TJvDBCalcEdit;
    pgcConfiguraNFeMDFe: TcxPageControl;
    tsNFe: TcxTabSheet;
    tsMDFe: TcxTabSheet;
    pnlTotalizadorMDFe: TPanel;
    grpGeral: TGroupBox;
    lbl41: TLabel;
    lblMotivoContigencia: TLabel;
    dbcbbEMPN_GERAL_FORMA_EMISSAO: TJvDBComboBox;
    dbedtEMPN_MOTIVO_CONT: TcxDBTextEdit;
    pnl1: TPanel;
    grpDiretorios: TGroupBox;
    lbl42: TLabel;
    lbl45: TLabel;
    lbl46: TLabel;
    cbbEMPN_GERAL_ARQUIVOS_SCHEMA: TJvDBComboEdit;
    dbedtEMPN_GERAL_LOGO: TJvDBComboEdit;
    cbbEMPN_CAMINHO_XML_RECEBIDO: TJvDBComboEdit;
    cbbEMPN_GERAL_ARQUIVOS_RESPOSTA: TJvDBComboEdit;
    lbl44: TLabel;
    grp2: TGroupBox;
    lbl1: TLabel;
    lblMotivoContigenciaMDFe: TLabel;
    lbl8: TLabel;
    dbcbbEMPN_GERAL_FORMA_EMISSAO_MDFE: TJvDBComboBox;
    dbedtEMPN_MOTIVO_CONT_MDFE: TcxDBTextEdit;
    cbbEMPN_GERAL_ARQ_RESPOSTA_MDFE: TJvDBComboEdit;
    edtEMPN_MODELO_MDFE: TJvDBCalcEdit;
    lbl6: TLabel;
    edtEMPN_SERIE_MDFE: TJvDBCalcEdit;
    lbl9: TLabel;
    grpPIS: TGroupBox;
    Label22: TLabel;
    Label61: TLabel;
    dbedtEMPC_PIS_ALIQ_SAI: TJvDBCalcEdit;
    dbcbbEMPC_PIS_CST_SAI: TJvDBComboBox;
    dbcbbEMPC_PIS_CST_ENT: TJvDBComboBox;
    dbedtEMPC_PIS_ALIQ_ENT: TJvDBCalcEdit;
    grpCONFINS: TGroupBox;
    Label63: TLabel;
    Label66: TLabel;
    dbedtEMPC_COFINS_ALIQ_SAI: TJvDBCalcEdit;
    dbcbbEMPC_COFINS_CST_SAI: TJvDBComboBox;
    dbcbbEMPC_COFINS_CST_ENT: TJvDBComboBox;
    dbedtEMPC_COFINS_ALIQ_ENT: TJvDBCalcEdit;
    grpIPI: TGroupBox;
    Label20: TLabel;
    dbedtEMPC_IPI_ALIQ: TJvDBCalcEdit;
    dbcbbEMPC_IPI_CST: TJvDBComboBox;
    Label21: TLabel;
    Label31: TLabel;
    Label60: TLabel;
    Label62: TLabel;
    Label64: TLabel;
    Label65: TLabel;
    dbcbbEMP_TIPO_EMPRESA: TJvDBComboBox;
    Label67: TLabel;
    dbedtEMPC_REC_JUROS: TJvDBCalcEdit;
    dbedtEMPC_MARKUP_MINIMO: TJvDBCalcEdit;
    lbl12: TLabel;
    dbedtEMPC_MARKUP_MAXIMO: TJvDBCalcEdit;
    lbl13: TLabel;
    lbl14: TLabel;
    dbedtEMPC_REC_MULTA: TJvDBCalcEdit;
    dbedtEMP_VALOR_SALARIO: TJvDBCalcEdit;
    lbl15: TLabel;
    btnNovoSalario: TBitBtn;
    grpCaixaPadrao: TGroupBox;
    Label68: TLabel;
    Label69: TLabel;
    edtCaixaPadrao: TcxTextEdit;
    dbedtEMPC_CAIXA_PADRAO: TJvDBComboEdit;
    dbchkEMPC_VALIDAR_CAIXA: TcxDBCheckBox;
    tsPlanoContas: TcxTabSheet;
    Panel1: TPanel;
    GroupBox5: TGroupBox;
    Label75: TLabel;
    Label76: TLabel;
    edtDescEstDep: TcxTextEdit;
    dbedtEMPC_CONTA_EST_DEP: TJvDBComboEdit;
    edtContaEstDep: TcxTextEdit;
    GroupBox4: TGroupBox;
    Label71: TLabel;
    Label72: TLabel;
    edtDescCustoDep: TcxTextEdit;
    dbedtEMPC_CONTA_CUSTO_DEP: TJvDBComboEdit;
    edtContaCustoDep: TcxTextEdit;
    Label74: TLabel;
    Label78: TLabel;
    edtDescEstLoja: TcxTextEdit;
    dbedtEMPC_CONTA_EST_LOJA: TJvDBComboEdit;
    edtContaEstLoja: TcxTextEdit;
    Label80: TLabel;
    Label81: TLabel;
    edtDescCustoLoja: TcxTextEdit;
    dbedtEMPC_CONTA_CUSTO_LOJA: TJvDBComboEdit;
    edtContaCustoLoja: TcxTextEdit;
    GroupBox6: TGroupBox;
    Label83: TLabel;
    Label84: TLabel;
    Label86: TLabel;
    Label87: TLabel;
    edtDescContaCheque: TcxTextEdit;
    dbedtEMPC_CONTA_CHEQUE_REC: TJvDBComboEdit;
    edtCodContaCheque: TcxTextEdit;
    edtDescContaJuros: TcxTextEdit;
    dbedtEMPC_CONTA_MORA_JUROS: TJvDBComboEdit;
    edtCodContaJuros: TcxTextEdit;
    Label89: TLabel;
    Label90: TLabel;
    edtDescCreditoCliente: TcxTextEdit;
    dbedtEMPC_CONTA_CREDITO_CLI: TJvDBComboEdit;
    edtCodCreditoCliente: TcxTextEdit;
    JvSelectDirectory1: TJvSelectDirectory;
    Label73: TLabel;
    Label77: TLabel;
    edtDescContasReceber: TcxTextEdit;
    dbedtEMPC_REC_PLANO_CONTAS: TJvDBComboEdit;
    edtCodContasReceber: TcxTextEdit;
    Label79: TLabel;
    Label82: TLabel;
    Label85: TLabel;
    Label88: TLabel;
    Label91: TLabel;
    Label92: TLabel;
    Label93: TLabel;
    Label94: TLabel;
    edtDescContaChequeEmitidos: TcxTextEdit;
    dbedtEMPC_CONTA_CHEQUE_EMIT: TJvDBComboEdit;
    edtCodContaChequesEmitidos: TcxTextEdit;
    edtDescMoraJurosPg: TcxTextEdit;
    dbedtEMPC_CONTA_MORA_JUROS_PG: TJvDBComboEdit;
    edtCodContaMoraJurosPg: TcxTextEdit;
    edtDescCreditoFor: TcxTextEdit;
    dbedtEMPC_CONTA_CREDITO_FORN: TJvDBComboEdit;
    edtCodContaCreditoFor: TcxTextEdit;
    edtDescContasPagar: TcxTextEdit;
    dbedtEMPC_PAG_PLANO_CONTAS: TJvDBComboEdit;
    edtCodContasPagar: TcxTextEdit;
    Label95: TLabel;
    dbedtEMPN_ICMS_PARTILHA_UF_DEST: TJvDBCalcEdit;
    Label96: TLabel;
    Label97: TLabel;
    edtDescContaResiduoRec: TcxTextEdit;
    dbedtEMPC_CONTA_RESIDUO_REC: TJvDBComboEdit;
    edtCodContaResiduoRec: TcxTextEdit;
    Label98: TLabel;
    Label99: TLabel;
    edtDescContaResiduoPag: TcxTextEdit;
    dbedtEMPC_CONTA_RESIDUO_PAG: TJvDBComboEdit;
    edtCodContaResiduoPag: TcxTextEdit;
    Label100: TLabel;
    Label101: TLabel;
    edtDescContaDespBancario: TcxTextEdit;
    dbedtEMPC_CONTA_DESP_BANCARIA: TJvDBComboEdit;
    edtCodContaDespBancaria: TcxTextEdit;
    Label104: TLabel;
    Label105: TLabel;
    Label106: TLabel;
    Label107: TLabel;
    edtDescContaDescConc: TcxTextEdit;
    dbedtEMPC_CONTA_DESC_CONCEDIDO: TJvDBComboEdit;
    edtCodContaDescConc: TcxTextEdit;
    edtDescContaDescRec: TcxTextEdit;
    dbedtEMPC_CONTA_DESC_REC: TJvDBComboEdit;
    edtCodContaDescRec: TcxTextEdit;
    Label103: TLabel;
    dbedtEMPC_CAMINHO_FOTOS_PROD: TJvDBComboEdit;
    dbchkEMPC_INFORMAR_COD_PRODUTO: TcxDBCheckBox;
    tsCTe: TcxTabSheet;
    Panel2: TPanel;
    GroupBox7: TGroupBox;
    Label109: TLabel;
    Label110: TLabel;
    Label111: TLabel;
    Label112: TLabel;
    Label113: TLabel;
    Label114: TLabel;
    dbcbbEMPN_GERAL_FORMA_EMISSAO_CTE: TJvDBComboBox;
    dbedtEMPN_MOTIVO_CONT_CTE: TcxDBTextEdit;
    dbcbbEMPN_GERAL_SALVAR_RESPOSTA_CTE: TJvDBComboBox;
    dbedtEMPN_ARQ_RESPOSTA_CTE: TJvDBComboEdit;
    dbedtEMPN_MODELO_CTE: TJvDBCalcEdit;
    dbedtEMPN_SERIE_CTE: TJvDBCalcEdit;
    Label115: TLabel;
    Label116: TLabel;
    dbedtEMPN_RNTRC_MDFE: TcxDBTextEdit;
    dbedtEMPN_CIOT_MDFE: TcxDBTextEdit;
    cxDBCheckBox1: TcxDBCheckBox;
    lbl7: TLabel;
    dbcbbEMPN_TIPO_EMITENTE_MDFE: TJvDBComboBox;
    dbchkEMPC_CLI_FOR_UNIFICADOS: TcxDBCheckBox;
    Label117: TLabel;
    dbedtEMPN_NFE_NR_VIAS: TJvDBCalcEdit;
    tsConfEmail: TcxTabSheet;
    Panel3: TPanel;
    Label118: TLabel;
    Label119: TLabel;
    Label120: TLabel;
    Label121: TLabel;
    Label122: TLabel;
    dbedtEMPN_EMAIL_HOST: TcxDBTextEdit;
    dbedtEMPN_EMAIL_PORTA: TcxDBTextEdit;
    dbedtEMPN_EMAIL_USUARIO: TcxDBTextEdit;
    dbedtEMPN_EMAIL_SENHA: TcxDBTextEdit;
    dbedtEMPN_EMAIL_ASSUNTO: TcxDBTextEdit;
    grpOpcoesEnvio: TGroupBox;
    dbchkEMPN_EMAIL_SSL: TcxDBCheckBox;
    dbchkEMPN_EMAIL_THREAD: TcxDBCheckBox;
    dbchkEMPN_EMAIL_CONFIRMA: TcxDBCheckBox;
    dbchkEMPN_EMAIL_TSL: TcxDBCheckBox;
    Label123: TLabel;
    dbcbbEMP_GERAR_61R: TJvDBComboBox;
    Label124: TLabel;
    dbmskEMP_CPF_RESPONSAVEL: TcxDBMaskEdit;
    Label125: TLabel;
    dbcbbEMPN_WS_SSL_TYPE: TJvDBComboBox;
    dbchkEMPC_OBRIGAR_PLANO_CONTAS: TcxDBCheckBox;
    tsNFCe: TcxTabSheet;
    Panel4: TPanel;
    GroupBox8: TGroupBox;
    Label126: TLabel;
    Label127: TLabel;
    Label128: TLabel;
    dbcbbEMPN_GERAL_FORMA_EMISSAO_NFCE: TJvDBComboBox;
    dbedtEMPN_MOTIVO_CONT_NFCE: TcxDBTextEdit;
    dbedtEMPN_GERAL_ARQ_RESPOSTA_NFCE: TJvDBComboEdit;
    Label130: TLabel;
    dbedtEMPN_CSC_NFCE: TcxDBTextEdit;
    Label131: TLabel;
    Label132: TLabel;
    dbcbbEMPN_WS_UF_NFCE: TJvDBComboBox;
    dbcbbEMPN_WS_SSL_TYPE_NFCE: TJvDBComboBox;
    Label133: TLabel;
    dbcbbEMPN_WS_AMBIENTE_NFCE: TJvDBComboBox;
    Label134: TLabel;
    dbedtEMPN_ID_CSC_NFCE: TcxDBTextEdit;
    grpOpcoesNFE: TGroupBox;
    dbchkEMPN_CAMPOS_FAT_OBRIG: TcxDBCheckBox;
    dbchkEMPN_GERAR_TAG_REPASSE_ICMS: TcxDBCheckBox;
    dbchkEMPN_GERAL_SALVAR_RESPOSTA: TcxDBCheckBox;
    dbchkEMPN_NFE_PREVIEW: TcxDBCheckBox;
    dbedtEMPN_COD_NAT_OPER_NFCE: TJvDBComboEdit;
    Label135: TLabel;
    btnIncluirNatOp: TSpeedButton;
    btnAlterarNatOp: TSpeedButton;
    tsRespTecnico: TcxTabSheet;
    Panel7: TPanel;
    Label144: TLabel;
    Label145: TLabel;
    Label141: TLabel;
    Label142: TLabel;
    Label157: TLabel;
    Label143: TLabel;
    dbedtEMRT_ID_CSRT: TcxDBTextEdit;
    dbedtEMRT_CSRT: TcxDBTextEdit;
    dbedtEMRT_NOME: TcxDBTextEdit;
    dbmskEMRT_CNPJ: TcxDBMaskEdit;
    dbedtEMRT_EMAIL: TcxDBTextEdit;
    dbedtEMRT_TELEFONE: TcxDBTextEdit;
    chckEMPN_NFE_ESCOLHER_IMPRESSORA: TcxDBCheckBox;
    dbcbbEMP_GERAR_CST_CSON: TJvDBComboBox;
    Label136: TLabel;
    dbcbbEMP_CLASSIFICACAO_IPI: TJvDBComboBox;
    lblEnquadro: TLabel;
    Label138: TLabel;
    dbedtEMPN_SERIE_NFE: TJvDBCalcEdit;
    chckECON_AUT_XML: TcxDBCheckBox;
    lbl21: TLabel;
    dbcbbEMPN_TIPO_CARGA_MDFE: TJvDBComboBox;
    tsHerdar: TcxTabSheet;
    pnlReplicar: TPanel;
    grpCadastros: TGroupBox;
    lbl4: TLabel;
    lbl5: TLabel;
    dbcbb1: TJvDBComboBox;
    dbcbbEMPC_EMPRESA_HERDA: TcxDBLookupComboBox;
    chckEMPC_HERDA_CLIENTE: TcxDBCheckBox;
    chckEMPC_HERDA_PRODUTO: TcxDBCheckBox;
    chckEMPC_HERDA_VENDEDOR: TcxDBCheckBox;
    chckEMPC_HERDA_TRANSPORTADOR: TcxDBCheckBox;
    chckEMPC_HERDA_FORNECEDOR: TcxDBCheckBox;
    chckEMPC_HERDA_TABELA: TcxDBCheckBox;
    chckEMPC_HERDA_FORMA_PAGTO: TcxDBCheckBox;
    dbcbbEMPC_TIPO_PLANO_CONTAS: TJvDBComboBox;
    Label139: TLabel;
    pgc1: TcxPageControl;
    tsProxy: TcxTabSheet;
    pnl2: TPanel;
    ts1: TcxTabSheet;
    pnl3: TPanel;
    Label28: TLabel;
    dbedtEMPN_WS_PROXY_HOST: TcxDBTextEdit;
    dbedtEMPN_WS_PROXY_PORTA: TcxDBTextEdit;
    Label29: TLabel;
    lbl2: TLabel;
    Label30: TLabel;
    dbedtEMPN_WS_PROXY_USUARIO: TcxDBTextEdit;
    dbedtEMPN_WS_PROXY_SENHA: TcxDBTextEdit;
    dbcbbEMPN_CERTIFICADO_SSLLIB: TJvDBComboBox;
    Label146: TLabel;
    Label147: TLabel;
    dbcbbEMPN_CERTIFICADO_SSLCRYPTLIB: TJvDBComboBox;
    dbcbbEMPN_CERTIFICADO_SSLHTTPLIB: TJvDBComboBox;
    Label148: TLabel;
    Label149: TLabel;
    dbcbbEMPN_CERTIFICADO_SSLXMLSIGNLIB: TJvDBComboBox;
    dbedtEMPC_PERC_ATACADO_SEMIJOIAS: TJvDBCalcEdit;
    Label151: TLabel;
    dbedtEMPC_PERC_VAREJO_SEMIJOIAS: TJvDBCalcEdit;
    Label152: TLabel;
    chckEMP_VALIDAR_LICENCA: TcxDBCheckBox;
    chckEMPC_DESC_ICMS_CUSTO_MEDIO: TcxDBCheckBox;
    dbedtEMPC_PERC_SHOP_SEMIJOIAS: TJvDBCalcEdit;
    Label153: TLabel;
    Label154: TLabel;
    chckEMPC_USAR_PRECO_PRAZO: TcxDBCheckBox;
    lblHoraIni: TLabel;
    lblHoraFinal: TLabel;
    lblIntervalo: TLabel;
    dbedtEMP_HORA_INICIAL: TcxDBTimeEdit;
    dbedtEMP_HORA_FINAL: TcxDBTimeEdit;
    edtEMP_HORA_INTERVALO: TJvDBSpinEdit;
    dbcbbEMP_STATUS: TJvDBComboBox;
    Label137: TLabel;
    dbcbbEMPC_BUSCA_CEP: TJvDBComboBox;
    lbl20: TLabel;
    btnConsultarCNPJCPF: TSpeedButton;
    tsWhatsApp: TcxTabSheet;
    pnl4: TPanel;
    lbl10: TLabel;
    lbl11: TLabel;
    lbl16: TLabel;
    lbl17: TLabel;
    dbedtEMPC_WHATSUP_IP: TcxDBTextEdit;
    dbedtEMPC_WHATSUP_PORTA: TcxDBTextEdit;
    dbedtEMPC_WHATSUP_PASTA: TJvDBComboEdit;
    dbcbbEMPC_WHATSUP_TIPO: TJvDBComboBox;
    chckEMPN_VENDER_ESTOQUE_NEGATIVO: TcxDBCheckBox;
    dbedtEMP_MENSAGEM_DANFE: TcxDBTextEdit;
    lblMotivoContigencia1: TLabel;
    dbcbbEMPN_VERSAO_NFCE: TJvDBComboBox;
    Label70: TLabel;
    dbcbbEMPN_VERSAO_QRCODE: TJvDBComboBox;
    Label102: TLabel;
    grp3: TGroupBox;
    chckEMPN_GERAL_SALVAR_RESPOSTA_NFCE: TcxDBCheckBox;
    chckEMPN_NFCE_PREVIEW: TcxDBCheckBox;
    chckEMPN_NFCE_ESCOLHER_IMPRESSORA: TcxDBCheckBox;
    chckEMPN_CAMPOS_FAT_OBRIG_NFCE: TcxDBCheckBox;
    chckEMPN_NFCE_CALC_PIS_COFINS: TcxDBCheckBox;
    dbcbbEMPN_VERSAO_NFE: TJvDBComboBox;
    lbl18: TLabel;
    chckEMPN_ASSINCRONO_SINCRONO: TcxDBCheckBox;
    dbedtEMP_CNAE: TcxDBTextEdit;
    Label183: TLabel;
    tsiMendes: TcxTabSheet;
    Panel11: TPanel;
    grpConfiguracoesIMendes: TGroupBox;
    Label108: TLabel;
    dbcbbEMPI_ATIVAR: TJvDBComboBox;
    pnlIMendes: TPanel;
    Label129: TLabel;
    Label140: TLabel;
    Label155: TLabel;
    lblRegimeTrib: TLabel;
    btnConsultarServico: TcxButton;
    dbcbbEMPI_AMBIENTE: TJvDBComboBox;
    dbedtEMPI_CNPJ: TcxDBTextEdit;
    dbcbbEMPI_TIPO_REGIME_NORMAL: TJvDBComboBox;
    grpOutrasIMendes: TGroupBox;
    Label156: TLabel;
    Label158: TLabel;
    Label181: TLabel;
    dbcbbEMPI_REGIME_ESPECIAL: TJvDBComboBox;
    dbcbbEMPI_QTDE_REG: TJvDBComboBox;
    JvDBDateEdit1: TJvDBDateEdit;
    Memo1: TMemo;
    Label159: TLabel;
    dbedtEMPC_TOKEN_HUBDEV: TcxDBTextEdit;
    chckEMPI_REDUCAO_BC_ICMS: TcxDBCheckBox;
    chckEMPC_CLI_FOR_UNIFICADOS: TcxDBCheckBox;
    GroupBox25: TGroupBox;
    Label160: TLabel;
    dbedtEMPC_REC_CARENCIA_DIAS: TJvDBCalcEdit;
    tsNFSe: TcxTabSheet;
    pnl5: TPanel;
    Label161: TLabel;
    Label162: TLabel;
    Label163: TLabel;
    Label164: TLabel;
    Label165: TLabel;
    Label176: TLabel;
    Label177: TLabel;
    dbedtEMPN_ARQUIVO_RESPOSTA_NFSE: TJvDBComboEdit;
    dbedtEMPN_ARQ_SCHEMA_NFSE: TJvDBComboEdit;
    dbchkEMPN_SALVAR_RESPOSTA_NFSE: TcxDBCheckBox;
    dbedtEMPN_WS_USUARIO_NFSE: TcxDBTextEdit;
    dbedtEMPN_WS_FRASE_NFSE: TcxDBTextEdit;
    dbedtEMPN_WS_SENHA_NFSE: TcxDBTextEdit;
    dbedtEMPN_WS_CHAVE_ACESSO_NFSE: TcxDBTextEdit;
    dbedtEMPN_WS_CHAVE_AUT_NFSE: TcxDBTextEdit;
    cxTabSheet1: TcxTabSheet;
    pnl6: TPanel;
    grpCertificado: TGroupBox;
    Label25: TLabel;
    Label24: TLabel;
    Label23: TLabel;
    Label150: TLabel;
    dbedtEMPN_CERTIFICADO_CAMINHO: TJvDBComboEdit;
    dbedtEMPN_CERTIFICADO_SENHA: TcxDBTextEdit;
    dbedtEMPN_CERTIFICADO_SERIAL: TJvDBComboEdit;
    dbedtEMPN_CERTIFICADO_TIMEOUT: TJvDBCalcEdit;
    dbedtEMP_INSC_MUNICIPAL: TcxDBTextEdit;
    Label166: TLabel;
    pgcNFSe: TcxPageControl;
    tsConfNFSe: TcxTabSheet;
    Panel10: TPanel;
    lblArq: TLabel;
    btnVerificarProvedor: TSpeedButton;
    Label174: TLabel;
    Label175: TLabel;
    lblProv: TLabel;
    lblSchemas: TLabel;
    lblVer: TLabel;
    lblVersaoSchemas: TLabel;
    dbedtEMPN_ARQ_INI_NFSE: TJvDBComboEdit;
    dbcbbEMPN_TIPO_NFSE: TJvDBComboBox;
    dbcbbEMPN_TIPO_ENVIO: TJvDBComboBox;
    cxdbchkEMPN_DESTACAR_VALOR_SS_SN: TcxDBCheckBox;
    cxDBCheckBox11: TcxDBCheckBox;
    tsImp: TcxTabSheet;
    pnlImpNFSe: TPanel;
    Label167: TLabel;
    Label168: TLabel;
    Label169: TLabel;
    Label170: TLabel;
    dbedtEMPN_ARQ_REPORT_NFSE: TJvDBComboEdit;
    dbchkEMPN_PREVIEW_NFSE: TcxDBCheckBox;
    dbchkEMPN_DIALOG_NFSE: TcxDBCheckBox;
    dbedtEMPN_NR_VIAS_NFSE: TJvDBCalcEdit;
    dbedtEMPN_PREFEITURA_NFSE: TcxDBTextEdit;
    dbedtEMPN_PREFEITURA_LOGO: TJvDBComboEdit;
    chckEMP_VALIDAR_LICENCA1: TcxDBCheckBox;
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure dbedtEMP_CNPJExit(Sender: TObject);
    procedure dbedtEMP_RAZAO_SOCIALKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtEMP_CNPJKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtEMP_CEPKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtEMP_IEKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtEMP_FANTASIAKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtEMP_ENDERECOKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtEMP_NUMEROKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtEMP_COMPLEMENTOKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtEMP_BAIRROKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtEMP_CONTATOKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtEMP_TELEFONEKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtEMP_FAXKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtEMP_CELULARKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtEMP_CEPExit(Sender: TObject);
    procedure cbbEMP_CIDADEExit(Sender: TObject);
    procedure dbedtEMPN_CERTIFICADO_CAMINHOButtonClick(Sender: TObject);
    procedure dbedtEMPN_GERAL_LOGOButtonClick(Sender: TObject);
    procedure dbedtEMPN_GERAL_ARQUIVOS_RESPOSTAButtonClick(Sender: TObject);
    procedure dbedtEMPN_GERAL_ARQUIVOS_SCHEMAButtonClick(Sender: TObject);
    procedure dbcbbEMPN_GERAL_FORMA_EMISSAOChange(Sender: TObject);
    procedure dbcbbEMP_TIPOChange(Sender: TObject);
    procedure dbedtEMP_CAMINHO_DOC_FISCAISButtonClick(Sender: TObject);
    procedure dbedtEMPC_REC_CAIXAExit(Sender: TObject);
    procedure dbedtEMPC_PAG_CAIXAExit(Sender: TObject);
    procedure dbedtEMPC_PAG_CAIXAButtonClick(Sender: TObject);
    procedure dbedtEMPC_REC_CAIXAButtonClick(Sender: TObject);
    procedure edtPlanoContasRecButtonClick(Sender: TObject);
    procedure edtPlanoContasPagButtonClick(Sender: TObject);
    procedure edtPlanoContasPagExit(Sender: TObject);
    procedure edtPlanoContasRecExit(Sender: TObject);
    procedure btnAplicarCaixaRecClick(Sender: TObject);
    procedure btnAplicarPlanoRecClick(Sender: TObject);
    procedure btnAplicarCaixaPagClick(Sender: TObject);
    procedure btnAplicarPlanoPagClick(Sender: TObject);
    procedure dbedtEMPN_CAMINHO_XML_RECEBIDOButtonClick(Sender: TObject);
    procedure edtEMPN_MODELO_MDFEEnter(Sender: TObject);
    procedure edtEMPN_SERIE_MDFEEnter(Sender: TObject);
    procedure cbbEMPN_GERAL_ARQUIVOS_RESPOSTAButtonClick(Sender: TObject);
    procedure cbbEMPN_GERAL_ARQ_RESPOSTA_MDFEButtonClick(Sender: TObject);
    procedure cbbEMPN_GERAL_ARQUIVOS_SCHEMAButtonClick(Sender: TObject);
    procedure cbbEMPN_CAMINHO_XML_RECEBIDOButtonClick(Sender: TObject);
    procedure btnNovoSalarioClick(Sender: TObject);
    procedure dbedtEMPC_CAIXA_PADRAOButtonClick(Sender: TObject);
    procedure dbedtEMPC_CAIXA_PADRAOExit(Sender: TObject);
    procedure dbedtEMPC_CONTA_EST_DEPExit(Sender: TObject);
    procedure dbedtEMPC_CONTA_EST_LOJAExit(Sender: TObject);
    procedure dbedtEMPC_CONTA_CUSTO_DEPExit(Sender: TObject);
    procedure dbedtEMPC_CONTA_CUSTO_LOJAExit(Sender: TObject);
    procedure dbedtEMPC_CONTA_EST_DEPButtonClick(Sender: TObject);
    procedure dbedtEMPC_CONTA_EST_LOJAButtonClick(Sender: TObject);
    procedure dbedtEMPC_CONTA_CUSTO_DEPButtonClick(Sender: TObject);
    procedure dbedtEMPC_CONTA_CUSTO_LOJAButtonClick(Sender: TObject);
    procedure dbedtEMPC_CONTA_CHEQUE_RECButtonClick(Sender: TObject);
    procedure dbedtEMPC_CONTA_MORA_JUROSButtonClick(Sender: TObject);
    procedure dbedtEMPC_CONTA_CHEQUE_RECExit(Sender: TObject);
    procedure dbedtEMPC_CONTA_MORA_JUROSExit(Sender: TObject);
    procedure dbedtEMPC_CONTA_CREDITO_CLIExit(Sender: TObject);
    procedure dbedtEMPC_CONTA_CREDITO_CLIButtonClick(Sender: TObject);
    procedure dbedtEMPC_REC_PLANO_CONTASButtonClick(Sender: TObject);
    procedure dbedtEMPC_REC_PLANO_CONTASExit(Sender: TObject);
    procedure dbedtEMPC_PAG_PLANO_CONTASButtonClick(Sender: TObject);
    procedure dbedtEMPC_CONTA_CHEQUE_EMITButtonClick(Sender: TObject);
    procedure dbedtEMPC_CONTA_MORA_JUROS_PGButtonClick(Sender: TObject);
    procedure dbedtEMPC_CONTA_CREDITO_FORNButtonClick(Sender: TObject);
    procedure dbedtEMPC_PAG_PLANO_CONTASExit(Sender: TObject);
    procedure dbedtEMPC_CONTA_CHEQUE_EMITExit(Sender: TObject);
    procedure dbedtEMPC_CONTA_MORA_JUROS_PGExit(Sender: TObject);
    procedure dbedtEMPC_CONTA_CREDITO_FORNExit(Sender: TObject);
    procedure dbedtEMPC_CONTA_DESC_CONCEDIDOExit(Sender: TObject);
    procedure dbedtEMPC_CONTA_DESC_RECExit(Sender: TObject);
    procedure dbedtEMPC_CONTA_RESIDUO_RECExit(Sender: TObject);
    procedure dbedtEMPC_CONTA_RESIDUO_PAGExit(Sender: TObject);
    procedure dbedtEMPC_CONTA_DESP_BANCARIAExit(Sender: TObject);
    procedure dbedtEMPC_CONTA_DESP_BANCARIAButtonClick(Sender: TObject);
    procedure dbedtEMPC_CONTA_RESIDUO_PAGButtonClick(Sender: TObject);
    procedure dbedtEMPC_CONTA_RESIDUO_RECButtonClick(Sender: TObject);
    procedure dbedtEMPC_CONTA_DESC_CONCEDIDOButtonClick(Sender: TObject);
    procedure dbedtEMPC_CONTA_DESC_RECButtonClick(Sender: TObject);
    procedure dbedtEMPC_CAMINHO_FOTOS_PRODButtonClick(Sender: TObject);
    procedure dbedtEMPN_CERTIFICADO_SERIALButtonClick(Sender: TObject);
    procedure dbedtEMPN_ARQ_RESPOSTA_CTEButtonClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnChaveOffLineClick(Sender: TObject);
    procedure dbedtEMPN_GERAL_ARQ_RESPOSTA_NFCEButtonClick(Sender: TObject);
    procedure dbedtEMPN_COD_NAT_OPER_NFCEButtonClick(Sender: TObject);
    procedure btnAlterarNatOpClick(Sender: TObject);
    procedure btnIncluirNatOpClick(Sender: TObject);
    procedure chckEMP_VALIDAR_LICENCAClick(Sender: TObject);
    procedure dbcbbEMP_TIPO_EMPRESAChange(Sender: TObject);
    procedure btnConsultarCNPJCPFClick(Sender: TObject);
    procedure pgcManutencaoChange(Sender: TObject);
    procedure dbcbbEMPI_ATIVARChange(Sender: TObject);
    procedure btnConsultarServicoClick(Sender: TObject);
    procedure dbedtEMPN_ARQUIVO_RESPOSTA_NFSEButtonClick(Sender: TObject);
    procedure dbedtEMPN_ARQ_SCHEMA_NFSEButtonClick(Sender: TObject);
    procedure btnVerificarProvedorClick(Sender: TObject);
    procedure dbedtEMPN_ARQ_INI_NFSEButtonClick(Sender: TObject);
    procedure dbedtEMPN_ARQ_REPORT_NFSEButtonClick(Sender: TObject);
    procedure dbedtEMPN_PREFEITURA_LOGOButtonClick(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure FormatarCampos();
    procedure AjustarControlesTela(pSituacao: string);
    procedure CarregarDadosCidade();
    procedure VerificarContigencia();
    procedure CarregarDadosCaixaRec();
    procedure CarregarDadosCaixaPag();
    procedure CarregarPlanoContasRec(pAlterando: Boolean);
    procedure CarregarPlanoContasPag(pAlterando: Boolean);
    procedure CarregarDadosCaixaPadrao();
    procedure CarregarDadosContaEstDep();
    procedure CarregarDadosContaEstLoja();
    procedure CarregarDadosContaCustoDep();
    procedure CarregarDadosContaCustoLoja();
    procedure CarregarDadosContaMoraJuros();
    procedure CarregarDadosContaChequeRec();
    procedure CarregarDadosContaCreditoCliente();
    procedure CarregarDadosContaContasReceber();
    procedure CarregarDadosContaMoraJurosPg();
    procedure CarregarDadosContaChequeEmit();
    procedure CarregarDadosContaCreditoForn();
    procedure CarregarDadosContaContasPagar();
    procedure CarregarDadosContaDescontoRec();
    procedure CarregarDadosContaDescontoConc();
    procedure CarregarDadosContaResiduoRec();
    procedure CarregarDadosContaResiduoPag();
    procedure CarregarDadosContaDespBancaria();
    procedure CarregarDadosNatOp();
  public
    { Public declarations }
  end;
var
  FrmManEmpresa: TFrmManEmpresa;
  vCNPJ, vIE, vCEP, vPodeValidar: String;
  vEmpresaLogada: Integer;
implementation
{$R *.dfm}
uses UDMEmpresa, UClassCidade, UClassCaixa, UClassPlanoContas, UntPesquisar,
  UDMCaixa, UDMPlanoContas, UManPlanoContas, UDMBase, UDMNaturezaOperacao, UManNaturezaOperacao, UClassNaturezaOperacao, UDMCidade, UManConsultaCNPJ, DTImendes, UPrincipalNovo;
procedure TFrmManEmpresa.AjustarControlesTela(pSituacao: string);
begin
  if (pSituacao = 'SHOW') then
  begin
    //btnChaveOffLine.Visible := not(TGlobal.GetInstance.getConexaoInternet) and (TGlobal.GetInstance.UsuarioSistema);
    pnlDados.Enabled := True;
    pgcConfiguraNFeMDFe.ActivePage := tsNFe;
    pgcManutencao.ActivePage := tsDadosPrincipais;
    pnlDadosPrincipais.Enabled := ((Acao = 'I') or (Acao = 'A'));
    lblMatriz.Visible := dbcbbEMP_TIPO.ItemIndex = 1;
    dbcbbEMP_EMPRESA_MATRIZ.Enabled := dbcbbEMP_TIPO.ItemIndex = 1;
    if (dbcbbEMP_TIPO.ItemIndex = 0) then
      DMEmpresa.fdqryTB_EMPRESAEMP_EMPRESA_MATRIZ.IsNull;
    pnlConfNFe.Enabled := ((Acao = 'I') or (Acao = 'A'));
    pnlDadosContabilidade.Enabled := ((Acao = 'I') or (Acao = 'A'));
    pnlConfCadastros.Enabled := ((Acao = 'I') or (Acao = 'A'));
    pnlConfFinanceiro.Enabled := ((Acao = 'I') or (Acao = 'A'));
    pnlConfCadastros.Enabled := ((Acao = 'I') or (Acao = 'A'));
    vCNPJ := DMEmpresa.fdqryTB_EMPRESAEMP_CNPJ.Value;
    vCEP := DMEmpresa.fdqryTB_EMPRESAEMP_CEP.Value;
    CarregarDadosCidade();
    CarregarDadosCaixaRec();
    CarregarDadosCaixaPag();
    CarregarPlanoContasRec(False);
    CarregarPlanoContasPag(False);
    CarregarDadosCaixaPadrao();
    CarregarDadosContaEstDep();
    CarregarDadosContaEstLoja();
    CarregarDadosContaCustoDep();
    CarregarDadosContaCustoLoja();
    CarregarDadosContaMoraJuros();
    CarregarDadosContaChequeRec();
    CarregarDadosContaCreditoCliente();
    CarregarDadosContaContasReceber();
    CarregarDadosContaMoraJurosPg();
    CarregarDadosContaChequeEmit();
    CarregarDadosContaCreditoForn();
    CarregarDadosContaContasPagar();
    CarregarDadosContaDescontoRec();
    CarregarDadosContaDescontoConc();
    CarregarDadosContaResiduoRec();
    CarregarDadosContaResiduoPag();
    CarregarDadosContaDespBancaria();
    FormatarCampos();
    dbcbbEMP_TIPO_EMPRESAChange(Self);
    // Conf Cadastros
    if ((Acao = 'I') or (Acao = 'A')) then
      dbedtEMP_DT_INSTITUICAO.SetFocus;
    VerificarContigencia;
  end;
end;
procedure TFrmManEmpresa.btnAlterarNatOpClick(Sender: TObject);
var
  vAbertura: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMEmpresa.fdqryTB_EMP_CONF_NFEEMPN_COD_NAT_OPER_NFCE.AsInteger > 0))then
    Exit;
  vAbertura.pInteger01 := DMEmpresa.fdqryTB_EMP_CONF_NFEEMPN_COD_NAT_OPER_NFCE.AsInteger;
  try
    FrmManNaturezaOperacao := TFrmManNaturezaOperacao.Create(Self, 'A', vAbertura);
    FrmManNaturezaOperacao.ShowModal;
  finally
    FrmManNaturezaOperacao.Release;
    dbedtEMPN_COD_NAT_OPER_NFCE.SetFocus;
  end;
end;
procedure TFrmManEmpresa.btnAplicarCaixaPagClick(Sender: TObject);
begin
  inherited;
  try
    if not(DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_PAG_CAIXA.AsInteger > 0) then
    begin
      dbedtEMPC_PAG_CAIXA.SetFocus;
      raise Exception.Create('Caixa Não Informardo - VERIFIQUE');
    end;
    UClassEmpresa.AplicarCaixaPagamentos;
    MessageDlg('Caixa Aplicado com Sucesso!', mtConfirmation, [mbOK], 0);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;
procedure TFrmManEmpresa.btnAplicarCaixaRecClick(Sender: TObject);
begin
  inherited;
  try
    if not(DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_REC_CAIXA.AsInteger > 0) then
    begin
      dbedtEMPC_REC_CAIXA.SetFocus;
      raise Exception.Create('Caixa Não Informardo - VERIFIQUE');
    end;
    UClassEmpresa.AplicarCaixaRecebimentos;
    MessageDlg('Caixa Aplicado com Sucesso!', mtConfirmation, [mbOK], 0);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;
procedure TFrmManEmpresa.btnAplicarPlanoPagClick(Sender: TObject);
begin
  inherited;
  try
//    if not(DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_PAG_PLANO_CONTAS.AsInteger > 0) then
//    begin
//      edtPlanoContasPag.SetFocus;
//      raise Exception.Create('Plano Contas Não Informardo - VERIFIQUE');
//    end;
    UClassEmpresa.AplicarPlanoPagamentos;
    MessageDlg('Plano Contas Aplicado com Sucesso!', mtConfirmation, [mbOK], 0);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;
procedure TFrmManEmpresa.btnAplicarPlanoRecClick(Sender: TObject);
begin
  inherited;
  try
    if not(DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_REC_PLANO_CONTAS.AsInteger > 0) then
    begin
      edtPlanoContasRec.SetFocus;
      raise Exception.Create('Plano Contas Não Informardo - VERIFIQUE');
    end;
    UClassEmpresa.AplicarPlanoRecebimentos;
    MessageDlg('Plano Contas Aplicado com Sucesso!', mtConfirmation, [mbOK], 0);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;
procedure TFrmManEmpresa.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' na Empresa?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassEmpresa.FinalizarCadastro('CAN', Acao);
    ModalResult := mrCancel;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMEmpresa.fdqryTB_EMPRESA), mtWarning, [mbOK], 0);
    end;
  end;
end;
procedure TFrmManEmpresa.btnChaveOffLineClick(Sender: TObject);
begin
  inherited;
  UClassEmpresa.GravarSerial(DMEmpresa.fdqryTB_EMPRESAEMP_ID.AsInteger, TGlobal.GetInstance.Criptografa(DMEmpresa.fdqryTB_EMPRESAEMP_CNPJ.AsString, 7));
end;
procedure TFrmManEmpresa.btnConfirmarClick(Sender: TObject);
var
  vHintNFe: THintWindow;
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir a Empresa?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassEmpresa.FinalizarCadastro('CON', Acao);
    if (vEmpresaLogada = TGlobal.GetInstance.EmpId) then
    begin
      // CARREGAR PARÂMETROS DO SISTEMA
      vHintNFe := TGlobal.GetInstance.MensagemAviso('ATUALIZANDO PARAMETROS DO SISTEMA...', 1000);
      try
        TGlobal.GetInstance.CarregarParametrosSistema(vEmpresaLogada, TGlobal.GetInstance.UsuId);
        if (TGlobal.GetInstance.TipoMenu = 0) then
          frmPrincipal.CarregarParametrosSistema()
        else
          frmPrincipalNovo.CarregarParametrosSistema();
      finally
        FreeAndNil(vHintNFe);
      end;
    end;
    ModalResult := mrOk;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMEmpresa.fdqryTB_EMPRESA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManEmpresa.btnConsultarCNPJCPFClick(Sender: TObject);
var
  vCidade: TCidade;
begin
  inherited;

  // Consultar CNPJ
  try
    FrmManConsultaCNPJ := TFrmManConsultaCNPJ.Create(Self, 'IMP', ParametroAbertura);
    FrmManConsultaCNPJ.medtCNPJ.Text := TGlobal.GetInstance.RemoveMascara(Trim(dbedtEMP_CNPJ.Text));
    if (FrmManConsultaCNPJ.ShowModal = mrOk) then
    begin
      DMEmpresa.fdqryTB_EMPRESAEMP_CNPJ.AsString             := TGlobal.GetInstance.RemoveMascara(FrmManConsultaCNPJ.ACBrConsultaCNPJ.CNPJ);
      DMEmpresa.fdqryTB_EMPRESAEMP_RAZAO_SOCIAL.AsString     := FrmManConsultaCNPJ.ACBrConsultaCNPJ.RazaoSocial;
      //DMEmpresa.fdqryTB_EMPRESAEMP_DT_NASCIMENTO.AsDateTime  := FrmManConsultaCNPJ.ACBrConsultaCNPJ.Abertura;
      DMEmpresa.fdqryTB_EMPRESAEMP_FANTASIA.AsString         := FrmManConsultaCNPJ.ACBrConsultaCNPJ.Fantasia;
      DMEmpresa.fdqryTB_EMPRESAEMP_ENDERECO.AsString         := FrmManConsultaCNPJ.ACBrConsultaCNPJ.Endereco;
      DMEmpresa.fdqryTB_EMPRESAEMP_NUMERO.AsString           := FrmManConsultaCNPJ.ACBrConsultaCNPJ.Numero;
      DMEmpresa.fdqryTB_EMPRESAEMP_COMPLEMENTO.AsString      := FrmManConsultaCNPJ.ACBrConsultaCNPJ.Complemento;
      DMEmpresa.fdqryTB_EMPRESAEMP_BAIRRO.AsString           := FrmManConsultaCNPJ.ACBrConsultaCNPJ.Bairro;
      DMEmpresa.fdqryTB_EMPRESAEMP_CEP.AsString              := TGlobal.GetInstance.RemoveMascara(FrmManConsultaCNPJ.ACBrConsultaCNPJ.CEP);

      vCidade := UClassCidade.RetornarDadosCidade(0,
                                                  '',
                                                  FrmManConsultaCNPJ.ACBrConsultaCNPJ.Cidade,
                                                  FrmManConsultaCNPJ.ACBrConsultaCNPJ.UF);
      try
         if (vCidade.CidId > 0) then
         begin
           DMEmpresa.fdqryTB_EMPRESAEMP_CIDADE.AsInteger := vCidade.CidId;
           cbbEMP_CIDADEExit(Sender);
         end;
      finally
        vCidade.Free;
      end;

      DMEmpresa.fdqryTB_EMPRESAEMP_EMAIL.AsString            := FrmManConsultaCNPJ.ACBrConsultaCNPJ.EndEletronico;
      DMEmpresa.fdqryTB_EMPRESAEMP_TELEFONE.AsString         := FrmManConsultaCNPJ.ACBrConsultaCNPJ.Telefone;
      DMEmpresa.fdqryTB_EMPRESAEMP_IE.AsString               := TGlobal.GetInstance.RemoveMascara(FrmManConsultaCNPJ.ACBrConsultaCNPJ.InscricaoEstadual);
    end;
  finally
    FrmManConsultaCNPJ.Release;
  end;

end;

procedure TFrmManEmpresa.btnConsultarServicoClick(Sender: TObject);
begin
  inherited;
  DmBase.DTImendesApi.CNPJ             := DMEmpresa.fdqryTB_EMP_CONF_IMENDESEMPI_CNPJ.AsString;
  DmBase.DTImendesApi.CNAE             := '';
  DmBase.DTImendesApi.UF               := lbUF.Caption;

  case DMEmpresa.fdqryTB_EMPRESAEMP_CRT.AsInteger of
    1: DmBase.DTImendesApi.RegimeTributario := SimplesNacional;
    2: DmBase.DTImendesApi.RegimeTributario := LucroPresumido;
    3: DmBase.DTImendesApi.RegimeTributario := LucroPresumido;
    4: DmBase.DTImendesApi.RegimeTributario := SimplesNacional;
  end;

  case DMEmpresa.fdqryTB_EMP_CONF_IMENDESEMPI_AMBIENTE.AsInteger of
    0: DmBase.DTImendesApi.Ambiente :=  Producao;
    1: DmBase.DTImendesApi.Ambiente :=  Homologacao;
  end;

  if not(DMEmpresa.fdqryTB_EMP_CONF_IMENDESEMPI_LOGIN.AsString = EmptyStr) then
  begin
    DmBase.DTImendesApi.Login := DMEmpresa.fdqryTB_EMP_CONF_IMENDESEMPI_LOGIN.AsString;
    DmBase.DTImendesApi.Senha := DMEmpresa.fdqryTB_EMP_CONF_IMENDESEMPI_SENHA.AsString;
  end
  else
  begin
    DmBase.DTImendesApi.Login := '34263469000135';
    DmBase.DTImendesApi.Senha := 'lXENLR8bz6r4';
  end;

  DmBase.DTImendesApi.ConsultaStatusCliente;
  Memo1.Lines.Clear;
  Memo1.Lines.Add('Status: ' + DmBase.DTImendesApi.retorno.StatusCode.ToString);
  Memo1.Lines.Add('Mensagem: ' + DmBase.DTImendesApi.retorno. Mensagem);
end;

procedure TFrmManEmpresa.btnIncluirNatOpClick(Sender: TObject);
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
    dbedtEMPN_COD_NAT_OPER_NFCE.SetFocus;
  end;
end;
procedure TFrmManEmpresa.btnNovoSalarioClick(Sender: TObject);
var
  Query: TFDQuery;
begin
  inherited;
  // Calcular Itens
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMEmpresa.fdtrnsEmpresa;
    // Exclui todos os itens
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update tb_cliente set                                                                                                                      ');
    Query.SQL.Add('   tb_cliente.cli_valor_mensalidade = Round(cast(:Valor as numeric(15, 2)) * coalesce(tb_cliente.cli_porcentagem_mensalidade, 0) / 100, 2)  ');
    Query.SQL.Add(' where                                                                                                                                      ');
    Query.SQL.Add('   (tb_cliente.cli_empresa = :cli_empresa)                                                                                                  ');
    Query.SQL.Add('   and                                                                                                                                      ');
    Query.SQL.Add('   (tb_cliente.cli_status <> ''I'')                                                                                                         ');
    Query.SQL.Add('   and                                                                                                                                      ');
    Query.SQL.Add('   (tb_cliente.cli_porcentagem_mensalidade > 0)                                                                                             ');
    Query.ParamByName('Valor').AsCurrency            := DMEmpresa.fdqryTB_EMPRESAEMP_VALOR_SALARIO.AsCurrency;
    Query.ParamByName('cli_empresa').AsInteger      := TGlobal.GetInstance.EmpId;
    Query.ExecSQL;
    Query.Close;
    MessageDlg('Novos Valores Aplicados com Sucesso!', mtConfirmation, [mbOK], 0);
  finally
    FreeAndNil(Query);
  end;
end;
procedure TFrmManEmpresa.btnVerificarProvedorClick(Sender: TObject);
var
  NomeArqParams: String;
  IniParams: TMemIniFile;
  provedor: String;
  vCidade: TCidade;
begin
  try
    if (dbcbbEMPN_TIPO_NFSE.ItemIndex > 0) then
    begin
      UClassEmpresa.CarregarProvedorNFSe;
      lblSchemas.Caption := DMEmpresa.ACBrNFSeX.Configuracoes.Geral.xProvedor;
      lblVersaoSchemas.Caption := VersaoNFSeToStr(DMEmpresa.ACBrNFSeX.Configuracoes.Geral.Versao);
    end
    else
    begin
      NomeArqParams := DMEmpresa.fdqryTB_EMP_CONF_NFEEMPN_ARQ_INI_NFSE.AsString +
        '\Cidades.ini';
      if not FileExists(NomeArqParams) then
        raise Exception.Create('Arquivo de Parâmetro não encontrado: ' +
          NomeArqParams);

      IniParams := TMemIniFile.Create(NomeArqParams);
      vCidade := UClassCidade.RetornarDadosCidade
        (DMEmpresa.fdqryTB_EMPRESAEMP_CIDADE.AsInteger);
      try
        provedor := IniParams.ReadString(vCidade.CidCodMunicipio, 'Provedor', '');
        if (Trim(provedor) = EmptyStr) then
          provedor := 'NÃO ENCONTRADO';

        lblSchemas.Caption := provedor;


        MessageDlg('Cidade: ' + vCidade.CidNome + sLineBreak + 'Provedor: ' +
          provedor, mtInformation, [mbOK], 0);
      finally
        IniParams.Free;
        FreeAndNil(vCidade);
      end;
    end;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message,
        DMEmpresa.fdqryTB_EMPRESA), mtWarning, [mbOK], 0);
    end;
  end;

end;

procedure TFrmManEmpresa.CarregarDadosCaixaPadrao;
var
  vCaixa: TCaixa;
begin
  if (dbedtEMPC_CAIXA_PADRAO.Text = EmptyStr) then
  begin
    edtCaixaPadrao.Clear;
    Exit;
  end;
  vCaixa := UClassCaixa.RetornaDadosCaixa(DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CAIXA_PADRAO.AsInteger);
  try
    if (vCaixa.PCaxId = 0) then
    begin
      MessageDlg('Caixa não encontrada, verifique!', mtWarning, [mbOk], 0);
      dbedtEMPC_CAIXA_PADRAO.Clear;
      dbedtEMPC_CAIXA_PADRAO.SetFocus;
      Exit;
    end;
    edtCaixaPadrao.Text := vCaixa.PCaxNome;
  finally
    FreeAndNil(vCaixa);
  end;
end;
procedure TFrmManEmpresa.CarregarDadosCaixaPag;
var
  vCaixa: TCaixa;
begin
  if (dbedtEMPC_PAG_CAIXA.Text = EmptyStr) then
  begin
    edtDescricaoCaixaPag.Clear;
    Exit;
  end;
  vCaixa := UClassCaixa.RetornaDadosCaixa(DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_PAG_CAIXA.AsInteger);
  try
    if (vCaixa.PCaxId = 0) then
    begin
      MessageDlg('Caixa não encontrada, verifique!', mtWarning, [mbOk], 0);
      dbedtEMPC_PAG_CAIXA.Clear;
      dbedtEMPC_PAG_CAIXA.SetFocus;
      Exit;
    end;
    edtDescricaoCaixaPag.Text := vCaixa.PCaxNome;
  finally
    FreeAndNil(vCaixa);
  end;
end;
procedure TFrmManEmpresa.CarregarDadosCaixaRec;
var
  vCaixa: TCaixa;
begin
  if (dbedtEMPC_REC_CAIXA.Text = EmptyStr) then
  begin
    edtDescricaoCaixaRec.Clear;
    Exit;
  end;
  vCaixa := UClassCaixa.RetornaDadosCaixa(DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_REC_CAIXA.AsInteger);
  try
    if (vCaixa.PCaxId = 0) then
    begin
      MessageDlg('Caixa não encontrada, verifique!', mtWarning, [mbOk], 0);
      dbedtEMPC_REC_CAIXA.Clear;
      dbedtEMPC_REC_CAIXA.SetFocus;
      Exit;
    end;
    edtDescricaoCaixaRec.Text := vCaixa.PCaxNome;
  finally
    FreeAndNil(vCaixa);
  end;
end;
procedure TFrmManEmpresa.CarregarDadosCidade;
Var
  vCidade: TCidade;
begin
  lbUF.Caption := EmptyStr;
  vCidade := TCidade.Create;
  try
    if (not (DMEmpresa.fdqryTB_EMPRESAEMP_CIDADE.AsInteger > 0)) then
      exit;
    vCidade := UClassCidade.RetornarDadosCidade(DMEmpresa.fdqryTB_EMPRESAEMP_CIDADE.AsInteger, EmptyStr);
    lbUF.Caption := vCidade.CidUF;
    lbCodMunicipio.Caption := vCidade.CidCodMunicipio;
    // Busca CEP da cidade se estiver Incluindo ou alterando e CEP estiver Vazio
    if ((Acao = 'I') or (Acao = 'A')) and (DMEmpresa.fdqryTB_EMPRESAEMP_CEP.AsString = EmptyStr)then
      DMEmpresa.fdqryTB_EMPRESAEMP_CEP.AsString := vCidade.CidCep;
    // se Não encontrar CIDADE para o ID informado
    if (vCidade.CidId = 0) then
    begin
      MessageDlg('Não existe Cidade Cadastrada para o ID informado', mtWarning, [mbOK], 0);
      DMEmpresa.fdqryTB_EMPRESAEMP_CIDADE.Clear;
      cbbEMP_CIDADE.SetFocus;
    end;
  finally
    vCidade.Free;
  end;
end;
procedure TFrmManEmpresa.CarregarDadosContaChequeEmit;
var
  vPlanoContas: TPlanoConta;
begin
  edtCodContaChequesEmitidos.Clear;
  edtDescContaChequeEmitidos.Clear;
  if not(DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_CHEQUE_EMIT.AsInteger > 0) then
    Exit;
//
  vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_CHEQUE_EMIT.AsInteger, EmptyStr);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vPlanoContas.pId = 0) then
      begin
        MessageDlg('Contas não encontrada, verifique!', mtWarning, [mbOk], 0);
        DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_CHEQUE_EMIT.Clear;
        edtCodContaChequesEmitidos.Clear;
        edtDescContaChequeEmitidos.SetFocus;
        Exit;
      end;
      if (vPlanoContas.pTem_Filho = 'S') then   // Testar se não for ultimo nivel não pode ser informado
      begin
        MessageDlg('O Plano de Contas informado possui Filhos, verifique!', mtWarning, [mbOk], 0);
        if (Acao = 'I') or (Acao = 'A') then
          DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_CHEQUE_EMIT.Clear;
        dbedtEMPC_CONTA_CHEQUE_EMIT.SetFocus;
        Exit;
      end;
      DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_CHEQUE_EMIT.AsInteger := vPlanoContas.pId;
    end;
    edtCodContaChequesEmitidos.Text  := vPlanoContas.pCodigo;
    edtDescContaChequeEmitidos.Text := vPlanoContas.pDescricao;
  finally
//    FreeAndNil(vPlanoContas);
  end;
end;
procedure TFrmManEmpresa.CarregarDadosContaChequeRec;
var
  vPlanoContas: TPlanoConta;
begin
  edtCodContaCheque.Clear;
  edtDescContaCheque.Clear;
  if not(DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_CHEQUE_REC.AsInteger > 0) then
    Exit;
//
  vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_CHEQUE_REC.AsInteger, EmptyStr);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vPlanoContas.pId = 0) then
      begin
        MessageDlg('Contas não encontrada, verifique!', mtWarning, [mbOk], 0);
        DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_CHEQUE_REC.Clear;
        edtCodContaCheque.Clear;
        edtDescContaCheque.SetFocus;
        Exit;
      end;
      if (vPlanoContas.pTem_Filho = 'S') then   // Testar se não for ultimo nivel não pode ser informado
      begin
        MessageDlg('O Plano de Contas informado possui Filhos, verifique!', mtWarning, [mbOk], 0);
        if (Acao = 'I') or (Acao = 'A') then
          DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_CHEQUE_REC.Clear;
        dbedtEMPC_CONTA_CHEQUE_REC.SetFocus;
        Exit;
      end;
      DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_CHEQUE_REC.AsInteger := vPlanoContas.pId;
    end;
    edtCodContaCheque.Text  := vPlanoContas.pCodigo;
    edtDescContaCheque.Text := vPlanoContas.pDescricao;
  finally
//    FreeAndNil(vPlanoContas);
  end;
end;
procedure TFrmManEmpresa.CarregarDadosContaContasPagar;
var
  vPlanoContas: TPlanoConta;
begin
  edtCodContasPagar.Clear;
  edtDescContasPagar.Clear;
  if not(DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_PAG_PLANO_CONTAS.AsInteger > 0) then
    Exit;
//
  vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_PAG_PLANO_CONTAS.AsInteger, EmptyStr);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vPlanoContas.pId = 0) then
      begin
        MessageDlg('Contas não encontrada, verifique!', mtWarning, [mbOk], 0);
        DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_PAG_PLANO_CONTAS.Clear;
        edtCodContasPagar.Clear;
        edtDescContasPagar.SetFocus;
        Exit;
      end;
      if (vPlanoContas.pTem_Filho = 'S') then   // Testar se não for ultimo nivel não pode ser informado
      begin
        MessageDlg('O Plano de Contas informado possui Filhos, verifique!', mtWarning, [mbOk], 0);
        if (Acao = 'I') or (Acao = 'A') then
          DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_PAG_PLANO_CONTAS.Clear;
        dbedtEMPC_PAG_PLANO_CONTAS.SetFocus;
        Exit;
      end;
      DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_PAG_PLANO_CONTAS.AsInteger := vPlanoContas.pId;
    end;
    edtCodContasPagar.Text  := vPlanoContas.pCodigo;
    edtDescContasPagar.Text := vPlanoContas.pDescricao;
  finally
//    FreeAndNil(vPlanoContas);
  end;
end;
procedure TFrmManEmpresa.CarregarDadosContaContasReceber;
var
  vPlanoContas: TPlanoConta;
begin
  edtCodContasReceber.Clear;
  edtDescContasReceber.Clear;
  if not(DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_REC_PLANO_CONTAS.AsInteger > 0) then
    Exit;
//
  vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_REC_PLANO_CONTAS.AsInteger, EmptyStr);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vPlanoContas.pId = 0) then
      begin
        MessageDlg('Contas não encontrada, verifique!', mtWarning, [mbOk], 0);
        DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_REC_PLANO_CONTAS.Clear;
        dbedtEMPC_REC_PLANO_CONTAS.SetFocus;
        Exit;
      end;
      if (vPlanoContas.pTem_Filho = 'S') then   // Testar se não for ultimo nivel não pode ser informado
      begin
        MessageDlg('O Plano de Contas informado possui Filhos, verifique!', mtWarning, [mbOk], 0);
        if (Acao = 'I') or (Acao = 'A') then
          DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_REC_PLANO_CONTAS.Clear;
        dbedtEMPC_REC_PLANO_CONTAS.SetFocus;
        Exit;
      end;
      DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_REC_PLANO_CONTAS.AsInteger := vPlanoContas.pId;
    end;
    edtCodContasReceber.Text  := vPlanoContas.pCodigo;
    edtDescContasReceber.Text := vPlanoContas.pDescricao;
  finally
//    FreeAndNil(vPlanoContas);
  end;
end;

procedure TFrmManEmpresa.CarregarDadosContaCreditoCliente;
var
  vPlanoContas: TPlanoConta;
begin
  edtCodCreditoCliente.Clear;
  edtDescCreditoCliente.Clear;
  if not(DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_CREDITO_CLI.AsInteger > 0) then
    Exit;
//
  vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_CREDITO_CLI.AsInteger, EmptyStr);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vPlanoContas.pId = 0) then
      begin
        MessageDlg('Contas não encontrada, verifique!', mtWarning, [mbOk], 0);
        DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_CREDITO_CLI.Clear;
        dbedtEMPC_CONTA_CREDITO_CLI.SetFocus;
        Exit;
      end;
      if (vPlanoContas.pTem_Filho = 'S') then   // Testar se não for ultimo nivel não pode ser informado
      begin
        MessageDlg('O Plano de Contas informado possui Filhos, verifique!', mtWarning, [mbOk], 0);
        if (Acao = 'I') or (Acao = 'A') then
          DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_CREDITO_CLI.Clear;
        dbedtEMPC_CONTA_CREDITO_CLI.SetFocus;
        Exit;
      end;
      DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_CREDITO_CLI.AsInteger := vPlanoContas.pId;
    end;
    edtCodCreditoCliente.Text  := vPlanoContas.pCodigo;
    edtDescCreditoCliente.Text := vPlanoContas.pDescricao;
  finally
//    FreeAndNil(vPlanoContas);
  end;
end;
procedure TFrmManEmpresa.CarregarDadosContaCreditoForn;
var
  vPlanoContas: TPlanoConta;
begin
  edtCodContaCreditoFor.Clear;
  edtDescCreditoFor.Clear;
  if not(DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_CREDITO_FORN.AsInteger > 0) then
    Exit;
//
  vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_CREDITO_FORN.AsInteger, EmptyStr);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vPlanoContas.pId = 0) then
      begin
        MessageDlg('Contas não encontrada, verifique!', mtWarning, [mbOk], 0);
        DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_CREDITO_FORN.Clear;
        dbedtEMPC_CONTA_CREDITO_FORN.SetFocus;
        Exit;
      end;
      if (vPlanoContas.pTem_Filho = 'S') then   // Testar se não for ultimo nivel não pode ser informado
      begin
        MessageDlg('O Plano de Contas informado possui Filhos, verifique!', mtWarning, [mbOk], 0);
        if (Acao = 'I') or (Acao = 'A') then
          DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_CREDITO_FORN.Clear;
        dbedtEMPC_CONTA_CREDITO_FORN.SetFocus;
        Exit;
      end;
      DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_CREDITO_FORN.AsInteger := vPlanoContas.pId;
    end;
    edtCodContaCreditoFor.Text  := vPlanoContas.pCodigo;
    edtDescCreditoFor.Text := vPlanoContas.pDescricao;
  finally
//    FreeAndNil(vPlanoContas);
  end;
end;
procedure TFrmManEmpresa.CarregarDadosContaCustoDep;
var
  vPlanoContas: TPlanoConta;
begin
  edtContaCustoDep.Clear;
  edtDescCustoDep.Clear;
  if not(DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_CUSTO_DEP.AsInteger > 0) then
    Exit;
//
  vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_CUSTO_DEP.AsInteger, EmptyStr);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vPlanoContas.pId = 0) then
      begin
        MessageDlg('Contas não encontrada, verifique!', mtWarning, [mbOk], 0);
        DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_CUSTO_DEP.Clear;
        edtContaCustoDep.Clear;
        edtDescCustoDep.SetFocus;
        Exit;
      end;
      if (vPlanoContas.pTem_Filho = 'S') then   // Testar se não for ultimo nivel não pode ser informado
      begin
        MessageDlg('O Plano de Contas informado possui Filhos, verifique!', mtWarning, [mbOk], 0);
        if (Acao = 'I') or (Acao = 'A') then
          DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_CUSTO_DEP.Clear;
        dbedtEMPC_CONTA_CUSTO_DEP.SetFocus;
        Exit;
      end;
      DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_CUSTO_DEP.AsInteger := vPlanoContas.pId;
    end;
    edtContaCustoDep.Text  := vPlanoContas.pCodigo;
    edtDescCustoDep.Text := vPlanoContas.pDescricao;
  finally
  //  FreeAndNil(vPlanoContas);
  end;
end;
procedure TFrmManEmpresa.CarregarDadosContaCustoLoja;
var
  vPlanoContas: TPlanoConta;
begin
  edtContaCustoLoja.Clear;
  edtDescCustoLoja.Clear;
  if not(DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_CUSTO_LOJA.AsInteger > 0) then
    Exit;
//
  vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_CUSTO_LOJA.AsInteger, EmptyStr);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vPlanoContas.pId = 0) then
      begin
        MessageDlg('Contas não encontrada, verifique!', mtWarning, [mbOk], 0);
        DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_CUSTO_LOJA.Clear;
        edtContaCustoLoja.Clear;
        edtDescCustoLoja.SetFocus;
        Exit;
      end;
      if (vPlanoContas.pTem_Filho = 'S') then   // Testar se não for ultimo nivel não pode ser informado
      begin
        MessageDlg('O Plano de Contas informado possui Filhos, verifique!', mtWarning, [mbOk], 0);
        if (Acao = 'I') or (Acao = 'A') then
          DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_CUSTO_LOJA.Clear;
        dbedtEMPC_CONTA_CUSTO_LOJA.SetFocus;
        Exit;
      end;
      DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_CUSTO_LOJA.AsInteger := vPlanoContas.pId;
    end;
    edtContaCustoLoja.Text  := vPlanoContas.pCodigo;
    edtDescCustoLoja.Text := vPlanoContas.pDescricao;
  finally
//    FreeAndNil(vPlanoContas);
  end;
end;
procedure TFrmManEmpresa.CarregarDadosContaDescontoConc;
var
  vPlanoContas: TPlanoConta;
begin
  edtCodContaDescConc.Clear;
  edtDescContaDescConc.Clear;
  if not(DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_DESC_CONCEDIDO.AsInteger > 0) then
    Exit;
//
  vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_DESC_CONCEDIDO.AsInteger, EmptyStr);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vPlanoContas.pId = 0) then
      begin
        MessageDlg('Contas não encontrada, verifique!', mtWarning, [mbOk], 0);
        DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_DESC_CONCEDIDO.Clear;
        dbedtEMPC_CONTA_DESC_CONCEDIDO.SetFocus;
        Exit;
      end;
      if (vPlanoContas.pTem_Filho = 'S') then   // Testar se não for ultimo nivel não pode ser informado
      begin
        MessageDlg('O Plano de Contas informado possui Filhos, verifique!', mtWarning, [mbOk], 0);
        if (Acao = 'I') or (Acao = 'A') then
          DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_DESC_CONCEDIDO.Clear;
        dbedtEMPC_CONTA_DESC_CONCEDIDO.SetFocus;
        Exit;
      end;
      DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_DESC_CONCEDIDO.AsInteger := vPlanoContas.pId;
    end;
    edtCodContaDescConc.Text  := vPlanoContas.pCodigo;
    edtDescContaDescConc.Text := vPlanoContas.pDescricao;
  finally
//    FreeAndNil(vPlanoContas);
  end;
end;
procedure TFrmManEmpresa.CarregarDadosContaDescontoRec;
var
  vPlanoContas: TPlanoConta;
begin
  edtCodContaDescRec.Clear;
  edtDescContaDescRec.Clear;
  if not(DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_DESC_REC.AsInteger > 0) then
    Exit;
//
  vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_DESC_REC.AsInteger, EmptyStr);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vPlanoContas.pId = 0) then
      begin
        MessageDlg('Contas não encontrada, verifique!', mtWarning, [mbOk], 0);
        DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_DESC_REC.Clear;
        dbedtEMPC_CONTA_DESC_REC.SetFocus;
        Exit;
      end;
      if (vPlanoContas.pTem_Filho = 'S') then   // Testar se não for ultimo nivel não pode ser informado
      begin
        MessageDlg('O Plano de Contas informado possui Filhos, verifique!', mtWarning, [mbOk], 0);
        if (Acao = 'I') or (Acao = 'A') then
          DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_DESC_REC.Clear;
        dbedtEMPC_CONTA_DESC_REC.SetFocus;
        Exit;
      end;
      DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_DESC_REC.AsInteger := vPlanoContas.pId;
    end;
    edtCodContaDescRec.Text  := vPlanoContas.pCodigo;
    edtDescContaDescRec.Text := vPlanoContas.pDescricao;
  finally
//    FreeAndNil(vPlanoContas);
  end;
end;
procedure TFrmManEmpresa.CarregarDadosContaDespBancaria;
var
  vPlanoContas: TPlanoConta;
begin
  edtCodContaDespBancaria.Clear;
  edtDescContaDespBancario.Clear;
  if not(DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_DESP_BANCARIA.AsInteger > 0) then
    Exit;
//
  vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_DESP_BANCARIA.AsInteger, EmptyStr);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vPlanoContas.pId = 0) then
      begin
        MessageDlg('Contas não encontrada, verifique!', mtWarning, [mbOk], 0);
        DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_DESP_BANCARIA.Clear;
        dbedtEMPC_CONTA_DESP_BANCARIA.SetFocus;
        Exit;
      end;
      if (vPlanoContas.pTem_Filho = 'S') then   // Testar se não for ultimo nivel não pode ser informado
      begin
        MessageDlg('O Plano de Contas informado possui Filhos, verifique!', mtWarning, [mbOk], 0);
        if (Acao = 'I') or (Acao = 'A') then
          DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_DESP_BANCARIA.Clear;
        dbedtEMPC_CONTA_DESP_BANCARIA.SetFocus;
        Exit;
      end;
      DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_DESP_BANCARIA.AsInteger := vPlanoContas.pId;
    end;
    edtCodContaDespBancaria.Text  := vPlanoContas.pCodigo;
    edtDescContaDespBancario.Text := vPlanoContas.pDescricao;
  finally
//    FreeAndNil(vPlanoContas);
  end;
end;
procedure TFrmManEmpresa.CarregarDadosContaEstDep;
var
  vPlanoContas: TPlanoConta;
begin
  edtContaEstDep.Clear;
  edtDescEstDep.Clear;
  if not(DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_EST_DEP.AsInteger > 0) then
    Exit;
//
  vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_EST_DEP.AsInteger, EmptyStr);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vPlanoContas.pId = 0) then
      begin
        MessageDlg('Contas não encontrada, verifique!', mtWarning, [mbOk], 0);
        DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_EST_DEP.Clear;
        edtContaEstDep.Clear;
        edtDescEstDep.SetFocus;
        Exit;
      end;
      if (vPlanoContas.pTem_Filho = 'S') then   // Testar se não for ultimo nivel não pode ser informado
      begin
        MessageDlg('O Plano de Contas informado possui Filhos, verifique!', mtWarning, [mbOk], 0);
        if (Acao = 'I') or (Acao = 'A') then
          DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_EST_DEP.Clear;
        dbedtEMPC_CONTA_EST_DEP.SetFocus;
        Exit;
      end;
      DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_EST_DEP.AsInteger := vPlanoContas.pId;
    end;
    edtContaEstDep.Text  := vPlanoContas.pCodigo;
    edtDescEstDep.Text := vPlanoContas.pDescricao;
  finally
//    FreeAndNil(vPlanoContas);
  end;
end;
procedure TFrmManEmpresa.CarregarDadosContaEstLoja;
var
  vPlanoContas: TPlanoConta;
begin
  edtContaEstLoja.Clear;
  edtDescEstLoja.Clear;
  if not(DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_EST_LOJA.AsInteger > 0) then
    Exit;
//
  vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_EST_LOJA.AsInteger, EmptyStr);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vPlanoContas.pId = 0) then
      begin
        MessageDlg('Contas não encontrada, verifique!', mtWarning, [mbOk], 0);
        DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_EST_LOJA.Clear;
        edtContaEstLoja.Clear;
        edtDescEstLoja.SetFocus;
        Exit;
      end;
      if (vPlanoContas.pTem_Filho = 'S') then   // Testar se não for ultimo nivel não pode ser informado
      begin
        MessageDlg('O Plano de Contas informado possui Filhos, verifique!', mtWarning, [mbOk], 0);
        if (Acao = 'I') or (Acao = 'A') then
          DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_EST_LOJA.Clear;
        dbedtEMPC_CONTA_EST_LOJA.SetFocus;
        Exit;
      end;
      DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_EST_LOJA.AsInteger := vPlanoContas.pId;
    end;
    edtContaEstLoja.Text  := vPlanoContas.pCodigo;
    edtDescEstLoja.Text := vPlanoContas.pDescricao;
  finally
//    FreeAndNil(vPlanoContas);
  end;
end;
procedure TFrmManEmpresa.CarregarDadosContaMoraJuros;
var
  vPlanoContas: TPlanoConta;
begin
  edtCodContaJuros.Clear;
  edtDescContaJuros.Clear;
  if not(DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_MORA_JUROS.AsInteger > 0) then
    Exit;
//
  vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_MORA_JUROS.AsInteger, EmptyStr);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vPlanoContas.pId = 0) then
      begin
        MessageDlg('Contas não encontrada, verifique!', mtWarning, [mbOk], 0);
        DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_MORA_JUROS.Clear;
        edtCodContaJuros.Clear;
        edtDescContaJuros.SetFocus;
        Exit;
      end;
      if (vPlanoContas.pTem_Filho = 'S') then   // Testar se não for ultimo nivel não pode ser informado
      begin
        MessageDlg('O Plano de Contas informado possui Filhos, verifique!', mtWarning, [mbOk], 0);
        if (Acao = 'I') or (Acao = 'A') then
          DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_MORA_JUROS.Clear;
        dbedtEMPC_CONTA_MORA_JUROS.SetFocus;
        Exit;
      end;
      DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_MORA_JUROS.AsInteger := vPlanoContas.pId;
    end;
    edtCodContaJuros.Text  := vPlanoContas.pCodigo;
    edtDescContaJuros.Text := vPlanoContas.pDescricao;
  finally
//    FreeAndNil(vPlanoContas);
  end;
end;
procedure TFrmManEmpresa.CarregarDadosContaMoraJurosPg;
var
  vPlanoContas: TPlanoConta;
begin
  edtCodContaMoraJurosPg.Clear;
  edtDescMoraJurosPg.Clear;
  if not(DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_MORA_JUROS_PG.AsInteger > 0) then
    Exit;
//
  vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_MORA_JUROS_PG.AsInteger, EmptyStr);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vPlanoContas.pId = 0) then
      begin
        MessageDlg('Contas não encontrada, verifique!', mtWarning, [mbOk], 0);
        DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_MORA_JUROS_PG.Clear;
        edtCodContaMoraJurosPg.Clear;
        edtDescMoraJurosPg.SetFocus;
        Exit;
      end;
      if (vPlanoContas.pTem_Filho = 'S') then   // Testar se não for ultimo nivel não pode ser informado
      begin
        MessageDlg('O Plano de Contas informado possui Filhos, verifique!', mtWarning, [mbOk], 0);
        if (Acao = 'I') or (Acao = 'A') then
          DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_MORA_JUROS_PG.Clear;
        dbedtEMPC_CONTA_MORA_JUROS_PG.SetFocus;
        Exit;
      end;
      DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_MORA_JUROS_PG.AsInteger := vPlanoContas.pId;
    end;
    edtCodContaMoraJurosPg.Text  := vPlanoContas.pCodigo;
    edtDescMoraJurosPg.Text := vPlanoContas.pDescricao;
  finally
//    FreeAndNil(vPlanoContas);
  end;
end;
procedure TFrmManEmpresa.CarregarDadosContaResiduoPag;
var
  vPlanoContas: TPlanoConta;
begin
  edtCodContaResiduoPag.Clear;
  edtDescContaResiduoPag.Clear;
  if not(DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_RESIDUO_PAG.AsInteger > 0) then
    Exit;
//
  vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_RESIDUO_PAG.AsInteger, EmptyStr);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vPlanoContas.pId = 0) then
      begin
        MessageDlg('Contas não encontrada, verifique!', mtWarning, [mbOk], 0);
        DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_RESIDUO_PAG.Clear;
        dbedtEMPC_CONTA_RESIDUO_PAG.SetFocus;
        Exit;
      end;
      if (vPlanoContas.pTem_Filho = 'S') then   // Testar se não for ultimo nivel não pode ser informado
      begin
        MessageDlg('O Plano de Contas informado possui Filhos, verifique!', mtWarning, [mbOk], 0);
        if (Acao = 'I') or (Acao = 'A') then
          DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_RESIDUO_PAG.Clear;
        dbedtEMPC_CONTA_RESIDUO_PAG.SetFocus;
        Exit;
      end;
      DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_RESIDUO_PAG.AsInteger := vPlanoContas.pId;
    end;
    edtCodContaResiduoPag.Text  := vPlanoContas.pCodigo;
    edtDescContaResiduoPag.Text := vPlanoContas.pDescricao;
  finally
//    FreeAndNil(vPlanoContas);
  end;
end;
procedure TFrmManEmpresa.CarregarDadosContaResiduoRec;
var
  vPlanoContas: TPlanoConta;
begin
  edtCodContaResiduoRec.Clear;
  edtDescContaResiduoRec.Clear;
  if not(DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_DESC_REC.AsInteger > 0) then
    Exit;
//
  vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_RESIDUO_REC.AsInteger, EmptyStr);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vPlanoContas.pId = 0) then
      begin
        MessageDlg('Contas não encontrada, verifique!', mtWarning, [mbOk], 0);
        DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_DESC_REC.Clear;
        dbedtEMPC_CONTA_DESC_REC.SetFocus;
        Exit;
      end;
      if (vPlanoContas.pTem_Filho = 'S') then   // Testar se não for ultimo nivel não pode ser informado
      begin
        MessageDlg('O Plano de Contas informado possui Filhos, verifique!', mtWarning, [mbOk], 0);
        if (Acao = 'I') or (Acao = 'A') then
          DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_DESC_REC.Clear;
        dbedtEMPC_CONTA_DESC_REC.SetFocus;
        Exit;
      end;
      DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_RESIDUO_REC.AsInteger := vPlanoContas.pId;
    end;
    edtCodContaResiduoRec.Text  := vPlanoContas.pCodigo;
    edtDescContaResiduoRec.Text := vPlanoContas.pDescricao;
  finally
//    FreeAndNil(vPlanoContas);
  end;
end;
procedure TFrmManEmpresa.CarregarDadosNatOp;
var
  vNaturezaOperacao: TNaturezaOperacao;
begin
  if (dbedtEMPN_COD_NAT_OPER_NFCE.Text = EmptyStr) then
    Exit;
  vNaturezaOperacao := UClassNaturezaOperacao.RetornarDadosNatOp(DMEmpresa.fdqryTB_EMP_CONF_NFEEMPN_COD_NAT_OPER_NFCE.AsInteger);
  if (Acao = 'I') or (Acao = 'A') then
  begin
    if (vNaturezaOperacao.NopId = 0) then
    begin
      DMEmpresa.fdqryTB_EMP_CONF_NFEEMPN_COD_NAT_OPER_NFCE.Clear;
      dbedtEMPN_COD_NAT_OPER_NFCE.SetFocus;
      raise Exception.Create('Natureza de operação informada não Existe');
    end;
    if (vNaturezaOperacao.NopStatus = 'I') then
    begin
      DMEmpresa.fdqryTB_EMP_CONF_NFEEMPN_COD_NAT_OPER_NFCE.Clear;
      dbedtEMPN_COD_NAT_OPER_NFCE.SetFocus;
      raise Exception.Create('Natureza de operação INATIVA não pode ser informada no Pedido.');
    end;
  end;
end;
procedure TFrmManEmpresa.CarregarPlanoContasPag(pAlterando: Boolean);
Var
  vPlanoContas: TPlanoConta;
begin
  if (pAlterando) then
  begin
    if (edtPlanoContasPag.Text = EmptyStr) then
    begin
      edtDescricaoPlanoPag.Clear;
      edtPlanoContasPag.Clear;
      DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_PAG_PLANO_CONTAS.Clear;
      Exit;
    end;
    vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(0, edtPlanoContasPag.Text);
  end
  else
  begin
    if not(DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_PAG_PLANO_CONTAS.AsInteger > 0) then
    begin
      edtDescricaoPlanoPag.Clear;
      edtPlanoContasPag.Clear;
      Exit;
    end;
    vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_PAG_PLANO_CONTAS.AsInteger, EmptyStr);
  end;
  if (Acao = 'I') or (Acao = 'A') then
  begin
    if (vPlanoContas.pId = 0) then
    begin
      MessageDlg('Plano de contas não encontrada, verifique!', mtWarning, [mbOk], 0);
      DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_PAG_PLANO_CONTAS.Clear;
      edtPlanoContasPag.Clear;
      edtPlanoContasPag.SetFocus;
      Exit;
    end;
    if (vPlanoContas.pTipoConta = 'R') then
    begin
      MessageDlg('Tipo de Plano de contas para pagamentos deve ser DESPESAS, verifique!', mtWarning, [mbOk], 0);
      DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_PAG_PLANO_CONTAS.Clear;
      edtPlanoContasPag.Clear;
      edtPlanoContasPag.SetFocus;
      Exit;
    end;
    DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_PAG_PLANO_CONTAS.AsInteger := vPlanoContas.pId;
  end;
  edtDescricaoPlanoPag.Text := vPlanoContas.pDescricao;
  edtPlanoContasPag.Text    := vPlanoContas.pCodigo;
end;
procedure TFrmManEmpresa.CarregarPlanoContasRec(pAlterando: Boolean);
var
  vPlanoContas: TPlanoConta;
begin
  if (pAlterando) then
  begin
    if (edtPlanoContasRec.Text = EmptyStr) then
    begin
      edtDescricaoPlanoContasRec.Clear;
      edtPlanoContasRec.Clear;
      DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_REC_PLANO_CONTAS.Clear;
      Exit;
    end;
    vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(0, edtPlanoContasRec.Text);
  end
  else
  begin
    if not(DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_REC_PLANO_CONTAS.AsInteger > 0) then
    begin
      edtDescricaoPlanoContasRec.Clear;
      edtPlanoContasRec.Clear;
      Exit;
    end;
    vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_REC_PLANO_CONTAS.AsInteger, EmptyStr);
  end;
  if (Acao = 'I') or (Acao = 'A') then
  begin
    if (vPlanoContas.pId = 0) then
    begin
      MessageDlg('Plano de contas não encontrada, verifique!', mtWarning, [mbOk], 0);
      DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_REC_PLANO_CONTAS.Clear;
      edtPlanoContasRec.Clear;
      edtPlanoContasRec.SetFocus;
      Exit;
    end;
    if (vPlanoContas.pTipoConta = 'D') then
    begin
      MessageDlg('Tipo de Plano de contas para pagamentos deve ser RECEITAS, verifique!', mtWarning, [mbOk], 0);
      DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_REC_PLANO_CONTAS.Clear;
      edtPlanoContasRec.Clear;
      edtDescricaoPlanoContasRec.Clear;
      edtPlanoContasRec.SetFocus;
      Exit;
    end;
    DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_REC_PLANO_CONTAS.AsInteger := vPlanoContas.pId;
  end;
  edtDescricaoPlanoContasRec.Text := vPlanoContas.pDescricao;
  edtPlanoContasRec.Text    := vPlanoContas.pCodigo;
end;
procedure TFrmManEmpresa.cbbEMPN_CAMINHO_XML_RECEBIDOButtonClick(
  Sender: TObject);
begin
  inherited;
  if (JvSelectDirectory1.Execute) then
    DMEmpresa.fdqryTB_EMP_CONF_NFEEMPN_CAMINHO_XML_RECEBIDO.AsString :=  JvSelectDirectory1.Directory;
end;
procedure TFrmManEmpresa.cbbEMPN_GERAL_ARQUIVOS_RESPOSTAButtonClick(
  Sender: TObject);
begin
  inherited;
  if (JvSelectDirectory1.Execute) then
    DMEmpresa.fdqryTB_EMP_CONF_NFEEMPN_GERAL_ARQUIVOS_RESPOSTA.AsString :=  JvSelectDirectory1.Directory;
end;
procedure TFrmManEmpresa.cbbEMPN_GERAL_ARQUIVOS_SCHEMAButtonClick(
  Sender: TObject);
begin
  inherited;
  if (JvSelectDirectory1.Execute) then
    DMEmpresa.fdqryTB_EMP_CONF_NFEEMPN_GERAL_ARQUIVOS_SCHEMA.AsString :=  JvSelectDirectory1.Directory;
end;
procedure TFrmManEmpresa.cbbEMPN_GERAL_ARQ_RESPOSTA_MDFEButtonClick(
  Sender: TObject);
begin
  inherited;
  if (JvSelectDirectory1.Execute) then
    DMEmpresa.fdqryTB_EMP_CONF_NFEEMPN_GERAL_ARQ_RESPOSTA_MDFE.AsString :=  JvSelectDirectory1.Directory;
end;
procedure TFrmManEmpresa.cbbEMP_CIDADEExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCidade();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMEmpresa.fdqryTB_EMPRESA), mtWarning, [mbOK], 0);
    end;
  end;
end;
procedure TFrmManEmpresa.chckEMP_VALIDAR_LICENCAClick(Sender: TObject);
var
  vSenhaLicenca, ArqINI: string;
  INI : TIniFile ;
begin
  inherited;
  vSenhaLicenca := inputBox('Verificar licença do cliente?',
                            #31 +
                            'Password'
                            ,'');
  if not(vSenhaLicenca = 'gestor2020') then
  begin
    DMEmpresa.fdqryTB_EMPRESA.Cancel;
    DMEmpresa.fdqryTB_EMPRESA.Edit;;
    MessageDlg('SENHA INVÁLIDA.', mtError, [mbOK], 0);
    Exit;
  end;
  ArqINI := (ExtractFilePath(Application.ExeName) + '\Conf.ini');
  INI := TIniFile.Create(ArqINI);
  try
    INI.WriteString('CONFIGURACAO', 'Validar', IfThen(chckEMP_VALIDAR_LICENCA.Checked = True, 'S', 'N'));
  finally
    INI.Free ;
  end;
end;
procedure TFrmManEmpresa.dbcbbEMPI_ATIVARChange(Sender: TObject);
begin
  inherited;
  if dbcbbEMPI_ATIVAR.ItemIndex = 0 then
  begin
    Memo1.Visible := True;
    grpOutrasIMendes.Visible := True;
    pnlIMendes.Visible := True;
    dbcbbEMPI_AMBIENTE.ItemIndex := 0;
    dbcbbEMPI_TIPO_REGIME_NORMAL.Visible := (DMEmpresa.fdqryTB_EMPRESAEMP_CRT.AsInteger = 3);
    lblRegimeTrib.Visible := (DMEmpresa.fdqryTB_EMPRESAEMP_CRT.AsInteger = 3);
  end
  else
  begin
    Memo1.Visible := False;
    grpOutrasIMendes.Visible := False;
    pnlIMendes.Visible := False;
    dbcbbEMPI_AMBIENTE.ItemIndex := -1;
    dbcbbEMPI_TIPO_REGIME_NORMAL.Visible := False;
    lblRegimeTrib.Visible := False;
  end;
end;

procedure TFrmManEmpresa.dbcbbEMPN_GERAL_FORMA_EMISSAOChange(Sender: TObject);
begin
  inherited;
  VerificarContigencia;
end;
procedure TFrmManEmpresa.dbcbbEMP_TIPOChange(Sender: TObject);
begin
  inherited;
  lblMatriz.Visible := dbcbbEMP_TIPO.ItemIndex = 1;
  dbcbbEMP_EMPRESA_MATRIZ.Visible := dbcbbEMP_TIPO.ItemIndex = 1;
  if (dbcbbEMP_TIPO.ItemIndex = 0) then
    DMEmpresa.fdqryTB_EMPRESAEMP_EMPRESA_MATRIZ.IsNull;
end;
procedure TFrmManEmpresa.dbcbbEMP_TIPO_EMPRESAChange(Sender: TObject);
begin
  inherited;
  if (dbcbbEMP_TIPO_EMPRESA.ItemIndex = 3) then
  begin
    lblEnquadro.Visible := False;
    lblHoraIni.Visible := True;
    lblHoraFinal.Visible := True;
    lblIntervalo.Visible := True;
    dbcbbEMP_CLASSIFICACAO_IPI.Visible := False;
    dbedtEMP_HORA_INICIAL.Visible := True;
    dbedtEMP_HORA_FINAL.Visible := True;
    edtEMP_HORA_INTERVALO.Visible := True;
  end
  else
  begin
    lblEnquadro.Visible := True;
    lblHoraIni.Visible := False;
    lblHoraFinal.Visible := False;
    lblIntervalo.Visible := False;
    dbcbbEMP_CLASSIFICACAO_IPI.Visible := True;
    dbedtEMP_HORA_INICIAL.Visible := False;
    dbedtEMP_HORA_FINAL.Visible := False;
    edtEMP_HORA_INTERVALO.Visible := False;
  end;
end;
procedure TFrmManEmpresa.dbedtEMPC_CAIXA_PADRAOButtonClick(Sender: TObject);
begin
  inherited;
  try
    UClassCaixa.AbrirQueryLista;
    FrmPesquisar := TFrmPesquisar.Create(Self, DMCaixa.fdqryLISTA_CAIXA, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Caixas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CAIXA_PADRAO.AsInteger := DMCaixa.fdqryLISTA_CAIXACAX_ID.AsInteger;
      CarregarDadosCaixaPadrao;
      dbedtEMPC_CAIXA_PADRAO.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassCaixa.FecharQueryLista;
  end;
end;
procedure TFrmManEmpresa.dbedtEMPC_CAIXA_PADRAOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCaixaPadrao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;
procedure TFrmManEmpresa.dbedtEMPC_CAMINHO_FOTOS_PRODButtonClick(
  Sender: TObject);
begin
  inherited;
  if (JvSelectDirectory1.Execute) then
    DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CAMINHO_FOTOS_PROD.AsString :=  JvSelectDirectory1.Directory;
end;
procedure TFrmManEmpresa.dbedtEMPC_CONTA_CHEQUE_EMITButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    UClassPlanoContas.AbrirQueryPesquisa(EmptyStr, 'S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_CHEQUE_EMIT.AsInteger := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsInteger;
      CarregarDadosContaChequeEmit;
      dbedtEMPC_REC_PLANO_CONTAS.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;
procedure TFrmManEmpresa.dbedtEMPC_CONTA_CHEQUE_EMITExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosContaChequeEmit;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMEmpresa.fdqryTB_EMP_CONF_CADASTROS), mtWarning, [mbOK], 0);
    end;
  end;
end;
procedure TFrmManEmpresa.dbedtEMPC_CONTA_CHEQUE_RECButtonClick(Sender: TObject);
begin
  inherited;
  try
    UClassPlanoContas.AbrirQueryPesquisa(EmptyStr, 'S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_CHEQUE_REC.AsInteger := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsInteger;
      CarregarDadosContaChequeRec;
      dbedtEMPC_CONTA_CHEQUE_REC.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;
procedure TFrmManEmpresa.dbedtEMPC_CONTA_CHEQUE_RECExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosContaChequeRec;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMEmpresa.fdqryTB_EMP_CONF_CADASTROS), mtWarning, [mbOK], 0);
    end;
  end;
end;
procedure TFrmManEmpresa.dbedtEMPC_CONTA_CREDITO_CLIButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    UClassPlanoContas.AbrirQueryPesquisa(EmptyStr, 'S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_CREDITO_CLI.AsInteger := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsInteger;
      CarregarDadosContaCreditoCliente;
      dbedtEMPC_CONTA_CREDITO_CLI.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;
procedure TFrmManEmpresa.dbedtEMPC_CONTA_CREDITO_CLIExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosContaCreditoCliente;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMEmpresa.fdqryTB_EMP_CONF_CADASTROS), mtWarning, [mbOK], 0);
    end;
  end;
end;
procedure TFrmManEmpresa.dbedtEMPC_CONTA_CREDITO_FORNButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    UClassPlanoContas.AbrirQueryPesquisa(EmptyStr, 'S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_CREDITO_FORN.AsInteger := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsInteger;
      CarregarDadosContaCreditoForn;
      dbedtEMPC_CONTA_CREDITO_FORN.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;
procedure TFrmManEmpresa.dbedtEMPC_CONTA_CREDITO_FORNExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosContaCreditoForn;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMEmpresa.fdqryTB_EMP_CONF_CADASTROS), mtWarning, [mbOK], 0);
    end;
  end;
end;
procedure TFrmManEmpresa.dbedtEMPC_CONTA_CUSTO_DEPButtonClick(Sender: TObject);
begin
  inherited;
  try
    UClassPlanoContas.AbrirQueryPesquisa(EmptyStr, 'S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_CUSTO_DEP.AsInteger := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsInteger;
      CarregarDadosContaCustoDep;
      dbedtEMPC_CONTA_CUSTO_DEP.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;
procedure TFrmManEmpresa.dbedtEMPC_CONTA_CUSTO_DEPExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosContaCustoDep;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMEmpresa.fdqryTB_EMP_CONF_CADASTROS), mtWarning, [mbOK], 0);
    end;
  end;
end;
procedure TFrmManEmpresa.dbedtEMPC_CONTA_EST_LOJAButtonClick(Sender: TObject);
begin
  inherited;
  try
    UClassPlanoContas.AbrirQueryPesquisa(EmptyStr, 'S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_EST_LOJA.AsInteger := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsInteger;
      CarregarDadosContaEstLoja;
      dbedtEMPC_CONTA_EST_LOJA.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;
procedure TFrmManEmpresa.dbedtEMPC_CONTA_EST_LOJAExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosContaEstLoja;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMEmpresa.fdqryTB_EMP_CONF_CADASTROS), mtWarning, [mbOK], 0);
    end;
  end;
end;
procedure TFrmManEmpresa.dbedtEMPC_CONTA_MORA_JUROSButtonClick(Sender: TObject);
begin
  inherited;
  try
    UClassPlanoContas.AbrirQueryPesquisa(EmptyStr, 'S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_MORA_JUROS.AsInteger := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsInteger;
      CarregarDadosContaMoraJuros;
      dbedtEMPC_CONTA_MORA_JUROS.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;
procedure TFrmManEmpresa.dbedtEMPC_CONTA_MORA_JUROSExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosContaMoraJuros;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMEmpresa.fdqryTB_EMP_CONF_CADASTROS), mtWarning, [mbOK], 0);
    end;
  end;
end;
procedure TFrmManEmpresa.dbedtEMPC_CONTA_MORA_JUROS_PGButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    UClassPlanoContas.AbrirQueryPesquisa(EmptyStr, 'S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_MORA_JUROS_PG.AsInteger := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsInteger;
      CarregarDadosContaMoraJurosPg;
      dbedtEMPC_CONTA_MORA_JUROS_PG.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;
procedure TFrmManEmpresa.dbedtEMPC_CONTA_MORA_JUROS_PGExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosContaMoraJurosPg;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMEmpresa.fdqryTB_EMP_CONF_CADASTROS), mtWarning, [mbOK], 0);
    end;
  end;
end;
procedure TFrmManEmpresa.dbedtEMPC_CONTA_RESIDUO_PAGButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    UClassPlanoContas.AbrirQueryPesquisa(EmptyStr, 'S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_RESIDUO_PAG.AsInteger := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsInteger;
      CarregarDadosContaResiduoPag;
      dbedtEMPC_CONTA_RESIDUO_PAG.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;
procedure TFrmManEmpresa.dbedtEMPC_CONTA_RESIDUO_PAGExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosContaResiduoPag;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMEmpresa.fdqryTB_EMP_CONF_CADASTROS), mtWarning, [mbOK], 0);
    end;
  end;
end;
procedure TFrmManEmpresa.dbedtEMPC_CONTA_RESIDUO_RECButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    UClassPlanoContas.AbrirQueryPesquisa(EmptyStr, 'S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_RESIDUO_REC.AsInteger := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsInteger;
      CarregarDadosContaResiduoRec;
      dbedtEMPC_CONTA_RESIDUO_REC.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;
procedure TFrmManEmpresa.dbedtEMPC_CONTA_RESIDUO_RECExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosContaResiduoRec;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMEmpresa.fdqryTB_EMP_CONF_CADASTROS), mtWarning, [mbOK], 0);
    end;
  end;
end;
procedure TFrmManEmpresa.dbedtEMPC_CONTA_EST_DEPButtonClick(Sender: TObject);
begin
  inherited;
  try
    UClassPlanoContas.AbrirQueryPesquisa(EmptyStr, 'S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_EST_DEP.AsInteger := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsInteger;
      CarregarDadosContaEstDep;
      dbedtEMPC_CONTA_EST_DEP.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;
procedure TFrmManEmpresa.dbedtEMPC_CONTA_EST_DEPExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosContaEstDep;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMEmpresa.fdqryTB_EMP_CONF_CADASTROS), mtWarning, [mbOK], 0);
    end;
  end;
end;
procedure TFrmManEmpresa.dbedtEMPC_CONTA_CUSTO_LOJAButtonClick(Sender: TObject);
begin
  inherited;
  try
    UClassPlanoContas.AbrirQueryPesquisa(EmptyStr, 'S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_CUSTO_LOJA.AsInteger := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsInteger;
      CarregarDadosContaCustoLoja;
      dbedtEMPC_CONTA_CUSTO_LOJA.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;
procedure TFrmManEmpresa.dbedtEMPC_CONTA_CUSTO_LOJAExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosContaEstLoja;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMEmpresa.fdqryTB_EMP_CONF_CADASTROS), mtWarning, [mbOK], 0);
    end;
  end;
end;
procedure TFrmManEmpresa.dbedtEMPC_CONTA_DESC_CONCEDIDOButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    UClassPlanoContas.AbrirQueryPesquisa(EmptyStr, 'S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_DESC_CONCEDIDO.AsInteger := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsInteger;
      CarregarDadosContaDescontoConc;
      dbedtEMPC_CONTA_DESC_CONCEDIDO.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;
procedure TFrmManEmpresa.dbedtEMPC_CONTA_DESC_CONCEDIDOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosContaDescontoConc;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMEmpresa.fdqryTB_EMP_CONF_CADASTROS), mtWarning, [mbOK], 0);
    end;
  end;
end;
procedure TFrmManEmpresa.dbedtEMPC_CONTA_DESC_RECButtonClick(Sender: TObject);
begin
  inherited;
  try
    UClassPlanoContas.AbrirQueryPesquisa(EmptyStr, 'S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_DESC_REC.AsInteger := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsInteger;
      CarregarDadosContaDescontoRec;
      dbedtEMPC_CONTA_DESC_REC.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;
procedure TFrmManEmpresa.dbedtEMPC_CONTA_DESC_RECExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosContaDescontoRec;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMEmpresa.fdqryTB_EMP_CONF_CADASTROS), mtWarning, [mbOK], 0);
    end;
  end;
end;
procedure TFrmManEmpresa.dbedtEMPC_CONTA_DESP_BANCARIAButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    UClassPlanoContas.AbrirQueryPesquisa(EmptyStr, 'S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_DESP_BANCARIA.AsInteger := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsInteger;
      CarregarDadosContaDespBancaria;
      dbedtEMPC_CONTA_DESP_BANCARIA.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;
procedure TFrmManEmpresa.dbedtEMPC_CONTA_DESP_BANCARIAExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosContaDespBancaria;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMEmpresa.fdqryTB_EMP_CONF_CADASTROS), mtWarning, [mbOK], 0);
    end;
  end;
end;
procedure TFrmManEmpresa.dbedtEMPC_PAG_CAIXAButtonClick(Sender: TObject);
begin
  inherited;
  try
    UClassCaixa.AbrirQueryLista;
    FrmPesquisar := TFrmPesquisar.Create(Self, DMCaixa.fdqryLISTA_CAIXA, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Caixas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_PAG_CAIXA.AsInteger := DMCaixa.fdqryLISTA_CAIXACAX_ID.AsInteger;
      CarregarDadosCaixaPag;
      dbedtEMPC_PAG_CAIXA.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassCaixa.FecharQueryLista;
  end;
end;
procedure TFrmManEmpresa.dbedtEMPC_PAG_CAIXAExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCaixaPag;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;
procedure TFrmManEmpresa.dbedtEMPC_PAG_PLANO_CONTASButtonClick(Sender: TObject);
begin
  inherited;
  try
    UClassPlanoContas.AbrirQueryPesquisa(EmptyStr, 'S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_PAG_PLANO_CONTAS.AsInteger := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsInteger;
      CarregarDadosContaContasPagar;
      dbedtEMPC_PAG_PLANO_CONTAS.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;
procedure TFrmManEmpresa.dbedtEMPC_PAG_PLANO_CONTASExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosContaContasPagar;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMEmpresa.fdqryTB_EMP_CONF_CADASTROS), mtWarning, [mbOK], 0);
    end;
  end;
end;
procedure TFrmManEmpresa.dbedtEMPC_REC_CAIXAButtonClick(Sender: TObject);
begin
  inherited;
  try
    UClassCaixa.AbrirQueryLista;
    FrmPesquisar := TFrmPesquisar.Create(Self, DMCaixa.fdqryLISTA_CAIXA, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Caixas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_REC_CAIXA.AsInteger := DMCaixa.fdqryLISTA_CAIXACAX_ID.AsInteger;
      CarregarDadosCaixaRec;
      dbedtEMPC_REC_CAIXA.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassCaixa.FecharQueryLista;
  end;
end;
procedure TFrmManEmpresa.dbedtEMPC_REC_CAIXAExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCaixaRec;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;
procedure TFrmManEmpresa.dbedtEMPC_REC_PLANO_CONTASButtonClick(Sender: TObject);
begin
  inherited;
  try
    UClassPlanoContas.AbrirQueryPesquisa(EmptyStr, 'S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_REC_PLANO_CONTAS.AsInteger := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsInteger;
      CarregarDadosContaContasReceber;
      dbedtEMPC_REC_PLANO_CONTAS.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;
procedure TFrmManEmpresa.dbedtEMPC_REC_PLANO_CONTASExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCaixaRec;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;
procedure TFrmManEmpresa.dbedtEMPN_ARQUIVO_RESPOSTA_NFSEButtonClick(
  Sender: TObject);
begin
  inherited;
  JvSelectDirectory1.InitialDir := ExtractFileDir(Application.ExeName);
  if (JvSelectDirectory1.Execute) then
    DMEmpresa.fdqryTB_EMP_CONF_NFEEMPN_ARQUIVO_RESPOSTA_NFSE.AsString :=
      JvSelectDirectory1.Directory;
end;

procedure TFrmManEmpresa.dbedtEMPN_ARQ_INI_NFSEButtonClick(Sender: TObject);
begin
  inherited;
  JvSelectDirectory1.InitialDir := ExtractFileDir(Application.ExeName);
  if (JvSelectDirectory1.Execute) then
    DMEmpresa.fdqryTB_EMP_CONF_NFEEMPN_ARQ_INI_NFSE.AsString :=
      JvSelectDirectory1.Directory;
end;

procedure TFrmManEmpresa.dbedtEMPN_ARQ_REPORT_NFSEButtonClick(Sender: TObject);
begin
  inherited;
  dlgOpen.Title := 'Selecione o report para NF-e';
  dlgOpen.InitialDir := ExtractFileDir(Application.ExeName);
  if dlgOpen.Execute then
    dbedtEMPN_ARQ_REPORT_NFSE.Text := dlgOpen.FileName;
end;

procedure TFrmManEmpresa.dbedtEMPN_ARQ_RESPOSTA_CTEButtonClick(Sender: TObject);
begin
  inherited;
  if (JvSelectDirectory1.Execute) then
    DMEmpresa.fdqryTB_EMP_CONF_NFEEMPN_ARQ_RESPOSTA_CTE.AsString :=  JvSelectDirectory1.Directory;
end;
procedure TFrmManEmpresa.dbedtEMPN_ARQ_SCHEMA_NFSEButtonClick(Sender: TObject);
begin
  inherited;
  JvSelectDirectory1.InitialDir := ExtractFileDir(Application.ExeName);
  if (JvSelectDirectory1.Execute) then
    DMEmpresa.fdqryTB_EMP_CONF_NFEEMPN_ARQ_SCHEMA_NFSE.AsString :=
      JvSelectDirectory1.Directory;
end;

procedure TFrmManEmpresa.dbedtEMPN_CAMINHO_XML_RECEBIDOButtonClick(
  Sender: TObject);
begin
  inherited;
  if (JvSelectDirectory1.Execute) then
    DMEmpresa.fdqryTB_EMP_CONF_NFEEMPN_CAMINHO_XML_RECEBIDO.AsString :=  JvSelectDirectory1.Directory;
end;
procedure TFrmManEmpresa.dbedtEMPN_CERTIFICADO_CAMINHOButtonClick(
  Sender: TObject);
begin
  inherited;
  //{$IFDEF ACBrNFeOpenSSL}
  dlgOpen.Title := 'Selecione o Certificado';
  dlgOpen.DefaultExt := '*.pfx';
  dlgOpen.Filter := 'Arquivos PFX (*.pfx)|*.pfx|Todos os Arquivos (*.*)|*.*';
  dlgOpen.InitialDir := ExtractFileDir(application.ExeName);
  if dlgOpen.Execute then
  begin
    dbedtEMPN_CERTIFICADO_CAMINHO.Text := dlgOpen.FileName;
  end;
  //{$ELSE}
   //dbedtEMPN_CERTIFICADO_CAMINHO.Text :=ACBrNFe.Configuracoes.Certificados.SelecionarCertificado;
  //{$ENDIF}
end;
procedure TFrmManEmpresa.dbedtEMPN_CERTIFICADO_SERIALButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    DMEmpresa.fdqryTB_EMP_CONF_NFEEMPN_CERTIFICADO_SERIAL.AsString := DMEmpresa.ACBrNFe.SSL.SelecionarCertificado;
  Except
  end;
end;
procedure TFrmManEmpresa.dbedtEMPN_COD_NAT_OPER_NFCEButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassNaturezaOperacao.RetornarQueryPesquisa('E'), 800, 500);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Natureza Operação';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMEmpresa.fdqryTB_EMP_CONF_NFEEMPN_COD_NAT_OPER_NFCE.AsInteger := DMNaturezaOperacao.fdqryPESQUISA_NAT_OPNOP_ID.AsInteger;
        CarregarDadosNatOp;
      end;
    finally
      FrmPesquisar.Release;
      UClassNaturezaOperacao.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMEmpresa.fdqryTB_EMPRESA), mtWarning, [mbOK], 0);
    end;
  end;
end;
procedure TFrmManEmpresa.dbedtEMPN_GERAL_ARQUIVOS_RESPOSTAButtonClick(
  Sender: TObject);
begin
  inherited;
  if (JvSelectDirectory1.Execute) then
    DMEmpresa.fdqryTB_EMP_CONF_NFEEMPN_GERAL_ARQUIVOS_RESPOSTA.AsString :=  JvSelectDirectory1.Directory;
end;
procedure TFrmManEmpresa.dbedtEMPN_GERAL_ARQUIVOS_SCHEMAButtonClick(
  Sender: TObject);
begin
  inherited;
  if (JvSelectDirectory1.Execute) then
    DMEmpresa.fdqryTB_EMP_CONF_NFEEMPN_GERAL_ARQUIVOS_SCHEMA.AsString :=  JvSelectDirectory1.Directory;
end;
procedure TFrmManEmpresa.dbedtEMPN_GERAL_ARQ_RESPOSTA_NFCEButtonClick(
  Sender: TObject);
begin
  inherited;
  if (JvSelectDirectory1.Execute) then
    DMEmpresa.fdqryTB_EMP_CONF_NFEEMPN_GERAL_ARQ_RESPOSTA_NFCE.AsString :=  JvSelectDirectory1.Directory;
end;
procedure TFrmManEmpresa.dbedtEMPN_GERAL_LOGOButtonClick(Sender: TObject);
begin
  inherited;
  dlgOpen.Title := 'Selecione o logotipo para NF-e';
  dlgOpen.DefaultExt := '*.bmp';
  dlgOpen.Filter := 'Arquivos BMP (*.bmp)|*.bmp|Arquivos JPG (*.jpg)|*.jpg|Todos os Arquivos (*.*)|*.*';
  dlgOpen.InitialDir := ExtractFileDir(application.ExeName);
  if dlgOpen.Execute then
  begin
    dbedtEMPN_GERAL_LOGO.Text := dlgOpen.FileName;
  end;
end;
procedure TFrmManEmpresa.dbedtEMPN_PREFEITURA_LOGOButtonClick(Sender: TObject);
begin
  inherited;
  dlgOpen.Title := 'Selecione o report para NFS-e';
  dlgOpen.InitialDir := ExtractFileDir(Application.ExeName);
  if dlgOpen.Execute then
    dbedtEMPN_PREFEITURA_LOGO.Text := dlgOpen.FileName;
end;

procedure TFrmManEmpresa.dbedtEMP_BAIRROKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;
procedure TFrmManEmpresa.dbedtEMP_CAMINHO_DOC_FISCAISButtonClick(
  Sender: TObject);
begin
  inherited;
  if (JvSelectDirectory1.Execute) then
    DMEmpresa.fdqryTB_EMPRESAEMP_CAMINHO_DOC_FISCAIS.AsString :=  JvSelectDirectory1.Directory;
end;
procedure TFrmManEmpresa.dbedtEMP_CELULARKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;
procedure TFrmManEmpresa.dbedtEMP_CEPExit(Sender: TObject);
var
   i : integer;
   pEstado, pCidade: string;
   vHint: THintWindow;
begin
  inherited;
  vCEP := dbedtEMP_CEP.Text;
  FormatarCampos;
  if (DMEmpresa.fdqryTB_EMPRESAEMP_ENDERECO.AsString = EmptyStr) then
  begin
    try
      vHint := Tglobal.GetInstance.MensagemAviso('AGUARDE! CONSULTANDO O CEP...', 100);
      DMBase.ACBrCEP.WebService := TACBrCEPWebService(TGlobal.GetInstance.EmpcBuscaCEP);
      DMBase.ACBrCEP.BuscarPorCEP(TGlobal.GetInstance.FormatarCampo('CEP', DMEmpresa.fdqryTB_EMPRESAEMP_CEP.AsString));
      for i := 0 to DMBase.ACBrCEP.Enderecos.Count -1 do
      begin
        DMEmpresa.fdqryTB_EMPRESAEMP_ENDERECO.AsString    := TGlobal.GetInstance.SubstituirCaracterEspecial(DMBase.ACBrCEP.Enderecos[i].Tipo_Logradouro + ' ' + DMBase.ACBrCEP.Enderecos[i].Logradouro, False);
        DMEmpresa.fdqryTB_EMPRESAEMP_COMPLEMENTO.AsString := TGlobal.GetInstance.SubstituirCaracterEspecial(DMBase.ACBrCEP.Enderecos[i].Complemento, False);
        DMEmpresa.fdqryTB_EMPRESAEMP_BAIRRO.AsString      := TGlobal.GetInstance.SubstituirCaracterEspecial(DMBase.ACBrCEP.Enderecos[i].Bairro, False);
        pCidade := DMBase.ACBrCEP.Enderecos[i].Municipio;
        pEstado := DMBase.ACBrCEP.Enderecos[i].UF;
        if (pCidade = 'Diamante-Ubá') then
          pCidade := 'DIAMANTE';
        if (pCidade = EmptyStr) then
        begin
          pCidade := 'UBA';
          pEstado := 'MG';
        end;
        pCidade := UpperCase(TGlobal.GetInstance.SubstituirCaracterEspecial(pCidade, False));
        //Procuro estado
        if (DMCidade.fdqryLISTA_ESTADO.Locate('EST_SIGLA', pEstado)) then
        begin
          if (DMCidade.fdqryLISTA_CIDADE.Locate('CID_NOME; CID_ESTADO', VarArrayOf([pCidade, DMCidade.fdqryLISTA_ESTADOEST_ID.AsInteger]), [])) then
          begin
            DMEmpresa.fdqryTB_EMPRESAEMP_CIDADE.AsInteger := DMCidade.fdqryLISTA_CIDADECID_ID.AsInteger;
            CarregarDadosCidade;
          end;
        end
      end;
    finally
      FreeAndNil(vHint);
    end;
  end;
end;
procedure TFrmManEmpresa.dbedtEMP_CEPKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  if (not(TGlobal.GetInstance.VerificarCaracterNumerais(key))) then
    key := #0;
end;
procedure TFrmManEmpresa.dbedtEMP_CNPJExit(Sender: TObject);
begin
  inherited;
  vCNPJ := dbedtEMP_CNPJ.Text;
  FormatarCampos();
end;
procedure TFrmManEmpresa.dbedtEMP_CNPJKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  if (not(TGlobal.GetInstance.VerificarCaracterNumerais(key))) then
    key := #0;
end;
procedure TFrmManEmpresa.dbedtEMP_COMPLEMENTOKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;
procedure TFrmManEmpresa.dbedtEMP_CONTATOKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;
procedure TFrmManEmpresa.dbedtEMP_ENDERECOKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;
procedure TFrmManEmpresa.dbedtEMP_FANTASIAKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;
procedure TFrmManEmpresa.dbedtEMP_FAXKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;
procedure TFrmManEmpresa.dbedtEMP_IEKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;
procedure TFrmManEmpresa.dbedtEMP_NUMEROKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;
procedure TFrmManEmpresa.dbedtEMP_RAZAO_SOCIALKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;
procedure TFrmManEmpresa.dbedtEMP_TELEFONEKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;
procedure TFrmManEmpresa.edtEMPN_MODELO_MDFEEnter(Sender: TObject);
begin
  inherited;
  if (DMEmpresa.fdqryTB_EMP_CONF_NFEEMPN_MODELO_MDFE.AsInteger = 0) then
    DMEmpresa.fdqryTB_EMP_CONF_NFEEMPN_MODELO_MDFE.AsInteger := 58;
end;
procedure TFrmManEmpresa.edtEMPN_SERIE_MDFEEnter(Sender: TObject);
begin
  inherited;
  if (DMEmpresa.fdqryTB_EMP_CONF_NFEEMPN_SERIE_MDFE.AsInteger = 0) then
    DMEmpresa.fdqryTB_EMP_CONF_NFEEMPN_SERIE_MDFE.AsInteger := 1;
end;
procedure TFrmManEmpresa.edtPlanoContasPagButtonClick(Sender: TObject);
var
  vTipo: string;
begin
  inherited;
  try
    UClassPlanoContas.AbrirQueryPesquisa('D', 'S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_PAG_PLANO_CONTAS.AsInteger := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsInteger;
      edtPlanoContasPag.Text := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_CODIGO.AsString;
      CarregarPlanoContasPag(True);
      edtPlanoContasPag.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;
procedure TFrmManEmpresa.edtPlanoContasPagExit(Sender: TObject);
begin
  inherited;
  try
    CarregarPlanoContasPag(True);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;
procedure TFrmManEmpresa.edtPlanoContasRecButtonClick(Sender: TObject);
var
  vTipo: string;
begin
  inherited;
  try
    UClassPlanoContas.AbrirQueryPesquisa('R', 'S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_REC_PLANO_CONTAS.AsInteger := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsInteger;
      edtPlanoContasRec.Text := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_CODIGO.AsString;
      CarregarPlanoContasRec(True);
      edtPlanoContasRec.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;
procedure TFrmManEmpresa.edtPlanoContasRecExit(Sender: TObject);
begin
  inherited;
  try
    CarregarPlanoContasRec(True);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;
procedure TFrmManEmpresa.FormatarCampos;
begin
  if (dbedtEMP_CNPJ.Text <> EmptyStr) then
    dbedtEMP_CNPJ.Text := TGlobal.getInstance.FormatarCampo('CNPJ', dbedtEMP_CNPJ.Text);
  if (dbedtEMP_CEP.Text <> EmptyStr) then
    dbedtEMP_CEP.Text := TGlobal.getInstance.FormatarCampo('CEP', dbedtEMP_CEP.Text);
end;
procedure TFrmManEmpresa.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  TGlobal.GetInstance.EmpId := vEmpresaLogada;
end;
procedure TFrmManEmpresa.FormShow(Sender: TObject);
begin
  inherited;
  try
    vEmpresaLogada := TGlobal.GetInstance.EmpId;
    TGlobal.GetInstance.EmpId := ParametroAbertura.pInteger01;
    //JvSelectDirectory1.InitialDir := ExtractFileDir(application.ExeName);
    UClassEmpresa.IniciarCadastro(Acao, ParametroAbertura);
    AjustarControlesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMEmpresa.fdtrnsEmpresa), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;
procedure TFrmManEmpresa.pgcManutencaoChange(Sender: TObject);
begin
  inherited;
  if (pgcManutencao.ActivePage.Name = 'tsWhatsApp') then
  begin
    DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_WHATSUP_TIPO.AsString := 'N';

    if (DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_WHATSUP_IP.AsString = EmptyStr) then
      DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_WHATSUP_IP.AsString := 'LOCALHOST';

    if (DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_WHATSUP_PASTA.AsString = EmptyStr) then
      DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_WHATSUP_PASTA.AsString := ExtractFilePath(Application.ExeName) + 'WHATSAPP' ;

    if (DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_WHATSUP_PORTA.AsString = EmptyStr) then
      DMEmpresa.fdqryTB_EMP_CONF_CADASTROSEMPC_WHATSUP_PORTA.AsString := '7079';
  end
  else
  if (pgcManutencao.ActivePage.Name = 'tsIMendes') then
    dbcbbEMPI_ATIVARChange(Self);
end;

procedure TFrmManEmpresa.VerificarContigencia;
begin
//  lblMotivoContigencia.Visible := (dbcbbEMPN_GERAL_FORMA_EMISSAO.ItemIndex > 0);
//  dbedtEMPN_MOTIVO_CONT.Visible := (dbcbbEMPN_GERAL_FORMA_EMISSAO.ItemIndex > 0);
//  lblMotivoContigenciaMDFe.Visible := (dbcbbEMPN_GERAL_FORMA_EMISSAO_MDFE.ItemIndex > 0);
//  dbedtEMPN_MOTIVO_CONT_MDFE.Visible := (dbcbbEMPN_GERAL_FORMA_EMISSAO_MDFE.ItemIndex > 0);
end;
function TFrmManEmpresa.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'RAZÃO SOCIAL', dbedtEMP_RAZAO_SOCIAL.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtEMP_RAZAO_SOCIAL.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'NOME FANTASIA', dbedtEMP_FANTASIA.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtEMP_FANTASIA.SetFocus;
    Result := False;
    Exit;
  end;
  if UClassEmpresa.ExisteCNPJ(DMEmpresa.fdqryTB_EMPRESAEMP_ID.AsInteger, vCNPJ) then
  begin
    mensagem := ' CNPJ já cadastrado ';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    DMEmpresa.fdqryTB_EMPRESAEMP_CNPJ.Clear;
    dbedtEMP_CNPJ.SetFocus;
    Result := False;
    Exit;
  end;
  // Validar CNPJ
  if not(TGlobal.GetInstance.ValidarDocumento(mensagem, 'CNPJ','', vCNPJ)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    DMEmpresa.fdqryTB_EMPRESAEMP_CNPJ.Clear;
    dbedtEMP_CNPJ.SetFocus;
    Result := False;
    Exit;
  end
  else
    DMEmpresa.fdqryTB_EMPRESAEMP_CNPJ.AsString := vCNPJ;
  // Validar IE
//  if not (TGlobal.GetInstance.ValidarDocumento(mensagem, 'IE',lbUF.Caption , dbedtEMP_IE.text)) then
//  begin
//    pgcManutencao.ActivePage := tsDadosPrincipais;
//    dbedtEMP_IE.SetFocus;
//    Result := false;
//   Exit;
//  end;
  // Validar Cep
  if not (TGlobal.GetInstance.ValidarDocumento(mensagem, 'CEP','', vCEP)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtEMP_CEP.SetFocus;
    Result := false;
    Exit;
  end
  else
    DMEmpresa.fdqryTB_EMPRESAEMP_CEP.AsString := vCEP;
  if (dbcbbEMPN_GERAL_FORMA_EMISSAO.ItemIndex > 0) and
     not(TGlobal.GetInstance.ValidarCampos(mensagem, 'MOTIVO ENTRADA EM CONTIGÊNCIA', dbedtEMPN_MOTIVO_CONT.Text))
  then
  begin
    pgcManutencao.ActivePageIndex := tsConfNFe.PageIndex;
    dbedtEMPN_MOTIVO_CONT.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;
end.
