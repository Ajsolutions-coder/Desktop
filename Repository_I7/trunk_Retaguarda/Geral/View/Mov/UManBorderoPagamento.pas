unit UManBorderoPagamento;

interface

uses
  Winapi.Windows, System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls,
  cxEdit,
  Data.DB,
  Vcl.DBCtrls, cxGridLevel,
  cxGridDBTableView, cxGrid,
  JvDBControls, cxDBEdit,
  cxTextEdit, Vcl.Mask,
  JvDBCombobox, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, cxDBData, cxImageComboBox, Vcl.ImgList, cxGridCustomTableView,
  cxGridTableView, cxGridCustomView, JvExStdCtrls, JvCombobox, JvToolEdit,
  cxCurrencyEdit, JvExMask, JvBaseEdits, cxClasses, Vcl.AppEvnts, ACBrBase,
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
  dxSkinWhiteprint, dxSkinXmas2008Blue, dxSkinscxPCPainter, System.ImageList,
  dxSkinMetropolis, dxSkinMetropolisDark, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, UManGerarChequesEmitidos, UManBorderoPagamentoTroco,
  cxMemo;

type
  TFrmManBorderoPagamento = class(TFrmManPadrao)
    pnlTotais: TPanel;
    grpPagar: TGroupBox;
    Label7: TLabel;
    Label8: TLabel;
    dbedtBDP_VALOR_PAGO_DINHEIRO: TJvDBCalcEdit;
    dbedtBDP_VALOR_PAGO_CARTAO: TJvDBCalcEdit;
    grpTotalizadores: TGroupBox;
    Label2: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    dbedtFC_VALOR_CREDITO: TcxDBCurrencyEdit;
    dbedtFC_VALOR_JUROS: TcxDBCurrencyEdit;
    FC_TOTAL_PAGARFC_TOTAL_CHEQUE: TcxDBCurrencyEdit;
    FC_TOTAL_PAGARFC_TOTAL_PAGAR: TcxDBCurrencyEdit;
    dbedtFC_TOTAL_DIFERENCA: TcxDBCurrencyEdit;
    FC_TOTAL_PAGARFC_TOTAL_PAGO: TcxDBCurrencyEdit;
    pnlCabecalho: TPanel;
    Label3: TLabel;
    Label1: TLabel;
    Label6: TLabel;
    dbedtBDP_ID: TcxDBTextEdit;
    dbedtBDP_DT_EMISSAO: TJvDBDateEdit;
    ilBorderoPagamento: TImageList;
    pgcItens: TPageControl;
    tsPagamentos: TTabSheet;
    Panel1: TPanel;
    cxgrdPagamentos: TcxGrid;
    cxgrdPagamentosDBTableView1: TcxGridDBTableView;
    cxgrdPagamentosDBTableView1BPI_SEQUENCIAL: TcxGridDBColumn;
    cxgrdPagamentosDBTableView1PAG_STATUS: TcxGridDBColumn;
    cxgrdPagamentosDBTableView1PAG_TIPO: TcxGridDBColumn;
    cxgrdPagamentosDBTableView1BPI_PAGAMENTO: TcxGridDBColumn;
    cxgrdPagamentosDBTableView1PAG_DT_EMISSAO: TcxGridDBColumn;
    cxgrdPagamentosDBTableView1PAG_DT_VENCIMENTO: TcxGridDBColumn;
    cxgrdPagamentosDBTableView1PAG_DOCUMENTO: TcxGridDBColumn;
    cxgrdPagamentosDBTableView1VALOR_DOCUMENTO: TcxGridDBColumn;
    cxgrdPagamentosDBTableView1BPI_VALOR_ABERTO: TcxGridDBColumn;
    cxgrdPagamentosDBTableView1BPI_VALOR_PAGO: TcxGridDBColumn;
    cxgrdPagamentosLevel1: TcxGridLevel;
    pnlControleRecebimentos: TPanel;
    Label13: TLabel;
    Label12: TLabel;
    Label14: TLabel;
    dbtxtFC_QTDE_CREDITO: TDBText;
    dbtxtFC_QTDE_JUROS: TDBText;
    dbtxtBDP_QUANTIDADE_PAGAMENTO: TDBText;
    btnExcluirPagamento: TBitBtn;
    btnSelecionarPagamentos: TBitBtn;
    tsChequeEmitido: TTabSheet;
    Panel2: TPanel;
    cxgrdChequesEmitidos: TcxGrid;
    cxGridDBTableView2: TcxGridDBTableView;
    cxGridDBTableView2CHE_STATUS: TcxGridDBColumn;
    cxGridDBTableView2CHE_ID: TcxGridDBColumn;
    cxGridDBTableView2CHE_NUMERO_CHEQUE: TcxGridDBColumn;
    cxGridDBTableView2CHE_CONTA_BANCARIA: TcxGridDBColumn;
    cxGridDBTableView2CHE_BANCO_AGENCIA: TcxGridDBColumn;
    cxGridDBTableView2CHE_DT_EMISSAO: TcxGridDBColumn;
    cxGridDBTableView2CHE_DT_VENCIMENTO: TcxGridDBColumn;
    cxGridDBTableView2CHE_VALOR_CHEQUE: TcxGridDBColumn;
    cxGridDBTableView2CHE_BANCO: TcxGridDBColumn;
    cxGridDBTableView2BCO_NOME_BANCO: TcxGridDBColumn;
    cxGridLevel2: TcxGridLevel;
    Panel4: TPanel;
    Label16: TLabel;
    dbtxtBDP_QTDE_CHEQUE_EMITIDO: TDBText;
    Label17: TLabel;
    dbtxtFC_VALOR_CHEQUE_EMI: TDBText;
    btnIncluirChequeEmi: TBitBtn;
    btnAlterarChequeEmi: TBitBtn;
    btnExcluirChequeEmi: TBitBtn;
    btnVisualizarChequeEmi: TBitBtn;
    tsChequeRecebido: TTabSheet;
    pnlChequeRecebidos: TPanel;
    cxgrdChequesRecebidos: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridDBTableView1CHR_STATUS: TcxGridDBColumn;
    cxGridDBTableView1CHR_SITUACAO: TcxGridDBColumn;
    cxGridDBTableView1BPIC_CHEQUE_RECEBIDO: TcxGridDBColumn;
    cxGridDBTableView1CHR_NUMERO_CHEQUE: TcxGridDBColumn;
    cxGridDBTableView1CHR_NUMERO_AGENCIA: TcxGridDBColumn;
    cxGridDBTableView1CHR_NUMERO_CONTA: TcxGridDBColumn;
    cxGridDBTableView1CHR_DT_EMISSAO: TcxGridDBColumn;
    cxGridDBTableView1CHR_DT_VENCIMENTO: TcxGridDBColumn;
    cxGridDBTableView1CHR_VALOR_CHEQUE: TcxGridDBColumn;
    cxGridDBTableView1CHR_BANCO: TcxGridDBColumn;
    cxGridDBTableView1BCO_NOME_BANCO: TcxGridDBColumn;
    cxGridDBTableView1CHR_CLIENTE: TcxGridDBColumn;
    cxGridDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    pnlControlesCheque: TPanel;
    Label15: TLabel;
    dbtxtBDP_QTDE_CHEQUE_REC: TDBText;
    Label18: TLabel;
    dbtxtFC_VALOR_CHEQUE_REC: TDBText;
    btnExcluirChequeRec: TBitBtn;
    btnSelChequeRec: TBitBtn;
    Label21: TLabel;
    dbcbbBDP_STATUS: TJvDBComboBox;
    dbedtBDP_FORNECEDOR: TJvDBComboEdit;
    Label19: TLabel;
    edtFor_Nome_RazaoSocial: TcxTextEdit;
    btnSelChequeCMC7: TBitBtn;
    tsTransfBancaria: TTabSheet;
    pnlTransfBancaria: TPanel;
    pnl1: TPanel;
    btnIncluirContaMov: TBitBtn;
    btnAlterarContaMov: TBitBtn;
    btnExcluirContaMov: TBitBtn;
    btnVisualizarContaMov: TBitBtn;
    cxgrdMovBancaria: TcxGrid;
    cxgrdbtblvwCadastroDBTableView1: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView1CBCM_STATUS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CBCM_DEBITO_CREDITO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CBCM_DT_EMISSAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CBCM_DT_COMPENSADO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CBCM_DT_AGENDADO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CBCM_VALOR: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CBCM_HISTORICO: TcxGridDBColumn;
    cxgrdMovBancariaLevel1: TcxGridLevel;
    lbl1: TLabel;
    dbedtFC_VALOR_MOV_BANCARIA: TcxDBCurrencyEdit;
    lbl12: TLabel;
    lbl17: TLabel;
    dbedtBDP_CAIXA: TJvDBComboEdit;
    edtNomeCaixa: TcxTextEdit;
    tsMovimentoPlanoContas: TTabSheet;
    Panel3: TPanel;
    cxgrdCadastro: TcxGrid;
    cxgrdCadastroDBTableView1: TcxGridDBTableView;
    cxgrdCadastroDBTableView1MOV_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_DT_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_HISTORICO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_VALOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_CONTA_DEBITO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PLC_CODIGO_DB: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PLC_DESCRICAO_DB: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_CONTA_CREDITO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PLC_CODIGO_CR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PLC_DESCRICAO_CR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_DT_COMPENSADO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_DT_AGENDADO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_USUARIO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_ORIGEM: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_ID_ORIGEM: TcxGridDBColumn;
    cxgrdCadastroLevel1: TcxGridLevel;
    Label20: TLabel;
    dbedtFC_TOTAL_DESCONTO: TcxDBCurrencyEdit;
    cxgrdPagamentosDBTableView1PAG_VALOR_DESCONTO: TcxGridDBColumn;
    cxgrdPagamentosDBTableView1PAG_VALOR_ACRESCIMO: TcxGridDBColumn;
    cxgrdPagamentosDBTableView1PAG_PARCELA: TcxGridDBColumn;
    cxgrdPagamentosDBTableView1PAG_FORNECEDOR: TcxGridDBColumn;
    cxgrdPagamentosDBTableView1FOR_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdRealizado: TcxGrid;
    cxGridDBTableView3: TcxGridDBTableView;
    cxGridDBTableView2MOVR_SEQUENCIA: TcxGridDBColumn;
    cxGridDBTableView2MOVR_DT_EMISSAO: TcxGridDBColumn;
    cxGridDBTableView2MOVR_VALOR: TcxGridDBColumn;
    cxGridDBTableView2MOVR_PLANO_CONTAS: TcxGridDBColumn;
    cxGridDBTableView2PLC_CODIGO: TcxGridDBColumn;
    cxGridDBTableView2PLC_DESCRICAO: TcxGridDBColumn;
    cxGridDBTableView2PLC_TIPO_CONTA: TcxGridDBColumn;
    cxGridDBTableView2MOVR_DT_LANCAMENTO: TcxGridDBColumn;
    cxGridLevel3: TcxGridLevel;
    btnGerarCheques: TBitBtn;
    btnSalvar: TBitBtn;
    tsObservacao: TTabSheet;
    pnlObservacao: TPanel;
    dbedtBDP_OBSERVACAO: TcxDBMemo;
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnSelecionarPagamentosClick(Sender: TObject);
    procedure btnExcluirPagamentoClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnIncluirChequeEmiClick(Sender: TObject);
    procedure btnAlterarChequeEmiClick(Sender: TObject);
    procedure btnExcluirChequeEmiClick(Sender: TObject);
    procedure btnVisualizarChequeEmiClick(Sender: TObject);
    procedure btnSelChequeRecClick(Sender: TObject);
    procedure btnExcluirChequeRecClick(Sender: TObject);
    procedure dbedtBDP_FORNECEDORButtonClick(Sender: TObject);
    procedure dbedtBDP_FORNECEDORExit(Sender: TObject);
    procedure dbedtBDP_FORNECEDORKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnSelChequeCMC7Click(Sender: TObject);
    procedure dbedtBDP_DT_EMISSAOExit(Sender: TObject);
    procedure btnIncluirContaMovClick(Sender: TObject);
    procedure btnVisualizarContaMovClick(Sender: TObject);
    procedure btnAlterarContaMovClick(Sender: TObject);
    procedure btnExcluirContaMovClick(Sender: TObject);
    procedure dbedtBDP_VALOR_PAGO_DINHEIROExit(Sender: TObject);
    procedure dbedtBDP_VALOR_PAGO_CARTAOExit(Sender: TObject);
    procedure dbedtBDP_CAIXAButtonClick(Sender: TObject);
    procedure dbedtBDP_CAIXAExit(Sender: TObject);
    procedure btnGerarChequesClick(Sender: TObject);
    procedure btnSalvarClick(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure AjustarControlesTela(pSituacao: String);
    procedure CarregarDadosFornecedor;
    procedure CarregarDadosCaixa;
    procedure AbrirFormularioMovimentacaoConta;
  public
    { Public declarations }
  end;

var
  FrmManBorderoPagamento: TFrmManBorderoPagamento;
  vAcaoMov: string;

implementation

{$R *.dfm}

uses UDMBorderoPagamento, UClassBorderoPagamento, UClassGlobal,
  UManBorderoPagSelecionarPag, UManChequeEmitido, UManChequeRecebidoSelecionar,
  UClassChequeRecebido, UDMChequeRecebido, UClassFornecedor, UntPesquisar,
  UManConsultaChequeCMC7, UManMovimentoContaBancaria, UDMBase, UClassCaixa,
  UDMCaixa, UDMFornecedor, UDMContaBancaria, UMovBorderoPagamento;

{ TFrmManBorderoPagamento }

procedure TFrmManBorderoPagamento.AbrirFormularioMovimentacaoConta;
var
  vAberturaMov: TParametro;
begin
  if (DMBorderoPagamento.fdqryLISTA_CONTA_BANCARIA_MOV.RecordCount = 0) and (vAcaoMov <> 'I') then
    Exit;
  try
    vAberturaMov.pInteger01 := DMBorderoPagamento.fdqryLISTA_CONTA_BANCARIA_MOVCBCM_ID.AsInteger;
    vAberturaMov.pInteger03 := 0;
    vAberturaMov.pInteger04 := DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_FORNECEDOR.AsInteger;
    vAberturaMov.pString01  := 'BD.PAG';
    vAberturaMov.pString02  := 'D';
    vAberturaMov.pString03  := 'DEBITO REF BR.PAG:' + DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_ID.AsString;
    vAberturaMov.pInteger02 := DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_ID.AsInteger;

    if (DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_CONTA.AsInteger > 0) then
      vAberturaMov.pInteger05 := DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_CONTA.AsInteger
    else
      vAberturaMov.pInteger05 := 0;
    FrmManMovimentoContaBancaria := TFrmManMovimentoContaBancaria.Create(Self, vAcaoMov, vAberturaMov);
    FrmManMovimentoContaBancaria.ShowModal;
  finally
    FrmManMovimentoContaBancaria.Release;
  end;
  // Comita transação da conta bancaria garantir que movimentos vão aparecer
  if (DMContaBancaria.fdtrnsContaBancaria.Active) then
    DMContaBancaria.fdtrnsContaBancaria.Commit;
  if (vAcaoMov = 'I') then
    UClassBorderoPagamento.AbrirQueryMovBancaria(ParametroAbertura)
  else
    DMBorderoPagamento.fdqryLISTA_CONTA_BANCARIA_MOV.Refresh;
  // Calcular Bordero
  UClassBorderoPagamento.CalcularValorBordero(Acao);
  // Ajustar Controles Tela
  AjustarControlesTela('CONF.CABECALHO');
  cxgrdMovBancaria.SetFocus;
end;

procedure TFrmManBorderoPagamento.AjustarControlesTela(pSituacao: String);
begin
  pnlDados.Enabled := True;
  // Habilitar Cabeçalho
  pnlCabecalho.Enabled := (Acao = 'I') or (Acao = 'A');
  // Habilitar Botoes Seleção Recebimentos
  btnSelecionarPagamentos.Enabled := (Acao = 'I') or (Acao = 'A');
  btnExcluirPagamento.Enabled := (Acao = 'I') or (Acao = 'A');
  // Habilitar Botoes Seleção Cheque Recebidos
  btnSelChequeRec.Enabled := (Acao = 'I') or (Acao = 'A');
  btnSelChequeCMC7.Enabled := (Acao = 'I') or (Acao = 'A');
  btnExcluirChequeRec.Enabled := (Acao = 'I') or (Acao = 'A');
  // Habilitar Botoes Manutenção Cheque Emitido
  btnIncluirChequeEmi.Enabled    := (Acao = 'I') or (Acao = 'A');
  btnAlterarChequeEmi.Enabled    :=  (Acao = 'I') or (Acao = 'A');
  btnExcluirChequeEmi.Enabled    := (Acao = 'I') or (Acao = 'A');
  btnGerarCheques.Enabled        := (Acao = 'I') or (Acao = 'A');
  // Habilitar Botoes Manutenção Mov Bancaria
  btnIncluirContaMov.Enabled    := (Acao = 'I') or (Acao = 'A');
  btnAlterarContaMov.Enabled    := (Acao = 'I') or (Acao = 'A');
  btnExcluirContaMov.Enabled    := (Acao = 'I') or (Acao = 'A');
  // Habilitar Group Pagar Em
  grpPagar.Enabled := (Acao = 'I') or (Acao = 'A');

  CarregarDadosFornecedor;
  CarregarDadosCaixa;

  if (pSituacao = 'SHOW') then
  begin
    if (Acao = 'I') or (Acao = 'A') then
      btnConfirmar.Caption := 'Finalizar [F12]';
    btnSalvar.Visible := (Acao = 'I') or (Acao = 'A');
    btnCancelar.Visible := (Acao <> 'V') and (Acao <> 'A');
    if (btnSalvar.Visible) and not(btnCancelar.Visible) then
      btnSalvar.Left := btnCancelar.Left;

    pgcManutencao.ActivePage := tsDadosPrincipais;
    pgcItens.ActivePage := tsPagamentos;
    if (Acao = 'I') then dbedtBDP_FORNECEDOR.SetFocus;
  end;

  if (pSituacao = 'CONF.CABECALHO') then
  begin
//    pnlCabecalho.Enabled := ((DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_ITEM.RecordCount = 0)
//                             and (DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_CHEQUE.RecordCount = 0));

//    btnIncluirChequeEmi.Enabled := not(pnlCabecalho.Enabled);
//    btnExcluirChequeEmi.Enabled := not(pnlCabecalho.Enabled);
//    btnAlterarChequeEmi.Enabled := not(pnlCabecalho.Enabled);
//
//    btnSelChequeRec.Enabled     := not(pnlCabecalho.Enabled);
//    btnSelChequeCMC7.Enabled    := not(pnlCabecalho.Enabled);
//
//    btnIncluirContaMov.Enabled  := not(pnlCabecalho.Enabled);
//    btnExcluirContaMov.Enabled  := not(pnlCabecalho.Enabled);
//    btnAlterarContaMov.Enabled  := not(pnlCabecalho.Enabled);
  end;
end;

procedure TFrmManBorderoPagamento.btnAlterarChequeEmiClick(Sender: TObject);
var
  vAberturaCheque: TParametro;
begin
  inherited;
  if not(DMBorderoPagamento.fdqryLISTA_CHEQUE_EMITIDOCHE_ID.AsInteger > 0) then
    Exit;
  vAberturaCheque.pInteger01 := DMBorderoPagamento.fdqryLISTA_CHEQUE_EMITIDOCHE_ID.AsInteger;
  if (DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_CONTA.AsInteger > 0) then
    vAberturaCheque.pInteger04 := DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_CONTA.AsInteger;
  vAberturaCheque.pInteger05 := 0;
  try
    FrmManChequeEmitido := TFrmManChequeEmitido.Create(Self, 'A', vAberturaCheque);
    FrmManChequeEmitido.ShowModal;
  finally
    FrmManChequeEmitido.Release;
  end;
  DMBorderoPagamento.fdqryLISTA_CHEQUE_EMITIDO.Refresh;
  // Calcular Bordero
  UClassBorderoPagamento.CalcularValorBordero(Acao);

  cxgrdChequesEmitidos.SetFocus;
end;

procedure TFrmManBorderoPagamento.btnAlterarContaMovClick(Sender: TObject);
begin
  inherited;
  vAcaoMov := 'A';
  AbrirFormularioMovimentacaoConta;
end;

procedure TFrmManBorderoPagamento.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') and (MessageDlg('Deseja cancelar Inclusão do Borderô de Pagamento?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassBorderoPagamento.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoPagamento.fdqryTB_BORDERO_PAG), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBorderoPagamento.btnConfirmarClick(Sender: TObject);
var
  vIdBordero: Integer;
  vValorDiferenca: Currency;
