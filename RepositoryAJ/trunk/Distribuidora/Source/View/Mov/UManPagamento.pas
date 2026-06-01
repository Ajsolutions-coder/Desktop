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
  dxSkinscxPCPainter, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinWXI, dxUIAClasses, Vcl.Menus, dxDateRanges,
  dxScrollbarAnnotations, cxButtons, dxBarBuiltInMenu, cxPC;

type
  TFrmManPagamento = class(TFrmManPadrao)
    tsMovPagamento: TcxTabSheet;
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
    Label17: TLabel;
    dbtxtPAG_DT_LANCAMENTO: TDBText;
    dbedtPAG_ID: TcxDBTextEdit;
    dbcbbPAG_STATUS: TJvDBComboBox;
    dbcbbPAG_TIPO: TJvDBComboBox;
    dbedtPAG_DOCUMENTO: TcxDBTextEdit;
    dbedtPAG_DT_EMISSAO: TJvDBDateEdit;
    dbedtPAG_DT_VENCIMENTO: TJvDBDateEdit;
    dbedtPAG_ID_ORIGEM: TcxDBTextEdit;
    cxgrdCadastroDBTableView1PIT_ACAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PIT_VALOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PIT_HISTORICO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PIT_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PIT_ORIGEM_MOVIMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PIT_ORIGEM_NUMERO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PIT_USUARIO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PIT_DT_ACAO: TcxGridDBColumn;
    tsAuditoria: TcxTabSheet;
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
    cxgrdbclmnCadastroDBTableView1PIT_ESPECIE_MOEDA: TcxGridDBColumn;
    tsPlanoContas: TcxTabSheet;
    pnlPlanoContas: TPanel;
    Label83: TLabel;
    Label84: TLabel;
    Label85: TLabel;
    Label86: TLabel;
    Label87: TLabel;
    Label88: TLabel;
    edtDescContaDebito: TcxTextEdit;
    dbedtPAG_CONTA_DEBITO: TJvDBComboEdit;
    edtCodContaDebito: TcxTextEdit;
    edtDescContaCredito: TcxTextEdit;
    dbedtPAG_CONTA_CREDITO: TJvDBComboEdit;
    edtCodContaCredito: TcxTextEdit;
    Label18: TLabel;
    Label19: TLabel;
    dbedtPAG_PLANO_CONTAS: TJvDBComboEdit;
    edtCodigoPlanoContas: TcxTextEdit;
    tsReplicar: TcxTabSheet;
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
    cxGridDBTableView1PAG_VALOR: TcxGridDBColumn;
    Label24: TLabel;
    dbedtPAG_PARCELA: TcxDBTextEdit;
    dbedtPAG_NR_PARCELAS: TcxDBTextEdit;
    lblHifem: TLabel;
    cxGridDBTableView1PARCELA: TcxGridDBColumn;
    dbedtPAG_ORIGEM: TcxDBTextEdit;
    dbcbbPAG_STATUS_DUPLICATA: TJvDBComboBox;
    Label25: TLabel;
    pnlTopo: TPanel;
    btnGerarParcelas: TcxButton;
    Label20: TLabel;
    Label23: TLabel;
    dbedtPAG_QTDE_REPLICAR: TJvDBCalcEdit;
    dbedtPAG_INTERVALO_DIAS: TJvDBCalcEdit;
    pnlValoresRec: TPanel;
    grpValores: TGroupBox;
    lbl13: TLabel;
    lbl14: TLabel;
    lbl15: TLabel;
    lbl16: TLabel;
    lbl18: TLabel;
    lbl22: TLabel;
    lbl23: TLabel;
    lbl8: TLabel;
    dbedtPAG_VALOR: TJvDBCalcEdit;
    dbedtFC_VALOR_TOTAL: TJvDBCalcEdit;
    dbedtVALOR_ABERTO: TJvDBCalcEdit;
    dbedtPAG_VALOR_ACRESCIMO: TJvDBCalcEdit;
    dbedtPAG_VALOR_DESCONTO: TJvDBCalcEdit;
    dbedtVALOR_JUROS: TJvDBCalcEdit;
    dbedtPAG_VALOR_MULTA: TJvDBCalcEdit;
    dbedtPAG_VALOR_JUROS: TJvDBCalcEdit;
    grpMulta: TGroupBox;
    lbl25: TLabel;
    lbl36: TLabel;
    dbedtREC_MULTA: TJvDBCalcEdit;
    dbcbbREC_TIPO_MULTA: TJvDBComboBox;
    grpJuros: TGroupBox;
    lbl38: TLabel;
    Label28: TLabel;
    dbcbbPAG_TIPO_JUROS: TJvDBComboBox;
    dbedtPAG_JUROS: TJvDBCalcEdit;
    GroupBox1: TGroupBox;
    dbmmoPAG_OBSERVACAO: TcxDBMemo;
    grpOpcoes: TGroupBox;
    pnlObsEsq: TPanel;
    dbchkREC_SISTEMA: TcxDBCheckBox;
    dbchkREC_COBRAR_JUROS: TcxDBCheckBox;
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
    procedure dbedtPAG_CONTA_DEBITOExit(Sender: TObject);
    procedure dbedtPAG_CONTA_CREDITOExit(Sender: TObject);
    procedure dbedtPAG_CONTA_DEBITOButtonClick(Sender: TObject);
    procedure dbedtPAG_CONTA_CREDITOButtonClick(Sender: TObject);
    procedure btnGerarParcelasClick(Sender: TObject);
    procedure cxGridDBTableView1PAG_VALORPropertiesEditValueChanged(
      Sender: TObject);
    procedure dbcbbREC_TIPO_MULTAExit(Sender: TObject);
    procedure dbchkREC_COBRAR_JUROSClick(Sender: TObject);
    procedure dbedtREC_MULTAExit(Sender: TObject);
    procedure dbcbbPAG_TIPO_JUROSExit(Sender: TObject);
    procedure dbedtPAG_JUROSExit(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure AjustarControlesTela;
    procedure CarregarDadosFornecedor;
    procedure CarregarDadosPlanoContas();
    procedure CarregarDadosContaDebito;
    procedure CarregarDadosContaCredito;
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

procedure TFrmManPagamento.AjustarControlesTela;
begin
  vPlanoContasFornecedor := 0;
  pnlDados.Enabled := True;
  pgcManutencao.ActivePage := tsDadosPrincipais;
  pnlDadosPrincipais.Enabled := ((Acao = 'I') or (Acao = 'A'));
  pnlReplicar.Enabled := ((Acao = 'I') or (Acao = 'A'));

  pnlPlanoContas.Enabled := ((Acao = 'I') or (Acao = 'A'));

  CarregarDadosFornecedor;
  CarregarDadosPlanoContas();

  dbedtPAG_CONTA_DEBITO.Enabled  := False;
  dbedtPAG_CONTA_CREDITO.Enabled := False;

  dbedtPAG_ID_ORIGEM.Enabled := False; //(DMPagamento.fdqryTB_PAGAMENTOPAG_ID_ORIGEM.AsInteger > 0);
  //lblCodigoOrigem.Visible    :=  (DMPagamento.fdqryTB_PAGAMENTOPAG_ID_ORIGEM.AsInteger > 0);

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
  if (DMPagamento.fdqryTB_PAGAMENTOPAG_TIPO.AsString = 'CR')  then
  begin
    if (TGlobal.GetInstance.EmpcContaCreditoForn > 0) then
      DMPagamento.fdqryTB_PAGAMENTOPAG_CONTA_DEBITO.AsInteger := TGlobal.GetInstance.EmpcContaCreditoForn;
    DMPagamento.fdqryTB_PAGAMENTOPAG_CONTA_CREDITO.AsInteger := DMPagamento.fdqryTB_PAGAMENTOPAG_PLANO_CONTAS.AsInteger;
  end
  else
  if (vPlanoContasFornecedor > 0) then
  begin
    DMPagamento.fdqryTB_PAGAMENTOPAG_CONTA_CREDITO.AsInteger := vPlanoContasFornecedor;
    DMPagamento.fdqryTB_PAGAMENTOPAG_CONTA_DEBITO.AsInteger := DMPagamento.fdqryTB_PAGAMENTOPAG_PLANO_CONTAS.AsInteger;
  end
  else
  if (TGlobal.GetInstance.EmpcPagPlanoContas > 0) then
  begin
    DMPagamento.fdqryTB_PAGAMENTOPAG_CONTA_CREDITO.AsInteger := TGlobal.GetInstance.EmpcPagPlanoContas;
    DMPagamento.fdqryTB_PAGAMENTOPAG_CONTA_DEBITO.AsInteger := DMPagamento.fdqryTB_PAGAMENTOPAG_PLANO_CONTAS.AsInteger;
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
  // Comita Transação Fornecedor para gravar no banco
  // e não dar erro de chave estrangeira ao gravar Pagamento
  if (DMFornecedor.fdtrnsFornecedor.Active) then
    DMFornecedor.fdtrnsFornecedor.CommitRetaining;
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
    if ((Acao = 'I') or (Acao = 'A')) then
      UClassPagamento.CalcularValorPagamento(Acao);

    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);

    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Pagamento?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassPagamento.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPagamento.fdqryTB_PAGAMENTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPagamento.btnGerarParcelasClick(Sender: TObject);
