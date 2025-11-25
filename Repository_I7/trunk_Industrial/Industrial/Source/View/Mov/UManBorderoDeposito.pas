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
  dxSkinXmas2008Blue, dxSkinscxPCPainter, UDMContaBancaria;

type
  TFrmManBorderoDeposito = class(TFrmManPadrao)
    pnlCabecalho: TPanel;
    ilChequeRecebido: TImageList;
    grpCabecalho: TGroupBox;
    lbl2: TLabel;
    lbl4: TLabel;
    lbl9: TLabel;
    dbedtBDD_ID: TcxDBTextEdit;
    dbedtBDD_DT_EMISSAO: TJvDBDateEdit;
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
    cxgrdbtblvwChequesRecebidosDBTableView1CHR_CLIENTE: TcxGridDBColumn;
    cxgrdbtblvwChequesRecebidosDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn;
    Label1: TLabel;
    dbcbbBDD_TIPO: TJvDBComboBox;
    pnlConta: TPanel;
    dbedtBDD_BANCO: TcxDBTextEdit;
    dbedtBDD_CONTA: TJvDBComboEdit;
    edtNomeBanco: TcxTextEdit;
    lbl6: TLabel;
    lbl7: TLabel;
    lbl8: TLabel;
    pnlCaixa: TPanel;
    Label4: TLabel;
    Label6: TLabel;
    dbedtBDD_CAIXA_DEPOSITO: TJvDBComboEdit;
    edtDescricaoCaixa: TcxTextEdit;
    Label5: TLabel;
    dbedtBDD_DT_DEPOSITO: TJvDBDateEdit;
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
    procedure dbcbbBDD_TIPOChange(Sender: TObject);
    procedure dbedtBDD_CAIXA_DEPOSITOButtonClick(Sender: TObject);
    procedure dbedtBDD_CAIXA_DEPOSITOExit(Sender: TObject);
    procedure dbedtBDD_CAIXA_DEPOSITOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string; pSituacao: string): Boolean;
    procedure AjustarControlesTela(pSituacao: String);
    procedure CarregarDadosContaBancaria();
    procedure CarregarDadosCaixa();
    procedure CarregarDadosCaixaDeposito();
  public
    { Public declarations }
  end;

var
  FrmManBorderoDeposito: TFrmManBorderoDeposito;

implementation

{$R *.dfm}

uses UDMBorderoDeposito, UClassBorderoDeposito, UClassGlobal, UDMChequeRecebido,
  UManChequeRecebidoSelecionar, UClassChequeRecebido, UClassContaBancaria,
  UntPesquisar, UManConsultaChequeCMC7, UClassCaixa, UDMCaixa, UMovBorderoDeposito;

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
    CarregarDadosCaixa;

    if (Acao = 'I') then dbedtBDD_DT_DEPOSITO.SetFocus; //dbcbbBDD_TIPO.SetFocus;
    if (Acao = 'A') then cxgrdChequesRecebidos.SetFocus;
    if (Acao = 'D') then dbedtBDD_DESCONTO.SetFocus;

    AjustarControlesTela('TIPO');
  end
  else
  if (pSituacao = 'CONF.CABECALHO') then
  begin
    grpCabecalho.Enabled := (DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOFC_TOTAL_DEPOSITO.AsCurrency > 0);
    dbedtBDD_DESCONTO.Enabled := not(DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOFC_VALOR_DESCONTO.AsCurrency > 0);
    dbedtBDD_VALOR_DESCONTO.Enabled := not(DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOFC_VALOR_DESCONTO.AsCurrency > 0);
  end
  else
  if (pSituacao = 'TIPO') then
  begin
    pnlConta.Align := alRight;
    pnlCaixa.Align := alRight;
    pnlCaixa.Visible := DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_TIPO.AsString = 'C';
    pnlConta.Visible := not(pnlCaixa.Visible);

    if (DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_TIPO.AsString = 'C') then
      CarregarDadosCaixaDeposito
    else
      CarregarDadosContaBancaria;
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
var
  vIdBordero: Integer;