begin
  inherited;
  try
    vIdBordero := 0;
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'C') and not(MessageDlg('Deseja cancelar o Borderô de Pagamento  ?', mtConfirmation, mbYesNo, 0) = mrYes)) then
        Exit;
    if (((Acao = 'I') or (Acao = 'A')) and not(MessageDlg('Tem certeza que deseja Finalizar o Borderô de Pagamento?', mtConfirmation, mbYesNo, 0) = mrYes)) then
        Exit;

    if (((Acao = 'I') or (Acao = 'A')) and (MessageDlg('Deseja imprimir o Borderô de Pagamento?', mtConfirmation, mbYesNo, 0) = mrYes)) then
      vIdBordero := DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_ID.AsInteger;

    // Perguntar ao usuário se vai gerar crédito ou não
    if (DMBorderoPagamento.fdqryBORDERO_PAG_CONFIGBPC_TIPO_TROCO.AsString  = 'P') then
    begin
      vValorDiferenca := DMBorderoPagamento.fdqryTB_BORDERO_PAGFC_TOTAL_DIFERENCA.AsCurrency;
      if ((Acao = 'I') or (Acao = 'A')) and (vValorDiferenca > 0) then
      begin
        Application.CreateForm(TFrmManBorderoPagamentoTroco, FrmManBorderoPagamentoTroco);
        try
          if not(FrmManBorderoPagamentoTroco.ShowModal = mrOk) then
            Exit;
        finally
          FreeAndNil(FrmManBorderoPagamentoTroco);
        end;
      end;
    end
    else
    begin
      if ((Acao = 'I') or (Acao = 'A')) and (DMBorderoPagamento.fdqryTB_BORDERO_PAGFC_TOTAL_DIFERENCA.AsCurrency > 0) then
      begin
        // Gera Credito
        if (DMBorderoPagamento.fdqryBORDERO_PAG_CONFIGBPC_TIPO_TROCO.AsString  = 'C') then
        begin
          MessageDlg('Será gerado Crédito da diferença.', mtInformation, [mbOK], 0);
          DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_GERA_CREDITO.AsString := 'S';
        end
        else  // Lança Troco
        if (DMBorderoPagamento.fdqryBORDERO_PAG_CONFIGBPC_TIPO_TROCO.AsString  = 'T') then
        begin
          DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_GERA_CREDITO.AsString := 'T';
          DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_CAIXA_TROCO.AsInteger := DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_CAIXA.AsInteger;
          MessageDlg('Será gerado Troco da diferença.', mtInformation, [mbOK], 0);
        end
        else
          DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_GERA_CREDITO.AsString := 'N';
      end;
      vValorDiferenca := DMBorderoPagamento.fdqryTB_BORDERO_PAGFC_TOTAL_DIFERENCA.AsCurrency;
    end;

    UClassBorderoPagamento.FinalizarCadastro('CON', Acao);

    if (vIdBordero > 0) then
    begin
      try
        //Abrir Query Filtrando
        UClassBorderoPagamento.AbrirQueryRelatorioBorderoPagamento(vIdBordero);
        //Gerar Relatório
        FrmMovBorderoPagamento.GerarRelatorio;
      finally
        UClassBorderoPagamento.FecharQueryRelatorioBorderoPagamento;
      end;
    end;

    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoPagamento.fdqryTB_BORDERO_PAG), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBorderoPagamento.btnExcluirChequeEmiClick(Sender: TObject);
