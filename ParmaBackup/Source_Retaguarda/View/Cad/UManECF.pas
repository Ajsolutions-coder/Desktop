unit UManECF;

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
  ACBrBarCode, ACBrBAL, ACBrDevice, cxCalc, cxCheckBox,
  cxCurrencyEdit, Vcl.DBCtrls, JvDBCheckBox, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  System.ImageList, Vcl.ExtDlgs, cxGroupBox, cxRadioGroup, Printers, JvBaseDlg,
  JvSelectDirectory;

type
  TfrmManECF = class(TFrmManPadrao)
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
    lblMarca: TLabel;
    lblNumeroSerie: TLabel;
    lblModelo: TLabel;
    lblNumeroEcf: TLabel;
    lblPorta: TLabel;
    lblVelocidade: TLabel;
    lblTimeOut: TLabel;
    lblIntervalo: TLabel;
    dbedtECF_MARCA: TcxDBTextEdit;
    dbedtECF_NUMERO_SERIE: TcxDBTextEdit;
    dbcbbECF_MODELO: TJvDBComboBox;
    dbedtECF_NUMERO_CX: TcxDBTextEdit;
    dbcbbECF_PORTA: TJvDBComboBox;
    dbcbbECF_VELOCIDADE: TJvDBComboBox;
    btnConectar: TBitBtn;
    dbedtECF_TIME_OUT: TJvDBCalcEdit;
    dbedtECF_INTERVALO: TJvDBCalcEdit;
    ilConectado: TImageList;
    imgOnline: TImage;
    lblStatusConectado: TLabel;
    imgOffLine: TImage;
    cbbECF_SOFT_HOUSE: TcxDBLookupComboBox;
    Label11: TLabel;
    btnIncluirSoftHouse: TSpeedButton;
    btnAlterarSoftHouse: TSpeedButton;
    tsFormaPgto: TTabSheet;
    pnlFormaPgto: TPanel;
    cxgrdFormaPgto: TcxGrid;
    cxgrdbtblvwPgto: TcxGridDBTableView;
    cxgrdlvl2: TcxGridLevel;
    Panel1: TPanel;
    btnIncluirPgto: TBitBtn;
    btnAlterarPgto: TBitBtn;
    btnExcluiPgto: TBitBtn;
    btnVisualizarPgto: TBitBtn;
    btnCarregarPgto: TBitBtn;
    cxgrdbtblvwPgtoECFF_DESCRICAO: TcxGridDBColumn;
    cxgrdbtblvwPgtoECFF_TEF: TcxGridDBColumn;
    cxgrdbtblvwPgtoECFF_STATUS: TcxGridDBColumn;
    cxgrdbtblvwPgtoECFF_PADRAO: TcxGridDBColumn;
    cxgrdbclmnPgtoECFF_PARCELAR: TcxGridDBColumn;
    cxgrdbtblvwPgtoECFF_INDICE: TcxGridDBColumn;
    dbcbbECF_CODIGO_CONSUMIDOR: TJvDBComboEdit;
    Label1: TLabel;
    btnIncluirCliente: TSpeedButton;
    btnAlterarCliente: TSpeedButton;
    cxgrdbtblvwPgtoECFF_VINCULADO: TcxGridDBColumn;
    tsBalanca: TTabSheet;
    pnlBalanca: TPanel;
    Label4: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    dbcbbECF_BAL_MODELO: TJvDBComboBox;
    dbcbbECF_BAL_PORTA: TJvDBComboBox;
    dbcbbECF_BAL_VELOCIDADE: TJvDBComboBox;
    btnTestarBalanca: TBitBtn;
    Label2: TLabel;
    dbcbbECF_BAL_DATA: TJvDBComboBox;
    Label3: TLabel;
    dbcbbECF_BAL_PARITY: TJvDBComboBox;
    Label5: TLabel;
    Label9: TLabel;
    dbcbbECF_BAL_HANDSHAKE: TJvDBComboBox;
    dbcbbECF_BAL_STOP: TJvDBComboBox;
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
    dbedtECF_QTDE_MAX_INTEIRO: TJvDBCalcEdit;
    Label8: TLabel;
    Label10: TLabel;
    Label15: TLabel;
    chckECF_VENDER_ESTOQUE_NEGATIVO: TcxDBCheckBox;
    chckECF_IMPRIMIR_DEBITO: TcxDBCheckBox;
    chckECF_IMPRIMIR_VENDEDOR: TcxDBCheckBox;
    chckECF_PEDIR_LIBERACAO: TcxDBCheckBox;
    dbedtECF_QTDE_MAX_FRACIONADO: TcxDBCurrencyEdit;
    chckECF_LANCAR_CHEQUE: TcxDBCheckBox;
    chckECF_LIBERAR_PARCELA: TcxDBCheckBox;
    dlgOpenPicPicture: TOpenPictureDialog;
    chckECF_TIPO_PROMISSORIA: TcxDBCheckBox;
    tsTEF: TTabSheet;
    pnl4: TPanel;
    pnlTEF: TPanel;
    grpTEF: TGroupBox;
    dbedtTEF_CODIGO_LOJA: TcxDBTextEdit;
    lbl16: TLabel;
    dbedtTEF_ENDERECO_IP: TcxDBTextEdit;
    lbl17: TLabel;
    dbedtTEF_NUMERO_TERMINAL: TcxDBTextEdit;
    lbl18: TLabel;
    dbedtTEF_MAXIMO_CARTOES: TcxDBTextEdit;
    lbl19: TLabel;
    dbedtTEF_PIN_PAD_PORTA: TcxDBTextEdit;
    lbl20: TLabel;
    dbcbbECF_TEM_TEF: TJvDBComboBox;
    lbl21: TLabel;
    dbedtECF_QTDE_VIAS_PRAZO: TJvDBCalcEdit;
    chckECF_TIPO_CONSULTA: TcxDBCheckBox;
    dbcbbECF_QUAL_ESTOQUE_BAIXAR: TJvDBComboBox;
    lbl22: TLabel;
    tsRestaurante: TTabSheet;
    Panel2: TPanel;
    Panel3: TPanel;
    grpRestaurante: TGroupBox;
    Label21: TLabel;
    dbcbbECF_RESTAURANTE: TJvDBComboBox;
    lbl5: TLabel;
    dbedtTempo: TJvDBCalcEdit;
    chckECF_DESCRICAO_GRANDE: TcxDBCheckBox;
    dbcbbECF_TRUNCAR_BALANCA: TJvDBComboBox;
    lbl6: TLabel;
    tsRelatorioGerencial: TTabSheet;
    pnlRelGerencial: TPanel;
    cxgrdRelGerencial: TcxGrid;
    cxgrdGerencial: TcxGridDBTableView;
    cxgrd2: TcxGridLevel;
    pnl2: TPanel;
    btnIncluirRelGer: TBitBtn;
    btnVisualizarRelGer: TBitBtn;
    btnCarregarRelGer: TBitBtn;
    cxgrdGerencialECFR_INDICE: TcxGridDBColumn;
    cxgrdGerencialECFR_DESCRICAO: TcxGridDBColumn;
    grp1: TGroupBox;
    lbl7: TLabel;
    dbcbbECF_INDICE_CONF_MESAS: TJvDBComboBox;
    dbcbbECF_INDICE_MESAS_ABERTAS: TJvDBComboBox;
    lbl8: TLabel;
    pnlPinPad: TPanel;
    GroupBox1: TGroupBox;
    Label18: TLabel;
    dbedtTEF_PIN_VISOR_LIN1: TcxDBTextEdit;
    dbedtTEF_PIN_VISOR_LIN2: TcxDBTextEdit;
    Label16: TLabel;
    cbbECF_BAL_BUSCA_PESO: TJvDBComboBox;
    lbl9: TLabel;
    chckECF_CONTROLAR_CARTAO_CREDITO: TcxDBCheckBox;
    btnIncluirAliquota: TBitBtn;
    Label17: TLabel;
    dbcbbECF_PRECO_PADRAO: TJvDBComboBox;
    grpTempo: TGroupBox;
    Label19: TLabel;
    Label20: TLabel;
    edtECF_TEMPO_CONSUMINDO: TJvDBCalcEdit;
    edtECF_TEMPO_PERDIDA: TJvDBCalcEdit;
    lbl10: TLabel;
    dbedtECF_CAMINHO_IMAGENS: TJvDBComboEdit;
    btnExcluirRelGer: TBitBtn;
    JvSelectDirectory1: TJvSelectDirectory;
    btnHorarioVerao: TBitBtn;
    tsHotel: TTabSheet;
    pnl1: TPanel;
    pnl3: TPanel;
    grp2: TGroupBox;
    lbl11: TLabel;
    dbcbbECF_RESTAURANTE1: TJvDBComboBox;
    dbedtECF_HOTEL_GRUPO: TJvDBComboEdit;
    Label23: TLabel;
    btnIncluirGrupo: TSpeedButton;
    btnAlterarGrupo: TSpeedButton;
    edtDescricaoGrupo: TcxTextEdit;
    chckECF_PERMITIR_DESCONTO_PROMOCAO: TcxDBCheckBox;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConectarClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure cbbECF_SOFT_HOUSEPropertiesChange(Sender: TObject);
    procedure btnIncluirSoftHouseClick(Sender: TObject);
    procedure btnAlterarSoftHouseClick(Sender: TObject);
    procedure btnVisualizarPgtoClick(Sender: TObject);
    procedure btnIncluirPgtoClick(Sender: TObject);
    procedure btnAlterarPgtoClick(Sender: TObject);
    procedure btnExcluiPgtoClick(Sender: TObject);
    procedure btnCarregarPgtoClick(Sender: TObject);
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
    procedure dbcbbECF_TEM_TEFChange(Sender: TObject);
    procedure dbcbbECF_TEM_TEFExit(Sender: TObject);
    procedure chck1PropertiesChange(Sender: TObject);
    procedure chckECF_TIPO_PROMISSORIAClick(Sender: TObject);
    procedure chckECF_TIPO_PROMISSORIAExit(Sender: TObject);
    procedure dbcbbECF_ORCAMENTO_TIPO_FOLHAChange(Sender: TObject);
    procedure btnVisualizarRelGerClick(Sender: TObject);
    procedure btnIncluirRelGerClick(Sender: TObject);
    procedure btnCarregarRelGerClick(Sender: TObject);
    procedure btnIncluirAliquotaClick(Sender: TObject);
    procedure btnExcluirRelGerClick(Sender: TObject);
    procedure dbedtECF_CAMINHO_IMAGENSButtonClick(Sender: TObject);
    procedure btnHorarioVeraoClick(Sender: TObject);
    procedure dbedtECF_HOTEL_GRUPOButtonClick(Sender: TObject);
    procedure btnIncluirGrupoClick(Sender: TObject);
    procedure btnAlterarGrupoClick(Sender: TObject);
  private
    { Private declarations }
    procedure HabilitaDesabilitaConfiguracao;
    procedure HabilitaDesabilitaTEF;
    procedure AjustarControlesTela;
    procedure GravarIni;
    procedure GravarConfigOrcamento();
    procedure CriarListaArquivos;
    procedure CriarArquivoAux;
    procedure CarregarDadosCliente();
    procedure MontaEtiquetaBalanca();
    procedure TestarConfiguracaoBalanca();
    procedure BuscaPesoBalanca();
    procedure CriarArquivosConfiguracao();
    procedure PodeLiberarConexaoBalanca();
    procedure AbrirFormularioManutencaoPgto();
    procedure AbrirFormularioManutencaoRelGerencial();
    function ValidarCampos(var mensagem: string): Boolean;
    procedure CarregarDadosGrupo;

  public
    { Public declarations }
  end;

