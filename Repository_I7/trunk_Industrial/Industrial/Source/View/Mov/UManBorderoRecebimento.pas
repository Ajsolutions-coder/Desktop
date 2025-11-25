unit UManBorderoRecebimento;

interface

uses
  Winapi.Windows, System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls,
  cxEdit,
  Data.DB, cxGridLevel,
  cxGridDBTableView,
  cxGrid, Vcl.Mask, JvDBControls, cxDBEdit, cxTextEdit,
  Vcl.DBCtrls,
  JvDBCombobox, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, cxDBData, cxImageComboBox, Vcl.ImgList, cxGridCustomTableView,
  cxGridTableView, cxGridCustomView, cxCurrencyEdit, JvBaseEdits, JvExStdCtrls,
  JvCombobox, JvExMask, JvToolEdit, cxClasses, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, System.ImageList, dxSkinsCore, dxSkinBlack, dxSkinBlue,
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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  dxSkinscxPCPainter, UManBorderoRecebimentoTroco, cxMemo;

type
  TFrmManBorderoRecebimento = class(TFrmManPadrao)
    pnlTotais: TPanel;
    pnlCabecalho: TPanel;
    Label3: TLabel;
    Label1: TLabel;
    Label6: TLabel;
    dbedtBDR_ID: TcxDBTextEdit;
    dbedtBDR_DT_EMISSAO: TJvDBDateEdit;
    ilBorderoRecebimento: TImageList;
    grpReceber: TGroupBox;
    Label7: TLabel;
    Label8: TLabel;
    dbedtBDR_VALOR_RECEBIDO_DINHEIRO: TJvDBCalcEdit;
    dbedtBDR_VALOR_RECEBIDO_CARTAO: TJvDBCalcEdit;
    grpTotalizadores: TGroupBox;
    Label2: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    dbedtFC_VALOR_CREDITO: TcxDBCurrencyEdit;
    dbedtFC_VALOR_MORA_JUROS: TcxDBCurrencyEdit;
    dbedtFC_VALOR_CHEQUE: TcxDBCurrencyEdit;
    dbedtFC_TOTAL_RECEBER: TcxDBCurrencyEdit;
    dbedtFC_TOTAL_DIFERENCA: TcxDBCurrencyEdit;
    dbedtFC_TOTAL_RECEBIDO: TcxDBCurrencyEdit;
    pgcItens: TPageControl;
    tsRecebimentos: TTabSheet;
    pnlRecebimento: TPanel;
    cxgrdRecebimentos: TcxGrid;
    cxgrdRecebimentosDBTableView1: TcxGridDBTableView;
    cxgrdRecebimentosDBTableView1BRI_SEQUENCIAL: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1REC_STATUS: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1REC_TIPO: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1BRI_RECEBIMENTO: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1REC_DT_EMISSAO: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1REC_DT_VENCIMENTO: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1REC_DOCUMENTO: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1BRI_VALOR_ABERTO: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1BRI_VALOR_RECEBIDO: TcxGridDBColumn;
    cxgrdRecebimentosLevel1: TcxGridLevel;
    pnlControleRecebimentos: TPanel;
    Label13: TLabel;
    Label12: TLabel;
    Label14: TLabel;
    dbtxtFC_QTDE_CREDITO: TDBText;
    dbtxtFC_QTDE_JUROS: TDBText;
    dbtxtFC_QTDE_RECEBIMENTO: TDBText;
    btnExcluir: TBitBtn;
    btnSelecionar: TBitBtn;
    tsChequeRecebido: TTabSheet;
    pnlChequeRecebidos: TPanel;
    cxgrdCheques: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridDBTableView1CHR_STATUS: TcxGridDBColumn;
    cxGridDBTableView1CHR_SITUACAO: TcxGridDBColumn;
    cxGridDBTableView1CHR_ID: TcxGridDBColumn;
    cxGridDBTableView1CHR_BANCO: TcxGridDBColumn;
    cxGridDBTableView1CHR_NUMERO_AGENCIA: TcxGridDBColumn;
    cxGridDBTableView1CHR_NUMERO_CONTA: TcxGridDBColumn;
    cxGridDBTableView1CHR_NUMERO_CHEQUE: TcxGridDBColumn;
    cxGridDBTableView1CHR_DT_EMISSAO: TcxGridDBColumn;
    cxGridDBTableView1CHR_DT_VENCIMENTO: TcxGridDBColumn;
    cxGridDBTableView1CHR_VALOR_CHEQUE: TcxGridDBColumn;
    cxGridDBTableView1EMT_RSOCIAL_NOME: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    pnlControlesCheque: TPanel;
    Label15: TLabel;
    dbtxtFC_QTDE_CHEQUE: TDBText;
    btnIncluirCheque: TBitBtn;
    btnAlterarCheque: TBitBtn;
    btnExcluirCheque: TBitBtn;
    btnVisualizarCheque: TBitBtn;
    Label21: TLabel;
    dbcbbBDR_STATUS: TJvDBComboBox;
    dbedtBDR_CLIENTE: TJvDBComboEdit;
    Label18: TLabel;
    edtRazaoSocial: TcxTextEdit;
    tsTransfBancaria: TTabSheet;
    pnlTransfBancaria: TPanel;
    Panel4: TPanel;
    btnIncluirContaMov: TBitBtn;
    btnAlterarContaMov: TBitBtn;
    btnExcluirContaMov: TBitBtn;
    btnVisualizarContaMov: TBitBtn;
    cxgrdRecebimentosDBTableView1FC_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1BRI_VALOR_JUROS: TcxGridDBColumn;
    cxgrdMovBancaria: TcxGrid;
    cxgrdbtblvwCadastroDBTableView1: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView1CBCM_DEBITO_CREDITO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CBCM_DT_EMISSAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CBCM_DT_COMPENSADO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CBCM_DT_AGENDADO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CBCM_HISTORICO: TcxGridDBColumn;
    cxgrdMovBancariaLevel1: TcxGridLevel;
    cxgrdbclmnCadastroDBTableView1CBCM_VALOR: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CBCM_STATUS: TcxGridDBColumn;
    lbl1: TLabel;
    dbedtFC_VALOR_MOV_BANCARIA: TcxDBCurrencyEdit;
    lbl12: TLabel;
    lbl17: TLabel;
    dbedtBDR_CAIXA: TJvDBComboEdit;
    edtNomeCaixa: TcxTextEdit;
    tsMovimentoPlanoContas: TTabSheet;
    cxgrdRecebimentosDBTableView1BRI_VALOR_MULTA: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1VALOR_DOCUMENTO: TcxGridDBColumn;
    Panel1: TPanel;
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
    Label16: TLabel;
    dbedtFC_TOTAL_DESCONTO: TcxDBCurrencyEdit;
    cxgrdRecebimentosDBTableView1REC_VALOR_DESCONTO: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1REC_VALOR_ACRESCIMO: TcxGridDBColumn;
    btnSalvar: TBitBtn;
    cxgrdRecebimentosDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1REC_CLIENTE: TcxGridDBColumn;
    tsObservacao: TTabSheet;
    pnlObservacao: TPanel;
    dbedtBDR_OBSERVACAO: TcxDBMemo;
    btnJurosCombinados: TBitBtn;
    btnLibera: TSpeedButton;
    procedure FormShow(Sender: TObject);
    procedure btnSelecionarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnPesquisarClienteClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnIncluirChequeClick(Sender: TObject);
    procedure btnAlterarChequeClick(Sender: TObject);
    procedure btnExcluirChequeClick(Sender: TObject);
    procedure btnVisualizarChequeClick(Sender: TObject);
    procedure dbedtBDR_CLIENTEButtonClick(Sender: TObject);
    procedure dbedtBDR_CLIENTEExit(Sender: TObject);
    procedure dbedtBDR_CLIENTEKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnIncluirContaMovClick(Sender: TObject);
    procedure btnAlterarContaMovClick(Sender: TObject);
    procedure btnExcluirContaMovClick(Sender: TObject);
    procedure btnVisualizarContaMovClick(Sender: TObject);
    procedure dbedtBDR_VALOR_RECEBIDO_DINHEIROExit(Sender: TObject);
    procedure dbedtBDR_VALOR_RECEBIDO_CARTAOExit(Sender: TObject);
    procedure dbedtBDR_CAIXAExit(Sender: TObject);
    procedure dbedtBDR_CAIXAButtonClick(Sender: TObject);
    procedure dbedtBDR_CAIXAKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnSalvarClick(Sender: TObject);
    procedure btnJurosCombinadosClick(Sender: TObject);
    procedure btnLiberaClick(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure AjustarControlesTela(pSituacao: String);
    procedure CarregarDadosCliente;
    procedure CarregarDadosCaixa();
    procedure AbrirFormularioMovimentacaoConta;

  public
    { Public declarations }
  end;

var
  FrmManBorderoRecebimento: TFrmManBorderoRecebimento;
  vAcaoMov: string;

implementation

{$R *.dfm}

uses UDMBorderoRecebimento, UClassBorderoRecebimento, UClassGlobal,
  UManBorderoRecSelecionarRec, UntPesquisar, UDMCliente, UManChequeRecebido, UClassCliente,
  UManMovimentoContaBancaria, UClassCaixa, UDMCaixa, UDMContaBancaria, UMovBorderoRecebimento,
  UManBorderoRecebimentoJurosComb, UClassRecebimento, UManLiberacaoSenha;

procedure TFrmManBorderoRecebimento.AbrirFormularioMovimentacaoConta;
var
  vAberturaMov: TParametro;
begin
  if (DMBorderoRecebimento.fdqryLISTA_CONTA_BANCARIA_MOV.RecordCount = 0) and (vAcaoMov <> 'I') then
    Exit;
  try
    vAberturaMov.pInteger01 := DMBorderoRecebimento.fdqryLISTA_CONTA_BANCARIA_MOVCBCM_ID.AsInteger;
    vAberturaMov.pInteger03 := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CLIENTE.AsInteger;
    vAberturaMov.pInteger04 := 0;
    if (DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CONTA.AsInteger > 0) then
      vAberturaMov.pInteger05 := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CONTA.AsInteger
    else
      vAberturaMov.pInteger05 := 0;
    vAberturaMov.pString01  := 'BD.REC';
    vAberturaMov.pString02  := 'C';
    vAberturaMov.pString03  := 'CREDITO REF DO BD.REC:' + DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsString;
    vAberturaMov.pString04  := edtRazaoSocial.Text;
    vAberturaMov.pInteger02 := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsInteger;
    FrmManMovimentoContaBancaria := TFrmManMovimentoContaBancaria.Create(Self, vAcaoMov, vAberturaMov);
    FrmManMovimentoContaBancaria.ShowModal;
  finally
    FrmManMovimentoContaBancaria.Release;
  end;

  // Comita transação da conta bancaria garantir que movimentos vão aparecer
  if (DMContaBancaria.fdtrnsContaBancaria.Active) then
    DMContaBancaria.fdtrnsContaBancaria.Commit;
  if (vAcaoMov = 'I') then
    UClassBorderoRecebimento.AbrirQueryMovBancaria(ParametroAbertura)
  else
    DMBorderoRecebimento.fdqryLISTA_CONTA_BANCARIA_MOV.Refresh;
  // Calcular Bordero
  UClassBorderoRecebimento.CalcularValorBordero(Acao);
  // Ajustar Controles Tela
  AjustarControlesTela('CONF.CABECALHO');
  cxgrdMovBancaria.SetFocus;
end;

procedure TFrmManBorderoRecebimento.AjustarControlesTela(pSituacao: String);
begin
  pnlDados.Enabled := True;

  // Habilitar Cabeçalho
  pnlCabecalho.Enabled := (Acao = 'I') or (Acao = 'A');
  // Habilitar Botoes Seleção Recebimentos
  btnSelecionar.Enabled := (Acao = 'I') or (Acao = 'A');
  btnExcluir.Enabled := (Acao = 'I') or (Acao = 'A');
  btnJurosCombinados.Enabled := (Acao = 'I') or (Acao = 'A');
  // Habilitar Botoes Manutenção Cheque
  btnIncluirCheque.Enabled    := (Acao = 'I') or (Acao = 'A');
  btnAlterarCheque.Enabled    := (Acao = 'I') or (Acao = 'A');
  btnExcluirCheque.Enabled    := (Acao = 'I') or (Acao = 'A');

  // Habilitar Botoes Manutenção Mov Bancaria
  btnIncluirContaMov.Enabled    := (Acao = 'I') or (Acao = 'A');
  btnAlterarContaMov.Enabled    := (Acao = 'I') or (Acao = 'A');
  btnExcluirContaMov.Enabled    := (Acao = 'I') or (Acao = 'A');

  // Habilitar Group Receber Em
  grpReceber.Enabled := (Acao = 'I') or (Acao = 'A');

  CarregarDadosCliente;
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
    pgcItens.ActivePage := tsRecebimentos;
    if ((Acao = 'I') or (Acao = 'A')) then dbedtBDR_CLIENTE.SetFocus;
  end;

  if (pSituacao = 'CONF.CABECALHO') then
  begin
//    pnlCabecalho.Enabled := ((DMBorderoRecebimento.fdqryLISTA_CHEQUE_RECEBIDO.RecordCount = 0)
//                             and (DMBorderoRecebimento.fdqryLISTA_CONTA_BANCARIA_MOV.RecordCount = 0));
//
//    btnIncluirCheque.Enabled := not(pnlCabecalho.Enabled);
//    btnExcluirCheque.Enabled := not(pnlCabecalho.Enabled);
//    btnAlterarCheque.Enabled := not(pnlCabecalho.Enabled);
//
//    btnIncluirContaMov.Enabled := not(pnlCabecalho.Enabled);
//    btnExcluirContaMov.Enabled := not(pnlCabecalho.Enabled);
//    btnAlterarContaMov.Enabled := not(pnlCabecalho.Enabled);
  end;
end;

procedure TFrmManBorderoRecebimento.btnAlterarChequeClick(Sender: TObject);
var
  vAberturaCheque: TParametro;
begin
  inherited;
  if not(DMBorderoRecebimento.fdqryLISTA_CHEQUE_RECEBIDOCHR_ID.AsInteger > 0) then
    Exit;
  vAberturaCheque.pInteger01 := DMBorderoRecebimento.fdqryLISTA_CHEQUE_RECEBIDOCHR_ID.AsInteger;
  vAberturaCheque.pInteger02 := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CLIENTE.AsInteger;
  vAberturaCheque.pString01  := 'BD.REC';
  vAberturaCheque.pInteger03 := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsInteger;
  try
    FrmManChequeRecebido := TFrmManChequeRecebido.Create(Self, 'A', vAberturaCheque);
    FrmManChequeRecebido.ShowModal;
  finally
    FrmManChequeRecebido.Release;
  end;
  DMBorderoRecebimento.fdqryLISTA_CHEQUE_RECEBIDO.Refresh;
  // Calcular Bordero
  UClassBorderoRecebimento.CalcularValorBordero(Acao);

  cxgrdCheques.SetFocus;
end;

procedure TFrmManBorderoRecebimento.btnAlterarContaMovClick(Sender: TObject);
begin
  inherited;
  vAcaoMov := 'A';
  AbrirFormularioMovimentacaoConta;
end;

procedure TFrmManBorderoRecebimento.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') and (MessageDlg('Deseja cancelar Inclusão do Borderô de Recebimento?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassBorderoRecebimento.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoRecebimento.fdqryTB_BORDERO_REC), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBorderoRecebimento.btnConfirmarClick(Sender: TObject);
var
  vIdBordero, vIdCliente : Integer;
  vValorDiferenca: Currency;
