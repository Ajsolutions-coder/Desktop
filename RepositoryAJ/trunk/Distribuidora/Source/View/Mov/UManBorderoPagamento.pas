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
  dxSkinOffice2013LightGray, FireDAC.Comp.Client, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinWXI, dxUIAClasses, Vcl.Menus, dxDateRanges,
  dxScrollbarAnnotations, cxButtons, cxPC, dxBarBuiltInMenu;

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
    pgcItens: TcxPageControl;
    tsPagamentos: TcxTabSheet;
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
    tsChequeEmitido: TcxTabSheet;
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
    tsChequeRecebido: TcxTabSheet;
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
    tsTransfBancaria: TcxTabSheet;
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
    tsMovimentoPlanoContas: TcxTabSheet;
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
    tsPlanoContas: TcxTabSheet;
    pnl2: TPanel;
    grp1: TGroupBox;
    lbl2: TLabel;
    lbl3: TLabel;
    lbl4: TLabel;
    lbl5: TLabel;
    lbl6: TLabel;
    lbl7: TLabel;
    lbl8: TLabel;
    lbl9: TLabel;
    edtDescContaCheque: TcxTextEdit;
    dbedtBDP_PAG_PLANO_CONTAS_CHEQUE: TJvDBComboEdit;
    edtCodContaCheque: TcxTextEdit;
    edtDescContaTransf: TcxTextEdit;
    dbedtBDP_PAG_PLANO_CONTAS_TRANSF: TJvDBComboEdit;
    edtCodContaTransf: TcxTextEdit;
    edtDescContaDinheiro: TcxTextEdit;
    dbedtBDP_PAG_PLANO_CONTAS_DINHEIRO: TJvDBComboEdit;
    edtCodContaDinheiro: TcxTextEdit;
    edtDescContaCartao: TcxTextEdit;
    dbedtBDP_PAG_PLANO_CONTAS_CARTAO: TJvDBComboEdit;
    edtCodContaCartao: TcxTextEdit;
    Label22: TLabel;
    dbedtBDP_PAG_PLANO_CONTAS_CARTAO_DEB: TJvDBComboEdit;
    cxTextEdit1: TcxTextEdit;
    cxTextEdit2: TcxTextEdit;
    Label23: TLabel;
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
    procedure dbedtBDP_PAG_PLANO_CONTAS_DINHEIROExit(Sender: TObject);
    procedure dbedtBDP_PAG_PLANO_CONTAS_CHEQUEExit(Sender: TObject);
    procedure dbedtBDP_PAG_PLANO_CONTAS_TRANSFExit(Sender: TObject);
    procedure dbedtBDP_PAG_PLANO_CONTAS_CARTAOExit(Sender: TObject);
    procedure dbedtBDP_PAG_PLANO_CONTAS_DINHEIROButtonClick(Sender: TObject);
    procedure dbedtBDP_PAG_PLANO_CONTAS_CHEQUEButtonClick(Sender: TObject);
    procedure dbedtBDP_PAG_PLANO_CONTAS_TRANSFButtonClick(Sender: TObject);
    procedure dbedtBDP_PAG_PLANO_CONTAS_CARTAOButtonClick(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure AjustarControlesTela(pSituacao: String);
    procedure CarregarDadosFornecedor;
    procedure CarregarDadosCaixa;
    procedure AbrirFormularioMovimentacaoConta;

    procedure CarregarDadosContaDinheiro();
    procedure CarregarDadosContaCheque();
    procedure CarregarDadosContaTransferencia();
    procedure CarregarDadosContaCartao();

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
  UDMCaixa, UDMFornecedor, UDMContaBancaria, UClassPlanoContas, UDMPlanoContas;

{ TFrmManBorderoPagamento }

procedure TFrmManBorderoPagamento.AbrirFormularioMovimentacaoConta;
var
  vAberturaMov: TParametro;
begin
  if (DMBorderoPagamento.fdqryBORDERO_PAGAMENTO_CONFIGBPC_LOCAL_PLANO_CONTAS.AsString = 'B') and
     not (DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_PAG_PLANO_CONTAS_TRANSF.AsInteger > 0)
  then
  begin
    MessageDlg('Plano de Contas não informado.', mtWarning, [mbOK], 0);
    pgcItens.ActivePage := tsPlanoContas;
    dbedtBDP_PAG_PLANO_CONTAS_TRANSF.SetFocus;
    Exit;
  end;

  if (DMBorderoPagamento.fdqryLISTA_CONTA_BANCARIA_MOV.RecordCount = 0) and (vAcaoMov <> 'I') then
    Exit;

  InitParametro(vAberturaMov);

  try
    vAberturaMov.pTransacao := DMBorderoPagamento.fdtrnsBorderoPagamento;

    if vAcaoMov = 'I' then
      vAberturaMov.pInteger01 := 0
    else
      vAberturaMov.pInteger01 := DMBorderoPagamento.fdqryLISTA_CONTA_BANCARIA_MOVCBCM_ID.AsInteger;

    vAberturaMov.pInteger02 := DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_ID.AsInteger;
    vAberturaMov.pInteger03 := 0;
    vAberturaMov.pInteger04 := DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_FORNECEDOR.AsInteger;

    if DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_CONTA.AsInteger > 0 then
      vAberturaMov.pInteger05 := DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_CONTA.AsInteger
    else
      vAberturaMov.pInteger05 := 0;

    vAberturaMov.pString01 := 'BD.PAG';
    vAberturaMov.pString02 := 'D';
    vAberturaMov.pString03 := 'DEBITO REF BR.PAG:' + DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_ID.AsString;

    FrmManMovimentoContaBancaria := TFrmManMovimentoContaBancaria.Create(Self, vAcaoMov, vAberturaMov);
    try
      FrmManMovimentoContaBancaria.ShowModal;
    finally
      FreeAndNil(FrmManMovimentoContaBancaria);
    end;

    // Garante que a transação do borderô enxergue o movimento lançado
    if DMBorderoPagamento.fdtrnsBorderoPagamento.Active then
      DMBorderoPagamento.fdtrnsBorderoPagamento.CommitRetaining;

    // Não use Refresh aqui. Fecha e abre para buscar registro novo.
    DMBorderoPagamento.fdqryLISTA_CONTA_BANCARIA_MOV.Close;
    UClassBorderoPagamento.AbrirQueryMovBancaria(ParametroAbertura);

    UClassBorderoPagamento.CalcularValorBordero(Acao);

    AjustarControlesTela('CONF.CABECALHO');

    if DMBorderoPagamento.fdqryLISTA_CONTA_BANCARIA_MOV.Active and
       not DMBorderoPagamento.fdqryLISTA_CONTA_BANCARIA_MOV.IsEmpty
    then
      DMBorderoPagamento.fdqryLISTA_CONTA_BANCARIA_MOV.Last;

    cxgrdMovBancaria.SetFocus;

  except
    on E: Exception do
    begin
      MessageDlg(
        TGlobal.GetInstance.TraduzirErro(E.Message, nil),
        mtWarning,
        [mbOK],
        0
      );
    end;
  end;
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
  btnAlterarChequeEmi.Enabled    := (Acao = 'I') or (Acao = 'A');
  btnExcluirChequeEmi.Enabled    := (Acao = 'I') or (Acao = 'A');

  // Habilitar Botoes Manutenção Mov Bancaria
  btnIncluirContaMov.Enabled    := (Acao = 'I') or (Acao = 'A');
  btnAlterarContaMov.Enabled    := (Acao = 'I') or (Acao = 'A');
  btnExcluirContaMov.Enabled    := (Acao = 'I') or (Acao = 'A');

  // Habilitar Group Pagar Em
  grpPagar.Enabled := (Acao = 'I') or (Acao = 'A');

  CarregarDadosFornecedor;
  CarregarDadosCaixa;
  CarregarDadosContaDinheiro;
  CarregarDadosContaCheque;
  CarregarDadosContaTransferencia;
  CarregarDadosContaCartao;

  tsPlanoContas.TabVisible := (DMBorderoPagamento.fdqryBORDERO_PAGAMENTO_CONFIGBPC_LOCAL_PLANO_CONTAS.AsString = 'B'); //(TGlobal.GetInstance.EmpcTipoPlanoContas = 'R');

  if (pSituacao = 'SHOW') then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    pgcItens.ActivePage := tsPagamentos;

    //if (TGlobal.GetInstance.EmpcTipoPlanoContas <> 'R') then
    if (DMBorderoPagamento.fdqryBORDERO_PAGAMENTO_CONFIGBPC_LOCAL_PLANO_CONTAS.AsString <> 'B') then
      pgcItens.ActivePage := tsPagamentos
    else
    begin
      if (Acao = 'I') then
        pgcItens.ActivePage := tsPlanoContas
      else
        pgcItens.ActivePage := tsPagamentos;
    end;

    if (Acao = 'I') then dbedtBDP_FORNECEDOR.SetFocus;
    if (Acao = 'A') then dbedtBDP_VALOR_PAGO_DINHEIRO.SetFocus;
  end;

  if (pSituacao = 'CONF.CABECALHO') then
  begin
    pnlCabecalho.Enabled := ((DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_ITEM.RecordCount = 0)
                             and (DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_CHEQUE.RecordCount = 0));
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
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);

    //if (TGlobal.GetInstance.EmpcTipoPlanoContas = 'R') then
    if (DMBorderoPagamento.fdqryBORDERO_PAGAMENTO_CONFIGBPC_LOCAL_PLANO_CONTAS.AsString = 'B') then
    begin
      if ((DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_PAG_PLANO_CONTAS_DINHEIRO.AsInteger > 0) and
         not(DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_VALOR_PAGO_DINHEIRO.AsCurrency > 0))
      then
      begin
        pgcItens.ActivePage := tsPagamentos;
        dbedtBDP_VALOR_PAGO_DINHEIRO.SetFocus;
        raise Exception.Create('Informe o valor de DINHEIRO.');
      end;

      if ((DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_PAG_PLANO_CONTAS_DINHEIRO.AsInteger = 0) and
         (DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_VALOR_PAGO_DINHEIRO.AsCurrency > 0))
      then
      begin
        pgcItens.ActivePage := tsPlanoContas;
        dbedtBDP_PAG_PLANO_CONTAS_DINHEIRO.SetFocus;
        raise Exception.Create('Informe o PLANO DE CONTAS DINHEIRO.');
      end;

      if ((DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_PAG_PLANO_CONTAS_CARTAO.AsInteger > 0) and
         not(DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_VALOR_PAGO_CARTAO.AsCurrency > 0))
      then
      begin
        pgcItens.ActivePage := tsPagamentos;
        dbedtBDP_VALOR_PAGO_CARTAO.SetFocus;
        raise Exception.Create('Informe o valor de CARTÃO.');
      end;

      if ((DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_PAG_PLANO_CONTAS_CARTAO.AsInteger = 0) and
         (DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_VALOR_PAGO_CARTAO.AsCurrency > 0))
      then
      begin
        pgcItens.ActivePage := tsPlanoContas;
        dbedtBDP_PAG_PLANO_CONTAS_CARTAO.SetFocus;
        raise Exception.Create('Informe o PLANO DE CONTAS CARTÃO.');
      end;
    end;

    if ((Acao = 'C')and not(MessageDlg('Deseja cancelar o Borderô de Pagamento  ?', mtConfirmation, mbYesNo, 0) = mrYes)) then
        Exit;

    if ((Acao = 'I')and not(MessageDlg('Tem certeza que deseja gravar o Borderô de Pagamento?', mtConfirmation, mbYesNo, 0) = mrYes)) then
        Exit;

    UClassBorderoPagamento.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      DMBorderoPagamento.fdtrnsBorderoPagamento.RollbackRetaining;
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
var
  vIdCheque: integer;
  Query: TFDQuery;