var
  frmManECF: TfrmManECF;
  vAcaoPgto, vAcaoGerencial: string;
  vEcfConectado: Boolean;

implementation

{$R *.dfm}

uses UDMECF, UClassGlobal, UClassECF, UDMAuditoria, UClassEmpresa, UDMEmpresa,
  UDMSoftHouse, UClassSoftHouse, UManSoftHouse,
  UManECFFormaPgto, UClassECFFormaPgto, UManCliente,
  UDMCliente, UntPesquisar, UClassCliente, UManECFRelGerencial, UClassECFRelGerencial, UCadAliquotas, UDMProdGrupo, UClassProdGrupo, UManProdGrupo;

procedure TfrmManECF.AbrirFormularioManutencaoPgto;
var
  vAberturaItem: TParametro;
begin
  try
    vAberturaItem.pInteger01 := DMECF.fdqryLISTA_ECF_FORMA_PGTOECFF_ID.AsInteger;
    vAberturaItem.pInteger02 := DMECF.fdqryLISTA_ECF_FORMA_PGTOECFF_ECF.AsInteger;
    frmManECFFormaPgto := TfrmManECFFormaPgto.Create(Self, vAcaoPgto, vAberturaItem);
    frmManECFFormaPgto.ShowModal;
  finally
    frmManECFFormaPgto.Release;
  end;
  DMECF.fdqryLISTA_ECF_FORMA_PGTO.Refresh;
end;

procedure TfrmManECF.AbrirFormularioManutencaoRelGerencial;
var
  vAberturaRel: TParametro;
begin
  try
    vAberturaRel.pInteger01 := DMECF.fdqryLISTA_ECF_REL_GERENCIALECFR_ECF.AsInteger;
    vAberturaRel.pString01  := DMECF.fdqryLISTA_ECF_REL_GERENCIALECFR_INDICE.AsString;
    frmManECFRelGerencial := TfrmManECFRelGerencial.Create(Self, vAcaoGerencial, vAberturaRel);
    frmManECFRelGerencial.ShowModal;
  finally
    frmManECFRelGerencial.Release;
  end;
  DMECF.fdqryLISTA_ECF_REL_GERENCIAL.Refresh;
end;

procedure TfrmManECF.AjustarControlesTela;
begin
  vEcfConectado    := False;
  pnlDados.Enabled := True;
  pgcManutencao.ActivePage := tsDadosPrincipais;
  pgcECF.ActivePage := tsConfiguracao;

  if (Acao = 'V') then
  begin
     grpECF.Enabled := False;
     pnlConfiguracao.Enabled := False;
     pnlFormaPgto.Enabled := False;
     pnlRelGerencial.Enabled := False;
     pnlBalanca.Enabled := False;
  end
  else
    pnlDadosPrincipais.Enabled := (Acao = 'I') or (Acao = 'A');

  if ((Acao = 'I') or (Acao = 'A')) then
  begin
    HabilitaDesabilitaConfiguracao;
    HabilitaDesabilitaTEF;
  end;

  //Abrir pesquisa unidade de medida
  UClassECF.AbrirQueryPesquisaUnidadeMedida();
  //Abrir soft house
  UClassSoftHouse.AbrirQueryLista;
  //Abrir Forma Pgto
  UClassECFFormaPgto.AbrirQueryLista(DMECF.fdqryTB_ECFECF_ID.AsInteger);
  //Abrir Forma Rel Gerencial
  UClassECFRelGerencial.AbrirQueryLista(DMECF.fdqryTB_ECFECF_ID.AsInteger);
  //Abrir unidade fracionado
  UClassECF.AbrirQueryListaUnidadeFracionada(DMECF.fdqryTB_ECFECF_ID.AsInteger);
  // Abrir Query Lista Grupo para Lookup
  UClassProdGrupo.AbrirQueryLista;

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
    btnIncluirAliquota.Enabled := False;
    btnHorarioVerao.Enabled := False;
    PodeLiberarConexaoBalanca;
  end;

  CarregarDadosGrupo;
end;

procedure TfrmManECF.btnIncluirAliquotaClick(Sender: TObject);
var
  vAbertura: TParametro;
begin
  inherited;
  try
    frmCadAliquotas := TfrmCadAliquotas.Create(Self, 'A', vAbertura);
    frmCadAliquotas.ShowModal;
  finally
    frmCadAliquotas.Release;
  end;
end;

procedure TfrmManECF.btnAlterarClienteClick(Sender: TObject);
var
  vAberturaCliente: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMECF.fdqryTB_ECFECF_CODIGO_CONSUMIDOR.AsInteger > 0))then
    Exit;
  vAberturaCliente.pInteger01 := DMECF.fdqryTB_ECFECF_CODIGO_CONSUMIDOR.AsInteger;
  try
    FrmManCliente := TFrmManCliente.Create(Self, 'A', vAberturaCliente);
    FrmManCliente.ShowModal;
  finally
    FrmManCliente.Release;
    dbcbbECF_CODIGO_CONSUMIDOR.SetFocus;
  end;
end;

procedure TfrmManECF.btnAlterarGrupoClick(Sender: TObject);
var
  vAberturaGrupo: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMECF.fdqryTB_ECFECF_HOTEL_GRUPO.AsInteger > 0))then
    Exit;
  vAberturaGrupo.pInteger01 := DMECF.fdqryTB_ECFECF_HOTEL_GRUPO.AsInteger;
  try
    FrmManProdGrupo := TFrmManProdGrupo.Create(Self, 'A', vAberturaGrupo);
    FrmManProdGrupo.ShowModal;
  finally
    FrmManProdGrupo.Release;
    dbedtECF_HOTEL_GRUPO.SetFocus;
  end;
end;

procedure TfrmManECF.btnAlterarPgtoClick(Sender: TObject);
begin
  inherited;
  vAcaoPgto := 'A';
  AbrirFormularioManutencaoPgto;
end;

procedure TfrmManECF.btnAlterarSoftHouseClick(Sender: TObject);
var
  vAberturaSoftHouse: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (not (DMECF.fdqryTB_ECFECF_SOFT_HOUSE.AsInteger > 0))then
      Exit;
    vAberturaSoftHouse.pInteger01 := DMECF.fdqryTB_ECFECF_SOFT_HOUSE.AsInteger;
    try
      frmManSoftHouse := TfrmManSoftHouse.Create(Self, 'A', vAberturaSoftHouse);
      frmManSoftHouse.ShowModal;
    finally
      frmManSoftHouse.Release;
    end;
    DMSoftHouse.fdqryLISTA_SOFTHOUSE.Refresh;
  finally
    cbbECF_SOFT_HOUSE.SetFocus;
  end;
end;

procedure TfrmManECF.btnArquivoClick(Sender: TObject);
begin
  inherited;
  if dlgOpenPicPicture.Execute then
    DMECF.fdqryTB_ECFECF_ARQUIVO_IMPRESSAO.AsString := Copy(dlgOpenPicPicture.FileName, 1, 255);
end;

procedure TfrmManECF.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' no ECF?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassECF.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMECF.fdqryTB_ECF), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManECF.btnCarregarPgtoClick(Sender: TObject);
var
  i: Integer;
  vAberturaPgto: TParametro;