begin
  vIdBordero := 0;
  vIdCliente := 0;
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem))) then
      raise Exception.Create(mensagem);
    if ((Acao = 'C')and not(MessageDlg('Deseja cancelar o Borderô de Recebimento?', mtConfirmation, mbYesNo, 0) = mrYes)) then
        Exit;
    if (((Acao = 'I') or (Acao = 'A')) and not(MessageDlg('Tem certeza que deseja finalizar o Borderô de Recebimento?', mtConfirmation, mbYesNo, 0) = mrYes)) then
        Exit;

    if (((Acao = 'I') or (Acao = 'A')) and (MessageDlg('Deseja imprimir o Borderô de Recebimento?', mtConfirmation, mbYesNo, 0) = mrYes)) then
      vIdBordero := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsInteger;

    // Perguntar ao usuário se vai gerar crédito ou não
    if True then
    begin
      vValorDiferenca := DMBorderoRecebimento.fdqryTB_BORDERO_RECFC_TOTAL_DIFERENCA.AsCurrency;
      if ((Acao = 'I') or (Acao = 'A')) and (vValorDiferenca > 0) then
      begin
        Application.CreateForm(TFrmManBorderoRecTroco, FrmManBorderoRecTroco);
        try
          if not(FrmManBorderoRecTroco.ShowModal = mrOk) then
            Exit;
        finally
          FreeAndNil(FrmManBorderoRecTroco);
        end;
      end;
    end
    else
    begin
      if ((Acao = 'I') or (Acao = 'A')) and (DMBorderoRecebimento.fdqryTB_BORDERO_RECFC_TOTAL_DIFERENCA.AsCurrency > 0) then
      begin
        if (MessageDlg('O Borderô de Recebimento possui diferença de ' + FormatCurr(',0.00', DMBorderoRecebimento.fdqryTB_BORDERO_RECFC_TOTAL_DIFERENCA.AsCurrency) + ' reais.' + sLineBreak +
                       'Deseja gerar um Crédito para o cliente?',mtConfirmation, mbYesNo, 0) = mrYes) then
          DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_GERA_CREDITO.AsString := 'S'
        else
          DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_GERA_CREDITO.AsString := 'N';
      end;
      vValorDiferenca := DMBorderoRecebimento.fdqryTB_BORDERO_RECFC_TOTAL_DIFERENCA.AsCurrency;
    end;

    UClassBorderoRecebimento.FinalizarCadastro('CON', Acao);

    if (vIdBordero > 0) then
    begin
      try
        //Abrir Query Filtrando
        UClassBorderoRecebimento.AbrirQueryRelBorderoRecebimento(vIdBordero);
        //Gerar Relatório
        FrmMovBorderoRecebimento.GerarRelatorio;
      finally
        UClassBorderoRecebimento.FecharQueryRelBorderoRecebimento;
      end;
    end;

    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoRecebimento.fdqryTB_BORDERO_REC), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBorderoRecebimento.btnExcluirChequeClick(Sender: TObject);
