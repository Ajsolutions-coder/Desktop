unit UManChequeRecebido;

interface

uses
  Winapi.Windows, System.SysUtils, System.Variants, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls,
  cxContainer, cxEdit,
  Data.DB, cxGridLevel,
  cxGridDBTableView,
  cxGrid, cxTextEdit, cxDBEdit, Vcl.Mask, JvToolEdit, JvBaseEdits,
  JvDBControls, JvCombobox, JvDBCombobox, Vcl.DBCtrls,
  cxDBLookupComboBox,
  ACBrCMC7, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  cxDBData, cxImageComboBox, dxGDIPlusClasses, cxGridCustomTableView,
  cxGridTableView, cxGridCustomView, cxMemo, cxMaskEdit, cxDropDownEdit,
  cxLookupEdit, cxDBLookupEdit, JvExStdCtrls, JvExMask, cxClasses, Vcl.AppEvnts,
  ACBrBase, ACBrEnterTab, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  dxSkinscxPCPainter, cxCheckBox, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinWXI, dxUIAClasses, Vcl.Menus,
  dxBarBuiltInMenu, dxDateRanges, dxScrollbarAnnotations, cxPC, cxButtons;

type
  TFrmManChequeRecebido = class(TFrmManPadrao)
    tsMovimentacoes: TTabSheet;
    pnlMovimentacoes: TPanel;
    pnlValores: TPanel;
    Label11: TLabel;
    Label13: TLabel;
    dbedtCHR_VALOR_CHEQUE2: TJvDBCalcEdit;
    dbedtCHR_ID2: TcxDBTextEdit;
    cxgrdCadastro: TcxGrid;
    cxgrdCadastroDBTableView1: TcxGridDBTableView;
    cxgrdCadastroLevel1: TcxGridLevel;
    cxgrdCadastroDBTableView1CHRI_SEQUENCIAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CHRI_ACAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CHRI_HISTORICO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CHRI_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CHRI_ORIGEM_MOVIMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CHRI_ORIGEM_NUMERO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CHRI_USUARIO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    dbedtCHR_VALOR_CHEQUE: TJvDBCalcEdit;
    dbedtCHR_ID: TcxDBTextEdit;
    dbedtCHR_NUMERO_CHEQUE: TcxDBTextEdit;
    Label21: TLabel;
    Label22: TLabel;
    dbcbbCHR_STATUS: TJvDBComboBox;
    dbcbbCHR_SITUACAO: TJvDBComboBox;
    Label6: TLabel;
    Label4: TLabel;
    dbedtCHR_DT_EMISSAO: TJvDBDateEdit;
    dbedtCHR_DT_VENCIMENTO: TJvDBDateEdit;
    Label5: TLabel;
    dbedtCHR_NUMERO_AGENCIA: TcxDBTextEdit;
    Label7: TLabel;
    dbedtCHR_NUMERO_CONTA: TcxDBTextEdit;
    Label8: TLabel;
    btnAlterarCliente: TSpeedButton;
    btnCadastraCliente: TSpeedButton;
    dbcbbCHR_ORIGEM: TJvDBComboBox;
    dbedtCHR_ID_ORIGEM: TcxDBTextEdit;
    Label10: TLabel;
    dbedtCHR_VENCIMENTO_ORIGINAL: TJvDBDateEdit;
    Label16: TLabel;
    Label18: TLabel;
    Label12: TLabel;
    dbcbbCHR_TIPO_CHEQUE: TJvDBComboBox;
    btnAlterarBanco: TSpeedButton;
    btnIncluirBanco: TSpeedButton;
    grpObservacao: TGroupBox;
    dbmmoCHR_OBSERVACAO: TcxDBMemo;
    lblCodigoOrigem: TLabel;
    Label15: TLabel;
    Label14: TLabel;
    Label20: TLabel;
    Label23: TLabel;
    dbedtCHR_NUMERO_CHEQUE2: TcxDBTextEdit;
    dbedtCHR_NUMERO_AGENCIA2: TcxDBTextEdit;
    dbedtCHR_NUMERO_CONTA2: TcxDBTextEdit;
    edtEMT_RSOCIAL_NOME: TcxTextEdit;
    edtEMT_CNPJ_CPF: TcxTextEdit;
    tsDevolucao: TTabSheet;
    pnlDevolucao: TPanel;
    Panel1: TPanel;
    Panel2: TPanel;
    Label28: TLabel;
    Label29: TLabel;
    Label30: TLabel;
    Label31: TLabel;
    Label32: TLabel;
    JvDBCalcEdit2: TJvDBCalcEdit;
    cxDBTextEdit5: TcxDBTextEdit;
    cxDBTextEdit6: TcxDBTextEdit;
    cxDBTextEdit7: TcxDBTextEdit;
    cxDBTextEdit8: TcxDBTextEdit;
    Label19: TLabel;
    Label24: TLabel;
    JvDBComboBox1: TJvDBComboBox;
    JvDBComboBox2: TJvDBComboBox;
    Label25: TLabel;
    edtDataDevolucao: TJvDateEdit;
    btnDevolucao: TBitBtn;
    Label26: TLabel;
    cbbAlinea: TJvComboBox;
    btnInadiplencia: TBitBtn;
    Label27: TLabel;
    dbedtCHR_CMC7: TcxDBTextEdit;
    ACBrCMC71: TACBrCMC7;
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
    cxGrid1: TcxGrid;
    cxgrdbtblvw1: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView1AUD_ACAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AUD_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AUD_USUARIO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    cxgrdbtblvwCadastroDBTableView2: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView2AUDI_CAMPO_DESC: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2AUDI_VALOR_ANTIGO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2AUDI_VALOR_NOVO: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    cxgrdlvlCadastroLevel2: TcxGridLevel;
    dbedtCHR_CLIENTE: TJvDBComboEdit;
    edtRazaoSocial: TcxTextEdit;
    Label33: TLabel;
    lbl16: TLabel;
    lbl17: TLabel;
    edtNomeBancoSacCed: TcxTextEdit;
    dbedtCHR_BANCO: TJvDBComboEdit;
    lbl12: TLabel;
    lbl1: TLabel;
    dbedtCHR_CAIXA: TJvDBComboEdit;
    edtNomeCaixa: TcxTextEdit;
    lbl6: TLabel;
    lbl7: TLabel;
    dbedtCHR_CAIXA1: TJvDBComboEdit;
    edtDescricaoCaixa2: TcxTextEdit;
    tsPlanoContas: TTabSheet;
    pnlPlanoContas: TPanel;
    Label83: TLabel;
    Label84: TLabel;
    SpeedButton7: TSpeedButton;
    SpeedButton8: TSpeedButton;
    Label85: TLabel;
    Label86: TLabel;
    Label87: TLabel;
    SpeedButton11: TSpeedButton;
    SpeedButton12: TSpeedButton;
    Label88: TLabel;
    edtDescContaDebito: TcxTextEdit;
    dbedtCHR_CONTA_DEBITO: TJvDBComboEdit;
    edtCodContaDebito: TcxTextEdit;
    edtDescContaCredito: TcxTextEdit;
    dbedtCHR_CONTA_CREDITO: TJvDBComboEdit;
    edtCodContaCredito: TcxTextEdit;
    chckCHR_SISTEMA: TcxDBCheckBox;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure edtEMT_CNPJ_CPFKeyPress(Sender: TObject; var Key: Char);
    procedure edtEMT_CNPJ_CPFExit(Sender: TObject);
    procedure edtEMT_CNPJ_CPFEnter(Sender: TObject);
    procedure dbedtCHR_NUMERO_CONTAPropertiesChange(Sender: TObject);
    procedure btnPesquisarClienteClick(Sender: TObject);
    procedure btnCadastraClienteClick(Sender: TObject);
    procedure btnAlterarClienteClick(Sender: TObject);
    procedure btnPesquisarBancoClick(Sender: TObject);
    procedure btnIncluirBancoClick(Sender: TObject);
    procedure btnAlterarBancoClick(Sender: TObject);
    procedure dbedtCHR_DT_VENCIMENTOExit(Sender: TObject);
    procedure dbedtCHR_NUMERO_AGENCIAPropertiesChange(Sender: TObject);
    procedure dbcbbCHR_BANCOPropertiesChange(Sender: TObject);
    procedure btnDevolucaoClick(Sender: TObject);
    procedure btnInadiplenciaClick(Sender: TObject);
    procedure dbedtCHR_CMC7Exit(Sender: TObject);
    procedure pgcManutencaoChange(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure dbedtCHR_CLIENTEButtonClick(Sender: TObject);
    procedure dbedtCHR_CLIENTEExit(Sender: TObject);
    procedure dbedtCHR_CLIENTEKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure dbedtCHR_BANCOExit(Sender: TObject);
    procedure dbedtCHR_BANCOButtonClick(Sender: TObject);
    procedure dbedtCHR_BANCOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbedtCHR_CAIXAExit(Sender: TObject);
    procedure dbedtCHR_CAIXAButtonClick(Sender: TObject);
    procedure dbedtCHR_CONTA_DEBITOExit(Sender: TObject);
    procedure dbedtCHR_CONTA_CREDITOExit(Sender: TObject);
    procedure dbedtCHR_CONTA_CREDITOButtonClick(Sender: TObject);
    procedure dbedtCHR_CONTA_DEBITOButtonClick(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure AjustarControlesTela(pSituacao: String);
    procedure FormatarCampos();
    procedure CarregarDadosEmitente();
    procedure CarregarDadosCliente;
    procedure CarregarDadosBanco();
    procedure CarregarDadosCaixa();
    procedure CarregarDadosContaDebito;
    procedure CarregarDadosContaCredito;
  public
    { Public declarations }
  end;

var
  FrmManChequeRecebido: TFrmManChequeRecebido;
  vCNPJ_CPF: String;

implementation

{$R *.dfm}

uses UDMChequeRecebido, UClassChequeRecebido, UClassGlobal, UDMBanco,
  UDMCliente, UntPesquisar, UManCliente, UManBanco, UClassAuditoria,
  UDMAuditoria, UClassCliente, UClassBanco, UClassCaixa, UDMCaixa,
  UClassRecebimento, UClassPlanoContas, UDMPlanoContas;

procedure TFrmManChequeRecebido.AjustarControlesTela(pSituacao: String);
begin
  pnlDados.Enabled := True;
  dbedtCHR_VENCIMENTO_ORIGINAL.Enabled := (Acao = 'I');
  dbedtCHR_ID_ORIGEM.Visible    := (DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_ORIGEM.AsString <> 'MANUAL');
  lblCodigoOrigem.Visible       := (DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_ORIGEM.AsString <> 'MANUAL');
  // Não pode alterar valor nem de cheque manual por causa da mov de caixa
  //dbedtCHR_VALOR_CHEQUE.Enabled := (Acao = 'I') or (ParametroAbertura.pString01 = 'BD.REC');
  dbedtCHR_CLIENTE.Enabled      := (DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_ORIGEM.AsString = 'MANUAL');

  btnCadastraCliente.Enabled    := (DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_ORIGEM.AsString = 'MANUAL');
  btnAlterarCliente.Enabled     := (DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_ORIGEM.AsString = 'MANUAL');
  CarregarDadosEmitente;
  CarregarDadosCliente;
  CarregarDadosBanco;
  CarregarDadosCaixa;
  CarregarDadosContaDebito;
  CarregarDadosContaCredito;

  if (DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_ORIGEM.AsString <> 'MANUAL') or (Acao = 'A')  then
    dbedtCHR_CAIXA.Enabled    := False;

  if (pSituacao = 'SHOW') then
  begin
    pnlDadosPrincipais.Enabled := ((Acao = 'I') or (Acao = 'A'));
    pnlPlanoContas.Enabled := ((Acao = 'I') or (Acao = 'A')) and (DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_STATUS.AsString = 'AB');
    tsDevolucao.TabVisible := (Acao = 'D');
    pgcManutencao.ActivePage := tsDadosPrincipais;
    if ((Acao = 'I') or (Acao = 'A')) then
    begin
      dbedtCHR_CMC7.SetFocus;
    end
    else
    if (Acao = 'D') then
    begin
      //pgcManutencao.ActivePage := tsDevolucao;
      pgcManutencao.ActivePageIndex := tsDevolucao.PageIndex;
      cbbAlinea.SetFocus;
    end
  end;
  if (pSituacao = 'DEVOLUCAO') then
  begin
    btnCancelar.Visible := False;
  end;
  // Habilitar aba de auditoria se Usuário tiver acesso ao formulário de Movimentação de Auditoria
  tsAuditoria.TabVisible := TGlobal.GetInstance.HabilitarFuncoesForm('act_Mov_Auditoria').pNomeAcao <> EmptyStr;
end;

procedure TFrmManChequeRecebido.btnAlterarClienteClick(Sender: TObject);
var
  vAberturaCliente: TParametro;
begin
  inherited;
  if (not (DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_CLIENTE.AsInteger > 0))then
    Exit;
  vAberturaCliente.pInteger01 := DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_CLIENTE.AsInteger;
  try
    FrmManCliente := TFrmManCliente.Create(Self, 'A', vAberturaCliente);
    FrmManCliente.ShowModal;
  finally
    FrmManCliente.Release;
  end;
end;

procedure TFrmManChequeRecebido.btnCadastraClienteClick(Sender: TObject);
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

procedure TFrmManChequeRecebido.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' no Cheque Recebido?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassChequeRecebido.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManChequeRecebido.btnConfirmarClick(Sender: TObject);
var
  ObjChequeEmitente: TChequeEmitente;
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Cheque Recebido?', mtConfirmation, mbYesNo, 0) = mrNo)) then
      Exit;

    ObjChequeEmitente := TChequeEmitente.Create;
    try
      // Preenchendo Obj para Gravar/Atualizar Emitente
      ObjChequeEmitente.EmtRSocialNome := Trim(edtEMT_RSOCIAL_NOME.Text);
      ObjChequeEmitente.EmtCNPJCPF     := Trim(vCNPJ_CPF);
      ObjChequeEmitente.EmtBancoCodigo := Trim(dbedtCHR_BANCO.Text);
      ObjChequeEmitente.EmtAgencia := Trim(dbedtCHR_NUMERO_AGENCIA.Text);
      ObjChequeEmitente.EmtConta := Trim(dbedtCHR_NUMERO_CONTA.Text);
      // Finalizar Cadastro
      UClassChequeRecebido.FinalizarCadastro('CON', Acao);
      // Gravar Emitente
      if ((Acao = 'I') or (Acao = 'A')) then
        UClassChequeRecebido.GravarEmitente(ObjChequeEmitente);
    finally
      FreeAndNil(ObjChequeEmitente);
    end;
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManChequeRecebido.btnDevolucaoClick(Sender: TObject);
var
  vUltDevolucao: string;
begin
  inherited;
  try
    vUltDevolucao := UClassChequeRecebido.VerificarDevolucao(DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_ID.AsInteger);

    if (vUltDevolucao = 'C2') then
      raise Exception.Create('Cheque com 2 DEVOLUÇÃO não pode ser mais devolvido');

    if (cbbAlinea.Text = EmptyStr) then
    begin
      cbbAlinea.SetFocus;
      raise Exception.Create(' O campo obrigatório ALÍNEA DA DEVOLUÇÃO está em branco! - VERIFIQUE');
    end;
    if (edtDataDevolucao.Date = 0) then
    begin
      edtDataDevolucao.SetFocus;
      raise Exception.Create(' O campo obrigatório DATA DA DEVOLUÇÃO está em branco! - VERIFIQUE');
    end;
    if (MessageDlg('Deseja lançar Devolução para o Cheque Recebido?', mtConfirmation, mbYesNo, 0) = mrNo) then
        Exit;
    UClassChequeRecebido.LancarDevolucao(vUltDevolucao, cbbAlinea.Text, edtDataDevolucao.Date);
    AjustarControlesTela('DEVOLUCAO');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManChequeRecebido.btnPesquisarClienteClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMCliente.fdqryPESQUISA_CLIENTE, 800, 600);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Clientes';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_CLIENTE.AsInteger := DMCliente.fdqryPESQUISA_CLIENTECLI_ID.AsInteger;
      dbedtCHR_CLIENTE.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TFrmManChequeRecebido.CarregarDadosBanco;
Var
  vBanco: TBanco;
begin
  edtNomeBancoSacCed.Text := EmptyStr;
  if (dbedtCHR_BANCO.Text = EmptyStr) then
    exit;
  vBanco := UClassBanco.RetornarDadosBanco(DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_BANCO.AsString);
  edtNomeBancoSacCed.Text := vBanco.BcoNomeBanco;
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vBanco.BcoCodigoBanco = EmptyStr) then
      begin
        edtNomeBancoSacCed.Clear;
        DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_BANCO.Clear;
        dbedtCHR_BANCO.SetFocus;
        raise Exception.Create('Banco informado não Existe');
      end;
    end;
  finally
    FreeAndNil(vBanco);
  end;