begin
  inherited;
  if MessageDlg('Todas as formas de pagamento serão excluídas e carregas novamente.' + sLineBreak +
                'Será preciso reconfigurar.' + sLineBreak +
                'Confirma a operação ?',mtConfirmation,mbYesNoCancel,0) = mrYes
  then
    UClassECFFormaPgto.DeletaFormaPgto(DMECF.fdqryTB_ECFECF_ID.AsInteger)
  else
    Exit;

  vAberturaPgto.pInteger01 := 0;
  vAberturaPgto.pInteger02 := DMECF.fdqryTB_ECFECF_ID.AsInteger;
  {Lê formas de Pagamento do ECF}
  DMECF.ECFImpressora.CarregaFormasPagamento;
  for i := 0 to (DMECF.ECFImpressora.FormasPagamento.Count -1) do
  begin
    //se a forma de pagamento não existir no banco inclui
    if not(UClassECFFormaPgto.VerificaExisteFormaPgto(DMECF.fdqryTB_ECFECF_ID.AsInteger, DMECF.ECFImpressora.FormasPagamento[i].Indice)) then
    begin
      UClassECFFormaPgto.IniciarCadastro('I', vAberturaPgto);
      DMECF.fdqryTB_ECF_FORMA_PGTOECFF_INDICE.AsString    := DMECF.ECFImpressora.FormasPagamento[i].Indice;
      DMECF.fdqryTB_ECF_FORMA_PGTOECFF_DESCRICAO.AsString := DMECF.ECFImpressora.FormasPagamento[i].Descricao;
      if (DMECF.ECFImpressora.FormasPagamento[i].PermiteVinculado = True) then
        DMECF.fdqryTB_ECF_FORMA_PGTOECFF_VINCULADO.AsString := 'S';
      UClassECFFormaPgto.FinalizarCadastro('CON', Acao, False);
    end;
  end;
  //se puxou tudo direitinho mostro a mensagem
  if (DMECF.fdqryLISTA_ECF_FORMA_PGTO.RecordCount > 0) then
    MessageDlg('Formas de Pagamento atualizada com sucesso.', mtInformation, [mbOk], 0);
  //atualizo o grid com as formas de pagamento
  DMECF.fdqryLISTA_ECF_FORMA_PGTO.Refresh;
end;

procedure TfrmManECF.btnCarregarRelGerClick(Sender: TObject);
var
  i: Integer;
  vAberturaGerencial: TParametro;
begin
  inherited;
  {Lê formas de Pagamento do ECF}
  DMECF.ECFImpressora.CarregaRelatoriosGerenciais;
  for i := 0 to (DMECF.ECFImpressora.RelatoriosGerenciais.Count -1) do
  begin
    //se a forma de pagamento não existir no banco inclui
    if not(UClassECFRelGerencial.VerificaExisteRelGerencial(DMECF.fdqryTB_ECFECF_ID.AsInteger, DMECF.ECFImpressora.RelatoriosGerenciais[i].Indice)) then
    begin
      UClassECFRelGerencial.IniciarCadastro('I', vAberturaGerencial);
      DMECF.fdqryTB_ECF_REL_GERENCIALECFR_INDICE.AsString    := DMECF.ECFImpressora.RelatoriosGerenciais[i].Indice;
      DMECF.fdqryTB_ECF_REL_GERENCIALECFR_DESCRICAO.AsString := DMECF.ECFImpressora.RelatoriosGerenciais[i].Descricao;
      UClassECFRelGerencial.FinalizarCadastro('CON', Acao, False);
    end;
  end;
  //se puxou tudo direitinho mostro a mensagem
  if (DMECF.fdqryLISTA_ECF_REL_GERENCIAL.RecordCount > 0) then
    MessageDlg('Relatório Gerencial atualizada com sucesso.', mtInformation, [mbOk], 0);
  //atualizo o grid com as formas de pagamento
  DMECF.fdqryLISTA_ECF_REL_GERENCIAL.Refresh;
end;

procedure TfrmManECF.btnConectarClick(Sender: TObject);
var
  vConectado : boolean;
  vFile : TextFile;
  vArquivoIni : TIniFile;
begin
  inherited;
  try
    try
      Self.Enabled := False ;

      DMECF.ECFImpressora.Porta := DMECF.fdqryTB_ECFECF_PORTA.AsString;
      DMECF.ECFImpressora.Modelo := TACBrECFModelo(DMECF.fdqryTB_ECFECF_MODELO.AsInteger);
      DMECF.ECFImpressora.Device.Baud := DMECF.fdqryTB_ECFECF_VELOCIDADE.AsInteger;

      if (dbedtECF_TIME_OUT.Value = 0) then
        dbedtECF_TIME_OUT.Text := '10';

      DMECF.ECFImpressora.TimeOut := StrToInt(dbedtECF_TIME_OUT.Text);

       if (DMECF.fdqryTB_ECFECF_MODELO.AsInteger = 0) then
          if not DMECF.ECFImpressora.AcharECF(True,False) then
          begin
             MessageDlg('Nenhum ECF encontrado.',mtInformation,[mbOk],0) ;
             exit ;
          end ;

       DMECF.ECFImpressora.Ativar;

       if (DMECF.ECFImpressora.Ativo = True) then
       begin
         imgOffLine.Visible := False;
         imgOnline.Visible  := True;
         vEcfConectado      := True;
         lblStatusConectado.Caption := 'Conectado';
         btnConectar.Enabled := False;
         //Só libero pois está conectado no ECF
         btnConfirmar.Enabled := True;
         btnIncluirAliquota.Enabled := True;
         btnHorarioVerao.Enabled := True;
       end
       else
       begin
         imgOffLine.Visible := True;
         imgOnline.Visible  := False;
         lblStatusConectado.Caption := 'Desconectado';
       end;

       DMECF.fdqryTB_ECFECF_NUMERO_SERIE.AsString := DMECF.ECFImpressora.NumSerie;
       DMECF.fdqryTB_ECFECF_MARCA.AsString := DMECF.ECFImpressora.SubModeloECF;

       if (DMECF.fdqryTB_ECFECF_NUMERO_CX.AsString = EmptyStr) then
         DMECF.fdqryTB_ECFECF_NUMERO_CX.AsString := FormatFloat('000', StrToFloatDef(DMECF.ECFImpressora.NumECF, 0));

    finally
       Self.Enabled := True;
    end ;
  finally

  end;
end;

procedure TfrmManECF.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o ECF?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassECF.FinalizarCadastro('CON', Acao);
    if (Acao <> 'E') and (Acao <> 'V') then
      CriarArquivosConfiguracao;
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMECF.fdqryTB_ECF), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManECF.btnExcluiPgtoClick(Sender: TObject);
begin
  inherited;
  vAcaoPgto := 'E';
  AbrirFormularioManutencaoPgto;
end;

procedure TfrmManECF.btnExcluirCodBarrasClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'E')and (MessageDlg('Deseja excluir a Unidade?', mtConfirmation, mbYesNo, 0) = mrNo)) then
      Exit;
    UClassECF.ExcluirUnidadeFracionada(DMECF.fdqryTB_ECFECF_ID.AsInteger, DMECF.fdqryLISTA_UN_FRACIONADAUNF_UNIDADE.AsString);
    DMECF.fdqryLISTA_UN_FRACIONADA.Refresh;
    MessageDlg('Unidade excluída com Sucesso!', mtInformation, [mbOk], 0);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMECF.fdqryLISTA_UN_FRACIONADA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManECF.btnExcluirRelGerClick(Sender: TObject);
begin
  inherited;
  vAcaoGerencial := 'E';
  AbrirFormularioManutencaoRelGerencial;
end;

procedure TfrmManECF.btnHorarioVeraoClick(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Deseja alterar o Horário de Verão da Impressora?', mtConfirmation, mbYesNo, 0) = mrYes) then
    begin
      DMECF.ECFImpressora.MudaHorarioVerao;
      MessageDlg('Comando executado com sucesso.', mtInformation, [mbOK], 0);
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMECF.fdqryTB_ECF), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManECF.btnIncluirClienteClick(Sender: TObject);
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

procedure TfrmManECF.btnIncluirCodBarrasClick(Sender: TObject);
var
  vProduto: string;
begin
  inherited;
  if (cbbUnidade.Text = EmptyStr) then
    Exit;
  try
    try
      vProduto := UClassECF.VerificaUnidadeFracionada(DMECF.fdqryTB_ECFECF_ID.AsInteger, cbbUnidade.Text);
      if (vProduto <> EmptyStr)  then
        raise Exception.Create('Unidade já cadastrada. Tente outra.');
      UClassECF.IncluirUnidadeFracionada(DMECF.fdqryTB_ECFECF_ID.AsInteger, cbbUnidade.Text);
      //MessageDlg('Unidade incluída com Sucesso!', mtInformation, [mbOk], 0);
      DMECF.fdqryLISTA_UN_FRACIONADA.Refresh;
      cbbUnidade.Text := EmptyStr;
    except
      on E : Exception do
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMECF.fdqryLISTA_UN_FRACIONADA), mtWarning, [mbOK], 0);
      end;
    end;
  finally
    cbbUnidade.SetFocus;
  end;
end;

procedure TfrmManECF.btnIncluirGrupoClick(Sender: TObject);
var
  vAberturaGrupo: TParametro;
begin
  inherited;
  vAberturaGrupo.pInteger01 := 0;
  try
    FrmManProdGrupo := TFrmManProdGrupo.Create(Self, 'I', vAberturaGrupo);
    FrmManProdGrupo.ShowModal;
  finally
    FrmManProdGrupo.Release;
    dbedtECF_HOTEL_GRUPO.SetFocus;
  end;
  // Comita Transação Cliente para gravar no banco
  // e não dar erro de chave estrangeira ao gravar Recebimento
  if (DMProdGrupo.fdtrnsProdGrupo.Active) then
    DMProdGrupo.fdtrnsProdGrupo.CommitRetaining;
