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
  cxGrid, JvBaseEdits, cxCurrencyEdit, pcnConversao, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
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
  dxSkinscxPCPainter;

type
  TfrmManManifestoEletronico = class(TFrmManPadrao)
    grpCabecalho: TGroupBox;
    grpSaida: TGroupBox;
    lbl4: TLabel;
    lbl10: TLabel;
    dbedtMAN_DATA_SAIDA: TJvDBDateEdit;
    dbedtMAN_HORA_SAIDA: TcxDBTimeEdit;
    grp1: TGroupBox;
    lbl11: TLabel;
    lbl12: TLabel;
    lbl18: TLabel;
    lbl19: TLabel;
    lbl20: TLabel;
    lbl21: TLabel;
    lbl22: TLabel;
    dbedtMAN_DT_EMISSAO: TJvDBDateEdit;
    dbcbbMAN_STATUS: TJvDBComboBox;
    dbcbbMAN_NUMERO: TJvDBComboEdit;
    dbedtMAN_SERIE: TcxDBTextEdit;
    dbedtMAN_ID: TcxDBTextEdit;
    dbcbbMAN_FINALIDADE: TJvDBComboBox;
    dbcbbMAN_TIPO_EMITENTE: TJvDBComboBox;
    lbl7: TLabel;
    dbcbbMAN_MODALIDADE: TJvDBComboBox;
    lbl9: TLabel;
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
    btnEnviarEmail: TBitBtn;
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
    dbedtMAN_MODELO: TcxDBTextEdit;
    pnlTotalizadores: TPanel;
    grpTotalizadores: TGroupBox;
    lbl41: TLabel;
    lbl42: TLabel;
    lbl43: TLabel;
    lbl44: TLabel;
    lbl45: TLabel;
    lbl46: TLabel;
    dbedtFC_QTDE_NFE: TcxDBTextEdit;
    dbedtFC_QTDE_NF: TcxDBTextEdit;
    dbedtFC_QTDE_CTE: TcxDBTextEdit;
    dbedtFC_QTDE_CT: TcxDBTextEdit;
    lblTipoEmissaoConf: TLabel;
    pgcDados: TPageControl;
    tsDados: TTabSheet;
    pnlDadosMDFe: TPanel;
    pnlUFOrigem: TPanel;
    grpCarregamento: TGroupBox;
    dbcbbMAN_UF_INICIO: TJvDBComboBox;
    grpDescarregamento: TGroupBox;
    dbcbbMAN_UF_TERMINO: TJvDBComboBox;
    pnlUFPercurso: TPanel;
    tsVeiculos: TTabSheet;
    pnlVeiculosMDFe: TPanel;
    pnlVeiculosDados: TPanel;
    grp6: TGroupBox;
    edtVeiculoNome: TcxTextEdit;
    dbcbbMAN_VEICULO: TJvDBComboEdit;
    grpRNTRC: TGroupBox;
    grp4: TGroupBox;
    pnlVeiculosInformacao: TPanel;
    pnl3: TPanel;
    grpVeiculoDados: TGroupBox;
    tsDocumentos: TTabSheet;
    pnlDocumentosMDFe: TPanel;
    pnl4: TPanel;
    grp7: TGroupBox;
    btnIncluirDocumentos: TSpeedButton;
    lbl37: TLabel;
    lbl38: TLabel;
    btnExcluirDocumentos: TSpeedButton;
    lbl39: TLabel;
    lbl40: TLabel;
    edtChaveDcto: TcxTextEdit;
    cbbTipoDcto: TJvComboBox;
    edtPesoDcto: TJvCalcEdit;
    edtValorDcto: TJvCalcEdit;
    cxgrdDocumentos: TcxGrid;
    cxgrdbtblvw2: TcxGridDBTableView;
    cxgrdbclmncxgrdbtblvw2MED_TIPO_DOC: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw2MED_CHAVE_ACESSO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw2MED_VALOR_NOTA: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw2MED_PESO_BRUTO: TcxGridDBColumn;
    cxgrdlvl2: TcxGridLevel;
    cxdbcrncydtFC_TOTAL_PRODUTOS: TcxDBCurrencyEdit;
    cxdbcrncydtNF_VALOR_DESCONTO: TcxDBCurrencyEdit;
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
    dbedtMAN_RNTRC: TcxDBTextEdit;
    dbedtMAN_CIOT: TcxDBTextEdit;
    grpTransportador: TGroupBox;
    edtCondutorNome: TcxTextEdit;
    dbcbbMAN_TRANSPORTADOR: TJvDBComboEdit;
    grpCidadeDescarrega: TGroupBox;
    grpPercurso: TGroupBox;
    btnIncluiPercurso: TSpeedButton;
    btnExcluirPercurso: TSpeedButton;
    cbbUFPercurso: TJvComboBox;
    dbcbbMAN_CIDADE_DESCARGA: TcxDBLookupComboBox;
    lbl48: TLabel;
    edtVeiculoPlaca: TcxTextEdit;
    lbl47: TLabel;
    edtVeiculoRenavam: TcxTextEdit;
    edtVeiculoChassi: TcxTextEdit;
    lbl54: TLabel;
    edtVeiculoFab: TcxTextEdit;
    lbl55: TLabel;
    edtVeiculoMod: TcxTextEdit;
    lbl58: TLabel;
    edtVeiculoUF: TcxTextEdit;
    lbl59: TLabel;
    edtVeiculoTipo: TcxTextEdit;
    lbl60: TLabel;
    edtVeiculoCarroceria: TcxTextEdit;
    lbl61: TLabel;
    edtVeiculoCapKG: TcxTextEdit;
    lbl62: TLabel;
    edtVeiculoCapM3: TcxTextEdit;
    lbl63: TLabel;
    edtVeiculoMarca: TcxTextEdit;
    lbl64: TLabel;
    edtVeiculoModelo: TcxTextEdit;
    lbl65: TLabel;
    edtVeiculoCor: TcxTextEdit;
    lbl66: TLabel;
    grpCondutorDados: TGroupBox;
    lbl68: TLabel;
    edtCondutorCPF: TcxTextEdit;
    edtCondutorEndereco: TcxTextEdit;
    lbl67: TLabel;
    edtCondutorNumero: TcxTextEdit;
    lbl69: TLabel;
    edtCondutorBairro: TcxTextEdit;
    lbl70: TLabel;
    edtCondutorCidade: TcxTextEdit;
    lbl71: TLabel;
    edtCondutorUF: TcxTextEdit;
    lbl72: TLabel;
    edtCondutorCEP: TcxTextEdit;
    lbl73: TLabel;
    pnlGridPercurso: TPanel;
    cxgrdPercurso: TcxGrid;
    cxgrdbtblvwItens: TcxGridDBTableView;
    cxgrdbclmnItensMEP_UF: TcxGridDBColumn;
    cxgrdlvl4: TcxGridLevel;
    procedure btnStatusClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure dbcbbMAN_NUMEROButtonClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure dbcbbMAN_TRANSPORTADORButtonClick(Sender: TObject);
    procedure dbcbbMAN_VEICULOButtonClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnIncluiPercursoClick(Sender: TObject);
    procedure btnExcluirPercursoClick(Sender: TObject);
    procedure btnIncluirDocumentosClick(Sender: TObject);
    procedure dbcbbMAN_NUMEROKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtPesoDctoKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure pgcManutencaoChange(Sender: TObject);
    procedure pgcDadosChange(Sender: TObject);
    procedure btnExcluirDocumentosClick(Sender: TObject);
    procedure edtChaveDctoEnter(Sender: TObject);
    procedure dbcbbMAN_VEICULOExit(Sender: TObject);
    procedure dbcbbMAN_TRANSPORTADORExit(Sender: TObject);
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
    procedure edtValorDctoEnter(Sender: TObject);
    procedure edtPesoDctoEnter(Sender: TObject);
    procedure cbbUFPercursoKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtChaveDctoKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbcbbMAN_CIDADE_DESCARGAEnter(Sender: TObject);
  private
    { Private declarations }
    procedure AjustarControlesTela(pSituacao: String);
    procedure CarregarDadosCidade();
    procedure CarregarDadosVeiculo();
    procedure CarregarDadosTransportador();
    procedure CarregarCaminhosMDFe();
    function PreencherUF(pCodigo: integer): string;
    function ValidarCampos(var mensagem: string; pSituacao: string): Boolean;
  public
    { Public declarations }
  end;