end;

procedure TFrmManChequeRecebido.CarregarDadosCaixa;
var
  vCaixa: TCaixa;
begin
  if (dbedtCHR_CAIXA.Text = EmptyStr) then
  begin
    edtNomeCaixa.Clear;
    edtDescricaoCaixa2.Clear;
    Exit;
  end;
  vCaixa := UClassCaixa.RetornaDadosCaixa(StrToInt(dbedtCHR_CAIXA.Text));
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vCaixa.PCaxId = 0) then
      begin
        MessageDlg('Caixa não encontrada, verifique!', mtWarning, [mbOk], 0);
        dbedtCHR_CAIXA.Clear;
        dbedtCHR_CAIXA.SetFocus;
        Exit;
      end;
    end;
    edtNomeCaixa.Text       := vCaixa.PCaxNome;
    edtDescricaoCaixa2.Text := vCaixa.PCaxNome;
    dbedtCHR_CAIXA.Enabled  := (vCaixa.PCaxTipo <> 'P');
  finally
    FreeAndNil(vCaixa);
  end;
end;

procedure TFrmManChequeRecebido.CarregarDadosCliente;
var
  vCliente: TCliente;
begin
  if (dbedtCHR_CLIENTE.Text = EmptyStr) then
    Exit;
  vCliente := UClassCliente.RetornarDadosCliente(DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_CLIENTE.AsInteger);
  try
    edtRazaoSocial.Text         := vCliente.CliRSocialNome;
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vCliente.CliId = 0) then
      begin
        DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_CLIENTE.Clear;
        dbedtCHR_CLIENTE.SetFocus;
        raise Exception.Create('Cliente informado não Existe');
      end;
      if (vCliente.CliStatus = 'I') then
      begin
        DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_CLIENTE.Clear;
        edtRazaoSocial.Clear;
        dbedtCHR_CLIENTE.SetFocus;
        raise Exception.Create('Cliente INATIVO não pode ser informado nos Cheques Recebidos.');
      end;
    end;
  finally
    FreeAndNil(vCliente);
  end;
