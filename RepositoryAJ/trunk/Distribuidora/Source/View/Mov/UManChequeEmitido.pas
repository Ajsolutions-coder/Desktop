unit UManChequeEmitido;

interface

uses
  Winapi.Windows, System.SysUtils, System.Variants, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls,
  cxContainer, cxEdit, cxTextEdit,
  JvToolEdit,
  JvDBControls, JvDBCombobox, cxDBEdit, Vcl.Mask,
  JvBaseEdits, Vcl.DBCtrls,
  Data.DB, cxGridLevel,
  cxGridDBTableView,
  cxGrid, ACBrCMC7, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, cxDBData, cxImageComboBox, dxGDIPlusClasses,
  cxGridCustomTableView, cxGridTableView, cxGridCustomView, JvExStdCtrls,
  JvCombobox, JvExMask, cxMemo, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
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
  dxSkinXmas2008Blue, dxSkinscxPCPainter, cxCheckBox, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinWXI, dxUIAClasses, Vcl.Menus,
  dxBarBuiltInMenu, dxDateRanges, dxScrollbarAnnotations, cxPC, cxButtons;

type
  TFrmManChequeEmitido = class(TFrmManPadrao)
    grpObservacao: TGroupBox;
    dbmmoCHE_OBSERVACAO: TcxDBMemo;
    Label1: TLabel;
    Label2: TLabel;
    Label21: TLabel;
    Label6: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    btnAlterarFornecedor: TSpeedButton;
    btnCadastraFornecedor: TSpeedButton;
    Label17: TLabel;
    Label10: TLabel;
    Label16: TLabel;
    btnAlterarConta: TSpeedButton;
    btnIncluirConta: TSpeedButton;
    lblCodigoOrigem: TLabel;
    Label15: TLabel;
    dbedtCHE_VALOR_CHEQUE: TJvDBCalcEdit;
    dbedtCHE_ID: TcxDBTextEdit;
    dbcbbCHE_STATUS: TJvDBComboBox;
    dbedtCHE_DT_EMISSAO: TJvDBDateEdit;
    dbedtCHE_DT_VENCIMENTO: TJvDBDateEdit;
    dbcbbCHE_ORIGEM: TJvDBComboBox;
    dbedtCHE_ID_ORIGEM: TcxDBTextEdit;
    dbedtCHE_DT_COMPESACAO: TJvDBDateEdit;
    tsMovimentacoes: TTabSheet;
    pnlMovimentacoes: TPanel;
    pnlValores: TPanel;
    Label13: TLabel;
    Label14: TLabel;
    Label18: TLabel;
    Label20: TLabel;
    Label23: TLabel;
    dbedtCHE_VALOR_CHEQUE2: TJvDBCalcEdit;
    dbedtCHE_ID2: TcxDBTextEdit;
    dbedtCHE_NUMERO_CHEQUE2: TcxDBTextEdit;
    dbedtCHE_CONTA_BANCARIA2: TcxDBTextEdit;
    cxgrdCadastro: TcxGrid;
    cxgrdCadastroDBTableView1: TcxGridDBTableView;
    cxgrdCadastroDBTableView1CHEI_SEQUENCIAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CHEI_ACAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CHEI_ORIGEM_MOVIMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CHEI_ORIGEM_NUMERO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CHEI_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CHEI_USUARIO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CHEI_HISTORICO: TcxGridDBColumn;
    cxgrdCadastroLevel1: TcxGridLevel;
    dbedtCHE_NOMINAL: TcxDBTextEdit;
    Label11: TLabel;
    dbcbbCHE_IMPRESSO: TJvDBComboBox;
    Label3: TLabel;
    Label12: TLabel;
    dbedtCHE_CMC7: TcxDBTextEdit;
    dbedtCHE_BANCO: TcxDBTextEdit;
    edtNomeBanco: TcxTextEdit;
    dbedtCHE_BANCO_AGENCIA: TcxDBTextEdit;
    Label7: TLabel;
    Label19: TLabel;
    dbedtCHE_CONTA_BANCARIA: TJvDBComboEdit;
    dbedtCHE_NUMERO_CHEQUE: TcxDBTextEdit;
    ACBrCMC71: TACBrCMC7;
    dbedtCHE_BANCO_AGENCIA2: TcxDBTextEdit;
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
    dbedtCHE_FORNECEDOR: TJvDBComboEdit;
    Label22: TLabel;
    edtFor_Nome_RazaoSocial: TcxTextEdit;
    lbl12: TLabel;
    lbl1: TLabel;
    dbedtCHE_CAIXA: TJvDBComboEdit;
    edtNomeCaixa: TcxTextEdit;
    dbedtCHE_DT_LANCAMENTO: TcxDBTextEdit;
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
    dbedtCHE_CONTA_DEBITO: TJvDBComboEdit;
    edtCodContaDebito: TcxTextEdit;
    edtDescContaCredito: TcxTextEdit;
    dbedtCHE_CONTA_CREDITO: TJvDBComboEdit;
    edtCodContaCredito: TcxTextEdit;
    chckCHE_SISTEMA: TcxDBCheckBox;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure dbedtCHE_CONTA_BANCARIAExit(Sender: TObject);
    procedure dbedtCHE_CONTA_BANCARIAButtonClick(Sender: TObject);
    procedure dbedtCHE_CONTA_BANCARIAChange(Sender: TObject);
    procedure btnCadastraFornecedorClick(Sender: TObject);
    procedure btnAlterarFornecedorClick(Sender: TObject);
    procedure btnPesquisarFornecedorClick(Sender: TObject);
    procedure btnIncluirContaClick(Sender: TObject);
    procedure btnAlterarContaClick(Sender: TObject);
    procedure dbedtCHE_CONTA_BANCARIAKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbedtCHE_CMC7Exit(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure pgcManutencaoChange(Sender: TObject);
    procedure dbedtCHE_FORNECEDORButtonClick(Sender: TObject);
    procedure dbedtCHE_FORNECEDORExit(Sender: TObject);
    procedure dbedtCHE_FORNECEDORKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure dbedtCHE_CONTA_DEBITOExit(Sender: TObject);
    procedure dbedtCHE_CONTA_CREDITOExit(Sender: TObject);
    procedure dbedtCHE_CONTA_CREDITOButtonClick(Sender: TObject);
    procedure dbedtCHE_CONTA_DEBITOButtonClick(Sender: TObject);
  private
    { Private declarations }
    procedure AjustarControlesTela(pSituacao: String);
    function ValidarCampos(var mensagem: string): Boolean;
    procedure CarregarDadosContaBancaria();
    procedure CarregarDadosFornecedor;
    procedure CarregarDadosContaDebito;
    procedure CarregarDadosContaCredito;
  public
    { Public declarations }
  end;

var
  FrmManChequeEmitido: TFrmManChequeEmitido;

implementation

{$R *.dfm}

uses UDMChequeEmitido, UClassChequeEmitido, UClassGlobal, UDMFornecedor,
  UClassContaBancaria, UntPesquisar, UManFornecedor, UManContaBancaria,
  UDMAuditoria, UClassAuditoria, UClassFornecedor, UClassPlanoContas,
  UDMPlanoContas;

procedure TFrmManChequeEmitido.AjustarControlesTela(pSituacao: String);
var
  i: Integer;
begin
  // Habilitar Painel de Dados
  pnlDados.Enabled := True;

  // Código Origem ´Não fica Visivel de for Manual
  dbedtCHE_ID_ORIGEM.Visible    := (DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_ORIGEM.AsString <> 'MANUAL');
  lblCodigoOrigem.Visible       := (DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_ORIGEM.AsString <> 'MANUAL');

  // Valor só fica alterável durante inclusão (gera movimentação de conta bancário no valor do cheque)
  dbedtCHE_CONTA_BANCARIA.Enabled := (DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_STATUS.AsString = 'AB');
//  dbedtCHE_VALOR_CHEQUE.Enabled := (Acao = 'I');
//  dbedtCHE_DT_EMISSAO.Enabled := (Acao = 'I');

  // Fornecedor Sór fica alteravel se For MANUAL
  dbedtCHE_FORNECEDOR.Enabled     := (DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_ORIGEM.AsString = 'MANUAL');
  btnCadastraFornecedor.Enabled   := (DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_ORIGEM.AsString = 'MANUAL');
  btnAlterarFornecedor.Enabled    := (DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_ORIGEM.AsString = 'MANUAL');

  // Data Compensação fica alteravel apenas se Acao igual CP
  dbedtCHE_DT_COMPESACAO.Enabled  := (Acao = 'CP');

   // Se Tiver Abrindo Formulário
  if (pSituacao = 'SHOW') then
  begin
    pnlDadosPrincipais.Enabled := ((Acao = 'I') or (Acao = 'A') or (Acao = 'CP'));
    pnlPlanoContas.Enabled := ((Acao = 'I') or (Acao = 'A') and (DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_STATUS.AsString = 'AB'));
    pgcManutencao.ActivePage := tsDadosPrincipais;
    CarregarDadosContaBancaria;
    CarregarDadosFornecedor;
    if ((Acao = 'I') or (Acao = 'A')) then
    begin
      dbedtCHE_CMC7.SetFocus;
    end
    else
    if (Acao = 'CP') then
    begin
      // Se Acao for CP habilitar Apenas Data Compensação
      dbedtCHE_CMC7.Enabled           := False;
      dbedtCHE_NUMERO_CHEQUE.Enabled  := False;
      dbedtCHE_CONTA_BANCARIA.Enabled := False;
      dbedtCHE_VALOR_CHEQUE.Enabled   := False;
      dbedtCHE_DT_EMISSAO.Enabled     := False;
      dbedtCHE_DT_VENCIMENTO.Enabled  := False;
      dbedtCHE_DT_COMPESACAO.Enabled  := True;
      dbedtCHE_FORNECEDOR.Enabled     := False;
      dbedtCHE_NOMINAL.Enabled        := False;
      dbmmoCHE_OBSERVACAO.Enabled     := False;
      btnAlterarFornecedor.Enabled    := False;
      btnCadastraFornecedor.Enabled   := False;
      btnAlterarConta.Enabled         := False;
      btnIncluirConta.Enabled         := False;
      dbedtCHE_DT_COMPESACAO.Date := getDate;
      SetFocusedControl(dbedtCHE_DT_COMPESACAO);
    end;
  end;
  // Habilitar aba de auditoria se Usuário tiver acesso ao formulário de Movimentação de Auditoria
  tsAuditoria.TabVisible := TGlobal.GetInstance.HabilitarFuncoesForm('act_Mov_Auditoria').pNomeAcao <> EmptyStr;
end;

procedure TFrmManChequeEmitido.btnAlterarContaClick(Sender: TObject);
var
  vAberturaBanco: TParametro;
begin
  inherited;
  CarregarDadosContaBancaria;
  if ((DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_CONTA_BANCARIA.AsString = EmptyStr)
      or (DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_BANCO.AsString = EmptyStr)
      or (DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_BANCO_AGENCIA.AsString = EmptyStr)) then
    Exit;
  vAberturaBanco.pString01 := DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_BANCO.AsString;
  vAberturaBanco.pString02 := DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_BANCO_AGENCIA.AsString;
  vAberturaBanco.pString03 := DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_CONTA_BANCARIA.AsString;
  try
    FrmManContaBancaria := TFrmManContaBancaria.Create(Self, 'A', vAberturaBanco);
    FrmManContaBancaria.ShowModal;
  finally
    FrmManContaBancaria.Release;
  end;
end;

procedure TFrmManChequeEmitido.btnAlterarFornecedorClick(Sender: TObject);
var
  vAberturaFornecedor: TParametro;
begin
  inherited;
  if (not (DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_FORNECEDOR.AsInteger > 0))then
    Exit;
  vAberturaFornecedor.pInteger01 := DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_FORNECEDOR.AsInteger;
  try
    FrmManFornecedor := TFrmManFornecedor.Create(Self, 'A', vAberturaFornecedor);
    FrmManFornecedor.ShowModal;
  finally
    FrmManFornecedor.Release;
  end;
end;

procedure TFrmManChequeEmitido.btnCadastraFornecedorClick(Sender: TObject);
Var
  vAberturaFornecedor: TParametro;
begin
  inherited;
  vAberturaFornecedor.pInteger01 := 0;
  try
    FrmManFornecedor := TFrmManFornecedor.Create(Self, 'I', vAberturaFornecedor);
    FrmManFornecedor.ShowModal;
  finally
    FrmManFornecedor.Release;
  end;
  // Comita Transação Fornecedor para gravar no banco
  // e não dar erro de chave estrangeira ao gravar Pagamento
  if (DMFornecedor.fdtrnsFornecedor.Active) then
    DMFornecedor.fdtrnsFornecedor.CommitRetaining;
end;

procedure TFrmManChequeEmitido.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' no Cheque Emitido?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassChequeEmitido.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMChequeEmitido.fdqryTB_CHEQUE_EMITIDO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManChequeEmitido.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Cheque Emitido?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassChequeEmitido.FinalizarCadastro('CON', Acao);

    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMChequeEmitido.fdqryTB_CHEQUE_EMITIDO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManChequeEmitido.btnIncluirContaClick(Sender: TObject);
var
  vAberturaBanco: TParametro;
begin
  inherited;
  vAberturaBanco.pString01 := EmptyStr;
  try
    FrmManContaBancaria := TFrmManContaBancaria.Create(Self, 'I', vAberturaBanco);
    FrmManContaBancaria.ShowModal;
  finally
    FrmManContaBancaria.Release;
  end;
end;

procedure TFrmManChequeEmitido.btnPesquisarFornecedorClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMFornecedor.fdqryPESQUISA_FORNECEDOR, 800, 600);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Fornecedor';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_FORNECEDOR.AsInteger := DMFornecedor.fdqryPESQUISA_FORNECEDORFOR_ID.AsInteger;
      dbedtCHE_FORNECEDOR.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TFrmManChequeEmitido.CarregarDadosContaBancaria;
