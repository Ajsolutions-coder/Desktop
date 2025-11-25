unit UManPagamento;

interface

uses
  Winapi.Windows, System.SysUtils, System.Variants, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls,

  cxEdit, Data.DB, cxContainer,
  cxDBEdit,
  JvToolEdit, JvDBControls,
  JvDBCombobox, Vcl.DBCtrls, cxTextEdit, Vcl.Mask,
  cxGridLevel, cxGridDBTableView,
  cxGrid, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  cxDBData, cxImageComboBox, dxGDIPlusClasses, cxGridCustomTableView,
  cxGridTableView, cxGridCustomView, cxMemo, JvBaseEdits, JvExMask,
  JvExStdCtrls, JvCombobox, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  cxCheckBox, cxCalc, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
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
  dxSkinscxPCPainter, cxCurrencyEdit, Vcl.Graphics, UManMovimentoConta;

type
  TFrmManPagamento = class(TFrmManPadrao)
    tsMovPagamento: TTabSheet;
    pnlMovRecebimento: TPanel;
    cxgrdCadastro: TcxGrid;
    cxgrdCadastroDBTableView1: TcxGridDBTableView;
    cxgrdCadastroLevel1: TcxGridLevel;
    pnlValores: TPanel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    dbedtFC_VALOR_TOTAL2: TJvDBCalcEdit;
    dbedtVALOR_ABERTO2: TJvDBCalcEdit;
    dbedtPAG_ID2: TcxDBTextEdit;
    dbedtPAG_DOCUMENTO2: TcxDBTextEdit;
    grpDocumento: TGroupBox;
    Label1: TLabel;
    Label21: TLabel;
    Label22: TLabel;
    Label9: TLabel;
    Label6: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    btnAlterarFornecedor: TSpeedButton;
    btnCadastraFornecedor: TSpeedButton;
    Label15: TLabel;
    lblCodigoOrigem: TLabel;
    dbedtPAG_ID: TcxDBTextEdit;
    dbcbbPAG_STATUS: TJvDBComboBox;
    dbcbbPAG_TIPO: TJvDBComboBox;
    dbedtPAG_DOCUMENTO: TcxDBTextEdit;
    dbedtPAG_DT_EMISSAO: TJvDBDateEdit;
    dbedtPAG_DT_VENCIMENTO: TJvDBDateEdit;
    dbedtPAG_ID_ORIGEM: TcxDBTextEdit;
    grpValores: TGroupBox;
    Label4: TLabel;
    Label5: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label10: TLabel;
    dbedtPAG_VALOR: TJvDBCalcEdit;
    dbedtFC_VALOR_TOTAL: TJvDBCalcEdit;
    dbedtVALOR_ABERTO: TJvDBCalcEdit;
    dbedtPAG_VALOR_ACRESCIMO: TJvDBCalcEdit;
    dbedtPAG_VALOR_DESCONTO: TJvDBCalcEdit;
    GroupBox1: TGroupBox;
    dbmmoPAG_OBSERVACAO: TcxDBMemo;
    cxgrdCadastroDBTableView1PIT_ACAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PIT_VALOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PIT_HISTORICO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PIT_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PIT_ORIGEM_MOVIMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PIT_ORIGEM_NUMERO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PIT_USUARIO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PIT_DT_ACAO: TcxGridDBColumn;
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
    dbedtPAG_FORNECEDOR: TJvDBComboEdit;
    Label16: TLabel;
    edtFor_Nome_RazaoSocial: TcxTextEdit;
    lbl11: TLabel;
    btnAlterarPlanoConta: TSpeedButton;
    btnIncluirPlanoConta: TSpeedButton;
    edtDescricaoPlanoContas: TcxTextEdit;
    dbchkPAG_SISTEMA: TcxDBCheckBox;
    cxgrdbclmnCadastroDBTableView1PIT_ESPECIE_MOEDA: TcxGridDBColumn;
    tsPlanoContas: TTabSheet;
    pnlPlanoContas: TPanel;
    Label18: TLabel;
    Label19: TLabel;
    dbedtPAG_PLANO_CONTAS: TJvDBComboEdit;
    edtCodigoPlanoContas: TcxTextEdit;
    tsReplicar: TTabSheet;
    pnlReplicar: TPanel;
    cxGrid2: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxgrdCadastroDBTableView1PAG_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PAG_TIPO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PAG_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PAG_DOCUMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PAG_DT_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PAG_DT_VENCIMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PAG_VALOR_DESCONTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PAG_VALOR_ACRESCIMO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1VALOR_ABERTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PAG_ORIGEM: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PAG_ID_ORIGEM: TcxGridDBColumn;
    cxGridLevel2: TcxGridLevel;
    Label20: TLabel;
    Label23: TLabel;
    btnGerarParcelas: TBitBtn;
    cxGridDBTableView1PAG_VALOR: TcxGridDBColumn;
    Label24: TLabel;
    dbedtPAG_PARCELA: TcxDBTextEdit;
    dbedtPAG_NR_PARCELAS: TcxDBTextEdit;
    lblHifem: TLabel;
    cxGridDBTableView1PARCELA: TcxGridDBColumn;
    dbedtPAG_QTDE_REPLICAR: TJvDBCalcEdit;
    dbedtPAG_INTERVALO_DIAS: TJvDBCalcEdit;
    dbedtPAG_ORIGEM: TcxDBTextEdit;
    Label17: TLabel;
    edtDiasVenc: TcxCurrencyEdit;
    cxGrid3: TcxGrid;
    cxGridDBTableView2: TcxGridDBTableView;
    cxgrdCadastroDBTableView1MOV_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_DT_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_VALOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_CONTA_DEBITO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PLC_CODIGO_DB: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PLC_DESCRICAO_DB: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_CONTA_CREDITO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PLC_CODIGO_CR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PLC_DESCRICAO_CR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_HISTORICO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_DT_COMPENSADO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_DT_AGENDADO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_USUARIO: TcxGridDBColumn;
    cxGridDBColumn1: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_ORIGEM: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_ID_ORIGEM: TcxGridDBColumn;
    cxGridLevel3: TcxGridLevel;
    Panel1: TPanel;
    btnIncluirMovConta: TBitBtn;
    btnAlterarMovConta: TBitBtn;
    btnExcluirMovConta: TBitBtn;
    btnVisualizarMovConta: TBitBtn;
    Label25: TLabel;
    dbedtPAG_DIA_FIXO: TJvDBCalcEdit;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnCadastraFornecedorClick(Sender: TObject);
    procedure btnAlterarFornecedorClick(Sender: TObject);
    procedure btnPesquisarFornecedorClick(Sender: TObject);
    procedure dbedtPAG_VALORExit(Sender: TObject);
    procedure dbedtPAG_VALOR_DESCONTOExit(Sender: TObject);
    procedure dbedtPAG_VALOR_ACRESCIMOExit(Sender: TObject);
    procedure pgcManutencaoChange(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure dbedtPAG_FORNECEDORButtonClick(Sender: TObject);
    procedure dbedtPAG_FORNECEDORExit(Sender: TObject);
    procedure dbedtPAG_FORNECEDORKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure edtCodigoPlanoContasExit(Sender: TObject);
    procedure edtCodigoPlanoContasButtonClick(Sender: TObject);
    procedure edtCodigoPlanoContasKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnIncluirPlanoContaClick(Sender: TObject);
    procedure btnAlterarPlanoContaClick(Sender: TObject);
    procedure dbedtPAG_PLANO_CONTASButtonClick(Sender: TObject);
    procedure dbedtPAG_PLANO_CONTASExit(Sender: TObject);
    procedure dbcbbPAG_TIPOExit(Sender: TObject);
    procedure btnGerarParcelasClick(Sender: TObject);
    procedure cxGridDBTableView1PAG_VALORPropertiesEditValueChanged(
      Sender: TObject);
    procedure edtDiasVencExit(Sender: TObject);
    procedure dbedtPAG_DT_VENCIMENTOExit(Sender: TObject);
    procedure edtDiasVencPropertiesChange(Sender: TObject);
    procedure btnVisualizarMovContaClick(Sender: TObject);
    procedure btnIncluirMovContaClick(Sender: TObject);
    procedure btnAlterarMovContaClick(Sender: TObject);
    procedure btnExcluirMovContaClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure AjustarControlesTela;
    procedure CarregarDadosFornecedor;
    procedure CarregarDadosPlanoContas();
    procedure AbrirManutencaoMovPlanoContas(pAcao: string);
    procedure AlimentarContas();
  public
    { Public declarations }
  end;

var
  FrmManPagamento: TFrmManPagamento;
  vPlanoContasFornecedor: Integer;

implementation

{$R *.dfm}

uses UDMPagamento, UDMFornecedor, UClassGlobal, UClassPagamento, UManFornecedor,
  UntPesquisar, UClassAuditoria, UDMAuditoria, UClassFornecedor,
  UClassPlanoContas, UDMPlanoContas, UClassCaixa, UDMCaixa, UManPlanoContas,
  UDMBase;

{ TFrmManPagamento }

procedure TFrmManPagamento.AbrirManutencaoMovPlanoContas(pAcao: string);
var
  vAberturaMovConta: TParametro;
begin
  if (pAcao <> 'I') and not(DMPagamento.fdqryLISTA_MOVIMENTO_CONTA.RecordCount > 0) then
    exit;
  try
    vAberturaMovConta.pInteger01 := DMPagamento.fdqryLISTA_MOVIMENTO_CONTAMOV_ID.AsInteger;
    vAberturaMovConta.pString01 := 'PAG';
    vAberturaMovConta.pString02 := 'MOVIMENTO REF PAG: ' + DMPagamento.fdqryTB_PAGAMENTOPAG_ID.AsString;
    vAberturaMovConta.pInteger02 := DMPagamento.fdqryTB_PAGAMENTOPAG_ID.AsInteger;
    vAberturaMovConta.pInteger03 := DMPagamento.fdqryTB_PAGAMENTOPAG_CONTA_DEBITO.AsInteger;
    vAberturaMovConta.pInteger04 := DMPagamento.fdqryTB_PAGAMENTOPAG_CONTA_CREDITO.AsInteger;
    vAberturaMovConta.pTransacao := DMPagamento.fdtrnsPagamento;
    FrmManMovimentoConta := TFrmManMovimentoConta.Create(Self, pAcao, vAberturaMovConta);
    FrmManMovimentoConta.ShowModal;
  finally
    FrmManMovimentoConta.Release;
  end;
  DMPagamento.fdqryLISTA_MOVIMENTO_CONTA.Refresh;
  UClassPagamento.CalcularValorPagamento(Acao);
end;

procedure TFrmManPagamento.AjustarControlesTela;
begin
  vPlanoContasFornecedor := 0;
  pnlDados.Enabled := True;
  pgcManutencao.ActivePage := tsDadosPrincipais;
  pnlDadosPrincipais.Enabled := ((Acao = 'I') or (Acao = 'A'));
  pnlReplicar.Enabled := ((Acao = 'I') or (Acao = 'A'));

  btnIncluirMovConta.Enabled := ((Acao = 'I') or (Acao = 'A'));
  btnAlterarMovConta.Enabled := ((Acao = 'I') or (Acao = 'A'));
  btnExcluirMovConta.Enabled := ((Acao = 'I') or (Acao = 'A'));
  edtDiasVenc.Text := IntToStr(UClassPagamento.RetornarDiasParaVencimento);

  CarregarDadosFornecedor;
  CarregarDadosPlanoContas();


  dbedtPAG_ID_ORIGEM.Visible :=  (DMPagamento.fdqryTB_PAGAMENTOPAG_ID_ORIGEM.AsInteger > 0);
  lblCodigoOrigem.Visible    :=  (DMPagamento.fdqryTB_PAGAMENTOPAG_ID_ORIGEM.AsInteger > 0);
  if ((Acao = 'I') or (Acao = 'A')) then
    dbcbbPAG_TIPO.SetFocus;

  // Se pagamento não for MANUAL
  dbedtPAG_FORNECEDOR.Enabled := (DMPagamento.fdqryTB_PAGAMENTOPAG_ORIGEM.AsString = 'MANUAL') or (DMPagamento.fdqryTB_PAGAMENTOPAG_ORIGEM.AsString = 'CARGA');
  btnCadastraFornecedor.Enabled  := dbedtPAG_FORNECEDOR.Enabled;
  btnAlterarFornecedor.Enabled   := dbedtPAG_FORNECEDOR.Enabled;

  // Habilitar aba de auditoria se Usuário tiver acesso ao formulário de Movimentação de Auditoria
  tsAuditoria.TabVisible := TGlobal.GetInstance.HabilitarFuncoesForm('act_Mov_Auditoria').pNomeAcao <> EmptyStr;
end;

procedure TFrmManPagamento.AlimentarContas;
begin
  UClassPlanoContas.AbrirConfPlanoContas;
  try
    if (DMPagamento.fdqryTB_PAGAMENTOPAG_TIPO.AsString = 'CR')  then
    begin
      if (DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CREDITO_PAGAMENTO.AsInteger > 0) then
        DMPagamento.fdqryTB_PAGAMENTOPAG_CONTA_DEBITO.AsInteger := DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CREDITO_PAGAMENTO.AsInteger;
      DMPagamento.fdqryTB_PAGAMENTOPAG_CONTA_CREDITO.AsInteger := DMPagamento.fdqryTB_PAGAMENTOPAG_PLANO_CONTAS.AsInteger;
    end
    else
    if (vPlanoContasFornecedor > 0) then
    begin
      DMPagamento.fdqryTB_PAGAMENTOPAG_CONTA_CREDITO.AsInteger := vPlanoContasFornecedor;
      DMPagamento.fdqryTB_PAGAMENTOPAG_CONTA_DEBITO.AsInteger := DMPagamento.fdqryTB_PAGAMENTOPAG_PLANO_CONTAS.AsInteger;
    end
    else
    if (DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CONTA_PAGAR.AsInteger > 0) then
    begin
      DMPagamento.fdqryTB_PAGAMENTOPAG_CONTA_CREDITO.AsInteger := DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CONTA_PAGAR.AsInteger;
      DMPagamento.fdqryTB_PAGAMENTOPAG_CONTA_DEBITO.AsInteger := DMPagamento.fdqryTB_PAGAMENTOPAG_PLANO_CONTAS.AsInteger;
    end;

    // Se for Juros conta origem recebe conta juros recebidos
    if (DMPagamento.fdqryTB_PAGAMENTOPAG_TIPO.AsString = 'JR') then
    begin
      if (DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_JUROS_PAGOS.AsInteger > 0) then
      begin
        DMPagamento.fdqryTB_PAGAMENTOPAG_PLANO_CONTAS.AsInteger := DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_JUROS_PAGOS.AsInteger;
        CarregarDadosPlanoContas;
      end;
    end
  finally
    UClassPlanoContas.FecharConfPlanoContas;
  end;
end;

procedure TFrmManPagamento.btnAlterarFornecedorClick(Sender: TObject);
var
  vAberturaFornecedor: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMPagamento.fdqryTB_PAGAMENTOPAG_FORNECEDOR.AsInteger > 0))then
    Exit;
  vAberturaFornecedor.pInteger01 := DMPagamento.fdqryTB_PAGAMENTOPAG_FORNECEDOR.AsInteger;
  try
    FrmManFornecedor := TFrmManFornecedor.Create(Self, 'A', vAberturaFornecedor);
    FrmManFornecedor.ShowModal;
  finally
    FrmManFornecedor.Release;
  end;