var
  frmManManifestoEletronico: TfrmManManifestoEletronico;
  vMDFePreenchido, vComponenteConfigurado, vStatusVerificado, vPodeFoco: Boolean;

implementation

{$R *.dfm}

uses UDMManifestoEletronico, UClassManifestoEletronico, UClassGlobal,
  UClassCidade, UDMEmpresa, UntPesquisar, UDMCidade, UDMAuditoria,
  UClassAuditoria, UClassUsuario, ULoadingNFe, UClassVeiculo,
  UClassTransportador, UDMTransportador, UDMVeiculo;

procedure TfrmManManifestoEletronico.AjustarControlesTela(pSituacao: String);
begin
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
    CarregarDadosTransportador;
    CarregarDadosVeiculo;
    CarregarDadosCidade;
    vMDFePreenchido := False;
    vComponenteConfigurado := False;
    vStatusVerificado := False;
    pgcManutencao.ActivePage := tsDadosPrincipais;
    pgcDados.ActivePage := tsDados;
    dbedtMAN_MODELO.Enabled := False;
    dbedtMAN_SERIE.Enabled  := False;
    grpSaida.Enabled := (Acao = 'A');
    pnlDadosMDFe.Enabled := ((Acao = 'I') or (Acao = 'A'));
    pnlVeiculosMDFe.Enabled := ((Acao = 'I') or (Acao = 'A'));
    pnlDocumentosMDFe.Enabled := ((Acao = 'I') or (Acao = 'A'));
    //btnConfirmar.Enabled := (Acao <> 'I');
    tsMDFe.TabVisible := (Acao <> 'I') and (Acao <> 'A');
    if (Acao = 'I') then
      dbcbbMAN_TIPO_EMITENTE.SetFocus
    else
    if (Acao = 'A') then
      dbedtMAN_DATA_SAIDA.SetFocus
    else
    if (Acao = 'MDFe') then
    begin
      AjustarControlesTela('MDFe');
      tsMDFe.TabVisible := True;
      pgcManutencao.ActivePage := tsMDFe;
      pgcMDFe.ActivePage := tsEmissaoMDFe;
    end;
  end
  else
  if (pSituacao = 'MDFe') then
  begin
    CarregarDadosTransportador;
    CarregarDadosVeiculo;
    CarregarDadosCidade;
    btnCancelar.Visible := False;
    btnConfirmar.Visible := False;
    btnFechar.Visible := True;
    pnlDadosPrincipais.Enabled := False;
    pnlDadosMDFe.Enabled := False;
    pnlVeiculosMDFe.Enabled := False;
    pnlDocumentosMDFe.Enabled := False;
    Self.Caption := 'Manifesto Eletrônico de Documentos - Comandos MDF-e';
    if ((Acao = 'MDFe') and not(vStatusVerificado)) then
      btnStatusClick(self);
    try
      if ((Acao = 'MDFe') and not(vComponenteConfigurado)) then
        vComponenteConfigurado := UClassManifestoEletronico.ConfigurarComponenteMDFe;
    except
      on E : Exception do
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message +#13+'Controles não serão habilitados.', nil), mtInformation, [mbOK], 0);
      end;
    end;

    // Ativat Inativar Controles MDF-e
    dbcbbMAN_FORMA_EMISSAO.Enabled := ((Acao = 'MDFe') and
                                      (DMManifestoEletronico.fdqryTB_MANIFESTOMAN_STATUS.AsString <> 'P') and
                                      (DMManifestoEletronico.fdqryTB_MANIFESTOMAN_STATUS.AsString <> 'T') and
                                      (DMManifestoEletronico.fdqryTB_MANIFESTOMAN_STATUS.AsString <> 'E'));

    pnlControlesEmissaoNFe.Enabled := (Acao = 'MDFe') and (vComponenteConfigurado);
    pnlControlesConsultarNFe.Enabled :=  (Acao = 'MDFe') and (vComponenteConfigurado);
    pnlControlesCancelarNFe.Enabled := (Acao = 'MDFe') and (vComponenteConfigurado);

    // Emissão NF-e
    btnGerar.Enabled       := (Acao = 'MDFe') and (DMManifestoEletronico.fdqryTB_MANIFESTOMAN_STATUS.AsString = 'D') and (vComponenteConfigurado);
    btnValidar.Enabled     := (Acao = 'MDFe') and (DMManifestoEletronico.fdqryTB_MANIFESTOMAN_STATUS.AsString = 'G') and (vComponenteConfigurado);
    btnAssinar.Enabled     := (Acao = 'MDFe') and (DMManifestoEletronico.fdqryTB_MANIFESTOMAN_STATUS.AsString = 'V') and (vComponenteConfigurado);
    btnTransmitir.Enabled  := (Acao = 'MDFe') and ((DMManifestoEletronico.fdqryTB_MANIFESTOMAN_STATUS.AsString = 'A') or (DMManifestoEletronico.fdqryTB_MANIFESTOMAN_STATUS.AsString = 'P')) and (vComponenteConfigurado);
    btnEnviarEmail.Enabled := (Acao = 'MDFe') and ((DMManifestoEletronico.fdqryTB_MANIFESTOMAN_STATUS.AsString = 'T') or (DMManifestoEletronico.fdqryTB_MANIFESTOMAN_STATUS.AsString = 'E')) and (vComponenteConfigurado);
    btnEncerrar.Enabled    := (Acao = 'MDFe') and ((DMManifestoEletronico.fdqryTB_MANIFESTOMAN_STATUS.AsString = 'T') or (DMManifestoEletronico.fdqryTB_MANIFESTOMAN_STATUS.AsString = 'E')) and (vComponenteConfigurado);

    // Painel de Consulta
    btnAtualizaDados.Enabled := False;
    // Painel de Cancelamento de NF-e
    btnCancelarMDFe.Enabled := ((DMManifestoEletronico.fdqryTB_MANIFESTOMAN_STATUS.AsString = 'T') or (DMManifestoEletronico.fdqryTB_MANIFESTOMAN_STATUS.AsString = 'E')) and (vComponenteConfigurado);
    mmoMotivoCancelamento.Properties.ReadOnly := not (btnCancelarMDFe.Enabled);
    btnImprimirCancelamento.Enabled := (DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_CAMINHO_XML_CANC.AsString <> EmptyStr);

    CarregarCaminhosMDFe;
  end;
  UClassManifestoEletronico.CalcularValorManifesto(Acao);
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
    // Preencher MDF-e
    FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'ASSINANDO MDF-e', 'A');
    try
      // Validando MDF-e
      UClassManifestoEletronico.AssinarManifesto();
    finally
      FrmLoadingNFe.Close;
      FreeAndNil(FrmLoadingNFe);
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
    FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'ATUALIZANDO SITUAÇÃO DA MDF-e', 'P');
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
      FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'CANCELANDO MDF-e', 'C');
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
    FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'CONSULTANDO SITUAÇÃO DA MDF-e', 'P');
    try
      mmoConsultaSituacaoSefaz.Clear;
      // Consultar Situação na SEFAZ MDF-e
      UClassManifestoEletronico.ConsultarSituacaoXMLSefaz(TGlobal.GetInstance.EmpnCaminhoLOGMDFe + DMManifestoEletronico.fdqryTB_MANIFESTO_MDFMEM_CAMINHO_XML.AsString);
      // Preencher variaveis com retorno da consulta
      wsAmbinete := TGlobal.GetInstance.iif(DMManifestoEletronico.ACBrMDFe.WebServices.Consulta.TpAmb = StrToTpAmb(ok,'1'),'1 - PRODUÇÃO', '2 - HOMOLOGAÇÃO');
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
      FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'ENCERRANDO MDF-e', 'R');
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