end;

procedure TFrmManChequeRecebido.CarregarDadosContaCredito;
var
  vPlanoContas: TPlanoConta;
begin
  edtCodContaCredito.Clear;
  edtDescContaCredito.Clear;
  if not(DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_CONTA_CREDITO.AsInteger > 0) then
    Exit;

  vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_CONTA_CREDITO.AsInteger, EmptyStr);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vPlanoContas.pId = 0) then
      begin
        MessageDlg('Contas não encontrada, verifique!', mtWarning, [mbOk], 0);
        DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_CONTA_CREDITO.Clear;
        dbedtCHR_CONTA_CREDITO.SetFocus;
        Exit;
      end;
      if (vPlanoContas.pTem_Filho = 'S') then   // Testar se não for ultimo nivel não pode ser informado
      begin
        MessageDlg('O Plano de Contas informado possui Filhos, verifique!', mtWarning, [mbOk], 0);
        if (Acao = 'I') or (Acao = 'A') then
          DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_CONTA_CREDITO.Clear;
        dbedtCHR_CONTA_CREDITO.SetFocus;
        Exit;
      end;
      DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_CONTA_CREDITO.AsInteger := vPlanoContas.pId;
    end;
    edtCodContaCredito.Text  := vPlanoContas.pCodigo;
    edtDescContaCredito.Text := vPlanoContas.pDescricao;
  finally
