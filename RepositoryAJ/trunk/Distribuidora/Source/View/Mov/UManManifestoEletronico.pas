unit UManManifestoEletronico;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, Vcl.StdCtrls, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, cxTextEdit, cxDBEdit, JvExStdCtrls, JvCombobox,
  JvDBCombobox, cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, JvDBControls, Vcl.Mask, JvExMask, JvToolEdit, cxSpinEdit,
  cxTimeEdit, dxGDIPlusClasses, cxMemo, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, Data.DB, cxDBData, cxImageComboBox, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridCustomView,
  cxGrid, JvBaseEdits, cxCurrencyEdit, pcnConversao, dxBarBuiltInMenu, cxPC,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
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
  dxSkinXmas2008Blue, dxSkinscxPCPainter, UClassCliente, UDMCliente, UManCliente,
  ACBrXmlBase, ACBrSocket, ACBrCEP, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinWXI, dxUIAClasses, Vcl.Menus, dxDateRanges,
  dxScrollbarAnnotations, cxButtons;
//  dxDateRanges;

type
  TfrmManManifestoEletronico = class(TFrmManPadrao)
    tsMDFe: TTabSheet;
    tsAuditoria: TTabSheet;
    pnlNFe: TPanel;
    pnlNFeCabecalho: TPanel;
    pgcMDFe: TPageControl;
    tsEmissaoMDFe: TTabSheet;
    pnlEmissaoNFe: TPanel;
    lbl2: TLabel;
    lbl3: TLabel;
    lbl5: TLabel;
    lbl6: TLabel;
    lbl8: TLabel;
    lbl13: TLabel;
    lbl14: TLabel;
    pnlControlesEmissaoNFe: TPanel;
    btnGerar: TBitBtn;
    btnValidar: TBitBtn;
    btnAssinar: TBitBtn;
    btnTransmitir: TBitBtn;
    btnImprimir: TBitBtn;
    dbedtMEM_USUARIO: TcxDBTextEdit;
    dbedtMEM_COD_RETORNO: TcxDBTextEdit;
    dbedtMEM_MSG_RETORNO: TcxDBTextEdit;
    edtCaminhoXML: TcxTextEdit;
    edtNomeUsuario: TcxTextEdit;
    edtCaminhoNFe: TcxTextEdit;
    edtCaminhoPDF: TcxTextEdit;
    tsConsultarMDFe: TTabSheet;
    pnlConsultarNFe: TPanel;
    grpDadosConsulta: TGroupBox;
    mmoConsultaSituacaoSefaz: TcxMemo;
    pnlControlesConsultarNFe: TPanel;
    btnConsultarMDFe: TBitBtn;
    btnAtualizaDados: TBitBtn;
    tsCancelarMDFe: TTabSheet;
    pnlCancelarNFe: TPanel;
    lbl15: TLabel;
    lbl16: TLabel;
    lbl17: TLabel;
    lbl23: TLabel;
    lbl24: TLabel;
    grpMoticoCancelamento: TGroupBox;
    lblAvisoMotivo: TLabel;
    mmoMotivoCancelamento: TcxMemo;
    dbedtMEM_PROTOCOLO_CANC: TcxDBTextEdit;
    dbedtMEM_DATA_HORA_CANC: TcxDBTextEdit;
    dbedtMEM_USUARIO_CANCEL: TcxDBTextEdit;
    edtNomeUsuarioCancel: TcxTextEdit;
    pnlControlesCancelarNFe: TPanel;
    btnCancelarMDFe: TBitBtn;
    btnImprimirCancelamento: TBitBtn;
    edtCaminhoCanc: TcxTextEdit;
    pnlDadosNFe: TPanel;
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
    dbcbbMAN_STATUS1: TJvDBComboBox;
    dbedtMEM_CHAVE_ACESSO: TcxDBTextEdit;
    dbedtMAN_MODELO_MDFE: TcxDBTextEdit;
    dbedtMAN_SERIE_MDFE: TcxDBTextEdit;
    dbedtMAN_NUMERO_MDFE: TcxDBTextEdit;
    dbedtMEM_PROTOCOLO_AUT: TcxDBTextEdit;
    dbedtMEM_RECIBO: TcxDBTextEdit;
    btnConfNFe: TBitBtn;
    dbcbbMAN_AMBIENTE: TJvDBComboBox;
    dbcbbMAN_FORMA_EMISSAO: TJvDBComboBox;
    pnlAuditoria: TPanel;
    pnlLegenda: TPanel;
    grpLegenda: TGroupBox;
    img7: TImage;
    img1: TImage;
    img2: TImage;
    img3: TImage;
    lbl25: TLabel;
    lbl26: TLabel;
    lbl27: TLabel;
    lbl28: TLabel;
    cxgrd1: TcxGrid;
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
    cxgrdlvl1: TcxGridLevel;
    cxgrdlvlCadastroLevel2: TcxGridLevel;
    lblTipoEmissaoConf: TLabel;
    tsEncerrarMDFe: TTabSheet;
    pnl1: TPanel;
    pnlEncerramento: TPanel;
    btnEncerrar: TBitBtn;
    lbl49: TLabel;
    edtCaminhoXmlEnc: TcxTextEdit;
    dbedtMEM_PROTOCOLO_ENC: TcxDBTextEdit;
    lbl50: TLabel;
    dbedtMEM_DATA_HORA_ENC: TcxDBTextEdit;
    lbl51: TLabel;
    lbl52: TLabel;
    lbl53: TLabel;
    dbedtMEM_COD_RETORNO_ENC: TcxDBTextEdit;
    dbedtMEM_MSG_RETORNO_ENC: TcxDBTextEdit;
    btnImprimirEnc: TBitBtn;
    lbl56: TLabel;
    dbcbbMAN_CIDADE_ENCERRAMENTO: TJvDBComboBox;
    lbl57: TLabel;
    dbcbbMAN_UF_TERMINO_ENC: TJvDBComboBox;
    pgcDados: TPageControl;
    tsDados: TTabSheet;
    pnlDadosMDFe: TPanel;
    grpPercurso: TGroupBox;
    cxgrdPercurso: TcxGrid;
    cxgrdbtblvwItens: TcxGridDBTableView;
    cxgrdbclmnItensMEP_UF: TcxGridDBColumn;
    cxgrdlvl4: TcxGridLevel;
    Panel1: TPanel;
    Label1: TLabel;
    btnIncluirPercurso: TBitBtn;
    btnExcluirPercurso: TBitBtn;
    cbbUFPercurso: TJvComboBox;
    GroupBox1: TGroupBox;
    cxGrid1: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridDBTableView1MED_ORDEM: TcxGridDBColumn;
    cxGridDBTableView1MED_CIDADE_NOME: TcxGridDBColumn;
    cxGridDBTableView1MED_UF: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    pnlControleDescarregamento: TPanel;
    btnIncluirCidadeDesc: TBitBtn;
    btnAlterarCidadeDesc: TBitBtn;
    btnExcluirCidadeDesc: TBitBtn;
    GroupBox2: TGroupBox;
    cxGrid2: TcxGrid;
    cxGridDBTableView2: TcxGridDBTableView;
    cxGridDBTableView2MEC_ORDEM: TcxGridDBColumn;
    cxGridDBTableView2MEC_CIDADE_NOME: TcxGridDBColumn;
    cxGridDBTableView2MEC_UF: TcxGridDBColumn;
    cxGridLevel2: TcxGridLevel;
    pnlControleCarregamento: TPanel;
    btnIncluirCidadeCarregamento: TBitBtn;
    btnExcluirCidadeCarregamento: TBitBtn;
    tsModalRodo: TTabSheet;
    tsDocumentos: TTabSheet;
    pnlDocumentosMDFe: TPanel;
    cxgrdDocumentos: TcxGrid;
    cxgrdbtblvw2: TcxGridDBTableView;
    cxgrdbclmncxgrdbtblvw2MED_TIPO_DOC: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw2MED_CHAVE_ACESSO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw2MED_PESO_BRUTO: TcxGridDBColumn;
    cxgrdlvl2: TcxGridLevel;
    Panel2: TPanel;
    Label19: TLabel;
    dbedtMAN_RNTRC: TcxDBTextEdit;
    dbedtMAN_CIOT: TcxDBTextEdit;
    Label14: TLabel;
    pgcModalRodo: TcxPageControl;
    tsVeiculo: TcxTabSheet;
    pnlVeiculo: TPanel;
    tsCondutores: TcxTabSheet;
    GroupBox5: TGroupBox;
    Label3: TLabel;
    Label4: TLabel;
    Label8: TLabel;
    Label26: TLabel;
    Label27: TLabel;
    Label28: TLabel;
    Label29: TLabel;
    Label30: TLabel;
    Label31: TLabel;
    Label32: TLabel;
    btnIncluirVeiculo: TSpeedButton;
    btnAlterarVeiculo: TSpeedButton;
    Label33: TLabel;
    dbedtMAN_PLACA: TcxDBTextEdit;
    dbedtMAN_PLACA_UF: TcxDBTextEdit;
    dbedtMAN_RENAVAM: TcxDBTextEdit;
    dbcbbMAN_PROPRIETARIO: TJvDBComboBox;
    dbedtMAN_CAPACIDADE_KG: TJvDBCalcEdit;
    dbedtMAN_CAPACIDADE_M3: TJvDBCalcEdit;
    dbedtMAN_TARA: TJvDBCalcEdit;
    dbcbbMAN_TIPO_VEICULO: TJvDBComboBox;
    dbcbbMAN_TIPO_CARROCERIA: TJvDBComboBox;
    dbedtMAN_VEICULO: TJvDBComboEdit;
    edtVeiculoNome: TcxTextEdit;
    pnlCondutores: TPanel;
    cxGrid3: TcxGrid;
    cxGridDBTableView3: TcxGridDBTableView;
    cxGridLevel3: TcxGridLevel;
    tsReboque: TcxTabSheet;
    tsValePedagio: TcxTabSheet;
    pnlCabecalho: TPanel;
    grpCabecalho: TGroupBox;
    lbl11: TLabel;
    lbl12: TLabel;
    lbl18: TLabel;
    lbl19: TLabel;
    lbl20: TLabel;
    lbl22: TLabel;
    lbl7: TLabel;
    lbl9: TLabel;
    dbedtMAN_DT_EMISSAO: TJvDBDateEdit;
    dbcbbMAN_STATUS: TJvDBComboBox;
    dbcbbMAN_NUMERO: TJvDBComboEdit;
    dbedtMAN_SERIE: TcxDBTextEdit;
    dbedtMAN_ID: TcxDBTextEdit;
    dbcbbMAN_TIPO_EMITENTE: TJvDBComboBox;
    dbcbbMAN_MODALIDADE: TJvDBComboBox;
    dbedtMAN_MODELO: TcxDBTextEdit;
    grpSaida: TGroupBox;
    lbl4: TLabel;
    lbl10: TLabel;
    dbedtMAN_DATA_SAIDA: TJvDBDateEdit;
    dbedtMAN_HORA_SAIDA: TcxDBTimeEdit;
    grpProprietario: TGroupBox;
    Label34: TLabel;
    Label35: TLabel;
    Label36: TLabel;
    Label37: TLabel;
    Label38: TLabel;
    Label39: TLabel;
    dbmskMAN_PROP_CNPJ_CPF: TcxDBMaskEdit;
    dbedtMAN_PROP_IE: TcxDBTextEdit;
    dbedtMAN_PROP_RNTRC: TcxDBTextEdit;
    dbcbbMAN_PROP_TIPO: TJvDBComboBox;
    dbedtMAN_PROP_NOME: TcxDBTextEdit;
    Panel5: TPanel;
    GroupBox3: TGroupBox;
    Label2: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label15: TLabel;
    SpeedButton3: TSpeedButton;
    SpeedButton4: TSpeedButton;
    Label16: TLabel;
    cxDBTextEdit2: TcxDBTextEdit;
    cxDBTextEdit3: TcxDBTextEdit;
    cxDBTextEdit4: TcxDBTextEdit;
    JvDBComboBox1: TJvDBComboBox;
    JvDBCalcEdit4: TJvDBCalcEdit;
    JvDBCalcEdit5: TJvDBCalcEdit;
    JvDBCalcEdit6: TJvDBCalcEdit;
    JvDBComboBox2: TJvDBComboBox;
    JvDBComboBox8: TJvDBComboBox;
    JvDBComboEdit2: TJvDBComboEdit;
    cxTextEdit2: TcxTextEdit;
    GroupBox4: TGroupBox;
    Label17: TLabel;
    Label18: TLabel;
    Label20: TLabel;
    Label21: TLabel;
    Label22: TLabel;
    Label23: TLabel;
    cxDBMaskEdit1: TcxDBMaskEdit;
    cxDBTextEdit5: TcxDBTextEdit;
    cxDBTextEdit6: TcxDBTextEdit;
    JvDBComboBox9: TJvDBComboBox;
    JvDBComboBox10: TJvDBComboBox;
    cxDBTextEdit13: TcxDBTextEdit;
    cxGridDBTableView3MET_TRANSPORTADOR: TcxGridDBColumn;
    cxGridDBTableView3MET_NOME_TRANSP: TcxGridDBColumn;
    cxGridDBTableView3MET_CPF: TcxGridDBColumn;
    Panel4: TPanel;
    Label24: TLabel;
    btnIncluirTransportador: TSpeedButton;
    btnAlterarTransportador: TSpeedButton;
    Label25: TLabel;
    edtNomeTransportador: TcxTextEdit;
    btnIncluirCondutor: TBitBtn;
    btnExcluirCondutor: TBitBtn;
    Label40: TLabel;
    edtTransportador: TJvComboEdit;
    mskCPFTransportador: TcxMaskEdit;
    cxgrdbtblvw2MED_NUMERO: TcxGridDBColumn;
    cxgrdbtblvw2MED_VALOR: TcxGridDBColumn;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1DBTableView1MED_NUMERO: TcxGridDBColumn;
    cxGrid1DBTableView1MED_TIPO_DOC: TcxGridDBColumn;
    cxGrid1DBTableView1MED_CHAVE_ACESSO: TcxGridDBColumn;
    cxGrid1DBTableView1MED_PESO_BRUTO: TcxGridDBColumn;
    cxGrid1DBTableView1MED_VALOR: TcxGridDBColumn;
    cxgrdbtblvw2MED_CIDADE_NOME: TcxGridDBColumn;
    cxgrdbtblvw2MED_UF: TcxGridDBColumn;
    cxgrdbtblvw2MED_ORDEM: TcxGridDBColumn;
    pnlControlesItens: TPanel;
    Label71: TLabel;
    dbedtMAN_VALOR_CARGA: TJvDBCalcEdit;
    Label41: TLabel;
    dbedtMAN_PESO_BRUTO: TJvDBCalcEdit;
    Label42: TLabel;
    dbedtMAN_QTDE_CTE: TJvDBCalcEdit;
    Label43: TLabel;
    dbedtMAN_QTDE_NFE: TJvDBCalcEdit;
    Label44: TLabel;
    dbedtMAN_UF_INICIO: TcxDBTextEdit;
    dbedtMAN_UF_TERMINO: TcxDBTextEdit;
    Label45: TLabel;
    dbcbbMAN_PROP_UF: TJvDBComboBox;
    tsSeguradora: TTabSheet;
    pnlSeguradora: TPanel;
    tsContratantes: TcxTabSheet;
    pnlContratante: TPanel;
    cxgrdContratantes: TcxGrid;
    cxgrdbtblvwContratantes: TcxGridDBTableView;
    cxGridLevel5: TcxGridLevel;
    Panel6: TPanel;
    Label47: TLabel;
    btnIncluirCliente: TSpeedButton;
    btnAlterarCliente: TSpeedButton;
    Label48: TLabel;
    Label49: TLabel;
    edtNomeContratante: TcxTextEdit;
    btnIncluirContratantes: TBitBtn;
    btnExcluirContratantes: TBitBtn;
    edtClienteContratante: TJvComboEdit;
    mskContratanteCNPJCPF: TcxMaskEdit;
    cxgrdbtblvwContratantesMAC_SEQUENCIA: TcxGridDBColumn;
    cxgrdbtblvwContratantesMAC_CLIENTE: TcxGridDBColumn;
    cxgrdbtblvwContratantesMAC_CPF_CNPJ: TcxGridDBColumn;
    cxgrdbtblvwContratantesCLI_RSOCIAL_NOME: TcxGridDBColumn;
    pnlSeg: TPanel;
    Label122: TLabel;
    btnAlterarSeguradora: TSpeedButton;
    btnIncluirSeguradora: TSpeedButton;
    Label123: TLabel;
    Label98: TLabel;
    Label99: TLabel;
    Label115: TLabel;
    Label46: TLabel;
    dbedtCTE_SEGURADORA: TJvDBComboEdit;
    dbmskCTE_SEG_CNPJ: TcxDBMaskEdit;
    dbedtCTE_SEG_APOLICE: TcxDBTextEdit;
    dbcbbCTE_SEG_RESP: TJvDBComboBox;
    dbedtMAN_SEG_NOME: TcxDBTextEdit;
    dbmskMAN_SEG_RESP_CNPJ_CPF: TcxDBMaskEdit;
    tsObservacao: TTabSheet;
    Panel7: TPanel;
    dbmmoMAN_OBSERVACAO: TcxDBMemo;
    grpIncluirAverb: TGroupBox;
    pnlControlesAverb: TPanel;
    mmoAverbacoes: TcxMemo;
    GroupBox6: TGroupBox;
    cxgrdAverbacao: TcxGrid;
    cxgrdbtblvwAverbacao: TcxGridDBTableView;
    cxgrdbtblvwAverbacaoMAV_SEQUENCIAL: TcxGridDBColumn;
    cxgrdbtblvwAverbacaoMAV_AVERBACAO: TcxGridDBColumn;
    cxGridLevel4: TcxGridLevel;
    tsCargaLotacao: TcxTabSheet;
    pnlLotacao: TPanel;
    GroupBox7: TGroupBox;
    Label54: TLabel;
    Label55: TLabel;
    Label56: TLabel;
    dbmskMAN_CEP_CARREGA: TcxDBMaskEdit;
    dbedtMAN_LONG_CARREGA: TJvDBCalcEdit;
    dbedtMAN_LATITUDE_CARREGA: TJvDBCalcEdit;
    GroupBox8: TGroupBox;
    Label57: TLabel;
    Label58: TLabel;
    Label59: TLabel;
    dbmskMAN_CEP_DESCARREGA: TcxDBMaskEdit;
    dbedtMAN_LONG_DESCARREGA: TJvDBCalcEdit;
    dbedtMAN_LATITUDE_DESCARREGA: TJvDBCalcEdit;
    GroupBox9: TGroupBox;
    dbedtMAN_PROD_NCM: TcxDBTextEdit;
    dbcbbMAN_TIPO_CARGA: TJvDBComboBox;
    dbedtMAN_PROD_EAN: TcxDBTextEdit;
    dbedtMAN_PROD_PREDOMINANTE: TcxDBTextEdit;
    Label53: TLabel;
    Label52: TLabel;
    Label51: TLabel;
    Label83: TLabel;
    btnConsultarAberto: TBitBtn;
    btnImportar: TcxButton;
    btnExcluirAverb: TBitBtn;
    btnIncluirAverb: TBitBtn;
    procedure btnStatusClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure dbcbbMAN_NUMEROButtonClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnExcluirPercursoClick(Sender: TObject);
    procedure dbcbbMAN_NUMEROKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure pgcManutencaoChange(Sender: TObject);
    procedure btnExcluirDocumentosClick(Sender: TObject);
    procedure btnGerarClick(Sender: TObject);
    procedure btnValidarClick(Sender: TObject);
    procedure btnAssinarClick(Sender: TObject);
    procedure btnTransmitirClick(Sender: TObject);
    procedure btnImprimirClick(Sender: TObject);
    procedure btnEncerrarClick(Sender: TObject);
    procedure pgcMDFeChange(Sender: TObject);
    procedure dbcbbMAN_UF_TERMINOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnConsultarMDFeClick(Sender: TObject);
    procedure btnAtualizaDadosClick(Sender: TObject);
    procedure btnCancelarMDFeClick(Sender: TObject);
    procedure btnImprimirEncClick(Sender: TObject);
    procedure btnImprimirCancelamentoClick(Sender: TObject);
    procedure dbcbbMAN_CIDADE_DESCARGAEnter(Sender: TObject);
    procedure btnIncluirCidadeCarregamentoClick(Sender: TObject);
    procedure btnIncluirCidadeDescClick(Sender: TObject);
    procedure btnAlterarCidadeDescClick(Sender: TObject);
    procedure btnExcluirCidadeDescClick(Sender: TObject);
    procedure cxGridDBTableView2MEC_ORDEMPropertiesChange(Sender: TObject);
    procedure cxGridDBTableView2MEC_ORDEMPropertiesEditValueChanged(
      Sender: TObject);
    procedure cxGridDBTableView1MED_ORDEMPropertiesChange(Sender: TObject);
    procedure cxGridDBTableView1MED_ORDEMPropertiesEditValueChanged(
      Sender: TObject);
    procedure btnExcluirCidadeCarregamentoClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnIncluirPercursoClick(Sender: TObject);
    procedure btnIncluirCondutorClick(Sender: TObject);
    procedure dbedtMAN_VEICULOExit(Sender: TObject);
    procedure dbedtMAN_VEICULOButtonClick(Sender: TObject);
    procedure dbcbbMAN_PROPRIETARIOChange(Sender: TObject);
    procedure dbmskMAN_PROP_CNPJ_CPFExit(Sender: TObject);
    procedure dbmskMAN_PROP_CNPJ_CPFEnter(Sender: TObject);
    procedure edtTransportadorButtonClick(Sender: TObject);
    procedure edtTransportadorExit(Sender: TObject);
    procedure btnExcluirCondutorClick(Sender: TObject);
    procedure btnConfNFeClick(Sender: TObject);
    procedure btnImportarClick(Sender: TObject);
    procedure pgcDadosChange(Sender: TObject);
    procedure btnIncluirVeiculoClick(Sender: TObject);
    procedure btnAlterarVeiculoClick(Sender: TObject);
    procedure btnIncluirTransportadorClick(Sender: TObject);
    procedure btnAlterarTransportadorClick(Sender: TObject);
    procedure dbedtCTE_SEGURADORAButtonClick(Sender: TObject);
    procedure dbedtCTE_SEGURADORAExit(Sender: TObject);
    procedure btnIncluirSeguradoraClick(Sender: TObject);
    procedure btnAlterarSeguradoraClick(Sender: TObject);
    procedure btnIncluirAverbClick(Sender: TObject);
    procedure btnExcluirAverbClick(Sender: TObject);
    procedure dbmskMAN_SEG_RESP_CNPJ_CPFExit(Sender: TObject);
    procedure dbmskMAN_SEG_RESP_CNPJ_CPFEnter(Sender: TObject);
    procedure btnExcluirContratantesClick(Sender: TObject);
    procedure btnIncluirContratantesClick(Sender: TObject);
    procedure edtClienteContratanteButtonClick(Sender: TObject);
    procedure edtClienteContratanteExit(Sender: TObject);
    procedure mskContratanteCNPJCPFEnter(Sender: TObject);
    procedure mskContratanteCNPJCPFExit(Sender: TObject);
    procedure btnIncluirClienteClick(Sender: TObject);
    procedure btnAlterarClienteClick(Sender: TObject);
    procedure btnConsultarAbertoClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirDescarregamento(pAcao: string);
    procedure AjustarControlesTela(pSituacao: String);
    procedure CarregarDadosVeiculo();
    procedure CarregarDadosTransportador();
    procedure CarregarDadosCliente();
    procedure CarregarCaminhosMDFe();
    procedure CarregarDadosSeguradora();
    function PreencherUF(pCodigo: integer): string;
    function ValidarCampos(var mensagem: string; pSituacao: string): Boolean;
    procedure AbrirManutencaoSeguradora(pAcao: String; pId: Integer);
  public
    { Public declarations }
  end;