var
  vAberturaCheque: TParametro;
begin
  inherited;
  if not(DMBorderoPagamento.fdqryLISTA_CHEQUE_EMITIDOCHE_ID.AsInteger > 0) then
    Exit;
  vAberturaCheque.pInteger01 := DMBorderoPagamento.fdqryLISTA_CHEQUE_EMITIDOCHE_ID.AsInteger;
  try
    FrmManChequeEmitido := TFrmManChequeEmitido.Create(Self, 'E', vAberturaCheque);
    FrmManChequeEmitido.ShowModal;
  finally
    FrmManChequeEmitido.Release;
  end;
  DMBorderoPagamento.fdqryLISTA_CHEQUE_EMITIDO.Refresh;
  // Calcular Bordero
  UClassBorderoPagamento.CalcularValorBordero(Acao);

  cxgrdChequesEmitidos.SetFocus;
end;

procedure TFrmManBorderoPagamento.btnExcluirChequeRecClick(Sender: TObject);
begin
  inherited;
  if not(DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_CHEQUE.RecordCount > 0) then
    Exit;
  DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_CHEQUE.Delete;
  UClassBorderoPagamento.CalcularValorBordero(Acao);
  if (DMBorderoPagamento.fdtrnsBorderoPagamento.Active) then
    DMBorderoPagamento.fdtrnsBorderoPagamento.CommitRetaining;
