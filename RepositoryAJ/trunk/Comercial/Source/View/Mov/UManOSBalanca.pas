unit UManOSBalanca;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, cxTextEdit, JvDBControls, cxDBEdit, Vcl.Mask, JvExMask,
  JvToolEdit, JvExStdCtrls, JvCombobox, JvDBCombobox, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData, cxMemo, JvBaseEdits,
  cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  cxGridLevel, cxGridBandedTableView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridCustomView, cxGrid, UDMOsBalanca, UClassOSBalanca,
  UClassGlobal, UClassCliente, UClassTecnico, UClassFormaPagto, UntPesquisar,
  UDMCliente, UDMTecnico, UDMFormaPagto, UManTecnico, UManCliente,
  UManFormaPagto, UDMProdGrupo, UDMProdMarca, UManProdGrupo, UManProdMarca,
  UManOSBalancaPeca, cxImageComboBox, cxCurrencyEdit, UDMBase,
  UManChequeRecebido, cxCalc, cxCalendar, UClassCaixa, UDMCaixa, dxSkinsCore,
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
  dxSkinXmas2008Blue, dxSkinscxPCPainter, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinWXI, dxUIAClasses, Vcl.Menus,
  dxBarBuiltInMenu, dxDateRanges, dxScrollbarAnnotations, cxPC, cxButtons;