var
  frmManManifestoEletronico: TfrmManManifestoEletronico;
  vMDFePreenchido, vComponenteConfigurado, vStatusVerificado, vPodeFoco: Boolean;
  vOrdemVelha, vOrdemNova, vSeqAlterada, vOrdemVelhaDesc, vOrdemNovaDesc, vSeqAlteradaDesc: Integer;

implementation

{$R *.dfm}

uses UDMManifestoEletronico, UClassManifestoEletronico, UClassGlobal,
  UClassCidade, UDMEmpresa, UntPesquisar, UDMCidade, UDMAuditoria,
  UClassAuditoria, UClassUsuario, ULoadingNFe, UClassVeiculo,
  UClassTransportador, UDMTransportador, UDMVeiculo,
  UManManifestoEletronicoDescarga, UManEmpresa, UManManifestoEletronicoImpDoc,
  UManVeiculo, UManTransportador, UDMSeguradora, UClassSeguradora, UManSeguradora;

procedure TfrmManManifestoEletronico.AbrirDescarregamento(pAcao: string);
var
  vAberturaItem: TParametro;
begin
  if (DMManifestoEletronico.fdqryLISTA_MANIFESTO_DESCARGA.RecordCount = 0) and (pAcao <> 'I') then
    Exit;
  try
    vAberturaItem.pInteger01 := DMManifestoEletronico.fdqryTB_MANIFESTOMAN_ID.AsInteger;
    vAberturaItem.pInteger02 := DMManifestoEletronico.fdqryLISTA_MANIFESTO_DESCARGAMED_SEQUENCIA.AsInteger;
    FrmManManifestoEletronicoDescarga := TFrmManManifestoEletronicoDescarga.Create(Self, pAcao, vAberturaItem);
    FrmManManifestoEletronicoDescarga.ShowModal;
  finally
    FrmManManifestoEletronicoDescarga.Release;
  end;
  DMManifestoEletronico.fdqryLISTA_MANIFESTO_DESCARGA.Refresh;
  DMManifestoEletronico.fdqryLISTA_MANIFESTO_DOC.Refresh;