end;

procedure TFrmManBorderoPagamento.btnExcluirContaMovClick(Sender: TObject);
begin
  inherited;
  vAcaoMov := 'E';
  AbrirFormularioMovimentacaoConta;
end;

procedure TFrmManBorderoPagamento.btnExcluirPagamentoClick(Sender: TObject);
begin
  inherited;
  if not(DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_ITEM.RecordCount > 0) then
    Exit;
  DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_ITEM.Delete;
  UClassBorderoPagamento.CalcularValorBordero(Acao);

  if (DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_ITEM.RecordCount > 0) then
    DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_CONTA.Clear;

  // Ajustar Controles Tela
  AjustarControlesTela('CONF.CABECALHO');

  if (DMBorderoPagamento.fdtrnsBorderoPagamento.Active) then
    DMBorderoPagamento.fdtrnsBorderoPagamento.CommitRetaining;
end;

procedure TFrmManBorderoPagamento.btnGerarChequesClick(Sender: TObject);
var
  vAberturaBanco: TParametro;
begin
  inherited;
  vAberturaBanco.pInteger01 := 0;
  vAberturaBanco.pInteger02 := DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_FORNECEDOR.AsInteger;
  vAberturaBanco.pString01  := 'BD.PAG';
  vAberturaBanco.pInteger03 := DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_ID.AsInteger;
  vAberturaBanco.pInteger04 := DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_CONTA.AsInteger;
  vAberturaBanco.pInteger05 := 0;
  vAberturaBanco.pCurrency01 := DMBorderoPagamento.fdqryTB_BORDERO_PAGFC_TOTAL_DIFERENCA.AsCurrency * -1;
  try
    FrmManGerarChequesEmitidos := TFrmManGerarChequesEmitidos.Create(Self, 'I', vAberturaBanco);
    FrmManGerarChequesEmitidos.ShowModal;
  finally
    FrmManGerarChequesEmitidos.Release;
  end;
  // Abrir LISTA CHEQUES RECEBIDOS
  UClassBorderoPagamento.FecharQueryChequesEmitidos;
  UClassBorderoPagamento.AbrirQueryChequesEmitidos(ParametroAbertura);
  // Calcular Bordero
  UClassBorderoPagamento.CalcularValorBordero(Acao);
  // Ajustar Controles Tela
  AjustarControlesTela('CONF.CABECALHO');
  cxgrdChequesEmitidos.SetFocus;