type
  TFrmManOSBalanca = class(TFrmManPadrao)
    pnlEsquerda: TPanel;
    pnlItens: TPanel;
    cxgrdItensPedido: TcxGrid;
    cxgrdbtblvwItens: TcxGridDBTableView;
    cxgrdbndtblvwItensPedidoBandedTableView1: TcxGridBandedTableView;
    cxgrdbtblvwItensEntrega: TcxGridDBTableView;
    cxgrdbclmncxgrdbtblvw1ItensPedidoDBTableView1PEVE_DATA_ENTREGA: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1ItensPedidoDBTableView1PEVE_QUANTIDADE: TcxGridDBColumn;
    cxgrdlvl1: TcxGridLevel;
    pnlControlesItens: TPanel;
    btnVisualizarItem: TBitBtn;
    btnIncluirItem: TBitBtn;
    btnAlterarItem: TBitBtn;
    btnExcluirItem: TBitBtn;
    pnlCabecalho: TPanel;
    Label6: TLabel;
    Label17: TLabel;
    Label2: TLabel;
    lbl12: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    btnAlterarTecnico: TSpeedButton;
    btnIncluirTecnico: TSpeedButton;
    Label1: TLabel;
    Label4: TLabel;
    btnIncluirFormaPagto: TSpeedButton;
    btnAlterarFormaPagto: TSpeedButton;
    dbcbbOSB_STATUS: TJvDBComboBox;
    dbedtOSB_DT_EMISSAO: TJvDBDateEdit;
    dbedtOSB_ID: TcxDBTextEdit;
    dbedtOSB_DT_FECHAMENTO: TJvDBDateEdit;
    dbedtOSB_TECNICO: TJvDBComboEdit;
    edtNomeTecnico: TcxTextEdit;
    dbedtOSB_FORMA_PAGTO: TJvDBComboEdit;
    edtDescricaoFormaPagto: TcxTextEdit;
    pnlCliente: TPanel;
    lbl17: TLabel;
    lbl23: TLabel;
    lbl24: TLabel;
    lbl25: TLabel;
    lbl26: TLabel;
    lbl27: TLabel;
    lbl28: TLabel;
    lbl29: TLabel;
    lbl30: TLabel;
    lbl31: TLabel;
    btnAlterarCliente: TSpeedButton;
    btnIncluirCliente: TSpeedButton;
    lbl8: TLabel;
    edtCNPJCPF: TcxTextEdit;
    edtIERG: TcxTextEdit;
    edtNomeFantasiaApelido: TcxTextEdit;
    edtEndereco: TcxTextEdit;
    edtNumero: TcxTextEdit;
    edtBairro: TcxTextEdit;
    edtCidade: TcxTextEdit;
    edtUF: TcxTextEdit;
    edtCEP: TcxTextEdit;
    dbedtOSB_CLIENTE: TJvDBComboEdit;
    edtRazaoSocial: TcxTextEdit;
    pnlBalanca: TPanel;
    lbl38: TLabel;
    btnAlterarGrupo: TSpeedButton;
    btnIncluirGrupo: TSpeedButton;
    btnPesquisarGrupo: TSpeedButton;
    dbcbbOSB_GRUPO_PRODUTO: TcxDBLookupComboBox;
    lbl40: TLabel;
    btnAlterarMarca: TSpeedButton;
    btnIncluirMarca: TSpeedButton;
    btnPesquisarMarca: TSpeedButton;
    dbcbbOSB_MARCA_PRODUTO: TcxDBLookupComboBox;
    lbl20: TLabel;
    dbedtOSB_CARGA: TJvDBCalcEdit;
    Label3: TLabel;
    dbedtOSB_NR_INMETRO: TcxDBTextEdit;
    dbedtOSB_NR_SERIE: TcxDBTextEdit;
    Label5: TLabel;
    dbedtOSB_NOSSO_LACRE: TcxDBTextEdit;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    dbedtOSB_LACRE_AZUL: TcxDBTextEdit;
    grpObservacao: TGroupBox;
    dbmmoOSB_OBSERVACAO: TcxDBMemo;
    pnlDireita: TPanel;
    grpDefeitos: TGroupBox;
    dbmmoOSB_DESFEITOS: TcxDBMemo;
    grpAcessorios: TGroupBox;
    dbmmoOSB_ACESSORIOS: TcxDBMemo;
    grpDescServicos: TGroupBox;
    dbmmoOSB_DESCRICAO_SERVICOS: TcxDBMemo;
    cxgrdbtblvwItensOSP_SEQUENCIA: TcxGridDBColumn;
    cxgrdbtblvwItensOSP_PRODUTO: TcxGridDBColumn;
    cxgrdbtblvwItensOSP_VALOR_UNITARIO: TcxGridDBColumn;
    cxgrdbtblvwItensOSP_QUANTIDADE: TcxGridDBColumn;
    cxgrdbtblvwItensOSP_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdbtblvwItensPRD_DESCRICAO: TcxGridDBColumn;
    pnlTotalGeral: TPanel;
    Label14: TLabel;
    dbedtOSB_VALOR_TOTAL: TJvDBCalcEdit;
    pnlDesconto: TPanel;
    Label15: TLabel;
    dbedtOSB_DESCONTO: TJvDBCalcEdit;
    pnlValorServico: TPanel;
    Label16: TLabel;
    dbedtOSB_VALOR_SERVICO: TJvDBCalcEdit;
    pnlTotalPecas: TPanel;
    Label13: TLabel;
    dbedtOSB_VALOR_PECAS: TJvDBCalcEdit;
    tsFinanceiro: TTabSheet;
    pnlFinanceiro: TPanel;
    grpAVista: TGroupBox;
    lbl16: TLabel;
    lbl42: TLabel;
    Label10: TLabel;
    lbl55: TLabel;
    lbl56: TLabel;
    pnlChequeRecebidos: TPanel;
    pnlTituloChequeRecebido: TPanel;
    cxgrdCheques: TcxGrid;
    cxGridDBTableView2: TcxGridDBTableView;
    cxGridDBTableView1CHR_SITUACAO: TcxGridDBColumn;
    cxGridDBTableView1CHR_STATUS: TcxGridDBColumn;
    cxGridDBTableView1CHR_NUMERO_CHEQUE: TcxGridDBColumn;
    cxGridDBTableView1CHR_VALOR_CHEQUE: TcxGridDBColumn;
    cxGridDBTableView1CHR_DT_VENCIMENTO: TcxGridDBColumn;
    cxGridLevel2: TcxGridLevel;
    pnlControlesCheque: TPanel;
    btnIncluirCheque: TBitBtn;
    btnAlterarCheque: TBitBtn;
    btnExcluirCheque: TBitBtn;
    btnVisualizarCheque: TBitBtn;
    dbedtOSB_VALOR_RECEBIDO_DINHEIRO: TJvDBCalcEdit;
    dbedtOSB_VALOR_RECEBIDO_CARTAO: TJvDBCalcEdit;
    dbedtOSB_VALOR_RECEBIDO_CREDITO: TJvDBCalcEdit;
    dbedtOSB_CAIXA: TJvDBComboEdit;
    edtNomeCaixa: TcxTextEdit;
    grpTotalizadorFinanceiro: TGroupBox;
    Label68: TLabel;
    Label69: TLabel;
    Label70: TLabel;
    dbedtOSB_VALOR_TOTAL2: TcxDBCurrencyEdit;
    dbedtFC_VALOR_RECEBER_APRAZO: TcxDBCurrencyEdit;
    dbedtOSB_VALOR_TOTAL_RECEBIDO: TcxDBCurrencyEdit;
    grpRecebimentos: TGroupBox;
    Label61: TLabel;
    Label63: TLabel;
    SpeedButton1: TSpeedButton;
    SpeedButton2: TSpeedButton;
    btnIncluirFormaPagto2: TSpeedButton;
    btnAlterarFormaPagto2: TSpeedButton;
    pnlRecebimento: TPanel;
    pnlControleRec: TPanel;
    cxgrdRecebimentos: TcxGrid;
    cxgrdRecebimentosDBTableView1: TcxGridDBTableView;
    cxgrdRecebimentosDBTableView1REC_STATUS: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1REC_ID: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1REC_DOCUMENTO: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1REC_DT_VENCIMENTO: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1REC_VALOR: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1VALOR_ABERTO: TcxGridDBColumn;
    cxgrdRecebimentosLevel1: TcxGridLevel;
    pnlControleRecebimentos: TPanel;
    btnFaturar: TBitBtn;
    btnLimparFinanceiro: TBitBtn;
    dbedtOSB_FORMA_PAGTO2: TJvDBComboEdit;
    edtDescricaoFormaPagto2: TcxTextEdit;
    btnLancarFinanceiro: TBitBtn;
    dbcbbOSB_GARANTIA: TJvDBComboBox;
    Label18: TLabel;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure dbedtOSB_CLIENTEExit(Sender: TObject);
    procedure dbedtOSB_CLIENTEButtonClick(Sender: TObject);
    procedure dbedtOSB_TECNICOExit(Sender: TObject);
    procedure dbedtOSB_TECNICOButtonClick(Sender: TObject);
    procedure dbedtOSB_FORMA_PAGTOExit(Sender: TObject);
    procedure dbedtOSB_FORMA_PAGTOButtonClick(Sender: TObject);
    procedure btnIncluirTecnicoClick(Sender: TObject);
    procedure btnAlterarTecnicoClick(Sender: TObject);
    procedure btnIncluirClienteClick(Sender: TObject);
    procedure btnAlterarClienteClick(Sender: TObject);
    procedure btnIncluirFormaPagtoClick(Sender: TObject);
    procedure btnAlterarFormaPagtoClick(Sender: TObject);
    procedure lbl8Click(Sender: TObject);
    procedure btnPesquisarMarcaClick(Sender: TObject);
    procedure btnIncluirGrupoClick(Sender: TObject);
    procedure btnAlterarGrupoClick(Sender: TObject);
    procedure btnAlterarMarcaClick(Sender: TObject);
    procedure btnIncluirMarcaClick(Sender: TObject);
    procedure btnPesquisarGrupoClick(Sender: TObject);
    procedure btnVisualizarItemClick(Sender: TObject);
    procedure btnIncluirItemClick(Sender: TObject);
    procedure btnAlterarItemClick(Sender: TObject);
    procedure btnExcluirItemClick(Sender: TObject);
    procedure dbedtOSB_VALOR_SERVICOExit(Sender: TObject);
    procedure dbedtOSB_DESCONTOExit(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure dbedtOSB_CLIENTEKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbedtOSB_FORMA_PAGTOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbedtOSB_TECNICOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnFaturarClick(Sender: TObject);
    procedure btnLimparFinanceiroClick(Sender: TObject);
    procedure dbedtOSB_VALOR_RECEBIDO_DINHEIROExit(Sender: TObject);
    procedure dbedtOSB_VALOR_RECEBIDO_CARTAOExit(Sender: TObject);
    procedure btnLancarFinanceiroClick(Sender: TObject);
    procedure btnVisualizarChequeClick(Sender: TObject);
    procedure btnIncluirChequeClick(Sender: TObject);
    procedure btnAlterarChequeClick(Sender: TObject);
    procedure btnExcluirChequeClick(Sender: TObject);
    procedure pgcManutencaoChange(Sender: TObject);
    procedure dbedtOSB_FORMA_PAGTO2Exit(Sender: TObject);
    procedure dbedtOSB_FORMA_PAGTO2ButtonClick(Sender: TObject);
    procedure cxgrdRecebimentosDBTableView1REC_VALORPropertiesEditValueChanged(
      Sender: TObject);
    procedure dbedtOSB_CAIXAExit(Sender: TObject);
    procedure dbedtOSB_CAIXAButtonClick(Sender: TObject);
  private
    { Private declarations }
    procedure AjustarControlesTela(pSituacao: string);
    function ValidarCampos(var mensagem: string; pSituacao: string): Boolean;
    procedure CarregarDadosCliente();
    procedure CarregarDadosCaixa();
    procedure CarregarDadosTecnico();
    procedure CarregarDadosFormaPagto();
    procedure CarregarDadosFormaPagto2();
    procedure AbrirFormularioManutencaoPeca(pAcao: String);
    procedure AbrirformularioManutencaoCheque(pAcao: String);
  public
    { Public declarations }
  end;

var
  FrmManOSBalanca: TFrmManOSBalanca;
  objFormaPagto: TFormaPagto;

implementation

{$R *.dfm}

procedure TFrmManOSBalanca.AbrirformularioManutencaoCheque(pAcao: String);
var
  vAberturaCheque: TParametro;
begin
  if (DMOSBalanca.fdqryLISTA_CHEQUE_RECEBIDO.RecordCount = 0) and (pAcao <> 'I') then
    Exit;
  vAberturaCheque.pInteger01 := DMOSBalanca.fdqryLISTA_CHEQUE_RECEBIDOCHR_ID.AsInteger;
  vAberturaCheque.pInteger02 := DMOSBalanca.fdqryTB_OS_BALANCAOSB_CLIENTE.AsInteger;
  vAberturaCheque.pString01  := 'O.S BALANCA';
  vAberturaCheque.pInteger03 := DMOSBalanca.fdqryTB_OS_BALANCAOSB_ID.AsInteger;
  vAberturaCheque.pInteger04 := DMOSBalanca.fdqryTB_OS_BALANCAOSB_CAIXA.AsInteger;
  try
    FrmManChequeRecebido := TFrmManChequeRecebido.Create(Self, pAcao, vAberturaCheque);
    FrmManChequeRecebido.ShowModal;
  finally
    FrmManChequeRecebido.Release;
  end;
  // Abrir LISTA CHEQUES RECEBIDOS
  DMOSBalanca.fdqryLISTA_CHEQUE_RECEBIDO.Refresh;
  // Calcular Bordero
  UClassOSBalanca.CalcularValorOSBalanca(Acao);

  cxgrdCheques.SetFocus;
end;

procedure TFrmManOSBalanca.AbrirFormularioManutencaoPeca(pAcao: String);
var
  ParametroCusto: TParametro;
begin
  if (DMOSBalanca.fdqryLISTA_OS_BALANCA_PECA.RecordCount = 0) and (pAcao <> 'I') then
    Exit;
  try
    ParametroCusto.pInteger01 := DMOSBalanca.fdqryTB_OS_BALANCAOSB_ID.AsInteger;
    ParametroCusto.pInteger02 := DMOSBalanca.fdqryLISTA_OS_BALANCA_PECAOSP_SEQUENCIA.AsInteger;
    FrmManOSBalancaPeca := TFrmManOSBalancaPeca.Create(Self, pAcao, ParametroCusto);
    FrmManOSBalancaPeca.ShowModal;
  finally
    FrmManOSBalancaPeca.Release;
  end;
  DMOSBalanca.fdqryLISTA_OS_BALANCA_PECA.Refresh;
  UClassOSBalanca.CalcularValorOSBalanca(Acao);
  cxgrdItensPedido.SetFocus;
end;

procedure TFrmManOSBalanca.AjustarControlesTela(pSituacao: string);
begin
    pnlDados.Enabled := True;
  // Dados Principais
  pnlDadosPrincipais.Enabled := True;
  pnlCabecalho.Enabled :=  ((Acao = 'I') or (Acao = 'A'));
  pnlBalanca.Enabled :=  ((Acao = 'I') or (Acao = 'A'));
  pnlCliente.Enabled :=  ((Acao = 'I') or (Acao = 'A'));
  pnlDireita.Enabled :=  ((Acao = 'I') or (Acao = 'A'));
  grpObservacao.Enabled :=  ((Acao = 'I') or (Acao = 'A'));
  grpDescServicos.Enabled :=  ((Acao = 'I') or (Acao = 'A'));

  dbedtOSB_CLIENTE.Enabled :=  (DMOSBalanca.fdqryLISTA_RECEBIMENTO.RecordCount = 0);
  dbedtOSB_FORMA_PAGTO.Enabled :=  (DMOSBalanca.fdqryLISTA_RECEBIMENTO.RecordCount = 0);
  dbedtOSB_FORMA_PAGTO2.Enabled :=  (DMOSBalanca.fdqryLISTA_RECEBIMENTO.RecordCount = 0);

  // Itens
  btnIncluirItem.Enabled := ((Acao = 'I') or (Acao = 'A'));
  btnAlterarItem.Enabled := ((Acao = 'I') or (Acao = 'A'));
  btnExcluirItem.Enabled := ((Acao = 'I') or (Acao = 'A'));

  // Financeiro
  btnLimparFinanceiro.Enabled := ((Acao = 'I') or (Acao = 'A'));
  btnFaturar.Enabled          := ((Acao = 'I') or (Acao = 'A'));

  btnIncluirCheque.Enabled := ((Acao = 'I') or (Acao = 'A'));
  btnAlterarCheque.Enabled := ((Acao = 'I') or (Acao = 'A'));
  btnExcluirCheque.Enabled := ((Acao = 'I') or (Acao = 'A'));

  // Habilitar aba de auditoria se Usuário tiver acesso ao formulário de Movimentação de Auditoria
//  tsAuditoria.TabVisible := TGlobal.GetInstance.HabilitarFuncoesForm('act_Mov_Auditoria').pNomeAcao <> EmptyStr;

  if (pSituacao = 'SHOW') then
  begin
    CarregarDadosCliente;
    CarregarDadosTecnico;
    CarregarDadosFormaPagto;
    pgcManutencao.ActivePageIndex := tsDadosPrincipais.PageIndex;
    if ((Acao = 'I') or (Acao = 'A')) then
      dbedtOSB_DT_EMISSAO.SetFocus;
  end
  else
  if (pSituacao = 'FINANCEIRO') then
  begin
    pgcManutencao.ActivePageIndex := tsFinanceiro.PageIndex;
    tsFinanceiro.TabVisible  := True;
    CarregarDadosFormaPagto2;
    CarregarDadosCaixa;

    btnFaturar.Enabled := (DMOSBalanca.fdqryLISTA_RECEBIMENTO.RecordCount = 0);

    dbedtOSB_FORMA_PAGTO.Enabled := (DMOSBalanca.fdqryLISTA_RECEBIMENTO.RecordCount = 0);
    dbedtOSB_VALOR_RECEBIDO_DINHEIRO.Enabled := (DMOSBalanca.fdqryLISTA_RECEBIMENTO.RecordCount = 0);
    dbedtOSB_VALOR_RECEBIDO_CARTAO.Enabled := (DMOSBalanca.fdqryLISTA_RECEBIMENTO.RecordCount = 0);
    dbedtOSB_CAIXA.Enabled := (DMOSBalanca.fdqryLISTA_RECEBIMENTO.RecordCount = 0);

    btnFaturar.Enabled := dbedtOSB_FORMA_PAGTO.Enabled;

    if (dbedtOSB_FORMA_PAGTO2.Enabled) then
      dbedtOSB_FORMA_PAGTO2.SetFocus
    else
      cxgrdRecebimentos.SetFocus;

    btnIncluirItem.Enabled := ((Acao = 'I') or (Acao = 'A')) and (DMOSBalanca.fdqryLISTA_RECEBIMENTO.RecordCount = 0);
    btnAlterarItem.Enabled := ((Acao = 'I') or (Acao = 'A')) and (DMOSBalanca.fdqryLISTA_RECEBIMENTO.RecordCount = 0);
    btnExcluirItem.Enabled := ((Acao = 'I') or (Acao = 'A')) and (DMOSBalanca.fdqryLISTA_RECEBIMENTO.RecordCount = 0);

    btnIncluirCheque.Enabled := ((Acao = 'I') or (Acao = 'A')) and (DMOSBalanca.fdqryLISTA_RECEBIMENTO.RecordCount = 0);
    btnAlterarCheque.Enabled := ((Acao = 'I') or (Acao = 'A')) and (DMOSBalanca.fdqryLISTA_RECEBIMENTO.RecordCount = 0);
    btnExcluirCheque.Enabled := ((Acao = 'I') or (Acao = 'A')) and (DMOSBalanca.fdqryLISTA_RECEBIMENTO.RecordCount = 0);

    btnFaturar.Enabled := (DMOSBalanca.fdqryTB_OS_BALANCAOSB_DT_FECHAMENTO.AsDateTime > 0);
  end;
end;

procedure TFrmManOSBalanca.btnAlterarChequeClick(Sender: TObject);
begin
  inherited;
  AbrirformularioManutencaoCheque('A');
end;

procedure TFrmManOSBalanca.btnAlterarClienteClick(Sender: TObject);
var
  vAberturaCliente: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMOSBalanca.fdqryTB_OS_BALANCAOSB_CLIENTE.AsInteger > 0))then
    Exit;
  vAberturaCliente.pInteger01 := DMOSBalanca.fdqryTB_OS_BALANCAOSB_CLIENTE.AsInteger;
  try
    FrmManCliente := TFrmManCliente.Create(Self, 'A', vAberturaCliente);
    FrmManCliente.ShowModal;
  finally
    FrmManCliente.Release;
  end;
  CarregarDadosCliente;
