unit UManOrcamentoConfig;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB,
  cxDBData, cxImageComboBox, dxGDIPlusClasses, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridCustomView,
  cxGrid, cxContainer, JvExStdCtrls, JvCombobox, JvDBCombobox, Vcl.Mask,
  JvExMask, JvToolEdit, JvDBControls, cxTextEdit, cxDBEdit, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  dxSkinscxPCPainter, JvBaseEdits, ACBrECF, System.IniFiles, Vcl.ImgList,
  cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, ACBrPAFClass,
  ACBrBarCode, ACBrBAL, ACBrDeviceSerial, cxCalc, cxCheckBox,
  cxCurrencyEdit, Vcl.DBCtrls, JvDBCheckBox, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  System.ImageList, Vcl.ExtDlgs, cxGroupBox, cxRadioGroup, Printers, JvBaseDlg,
  JvSelectDirectory, System.TypInfo, UFrmPesquisarProduto;

type
  TfrmManOrcamentoConfig = class(TFrmManPadrao)
    tsAuditoria: TTabSheet;
    pnlAuditoria: TPanel;
    cxgrdCadastro: TcxGrid;
    cxgrdCadastroDBTableView1: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView1AUD_ACAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AUD_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AUD_USUARIO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    cxgrdbtblvwCadastroDBTableView2: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView2AUDI_CAMPO_DESC: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2AUDI_VALOR_ANTIGO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2AUDI_VALOR_NOVO: TcxGridDBColumn;
    cxgrdCadastroLevel1: TcxGridLevel;
    cxgrdlvlCadastroLevel2: TcxGridLevel;
    pnlLegenda: TPanel;
    grpLegenda: TGroupBox;
    img7: TImage;
    img1: TImage;
    img2: TImage;
    img3: TImage;
    lbl1: TLabel;
    lbl2: TLabel;
    lbl3: TLabel;
    lbl4: TLabel;
    grpECF: TGroupBox;
    lblCodigoECF: TLabel;
    lblDataCadastro: TLabel;
    lblStatus: TLabel;
    lblDescricao: TLabel;
    dbedtECF_ID: TcxDBTextEdit;
    dbedtECF_DATA_CADASTRO: TJvDBDateEdit;
    dbcbbECF_STATUS: TJvDBComboBox;
    dbedtECF_DESCRICAO: TcxDBTextEdit;
    pgcECF: TPageControl;
    tsConfiguracao: TTabSheet;
    pnlConfiguracao: TPanel;
    ilConectado: TImageList;
    imgOnline: TImage;
    lblStatusConectado: TLabel;
    imgOffLine: TImage;
    dbcbbECF_CODIGO_CONSUMIDOR: TJvDBComboEdit;
    Label1: TLabel;
    btnIncluirCliente: TSpeedButton;
    btnAlterarCliente: TSpeedButton;
    tsBalanca: TTabSheet;
    pnlBalanca: TPanel;
    btnTestarBalanca: TBitBtn;
    btnLerPeso: TBitBtn;
    edtPeso: TcxCalcEdit;
    grpAcougue: TGroupBox;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    imgEtiqueta: TImage;
    lblVerificador: TLabel;
    lblCodigo1: TLabel;
    lblCodigo2: TLabel;
    lblCodigo3: TLabel;
    lblCodigo4: TLabel;
    lblCodigo5: TLabel;
    lblCodigo6: TLabel;
    Label22: TLabel;
    dbedtECF_BAL_CODIGO: TJvDBCalcEdit;
    dbedtECF_BAL_INICIO: TJvDBCalcEdit;
    dbedtECF_BAL_TAMANHO: TJvDBCalcEdit;
    lblPesoTeste: TLabel;
    grpFracionado: TGroupBox;
    btnExcluirCodBarras: TSpeedButton;
    btnIncluirCodBarras: TSpeedButton;
    cxgrdCodigoBarras: TcxGrid;
    cxgrdbtblvw2: TcxGridDBTableView;
    cxGridLevel1: TcxGridLevel;
    cxgrdbclmncxgrdbtblvw2UNF_UNIDADE: TcxGridDBColumn;
    cbbUnidade: TcxLookupComboBox;
    dbedtECF_MENSAGEM_CUPOM: TcxDBTextEdit;
    Label8: TLabel;
    Label10: TLabel;
    Label15: TLabel;
    dbedtECF_QTDE_MAX_FRACIONADO: TcxDBCurrencyEdit;
    tsConfigOrcamento: TTabSheet;
    pnlImpressao03: TPanel;
    dlgOpenPicPicture: TOpenPictureDialog;
    dbcbbECF_QUAL_ESTOQUE_BAIXAR: TJvDBComboBox;
    lbl22: TLabel;
    tsRestaurante: TTabSheet;
    pnlRestaurante: TPanel;
    pnl5: TPanel;
    grpRestaurante: TGroupBox;
    lbl16: TLabel;
    lbl17: TLabel;
    dbcbbECF_RESTAURANTE: TJvDBComboBox;
    dbedtECF_TEMPO_ATUALIZACAO: TJvDBCalcEdit;
    Label4: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label5: TLabel;
    Label9: TLabel;
    Label11: TLabel;
    Label19: TLabel;
    dbcbbECF_BAL_MODELO: TJvDBComboBox;
    dbcbbECF_BAL_PORTA: TJvDBComboBox;
    dbcbbECF_BAL_VELOCIDADE: TJvDBComboBox;
    dbcbbECF_BAL_DATA: TJvDBComboBox;
    dbcbbECF_BAL_PARITY: TJvDBComboBox;
    dbcbbECF_BAL_HANDSHAKE: TJvDBComboBox;
    dbcbbECF_BAL_STOP: TJvDBComboBox;
    dbcbbECF_TRUNCAR_BALANCA: TJvDBComboBox;
    cbbECF_BAL_BUSCA_PESO: TJvDBComboBox;
    grpTempo: TGroupBox;
    edtECF_TEMPO_CONSUMINDO: TJvDBCalcEdit;
    lbl18: TLabel;
    edtECF_TEMPO_PERDIDA: TJvDBCalcEdit;
    lbl20: TLabel;
    grpTipoVenda: TGroupBox;
    dbcbbECF_CONTROLA_COMANDA: TJvDBComboBox;
    lbl19: TLabel;
    dbedtECF_CAMINHO_IMAGENS: TJvDBComboEdit;
    JvSelectDirectory1: TJvSelectDirectory;
    tsDelivery: TTabSheet;
    pnlDelivery: TPanel;
    Panel2: TPanel;
    grpHabilitaDelivery: TGroupBox;
    dbcbbECF_DELIVERY: TJvDBComboBox;
    grpLocalBina: TGroupBox;
    dbedtECF_CAMINHO_BINA: TcxDBTextEdit;
    btnCaminhoBina: TBitBtn;
    grpTemBina: TGroupBox;
    dbcbbECF_BINA: TJvDBComboBox;
    dlgOpenBina: TOpenPictureDialog;
    pnlProcTelefone: TPanel;
    Label20: TLabel;
    btnIncluirColaborador: TSpeedButton;
    btnAlterarColaborador: TSpeedButton;
    lbl51: TLabel;
    Label21: TLabel;
    btnIncluirTaxa: TSpeedButton;
    btnAlterarTaxa: TSpeedButton;
    dbedtECF_CODIGO_ENTREGADOR: TJvDBComboEdit;
    edtNomeColaborador: TcxTextEdit;
    dbcbbECF_TP_ENTREGA: TJvDBComboBox;
    dbedtECF_CODIGO_TX_ENTREGA: TJvDBComboEdit;
    edtDescricaoTaxa: TcxTextEdit;
    Panel3: TPanel;
    GroupBox1: TGroupBox;
    Label24: TLabel;
    dbcbbECF_CONTROLA_MESA: TJvDBComboBox;
    pgcTipoImpressao: TPageControl;
    tsRdPrint: TTabSheet;
    pnl4: TPanel;
    tsFastReport: TTabSheet;
    grpEscPos: TGroupBox;
    lbl6: TLabel;
    lbl9: TLabel;
    dbcbbECF_ORCAMENTO_MODELO1: TJvDBComboBox;
    dbcbbECF_ORCAMENTO_PORTA_REDE: TJvDBComboBox;
    grp2: TGroupBox;
    lbl7: TLabel;
    lbl8: TLabel;
    dbcbbECF_ORCAMENTO_MODELO: TJvDBComboBox;
    dbcbbECF_ORCAMENTO_PORTA_REDE1: TJvDBComboBox;
    Label17: TLabel;
    dbcbbECF_PRE_VENDA: TJvDBComboBox;
    Label18: TLabel;
    dbedtECF_NFCE_SERIE: TJvDBComboEdit;
    dbcbbECF_PRECO_PADRAO: TJvDBComboBox;
    Label23: TLabel;
    pnlOrdemImpressao: TPanel;
    grpMostrar: TGroupBox;
    lbl11: TLabel;
    lbl12: TLabel;
    dbcbbECF_ORCAMENTO_MOSTRAR_PREVIEW: TJvDBComboBox;
    dbcbbECF_ORCAMENTO_MOSTRAR_IMP: TJvDBComboBox;
    grpImpressao: TGroupBox;
    dbcbbECF_ORDEM_IMPRESSAO: TJvDBComboBox;
    grpAoGravar: TGroupBox;
    Label16: TLabel;
    dbcbbECF_IMPRIMIR_AO_GRAVAR: TJvDBComboBox;
    grpNomeEmpresa: TGroupBox;
    lbl13: TLabel;
    dbcbbECF_IMPRIMIR_NOME_EMPRESA: TJvDBComboBox;
    pnlImpressoraPadrao: TPanel;
    grpImpressaoPadrao: TGroupBox;
    lbl10: TLabel;
    lbl5: TLabel;
    lbl14: TLabel;
    lbl15: TLabel;
    dbcbbECF_MODELO_IMPRESSAO: TJvDBComboBox;
    dbcbbECF_ORCAMENTO_IMP_BOBINA: TJvDBComboBox;
    dbcbbECF_ORCAMENTO_VENDA_CONTINUA: TJvDBComboBox;
    dbcbbECF_ORCAMENTO_TIPO_FOLHA: TJvDBComboBox;
    tsGaveta: TTabSheet;
    pnlGaveta: TPanel;
    GroupBox2: TGroupBox;
    Label25: TLabel;
    Label26: TLabel;
    dbcbbECF_ORCAMENTO_IMPRESSORA_GAVETA: TJvDBComboBox;
    dbcbbECF_ORCAMENTO_PORTA_REDE2: TJvDBComboBox;
    Label27: TLabel;
    dbcbbECF_MOSTRAR_QUAL_ESTOQUE: TJvDBComboBox;
    tsTEF: TTabSheet;
    pnl1: TPanel;
    pnlTEF: TPanel;
    grpTEF: TGroupBox;
    lbl23: TLabel;
    lbl24: TLabel;
    lbl25: TLabel;
    lbl26: TLabel;
    lbl27: TLabel;
    lbl21: TLabel;
    dbedtTEF_CODIGO_LOJA: TcxDBTextEdit;
    dbedtTEF_ENDERECO_IP: TcxDBTextEdit;
    dbedtTEF_NUMERO_TERMINAL: TcxDBTextEdit;
    dbedtTEF_MAXIMO_CARTOES: TcxDBTextEdit;
    dbedtTEF_PIN_PAD_PORTA: TcxDBTextEdit;
    dbcbbECF_TEM_TEF: TJvDBComboBox;
    pnlPinPad: TPanel;
    grp3: TGroupBox;
    lbl28: TLabel;
    lbl29: TLabel;
    dbedtTEF_PIN_VISOR_LIN1: TcxDBTextEdit;
    dbedtTEF_PIN_VISOR_LIN2: TcxDBTextEdit;
    dbcbbECF_PORTA: TJvDBComboBox;
    lblPorta: TLabel;
    tsCaixa: TTabSheet;
    Panel1: TPanel;
    Panel5: TPanel;
    Label30: TLabel;
    dbedtECF_CAIXA: TJvDBComboEdit;
    edtCaixaPadrao: TcxTextEdit;
    dbedtECF_TABELA_PRECO: TJvDBComboEdit;
    Label28: TLabel;
    chckECF_HABILITAR_CAIXA_RECEBER: TcxDBCheckBox;
    tsPrintMode: TTabSheet;
    Panel4: TPanel;
    GroupBox3: TGroupBox;
    dbcbbECF_IMPRIMIR_PRINT_MODE: TJvDBComboBox;
    Label29: TLabel;
    dbedtECF_TEMPO_ATUALIZACAO1: TJvDBCalcEdit;
    tsSemiJoias: TTabSheet;
    pnlSemijoias: TPanel;
    Panel7: TPanel;
    cxdbrdgrp1: TcxDBRadioGroup;
    btnConectar: TBitBtn;
    dbedtECF_DESCONTO_MAXIMO: TcxDBCurrencyEdit;
    Label31: TLabel;
    dbedtECF_QTDE_MAX_FRACIONADO1: TcxDBCurrencyEdit;
    grpImpCozinha: TGroupBox;
    dbcbbECF_IMPRIMIR_COZINHA: TJvDBComboBox;
    tsExportar: TTabSheet;
    pnlEspecial: TPanel;
    pnlEspecialConf: TPanel;
    GroupBox5: TGroupBox;
    Label37: TLabel;
    dbcbbECF_HABILITAR_VENDA_AGRUPADA: TJvDBComboBox;
    lbl30: TLabel;
    pnlFastReport: TPanel;
    pgcFastReport: TPageControl;
    tsTicket: TTabSheet;
    pnl6: TPanel;
    grpArquivoImpressao: TGroupBox;
    dbedtECF_ARQUIVO_IMPRESSAO: TcxDBTextEdit;
    btnArquivo: TBitBtn;
    grp4: TGroupBox;
    cbbImpressoraPadrao: TComboBox;
    tsSangria: TTabSheet;
    pnl7: TPanel;
    grp1: TGroupBox;
    dbedtECF_ARQUIVO_SAN_SUP: TcxDBTextEdit;
    btnSansup: TBitBtn;
    tsPromissoria: TTabSheet;
    pnl2: TPanel;
    tsCozinha: TTabSheet;
    pnl3: TPanel;
    chckECF_IMPRIMIR_COZINHA_VALORES: TcxDBCheckBox;
    grpArquivoSangriaSuprimento: TGroupBox;
    dbedtECF_ARQUIVO_PROMISSORIA: TcxDBTextEdit;
    btnPromissoria: TBitBtn;
    grp41: TGroupBox;
    cbbImpressoraPadraoSangria: TComboBox;
    grp42: TGroupBox;
    cbbImpressoraPadraoPromissoria: TComboBox;
    grp43: TGroupBox;
    cbbImpressoraPadraoCozinha: TComboBox;
    grpArquivoImpressaoCozinha: TGroupBox;
    dbedtECF_ARQUIVO_IMPRESSAO_COZINHA: TcxDBTextEdit;
    btnArquivoCozinha: TBitBtn;
    chckECF_PERGUNTAR_LOCAL_VENDA: TcxDBCheckBox;
    grpOpcoes: TGroupBox;
    chckECF_VENDER_ESTOQUE_NEGATIVO: TcxDBCheckBox;
    chckECF_IMPRIMIR_DEBITO: TcxDBCheckBox;
    chckECF_IMPRIMIR_VENDEDOR: TcxDBCheckBox;
    chckECF_PEDIR_LIBERACAO: TcxDBCheckBox;
    chckECF_LANCAR_CHEQUE: TcxDBCheckBox;
    chckECF_LIBERAR_PARCELA: TcxDBCheckBox;
    chckECF_TIPO_PROMISSORIA: TcxDBCheckBox;
    dbedtECF_QTDE_VIAS_PRAZO: TJvDBCalcEdit;
    chckECF_TIPO_CONSULTA: TcxDBCheckBox;
    chckECF_GERAR_MOVIMENTACAO_ITEM: TcxDBCheckBox;
    chckECF_CANCELAR_SEM_ITEM: TcxDBCheckBox;
    chckECF_CONTROLAR_CARTAO_CREDITO: TcxDBCheckBox;
    chckECF_SOLICITA_TIPO_MOVIMENTO: TcxDBCheckBox;
    chckECF_FC_CX_IMPORTADO: TcxDBCheckBox;
    chckECF_MOSTRAR_VENDAS: TcxDBCheckBox;
    chckECF_TIPO_CALC_COMISSAO: TcxDBCheckBox;
    chckECF_HABILITAR_DESCONTO_UNITARIO: TcxDBCheckBox;
    chckECF_HABILITAR_CANCELAR_FAT: TcxDBCheckBox;
    chckECF_TROCA_EMISSAO_AUTOMATICA: TcxDBCheckBox;
    chckECF_IMPRIMIR_SEM_PAGAMENTO: TcxDBCheckBox;
    chckECF_MOSTRAR_DEB_VCTO: TcxDBCheckBox;
    chckECF_PERMITIR_DESCONTO_TABELA: TcxDBCheckBox;
    chckECF_MOSTRAR_ESTOQUE_POSITIVO: TcxDBCheckBox;
    chckECF_PERMITIR_MUDAR_PRECO: TcxDBCheckBox;
    chckECF_PERMITIR_ALTERAR_PARCELAS: TcxDBCheckBox;
    chckECF_BAIXAR_COMPOSICAO: TcxDBCheckBox;
    chckECF_BUSCAR_VEND_CADASTRO: TcxDBCheckBox;
    pnl8: TPanel;
    grpComidaKG: TGroupBox;
    dbedtECF_COMIDA_KG: TJvDBComboEdit;
    grpComidaKG1: TGroupBox;
    dbedtECF_ITEM_KG: TJvDBComboEdit;
    lbl31: TLabel;
    tsPainelSenha: TTabSheet;
    Panel6: TPanel;
    GroupBox4: TGroupBox;
    cbbImpressoraPainelSenha: TComboBox;
    GroupBox6: TGroupBox;
    dbedtECF_ARQUIVO_PAINEL_SENHA: TcxDBTextEdit;
    BitBtn1: TBitBtn;
    chckECF_MOSTRAR_ABAIXO_MINIMO: TcxDBCheckBox;
    pnl9: TPanel;
    lbl32: TLabel;
    lbl33: TLabel;
    chckECF_VENDER_CODIGO_BARRAS: TcxDBCheckBox;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConectarClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure cbbECF_SOFT_HOUSEPropertiesChange(Sender: TObject);
    procedure btnAlterarClienteClick(Sender: TObject);
    procedure btnIncluirClienteClick(Sender: TObject);
    procedure dbcbbECF_CODIGO_CONSUMIDORButtonClick(Sender: TObject);
    procedure dbcbbECF_CODIGO_CONSUMIDORExit(Sender: TObject);
    procedure btnTestarBalancaClick(Sender: TObject);
    procedure btnLerPesoClick(Sender: TObject);
    procedure pgcECFChange(Sender: TObject);
    procedure dbedtECF_BAL_CODIGOExit(Sender: TObject);
    procedure dbedtECF_BAL_TAMANHOExit(Sender: TObject);
    procedure dbedtECF_BAL_TAMANHOChange(Sender: TObject);
    procedure dbedtECF_BAL_CODIGOChange(Sender: TObject);
    procedure btnIncluirCodBarrasClick(Sender: TObject);
    procedure btnExcluirCodBarrasClick(Sender: TObject);
    procedure dbcbbECF_BAL_MODELOChange(Sender: TObject);
    procedure dbcbbECF_BAL_PORTAChange(Sender: TObject);
    procedure dbcbbECF_BAL_PORTAExit(Sender: TObject);
    procedure dbcbbECF_BAL_MODELOExit(Sender: TObject);
    procedure btnArquivoClick(Sender: TObject);
    procedure dbcbbECF_ORCAMENTO_IMP_BOBINAChange(Sender: TObject);
    procedure btnPromissoriaClick(Sender: TObject);
    procedure btnSansupClick(Sender: TObject);
    procedure dbcbbECF_MODELO_IMPRESSAOChange(Sender: TObject);
    procedure chck1PropertiesChange(Sender: TObject);
    procedure chckECF_TIPO_PROMISSORIAClick(Sender: TObject);
    procedure chckECF_TIPO_PROMISSORIAExit(Sender: TObject);
    procedure dbcbbECF_ORCAMENTO_TIPO_FOLHAChange(Sender: TObject);
    procedure btnCaminhoImagemClick(Sender: TObject);
    procedure dbedtECF_CAMINHO_IMAGENSButtonClick(Sender: TObject);
    procedure btnCaminhoBinaClick(Sender: TObject);
    procedure dbedtECF_CODIGO_ENTREGADORButtonClick(Sender: TObject);
    procedure dbedtECF_CODIGO_ENTREGADORExit(Sender: TObject);
    procedure dbedtECF_CODIGO_TX_ENTREGAButtonClick(Sender: TObject);
    procedure dbedtECF_CODIGO_TX_ENTREGAExit(Sender: TObject);
    procedure btnIncluirColaboradorClick(Sender: TObject);
    procedure btnIncluirTaxaClick(Sender: TObject);
    procedure btnAlterarColaboradorClick(Sender: TObject);
    procedure btnAlterarTaxaClick(Sender: TObject);
    procedure dbedtECF_NFCE_SERIEButtonClick(Sender: TObject);
    procedure dbedtECF_COMIDA_KGButtonClick(Sender: TObject);
    procedure dbedtECF_COMIDA_KGExit(Sender: TObject);
    procedure dbedtECF_CAIXAButtonClick(Sender: TObject);
    procedure dbedtECF_TABELA_PRECOButtonClick(Sender: TObject);
    procedure dbedtECF_NFCE_SERIEChange(Sender: TObject);
    procedure pgcTipoImpressaoChange(Sender: TObject);
    procedure btnArquivoCozinhaClick(Sender: TObject);
    procedure dbedtECF_ITEM_KGButtonClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
    procedure HabilitaDesabilitaConfiguracao;
    procedure AjustarControlesTela;
    procedure GravarIni(pLocal: string = '');
    procedure GravarIniNFCe;
    procedure GravarConfigOrcamento();
    procedure CriarListaArquivos;
    procedure CriarArquivoAux;
    procedure CarregarDadosCliente();
    procedure MontaEtiquetaBalanca();
    procedure TestarConfiguracaoBalanca();
    procedure BuscaPesoBalanca();
    procedure PodeLiberarConexaoBalanca();
    function ValidarCampos(var mensagem: string): Boolean;
    procedure CarregarListaImpressoras();

    procedure CarregarDadosEntregador();
    procedure CarregarDadosTaxaEntrega();
    procedure CarregarDadosGrupo;
    procedure CarregarDadosCaixaPadrao();

  public
    { Public declarations }
  end;

