
unit UManRecebimento;

interface

uses
  Winapi.Windows, System.SysUtils, System.Variants, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls,
  cxContainer, cxEdit, cxTextEdit, cxDBEdit,
  JvDBControls, Vcl.Mask, JvToolEdit,
  JvDBCombobox,
  Data.DB, cxGridLevel,
  cxGridDBTableView,
  cxGrid,
  Vcl.DBCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  cxDBData, cxImageComboBox, dxGDIPlusClasses, cxGridCustomTableView,
  cxGridTableView, cxGridCustomView, JvBaseEdits, cxCheckBox, JvExMask,
  JvExStdCtrls, JvCombobox, cxMemo, cxClasses, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, dxSkinscxPCPainter, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  UClassFormaPagto, UDMFormaPagto, UManFormaPagto;

type
  TFrmManRecebimento = class(TFrmManPadrao)
    grpObservacao: TGroupBox;
    cxdbmREC_OBSERVACAO: TcxDBMemo;
    grpDocumento: TGroupBox;
    Label1: TLabel;
    dbedtREC_ID: TcxDBTextEdit;
    Label21: TLabel;
    Label22: TLabel;
    dbcbbREC_STATUS: TJvDBComboBox;
    dbcbbREC_TIPO: TJvDBComboBox;
    Label9: TLabel;
    dbedtREC_DOCUMENTO: TcxDBTextEdit;
    Label6: TLabel;
    dbedtREC_DT_EMISSAO: TJvDBDateEdit;
    dbedtREC_DT_VENCIMENTO: TJvDBDateEdit;
    Label2: TLabel;
    tsMovRecebimento: TTabSheet;
    pnlMovRecebimento: TPanel;
    cxgrdCadastro: TcxGrid;
    cxgrdCadastroDBTableView1: TcxGridDBTableView;
    cxgrdCadastroLevel1: TcxGridLevel;
    pnlValores: TPanel;
    dbedtFC_VALOR_TOTAL2: TJvDBCalcEdit;
    Label11: TLabel;
    dbedtVALOR_ABERTO2: TJvDBCalcEdit;
    Label12: TLabel;
    Label13: TLabel;
    dbedtREC_ID2: TcxDBTextEdit;
    Label14: TLabel;
    dbedtREC_DOCUMENTO2: TcxDBTextEdit;
    btnAlterarCliente: TSpeedButton;
    btnCadastraCliente: TSpeedButton;
    Label15: TLabel;
    lblCodigoOrigem: TLabel;
    dbedtREC_ID_ORIGEM: TcxDBTextEdit;
    cxgrdCadastroDBTableView1RIT_SEQUENCIAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1RIT_ACAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1RIT_VALOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1RIT_HISTORICO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1RIT_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1RIT_ORIGEM_MOVIMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1RIT_ORIGEM_NUMERO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1RIT_USUARIO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1RIT_DT_ACAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1RIT_ESPECIE_MOEDA: TcxGridDBColumn;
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
    dbedtREC_CLIENTE: TJvDBComboEdit;
    Label18: TLabel;
    edtRazaoSocialCliente: TcxTextEdit;
    lbl17: TLabel;
    Label17: TLabel;
    Label7: TLabel;
    dbedtFC_DIAS_ATRASO: TcxDBTextEdit;
    dbedtREC_DT_LANCAMENTO: TcxDBTextEdit;
    cxgrdbclmnCadastroDBTableView1RIT_CAIXA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CAX_DESCRICAO: TcxGridDBColumn;
    lbl1: TLabel;
    dbedtREC_VENC_ORIGINAL: TJvDBDateEdit;
    lbl12: TLabel;
    dbedtREC_VENDEDOR: TJvDBComboEdit;
    btnCadastrarVendedor: TSpeedButton;
    btnAlterarVendedor: TSpeedButton;
    lbl20: TLabel;
    edtRazaoSocialVendedor: TcxTextEdit;
    grpValores: TGroupBox;
    lbl13: TLabel;
    lbl14: TLabel;
    lbl15: TLabel;
    lbl16: TLabel;
    lbl18: TLabel;
    lbl19: TLabel;
    lbl21: TLabel;
    lbl22: TLabel;
    lbl23: TLabel;
    lbl6: TLabel;
    lbl8: TLabel;
    lbl7: TLabel;
    lbl9: TLabel;
    dbedtREC_VALOR: TJvDBCalcEdit;
    dbedtFC_VALOR_TOTAL: TJvDBCalcEdit;
    dbedtVALOR_ABERTO: TJvDBCalcEdit;
    dbedtREC_VALOR_ACRESCIMO: TJvDBCalcEdit;
    dbedtREC_VALOR_DESCONTO: TJvDBCalcEdit;
    dbedtREC_VALOR_DESC_CARTAO: TJvDBCalcEdit;
    dbedtREC_JUROS: TJvDBCalcEdit;
    dbedtVALOR_JUROS: TJvDBCalcEdit;
    dbedtREC_VALOR_JUROS: TJvDBCalcEdit;
    dbedtREC_MULTA: TJvDBCalcEdit;
    dbedtREC_VALOR_MULTA: TJvDBCalcEdit;
    dbedtREC_PERC_COMISSAO: TJvDBCalcEdit;
    dbedtREC_VALOR_COMISSAO: TJvDBCalcEdit;
    grpOpcoes: TGroupBox;
    dbchkREC_SISTEMA: TcxDBCheckBox;
    dbchkREC_PAGO_CARTAO: TcxDBCheckBox;
    dbchkREC_BOLETO: TcxDBCheckBox;
    dbchkREC_COBRAR_JUROS: TcxDBCheckBox;
    dbchkREC_BOLETO_ANTECIPADO: TcxDBCheckBox;
    tsPlanoContas: TTabSheet;
    pnlPlanoContas: TPanel;
    Label83: TLabel;
    Label84: TLabel;
    Label85: TLabel;
    Label86: TLabel;
    Label87: TLabel;
    Label88: TLabel;
    edtDescContaDebito: TcxTextEdit;
    dbedtREC_CONTA_DEBITO: TJvDBComboEdit;
    edtCodContaDebito: TcxTextEdit;
    edtDescContaCredito: TcxTextEdit;
    dbedtREC_CONTA_CREDITO: TJvDBComboEdit;
    edtCodContaCredito: TcxTextEdit;
    Label3: TLabel;
    Label4: TLabel;
    btnAlterarPlanoContas: TSpeedButton;
    btnIncluirPlanoContas: TSpeedButton;
    Label5: TLabel;
    edtDescricaoPlanoContas: TcxTextEdit;
    dbedtREC_PLANO_CONTAS: TJvDBComboEdit;
    edtCodigoPlanoContas: TcxTextEdit;
    dbedtREC_ORIGEM: TcxDBTextEdit;
    Label8: TLabel;
    btnIncluirFormaPagto: TSpeedButton;
    btnAlterarFormaPagto: TSpeedButton;
    dbedtREC_FORMA_PAGTO: TJvDBComboEdit;
    edtDescricaoFormaPagto: TcxTextEdit;
    Label10: TLabel;
    btnCadastraSupervisor: TSpeedButton;
    btnAlterarSupervisor: TSpeedButton;
    Label16: TLabel;
    dbedtREC_SUPERVISOR: TJvDBComboEdit;
    edtRazaoSocialSupervisor: TcxTextEdit;
    btnAlterarAvalista: TSpeedButton;
    btnIncluirAvalista: TSpeedButton;
    Label19: TLabel;
    Label20: TLabel;
    dbedtREC_AVALISTA: TJvDBComboEdit;
    edtNomeAvalista: TcxTextEdit;
    dbchkREC_CESSAO_TITULO: TcxDBCheckBox;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnCadastraClienteClick(Sender: TObject);
    procedure btnAlterarClienteClick(Sender: TObject);
    procedure btnPesquisarClienteClick(Sender: TObject);
    procedure dbedtREC_VALORExit(Sender: TObject);
    procedure dbedtREC_VALOR_DESCONTOExit(Sender: TObject);
    procedure dbedtREC_VALOR_ACRESCIMOExit(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure pgcManutencaoChange(Sender: TObject);
    procedure dbedtREC_CLIENTEButtonClick(Sender: TObject);
    procedure dbedtREC_CLIENTEExit(Sender: TObject);
    procedure dbedtREC_CLIENTEKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure dbedtREC_DT_VENCIMENTOChange(Sender: TObject);
    procedure dbedtREC_DT_VENCIMENTOExit(Sender: TObject);
    procedure dbchkREC_COBRAR_JUROSPropertiesEditValueChanged(Sender: TObject);
    procedure dbedtREC_MULTAExit(Sender: TObject);
    procedure dbedtREC_VENDEDORButtonClick(Sender: TObject);
    procedure dbedtREC_VENDEDORExit(Sender: TObject);
    procedure dbedtREC_VENDEDORKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbedtREC_PERC_COMISSAOExit(Sender: TObject);
    procedure dbedtREC_CONTA_DEBITOButtonClick(Sender: TObject);
    procedure dbedtREC_CONTA_CREDITOButtonClick(Sender: TObject);
    procedure dbedtREC_CONTA_CREDITOExit(Sender: TObject);
    procedure dbedtREC_CONTA_DEBITOExit(Sender: TObject);
    procedure dbcbbREC_TIPOExit(Sender: TObject);
    procedure dbcbbREC_TIPOChange(Sender: TObject);
    procedure dbedtREC_PLANO_CONTASExit(Sender: TObject);
    procedure dbedtREC_PLANO_CONTASButtonClick(Sender: TObject);
    procedure btnAlterarPlanoContasClick(Sender: TObject);
    procedure btnIncluirPlanoContasClick(Sender: TObject);
    procedure dbedtREC_FORMA_PAGTOExit(Sender: TObject);
    procedure dbedtREC_FORMA_PAGTOButtonClick(Sender: TObject);
    procedure btnIncluirFormaPagtoClick(Sender: TObject);
    procedure btnAlterarFormaPagtoClick(Sender: TObject);
    procedure dbedtREC_SUPERVISORButtonClick(Sender: TObject);
    procedure dbedtREC_SUPERVISORExit(Sender: TObject);
    procedure dbedtREC_SUPERVISORKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnCadastraSupervisorClick(Sender: TObject);
    procedure btnCadastrarVendedorClick(Sender: TObject);
    procedure btnAlterarVendedorClick(Sender: TObject);
    procedure btnAlterarSupervisorClick(Sender: TObject);
    procedure dbedtREC_AVALISTAExit(Sender: TObject);
    procedure dbedtREC_AVALISTAButtonClick(Sender: TObject);
    procedure dbedtREC_AVALISTAKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnAlterarAvalistaClick(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure AjustarControlesTela;
    procedure CarregarDadosCliente;
    procedure CarregarDadosAvalista;
    procedure CarregarDadosVendedor;
    procedure CarregarDadosSupervisor;
    procedure CarregarDadosPlanoContas();
    procedure CarregarDadosContaDebito;
    procedure CarregarDadosContaCredito;
    procedure CarregarDadosFormaPagto();
  public
    { Public declarations }
  end;

var
  FrmManRecebimento: TFrmManRecebimento;

implementation

{$R *.dfm}

uses UDMRecebimento, UManCliente, UClassRecebimento, UClassGlobal, UDMCliente,
  UClassCliente, UntPesquisar, UDMAuditoria, UClassAuditoria, UClassPlanoContas,
  UDMPlanoContas, UClassCaixa, UDMCaixa, UClassVendedor, UDMVendedor,
  UManPlanoContas, UManVendedor, UClassBorderoNegociacao;

procedure TFrmManRecebimento.AjustarControlesTela;
begin
  pnlDados.Enabled := True;
  pgcManutencao.ActivePage     := tsDadosPrincipais;
  pnlDadosPrincipais.Enabled   := ((Acao = 'I') or (Acao = 'A'));
  pnlPlanoContas.Enabled       := ((Acao = 'I') or (Acao = 'A'));
  dbchkREC_PAGO_CARTAO.Enabled := (DMRecebimento.fdqryTB_RECEBIMENTOREC_STATUS.AsString = 'AB') or (DMRecebimento.fdqryTB_RECEBIMENTOREC_STATUS.AsString = 'PC');
  CarregarDadosCliente;
  CarregarDadosAvalista;
  CarregarDadosVendedor;
  CarregarDadosSupervisor;
  CarregarDadosPlanoContas();
  CarregarDadosFormaPagto();
  dbedtREC_CLIENTE.Enabled      :=  (DMRecebimento.fdqryTB_RECEBIMENTOREC_ORIGEM.AsString = 'MANUAL') or (DMRecebimento.fdqryTB_RECEBIMENTOREC_ORIGEM.AsString = 'NEGOCIACAO') ;
  dbedtREC_PLANO_CONTAS.Enabled :=  (DMRecebimento.fdqryTB_RECEBIMENTOREC_ORIGEM.AsString = 'MANUAL');
  dbedtREC_ID_ORIGEM.Visible :=  (DMRecebimento.fdqryTB_RECEBIMENTOREC_ORIGEM.AsString <> 'MANUAL');
  lblCodigoOrigem.Visible    :=  (DMRecebimento.fdqryTB_RECEBIMENTOREC_ORIGEM.AsString <> 'MANUAL');
  dbedtREC_CONTA_DEBITO.Enabled  := False;
  dbedtREC_CONTA_CREDITO.Enabled := False;

  dbedtREC_VALOR.Enabled             :=  (DMRecebimento.fdqryTB_RECEBIMENTOREC_ABERTO.AsString = 'S');
  dbedtREC_VALOR_ACRESCIMO.Enabled   :=  (DMRecebimento.fdqryTB_RECEBIMENTOREC_ABERTO.AsString = 'S');
  dbedtREC_VALOR_DESCONTO.Enabled    :=  (DMRecebimento.fdqryTB_RECEBIMENTOREC_ABERTO.AsString = 'S');
  dbedtREC_VALOR_DESC_CARTAO.Enabled :=  (DMRecebimento.fdqryTB_RECEBIMENTOREC_ABERTO.AsString = 'S');
  dbedtREC_JUROS.Enabled             :=  (DMRecebimento.fdqryTB_RECEBIMENTOREC_ABERTO.AsString = 'S');
  dbedtREC_MULTA.Enabled             :=  (DMRecebimento.fdqryTB_RECEBIMENTOREC_ABERTO.AsString = 'S');
  dbedtREC_DT_VENCIMENTO.Enabled     :=  (DMRecebimento.fdqryTB_RECEBIMENTOREC_ABERTO.AsString = 'S');
  dbcbbREC_TIPO.Enabled              :=  (DMRecebimento.fdqryTB_RECEBIMENTOREC_ABERTO.AsString = 'S') and (DMRecebimento.fdqryTB_RECEBIMENTOREC_ORIGEM.AsString = 'MANUAL');
  dbedtREC_VENC_ORIGINAL.Enabled     :=  (DMRecebimento.fdqryTB_RECEBIMENTOREC_ABERTO.AsString = 'S') and ((DMRecebimento.fdqryTB_RECEBIMENTOREC_ORIGEM.AsString = 'MANUAL') or (DMRecebimento.fdqryTB_RECEBIMENTOREC_ORIGEM.AsString = 'NEGOCIACAO'));

  if ((Acao = 'I') or (Acao = 'A')) and (dbcbbREC_TIPO.Enabled) then
    dbcbbREC_TIPO.SetFocus;

//  dbchkREC_SISTEMA.Enabled := (DMRecebimento.fdqryTB_RECEBIMENTOREC_ORIGEM.AsString = 'MANUAL');

  // Habilitar aba de auditoria se Usuário tiver acesso ao formulário de Movimentação de Auditoria
  tsAuditoria.TabVisible := TGlobal.GetInstance.HabilitarFuncoesForm('act_Mov_Auditoria').pNomeAcao <> EmptyStr;
end;

procedure TFrmManRecebimento.btnCadastraClienteClick(Sender: TObject);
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
  // Comita Transação Cliente para gravar no banco
  // e não dar erro de chave estrangeira ao gravar Recebimento
  if (DMCliente.fdtrnsCliente.Active) then
    DMCliente.fdtrnsCliente.CommitRetaining;
end;

procedure TFrmManRecebimento.btnCadastrarVendedorClick(Sender: TObject);
var
  vAberturaVendedor: TParametro;
begin
  inherited;
  vAberturaVendedor.pInteger01 := 0;
  try
    FrmManVendedor := TFrmManVendedor.Create(Self, 'I', vAberturaVendedor);
    FrmManVendedor.ShowModal;
  finally
    FrmManVendedor.Release;
  end;
  // Comita Transação Cliente para gravar no banco
  // e não dar erro de chave estrangeira ao gravar Recebimento
  if (DMVendedor.fdtrnsVendedor.Active) then
    DMVendedor.fdtrnsVendedor.CommitRetaining;
end;

procedure TFrmManRecebimento.btnCadastraSupervisorClick(Sender: TObject);
var
  vAberturaSup: TParametro;
begin
  inherited;
  vAberturaSup.pInteger01 := 0;
  try
    FrmManVendedor := TFrmManVendedor.Create(Self, 'I', vAberturaSup);
    FrmManVendedor.ShowModal;
  finally
    FrmManVendedor.Release;
  end;
  // Comita Transação Cliente para gravar no banco
  // e não dar erro de chave estrangeira ao gravar Recebimento
  if (DMVendedor.fdtrnsVendedor.Active) then
    DMVendedor.fdtrnsVendedor.CommitRetaining;
end;

procedure TFrmManRecebimento.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' no Recebimento?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassRecebimento.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMRecebimento.fdqryTB_RECEBIMENTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRecebimento.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (DMRecebimento.fdqryTB_RECEBIMENTOREC_ABERTO.AsString = 'S') and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Recebimento?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

//    if not( UClassBorderoNegociacao.ValidarValores(DMRecebimento.fdqryTB_RECEBIMENTOREC_VALOR.AsCurrency))then
//    begin
//      MessageDlg('O valor não pode ser maior que o total dos recebimentos!', mtError, [mbOK], 0);
//      Exit;
//    end;

    UClassRecebimento.FinalizarCadastro('CON', Acao);;
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMRecebimento.fdqryTB_RECEBIMENTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRecebimento.btnIncluirFormaPagtoClick(Sender: TObject);
var
  vAberturaFormaPgto: TParametro;
begin
  inherited;
  vAberturaFormaPgto.pInteger01 := 0;
  try
    FrmManFormaPagto := TFrmManFormaPagto.Create(Self, 'I', vAberturaFormaPgto);
    FrmManFormaPagto.ShowModal;
  finally
    FrmManFormaPagto.Release;
    dbedtREC_FORMA_PAGTO.SetFocus;
  end;
end;

procedure TFrmManRecebimento.btnIncluirPlanoContasClick(Sender: TObject);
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

procedure TFrmManRecebimento.btnPesquisarClienteClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMCliente.fdqryPESQUISA_CLIENTE, 800, 600);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Clientes';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMRecebimento.fdqryTB_RECEBIMENTOREC_CLIENTE.AsInteger := DMCliente.fdqryPESQUISA_CLIENTECLI_ID.AsInteger;
      dbedtREC_CLIENTE.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TFrmManRecebimento.dbcbbREC_TIPOChange(Sender: TObject);
begin
  inherited;
  DMRecebimento.fdqryTB_RECEBIMENTOREC_CONTA_DEBITO.Clear;
  DMRecebimento.fdqryTB_RECEBIMENTOREC_CONTA_CREDITO.Clear;
end;

procedure TFrmManRecebimento.dbcbbREC_TIPOExit(Sender: TObject);
begin
  inherited;
  UClassPlanoContas.AbrirConfPlanoContas;
  try
    if (DMRecebimento.fdqryTB_RECEBIMENTOREC_TIPO.AsString = 'CR') then
    begin
      if (DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CREDITO_RECEBIMENTO.AsInteger > 0) then
        DMRecebimento.fdqryTB_RECEBIMENTOREC_CONTA_CREDITO.AsInteger := DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CREDITO_RECEBIMENTO.AsInteger;
    end
    else
    if (DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CONTA_RECEBER.AsInteger > 0) then
    begin
      DMRecebimento.fdqryTB_RECEBIMENTOREC_CONTA_DEBITO.AsInteger := DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CONTA_RECEBER.AsInteger;
    end;
    // Se for Juros conta origem recebe conta juros recebidos
    if (DMRecebimento.fdqryTB_RECEBIMENTOREC_TIPO.AsString = 'JR') then
    begin
      if (DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_JUROS_RECEBIDOS.AsInteger > 0) then
      begin
        DMRecebimento.fdqryTB_RECEBIMENTOREC_PLANO_CONTAS.AsInteger := DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_JUROS_RECEBIDOS.AsInteger;
        CarregarDadosPlanoContas;
      end;
    end
  finally
    UClassPlanoContas.FecharConfPlanoContas;
  end;
end;

procedure TFrmManRecebimento.dbchkREC_COBRAR_JUROSPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  if (DMRecebimento.fdqryTB_RECEBIMENTO.State in [dsEdit, dsInsert]) then
    UClassRecebimento.CalcularValorRecebimento(Acao);
end;

procedure TFrmManRecebimento.dbedtREC_AVALISTAButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassCliente.RetornaQueryPesquisa, 800, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Avalistas';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMRecebimento.fdqryTB_RECEBIMENTOREC_AVALISTA.AsInteger := DMCliente.fdqryPESQUISA_CLIENTECLI_ID.AsInteger;
        CarregarDadosAvalista;
      end;
    finally
      FrmPesquisar.Release;
      UClassCliente.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMRecebimento.fdqryTB_RECEBIMENTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRecebimento.dbedtREC_AVALISTAExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosAvalista;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRecebimento.dbedtREC_AVALISTAKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtREC_AVALISTA.text = EmptyStr) then
    dbedtREC_AVALISTAButtonClick(self);