end;

procedure TFrmManOSBalanca.btnAlterarFormaPagtoClick(Sender: TObject);
var
  vAberturaFormaPgto: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMOSBalanca.fdqryTB_OS_BALANCAOSB_FORMA_PAGTO.AsInteger > 0))then
    Exit;
  vAberturaFormaPgto.pInteger01 := DMOSBalanca.fdqryTB_OS_BALANCAOSB_FORMA_PAGTO.AsInteger;
  try
    FrmManFormaPagto := TFrmManFormaPagto.Create(Self, 'A', vAberturaFormaPgto);
    FrmManFormaPagto.ShowModal;
  finally
    FrmManFormaPagto.Release;
    CarregarDadosFormaPagto
  end;
end;

procedure TFrmManOSBalanca.btnAlterarGrupoClick(Sender: TObject);
var
  vAberturaMarca: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMOSBalanca.fdqryTB_OS_BALANCAOSB_GRUPO_PRODUTO.AsInteger > 0))then
    Exit;
  vAberturaMarca.pInteger01 := DMOSBalanca.fdqryTB_OS_BALANCAOSB_GRUPO_PRODUTO.AsInteger;
  try
    FrmManProdGrupo := TFrmManProdGrupo.Create(Self, 'A', vAberturaMarca);
    FrmManProdGrupo.ShowModal;
  finally
    FrmManProdGrupo.Release;
  end;
  DMProdGrupo.fdqryLISTA_GRUPO.Refresh;