var
  frmManOrcamentoConfig: TfrmManOrcamentoConfig;
  vAcaoPgto: string;
  vEcfConectado: Boolean;

implementation

{$R *.dfm}

uses UDMECF, UClassGlobal, UClassECF, UDMAuditoria, UClassEmpresa, UDMEmpresa,
     UManCliente, UDMCliente, UntPesquisar, UClassCliente, UDMOrcamentoConfig, UClassOrcamentoConfig, UClassColaborador,
     UDMColaborador, UDMTaxaEntrega, UClassTaxaEntrega, UManColaborador, UManTaxaEntrega, UDMProdGrupo, UClassProdGrupo, UDMCaixa, UClassCaixa,
     UClassTabelaPreco, UDMTabelaPreco, UClassProduto, UDMProduto;

procedure TfrmManOrcamentoConfig.AjustarControlesTela;
begin
  vEcfConectado    := False;
  pnlDados.Enabled := True;
  pgcManutencao.ActivePage := tsDadosPrincipais;
  pgcECF.ActivePage := tsConfiguracao;

  if (Acao = 'V') then
  begin
     grpECF.Enabled := False;
     pnlConfiguracao.Enabled := False;
     pnlBalanca.Enabled := False;
     pnlRestaurante.Enabled := False;
     pnlImpressao03.Enabled := False;
  end
  else
    pnlDadosPrincipais.Enabled := (Acao = 'I') or (Acao = 'A');

  if ((Acao = 'I') or (Acao = 'A')) then
    HabilitaDesabilitaConfiguracao;

  //Carrego a lista das impressoras do windows, uso no orçamento
  CarregarListaImpressoras;

  CarregarDadosEntregador;
  CarregarDadosTaxaEntrega;
  CarregarDadosCaixaPadrao;

  //Abrir pesquisa unidade de medida
  UClassOrcamentoConfig.AbrirQueryPesquisaUnidadeMedida();
  //Abrir unidade fracionado
  UClassOrcamentoConfig.AbrirQueryListaUnidadeFracionada(DMOrcamentoConfig.fdqryTB_ECFECF_ID.AsInteger);
  //Atualiza Status conectado ou desconectado
  imgOffLine.Visible := True;
  imgOnline.Visible  := False;
  lblStatusConectado.Caption := 'Desconectado';
  // Habilitar aba de auditoria se Usuário tiver acesso ao formulário de Movimentação de Auditoria
  tsAuditoria.TabVisible := TGlobal.GetInstance.HabilitarFuncoesForm('act_Mov_Auditoria').pNomeAcao <> EmptyStr;

  //Só libero quando conecta no ECF
  if ((Acao = 'I') or (Acao = 'A')) then
  begin
    btnConfirmar.Enabled := False;
    PodeLiberarConexaoBalanca;
    if (DMOrcamentoConfig.fdqryTB_ECFECF_IMPRIMIR_PRINT_MODE.AsString = EmptyStr) then
      DMOrcamentoConfig.fdqryTB_ECFECF_IMPRIMIR_PRINT_MODE.AsString := '0';
  end;