begin
  inherited;
  try
    if not (DMPagamento.fdqryTB_PAGAMENTOPAG_PARCELA.AsInteger > 0) then
      DMPagamento.fdqryTB_PAGAMENTOPAG_PARCELA.AsInteger := 1;

    if not (DMPagamento.fdqryTB_PAGAMENTOPAG_NR_PARCELAS.AsInteger > 0) then
      DMPagamento.fdqryTB_PAGAMENTOPAG_NR_PARCELAS.AsInteger := DMPagamento.fdqryTB_PAGAMENTOPAG_QTDE_REPLICAR.AsInteger + 1;

    if DMPagamento.fdqryTB_PAGAMENTO.State in [dsInsert, dsEdit] then
    begin
      DMPagamento.fdqryTB_PAGAMENTO.Post;
      DMPagamento.fdqryTB_PAGAMENTO.Edit;
    end;

    UClassPagamento.ReplicarPagamentos(ParametroAbertura.pTransacao);

    if DMPagamento.fdtrnsPagamento.Active then
      DMPagamento.fdtrnsPagamento.CommitRetaining;

    DMPagamento.fdqryLISTA_PAGAMENTO_REPLICADOS.Refresh;

    if not DMPagamento.fdqryLISTA_PAGAMENTO_REPLICADOS.IsEmpty then
      DMPagamento.fdqryLISTA_PAGAMENTO_REPLICADOS.Last;

  except
    on E: Exception do
    begin
      MessageDlg(
        TGlobal.GetInstance.TraduzirErro(E.Message, DMPagamento.fdqryTB_PAGAMENTO),
        mtWarning,
        [mbOK],
        0
      );
    end;
  end;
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