begin
  inherited;
  Query := TFDQuery.Create(nil);
  try
    if not(DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_CHEQUE.RecordCount > 0) then
      Exit;

    vIdCheque :=  DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_CHEQUECHR_ID.AsInteger;

    DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_CHEQUE.Delete;

//    if (TGlobal.GetInstance.EmpcTipoPlanoContas = 'R') then
//    begin
//      Query.Connection := DmBase.fdconBase;
//      Query.Transaction := DMBorderoPagamento.fdtrnsBorderoPagamento;
//      Query.Close;
//      Query.SQL.Clear;
//      Query.SQL.Add(' update tb_cheque_recebido                                    ');
//      Query.SQL.Add(' set tb_cheque_recebido.chr_plano_contas = null               ');
//      Query.SQL.Add(' where (tb_cheque_recebido.chr_empresa = :chr_empresa) and    ');
//      Query.SQL.Add(' tb_cheque_recebido.chr_id = :chr_id)                         ');
//      Query.ParamByName('chr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
//      Query.ParamByName('chr_id').AsInteger := vIdCheque;
//      Query.ExecSQL;
//      Query.Close;
//    end;

    UClassBorderoPagamento.CalcularValorBordero(Acao);

    if (DMBorderoPagamento.fdtrnsBorderoPagamento.Active) then
      DMBorderoPagamento.fdtrnsBorderoPagamento.CommitRetaining;
  finally
    FreeAndNil(Query);
  end;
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
  if (DMBorderoPagamento.fdtrnsBorderoPagamento.Active) then
    DMBorderoPagamento.fdtrnsBorderoPagamento.CommitRetaining;