end;

procedure TfrmManOrcamentoConfig.BitBtn1Click(Sender: TObject);
begin
  inherited;
  if dlgOpenPicPicture.Execute then
    DMOrcamentoConfig.fdqryTB_ECFECF_ARQUIVO_PAINEL_SENHA.AsString := Copy(dlgOpenPicPicture.FileName, 1, 255);
end;

procedure TfrmManOrcamentoConfig.btnAlterarClienteClick(Sender: TObject);
var
  vAberturaCliente: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMOrcamentoConfig.fdqryTB_ECFECF_CODIGO_CONSUMIDOR.AsInteger > 0))then
    Exit;
  vAberturaCliente.pInteger01 := DMOrcamentoConfig.fdqryTB_ECFECF_CODIGO_CONSUMIDOR.AsInteger;
  try
    FrmManCliente := TFrmManCliente.Create(Self, 'A', vAberturaCliente);
    FrmManCliente.ShowModal;
  finally
    FrmManCliente.Release;
    dbcbbECF_CODIGO_CONSUMIDOR.SetFocus;
  end;
end;

procedure TfrmManOrcamentoConfig.btnAlterarColaboradorClick(Sender: TObject);
var
  vAberturaColaborador: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMOrcamentoConfig.fdqryTB_ECFECF_CODIGO_ENTREGADOR.AsInteger > 0))then
    Exit;
  vAberturaColaborador.pInteger01 := DMOrcamentoConfig.fdqryTB_ECFECF_CODIGO_ENTREGADOR.AsInteger;
  try
    FrmManColaborador := TFrmManColaborador.Create(Self, 'A', vAberturaColaborador);
    FrmManColaborador.ShowModal;
  finally
    FrmManColaborador.Release;
  end;
  CarregarDadosEntregador;
end;

procedure TfrmManOrcamentoConfig.btnAlterarTaxaClick(Sender: TObject);
var
  vAberturaTaxa: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMOrcamentoConfig.fdqryTB_ECFECF_CODIGO_TX_ENTREGA.AsInteger > 0))then
    Exit;
  vAberturaTaxa.pInteger01 := DMOrcamentoConfig.fdqryTB_ECFECF_CODIGO_TX_ENTREGA.AsInteger;
  try
    frmManTaxaEntrega := TfrmManTaxaEntrega.Create(Self, 'A', vAberturaTaxa);
    frmManTaxaEntrega.ShowModal;
  finally
    frmManTaxaEntrega.Release;
  end;
  CarregarDadosTaxaEntrega;
end;

procedure TfrmManOrcamentoConfig.btnArquivoClick(Sender: TObject);
begin
  inherited;
  if dlgOpenPicPicture.Execute then
    DMOrcamentoConfig.fdqryTB_ECFECF_ARQUIVO_IMPRESSAO.AsString := Copy(dlgOpenPicPicture.FileName, 1, 255);
end;

procedure TfrmManOrcamentoConfig.btnArquivoCozinhaClick(Sender: TObject);
begin
  inherited;
  if dlgOpenPicPicture.Execute then
    DMOrcamentoConfig.fdqryTB_ECFECF_ARQUIVO_IMPRESSAO_COZINHA.AsString := Copy(dlgOpenPicPicture.FileName, 1, 255);
end;

procedure TfrmManOrcamentoConfig.btnCaminhoBinaClick(Sender: TObject);
begin
  inherited;
  if dlgOpenBina.Execute then
    DMOrcamentoConfig.fdqryTB_ECFECF_CAMINHO_BINA.AsString := Copy(dlgOpenBina.FileName, 1, 2000);
end;