end;

procedure TfrmManManifestoEletronico.AbrirManutencaoSeguradora(pAcao: String;
  pId: Integer);
var
  vAberturaSeguradora: TParametro;
begin
  inherited;
  vAberturaSeguradora.pInteger01 := pId;
  try
    frmManSeguradora := TfrmManSeguradora.Create(Self, pAcao, vAberturaSeguradora);
    frmManSeguradora.ShowModal;
  finally
    frmManSeguradora.Release;
  end;
end;

procedure TfrmManManifestoEletronico.AjustarControlesTela(pSituacao: String);
begin
  pnlDados.Enabled := True;
  if (TGlobal.GetInstance.EmpnGeralFormaEmissaoMDFe = 3) then
    grpStatus.Caption := 'Status de Serviço SEFAZ - SCAN'
  else
    grpStatus.Caption := 'Status de Serviço SEFAZ - ' + TGlobal.GetInstance.EmpnWsUf;
  lblTipoEmissaoConf.Visible := TGlobal.GetInstance.EmpnGeralFormaEmissaoMDFe <> 1;
  case TGlobal.GetInstance.EmpnGeralFormaEmissaoMDFe of
    1 : lblTipoEmissaoConf.Caption := 'Tipo Emissão Configurada: NORMAL';
    2 : lblTipoEmissaoConf.Caption := 'Tipo Emissão Configurada: CONTIGÊNCIA';
    3 : lblTipoEmissaoConf.Caption := 'Tipo Emissão Configurada: SCAN';
    4 : lblTipoEmissaoConf.Caption := 'Tipo Emissão Configurada: DPEC';
    5 : lblTipoEmissaoConf.Caption := 'Tipo Emissão Configurada: FS_DA';
    6 : lblTipoEmissaoConf.Caption := 'Tipo Emissão Configurada: SVC-AN';
  end;
  if (pSituacao = 'SHOW') then
  begin
    btnImportar.Visible := ((Acao = 'I') or (Acao = 'A'));
    vMDFePreenchido := False;
    vComponenteConfigurado := False;
    vStatusVerificado := False;
    pgcManutencao.ActivePage := tsDadosPrincipais;
    pgcDados.ActivePage := tsDados;
    pgcModalRodo.ActivePage := tsVeiculo;

    btnIncluirCidadeCarregamento.Visible := ((Acao = 'I') or (Acao = 'A'));
    btnExcluirCidadeCarregamento.Visible := ((Acao = 'I') or (Acao = 'A'));
    btnIncluirCidadeDesc.Visible         := ((Acao = 'I') or (Acao = 'A'));
    btnAlterarCidadeDesc.Visible         := ((Acao = 'I') or (Acao = 'A'));
    btnExcluirCidadeDesc.Visible         := ((Acao = 'I') or (Acao = 'A'));
    pnlControleCarregamento.Visible      := ((Acao = 'I') or (Acao = 'A'));
    pnlControleDescarregamento.Visible   := ((Acao = 'I') or (Acao = 'A'));

    pnlSeguradora.Enabled := ((Acao = 'I') or (Acao = 'A'));
    btnIncluirAverb.Enabled := ((Acao = 'I') or (Acao = 'A'));
    btnExcluirAverb.Enabled := ((Acao = 'I') or (Acao = 'A'));
    grpIncluirAverb.Visible := ((Acao = 'I') or (Acao = 'A'));
    dbedtMAN_MODELO.Enabled := False;
    dbedtMAN_SERIE.Enabled  := False;

    grpSaida.Enabled := (Acao = 'A') or (Acao = 'I');

    pnlDadosMDFe.Enabled := ((Acao = 'I') or (Acao = 'A'));

    dbmmoMAN_OBSERVACAO.Properties.ReadOnly := not((Acao = 'I') or (Acao = 'A'));

    tsMDFe.TabVisible := (Acao <> 'I') and (Acao <> 'A');
    grpProprietario.Visible := DMManifestoEletronico.fdqryTB_MANIFESTOMAN_PROPRIETARIO.AsString = 'T';
    if (Acao = 'I') then
      dbcbbMAN_TIPO_EMITENTE.SetFocus
    else
    if (Acao = 'A') then
      dbedtMAN_DATA_SAIDA.SetFocus
    else
    if (Acao = 'MDFE') then
    begin
      AjustarControlesTela('MDFE');
      tsMDFe.TabVisible := True;
      pgcManutencao.ActivePageIndex := tsMDFe.PageIndex;
      pgcMDFe.ActivePageIndex := tsEmissaoMDFe.PageIndex;
    end;
  end
  else
  if (pSituacao = 'MDFE') then
  begin
    CarregarDadosTransportador;
    CarregarDadosVeiculo;
    CarregarDadosSeguradora;
    btnCancelar.Visible := False;
    btnConfirmar.Visible := False;
    btnFechar.Visible := True;
    pnlDadosPrincipais.Enabled := False;
    pnlDadosMDFe.Enabled := False;
    pnlDocumentosMDFe.Enabled := False;
    Self.Caption := 'Manifesto Eletrônico de Documentos - Comandos MDF-e';
    try
      if ((Acao = 'MDFE') and not(vComponenteConfigurado)) then
        vComponenteConfigurado := UClassManifestoEletronico.ConfigurarComponenteMDFe;

      if ((Acao = 'MDFE') and not(vStatusVerificado)) then
        btnStatusClick(self);
    except
      on E : Exception do
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message +#13+'Controles não serão habilitados.', nil), mtInformation, [mbOK], 0);
      end;
    end;

    // Ativat Inativar Controles MDF-e
    dbcbbMAN_FORMA_EMISSAO.Enabled := ((Acao = 'MDFE') and
                                      (DMManifestoEletronico.fdqryTB_MANIFESTOMAN_STATUS.AsString <> 'P') and
                                      (DMManifestoEletronico.fdqryTB_MANIFESTOMAN_STATUS.AsString <> 'T') and
                                      (DMManifestoEletronico.fdqryTB_MANIFESTOMAN_STATUS.AsString <> 'E'));

    pnlControlesEmissaoNFe.Enabled := (Acao = 'MDFE') and (vComponenteConfigurado);
    pnlControlesConsultarNFe.Enabled :=  (Acao = 'MDFE') and (vComponenteConfigurado);
    pnlControlesCancelarNFe.Enabled := (Acao = 'MDFE') and (vComponenteConfigurado);

    // Emissão NF-e
    btnGerar.Enabled       := (Acao = 'MDFE') and (DMManifestoEletronico.fdqryTB_MANIFESTOMAN_STATUS.AsString = 'D') and (vComponenteConfigurado);
    btnValidar.Enabled     := (Acao = 'MDFE') and (DMManifestoEletronico.fdqryTB_MANIFESTOMAN_STATUS.AsString = 'G') and (vComponenteConfigurado);
    btnAssinar.Enabled     := (Acao = 'MDFE') and (DMManifestoEletronico.fdqryTB_MANIFESTOMAN_STATUS.AsString = 'V') and (vComponenteConfigurado);
    btnTransmitir.Enabled  := (Acao = 'MDFE') and ((DMManifestoEletronico.fdqryTB_MANIFESTOMAN_STATUS.AsString = 'A') or (DMManifestoEletronico.fdqryTB_MANIFESTOMAN_STATUS.AsString = 'P')) and (vComponenteConfigurado);
    btnEncerrar.Enabled    := (Acao = 'MDFE') and ((DMManifestoEletronico.fdqryTB_MANIFESTOMAN_STATUS.AsString = 'T') or (DMManifestoEletronico.fdqryTB_MANIFESTOMAN_STATUS.AsString = 'E')) and (vComponenteConfigurado);

    // Painel de Consulta
    btnAtualizaDados.Enabled := False;
    // Painel de Cancelamento de NF-e
    btnCancelarMDFe.Enabled := ((DMManifestoEletronico.fdqryTB_MANIFESTOMAN_STATUS.AsString = 'T') or (DMManifestoEletronico.fdqryTB_MANIFESTOMAN_STATUS.AsString = 'E')) and (vComponenteConfigurado);
    mmoMotivoCancelamento.Properties.ReadOnly := not (btnCancelarMDFe.Enabled);
    btnImprimirCancelamento.Enabled := (DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_CAMINHO_XML_CANC.AsString <> EmptyStr);

    CarregarCaminhosMDFe;
  end
  else
  if (pSituacao = 'MODALROD') then
  begin
    // Temporario
    tsReboque.TabVisible := False;
    tsReboque.Visible := False;
    tsValePedagio.TabVisible := False;
    tsValePedagio.Visible := False;
    dbedtMAN_RNTRC.Enabled := ((Acao = 'I') or (Acao = 'A'));
    dbedtMAN_CIOT.Enabled := ((Acao = 'I') or (Acao = 'A'));
    // .......................
    CarregarDadosTransportador;
    CarregarDadosVeiculo;
    CarregarDadosSeguradora;

    pnlVeiculo.Enabled := ((Acao = 'I') or (Acao = 'A'));
    pnlCondutores.Enabled := ((Acao = 'I') or (Acao = 'A'));
    pnlContratante.Enabled := ((Acao = 'I') or (Acao = 'A'));


    if (Length(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_PROP_CNPJ_CPF.AsString) = 11) then
      dbmskMAN_PROP_CNPJ_CPF.Properties.EditMask := '000\.000\.000\-00;0;_'
    else
      dbmskMAN_PROP_CNPJ_CPF.Properties.EditMask := '00\.000\.000\\0000-00;0;_';
  end;
  UClassManifestoEletronico.CalcularValorManifesto(Acao);