end;

procedure TFrmManBorderoPagamento.btnIncluirChequeEmiClick(Sender: TObject);
var
  vAberturaBanco: TParametro;
begin
  inherited;
//  if (TGlobal.GetInstance.EmpcTipoPlanoContas = 'R') and
  if (DMBorderoPagamento.fdqryBORDERO_PAGAMENTO_CONFIGBPC_LOCAL_PLANO_CONTAS.AsString = 'B') and
     not(DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_PAG_PLANO_CONTAS_CHEQUE.AsInteger > 0)
  then
  begin
    MessageDlg('Plano de Contas não informado.', mtWarning, [mbOK], 0);
    pgcItens.ActivePage := tsPlanoContas;
    dbedtBDP_PAG_PLANO_CONTAS_CHEQUE.SetFocus;
    Exit;
  end;

  vAberturaBanco.pInteger01 := 0;
  vAberturaBanco.pInteger02 := DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_FORNECEDOR.AsInteger;
  vAberturaBanco.pString01  := 'BD.PAG';
  vAberturaBanco.pInteger03 := DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_ID.AsInteger;
  vAberturaBanco.pInteger04 := DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_CONTA.AsInteger;
  vAberturaBanco.pInteger05 := 0;

  //Plano de contas receita/despesa
//  if (TGlobal.GetInstance.EmpcTipoPlanoContas = 'R') then
  if (DMBorderoPagamento.fdqryBORDERO_PAGAMENTO_CONFIGBPC_LOCAL_PLANO_CONTAS.AsString = 'B') then
    vAberturaBanco.pInteger06 := DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_PAG_PLANO_CONTAS_CHEQUE.AsInteger;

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