procedure TfrmManManifestoEletronico.btnExcluirDocumentosClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Documento Relacionado?', mtConfirmation, mbYesNo, 0) = mrNo)) then
      Exit;
    UClassManifestoEletronico.ExcluirDocumentos(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_ID.AsInteger, DMManifestoEletronico.fdqryLISTA_DOCUMENTOSMED_CHAVE_ACESSO.AsString);
    DMManifestoEletronico.fdqryLISTA_DOCUMENTOS.Refresh;
    UClassManifestoEletronico.CalcularValorManifesto(Acao);
    MessageDlg('Documento Relacionado excluído com Sucesso!', mtInformation, [mbOk], 0);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMManifestoEletronico.fdqryTB_MANIFESTO), mtWarning, [mbOK], 0);
    end;
  end;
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
    FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'GERANDO MDF-e', 'G');
    try
      // Preencher NF-e
      vMDFePreenchido := UClassManifestoEletronico.PreencherDadosMDFe();
      Sleep(2000);
      // Gerar NF-e
      UClassManifestoEletronico.GerarManifesto();
    finally
      FrmLoadingNFe.Close;
      FreeAndNil(FrmLoadingNFe);
      AjustarControlesTela('MDFe');
    end;
    btnValidarClick(Sender);
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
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

procedure TfrmManManifestoEletronico.btnIncluiPercursoClick(Sender: TObject);
begin
  inherited;
  if (cbbUFPercurso.Text <> EmptyStr) then
  begin
     if not(UClassManifestoEletronico.VerificaSeExistePercurso(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_ID.AsInteger, cbbUFPercurso.Text)) then
       UClassManifestoEletronico.IncluirPercurso(cbbUFPercurso.Text);
     DMManifestoEletronico.fdqryLISTA_PERCURSO.Refresh;
     cbbUFPercurso.Text := EmptyStr;
     if (vPodeFoco) then
       cbbUFPercurso.SetFocus;
  end;