end;

procedure TFrmManRecebimento.dbedtREC_CLIENTEButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassCliente.RetornaQueryPesquisa, 800, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Clientes';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMRecebimento.fdqryTB_RECEBIMENTOREC_CLIENTE.AsInteger := DMCliente.fdqryPESQUISA_CLIENTECLI_ID.AsInteger;
        CarregarDadosCliente;
      end;
    finally
      FrmPesquisar.Release;
      UClassCliente.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMRecebimento.fdqryTB_RECEBIMENTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRecebimento.dbedtREC_CLIENTEExit(Sender: TObject);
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

procedure TFrmManRecebimento.dbedtREC_CLIENTEKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtREC_CLIENTE.text = EmptyStr) then
    dbedtREC_CLIENTEButtonClick(self);
end;

procedure TFrmManRecebimento.dbedtREC_CONTA_CREDITOButtonClick(Sender: TObject);
begin
  inherited;
  try
    UClassPlanoContas.AbrirQueryPesquisa(EmptyStr, 'S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMRecebimento.fdqryTB_RECEBIMENTOREC_CONTA_CREDITO.AsInteger := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsInteger;
      CarregarDadosContaCredito;
      dbedtREC_CONTA_CREDITO.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;

procedure TFrmManRecebimento.dbedtREC_CONTA_CREDITOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosContaCredito;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMRecebimento.fdqryTB_RECEBIMENTO), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TFrmManRecebimento.dbedtREC_CONTA_DEBITOButtonClick(Sender: TObject);
begin
  inherited;
  try
    UClassPlanoContas.AbrirQueryPesquisa(EmptyStr, 'S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMRecebimento.fdqryTB_RECEBIMENTOREC_CONTA_DEBITO.AsInteger := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsInteger;
      CarregarDadosContaDebito;
      dbedtREC_CONTA_DEBITO.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;

procedure TFrmManRecebimento.dbedtREC_CONTA_DEBITOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosContaDebito;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMRecebimento.fdqryTB_RECEBIMENTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRecebimento.dbedtREC_DT_VENCIMENTOChange(Sender: TObject);
begin
  inherited;
  UClassRecebimento.CalcularValorRecebimento(Acao);
end;

procedure TFrmManRecebimento.dbedtREC_DT_VENCIMENTOExit(Sender: TObject);
begin
  inherited;
  UClassRecebimento.CalcularValorRecebimento(Acao);
end;

procedure TFrmManRecebimento.dbedtREC_FORMA_PAGTOButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassFormaPagto.RetornarQueryPesquisa, 640, 400);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Forma Pagamento';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMRecebimento.fdqryTB_RECEBIMENTOREC_FORMA_PAGTO.AsInteger := DMFormaPagto.fdqryPESQUISA_FORMA_PAGTOFPG_ID.AsInteger;
        CarregarDadosFormaPagto;
      end;
      dbedtREC_FORMA_PAGTO.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassFormaPagto.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMRecebimento.fdqryTB_RECEBIMENTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRecebimento.dbedtREC_FORMA_PAGTOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosFormaPagto;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMRecebimento.fdqryTB_RECEBIMENTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRecebimento.dbedtREC_MULTAExit(Sender: TObject);
