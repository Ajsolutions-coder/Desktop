unit UManConhecimentoTransp;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics, pcnConversao,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxMaskEdit,
  cxSpinEdit, cxTimeEdit, cxDBEdit, cxTextEdit, JvDBControls, Vcl.StdCtrls,
  JvExStdCtrls, JvCombobox, JvDBCombobox, Vcl.Mask, JvExMask, JvToolEdit,
  cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls,
  Vcl.Buttons, Vcl.ExtCtrls, dxBarBuiltInMenu, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, cxCurrencyEdit, cxPC, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridCustomView,
  cxGrid, JvBaseEdits, UClassNaturezaOperacao, cxGroupBox, cxRadioGroup,
  dxGDIPlusClasses, cxMemo, Vcl.OleCtrls, SHDocVw, cxImageComboBox, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, dxSkinscxPCPainter, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinWXI, dxUIAClasses, Vcl.Menus, dxDateRanges,
  dxScrollbarAnnotations, cxButtons;

type
  TFrmManConhecimentoTransp = class(TFrmManPadrao)
    grpCabecalho: TGroupBox;
    Label6: TLabel;
    Label21: TLabel;
    Label3: TLabel;
    Label12: TLabel;
    Label19: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label17: TLabel;
    lbl8: TLabel;
    lbl16: TLabel;
    dbedtCTE_DT_EMISSAO: TJvDBDateEdit;
    dbcbbCTE_STATUS: TJvDBComboBox;
    dbedtCTE_NATUREZA_OPERACAO: TJvDBComboEdit;
    edtDescricaoNatOp: TcxTextEdit;
    dbedtCTE_NUMERO: TJvDBComboEdit;
    dbedtCTE_SERIE: TcxDBTextEdit;
    dbedtCTE_ID: TcxDBTextEdit;
    dbcbbCTE_TIPO: TJvDBComboBox;
    dbcbbCTE_MODELO: TJvDBComboBox;
    dbcbbCTE_MODALIDADE: TJvDBComboBox;
    Label1: TLabel;
    dbcbbCTE_TIPO_SERV: TJvDBComboBox;
    Label2: TLabel;
    tsCTE: TTabSheet;
    pnlCTe: TPanel;
    pnlCTeCabecalho: TPanel;
    pnlDadosCTe: TPanel;
    lbl1: TLabel;
    lbl29: TLabel;
    lbl30: TLabel;
    lbl31: TLabel;
    lbl32: TLabel;
    lbl33: TLabel;
    lbl34: TLabel;
    lbl35: TLabel;
    lbl36: TLabel;
    grpStatus: TGroupBox;
    lblStatus: TLabel;
    imgVerde: TImage;
    imgVermelho: TImage;
    btnStatus: TBitBtn;
    dbcbbCTE_STATUS2: TJvDBComboBox;
    dbedtCTE_CHAVE_ACESSO: TcxDBTextEdit;
    dbedtCTE_MODELO: TcxDBTextEdit;
    dbedtCTE_SERIE2: TcxDBTextEdit;
    dbedtCTE_NUMERO2: TcxDBTextEdit;
    dbedtCTE_PROTOCOLO_AUT: TcxDBTextEdit;
    dbedtCTE_RECIBO: TcxDBTextEdit;
    btnConfNFe: TBitBtn;
    dbcbbCTE_AMBIENTE: TJvDBComboBox;
    dbcbbCTE_FORMA_EMISSAO: TJvDBComboBox;
    pgcConhecimento: TcxPageControl;
    tsGeral: TcxTabSheet;
    pnlGeral: TPanel;
    grpTomador: TGroupBox;
    Label7: TLabel;
    btnAlterarCliente: TSpeedButton;
    btnIncluirCliente: TSpeedButton;
    Label8: TLabel;
    Label37: TLabel;
    Label38: TLabel;
    dbedtCTE_TOMARDOR: TJvDBComboEdit;
    edtNomeTomador: TcxTextEdit;
    dbrdgCTE_IND_TOMADOR: TcxDBRadioGroup;
    edtFantasiaTomador: TcxTextEdit;
    edtCNPJCPFTomador: TcxTextEdit;
    pgcPessoas: TcxPageControl;
    tsRemetente: TcxTabSheet;
    pnlRemetente: TPanel;
    Label16: TLabel;
    Label18: TLabel;
    Label22: TLabel;
    Label26: TLabel;
    Label27: TLabel;
    btnAlterarRemetente: TSpeedButton;
    btnIncluirRemetente: TSpeedButton;
    Label28: TLabel;
    Label35: TLabel;
    edtCNPJCPFRemetente: TcxTextEdit;
    edtFantasiaRemetente: TcxTextEdit;
    edtCidadeRemetente: TcxTextEdit;
    edtUFRemetente: TcxTextEdit;
    dbedtCTE_REMETENTE: TJvDBComboEdit;
    edtNomeRemetente: TcxTextEdit;
    edtCodMunicipioRemetente: TcxTextEdit;
    tsDestinatario: TcxTabSheet;
    pnlDestinatario: TPanel;
    Label9: TLabel;
    Label30: TLabel;
    Label31: TLabel;
    Label32: TLabel;
    Label33: TLabel;
    btnAlterarDestinatario: TSpeedButton;
    btnIncluirDestinatario: TSpeedButton;
    Label34: TLabel;
    Label36: TLabel;
    edtCNPJCPFDestinatario: TcxTextEdit;
    edtFantasiaDestinatario: TcxTextEdit;
    edtCidadeDestinatario: TcxTextEdit;
    edtUFDestinatario: TcxTextEdit;
    dbedtCTE_DESTINATARIO: TJvDBComboEdit;
    edtNomeDestinatario: TcxTextEdit;
    edtCodMunicipioDestinatario: TcxTextEdit;
    tsExpedidor: TcxTabSheet;
    tsRecebedor: TcxTabSheet;
    pnlCidades: TPanel;
    grpCidadeOrigem: TGroupBox;
    Label20: TLabel;
    Label23: TLabel;
    dbcbbCTE_CIDADE_ORIG: TcxDBLookupComboBox;
    dbedtCTE_UF_ORIG: TcxDBTextEdit;
    grpCidadeEmissao: TGroupBox;
    Label4: TLabel;
    Label5: TLabel;
    dbcbbCTE_CIDADE_EMIT: TcxDBLookupComboBox;
    cxDBTextEdit1: TcxDBTextEdit;
    tsDocFiscais: TcxTabSheet;
    Label24: TLabel;
    Label25: TLabel;
    dbcbbCTE_CIDADE_DEST: TcxDBLookupComboBox;
    dbedtCTE_UF_DEST: TcxDBTextEdit;
    pnlDocumentosMDFe: TPanel;
    cxgrdDocumentos: TcxGrid;
    cxgrdbtblvw2: TcxGridDBTableView;
    cxgrdlvl2: TcxGridLevel;
    pnlControlesItens: TPanel;
    btnVisualizarItem: TBitBtn;
    btnIncluirItem: TBitBtn;
    btnAlterarItem: TBitBtn;
    btnExcluirItem: TBitBtn;
    cxgrdbtblvw2CTD_SEQUENCIA: TcxGridDBColumn;
    cxgrdbtblvw2CTD_TIPO: TcxGridDBColumn;
    cxgrdbtblvw2CTD_NOTA_FISCAL: TcxGridDBColumn;
    cxgrdbtblvw2CTD_CHAVE_ACESSO: TcxGridDBColumn;
    cxgrdbtblvw2CTD_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdbtblvw2CTD_PESO: TcxGridDBColumn;
    cxgrdbtblvw2CTD_NUMERO: TcxGridDBColumn;
    tsValorServico: TcxTabSheet;
    Panel1: TPanel;
    tsImpostos: TcxTabSheet;
    pnlImpostos: TPanel;
    grpICMS: TGroupBox;
    Label58: TLabel;
    Label59: TLabel;
    Label29: TLabel;
    Label55: TLabel;
    lbl7: TLabel;
    Label56: TLabel;
    dbedtCTE_ICMS_CRED_VALOR: TJvDBCalcEdit;
    dbedtCTE_ICMS_CRED_ALIQ: TJvDBCalcEdit;
    dbedtCTE_ICMS_BC: TJvDBCalcEdit;
    dbedtCTE_ICMS_VALOR: TJvDBCalcEdit;
    dbedtCTE_ICMS_ALIQ: TJvDBCalcEdit;
    dbedtCTE_ICMS_RED_ALIQ: TJvDBCalcEdit;
    Label57: TLabel;
    dbcbbCTE_ICMS_CST: TJvDBComboBox;
    GroupBox1: TGroupBox;
    Label60: TLabel;
    Label61: TLabel;
    Label62: TLabel;
    Label63: TLabel;
    Label64: TLabel;
    Label65: TLabel;
    Label66: TLabel;
    Label67: TLabel;
    Label68: TLabel;
    dbedtCTE_ICMS_BC_DEST: TJvDBCalcEdit;
    dbedtCTE_ICMS_VALOR_DIFAL: TJvDBCalcEdit;
    dbedtCTE_ICMS_ALIQ_INTER: TJvDBCalcEdit;
    dbedtCTE_ICMS_ALIQ_DEST: TJvDBCalcEdit;
    dbedtCTE_ICMS_PARTILHA: TJvDBCalcEdit;
    dbedtCTE_FCP_ALIQ: TJvDBCalcEdit;
    dbedtCTE_FCP_VALOR: TJvDBCalcEdit;
    dbedtCTE_ICMS_VALOR_ORIGEM: TJvDBCalcEdit;
    dbedtCTE_ICMS_VALOR_DEST: TJvDBCalcEdit;
    grpFinanceiro: TGroupBox;
    cxGrid1: TcxGrid;
    cxGridDBTableView2: TcxGridDBTableView;
    cxGridDBColumn1: TcxGridDBColumn;
    cxGridDBColumn2: TcxGridDBColumn;
    cxGridDBColumn3: TcxGridDBColumn;
    cxGridDBColumn4: TcxGridDBColumn;
    cxGridDBColumn5: TcxGridDBColumn;
    cxGridDBColumn6: TcxGridDBColumn;
    cxGridLevel2: TcxGridLevel;
    pnlFormaPagto: TPanel;
    Label69: TLabel;
    Label70: TLabel;
    cxTextEdit2: TcxTextEdit;
    JvDBComboEdit1: TJvDBComboEdit;
    tsInfCarga: TcxTabSheet;
    pnlInfCarga: TPanel;
    Panel11: TPanel;
    Label83: TLabel;
    Label84: TLabel;
    dbedtCTE_PROD_PRED: TcxDBTextEdit;
    dbedtCTE_OUT_CAT: TcxDBTextEdit;
    GroupBox4: TGroupBox;
    cxGrid2: TcxGrid;
    cxGridDBTableView4: TcxGridDBTableView;
    cxGridLevel4: TcxGridLevel;
    Panel12: TPanel;
    btnIncluirMedida: TSpeedButton;
    Label85: TLabel;
    btnExcluirMedida: TSpeedButton;
    Label86: TLabel;
    Label87: TLabel;
    edtDescricaoMedida: TcxTextEdit;
    edtQuantidadeMedida: TJvCalcEdit;
    cbbUN: TJvComboBox;
    Panel10: TPanel;
    grpComponentesServico: TGroupBox;
    cxgrdServicos: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridDBTableView1CTS_SEQUENCIA: TcxGridDBColumn;
    cxGridDBTableView1CTS_DESCRICAO: TcxGridDBColumn;
    cxGridDBTableView1CTS_VALOR: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    pnlComponentesServico: TPanel;
    btnIncluirDocumentos: TSpeedButton;
    lbl38: TLabel;
    btnExcluirDocumentos: TSpeedButton;
    Label11: TLabel;
    edtDescricaoServico: TcxTextEdit;
    edtValorServico: TJvCalcEdit;
    grpTotalServico: TGroupBox;
    Label54: TLabel;
    Label13: TLabel;
    dbedtCTE_VALOR_RECEBER: TJvDBCalcEdit;
    dbedtCTE_VALOR_TOTAL: TJvDBCalcEdit;
    cxGridDBTableView4CTQ_SEQUENCIA: TcxGridDBColumn;
    cxGridDBTableView4CTQ_UNIDADE: TcxGridDBColumn;
    cxGridDBTableView4CTQ_DESC_MEDIDA: TcxGridDBColumn;
    cxGridDBTableView4CTQ_QUANTIDADE: TcxGridDBColumn;
    pgcCTe: TPageControl;
    tsEmissaoCTe: TTabSheet;
    pnlEmissaoCTe: TPanel;
    lbl2: TLabel;
    lbl3: TLabel;
    lbl5: TLabel;
    lbl6: TLabel;
    Label10: TLabel;
    lbl13: TLabel;
    lbl14: TLabel;
    pnlControlesEmissaoNFe: TPanel;
    btnGerar: TBitBtn;
    btnValidar: TBitBtn;
    btnAssinar: TBitBtn;
    btnTransmitir: TBitBtn;
    btnImprimir: TBitBtn;
    btnEnviarEmail: TBitBtn;
    dbedtMEM_USUARIO: TcxDBTextEdit;
    dbedtCTE_COD_RETORNO: TcxDBTextEdit;
    dbedtCTE_MSG_RETORNO: TcxDBTextEdit;
    edtCaminhoXML: TcxTextEdit;
    edtNomeUsuario: TcxTextEdit;
    edtCaminhoNFe: TcxTextEdit;
    edtCaminhoPDF: TcxTextEdit;
    tsConsultarCTe: TTabSheet;
    pnlConsultarNFe: TPanel;
    grpDadosConsulta: TGroupBox;
    mmoConsultaSituacaoSefaz: TcxMemo;
    pnlControlesConsultarNFe: TPanel;
    btnConsultarCTe: TBitBtn;
    btnAtualizaDados: TBitBtn;
    tsCancelarCTe: TTabSheet;
    pnlCancelarNFe: TPanel;
    lbl15: TLabel;
    Label53: TLabel;
    lbl17: TLabel;
    lbl23: TLabel;
    lbl24: TLabel;
    grpMoticoCancelamento: TGroupBox;
    lblAvisoMotivo: TLabel;
    mmoMotivoCancelamento: TcxMemo;
    dbedtCTE_PROTOCOLO_CANC: TcxDBTextEdit;
    dbedtCTE_DATA_HORA_CANC: TcxDBTextEdit;
    dbedtCTE_USUARIO_CANCEL: TcxDBTextEdit;
    edtNomeUsuarioCancel: TcxTextEdit;
    pnlControlesCancelarNFe: TPanel;
    btnCancelarCTe: TBitBtn;
    btnImprimirCancelamento: TBitBtn;
    edtCaminhoCanc: TcxTextEdit;
    tsCCE: TTabSheet;
    pnlCartaCorrecao: TPanel;
    Label78: TLabel;
    Label80: TLabel;
    Label81: TLabel;
    grpMotivo: TGroupBox;
    Label82: TLabel;
    mmoCorrecao: TcxMemo;
    dbedtCTE_DATA_HORA_CCE: TcxDBTextEdit;
    dbedtCTE_PROTOCOLO_CCE: TcxDBTextEdit;
    cxMemo1: TcxMemo;
    Panel3: TPanel;
    btnEmitirCCe: TBitBtn;
    btnImprimirCCe: TBitBtn;
    edtCaminhoXmlCCe: TcxTextEdit;
    tsXML: TTabSheet;
    wbXML: TWebBrowser;
    Label71: TLabel;
    dbedtCTE_VALOR_CARGA: TJvDBCalcEdit;
    dbedtCTE_CFOP: TJvDBComboEdit;
    pnlExpedidor: TPanel;
    Label39: TLabel;
    Label40: TLabel;
    Label41: TLabel;
    Label42: TLabel;
    Label43: TLabel;
    btnAlterarExpedidor: TSpeedButton;
    btnIncluirExpedidor: TSpeedButton;
    Label44: TLabel;
    Label45: TLabel;
    edtCNPJExpedidor: TcxTextEdit;
    edtFantasiaExpedidor: TcxTextEdit;
    edtCidadeExpedidor: TcxTextEdit;
    edtUFExpedidor: TcxTextEdit;
    dbedtCTE_EXPEDIDOR: TJvDBComboEdit;
    edtCodMunicipioExpedidor: TcxTextEdit;
    pnlRecebedor: TPanel;
    Label46: TLabel;
    Label47: TLabel;
    Label48: TLabel;
    Label49: TLabel;
    Label50: TLabel;
    btnAlterarRecebedor: TSpeedButton;
    btnIncluirRecebedor: TSpeedButton;
    Label51: TLabel;
    Label52: TLabel;
    edtCNPJRecebedor: TcxTextEdit;
    edtFantasiaRecebedor: TcxTextEdit;
    edtCidadeRecebedor: TcxTextEdit;
    edtUFRecebedor: TcxTextEdit;
    dbedtCTE_RECEBEDOR: TJvDBComboEdit;
    edtCodMunicipioRecebedor: TcxTextEdit;
    edtNomeExpedidor: TcxTextEdit;
    edtNomeRecebedor: TcxTextEdit;
    pnlModal: TPanel;
    Label73: TLabel;
    btnAlterarVeiculo: TSpeedButton;
    btnIncluirVeiculo: TSpeedButton;
    Label74: TLabel;
    Label88: TLabel;
    dbedtCTE_VEICULO: TJvDBComboEdit;
    grpObservacao: TGroupBox;
    dbmmoCTE_DETALHE_RETIRA: TcxDBMemo;
    dbcbbCTE_RETIRA: TJvDBComboBox;
    edtNomeVEiculo: TcxTextEdit;
    Label75: TLabel;
    dbedtCTE_RNTRC: TcxDBTextEdit;
    tsOutrasInformacoes: TcxTabSheet;
    Panel7: TPanel;
    grpObs: TGroupBox;
    dbmmoCTE_OBSERVACAO: TcxDBMemo;
    grpSeguradora: TGroupBox;
    Label122: TLabel;
    btnAlterarSeguradora: TSpeedButton;
    btnIncluirSeguradora: TSpeedButton;
    Label123: TLabel;
    Label98: TLabel;
    Label99: TLabel;
    Label115: TLabel;
    Label116: TLabel;
    dbedtCTE_SEGURADORA: TJvDBComboEdit;
    dbmskCTE_SEG_CNPJ: TcxDBMaskEdit;
    dbedtCTE_SEG_APOLICE: TcxDBTextEdit;
    dbcbbCTE_SEG_RESP: TJvDBComboBox;
    dbedtCTE_SEG_AVERBACAO: TcxDBTextEdit;
    dbedtCTE_SEG_NOME: TcxDBTextEdit;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure dbedtCTE_NATUREZA_OPERACAOExit(Sender: TObject);
    procedure dbedtCTE_NATUREZA_OPERACAOButtonClick(Sender: TObject);
    procedure dbedtCTE_NATUREZA_OPERACAOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbedtCTE_NUMEROButtonClick(Sender: TObject);
    procedure dbedtCTE_NUMEROKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbedtCTE_TOMARDORExit(Sender: TObject);
    procedure dbedtCTE_TOMARDORButtonClick(Sender: TObject);
    procedure dbedtCTE_TOMARDORKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbcbbCTE_CIDADE_EMITExit(Sender: TObject);
    procedure dbcbbCTE_CIDADE_ORIGExit(Sender: TObject);
    procedure dbcbbCTE_CIDADE_DESTExit(Sender: TObject);
    procedure btnIncluirRemetenteClick(Sender: TObject);
    procedure btnAlterarRemetenteClick(Sender: TObject);
    procedure dbedtCTE_REMETENTEButtonClick(Sender: TObject);
    procedure dbedtCTE_REMETENTEExit(Sender: TObject);
    procedure dbedtCTE_DESTINATARIOExit(Sender: TObject);
    procedure dbedtCTE_DESTINATARIOButtonClick(Sender: TObject);
    procedure btnIncluirClienteClick(Sender: TObject);
    procedure btnAlterarClienteClick(Sender: TObject);
    procedure dbrdgCTE_IND_TOMADORPropertiesEditValueChanged(Sender: TObject);
    procedure btnStatusClick(Sender: TObject);
    procedure btnTransmitirClick(Sender: TObject);
    procedure btnEnviarEmailClick(Sender: TObject);
    procedure btnIncluirItemClick(Sender: TObject);
    procedure btnVisualizarItemClick(Sender: TObject);
    procedure btnAlterarItemClick(Sender: TObject);
    procedure btnExcluirItemClick(Sender: TObject);
    procedure pgcCTeChange(Sender: TObject);
    procedure btnIncluirDocumentosClick(Sender: TObject);
    procedure btnExcluirDocumentosClick(Sender: TObject);
    procedure dbedtCTE_ICMS_BCExit(Sender: TObject);
    procedure dbedtCTE_ICMS_ALIQExit(Sender: TObject);
    procedure dbedtCTE_ICMS_VALORExit(Sender: TObject);
    procedure dbedtCTE_ICMS_RED_ALIQExit(Sender: TObject);
    procedure dbedtCTE_ICMS_CRED_ALIQExit(Sender: TObject);
    procedure dbedtCTE_ICMS_CRED_VALORExit(Sender: TObject);
    procedure dbedtCTE_ICMS_BC_DESTExit(Sender: TObject);
    procedure dbedtCTE_VALOR_TOTALExit(Sender: TObject);
    procedure edtValorServicoKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure pgcManutencaoChange(Sender: TObject);
    procedure btnValidarClick(Sender: TObject);
    procedure btnGerarClick(Sender: TObject);
    procedure btnAssinarClick(Sender: TObject);
    procedure btnIncluirMedidaClick(Sender: TObject);
    procedure btnExcluirMedidaClick(Sender: TObject);
    procedure btnImprimirClick(Sender: TObject);
    procedure btnConsultarCTeClick(Sender: TObject);
    procedure btnAtualizaDadosClick(Sender: TObject);
    procedure btnCancelarCTeClick(Sender: TObject);
    procedure btnImprimirCancelamentoClick(Sender: TObject);
    procedure btnConfNFeClick(Sender: TObject);
    procedure pgcConhecimentoChange(Sender: TObject);
    procedure dbedtCTE_CFOPExit(Sender: TObject);
    procedure dbedtCTE_CFOPButtonClick(Sender: TObject);
    procedure dbedtCTE_EXPEDIDORExit(Sender: TObject);
    procedure dbedtCTE_RECEBEDORExit(Sender: TObject);
    procedure dbedtCTE_EXPEDIDORButtonClick(Sender: TObject);
    procedure dbedtCTE_RECEBEDORButtonClick(Sender: TObject);
    procedure dbedtCTE_VEICULOExit(Sender: TObject);
    procedure dbedtCTE_VEICULOButtonClick(Sender: TObject);
    procedure btnAlterarVeiculoClick(Sender: TObject);
    procedure btnIncluirVeiculoClick(Sender: TObject);
    procedure btnAlterarDestinatarioClick(Sender: TObject);
    procedure btnAlterarExpedidorClick(Sender: TObject);
    procedure btnAlterarRecebedorClick(Sender: TObject);
    procedure dbedtCTE_SEGURADORAExit(Sender: TObject);
    procedure dbedtCTE_SEGURADORAButtonClick(Sender: TObject);
    procedure dbedtCTE_SEGURADORAKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnIncluirSeguradoraClick(Sender: TObject);
    procedure btnAlterarSeguradoraClick(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string; pSituacao: string): Boolean;
    procedure AjustarControlesTela(pSituacao: String);
    procedure CarregarDadosNatOp();
    procedure IdentificarTomador();
    procedure CarregarDadosCliente();
    procedure CarregarDadosveiculo();
    procedure CarregarDadosRemetente();
    procedure CarregarDadosDestinatario();
    procedure CarregarDadosExpedidor();
    procedure CarregarDadosRecebedor();
    procedure CarregarDadosCidadeEmitente();
    procedure CarregarDadosCidadeOrigem();
    procedure CarregarDadosCidadeDestino();
    procedure CarregarCaminhosCTe();
    procedure CarregarDadosCFOP();
    procedure CarregarDadosSeguradora();

    procedure AbrirManutencaoPessoa(pAcao: String; pId: Integer);
    procedure AbrirManutencaoDoc(pAcao: String);

  public
    { Public declarations }
  end;