procedure TfrmManOrcamentoConfig.btnCaminhoImagemClick(Sender: TObject);
begin
  inherited;
  if dlgOpenPicPicture.Execute then
    DMOrcamentoConfig.fdqryTB_ECFECF_CAMINHO_IMAGENS.AsString := ExtractFileName(dlgOpenPicPicture.Filename);
end;

procedure TfrmManOrcamentoConfig.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' no ECF?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassOrcamentoConfig.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOrcamentoConfig.fdqryTB_ECF), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManOrcamentoConfig.btnConectarClick(Sender: TObject);
var
  vConectado : boolean;
  vFile : TextFile;
  vArquivoIni : TIniFile;
begin
  inherited;
  DMOrcamentoConfig.ECFImpressora.Desativar;
  DMOrcamentoConfig.ECFImpressora.Porta := DMOrcamentoConfig.fdqryTB_ECFECF_PORTA.AsString;
  DMOrcamentoConfig.ECFImpressora.Modelo := TACBrECFModelo(DMOrcamentoConfig.fdqryTB_ECFECF_MODELO.AsInteger);
  dbedtECF_MENSAGEM_CUPOM.SetFocus;
  imgOffLine.Visible := False;
  imgOnline.Visible  := True;
  vEcfConectado      := True;
  lblStatusConectado.Caption := 'Conectado';
  btnConectar.Enabled := False;

  //Só libero pois está conectado no ECF
  btnConfirmar.Enabled := True;

  HabilitaDesabilitaConfiguracao;

  DMOrcamentoConfig.fdqryTB_ECFECF_NUMERO_SERIE.AsString := DMOrcamentoConfig.ECFImpressora.NumSerie;
  DMOrcamentoConfig.fdqryTB_ECFECF_MARCA.AsString := DMOrcamentoConfig.ECFImpressora.SubModeloECF;

  if (DMOrcamentoConfig.fdqryTB_ECFECF_NUMERO_CX.AsString = EmptyStr) then
    DMOrcamentoConfig.fdqryTB_ECFECF_NUMERO_CX.AsString := DMOrcamentoConfig.ECFImpressora.NumECF;

  if (DMOrcamentoConfig.fdqryTB_ECFECF_PRECO_PADRAO.AsString = EmptyStr) then
    DMOrcamentoConfig.fdqryTB_ECFECF_PRECO_PADRAO.AsString := 'V';

  if (DMOrcamentoConfig.fdqryTB_ECFECF_MOSTRAR_QUAL_ESTOQUE.AsString = EmptyStr) then
    DMOrcamentoConfig.fdqryTB_ECFECF_MOSTRAR_QUAL_ESTOQUE.AsString := 'T';

  if (DMOrcamentoConfig.fdqryTB_ECFECF_NFCE.AsString = EmptyStr) then
  DMOrcamentoConfig.fdqryTB_ECFECF_NFCE.AsString := 'N';
end;

procedure TfrmManOrcamentoConfig.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o ECF?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassOrcamentoConfig.FinalizarCadastro('CON', Acao);
    if (Acao <> 'E') and (Acao <> 'V') then
    begin
      GravarIni;
    end;
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOrcamentoConfig.fdqryTB_ECF), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManOrcamentoConfig.btnExcluirCodBarrasClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'E')and (MessageDlg('Deseja excluir a Unidade?', mtConfirmation, mbYesNo, 0) = mrNo)) then
      Exit;
    UClassOrcamentoConfig.ExcluirUnidadeFracionada(DMOrcamentoConfig.fdqryTB_ECFECF_ID.AsInteger,
                                                   DMOrcamentoConfig.fdqryLISTA_UN_FRACIONADAUNF_UNIDADE.AsString);
    DMOrcamentoConfig.fdqryLISTA_UN_FRACIONADA.Refresh;
    MessageDlg('Unidade excluída com Sucesso!', mtInformation, [mbOk], 0);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOrcamentoConfig.fdqryLISTA_UN_FRACIONADA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManOrcamentoConfig.btnIncluirClienteClick(Sender: TObject);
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
    dbcbbECF_CODIGO_CONSUMIDOR.SetFocus;
  end;
  // Comita Transação Cliente para gravar no banco
  // e não dar erro de chave estrangeira ao gravar Recebimento
  if (DMCliente.fdtrnsCliente.Active) then
    DMCliente.fdtrnsCliente.CommitRetaining;
end;

procedure TfrmManOrcamentoConfig.btnIncluirCodBarrasClick(Sender: TObject);
var
  vProduto: string;
begin
  inherited;
  if (cbbUnidade.Text = EmptyStr) then
    Exit;
  try
    try
      vProduto := UClassOrcamentoConfig.VerificaUnidadeFracionada(DMOrcamentoConfig.fdqryTB_ECFECF_ID.AsInteger, cbbUnidade.Text);
      if (vProduto <> EmptyStr)  then
        raise Exception.Create('Unidade já cadastrada. Tente outra.');
      UClassOrcamentoConfig.IncluirUnidadeFracionada(DMOrcamentoConfig.fdqryTB_ECFECF_ID.AsInteger, cbbUnidade.Text);
      //MessageDlg('Unidade incluída com Sucesso!', mtInformation, [mbOk], 0);
      DMOrcamentoConfig.fdqryLISTA_UN_FRACIONADA.Refresh;
      cbbUnidade.Text := EmptyStr;
    except
      on E : Exception do
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOrcamentoConfig.fdqryLISTA_UN_FRACIONADA), mtWarning, [mbOK], 0);
      end;
    end;
  finally
    cbbUnidade.SetFocus;
  end;
end;

procedure TfrmManOrcamentoConfig.btnIncluirColaboradorClick(Sender: TObject);
var
  vAberturaColaborador: TParametro;
begin
  inherited;
  vAberturaColaborador.pInteger01 := 0;
  try
    FrmManColaborador := TFrmManColaborador.Create(Self, 'I', vAberturaColaborador);
    FrmManColaborador.ShowModal;
  finally
    FrmManColaborador.Release;
  end;
end;

procedure TfrmManOrcamentoConfig.btnIncluirTaxaClick(Sender: TObject);
var
  vAberturaTaxa: TParametro;
begin
  inherited;
  vAberturaTaxa.pInteger01 := 0;
  try
    frmManTaxaEntrega := TfrmManTaxaEntrega.Create(Self, 'I', vAberturaTaxa);
    frmManTaxaEntrega.ShowModal;
  finally
    frmManTaxaEntrega.Release;
  end;
end;

procedure TfrmManOrcamentoConfig.btnLerPesoClick(Sender: TObject);
begin
  inherited;
  if (btnLerPeso.Enabled) then
    BuscaPesoBalanca;
end;

procedure TfrmManOrcamentoConfig.btnPromissoriaClick(Sender: TObject);
begin
  inherited;
  if dlgOpenPicPicture.Execute then
    DMOrcamentoConfig.fdqryTB_ECFECF_ARQUIVO_PROMISSORIA.AsString := Copy(dlgOpenPicPicture.FileName, 1, 255);
end;

procedure TfrmManOrcamentoConfig.btnSansupClick(Sender: TObject);
begin
  inherited;
  if dlgOpenPicPicture.Execute then
    DMOrcamentoConfig.fdqryTB_ECFECF_ARQUIVO_SAN_SUP.AsString := Copy(dlgOpenPicPicture.FileName, 1, 255);
end;

procedure TfrmManOrcamentoConfig.btnTestarBalancaClick(Sender: TObject);
begin
  inherited;
  if (btnTestarBalanca.Enabled) then
    TestarConfiguracaoBalanca;
end;

procedure TfrmManOrcamentoConfig.BuscaPesoBalanca;
var
  vValid: Integer;
  vPeso: Double;
  vResposta: string;
begin
   vPeso := DMOrcamentoConfig.ECFBalanca.LePeso(2000);
   if vPeso > 0 then
   begin
      edtPeso.Text := FormatFloat('###,0.000', vPeso);
      lblPesoTeste.Caption := 'Leitura OK.';
   end
   else
    begin
      vValid := Trunc(DMOrcamentoConfig.ECFBalanca.UltimoPesoLido);
      case vValid of
         0 : lblPesoTeste.Caption := 'Coloque o produto' + sLineBreak + 'sobre a Balança.' ;
        -1 : lblPesoTeste.Caption := 'Peso Instável.'  + sLineBreak + 'Tente Nova Leitura.' ;
        -2 : lblPesoTeste.Caption := 'Peso Negativo.' ;
        -9 : lblPesoTeste.Caption := 'Balança não encontrada.' + sLineBreak + 'Desligada ou não conectada.' ;
       -10 : lblPesoTeste.Caption := 'Sobrepeso.' ;
      end;
    end ;
end;

procedure TfrmManOrcamentoConfig.CarregarDadosCaixaPadrao;
var
  vCaixa: TCaixa;
begin
  if (dbedtECF_CAIXA.Text = EmptyStr) then
  begin
    edtCaixaPadrao.Clear;
    Exit;
  end;
  vCaixa := UClassCaixa.RetornaDadosCaixa(DMOrcamentoConfig.fdqryTB_ECFECF_CAIXA.AsInteger);
  try
    if (vCaixa.PCaxId = 0) then
    begin
      MessageDlg('Caixa não encontrada, verifique!', mtWarning, [mbOk], 0);
      dbedtECF_CAIXA.Clear;
      dbedtECF_CAIXA.SetFocus;
      Exit;
    end;
    edtCaixaPadrao.Text := vCaixa.PCaxNome;
  finally
    FreeAndNil(vCaixa);
  end;
end;

procedure TfrmManOrcamentoConfig.CarregarDadosCliente;
Var
  objCliente : TCliente;