end;

procedure TfrmManECF.btnIncluirPgtoClick(Sender: TObject);
var
  vAberturaPgto: TParametro;
begin
  inherited;
  vAcaoPgto := 'I';
  AbrirFormularioManutencaoPgto;
end;

procedure TfrmManECF.btnIncluirRelGerClick(Sender: TObject);
begin
  inherited;
  btnCarregarRelGerClick(Sender);
  vAcaoGerencial := 'I';
  AbrirFormularioManutencaoRelGerencial;
end;

procedure TfrmManECF.btnIncluirSoftHouseClick(Sender: TObject);
var
  vAberturaSoftHouse: TParametro;
begin
  inherited;
  vAberturaSoftHouse.pInteger01 := 0;
  try
    frmManSoftHouse := TfrmManSoftHouse.Create(Self, 'I', vAberturaSoftHouse);
    frmManSoftHouse.ShowModal;
  finally
    frmManSoftHouse.Release;
  end;
  // Refresh SoftHouse Incluído ficar Acessivel
  DMSoftHouse.fdqryLISTA_SOFTHOUSE.Refresh;
end;

procedure TfrmManECF.btnLerPesoClick(Sender: TObject);
begin
  inherited;
  if (btnLerPeso.Enabled) then
    BuscaPesoBalanca;
end;

procedure TfrmManECF.btnPromissoriaClick(Sender: TObject);
begin
  inherited;
  if dlgOpenPicPicture.Execute then
    DMECF.fdqryTB_ECFECF_ARQUIVO_PROMISSORIA.AsString := Copy(dlgOpenPicPicture.FileName, 1, 255);
end;

procedure TfrmManECF.btnSansupClick(Sender: TObject);
begin
  inherited;
  if dlgOpenPicPicture.Execute then
    DMECF.fdqryTB_ECFECF_ARQUIVO_SAN_SUP.AsString := Copy(dlgOpenPicPicture.FileName, 1, 255);
end;

procedure TfrmManECF.btnTestarBalancaClick(Sender: TObject);
begin
  inherited;
  if (btnTestarBalanca.Enabled) then
    TestarConfiguracaoBalanca;
end;

procedure TfrmManECF.btnVisualizarPgtoClick(Sender: TObject);
begin
  inherited;
  vAcaoPgto := 'V';
  AbrirFormularioManutencaoPgto;
end;

procedure TfrmManECF.btnVisualizarRelGerClick(Sender: TObject);
begin
  inherited;
  vAcaoGerencial := 'V';
  AbrirFormularioManutencaoRelGerencial;
end;

procedure TfrmManECF.BuscaPesoBalanca;
var
  vValid: Integer;
  vPeso: Double;
  vResposta: string;
begin
   vPeso := DMECF.ECFBalanca.LePeso(2000);
   if vPeso > 0 then
   begin
      edtPeso.Text := FormatFloat('###,0.000', vPeso);
      lblPesoTeste.Caption := 'Leitura OK.';
   end
   else
    begin
      vValid := Trunc(DMECF.ECFBalanca.UltimoPesoLido);
      case vValid of
         0 : lblPesoTeste.Caption := 'Coloque o produto' + sLineBreak + 'sobre a Balança.' ;
        -1 : lblPesoTeste.Caption := 'Peso Instável.'  + sLineBreak + 'Tente Nova Leitura.' ;
        -2 : lblPesoTeste.Caption := 'Peso Negativo.' ;
        -9 : lblPesoTeste.Caption := 'Balança não encontrada.' + sLineBreak + 'Desligada ou não conectada.' ;
       -10 : lblPesoTeste.Caption := 'Sobrepeso.' ;
      end;
    end ;
end;

procedure TfrmManECF.CarregarDadosCliente;
Var
  objCliente : TCliente;
begin
  objCliente := TCliente.Create;
  try
    if (not (DMECF.fdqryTB_ECFECF_CODIGO_CONSUMIDOR.AsInteger > 0)) then
      exit;
    //Carregando o objeto cliente;
    objCliente := UClassCliente.RetornarDadosCliente(DMECF.fdqryTB_ECFECF_CODIGO_CONSUMIDOR.AsInteger);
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

procedure TfrmManECF.CarregarDadosGrupo;
var
  vProdGrupo: TProdGrupo;
begin
  if (dbedtECF_HOTEL_GRUPO.Text = EmptyStr) then
  begin
    edtDescricaoGrupo.Clear;
    Exit;
  end;
  vProdGrupo := UClassProdGrupo.RetornaDadosGrupo(DMECF.fdqryTB_ECFECF_HOTEL_GRUPO.AsInteger);
  try
    if (vProdGrupo.PGruId = 0) then
    begin
      edtDescricaoGrupo.Clear;
      dbedtECF_HOTEL_GRUPO.Clear;
      dbedtECF_HOTEL_GRUPO.SetFocus;
      raise Exception.Create('Grupo informado não existe.');
    end;
    edtDescricaoGrupo.Text := vProdGrupo.PGruDescricao;
  finally
    FreeAndNil(vProdGrupo);
  end;
end;

procedure TfrmManECF.cbbECF_SOFT_HOUSEPropertiesChange(Sender: TObject);
begin
  inherited;
  HabilitaDesabilitaConfiguracao;
end;

procedure TfrmManECF.chckECF_TIPO_PROMISSORIAClick(Sender: TObject);
begin
  inherited;
  HabilitaDesabilitaConfiguracao;
end;

procedure TfrmManECF.chckECF_TIPO_PROMISSORIAExit(Sender: TObject);
begin
  inherited;
  HabilitaDesabilitaConfiguracao;
end;

procedure TfrmManECF.chck1PropertiesChange(Sender: TObject);
begin
  inherited;
  HabilitaDesabilitaConfiguracao;
end;

procedure TfrmManECF.CriarArquivoAux;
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