end;

procedure TFrmManPagamento.btnAlterarMovContaClick(Sender: TObject);
begin
  inherited;
  AbrirManutencaoMovPlanoContas('A');
end;

procedure TFrmManPagamento.btnAlterarPlanoContaClick(Sender: TObject);
var
  vAberturaMarca: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (not (DMPagamento.fdqryTB_PAGAMENTOPAG_PLANO_CONTAS.AsInteger > 0))then
      Exit;
    vAberturaMarca.pInteger01 := DMPagamento.fdqryTB_PAGAMENTOPAG_PLANO_CONTAS.AsInteger;
    try
      FrmManPlanoContas := TFrmManPlanoContas.Create(Self, 'A', vAberturaMarca);
      FrmManPlanoContas.ShowModal;
    finally
      FrmManPlanoContas.Release;
    end;
  finally
    dbedtPAG_PLANO_CONTAS.SetFocus;
  end;
end;

procedure TFrmManPagamento.btnCadastraFornecedorClick(Sender: TObject);
var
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
end;

procedure TFrmManPagamento.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' no Pagamento?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassPagamento.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPagamento.fdqryTB_PAGAMENTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPagamento.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    UClassPagamento.CalcularValorPagamento(Acao);
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Pagamento?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    if ((Acao = 'I') or (Acao = 'A')) then
      AlimentarContas;

    UClassPagamento.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPagamento.fdqryTB_PAGAMENTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPagamento.btnExcluirMovContaClick(Sender: TObject);