procedure TFrmManBorderoPagamento.btnSelChequeCMC7Click(Sender: TObject);
var
  pAberturaSelCheque: TParametro;
  vSqlPadraoCheque: string;
begin
  inherited;
  // Verifica se Fornecedor foi informado
  if (not(DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_FORNECEDOR.AsInteger > 0)) then
  begin
    MessageDlg('Antes de Selecionar Cheques Recebidos informe o Fornecedor!', mtInformation, [mbYes], 0);
    dbedtBDP_FORNECEDOR.SetFocus;
    Exit;
  end;

//  if (TGlobal.GetInstance.EmpcTipoPlanoContas = 'R') and
  if (DMBorderoPagamento.fdqryBORDERO_PAGAMENTO_CONFIGBPC_LOCAL_PLANO_CONTAS.AsString = 'B') and
     not(DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_PAG_PLANO_CONTAS_CHEQUE.AsInteger > 0)
  then
  begin
    MessageDlg('Plano de Contas não informado.', mtWarning, [mbOK], 0);
    pgcItens.ActivePage := tsPlanoContas;
    dbedtBDP_PAG_PLANO_CONTAS_CHEQUE.SetFocus;
    Exit;
  end;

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
  // Verifica se Fornecedor foi informado
  if (not(DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_FORNECEDOR.AsInteger > 0)) then
  begin
    MessageDlg('Antes de Selecionar Cheques Recebidos informe o Fornecedor!', mtInformation, [mbYes], 0);
    dbedtBDP_FORNECEDOR.SetFocus;
    Exit;
  end;

  //if (TGlobal.GetInstance.EmpcTipoPlanoContas = 'R') and
  if (DMBorderoPagamento.fdqryBORDERO_PAGAMENTO_CONFIGBPC_LOCAL_PLANO_CONTAS.AsString = 'B') and
     not(DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_PAG_PLANO_CONTAS_CHEQUE.AsInteger > 0)
  then
  begin
    MessageDlg('Plano de Contas não informado.', mtWarning, [mbOK], 0);
    pgcItens.ActivePage := tsPlanoContas;
    dbedtBDP_PAG_PLANO_CONTAS_CHEQUE.SetFocus;
    Exit;
  end;

  // Abre Formulário de Seleção de Pagamentos
  pAberturaSelCheque.pInteger01 := DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_ID.AsInteger;
  pAberturaSelCheque.pInteger02 := 0;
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
  if (not(DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_FORNECEDOR.AsInteger > 0)) then
  begin
    MessageDlg('Antes de Selecionar Pagamentos informe o Fornecedor!', mtInformation, [mbYes], 0);
    dbedtBDP_FORNECEDOR.SetFocus;
    Exit;
  end;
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