procedure TFrmManPagamento.CarregarDadosContaCredito;
var
  vPlanoContas: TPlanoConta;
begin
  edtCodContaCredito.Clear;
  edtDescContaCredito.Clear;
  if not(DMPagamento.fdqryTB_PAGAMENTOPAG_CONTA_CREDITO.AsInteger > 0) then
    Exit;

  vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(DMPagamento.fdqryTB_PAGAMENTOPAG_CONTA_CREDITO.AsInteger, EmptyStr);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vPlanoContas.pId = 0) then
      begin
        MessageDlg('Contas não encontrada, verifique!', mtWarning, [mbOk], 0);
        DMPagamento.fdqryTB_PAGAMENTOPAG_CONTA_CREDITO.Clear;
        dbedtPAG_CONTA_CREDITO.SetFocus;
        Exit;
      end;
      if (vPlanoContas.pTem_Filho = 'S') then   // Testar se não for ultimo nivel não pode ser informado
      begin
        MessageDlg('O Plano de Contas informado possui Filhos, verifique!', mtWarning, [mbOk], 0);
        if (Acao = 'I') or (Acao = 'A') then
          DMPagamento.fdqryTB_PAGAMENTOPAG_CONTA_CREDITO.Clear;
        dbedtPAG_CONTA_CREDITO.SetFocus;
        Exit;
      end;
      DMPagamento.fdqryTB_PAGAMENTOPAG_CONTA_CREDITO.AsInteger := vPlanoContas.pId;
    end;
    edtCodContaCredito.Text  := vPlanoContas.pCodigo;
    edtDescContaCredito.Text := vPlanoContas.pDescricao;
  finally