begin
  inherited;
  try
    vIdBordero := 0;

    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem, 'GRAVAR')))   then
      raise Exception.Create(mensagem);

    if ((Acao = 'C')and (MessageDlg('Deseja cancelar o Borderô de Depósito?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    if (((Acao = 'I') or (Acao = 'A')) and (MessageDlg('Tem certeza que deseja gravar o Borderô de Depósito?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    if (((Acao = 'I') or (Acao = 'A')) and (MessageDlg('Deseja imprimir o Borderô de Pagamento?', mtConfirmation, mbYesNo, 0) = mrYes)) then
      vIdBordero := DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_ID.AsInteger;

    UClassBorderoDeposito.FinalizarCadastro('CON', Acao);

    if (vIdBordero > 0) then
    begin
      try
        //Abrir Query Filtrando
        UClassBorderoDeposito.AbrirQueryRelatorioBorderoDeposito(vIdBordero);
        //Gerar Relatório
        FrmMovBorderoDeposito.GerarRelatorio;
      finally
        UClassBorderoDeposito.FecharQueryRelatorioBorderoDeposito;
      end;
    end;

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
    if (not(ValidarCampos(mensagem, 'DEPOSITAR')))   then
      raise Exception.Create(mensagem);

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
  // Gravar Capa para garantir calculo de descontos
  if (DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITO.State in [dsEdit, dsInsert]) then
  begin
    DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITO.Post;
    DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITO.Edit;
  end;

  // Abre Formulário de Seleção de Pagamentos
  pAberturaSelCheque.pInteger01 := 0;    // BORDERO PAGAMENTO
  pAberturaSelCheque.pInteger02 := DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_ID.AsInteger; // BORDERO DEPOSITO
  pAberturaSelCheque.pCurrency01 := 0;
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
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vCaixa.PCaxId = 0) then
      begin
        MessageDlg('Caixa não encontrada, verifique!', mtWarning, [mbOk], 0);
        dbedtBDD_CAIXA.Clear;
        dbedtBDD_CAIXA.SetFocus;
        Exit;
      end;
      if (vCaixa.PCaxContaAtivo > 0) then
        DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_PLANO_CONTAS.AsInteger := vCaixa.PCaxContaAtivo;
    end;
    edtNomeCaixa.Text := vCaixa.PCaxNome;
    dbedtBDD_CAIXA.Enabled := (vCaixa.PCaxTipo <> 'P');
  finally
    FreeAndNil(vCaixa);
  end;
end;

procedure TFrmManBorderoDeposito.CarregarDadosCaixaDeposito;
var
  vCaixa: TCaixa;
begin
  if (dbedtBDD_CAIXA_DEPOSITO.Text = EmptyStr) then
  begin
    edtDescricaoCaixa.Clear;
    Exit;
  end;
  vCaixa := UClassCaixa.RetornaDadosCaixa(StrToInt(dbedtBDD_CAIXA_DEPOSITO.Text));
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vCaixa.PCaxId = 0) then
      begin
        MessageDlg('Caixa não encontrada, verifique!', mtWarning, [mbOk], 0);
        dbedtBDD_CAIXA_DEPOSITO.Clear;
        dbedtBDD_CAIXA_DEPOSITO.SetFocus;
        Exit;
      end;
    end;
    edtDescricaoCaixa.Text := vCaixa.PCaxNome;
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

procedure TFrmManBorderoDeposito.dbcbbBDD_TIPOChange(Sender: TObject);
begin
  inherited;
  AjustarControlesTela('TIPO');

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

procedure TFrmManBorderoDeposito.dbedtBDD_CAIXA_DEPOSITOButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassCaixa.RetornarQueryPesquisa, 900, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Caixas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_CAIXA_DEPOSITO.AsInteger := DMCaixa.fdqryPESQUISA_CAIXACAX_ID.AsInteger;
      CarregarDadosCaixaDeposito;
      dbedtBDD_CAIXA_DEPOSITO.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassCaixa.FecharQueryPesquisa;
  end;
end;

procedure TFrmManBorderoDeposito.dbedtBDD_CAIXA_DEPOSITOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCaixaDeposito;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBorderoDeposito.dbedtBDD_CAIXA_DEPOSITOKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((Key = VK_RETURN) and (dbedtBDD_CAIXA_DEPOSITO.Text = EmptyStr)) then
    dbedtBDD_CAIXA_DEPOSITOButtonClick(self);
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
        DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_CONTA.AsString := DMContaBancaria.fdqryPESQUISA_CONTA_BANCARIACBC_NUMERO_CONTA.AsString;
        DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_BANCO_AGENCIA.AsString := DMContaBancaria.fdqryPESQUISA_CONTA_BANCARIACBC_BANCO_AGENCIA.AsString;
        DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_BANCO.AsString := DMContaBancaria.fdqryPESQUISA_CONTA_BANCARIACBC_BANCO.AsString;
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

function TFrmManBorderoDeposito.ValidarCampos(var mensagem: string; pSituacao: string): Boolean;
begin
  if not(DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_VALOR_TOTAL.AsCurrency > 0) then
  begin
    mensagem := 'Não foi informado nenhum Valor a ser depositado - VERIFIQUE';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    btnSelChequeRec.SetFocus;
    Result := False;
    Exit;
  end;
  if (pSituacao = 'DEPOSITAR') then
  begin
    if not(DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_DT_DEPOSITO.AsDateTime > 0) then
    begin
      mensagem := 'Não foi informada a data de deposito - VERIFIQUE';
      pgcManutencao.ActivePage := tsDadosPrincipais;
      dbedtBDD_DT_DEPOSITO.SetFocus;
      Result := False;
      Exit;
    end;
    if (TGlobal.GetInstance.EmpcValidarCaixa = 'S') and not(DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_CAIXA.AsInteger > 0) and (DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_VALOR_DINHEIRO.AsCurrency > 0) then
    begin
      mensagem := 'Antes de Gravar Borderô informe o Caixa!';
      dbedtBDD_CAIXA.SetFocus;
      Exit;
    end;
    if (DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_TIPO.AsString = 'B') and
     not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CONTA BANCÁRIA', DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_CONTA.AsString)) then
    begin
      pgcManutencao.ActivePage := tsDadosPrincipais;
      dbedtBDD_CONTA.SetFocus;
      Result := False;
      Exit;
    end;
    if (DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_TIPO.AsString = 'C') and
     not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CONTA CAIXA', DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_CAIXA_DEPOSITO.AsString)) then
    begin
      pgcManutencao.ActivePage := tsDadosPrincipais;
      dbedtBDD_CAIXA_DEPOSITO.SetFocus;
      Result := False;
      Exit;
    end;
  end;
  Result := True;

end;

end.