var
  FrmManConhecimentoTransp: TFrmManConhecimentoTransp;
  vNaturezaOperacao: TNaturezaOperacao;
  vComponenteConfigurado, vStatusVerificado, vNotaPreenchida: Boolean;

implementation

{$R *.dfm}

uses UDMConhecimentoTransporte, UClassConhecimentoTransp, UClassGlobal,
  UntPesquisar, UDMNaturezaOperacao, UDMCidade, UClassCliente, UDMCliente,
  UClassCidade, UManConhecimentoTranspPessoa, UDMConhecimentoTranspPessoa,
  UClassConhecimentoTranspPessoa, UManCliente, ULoadingNFe, UClassCTE, UDMCTe,
  UClassUsuario, UManConhecimentoTranspDoc, UManEmpresa, UClassCFOP, UDMCfop,
  UClassVeiculo, UDMVeiculo, UManVeiculo, UDMSeguradora, UClassSeguradora, UManSeguradora;

procedure TFrmManConhecimentoTransp.AbrirManutencaoDoc(pAcao: String);
var
  vAberturaItem: TParametro;
begin
  if (DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP_DOCS.RecordCount = 0) and (pAcao <> 'I') then
    Exit;
  try
    vAberturaItem.pInteger01 := DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_ID.AsInteger;
    vAberturaItem.pInteger02 := DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP_DOCSCTD_SEQUENCIA.AsInteger;
    FrmManConhecimentoTranspDoc := TFrmManConhecimentoTranspDoc.Create(Self, pAcao, vAberturaItem);
    FrmManConhecimentoTranspDoc.ShowModal;
  finally
    FrmManConhecimentoTranspDoc.Release;
  end;
  DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP_DOCS.Refresh;