begin
  inherited;
  AbrirManutencaoMovPlanoContas('E');
end;

procedure TFrmManPagamento.btnGerarParcelasClick(Sender: TObject);
begin
  inherited;
  try
    if not(DMPagamento.fdqryTB_PAGAMENTOPAG_PARCELA.AsInteger > 0) then
      DMPagamento.fdqryTB_PAGAMENTOPAG_PARCELA.AsInteger := 1;
    if not(DMPagamento.fdqryTB_PAGAMENTOPAG_NR_PARCELAS.AsInteger > 0) then
      DMPagamento.fdqryTB_PAGAMENTOPAG_NR_PARCELAS.AsInteger := (DMPagamento.fdqryTB_PAGAMENTOPAG_QTDE_REPLICAR.AsInteger + 1);
    // Replicar Pagamentos
    UClassPagamento.ReplicarPagamentos;
    if (DMPagamento.fdqryLISTA_PAGAMENTO_REPLICADOS.Active) then
      DMPagamento.fdqryLISTA_PAGAMENTO_REPLICADOS.Refresh;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPagamento.fdqryTB_PAGAMENTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPagamento.btnIncluirMovContaClick(Sender: TObject);
begin
  inherited;
  AbrirManutencaoMovPlanoContas('I');
end;

procedure TFrmManPagamento.btnIncluirPlanoContaClick(Sender: TObject);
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