end;

procedure TFrmManOSBalanca.btnAlterarItemClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencaoPeca('A');
end;

procedure TFrmManOSBalanca.btnAlterarMarcaClick(Sender: TObject);
var
  vAberturaMarca: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMOSBalanca.fdqryTB_OS_BALANCAOSB_MARCA_PRODUTO.AsInteger > 0))then
    Exit;
  vAberturaMarca.pInteger01 := DMOSBalanca.fdqryTB_OS_BALANCAOSB_MARCA_PRODUTO.AsInteger;
  try
    FrmManProdMarca := TFrmManProdMarca.Create(Self, 'A', vAberturaMarca);
    FrmManProdMarca.ShowModal;
  finally
    FrmManProdMarca.Release;
  end;
  DMProdMarca.fdqryLISTA_MARCA.Refresh;
end;

procedure TFrmManOSBalanca.btnAlterarTecnicoClick(Sender: TObject);
var
  vAberturaTipoServ: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMOSBalanca.fdqryTB_OS_BALANCAOSB_TECNICO.AsInteger > 0))then
    Exit;
  vAberturaTipoServ.pInteger01 := DMOSBalanca.fdqryTB_OS_BALANCAOSB_TECNICO.AsInteger;
  try
    FrmManTecnico := TFrmManTecnico.Create(Self, 'A', vAberturaTipoServ);
    FrmManTecnico.ShowModal;
  finally
    FrmManTecnico.Release;
  end;
  CarregarDadosTecnico;