Var
  vContaBancaria: TContaBancaria;
begin
  edtNomeBanco.Text := EmptyStr;
  if (dbedtCHE_CONTA_BANCARIA.Text = EmptyStr) then
    exit;
  vContaBancaria := UClassContaBancaria.RetornarDadosContaBancaria(dbedtCHE_CONTA_BANCARIA.Text, DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_BANCO.AsString , DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_BANCO_AGENCIA.AsString );
  try
    if (vContaBancaria.CbcNumeroConta <> EmptyStr) then
    begin
      edtNomeBanco.Text := vContaBancaria.CbcBancoAgencia.BcaCodigoBanco.BcoNomeBanco;
      if ((Acao = 'I') or (Acao = 'A')) then
      begin
        DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_BANCO.AsString         := vContaBancaria.CbcBancoAgencia.BcaCodigoBanco.BcoCodigoBanco;
        DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_BANCO_AGENCIA.AsString := vContaBancaria.CbcBancoAgencia.BcaCodigoAgencia;
      end;
    end
    else
    begin
      MessageDlg('Não existe Conta Bancária Cadastrada com os dados informados', mtWarning, [mbOK], 0);
      DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_CONTA_BANCARIA.Clear;
      DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_BANCO.Clear;
      DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_BANCO_AGENCIA.Clear;
      dbedtCHE_CONTA_BANCARIA.SetFocus;
    end;
  finally
    FreeAndNil(vContaBancaria);
  end;