end;

procedure TfrmManManifestoEletronico.btnAlterarCidadeDescClick(Sender: TObject);
begin
  inherited;
  AbrirDescarregamento('A');
end;

procedure TfrmManManifestoEletronico.btnAlterarClienteClick(Sender: TObject);
var
  vAberturaCliente: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (StrToIntDef(edtClienteContratante.Text, 0) > 0))then
    Exit;
  vAberturaCliente.pInteger01 := StrToIntDef(edtClienteContratante.Text, 0);
  try
    FrmManCliente := TFrmManCliente.Create(Self, 'A', vAberturaCliente);
    FrmManCliente.ShowModal;
  finally
    FrmManCliente.Release;
    edtClienteContratante.SetFocus;
  end;
end;

procedure TfrmManManifestoEletronico.btnAlterarSeguradoraClick(Sender: TObject);
begin
  inherited;
  AbrirManutencaoSeguradora('A', DMManifestoEletronico.fdqryTB_MANIFESTOMAN_SEGURADORA.AsInteger);
end;

procedure TfrmManManifestoEletronico.btnAlterarTransportadorClick(
  Sender: TObject);
var
  vAberturaCliente: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (StrToIntDef(edtTransportador.Text, 0) > 0))then
    Exit;
  vAberturaCliente.pInteger01 := StrToIntDef(edtTransportador.Text, 0);
  try
    frmManTransportador := TfrmManTransportador.Create(Self, 'A', vAberturaCliente);
    frmManTransportador.ShowModal;
  finally
    frmManTransportador.Release;
    edtTransportador.SetFocus;
  end;
end;

procedure TfrmManManifestoEletronico.btnAlterarVeiculoClick(Sender: TObject);
var
  vAberturaVeiculo: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMManifestoEletronico.fdqryTB_MANIFESTOMAN_VEICULO.AsInteger > 0))then
    Exit;
  vAberturaVeiculo.pInteger01 := DMManifestoEletronico.fdqryTB_MANIFESTOMAN_VEICULO.AsInteger;
  try
    frmManVeiculo := TfrmManVeiculo.Create(Self, 'A', vAberturaVeiculo);
    frmManVeiculo.ShowModal;
  finally
    frmManVeiculo.Release;
    dbedtMAN_VEICULO.SetFocus;
  end;
end;

procedure TfrmManManifestoEletronico.btnAssinarClick(Sender: TObject);
begin
  inherited;
  try
    // Verificar se Conponente esta Configurado
    if not(vComponenteConfigurado) then
      vComponenteConfigurado := UClassManifestoEletronico.ConfigurarComponenteMDFe;

    // Verificar se Nota Foi Preenchida
    if not(vMDFePreenchido) then
    begin
      btnGerarClick(Sender);
      Exit;
    end;

    //Tela de Aguarde
    if not Assigned(FrmLoadingNFe) then
      FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'Assinando MDF-e', 'A')
    else
      FrmLoadingNFe.mmoResposta.Lines.Add('Assinando MDF-e');

    try
      // Validando MDF-e
      UClassManifestoEletronico.AssinarManifesto();
    finally
      AjustarControlesTela('MDFe');
    end;
    btnValidarClick(Sender);
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
      FrmLoadingNFe.Close;
      FreeAndNil(FrmLoadingNFe);
    end;
  end;
end;

procedure TfrmManManifestoEletronico.btnAtualizaDadosClick(Sender: TObject);
begin
  inherited;
  try
    // Verificar se Conponente esta Configurado
    if not(vComponenteConfigurado) then
      vComponenteConfigurado := UClassManifestoEletronico.ConfigurarComponenteMDFe;

    //Tela de Aguarde
    if not Assigned(FrmLoadingNFe) then
      FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'Atualizando situação da MDF-e', 'V')
    else
      FrmLoadingNFe.mmoResposta.Lines.Add('Atualizando situação MDF-e');

    try
      // Consultar Situação na SEFAZ MDF-e
      UClassManifestoEletronico.AtualizarDadosMDFe(TGlobal.GetInstance.EmpnCaminhoLOGMDFe + DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_CAMINHO_XML.AsString);
    finally
      FrmLoadingNFe.Close;
      FreeAndNil(FrmLoadingNFe);
      AjustarControlesTela('MDFe');
    end;
    MessageDlg('MANIFESTO ATUALIZADO COM SUCESSO !!!', mtInformation, [mbOk], 0);
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TfrmManManifestoEletronico.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') and (MessageDlg('Deseja cancelar Inclusão do Manifesto Eletrônico?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassManifestoEletronico.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMManifestoEletronico.fdqryTB_MANIFESTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManManifestoEletronico.btnCancelarMDFeClick(Sender: TObject);
begin
  inherited;
  try
    try
      // Verificar se Conponente esta Configurado
      if not(vComponenteConfigurado) then
        vComponenteConfigurado := UClassManifestoEletronico.ConfigurarComponenteMDFe;
      // Validar Motivo do cancelamento
      if (mmoMotivoCancelamento.Text = EmptyStr)
       or (Length(mmoMotivoCancelamento.Text) < 15)
      then
      begin
        mmoMotivoCancelamento.SetFocus;
        raise Exception.Create('É necessário informar o motivo do cancelamento com mínimo de 15 e máximo de 255 caracteres');
      end;

      //Tela de Aguarde
      if not Assigned(FrmLoadingNFe) then
        FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'Cancelando MDF-e', 'C')
      else
        FrmLoadingNFe.mmoResposta.Lines.Add('Cancelando MDF-e');

      try
        // Cancelar MDF-E passando XML e Motivo do Cancelamento
        UClassManifestoEletronico.CancelarMDFe(TGlobal.GetInstance.EmpnCaminhoLOGMDFe + DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_CAMINHO_XML.AsString, mmoMotivoCancelamento.Text);
      finally
        FrmLoadingNFe.Close;
        FreeAndNil(FrmLoadingNFe);
      end;
      MessageDlg('MDF-e CANCELADA COM SUCESSO !!!', mtInformation, [mbOk], 0);
    except
      on E: Exception do
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMManifestoEletronico.fdqryTB_MANIFESTO_MDF), mtWarning, [mbOk], 0);
      end;
    end;
  finally
    DMManifestoEletronico.ACBrMDFe.EventoMDFe.Evento.Clear;
    DMManifestoEletronico.ACBrMDFe.Manifestos.Clear;
    AjustarControlesTela('MDFe');
  end;
end;

procedure TfrmManManifestoEletronico.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem, 'GRAVAR')))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Manifesto Eletrônico?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    if ((Acao = 'I')and (MessageDlg('Tem certeza que deseja gravar o Manifesto Eletrônico?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassManifestoEletronico.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMManifestoEletronico.fdqryTB_MANIFESTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManManifestoEletronico.btnConfNFeClick(Sender: TObject);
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
  AjustarControlesTela('MDFE');
end;

procedure TfrmManManifestoEletronico.btnConsultarAbertoClick(Sender: TObject);
begin
  inherited;
  try
    // Verificar se Conponente esta Configurado
    if not(vComponenteConfigurado) then
      vComponenteConfigurado := UClassManifestoEletronico.ConfigurarComponenteMDFe;

    mmoConsultaSituacaoSefaz.Clear;
    try
      DMManifestoEletronico.ACBrMDFe.WebServices.ConsultaMDFeNaoEnc(TGlobal.GetInstance.EmpCnpj);
    finally
      mmoConsultaSituacaoSefaz.Lines.Text := DMManifestoEletronico.ACBrMDFe.WebServices.ConsMDFeNaoEnc.RetWS;
      mmoConsultaSituacaoSefaz.Lines.Text := DMManifestoEletronico.ACBrMDFe.WebServices.ConsMDFeNaoEnc.RetornoWS;
    end;

    //LoadXML(ACBrMDFe1.WebServices.ConsMDFeNaoEnc.RetWS, WBResposta);
  finally

  end;
end;

procedure TfrmManManifestoEletronico.btnConsultarMDFeClick(Sender: TObject);
var
 ok: Boolean;
 wsAmbinete, wsChaveAcesso, wsProtocolo, wsMotivo :String;
 wsStat :Integer;
 wsDataRecebimento, wsDataCancelamento: TDateTime;
begin
  inherited;
  try
    // Verificar se Conponente esta Configurado
    if not(vComponenteConfigurado) then
      vComponenteConfigurado := UClassManifestoEletronico.ConfigurarComponenteMDFe;

    if (DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_CAMINHO_XML.AsString = EmptyStr) then
      raise Exception.Create('MDF-e não possui XML para Consulta');

    //Tela de Aguarde
    if not Assigned(FrmLoadingNFe) then
      FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'Consultando situação da MDF-e', 'P')
    else
      FrmLoadingNFe.mmoResposta.Lines.Add('Consultando situação da MDF-e');

    try
      mmoConsultaSituacaoSefaz.Clear;
      // Consultar Situação na SEFAZ MDF-e
      UClassManifestoEletronico.ConsultarSituacaoXMLSefaz(TGlobal.GetInstance.EmpnCaminhoLOGMDFe + DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_CAMINHO_XML.AsString);
      // Preencher variaveis com retorno da consulta
//      wsAmbinete := TGlobal.GetInstance.iif(DMManifestoEletronico.ACBrMDFe.WebServices.Consulta.TpAmb = StrToTpAmb(ok,'1'),'1 - PRODUÇÃO', '2 - HOMOLOGAÇÃO');
      wsAmbinete := TGlobal.GetInstance.iif(DMManifestoEletronico.ACBrMDFe.WebServices.Consulta.TpAmb = taProducao,'1 - PRODUÇÃO', '2 - HOMOLOGAÇÃO');
      wsChaveAcesso := DMManifestoEletronico.ACBrMDFe.WebServices.Consulta.MDFeChave;
      wsProtocolo := DMManifestoEletronico.ACBrMDFe.WebServices.Consulta.Protocolo;
      wsMotivo := DMManifestoEletronico.ACBrMDFe.WebServices.Consulta.XMotivo;
      wsStat := DMManifestoEletronico.ACBrMDFe.WebServices.Consulta.cStat;
      wsDataRecebimento := DMManifestoEletronico.ACBrMDFe.WebServices.Consulta.DhRecbto;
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
    if ((wsStat = 100) or (wsStat = 101)) and (DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_COD_RETORNO.AsInteger <> wsStat) then
    begin
      btnAtualizaDados.Enabled := True;
      MessageDlg('Status do Manifeto na máquina local diferente do Status do Manifesto na SEFAZ.' + sLineBreak+
                  'Para atualizar os dados do Manifesto na máquina local, clique no Botão Atualizar Status', mtInformation, [mbOk], 0);
    end;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TfrmManManifestoEletronico.btnEncerrarClick(Sender: TObject);
begin
  inherited;
  try
    try
      // Verificar se Conponente esta Configurado
      if not(vComponenteConfigurado) then
        vComponenteConfigurado := UClassManifestoEletronico.ConfigurarComponenteMDFe;
      if (DMManifestoEletronico.fdqryTB_MANIFESTOMAN_CIDADE_ENCERRAMENTO.AsString = EmptyStr) then
      begin
        dbcbbMAN_CIDADE_ENCERRAMENTO.SetFocus;
        raise Exception.Create('É necessário informar a Cidade de Descaregamento.');
      end;

      //Tela de Aguarde
      if not Assigned(FrmLoadingNFe) then
        FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'Encerrando MDF-e', 'R')
      else
        FrmLoadingNFe.mmoResposta.Lines.Add('Encerrando MDF-e');

      try
        // Encerrar MDF-E passando XML e Motivo do Cancelamento
        UClassManifestoEletronico.EncerrarManifesto();
      finally
        FrmLoadingNFe.Close;
        FreeAndNil(FrmLoadingNFe);
      end;
      MessageDlg('MDF-e ENCERRADA COM SUCESSO !!!', mtInformation, [mbOk], 0);
    except
      on E: Exception do
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMManifestoEletronico.fdqryTB_MANIFESTO_MDF), mtWarning, [mbOk], 0);
      end;
    end;
  finally
    DMManifestoEletronico.ACBrMDFe.EventoMDFe.Evento.Clear;
    DMManifestoEletronico.ACBrMDFe.Manifestos.Clear;
    AjustarControlesTela('MDFe');
  end;
  // Imprimindo CCE
    UClassManifestoEletronico.ImprimiEvento(TGlobal.GetInstance.EmpnCaminhoLOGMDFe + DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_CAMINHO_XML.AsString,
                                            TGlobal.GetInstance.EmpnCaminhoENCMDFe + DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_CAMINHO_XML_ENC.AsString);