end;

procedure TFrmManOSBalanca.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') and (MessageDlg('Deseja cancelar Inclusão da Ordem de Serviço de Balança?', mtConfirmation, mbYesNo, 0) = mrNo)) then
      Exit;
    UClassOSBalanca.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOSBalanca.fdqryTB_OS_BALANCA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOSBalanca.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem, 'GRAVAR'))) then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir a OS da Balança?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    if ((Acao = 'I')and (MessageDlg('Tem certeza que deseja gravar a OS da Balança?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassOSBalanca.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOSBalanca.fdqryTB_OS_BALANCA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOSBalanca.btnExcluirChequeClick(Sender: TObject);
begin
  inherited;
  AbrirformularioManutencaoCheque('E');
end;

procedure TFrmManOSBalanca.btnExcluirItemClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencaoPeca('E');
end;

procedure TFrmManOSBalanca.btnFaturarClick(Sender: TObject);
begin
  inherited;
  try
    if not (DMOSBalanca.fdqryTB_OS_BALANCAOSB_FORMA_PAGTO.AsInteger > 0) then
    begin
      raise Exception.Create('Forma de Pagamento não informada. VERIFIQUE!');
    end;
    // Se Forma de Pagto com Entrada e Valor Recebido igual a Zero
    if ((objFormaPagto.FpgEntrada = 'S') and (DMOSBalanca.fdqryTB_OS_BALANCAOSB_VALOR_TOTAL_RECEBIDO.AsFloat <= 0)) then
    begin
      dbedtOSB_VALOR_RECEBIDO_DINHEIRO.SetFocus;
      raise Exception.Create('Forma de Pagamento  com entrada, é nesessário informar o Valor Recebido. VERIFIQUE!');
    end;

    // Se Forma de Pagto com Entrada e apenas 1 parcela e Valor Recebido menor que Valor Total a Receber
    if ((objFormaPagto.FpgEntrada = 'S') and (objFormaPagto.FpgNrParcelas <= 1) and
       (DMOSBalanca.fdqryTB_OS_BALANCAOSB_VALOR_TOTAL_RECEBIDO.AsFloat <> DMOSBalanca.fdqryTB_OS_BALANCAOSB_VALOR_TOTAL.AsFloat)) then
    begin
      dbedtOSB_VALOR_RECEBIDO_DINHEIRO.SetFocus;
      raise Exception.Create('Forma de Pagamento à Vista, é necessário que o Total Recebido seja igual ao Total à Receber. VERIFIQUE!');
    end;

    if (((Acao = 'F')) and (MessageDlg('Deseja Gerar Financeiro da Ordem de Serviço?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassOSBalanca.GerarFinanceiro();
    DMOSBalanca.fdqryLISTA_RECEBIMENTO.Refresh;
    UClassOSBalanca.CalcularValorOSBalanca(Acao);
    AjustarControlesTela('FINANCEIRO');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOSBalanca.fdqryTB_OS_BALANCA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOSBalanca.btnIncluirChequeClick(Sender: TObject);
begin
  inherited;
  AbrirformularioManutencaoCheque('I');
end;

procedure TFrmManOSBalanca.btnIncluirClienteClick(Sender: TObject);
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

procedure TFrmManOSBalanca.btnIncluirFormaPagtoClick(Sender: TObject);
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
  end;
end;

procedure TFrmManOSBalanca.btnIncluirGrupoClick(Sender: TObject);
var
  vAberturaLigacao: TParametro;
begin
  inherited;
  vAberturaLigacao.pInteger01 := 0;
  try
    FrmManProdGrupo := TFrmManProdGrupo.Create(Self, 'I', vAberturaLigacao);
    FrmManProdGrupo.ShowModal;
  finally
    FrmManProdGrupo.Release;
  end;
  // Refresh Grupo Incluído ficar Acessivel no Produto
  DMProdGrupo.fdqryLISTA_GRUPO.Refresh;
end;

procedure TFrmManOSBalanca.btnIncluirItemClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencaoPeca('I');
end;

procedure TFrmManOSBalanca.btnIncluirMarcaClick(Sender: TObject);
var
  vAberturaMarca: TParametro;
begin
  inherited;
  vAberturaMarca.pInteger01 := 0;
  try
    FrmManProdMarca := TFrmManProdMarca.Create(Self, 'I', vAberturaMarca);
    FrmManProdMarca.ShowModal;
  finally
    FrmManProdMarca.Release;
  end;
  // Refresh Marca Incluído ficar Acessivel no Produto
  DMProdMarca.fdqryLISTA_MARCA.Refresh;
end;

procedure TFrmManOSBalanca.btnIncluirTecnicoClick(Sender: TObject);
var
  vAberturaTecnico: TParametro;
begin
  inherited;
  vAberturaTecnico.pInteger01 := 0;
  try
    FrmManTecnico := TFrmManTecnico.Create(Self, 'I', vAberturaTecnico);
    FrmManTecnico.ShowModal;
  finally
    FrmManTecnico.Release;
  end;
end;

procedure TFrmManOSBalanca.btnLancarFinanceiroClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem, 'FINANCEIRO')))   then
      raise Exception.Create(mensagem);
    AjustarControlesTela('FINANCEIRO');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOSBalanca.fdqryTB_OS_BALANCA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOSBalanca.btnLimparFinanceiroClick(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Deseja Limpar o Finaceiro da Ordem se Serviço para gerá-lo novamente?', mtConfirmation, mbYesNo, 0) = mrNo) then
      Exit;
    UClassOSBalanca.ExcluiFinanceiro;
    DMOSBalanca.fdqryLISTA_RECEBIMENTO.Refresh;
    DMOSBalanca.fdqryLISTA_CHEQUE_RECEBIDO.Refresh;
    UClassOSBalanca.CalcularValorOSBalanca(Acao);
    AjustarControlesTela('FINANCEIRO');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOSBalanca.fdqryTB_OS_BALANCA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOSBalanca.btnPesquisarGrupoClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMProdGrupo.fdqryLISTA_GRUPO, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Grupo de Produtos';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMOSBalanca.fdqryTB_OS_BALANCAOSB_GRUPO_PRODUTO.AsInteger := DMProdGrupo.fdqryLISTA_GRUPOPGRU_ID.AsInteger;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TFrmManOSBalanca.btnPesquisarMarcaClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMProdMarca.fdqryLISTA_MARCA, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Marca de Produtos';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMOSBalanca.fdqryTB_OS_BALANCAOSB_MARCA_PRODUTO.AsInteger := DMProdMarca.fdqryLISTA_MARCAPMAR_ID.AsInteger;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TFrmManOSBalanca.btnVisualizarChequeClick(Sender: TObject);
begin
  inherited;
  AbrirformularioManutencaoCheque('V');
end;

procedure TFrmManOSBalanca.btnVisualizarItemClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencaoPeca('V');
end;

procedure TFrmManOSBalanca.CarregarDadosCaixa;
var
  vCaixa: TCaixa;
begin
  if (dbedtOSB_CAIXA.Text = EmptyStr) then
  begin
    edtNomeCaixa.Clear;
    Exit;
  end;
  vCaixa := UClassCaixa.RetornaDadosCaixa(StrToInt(dbedtOSB_CAIXA.Text));
  try
    if (Acao = 'I') and (vCaixa.PCaxId = 0) then
    begin
      MessageDlg('Caixa não encontrada, verifique!', mtWarning, [mbOk], 0);
      dbedtOSB_CAIXA.Clear;
      dbedtOSB_CAIXA.SetFocus;
      Exit;
    end;
    edtNomeCaixa.Text := vCaixa.PCaxNome;
    dbedtOSB_CAIXA.Enabled := False;
  finally
    FreeAndNil(vCaixa);
  end;
end;

procedure TFrmManOSBalanca.CarregarDadosCliente;
var
  vCliente: TCliente;
begin
  edtRazaoSocial.Clear;
  edtNomeFantasiaApelido.Clear;
  edtCNPJCPF.Clear;
  edtIERG.Clear;
  edtEndereco.Clear;
  edtNumero.Clear;
  edtBairro.Clear;
  edtCidade.Clear;
  edtUF.Clear;
  edtCEP.Clear;

  if not(DMOSBalanca.fdqryTB_OS_BALANCAOSB_CLIENTE.AsInteger > 0) then
    Exit;
  vCliente := UClassCliente.RetornarDadosCliente(DMOSBalanca.fdqryTB_OS_BALANCAOSB_CLIENTE.AsInteger);
  try
    edtRazaoSocial.Text := vCliente.CliRSocialNome;
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vCliente.CliId = 0) then
      begin
        DMOSBalanca.fdqryTB_OS_BALANCAOSB_CLIENTE.Clear;
        dbedtOSB_CLIENTE.SetFocus;
        raise Exception.Create('Cliente informado não Existe');
      end;
      if (vCliente.CliStatus = 'I') then
      begin
        DMOSBalanca.fdqryTB_OS_BALANCAOSB_CLIENTE.Clear;
        dbedtOSB_CLIENTE.SetFocus;
        raise Exception.Create('Cliente INATIVO não pode ser informado no Recebimento.');
      end;

      edtRazaoSocial.Text         := vCliente.CliRSocialNome;
      edtNomeFantasiaApelido.Text := vCliente.CliRSocialNome;
      edtCNPJCPF.Text             := vCliente.CliCnpjCpf;
      edtIERG.Text                := vCliente.CliIeRg;
      edtEndereco.Text            := vCliente.CliEndereco;
      edtNumero.Text              := vCliente.CliNumero;
      edtBairro.Text              := vCliente.CliBairro;
      edtCidade.Text              := vCliente.CliCidade.CidNome;
      edtUF.Text                  := vCliente.CliCidade.CidUF;
      edtCEP.Text                 := vCliente.CliCep;
    end;
  finally
    FreeAndNil(vCliente);
  end;
end;

procedure TFrmManOSBalanca.CarregarDadosFormaPagto;
begin
  edtDescricaoFormaPagto.Clear;
  if not(DMOSBalanca.fdqryTB_OS_BALANCAOSB_FORMA_PAGTO.AsInteger > 0) then
    Exit;
  objFormaPagto := UClassFormaPagto.RetornarDadosFormaPagto(DMOSBalanca.fdqryTB_OS_BALANCAOSB_FORMA_PAGTO.AsInteger);
  if ((Acao = 'I') or (Acao = 'A')) then
  begin
    if (objFormaPagto.FpgId = 0) then
    begin
      DMOSBalanca.fdqryTB_OS_BALANCAOSB_FORMA_PAGTO.Clear;
      dbedtOSB_FORMA_PAGTO.SetFocus;
      raise Exception.Create('Forma de Pagamento informada não Existe');
    end;
    if (objFormaPagto.FpgStatus = 'I') then
    begin
      DMOSBalanca.fdqryTB_OS_BALANCAOSB_FORMA_PAGTO.Clear;
      dbedtOSB_FORMA_PAGTO.SetFocus;
      edtDescricaoFormaPagto.Clear;
      raise Exception.Create('Forma de Pagamento INATIVA não pode ser informada no Pedido.');
    end;
  end;
  edtDescricaoFormaPagto.Text := objFormaPagto.FpgDescricao;
end;

procedure TFrmManOSBalanca.CarregarDadosFormaPagto2;
begin
  edtDescricaoFormaPagto2.Clear;
  if not(DMOSBalanca.fdqryTB_OS_BALANCAOSB_FORMA_PAGTO.AsInteger > 0) then
    Exit;
  objFormaPagto := UClassFormaPagto.RetornarDadosFormaPagto(DMOSBalanca.fdqryTB_OS_BALANCAOSB_FORMA_PAGTO.AsInteger);
  if ((Acao = 'I') or (Acao = 'A')) then
  begin
    if (objFormaPagto.FpgId = 0) then
    begin
      DMOSBalanca.fdqryTB_OS_BALANCAOSB_FORMA_PAGTO.Clear;
      dbedtOSB_FORMA_PAGTO2.SetFocus;
      raise Exception.Create('Forma de Pagamento informada não Existe');
    end;
    if (objFormaPagto.FpgStatus = 'I') then
    begin
      DMOSBalanca.fdqryTB_OS_BALANCAOSB_FORMA_PAGTO.Clear;
      dbedtOSB_FORMA_PAGTO2.SetFocus;
      raise Exception.Create('Forma de Pagamento INATIVA não pode ser informada no Pedido.');
    end;
  end;
  edtDescricaoFormaPagto2.Text := objFormaPagto.FpgDescricao;
end;

procedure TFrmManOSBalanca.CarregarDadosTecnico;
var
  vTecnico: TTecnico;
begin
  edtNomeTecnico.Clear;
  if (dbedtOSB_TECNICO.Text = EmptyStr) then
    Exit;
  vTecnico := UClassTecnico.RetornarDadosTecnico(DMOSBalanca.fdqryTB_OS_BALANCAOSB_TECNICO.AsInteger);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vTecnico.TecId = 0) then
      begin
        DMOSBalanca.fdqryTB_OS_BALANCAOSB_TECNICO.Clear;
        dbedtOSB_TECNICO.SetFocus;
        raise Exception.Create('Técnico informado não cadastrado');
      end;
    end;
    edtNomeTecnico.Text := vTecnico.TeclNome;
  finally
    FreeAndNil(vTecnico);
  end;
end;

procedure TFrmManOSBalanca.cxgrdRecebimentosDBTableView1REC_VALORPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  try
    UClassOSBalanca.CalcularValorOSBalanca(Acao);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOSBalanca.fdqryTB_OS_BALANCA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOSBalanca.dbedtOSB_CAIXAButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassCaixa.RetornarQueryPesquisa, 900, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Caixas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMOSBalanca.fdqryTB_OS_BALANCAOSB_CAIXA.AsInteger := DMCaixa.fdqryPESQUISA_CAIXACAX_ID.AsInteger;
      CarregarDadosCaixa;
    end;
  finally
    FrmPesquisar.Release;
    UClassCaixa.FecharQueryPesquisa;
  end;
end;

procedure TFrmManOSBalanca.dbedtOSB_CAIXAExit(Sender: TObject);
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

procedure TFrmManOSBalanca.dbedtOSB_CLIENTEButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassCliente.RetornaQueryPesquisa, 800, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Clientes';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMOSBalanca.fdqryTB_OS_BALANCAOSB_CLIENTE.AsInteger := DMCliente.fdqryPESQUISA_CLIENTECLI_ID.AsInteger;
        CarregarDadosCliente;
      end;
    finally
      FrmPesquisar.Release;
      UClassCliente.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOSBalanca.fdqryTB_OS_BALANCA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOSBalanca.dbedtOSB_CLIENTEExit(Sender: TObject);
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

procedure TFrmManOSBalanca.dbedtOSB_CLIENTEKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtOSB_CLIENTE.text = EmptyStr) then
    dbedtOSB_CLIENTEButtonClick(self);
end;

procedure TFrmManOSBalanca.dbedtOSB_DESCONTOExit(Sender: TObject);
begin
  inherited;
  try
    UClassOSBalanca.CalcularValorOSBalanca(Acao);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOSBalanca.fdqryTB_OS_BALANCA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOSBalanca.dbedtOSB_FORMA_PAGTO2ButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassFormaPagto.RetornarQueryPesquisa, 640, 400);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Forma Pagamento';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMOSBalanca.fdqryTB_OS_BALANCAOSB_FORMA_PAGTO.AsInteger := DMFormaPagto.fdqryPESQUISA_FORMA_PAGTOFPG_ID.AsInteger;
        CarregarDadosFormaPagto2;
      end;
    finally
      FrmPesquisar.Release;
      UClassFormaPagto.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOSBalanca.fdqryTB_OS_BALANCA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOSBalanca.dbedtOSB_FORMA_PAGTO2Exit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosFormaPagto2;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOSBalanca.dbedtOSB_FORMA_PAGTOButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassFormaPagto.RetornarQueryPesquisa, 640, 400);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Forma Pagamento';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMOSBalanca.fdqryTB_OS_BALANCAOSB_FORMA_PAGTO.AsInteger := DMFormaPagto.fdqryPESQUISA_FORMA_PAGTOFPG_ID.AsInteger;
        CarregarDadosFormaPagto;
      end;
    finally
      FrmPesquisar.Release;
      UClassFormaPagto.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOSBalanca.fdqryTB_OS_BALANCA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOSBalanca.dbedtOSB_FORMA_PAGTOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosFormaPagto;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOSBalanca.dbedtOSB_FORMA_PAGTOKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtOSB_FORMA_PAGTO.text = EmptyStr) then
    dbedtOSB_FORMA_PAGTOButtonClick(self);