end;

procedure TFrmManConhecimentoTransp.AbrirManutencaoPessoa(pAcao: String; pId:  Integer);
var
  vAberturaPessoa: TParametro;
begin
  inherited;
  vAberturaPessoa.pInteger01 := pId;
  try
    FrmManConhecimentoTranspPessoas := TFrmManConhecimentoTranspPessoas.Create(Self, pAcao, vAberturaPessoa);
    FrmManConhecimentoTranspPessoas.ShowModal;
  finally
    FrmManConhecimentoTranspPessoas.Release;
  end;
  UClassConhecimentoTransp.AbrirQueryLookups;
end;

procedure TFrmManConhecimentoTransp.AjustarControlesTela(pSituacao: String);
begin
  pnlDados.Enabled := True;
  pnlDadosPrincipais.Enabled := True;
  if (pSituacao = 'SHOW') then
  begin
    grpCabecalho.Enabled := (Acao = 'I') or (Acao = 'A');
    pnlRemetente.Enabled := (Acao = 'I') or (Acao = 'A');
    pnlDestinatario.Enabled := (Acao = 'I') or (Acao = 'A');
    pnlRecebedor.Enabled := (Acao = 'I') or (Acao = 'A');
    pnlExpedidor.Enabled := (Acao = 'I') or (Acao = 'A');
    grpCidadeOrigem.Enabled := (Acao = 'I') or (Acao = 'A');
    grpCidadeEmissao.Enabled := (Acao = 'I') or (Acao = 'A');
    grpCidadeOrigem.Enabled := (Acao = 'I') or (Acao = 'A');
    grpTomador.Enabled := (Acao = 'I') or (Acao = 'A');
    pnlInfCarga.Enabled := (Acao = 'I') or (Acao = 'A');
    btnIncluirItem.Enabled := (Acao = 'I') or (Acao = 'A');
    btnAlterarItem.Enabled := (Acao = 'I') or (Acao = 'A');
    btnExcluirItem.Enabled := (Acao = 'I') or (Acao = 'A');
    pnlComponentesServico.Enabled := (Acao = 'I') or (Acao = 'A');
    grpTotalServico.Enabled := (Acao = 'I') or (Acao = 'A');
    pnlFormaPagto.Enabled := (Acao = 'I') or (Acao = 'A');
    pnlImpostos.Enabled := (Acao = 'I') or (Acao = 'A');
    pnlModal.Enabled := (Acao = 'I') or (Acao = 'A');

    vNotaPreenchida := False;
    vComponenteConfigurado := False;
    vStatusVerificado := False;
    CarregarDadosNatOp;
    CarregarDadosCliente;
    CarregarDadosRemetente;
    CarregarDadosDestinatario;
    CarregarDadosExpedidor;
    CarregarDadosRecebedor;
    CarregarDadosCidadeEmitente;
    CarregarDadosCidadeOrigem;
    CarregarDadosCidadeDestino;
    CarregarDadosveiculo;
    AjustarControlesTela('TOMADOR');
    pgcConhecimento.ActivePageIndex := tsGeral.PageIndex;
    if (Acao = 'I') or (Acao = 'A') then
    begin
      pgcManutencao.ActivePage := tsDadosPrincipais;
      pgcPessoas.ActivePage := tsRemetente;
      dbedtCTE_NATUREZA_OPERACAO.SetFocus
    end
    else
    if (Acao = 'CTE') then
    begin
      AjustarControlesTela('CTE');
      tsCTE.TabVisible := True;
      pgcManutencao.ActivePageIndex := tsCTE.PageIndex;
    end;
  end
  else
  if (pSituacao = 'TOMADOR') then
  begin
    dbedtCTE_TOMARDOR.Enabled := (DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_IND_TOMADOR.AsInteger = 4);
  end
  else
   if (pSituacao = 'CTE') then
  begin
    pgcCTe.ActivePage := tsEmissaoCTe;
    CarregarCaminhosCTe;
    btnCancelar.Visible := False;
    btnConfirmar.Visible := False;
    btnFechar.Visible := True;
    Self.Caption := 'Nota Fiscal Emitida - Comandos NF-e';
    try
      if ((Acao = 'CTE') and not(vStatusVerificado)) then
        btnStatusClick(self);
      if ((Acao = 'CTE') and not(vComponenteConfigurado)) then
        vComponenteConfigurado := UClassCte.ConfigurarComponenteCTE;
    except
      on E : Exception do
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message +#13+'Controles não serão habilitados.', nil), mtInformation, [mbOK], 0);
      end;
    end;
    // Inativar controles das outras abas
    pnlDadosPrincipais.Enabled := False;

    // Ativat Inativar Controles NF-e
    dbcbbCTE_FORMA_EMISSAO.Enabled := ((Acao = 'CTE') and
                                      (DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_STATUS.AsString <> 'P') and
                                      (DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_STATUS.AsString <> 'T') and
                                      (DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_STATUS.AsString <> 'E'));

    pnlControlesEmissaoNFe.Enabled := (Acao = 'CTE') and (vComponenteConfigurado);
    pnlControlesConsultarNFe.Enabled :=  (Acao = 'CTE') and (vComponenteConfigurado);
    pnlControlesCancelarNFe.Enabled := (Acao = 'CTE') and (vComponenteConfigurado);

    // Emissão NF-e
    btnGerar.Enabled       := (Acao = 'CTE') and (DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_STATUS.AsString = 'D') and (vComponenteConfigurado);
    btnValidar.Enabled     := (Acao = 'CTE') and (DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_STATUS.AsString = 'G') and (vComponenteConfigurado);
    btnAssinar.Enabled     := (Acao = 'CTE') and (DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_STATUS.AsString = 'V') and (vComponenteConfigurado);
    btnTransmitir.Enabled  := (Acao = 'CTE') and ((DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_STATUS.AsString = 'A') or (DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_STATUS.AsString = 'S')) and (vComponenteConfigurado);
    btnEnviarEmail.Enabled := (Acao = 'CTE') and ((DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_STATUS.AsString = 'T') or (DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_STATUS.AsString = 'E')) and (vComponenteConfigurado);

    // Painel de Consulta
    btnAtualizaDados.Enabled := False;
    // Painel de Cancelamento de NF-e
    btnCancelarCTe.Enabled := ((DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_STATUS.AsString = 'T') or (DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_STATUS.AsString = 'E')) and (vComponenteConfigurado);
    mmoMotivoCancelamento.Properties.ReadOnly := not (btnCancelarCTe.Enabled);
    btnImprimirCancelamento.Enabled := (DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_CTECTE_CAMINHO_XML_CANC.AsString <> EmptyStr);

    // Painel CC-e Carta correção
    btnEmitirCCe.Enabled := ((DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_STATUS.AsString = 'T') or (DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_STATUS.AsString = 'E')) and (vComponenteConfigurado);
    mmoCorrecao.Properties.ReadOnly := not (btnEmitirCCe.Enabled);
    btnImprimirCCe.Enabled := (DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_CTECTE_CAMINHO_XML_CCE.AsString <> EmptyStr);


  end
  else
  if (pSituacao = 'CST') then
  begin
    dbedtCTE_ICMS_BC.Enabled       :=  StrToIntDef(DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_ICMS_CST.AsString, -1) in [00, 10, 20, 90];
    dbedtCTE_ICMS_ALIQ.Enabled     :=  dbedtCTE_ICMS_BC.Enabled;
    dbedtCTE_ICMS_VALOR.Enabled    :=  dbedtCTE_ICMS_BC.Enabled;
    dbedtCTE_ICMS_RED_ALIQ.Enabled :=  StrToIntDef(DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_ICMS_CST.AsString, -1) in [20];

    dbedtCTE_ICMS_CRED_ALIQ.Enabled := dbedtCTE_ICMS_BC.Enabled;
  end;