//    FreeAndNil(vPlanoContas);
  end;
end;

procedure TFrmManChequeRecebido.CarregarDadosContaDebito;
var
  vPlanoContas: TPlanoConta;
begin
  edtCodContaDebito.Clear;
  edtDescContaDebito.Clear;
  if not(DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_CONTA_DEBITO.AsInteger > 0) then
    Exit;

  vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_CONTA_DEBITO.AsInteger, EmptyStr);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vPlanoContas.pId = 0) then
      begin
        MessageDlg('Contas não encontrada, verifique!', mtWarning, [mbOk], 0);
        DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_CONTA_DEBITO.Clear;
        dbedtCHR_CONTA_DEBITO.SetFocus;
        Exit;
      end;
      if (vPlanoContas.pTem_Filho = 'S') then   // Testar se não for ultimo nivel não pode ser informado
      begin
        MessageDlg('O Plano de Contas informado possui Filhos, verifique!', mtWarning, [mbOk], 0);
        if (Acao = 'I') or (Acao = 'A') then
          DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_CONTA_DEBITO.Clear;
        dbedtCHR_CONTA_DEBITO.SetFocus;
        Exit;
      end;
      DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_CONTA_DEBITO.AsInteger := vPlanoContas.pId;
    end;
    edtCodContaDebito.Text  := vPlanoContas.pCodigo;
    edtDescContaDebito.Text := vPlanoContas.pDescricao;
  finally