procedure TFrmManPagamento.btnPesquisarFornecedorClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMFornecedor.fdqryPESQUISA_FORNECEDOR, 800, 600);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Fornecedor';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMPagamento.fdqryTB_PAGAMENTOPAG_FORNECEDOR.AsInteger := DMFornecedor.fdqryPESQUISA_FORNECEDORFOR_ID.AsInteger;
      dbedtPAG_FORNECEDOR.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TFrmManPagamento.btnVisualizarMovContaClick(Sender: TObject);
begin
  inherited;
  AbrirManutencaoMovPlanoContas('V');
end;

procedure TFrmManPagamento.CarregarDadosFornecedor;
var
  vFornecedor: TFornecedor;
begin
  edtFor_Nome_RazaoSocial.Clear;
  if (dbedtPAG_FORNECEDOR.Text = EmptyStr) then
    Exit;
  vFornecedor := UClassFornecedor.RetornarDadosFornecedor(DMPagamento.fdqryTB_PAGAMENTOPAG_FORNECEDOR.AsInteger);
  try
    edtFor_Nome_RazaoSocial.Text := vFornecedor.ForRSocialNome;
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vFornecedor.ForId = 0) then
      begin
        DMPagamento.fdqryTB_PAGAMENTOPAG_FORNECEDOR.Clear;
        dbedtPAG_FORNECEDOR.SetFocus;
        raise Exception.Create('Fornecedor informado não Existe');
      end;
      if (vFornecedor.ForStatus = 'I') then
      begin
        DMPagamento.fdqryTB_PAGAMENTOPAG_FORNECEDOR.Clear;
        edtFor_Nome_RazaoSocial.Clear;
        dbedtPAG_FORNECEDOR.SetFocus;
        raise Exception.Create('Fornecedor INATIVO não pode ser informado no Pagamento.');
      end;
      vPlanoContasFornecedor := vFornecedor.ForPlanoContas;

      if (DMPagamento.fdqryTB_PAGAMENTOPAG_TIPO.AsString <> 'CR')  then
      begin
        if (vFornecedor.ForPlanoContasDesp > 0) and not(DMPagamento.fdqryTB_PAGAMENTOPAG_PLANO_CONTAS.AsInteger > 0) then
        begin
          DMPagamento.fdqryTB_PAGAMENTOPAG_PLANO_CONTAS.AsInteger := vFornecedor.ForPlanoContasDesp;
          CarregarDadosPlanoContas;
        end;
      end;

      AlimentarContas;
    end;
  finally
    FreeAndNil(vFornecedor);
  end;