begin
  inherited;
  UClassRecebimento.CalcularValorRecebimento(Acao);
end;

procedure TFrmManRecebimento.dbedtREC_PERC_COMISSAOExit(Sender: TObject);
begin
  inherited;
  UClassRecebimento.CalcularValorRecebimento(Acao);
end;

procedure TFrmManRecebimento.dbedtREC_PLANO_CONTASButtonClick(Sender: TObject);
begin
  inherited;
  try
    UClassPlanoContas.AbrirQueryPesquisa(EmptyStr, 'S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMRecebimento.fdqryTB_RECEBIMENTOREC_PLANO_CONTAS.AsInteger := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsInteger;
      CarregarDadosPlanoContas;
      dbedtREC_PLANO_CONTAS.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;

procedure TFrmManRecebimento.dbedtREC_PLANO_CONTASExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosPlanoContas;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRecebimento.dbedtREC_SUPERVISORButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassVendedor.RetornarQueryPesquisa, 800, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Supervisor';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMRecebimento.fdqryTB_RECEBIMENTOREC_SUPERVISOR.AsInteger := DMVendedor.fdqryPESQUISA_VENDEDORVDR_ID.AsInteger;
        CarregarDadosSupervisor;
      end;
    finally
      FrmPesquisar.Release;
      UClassVendedor.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMRecebimento.fdqryTB_RECEBIMENTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRecebimento.dbedtREC_SUPERVISORExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosSupervisor;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRecebimento.dbedtREC_SUPERVISORKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtREC_SUPERVISOR.text = EmptyStr) then
    dbedtREC_SUPERVISORButtonClick(self);