var
  vAberturaCheque: TParametro;
begin
  inherited;
  if not(DMBorderoRecebimento.fdqryLISTA_CHEQUE_RECEBIDOCHR_ID.AsInteger > 0) then
    Exit;
  vAberturaCheque.pInteger01 := DMBorderoRecebimento.fdqryLISTA_CHEQUE_RECEBIDOCHR_ID.AsInteger;
  try
    FrmManChequeRecebido := TFrmManChequeRecebido.Create(Self, 'E', vAberturaCheque);
    FrmManChequeRecebido.ShowModal;
  finally
    FrmManChequeRecebido.Release;
  end;
  DMBorderoRecebimento.fdqryLISTA_CHEQUE_RECEBIDO.Refresh;
  // Calcular Bordero
  UClassBorderoRecebimento.CalcularValorBordero(Acao);

  cxgrdCheques.SetFocus;
end;

procedure TFrmManBorderoRecebimento.btnExcluirClick(Sender: TObject);
begin
  inherited;
  if not(DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEM.RecordCount > 0) then
    Exit;

  //Excluir Créditos Gerados
  UClassBorderoRecebimento.ExcluirRecebimentosBorderoGerados(DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEMBRI_RECEBIMENTO.AsInteger);

  DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEM.Delete;
  DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEM.Refresh;

  UClassBorderoRecebimento.CalcularValorBordero(Acao);
  // Se excluir todos recebimentos a Conta de Contrapartida é limpa
  if (DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEM.RecordCount = 0) then
  begin
    DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CONTA.Clear;
    // Grava e volta pra edicao;
    DMBorderoRecebimento.fdqryTB_BORDERO_REC.Post;
    DMBorderoRecebimento.fdqryTB_BORDERO_REC.Edit;
  end;
  if (DMBorderoRecebimento.fdtrnsBorderoRecebimento.Active) then
    DMBorderoRecebimento.fdtrnsBorderoRecebimento.CommitRetaining;