procedure TfrmManECF.CriarArquivosConfiguracao;
begin
  // Cria apenas quando for impressora Fiscal
  if (DMECF.fdqryTB_ECFECF_MODELO.AsInteger > 1) then
  begin
    CriarListaArquivos;

    //Abrir soft house
    UClassSoftHouse.AbrirQueryPesquisa(DMECF.fdqryTB_ECFECF_SOFT_HOUSE.AsInteger);

    DMECF.ECFImpressora.ArqLOG                   := ExtractFilePath(Application.ExeName) + 'LogCONFIGURA.txt';
    DMECF.ECFPAF.Path                            := ExtractFilePath(Application.ExeName) + '\ECF\';
    DMECF.ECFAAC.IdentPAF.Empresa.RazaoSocial    := DMSoftHouse.fdqryPESQUISA_SOFT_HOUSESFT_RAZAO_SOCIAL.AsString;
    DMECF.ECFAAC.IdentPAF.Empresa.CNPJ           := DMSoftHouse.fdqryPESQUISA_SOFT_HOUSESFT_CNPJ.AsString;
    DMECF.ECFAAC.IdentPAF.Empresa.IE             := DMSoftHouse.fdqryPESQUISA_SOFT_HOUSESFT_IE.AsString;
    DMECF.ECFAAC.IdentPAF.Empresa.IM             := DMSoftHouse.fdqryPESQUISA_SOFT_HOUSESFT_IM.AsString;
    DMECF.ECFAAC.IdentPAF.Empresa.Endereco       := DMSoftHouse.fdqryPESQUISA_SOFT_HOUSESFT_ENDERECO.AsString + ', ' + DMSoftHouse.fdqryPESQUISA_SOFT_HOUSESFT_NUMERO.AsString;
    DMECF.ECFAAC.IdentPAF.Empresa.Cidade         := DMSoftHouse.fdqryPESQUISA_SOFT_HOUSECID_NOME.AsString;
    DMECF.ECFAAC.IdentPAF.Empresa.Cep            := DMSoftHouse.fdqryPESQUISA_SOFT_HOUSESFT_CEP.AsString;
    DMECF.ECFAAC.IdentPAF.Empresa.Telefone       := DMSoftHouse.fdqryPESQUISA_SOFT_HOUSESFT_TELEFONE.AsString;
    DMECF.ECFAAC.IdentPAF.Empresa.Email          := DMSoftHouse.fdqryPESQUISA_SOFT_HOUSESFT_EMAIL.AsString;
    DMECF.ECFAAC.IdentPAF.Empresa.Uf             := DMSoftHouse.fdqryPESQUISA_SOFT_HOUSEEST_SIGLA.AsString;
    DMECF.ECFAAC.IdentPAF.Empresa.Contato        := DMSoftHouse.fdqryPESQUISA_SOFT_HOUSESFT_CONTATO.AsString;
    DMECF.ECFAAC.IdentPAF.NumeroLaudo            := DMSoftHouse.fdqryPESQUISA_SOFT_HOUSESFT_PAF_NUMERO_LAUDO.AsString;
    DMECF.ECFAAC.IdentPAF.VersaoER               := DMSoftHouse.fdqryPESQUISA_SOFT_HOUSESFT_PAF_VERSAO_ER.AsString;
    DMECF.ECFAAC.IdentPAF.Paf.Nome               := DMSoftHouse.fdqryPESQUISA_SOFT_HOUSESFT_PAF_NOME.AsString;
    DMECF.ECFAAC.IdentPAF.Paf.Versao             := DMSoftHouse.fdqryPESQUISA_SOFT_HOUSESFT_PAF_VERSAO_EXE.AsString;
    DMECF.ECFAAC.IdentPAF.Paf.PrincipalExe.Nome  := DMSoftHouse.fdqryPESQUISA_SOFT_HOUSESFT_PAF_NOME_EXE.AsString;
    DMECF.ECFAAC.IdentPAF.Paf.PrincipalExe.MD5   := DMSoftHouse.fdqryPESQUISA_SOFT_HOUSESFT_PAF_MD5.AsString;
    DMECF.ECFAAC.IdentPAF.Paf.Linguagem          := DMSoftHouse.fdqryPESQUISA_SOFT_HOUSESFT_PAF_LINGUAGEM.AsString;
    DMECF.ECFAAC.IdentPAF.Paf.BancoDados         := DMSoftHouse.fdqryPESQUISA_SOFT_HOUSESFT_PAF_BANCO_DADOS.AsString;
    DMECF.ECFAAC.IdentPAF.Paf.SistemaOperacional := DMSoftHouse.fdqryPESQUISA_SOFT_HOUSESFT_PAF_SO.AsString;

    DMECF.ECFAAC.NomeArquivoAux := ExtractFilePath(Application.ExeName) + '\ECF\AAX.TXT';
    DMECF.ECFAAC.IdentPAF.ArquivoListaAutenticados.Nome := 'ListaArquivos.TXT'; {nome do arquivo contendo a lista de autenticados}
    DMECF.ECFAAC.IdentPAF.ArquivoListaAutenticados.MD5  := DMECF.ECFEAD.MD5FromFile(ExtractFilePath(Application.ExeName) + '\ECF\ListaArquivos.TXT'); {md5 do arquivo, mesmo que vai impresso nos cupons}

    if (FileExists(ExtractFilePath(Application.ExeName) + 'FrenteFiscal.exe')) then
    begin
      {adicionar os arquivos adicionados ao arquivo da lista de autenticados}
      with DMECF.ECFAAC.IdentPAF.OutrosArquivos.New do
      begin
        Nome := ExtractFilePath(Application.ExeName) + 'FrenteFiscal.exe';
        MD5  := DMECF.ECFEAD.MD5FromFile(ExtractFilePath(Application.ExeName) + 'FrenteFiscal.exe');
      end;
    end;

    {Funcionalidades}
    DMECF.ECFAAC.IdentPAF.Paf.TipoFuncionamento   := tpfParametrizavel;
    DMECF.ECFAAC.IdentPAF.Paf.TipoDesenvolvimento := tpdComercializavel;
    DMECF.ECFAAC.IdentPAF.Paf.IntegracaoPAFECF    := tpiRetaguarda;

    //parametros de nao concomitancia
    DMECF.ECFAAC.IdentPAF.Paf.RealizaPreVenda       := True;
    DMECF.ECFAAC.IdentPAF.Paf.RealizaDAVECF         := False;
    DMECF.ECFAAC.IdentPAF.Paf.RealizaDAVNaoFiscal   := True;
    DMECF.ECFAAC.IdentPAF.Paf.RealizaDAVOS          := False;
    DMECF.ECFAAC.IdentPAF.Paf.DAVConfAnexoII        := True;
    DMECF.ECFAAC.IdentPAF.Paf.RealizaLancamentoMesa := False;

    // aplicações especiais
    DMECF.ECFAAC.IdentPAF.Paf.IndiceTecnicoProd        := False;
    DMECF.ECFAAC.IdentPAF.Paf.BarSimilarECFRestaurante := False;
    DMECF.ECFAAC.IdentPAF.Paf.BarSimilarECFComum       := False;
    DMECF.ECFAAC.IdentPAF.Paf.BarSimilarBalanca        := False;
    DMECF.ECFAAC.IdentPAF.Paf.UsaImpressoraNaoFiscal   := False;
    DMECF.ECFAAC.IdentPAF.Paf.DAVDiscrFormula          := False;

    //criterios por uf
    DMECF.ECFAAC.IdentPAF.Paf.RecompoeGT := True;
    DMECF.ECFAAC.IdentPAF.Paf.CupomMania := False;
    DMECF.ECFAAC.IdentPAF.Paf.MinasLegal := True;

    // ECFS Autorizados para uso
    DMECF.ECFAAC.IdentPAF.ECFsAutorizados.Clear;

    with DMECF.ECFAAC.IdentPAF.ECFsAutorizados.New do
    begin
      NumeroSerie := DMECF.ECFImpressora.NumSerie;
      ValorGT     := DMECF.ECFImpressora.GrandeTotal;
      CRO         := StrToInt(DMECF.ECFImpressora.NumCRO);
      CNI         := 0; {?????? Verificar isso depois}
    end;

    DMECF.ECFAAC.SalvarArquivo;
  end;

  GravarIni;
  //GravarConfigOrcamento;
end;

procedure TfrmManECF.CriarListaArquivos;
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

procedure TfrmManECF.dbcbbECF_BAL_MODELOChange(Sender: TObject);
begin
  inherited;
  PodeLiberarConexaoBalanca;
end;

procedure TfrmManECF.dbcbbECF_BAL_MODELOExit(Sender: TObject);
begin
  inherited;
  PodeLiberarConexaoBalanca;
end;

procedure TfrmManECF.dbcbbECF_BAL_PORTAChange(Sender: TObject);
begin
  inherited;
  PodeLiberarConexaoBalanca;
end;

procedure TfrmManECF.dbcbbECF_BAL_PORTAExit(Sender: TObject);
begin
  inherited;
  PodeLiberarConexaoBalanca;
end;

procedure TfrmManECF.dbcbbECF_CODIGO_CONSUMIDORButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassCliente.RetornaQueryPesquisa, 800, 600);
  FrmPesquisar.Caption := Self.Caption + 'Clientes';
  try
    if frmPesquisar.ShowModal = mrOk then
    begin
      DMECF.fdqryTB_ECFECF_CODIGO_CONSUMIDOR.AsInteger := DMCliente.fdqryPESQUISA_CLIENTECLI_ID.AsInteger;
      CarregarDadosCliente;
    end;
  finally
    FrmPesquisar.Release;
    UClassCliente.FecharQueryPesquisa;
  end;
end;

procedure TfrmManECF.dbcbbECF_CODIGO_CONSUMIDORExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCliente;
    HabilitaDesabilitaConfiguracao;
    if (DMECF.fdqryTB_ECFECF_CODIGO_CONSUMIDOR.AsInteger > 0) then
      dbcbbECF_MODELO.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManECF.dbcbbECF_MODELO_IMPRESSAOChange(Sender: TObject);
begin
  inherited;
  HabilitaDesabilitaConfiguracao;
end;

procedure TfrmManECF.dbcbbECF_ORCAMENTO_IMP_BOBINAChange(Sender: TObject);
begin
  inherited;
  HabilitaDesabilitaConfiguracao;
end;

procedure TfrmManECF.dbcbbECF_ORCAMENTO_TIPO_FOLHAChange(Sender: TObject);
begin
  inherited;
  HabilitaDesabilitaConfiguracao;
end;

procedure TfrmManECF.dbcbbECF_TEM_TEFChange(Sender: TObject);
begin
  inherited;
  HabilitaDesabilitaTEF;
end;

procedure TfrmManECF.dbcbbECF_TEM_TEFExit(Sender: TObject);
begin
  inherited;
  HabilitaDesabilitaTEF;
end;

procedure TfrmManECF.dbedtECF_BAL_CODIGOChange(Sender: TObject);
begin
  inherited;
  MontaEtiquetaBalanca;
end;

procedure TfrmManECF.dbedtECF_BAL_CODIGOExit(Sender: TObject);
begin
  inherited;
  MontaEtiquetaBalanca;
end;

procedure TfrmManECF.dbedtECF_BAL_TAMANHOChange(Sender: TObject);
begin
  inherited;
  MontaEtiquetaBalanca;
end;

procedure TfrmManECF.dbedtECF_BAL_TAMANHOExit(Sender: TObject);
begin
  inherited;
  MontaEtiquetaBalanca;
end;

procedure TfrmManECF.dbedtECF_CAMINHO_IMAGENSButtonClick(Sender: TObject);
begin
  inherited;
  if (JvSelectDirectory1.Execute) then
    DMECF.fdqryTB_ECFECF_CAMINHO_IMAGENS.AsString :=  JvSelectDirectory1.Directory;
end;

procedure TfrmManECF.dbedtECF_HOTEL_GRUPOButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMProdGrupo.fdqryLISTA_GRUPO, 740, 600);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Grupo de Produtos';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMECF.fdqryTB_ECFECF_HOTEL_GRUPO.AsInteger := DMProdGrupo.fdqryLISTA_GRUPOPGRU_ID.AsInteger;
      CarregarDadosGrupo;
      dbedtECF_HOTEL_GRUPO.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TfrmManECF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  DMSoftHouse.fdqryTB_SOFTHOUSE.Close;
  DMECF.fdqryPESQUISA_UNIDADE_MEDIDA.Close;
  DMECF.fdqryLISTA_ECF_FORMA_PGTO.Close;
  DMECF.fdqryLISTA_ECF_REL_GERENCIAL.Close;
  DMECF.fdqryLISTA_UN_FRACIONADA.Close;
  DMProdGrupo.fdqryLISTA_GRUPO.Close();

  if (DMECF.fdtrnsEcf.Active) then
    DMECF.fdtrnsEcf.Commit;

  //Desativar impressora
  DMECF.ECFImpressora.Desativar;

  //Fechar auditoria
  if (DMAuditoria.fdqryAUDITORIA_REGISTRO.Active) then
    DMAuditoria.fdqryAUDITORIA_REGISTRO.Close;