procedure TFrmManBorderoPagamento.CarregarDadosContaCartao;
var
  vPlanoContas: TPlanoConta;
begin
  edtCodContaCartao.Clear;
  edtDescContaCartao.Clear;
  if not(DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_PAG_PLANO_CONTAS_CARTAO.AsInteger > 0) then
    Exit;

  vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_PAG_PLANO_CONTAS_CARTAO.AsInteger, EmptyStr);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vPlanoContas.pId = 0) then
      begin
        MessageDlg('Contas não encontrada, verifique!', mtWarning, [mbOk], 0);
        DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_PAG_PLANO_CONTAS_CARTAO.Clear;
        edtCodContaCartao.Clear;
        edtDescContaCartao.SetFocus;
        Exit;
      end;
      if (vPlanoContas.pTem_Filho = 'S') then   // Testar se não for ultimo nivel não pode ser informado
      begin
        MessageDlg('O Plano de Contas informado possui Filhos, verifique!', mtWarning, [mbOk], 0);
        if (Acao = 'I') or (Acao = 'A') then
          DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_PAG_PLANO_CONTAS_CARTAO.Clear;
        dbedtBDP_PAG_PLANO_CONTAS_CARTAO.SetFocus;
        Exit;
      end;
//      if (vPlanoContas.pTipoConta = 'R') then   // Testar se não for ultimo nivel não pode ser informado
      if (DMBorderoPagamento.fdqryBORDERO_PAGAMENTO_CONFIGBPC_LOCAL_PLANO_CONTAS.AsString = 'B') then
      begin
        MessageDlg('O Plano de Contas informado é destinado a Receitas!', mtWarning, [mbOk], 0);
        if (Acao = 'I') or (Acao = 'A') then
          DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_PAG_PLANO_CONTAS_CARTAO.Clear;
        dbedtBDP_PAG_PLANO_CONTAS_CARTAO.SetFocus;
        Exit;
      end;
      DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_PAG_PLANO_CONTAS_CARTAO.AsInteger := vPlanoContas.pId;
    end;
    edtCodContaCartao.Text  := vPlanoContas.pCodigo;
    edtDescContaCartao.Text := vPlanoContas.pDescricao;
  finally
    //FreeAndNil(vPlanoContas);
  end;
end;

procedure TFrmManBorderoPagamento.CarregarDadosContaCheque;
var
  vPlanoContas: TPlanoConta;
begin
  edtCodContaCheque.Clear;
  edtDescContaCheque.Clear;
  if not(DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_PAG_PLANO_CONTAS_CHEQUE.AsInteger > 0) then
    Exit;

  vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_PAG_PLANO_CONTAS_CHEQUE.AsInteger, EmptyStr);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vPlanoContas.pId = 0) then
      begin
        MessageDlg('Contas não encontrada, verifique!', mtWarning, [mbOk], 0);
        DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_PAG_PLANO_CONTAS_CHEQUE.Clear;
        edtCodContaCheque.Clear;
        edtDescContaCheque.SetFocus;
        Exit;
      end;
      if (vPlanoContas.pTem_Filho = 'S') then   // Testar se não for ultimo nivel não pode ser informado
      begin
        MessageDlg('O Plano de Contas informado possui Filhos, verifique!', mtWarning, [mbOk], 0);
        if (Acao = 'I') or (Acao = 'A') then
          DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_PAG_PLANO_CONTAS_CHEQUE.Clear;
        dbedtBDP_PAG_PLANO_CONTAS_CHEQUE.SetFocus;
        Exit;
      end;
      //if (vPlanoContas.pTipoConta = 'R') then   // Testar se não for ultimo nivel não pode ser informado