end;

procedure TFrmManConhecimentoTransp.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') and (MessageDlg('Deseja cancelar Inclusão do Conhecimento Transporte?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassConhecimentoTransp.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManConhecimentoTransp.btnCancelarCTeClick(Sender: TObject);
begin
  inherited;
  try
    try
      // Verificar se Conponente esta Configurado
      if not(vComponenteConfigurado) then
        vComponenteConfigurado := UClassCTe.ConfigurarComponenteCTE;
      // Validar Motivo do cancelamento
      if (mmoMotivoCancelamento.Text = EmptyStr)
       or (Length(mmoMotivoCancelamento.Text) < 15)
      then
      begin
        mmoMotivoCancelamento.SetFocus;
        raise Exception.Create('É necessário informar o motivo do cancelamento com mínimo de 15 e máximo de 255 caracteres');
      end;
      if (DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_CTECTE_XML.AsString = EmptyStr) then
      begin
        raise Exception.Create('NF-e não possui XML para Consulta');
      end;
      //Tela de Aguarde
      if not Assigned(FrmLoadingNFe) then
        FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'Cancelando NF-e', 'C')
      else
        FrmLoadingNFe.mmoResposta.Lines.Add('Cancelando NF-e');

      try
        // Cancelar NF-E passando XML e Motivo do Cancelamento
        UClassCTe.CancelarCTe(DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_CTECTE_XML.AsString,
                              mmoMotivoCancelamento.Text,
                              DMConhecimentoTransp.fdtrnsConhecimentoTransp);
        DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP.Refresh;
        DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_CTE.Refresh;
      finally
        FrmLoadingNFe.Close;
        FreeAndNil(FrmLoadingNFe);
      end;
      MessageDlg('CT-e CANCELADO COM SUCESSO !!!', mtInformation, [mbOk], 0);
    except
      on E: Exception do
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP), mtWarning, [mbOk], 0);
      end;
    end;
  finally
    AjustarControlesTela('NFE');
  end;
end;

procedure TFrmManConhecimentoTransp.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem, 'GRAVAR'))) then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Conhecimento de Transporte?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    if ((Acao = 'I')and (MessageDlg('Tem certeza que deseja gravar o Conhecimento de Transporte?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassConhecimentoTransp.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManConhecimentoTransp.btnConfNFeClick(Sender: TObject);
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
  AjustarControlesTela('CTE');
end;

procedure TFrmManConhecimentoTransp.btnConsultarCTeClick(Sender: TObject);
var
 ok: Boolean;
 wsAmbinete, wsChaveAcesso, wsProtocolo, wsMotivo :String;
 wsStat :Integer;
 wsDataRecebimento, wsDataCancelamento: TDateTime;
begin
  try
    // Verificar se Conponente esta Configurado
    if not(vComponenteConfigurado) then
      vComponenteConfigurado := UClassCTe.ConfigurarComponenteCTE;
    if (DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_CTECTE_XML.AsString = EmptyStr) then
    begin
      raise Exception.Create('CT-e não possui XML para Consulta');
    end;

    //Tela de Aguarde
    if not Assigned(FrmLoadingNFe) then
      FrmLoadingNFe := TFrmLoadingNFe.Create(nil, 'Consultando situação da CT-e', 'P')
    else
      FrmLoadingNFe.mmoResposta.Lines.Add('Consultando situação da CT-e');

    try
      mmoConsultaSituacaoSefaz.Clear;
      // Consultar Situação na SEFAZ CT-e
      DMCTe.ACBrCTe.Conhecimentos.Clear;
      UClassCTe.ConsultarSituacaoXMLSefaz(DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_CTECTE_XML.AsString);

      // Preencher variaveis com retorno da consulta
      wsAmbinete := Tglobal.GetInstance.iif(DMCTe.ACBrCTe.WebServices.Consulta.TpAmb = StrToTpAmb(ok,'1'),'1 - PRODUÇÃO', '2 - HOMOLOGAÇÃO');
      wsChaveAcesso := DMCTe.ACBrCTe.WebServices.Consulta.CTeChave;
      wsProtocolo := DMCTe.ACBrCTe.WebServices.Consulta.Protocolo;
      wsMotivo := DMCTe.ACBrCTe.WebServices.Consulta.XMotivo;
      wsStat := DMCTe.ACBrCTe.WebServices.Consulta.cStat;
      wsDataRecebimento := DMCTe.ACBrCTe.WebServices.Consulta.DhRecbto;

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
    if ((wsStat = 100) or (wsStat = 101)) and (DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_CTECTE_COD_RETORNO.AsInteger <> wsStat) then
    begin
      btnAtualizaDados.Enabled := True;
      MessageDlg('Status do CT-e na máquina local diferente do Status na SEFAZ.' + sLineBreak+
                  'Para atualizar os dados do CT-e na máquina local, clique no Botão Atualizar Status', mtInformation, [mbOk], 0);
    end;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmManConhecimentoTransp.btnEnviarEmailClick(Sender: TObject);
var
  vDestinatario: string;
  objCliente: TCliente;
begin
  inherited;
  try
    // Verificar se Conponente esta Configurado
//    if not(vComponenteConfigurado) then
//      vComponenteConfigurado := UClassNotaFiscalEmitida.ConfigurarComponenteNFE;

    // Se NatOp da NFe for destinada à cliente
    objCliente := UClassCliente.RetornarDadosCliente(DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_TOMARDOR.AsInteger);
    try
      if (objCliente.CliEmail = EmptyStr) then
        raise Exception.Create('Cliente não possui email para envio de CT-e');
      vDestinatario := objCliente.CliEmail
    finally
      FreeAndNil(objCliente);
    end;

    //Tela de Aguarde
    if not Assigned(FrmLoadingNFe) then
      FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'Enviando CT-e por e-mail', 'E')
    else
      FrmLoadingNFe.mmoResposta.Lines.Add('Enviando CT-e por e-mail');

    try
      DMCTe.ACBrCTe.Conhecimentos.Clear;
      UClassCTe.CarregarComponenteCTeComXML(DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_CTECTE_XML.AsString);
      UClassCTe.EnviarEmailCTe(DMConhecimentoTransp.fdtrnsConhecimentoTransp, vDestinatario);

    finally
      FrmLoadingNFe.Close;
      FreeAndNil(FrmLoadingNFe);
      AjustarControlesTela('CTE');
    end;
    MessageDlg('EMAIL ENVIADO COM SUCESSO !!!', mtInformation, [mbOk], 0);
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmManConhecimentoTransp.btnExcluirDocumentosClick(Sender: TObject);
begin
  inherited;
  try
    DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP_SERV.Delete;
    DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP_SERV.Refresh;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManConhecimentoTransp.btnExcluirItemClick(Sender: TObject);
begin
  inherited;
  AbrirManutencaoDoc('E');
end;

procedure TFrmManConhecimentoTransp.btnExcluirMedidaClick(Sender: TObject);
begin
  inherited;
  try
    DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP_QTDES.Delete;
    DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP_QTDES.Refresh;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManConhecimentoTransp.btnGerarClick(Sender: TObject);
begin
  inherited;
  btnTransmitir.Click;
end;

procedure TFrmManConhecimentoTransp.btnIncluirRemetenteClick(Sender: TObject);
begin
  inherited;
  AbrirManutencaoPessoa('I', 0);
end;

procedure TFrmManConhecimentoTransp.btnIncluirSeguradoraClick(Sender: TObject);
var
  vAberturaSeg: TParametro;
begin
  inherited;
  vAberturaSeg.pInteger01 := 0;
  try
    FrmManSeguradora := TFrmManSeguradora.Create(Self, 'I', vAberturaSeg);
    FrmManSeguradora.ShowModal;
  finally
    FrmManSeguradora.Release;
    dbedtCTE_SEGURADORA.SetFocus;
  end;
end;

procedure TFrmManConhecimentoTransp.btnIncluirVeiculoClick(Sender: TObject);
var
  vAberturaVeiculo: TParametro;
begin
  inherited;
  vAberturaVeiculo.pInteger01 := 0;
  try
    FrmManVeiculo := TFrmManVeiculo.Create(Self, 'I', vAberturaVeiculo);
    FrmManVeiculo.ShowModal;
  finally
    FrmManVeiculo.Release;
    dbedtCTE_VEICULO.SetFocus;
  end;
  UClassConhecimentoTransp.AbrirQueryLookups;
end;

procedure TFrmManConhecimentoTransp.btnStatusClick(Sender: TObject);
begin
  inherited;
  try
    //Tela de Aguarde
    if not Assigned(FrmLoadingNFe) then
      FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'Verificando disponibilidade do SEFAZ', '')
    else
      FrmLoadingNFe.mmoResposta.Lines.Add('Verificando disponibilidade do SEFAZ');

    try
      // Verificar se Conponente esta Configurado
      if not(vComponenteConfigurado) then
        vComponenteConfigurado := UClassCTe.ConfigurarComponenteCTe;
      imgVerde.Visible := UClassCTe.VerificarStatus;
      imgVermelho.Visible := not(imgVerde.Visible);
      lblStatus.Caption := UpperCase(DMCTe.ACBrCTe.WebServices.StatusServico.xMotivo);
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

procedure TFrmManConhecimentoTransp.btnTransmitirClick(Sender: TObject);
begin
  inherited;
  try
    if not(vComponenteConfigurado) then
      vComponenteConfigurado := UClassCTe.ConfigurarComponenteCTE;

    //Tela de Aguarde
    if not Assigned(FrmLoadingNFe) then
      FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'Gerando CT-e', 'G')
    else
      FrmLoadingNFe.mmoResposta.Lines.Add('Gerando CT-e');

    try
      // Limpar componente acbr e mandar preencher
      DMCTe.ACBrCTe.Conhecimentos.Clear;
      // Preencher NF-e
      vNotaPreenchida := UClassCTe.PreencherCte(DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_ID.AsInteger, DMConhecimentoTransp.fdtrnsConhecimentoTransp);
      Sleep(2000);
      UClassCTe.GerarCTe(DMConhecimentoTransp.fdtrnsConhecimentoTransp);
      DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP.Refresh;
      DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_CTE.Refresh;
    finally
      AjustarControlesTela('CTE');
    end;

    //Tela de Aguarde
    if not Assigned(FrmLoadingNFe) then
      FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'Assinando CT-e', 'A')
    else
      FrmLoadingNFe.mmoResposta.Lines.Add('Assinando CT-e');

    try
      UClassCTe.AssinarCTe();
    finally
      AjustarControlesTela('CTE');
    end;

    //Tela de Aguarde
    if not Assigned(FrmLoadingNFe) then
      FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'Validando CT-e', 'V')
    else
      FrmLoadingNFe.mmoResposta.Lines.Add('Validando CT-e');

    try
      UClassCTe.ValidarCTe();
    finally
      AjustarControlesTela('CTE');
    end;

    //Tela de Aguarde
    if not Assigned(FrmLoadingNFe) then
      FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'Transmitindo CT-e', 'A')
    else
      FrmLoadingNFe.mmoResposta.Lines.Add('Transmitindo CT-e');

    try
      UClassCTe.TransmitirCTe(DMConhecimentoTransp.fdtrnsConhecimentoTransp);
    finally
      DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP.Refresh;
      DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_CTE.Refresh;
      AjustarControlesTela('CTE');
    end;

    FrmLoadingNFe.Close;
    FreeAndNil(FrmLoadingNFe);

    btnEnviarEmailClick(Sender);

    SetForegroundWindow(Handle);
  except
    on E: Exception do
    begin
      FrmLoadingNFe.Close;
      FreeAndNil(FrmLoadingNFe);
      DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP.Refresh;
      DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_CTE.Refresh;
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmManConhecimentoTransp.btnValidarClick(Sender: TObject);
begin
  inherited;
  btnTransmitir.Click;