end;

procedure TfrmManManifestoEletronico.btnIncluirDocumentosClick(
  Sender: TObject);
begin
  inherited;
  if (Trim(cbbTipoDcto.Text) = EmptyStr) then
  begin
    raise Exception.Create('TIPO DCTO inválido.');
    Exit;
  end;
  if (Trim(edtChaveDcto.Text) = EmptyStr) then
  begin
    raise Exception.Create('CHAVE DE ACESSO inválida.');
    Exit;
  end;
  if (edtValorDcto.Value = 0) then
  begin
    raise Exception.Create('VALOR TOTAL inválido.');
    Exit;
  end;
  if (edtPesoDcto.Value = 0) then
  begin
    raise Exception.Create('PESO BRUTO inválido.');
    Exit;
  end;
  if not(UClassManifestoEletronico.VerificaSeExisteDocumento(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_ID.AsInteger, edtChaveDcto.Text)) then
    UClassManifestoEletronico.IncluirDocumentos(cbbTipoDcto.Text, edtChaveDcto.Text, edtValorDcto.Value, edtPesoDcto.Value, 0);
  DMManifestoEletronico.fdqryLISTA_DOCUMENTOS.Refresh;
  cbbTipoDcto.Text := EmptyStr;
  edtChaveDcto.Clear;
  edtValorDcto.Clear;
  edtPesoDcto.Clear;
  UClassManifestoEletronico.CalcularValorManifesto(Acao);
  UClassManifestoEletronico.FecharQueryListaCidades;
  cbbTipoDcto.SetFocus;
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
    // Preencher MDF-e
    FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'TRANSMITINDO MDF-e', 'A');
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
    // Preencher MDF-e
    FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'VALIDANDO MDF-e', 'V');
    try
      // Validando NF-e
      UClassManifestoEletronico.ValidarManifesto();
    finally
      FrmLoadingNFe.Close;
      FreeAndNil(FrmLoadingNFe);
      AjustarControlesTela('MDFe');
    end;
    btnAssinarClick(Sender);
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TfrmManManifestoEletronico.CarregarDadosVeiculo;
var
  vVeiculo : TVeiculo;