end;

procedure TfrmManManifestoEletronico.btnExcluirAverbClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'E')and (MessageDlg('Deseja excluir Averbação?', mtConfirmation, mbYesNo, 0) = mrNo)) then
      Exit;
    UClassManifestoEletronico.ExcluirAverbacao(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_ID.AsInteger, DMManifestoEletronico.fdqryLISTA_MANIFESTO_ELET_AVERBMAV_SEQUENCIAL.AsInteger);
    DMManifestoEletronico.fdqryLISTA_MANIFESTO_ELET_AVERB.Refresh;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMManifestoEletronico.fdqryTB_MANIFESTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManManifestoEletronico.btnExcluirCidadeCarregamentoClick(
  Sender: TObject);
begin
  inherited;
  try
    if not(MessageDlg('Deseja excluir a Cidade de Carregamento?', mtConfirmation, mbYesNo, 0) = mrYes) then
      Exit;
    UClassManifestoEletronico.ExcluirCidadeCarregamento(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_ID.AsInteger, DMManifestoEletronico.fdqryLISTA_MANIFESTO_CARREGAMENTOMEC_SEQUENCIA.AsInteger);
    DMManifestoEletronico.fdqryLISTA_MANIFESTO_CARREGAMENTO.Refresh;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManManifestoEletronico.btnExcluirCidadeDescClick(Sender: TObject);
begin
  inherited;
  try
    if not (MessageDlg('Deseja excluir a Cidade de Descarregamento?', mtConfirmation, mbYesNo, 0) = mrYes) then
      Exit;
    UClassManifestoEletronico.ExcluirCidadeDescarregamento(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_ID.AsInteger, DMManifestoEletronico.fdqryLISTA_MANIFESTO_CARREGAMENTOMEC_SEQUENCIA.AsInteger);
    DMManifestoEletronico.fdqryLISTA_MANIFESTO_DESCARGA.Refresh;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManManifestoEletronico.btnExcluirCondutorClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'E')and (MessageDlg('Deseja excluir Transportador?', mtConfirmation, mbYesNo, 0) = mrNo)) then
      Exit;
    UClassManifestoEletronico.ExcluirTransportadores(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_ID.AsInteger, DMManifestoEletronico.fdqryLISTA_MANIFESTO_TRANSPORTADORMET_SEQUENCIA.AsInteger);
    DMManifestoEletronico.fdqryLISTA_MANIFESTO_TRANSPORTADOR.Refresh;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMManifestoEletronico.fdqryTB_MANIFESTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManManifestoEletronico.btnExcluirContratantesClick(
  Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'E')and (MessageDlg('Deseja excluir Contratante?', mtConfirmation, mbYesNo, 0) = mrNo)) then
      Exit;
    UClassManifestoEletronico.ExcluirContratantes(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_ID.AsInteger, DMManifestoEletronico.fdqryLISTA_MANIFESTO_ELET_CONTRATANTESMAC_SEQUENCIA.AsInteger);
    DMManifestoEletronico.fdqryLISTA_MANIFESTO_ELET_CONTRATANTES.Refresh;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMManifestoEletronico.fdqryTB_MANIFESTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManManifestoEletronico.btnExcluirDocumentosClick(Sender: TObject);
begin
  inherited;
//  try
//    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Documento Relacionado?', mtConfirmation, mbYesNo, 0) = mrNo)) then
//      Exit;
//    UClassManifestoEletronico.ExcluirDocumentos(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_ID.AsInteger, DMManifestoEletronico.fdqryLISTA_DOCUMENTOSMED_CHAVE_ACESSO.AsString);
//    DMManifestoEletronico.fdqryLISTA_DOCUMENTOS.Refresh;
//    UClassManifestoEletronico.CalcularValorManifesto(Acao);
//    MessageDlg('Documento Relacionado excluído com Sucesso!', mtInformation, [mbOk], 0);
//  except
//    on E : Exception do
//    begin
//      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMManifestoEletronico.fdqryTB_MANIFESTO), mtWarning, [mbOK], 0);
//    end;
//  end;
end;

procedure TfrmManManifestoEletronico.btnExcluirPercursoClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'E')and (MessageDlg('Deseja excluir a UF do Percurso?', mtConfirmation, mbYesNo, 0) = mrNo)) then
      Exit;
    UClassManifestoEletronico.ExcluirPercurso(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_ID.AsInteger, DMManifestoEletronico.fdqryLISTA_PERCURSOMEP_UF.AsString);
    DMManifestoEletronico.fdqryLISTA_PERCURSO.Refresh;
    MessageDlg('UF do Percurso excluída com Sucesso!', mtInformation, [mbOk], 0);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMManifestoEletronico.fdqryTB_MANIFESTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManManifestoEletronico.btnGerarClick(Sender: TObject);
begin
  inherited;
  try
    // Se Tipo de Emissão
    if (DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_FORMA_EMISSAO.AsInteger <> TGlobal.GetInstance.EmpnGeralFormaEmissaoMDFe) then
    begin
      raise Exception.Create('TIPO DE EMISSÃO do Manifesto é diferente da informada nas configurações da Empresa.' +sLineBreak+
                             'Para Gerar MDF-e altere o TIPO DE EMISSÃO no Manifesto ou nas configurações da Empresa');
    end;




    // Verificar se Conponente esta Configurado
    if not(vComponenteConfigurado) then
      vComponenteConfigurado := UClassManifestoEletronico.ConfigurarComponenteMDFe;

    //Tela de Aguarde
    if not Assigned(FrmLoadingNFe) then
      FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'Gerando MDF-e', 'G')
    else
      FrmLoadingNFe.mmoResposta.Lines.Add('Gerando MDF-e');

    try
      // Preencher NF-e
      vMDFePreenchido := UClassManifestoEletronico.PreencherDadosMDFe();
      Sleep(2000);
      // Gerar NF-e
      UClassManifestoEletronico.GerarManifesto();
    finally
      AjustarControlesTela('MDFe');
    end;
    btnAssinarClick(Sender);
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
      FrmLoadingNFe.Close;
      FreeAndNil(FrmLoadingNFe);
    end;
  end;
end;

procedure TfrmManManifestoEletronico.btnImportarClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TFrmManManifestoEletronicoImpDoc, FrmManManifestoEletronicoImpDoc);
  try
    FrmManManifestoEletronicoImpDoc.ShowModal;
  finally
    FreeAndNil(FrmManManifestoEletronicoImpDoc);
  end;
  DMManifestoEletronico.fdqryLISTA_MANIFESTO_CARREGAMENTO.Refresh;
  DMManifestoEletronico.fdqryLISTA_MANIFESTO_DESCARGA.Refresh;
  DMManifestoEletronico.fdqryLISTA_MANIFESTO_ELET_CONTRATANTES.Refresh;
  DMManifestoEletronico.fdqryLISTA_MANIFESTO_ELET_AVERB.Refresh;
  DMManifestoEletronico.fdqryLISTA_MANIFESTO_DOC.Refresh;
  AjustarControlesTela('MODALRODO');
end;

procedure TfrmManManifestoEletronico.btnImprimirCancelamentoClick(
  Sender: TObject);
begin
  inherited;
  try
    if (DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_CAMINHO_XML_CANC.AsString = EmptyStr) then
    begin
      raise Exception.Create('MDF-e não possui XML de cancelamento vinculado');
    end;
    UClassManifestoEletronico.ImprimiEvento(TGlobal.GetInstance.EmpnCaminhoLOGMDFe + DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_CAMINHO_XML.AsString,
                                            TGlobal.GetInstance.EmpnCaminhoCancMDFe + DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_CAMINHO_XML_CANC.AsString);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManManifestoEletronico.btnImprimirClick(Sender: TObject);
var
  vCaminhoXml: string;
begin
  inherited;
  try
    if (DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_CAMINHO_XML.AsString = EmptyStr) then
    begin
      raise Exception.Create('MDF-e não possui XML para Impressão');
    end;
    vCaminhoXml := (Trim(TGlobal.GetInstance.EmpnCaminhoLOGMDFe + DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_CAMINHO_XML.AsString));

//    vCaminhoXml := (Trim(TGlobal.GetInstance.EmpnCaminhoMDFe + DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_CAMINHO_XML_AUT.AsString));

    UClassManifestoEletronico.ImprimeDanfeManifesto(vCaminhoXml);
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMManifestoEletronico.fdqryTB_MANIFESTO_MDF), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TfrmManManifestoEletronico.btnImprimirEncClick(Sender: TObject);
begin
  inherited;
  try
    if (DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_CAMINHO_XML_ENC.AsString = EmptyStr) then
    begin
      raise Exception.Create('MDF-e não possui XML de cancelamento vinculado');
    end;
    UClassManifestoEletronico.ImprimiEvento(TGlobal.GetInstance.EmpnCaminhoLOGMDFe + DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_CAMINHO_XML.AsString,
                                            TGlobal.GetInstance.EmpnCaminhoENCMDFe + DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_CAMINHO_XML_ENC.AsString);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManManifestoEletronico.btnIncluirPercursoClick(Sender: TObject);
begin
  inherited;
  try
    if (cbbUFPercurso.Text = EmptyStr) then
      exit;
    if (UClassManifestoEletronico.VerificaSeExistePercurso(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_ID.AsInteger, cbbUFPercurso.Text)) then
      raise Exception.Create('UF já informado no percurso');

    UClassManifestoEletronico.IncluirPercurso(cbbUFPercurso.Text);
    DMManifestoEletronico.fdqryLISTA_PERCURSO.Refresh;
    cbbUFPercurso.Text := EmptyStr;
    if (vPodeFoco) then
      cbbUFPercurso.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManManifestoEletronico.btnIncluirSeguradoraClick(Sender: TObject);
begin
  inherited;
  AbrirManutencaoSeguradora('I', 0);
end;

procedure TfrmManManifestoEletronico.btnIncluirTransportadorClick(
  Sender: TObject);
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
    edtTransportador.SetFocus;
  end;
end;

procedure TfrmManManifestoEletronico.btnIncluirVeiculoClick(Sender: TObject);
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
    dbedtMAN_VEICULO.SetFocus;
  end;
end;

procedure TfrmManManifestoEletronico.btnIncluirAverbClick(Sender: TObject);
var
  I: Integer;