//    FreeAndNil(vPlanoContas);
  end;
end;

procedure TFrmManChequeRecebido.CarregarDadosEmitente;
var
  objChequeEmitente: TChequeEmitente;
begin
  if ((dbedtCHR_BANCO.Text = EmptyStr) or (dbedtCHR_NUMERO_AGENCIA.Text = EmptyStr) or (dbedtCHR_NUMERO_CONTA.Text = EmptyStr)) then
    Exit;
  objChequeEmitente := UClassChequeRecebido.RetornarDadosEmitente(Trim(dbedtCHR_BANCO.Text), Trim(dbedtCHR_NUMERO_AGENCIA.Text), Trim(dbedtCHR_NUMERO_CONTA.Text));
  try
    edtEMT_RSOCIAL_NOME.Text := objChequeEmitente.EmtRSocialNome;
    edtEMT_CNPJ_CPF.Text := objChequeEmitente.EmtCNPJCPF;
    edtEMT_CNPJ_CPFExit(Self);
  finally
    FreeAndNil(objChequeEmitente);
  end;
end;

procedure TFrmManChequeRecebido.dbedtCHR_BANCOButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMBanco.fdqryPESQUISA_BANCO, 620, 400);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Banco';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_BANCO.AsString  := DMBanco.fdqryPESQUISA_BANCOBCO_CODIGO_BANCO.AsString;
        CarregarDadosBanco;
        dbedtCHR_BANCO.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
      DMBanco.fdqryPESQUISA_BANCO.Close;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManChequeRecebido.dbedtCHR_BANCOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosBanco;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManChequeRecebido.dbedtCHR_BANCOKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((Key = VK_RETURN) and (dbedtCHR_BANCO.Text = EmptyStr)) then
    dbedtCHR_BANCOButtonClick(self);