//    FreeAndNil(vPlanoContas);
  end;
end;

procedure TFrmManPagamento.CarregarDadosContaDebito;
var
  vPlanoContas: TPlanoConta;
begin
  edtCodContaDebito.Clear;
  edtDescContaDebito.Clear;
  if not(DMPagamento.fdqryTB_PAGAMENTOPAG_CONTA_DEBITO.AsInteger > 0) then
    Exit;

  vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(DMPagamento.fdqryTB_PAGAMENTOPAG_CONTA_DEBITO.AsInteger, EmptyStr);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vPlanoContas.pId = 0) then
      begin
        MessageDlg('Contas não encontrada, verifique!', mtWarning, [mbOk], 0);
        DMPagamento.fdqryTB_PAGAMENTOPAG_CONTA_DEBITO.Clear;
        dbedtPAG_CONTA_DEBITO.SetFocus;
        Exit;
      end;
      if (vPlanoContas.pTem_Filho = 'S') then   // Testar se não for ultimo nivel não pode ser informado
      begin
        MessageDlg('O Plano de Contas informado possui Filhos, verifique!', mtWarning, [mbOk], 0);
        if (Acao = 'I') or (Acao = 'A') then
          DMPagamento.fdqryTB_PAGAMENTOPAG_CONTA_DEBITO.Clear;
        dbedtPAG_CONTA_DEBITO.SetFocus;
        Exit;
      end;
      DMPagamento.fdqryTB_PAGAMENTOPAG_CONTA_DEBITO.AsInteger := vPlanoContas.pId;
    end;
    edtCodContaDebito.Text  := vPlanoContas.pCodigo;
    edtDescContaDebito.Text := vPlanoContas.pDescricao;
  finally
//    FreeAndNil(vPlanoContas);
  end;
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

      //alimento o plano de contas
      if (TGlobal.GetInstance.EmpcPagPlanoContas > 0) then
        DMPagamento.fdqryTB_PAGAMENTOPAG_PLANO_CONTAS.AsInteger := TGlobal.GetInstance.EmpcPagPlanoContas;

      if (vFornecedor.ForPlanoContas > 0) then
        DMPagamento.fdqryTB_PAGAMENTOPAG_PLANO_CONTAS.AsInteger := vFornecedor.ForPlanoContas;

      CarregarDadosPlanoContas;

      //alimento a aba do plano de contas
      if (vFornecedor.ForPlanoContas > 0) then
        vPlanoContasFornecedor := vFornecedor.ForPlanoContas;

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

procedure TFrmManPagamento.dbcbbPAG_TIPO_JUROSExit(Sender: TObject);
begin
  inherited;
  UClassPagamento.CalcularValorPagamento(Acao);
end;

procedure TFrmManPagamento.dbcbbREC_TIPO_MULTAExit(Sender: TObject);
begin
  inherited;
  UClassPagamento.CalcularValorPagamento(Acao);
end;