end;

procedure TFrmManBorderoPagamento.btnIncluirChequeEmiClick(Sender: TObject);
var
  vAberturaBanco: TParametro;
begin
  inherited;
  vAberturaBanco.pInteger01 := 0;
  vAberturaBanco.pInteger02 := DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_FORNECEDOR.AsInteger;
  vAberturaBanco.pString01  := 'BD.PAG';
  vAberturaBanco.pInteger03 := DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_ID.AsInteger;
  vAberturaBanco.pInteger04 := DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_CONTA.AsInteger;
  vAberturaBanco.pInteger05 := 0;
  if (DMBorderoPagamento.fdqryTB_BORDERO_PAGFC_TOTAL_DIFERENCA.AsCurrency < 0) then
    vAberturaBanco.pCurrency01 := DMBorderoPagamento.fdqryTB_BORDERO_PAGFC_TOTAL_DIFERENCA.AsCurrency * -1
  else
    vAberturaBanco.pCurrency01 := 0;
  try
    FrmManChequeEmitido := TFrmManChequeEmitido.Create(Self, 'I', vAberturaBanco);
    FrmManChequeEmitido.ShowModal;
  finally
    FrmManChequeEmitido.Release;
  end;
  // Abrir LISTA CHEQUES RECEBIDOS
  UClassBorderoPagamento.FecharQueryChequesEmitidos;
  UClassBorderoPagamento.AbrirQueryChequesEmitidos(ParametroAbertura);
  // Calcular Bordero
  UClassBorderoPagamento.CalcularValorBordero(Acao);
  // Ajustar Controles Tela
  AjustarControlesTela('CONF.CABECALHO');
  cxgrdChequesEmitidos.SetFocus;