end;

procedure TFrmManChequeEmitido.CarregarDadosContaCredito;
var
  vPlanoContas: TPlanoConta;
begin
  edtCodContaCredito.Clear;
  edtDescContaCredito.Clear;
  if not(DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_CONTA_CREDITO.AsInteger > 0) then
    Exit;

  vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_CONTA_CREDITO.AsInteger, EmptyStr);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vPlanoContas.pId = 0) then
      begin
        MessageDlg('Contas não encontrada, verifique!', mtWarning, [mbOk], 0);
        DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_CONTA_CREDITO.Clear;
        dbedtCHE_CONTA_CREDITO.SetFocus;
        Exit;
      end;
      if (vPlanoContas.pTem_Filho = 'S') then   // Testar se não for ultimo nivel não pode ser informado
      begin
        MessageDlg('O Plano de Contas informado possui Filhos, verifique!', mtWarning, [mbOk], 0);
        if (Acao = 'I') or (Acao = 'A') then
          DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_CONTA_CREDITO.Clear;
        dbedtCHE_CONTA_CREDITO.SetFocus;
        Exit;
      end;
      DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_CONTA_CREDITO.AsInteger := vPlanoContas.pId;
    end;
    edtCodContaCredito.Text  := vPlanoContas.pCodigo;
    edtDescContaCredito.Text := vPlanoContas.pDescricao;
  finally