begin
  objCliente := TCliente.Create;
  try
    if (not (DMOrcamentoConfig.fdqryTB_ECFECF_CODIGO_CONSUMIDOR.AsInteger > 0)) then
      exit;
    //Carregando o objeto cliente;
    objCliente := UClassCliente.RetornarDadosCliente(DMOrcamentoConfig.fdqryTB_ECFECF_CODIGO_CONSUMIDOR.AsInteger);
    {Caso não encontrar CLIENTE para o ID informado}
    if (objCliente.CliId = 0) then
    begin
      MessageDlg('Não existe Cliente cadastrado para o ID informado', mtWarning, [mbOK], 0);
      dbcbbECF_CODIGO_CONSUMIDOR.Clear;
      dbcbbECF_CODIGO_CONSUMIDOR.SetFocus;
      Exit;
    end;
  finally
    objCliente.Free;
  end;
end;

procedure TfrmManOrcamentoConfig.CarregarDadosEntregador;
var
  vColaborador : TColaborador;
begin
  if not(DMOrcamentoConfig.fdqryTB_ECFECF_CODIGO_ENTREGADOR.AsInteger > 0) then
    Exit;
  vColaborador := UClassColaborador.RetornarDadosColaborador(DMOrcamentoConfig.fdqryTB_ECFECF_CODIGO_ENTREGADOR.AsInteger);
  edtNomeColaborador.Text := vColaborador.ColNome;
  if (Acao = 'I') or (Acao = 'A') then
  begin
    if (vColaborador.ColId = 0) then
    begin
      DMOrcamentoConfig.fdqryTB_ECFECF_CODIGO_ENTREGADOR.Clear;
      edtNomeColaborador.Clear;
      raise Exception.Create('Colaborador informado não existe.');
    end;
    if (vColaborador.ColStatus = 'I') then
    begin
      DMOrcamentoConfig.fdqryTB_ECFECF_CODIGO_ENTREGADOR.Clear;
      edtNomeColaborador.Clear;
      raise Exception.Create('Colaborador INATIVO não pode ser informado.');
    end;
  end;
end;

procedure TfrmManOrcamentoConfig.CarregarDadosGrupo;
var
  vProdGrupo: TProdGrupo;
begin
  vProdGrupo := UClassProdGrupo.RetornaDadosGrupo(StrToInt(dbedtECF_COMIDA_KG.Text));
  try
    if (vProdGrupo.PGruId = 0) then
    begin
      dbedtECF_COMIDA_KG.Clear;
      dbedtECF_COMIDA_KG.SetFocus;
      raise Exception.Create('Grupo informado não existe.');
    end;
  finally
    FreeAndNil(vProdGrupo);
  end;
end;

procedure TfrmManOrcamentoConfig.CarregarDadosTaxaEntrega;
var
  vTaxaEntrega : TTaxaEntrega;
begin
  edtDescricaoTaxa.Clear;
  if not(DMOrcamentoConfig.fdqryTB_ECFECF_CODIGO_TX_ENTREGA.AsInteger > 0) then
    Exit;
  vTaxaEntrega := UClassTaxaEntrega.RetornaDadosTaxaEntrega(DMOrcamentoConfig.fdqryTB_ECFECF_CODIGO_TX_ENTREGA.AsInteger);
  edtDescricaoTaxa.Text := vTaxaEntrega.TxeDescricao;
  if (Acao = 'I') or (Acao = 'A') then
  begin
    if (vTaxaEntrega.TxeId = 0) then
    begin
      DMOrcamentoConfig.fdqryTB_ECFECF_CODIGO_TX_ENTREGA.Clear;
      edtNomeColaborador.Clear;
      raise Exception.Create('Taxa Entrega informada não existe.');
    end;
    if (vTaxaEntrega.TxeStatus = 'I') then
    begin
      DMOrcamentoConfig.fdqryTB_ECFECF_CODIGO_TX_ENTREGA.Clear;
      edtDescricaoTaxa.Clear;
      raise Exception.Create('Taxa Entrega INATIVO não pode ser informado.');
    end;
  end;
end;

procedure TfrmManOrcamentoConfig.CarregarListaImpressoras;
var
  vImpWindows: Integer;
begin
  //Busco as impressoras do sistema
  For vImpWindows := 0 to Printer.Printers.Count-1 do
  begin
    dbcbbECF_ORCAMENTO_PORTA_REDE.Items.Add(Printer.Printers[vImpWindows]);
    dbcbbECF_ORCAMENTO_PORTA_REDE.Values.Add(Printer.Printers[vImpWindows]);

    dbcbbECF_ORCAMENTO_PORTA_REDE1.Items.Add(Printer.Printers[vImpWindows]);
    dbcbbECF_ORCAMENTO_PORTA_REDE1.Values.Add(Printer.Printers[vImpWindows]);

    dbcbbECF_ORCAMENTO_PORTA_REDE2.Items.Add(Printer.Printers[vImpWindows]);
    dbcbbECF_ORCAMENTO_PORTA_REDE2.Values.Add(Printer.Printers[vImpWindows]);

    cbbImpressoraPadrao.Items.Add(Printer.Printers[vImpWindows]);
    cbbImpressoraPadraoSangria.Items.Add(Printer.Printers[vImpWindows]);
    cbbImpressoraPadraoPromissoria.Items.Add(Printer.Printers[vImpWindows]);
    cbbImpressoraPadraoCozinha.Items.Add(Printer.Printers[vImpWindows]);
    cbbImpressoraPainelSenha.Items.Add(Printer.Printers[vImpWindows]);
  end;
end;

procedure TfrmManOrcamentoConfig.cbbECF_SOFT_HOUSEPropertiesChange(Sender: TObject);
begin
  inherited;
  HabilitaDesabilitaConfiguracao;
end;

procedure TfrmManOrcamentoConfig.chckECF_TIPO_PROMISSORIAClick(Sender: TObject);
begin
  inherited;
  HabilitaDesabilitaConfiguracao;
end;

procedure TfrmManOrcamentoConfig.chckECF_TIPO_PROMISSORIAExit(Sender: TObject);
begin
  inherited;
  HabilitaDesabilitaConfiguracao;
end;

procedure TfrmManOrcamentoConfig.chck1PropertiesChange(Sender: TObject);
begin
  inherited;
  HabilitaDesabilitaConfiguracao;
end;

procedure TfrmManOrcamentoConfig.CriarArquivoAux;
var
  ArquivoAux: TextFile;
  CaminhoAux: String;
begin
  //Crio a pasta ECF se não existir
  //if not DirectoryExists(ExtractFilePath(Application.ExeName) + '\ECF\') then
  //  ForceDirectories(ExtractFilePath(Application.ExeName) + '\ECF\');
  //Informo o caminho
  CaminhoAux := (ExtractFilePath(Application.ExeName) + 'AAX.TXT');
  //Se existir eu deleto
  if FileExists(CaminhoAux) then
    DeleteFile(CaminhoAux);
  //Verifico se existe, se não, crio o arquivo
  if not(FileExists(CaminhoAux)) then
  begin
    AssignFile(ArquivoAux, CaminhoAux);
    Rewrite(ArquivoAux);
    CloseFile(ArquivoAux);
  end;
end;

procedure TfrmManOrcamentoConfig.CriarListaArquivos;
var
  ArquivoLista: TextFile;
  CaminhoLista: String;
begin
  //Crio a pasta ECF se não existir
  if not DirectoryExists(ExtractFilePath(Application.ExeName) + '\ECF\') then
    ForceDirectories(ExtractFilePath(Application.ExeName) + '\ECF\');
  //Informo o caminho
  CaminhoLista := (ExtractFilePath(Application.ExeName) + 'ECF\ListaArquivos.TXT');
  //Se existir eu deleto
  if FileExists(CaminhoLista) then
    DeleteFile(CaminhoLista);
  //Verifico se existe, se não, crio o arquivo
  if not(FileExists(CaminhoLista)) then
  begin
    AssignFile(ArquivoLista, CaminhoLista);
    Rewrite(ArquivoLista);
    CloseFile(ArquivoLista);
  end;
end;

procedure TfrmManOrcamentoConfig.dbcbbECF_BAL_MODELOChange(Sender: TObject);
begin
  inherited;
  PodeLiberarConexaoBalanca;
end;

procedure TfrmManOrcamentoConfig.dbcbbECF_BAL_MODELOExit(Sender: TObject);
begin
  inherited;
  PodeLiberarConexaoBalanca;
end;

procedure TfrmManOrcamentoConfig.dbcbbECF_BAL_PORTAChange(Sender: TObject);
begin
  inherited;
  PodeLiberarConexaoBalanca;
end;

procedure TfrmManOrcamentoConfig.dbcbbECF_BAL_PORTAExit(Sender: TObject);
begin
  inherited;
  PodeLiberarConexaoBalanca;
end;

procedure TfrmManOrcamentoConfig.dbcbbECF_CODIGO_CONSUMIDORButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassCliente.RetornaQueryPesquisa, 800, 600);
  FrmPesquisar.Caption := Self.Caption + 'Clientes';
  try
    if frmPesquisar.ShowModal = mrOk then
    begin
      DMOrcamentoConfig.fdqryTB_ECFECF_CODIGO_CONSUMIDOR.AsInteger := DMCliente.fdqryPESQUISA_CLIENTECLI_ID.AsInteger;
      CarregarDadosCliente;
    end;
  finally
    FrmPesquisar.Release;
    UClassCliente.FecharQueryPesquisa;
  end;
end;

procedure TfrmManOrcamentoConfig.dbcbbECF_CODIGO_CONSUMIDORExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCliente;
    HabilitaDesabilitaConfiguracao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManOrcamentoConfig.dbcbbECF_MODELO_IMPRESSAOChange(Sender: TObject);
begin
  inherited;
  HabilitaDesabilitaConfiguracao;
end;

procedure TfrmManOrcamentoConfig.dbcbbECF_ORCAMENTO_IMP_BOBINAChange(Sender: TObject);
begin
  inherited;
  HabilitaDesabilitaConfiguracao;
end;

procedure TfrmManOrcamentoConfig.dbcbbECF_ORCAMENTO_TIPO_FOLHAChange(Sender: TObject);
begin
  inherited;
  HabilitaDesabilitaConfiguracao;
end;

procedure TfrmManOrcamentoConfig.dbedtECF_NFCE_SERIEButtonClick(Sender: TObject);
begin
  inherited;
  if (DMOrcamentoConfig.fdqryTB_ECFECF_NFCE_SERIE.AsString = EmptyStr) then
    DMOrcamentoConfig.fdqryTB_ECFECF_NFCE_SERIE.AsInteger := UClassOrcamentoConfig.SequencialNFCeSerie;
end;

procedure TfrmManOrcamentoConfig.dbedtECF_NFCE_SERIEChange(Sender: TObject);
begin
  inherited;
  if (dbedtECF_NFCE_SERIE.Text = EmptyStr) then
  begin
    chckECF_TROCA_EMISSAO_AUTOMATICA.Enabled := False;
    chckECF_TROCA_EMISSAO_AUTOMATICA.Checked := False;
  end
  else
    chckECF_TROCA_EMISSAO_AUTOMATICA.Enabled := True;
end;

procedure TfrmManOrcamentoConfig.dbedtECF_TABELA_PRECOButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassTabelaPreco.RetornarQueryPesquisa, 890, 600);
  FrmPesquisar.Caption := Self.Caption + 'Tabela de Preço';
  try
    if frmPesquisar.ShowModal = mrOk then
    begin
      DMOrcamentoConfig.fdqryTB_ECFECF_TABELA_PRECO.AsInteger := DMTabelaPreco.fdqryPESQUISA_TABELA_PRECOTBP_ID.AsInteger;
    end;
  finally
    FrmPesquisar.Release;
    UClassTabelaPreco.FecharQueryPesquisa;
  end;