end;

procedure TfrmManECF.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Acao = 'I') or (Acao = 'A') then
  begin
    if (pgcECF.ActivePage = tsConfiguracao) then
    begin
      if (Key = VK_F2) and (btnConectar.Enabled = True) then
        btnConectar.Click
      else
      if (Key = VK_F2) and (btnConectar.Enabled = False) then
        btnIncluirAliquota.Click
      else
      if (Key = VK_F3) and (btnConectar.Enabled = False) then
        btnHorarioVerao.Click;
    end
    else
    if (pgcECF.ActivePage = tsFormaPgto) then
    begin
      if (Key = VK_F1) then
        btnCarregarPgto.Click;
      if (Key = VK_F2) then
        btnIncluirPgto.Click;
      if (Key = VK_F3) then
        btnAlterarPgto.Click;
      if (Key = VK_F4) then
        btnVisualizarPgto.Click;
      if (Key = VK_F10) then
        btnExcluiPgto.Click;
    end
    else
    if (pgcECF.ActivePage = tsBalanca) then
    begin
      if (Key = VK_F2) then
        btnTestarBalanca.Click;
      if (Key = VK_F3) then
        btnLerPeso.Click;
    end
    else
    if (pgcECF.ActivePage = tsRelatorioGerencial) then
    begin
      if (Key = VK_F2) then
        btnIncluirRelGerClick(Self);
      if ((Key = VK_F4) and (DMECF.fdqryLISTA_ECF_REL_GERENCIAL.RecordCount > 0)) then
        btnVisualizarRelGerClick(Self);
      if ((Key = VK_F10) and (DMECF.fdqryLISTA_ECF_REL_GERENCIAL.RecordCount > 0)) then
        btnExcluirRelGerClick(Self);
      if (Key = VK_F1) then
        btnCarregarRelGerClick(Self);
    end;
  end;
end;

procedure TfrmManECF.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassECF.IniciarCadastro(Acao, ParametroAbertura);
    AjustarControlesTela();
    if ((Acao = 'I') or (Acao = 'A')) then
      dbedtECF_DESCRICAO.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMECF.fdqryTB_ECF), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TfrmManECF.GravarConfigOrcamento();
var
  ArquivoINI : TIniFile;
  CaminhoINI : String;
begin
  caminhoINI := ExtractFilePath(Application.ExeName) + 'Conf.INI';
  ArquivoINI := TIniFile.Create(caminhoINI);
  try
    try
      ArquivoINI.WriteString('ORCAMENTO', 'Ordem impressao', DMECF.fdqryTB_ECFECF_ORDEM_IMPRESSAO.AsString);
      ArquivoINI.WriteString('ORCAMENTO', 'Tipo Impressao', DMECF.fdqryTB_ECFECF_ORCAMENTO_IMP_BOBINA.AsString);
      ArquivoINI.WriteString('ORCAMENTO', 'Arquivo impressao', DMECF.fdqryTB_ECFECF_ARQUIVO_IMPRESSAO.AsString);
      ArquivoINI.WriteString('ORCAMENTO', 'Arquivo promissoria', DMECF.fdqryTB_ECFECF_ARQUIVO_PROMISSORIA.AsString);
      ArquivoINI.WriteString('ORCAMENTO', 'Arquivo Sangria Suprimento', DMECF.fdqryTB_ECFECF_ARQUIVO_SAN_SUP.AsString);
      ArquivoINI.WriteString('ORCAMENTO', 'Mostrar Preview', DMECF.fdqryTB_ECFECF_ORCAMENTO_MOSTRAR_PREVIEW.AsString);
      ArquivoINI.WriteString('ORCAMENTO', 'Mostrar Impressora', DMECF.fdqryTB_ECFECF_ORCAMENTO_MOSTRAR_IMP.AsString);
      ArquivoINI.WriteString('ORCAMENTO', 'Imprimir ao Gravar', DMECF.fdqryTB_ECFECF_IMPRIMIR_AO_GRAVAR.AsString);
      ArquivoINI.WriteString('ORCAMENTO', 'Imprimir Nome Empresa', DMECF.fdqryTB_ECFECF_IMPRIMIR_NOME_EMPRESA.AsString);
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

procedure TfrmManECF.GravarIni;
  Var ArqINI : String ;
      INI : TIniFile ;