//    FreeAndNil(vPlanoContas);
  end;
end;

procedure TFrmManChequeEmitido.CarregarDadosContaDebito;
var
  vPlanoContas: TPlanoConta;
begin
  edtCodContaDebito.Clear;
  edtDescContaDebito.Clear;
  if not(DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_CONTA_DEBITO.AsInteger > 0) then
    Exit;

  vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_CONTA_DEBITO.AsInteger, EmptyStr);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vPlanoContas.pId = 0) then
      begin
        MessageDlg('Contas não encontrada, verifique!', mtWarning, [mbOk], 0);
        DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_CONTA_DEBITO.Clear;
        dbedtCHE_CONTA_DEBITO.SetFocus;
        Exit;
      end;
      if (vPlanoContas.pTem_Filho = 'S') then   // Testar se não for ultimo nivel não pode ser informado
      begin
        MessageDlg('O Plano de Contas informado possui Filhos, verifique!', mtWarning, [mbOk], 0);
        if (Acao = 'I') or (Acao = 'A') then
          DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_CONTA_DEBITO.Clear;
        dbedtCHE_CONTA_DEBITO.SetFocus;
        Exit;
      end;
      DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_CONTA_DEBITO.AsInteger := vPlanoContas.pId;
    end;
    edtCodContaDebito.Text  := vPlanoContas.pCodigo;
    edtDescContaDebito.Text := vPlanoContas.pDescricao;
  finally