end;

procedure TfrmManOrcamentoConfig.dbedtECF_BAL_CODIGOChange(Sender: TObject);
begin
  inherited;
  MontaEtiquetaBalanca;
end;

procedure TfrmManOrcamentoConfig.dbedtECF_BAL_CODIGOExit(Sender: TObject);
begin
  inherited;
  MontaEtiquetaBalanca;
end;

procedure TfrmManOrcamentoConfig.dbedtECF_BAL_TAMANHOChange(Sender: TObject);
begin
  inherited;
  MontaEtiquetaBalanca;
end;

procedure TfrmManOrcamentoConfig.dbedtECF_BAL_TAMANHOExit(Sender: TObject);
begin
  inherited;
  MontaEtiquetaBalanca;
end;

procedure TfrmManOrcamentoConfig.dbedtECF_CAIXAButtonClick(Sender: TObject);
begin
  inherited;
  try
    UClassCaixa.AbrirQueryLista;
    FrmPesquisar := TFrmPesquisar.Create(Self, DMCaixa.fdqryLISTA_CAIXA, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Caixas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMOrcamentoConfig.fdqryTB_ECFECF_CAIXA.AsInteger := DMCaixa.fdqryLISTA_CAIXACAX_ID.AsInteger;
      CarregarDadosCaixaPadrao;
      dbedtECF_CAIXA.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassCaixa.FecharQueryLista;
  end;
end;

procedure TfrmManOrcamentoConfig.dbedtECF_CAMINHO_IMAGENSButtonClick(
  Sender: TObject);
begin
  inherited;
  if (JvSelectDirectory1.Execute) then
    DMOrcamentoConfig.fdqryTB_ECFECF_CAMINHO_IMAGENS.AsString :=  JvSelectDirectory1.Directory;
end;

procedure TfrmManOrcamentoConfig.dbedtECF_CODIGO_ENTREGADORButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassColaborador.RetornaQueryPesquisa(), 830, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Colaborador';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMOrcamentoConfig.fdqryTB_ECFECF_CODIGO_ENTREGADOR.AsString := DMColaborador.fdqryPESQUISA_COLABORADORCOL_ID.AsString;
        CarregarDadosEntregador;
      end;
      dbedtECF_CODIGO_ENTREGADOR.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassColaborador.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManOrcamentoConfig.dbedtECF_CODIGO_ENTREGADORExit(
  Sender: TObject);
begin
  inherited;
 try
    CarregarDadosEntregador;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TfrmManOrcamentoConfig.dbedtECF_CODIGO_TX_ENTREGAButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassTaxaEntrega.RetornarQueryPesquisa(), 560, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Taxa de Entrega';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMOrcamentoConfig.fdqryTB_ECFECF_CODIGO_TX_ENTREGA.AsString := DMTaxaEntrega.fdqryPESQUISA_TAXA_ENTREGATXE_ID.AsString;
        CarregarDadosTaxaEntrega;
      end;
      dbedtECF_CODIGO_TX_ENTREGA.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassColaborador.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManOrcamentoConfig.dbedtECF_CODIGO_TX_ENTREGAExit(
  Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCaixaPadrao;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TfrmManOrcamentoConfig.dbedtECF_COMIDA_KGButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMProdGrupo.fdqryLISTA_GRUPO, 740, 600);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Grupo de Produtos';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      dbedtECF_COMIDA_KG.Text := DMProdGrupo.fdqryLISTA_GRUPOPGRU_ID.AsString;
      CarregarDadosGrupo;
      dbedtECF_COMIDA_KG.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TfrmManOrcamentoConfig.dbedtECF_COMIDA_KGExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosGrupo;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManOrcamentoConfig.dbedtECF_ITEM_KGButtonClick(Sender: TObject);
begin
  inherited;
  // Tirei Try Except para não disparar erro ao lançar manualmente item da nota  ass: Diego
  try
    UClassProduto.FiltrarQueryPesquisaProduto(EmptyStr, False);
    Application.CreateForm(TFrmPesquisarProdutos, FrmPesquisarProdutos);
    try
      FrmPesquisarProdutos.vTipoEstoque := 'F';
      if (FrmPesquisarProdutos.ShowModal = mrOk) then
      begin
        dbedtECF_ITEM_KG.Text := DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUEPRD_ID.AsString;
      end
      else
        dbedtECF_ITEM_KG.SetFocus;
    finally
      FrmPesquisarProdutos.Release;
      UClassProduto.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManOrcamentoConfig.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  //Desativar impressora
  DMOrcamentoConfig.ECFImpressora.Desativar;
  //Fechar auditoria
  if (DMAuditoria.fdqryAUDITORIA_REGISTRO.Active) then
    DMAuditoria.fdqryAUDITORIA_REGISTRO.Close;
end;

procedure TfrmManOrcamentoConfig.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Acao = 'I') or (Acao = 'A') then
  begin
    if (pgcECF.ActivePage = tsConfiguracao) then
    begin
      if (Key = VK_F2) then
        btnConectar.Click;
    end
    else
    if (pgcECF.ActivePage = tsBalanca) then
    begin
      if (Key = VK_F2) then
        btnTestarBalanca.Click;
      if (Key = VK_F3) then
        btnLerPeso.Click;
    end;
  end;
end;

procedure TfrmManOrcamentoConfig.FormShow(Sender: TObject);
var
  I : TACBrBALModelo ;
  ArqINI: string;
  ArquivoINI : TIniFile;
begin
  inherited;
  try
    UClassOrcamentoConfig.IniciarCadastro(Acao, ParametroAbertura);
    AjustarControlesTela();
    if (Acao = 'I') then
      dbedtECF_NFCE_SERIE.SetFocus;

    if (Acao = 'A') then
      dbedtECF_DESCRICAO.SetFocus;

   if (DMOrcamentoConfig.fdqryTB_ECFECF_DELIVERY.AsString = 'S') then
      ArqINI := ExtractFilePath(Application.ExeName) + 'ECF\' + TGlobal.GetInstance.EmpCnpj + '\ConfiguraDEL.Ini'
    else
      ArqINI := ExtractFilePath(Application.ExeName) + 'ECF\' + TGlobal.GetInstance.EmpCnpj + '\ConfiguraORC.Ini';

    ArquivoINI := TIniFile.Create(ArqINI);

    try
      cbbImpressoraPadrao.Text := ArquivoINI.ReadString('ECF', 'Impressora Padrão', cbbImpressoraPadrao.Text);

//      if not(cbbImpressoraPadraoSangria.Text = EmptyStr) then
        cbbImpressoraPadraoSangria.Text := ArquivoINI.ReadString('ECF', 'Impressora Padrão Sangria', cbbImpressoraPadraoSangria.Text);
//      else
//        cbbImpressoraPadraoSangria.Text := cbbImpressoraPadrao.Text;

//      if not(cbbImpressoraPadraoPromissoria.Text = EmptyStr) then
        cbbImpressoraPadraoPromissoria.Text := ArquivoINI.ReadString('ECF', 'Impressora Padrão Promissoria', cbbImpressoraPadraoPromissoria.Text);
//      else
//        cbbImpressoraPadraoPromissoria.Text := cbbImpressoraPadrao.Text;

//      if not(cbbImpressoraPadraoCozinha.Text = EmptyStr) then
        cbbImpressoraPadraoCozinha.Text := ArquivoINI.ReadString('ECF', 'Impressora Padrão Cozinha', cbbImpressoraPadraoCozinha.Text);
//      else
//        cbbImpressoraPadraoCozinha.Text := cbbImpressoraPadrao.Text;

//      if not(cbbImpressoraPainelSenha.Text = EmptyStr) then
        cbbImpressoraPainelSenha.Text := ArquivoINI.ReadString('ECF', 'Impressora Painel Senha', cbbImpressoraPainelSenha.Text);
//      else
//        cbbImpressoraPainelSenha.Text := cbbImpressoraPadrao.Text;

    finally
      ArquivoINI.Free;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOrcamentoConfig.fdqryTB_ECF), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TfrmManOrcamentoConfig.GravarConfigOrcamento();
var
  ArquivoINI : TIniFile;
  CaminhoINI : String;