end;

procedure TFrmManConhecimentoTransp.btnVisualizarItemClick(Sender: TObject);
begin
  inherited;
  AbrirManutencaoDoc('V');
end;

procedure TFrmManConhecimentoTransp.CarregarCaminhosCTe;
begin
  // NFE
  if (DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_CTECTE_CAMINHO_XML.AsString <> EmptyStr) then
    edtCaminhoXML.Text := TGlobal.GetInstance.EmpnCaminhoLOGCTe + DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_CTECTE_CAMINHO_XML.AsString;

  if (DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_CTECTE_CAMINHO_XML_AUT.AsString <> EmptyStr) then
    edtCaminhoNFe.Text := TGlobal.GetInstance.EmpnCaminhoCTe + DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_CTECTE_CAMINHO_XML_AUT.AsString;


  if (DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_CTECTE_CAMINHO_PDF.AsString <> EmptyStr) then
    edtCaminhoPDF.Text := TGlobal.GetInstance.EmpnCaminhoPDFCTe + DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_CTECTE_CAMINHO_PDF.AsString;

  if (DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_CTECTE_USUARIO.AsInteger > 0) then
    edtNomeUsuario.Text := UClassUsuario.RetornarDadosUsuario(DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_CTECTE_USUARIO.AsInteger).UsuNome;

  // CANCELAMENTO
  if (DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_CTECTE_MOTIVO_CANCELAMENTO.AsString <> EmptyStr) then
    mmoMotivoCancelamento.Text := DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_CTECTE_MOTIVO_CANCELAMENTO.AsString;

  if (DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_CTECTE_USUARIO_CANCEL.AsInteger > 0) then
    edtNomeUsuarioCancel.Text := UClassUsuario.RetornarDadosUsuario(DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_CTECTE_USUARIO_CANCEL.AsInteger).UsuNome;

  if (DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_CTECTE_CAMINHO_XML_CANC.AsString <> EmptyStr) then
    edtCaminhoCanc.Text := TGlobal.GetInstance.EmpnCaminhoCancCTe + DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_CTECTE_CAMINHO_XML_CANC.AsString;

  // CCE - Carta Correção Eletrônica
  if (DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_CTECTE_CAMINHO_XML_CCE.AsString <> EmptyStr) then
    edtCaminhoXmlCCe.Text := TGlobal.GetInstance.EmpnCaminhoCancCTe + DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_CTECTE_CAMINHO_XML_CCE.AsString;
end;

procedure TFrmManConhecimentoTransp.CarregarDadosCFOP;
var
  vCFOP: TCFOP;
begin
  if (dbedtCTE_CFOP.Text = EmptyStr) then
    Exit;
  vCFOP := UClassCFOP.RetornarDadosCFOP(DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_CFOP.AsString);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vCFOP.CfopCodigo = EmptyStr) then
      begin
        DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_CFOP.Clear;
        dbedtCTE_CFOP.SetFocus;
        raise Exception.Create('CFOP informado não Existe');
      end;
    end;
  finally
    FreeAndNil(vCFOP);
  end;
end;

procedure TFrmManConhecimentoTransp.CarregarDadosCidadeDestino;
var
  vCidade: TCidade;
  vObjEstado: TEstado;
begin
  if (not (DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_CIDADE_DEST.AsInteger > 0)) then
      exit;
  vCidade := UClassCidade.RetornarDadosCidade(DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_CIDADE_DEST.AsInteger, EmptyStr);
  try
    if ((Acao = 'I') or (Acao = 'A')) then
    begin
      DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_UF_DEST.AsString := vCidade.CidUF;
      DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_COD_MUN_DEST.AsString := vCidade.CidCodMunicipio;
      DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_DESC_CIDADE_DEST.AsString := vCidade.CidNome;
      vObjEstado := UClassCidade.RetornaDadosEstado(vCidade.CidEstado);
      try
        if (DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_ICMS_CST.AsString = '00') or (DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_ICMS_CST.AsString = '20') then
          DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_ICMS_ALIQ.AsCurrency  := vObjEstado.EstICMSAliq;
      finally
        FreeAndNil(vObjEstado);
      end;
    end;
    // se Não encontrar CIDADE para o ID informado
    if (vCidade.CidId = 0) then
    begin
      MessageDlg('Não existe Cidade Cadastrada para o ID informado', mtWarning, [mbOK], 0);
      DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_CIDADE_DEST.Clear;
      DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_UF_DEST.Clear;
      DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_COD_MUN_DEST.Clear;
      DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_DESC_CIDADE_DEST.Clear;
      dbcbbCTE_CIDADE_DEST.SetFocus;
    end;
  finally
    vCidade.Free;
  end;
end;

procedure TFrmManConhecimentoTransp.CarregarDadosCidadeEmitente;
var
  vCidade: TCidade;
begin
  if (not (DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_CIDADE_EMIT.AsInteger > 0)) then
      exit;
  vCidade := UClassCidade.RetornarDadosCidade(DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_CIDADE_EMIT.AsInteger, EmptyStr);
  try
    if ((Acao = 'I') or (Acao = 'A')) then
    begin
      DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_UF_EMIT.AsString := vCidade.CidUF;
      DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_COD_MUN_EMIT.AsString := vCidade.CidCodMunicipio;
      DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_DESC_CIDADE_EMIT.AsString := vCidade.CidNome;
    end;
    // se Não encontrar CIDADE para o ID informado
    if (vCidade.CidId = 0) then
    begin
      MessageDlg('Não existe Cidade Cadastrada para o ID informado', mtWarning, [mbOK], 0);
      DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_CIDADE_EMIT.Clear;
      DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_UF_EMIT.Clear;
      DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_COD_MUN_EMIT.Clear;
      DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_DESC_CIDADE_EMIT.Clear;
      dbcbbCTE_CIDADE_EMIT.SetFocus;
    end;
  finally
    vCidade.Free;
  end;
end;

procedure TFrmManConhecimentoTransp.CarregarDadosCidadeOrigem;
var
  vCidade: TCidade;
begin
  if (not (DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_CIDADE_ORIG.AsInteger > 0)) then
      exit;
  vCidade := UClassCidade.RetornarDadosCidade(DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_CIDADE_ORIG.AsInteger, EmptyStr);
  try
    if ((Acao = 'I') or (Acao = 'A')) then
    begin
      DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_UF_ORIG.AsString := vCidade.CidUF;
      DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_COD_MUN_ORIG.AsString := vCidade.CidCodMunicipio;
      DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_DESC_CIDADE_ORIG.AsString := vCidade.CidNome;
    end;
    // se Não encontrar CIDADE para o ID informado
    if (vCidade.CidId = 0) then
    begin
      MessageDlg('Não existe Cidade Cadastrada para o ID informado', mtWarning, [mbOK], 0);
      DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_CIDADE_ORIG.Clear;
      DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_UF_ORIG.Clear;
      DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_COD_MUN_ORIG.Clear;
      DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_DESC_CIDADE_ORIG.Clear;
      dbcbbCTE_CIDADE_ORIG.SetFocus;
    end;
  finally
    vCidade.Free;
  end;
end;

procedure TFrmManConhecimentoTransp.CarregarDadosCliente;
var
  vCliente: TCliente;
begin
  edtNomeTomador.Clear;
  edtFantasiaTomador.Clear;
  edtCNPJCPFTomador.Clear;
  if not(DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_TOMARDOR.AsInteger > 0) then
    Exit;

  vCliente := UClassCliente.RetornarDadosCliente(DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_TOMARDOR.AsInteger);
  try
    edtNomeTomador.Text := vCliente.CliRSocialNome;
    edtFantasiaTomador.Text  := vCliente.CliFantasiaApelido;
    edtCNPJCPFTomador.Text  := vCliente.CliCnpjCpf;
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vCliente.CliId = 0) then
      begin
        DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_TOMARDOR.Clear;
        dbedtCTE_TOMARDOR.SetFocus;
        raise Exception.Create('Cliente informado não Existe');
      end;
      if (vCliente.CliStatus = 'I') then
      begin
        DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_TOMARDOR.Clear;
        edtNomeTomador.Clear;
        raise Exception.Create('Cliente INATIVO não pode ser informado no Recebimento.');
      end;
    end;
  finally
    FreeAndNil(vCliente);
  end;