end;

procedure TFrmManRecebimento.dbedtREC_VALORExit(Sender: TObject);
begin
  inherited;
  UClassRecebimento.CalcularValorRecebimento(Acao);
end;

procedure TFrmManRecebimento.dbedtREC_VALOR_ACRESCIMOExit(Sender: TObject);
begin
  inherited;
  UClassRecebimento.CalcularValorRecebimento(Acao);
end;

procedure TFrmManRecebimento.dbedtREC_VALOR_DESCONTOExit(Sender: TObject);
begin
  inherited;
  UClassRecebimento.CalcularValorRecebimento(Acao);
end;

procedure TFrmManRecebimento.dbedtREC_VENDEDORButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassVendedor.RetornarQueryPesquisa, 800, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Vendedores';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMRecebimento.fdqryTB_RECEBIMENTOREC_VENDEDOR.AsInteger := DMVendedor.fdqryPESQUISA_VENDEDORVDR_ID.AsInteger;
        CarregarDadosVendedor;
      end;
    finally
      FrmPesquisar.Release;
      UClassVendedor.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMRecebimento.fdqryTB_RECEBIMENTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRecebimento.dbedtREC_VENDEDORExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosVendedor;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRecebimento.dbedtREC_VENDEDORKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtREC_VENDEDOR.text = EmptyStr) then
    dbedtREC_VENDEDORButtonClick(self);