begin
  caminhoINI := ExtractFilePath(Application.ExeName) + 'Conf.INI';
  ArquivoINI := TIniFile.Create(caminhoINI);
  try
    try
      ArquivoINI.WriteString('ORCAMENTO', 'Ordem impressao', DMOrcamentoConfig.fdqryTB_ECFECF_ORDEM_IMPRESSAO.AsString);
      ArquivoINI.WriteString('ORCAMENTO', 'Tipo Impressao', DMOrcamentoConfig.fdqryTB_ECFECF_ORCAMENTO_IMP_BOBINA.AsString);
      ArquivoINI.WriteString('ORCAMENTO', 'Arquivo impressao', DMOrcamentoConfig.fdqryTB_ECFECF_ARQUIVO_IMPRESSAO.AsString);
      ArquivoINI.WriteString('ORCAMENTO', 'Arquivo promissoria', DMOrcamentoConfig.fdqryTB_ECFECF_ARQUIVO_PROMISSORIA.AsString);
      ArquivoINI.WriteString('ORCAMENTO', 'Arquivo Sangria Suprimento', DMOrcamentoConfig.fdqryTB_ECFECF_ARQUIVO_SAN_SUP.AsString);
      ArquivoINI.WriteString('ORCAMENTO', 'Mostrar Preview', DMOrcamentoConfig.fdqryTB_ECFECF_ORCAMENTO_MOSTRAR_PREVIEW.AsString);
      ArquivoINI.WriteString('ORCAMENTO', 'Mostrar Impressora', DMOrcamentoConfig.fdqryTB_ECFECF_ORCAMENTO_MOSTRAR_IMP.AsString);
      ArquivoINI.WriteString('ORCAMENTO', 'Imprimir ao Gravar', DMOrcamentoConfig.fdqryTB_ECFECF_IMPRIMIR_AO_GRAVAR.AsString);
      ArquivoINI.WriteString('ORCAMENTO', 'Imprimir Nome Empresa', DMOrcamentoConfig.fdqryTB_ECFECF_IMPRIMIR_NOME_EMPRESA.AsString);
    finally
      ArquivoINI.Free;
    end;
  except
    on E:Exception do
    begin
   	  raise Exception.Create('Erro ao configurar: ' + e.Message);
    end;
  end;
end;

procedure TfrmManOrcamentoConfig.GravarIni(pLocal: string = '');
  Var ArqINI : String ;
      INI : TIniFile ;