end;

procedure TFrmManBorderoRecebimento.btnExcluirContaMovClick(Sender: TObject);
begin
  inherited;
  vAcaoMov := 'E';
  AbrirFormularioMovimentacaoConta;
end;

procedure TFrmManBorderoRecebimento.btnIncluirChequeClick(Sender: TObject);
var
  vAberturaBanco: TParametro;
begin
  inherited;
//  if not(DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CLIENTE.AsInteger > 0) then
//  begin
//    MessageDlg('Antes de Incluir Cheques informe o Cliente!', mtInformation, [mbYes], 0);
//    dbedtBDR_CLIENTE.SetFocus;
//    Exit;
//  end;
  if (TGlobal.GetInstance.EmpcValidarCaixa = 'S') and not(DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CAIXA.AsInteger > 0) then
  begin
    MessageDlg('Antes de Incluir Cheques informe o Caixa!', mtInformation, [mbYes], 0);
    dbedtBDR_CAIXA.SetFocus;
    Exit;
  end;
  vAberturaBanco.pInteger01 := 0;
  vAberturaBanco.pInteger02 := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CLIENTE.AsInteger;
  vAberturaBanco.pString01  := 'BD.REC';
  vAberturaBanco.pInteger03 := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsInteger;
  vAberturaBanco.pInteger04 := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CAIXA.AsInteger;
  if (DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CONTA.AsInteger > 0) then
    vAberturaBanco.pInteger05 := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CONTA.AsInteger
  else
    vAberturaBanco.pInteger05 := 0;
  try
    FrmManChequeRecebido := TFrmManChequeRecebido.Create(Self, 'I', vAberturaBanco);
    FrmManChequeRecebido.ShowModal;
  finally
    FrmManChequeRecebido.Release;
  end;
  // Abrir LISTA CHEQUES RECEBIDOS
  UClassBorderoRecebimento.FecharQueryChequesRecebidos;
  UClassBorderoRecebimento.AbrirQueryChequesRecebidos(ParametroAbertura);
  // Calcular Bordero
  UClassBorderoRecebimento.CalcularValorBordero(Acao);
  // Ajustar Controles Tela
  AjustarControlesTela('CONF.CABECALHO');
  DMBorderoRecebimento.fdqryLISTA_CHEQUE_RECEBIDO.Last;
  cxgrdCheques.SetFocus;