end;

procedure TFrmManBorderoPagamento.btnIncluirContaMovClick(Sender: TObject);
begin
  inherited;
  vAcaoMov := 'I';
  AbrirFormularioMovimentacaoConta;
end;

procedure TFrmManBorderoPagamento.btnSalvarClick(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Deseja salvar o Borderô de Pagamento?', mtConfirmation, mbYesNo, 0) <> mrYes) then
        Exit;
    UClassBorderoPagamento.FinalizarCadastro('SALVAR', Acao);
    podeFechar := True;
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoPagamento.fdqryTB_BORDERO_PAG), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBorderoPagamento.btnSelChequeCMC7Click(Sender: TObject);
var
  pAberturaSelCheque: TParametro;
  vSqlPadraoCheque: string;
begin
  inherited;
  // Abre Formulário de Seleção de cheques
  Application.CreateForm(TfrmManConsultaChequeCMC7, frmManConsultaChequeCMC7);
  try
    if (frmManConsultaChequeCMC7.ShowModal = mrOk) then
    begin
      //Verificar cheque existe bordero
      if (UClassBorderoPagamento.VerificarExisteChequeBordero(DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_ID.AsInteger, DMChequeRecebido.fdqryPESQUISA_CMC7CHR_ID.AsInteger)) then
      begin
        MessageDlg('Cheque Recebido já existe no Borderô', mtWarning, [mbOk], 0);
        Exit;
      end;
      // Incluir Cheques Selecionados
      UClassBorderoPagamento.IncluirBorderoPagamentoChequeRecebidoCMC7;
      // Abrir Query dos ítens
      UClassBorderoPagamento.FecharQueryChequesRecebidosCMC7;
      UClassChequeRecebido.FecharQueryPesquisaCMC7;
      UClassBorderoPagamento.AbrirQueryChequesRecebidos(ParametroAbertura);
      // Atualizar os valores do bordero
      UClassBorderoPagamento.CalcularValorBordero(Acao);
      // Ajustar Controles Tela
      AjustarControlesTela('CONF.CABECALHO');
    end;
  finally
    FreeAndNil(frmManConsultaChequeCMC7);
  end;
  cxgrdChequesRecebidos.SetFocus;
end;

procedure TFrmManBorderoPagamento.btnSelChequeRecClick(Sender: TObject);
var
  pAberturaSelCheque: TParametro;
  vSqlPadraoCheque: string;
begin
  inherited;
  // Abre Formulário de Seleção de Pagamentos
  pAberturaSelCheque.pInteger01 := DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_ID.AsInteger;
  pAberturaSelCheque.pInteger02 := 0;
  pAberturaSelCheque.pCurrency01 := (DMBorderoPagamento.fdqryTB_BORDERO_PAGFC_TOTAL_DIFERENCA.AsCurrency * -1);
  vSqlPadraoCheque := DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDO.SQL.Text;
  FrmManChequeRecebidoSelecionar := TFrmManChequeRecebidoSelecionar.Create(Self, '', pAberturaSelCheque);
  FrmManChequeRecebidoSelecionar.Caption := 'Manutenção Borderô de Pagamentos - Selecionar Cheques Recebidos';
  try
    FrmManChequeRecebidoSelecionar.vTransacao := DMBorderoPagamento.fdtrnsBorderoPagamento; //informando transação para selecionar cheques
    if (FrmManChequeRecebidoSelecionar.ShowModal = mrOk) then
    begin
      // Incluir Cheques Selecionados
      UClassBorderoPagamento.IncluirBorderoPagamentoChequeRecebido;
      // Abrir Query dos ítens
      UClassBorderoPagamento.FecharQueryChequesRecebidos;
      UClassBorderoPagamento.AbrirQueryChequesRecebidos(ParametroAbertura);
      // Atualizar os valores do bordero
      UClassBorderoPagamento.CalcularValorBordero(Acao);
      // Ajustar Controles Tela
      AjustarControlesTela('CONF.CABECALHO');
    end;
  finally
    if (DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDO.Active) then
    begin
      // Limpar Seleção dos documentos
      UClassChequeRecebido.MarcarChequesRecebidos('N');
      // Fechar Query Selecionar Recebimentos
      UClassChequeRecebido.FecharQuerySelecionarCheque();
    end;
    FrmManChequeRecebidoSelecionar.Release;
    DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDO.SQL.Text := vSqlPadraoCheque;
  end;
  cxgrdChequesRecebidos.SetFocus;