//      if (DMBorderoPagamento.fdqryBORDERO_PAGAMENTO_CONFIGBPC_LOCAL_PLANO_CONTAS.AsString = 'B') then
//      begin
//        MessageDlg('O Plano de Contas informado é destinado a Receitas!', mtWarning, [mbOk], 0);
//        if (Acao = 'I') or (Acao = 'A') then
//          DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_PAG_PLANO_CONTAS_CHEQUE.Clear;
//        dbedtBDP_PAG_PLANO_CONTAS_CHEQUE.SetFocus;
//        Exit;
//      end;
      DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_PAG_PLANO_CONTAS_CHEQUE.AsInteger := vPlanoContas.pId;
    end;
    edtCodContaCheque.Text  := vPlanoContas.pCodigo;
    edtDescContaCheque.Text := vPlanoContas.pDescricao;
  finally
    //FreeAndNil(vPlanoContas);
  end;
end;

procedure TFrmManBorderoPagamento.CarregarDadosContaDinheiro;
var
  vPlanoContas: TPlanoConta;
begin
  edtCodContaDinheiro.Clear;
  edtDescContaDinheiro.Clear;
  if not(DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_PAG_PLANO_CONTAS_DINHEIRO.AsInteger > 0) then
    Exit;

  vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_PAG_PLANO_CONTAS_DINHEIRO.AsInteger, EmptyStr);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vPlanoContas.pId = 0) then
      begin
        MessageDlg('Contas não encontrada, verifique!', mtWarning, [mbOk], 0);
        DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_PAG_PLANO_CONTAS_DINHEIRO.Clear;
        edtCodContaDinheiro.Clear;
        edtDescContaDinheiro.SetFocus;
        Exit;
      end;
      if (vPlanoContas.pTem_Filho = 'S') then   // Testar se não for ultimo nivel não pode ser informado
      begin
        MessageDlg('O Plano de Contas informado possui Filhos, verifique!', mtWarning, [mbOk], 0);
        if (Acao = 'I') or (Acao = 'A') then
          DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_PAG_PLANO_CONTAS_DINHEIRO.Clear;
        dbedtBDP_PAG_PLANO_CONTAS_DINHEIRO.SetFocus;
        Exit;
      end;
//      //if (vPlanoContas.pTipoConta = 'R') then   // Testar se não for ultimo nivel não pode ser informado
//      if (DMBorderoPagamento.fdqryBORDERO_PAGAMENTO_CONFIGBPC_LOCAL_PLANO_CONTAS.AsString = 'B') then
//      begin
//        MessageDlg('O Plano de Contas informado é destinado a Receitas!', mtWarning, [mbOk], 0);
//        if (Acao = 'I') or (Acao = 'A') then
//          DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_PAG_PLANO_CONTAS_DINHEIRO.Clear;
//        dbedtBDP_PAG_PLANO_CONTAS_DINHEIRO.SetFocus;
//        Exit;
//      end;
      DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_PAG_PLANO_CONTAS_DINHEIRO.AsInteger := vPlanoContas.pId;
    end;
    edtCodContaDinheiro.Text  := vPlanoContas.pCodigo;
    edtDescContaDinheiro.Text := vPlanoContas.pDescricao;
  finally
    //FreeAndNil(vPlanoContas);
  end;
end;

procedure TFrmManBorderoPagamento.CarregarDadosContaTransferencia;
var
  vPlanoContas: TPlanoConta;
begin
  edtCodContaTransf.Clear;
  edtDescContaTransf.Clear;
  if not(DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_PAG_PLANO_CONTAS_TRANSF.AsInteger > 0) then
    Exit;

  vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_PAG_PLANO_CONTAS_TRANSF.AsInteger, EmptyStr);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vPlanoContas.pId = 0) then
      begin
        MessageDlg('Contas não encontrada, verifique!', mtWarning, [mbOk], 0);
        DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_PAG_PLANO_CONTAS_TRANSF.Clear;
        edtCodContaTransf.Clear;
        edtDescContaTransf.SetFocus;
        Exit;
      end;
      if (vPlanoContas.pTem_Filho = 'S') then   // Testar se não for ultimo nivel não pode ser informado
      begin
        MessageDlg('O Plano de Contas informado possui Filhos, verifique!', mtWarning, [mbOk], 0);
        if (Acao = 'I') or (Acao = 'A') then
          DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_PAG_PLANO_CONTAS_TRANSF.Clear;
        dbedtBDP_PAG_PLANO_CONTAS_TRANSF.SetFocus;
        Exit;
      end;
      //if (vPlanoContas.pTipoConta = 'R') then   // Testar se não for ultimo nivel não pode ser informado