end;

procedure TFrmManBorderoRecebimento.btnIncluirContaMovClick(Sender: TObject);
begin
  inherited;
  vAcaoMov := 'I';
  AbrirFormularioMovimentacaoConta;
end;

procedure TFrmManBorderoRecebimento.btnJurosCombinadosClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TFrmManBorderoRecebimentoJurosComb, FrmManBorderoRecebimentoJurosComb);
  try
    if (FrmManBorderoRecebimentoJurosComb.ShowModal = mrOk) then
    begin
       UClassBorderoRecebimento.LancarJurosCombinado(FrmManBorderoRecebimentoJurosComb.ParametroAbertura.pCurrency01,
                                                     FrmManBorderoRecebimentoJurosComb.ParametroAbertura.pString01);

       UClassBorderoRecebimento.AbrirQueryItens(ParametroAbertura);
       // Atualizar os valores do bordero
       UClassBorderoRecebimento.CalcularValorBordero(Acao);

       MessageDlg('Juros combinado lançado com sucesso!', mtInformation, [mbYes], 0);
    end;
  finally
    FreeAndNil(FrmManBorderoRecebimentoJurosComb);
  end;
end;

procedure TFrmManBorderoRecebimento.btnLiberaClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TFrmManLiberacaoSenha, FrmManLiberacaoSenha);
  try
    if not(FrmManLiberacaoSenha.ShowModal = mrOk) then
      exit;
    dbedtBDR_DT_EMISSAO.Enabled := True;
    dbedtBDR_DT_EMISSAO.SetFocus;
  finally
    FreeAndNil(FrmManLiberacaoSenha);
  end;