end;

procedure TFrmManRecebimento.btnAlterarAvalistaClick(Sender: TObject);
var
  vAberturaCliente: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMRecebimento.fdqryTB_RECEBIMENTOREC_AVALISTA.AsInteger > 0))then
    Exit;
  vAberturaCliente.pInteger01 := DMRecebimento.fdqryTB_RECEBIMENTOREC_AVALISTA.AsInteger;
  try
    FrmManCliente := TFrmManCliente.Create(Self, 'A', vAberturaCliente);
    FrmManCliente.ShowModal;
  finally
    FrmManCliente.Release;
  end;
end;

procedure TFrmManRecebimento.btnAlterarClienteClick(Sender: TObject);
var
  vAberturaCliente: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMRecebimento.fdqryTB_RECEBIMENTOREC_CLIENTE.AsInteger > 0))then
    Exit;
  vAberturaCliente.pInteger01 := DMRecebimento.fdqryTB_RECEBIMENTOREC_CLIENTE.AsInteger;
  try
    FrmManCliente := TFrmManCliente.Create(Self, 'A', vAberturaCliente);
    FrmManCliente.ShowModal;
  finally
    FrmManCliente.Release;
  end;
end;

procedure TFrmManRecebimento.btnAlterarFormaPagtoClick(Sender: TObject);
var
  vAberturaFormaPgto: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMRecebimento.fdqryTB_RECEBIMENTOREC_FORMA_PAGTO.AsInteger > 0))then
    Exit;
  vAberturaFormaPgto.pInteger01 := DMRecebimento.fdqryTB_RECEBIMENTOREC_FORMA_PAGTO.AsInteger;
  try
    FrmManFormaPagto := TFrmManFormaPagto.Create(Self, 'A', vAberturaFormaPgto);
    FrmManFormaPagto.ShowModal;
  finally
    FrmManFormaPagto.Release;
    dbedtREC_FORMA_PAGTO.SetFocus;
  end;