//    FreeAndNil(vPlanoContas);
  end;
end;

procedure TFrmManChequeEmitido.CarregarDadosFornecedor;
var
  vFornecedor: TFornecedor;
begin
  if (dbedtCHE_FORNECEDOR.Text = EmptyStr) then
  begin
    edtFor_Nome_RazaoSocial.Clear;
    Exit;
  end;
  vFornecedor := UClassFornecedor.RetornarDadosFornecedor(DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_FORNECEDOR.AsInteger);
  try
    edtFor_Nome_RazaoSocial.Text := vFornecedor.ForRSocialNome;
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vFornecedor.ForId = 0) then
      begin
        DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_FORNECEDOR.Clear;
        dbedtCHE_FORNECEDOR.SetFocus;
        raise Exception.Create('Fornecedor informado não Existe');
      end;
      if (vFornecedor.ForStatus = 'I') then
      begin
        DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_FORNECEDOR.Clear;
        edtFor_Nome_RazaoSocial.Clear;
        dbedtCHE_FORNECEDOR.SetFocus;
        raise Exception.Create('Fornecedor INATIVO não pode ser informado na Nota Fiscal.');
      end;
    end;
  finally
    FreeAndNil(vFornecedor);
  end;
end;

procedure TFrmManChequeEmitido.dbedtCHE_CMC7Exit(Sender: TObject);
begin
  inherited;
  if (dbedtCHE_CMC7.Text <> EmptyStr) then
  begin
    ACBrCMC71.CMC7 := dbedtCHE_CMC7.Text;
    DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_BANCO.AsString := ACBrCMC71.Banco;
    DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_BANCO_AGENCIA.AsString := ACBrCMC71.Agencia+'-'+IntToStr(ACBrCMC71.C1);
    DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_CONTA_BANCARIA.AsString := Copy(ACBrCMC71.Conta, 0, Length(ACBrCMC71.Conta)-1)+'-'+Copy(ACBrCMC71.Conta, Length(ACBrCMC71.Conta),Length(ACBrCMC71.Conta));
    DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_NUMERO_CHEQUE.AsString := ACBrCMC71.Numero;
    CarregarDadosContaBancaria;
  end;
end;

procedure TFrmManChequeEmitido.dbedtCHE_CONTA_BANCARIAButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassContaBancaria.RetornarQueryPesquisa, 620, 400);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Conta Bancária';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_CONTA_BANCARIA.AsString := UClassContaBancaria.RetornarQueryPesquisa.FieldByName('cbc_numero_conta').AsString;
        DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_BANCO_AGENCIA.AsString := UClassContaBancaria.RetornarQueryPesquisa.FieldByName('cbc_banco_agencia').AsString;
        DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_BANCO.AsString := UClassContaBancaria.RetornarQueryPesquisa.FieldByName('cbc_banco').AsString;
        CarregarDadosContaBancaria;
        dbedtCHE_CONTA_BANCARIA.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
      UClassContaBancaria.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMChequeEmitido.fdqryTB_CHEQUE_EMITIDO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManChequeEmitido.dbedtCHE_CONTA_BANCARIAChange(Sender: TObject);
begin
  inherited;
  if (DMChequeEmitido.fdqryTB_CHEQUE_EMITIDO.State in [dsEdit, dsInsert]) then
  begin
    DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_BANCO.Clear;
    DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_BANCO_AGENCIA.Clear;
    edtNomeBanco.Clear;
  end;
end;

procedure TFrmManChequeEmitido.dbedtCHE_CONTA_BANCARIAExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosContaBancaria;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMChequeEmitido.fdqryTB_CHEQUE_EMITIDO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManChequeEmitido.dbedtCHE_CONTA_BANCARIAKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((Key = VK_RETURN) and (dbedtCHE_CONTA_BANCARIA.Text = EmptyStr)) then
    dbedtCHE_CONTA_BANCARIAButtonClick(self);