end;

procedure TFrmManOSBalanca.dbedtOSB_TECNICOButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassTecnico.RetornaQueryPesquisa(), 600, 500);
    FrmPesquisar.Caption := Self.Caption + 'Técnico';
    try
      if frmPesquisar.ShowModal = mrOk then
      begin
        DMOSBalanca.fdqryTB_OS_BALANCAOSB_TECNICO.AsInteger := DMTecnico.fdqryPESQUISA_TECNICOTEC_ID.AsInteger;
        CarregarDadosTecnico;
      end;
    finally
      FrmPesquisar.Release;
      UClassTecnico.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOSBalanca.dbedtOSB_TECNICOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosTecnico;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOSBalanca.dbedtOSB_TECNICOKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtOSB_TECNICO.text = EmptyStr) then
    dbedtOSB_TECNICOButtonClick(self);
end;

procedure TFrmManOSBalanca.dbedtOSB_VALOR_RECEBIDO_CARTAOExit(Sender: TObject);
begin
  inherited;
  try
    UClassOSBalanca.CalcularValorOSBalanca(Acao);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOSBalanca.fdqryTB_OS_BALANCA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOSBalanca.dbedtOSB_VALOR_RECEBIDO_DINHEIROExit(
  Sender: TObject);
begin
  inherited;
  try
    UClassOSBalanca.CalcularValorOSBalanca(Acao);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOSBalanca.fdqryTB_OS_BALANCA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOSBalanca.dbedtOSB_VALOR_SERVICOExit(Sender: TObject);