begin
  inherited;
  try
    if (mmoAverbacoes.Text = EmptyStr) then
      raise Exception.Create('Averbação não informada - VERIFIQUE');

    try
      for I := 0 to mmoAverbacoes.Lines.Count - 1 do
      begin
        if (Trim(mmoAverbacoes.Lines[I]) <> EmptyStr) then
          UClassManifestoEletronico.IncluirManifestoAverbacao(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_ID.AsInteger,
                                                        Trim(mmoAverbacoes.Lines[I]));
      end;
    finally
      DMManifestoEletronico.fdqryLISTA_MANIFESTO_ELET_AVERB.Refresh;
    end;

    mmoAverbacoes.Clear;
    mmoAverbacoes.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManManifestoEletronico.btnIncluirCidadeCarregamentoClick(
  Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, DMCidade.fdqryPESQUISA_CIDADE, 800, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Cidades';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        // Incluir Cidade Carregamento
        UClassManifestoEletronico.IncluirCidadeCarregamento(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_ID.AsInteger,
                                                            UClassManifestoEletronico.PegaUltimaOrdemCarregamento(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_ID.AsInteger),
                                                            DMCidade.fdqryPESQUISA_CIDADECID_ID.AsInteger,
                                                            DMCidade.fdqryPESQUISA_CIDADECID_CODIGO_MUNICIPIO.AsString,
                                                            DMCidade.fdqryPESQUISA_CIDADECID_NOME.AsString,
                                                            DMCidade.fdqryPESQUISA_CIDADEEST_SIGLA.AsString);

        DMManifestoEletronico.fdqryTB_MANIFESTOMAN_UF_INICIO.AsString := DMCidade.fdqryPESQUISA_CIDADEEST_SIGLA.AsString;

        DMManifestoEletronico.fdqryLISTA_MANIFESTO_CARREGAMENTO.Refresh;
      end;
    finally
      FrmPesquisar.Release;
      DMCidade.fdqryPESQUISA_CIDADE.Close;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManManifestoEletronico.btnIncluirCidadeDescClick(Sender: TObject);
begin
  inherited;
  AbrirDescarregamento('I');
end;

procedure TfrmManManifestoEletronico.btnIncluirClienteClick(Sender: TObject);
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
    edtClienteContratante.SetFocus;
  end;
end;
procedure TfrmManManifestoEletronico.btnIncluirCondutorClick(Sender: TObject);
begin
  inherited;
  try
//    if (UClassManifestoEletronico.VerificaSeExistePercurso(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_ID.AsInteger, cbbUFPercurso.Text)) then
//      raise Exception.Create('UF já informado no percurso');
    if StrToIntDef(edtTransportador.Text, 0) = 0 then
      raise Exception.Create('Transportador não informado - VERIFIQUE');


    UClassManifestoEletronico.IncluirManifestoTransportador(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_ID.AsInteger,
                                                            StrToIntDef(edtTransportador.Text, 0),
                                                            edtNomeTransportador.Text, TGlobal.GetInstance.RemoveMascara(mskCPFTransportador.Text));
    DMManifestoEletronico.fdqryLISTA_MANIFESTO_TRANSPORTADOR.Refresh;
    edtTransportador.Clear;
    edtNomeTransportador.Clear;
    mskCPFTransportador.Clear;
    edtTransportador.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManManifestoEletronico.btnIncluirContratantesClick(
  Sender: TObject);
begin
  inherited;
  try
    if (mskContratanteCNPJCPF.Text = EmptyStr) then
      raise Exception.Create('CNPJ/CPF do contratante não informado - VERIFIQUE');

    if (UClassManifestoEletronico.VerificaSeExisteContratante(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_ID.AsInteger,
                                                              TGLobal.GetInstance.RemoveMascara(mskContratanteCNPJCPF.Text))) then
      raise Exception.Create('CNPJ/CPF do contratante já informado - VERIFIQUE');


    UClassManifestoEletronico.IncluirManifestoContratantes(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_ID.AsInteger,
                                                           StrToIntDef(edtClienteContratante.Text, 0),
                                                           TGLobal.GetInstance.RemoveMascara(mskContratanteCNPJCPF.Text));
    DMManifestoEletronico.fdqryLISTA_MANIFESTO_ELET_CONTRATANTES.Refresh;
    edtClienteContratante.Clear;
    edtNomeContratante.Clear;
    mskContratanteCNPJCPF.Clear;
    edtClienteContratante.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManManifestoEletronico.btnStatusClick(Sender: TObject);
begin
  inherited;
  try
    // Verificar se Conponente esta Configurado
    if not(vComponenteConfigurado) then
      vComponenteConfigurado := UClassManifestoEletronico.ConfigurarComponenteMDFe;
    FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'VERIFICANDO DISPONIBILIDADE SEFAZ', '');
    try
      imgVerde.Visible := UClassManifestoEletronico.VerificarStatus;
      imgVermelho.Visible := not(imgVerde.Visible);
      lblStatus.Caption := UpperCase(DMManifestoEletronico.ACBrMDFe.WebServices.StatusServico.xMotivo);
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

procedure TfrmManManifestoEletronico.btnTransmitirClick(Sender: TObject);
begin
  inherited;
  try
    // Verificar se Conponente esta Configurado
    if not(vComponenteConfigurado) then
      vComponenteConfigurado := UClassManifestoEletronico.ConfigurarComponenteMDFe;
    // Se Tipo de Emissão
    if (DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_FORMA_EMISSAO.AsInteger <> TGlobal.GetInstance.EmpnGeralFormaEmissaoMDFe) then
    begin
      raise Exception.Create('TIPO DE EMISSÃO do Manifesto é diferente da informada nas configurações da Empresa.' +sLineBreak+
                             'Para Transmitir MDF-e altere o TIPO DE EMISSÃO no Manifesto ou nas configurações da Empresa');
    end;
    // Verificar se Status Diferente de PENDENTE DE RETORNO e se Manifesto Foi Preenchido
    if (DMManifestoEletronico.fdqryLISTA_MANIFESTOMAN_STATUS.AsString <> 'P') and (not(vMDFePreenchido)) then
    begin
      btnGerarClick(Sender);
      if (DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_FORMA_EMISSAO.AsInteger in [1, 3, 6]) then
        Exit;
    end;

    //Tela de Aguarde
    if not Assigned(FrmLoadingNFe) then
      FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'Transmitindo MDF-e', 'A')
    else
      FrmLoadingNFe.mmoResposta.Lines.Add('Transmitindo MDF-e');

    try
      // Transmitindo MDF-e
      UClassManifestoEletronico.TransmitirManifesto();
    finally
      FrmLoadingNFe.Close;
      FreeAndNil(FrmLoadingNFe);
      AjustarControlesTela('MDFe');
    end;
    //btnEnviarEmailClick(Sender);
    // Imprimindo MDF-e
    UClassManifestoEletronico.ImprimeDanfeManifesto(Trim(TGlobal.GetInstance.EmpnCaminhoLOGMDFe + DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_CAMINHO_XML.AsString));
   // SetForegroundWindow(Handle);
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TfrmManManifestoEletronico.btnValidarClick(Sender: TObject);
begin
  inherited;
  try
    // Verificar se Conponente esta Configurado
    if not(vComponenteConfigurado) then
      vComponenteConfigurado := UClassManifestoEletronico.ConfigurarComponenteMDFe;
    // Verificar se Nota Foi Preenchida
    if not(vMDFePreenchido) then
    begin
      btnGerarClick(Sender);
      Exit;
    end;

    //Tela de Aguarde
    if not Assigned(FrmLoadingNFe) then
      FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'Validando MDF-e', 'V')
    else
      FrmLoadingNFe.mmoResposta.Lines.Add('Validando MDF-e');

    try
      // Validando NF-e
      UClassManifestoEletronico.ValidarManifesto();
    finally
      AjustarControlesTela('MDFe');
    end;

    // Manda Transmitir apenas se for Emissão NORMAL ou SCAN ou SVAN
    if (DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_FORMA_EMISSAO.AsInteger in [1, 3, 6]) then
      btnTransmitirClick(Sender)
    else // Contigência(FS) ou FS-DA ou DPEC
    begin
      FrmLoadingNFe := TFrmLoadingNFe.Create(Self, TGlobal.GetInstance.iif(TGlobal.GetInstance.EmpnGeralFormaEmissaoMDFe = 4, 'TRANSMITINDO DPEC', 'SALVANDO ARQUIVOS DE CONTIGÊNCIA'), 'P');
      try
        // Salvand Arquivo em Contifgência MDF-e
        UClassManifestoEletronico.SalvarArquivosContigencia();
      finally
        FrmLoadingNFe.Close;
        FreeAndNil(FrmLoadingNFe);
        AjustarControlesTela('MDFe');
      end;
      // Imprimindo MDF-e
      UClassManifestoEletronico.ImprimeDanfeManifesto(Trim(TGlobal.GetInstance.EmpnCaminhoLOGMDFe + DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_CAMINHO_XML.AsString));
    end;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
      FrmLoadingNFe.Close;
      FreeAndNil(FrmLoadingNFe);
    end;
  end;
end;

procedure TfrmManManifestoEletronico.CarregarDadosVeiculo;
var
  vVeiculo : TVeiculo;
begin
  edtVeiculoNome.Clear;
  if not(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_VEICULO.AsInteger > 0) then
    Exit;
  vVeiculo := UClassVeiculo.RetornarDadosVeiculo(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_VEICULO.AsInteger);
  try
    edtVeiculoNome.Text       := vVeiculo.VeiDescricao;
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vVeiculo.VeiId = 0) then
      begin
        DMManifestoEletronico.fdqryTB_MANIFESTOMAN_VEICULO.Clear;
        edtVeiculoNome.Clear;
        dbedtMAN_VEICULO.SetFocus;
        raise Exception.Create('Veículo informada não existe.');
      end;
      if (vVeiculo.VeiStatus = 'I') then
      begin
        DMManifestoEletronico.fdqryTB_MANIFESTOMAN_VEICULO.Clear;
        edtVeiculoNome.Clear;
        dbedtMAN_VEICULO.SetFocus;
        raise Exception.Create('Veículo INATIVO não pode ser informado.');
      end;
      DMManifestoEletronico.fdqryTB_MANIFESTOMAN_PLACA.AsString            := vVeiculo.VeiPlaca;
      DMManifestoEletronico.fdqryTB_MANIFESTOMAN_PLACA_UF.AsString         := vVeiculo.VeiPlacaUf;
      DMManifestoEletronico.fdqryTB_MANIFESTOMAN_RENAVAM.AsString          := vVeiculo.VeiRenavam;
      DMManifestoEletronico.fdqryTB_MANIFESTOMAN_TARA.AsInteger            := vVeiculo.VeiTara;
      DMManifestoEletronico.fdqryTB_MANIFESTOMAN_CAPACIDADE_KG.AsCurrency  := vVeiculo.VeiPesoCarga;
      DMManifestoEletronico.fdqryTB_MANIFESTOMAN_CAPACIDADE_M3.AsCurrency  := vVeiculo.VeiMetragemCubica;
      DMManifestoEletronico.fdqryTB_MANIFESTOMAN_TIPO_VEICULO.AsInteger    := vVeiculo.VeiTipoVeiculo;
      DMManifestoEletronico.fdqryTB_MANIFESTOMAN_TIPO_CARROCERIA.AsInteger := vVeiculo.VeiTipoCarroceria;
      DMManifestoEletronico.fdqryTB_MANIFESTOMAN_PROPRIETARIO.AsString     := vVeiculo.VeiTipo;
    end;
    grpProprietario.Visible := DMManifestoEletronico.fdqryTB_MANIFESTOMAN_PROPRIETARIO.AsString = 'T';
  finally
    FreeAndNil(vVeiculo);
  end;
end;

procedure TfrmManManifestoEletronico.cxGridDBTableView1MED_ORDEMPropertiesChange(
  Sender: TObject);
begin
  inherited;
  vOrdemVelhaDesc := DMManifestoEletronico.fdqryLISTA_MANIFESTO_DESCARGAMED_ORDEM.AsInteger;
end;