end;

procedure TFrmManChequeEmitido.dbedtCHE_CONTA_CREDITOButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    UClassPlanoContas.AbrirQueryPesquisa(EmptyStr, 'S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_CONTA_CREDITO.AsInteger := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsInteger;
      CarregarDadosContaCredito;
      dbedtCHE_CONTA_CREDITO.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;

procedure TFrmManChequeEmitido.dbedtCHE_CONTA_CREDITOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosContaCredito;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMChequeEmitido.fdqryTB_CHEQUE_EMITIDO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManChequeEmitido.dbedtCHE_CONTA_DEBITOButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    UClassPlanoContas.AbrirQueryPesquisa(EmptyStr, 'S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_CONTA_DEBITO.AsInteger := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsInteger;
      CarregarDadosContaDebito;
      dbedtCHE_CONTA_DEBITO.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;

procedure TFrmManChequeEmitido.dbedtCHE_CONTA_DEBITOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosContaDebito;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMChequeEmitido.fdqryTB_CHEQUE_EMITIDO), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TFrmManChequeEmitido.dbedtCHE_FORNECEDORButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassFornecedor.RetornaQueryPesquisa, 800, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Fornecedores';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_FORNECEDOR.AsInteger := UClassFornecedor.RetornaQueryPesquisa.FieldByName('FOR_ID').AsInteger;
        CarregarDadosFornecedor;
      end;
    finally
      FrmPesquisar.Release;
      UClassFornecedor.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMChequeEmitido.fdqryTB_CHEQUE_EMITIDO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManChequeEmitido.dbedtCHE_FORNECEDORExit(Sender: TObject);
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

procedure TFrmManChequeEmitido.dbedtCHE_FORNECEDORKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (edtFor_Nome_RazaoSocial.text = EmptyStr) then
    dbedtCHE_FORNECEDORButtonClick(self);
end;

procedure TFrmManChequeEmitido.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  if (DMAuditoria.fdqryAUDITORIA_REGISTRO.Active) then
    DMAuditoria.fdqryAUDITORIA_REGISTRO.Close;
end;

procedure TFrmManChequeEmitido.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassChequeEmitido.IniciarCadastro(Acao, ParametroAbertura);
    AjustarControlesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMChequeEmitido.fdqryTB_CHEQUE_EMITIDO), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TFrmManChequeEmitido.pgcManutencaoChange(Sender: TObject);
begin
  inherited;
  if (pgcManutencao.ActivePage.Name = 'tsAuditoria') then
  begin
    // Abrir Query Auditoria
    UClassAuditoria.AbrirQueryAuditoriaRegistro('TB_CHEQUE_EMITIDO', DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_ID.AsString, DMChequeEmitido.fdtrnsChequeEmitido);
  end
  else
  if (pgcManutencao.ActivePage.Name = 'tsPlanoContas') then
  begin
    CarregarDadosContaDebito;
    CarregarDadosContaCredito;
  end;
end;

function TFrmManChequeEmitido.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'NÚMERO CHEQUE', dbedtCHE_NUMERO_CHEQUE.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtCHE_NUMERO_CHEQUE.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CONTA', dbedtCHE_CONTA_BANCARIA.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtCHE_CONTA_BANCARIA.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'VALOR', dbedtCHE_VALOR_CHEQUE.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtCHE_VALOR_CHEQUE.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'FORNECEDOR', dbedtCHE_FORNECEDOR.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtCHE_FORNECEDOR.SetFocus;
    Result := False;
    Exit;
  end;
  if (TGlobal.GetInstance.EmpcObrigarPlanoContas = 'S') then
  begin
    if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CONTA DÉBITO', dbedtCHE_CONTA_DEBITO.Text)) then
    begin
      pgcManutencao.ActivePageIndex := tsPlanoContas.PageIndex;
      dbedtCHE_CONTA_DEBITO.SetFocus;
      Result := False;
      Exit;
    end;
    if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CONTA CRÉDITO', dbedtCHE_CONTA_CREDITO.Text)) then
    begin
      pgcManutencao.ActivePageIndex := tsPlanoContas.PageIndex;
      dbedtCHE_CONTA_CREDITO.SetFocus;
      Result := False;
      Exit;
    end;
  end;
  Result := True;
end;

end.