begin
  inherited;
  try
    UClassOSBalanca.CalcularValorOSBalanca(Acao);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOSBalanca.fdqryTB_OS_BALANCA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOSBalanca.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  FreeAndNil(objFormaPagto);
  UClassOSBalanca.FecharQuerysLookup;
end;

procedure TFrmManOSBalanca.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Key = VK_F8) and (btnLancarFinanceiro.Enabled) and (btnLancarFinanceiro.Visible)  then
    btnLancarFinanceiro.Click;

  if (pgcManutencao.ActivePage.Name = 'tsFinanceiro') then
  begin
    if (Key = VK_F2) and (btnIncluirCheque.Enabled) and (btnIncluirCheque.Visible)  then
      btnIncluirCheque.Click
    else
    if (Key = VK_F3) and (btnAlterarCheque.Enabled) and (btnAlterarCheque.Visible) then
      btnAlterarCheque.Click
    else
    if (Key = VK_F4) and (btnVisualizarCheque.Enabled) and (btnVisualizarCheque.Visible) then
      btnVisualizarCheque.Click
    else
    if (Key = VK_F10) and (btnExcluirCheque.Enabled) and (btnExcluirCheque.Visible)  then
      btnExcluirCheque.Click
    else
    if (Key = VK_F6) and (btnFaturar.Enabled) and (btnFaturar.Visible)  then
      btnFaturar.Click
    else
    if (Key = VK_F7) and (btnLimparFinanceiro.Enabled) and (btnLimparFinanceiro.Visible)  then
      btnLimparFinanceiro.Click;
  end
  else
  if (pgcManutencao.ActivePage.Name = 'tsDadosPrincipais') then
  begin
    if (Key = VK_F2) and (btnIncluirItem.Enabled) and (btnIncluirItem.Visible)  then
      btnIncluirItem.Click
    else
    if (Key = VK_F3) and (btnAlterarItem.Enabled) and (btnAlterarItem.Visible) then
      btnAlterarItem.Click
    else
    if (Key = VK_F4) and (btnVisualizarItem.Enabled) and (btnVisualizarItem.Visible) then
      btnVisualizarItem.Click
    else
    if (Key = VK_F10) and (btnExcluirItem.Enabled) and (btnExcluirItem.Visible)  then
      btnExcluirItem.Click;
  end