end;

procedure TFrmManChequeRecebido.dbedtCHR_CAIXAButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassCaixa.RetornarQueryPesquisa, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Caixas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_CAIXA.AsInteger := DMCaixa.fdqryPESQUISA_CAIXACAX_ID.AsInteger;
      CarregarDadosCaixa;
      dbedtCHR_CAIXA.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassCaixa.FecharQueryPesquisa;
  end;
end;

procedure TFrmManChequeRecebido.dbedtCHR_CAIXAExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCaixa;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManChequeRecebido.dbedtCHR_CLIENTEButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassCliente.RetornaQueryPesquisa, 800, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Clientes';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_CLIENTE.AsInteger := UClassCliente.RetornaQueryPesquisa.FieldByName('CLI_ID').AsInteger;
        CarregarDadosCliente;
      end;
    finally
      FrmPesquisar.Release;
      UClassCliente.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManChequeRecebido.dbedtCHR_CLIENTEExit(Sender: TObject);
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

procedure TFrmManChequeRecebido.dbedtCHR_CLIENTEKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtCHR_CLIENTE.text = EmptyStr) then
    dbedtCHR_CLIENTEButtonClick(self);
end;

procedure TFrmManChequeRecebido.dbedtCHR_CMC7Exit(Sender: TObject);
begin
  inherited;
  if (dbedtCHR_CMC7.Text <> EmptyStr) then
  begin
    ACBrCMC71.CMC7 := dbedtCHR_CMC7.Text;
    DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_BANCO.AsString := ACBrCMC71.Banco;
    DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_NUMERO_AGENCIA.AsString := ACBrCMC71.Agencia+'-'+IntToStr(ACBrCMC71.C1);
    DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_NUMERO_CONTA.AsString := Copy(ACBrCMC71.Conta, 0, Length(ACBrCMC71.Conta)-1)+'-'+Copy(ACBrCMC71.Conta, Length(ACBrCMC71.Conta),Length(ACBrCMC71.Conta));
    DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_NUMERO_CHEQUE.AsString := ACBrCMC71.Numero;
  end;
end;