end;

procedure TFrmManConhecimentoTransp.CarregarDadosDestinatario;
var
  vPessoa: TConhecimentoTranspPessoa;
begin
  edtNomeDestinatario.Clear;
  edtFantasiaDestinatario.Clear;
  edtCNPJCPFDestinatario.Clear;
  edtCidadeDestinatario.Clear;
  edtUFDestinatario.Clear;
  edtCodMunicipioDestinatario.Clear;
  if not(DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_DESTINATARIO.AsInteger > 0) then
    Exit;
  vPessoa := UClassConhecimentoTranspPessoa.RetornarDadosTranspPessoa(DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_DESTINATARIO.AsInteger);
  try
    edtNomeDestinatario.Text := vPessoa.CtpNome;
    edtFantasiaDestinatario.Text := vPessoa.CtpFantasia;
    edtCNPJCPFDestinatario.Text  := vPessoa.CtpCnpjCpf;
    edtCidadeDestinatario.Text   := vPessoa.CtpCidadeNome;
    edtUFDestinatario.Text       := vPessoa.CtpUf;
    edtCodMunicipioDestinatario.Text := IntToStr(vPessoa.CtpCodMunicipio);
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vPessoa.CtpId = 0) then
      begin
        DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_DESTINATARIO.Clear;
        dbedtCTE_DESTINATARIO.SetFocus;
        raise Exception.Create('Destinatário informado não Existe');
      end;
    end;
  finally
    IdentificarTomador;
    FreeAndNil(vPessoa);
  end;
end;

procedure TFrmManConhecimentoTransp.CarregarDadosExpedidor;
var
  vPessoa: TConhecimentoTranspPessoa;
begin
  edtNomeExpedidor.Clear;
  edtFantasiaExpedidor.Clear;
  edtCNPJExpedidor.Clear;
  edtCidadeExpedidor.Clear;
  edtUFExpedidor.Clear;
  edtCodMunicipioExpedidor.Clear;
  if not(DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_EXPEDIDOR.AsInteger > 0) then
    Exit;
  vPessoa := UClassConhecimentoTranspPessoa.RetornarDadosTranspPessoa(DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_EXPEDIDOR.AsInteger);
  try
    edtNomeExpedidor.Text := vPessoa.CtpNome;
    edtFantasiaExpedidor.Text := vPessoa.CtpFantasia;
    edtCNPJExpedidor.Text  := vPessoa.CtpCnpjCpf;
    edtCidadeExpedidor.Text   := vPessoa.CtpCidadeNome;
    edtUFExpedidor.Text       := vPessoa.CtpUf;
    edtCodMunicipioExpedidor.Text := IntToStr(vPessoa.CtpCodMunicipio);
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vPessoa.CtpId = 0) then
      begin
        DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_EXPEDIDOR.Clear;
        dbedtCTE_DESTINATARIO.SetFocus;
        raise Exception.Create('Expedidor informado não Existe');
      end;
    end;
  finally
    IdentificarTomador;
    FreeAndNil(vPessoa);
  end;
end;

procedure TFrmManConhecimentoTransp.CarregarDadosNatOp;
begin
  if (dbedtCTE_NATUREZA_OPERACAO.Text = EmptyStr) then
    Exit;
  vNaturezaOperacao := UClassNaturezaOperacao.RetornarDadosNatOp(DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_NATUREZA_OPERACAO.AsInteger);
  edtDescricaoNatOp.Text := vNaturezaOperacao.NopDescricaoNF;
  if (Acao = 'I') then
  begin
    if (vNaturezaOperacao.NopId = 0) then
    begin
      DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_NATUREZA_OPERACAO.Clear;
      edtDescricaoNatOp.Clear;
      dbedtCTE_NATUREZA_OPERACAO.SetFocus;
      raise Exception.Create('Natureza de operação informada não Existe');
    end;
    if (vNaturezaOperacao.NopEmitirReceber = 'R') then
    begin
      DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_NATUREZA_OPERACAO.Clear;
      edtDescricaoNatOp.Clear;
      dbedtCTE_NATUREZA_OPERACAO.SetFocus;
      raise Exception.Create('Natureza de operação informada deve ser de EMISSÃO');
    end;
    if (vNaturezaOperacao.NopStatus = 'I') then
    begin
      DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_NATUREZA_OPERACAO.Clear;
      edtDescricaoNatOp.Clear;
      dbedtCTE_NATUREZA_OPERACAO.SetFocus;
      raise Exception.Create('Natureza de operação INATIVA não pode ser informada no Conhecimento de Transporte.');
    end;
    DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_MODELO.AsInteger := 57;
    DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_SERIE.AsInteger := 1;
    DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_CFOP.AsString := vNaturezaOperacao.NopCfop;
    DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_DESC_NAT_OP.AsString := vNaturezaOperacao.NopDescricaoNF;
    if (vNaturezaOperacao.NopMensagem <> EmptyStr) then
    begin
      DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_OBSERVACAO.Clear;
      DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_OBSERVACAO.AsString := vNaturezaOperacao.NopMensagem;
    end;
    AjustarControlesTela('NAT.OP');

    // Aplicar um commit não cíclico
    // Para Garantir gravação imediata da NATUREZA DE OPERAÇÃO no BD
    if (DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP.State in [dsEdit, dsInsert]) then
      DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP.Post;
    if (DMConhecimentoTransp.fdtrnsConhecimentoTransp.Active) then
      DMConhecimentoTransp.fdtrnsConhecimentoTransp.CommitRetaining;
    // 6 - Colocar o dataset em modo de edição
    DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP.Edit;
  end;
end;

procedure TFrmManConhecimentoTransp.CarregarDadosRecebedor;
var
  vPessoa: TConhecimentoTranspPessoa;
begin
  edtNomeRecebedor.Clear;
  edtFantasiaRecebedor.Clear;
  edtCNPJRecebedor.Clear;
  edtCidadeRecebedor.Clear;
  edtUFRecebedor.Clear;
  edtCodMunicipioRecebedor.Clear;
  if not(DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_RECEBEDOR.AsInteger > 0) then
    Exit;
  vPessoa := UClassConhecimentoTranspPessoa.RetornarDadosTranspPessoa(DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_RECEBEDOR.AsInteger);
  try
    edtNomeRecebedor.Text     := vPessoa.CtpNome;
    edtFantasiaRecebedor.Text := vPessoa.CtpFantasia;
    edtCNPJRecebedor.Text  := vPessoa.CtpCnpjCpf;
    edtCidadeRecebedor.Text   := vPessoa.CtpCidadeNome;
    edtUFRecebedor.Text       := vPessoa.CtpUf;
    edtCodMunicipioRecebedor.Text := IntToStr(vPessoa.CtpCodMunicipio);
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vPessoa.CtpId = 0) then
      begin
        DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_RECEBEDOR.Clear;
        dbedtCTE_TOMARDOR.SetFocus;
        raise Exception.Create('Recebedor informado não Existe');
      end;
    end;
  finally
    IdentificarTomador;
    FreeAndNil(vPessoa);
  end;
end;

procedure TFrmManConhecimentoTransp.CarregarDadosRemetente;
var
  vPessoa: TConhecimentoTranspPessoa;
begin
  edtNomeRemetente.Clear;
  edtFantasiaRemetente.Clear;
  edtCNPJCPFRemetente.Clear;
  edtCidadeRemetente.Clear;
  edtUFRemetente.Clear;
  edtCodMunicipioRemetente.Clear;
  if not(DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_REMETENTE.AsInteger > 0) then
    Exit;
  vPessoa := UClassConhecimentoTranspPessoa.RetornarDadosTranspPessoa(DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_REMETENTE.AsInteger);
  try
    edtNomeRemetente.Text     := vPessoa.CtpNome;
    edtFantasiaRemetente.Text := vPessoa.CtpFantasia;
    edtCNPJCPFRemetente.Text  := vPessoa.CtpCnpjCpf;
    edtCidadeRemetente.Text   := vPessoa.CtpCidadeNome;
    edtUFRemetente.Text       := vPessoa.CtpUf;
    edtCodMunicipioRemetente.Text := IntToStr(vPessoa.CtpCodMunicipio);
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vPessoa.CtpId = 0) then
      begin
        DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_REMETENTE.Clear;
        dbedtCTE_TOMARDOR.SetFocus;
        raise Exception.Create('Remetente informado não Existe');
      end;
    end;
  finally
    IdentificarTomador;
    FreeAndNil(vPessoa);
  end;
end;

procedure TFrmManConhecimentoTransp.CarregarDadosSeguradora;
var
  vSeguradora: TSeguradora;
begin
  if not(DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_SEGURADORA.AsInteger > 0) then
  begin
    if (Acao = 'I') or (Acao = 'A') then
    begin
      DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_SEG_NOME.Clear;
      DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_SEG_CNPJ.Clear;
      DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_SEG_APOLICE.Clear;
    end;
    Exit;
  end;
  vSeguradora := UClassSeguradora.RetornarDadosSeguradora(DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_SEGURADORA.AsInteger);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vSeguradora.SegId = 0) then
      begin
        DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_SEGURADORA.Clear;
        dbedtCTE_SEGURADORA.SetFocus;
        raise Exception.Create('Seguradora informado não Existe');
      end;
      if (vSeguradora.SegStatus = 'I') then
      begin
        DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_SEGURADORA.Clear;
        dbedtCTE_SEGURADORA.SetFocus;
        raise Exception.Create('Seguradora INATIVA não pode ser informado.');
      end;
      DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_SEG_NOME.AsString      := vSeguradora.SegNome;
      DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_SEG_CNPJ.AsString      := vSeguradora.SegCNPJ;
      DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_SEG_APOLICE.AsString   := vSeguradora.SegApolice;
      DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_SEG_AVERBACAO.AsString   := vSeguradora.SegAverbacao;
    end;
  finally
    FreeAndNil(vSeguradora);
  end;
end;

procedure TFrmManConhecimentoTransp.CarregarDadosveiculo;
var
  vVeiculo: TVeiculo;