procedure TfrmManManifestoEletronico.cxGridDBTableView1MED_ORDEMPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  DMManifestoEletronico.fdqryLISTA_MANIFESTO_DESCARGA.Post;
  vSeqAlteradaDesc := DMManifestoEletronico.fdqryLISTA_MANIFESTO_DESCARGAMED_SEQUENCIA.AsInteger;
  vOrdemNovaDesc := DMManifestoEletronico.fdqryLISTA_MANIFESTO_DESCARGAMED_ORDEM.AsInteger;
  UClassManifestoEletronico.ReordenarCidadesDesCarregamento(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_ID.AsInteger, vSeqAlteradaDesc, vOrdemVelhaDesc, vOrdemNovaDesc);
  DMManifestoEletronico.fdqryLISTA_MANIFESTO_DESCARGA.Refresh;
end;

procedure TfrmManManifestoEletronico.cxGridDBTableView2MEC_ORDEMPropertiesChange(
  Sender: TObject);
begin
  inherited;
  vOrdemVelha := DMManifestoEletronico.fdqryLISTA_MANIFESTO_CARREGAMENTOMEC_ORDEM.AsInteger;
end;

procedure TfrmManManifestoEletronico.cxGridDBTableView2MEC_ORDEMPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  DMManifestoEletronico.fdqryLISTA_MANIFESTO_CARREGAMENTO.Post;
  vSeqAlterada := DMManifestoEletronico.fdqryLISTA_MANIFESTO_CARREGAMENTOMEC_SEQUENCIA.AsInteger;
  vOrdemNova := DMManifestoEletronico.fdqryLISTA_MANIFESTO_CARREGAMENTOMEC_ORDEM.AsInteger;
  UClassManifestoEletronico.ReordenarCidadesCarregamento(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_ID.AsInteger, vSeqAlterada, vOrdemVelha, vOrdemNova);
  DMManifestoEletronico.fdqryLISTA_MANIFESTO_CARREGAMENTO.Refresh;
end;

procedure TfrmManManifestoEletronico.CarregarCaminhosMDFe;
var
  vXML: string;
begin
  // MDFe
  vXML := TGlobal.GetInstance.EmpnCaminhoLOGMDFe;
  if (DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_CAMINHO_XML.AsString <> EmptyStr) then
    edtCaminhoXML.Text := TGlobal.GetInstance.EmpnCaminhoLOGMDFe + DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_CAMINHO_XML.AsString;

  if (DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_CAMINHO_XML_AUT.AsString <> EmptyStr) then
    edtCaminhoNFe.Text := TGlobal.GetInstance.EmpnCaminhoMDFe + DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_CAMINHO_XML_AUT.AsString;
  if (DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_CAMINHO_PDF.AsString <> EmptyStr) then
    edtCaminhoPDF.Text := TGlobal.GetInstance.EmpnCaminhoPDFMDFe + DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_CAMINHO_PDF.AsString;
  if (DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_USUARIO.AsInteger > 0) then
    edtNomeUsuario.Text := UClassUsuario.RetornarDadosUsuario(DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_USUARIO.AsInteger).UsuNome;
  // CANCELAMENTO
  if (DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_MOTIVO_CANCELAMENTO.AsString <> EmptyStr) then
    mmoMotivoCancelamento.Text := DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_MOTIVO_CANCELAMENTO.AsString;
  if (DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_USUARIO_CANCEL.AsInteger > 0) then
    edtNomeUsuarioCancel.Text := UClassUsuario.RetornarDadosUsuario(DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_USUARIO_CANCEL.AsInteger).UsuNome;
  if (DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_CAMINHO_XML_CANC.AsString <> EmptyStr) then
    edtCaminhoCanc.Text := TGlobal.GetInstance.EmpnCaminhoCancMDFe + DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_CAMINHO_XML_CANC.AsString;
  // ENCERRAMENTO
  if (DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_CAMINHO_XML_ENC.AsString <> EmptyStr) then
    edtCaminhoXmlEnc.Text := TGlobal.GetInstance.EmpnCaminhoENCMDFe + DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_CAMINHO_XML_ENC.AsString;
end;

procedure TfrmManManifestoEletronico.CarregarDadosCliente;
var
  vCliente : TCliente;
begin
  edtNomeContratante.Clear;
  mskContratanteCNPJCPF.Clear;
  if not(StrToIntDef(edtClienteContratante.Text, 0) > 0) then
    Exit;
  vCliente := UClassCliente.RetornarDadosCliente(StrToIntDef(edtClienteContratante.Text, 0));
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vCliente.CliId = 0) then
      begin
        edtTransportador.SetFocus;
        raise Exception.Create('Contratante informado não existe.');
      end;
      if (vCliente.CliStatus = 'I') then
      begin
        edtTransportador.SetFocus;
        raise Exception.Create('Contratante INATIVO não pode ser informado.');
      end;
    end;
    edtNomeContratante.Text     := vCliente.CliRSocialNome;
    mskContratanteCNPJCPF.Text  := vCliente.CliCnpjCpf;

    if (Length(TGlobal.GetInstance.RemoveMascara(vCliente.CliCnpjCpf)) = 14) then
      mskContratanteCNPJCPF.Properties.EditMask := '00\.000\.000\\0000-00;0;_'
    else
      mskContratanteCNPJCPF.Properties.EditMask := '000\.000\.000\-00;0;_';

  finally
     FreeAndNil(vCliente);
  end;
end;

procedure TfrmManManifestoEletronico.CarregarDadosSeguradora;
var
  vSeguradora: TSeguradora;
begin
  if not(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_SEGURADORA.AsInteger > 0) then
  begin
    if (Acao = 'I') or (Acao = 'A') then
    begin
      DMManifestoEletronico.fdqryTB_MANIFESTOMAN_SEG_NOME.Clear;
      DMManifestoEletronico.fdqryTB_MANIFESTOMAN_SEG_CNPJ.Clear;
      DMManifestoEletronico.fdqryTB_MANIFESTOMAN_SEG_APOLICE.Clear;
    end;
    Exit;
  end;
  vSeguradora := UClassSeguradora.RetornarDadosSeguradora(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_SEGURADORA.AsInteger);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vSeguradora.SegId = 0) then
      begin
        DMManifestoEletronico.fdqryTB_MANIFESTOMAN_SEGURADORA.Clear;
        dbedtCTE_SEGURADORA.SetFocus;
        raise Exception.Create('Seguradora informado não Existe');
      end;
      if (vSeguradora.SegStatus = 'I') then
      begin
        DMManifestoEletronico.fdqryTB_MANIFESTOMAN_SEGURADORA.Clear;
        dbedtCTE_SEGURADORA.SetFocus;
        raise Exception.Create('Seguradora INATIVA não pode ser informado.');
      end;
      DMManifestoEletronico.fdqryTB_MANIFESTOMAN_SEG_NOME.AsString      := vSeguradora.SegNome;
      DMManifestoEletronico.fdqryTB_MANIFESTOMAN_SEG_CNPJ.AsString      := vSeguradora.SegCNPJ;
      DMManifestoEletronico.fdqryTB_MANIFESTOMAN_SEG_APOLICE.AsString   := vSeguradora.SegApolice;
      DMManifestoEletronico.fdqryTB_MANIFESTOMAN_SEG_AVERBACAO.AsString := vSeguradora.SegAverbacao;

      if (Trim(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_OBSERVACAO.AsString) = EmptyStr) then
        DMManifestoEletronico.fdqryTB_MANIFESTOMAN_OBSERVACAO.AsString := 'Seguradora: ' + vSeguradora.SegNome + '. Apólice: ' + vSeguradora.SegApolice;

    end;
  finally
    FreeAndNil(vSeguradora);
  end;
end;

procedure TfrmManManifestoEletronico.CarregarDadosTransportador;
var
  vTransportador : TTransportador;
begin
  edtNomeTransportador.Clear;
  mskCPFTransportador.Clear;
  if not(StrToIntDef(edtTransportador.Text, 0) > 0) then
    Exit;
  vTransportador := UClassTransportador.RetornarDadosTransportador(StrToIntDef(edtTransportador.Text, 0));
  try
    edtNomeTransportador.Text     := vTransportador.TranspRSocialNome;
    mskCPFTransportador.Text      := vTransportador.TranspCnpjCpf;
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vTransportador.TranspId = 0) then
      begin
        edtNomeTransportador.Clear;
        mskCPFTransportador.Clear;
        edtTransportador.SetFocus;
        raise Exception.Create('Condutor informado não existe.');
      end;
      if (vTransportador.TranspTipoPessoa = 'J') then
      begin
        edtNomeTransportador.Clear;
        mskCPFTransportador.Clear;
        edtTransportador.SetFocus;
        raise Exception.Create('Condutor informado deve ser Pessoa Física.');
      end;
      if (vTransportador.TranspStatus = 'I') then
      begin
        edtNomeTransportador.Clear;
        mskCPFTransportador.Clear;
        edtTransportador.SetFocus;
        raise Exception.Create('Condutor INATIVO não pode ser informado.');
      end;
    end;
  finally
     FreeAndNil(vTransportador);
  end;
end;

procedure TfrmManManifestoEletronico.dbcbbMAN_CIDADE_DESCARGAEnter(
  Sender: TObject);
var
  Hint: THintWindow;
begin
  inherited;
  Hint := TGlobal.GetInstance.MensagemAviso('Aguarde... Carregando Cidades da UF.', 100);
  try
    // Abrir Query Cidade
    UClassManifestoEletronico.AbrirQueryListaCidades(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_UF_TERMINO.AsString);
  finally
    FreeAndNil(Hint);
  end;
end;

procedure TfrmManManifestoEletronico.dbcbbMAN_NUMEROButtonClick(Sender: TObject);
begin
  inherited;
  if (DMManifestoEletronico.fdqryTB_MANIFESTOMAN_NUMERO.AsInteger > 0) then
    Exit;
  try
    if (DMManifestoEletronico.fdqryTB_MANIFESTOMAN_MODELO.AsInteger = 0) then
    begin
      pgcManutencao.ActivePage := tsDadosPrincipais;
      dbcbbMAN_NUMERO.SetFocus;
      raise Exception.Create('Antes de Carregar NÚMERO informe o MODELO.');
    end;
    if (DMManifestoEletronico.fdqryTB_MANIFESTOMAN_SERIE.AsInteger = 0) then
    begin
      pgcManutencao.ActivePage := tsDadosPrincipais;
      dbcbbMAN_NUMERO.SetFocus;
      raise Exception.Create('Antes de Carregar NÚMERO informe a SÉRIE.');
    end;
    DMManifestoEletronico.fdqryTB_MANIFESTOMAN_NUMERO.AsInteger := UClassManifestoEletronico.RetornaProximoNumeroManifesto(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_MODELO.AsString,
                                                                                                                           DMManifestoEletronico.fdqryTB_MANIFESTOMAN_SERIE.AsInteger);
    // Aplicar um commit não cíclico
    if (DMManifestoEletronico.fdqryTB_MANIFESTO.State in [dsEdit, dsInsert]) then
      DMManifestoEletronico.fdqryTB_MANIFESTO.Post;
    if (DMManifestoEletronico.fdtrnsManifesto.Active) then
      DMManifestoEletronico.fdtrnsManifesto.CommitRetaining;
    // 6 - Colocar o dataset em modo de edição
    DMManifestoEletronico.fdqryTB_MANIFESTO.Edit;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManManifestoEletronico.dbcbbMAN_NUMEROKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key =  VK_RETURN) and (dbcbbMAN_NUMERO.Text = EmptyStr) then
    dbcbbMAN_NUMEROButtonClick(sender);
end;

procedure TfrmManManifestoEletronico.dbcbbMAN_PROPRIETARIOChange(
  Sender: TObject);
begin
  inherited;
  if not(DMManifestoEletronico.fdqryTB_MANIFESTO.active) then
    exit;
  grpProprietario.Visible := DMManifestoEletronico.fdqryTB_MANIFESTOMAN_PROPRIETARIO.AsString = 'T';