end;

procedure TFrmManBorderoPagamento.btnSelecionarPagamentosClick(Sender: TObject);
var
  pAberturaSelRecebimentos: TParametro;
begin
  inherited;
  // Verifica se Fornecedor foi informado
//  if (not(DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_FORNECEDOR.AsInteger > 0)) then
//  begin
//    MessageDlg('Antes de Selecionar Pagamentos informe o Fornecedor!', mtInformation, [mbYes], 0);
//    dbedtBDP_FORNECEDOR.SetFocus;
//    Exit;
//  end;
  if (TGlobal.GetInstance.EmpcValidarCaixa = 'S') and not(DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_CAIXA.AsInteger > 0) then
  begin
    MessageDlg('Antes de Selecionar Pagamentos informe o Caixa!', mtInformation, [mbYes], 0);
    dbedtBDP_CAIXA.SetFocus;
    Exit;
  end;
  // Abre Formulário de Seleção de Pagamentos
  pAberturaSelRecebimentos.pInteger01 := DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_ID.AsInteger;
  pAberturaSelRecebimentos.pInteger02 := DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_FORNECEDOR.AsInteger;
  FrmManBorderoPagSelecionarPag := TFrmManBorderoPagSelecionarPag.Create(Self, '', pAberturaSelRecebimentos);
  try
    FrmManBorderoPagSelecionarPag.ShowModal;
    // Abrir Query dos ítens
    UClassBorderoPagamento.FecharQueryItens;
    UClassBorderoPagamento.AbrirQueryItens(ParametroAbertura);
    // Atualizar os valores do bordero
    UClassBorderoPagamento.CalcularValorBordero(Acao);
    // Ajustar Controles Tela
    AjustarControlesTela('CONF.CABECALHO');
  finally
    FrmManBorderoPagSelecionarPag.Release;
  end;
  cxgrdPagamentos.SetFocus;
end;

procedure TFrmManBorderoPagamento.btnVisualizarChequeEmiClick(Sender: TObject);
var
  vAberturaCheque: TParametro;
begin
  inherited;
  if not(DMBorderoPagamento.fdqryLISTA_CHEQUE_EMITIDOCHE_ID.AsInteger > 0) then
    Exit;
  vAberturaCheque.pInteger01 := DMBorderoPagamento.fdqryLISTA_CHEQUE_EMITIDOCHE_ID.AsInteger;
  try
    FrmManChequeEmitido := TFrmManChequeEmitido.Create(Self, 'V', vAberturaCheque);
    FrmManChequeEmitido.ShowModal;
  finally
    FrmManChequeEmitido.Release;
  end;
  cxgrdChequesEmitidos.SetFocus;
end;

procedure TFrmManBorderoPagamento.btnVisualizarContaMovClick(Sender: TObject);
begin
  inherited;
  vAcaoMov := 'V';
  AbrirFormularioMovimentacaoConta;
end;

procedure TFrmManBorderoPagamento.CarregarDadosCaixa;
var
  vCaixa: TCaixa;
begin
  if (dbedtBDP_CAIXA.Text = EmptyStr) then
  begin
    edtNomeCaixa.Clear;
    Exit;
  end;
  vCaixa := UClassCaixa.RetornaDadosCaixa(StrToInt(dbedtBDP_CAIXA.Text));
  try
    if (Acao = 'I') and (vCaixa.PCaxId = 0) then
    begin
      MessageDlg('Caixa não encontrada, verifique!', mtWarning, [mbOk], 0);
      dbedtBDP_CAIXA.Clear;
      dbedtBDP_CAIXA.SetFocus;
      Exit;
    end;
    edtNomeCaixa.Text := vCaixa.PCaxNome;
    dbedtBDP_CAIXA.Enabled := (vCaixa.PCaxTipo <> 'P');
  finally
    FreeAndNil(vCaixa);
  end;
end;

procedure TFrmManBorderoPagamento.CarregarDadosFornecedor;
var
  vFornecedor: TFornecedor;
begin
  if (dbedtBDP_FORNECEDOR.Text = EmptyStr) then
  begin
    edtFor_Nome_RazaoSocial.Clear;
    Exit;
  end;
  vFornecedor := UClassFornecedor.RetornarDadosFornecedor(DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_FORNECEDOR.AsInteger);
  try
    edtFor_Nome_RazaoSocial.Text := vFornecedor.ForRSocialNome;
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vFornecedor.ForId = 0) then
      begin
        DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_FORNECEDOR.Clear;
        dbedtBDP_FORNECEDOR.SetFocus;
        raise Exception.Create('Fornecedor informado não Existe.');
      end;
      if (vFornecedor.ForStatus = 'I') then
      begin
        DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_FORNECEDOR.Clear;
        edtFor_Nome_RazaoSocial.Clear;
        dbedtBDP_FORNECEDOR.SetFocus;
        raise Exception.Create('Fornecedor INATIVO não pode ser informado no Borderô de Pagamento.');
      end;
    end;
  finally
    FreeAndNil(vFornecedor);
  end;
end;