end;

procedure TFrmManRecebimento.btnAlterarPlanoContasClick(Sender: TObject);
var
  vAberturaPlanoContas: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (not (DMRecebimento.fdqryTB_RECEBIMENTOREC_PLANO_CONTAS.AsInteger > 0))then
      Exit;
    vAberturaPlanoContas.pInteger01 := DMRecebimento.fdqryTB_RECEBIMENTOREC_PLANO_CONTAS.AsInteger;
    try
      FrmManPlanoContas := TFrmManPlanoContas.Create(Self, 'A', vAberturaPlanoContas);
      FrmManPlanoContas.ShowModal;
    finally
      FrmManPlanoContas.Release;
    end;
  finally
    dbedtREC_PLANO_CONTAS.SetFocus;
  end;
end;

procedure TFrmManRecebimento.btnAlterarSupervisorClick(Sender: TObject);
var
  vAberturaSup: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMRecebimento.fdqryTB_RECEBIMENTOREC_SUPERVISOR.AsInteger > 0))then
    Exit;
  vAberturaSup.pInteger01 := DMRecebimento.fdqryTB_RECEBIMENTOREC_SUPERVISOR.AsInteger;
  try
    FrmManVendedor := TFrmManVendedor.Create(Self, 'A', vAberturaSup);
    FrmManVendedor.ShowModal;
  finally
    FrmManVendedor.Release;
  end;
end;

procedure TFrmManRecebimento.btnAlterarVendedorClick(Sender: TObject);
var
  vAberturaVendedor: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMRecebimento.fdqryTB_RECEBIMENTOREC_VENDEDOR.AsInteger > 0))then
    Exit;
  vAberturaVendedor.pInteger01 := DMRecebimento.fdqryTB_RECEBIMENTOREC_VENDEDOR.AsInteger;
  try
    FrmManVendedor := TFrmManVendedor.Create(Self, 'A', vAberturaVendedor);
    FrmManVendedor.ShowModal;
  finally
    FrmManVendedor.Release;
  end;
end;

procedure TFrmManRecebimento.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  if (DMAuditoria.fdqryAUDITORIA_REGISTRO.Active) then
    DMAuditoria.fdqryAUDITORIA_REGISTRO.Close;
end;

procedure TFrmManRecebimento.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassRecebimento.IniciarCadastro(Acao, ParametroAbertura);
    AjustarControlesTela();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMRecebimento.fdqryTB_RECEBIMENTO), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TFrmManRecebimento.pgcManutencaoChange(Sender: TObject);
begin
  inherited;
  if (pgcManutencao.ActivePage = tsAuditoria) then
  begin
    // Abrir Query Auditoria
    UClassAuditoria.AbrirQueryAuditoriaRegistro('TB_RECEBIMENTO', DMRecebimento.fdqryTB_RECEBIMENTOREC_ID.AsString, DMRecebimento.fdtrnsRecebimento);
  end
  else
  if (pgcManutencao.ActivePage = tsPlanoContas) then
  begin
    CarregarDadosContaDebito;
    CarregarDadosContaCredito;
  end;
end;

function TFrmManRecebimento.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DOCUMENTO', dbedtREC_DOCUMENTO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtREC_DOCUMENTO.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'RECEBIMENTO', dbedtREC_CLIENTE.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtREC_CLIENTE.SetFocus;
    Result := False;
    Exit;
  end;
  if (DMRecebimento.fdqryTB_RECEBIMENTOREC_DT_EMISSAO.AsDateTime > getDate) then
  begin
    mensagem := 'Data de Emissão não pode ser maior que Data Atual! - VERIFIQUE';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtREC_DT_EMISSAO.SetFocus;
    Result := False;
    Exit;
  end;
  if (DMRecebimento.fdqryTB_RECEBIMENTOFC_VALOR_TOTAL.AsFloat <= 0) then
  begin
    mensagem := 'O VALOR TOTAL do Recebimento não pode ser menor ou igual a zero! - VERIFIQUE';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtREC_VALOR.SetFocus;
    Result := False;
    Exit;
  end;
  if (Acao = 'A') and (DMRecebimento.fdqryTB_RECEBIMENTOVALOR_ABERTO.AsFloat <= 0) then
  begin
    mensagem := 'O VALOR ABERTO do Recebimento não pode ser menor ou igual a zero! - VERIFIQUE';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtREC_VALOR.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

procedure TFrmManRecebimento.CarregarDadosAvalista;
var
  vCliente: TCliente;
begin
  edtNomeAvalista.Clear;
  if (dbedtREC_AVALISTA.Text = EmptyStr) then
    Exit;
  vCliente := UClassCliente.RetornarDadosCliente(DMRecebimento.fdqryTB_RECEBIMENTOREC_AVALISTA.AsInteger);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vCliente.CliId = 0) then
      begin
        DMRecebimento.fdqryTB_RECEBIMENTOREC_AVALISTA.Clear;
        dbedtREC_AVALISTA.SetFocus;
        raise Exception.Create('Cliente informado não Existe');
      end;
      if (vCliente.CliStatus = 'I') then
      begin
        DMRecebimento.fdqryTB_RECEBIMENTOREC_AVALISTA.Clear;
        dbedtREC_AVALISTA.SetFocus;
        raise Exception.Create('Cliente INATIVO não pode ser informado no Recebimento.');
      end;
    end;
    edtNomeAvalista.Text := vCliente.CliRSocialNome;
  finally
    FreeAndNil(vCliente);
  end;