procedure TFrmManPagamento.dbchkREC_COBRAR_JUROSClick(Sender: TObject);
begin
  inherited;
  UClassPagamento.CalcularValorPagamento(Acao);
end;

procedure TFrmManPagamento.dbedtPAG_CONTA_CREDITOButtonClick(Sender: TObject);
begin
  inherited;
  try
    UClassPlanoContas.AbrirQueryPesquisa(EmptyStr, 'S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMPagamento.fdqryTB_PAGAMENTOPAG_CONTA_CREDITO.AsInteger := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsInteger;
      CarregarDadosContaCredito;
      dbedtPAG_CONTA_CREDITO.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;

procedure TFrmManPagamento.dbedtPAG_CONTA_CREDITOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosContaCredito;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPagamento.fdqryTB_PAGAMENTO), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TFrmManPagamento.dbedtPAG_CONTA_DEBITOButtonClick(Sender: TObject);
begin
  inherited;
  try
    UClassPlanoContas.AbrirQueryPesquisa(EmptyStr, 'S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMPagamento.fdqryTB_PAGAMENTOPAG_CONTA_DEBITO.AsInteger := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsInteger;
      CarregarDadosContaDebito;
      dbedtPAG_CONTA_DEBITO.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;

procedure TFrmManPagamento.dbedtPAG_CONTA_DEBITOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosContaDebito;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPagamento.fdqryTB_PAGAMENTO), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TFrmManPagamento.dbedtPAG_FORNECEDORButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassFornecedor.RetornaQueryPesquisa, 800, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Fornecedores';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMPagamento.fdqryTB_PAGAMENTOPAG_FORNECEDOR.AsInteger := UClassFornecedor.RetornaQueryPesquisa.FieldByName('FOR_ID').AsInteger;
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

procedure TFrmManPagamento.dbedtPAG_JUROSExit(Sender: TObject);
begin
  inherited;
  UClassPagamento.CalcularValorPagamento(Acao);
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

procedure TFrmManPagamento.dbedtREC_MULTAExit(Sender: TObject);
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

procedure TFrmManPagamento.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if (DMAuditoria.fdqryAUDITORIA_REGISTRO.Active) then
    DMAuditoria.fdqryAUDITORIA_REGISTRO.Close;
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
  if (pgcManutencao.ActivePage.Name = 'tsAuditoria') then
  begin
    // Abrir Query Auditoria
    UClassAuditoria.AbrirQueryAuditoriaRegistro('TB_PAGAMENTO', DMPagamento.fdqryTB_PAGAMENTOPAG_ID.AsString, DMPagamento.fdtrnsPagamento);
  end
  else
  if (pgcManutencao.ActivePage.Name = 'tsPlanoContas') then
  begin
    CarregarDadosContaDebito;
    CarregarDadosContaCredito;
  end
  else
  if (pgcManutencao.ActivePage.Name = 'tsReplicar') then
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
  if (TGlobal.GetInstance.EmpcObrigarPlanoContas = 'S') then
  begin
    if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'PLANO CONTAS ORIGEM', dbedtPAG_PLANO_CONTAS.Text)) then
    begin
      pgcManutencao.ActivePage := tsDadosPrincipais;
      dbedtPAG_PLANO_CONTAS.SetFocus;
      Result := False;
      Exit;
    end;
  end;
  if (UClassPagamento.VerificarDuplicidadePagamento(Acao,
                                                    DMPagamento.fdqryTB_PAGAMENTOPAG_DOCUMENTO.AsString,
                                                    DMPagamento.fdqryTB_PAGAMENTOPAG_PARCELA.AsString,
                                                    DMPagamento.fdqryTB_PAGAMENTOPAG_FORNECEDOR.AsInteger) > 0)
  then
  begin
    mensagem := 'NÚMERO DO DOCUMENTO já existe! - VERIFIQUE';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPAG_DOCUMENTO.SetFocus;
    Result := False;
    Exit;
  end;

  Result := True;
end;

end.