procedure TFrmManChequeRecebido.dbedtCHR_CONTA_CREDITOButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    UClassPlanoContas.AbrirQueryPesquisa(EmptyStr, 'S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_CONTA_CREDITO.AsInteger := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsInteger;
      CarregarDadosContaCredito;
      dbedtCHR_CONTA_CREDITO.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;

procedure TFrmManChequeRecebido.dbedtCHR_CONTA_CREDITOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosContaCredito;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManChequeRecebido.dbedtCHR_CONTA_DEBITOButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    UClassPlanoContas.AbrirQueryPesquisa(EmptyStr, 'S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_CONTA_DEBITO.AsInteger := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsInteger;
      CarregarDadosContaDebito;
      dbedtCHR_CONTA_DEBITO.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;

procedure TFrmManChequeRecebido.dbedtCHR_CONTA_DEBITOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosContaDebito;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManChequeRecebido.dbcbbCHR_BANCOPropertiesChange(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosEmitente;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManChequeRecebido.dbedtCHR_DT_VENCIMENTOExit(Sender: TObject);
begin
  inherited;
  dbedtCHR_VENCIMENTO_ORIGINAL.Date := dbedtCHR_DT_VENCIMENTO.Date;
end;

procedure TFrmManChequeRecebido.dbedtCHR_NUMERO_AGENCIAPropertiesChange(
  Sender: TObject);
begin
  inherited;
  try
    CarregarDadosEmitente;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManChequeRecebido.dbedtCHR_NUMERO_CONTAPropertiesChange(
  Sender: TObject);
begin
  inherited;
  try
    CarregarDadosEmitente;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManChequeRecebido.edtEMT_CNPJ_CPFEnter(Sender: TObject);
begin
  inherited;
  edtEMT_CNPJ_CPF.Text := vCNPJ_CPF;
end;

procedure TFrmManChequeRecebido.edtEMT_CNPJ_CPFExit(Sender: TObject);
begin
  inherited;
  vCNPJ_CPF := edtEMT_CNPJ_CPF.Text;
  FormatarCampos();
end;

procedure TFrmManChequeRecebido.edtEMT_CNPJ_CPFKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (not(TGlobal.GetInstance.VerificarCaracterNumerais(key))) then
    key := #0;
end;

procedure TFrmManChequeRecebido.FormatarCampos;
begin
  if (edtEMT_CNPJ_CPF.Text <> EmptyStr) then
  begin
    if (Length(vCNPJ_CPF) <= 11) then
      edtEMT_CNPJ_CPF.Text := TGlobal.getInstance.FormatarCampo('CPF', edtEMT_CNPJ_CPF.Text)
    else
      edtEMT_CNPJ_CPF.Text := TGlobal.getInstance.FormatarCampo('CNPJ', edtEMT_CNPJ_CPF.Text);
  end;
end;

procedure TFrmManChequeRecebido.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  if (DMAuditoria.fdqryAUDITORIA_REGISTRO.Active) then
    DMAuditoria.fdqryAUDITORIA_REGISTRO.Close;
end;

procedure TFrmManChequeRecebido.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassChequeRecebido.IniciarCadastro(Acao, ParametroAbertura);
    AjustarControlesTela('SHOW');

    if (Acao = 'I') then
    begin
      if (ParametroAbertura.pInteger06 > 0)  then
      begin
        DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_CONTA_CREDITO.AsInteger := ParametroAbertura.pInteger06;
        DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_CONTA_DEBITO.AsInteger := ParametroAbertura.pInteger06;
      end;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDO), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TFrmManChequeRecebido.pgcManutencaoChange(Sender: TObject);
begin
  inherited;
  if (pgcManutencao.ActivePage.Name = 'tsAuditoria') then
  begin
    // Abrir Query Auditoria
    UClassAuditoria.AbrirQueryAuditoriaRegistro('TB_CHEQUE_RECEBIDO', DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_ID.AsString, DMChequeRecebido.fdtrnsChequeRecebido);
  end
  else
  if (pgcManutencao.ActivePage.Name = 'tsPlanoContas') then
  begin
    CarregarDadosContaDebito;
    CarregarDadosContaCredito;
  end;
end;

procedure TFrmManChequeRecebido.btnAlterarBancoClick(Sender: TObject);
var
  vAberturaBanco: TParametro;
begin
  inherited;
  if (DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_BANCO.AsString = EmptyStr )then
    Exit;
  vAberturaBanco.pString01 := DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_BANCO.AsString;
  try
    FrmManBanco := TFrmManBanco.Create(Self, 'A', vAberturaBanco);
    FrmManBanco.ShowModal;
  finally
    FrmManBanco.Release;
  end;
  DMBanco.fdqryLISTA_BANCO.Refresh;
end;

procedure TFrmManChequeRecebido.btnInadiplenciaClick(Sender: TObject);
var
  vGerarRecebimento: Boolean;
begin
  inherited;
  try
    vGerarRecebimento := False;

    if (DmChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_SITUACAO.AsString = 'CI') then
      raise Exception.Create('Cheque já está em INADIPLÊNCIA não pode ser colocado novamente');

    if (cbbAlinea.Text = EmptyStr) then
    begin
      cbbAlinea.SetFocus;
      raise Exception.Create(' O campo obrigatório ALÍNEA DA DEVOLUÇÃO está em branco! - VERIFIQUE');
    end;
    if (edtDataDevolucao.Date = 0) then
    begin
      edtDataDevolucao.SetFocus;
      raise Exception.Create(' O campo obrigatório DATA DA INADIPLÊNCIA está em branco! - VERIFIQUE');
    end;
    if (MessageDlg('Deseja lançar o Cheque Recebido como INADIPLÊNCIA?', mtConfirmation, mbYesNo, 0) = mrNo) then
      Exit;

    // Gerar Conta a Receber com o Valor do Cheque
    MessageDlg('Será lançado um Recebimento para o cliente no Valor do Cheque', mtInformation, [mbOk], 0);

    UClassChequeRecebido.LancarInadiplencia(cbbAlinea.Text, edtDataDevolucao.Date, vGerarRecebimento);
    AjustarControlesTela('DEVOLUCAO');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManChequeRecebido.btnIncluirBancoClick(Sender: TObject);
var
  vAberturaBanco: TParametro;
begin
  inherited;
  vAberturaBanco.pInteger01 := 0;
  try
    FrmManBanco := TFrmManBanco.Create(Self, 'I', vAberturaBanco);
    FrmManBanco.ShowModal;
  finally
    FrmManBanco.Release;
  end;
  DMBanco.fdqryLISTA_BANCO.Refresh;
end;

procedure TFrmManChequeRecebido.btnPesquisarBancoClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMBanco.fdqryLISTA_BANCO, 620, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Banco';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_BANCO.AsString := DMBanco.fdqryLISTA_BANCOBCO_CODIGO_BANCO.AsString;
      dbedtCHR_BANCO.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

function TFrmManChequeRecebido.ValidarCampos(var mensagem: string): Boolean;
var
  vCodigoCheque: Integer;
begin
  if (TGlobal.GetInstance.EmpcValidarCaixa = 'S') and not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CAIXA', dbedtCHR_CAIXA.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtCHR_CAIXA.SetFocus;
    Result := False;
    Exit;
  end;

  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'BANCO', dbedtCHR_BANCO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtCHR_BANCO.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'AGÊNCIA', dbedtCHR_NUMERO_AGENCIA.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtCHR_NUMERO_AGENCIA.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CONTA', dbedtCHR_NUMERO_CONTA.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtCHR_NUMERO_CONTA.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'NÚMERO CHEQUE', dbedtCHR_NUMERO_CHEQUE.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtCHR_NUMERO_CHEQUE.SetFocus;
    Result := False;
    Exit;
  end;
  // Verificar se cheque já existe
  vCodigoCheque := UClassChequeRecebido.VerificarExistenciaCheque(DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_ID.AsInteger,
                                                                  DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_BANCO.AsString,
                                                                  DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_NUMERO_AGENCIA.AsString,
                                                                  DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_NUMERO_CONTA.AsString,
                                                                  DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_NUMERO_CHEQUE.AsString);
  if (vCodigoCheque > 0) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    mensagem := 'Cheque Recebido já existe com código: ' + IntToStr(vCodigoCheque);
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'TIPO EMITENTE', dbcbbCHR_TIPO_CHEQUE.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbcbbCHR_TIPO_CHEQUE.SetFocus;
    Result := False;
    Exit;
  end;
  if (not(TGlobal.GetInstance.ValidarCampos(mensagem, 'EMITENTE', edtEMT_RSOCIAL_NOME.Text))) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    edtEMT_RSOCIAL_NOME.SetFocus;
    Result := False;
    Exit;
  end;
  if ((Length(vCNPJ_CPF) <= 11) and (not(TGlobal.GetInstance.ValidarDocumento(mensagem, 'CPF', '', vCNPJ_CPF)))) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    edtEMT_CNPJ_CPF.SetFocus;
    Result := False;
    Exit;
  end;
  if ((Length(vCNPJ_CPF) > 11) and (not(TGlobal.GetInstance.ValidarDocumento(mensagem, 'CNPJ', '', vCNPJ_CPF)))) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    edtEMT_CNPJ_CPF.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'VALOR', dbedtCHR_VALOR_CHEQUE.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtCHR_VALOR_CHEQUE.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CLIENTE', dbedtCHR_CLIENTE.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtCHR_CLIENTE.SetFocus;
    Result := False;
    Exit;
  end;
//  if (DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_DT_VENCIMENTO.AsDateTime < DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_DT_EMISSAO.AsDateTime) then
//  begin
//    pgcManutencao.ActivePage := tsDadosPrincipais;
//    mensagem := 'Data Vencimento não pode ser menor que Data de Emissão - VERIFIQUE';
//    dbedtCHR_DT_VENCIMENTO.SetFocus;
//    Result := False;
//    Exit;
//  end;
  if (TGlobal.GetInstance.EmpcObrigarPlanoContas = 'S') then
  begin
    if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CONTA DÉBITO', dbedtCHR_CONTA_DEBITO.Text)) then
    begin
      pgcManutencao.ActivePageIndex := tsPlanoContas.PageIndex;
      dbedtCHR_CONTA_DEBITO.SetFocus;
      Result := False;
      Exit;
    end;
    if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CONTA CRÉDITO', dbedtCHR_CONTA_CREDITO.Text)) then
    begin
      pgcManutencao.ActivePageIndex := tsPlanoContas.PageIndex;

      dbedtCHR_CONTA_CREDITO.SetFocus;
      Result := False;
      Exit;
    end;
  end;
  Result := True;
end;

end.
