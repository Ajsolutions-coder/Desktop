unit UManBorderoDeposito;

interface

uses
  Winapi.Windows, System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls,
  cxEdit, cxDBEdit,
  Vcl.Mask, JvDBControls, cxTextEdit,


  Data.DB, cxGridLevel,
  cxGridDBTableView,
  cxGrid, JvDBCombobox, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, cxDBData, cxImageComboBox, Vcl.ImgList,
  cxGridCustomTableView, cxGridTableView, cxGridCustomView, cxCurrencyEdit,
  JvExStdCtrls, JvCombobox, JvExMask, JvToolEdit, cxClasses, Vcl.AppEvnts,
  ACBrBase, ACBrEnterTab, JvBaseEdits, System.ImageList, dxSkinsCore,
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
  dxSkinXmas2008Blue, dxSkinscxPCPainter;

type
  TFrmManBorderoDeposito = class(TFrmManPadrao)
    pnlCabecalho: TPanel;
    ilChequeRecebido: TImageList;
    grpCabecalho: TGroupBox;
    lbl2: TLabel;
    lbl4: TLabel;
    lbl5: TLabel;
    lbl6: TLabel;
    lbl7: TLabel;
    lbl8: TLabel;
    lbl9: TLabel;
    dbedtBDD_ID: TcxDBTextEdit;
    dbedtBDD_DT_EMISSAO: TJvDBDateEdit;
    dbedtBDD_BANCO: TcxDBTextEdit;
    edtNomeBanco: TcxTextEdit;
    dbedtBDD_BANCO_AGENCIA: TcxDBTextEdit;
    dbedtBDD_CONTA: TJvDBComboEdit;
    dbcbbBDD_STATUS: TJvDBComboBox;
    grpCheque: TGroupBox;
    cxgrdChequesRecebidos: TcxGrid;
    cxgrdbtblvwChequesRecebidosDBTableView1: TcxGridDBTableView;
    cxgrdbtblvwChequesRecebidosDBTableView1CHR_STATUS: TcxGridDBColumn;
    cxgrdbtblvwChequesRecebidosDBTableView1CHR_SITUACAO: TcxGridDBColumn;
    cxgrdbtblvwChequesRecebidosDBTableView1CHR_ID: TcxGridDBColumn;
    cxgrdbtblvwChequesRecebidosDBTableView1CHR_NUMERO_CHEQUE: TcxGridDBColumn;
    cxgrdbtblvwChequesRecebidosDBTableView1CHR_NUMERO_CONTA: TcxGridDBColumn;
    cxgrdbtblvwChequesRecebidosDBTableView1CHR_NUMERO_AGENCIA: TcxGridDBColumn;
    cxgrdbtblvwChequesRecebidosDBTableView1CHR_DT_EMISSAO: TcxGridDBColumn;
    cxgrdbtblvwChequesRecebidosDBTableView1CHR_DT_VENCIMENTO: TcxGridDBColumn;
    cxgrdbtblvwChequesRecebidosDBTableView1CHR_VALOR_CHEQUE: TcxGridDBColumn;
    cxgrdbtblvwChequesRecebidosDBTableView1CHR_BANCO: TcxGridDBColumn;
    cxgrdbtblvwChequesRecebidosDBTableView1BCO_NOME_BANCO: TcxGridDBColumn;
    cxgrdChequesRecebidosLevel1: TcxGridLevel;
    pnlTotais: TPanel;
    Label9: TLabel;
    Label10: TLabel;
    btnExcluirChequeRec: TBitBtn;
    btnSelChequeRec: TBitBtn;
    dbedtFC_QTDE_CHEQUE: TcxDBCurrencyEdit;
    dbedtFC_TOTAL_CHEQUE: TcxDBCurrencyEdit;
    btnSelChequeCMC7: TBitBtn;
    pnlRodape: TPanel;
    grpDinheiro: TGroupBox;
    lbl12: TLabel;
    lbl17: TLabel;
    lbl10: TLabel;
    dbedtBDD_CAIXA: TJvDBComboEdit;
    edtNomeCaixa: TcxTextEdit;
    dbedtBDD_VALOR_DINHEIRO: TJvDBCalcEdit;
    grpDesconto: TGroupBox;
    lbl3: TLabel;
    lbl1: TLabel;
    dbedtBDD_DESCONTO: TJvDBCalcEdit;
    dbedtBDD_VALOR_DESCONTO: TJvDBCalcEdit;
    grpTotais: TGroupBox;
    dbedtBDD_VALOR_DEPOSITO: TcxDBCurrencyEdit;
    lbl11: TLabel;
    dbedtBDD_VALOR_TOTAL: TcxDBCurrencyEdit;
    lbl13: TLabel;
    btnDepositar: TBitBtn;
    GroupBox1: TGroupBox;
    Label8: TLabel;
    Label3: TLabel;
    dbedtBDD_TAXA_MENSAL: TJvDBCalcEdit;
    dbedtBDC_DT_COMPENSADO: TJvDBDateEdit;
    cxgrdbtblvwChequesRecebidosDBTableView1DIAS_VENCIMENTO: TcxGridDBColumn;
    cxgrdbtblvwChequesRecebidosDBTableView1VALOR_DESCONTADO: TcxGridDBColumn;
    procedure btnCancelarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnExcluirChequeRecClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnSelChequeRecClick(Sender: TObject);
    procedure dbedtBDD_CONTAChange(Sender: TObject);
    procedure dbedtBDD_CONTAExit(Sender: TObject);
    procedure dbedtBDD_CONTAButtonClick(Sender: TObject);
    procedure dbedtBDD_CONTAKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnSelChequeCMC7Click(Sender: TObject);
    procedure dbedtBDD_VALOR_DINHEIROExit(Sender: TObject);
    procedure dbedtBDD_VALOR_DESCONTOExit(Sender: TObject);
    procedure dbedtBDD_DESCONTOExit(Sender: TObject);
    procedure dbedtBDD_CAIXAExit(Sender: TObject);
    procedure dbedtBDD_CAIXAButtonClick(Sender: TObject);
    procedure dbedtBDD_CAIXAKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnDepositarClick(Sender: TObject);
    procedure dbedtBDD_TAXA_MENSALExit(Sender: TObject);
    procedure dbedtBDC_DT_COMPENSADOExit(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure AjustarControlesTela(pSituacao: String);
    procedure CarregarDadosContaBancaria();
    procedure CarregarDadosCaixa();
  public
    { Public declarations }
  end;

var
  FrmManBorderoDeposito: TFrmManBorderoDeposito;

implementation

{$R *.dfm}

uses UDMBorderoDeposito, UClassBorderoDeposito, UClassGlobal, UDMChequeRecebido,
  UManChequeRecebidoSelecionar, UClassChequeRecebido, UClassContaBancaria,
  UntPesquisar, UManConsultaChequeCMC7, UClassCaixa, UDMCaixa;

procedure TFrmManBorderoDeposito.AjustarControlesTela(pSituacao: String);
begin
  pnlDados.Enabled := True;

  // Habilitar Cabeçalho
  grpCabecalho.Enabled        := (Acao = 'I') or (Acao = 'A');
  grpDinheiro.Enabled         := (Acao = 'I') or (Acao = 'A');
  // Habilitar Botoes Seleção Cheque Recebidos
  btnSelChequeCMC7.Enabled    := (Acao = 'I') or (Acao = 'A');
  btnSelChequeRec.Enabled     := (Acao = 'I') or (Acao = 'A');
  btnExcluirChequeRec.Enabled := (Acao = 'I') or (Acao = 'A');
  btnDepositar.Visible        := (Acao = 'I') or (Acao = 'A');
  btnDepositar.Enabled        := (Acao = 'I') or (Acao = 'A');

  if (pSituacao = 'SHOW') then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    CarregarDadosContaBancaria;
    if (Acao = 'I') then dbedtBDD_CONTA.SetFocus;
    if (Acao = 'A') then cxgrdChequesRecebidos.SetFocus;
    if (Acao = 'D') then dbedtBDD_DESCONTO.SetFocus;
  end;

  if (pSituacao = 'CONF.CABECALHO') then
  begin
    grpCabecalho.Enabled := (DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOFC_TOTAL_DEPOSITO.AsCurrency > 0);
    dbedtBDD_DESCONTO.Enabled := not(DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOFC_VALOR_DESCONTO.AsCurrency > 0);
    dbedtBDD_VALOR_DESCONTO.Enabled := not(DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOFC_VALOR_DESCONTO.AsCurrency > 0);
  end;
end;

procedure TFrmManBorderoDeposito.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') and (MessageDlg('Deseja cancelar Inclusão do Borderô de Depósito?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    if ((Acao = 'A') and (MessageDlg('Deseja cancelar Alteração do Borderô de Depósito?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassBorderoDeposito.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBorderoDeposito.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'C')and (MessageDlg('Deseja cancelar o Borderô de Depósito?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    if (((Acao = 'I') or (Acao = 'A')) and (MessageDlg('Tem certeza que deseja gravar o Borderô de Depósito?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassBorderoDeposito.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBorderoDeposito.btnDepositarClick(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Tem certeza que deseja depositar o Borderô?', mtConfirmation, mbYesNo, 0) = mrNo) then
      Exit;
    DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_STATUS.AsString := 'A';
    if (DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITO.State in [dsEdit, dsInsert]) then
      DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITO.Post;
    DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITO.Edit;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBorderoDeposito.btnExcluirChequeRecClick(Sender: TObject);
begin
  inherited;
  if not(DMBorderoDeposito.fdqryLISTA_BORDERO_DEPOSITO_ITEM.RecordCount > 0) then
    Exit;
  DMBorderoDeposito.fdqryLISTA_BORDERO_DEPOSITO_ITEM.Delete;
  UClassBorderoDeposito.CalcularValorBordero(Acao);
  // Ajustar Controles Tela
  AjustarControlesTela('CONF.CABECALHO');
end;

procedure TFrmManBorderoDeposito.btnSelChequeCMC7Click(Sender: TObject);
begin
  inherited;
  // Verifica se Fornecedor foi informado
  if (DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_CONTA.AsString = EmptyStr) then
  begin
    MessageDlg('Antes de Selecionar Cheques Recebidos informe a Conta Bancária!', mtInformation, [mbYes], 0);
    dbedtBDD_CONTA.SetFocus;
    Exit;
  end;

  // Abre Formulário de Seleção de cheques
  Application.CreateForm(TfrmManConsultaChequeCMC7, frmManConsultaChequeCMC7);

  try
    if (frmManConsultaChequeCMC7.ShowModal = mrOk) then
    begin
      //Verificar cheque existe bordero
      if (UClassBorderoDeposito.VerificarExisteChequeBordero(DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_ID.AsInteger, DMChequeRecebido.fdqryPESQUISA_CMC7CHR_ID.AsInteger)) then
      begin
        MessageDlg('Cheque Recebido já existe no Borderô', mtWarning, [mbOk], 0);
        Exit;
      end;

      // Incluir Cheques Selecionados
      UClassBorderoDeposito.IncluirBorderoDepositoItemCMC7;
      // Abrir Query dos ítens
      UClassBorderoDeposito.FecharQueryItensCMC7;
      UClassChequeRecebido.FecharQueryPesquisaCMC7;
      UClassBorderoDeposito.AbrirQueryItens(ParametroAbertura);
      // Atualizar os valores do bordero
      UClassBorderoDeposito.CalcularValorBordero(Acao);
      // Ajustar Controles Tela
      AjustarControlesTela('CONF.CABECALHO');
    end;
  finally
    FreeAndNil(frmManConsultaChequeCMC7);
  end;
  cxgrdChequesRecebidos.SetFocus;
end;

procedure TFrmManBorderoDeposito.btnSelChequeRecClick(Sender: TObject);
var
  pAberturaSelCheque: TParametro;
  vSqlPadraoCheque: string;
begin
  inherited;
  // Verifica se Fornecedor foi informado
  if (DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_CONTA.AsString = EmptyStr) then
  begin
    MessageDlg('Antes de Selecionar Cheques Recebidos informe a Conta Bancária!', mtInformation, [mbYes], 0);
    dbedtBDD_CONTA.SetFocus;
    Exit;
  end;
  // Gravar Capa para garantir calculo de descontos
  if (DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITO.State in [dsEdit, dsInsert]) then
  begin
    DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITO.Post;
    DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITO.Edit;
  end;

  // Abre Formulário de Seleção de Pagamentos
  pAberturaSelCheque.pInteger01 := 0;    // BORDERO PAGAMENTO
  pAberturaSelCheque.pInteger02 := DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_ID.AsInteger; // BORDERO DEPOSITO
  vSqlPadraoCheque := DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDO.SQL.Text;
  FrmManChequeRecebidoSelecionar := TFrmManChequeRecebidoSelecionar.Create(Self, '', pAberturaSelCheque);
  FrmManChequeRecebidoSelecionar.Caption := 'Manutenção Borderô de Depósito - Selecionar Cheques Recebidos';
  try
    FrmManChequeRecebidoSelecionar.vTransacao := DMBorderoDeposito.fdtrnsBorderoDeposito; //informando transação para selecionar cheques
    if (FrmManChequeRecebidoSelecionar.ShowModal = mrOk) then
    begin
      // Incluir Cheques Selecionados
      UClassBorderoDeposito.IncluirBorderoDepositoItem;
      // Abrir Query dos ítens
      UClassBorderoDeposito.FecharQueryItens;
      UClassBorderoDeposito.AbrirQueryItens(ParametroAbertura);
      // Atualizar os valores do bordero
      UClassBorderoDeposito.CalcularValorBordero(Acao);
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

procedure TFrmManBorderoDeposito.CarregarDadosCaixa;
var
  vCaixa: TCaixa;
begin
  if (dbedtBDD_CAIXA.Text = EmptyStr) then
  begin
    edtNomeCaixa.Clear;
    Exit;
  end;
  vCaixa := UClassCaixa.RetornaDadosCaixa(StrToInt(dbedtBDD_CAIXA.Text));
  try
    if (vCaixa.PCaxId = 0) then
    begin
      MessageDlg('Caixa não encontrada, verifique!', mtWarning, [mbOk], 0);
      dbedtBDD_CAIXA.Clear;
      dbedtBDD_CAIXA.SetFocus;
      Exit;
    end;
    edtNomeCaixa.Text := vCaixa.PCaxNome;
    dbedtBDD_CAIXA.Enabled := (vCaixa.PCaxTipo <> 'P');
  finally
    FreeAndNil(vCaixa);
  end;
end;

procedure TFrmManBorderoDeposito.CarregarDadosContaBancaria;
Var
  vContaBancaria: TContaBancaria;
begin
  edtNomeBanco.Text := EmptyStr;
  if (dbedtBDD_CONTA.Text = EmptyStr) then
    exit;
  vContaBancaria := UClassContaBancaria.RetornarDadosContaBancaria(dbedtBDD_CONTA.Text, DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_BANCO.AsString , DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_BANCO_AGENCIA.AsString );
  try
    if (vContaBancaria.CbcNumeroConta <> EmptyStr) then
    begin
      edtNomeBanco.Text := vContaBancaria.CbcBancoAgencia.BcaCodigoBanco.BcoNomeBanco;
      if ((Acao = 'I') or (Acao = 'A')) then
      begin
        DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_BANCO.AsString         := vContaBancaria.CbcBancoAgencia.BcaCodigoBanco.BcoCodigoBanco;
        DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_BANCO_AGENCIA.AsString := vContaBancaria.CbcBancoAgencia.BcaCodigoAgencia;
        if (vContaBancaria.CbcContaAtivo > 0) then
          DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_PLANO_CONTAS.AsInteger := vContaBancaria.CbcContaAtivo;
      end;
    end
    else
    begin
      MessageDlg('Não existe Conta Bancária Cadastrada para o ID informado', mtWarning, [mbOK], 0);
      DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_CONTA.Clear;
      DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_BANCO.Clear;
      DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_BANCO_AGENCIA.Clear;
      DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_PLANO_CONTAS.Clear;
      dbedtBDD_CONTA.SetFocus;
    end;
  finally
    FreeAndNil(vContaBancaria);
  end;
end;

procedure TFrmManBorderoDeposito.dbedtBDC_DT_COMPENSADOExit(Sender: TObject);
begin
  inherited;
  UClassBorderoDeposito.CalcularValorBordero(Acao);
  // Ajustar Controles Tela
  AjustarControlesTela('CONF.CABECALHO');
end;

procedure TFrmManBorderoDeposito.dbedtBDD_CAIXAButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassCaixa.RetornarQueryPesquisa, 900, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Caixas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_CAIXA.AsInteger := DMCaixa.fdqryPESQUISA_CAIXACAX_ID.AsInteger;
      CarregarDadosCaixa;
      dbedtBDD_CAIXA.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassCaixa.FecharQueryPesquisa;
  end;
end;

procedure TFrmManBorderoDeposito.dbedtBDD_CAIXAExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCaixa;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBorderoDeposito.dbedtBDD_CAIXAKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtBDD_CAIXA.Text = EmptyStr) then
    dbedtBDD_CAIXAButtonClick(sender);
end;

procedure TFrmManBorderoDeposito.dbedtBDD_CONTAButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassContaBancaria.RetornarQueryPesquisa, 620, 400);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Conta Bancária';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_CONTA.AsString := UClassContaBancaria.RetornarQueryPesquisa.FieldByName('cbc_numero_conta').AsString;
        DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_BANCO_AGENCIA.AsString := UClassContaBancaria.RetornarQueryPesquisa.FieldByName('cbc_banco_agencia').AsString;
        DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_BANCO.AsString := UClassContaBancaria.RetornarQueryPesquisa.FieldByName('cbc_banco').AsString;
        CarregarDadosContaBancaria;
      end
      else
        dbedtBDD_CONTA.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassContaBancaria.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBorderoDeposito.dbedtBDD_CONTAChange(Sender: TObject);
begin
  inherited;
  if (DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITO.State in [dsEdit, dsInsert]) then
  begin
    DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_BANCO.Clear;
    DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_BANCO_AGENCIA.Clear;
    edtNomeBanco.Clear;
  end;
end;

procedure TFrmManBorderoDeposito.dbedtBDD_CONTAExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosContaBancaria;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBorderoDeposito.dbedtBDD_CONTAKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((Key = VK_RETURN) and (dbedtBDD_CONTA.Text = EmptyStr)) then
    dbedtBDD_CONTAButtonClick(self);
end;

procedure TFrmManBorderoDeposito.dbedtBDD_DESCONTOExit(Sender: TObject);
begin
  inherited;
  try
    // Atualizar os valores do bordero
    UClassBorderoDeposito.CalcularValorBordero(Acao);
    UClassBorderoDeposito.CalcularValorDesconto();
    // Ajustar Controles Tela
    AjustarControlesTela('CONF.CABECALHO');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITO), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TFrmManBorderoDeposito.dbedtBDD_TAXA_MENSALExit(Sender: TObject);
begin
  inherited;
  UClassBorderoDeposito.CalcularValorBordero(Acao);
  // Ajustar Controles Tela
  AjustarControlesTela('CONF.CABECALHO');
end;

procedure TFrmManBorderoDeposito.dbedtBDD_VALOR_DESCONTOExit(Sender: TObject);
begin
  inherited;
  try
    // Atualizar os valores do bordero
    UClassBorderoDeposito.CalcularValorBordero(Acao);
    UClassBorderoDeposito.CalcularPercDesconto();
    // Ajustar Controles Tela
    AjustarControlesTela('CONF.CABECALHO');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITO), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TFrmManBorderoDeposito.dbedtBDD_VALOR_DINHEIROExit(Sender: TObject);
begin
  inherited;
  try
    // Atualizar os valores do bordero
    UClassBorderoDeposito.CalcularValorBordero(Acao);
    // Ajustar Controles Tela
    AjustarControlesTela('CONF.CABECALHO');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITO), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TFrmManBorderoDeposito.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (pgcManutencao.ActivePage = tsDadosPrincipais) then
  begin
    if (Key = VK_F7) and (btnSelChequeCMC7.Enabled) then
      btnSelChequeCMC7.Click;
    if (Key = VK_F8) and (btnSelChequeRec.Enabled) then
      btnSelChequeRec.Click;
    if (Key = VK_F9) and (btnExcluirChequeRec.Enabled)  then
      btnExcluirChequeRec.Click;
    if (Key = VK_F9) and (btnExcluirChequeRec.Enabled)  then
      btnExcluirChequeRec.Click;
  end;
end;

procedure TFrmManBorderoDeposito.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassBorderoDeposito.IniciarCadastro(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_ID.AsInteger;
    AjustarControlesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITO), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TFrmManBorderoDeposito.ValidarCampos(var mensagem: string): Boolean;
begin
  if (TGlobal.GetInstance.EmpcValidarCaixa = 'S') and not(DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_CAIXA.AsInteger > 0) and (DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_VALOR_DINHEIRO.AsCurrency > 0) then
  begin
    mensagem := 'Antes de Gravar Borderô informe o Caixa!';
    dbedtBDD_CAIXA.SetFocus;
    Exit;
  end;

  if not(DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_VALOR_TOTAL.AsCurrency > 0) then
  begin
    mensagem := 'Não foi informado nenhum Valor a ser depositado - VERIFIQUE';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    btnSelChequeRec.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;

end;

end.