end;

procedure TFrmManOSBalanca.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassOSBalanca.AbrirQuerysLookup;
    UClassOSBalanca.IniciarCadastro(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := DMOSBalanca.fdqryTB_OS_BALANCAOSB_ID.AsInteger;

    if ParametroAbertura.pString01 = 'REPLICANDO' then
    begin
      DMOSBalanca.fdqryTB_OS_BALANCAOSB_DT_FECHAMENTO.AsDateTime := 0;
      DMOSBalanca.fdqryTB_OS_BALANCAOSB_DT_EMISSAO.AsDateTime := getDate;
      DMOSBalanca.fdqryTB_OS_BALANCAOSB_STATUS.AsString := 'A';
    end;

    AjustarControlesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOSBalanca.fdqryTB_OS_BALANCA), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TFrmManOSBalanca.lbl8Click(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMProdGrupo.fdqryLISTA_GRUPO, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Grupo de Produtos';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMOSBalanca.fdqryTB_OS_BALANCAOSB_GRUPO_PRODUTO.AsInteger := DMProdGrupo.fdqryLISTA_GRUPOPGRU_ID.AsInteger;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TFrmManOSBalanca.pgcManutencaoChange(Sender: TObject);
begin
  inherited;
  if (pgcManutencao.ActivePage.Name = 'tsFinanceiro') then
  begin
    try
      if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem, 'FINANCEIRO')))   then
        raise Exception.Create(mensagem);
      AjustarControlesTela('FINANCEIRO');
    except
      on E : Exception do
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOSBalanca.fdqryTB_OS_BALANCA), mtWarning, [mbOK], 0);
      end;
    end;
  end;
end;

function TFrmManOSBalanca.ValidarCampos(var mensagem: string;
  pSituacao: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CLIENTE', DMOSBalanca.fdqryTB_OS_BALANCAOSB_CLIENTE.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtOSB_CLIENTE.SetFocus;
    Result := False;
    Exit;
  end;
  if (pSituacao = 'GRAVAR') then
  begin
    if (DMOSBalanca.fdqryTB_OS_BALANCAFC_TOTAL_FINANCEIRO.AsCurrency > 0) and
       (DMOSBalanca.fdqryTB_OS_BALANCAOSB_VALOR_TOTAL.AsCurrency <> DMOSBalanca.fdqryTB_OS_BALANCAFC_TOTAL_FINANCEIRO.AsCurrency)
    then
    begin
      mensagem := 'Valor Total da Ordem de Serviço diferente do Total de Financeiro - VERIFIQUE';
      AjustarControlesTela('FINANCEIRO');
      Result := False;
      Exit;
    end;
  end;
  Result := True;
end;

end.