end;

procedure TFrmManPagamento.CarregarDadosPlanoContas();
var
  vPlanoContas: TPlanoConta;
begin
  edtCodigoPlanoContas.Clear;
  edtDescricaoPlanoContas.Clear;

  if not(DMPagamento.fdqryTB_PAGAMENTOPAG_PLANO_CONTAS.AsInteger > 0) then
    Exit;

  vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(DMPagamento.fdqryTB_PAGAMENTOPAG_PLANO_CONTAS.AsInteger, EmptyStr);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vPlanoContas.pId = 0) then
      begin
        MessageDlg('Contas não encontrada, verifique!', mtWarning, [mbOk], 0);
        DMPagamento.fdqryTB_PAGAMENTOPAG_PLANO_CONTAS.Clear;
        edtCodigoPlanoContas.Clear;
        edtDescricaoPlanoContas.SetFocus;
        Exit;
      end;
      if (vPlanoContas.pTem_Filho = 'S') then   // Testar se não for ultimo nivel não pode ser informado
      begin
        MessageDlg('O Plano de Contas informado possui Filhos, verifique!', mtWarning, [mbOk], 0);
        if (Acao = 'I') or (Acao = 'A') then
          DMPagamento.fdqryTB_PAGAMENTOPAG_PLANO_CONTAS.Clear;
        dbedtPAG_PLANO_CONTAS.SetFocus;
        Exit;
      end;
      DMPagamento.fdqryTB_PAGAMENTOPAG_PLANO_CONTAS.AsInteger := vPlanoContas.pId;
      if (DMPagamento.fdqryTB_PAGAMENTOPAG_TIPO.AsString = 'CR')  then
      begin
        if (DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CREDITO_PAGAMENTO.AsInteger > 0) then
          DMPagamento.fdqryTB_PAGAMENTOPAG_CONTA_DEBITO.AsInteger := DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CREDITO_PAGAMENTO.AsInteger;
        DMPagamento.fdqryTB_PAGAMENTOPAG_CONTA_CREDITO.AsInteger := DMPagamento.fdqryTB_PAGAMENTOPAG_PLANO_CONTAS.AsInteger;
      end
      else
      if (vPlanoContasFornecedor > 0) then
      begin
        DMPagamento.fdqryTB_PAGAMENTOPAG_CONTA_CREDITO.AsInteger := vPlanoContasFornecedor;
        DMPagamento.fdqryTB_PAGAMENTOPAG_CONTA_DEBITO.AsInteger := DMPagamento.fdqryTB_PAGAMENTOPAG_PLANO_CONTAS.AsInteger;
      end;
      AlimentarContas;
    end;
    edtCodigoPlanoContas.Text  := vPlanoContas.pCodigo;
    edtDescricaoPlanoContas.Text := vPlanoContas.pDescricao;
  finally