begin
  if not DirectoryExists(ExtractFilePath(Application.ExeName) + 'ECF\' + TGlobal.GetInstance.EmpCnpj) then
    MkDir(ExtractFilePath(Application.ExeName) + 'ECF\' + TGlobal.GetInstance.EmpCnpj);

  if (DMOrcamentoConfig.fdqryTB_ECFECF_DELIVERY.AsString = 'S') then
    ArqINI := ExtractFilePath(Application.ExeName) + 'ECF\' + TGlobal.GetInstance.EmpCnpj + '\ConfiguraDEL.Ini'
  else
    ArqINI := ExtractFilePath(Application.ExeName) + 'ECF\' + TGlobal.GetInstance.EmpCnpj + '\ConfiguraORC.Ini';

  INI := TIniFile.Create(ArqINI);
  try
     INI.WriteInteger('ECF','Ecf_ID',DMOrcamentoConfig.fdqryTB_ECFECF_ID.AsInteger);
     INI.WriteInteger('ECF','Modelo',DMOrcamentoConfig.fdqryTB_ECFECF_MODELO.AsInteger);
     INI.WriteString('ECF','Porta',DMOrcamentoConfig.fdqryTB_ECFECF_PORTA.AsString);
     INI.WriteInteger('ECF','TimeOut',DMOrcamentoConfig.fdqryTB_ECFECF_TIME_OUT.AsInteger);
     INI.WriteInteger('ECF','IntervaloAposComando',DMOrcamentoConfig.fdqryTB_ECFECF_INTERVALO.AsInteger);
     INI.WriteBool('ECF','TentarNovamente',False);
     INI.WriteBool('ECF','BloqueiaMouseTeclado',True);
     INI.WriteBool('ECF','ExibeMsgAguarde',False);
     INI.WriteBool('ECF','ArredondaPorQtd',False);
     INI.WriteBool('ECF','GavetaSinalInvertido',False);
     INI.WriteBool('ECF','DescricaoGrande',False);
     INI.WriteString('ECF','SerialParams', DMOrcamentoConfig.fdqryTB_ECFECF_VELOCIDADE.AsString);
     INI.WriteInteger('ECF','ConsumidorFinal',DMOrcamentoConfig.fdqryTB_ECFECF_CODIGO_CONSUMIDOR.AsInteger);
     INI.WriteInteger('ECF','Gaveta',DMOrcamentoConfig.fdqryTB_ECFECF_CODIGO_CONSUMIDOR.AsInteger);
     INI.WriteString('ECF','MensagemRodape',DMOrcamentoConfig.fdqryTB_ECFECF_MENSAGEM_CUPOM.AsString);
     INI.WriteInteger('ECF','Qtde_Max_Normal',DMOrcamentoConfig.fdqryTB_ECFECF_QTDE_MAX_INTEIRO.AsInteger);
     INI.WriteFloat('ECF','Qtde_Max_Fracao',DMOrcamentoConfig.fdqryTB_ECFECF_QTDE_MAX_FRACIONADO.AsCurrency);
     INI.WriteString('ECF','Vender_Item_Negativo',DMOrcamentoConfig.fdqryTB_ECFECF_VENDER_ESTOQUE_NEGATIVO.AsString);
     INI.WriteString('ECF','Imprimir_Debito_Cliente',DMOrcamentoConfig.fdqryTB_ECFECF_IMPRIMIR_DEBITO.AsString);
     INI.WriteString('ECF','Pedir_Vendedor',DMOrcamentoConfig.fdqryTB_ECFECF_IMPRIMIR_VENDEDOR.AsString);
     INI.WriteString('ECF','Pedir_Senha_Liberacao',DMOrcamentoConfig.fdqryTB_ECFECF_PEDIR_LIBERACAO.AsString);
     INI.WriteString('ECF','Permitir_Lançar_Cheque',DMOrcamentoConfig.fdqryTB_ECFECF_LANCAR_CHEQUE.AsString);
     INI.WriteString('ECF','Pedir_Liberacao_Parcelas_Prazo',DMOrcamentoConfig.fdqryTB_ECFECF_LIBERAR_PARCELA.AsString);
     INI.WriteString('ECF','Comprovante_Varias_Promissorias',DMOrcamentoConfig.fdqryTB_ECFECF_TIPO_PROMISSORIA.AsString);
     INI.WriteInteger('ECF','Comprovante_Qtde_Vias',DMOrcamentoConfig.fdqryTB_ECFECF_QTDE_VIAS_PRAZO.AsInteger);
     INI.WriteString('ECF','Abrir_Consulta_Com_Dados',DMOrcamentoConfig.fdqryTB_ECFECF_TIPO_CONSULTA.AsString);
     INI.WriteString('ECF','Qual_Estoque_Baixar',DMOrcamentoConfig.fdqryTB_ECFECF_QUAL_ESTOQUE_BAIXAR.AsString);
     INI.WriteString('ECF','Tipo_Pre_Venda', DMOrcamentoConfig.fdqryTB_ECFECF_PRE_VENDA.AsString);
     INI.WriteString('ECF','Impressora Padrão', cbbImpressoraPadrao.Text);
     INI.WriteString('ECF','Impressora Padrão Sangria', cbbImpressoraPadraoSangria.Text);
     INI.WriteString('ECF','Impressora Padrão Promissoria', cbbImpressoraPadraoPromissoria.Text);
     INI.WriteString('ECF','Impressora Padrão Cozinha', cbbImpressoraPadraoCozinha.Text);
     INI.WriteString('ECF','Impressora Painel Senha', cbbImpressoraPainelSenha.Text);

     // S - Somente venda - Tipo orçamento
     // P - Escolher produto apertando F12
     // D - Emitir NFC-e direto ao salvar o orçamento

     INI.WriteString('BALANCA','MONITORAR' , DMOrcamentoConfig.fdqryTB_ECFECF_BAL_MONITORAR.AsString);
     INI.WriteInteger('BALANCA','MODELO' , DMOrcamentoConfig.fdqryTB_ECFECF_BAL_MODELO.AsInteger);
     INI.WriteString('BALANCA','PORTA' , DMOrcamentoConfig.fdqryTB_ECFECF_BAL_PORTA.AsString);
     INI.WriteString('BALANCA','VELOCIDADE' , DMOrcamentoConfig.fdqryTB_ECFECF_BAL_VELOCIDADE.AsString);
     INI.WriteString('BALANCA','DATA' , DMOrcamentoConfig.fdqryTB_ECFECF_BAL_DATA.AsString);
     INI.WriteInteger('BALANCA','PARITY' , DMOrcamentoConfig.fdqryTB_ECFECF_BAL_PARITY.AsInteger);
     INI.WriteInteger('BALANCA','STOP' , DMOrcamentoConfig.fdqryTB_ECFECF_BAL_STOP.AsInteger);
     INI.WriteInteger('BALANCA','HANDSHAKE' , DMOrcamentoConfig.fdqryTB_ECFECF_BAL_HANDSHAKE.AsInteger);
     INI.WriteInteger('BALANCA','TIME_OUT' , DMOrcamentoConfig.fdqryTB_ECFECF_BAL_TIME_OUT.AsInteger);
     INI.WriteInteger('BALANCA','CODIGO' , DMOrcamentoConfig.fdqryTB_ECFECF_BAL_CODIGO.AsInteger);
     INI.WriteInteger('BALANCA','INICIO' , DMOrcamentoConfig.fdqryTB_ECFECF_BAL_INICIO.AsInteger);
     INI.WriteInteger('BALANCA','TAMANHO' , DMOrcamentoConfig.fdqryTB_ECFECF_BAL_TAMANHO.AsInteger);

     INI.WriteInteger('NFCE','Serie', DMOrcamentoConfig.fdqryTB_ECFECF_NFCE_SERIE.AsInteger);
  finally
     INI.Free ;
  end ;
end;

procedure TfrmManOrcamentoConfig.GravarIniNFCe;
Var ArqINI : String ;
    INI : TIniFile ;
begin
  ArqINI := ExtractFilePath(Application.ExeName) + 'ECF\' + TGlobal.GetInstance.EmpCnpj + '\ConfiguraNFCe.Ini';

  INI := TIniFile.Create(ArqINI);
  try
     INI.WriteInteger('NFCE','NFCE', DMOrcamentoConfig.fdqryTB_ECFECF_NFCE_SERIE.AsInteger);
  finally
     INI.Free ;
  end ;
end;

procedure TfrmManOrcamentoConfig.HabilitaDesabilitaConfiguracao;
begin
  pgcECF.Enabled := (DMOrcamentoConfig.fdqryTB_ECFECF_CODIGO_CONSUMIDOR.AsInteger > 0);

  pnlBalanca.Enabled := vEcfConectado;
  pnlImpressao03.Enabled := vEcfConectado;
  pnlRestaurante.Enabled := vEcfConectado;
  pnlDelivery.Enabled := vEcfConectado;
  pnlGaveta.Enabled := vEcfConectado;
  pnlSemijoias.Enabled := vEcfConectado;

  if ((DMOrcamentoConfig.fdqryTB_ECFECF_ORCAMENTO_IMP_BOBINA.AsString) = 'F') then
    pgcTipoImpressao.ActivePage := tsFastReport
  else
    pgcTipoImpressao.ActivePage := tsRdPrint;

  if (chckECF_TIPO_PROMISSORIA.Checked = True) then
    dbedtECF_QTDE_VIAS_PRAZO.Enabled := True
  else
    dbedtECF_QTDE_VIAS_PRAZO.Enabled := False;
end;

procedure TfrmManOrcamentoConfig.MontaEtiquetaBalanca;
begin
   //Verifico o tamanho do código
   if (DMOrcamentoConfig.fdqryTB_ECFECF_BAL_TAMANHO.AsInteger > 6) then
   begin
     DMOrcamentoConfig.fdqryTB_ECFECF_BAL_TAMANHO.AsInteger := 6;
     raise Exception.Create(TGlobal.GetInstance.UsuNome + ', tamanho não deve ser maior que 6(seis).');
   end;
   //Atualizo o código verificador
   lblVerificador.Caption := DMOrcamentoConfig.fdqryTB_ECFECF_BAL_CODIGO.AsString;
   //Pinto os label conforme o tamanho
   if (DMOrcamentoConfig.fdqryTB_ECFECF_BAL_TAMANHO.AsInteger > 0) then
   begin
      if (DMOrcamentoConfig.fdqryTB_ECFECF_BAL_TAMANHO.AsInteger >= 1) then
      begin
        lblCodigo1.Font.Color := clRed;
        lblCodigo1.Caption := 'X';
      end
      else
      begin
        lblCodigo1.Font.Color := clBlue;
        lblCodigo1.Caption := '9';
      end;

      if (DMOrcamentoConfig.fdqryTB_ECFECF_BAL_TAMANHO.AsInteger >= 2) then
      begin
        lblCodigo2.Font.Color := clRed;
        lblCodigo2.Caption := 'X';
      end
      else
      begin
        lblCodigo2.Font.Color := clBlue;
        lblCodigo2.Caption := '9';
      end;
      if (DMOrcamentoConfig.fdqryTB_ECFECF_BAL_TAMANHO.AsInteger >= 3) then
      begin
        lblCodigo3.Font.Color := clRed;
        lblCodigo3.Caption := 'X';
      end
      else
      begin
        lblCodigo3.Font.Color := clBlue;
        lblCodigo3.Caption := '9';
      end;
      if (DMOrcamentoConfig.fdqryTB_ECFECF_BAL_TAMANHO.AsInteger >= 4) then
      begin
        lblCodigo4.Font.Color := clRed;
        lblCodigo4.Caption := 'X';
      end
      else
      begin
        lblCodigo4.Font.Color := clBlue;
        lblCodigo4.Caption := '9';
      end;
      if (DMOrcamentoConfig.fdqryTB_ECFECF_BAL_TAMANHO.AsInteger >= 5) then
      begin
        lblCodigo5.Font.Color := clRed;
        lblCodigo5.Caption := 'X';
      end
      else
      begin
        lblCodigo5.Font.Color := clBlue;
        lblCodigo5.Caption := '9';
      end;
      if (DMOrcamentoConfig.fdqryTB_ECFECF_BAL_TAMANHO.AsInteger = 6) then
      begin
        lblCodigo6.Font.Color := clRed;
        lblCodigo6.Caption := 'X';
      end
      else
      begin
        lblCodigo6.Font.Color := clBlue;
        lblCodigo6.Caption := '9';
      end;
   end;
end;

procedure TfrmManOrcamentoConfig.pgcECFChange(Sender: TObject);
begin
  inherited;
  if (Acao <> 'V') then
  begin
    if (pgcECF.TabIndex = 0) then
      dbcbbECF_QUAL_ESTOQUE_BAIXAR.SetFocus
    else
    if (pgcECF.TabIndex = 1) then
    begin
      if (vEcfConectado) then
      begin
        pnlBalanca.Enabled := True;
        dbcbbECF_BAL_MODELO.SetFocus;
      end
     else
        pnlBalanca.Enabled := False;
    end;
  end;
  MontaEtiquetaBalanca;
end;

procedure TfrmManOrcamentoConfig.pgcTipoImpressaoChange(Sender: TObject);
begin
  inherited;
  if (pgcTipoImpressao.TabIndex = 0) then
    dbcbbECF_ORCAMENTO_MODELO1.SetFocus
  else
  if (pgcTipoImpressao.TabIndex = 1) then
    dbedtECF_ARQUIVO_IMPRESSAO.SetFocus
  else
  if (pgcTipoImpressao.TabIndex = 2) then
  begin
    dbcbbECF_IMPRIMIR_PRINT_MODE.SetFocus;
    if (DMOrcamentoConfig.fdqryTB_ECFECF_IMPRIMIR_PRINT_MODE.AsString = EmptyStr) then
      DMOrcamentoConfig.fdqryTB_ECFECF_IMPRIMIR_PRINT_MODE.AsString := '0';
  end;
end;

procedure TfrmManOrcamentoConfig.PodeLiberarConexaoBalanca;
begin
   if ((DMOrcamentoConfig.fdqryTB_ECFECF_BAL_MODELO.AsInteger = 0) or
       (DMOrcamentoConfig.fdqryTB_ECFECF_BAL_PORTA.AsString = EmptyStr))
   then
   begin
     btnTestarBalanca.Enabled := False;
     btnLerPeso.Enabled := False;
   end
   else
   begin
     btnTestarBalanca.Enabled := True;
     btnLerPeso.Enabled := True;
   end;
end;

procedure TfrmManOrcamentoConfig.TestarConfiguracaoBalanca;
var
  vMonitorar: Boolean;
  vTimeOut, vValid: Integer;
  vPeso: Double;
  vResposta: String;
begin
   if (DMOrcamentoConfig.fdqryTB_ECFECF_BAL_MONITORAR.AsString = 'S') then
     vMonitorar := True
   else
     vMonitorar := False;
   // se houver conecção aberta, Fecha a conecção
   if DMOrcamentoConfig.ECFBalanca.Ativo then
      DMOrcamentoConfig.ECFBalanca.Desativar;
   // configura porta de comunicação
   DMOrcamentoConfig.ECFBalanca.MonitorarBalanca := vMonitorar;
   DMOrcamentoConfig.ECFBalanca.Modelo           := TACBrBALModelo(dbcbbECF_BAL_MODELO.ItemIndex);
//   DMOrcamentoConfig.ECFBalanca.Device.HandShake := TACBrHandShake(dbcbbECF_BAL_HANDSHAKE.ItemIndex);
//   DMOrcamentoConfig.ECFBalanca.Device.Parity    := TACBrSerialParity(dbcbbECF_BAL_PARITY.ItemIndex);
//   DMOrcamentoConfig.ECFBalanca.Device.Stop      := TACBrSerialStop(0);
   DMOrcamentoConfig.ECFBalanca.Device.Data      := StrToInt(dbcbbECF_BAL_DATA.text);
   DMOrcamentoConfig.ECFBalanca.Device.Baud      := StrToInt(dbcbbECF_BAL_VELOCIDADE.Text);
   DMOrcamentoConfig.ECFBalanca.Device.Porta     := dbcbbECF_BAL_PORTA.Text;
   // Conecta com a balança
   DMOrcamentoConfig.ECFBalanca.Ativar;
   try
      vTimeOut := DMOrcamentoConfig.fdqryTB_ECFECF_BAL_TIME_OUT.AsInteger ;
   except
      vTimeOut := 2000 ;
   end ;
   if (DMOrcamentoConfig.ECFBalanca.Ativo = True) then
   begin
     lblPesoTeste.Caption := 'Balança configurada' + sLineBreak + 'com sucesso.';
     btnTestarBalanca.Enabled := False;
   end
   else
     lblPesoTeste.Caption := 'Erro ao configurar'  + sLineBreak + 'a Balança.';
end;

function TfrmManOrcamentoConfig.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'ESTOQUE', dbcbbECF_QUAL_ESTOQUE_BAIXAR.Text)) then
  begin
    pgcECF.TabIndex := 0;
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbcbbECF_QUAL_ESTOQUE_BAIXAR.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'TIPO PRE-VENDA', dbcbbECF_PRE_VENDA.Text)) then
  begin
    pgcECF.TabIndex := 0;
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbcbbECF_PRE_VENDA.SetFocus;
    Result := False;
    Exit;
  end;

  Result := True;
end;

end.