//      if (DMBorderoPagamento.fdqryBORDERO_PAGAMENTO_CONFIGBPC_LOCAL_PLANO_CONTAS.AsString = 'B') then
//      begin
//        MessageDlg('O Plano de Contas informado é destinado a Receitas!', mtWarning, [mbOk], 0);
//        if (Acao = 'I') or (Acao = 'A') then
//          DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_PAG_PLANO_CONTAS_CHEQUE.Clear;
//        dbedtBDP_PAG_PLANO_CONTAS_CHEQUE.SetFocus;
//        Exit;
//      end;
      DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_PAG_PLANO_CONTAS_TRANSF.AsInteger := vPlanoContas.pId;
    end;
    edtCodContaTransf.Text  := vPlanoContas.pCodigo;
    edtDescContaTransf.Text := vPlanoContas.pDescricao;
  finally
    //FreeAndNil(vPlanoContas);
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
      if (vFornecedor.ForPlanoContas > 0) then
        DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_CONTA.AsInteger := vFornecedor.ForPlanoContas;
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

procedure TFrmManBorderoPagamento.dbedtBDP_PAG_PLANO_CONTAS_CARTAOButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    UClassPlanoContas.AbrirQueryPesquisa('D', 'S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_PAG_PLANO_CONTAS_CARTAO.AsInteger := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsInteger;
      CarregarDadosContaCartao;
      dbedtBDP_PAG_PLANO_CONTAS_CARTAO.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;

procedure TFrmManBorderoPagamento.dbedtBDP_PAG_PLANO_CONTAS_CARTAOExit(
  Sender: TObject);
begin
  inherited;
  try
    CarregarDadosContaCartao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoPagamento.fdqryTB_BORDERO_PAG), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBorderoPagamento.dbedtBDP_PAG_PLANO_CONTAS_CHEQUEButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    UClassPlanoContas.AbrirQueryPesquisa('D', 'S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_PAG_PLANO_CONTAS_CHEQUE.AsInteger := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsInteger;
      CarregarDadosContaCheque;
      dbedtBDP_PAG_PLANO_CONTAS_CHEQUE.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;

procedure TFrmManBorderoPagamento.dbedtBDP_PAG_PLANO_CONTAS_CHEQUEExit(
  Sender: TObject);
begin
  inherited;
  try
    CarregarDadosContaCheque;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoPagamento.fdqryTB_BORDERO_PAG), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBorderoPagamento.dbedtBDP_PAG_PLANO_CONTAS_DINHEIROButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    UClassPlanoContas.AbrirQueryPesquisa('D', 'S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_PAG_PLANO_CONTAS_DINHEIRO.AsInteger := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsInteger;
      CarregarDadosContaDinheiro;
      dbedtBDP_PAG_PLANO_CONTAS_DINHEIRO.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;

procedure TFrmManBorderoPagamento.dbedtBDP_PAG_PLANO_CONTAS_DINHEIROExit(
  Sender: TObject);
begin
  inherited;
  try
    CarregarDadosContaDinheiro;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoPagamento.fdqryTB_BORDERO_PAG), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBorderoPagamento.dbedtBDP_PAG_PLANO_CONTAS_TRANSFButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    UClassPlanoContas.AbrirQueryPesquisa('D', 'S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_PAG_PLANO_CONTAS_TRANSF.AsInteger := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsInteger;
      CarregarDadosContaTransferencia;
      dbedtBDP_PAG_PLANO_CONTAS_TRANSF.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;

procedure TFrmManBorderoPagamento.dbedtBDP_PAG_PLANO_CONTAS_TRANSFExit(
  Sender: TObject);
begin
  inherited;
  try
    CarregarDadosContaTransferencia;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoPagamento.fdqryTB_BORDERO_PAG), mtWarning, [mbOK], 0);
    end;
  end;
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

    if ((Acao = 'I') or (Acao = 'A')) then
      UClassBorderoPagamento.CalcularValorBordero(Acao);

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