begin
  edtNomeVeiculo.Clear;
  if (dbedtCTE_VEICULO.Text = EmptyStr) then
    Exit;
  vVeiculo := UClassVeiculo.RetornarDadosVeiculo(DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_VEICULO.AsInteger);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vVeiculo.VeiId = 0) then
      begin
        DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_VEICULO.Clear;
        dbedtCTE_VEICULO.SetFocus;
        raise Exception.Create('Veículo informado não Existe');
      end;
      if (vVeiculo.VeiStatus = 'I') then
      begin
        DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_VEICULO.Clear;
        dbedtCTE_VEICULO.SetFocus;
        raise Exception.Create('Transportador INATIVO não pode ser informado na Nota Fiscal.');
      end;
    end;
    edtNomeVEiculo.Text := vVeiculo.VeiDescricao;
  finally
    FreeAndNil(vVeiculo);
  end;
end;

procedure TFrmManConhecimentoTransp.dbcbbCTE_CIDADE_DESTExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCidadeDestino;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManConhecimentoTransp.dbcbbCTE_CIDADE_EMITExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCidadeEmitente;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManConhecimentoTransp.dbcbbCTE_CIDADE_ORIGExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCidadeOrigem;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

 procedure TFrmManConhecimentoTransp.dbedtCTE_CFOPButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassCFOP.RetornarQueryPesquisa(DMNaturezaOperacao.fdqryTB_NAT_OPNOP_TIPO.AsString), 600, 400);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'CFOP';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMNaturezaOperacao.fdqryTB_NAT_OPNOP_CFOP.AsString := DMCFOP.fdqryPESQUISA_CFOPCFOP_CODIGO.AsString;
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

procedure TFrmManConhecimentoTransp.dbedtCTE_CFOPExit(Sender: TObject);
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

procedure TFrmManConhecimentoTransp.dbedtCTE_DESTINATARIOButtonClick(
  Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, DMConhecimentoTranspPessoa.fdqryPESQUISA_CONHECIMENTO_TRANSP_PESSOA, 800, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Destinatários';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_DESTINATARIO.AsInteger := DMConhecimentoTranspPessoa.fdqryPESQUISA_CONHECIMENTO_TRANSP_PESSOACTP_ID.AsInteger;
        CarregarDadosDestinatario;
      end;
    finally
      FrmPesquisar.Release;
      DMConhecimentoTranspPessoa.fdqryPESQUISA_CONHECIMENTO_TRANSP_PESSOA.Close;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManConhecimentoTransp.dbedtCTE_DESTINATARIOExit(Sender: TObject);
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

procedure TFrmManConhecimentoTransp.dbedtCTE_EXPEDIDORButtonClick(
  Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, DMConhecimentoTranspPessoa.fdqryPESQUISA_CONHECIMENTO_TRANSP_PESSOA, 800, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Expedidores';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_EXPEDIDOR.AsInteger := DMConhecimentoTranspPessoa.fdqryPESQUISA_CONHECIMENTO_TRANSP_PESSOACTP_ID.AsInteger;
        CarregarDadosExpedidor;
      end;
    finally
      FrmPesquisar.Release;
      DMConhecimentoTranspPessoa.fdqryPESQUISA_CONHECIMENTO_TRANSP_PESSOA.Close;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManConhecimentoTransp.dbedtCTE_EXPEDIDORExit(Sender: TObject);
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

procedure TFrmManConhecimentoTransp.dbedtCTE_ICMS_BCExit(Sender: TObject);
begin
  inherited;
  try
    UClassConhecimentoTransp.CalcularImpostosCte;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManConhecimentoTransp.dbedtCTE_ICMS_BC_DESTExit(Sender: TObject);
begin
  inherited;
  try
    UClassConhecimentoTransp.CalcularImpostosCte;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManConhecimentoTransp.dbedtCTE_ICMS_CRED_ALIQExit(
  Sender: TObject);
begin
  inherited;
  try
    UClassConhecimentoTransp.CalcularImpostosCte;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManConhecimentoTransp.dbedtCTE_NATUREZA_OPERACAOButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassNaturezaOperacao.RetornarQueryPesquisa('E'), 800, 500);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Natureza Operação';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_NATUREZA_OPERACAO.AsInteger := DMNaturezaOperacao.fdqryPESQUISA_NAT_OPNOP_ID.AsInteger;
        CarregarDadosNatOp;
      end;
    finally
      FrmPesquisar.Release;
      UClassNaturezaOperacao.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManConhecimentoTransp.dbedtCTE_NATUREZA_OPERACAOExit(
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

procedure TFrmManConhecimentoTransp.dbedtCTE_NATUREZA_OPERACAOKeyDown(
  Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((Key = VK_RETURN) and (dbedtCTE_NATUREZA_OPERACAO.Text = EmptyStr)) then
    dbedtCTE_NATUREZA_OPERACAOButtonClick(self);
end;

procedure TFrmManConhecimentoTransp.dbedtCTE_NUMEROButtonClick(Sender: TObject);
begin
  inherited;
  try
    if (DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_MODELO.AsString = EmptyStr) then
    begin
      pgcManutencao.ActivePage := tsDadosPrincipais;
      dbcbbCTE_MODELO.SetFocus;
      raise Exception.Create('Antes de Carregar NÚMERO informe o MODELO.');
    end;
    if (DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_SERIE.AsString = EmptyStr) then
    begin
      pgcManutencao.ActivePage := tsDadosPrincipais;
      dbedtCTE_SERIE.SetFocus;
      raise Exception.Create('Antes de Carregar NÚMERO informe a SÉRIE.');
    end;
    DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_NUMERO.AsInteger := UClassConhecimentoTransp.RetornaProximoNumeroCTE(DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_MODELO.AsString,
                                                                                                                             DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_SERIE.AsInteger);
    // Aplicar um commit não cíclico
    // Para Garantir gravação imediata da NATUREZA DE OPERAÇÃO no BD
    if (DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP.State in [dsEdit, dsInsert]) then
      DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP.Post;
    if (DMConhecimentoTransp.fdtrnsConhecimentoTransp.Active) then
      DMConhecimentoTransp.fdtrnsConhecimentoTransp.CommitRetaining;
    // 6 - Colocar o dataset em modo de edição
    DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP.Edit;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManConhecimentoTransp.dbedtCTE_NUMEROKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key =  VK_RETURN) and (dbedtCTE_NUMERO.Text = EmptyStr) then
    dbedtCTE_NUMEROButtonClick(sender);
end;

procedure TFrmManConhecimentoTransp.dbedtCTE_RECEBEDORButtonClick(
  Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, DMConhecimentoTranspPessoa.fdqryPESQUISA_CONHECIMENTO_TRANSP_PESSOA, 800, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Recebedores';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_RECEBEDOR.AsInteger := DMConhecimentoTranspPessoa.fdqryPESQUISA_CONHECIMENTO_TRANSP_PESSOACTP_ID.AsInteger;
        CarregarDadosRecebedor;
      end;
    finally
      FrmPesquisar.Release;
      DMConhecimentoTranspPessoa.fdqryPESQUISA_CONHECIMENTO_TRANSP_PESSOA.Close;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManConhecimentoTransp.dbedtCTE_RECEBEDORExit(Sender: TObject);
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

procedure TFrmManConhecimentoTransp.dbedtCTE_REMETENTEButtonClick(
  Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, DMConhecimentoTranspPessoa.fdqryPESQUISA_CONHECIMENTO_TRANSP_PESSOA, 800, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Remetentes';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_REMETENTE.AsInteger := DMConhecimentoTranspPessoa.fdqryPESQUISA_CONHECIMENTO_TRANSP_PESSOACTP_ID.AsInteger;
        CarregarDadosRemetente;
      end;
    finally
      FrmPesquisar.Release;
      DMConhecimentoTranspPessoa.fdqryPESQUISA_CONHECIMENTO_TRANSP_PESSOA.Close;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManConhecimentoTransp.dbedtCTE_REMETENTEExit(Sender: TObject);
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

procedure TFrmManConhecimentoTransp.dbedtCTE_SEGURADORAButtonClick(
  Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, DMSeguradora.fdqryPESQUISA_SEGURADORA, 800, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Seguradoras';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_SEGURADORA.AsInteger := DMSeguradora.fdqryPESQUISA_SEGURADORASEG_ID.AsInteger;
        CarregarDadosSeguradora;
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

procedure TFrmManConhecimentoTransp.dbedtCTE_SEGURADORAExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosSeguradora;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManConhecimentoTransp.dbedtCTE_SEGURADORAKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((Key = VK_RETURN) and (dbedtCTE_SEGURADORA.Text = EmptyStr)) then
    dbedtCTE_SEGURADORAButtonClick(self);
end;

procedure TFrmManConhecimentoTransp.dbedtCTE_TOMARDORButtonClick(
  Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassCliente.RetornaQueryPesquisa, 800, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Clientes';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_TOMARDOR.AsInteger := DMCliente.fdqryPESQUISA_CLIENTECLI_ID.AsInteger;
        CarregarDadosCliente;
      end;
    finally
      FrmPesquisar.Release;
      UClassCliente.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCliente.fdqryPESQUISA_CLIENTE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManConhecimentoTransp.dbedtCTE_TOMARDORExit(Sender: TObject);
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

procedure TFrmManConhecimentoTransp.dbedtCTE_TOMARDORKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((Key = VK_RETURN) and (dbedtCTE_TOMARDOR.Text = EmptyStr)) then
    dbedtCTE_TOMARDORButtonClick(self);
end;

procedure TFrmManConhecimentoTransp.dbedtCTE_ICMS_ALIQExit(Sender: TObject);
begin
  inherited;
  try
    UClassConhecimentoTransp.CalcularImpostosCte;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManConhecimentoTransp.dbedtCTE_ICMS_CRED_VALORExit(
  Sender: TObject);
begin
  inherited;
  try
    UClassConhecimentoTransp.CalcularImpostosCte;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManConhecimentoTransp.dbedtCTE_ICMS_RED_ALIQExit(Sender: TObject);
begin
  inherited;
  try
    UClassConhecimentoTransp.CalcularImpostosCte;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManConhecimentoTransp.dbedtCTE_ICMS_VALORExit(Sender: TObject);
begin
  inherited;
  try
    UClassConhecimentoTransp.CalcularImpostosCte;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManConhecimentoTransp.dbrdgCTE_IND_TOMADORPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  if (DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP.Active) then
  begin
    IdentificarTomador;
    AjustarControlesTela('TOMADOR');
  end;
end;

procedure TFrmManConhecimentoTransp.edtValorServicoKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_RETURN) and (edtDescricaoServico.Text <> EmptyStr) and (edtValorServico.Value > 0) then
  begin
    btnIncluirDocumentos.Click;
  end;
end;

procedure TFrmManConhecimentoTransp.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassConhecimentoTransp.IniciarCadastro(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_ID.AsInteger;
    AjustarControlesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP), mtWarning, [mbOK], 0);
      end;
  end;
end;

procedure TFrmManConhecimentoTransp.IdentificarTomador;
var
  vCliente: TCliente;
  vCNPJCPF: String;
begin
  // Teste para verificar se existe o CTe, evitar erros ao cancelar inclusão;
  if not(DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_ID.AsInteger > 0) then
    exit;
  case (DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_IND_TOMADOR.AsInteger) of
    0 : vCNPJCPF := edtCNPJCPFRemetente.Text;
    1 : vCNPJCPF := edtCNPJExpedidor.Text;
    2 : vCNPJCPF := edtCNPJRecebedor.Text;
    3 : vCNPJCPF := edtCNPJCPFDestinatario.Text;
    4 : vCNPJCPF := EmptyStr;
  end;
  if vCNPJCPF = EmptyStr then
    exit;

  vCliente := UClassCliente.RetornarDadosCliente(0, vCNPJCPF);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vCliente.CliId = 0) then
      begin
        if (MessageDlg('Não existe o ' + dbrdgCTE_IND_TOMADOR.Properties.Items[dbrdgCTE_IND_TOMADOR.ItemIndex].Caption + ' cadastrado como Cliente. ' + sLineBreak + 'Deseja cadastrá-lo?', mtConfirmation, mbYesNo, 0) = mrYes) then
        begin
          IncluirTomador(vCNPJCPF);
          IdentificarTomador;
        end;
        exit;
      end;
      if (vCliente.CliStatus = 'I') then
      begin
        DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_TOMARDOR.Clear;
        edtNomeTomador.Clear;
        raise Exception.Create('Cliente INATIVO não pode ser informado como Tomador do Serviço.');
      end;
      DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_TOMARDOR.AsInteger := vCliente.CliId;
      CarregarDadosCliente;
    end;
  finally
    FreeAndNil(vCliente);
  end;
end;

procedure TFrmManConhecimentoTransp.dbedtCTE_VALOR_TOTALExit(Sender: TObject);
begin
  inherited;
  try
    UClassConhecimentoTransp.CalcularImpostosCte;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManConhecimentoTransp.dbedtCTE_VEICULOButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassVeiculo.RetornarQueryPesquisa, 800, 600);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Veículos';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_VEICULO.AsInteger := DMVeiculo.fdqryPESQUISA_VEICULOVEI_ID.AsInteger;
      CarregarDadosVeiculo;
      dbedtCTE_VEICULO.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassVeiculo.FecharQueryPesquisa;
  end;
end;

procedure TFrmManConhecimentoTransp.dbedtCTE_VEICULOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosVeiculo;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManConhecimentoTransp.pgcConhecimentoChange(Sender: TObject);
begin
  inherited;
  if (pgcConhecimento.ActivePage = tsImpostos) then
    AjustarControlesTela('CST');
end;

procedure TFrmManConhecimentoTransp.pgcManutencaoChange(Sender: TObject);
begin
  inherited;
  if (pgcManutencao.ActivePage.Name = 'tsCTE') then
  begin
    AjustarControlesTela('CTE');
    SetForegroundWindow(Handle);
  end;
end;

procedure TFrmManConhecimentoTransp.pgcCTeChange(Sender: TObject);
begin
  inherited;
  if (pgcCTe.ActivePage.Name = 'tsXML') and (DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_CTECTE_XML.AsString <> EmptyStr) then
  begin
    UClassCTE.LoadXML(DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_CTECTE_XML.AsString, wbXML);
  end;
end;

procedure TFrmManConhecimentoTransp.btnImprimirCancelamentoClick(
  Sender: TObject);
begin
  inherited;
  try
    if (DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_CTECTE_XML.AsString = EmptyStr) then
    begin
      raise Exception.Create('CT-e não possui XML de cancelamento vinculado');
    end;
    UClassCTe.ImprimiEvento(DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_CTECTE_XML.AsString, DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_CTECTE_XML_CANC.AsString);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManConhecimentoTransp.btnImprimirClick(Sender: TObject);
begin
  inherited;
  try
    UClassCTe.LimparComponenteCTe();
    UClassCTe.CarregarComponenteCTeComXML(DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_CTECTE_XML.AsString);
    UClassCTe.ImprimeDacte();
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_CTE), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmManConhecimentoTransp.btnIncluirClienteClick(Sender: TObject);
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

procedure TFrmManConhecimentoTransp.btnIncluirDocumentosClick(Sender: TObject);
begin
  inherited;
  try
    if (edtDescricaoServico.Text = EmptyStr) then
    begin
      edtDescricaoServico.SetFocus;
      raise Exception.Create('Campo obrgatório DESCRIÇÃO DO SERVIÇO deve ser informado.');
    end;
    if not(edtValorServico.Value > 0) then
    begin
      edtValorServico.SetFocus;
      raise Exception.Create('Campo obrgatório VALOR DO SERVIÇO deve ser informado.');
    end;

    UClassConhecimentoTransp.IncluirCTeServico(DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_ID.AsInteger,
                                               edtDescricaoServico.Text, edtValorServico.Value);

    DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP_SERV.Refresh;
    edtDescricaoServico.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManConhecimentoTransp.btnIncluirItemClick(Sender: TObject);
begin
  inherited;
  AbrirManutencaoDoc('I');
end;

procedure TFrmManConhecimentoTransp.btnIncluirMedidaClick(Sender: TObject);
var
  vUnidade: String;
begin
  inherited;
  try
    if (edtDescricaoMedida.Text = EmptyStr) then
    begin
      edtDescricaoMedida.SetFocus;
      raise Exception.Create('Campo obrgatório DESCRIÇÃO DA MEDIDA deve ser informado.');
    end;
    if not(edtQuantidadeMedida.Value > 0) then
    begin
      edtQuantidadeMedida.SetFocus;
      raise Exception.Create('Campo obrgatório QUANTIDADE deve ser informado.');
    end;
    case cbbUN.ItemIndex of
      0: vUnidade := '00';  // 00 - M3;
      1: vUnidade := '01';  // 01 - KG;
      2: vUnidade := '02';  // 02 - TON;
      3: vUnidade := '03';  // 03 - UNIDADE;
      4: vUnidade := '04';  // 04 - LITROS;
      5: vUnidade := '05';  // 05 - MMBTU
    end;

    UClassConhecimentoTransp.IncluirCTeQtdes(DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_ID.AsInteger,
                                             vUnidade,
                                             edtDescricaoMedida.Text,
                                             edtQuantidadeMedida.Value);

    DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP_QTDES.Refresh;
    edtDescricaoMedida.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManConhecimentoTransp.btnAlterarClienteClick(Sender: TObject);
var
  vAberturaCliente: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_TOMARDOR.AsInteger > 0))then
    Exit;
  vAberturaCliente.pInteger01 := DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_TOMARDOR.AsInteger;
  try
    FrmManCliente := TFrmManCliente.Create(Self, 'A', vAberturaCliente);
    FrmManCliente.ShowModal;
  finally
    FrmManCliente.Release;
  end;
  CarregarDadosCliente;