begin
  ArqINI := (ExtractFilePath(Application.ExeName) + 'ECF\ConfiguraPDV.ini');
  INI := TIniFile.Create(ArqINI);
  try
     INI.WriteInteger('ECF','Ecf_ID',DMECF.fdqryTB_ECFECF_ID.AsInteger);
     INI.WriteInteger('ECF','Modelo',DMECF.fdqryTB_ECFECF_MODELO.AsInteger);
     INI.WriteString('ECF','Porta',DMECF.fdqryTB_ECFECF_PORTA.AsString);
     INI.WriteInteger('ECF','TimeOut',DMECF.fdqryTB_ECFECF_TIME_OUT.AsInteger);
     INI.WriteInteger('ECF','IntervaloAposComando',DMECF.fdqryTB_ECFECF_INTERVALO.AsInteger);
     INI.WriteBool('ECF','TentarNovamente',False);
     INI.WriteBool('ECF','BloqueiaMouseTeclado',True);
     INI.WriteBool('ECF','ExibeMsgAguarde',False);
     INI.WriteBool('ECF','ArredondaPorQtd',False);
     INI.WriteBool('ECF','GavetaSinalInvertido',False);
     INI.WriteBool('ECF','DescricaoGrande',False);
     INI.WriteString('ECF','SerialParams', DMECF.fdqryTB_ECFECF_VELOCIDADE.AsString);
     INI.WriteInteger('ECF','ConsumidorFinal',DMECF.fdqryTB_ECFECF_CODIGO_CONSUMIDOR.AsInteger);

     INI.WriteString('ECF','MensagemRodape',DMECF.fdqryTB_ECFECF_MENSAGEM_CUPOM.AsString);
     INI.WriteInteger('ECF','Qtde_Max_Normal',DMECF.fdqryTB_ECFECF_QTDE_MAX_INTEIRO.AsInteger);
     INI.WriteFloat('ECF','Qtde_Max_Fracao',DMECF.fdqryTB_ECFECF_QTDE_MAX_FRACIONADO.AsCurrency);
     INI.WriteString('ECF','Vender_Item_Negativo',DMECF.fdqryTB_ECFECF_VENDER_ESTOQUE_NEGATIVO.AsString);
     INI.WriteString('ECF','Imprimir_Debito_Cliente',DMECF.fdqryTB_ECFECF_IMPRIMIR_DEBITO.AsString);
     INI.WriteString('ECF','Pedir_Vendedor',DMECF.fdqryTB_ECFECF_IMPRIMIR_VENDEDOR.AsString);
     INI.WriteString('ECF','Pedir_Senha_Liberacao',DMECF.fdqryTB_ECFECF_PEDIR_LIBERACAO.AsString);
     INI.WriteString('ECF','Permitir_Lançar_Cheque',DMECF.fdqryTB_ECFECF_LANCAR_CHEQUE.AsString);
     INI.WriteString('ECF','Pedir_Liberacao_Parcelas_Prazo',DMECF.fdqryTB_ECFECF_LIBERAR_PARCELA.AsString);
     INI.WriteString('ECF','Comprovante_Varias_Promissorias',DMECF.fdqryTB_ECFECF_TIPO_PROMISSORIA.AsString);
     INI.WriteInteger('ECF','Comprovante_Qtde_Vias',DMECF.fdqryTB_ECFECF_QTDE_VIAS_PRAZO.AsInteger);
     INI.WriteString('ECF','Abrir_Consulta_Com_Dados',DMECF.fdqryTB_ECFECF_TIPO_CONSULTA.AsString);
     INI.WriteString('ECF','Qual_Estoque_Baixar',DMECF.fdqryTB_ECFECF_QUAL_ESTOQUE_BAIXAR.AsString);
     INI.WriteString('ECF','Restaurante',DMECF.fdqryTB_ECFECF_RESTAURANTE.AsString);
     INI.WriteInteger('ECF','Tempo_Atualizacao_Mesa',DMECF.fdqryTB_ECFECF_TEMPO_ATUALIZACAO.AsInteger);
     INI.WriteString('ECF','Imprimir_Descricao_2_Linhas',DMECF.fdqryTB_ECFECF_DESCRICAO_GRANDE.AsString);
     INI.WriteString('ECF','Indice_Conf_Mesas',DMECF.fdqryTB_ECFECF_INDICE_CONF_MESAS.AsString);
     INI.WriteString('ECF','Indice_Mesas_Abertas',DMECF.fdqryTB_ECFECF_INDICE_MESAS_ABERTAS.AsString);
     INI.WriteString('ECF','Arredondar_Qtde_Balanca',DMECF.fdqryTB_ECFECF_TRUNCAR_BALANCA.AsString);
     INI.WriteString('ECF','Controlar_Cartao_Credito',DMECF.fdqryTB_ECFECF_CONTROLAR_CARTAO_CREDITO.AsString);
     INI.WriteString('ECF','Preco_Padrao',DMECF.fdqryTB_ECFECF_PRECO_PADRAO.AsString);
     INI.WriteString('ECF','Tempo_Comanda_Consumindo',DMECF.fdqryTB_ECFECF_TEMPO_CONSUMINDO.AsString);
     INI.WriteString('ECF','Tempo_Comanda_Perdida',DMECF.fdqryTB_ECFECF_TEMPO_PERDIDA.AsString);
     INI.WriteString('ECF','Caminho_Imagens',DMECF.fdqryTB_ECFECF_CAMINHO_IMAGENS.AsString);
     INI.WriteString('ECF','Permitir_Desconto_Promocao',DMECF.fdqryTB_ECFECF_PERMITIR_DESCONTO_PROMOCAO.AsString);

     INI.WriteString('TEF','Tem_TEF',DMECF.fdqryTB_ECFECF_TEM_TEF.AsString);
     INI.WriteString('TEF','Codigo_Loja',DMECF.fdqryTB_ECF_TEFTEF_CODIGO_LOJA.AsString);
     INI.WriteString('TEF','Endereco_IP',DMECF.fdqryTB_ECF_TEFTEF_ENDERECO_IP.AsString);
     INI.WriteString('TEF','Numero_Terminal',DMECF.fdqryTB_ECF_TEFTEF_NUMERO_TERMINAL.AsString);
     INI.WriteInteger('TEF','Maximo_Cartoes',DMECF.fdqryTB_ECF_TEFTEF_MAXIMO_CARTOES.AsInteger);
     INI.WriteInteger('TEF','Porta_PinPad',DMECF.fdqryTB_ECF_TEFTEF_PIN_PAD_PORTA.AsInteger);
     INI.WriteString('TEF','Visor_Linha_1',DMECF.fdqryTB_ECF_TEFTEF_PIN_VISOR_LIN1.AsString);
     INI.WriteString('TEF','Visor_Linha_2',DMECF.fdqryTB_ECF_TEFTEF_PIN_VISOR_LIN2.AsString);

     INI.WriteBool('RFD','GerarRFD', True);
     INI.WriteString('RFD','SH_COO', DMECF.ECFImpressora.NumCOO);
     INI.WriteString('RFD','SH_RazaoSocial', DMSoftHouse.fdqryPESQUISA_SOFT_HOUSESFT_RAZAO_SOCIAL.AsString);
     INI.WriteString('RFD','SH_CNPJ', DMSoftHouse.fdqryPESQUISA_SOFT_HOUSESFT_CNPJ.AsString);
     INI.WriteString('RFD','SH_IE', DMSoftHouse.fdqryPESQUISA_SOFT_HOUSESFT_IE.AsString);
     INI.WriteString('RFD','SH_IM', DMSoftHouse.fdqryPESQUISA_SOFT_HOUSESFT_IM.AsString);
     INI.WriteString('RFD','SH_Aplicativo', DMSoftHouse.fdqryPESQUISA_SOFT_HOUSESFT_PAF_NOME.AsString);
     INI.WriteString('RFD','SH_NumeroAplicativo', '01');
     INI.WriteString('RFD','SH_VersaoAplicativo', DMSoftHouse.fdqryPESQUISA_SOFT_HOUSESFT_PAF_VERSAO_EXE.AsString);
     INI.WriteString('RFD','SH_Linha1', '');
     INI.WriteString('RFD','SH_Linha2', '');

     INI.WriteString('ACBRAAC','Razao_social'    , DMSoftHouse.fdqryPESQUISA_SOFT_HOUSESFT_RAZAO_SOCIAL.AsString);
     INI.WriteString('ACBRAAC','CNPJ'            , DMSoftHouse.fdqryPESQUISA_SOFT_HOUSESFT_CNPJ.AsString);
     INI.WriteString('ACBRAAC','IE'              , DMSoftHouse.fdqryPESQUISA_SOFT_HOUSESFT_IE.AsString);
     INI.WriteString('ACBRAAC','IM'              , DMSoftHouse.fdqryPESQUISA_SOFT_HOUSESFT_IM.AsString);
     INI.WriteString('ACBRAAC','Endereco'        , DMSoftHouse.fdqryPESQUISA_SOFT_HOUSESFT_ENDERECO.AsString + ', ' + DMSoftHouse.fdqryPESQUISA_SOFT_HOUSESFT_NUMERO.AsString);
     INI.WriteString('ACBRAAC','Cidade'          , DMSoftHouse.fdqryPESQUISA_SOFT_HOUSECID_NOME.AsString);
     INI.WriteString('ACBRAAC','Cep'             , DMSoftHouse.fdqryPESQUISA_SOFT_HOUSESFT_CEP.AsString);
     INI.WriteString('ACBRAAC','Telefone'        , DMSoftHouse.fdqryPESQUISA_SOFT_HOUSESFT_TELEFONE.AsString);
     INI.WriteString('ACBRAAC','Email'           , DMSoftHouse.fdqryPESQUISA_SOFT_HOUSESFT_EMAIL.AsString);
     INI.WriteString('ACBRAAC','UF'              , DMSoftHouse.fdqryPESQUISA_SOFT_HOUSEEST_SIGLA.AsString);
     INI.WriteString('ACBRAAC','Contato'         , DMSoftHouse.fdqryPESQUISA_SOFT_HOUSESFT_CONTATO.AsString);
     INI.WriteString('ACBRAAC','NumeroLaudo'     , DMSoftHouse.fdqryPESQUISA_SOFT_HOUSESFT_PAF_NUMERO_LAUDO.AsString);
     INI.WriteString('ACBRAAC','VersaoER'        , Copy(DMSoftHouse.fdqryPESQUISA_SOFT_HOUSESFT_PAF_VERSAO_ER.AsString, 1, 4));
     INI.WriteString('ACBRAAC','NomeAplicacao'   , DMSoftHouse.fdqryPESQUISA_SOFT_HOUSESFT_PAF_NOME.AsString);
     INI.WriteString('ACBRAAC','Versao'          , DMSoftHouse.fdqryPESQUISA_SOFT_HOUSESFT_PAF_VERSAO_EXE.AsString);
     INI.WriteString('ACBRAAC','NomeEXE'         , DMSoftHouse.fdqryPESQUISA_SOFT_HOUSESFT_PAF_NOME_EXE.AsString);
     INI.WriteString('ACBRAAC','MD5 EXE'         , DMSoftHouse.fdqryPESQUISA_SOFT_HOUSESFT_PAF_MD5.AsString);
     INI.WriteString('ACBRAAC','Linguagem'       , DMSoftHouse.fdqryPESQUISA_SOFT_HOUSESFT_PAF_LINGUAGEM.AsString);
     INI.WriteString('ACBRAAC','Banco_Dados'     , DMSoftHouse.fdqryPESQUISA_SOFT_HOUSESFT_PAF_BANCO_DADOS.AsString);
     INI.WriteString('ACBRAAC','Sistema'         , DMSoftHouse.fdqryPESQUISA_SOFT_HOUSESFT_PAF_SO.AsString);
     INI.WriteString('ACBRAAC','NomeArqAuxiliar' , 'AAX.TXT');

     INI.WriteBool('ACBRAAC','RealizaPreVenda'       , True);
     INI.WriteBool('ACBRAAC','RealizaDAVECF'         , False);
     INI.WriteBool('ACBRAAC','RealizaDAVNaoFiscal'   , True);
     INI.WriteBool('ACBRAAC','RealizaDAVOS'          , False);
     INI.WriteBool('ACBRAAC','DAVConfAnexoII'        , True);
     INI.WriteBool('ACBRAAC','RealizaLancamentoMesa' , False);

     INI.WriteBool('ACBRAAC','IndiceTecnicoProd'        , False);
     INI.WriteBool('ACBRAAC','BarSimilarECFRestaurante' , False);
     INI.WriteBool('ACBRAAC','BarSimilarECFComum'       , False);
     INI.WriteBool('ACBRAAC','BarSimilarBalanca'        , False);
     INI.WriteBool('ACBRAAC','UsaImpressoraNaoFiscal'   , False);
     INI.WriteBool('ACBRAAC','DAVDiscrFormula'          , False);

     INI.WriteBool('ACBRAAC','RecompoeGT' , True);
     INI.WriteBool('ACBRAAC','CupomMania' , False);
     INI.WriteBool('ACBRAAC','MinasLegal' , True);

     INI.WriteString('BALANCA','MONITORAR' , DMECF.fdqryTB_ECFECF_BAL_MONITORAR.AsString);
     INI.WriteInteger('BALANCA','MODELO' , DMECF.fdqryTB_ECFECF_BAL_MODELO.AsInteger);
     INI.WriteString('BALANCA','PORTA' , DMECF.fdqryTB_ECFECF_BAL_PORTA.AsString);
     INI.WriteString('BALANCA','VELOCIDADE' , DMECF.fdqryTB_ECFECF_BAL_VELOCIDADE.AsString);
     INI.WriteString('BALANCA','DATA' , DMECF.fdqryTB_ECFECF_BAL_DATA.AsString);
     INI.WriteInteger('BALANCA','PARITY' , DMECF.fdqryTB_ECFECF_BAL_PARITY.AsInteger);
     INI.WriteInteger('BALANCA','STOP' , DMECF.fdqryTB_ECFECF_BAL_STOP.AsInteger);
     INI.WriteInteger('BALANCA','HANDSHAKE' , DMECF.fdqryTB_ECFECF_BAL_HANDSHAKE.AsInteger);
     INI.WriteInteger('BALANCA','TIME_OUT' , DMECF.fdqryTB_ECFECF_BAL_TIME_OUT.AsInteger);
     INI.WriteInteger('BALANCA','CODIGO' , DMECF.fdqryTB_ECFECF_BAL_CODIGO.AsInteger);
     INI.WriteInteger('BALANCA','INICIO' , DMECF.fdqryTB_ECFECF_BAL_INICIO.AsInteger);
     INI.WriteInteger('BALANCA','TAMANHO' , DMECF.fdqryTB_ECFECF_BAL_TAMANHO.AsInteger);
     INI.WriteString('BALANCA','LER_PESO' , DMECF.fdqryTB_ECFECF_BAL_BUSCA_PESO.AsString);

     INI.WriteString('HOTEL','Habilitar' , DMECF.fdqryTB_ECFECF_HOTEL.AsString);
     INI.WriteInteger('HOTEL','Grupo' , DMECF.fdqryTB_ECFECF_HOTEL_GRUPO.AsInteger);
  finally
     INI.Free ;
  end ;