begin
  vVeiculo := TVeiculo.Create;
  try
    if not(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_VEICULO.AsInteger > 0) then
      Exit;
    vVeiculo := UClassVeiculo.RetornarDadosVeiculo(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_VEICULO.AsInteger);
    edtVeiculoNome.Text       := vVeiculo.VeiDescricao;
    dbedtMAN_RNTRC.Text       := vVeiculo.VeiRNTRC;
    edtVeiculoPlaca.Text      := vVeiculo.VeiPlaca;
    edtVeiculoUF.Text         := vVeiculo.VeiPlacaUf;
    edtVeiculoRenavam.Text    := vVeiculo.VeiRenavam;
    edtVeiculoChassi.Text     := vVeiculo.VeiChassi;
    edtVeiculoFab.Text        := IntToStr(vVeiculo.VeiAnoFab);
    edtVeiculoMod.Text        := IntToStr(vVeiculo.VeiAnoModelo);
    case (vVeiculo.VeiTipoVeiculo) of
      1: edtVeiculoTipo.Text := 'TRUCK';
      2: edtVeiculoTipo.Text := 'TOCO';
      3: edtVeiculoTipo.Text := 'CAVALO MECANICO';
      4: edtVeiculoTipo.Text := 'VAN';
      5: edtVeiculoTipo.Text := 'UTILITARIO';
      6: edtVeiculoTipo.Text := 'OUTROS';
    end;
    case (vVeiculo.VeiTipoCarroceria) of
      1 : edtVeiculoCarroceria.Text := 'ABERTA';
      2 : edtVeiculoCarroceria.Text := 'FECHADA';
      3 : edtVeiculoCarroceria.Text := 'GRANELEIRA';
      4 : edtVeiculoCarroceria.Text := 'PORTA CONTAINER';
      5 : edtVeiculoCarroceria.Text := 'SIDER';
    end;
    edtVeiculoCapKG.Text      := FormatCurr('###0,0.00', vVeiculo.VeiPesoCarga);
    edtVeiculoCapM3.Text      := FormatCurr('###0,0.00', vVeiculo.VeiMetragemCubica);
    edtVeiculoMarca.Text      := vVeiculo.VeiMarca;
    edtVeiculoModelo.Text     := vVeiculo.VeiModelo;
    edtVeiculoCor.Text        := vVeiculo.VeiCor;
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vVeiculo.VeiId = 0) then
      begin
        DMManifestoEletronico.fdqryTB_MANIFESTOMAN_VEICULO.Clear;
        edtVeiculoNome.Clear;
        dbcbbMAN_VEICULO.SetFocus;
        raise Exception.Create('Veículo informada não existe.');
      end;
      if (vVeiculo.VeiStatus = 'I') then
      begin
        DMManifestoEletronico.fdqryTB_MANIFESTOMAN_VEICULO.Clear;
        edtVeiculoNome.Clear;
        dbcbbMAN_VEICULO.SetFocus;
        raise Exception.Create('Veículo INATIVO não pode ser informado.');
      end;
    end;
  finally
    vVeiculo.Free;
  end;