end;

procedure TFrmManConhecimentoTransp.btnAlterarDestinatarioClick(
  Sender: TObject);
begin
  inherited;
  AbrirManutencaoPessoa('A', DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_DESTINATARIO.AsInteger);
end;

procedure TFrmManConhecimentoTransp.btnAlterarExpedidorClick(Sender: TObject);
begin
  inherited;
  AbrirManutencaoPessoa('A', DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_EXPEDIDOR.AsInteger);
end;

procedure TFrmManConhecimentoTransp.btnAlterarItemClick(Sender: TObject);
begin
  inherited;
  AbrirManutencaoDoc('A');
end;

procedure TFrmManConhecimentoTransp.btnAlterarRecebedorClick(Sender: TObject);
begin
  inherited;
  AbrirManutencaoPessoa('A', DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_RECEBEDOR.AsInteger);
end;

procedure TFrmManConhecimentoTransp.btnAlterarRemetenteClick(Sender: TObject);
begin
  inherited;
  AbrirManutencaoPessoa('A', DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_REMETENTE.AsInteger);
end;

procedure TFrmManConhecimentoTransp.btnAlterarSeguradoraClick(Sender: TObject);
var
  vAberturaSeg: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_SEGURADORA.AsInteger > 0))then
    Exit;
  vAberturaSeg.pInteger01 := DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_SEGURADORA.AsInteger;
  try
    FrmManSeguradora := TFrmManSeguradora.Create(Self, 'A', vAberturaSeg);
    FrmManSeguradora.ShowModal;
  finally
    CarregarDadosSeguradora;
    FrmManSeguradora.Release;
    dbedtCTE_SEGURADORA.SetFocus;
  end;
end;

procedure TFrmManConhecimentoTransp.btnAlterarVeiculoClick(Sender: TObject);
var
  vAberturaVeiculo: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_VEICULO.AsInteger > 0))then
    Exit;
  vAberturaVeiculo.pInteger01 := DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSPCTE_VEICULO.AsInteger;
  try
    frmManVeiculo := TfrmManVeiculo.Create(Self, 'A', vAberturaVeiculo);
    frmManVeiculo.ShowModal;
  finally
    frmManVeiculo.Release;
    dbedtCTE_VEICULO.SetFocus;
  end;
  UClassConhecimentoTransp.AbrirQueryLookups;
end;

procedure TFrmManConhecimentoTransp.btnAssinarClick(Sender: TObject);
begin
  inherited;
  btnTransmitir.Click;
end;

procedure TFrmManConhecimentoTransp.btnAtualizaDadosClick(Sender: TObject);
begin
  inherited;
  try
    // Verificar se Conponente esta Configurado
    if not(vComponenteConfigurado) then
      vComponenteConfigurado := UClassCTe.ConfigurarComponenteCTE;

    //Tela de Aguarde
    if not Assigned(FrmLoadingNFe) then
      FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'Atualizando situação da CT-e', 'P')
    else
      FrmLoadingNFe.mmoResposta.Lines.Add('Atualizando situação da CT-e');

    try
      // Consultar Situação na SEFAZ NF-e
      UClassConhecimentoTransp.AtualizarDadosCTe();
      DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_CTE.Refresh;
      DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP.Refresh;
    finally
      FrmLoadingNFe.Close;
      FreeAndNil(FrmLoadingNFe);
      AjustarControlesTela('CTE');
    end;
    MessageDlg('CTe ATUALIZADA COM SUCESSO !!!', mtInformation, [mbOk], 0);
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

function TFrmManConhecimentoTransp.ValidarCampos(var mensagem: string;  pSituacao: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'NÚMERO', dbedtCTE_NUMERO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtCTE_NUMERO.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