end;

procedure TfrmManManifestoEletronico.dbcbbMAN_UF_TERMINOKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
var
  vTemUF: integer;
begin
  inherited;
  if ((Key = VK_RETURN) or (Key = VK_TAB)) then
  begin
    vPodeFoco := False;
    If (DMManifestoEletronico.fdqryTB_MANIFESTOMAN_UF_TERMINO.AsString <> EmptyStr) then
    begin
      if not(UClassManifestoEletronico.VerificaSeExistePercurso(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_ID.AsInteger, DMManifestoEletronico.fdqryTB_MANIFESTOMAN_UF_TERMINO.AsString)) then
      begin
        if (MessageDlg('Deseja incluir a UF DESCARREGAMENTO na UF´s do Percurso?', mtConfirmation, mbYesNo, 0) = mrYes) then
        begin
          UClassManifestoEletronico.IncluirPercurso(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_UF_TERMINO.AsString);
          DMManifestoEletronico.fdqryLISTA_PERCURSO.Refresh;
        end;
      end;
    end;
  end;
end;

procedure TfrmManManifestoEletronico.dbmskMAN_PROP_CNPJ_CPFEnter(
  Sender: TObject);
begin
  inherited;
  dbmskMAN_PROP_CNPJ_CPF.Properties.EditMask := '';
end;

procedure TfrmManManifestoEletronico.dbmskMAN_PROP_CNPJ_CPFExit(
  Sender: TObject);
begin
  inherited;
  if (Length(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_PROP_CNPJ_CPF.AsString) = 11) then
    dbmskMAN_PROP_CNPJ_CPF.Properties.EditMask := '000\.000\.000\-00;0;_'
  else
    dbmskMAN_PROP_CNPJ_CPF.Properties.EditMask := '00\.000\.000\\0000-00;0;_';
end;

procedure TfrmManManifestoEletronico.dbmskMAN_SEG_RESP_CNPJ_CPFEnter(
  Sender: TObject);
begin
  inherited;
  dbmskMAN_SEG_RESP_CNPJ_CPF.Properties.EditMask := '';
end;

procedure TfrmManManifestoEletronico.dbmskMAN_SEG_RESP_CNPJ_CPFExit(
  Sender: TObject);
begin
  inherited;
  if (Length(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_SEG_RESP_CNPJ_CPF.AsString) = 14) then
    dbmskMAN_SEG_RESP_CNPJ_CPF.Properties.EditMask := '00\.000\.000\\0000-00;0;_'
  else
    dbmskMAN_SEG_RESP_CNPJ_CPF.Properties.EditMask := '000\.000\.000\-00;0;_';
end;

procedure TfrmManManifestoEletronico.edtClienteContratanteButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassCliente.RetornaQueryPesquisa, 895, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Clientes';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtClienteContratante.Text := DMCliente.fdqryPESQUISA_CLIENTECLI_ID.AsString;
        CarregarDadosCliente;
      end;
    finally
      FrmPesquisar.Release;
      UClassCliente.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManManifestoEletronico.edtClienteContratanteExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCliente;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMManifestoEletronico.fdqryLISTA_MANIFESTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManManifestoEletronico.edtTransportadorButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassTransportador.RetornaQueryPesquisa, 895, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Transportador';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtTransportador.Text := DMTransportador.fdqryPESQUISA_TRANSPORTADORTRANSP_ID.AsString;
        CarregarDadosTransportador;
      end;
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

procedure TfrmManManifestoEletronico.edtTransportadorExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosTransportador;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMManifestoEletronico.fdqryLISTA_MANIFESTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManManifestoEletronico.dbedtCTE_SEGURADORAButtonClick(
  Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassSeguradora.RetornarQueryPesquisa, 800, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Seguradoras';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMManifestoEletronico.fdqryTB_MANIFESTOMAN_SEGURADORA.AsInteger := DMSeguradora.fdqryPESQUISA_SEGURADORASEG_ID.AsInteger;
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

procedure TfrmManManifestoEletronico.dbedtCTE_SEGURADORAExit(Sender: TObject);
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

procedure TfrmManManifestoEletronico.dbedtMAN_VEICULOButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassVeiculo.RetornarQueryPesquisa, 895, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Veículo';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMManifestoEletronico.fdqryTB_MANIFESTOMAN_VEICULO.AsInteger := DMVeiculo.fdqryPESQUISA_VEICULOVEI_ID.AsInteger;
        CarregarDadosVeiculo;
      end;
    finally
      FrmPesquisar.Release;
      UClassVeiculo.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManManifestoEletronico.dbedtMAN_VEICULOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosVeiculo;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMManifestoEletronico.fdqryLISTA_MANIFESTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManManifestoEletronico.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  //Fecho a Query de Lista das Cidades
  UClassManifestoEletronico.FecharQueryListaCidades;
  if (DMAuditoria.fdqryAUDITORIA_REGISTRO.Active) then
    DMAuditoria.fdqryAUDITORIA_REGISTRO.Close;
end;

procedure TfrmManManifestoEletronico.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (key = VK_F1) and (btnImportar.Visible) then
    btnImportar.Click;
  if (pgcManutencao.ActivePage = tsDadosPrincipais) then
  begin
    if (pgcDados.ActivePage = tsDados) then
    begin
      if (key = VK_F6) and (btnIncluirCidadeCarregamento.Visible) then
        btnIncluirCidadeCarregamento.Click
      else
      if (key = VK_F7) and (btnExcluirCidadeCarregamento.Visible) then
        btnExcluirCidadeCarregamento.Click
      else
      if (key = VK_F2) and (btnIncluirCidadeDesc.Visible) then
        btnIncluirCidadeDesc.Click
      else
      if (key = VK_F3) and (btnAlterarCidadeDesc.Visible) then
        btnAlterarCidadeDesc.Click
      else
      if (key = VK_F10) and (btnExcluirCidadeDesc.Visible) then
        btnExcluirCidadeDesc.Click
      else
    end
    else
    if (pgcDados.ActivePage = tsModalRodo) then
    begin
      if (pgcModalRodo.ActivePage = tsCondutores) then
      begin
        if (key = VK_F2) and (btnIncluirCondutor.Visible) then
          btnIncluirCondutor.Click
        else
        if (key = VK_F10) and (btnExcluirCondutor.Visible) then
          btnExcluirCondutor.Click
      end
      else
      if (pgcModalRodo.ActivePage = tsContratantes) then
      begin
        if (key = VK_F2) and (btnIncluirContratantes.Visible) then
          btnIncluirContratantes.Click
        else
        if (key = VK_F10) and (btnExcluirContratantes.Visible) then
          btnExcluirContratantes.Click
      end
      else
    end
    else
    if (pgcDados.ActivePage = tsSeguradora) then
    begin
      if (key = VK_F2) and (btnIncluirAverb.Visible) then
        btnIncluirAverb.Click
      else
      if (key = VK_F10) and (btnExcluirAverb.Visible) then
        btnExcluirAverb.Click
    end;
  end;
end;

procedure TfrmManManifestoEletronico.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassManifestoEletronico.AbrirQueryLookup(Acao);

    UClassManifestoEletronico.IniciarCadastro(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := DMManifestoEletronico.fdqryTB_MANIFESTOMAN_ID.AsInteger;
    AjustarControlesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMManifestoEletronico.fdqryTB_MANIFESTO), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TfrmManManifestoEletronico.mskContratanteCNPJCPFEnter(
  Sender: TObject);
begin
  inherited;
  mskContratanteCNPJCPF.Properties.EditMask := '';
end;

procedure TfrmManManifestoEletronico.mskContratanteCNPJCPFExit(Sender: TObject);
begin
  inherited;
  if (Length(TGlobal.GetInstance.RemoveMascara(mskContratanteCNPJCPF.Text)) = 14) then
    mskContratanteCNPJCPF.Properties.EditMask := '00\.000\.000\\0000-00;0;_'
  else
    mskContratanteCNPJCPF.Properties.EditMask := '000\.000\.000\-00;0;_';
end;

procedure TfrmManManifestoEletronico.pgcDadosChange(Sender: TObject);
begin
  inherited;
  try
    if (pgcDados.ActivePage = tsModalRodo) then
    begin
      AjustarControlesTela('MODALROD');
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMManifestoEletronico.fdqryLISTA_MANIFESTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManManifestoEletronico.pgcManutencaoChange(Sender: TObject);
begin
  inherited;
  try
    if (pgcManutencao.ActivePage.Name = 'tsMDFe') then
    begin
      AjustarControlesTela('MDFE');
    end
    else
    if (pgcManutencao.ActivePage.Name = 'tsAuditoria') then
    begin
      // Abrir Query Auditoria
      UClassAuditoria.AbrirQueryAuditoriaRegistro('TB_MANIFESTO_ELETRONICO', DMManifestoEletronico.fdqryTB_MANIFESTOMAN_ID.AsString, DMManifestoEletronico.fdtrnsManifesto);
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMManifestoEletronico.fdqryLISTA_MANIFESTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManManifestoEletronico.pgcMDFeChange(Sender: TObject);
begin
  inherited;
  try
    if (pgcMDFe.ActivePage.Name = 'tsCancelarMDFe') then
    begin
      mmoMotivoCancelamento.SetFocus;
      Exit;
    end
    else
    if (pgcMDFe.ActivePage.Name = 'tsEncerrarMDFe') then
    begin
      UClassManifestoEletronico.AbrirQueryListaCidades(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_UF_TERMINO.AsString);
      dbcbbMAN_CIDADE_ENCERRAMENTO.SetFocus;
      Exit;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMManifestoEletronico.fdqryLISTA_MANIFESTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

function TfrmManManifestoEletronico.PreencherUF(pCodigo: integer): string;
begin
  case (pCodigo) of
    11 : Result := 'RO'; // Rondônia
    12 : Result := 'AC'; // Acre
    13 : Result := 'AM'; // Amazonas
    14 : Result := 'RR'; // Roraima
    15 : Result := 'PA'; //	Pará
    16 : Result := 'AP'; //	Amapá
    17 : Result := 'TO'; //	Tocantins
    21 : Result := 'MA'; //	Maranhão
    22 : Result := 'PI'; //	Piauí
    23 : Result := 'CE'; //	Ceará
    24 : Result := 'RN'; //	Rio Grande do Norte
    25 : Result := 'PB'; //	Paraíba
    26 : Result := 'PE'; //	Pernambuco
    27 : Result := 'AL'; //	Alagoas
    28 : Result := 'SE'; //	Sergipe
    29 : Result := 'BA'; //	Bahia
    31 : Result := 'MG'; //	Minas Gerais
    32 : Result := 'ES'; //	Espírito Santo
    33 : Result := 'RJ'; //	Rio de Janeiro
    35 : Result := 'SP'; //	São Paulo
    41 : Result := 'PR'; // Paraná
    42 : Result := 'SC'; //	Santa Catarina
    43 : Result := 'RS'; //	Rio Grande do Sul
    50 : Result := 'MS'; //	Mato Grosso do Sul
    51 : Result := 'MT'; //	Mato Grosso
    52 : Result := 'GO'; //	Goiás
    53 : Result := 'DF'; //	Distrito
  end;
end;

function TfrmManManifestoEletronico.ValidarCampos(var mensagem: string;
  pSituacao: string): Boolean;
begin
  if (pSituacao = 'GRAVAR') then
  begin
//    if (DMManifestoEletronico.fdqryLISTA_PERCURSO.RecordCount = 0) then
//    begin
//      mensagem := 'Não foi informado nenhuma UF de Percurso.';
//      pgcDados.ActivePage := tsDados;
//      cbbUFPercurso.SetFocus;
//      Result := False;
//      Exit;
//    end;
  end;
  Result := True;
end;

end.