end;

procedure TfrmManManifestoEletronico.cbbUFPercursoKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((Key = VK_RETURN) or (Key = VK_TAB)) then
  begin
    if (cbbUFPercurso.Text <> EmptyStr) then
    begin
      Key := 0;
      vPodeFoco := True;
      btnIncluiPercursoClick(Sender);
    end;
  end;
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

procedure TfrmManManifestoEletronico.CarregarDadosCidade;
Var
  vCidade: TCidade;
begin
  vCidade := TCidade.Create;
  try
    if (not (DMEmpresa.fdqryTB_EMPRESAEMP_CIDADE.AsInteger > 0)) then
      exit;
    vCidade := UClassCidade.RetornarDadosCidade(DMEmpresa.fdqryTB_EMPRESAEMP_CIDADE.AsInteger, EmptyStr);
    dbcbbMAN_UF_INICIO.Text := vCidade.CidUF;
    if (vCidade.CidId = 0) then
    begin
      MessageDlg('UF não informada na Empresa.', mtWarning, [mbOK], 0);
      DMEmpresa.fdqryTB_EMPRESAEMP_CIDADE.Clear;
    end;
  finally
    vCidade.Free;
  end;
end;

procedure TfrmManManifestoEletronico.CarregarDadosTransportador;
var
  vTransportador : TTransportador;