//    FreeAndNil(vPlanoContas);
  end;
end;

procedure TFrmManPagamento.cxGridDBTableView1PAG_VALORPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  DMPagamento.fdqryLISTA_PAGAMENTO_REPLICADOS.Refresh;
end;

procedure TFrmManPagamento.dbcbbPAG_TIPOExit(Sender: TObject);
begin
  inherited;
  AlimentarContas;
end;

procedure TFrmManPagamento.dbedtPAG_DT_VENCIMENTOExit(Sender: TObject);
begin
  inherited;
  edtDiasVenc.Text := IntToStr(UClassPagamento.RetornarDiasParaVencimento);
end;

procedure TFrmManPagamento.dbedtPAG_FORNECEDORButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassFornecedor.RetornaQueryPesquisa, 900, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Fornecedores';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMPagamento.fdqryTB_PAGAMENTOPAG_FORNECEDOR.AsInteger := DMFornecedor.fdqryPESQUISA_FORNECEDORFOR_ID.AsInteger;
        CarregarDadosFornecedor;
      end;
    finally
      FrmPesquisar.Release;
      UClassFornecedor.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPagamento.fdqryTB_PAGAMENTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPagamento.dbedtPAG_FORNECEDORExit(Sender: TObject);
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

procedure TFrmManPagamento.dbedtPAG_FORNECEDORKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtPAG_FORNECEDOR.text = EmptyStr) then
    dbedtPAG_FORNECEDORButtonClick(self);