procedure TFrmManBorderoPagamento.dbedtBDP_CAIXAButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassCaixa.RetornarQueryPesquisa, 900, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Caixas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_CAIXA.AsInteger := DMCaixa.fdqryPESQUISA_CAIXACAX_ID.AsInteger;
      CarregarDadosCaixa;
      dbedtBDP_CAIXA.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassCaixa.FecharQueryPesquisa;
  end;
end;

procedure TFrmManBorderoPagamento.dbedtBDP_CAIXAExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCaixa;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBorderoPagamento.dbedtBDP_DT_EMISSAOExit(Sender: TObject);
begin
  inherited;
  try
    if (DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_DT_EMISSAO.AsDateTime > getDate) then
    begin
      pgcManutencao.ActivePage := tsDadosPrincipais;
      dbedtBDP_DT_EMISSAO.SetFocus;
      raise Exception.Create('Data de Pagamento não pode ser maior que a Data Atual - VERIFIQUE');
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoPagamento.fdqryTB_BORDERO_PAG), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBorderoPagamento.dbedtBDP_FORNECEDORButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassFornecedor.RetornaQueryPesquisa, 800, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Fornecedores';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_FORNECEDOR.AsInteger := DMFornecedor.fdqryPESQUISA_FORNECEDORFOR_ID.AsInteger;
        CarregarDadosFornecedor;
      end;
    finally
      FrmPesquisar.Release;
      UClassFornecedor.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoPagamento.fdqryTB_BORDERO_PAG), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBorderoPagamento.dbedtBDP_FORNECEDORExit(Sender: TObject);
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

procedure TFrmManBorderoPagamento.dbedtBDP_FORNECEDORKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtBDP_FORNECEDOR.text = EmptyStr) then
    dbedtBDP_FORNECEDORButtonClick(self);
end;

procedure TFrmManBorderoPagamento.dbedtBDP_VALOR_PAGO_CARTAOExit(
  Sender: TObject);
begin
  inherited;
  // Atualizar os valores do bordero
  UClassBorderoPagamento.CalcularValorBordero(Acao);
end;

procedure TFrmManBorderoPagamento.dbedtBDP_VALOR_PAGO_DINHEIROExit(
  Sender: TObject);
begin
  inherited;
  // Atualizar os valores do bordero
  UClassBorderoPagamento.CalcularValorBordero(Acao);
end;

procedure TFrmManBorderoPagamento.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (key = VK_F11) and (btnSalvar.Visible) and (btnSalvar.Enabled) then
    btnSalvar.Click
  else
  if (pgcItens.ActivePage = tsPagamentos) then
  begin
    if (Key = VK_F8) and (btnSelecionarPagamentos.Enabled) then
      btnSelecionarPagamentos.Click;
    if (Key = VK_F9) and (btnExcluirPagamento.Enabled) then
      btnExcluirPagamento.Click;
  end
  else
  if (pgcItens.ActivePage = tsChequeEmitido) then
  begin
    if (Key = VK_F2) and (btnIncluirChequeEmi.Enabled) then
      btnIncluirChequeEmi.Click;
    if (Key = VK_F3) and (btnAlterarChequeEmi.Enabled) then
      btnAlterarChequeEmi.Click;
    if (Key = VK_F4) and (btnVisualizarChequeEmi.Enabled) then
      btnVisualizarChequeEmi.Click;
    if (Key = VK_F10) and (btnExcluirChequeEmi.Enabled) then
      btnExcluirChequeEmi.Click;
    if (Key = VK_F5) and (btnGerarCheques.Enabled) then
      btnGerarCheques.Click;
  end
  else
  if (pgcItens.ActivePage = tsChequeRecebido) then
  begin
    if (Key = VK_F7) and (btnSelChequeCMC7.Enabled) then
      btnSelChequeCMC7.Click;
    if (Key = VK_F8) and (btnSelChequeRec.Enabled) then
      btnSelChequeRec.Click;
    if (Key = VK_F9) and (btnExcluirChequeRec.Enabled) then
      btnExcluirChequeRec.Click;
  end
  else
  if (pgcItens.ActivePage = tsTransfBancaria) then
  begin
    if (Key = VK_F2) and (btnIncluirContaMov.Enabled) then
      btnIncluirContaMov.Click;
    if (Key = VK_F3) and (btnAlterarContaMov.Enabled) then
      btnAlterarContaMov.Click;
    if (Key = VK_F4) and (btnVisualizarContaMov.Enabled) then
      btnVisualizarContaMov.Click;
    if (Key = VK_F10) and (btnExcluirContaMov.Enabled) then
      btnExcluirContaMov.Click;
  end;
end;

procedure TFrmManBorderoPagamento.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassBorderoPagamento.IniciarCadastro(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_ID.AsInteger;
    AjustarControlesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoPagamento.fdqryTB_BORDERO_PAG), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TFrmManBorderoPagamento.ValidarCampos(var mensagem: string): Boolean;
begin
  if (TGlobal.GetInstance.EmpcValidarCaixa = 'S') and not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CAIXA', dbedtBDP_CAIXA.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtBDP_CAIXA.SetFocus;
    Result := False;
    Exit;
  end;

//  if (DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_ITEM.RecordCount = 0) then
//  begin
//    mensagem := 'Não foi selecionado nenhum Pagamento a ser baixado - VERIFIQUE';
//    pgcItens.ActivePage := tsPagamentos;
//    btnSelecionarPagamentos.SetFocus;
//    Result := False;
//    Exit;
//  end;
  if (DMBorderoPagamento.fdqryTB_BORDERO_PAGFC_TOTAL_PAGO.AsFloat <= 0) then
  begin
    mensagem := 'Não foi informado nenhum Valor para baixar Pagamentos - VERIFIQUE';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