end;

procedure TFrmManBorderoRecebimento.btnPesquisarClienteClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMCliente.fdqryPESQUISA_CLIENTE, 800, 600);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Clientes';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CLIENTE.AsInteger := DMCliente.fdqryPESQUISA_CLIENTECLI_ID.AsInteger;
      dbedtBDR_CLIENTE.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TFrmManBorderoRecebimento.btnSalvarClick(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Deseja salvar o Borderô de Recebimento?', mtConfirmation, mbYesNo, 0) <> mrYes) then
        Exit;
    UClassBorderoRecebimento.FinalizarCadastro('SALVAR', Acao);
    podeFechar := True;
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoRecebimento.fdqryTB_BORDERO_REC), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBorderoRecebimento.btnSelecionarClick(Sender: TObject);
var
  pAberturaSelRecebimentos: TParametro;
begin
  inherited;
  // Verifica se Cliente foi informado
//  if (not(DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CLIENTE.AsInteger > 0)) then
//  begin
//    MessageDlg('Antes de Selecionar Recebimentos informe o Cliente!', mtInformation, [mbYes], 0);
//    dbedtBDR_CLIENTE.SetFocus;
//    Exit;
//  end;

  if (TGlobal.GetInstance.EmpcValidarCaixa = 'S') and not(DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CAIXA.AsInteger > 0) then
  begin
    MessageDlg('Antes de Selecionar Recebimentos informe o Caixa!', mtInformation, [mbYes], 0);
    dbedtBDR_CAIXA.SetFocus;
    Exit;
  end;

  // Abre Formulário de Seleção de Recebimentos
  pAberturaSelRecebimentos.pInteger01 := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsInteger;
  pAberturaSelRecebimentos.pInteger02 := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CLIENTE.AsInteger;
  FrmManBorderoRecSelecionarRec := TFrmManBorderoRecSelecionarRec.Create(Self, '', pAberturaSelRecebimentos);
  try
    FrmManBorderoRecSelecionarRec.ShowModal;
    // Abrir Query dos ítens
    UClassBorderoRecebimento.AbrirQueryItens(ParametroAbertura);
    // Atualizar os valores do bordero
    UClassBorderoRecebimento.CalcularValorBordero(Acao);
    // Ajustar Controles Tela
    AjustarControlesTela('CONF.CABECALHO');
  finally
    FrmManBorderoRecSelecionarRec.Release;
  end;
  cxgrdRecebimentos.SetFocus;