end;

procedure TFrmManRecebimento.CarregarDadosCliente;
var
  vCliente: TCliente;
begin
  if (dbedtREC_CLIENTE.Text = EmptyStr) then
  begin
    edtRazaoSocialCliente.Clear;
    Exit;
  end;
  vCliente := UClassCliente.RetornarDadosCliente(DMRecebimento.fdqryTB_RECEBIMENTOREC_CLIENTE.AsInteger);
  try
    edtRazaoSocialCliente.Text := vCliente.CliRSocialNome;
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vCliente.CliId = 0) then
      begin
        DMRecebimento.fdqryTB_RECEBIMENTOREC_CLIENTE.Clear;
        dbedtREC_CLIENTE.SetFocus;
        raise Exception.Create('Cliente informado não Existe');
      end;
      if (vCliente.CliStatus = 'I') then
      begin
        DMRecebimento.fdqryTB_RECEBIMENTOREC_CLIENTE.Clear;
        edtRazaoSocialCliente.Clear;
        raise Exception.Create('Cliente INATIVO não pode ser informado no Recebimento.');
      end;
    end;
  finally
    FreeAndNil(vCliente);
  end;
end;

procedure TFrmManRecebimento.CarregarDadosContaCredito;
var
  vPlanoContas: TPlanoConta;
begin
  edtCodContaCredito.Clear;
  edtDescContaCredito.Clear;
  if not(DMRecebimento.fdqryTB_RECEBIMENTOREC_CONTA_CREDITO.AsInteger > 0) then
    Exit;

  vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(DMRecebimento.fdqryTB_RECEBIMENTOREC_CONTA_CREDITO.AsInteger, EmptyStr);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vPlanoContas.pId = 0) then
      begin
        MessageDlg('Contas não encontrada, verifique!', mtWarning, [mbOk], 0);
        DMRecebimento.fdqryTB_RECEBIMENTOREC_CONTA_CREDITO.Clear;
        edtCodContaCredito.Clear;
        edtDescContaCredito.SetFocus;
        Exit;
      end;
      if (vPlanoContas.pTem_Filho = 'S') then   // Testar se não for ultimo nivel não pode ser informado
      begin
        MessageDlg('O Plano de Contas informado possui Filhos, verifique!', mtWarning, [mbOk], 0);
        if (Acao = 'I') or (Acao = 'A') then
          DMRecebimento.fdqryTB_RECEBIMENTOREC_CONTA_CREDITO.Clear;
        dbedtREC_CONTA_CREDITO.SetFocus;
        Exit;
      end;
      DMRecebimento.fdqryTB_RECEBIMENTOREC_CONTA_CREDITO.AsInteger := vPlanoContas.pId;
    end;
    edtCodContaCredito.Text  := vPlanoContas.pCodigo;
    edtDescContaCredito.Text := vPlanoContas.pDescricao;
  finally
//    FreeAndNil(vPlanoContas);
  end;
end;

procedure TFrmManRecebimento.CarregarDadosContaDebito;
var
  vPlanoContas: TPlanoConta;
begin
  edtCodContaDebito.Clear;
  edtDescContaDebito.Clear;
  if not(DMRecebimento.fdqryTB_RECEBIMENTOREC_CONTA_DEBITO.AsInteger > 0) then
    Exit;

  vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(DMRecebimento.fdqryTB_RECEBIMENTOREC_CONTA_DEBITO.AsInteger, EmptyStr);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vPlanoContas.pId = 0) then
      begin
        MessageDlg('Contas não encontrada, verifique!', mtWarning, [mbOk], 0);
        DMRecebimento.fdqryTB_RECEBIMENTOREC_CONTA_DEBITO.Clear;
        dbedtREC_CONTA_DEBITO.SetFocus;
        Exit;
      end;
      if (vPlanoContas.pTem_Filho = 'S') then   // Testar se não for ultimo nivel não pode ser informado
      begin
        MessageDlg('O Plano de Contas informado possui Filhos, verifique!', mtWarning, [mbOk], 0);
        if (Acao = 'I') or (Acao = 'A') then
          DMRecebimento.fdqryTB_RECEBIMENTOREC_CONTA_DEBITO.Clear;
        dbedtREC_CONTA_DEBITO.SetFocus;
        Exit;
      end;
      DMRecebimento.fdqryTB_RECEBIMENTOREC_CONTA_DEBITO.AsInteger := vPlanoContas.pId;
    end;
    edtCodContaDebito.Text  := vPlanoContas.pCodigo;
    edtDescContaDebito.Text := vPlanoContas.pDescricao;
  finally
//    FreeAndNil(vPlanoContas);
  end;
end;

procedure TFrmManRecebimento.CarregarDadosFormaPagto;
var
  objFormaPagto: TFormaPagto;
begin
  edtDescricaoFormaPagto.Clear;
  if not(DMRecebimento.fdqryTB_RECEBIMENTOREC_FORMA_PAGTO.AsInteger > 0) then
    Exit;
  objFormaPagto := UClassFormaPagto.RetornarDadosFormaPagto(DMRecebimento.fdqryTB_RECEBIMENTOREC_FORMA_PAGTO.AsInteger);
  try
    edtDescricaoFormaPagto.Text := objFormaPagto.FpgDescricao;
    if ((Acao = 'I') or (Acao = 'A')) then
    begin
      if (objFormaPagto.FpgId = 0) then
      begin
        DMRecebimento.fdqryTB_RECEBIMENTOREC_FORMA_PAGTO.Clear;
        dbedtREC_FORMA_PAGTO.SetFocus;
        edtDescricaoFormaPagto.Clear;
        raise Exception.Create('Forma de Pagamento informada não Existe');
      end;
      if (objFormaPagto.FpgStatus = 'I') then
      begin
        DMRecebimento.fdqryTB_RECEBIMENTOREC_FORMA_PAGTO.Clear;
        dbedtREC_FORMA_PAGTO.SetFocus;
        edtDescricaoFormaPagto.Clear;
        raise Exception.Create('Forma de Pagamento INATIVA não pode ser informada no Pedido.');
      end;
    end;
  finally
    FreeAndNil(objFormaPagto);
  end;