end;

procedure TFrmManPagamento.dbedtPAG_PLANO_CONTASButtonClick(Sender: TObject);
begin
  inherited;
  try
    UClassPlanoContas.AbrirQueryPesquisa(EmptyStr, 'S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMPagamento.fdqryTB_PAGAMENTOPAG_PLANO_CONTAS.AsInteger := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsInteger;
      CarregarDadosPlanoContas;
      dbedtPAG_PLANO_CONTAS.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;

procedure TFrmManPagamento.dbedtPAG_PLANO_CONTASExit(Sender: TObject);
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

procedure TFrmManPagamento.dbedtPAG_VALORExit(Sender: TObject);
begin
  inherited;
  UClassPagamento.CalcularValorPagamento(Acao);
end;

procedure TFrmManPagamento.dbedtPAG_VALOR_ACRESCIMOExit(Sender: TObject);
begin
  inherited;
  UClassPagamento.CalcularValorPagamento(Acao);
end;

procedure TFrmManPagamento.dbedtPAG_VALOR_DESCONTOExit(Sender: TObject);
begin
  inherited;
  UClassPagamento.CalcularValorPagamento(Acao);
end;

procedure TFrmManPagamento.edtCodigoPlanoContasButtonClick(Sender: TObject);
var
  vTipo: string;
begin
  inherited;
  try
    if (DMPagamento.fdqryTB_PAGAMENTOPAG_TIPO.AsString = 'CR') then
      vTipo := 'R'
    else
      vTipo := 'D';
    UClassPlanoContas.AbrirQueryPesquisa(vTipo, 'S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMPagamento.fdqryTB_PAGAMENTOPAG_PLANO_CONTAS.AsInteger := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsInteger;
      edtCodigoPlanoContas.Text := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_CODIGO.AsString;
      CarregarDadosPlanoContas();
      edtCodigoPlanoContas.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;

procedure TFrmManPagamento.edtCodigoPlanoContasExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosPlanoContas();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPagamento.fdqryTB_PAGAMENTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPagamento.edtCodigoPlanoContasKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (edtCodigoPlanoContas.Text = EmptyStr) then
    edtCodigoPlanoContasButtonClick(sender);
end;

procedure TFrmManPagamento.edtDiasVencExit(Sender: TObject);
begin
  inherited;
  UClassPagamento.CalcularDataVencimento(StrToIntDef(edtDiasVenc.Text, 0));
end;

procedure TFrmManPagamento.edtDiasVencPropertiesChange(Sender: TObject);
begin
  inherited;
  if (StrToIntDef(edtDiasVenc.Text, 0) < 0) then
    edtDiasVenc.Style.Font.Color := clRed
  else
    edtDiasVenc.Style.Font.Color := clBlack;
end;

procedure TFrmManPagamento.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if (DMAuditoria.fdqryAUDITORIA_REGISTRO.Active) then
    DMAuditoria.fdqryAUDITORIA_REGISTRO.Close;
end;

procedure TFrmManPagamento.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (pgcManutencao.ActivePage = tsPlanoContas) then
  begin
    if (Key = VK_F2) and (btnIncluirMovConta.Enabled) then
      btnIncluirMovConta.Click
    else
    if (Key = VK_F3) and (btnAlterarMovConta.Enabled)then
      btnAlterarMovConta.Click
    else
    if (Key = VK_F4) and (btnVisualizarMovConta.Enabled) then
      btnVisualizarMovConta.Click
    else
    if (Key = VK_F10) and (btnExcluirMovConta.Enabled) then
      btnExcluirMovConta.Click
  end
end;

procedure TFrmManPagamento.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassPagamento.IniciarCadastro(Acao, ParametroAbertura);
    AjustarControlesTela();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPagamento.fdqryTB_PAGAMENTO), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TFrmManPagamento.pgcManutencaoChange(Sender: TObject);
begin
  inherited;
  if (pgcManutencao.ActivePage = tsAuditoria) then
  begin
    // Abrir Query Auditoria
    UClassAuditoria.AbrirQueryAuditoriaRegistro('TB_PAGAMENTO', DMPagamento.fdqryTB_PAGAMENTOPAG_ID.AsString, DMPagamento.fdtrnsPagamento);
  end
  else
  if (pgcManutencao.ActivePage = tsReplicar) then
  begin
    try
      if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
        raise Exception.Create(mensagem);
      if ((Acao = 'I') or (Acao = 'A')) and not(DMPagamento.fdqryTB_PAGAMENTOPAG_QTDE_REPLICAR.AsInteger > 0) then
        DMPagamento.fdqryTB_PAGAMENTOPAG_QTDE_REPLICAR.AsInteger := (DMPagamento.fdqryTB_PAGAMENTOPAG_NR_PARCELAS.AsInteger - DMPagamento.fdqryTB_PAGAMENTOPAG_PARCELA.AsInteger);
      UClassPagamento.AbrirQueryReplicados;
    except
      on E : Exception do
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPagamento.fdqryTB_PAGAMENTO), mtWarning, [mbOK], 0);
      end;
    end;
  end;