end;

procedure TfrmManECF.HabilitaDesabilitaConfiguracao;
begin
  pgcECF.Enabled := (DMECF.fdqryTB_ECFECF_CODIGO_CONSUMIDOR.AsInteger > 0);

  if (chckECF_TIPO_PROMISSORIA.Checked = True) then
    dbedtECF_QTDE_VIAS_PRAZO.Enabled := True
  else
    dbedtECF_QTDE_VIAS_PRAZO.Enabled := False;
end;

procedure TfrmManECF.HabilitaDesabilitaTEF;
begin
   if (DMECF.fdqryTB_ECFECF_TEM_TEF.AsString <> 'S') then
   begin
     dbedtTEF_CODIGO_LOJA.Enabled     := False;
     dbedtTEF_ENDERECO_IP.Enabled     := False;
     dbedtTEF_NUMERO_TERMINAL.Enabled := False;
     dbedtTEF_MAXIMO_CARTOES.Enabled  := False;
     dbedtTEF_PIN_PAD_PORTA.Enabled   := False;
   end
   else
   begin
     dbedtTEF_CODIGO_LOJA.Enabled     := True;
     dbedtTEF_ENDERECO_IP.Enabled     := True;
     dbedtTEF_NUMERO_TERMINAL.Enabled := True;
     dbedtTEF_MAXIMO_CARTOES.Enabled  := True;
     dbedtTEF_PIN_PAD_PORTA.Enabled   := True;
   end;
end;

procedure TfrmManECF.MontaEtiquetaBalanca;
begin
   //Verifico o tamanho do código
   if (DMECF.fdqryTB_ECFECF_BAL_TAMANHO.AsInteger > 6) then
   begin
     DMECF.fdqryTB_ECFECF_BAL_TAMANHO.AsInteger := 6;
     raise Exception.Create(TGlobal.GetInstance.UsuNome + ', tamanho não deve ser maior que 6(seis).');
   end;
   //Atualizo o código verificador
   lblVerificador.Caption := DMECF.fdqryTB_ECFECF_BAL_CODIGO.AsString;
   //Pinto os label conforme o tamanho
   if (DMECF.fdqryTB_ECFECF_BAL_TAMANHO.AsInteger > 0) then
   begin
      if (DMECF.fdqryTB_ECFECF_BAL_TAMANHO.AsInteger >= 1) then
      begin
        lblCodigo1.Font.Color := clRed;
        lblCodigo1.Caption := 'X';
      end
      else
      begin
        lblCodigo1.Font.Color := clBlue;
        lblCodigo1.Caption := '9';
      end;

      if (DMECF.fdqryTB_ECFECF_BAL_TAMANHO.AsInteger >= 2) then
      begin
        lblCodigo2.Font.Color := clRed;
        lblCodigo2.Caption := 'X';
      end
      else
      begin
        lblCodigo2.Font.Color := clBlue;
        lblCodigo2.Caption := '9';
      end;
      if (DMECF.fdqryTB_ECFECF_BAL_TAMANHO.AsInteger >= 3) then
      begin
        lblCodigo3.Font.Color := clRed;
        lblCodigo3.Caption := 'X';
      end
      else
      begin
        lblCodigo3.Font.Color := clBlue;
        lblCodigo3.Caption := '9';
      end;
      if (DMECF.fdqryTB_ECFECF_BAL_TAMANHO.AsInteger >= 4) then
      begin
        lblCodigo4.Font.Color := clRed;
        lblCodigo4.Caption := 'X';
      end
      else
      begin
        lblCodigo4.Font.Color := clBlue;
        lblCodigo4.Caption := '9';
      end;
      if (DMECF.fdqryTB_ECFECF_BAL_TAMANHO.AsInteger >= 5) then
      begin
        lblCodigo5.Font.Color := clRed;
        lblCodigo5.Caption := 'X';
      end
      else
      begin
        lblCodigo5.Font.Color := clBlue;
        lblCodigo5.Caption := '9';
      end;
      if (DMECF.fdqryTB_ECFECF_BAL_TAMANHO.AsInteger = 6) then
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

procedure TfrmManECF.pgcECFChange(Sender: TObject);
begin
  inherited;
  if (Acao <> 'V') then
  begin
    if (pgcECF.TabIndex = 0) then
      dbcbbECF_MODELO.SetFocus
    else
    if (pgcECF.TabIndex = 1) then
    begin
      if (vEcfConectado) then
      begin
        pnlFormaPgto.Enabled := True;
        btnIncluirPgto.SetFocus;
      end
      else
        pnlFormaPgto.Enabled := False;
    end
    else
    if (pgcECF.TabIndex = 2) then
    begin
      if (vEcfConectado) then
      begin
        pnlRelGerencial.Enabled := True;
        btnVisualizarRelGer.SetFocus;
      end
     else
        pnlRelGerencial.Enabled := False;
    end
    else
    if (pgcECF.TabIndex = 3) then
    begin
      if (vEcfConectado) then
      begin
        pnlBalanca.Enabled := True;
        dbcbbECF_BAL_MODELO.SetFocus;
      end
     else
        pnlBalanca.Enabled := False;
    end;
    if (pgcECF.TabIndex = 4) then
    begin
      if (vEcfConectado) then
        dbcbbECF_TEM_TEF.SetFocus;
    end;
    if (pgcECF.TabIndex = 5) then
    begin
      if (vEcfConectado) then
        dbcbbECF_RESTAURANTE.SetFocus;
    end;
  end;
  MontaEtiquetaBalanca;
end;

procedure TfrmManECF.PodeLiberarConexaoBalanca;
begin
   if ((DMECF.fdqryTB_ECFECF_BAL_MODELO.AsInteger = 0) or (DMECF.fdqryTB_ECFECF_BAL_PORTA.AsString = EmptyStr)) then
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

procedure TfrmManECF.TestarConfiguracaoBalanca;
var
  vMonitorar: Boolean;
  vTimeOut, vValid: Integer;
  vPeso: Double;
  vResposta: String;
begin
   if (DMECF.fdqryTB_ECFECF_BAL_MONITORAR.AsString = 'S') then
     vMonitorar := True
   else
     vMonitorar := False;
   // se houver conecção aberta, Fecha a conecção
   if DMECF.ECFBalanca.Ativo then
      DMECF.ECFBalanca.Desativar;
   // configura porta de comunicação
   DMECF.ECFBalanca.MonitorarBalanca := vMonitorar;
   DMECF.ECFBalanca.Modelo           := TACBrBALModelo(dbcbbECF_BAL_MODELO.ItemIndex);
//   DMECF.ECFBalanca.Device.HandShake := TACBrHandShake(dbcbbECF_BAL_HANDSHAKE.ItemIndex);
//   DMECF.ECFBalanca.Device.Parity    := TACBrSerialParity(dbcbbECF_BAL_PARITY.ItemIndex);
//   DMECF.ECFBalanca.Device.Stop      := TACBrSerialStop(0);
   DMECF.ECFBalanca.Device.Data      := StrToInt(dbcbbECF_BAL_DATA.text);
   DMECF.ECFBalanca.Device.Baud      := StrToInt(dbcbbECF_BAL_VELOCIDADE.Text);
   DMECF.ECFBalanca.Device.Porta     := dbcbbECF_BAL_PORTA.Text;
   // Conecta com a balança
   DMECF.ECFBalanca.Ativar;
   try
      vTimeOut := DMECF.fdqryTB_ECFECF_BAL_TIME_OUT.AsInteger ;
   except
      vTimeOut := 2000 ;
   end ;
   if (DMECF.ECFBalanca.Ativo = True) then
   begin
     lblPesoTeste.Caption := 'Balança configurada' + sLineBreak + 'com sucesso.';
     btnTestarBalanca.Enabled := False;
   end
   else
     lblPesoTeste.Caption := 'Erro ao configurar'  + sLineBreak + 'a Balança.';
end;

function TfrmManECF.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'Nº ECF', dbedtECF_NUMERO_CX.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtECF_NUMERO_CX.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'PRECO PADRAO', dbcbbECF_PRECO_PADRAO.Text)) then
  begin
    pgcECF.TabIndex := 0;
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbcbbECF_PRECO_PADRAO.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'LER PESO', DMECF.fdqryTB_ECFECF_BAL_BUSCA_PESO.AsString)) then
  begin
    pgcECF.TabIndex := 0;
    pgcManutencao.ActivePage := tsDadosPrincipais;
    cbbECF_BAL_BUSCA_PESO.SetFocus;
    Result := False;
    Exit;
  end;

  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'ARREDENDAR QTDE', DMECF.fdqryTB_ECFECF_TRUNCAR_BALANCA.AsString)) then
  begin
    pgcECF.TabIndex := 3;
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbcbbECF_TRUNCAR_BALANCA.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'LER PESO', DMECF.fdqryTB_ECFECF_BAL_BUSCA_PESO.AsString)) then
  begin
    pgcECF.TabIndex := 3;
    pgcManutencao.ActivePage := tsDadosPrincipais;
    cbbECF_BAL_BUSCA_PESO.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