end;

procedure TFrmManRecebimento.CarregarDadosPlanoContas();
var
  vPlanoContas: TPlanoConta;
begin
  edtCodigoPlanoContas.Clear;
  edtDescricaoPlanoContas.Clear;
  if not(DMRecebimento.fdqryTB_RECEBIMENTOREC_PLANO_CONTAS.AsInteger > 0) then
    Exit;

  vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(DMRecebimento.fdqryTB_RECEBIMENTOREC_PLANO_CONTAS.AsInteger, EmptyStr);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vPlanoContas.pId = 0) then
      begin
        MessageDlg('Contas não encontrada, verifique!', mtWarning, [mbOk], 0);
        DMRecebimento.fdqryTB_RECEBIMENTOREC_PLANO_CONTAS.Clear;
        edtCodigoPlanoContas.Clear;
        edtDescricaoPlanoContas.SetFocus;
        Exit;
      end;
      if (vPlanoContas.pTem_Filho = 'S') then   // Testar se não for ultimo nivel não pode ser informado
      begin
        MessageDlg('O Plano de Contas informado possui Filhos, verifique!', mtWarning, [mbOk], 0);
        if (Acao = 'I') or (Acao = 'A') then
          DMRecebimento.fdqryTB_RECEBIMENTOREC_PLANO_CONTAS.Clear;
        dbedtREC_PLANO_CONTAS.SetFocus;
        Exit;
      end;
      DMRecebimento.fdqryTB_RECEBIMENTOREC_PLANO_CONTAS.AsInteger := vPlanoContas.pId;

      UClassPlanoContas.AbrirConfPlanoContas;
      try
        if (DMRecebimento.fdqryTB_RECEBIMENTOREC_TIPO.AsString = 'CR') then
        begin
          DMRecebimento.fdqryTB_RECEBIMENTOREC_CONTA_DEBITO.AsInteger := DMRecebimento.fdqryTB_RECEBIMENTOREC_PLANO_CONTAS.AsInteger;
          DMRecebimento.fdqryTB_RECEBIMENTOREC_CONTA_CREDITO.AsInteger := DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CREDITO_RECEBIMENTO.AsInteger;
        end
        else
        begin
          DMRecebimento.fdqryTB_RECEBIMENTOREC_CONTA_DEBITO.AsInteger  :=  DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CONTA_RECEBER.AsInteger;
          DMRecebimento.fdqryTB_RECEBIMENTOREC_CONTA_CREDITO.AsInteger := DMRecebimento.fdqryTB_RECEBIMENTOREC_PLANO_CONTAS.AsInteger;
        end;
      finally
        UClassPlanoContas.FecharConfPlanoContas;
      end;
    end;
    edtCodigoPlanoContas.Text  := vPlanoContas.pCodigo;
    edtDescricaoPlanoContas.Text := vPlanoContas.pDescricao;
  finally
//    FreeAndNil(vPlanoContas);
  end;
end;

procedure TFrmManRecebimento.CarregarDadosSupervisor;
var
  vSupervisor: TVendedor;
begin
  if (dbedtREC_SUPERVISOR.Text = EmptyStr) then
  begin
    edtRazaoSocialSupervisor.Clear;
    Exit;
  end;
  vSupervisor := UClassVendedor.RetornarDadosVendedor(DMRecebimento.fdqryTB_RECEBIMENTOREC_SUPERVISOR.AsInteger);
  try
    if (vSupervisor.VdrApelido <> EmptyStr) then
      edtRazaoSocialSupervisor.Text := vSupervisor.VdrApelido
    else
      edtRazaoSocialSupervisor.Text := vSupervisor.VdrRSocialNome;
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vSupervisor.VdrId = 0) then
      begin
        DMRecebimento.fdqryTB_RECEBIMENTOREC_SUPERVISOR.Clear;
        dbedtREC_SUPERVISOR.SetFocus;
        raise Exception.Create('Supervisor informado não Existe');
      end;
      if (vSupervisor.VdrStatus = 'I') then
      begin
        DMRecebimento.fdqryTB_RECEBIMENTOREC_SUPERVISOR.Clear;
        edtRazaoSocialSupervisor.Clear;
        raise Exception.Create('Supervisor INATIVO não pode ser informado no Recebimento.');
      end;
    end;
  finally
    FreeAndNil(vSupervisor);
  end;
end;

procedure TFrmManRecebimento.CarregarDadosVendedor;
var
  vVendedor: TVendedor;
begin
  if (dbedtREC_VENDEDOR.Text = EmptyStr) then
  begin
    edtRazaoSocialVendedor.Clear;
    Exit;
  end;
  vVendedor := UClassVendedor.RetornarDadosVendedor(DMRecebimento.fdqryTB_RECEBIMENTOREC_VENDEDOR.AsInteger);
  try
    if (vVendedor.VdrApelido <> EmptyStr) then
      edtRazaoSocialVendedor.Text := vVendedor.VdrApelido
    else
      edtRazaoSocialVendedor.Text := vVendedor.VdrRSocialNome;
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vVendedor.VdrId = 0) then
      begin
        DMRecebimento.fdqryTB_RECEBIMENTOREC_VENDEDOR.Clear;
        dbedtREC_VENDEDOR.SetFocus;
        raise Exception.Create('Vendedor informado não Existe');
      end;
      if (vVendedor.VdrStatus = 'I') then
      begin
        DMRecebimento.fdqryTB_RECEBIMENTOREC_VENDEDOR.Clear;
        edtRazaoSocialVendedor.Clear;
        raise Exception.Create('Vendedor INATIVO não pode ser informado no Recebimento.');
      end;
    end;
  finally
    FreeAndNil(vVendedor);
  end;
end;

end.