end;

procedure TFrmManBorderoRecebimento.btnVisualizarChequeClick(Sender: TObject);
var
  vAberturaCheque: TParametro;
begin
  inherited;
  if not(DMBorderoRecebimento.fdqryLISTA_CHEQUE_RECEBIDOCHR_ID.AsInteger > 0) then
    Exit;
  vAberturaCheque.pInteger01 := DMBorderoRecebimento.fdqryLISTA_CHEQUE_RECEBIDOCHR_ID.AsInteger;
  try
    FrmManChequeRecebido := TFrmManChequeRecebido.Create(Self, 'V', vAberturaCheque);
    FrmManChequeRecebido.ShowModal;
  finally
    FrmManChequeRecebido.Release;
  end;
  DMBorderoRecebimento.fdqryLISTA_CHEQUE_RECEBIDO.Refresh;
  cxgrdCheques.SetFocus;
end;

procedure TFrmManBorderoRecebimento.btnVisualizarContaMovClick(Sender: TObject);
begin
  inherited;
  vAcaoMov := 'V';
  AbrirFormularioMovimentacaoConta;
end;

procedure TFrmManBorderoRecebimento.CarregarDadosCaixa;
var
  vCaixa: TCaixa;
begin
  if (dbedtBDR_CAIXA.Text = EmptyStr) then
  begin
    edtNomeCaixa.Clear;
    Exit;
  end;
  vCaixa := UClassCaixa.RetornaDadosCaixa(StrToInt(dbedtBDR_CAIXA.Text));
  try
    if (Acao = 'I') and (vCaixa.PCaxId = 0) then
    begin
      MessageDlg('Caixa não encontrada, verifique!', mtWarning, [mbOk], 0);
      dbedtBDR_CAIXA.Clear;
      dbedtBDR_CAIXA.SetFocus;
      Exit;
    end;
    edtNomeCaixa.Text := vCaixa.PCaxNome;
    dbedtBDR_CAIXA.Enabled := (vCaixa.PCaxTipo <> 'P');
  finally
    FreeAndNil(vCaixa);
  end;
end;

procedure TFrmManBorderoRecebimento.CarregarDadosCliente;
var
  vCliente: TCliente;
begin
  if (dbedtBDR_CLIENTE.Text = EmptyStr) then
  begin
    edtRazaoSocial.Clear;
    Exit;
  end;
  vCliente := UClassCliente.RetornarDadosCliente(DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CLIENTE.AsInteger);
  try
    edtRazaoSocial.Text := vCliente.CliRSocialNome;
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vCliente.CliId = 0) then
      begin
        DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CLIENTE.Clear;
        dbedtBDR_CLIENTE.SetFocus;
        raise Exception.Create('Cliente informado não Existe');
      end;
      if (vCliente.CliStatus = 'I') then
      begin
        DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CLIENTE.Clear;
        edtRazaoSocial.Clear;
        raise Exception.Create('Cliente INATIVO não pode ser informado no Borderô.');
      end;
      if (DMBorderoRecebimento.fdqryTB_BORDERO_REC.State in [dsInsert, dsEdit]) then
        DMBorderoRecebimento.fdqryTB_BORDERO_REC.Post;
      if (DMBorderoRecebimento.fdtrnsBorderoRecebimento.Active) then
        DMBorderoRecebimento.fdtrnsBorderoRecebimento.CommitRetaining;
      DMBorderoRecebimento.fdqryTB_BORDERO_REC.Edit;
    end;
  finally
    FreeAndNil(vCliente);
  end;
end;