begin
  vTransportador := TTransportador.Create;
  try
    if not(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_TRANSPORTADOR.AsInteger > 0) then
      Exit;
    vTransportador := UClassTransportador.RetornarDadosTransportador(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_TRANSPORTADOR.AsInteger);
    edtCondutorNome.Text     := vTransportador.TranspRSocialNome;
    edtCondutorCPF.Text      := vTransportador.TranspCnpjCpf;
    edtCondutorEndereco.Text := vTransportador.TranspEndereco;
    edtCondutorNumero.Text   := vTransportador.TranspNumero;
    edtCondutorBairro.Text   := vTransportador.TranspBairro;
    edtCondutorCidade.Text   := vTransportador.TranspCidade.CidNome;
    edtCondutorUF.Text       := vTransportador.TranspCidade.CidUF;
    edtCondutorCEP.Text      := vTransportador.TranspCep;
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vTransportador.TranspId = 0) then
      begin
        DMManifestoEletronico.fdqryTB_MANIFESTOMAN_TRANSPORTADOR.Clear;
        edtCondutorNome.Clear;
        dbcbbMAN_TRANSPORTADOR.SetFocus;
        raise Exception.Create('Condutor informado não existe.');
      end;
      if (vTransportador.TranspStatus = 'I') then
      begin
        DMManifestoEletronico.fdqryTB_MANIFESTOMAN_TRANSPORTADOR.Clear;
        edtCondutorNome.Clear;
        dbcbbMAN_TRANSPORTADOR.SetFocus;
        raise Exception.Create('Condutor INATIVO não pode ser informado.');
      end;
    end;
  finally
     UClassTransportador.FecharQueryPesquisa;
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

procedure TfrmManManifestoEletronico.dbcbbMAN_TRANSPORTADORButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassTransportador.RetornaQueryPesquisa, 895, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Transportador';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMManifestoEletronico.fdqryTB_MANIFESTOMAN_TRANSPORTADOR.AsInteger := DMTransportador.fdqryPESQUISA_TRANSPORTADORTRANSP_ID.AsInteger;
        CarregarDadosTransportador;
      end;
      dbcbbMAN_TRANSPORTADOR.SetFocus;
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

procedure TfrmManManifestoEletronico.dbcbbMAN_TRANSPORTADORExit(
  Sender: TObject);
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