end;

function TFrmManPagamento.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DOCUMENTO', dbedtPAG_DOCUMENTO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPAG_DOCUMENTO.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'FORNECEDOR', dbedtPAG_FORNECEDOR.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPAG_FORNECEDOR.SetFocus;
    Result := False;
    Exit;
  end;
  if (DMPagamento.fdqryTB_PAGAMENTOPAG_DT_EMISSAO.AsDateTime > getDate) then
  begin
    mensagem := 'Data de Emissão não pode ser maior que Data Atual! - VERIFIQUE';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPAG_DT_EMISSAO.SetFocus;
    Result := False;
    Exit;
  end;
  if (DMPagamento.fdqryTB_PAGAMENTOFC_VALOR_TOTAL.AsFloat <= 0) then
  begin
    mensagem := 'O VALOR TOTAL do Pagamento não pode ser menor ou igual a zero! - VERIFIQUE';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPAG_VALOR.SetFocus;
    Result := False;
    Exit;
  end;
  if (Acao = 'A') and (DMPagamento.fdqryTB_PAGAMENTOVALOR_ABERTO.AsFloat <= 0) then
  begin
    mensagem := 'O VALOR ABERTO do Pagamento não pode ser menor ou igual a zero! - VERIFIQUE';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPAG_VALOR.SetFocus;
    Result := False;
    Exit;
  end;
  if (DMPagamento.fdqryTB_PAGAMENTOFC_TOTAL_PLANO_CONTAS.AsCurrency > 0) and
     (DMPagamento.fdqryTB_PAGAMENTOFC_TOTAL_PLANO_CONTAS.AsCurrency <> DMPagamento.fdqryTB_PAGAMENTOFC_VALOR_TOTAL.AsCurrency) then
  begin
    mensagem := 'Total de Plano de Contas lançado diferente do Total do pagamento - VERIFIQUE';
    pgcManutencao.ActivePage := tsPlanoContas;
    Result := False;
    Exit;
  end;

  Result := True;
end;

end.