procedure TFrmManBorderoRecebimento.dbedtBDR_CAIXAButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassCaixa.RetornarQueryPesquisa, 900, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Caixas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CAIXA.AsInteger := DMCaixa.fdqryPESQUISA_CAIXACAX_ID.AsInteger;
      CarregarDadosCaixa;
      dbedtBDR_CAIXA.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassCaixa.FecharQueryPesquisa;
  end;
end;

procedure TFrmManBorderoRecebimento.dbedtBDR_CAIXAExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCaixa;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoRecebimento.fdqryTB_BORDERO_REC), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBorderoRecebimento.dbedtBDR_CAIXAKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtBDR_CAIXA.Text = EmptyStr) then
    dbedtBDR_CAIXAButtonClick(sender);
end;

procedure TFrmManBorderoRecebimento.dbedtBDR_CLIENTEButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClasscliente.RetornaQueryPesquisa, 800, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Clientes';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CLIENTE.AsInteger := DMCliente.fdqryPESQUISA_CLIENTECLI_ID.AsInteger;
        CarregarDadosCliente;
      end;
    finally
      FrmPesquisar.Release;
      UClassCliente.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoRecebimento.fdqryTB_BORDERO_REC), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBorderoRecebimento.dbedtBDR_CLIENTEExit(Sender: TObject);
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

procedure TFrmManBorderoRecebimento.dbedtBDR_CLIENTEKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtBDR_CLIENTE.text = EmptyStr) then
    dbedtBDR_CLIENTEButtonClick(self);
end;

procedure TFrmManBorderoRecebimento.dbedtBDR_VALOR_RECEBIDO_CARTAOExit(
  Sender: TObject);
begin
  inherited;
  // Calcular Bordero
  UClassBorderoRecebimento.CalcularValorBordero(Acao);
end;

procedure TFrmManBorderoRecebimento.dbedtBDR_VALOR_RECEBIDO_DINHEIROExit(
  Sender: TObject);
begin
  inherited;
  // Calcular Bordero
  UClassBorderoRecebimento.CalcularValorBordero(Acao);
end;

procedure TFrmManBorderoRecebimento.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 inherited;
  if (key = VK_F11) and (btnSalvar.Visible) and (btnSalvar.Enabled) then
    btnSalvar.Click
  else
  if (pgcItens.ActivePage = tsRecebimentos) then
  begin
    if (Key = VK_F8) and (btnSelecionar.Enabled) then
      btnSelecionar.Click;
    if (Key = VK_F9) and (btnExcluir.Enabled) then
      btnExcluir.Click;
  end
  else
  if (pgcItens.ActivePage = tsChequeRecebido) then
  begin
    if (Key = VK_F2) and (btnIncluirCheque.Enabled) then
      btnIncluirCheque.Click;
    if (Key = VK_F3) and (btnAlterarCheque.Enabled) then
      btnAlterarCheque.Click;
    if (Key = VK_F4) and (btnVisualizarCheque.Enabled) then
      btnVisualizarCheque.Click;
    if (Key = VK_F10) and (btnExcluirCheque.Enabled) then
      btnExcluirCheque.Click;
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

procedure TFrmManBorderoRecebimento.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassBorderoRecebimento.IniciarCadastro(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsInteger;
    AjustarControlesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoRecebimento.fdqryTB_BORDERO_REC), mtWarning, [mbOK], 0);
    end;
  end;
end;

function TFrmManBorderoRecebimento.ValidarCampos(var mensagem: string): Boolean;
begin
//  if (DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEM.RecordCount = 0) then
//  begin
//    mensagem := 'Não foi selecionado nenhum Recebimento a ser baixado - VERIFIQUE';
//    pgcManutencao.ActivePage := tsDadosPrincipais;
//    btnSelecionar.SetFocus;
//    Result := False;
//    Exit;
//  end;
  if (DMBorderoRecebimento.fdqryTB_BORDERO_RECFC_TOTAL_RECEBIDO.AsFloat <= 0) then
  begin
    mensagem := 'Não foi informado nenhum Valor para baixar Recebimentos - VERIFIQUE';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    Result := False;
    Exit;
  end;
  if (TGlobal.GetInstance.EmpcValidarCaixa = 'S') and not(DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CAIXA.AsInteger > 0) then
  begin
    MessageDlg('Antes de Selecionar Recebimentos informe o Caixa!', mtInformation, [mbYes], 0);
    dbedtBDR_CAIXA.SetFocus;
    Result := False;
    Exit;
  end;

  Result := True;
end;

end.