procedure TfrmManManifestoEletronico.dbcbbMAN_VEICULOButtonClick(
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
      dbcbbMAN_VEICULO.SetFocus;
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

procedure TfrmManManifestoEletronico.dbcbbMAN_VEICULOExit(Sender: TObject);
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

procedure TfrmManManifestoEletronico.edtChaveDctoEnter(Sender: TObject);
begin
  inherited;
  if (Trim(cbbTipoDcto.Text) = EmptyStr) then
    cbbTipoDcto.SetFocus;
end;

procedure TfrmManManifestoEletronico.edtChaveDctoKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((Key = VK_RETURN) or (Key = VK_TAB)) then
  begin
    if (UClassManifestoEletronico.VerificaSeExisteDocumento(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_ID.AsInteger, edtChaveDcto.Text)) then
    begin
      Key := 0;
      MessageDlg('Chave de acesso existente.', mtError, [mbOK], 0);
      edtChaveDcto.Clear;
      edtChaveDcto.SetFocus;
    end;
  end;
end;

procedure TfrmManManifestoEletronico.edtPesoDctoEnter(Sender: TObject);
begin
  inherited;
  if (edtValorDcto.Value = 0) then
    edtValorDcto.SetFocus;
end;

procedure TfrmManManifestoEletronico.edtPesoDctoKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((Key = VK_RETURN) or (Key = VK_TAB)) then
  begin
    Key := VK_SHIFT;
    btnIncluirDocumentosClick(Sender);
  end;
end;

procedure TfrmManManifestoEletronico.edtValorDctoEnter(Sender: TObject);
begin
  inherited;
  if (Trim(edtChaveDcto.Text) = EmptyStr) then
    edtChaveDcto.SetFocus;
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

procedure TfrmManManifestoEletronico.FormShow(Sender: TObject);
begin
  inherited;
  try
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

procedure TfrmManManifestoEletronico.pgcDadosChange(Sender: TObject);
begin
  inherited;
  if (pgcDados.ActivePage = tsDados) then
    dbcbbMAN_UF_INICIO.SetFocus
  else
  if (pgcDados.ActivePage = tsVeiculos) then
    dbcbbMAN_VEICULO.SetFocus
  else
  if (pgcDados.ActivePage = tsDocumentos) then
    cbbTipoDcto.SetFocus;
end;

procedure TfrmManManifestoEletronico.pgcManutencaoChange(Sender: TObject);
begin
  inherited;
  try
    if (pgcManutencao.ActivePage = tsMDFe) then
    begin
      AjustarControlesTela('MDFe');
    end
    else
    if (pgcManutencao.ActivePage = tsAuditoria) then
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
    if (pgcMDFe.ActivePage = tsCancelarMDFe) then
    begin
      mmoMotivoCancelamento.SetFocus;
      Exit;
    end
    else
    if (pgcMDFe.ActivePage = tsEncerrarMDFe) then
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
    if (DMManifestoEletronico.fdqryTB_MANIFESTOMAN_UF_INICIO.AsString = EmptyStr) then
    begin
      Mensagem := 'UF CARREGAMENTO não informada.';
      Result := False;
      pgcDados.ActivePage := tsDados;
      dbcbbMAN_UF_INICIO.SetFocus;
      Exit;
    end;
    if (DMManifestoEletronico.fdqryTB_MANIFESTOMAN_UF_TERMINO.AsString = EmptyStr) then
    begin
      Mensagem := 'UF DESCARREGAMENTO não informada.';
      pgcDados.ActivePage := tsDados;
      dbcbbMAN_UF_TERMINO.SetFocus;
      Result := False;
      Exit;
    end;
    if (DMManifestoEletronico.fdqryTB_MANIFESTOMAN_CIDADE_ENCERRAMENTO.AsString = EmptyStr) then
    begin
      Mensagem := 'CIDADE DE DESCARREGAMENTO não informada.';
      pgcDados.ActivePage := tsDados;
      dbcbbMAN_CIDADE_DESCARGA.SetFocus;
      Result := False;
      Exit;
    end;
    if (DMManifestoEletronico.fdqryTB_MANIFESTOMAN_TRANSPORTADOR.AsInteger = 0) then
    begin
      Mensagem := 'CONDUTOR não informado.';
      pgcDados.ActivePage := tsDados;
      dbcbbMAN_TRANSPORTADOR.SetFocus;
      Result := False;
      Exit;
    end;
    if (DMManifestoEletronico.fdqryTB_MANIFESTOMAN_VEICULO.AsInteger = 0) then
    begin
      Mensagem := 'VEÍCULO não informado.';
      pgcDados.ActivePage := tsVeiculos;
      dbcbbMAN_VEICULO.SetFocus;
      Result := False;
      Exit;
    end;
    if (DMManifestoEletronico.fdqryLISTA_PERCURSO.RecordCount = 0) then
    begin
      mensagem := 'Não foi informado nenhuma UF de Percurso.';
      pgcDados.ActivePage := tsDados;
      cbbUFPercurso.SetFocus;
      Result := False;
      Exit;
    end;
    if (DMManifestoEletronico.fdqryLISTA_DOCUMENTOS.RecordCount = 0) then
    begin
      mensagem := 'Não foi informado nenhum Documento Relacionado.';
      pgcDados.ActivePage := tsDocumentos;
      cbbTipoDcto.SetFocus;
      Result := False;
      Exit;
    end;
  end;
  Result := True;
end;

end.
