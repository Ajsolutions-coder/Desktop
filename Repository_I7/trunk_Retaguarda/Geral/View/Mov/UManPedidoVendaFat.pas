unit UManPedidoVendaFat;

interface

uses
  Winapi.Windows, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics,
  cxEdit,
  Data.DB,
  cxDBEdit, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, JvDBControls,
  cxTextEdit, Vcl.Mask, UClassCliente, UClassFormaPagto, UClassNaturezaOperacao,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, cxDBData,
  cxCheckBox, cxImageComboBox, Vcl.ImgList, cxCurrencyEdit, cxGridCustomView,
  JvBaseEdits, JvExMask, JvToolEdit, cxClasses, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, System.ImageList, UClassTabelaPreco, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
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
  dxSkinscxPCPainter, Vcl.Menus, cxGridCustomPopupMenu, cxGridPopupMenu, UDMBase,
  cxCalc, cxCalendar, cxMemo;

type
  TFrmManPedidoVendaFat = class(TFrmManPadrao)
    pnlCabecalho: TPanel;
    grpCabecalho: TGroupBox;
    lbl11: TLabel;
    lbl20: TLabel;
    dbedtPEV_DT_EMISSAO: TJvDBDateEdit;
    grpCalcular: TGroupBox;
    lbl14: TLabel;
    dbedtPEV_AJUSTE: TJvDBCalcEdit;
    btnCalcularNF: TBitBtn;
    pnlProdutos: TPanel;
    grpProdutos: TGroupBox;
    cxgrdItens: TcxGrid;
    cxgrdbtblvwItens: TcxGridDBTableView;
    cxgrdlvl1: TcxGridLevel;
    tsFinanceiro: TTabSheet;
    pnlFinanceiro: TPanel;
    grpAVista: TGroupBox;
    lbl6: TLabel;
    lbl42: TLabel;
    dbedtPEV_VALOR_RECEBIDO_DINHEIRO: TJvDBCalcEdit;
    dbedtPEV_VALOR_RECEBIDO_CARTAO: TJvDBCalcEdit;
    pnlControleRec2: TPanel;
    cxgrdRecebimentos2: TcxGrid;
    cxgrdbtblvw2: TcxGridDBTableView;
    cxgrdbclmn1: TcxGridDBColumn;
    cxgrdbclmn2: TcxGridDBColumn;
    cxgrdbclmn3: TcxGridDBColumn;
    cxgrdbclmn4: TcxGridDBColumn;
    cxgrdbclmn5: TcxGridDBColumn;
    cxgrdlvl2: TcxGridLevel;
    grpRecebimentos: TGroupBox;
    lbl7: TLabel;
    lbl8: TLabel;
    btnAlterarMarca: TSpeedButton;
    btnIncluirMarca: TSpeedButton;
    pnlRecebimento: TPanel;
    cxgrdRecebimentos: TcxGrid;
    cxgrdbtblvwRecebimentosDBTableView1: TcxGridDBTableView;
    cxgrdbclmnRecebimentosDBTableView1REC_STATUS: TcxGridDBColumn;
    cxgrdbclmnRecebimentosDBTableView1REC_DOCUMENTO: TcxGridDBColumn;
    cxgrdbclmnRecebimentosDBTableView1REC_DT_VENCIMENTO: TcxGridDBColumn;
    cxgrdbclmnRecebimentosDBTableView1REC_VALOR: TcxGridDBColumn;
    cxgrdbclmnRecebimentosDBTableView1VALOR_ABERTO: TcxGridDBColumn;
    cxgrdlvlRecebimentosLevel1: TcxGridLevel;
    edtFormaPagto: TcxTextEdit;
    pnlControleRecebimentos: TPanel;
    btnFaturar: TBitBtn;
    btnLimparFinanceiro: TBitBtn;
    btnCredito: TBitBtn;
    pnlTotais: TPanel;
    grpTotalizadores: TGroupBox;
    lbl15: TLabel;
    dbedtPEV_TOTAL_NOTA: TcxDBCurrencyEdit;
    lbl1: TLabel;
    dbedtPEV_DT_SAIDA: TJvDBDateEdit;
    cxgrdbclmnItensPEVI_SEQUENCIA: TcxGridDBColumn;
    cxgrdbclmnItensPEVI_PRODUTO: TcxGridDBColumn;
    cxgrdbclmnItensPEVI_QUANTIDADE: TcxGridDBColumn;
    cxgrdbclmnItensPEVI_UN_VENDA: TcxGridDBColumn;
    cxgrdbclmnItensPEVI_VALOR_UNITARIO: TcxGridDBColumn;
    cxgrdbclmnItensPEVI_VALOR_DESCONTO: TcxGridDBColumn;
    cxgrdbclmnItensPEVI_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdbclmnItensPEVI_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnItensPEVI_VALOR_ACRESCIMO: TcxGridDBColumn;
    lblAlertaEstoque: TLabel;
    dbedtPEV_ID: TcxDBTextEdit;
    btnFinanceiro: TBitBtn;
    cxgrdbclmnRecebimentosDBTableView1REC_ID: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw2REC_ID: TcxGridDBColumn;
    dbedtPEV_FORMA_PAGAMENTO: TJvDBComboEdit;
    ilFinanceiro: TImageList;
    lbl18: TLabel;
    btnIncluirTransportador: TSpeedButton;
    btnAlterarTransportador: TSpeedButton;
    lbl16: TLabel;
    dbedtPEV_TRANSPORTADOR: TJvDBComboEdit;
    edtTransportador: TcxTextEdit;
    lbl17: TLabel;
    btnAlterarCliente: TSpeedButton;
    btnIncluirCliente: TSpeedButton;
    lbl2: TLabel;
    dbedtPEV_CLIENTE: TJvDBComboEdit;
    edtRazaoCliente: TcxTextEdit;
    lbl19: TLabel;
    dbedtPEV_VOLUME: TJvDBCalcEdit;
    cxgrdbclmnItensESTOQUE_NF: TcxGridDBColumn;
    btn1: TSpeedButton;
    btnIncluirFormaPagto: TSpeedButton;
    lbl41: TLabel;
    lbl48: TLabel;
    dbedtPEV_NATUREZA_OPERACAO: TJvDBComboEdit;
    edtDescricaoNatOp: TcxTextEdit;
    lbl4: TLabel;
    btnAlterarVendedor: TSpeedButton;
    btnIncluirVendedor: TSpeedButton;
    lbl21: TLabel;
    dbedtPEV_VENDEDOR: TJvDBComboEdit;
    edtVendedor: TcxTextEdit;
    lbl3: TLabel;
    lbl10: TLabel;
    lbl5: TLabel;
    lbl32: TLabel;
    dbedtPEV_VALOR_TOTAL: TcxDBCurrencyEdit;
    dbedtPEV_VALOR_DESCONTO: TcxDBCurrencyEdit;
    dbedtPEV_VALOR_ACRESCIMO: TcxDBCurrencyEdit;
    dbedtPEV_SUB_TOTAL: TcxDBCurrencyEdit;
    btnBoleto: TBitBtn;
    lbl9: TLabel;
    dbedtPEV_VALOR_RECEBIDO_CREDITO: TJvDBCalcEdit;
    lbl55: TLabel;
    lbl56: TLabel;
    dbedtPEV_CAIXA: TJvDBComboEdit;
    edtNomeCaixa: TcxTextEdit;
    cxgrdbtblvwItensPEVI_VALOR_FRETE: TcxGridDBColumn;
    cxgrdbtblvwItensPEVI_QTDE_ESTOQUE: TcxGridDBColumn;
    cxgrdbtblvwItensPEVI_SUB_TOTAL: TcxGridDBColumn;
    cxgrdbtblvwItensPEVI_VALOR_COMISSAO: TcxGridDBColumn;
    cxgrdbtblvwItensPEVI_DESCONTO: TcxGridDBColumn;
    cxgrdbtblvwItensPEVI_ACRESCIMO: TcxGridDBColumn;
    cxgrdbtblvwItensPEVI_FRETE: TcxGridDBColumn;
    cxgrdbtblvwItensPEVI_COMISSAO: TcxGridDBColumn;
    cxgrdbtblvwItensPEVI_FATOR_CONVERSAO: TcxGridDBColumn;
    cxgrdbtblvwItensPEVI_QTDE_CONVERSAO: TcxGridDBColumn;
    cxgrdbtblvwItensPEVI_TIPO_PRODUTO: TcxGridDBColumn;
    cxgrdbtblvwItensPEVI_DESC_RATEADO: TcxGridDBColumn;
    cxgrdbtblvwItensPEVI_ACRESC_RATEADO: TcxGridDBColumn;
    cxgrdbtblvwItensPEVI_PESO_BRUTO: TcxGridDBColumn;
    cxgrdbtblvwItensPEVI_PESO_LIQUIDO: TcxGridDBColumn;
    cxgrdbtblvwItensPEVI_METRAGEM: TcxGridDBColumn;
    cxgrdbtblvwItensESTOQUE_RESERVADO: TcxGridDBColumn;
    cxgrdbtblvwItensESTOQUE_PRODUTO: TcxGridDBColumn;
    cxgrdbtblvwItensPMAR_DESCRICAO: TcxGridDBColumn;
    cxgrdbtblvwItensPGRU_DESCRICAO: TcxGridDBColumn;
    cxgrdbtblvwItensFC_ESTOQUE_DISPONIVEL: TcxGridDBColumn;
    cxgrdbtblvwItensPEVI_DESP_ACESSORIA: TcxGridDBColumn;
    cxgrdbtblvwItensPEVI_UNITARIO_FLEX: TcxGridDBColumn;
    cxgrdbtblvwItensPEVI_TOTAL_FLEX: TcxGridDBColumn;
    cxgrdbtblvwItensPEVI_SALDO_FLEX: TcxGridDBColumn;
    cxgrdbtblvwItensPEVI_VALOR_DOLLAR_UN: TcxGridDBColumn;
    cxgrdbtblvwItensPEVI_VALOR_DOLLAR: TcxGridDBColumn;
    cxgrdbtblvwItensPEVI_DOLLAR_ATUAL: TcxGridDBColumn;
    cxgrdbtblvwItensPEVI_TX_IMP: TcxGridDBColumn;
    cxgrdbtblvwItensPVNF_DESCRICAO: TcxGridDBColumn;
    cxgrdbtblvwItensPVNF_QUANTIDADE: TcxGridDBColumn;
    cxgrdbtblvwItensPVNF_VALOR_UNITARIO: TcxGridDBColumn;
    cxgrdbtblvwItensPVNF_VALOR_SUB_TOTAL: TcxGridDBColumn;
    cxgrdbtblvwItensPVNF_VALOR_DESCONTO: TcxGridDBColumn;
    cxgrdbtblvwItensPVNF_VALOR_DESPESAS: TcxGridDBColumn;
    cxgrdbtblvwItensPVNF_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdbtblvwItensPVNF_CFOP: TcxGridDBColumn;
    cxgrdbtblvwItensPVNF_NCM: TcxGridDBColumn;
    cxgrdbtblvwItensPVNF_VALOR_IMPOSTOS: TcxGridDBColumn;
    cxgrdbtblvwItensPVNF_ICMS_ORIGEM: TcxGridDBColumn;
    cxgrdbtblvwItensPVNF_ICMS_CSOSN: TcxGridDBColumn;
    cxgrdbtblvwItensPVNF_ICMS_CST: TcxGridDBColumn;
    cxgrdbtblvwItensPVNF_ICMS_BC: TcxGridDBColumn;
    cxgrdbtblvwItensPVNF_ICMS_VALOR: TcxGridDBColumn;
    cxgrdbtblvwItensPVNF_ICMS_ALIQ: TcxGridDBColumn;
    cxgrdbtblvwItensPVNF_ICMS_CRED_ALIQ: TcxGridDBColumn;
    cxgrdbtblvwItensPVNF_ICMS_CRED_VALOR: TcxGridDBColumn;
    cxgrdbtblvwItensPVNF_ICMS_ST_BC: TcxGridDBColumn;
    cxgrdbtblvwItensPVNF_ICMS_ST_VALOR: TcxGridDBColumn;
    cxgrdbtblvwItensPVNF_ICMS_ST_ALIQ: TcxGridDBColumn;
    cxgrdbtblvwItensPVNF_IPI_CST: TcxGridDBColumn;
    cxgrdbtblvwItensPVNF_IPI_VALOR: TcxGridDBColumn;
    cxgrdbtblvwItensPVNF_IPI_ALIQ: TcxGridDBColumn;
    cxgrdbtblvwItensPVNF_IPI_ENQ: TcxGridDBColumn;
    cxgrdbtblvwItensPVNF_PIS_CST: TcxGridDBColumn;
    cxgrdbtblvwItensPVNF_PIS_BC: TcxGridDBColumn;
    cxgrdbtblvwItensPVNF_PIS_ALIQ: TcxGridDBColumn;
    cxgrdbtblvwItensPVNF_PIS_VALOR: TcxGridDBColumn;
    cxgrdbtblvwItensPVNF_CONFINS_CST: TcxGridDBColumn;
    cxgrdbtblvwItensPVNF_CONFINS_BC: TcxGridDBColumn;
    cxgrdbtblvwItensPVNF_CONFINS_ALIQ: TcxGridDBColumn;
    cxgrdbtblvwItensPVNF_CONFINS_VALOR: TcxGridDBColumn;
    cxgrdbtblvwItensPVNF_ICMS_RED_BC: TcxGridDBColumn;
    cxgrdbtblvwItensPVNF_ICMS_MVA: TcxGridDBColumn;
    cxgrdbtblvwItensPVNF_ICMS_ST_RED_BC: TcxGridDBColumn;
    cxgrdbtblvwItensPVNF_CEST: TcxGridDBColumn;
    cxgrdbtblvwItensPVNF_ICMS_ALIQ_UF_DEST: TcxGridDBColumn;
    cxgrdbtblvwItensPVNF_ICMS_PARTILHA: TcxGridDBColumn;
    cxgrdbtblvwItensPVNF_ICMS_VALOR_DIFAL: TcxGridDBColumn;
    cxgrdbtblvwItensPVNF_ICMS_VALOR_UF_DEST: TcxGridDBColumn;
    cxgrdbtblvwItensPVNF_ICMS_VALOR_UF_ORIGEM: TcxGridDBColumn;
    cxgrdbtblvwItensPVNF_FCP_ALIQ: TcxGridDBColumn;
    cxgrdbtblvwItensPVNF_FCP_VALOR: TcxGridDBColumn;
    cxgrdbtblvwItensPVNF_ICMS_BC_UF_DEST: TcxGridDBColumn;
    cxgrdbtblvwItensPVNF_ICMS_ALIQ_INTER: TcxGridDBColumn;
    cxgrdbtblvwItensPVNF_CONFINS_NAT_REC: TcxGridDBColumn;
    cxgrdbtblvwItensPVNF_PIS_NAT_REC: TcxGridDBColumn;
    cxgrdbtblvwItensPVNF_IPI_BC: TcxGridDBColumn;
    cxgrdbtblvwItensPVNF_CODIGO_FCI: TcxGridDBColumn;
    cxgrdbtblvwItensPVNF_CONTEUDO_IMPORTACAO: TcxGridDBColumn;
    cxgrdbtblvwItensPRD_REFERENCIA: TcxGridDBColumn;
    cxgrdbtblvwItensPEVI_TOTAL_GERAL: TcxGridDBColumn;
    cxgrdbtblvwItensPEVI_AJUSTE: TcxGridDBColumn;
    pmOpcoes: TPopupMenu;
    SalvarGrade1: TMenuItem;
    RestaurarGradeDefault1: TMenuItem;
    Label1: TLabel;
    Label5: TLabel;
    dbedtPEV_VALOR_IPI: TcxDBCurrencyEdit;
    dbedtPEV_VALOR_ST: TcxDBCurrencyEdit;
    Label10: TLabel;
    dbedtPEV_TOTAL_GERAL: TcxDBCurrencyEdit;
    lbl44: TLabel;
    lbl45: TLabel;
    dbedtFC_VALOR_RECEBER_APRAZO: TcxDBCurrencyEdit;
    dbedtPEV_VALOR_TOTAL_RECEBIDO: TcxDBCurrencyEdit;
    tsAlerta: TTabSheet;
    Panel1: TPanel;
    dbedtPEV_OBSERVACAO: TcxDBMemo;
    procedure edtPedidoVendaExit(Sender: TObject);
    procedure btnCalcularNFClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnFinanceiroClick(Sender: TObject);
    procedure btnFaturarClick(Sender: TObject);
    procedure dbedtPEV_VALOR_RECEBIDO_DINHEIROExit(Sender: TObject);
    procedure dbedtPEV_VALOR_RECEBIDO_CARTAOExit(Sender: TObject);
    procedure btnLimparFinanceiroClick(Sender: TObject);
    procedure dbedtPEV_FORMA_PAGAMENTOExit(Sender: TObject);
    procedure dbedtPEV_FORMA_PAGAMENTOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbedtPEV_FORMA_PAGAMENTOButtonClick(Sender: TObject);
    procedure dbedtPEV_VENDEDORExit(Sender: TObject);
    procedure dbedtPEV_VENDEDORButtonClick(Sender: TObject);
    procedure dbedtPEV_VENDEDORKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbedtPEV_TRANSPORTADORExit(Sender: TObject);
    procedure dbedtPEV_TRANSPORTADORKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbedtPEV_TRANSPORTADORButtonClick(Sender: TObject);
    procedure cxgrdbtblvwItensCustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure btnIncluirClienteClick(Sender: TObject);
    procedure btnAlterarClienteClick(Sender: TObject);
    procedure btnAlterarVendedorClick(Sender: TObject);
    procedure btnIncluirVendedroClick(Sender: TObject);
    procedure btnIncluirFormaPagtoClick(Sender: TObject);
    procedure btn1Click(Sender: TObject);
    procedure btnIncluirTransportadorClick(Sender: TObject);
    procedure btnAlterarTransportadorClick(Sender: TObject);
    procedure btnBoletoClick(Sender: TObject);
    procedure dbedtPEV_NATUREZA_OPERACAOExit(Sender: TObject);
    procedure dbedtPEV_NATUREZA_OPERACAOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbedtPEV_NATUREZA_OPERACAOButtonClick(Sender: TObject);
    procedure dbedtPEV_CLIENTEExit(Sender: TObject);
    procedure dbedtPEV_CAIXAExit(Sender: TObject);
    procedure dbedtPEV_CAIXAButtonClick(Sender: TObject);
    procedure dbedtPEV_CAIXAKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure SalvarGrade1Click(Sender: TObject);
    procedure RestaurarGradeDefault1Click(Sender: TObject);
    procedure cxgrdbclmnRecebimentosDBTableView1REC_VALORPropertiesEditValueChanged(
      Sender: TObject);
    procedure cxgrdbclmn4PropertiesEditValueChanged(Sender: TObject);
    procedure cxgrdbtblvwRecebimentosDBTableView1FocusedRecordChanged(
      Sender: TcxCustomGridTableView; APrevFocusedRecord,
      AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure cxgrdbtblvw2FocusedRecordChanged(Sender: TcxCustomGridTableView;
      APrevFocusedRecord, AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure cxgrdbclmn3PropertiesEditValueChanged(Sender: TObject);
    procedure cxgrdbclmnRecebimentosDBTableView1REC_DT_VENCIMENTOPropertiesEditValueChanged(
      Sender: TObject);
  private
    { Private declarations }
    procedure AjustarControleTela(pSituacao: string);
    procedure CarregarDadosNatOp;
    procedure CarregarDadosCliente;
    procedure CarregarDadosTabela();
    procedure CarregarDadosFormaPagto;
    procedure CarregarDadosVendedor;
    procedure CarregarDadosTransportador;
    procedure CarregarDadosCaixa;
    procedure VerificarCreditoCliente;
    function ValidarCampos(var mensagem: string; pSituacao: string): Boolean;
    procedure PedirLiberacao();

  public
    { Public declarations }
  end;

var
  FrmManPedidoVendaFat: TFrmManPedidoVendaFat;
  vHint: THintWindow;
  vNaturezaOperacao: TNaturezaOperacao;
  vFormaPagto: TFormaPagto;
  objCliente: TCliente;
  vCreditoCliente: Currency; // Variavel que vai armazenar valor de Crédito do cliente
  vAjustarFormaPagto: string;
  vAjuste: Currency;
  vFoiLiberado: Boolean;

implementation

{$R *.dfm}

uses UDMPedidoVenda, UClassPedidoVenda, UClassGlobal, UClassRecebimento,
  UntPesquisar, UDMFormaPagto, UClassVendedor, UDMVendedor, UClassTransportador,
  UDMTransportador, UManCliente, UDMCliente, UManVendedor, UManFormaPagto,
  UManTransportador, UManBoletoConf, UClassBoleto, UDMBoleto,
  UManNotaFiscalEmitida, UDMNaturezaOperacao, UCadBoletoConf, UClassCaixa,
  UDMCaixa, UManLiberacaoSenha;

procedure TFrmManPedidoVendaFat.AjustarControleTela(pSituacao: string);
begin
  pnlDados.Enabled := True;
  pnlDadosPrincipais.Enabled := True;
  pnlFinanceiro.Enabled := (Acao = 'F');
  btnBoleto.Visible := False;

//  if ((Trim(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_MENSAGEM_ALERTA.AsString) <> EmptyStr) and (vFoiLiberado <> True)) then
//  begin
//    PedirLiberacao;
//
//  end
//  else
//  begin
    if (pSituacao = 'SHOW') then
    begin
      pgcManutencao.ActivePage := tsDadosPrincipais;
      tsFinanceiro.TabVisible := False;
      CarregarDadosNatOp;

      tsFinanceiro.TabVisible := (Acao <> 'F') and (vNaturezaOperacao.NopGeraFinanceiro = 'S');
      pnlCabecalho.Enabled    := (Acao = 'F');
      btnFinanceiro.Visible   := (Acao = 'F') and (vNaturezaOperacao.NopGeraFinanceiro = 'S');
      btnCalcularNF.Enabled   := (Acao = 'F') and (DMPedidoVenda.fdqryLISTA_RECEBIMENTO.RecordCount = 0) and (DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2.RecordCount = 0) ;
      dbedtPEV_AJUSTE.Enabled   := btnCalcularNF.Enabled;
      btnConfirmar.Enabled   := (Acao <> 'F') or not(vNaturezaOperacao.NopGeraFinanceiro = 'S');
      cxgrdbtblvwItens.OptionsSelection.CellSelect := (Acao = 'F');
      pnlCabecalho.Enabled := (Acao = 'F');

      lblAlertaEstoque.Visible := UClassPedidoVenda.VerificarItemEstoqueZerado(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger);
      CarregarDadosCliente;
      CarregarDadosTransportador;
      CarregarDadosVendedor;
      CarregarDadosFormaPagto;
      CarregarDadosCaixa;

      if (objCliente.CliAjustar = 'N') then
        dbedtPEV_AJUSTE.Enabled := False
      else
      begin
        if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_FORMA_PAGAMENTO.AsInteger > 0) then
          dbedtPEV_AJUSTE.Enabled := (vFormaPagto.FpgAjustar = 'S');
      end;

      dbedtPEV_VALOR_RECEBIDO_DINHEIRO.Enabled := False;
      dbedtPEV_VALOR_RECEBIDO_CARTAO.Enabled := False;
      btnLimparFinanceiro.Enabled := False;
      btnFaturar.Enabled := False;
      btnCredito.Enabled := False;
      if (Acao = 'F') then
      begin
        if (btnFinanceiro.Visible) then
          btnFinanceiro.SetFocus
        else
        if (dbedtPEV_AJUSTE.Enabled) then
          dbedtPEV_AJUSTE.SetFocus
        else
          btnCalcularNF.SetFocus;
      end;

//      //Se tiver mensagem de alerta mostra
//      if (Trim(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_MENSAGEM_ALERTA.AsString) <> EmptyStr) then
//        pgcManutencao.ActivePage := tsAlerta;
    end
    else
    if (pSituacao = 'CALCULAR') then
    begin
      btnFinanceiro.Enabled := (vNaturezaOperacao.NopGeraFinanceiro = 'S');
      btnConfirmar.Enabled  := not(vNaturezaOperacao.NopGeraFinanceiro = 'S');
    end
    else
    if (pSituacao = 'FINANCEIRO') then
    begin
      tsFinanceiro.TabVisible := True;
      pgcManutencao.ActivePage := tsFinanceiro;
      dbedtPEV_VALOR_RECEBIDO_DINHEIRO.Enabled := (Acao = 'F') ;
      dbedtPEV_VALOR_RECEBIDO_CARTAO.Enabled   := (Acao = 'F') ;
      btnFaturar.Enabled := (Acao = 'F') and (DMPedidoVenda.fdqryLISTA_RECEBIMENTO.RecordCount = 0) and (DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2.RecordCount = 0);
      btnLimparFinanceiro.Enabled := (Acao = 'F');
      btnCredito.Enabled := (btnFaturar.Enabled);
      btnCalcularNF.Enabled   := (Acao = 'F') and (DMPedidoVenda.fdqryLISTA_RECEBIMENTO.RecordCount = 0) and (DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2.RecordCount = 0) ;
      dbedtPEV_AJUSTE.Enabled   := btnCalcularNF.Enabled;
      if (Acao = 'F') then
      begin
        if (dbedtPEV_VALOR_RECEBIDO_DINHEIRO.Enabled) or (vFormaPagto.FpgEntrada = 'S') then
          dbedtPEV_VALOR_RECEBIDO_DINHEIRO.SetFocus
        else
        if (btnFaturar.Enabled) then
          btnFaturar.SetFocus;
      end;
    end
    else
    if (pSituacao = 'FATURAR') then
    begin
      pgcManutencao.ActivePage := tsFinanceiro;
      tsFinanceiro.TabVisible  := True;
      CarregarDadosFormaPagto;
      btnFaturar.Enabled := (Acao = 'F') and (DMPedidoVenda.fdqryLISTA_RECEBIMENTO.RecordCount = 0) and (DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2.RecordCount = 0);
      btnCalcularNF.Enabled   := (Acao = 'F') and (DMPedidoVenda.fdqryLISTA_RECEBIMENTO.RecordCount = 0) and (DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2.RecordCount = 0) ;
      dbedtPEV_AJUSTE.Enabled   := btnCalcularNF.Enabled;
      dbedtPEV_FORMA_PAGAMENTO.Enabled := btnFaturar.Enabled;
      btnCredito.Enabled := (btnFaturar.Enabled);
      //btnBoleto.Enabled := not(btnFaturar.Enabled);
      btnConfirmar.Enabled := not(btnFaturar.Enabled);
      dbedtPEV_VALOR_RECEBIDO_DINHEIRO.Enabled := (btnFaturar.Enabled);
      dbedtPEV_VALOR_RECEBIDO_CARTAO.Enabled := (btnFaturar.Enabled);
      btnLimparFinanceiro.Enabled := True;

      btnBoleto.Visible := (DMPedidoVenda.fdqryLISTA_RECEBIMENTO.RecordCount = 0) and (DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2.RecordCount > 0);
    end;
//  end;
end;

procedure TFrmManPedidoVendaFat.btnAlterarVendedorClick(Sender: TObject);
var
  vAberturaVendedor: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VENDEDOR.AsInteger > 0))then
    Exit;
  vAberturaVendedor.pInteger01 := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VENDEDOR.AsInteger;
  try
    FrmManVendedor := TFrmManVendedor.Create(Self, 'A', vAberturaVendedor);
    FrmManVendedor.ShowModal;
  finally
    FrmManVendedor.Release;
    dbedtPEV_VENDEDOR.SetFocus;
  end;
end;

procedure TFrmManPedidoVendaFat.btnBoletoClick(Sender: TObject);
var
  vStatusNF: string;
  vBoletoConf: Integer;
begin
  inherited;
  try
//    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NOTA_FISCAL.AsInteger > 0) then
//    begin
//      vStatusNF := UClassNotaFiscalEmitida.RetornarStatuNotaFiscal(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NOTA_FISCAL.AsInteger, DMPedidoVenda.fdtrnsPedidoVenda);
//      if (vStatusNF <> 'T') and (vStatusNF <> 'E') then
//        raise Exception.Create('Não é possível gerar Boleto de Venda vinculada a Nota fiscal que não foi Transmitida.');
//    end;
    // Boletos
    vBoletoConf := UClassBoleto.RetornarConfiguracaoPadrao();
    if (vBoletoConf = 0) then
    begin
      if (MessageDlg('Configuração padrão de boletos não informada, deseja configura-lo?', mtConfirmation, mbYesNo, 0) = mrYes) then
      begin
        Application.CreateForm(TFrmCadBoletoConf, FrmCadBoletoConf);
        try
          FrmCadBoletoConf.ShowModal;
        finally
          FreeAndNil(FrmCadBoletoConf);
        end;
      end
      else
        Exit;
    end;
    try
      UClassPedidoVenda.GerarBoletos(vBoletoConf);
      btnCancelar.Enabled := False;
      btnLimparFinanceiro.Enabled := False;
    except
      on E: Exception do
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
      end;
    end;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaFat.btn1Click(Sender: TObject);
var
  vAberturaFormaPgto: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_FORMA_PAGAMENTO.AsInteger > 0))then
    Exit;
  vAberturaFormaPgto.pInteger01 := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_FORMA_PAGAMENTO.AsInteger;
  try
    FrmManFormaPagto := TFrmManFormaPagto.Create(Self, 'A', vAberturaFormaPgto);
    FrmManFormaPagto.ShowModal;
  finally
    FrmManFormaPagto.Release;
  end;
end;

procedure TFrmManPedidoVendaFat.btnAlterarClienteClick(Sender: TObject);
var
  vAberturaCliente: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CLIENTE.AsInteger > 0))then
    Exit;
  vAberturaCliente.pInteger01 := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CLIENTE.AsInteger;
  try
    FrmManCliente := TFrmManCliente.Create(Self, 'A', vAberturaCliente);
    FrmManCliente.ShowModal;
  finally
    FrmManCliente.Release;
  end;
end;

procedure TFrmManPedidoVendaFat.btnAlterarTransportadorClick(Sender: TObject);
var
  vAberturaTransportador: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TRANSPORTADOR.AsInteger > 0))then
    Exit;
  vAberturaTransportador.pInteger01 := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TRANSPORTADOR.AsInteger;
  try
    frmManTransportador := TfrmManTransportador.Create(Self, 'A', vAberturaTransportador);
    frmManTransportador.ShowModal;
  finally
    frmManTransportador.Release;
    dbedtPEV_TRANSPORTADOR.SetFocus;
  end;
end;

procedure TFrmManPedidoVendaFat.btnCalcularNFClick(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Deseja aplicar novo ajuste aos itens do pedidos?', mtConfirmation, mbYesNo, 0) = mrYes) then
      UClassPedidoVenda.RecalcularItensPedidoNF(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_AJUSTE.AsCurrency) // Recalcular itens com novo ajuste
    else
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_AJUSTE.AsCurrency := vAjuste; // Cancelar alteração no ajuste
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryTB_PEDIDO_VENDA), mtWarning, [mbOK], 0);
    end;
  end;
//  try
//    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DT_SAIDA.AsDateTime < Date) then
//      raise Exception.Create('Data de saída não pode ser menor que a data atual');
//
//    vHint := TGlobal.GetInstance.MensagemAviso('CALCULANDO VALOR NOTA FISCAL...', 0);
//    try
//      if (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.State in [dsEdit]) then
//      begin
//        DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Post;
//      end;
//      // Excluir financeiro se houver algum gerado
//      UClassPedidoVenda.ExcluiFinanceiro('E');
//      UClassPedidoVenda.AtualizarQueryListaRecebimentos(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_ID.AsInteger);
////
////      // Calcular
////      // Se o pedido veio do Tablet não calcula desconto pois desconto já vem calculado
////      UClassPedidoVenda.CalcularValorNotaFiscal(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger,
////                                                DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_AJUSTE.AsCurrency,
////                                                DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ACRESC_DESC_NF.AsString);
//    finally
//      FreeAndNil(vHint);
//    end;
//
//    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TOTAL_NOTA.AsCurrency > 0) then
//    begin
//      vHint := TGlobal.GetInstance.MensagemAviso('GRAVANDO NOTA FISCAL...', 0);
//      try
//        UClassPedidoVenda.ExcluirNotaFiscal(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NOTA_FISCAL.AsInteger);
//        UClassPedidoVenda.GerarNotaFiscal;
//      finally
//        FreeAndNil(vHint);
//      end;
//    end;
//
//    DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_TOTAL_RECEBER.AsCurrency :=  DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_TOTAL.AsCurrency
//                                                                    + DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_IMPOSTO.AsCurrency;
//
//    AjustarControleTela('CALCULAR');
//  except
//    on E: Exception do
//    begin
//      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
//    end;
//  end;
end;

procedure TFrmManPedidoVendaFat.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (Acao = 'F') and (MessageDlg('Deseja Cancelar o Faturamento do Pedido?', mtConfirmation, mbYesNo, 0) = mrNo) then
      Exit;
    UClassPedidoVenda.FinalizarCadastro('CAN', Acao);
    ModalResult := mrCancel;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaFat.btnConfirmarClick(Sender: TObject);

begin
  inherited;
  try
    if (Acao = 'F') and (not(ValidarCampos(mensagem, 'GRAVAR'))) then
      raise Exception.Create(mensagem);
    if (Acao = 'C') and (MessageDlg('Deseja Cancelar o Faturamento do Pedido?', mtConfirmation, mbYesNo, 0) = mrNo) then
      Exit;

    // Qdo não gera financeiro ainda não poccui NFE
    if (Acao = 'F') and not(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NOTA_FISCAL.AsInteger > 0) then
    begin
      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TOTAL_NOTA.AsCurrency > 0) then
      begin
        vHint := TGlobal.GetInstance.MensagemAviso('GRAVANDO NOTA FISCAL...', 0);
        try
          UClassPedidoVenda.ExcluirNotaFiscal(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NOTA_FISCAL.AsInteger);
          UClassPedidoVenda.GerarNotaFiscal;
        finally
          FreeAndNil(vHint);
        end;
      end;
    end;

    UClassPedidoVenda.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaFat.btnFaturarClick(Sender: TObject);
begin
  inherited;
  try
    if not (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_FORMA_PAGAMENTO.AsInteger > 0) then
    begin
      raise Exception.Create('Forma de Pagamento não informada. VERIFIQUE!');
    end;
    // Se Valor á Receber à Vista Menor que Valor Recebido
    if (TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBER_AVISTA.AsCurrency, 2) >
        TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_TOTAL_RECEBIDO.AsCurrency, 2))
    then
    begin
      dbedtPEV_VALOR_RECEBIDO_DINHEIRO.SetFocus;
      raise Exception.Create('Valor Recebido não pode ser menor que Valor a Receber à Vista. VERIFIQUE!');
    end;

    // Se Forma de Pagto com Entrada e Valor Recebido igual a Zero
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_PARCELAS.First;
    //if (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_PARCELASPEVP_DIAS.AsInteger <= 0) and (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_PARCELASPEVP_DIAS.AsInteger <= 0) then
    if ((vFormaPagto.FpgEntrada = 'S')and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_TOTAL_RECEBIDO.AsCurrency <= 0)) then
    begin
      dbedtPEV_VALOR_RECEBIDO_DINHEIRO.SetFocus;
      raise Exception.Create('Forma de Pagamento  com entrada, é nesessário informar o Valor Recebido. VERIFIQUE!');
    end;

    // Se Forma de Pagto com Entrada e apenas 1 parcela e Valor Recebido menor que Valor Total a Receber
    if (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_PARCELAS.RecordCount <= 0) and (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_PARCELASPEVP_DIAS.AsInteger <= 0) and
       (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_TOTAL_RECEBIDO.AsCurrency <> DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TOTAL_GERAL.AsCurrency) then
    begin
      dbedtPEV_VALOR_RECEBIDO_DINHEIRO.SetFocus;
      raise Exception.Create('Forma de Pagamento à Vista, é necessário que o Total Recebido seja igual ao Total a Receber. VERIFIQUE!');
    end;

    // Valor Recebido não pode ser maior que Valor a receber
    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_TOTAL_RECEBIDO.AsCurrency > DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TOTAL_GERAL.AsCurrency) then
    begin
      dbedtPEV_VALOR_RECEBIDO_DINHEIRO.SetFocus;
      raise Exception.Create('Total Recebido não pode ser maior que Total a Receber. VERIFIQUE!');
    end;

    if (((Acao = 'I') or (Acao = 'A')) and (MessageDlg('Deseja Gerar Financeiro?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    vHint := TGlobal.GetInstance.MensagemAviso('GERANDO FINANCEIRO...', 100);
    try
      UClassPedidoVenda.GerarFinanceiro();
    finally
      FreeAndNil(vHint);
    end;
    vHint := TGlobal.GetInstance.MensagemAviso('GRAVANDO FINANCEIRO...', 0);
    try
      UClassPedidoVenda.AtualizarQueryListaRecebimentos(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger);
      UClassPedidoVenda.CalcularValorRecebido();
      AjustarControleTela('FATURAR');
    finally
      FreeAndNil(vHint);
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaFat.btnFinanceiroClick(Sender: TObject);
begin
  inherited;
  try
    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DT_SAIDA.AsDateTime < Date) then
      raise Exception.Create('Data de saída não pode ser menor que a data atual');

    if (Acao = 'F') then
    begin
      if ((DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_TOTAL_RECEBIDO.AsCurrency = 0)) then
        VerificarCreditoCliente;
      if ((DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBER_AVISTA.AsCurrency > 0) or (vFormaPagto.FpgEntrada = 'E'))
         and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_TOTAL_RECEBIDO.AsCurrency = 0) then
      begin
        DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_DINHEIRO.AsCurrency := TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBER_AVISTA.AsCurrency, 2)
                                                                         - TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_TOTAL_RECEBIDO.AsCurrency, 2);
        if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_DINHEIRO.AsCurrency < 0) then
          DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_DINHEIRO.AsCurrency := 0;
      end;

      // Gerar Nota Fiscal
      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TOTAL_NOTA.AsCurrency > 0) then
      begin
        vHint := TGlobal.GetInstance.MensagemAviso('GRAVANDO NOTA FISCAL...', 0);
        try
          UClassPedidoVenda.ExcluirNotaFiscal(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NOTA_FISCAL.AsInteger);
          UClassPedidoVenda.GerarNotaFiscal;
        finally
          FreeAndNil(vHint);
        end;
      end;
    end;
    AjustarControleTela('FINANCEIRO');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaFat.btnIncluirClienteClick(Sender: TObject);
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

procedure TFrmManPedidoVendaFat.btnIncluirFormaPagtoClick(Sender: TObject);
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
  // Comita Transação Forma Pgto para gravar no banco
  // e não dar erro de chave estrangeira ao gravar Recebimento
  if (DMFormaPagto.fdtrnsFormaPagto.Active) then
    DMFormaPagto.fdtrnsFormaPagto.CommitRetaining;
end;

procedure TFrmManPedidoVendaFat.btnIncluirTransportadorClick(Sender: TObject);
var
  vAberturaTransportador: TParametro;
begin
  inherited;
  vAberturaTransportador.pInteger01 := 0;
  try
    frmManTransportador := TfrmManTransportador.Create(Self, 'I', vAberturaTransportador);
    frmManTransportador.ShowModal;
  finally
    frmManTransportador.Release;
    dbedtPEV_TRANSPORTADOR.SetFocus;
  end;
  // Comita Transação Transportador para gravar no banco
  // e não dar erro de chave estrangeira ao gravar Recebimento
  if (DMTransportador.fdtransTransportador.Active) then
    DMTransportador.fdtransTransportador.CommitRetaining;
end;

procedure TFrmManPedidoVendaFat.btnIncluirVendedroClick(Sender: TObject);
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
    dbedtPEV_VENDEDOR.SetFocus;
  end;
  // Comita Transação Vendedor para gravar no banco
  // e não dar erro de chave estrangeira ao gravar Recebimento
  if (DMVendedor.fdtrnsVendedor.Active) then
    DMVendedor.fdtrnsVendedor.CommitRetaining;
end;

procedure TFrmManPedidoVendaFat.btnLimparFinanceiroClick(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Deseja Limpar o Finaceiro do Pedido de Venda para gerá-lo novamente?', mtConfirmation, mbYesNo, 0) = mrNo) then
      Exit;
    vHint := TGlobal.GetInstance.MensagemAviso('LIMPANDO FINANCEIRO...', 100);
    try
      UClassPedidoVenda.ExcluiFinanceiro('E');
      UClassPedidoVenda.AtualizarQueryListaRecebimentos(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger);
    finally
      FreeAndNil(vHint);
    end;
    AjustarControleTela('FATURAR');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaFat.CarregarDadosCaixa;
var
  vCaixa: TCaixa;
begin
  if (dbedtPEV_CAIXA.Text = EmptyStr) then
  begin
    edtNomeCaixa.Clear;
    Exit;
  end;
  vCaixa := UClassCaixa.RetornaDadosCaixa(StrToInt(dbedtPEV_CAIXA.Text));
  try
    if (Acao = 'I') and (vCaixa.PCaxId = 0) then
    begin
      MessageDlg('Caixa não encontrada, verifique!', mtWarning, [mbOk], 0);
      dbedtPEV_CAIXA.Clear;
      dbedtPEV_CAIXA.SetFocus;
      Exit;
    end;
    edtNomeCaixa.Text := vCaixa.PCaxNome;
    dbedtPEV_CAIXA.Enabled := (vCaixa.PCaxTipo <> 'P');
  finally
    FreeAndNil(vCaixa);
  end;
end;

procedure TFrmManPedidoVendaFat.CarregarDadosCliente;
begin
  edtRazaoCliente.Clear;
  if (not (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CLIENTE.AsInteger > 0)) then
    exit;
  //Carregando o objeto cliente;
  objCliente := UClassCliente.RetornarDadosCliente(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CLIENTE.AsInteger);
  if (Acao = 'F') then
  begin
    if (objCliente.CliMsgAlerta <> EmptyStr) then
        Application.MessageBox(PWideChar(objCliente.CliMsgAlerta), 'Mensagem de Alerta do Cliente', mb_iconinformation + mb_ok);
    // Ajuste busca do cliente mas se forma de pagamento não permitir Ajustar ai o ajuste pega da forma de pagamento%
    if (objCliente.CliAjuste > 0) then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_AJUSTE.AsCurrency := objCliente.CliAjuste;
    vAjustarFormaPagto := objCliente.CliAlterarFormaPagto;
  end;
  //Carregando os campos
  edtRazaoCliente.Text    := objCliente.CliRSocialNome;
end;

procedure TFrmManPedidoVendaFat.CarregarDadosFormaPagto;
begin
  edtFormaPagto.Clear;
  if (dbedtPEV_FORMA_PAGAMENTO.Text = EmptyStr) then
    Exit;
  vFormaPagto := UClassFormaPagto.RetornarDadosFormaPagto(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_FORMA_PAGAMENTO.AsInteger);
  if (Acao = 'F') then
  begin
    // Ajuste busca do cliente mas se forma de pagamento não permitir Ajustar ai o ajuste volta pra 100%
    if (vFormaPagto.FpgAjustar = 'N') then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_AJUSTE.AsCurrency := vFormaPagto.FpgAjuste;

    if (vFormaPagto.FpgId = 0) then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_FORMA_PAGAMENTO.Clear;
      raise Exception.Create('Forma de Pagamento informada não Existe');
    end;
    if (vFormaPagto.FpgStatus = 'I') then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_FORMA_PAGAMENTO.Clear;
      edtFormaPagto.Clear;
      raise Exception.Create('Forma de Pagamento INATIVA não pode ser informada na Nota Fiscal.');
    end;
    CarregarDadosTabela();
    dbedtPEV_FORMA_PAGAMENTO.Enabled := (vAjustarFormaPagto <> 'N');
  end;
  edtFormaPagto.Text := vFormaPagto.FpgDescricao;
end;

procedure TFrmManPedidoVendaFat.CarregarDadosNatOp;
begin
  if (dbedtPEV_NATUREZA_OPERACAO.Text = EmptyStr) then
    Exit;
  vNaturezaOperacao := UClassNaturezaOperacao.RetornarDadosNatOp(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NATUREZA_OPERACAO.AsInteger);
  edtDescricaoNatOp.Text := vNaturezaOperacao.NopDescricao;
  if (Acao = 'I') or (Acao = 'A') or (Acao = 'F') then
  begin
    if (vNaturezaOperacao.NopId = 0) then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NATUREZA_OPERACAO.Clear;
      raise Exception.Create('Natureza de operação informada não Existe');
    end;
    if (vNaturezaOperacao.NopEmitirReceber = 'R') then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NATUREZA_OPERACAO.Clear;
      edtDescricaoNatOp.Clear;
      raise Exception.Create('Natureza de operação informada deve ser de EMISSÃO');
    end;
    if not(vNaturezaOperacao.NopDestinatarioRemetente = 'C') then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NATUREZA_OPERACAO.Clear;
      edtDescricaoNatOp.Clear;
      raise Exception.Create('Natureza de operação informada deve ser destinada a CLIENTE');
    end;
    if (vNaturezaOperacao.NopStatus = 'I') then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NATUREZA_OPERACAO.Clear;
      edtDescricaoNatOp.Clear;
      raise Exception.Create('Natureza de operação INATIVA não pode ser informada no Pedido.');
    end;
  end;
end;

procedure TFrmManPedidoVendaFat.CarregarDadosTabela;
var
  vTabelaPreco : TTabelaPreco;
begin
  if not(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TABELA_PRECO.AsInteger > 0) then
    Exit;

  vTabelaPreco := UClassTabelaPreco.RetornaDadosTabelaPreco(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TABELA_PRECO.AsInteger);

  if (vTabelaPreco.TbpFormaPagto > 0) then
  begin
    if (vTabelaPreco.TbpAlteraFormaPagto = 'N') then
    begin
      vAjustarFormaPagto := 'N';
    end;
  end;
end;

procedure TFrmManPedidoVendaFat.CarregarDadosTransportador;
var
  vTransportador : TTransportador;
begin
  if not(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TRANSPORTADOR.AsInteger > 0) then
    Exit;
  vTransportador := UClassTransportador.RetornarDadosTransportador(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TRANSPORTADOR.AsInteger);
  edtTransportador.Text := vTransportador.TranspRSocialNome;
  if (Acao = 'I') or (Acao = 'A') then
  begin
    if (vTransportador.TranspId = 0) then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TRANSPORTADOR.Clear;
      edtTransportador.Clear;
      dbedtPEV_TRANSPORTADOR.SetFocus;
      raise Exception.Create('Transportador informada não existe.');
    end;
    if (vTransportador.TranspStatus = 'I') then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TRANSPORTADOR.Clear;
      edtTransportador.Clear;
      dbedtPEV_TRANSPORTADOR.SetFocus;
      raise Exception.Create('Transportador INATIVO não pode ser informado.');
    end;
  end;
end;

procedure TFrmManPedidoVendaFat.CarregarDadosVendedor;
var
  vVendedor : TVendedor;
begin
  if not(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VENDEDOR.AsInteger > 0) then
    Exit;

  vVendedor := UClassVendedor.RetornarDadosVendedor(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VENDEDOR.AsInteger);

  //Pego comissão se o campo estiver vazio
  if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_COMISSAO.IsNull) then
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_COMISSAO.AsCurrency := vVendedor.VdrComissao ;

  if (vVendedor.VdrApelido <> EmptyStr) then
    edtVendedor.Text := vVendedor.VdrApelido
  else
    edtVendedor.Text := vVendedor.VdrRSocialNome;

  if (Acao = 'I') or (Acao = 'A') then
  begin
    if (vVendedor.VdrId = 0) then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VENDEDOR.Clear;
      edtVendedor.Clear;
      dbedtPEV_VENDEDOR.SetFocus;
      raise Exception.Create('Vendedor informada não Existe');
    end;
    if (vVendedor.VdrStatus = 'I') then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VENDEDOR.Clear;
      edtVendedor.Clear;
      dbedtPEV_VENDEDOR.SetFocus;
      raise Exception.Create('Vendedor INATIVO não pode ser informado');
    end;
  end;
end;

procedure TFrmManPedidoVendaFat.cxgrdbclmn3PropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  if (DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2.State in [dsEdit, dsInsert]) then
    DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2.Post;
  DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2.Refresh;
end;

procedure TFrmManPedidoVendaFat.cxgrdbclmn4PropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  // Recalcular valor parcelas
  DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2.Refresh;
  UClassPedidoVenda.CalcularValorPedidoVenda(Acao);
  UClassPedidoVenda.RecalcularParcelasN(DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2REC_ID.AsInteger);
  UClassPedidoVenda.CalcularValorPedidoVenda(Acao);
end;

procedure TFrmManPedidoVendaFat.cxgrdbclmnRecebimentosDBTableView1REC_DT_VENCIMENTOPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  if (DMPedidoVenda.fdqryLISTA_RECEBIMENTO.State in [dsEdit, dsInsert]) then
    DMPedidoVenda.fdqryLISTA_RECEBIMENTO.Post;
  DMPedidoVenda.fdqryLISTA_RECEBIMENTO.Refresh;
end;

procedure TFrmManPedidoVendaFat.cxgrdbclmnRecebimentosDBTableView1REC_VALORPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
    // Recalcular valor parcelas
  DMPedidoVenda.fdqryLISTA_RECEBIMENTO.Refresh;
  UClassPedidoVenda.CalcularValorPedidoVenda(Acao);
  UClassPedidoVenda.RecalcularParcelasS(DMPedidoVenda.fdqryLISTA_RECEBIMENTOREC_ID.AsInteger);
  UClassPedidoVenda.CalcularValorPedidoVenda(Acao);
end;

procedure TFrmManPedidoVendaFat.cxgrdbtblvw2FocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
  inherited;
  cxgrdbclmn4.Options.Editing := (DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2REC_STATUS.AsString = 'AB') and (DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2REC_TIPO.AsString = 'DP');
end;

procedure TFrmManPedidoVendaFat.cxgrdbtblvwItensCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if (AViewInfo.GridRecord.Values[cxgrdbclmnItensESTOQUE_NF.Index] <= 0)then
  begin
    ACanvas.Canvas.Font.Color := $000000B9;
  end;
end;

procedure TFrmManPedidoVendaFat.cxgrdbtblvwRecebimentosDBTableView1FocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
  inherited;
  cxgrdbclmnRecebimentosDBTableView1REC_VALOR.Options.Editing := (DMPedidoVenda.fdqryLISTA_RECEBIMENTOREC_STATUS.AsString = 'AB') and (DMPedidoVenda.fdqryLISTA_RECEBIMENTOREC_TIPO.AsString = 'DP');
end;

procedure TFrmManPedidoVendaFat.dbedtPEV_CAIXAButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassCaixa.RetornarQueryPesquisa, 900, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Caixas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CAIXA.AsInteger := DMCaixa.fdqryPESQUISA_CAIXACAX_ID.AsInteger;
      CarregarDadosCaixa;
      dbedtPEV_CAIXA.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassCaixa.FecharQueryPesquisa;
  end;
end;

procedure TFrmManPedidoVendaFat.dbedtPEV_CAIXAExit(Sender: TObject);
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

procedure TFrmManPedidoVendaFat.dbedtPEV_CAIXAKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtPEV_CAIXA.Text = EmptyStr) then
    dbedtPEV_CAIXAButtonClick(sender);
end;

procedure TFrmManPedidoVendaFat.dbedtPEV_CLIENTEExit(Sender: TObject);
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

procedure TFrmManPedidoVendaFat.dbedtPEV_FORMA_PAGAMENTOButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassFormaPagto.RetornarQueryPesquisa, 640, 400);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Forma Pagamento';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_FORMA_PAGAMENTO.AsInteger := DMFormaPagto.fdqryPESQUISA_FORMA_PAGTOFPG_ID.AsInteger;
        CarregarDadosFormaPagto;
      end;
      dbedtPEV_FORMA_PAGAMENTO.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassFormaPagto.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryTB_PEDIDO_VENDA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaFat.dbedtPEV_FORMA_PAGAMENTOExit(Sender: TObject);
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

procedure TFrmManPedidoVendaFat.dbedtPEV_FORMA_PAGAMENTOKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((Key = VK_RETURN) and (dbedtPEV_FORMA_PAGAMENTO.Text = EmptyStr)) then
    dbedtPEV_FORMA_PAGAMENTOButtonClick(self);
end;

procedure TFrmManPedidoVendaFat.dbedtPEV_NATUREZA_OPERACAOButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassNaturezaOperacao.RetornarQueryPesquisa('E'), 800, 500);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Natureza Operação';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NATUREZA_OPERACAO.AsInteger := DMNaturezaOperacao.fdqryPESQUISA_NAT_OPNOP_ID.AsInteger;
        CarregarDadosNatOp;
      end;
    finally
      FrmPesquisar.Release;
      UClassNaturezaOperacao.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryTB_PEDIDO_VENDA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaFat.dbedtPEV_NATUREZA_OPERACAOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosNatOp;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaFat.dbedtPEV_NATUREZA_OPERACAOKeyDown(
  Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((Key = VK_RETURN) and (dbedtPEV_NATUREZA_OPERACAO.Text = EmptyStr)) then
    dbedtPEV_NATUREZA_OPERACAOButtonClick(self);
end;

procedure TFrmManPedidoVendaFat.dbedtPEV_TRANSPORTADORButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassTransportador.RetornaQueryPesquisa, 895, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Transportador';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TRANSPORTADOR.AsString := DMTransportador.fdqryPESQUISA_TRANSPORTADORTRANSP_ID.AsString;
        CarregarDadosTransportador;
      end;
      dbedtPEV_TRANSPORTADOR.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassTransportador.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaFat.dbedtPEV_TRANSPORTADORExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosTransportador;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaFat.dbedtPEV_TRANSPORTADORKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtPEV_TRANSPORTADOR.text = EmptyStr) then
    dbedtPEV_TRANSPORTADORButtonClick(self);
end;

procedure TFrmManPedidoVendaFat.dbedtPEV_VALOR_RECEBIDO_CARTAOExit(
  Sender: TObject);
begin
  inherited;
  UClassPedidoVenda.CalcularValorRecebido();
end;

procedure TFrmManPedidoVendaFat.dbedtPEV_VALOR_RECEBIDO_DINHEIROExit(
  Sender: TObject);
begin
  inherited;
  UClassPedidoVenda.CalcularValorRecebido();
end;

procedure TFrmManPedidoVendaFat.dbedtPEV_VENDEDORButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassVendedor.RetornarQueryPesquisa(), 830, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Vendedor';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VENDEDOR.AsString := DMVendedor.fdqryPESQUISA_VENDEDORVDR_ID.AsString;
        CarregarDadosVendedor;
      end;
      dbedtPEV_VENDEDOR.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassVendedor.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaFat.dbedtPEV_VENDEDORExit(Sender: TObject);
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

procedure TFrmManPedidoVendaFat.dbedtPEV_VENDEDORKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtPEV_VENDEDOR.text = EmptyStr) then
    dbedtPEV_VENDEDORButtonClick(self);
end;

procedure TFrmManPedidoVendaFat.edtPedidoVendaExit(Sender: TObject);
begin
  inherited;
  try
//    ParametroAbertura.pInteger01 := StrToInt(edtPedidoVenda.Text);
    // Abrir Query para Faturar
    UClassPedidoVenda.IniciarCadastro('F', ParametroAbertura);
    if not(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger > 0) then
      raise Exception.Create('Pedido não encontrado!');

  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryTB_PEDIDO_VENDA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaFat.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (pgcManutencao.ActivePage = tsDadosPrincipais) then
  begin
    if (Key = VK_F2) and (btnCalcularNF.Enabled) then
      btnCalcularNF.Click
    else
    if (Key = VK_F9) and (btnFinanceiro.Enabled) and (btnFinanceiro.Visible) then
      btnFinanceiro.Click;
  end
  else
  if (pgcManutencao.ActivePage = tsFinanceiro) then
  begin
    if (Key = VK_F7) and (btnLimparFinanceiro.Enabled) then
      btnLimparFinanceiro.Click
    else
    if (Key = VK_F8) and (btnFaturar.Enabled)then
      btnFaturar.Click
    else
    if (Key = VK_F5) and (btnCredito.Enabled) and (btnCredito.Visible) then
      btnCredito.Click
    else
    if (Key = VK_F3) and (btnBoleto.Enabled) and (btnBoleto.Visible)then
      btnBoleto.Click;
  end;
end;

procedure TFrmManPedidoVendaFat.FormShow(Sender: TObject);
begin
  inherited;
  try
    // Abrir layout Grade Salva
    if FileExists(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini') then
      cxgrdbtblvwItens.RestoreFromIniFile(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini');
//    .......................................................................................................................
    UClassPedidoVenda.IniciarCadastro('F', ParametroAbertura);
    vAjuste := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_AJUSTE.AsCurrency;
    AjustarControleTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryTB_PEDIDO_VENDA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaFat.PedirLiberacao;
begin
  if (Assigned(FrmManLiberacaoSenha)) then
    Exit;
  Application.CreateForm(TFrmManLiberacaoSenha, FrmManLiberacaoSenha);
  try
    if (FrmManLiberacaoSenha.ShowModal = mrOk) then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_USUARIO_LIBERACAO.AsInteger  := FrmManLiberacaoSenha.vUsuarioLiberacao;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_SENHA_LIBERACAO.AsInteger    := FrmManLiberacaoSenha.vSenhaId;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DT_LIBERACAO.AsDateTime      := getNow;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString := 'A';
      vFoiLiberado := (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_SENHA_LIBERACAO.AsInteger > 0);
    end
    else
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString := 'B';
      vFoiLiberado := False;
    end;

  finally
    FreeAndNil(FrmManLiberacaoSenha);
  end
end;

procedure TFrmManPedidoVendaFat.RestaurarGradeDefault1Click(Sender: TObject);
begin
  inherited;
  try
    vHint := TGlobal.GetInstance.MensagemAviso('ARQUIVO DE CONFIGURAÇÃO DELETADO', 2000);
    DeleteFile(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini');
  finally
    FreeAndNil(vHint);
  end;
end;

procedure TFrmManPedidoVendaFat.SalvarGrade1Click(Sender: TObject);
begin
  inherited;
  try
    vHint := TGlobal.GetInstance.MensagemAviso('GRADE SALVA COM SUCESSO', 1500);
    if not(DirectoryExists(ExtractFilePath(Application.ExeName) + '\Grids')) then
      CreateDir(ExtractFilePath(Application.ExeName) + '\Grids');

    cxgrdbtblvwItens.StoreToIniFile(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini');
  finally
    FreeAndNil(vHint);
  end;
end;

function TFrmManPedidoVendaFat.ValidarCampos(var mensagem: string;
  pSituacao: string): Boolean;
begin
  if (pSituacao = 'GRAVAR') then
  begin
    if (TGlobal.GetInstance.EmpcValidarCaixa = 'S') and not(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CAIXA.AsInteger > 0) and
       ((DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_DINHEIRO.AsCurrency > 0) or (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CARTAO.AsCurrency > 0)) then
    begin
      mensagem := 'Antes de Gravar informe o Caixa!';
      pgcManutencao.ActivePage := tsFinanceiro;
      dbedtPEV_CAIXA.SetFocus;
      Result := False;
      Exit;
    end;
    if (vNaturezaOperacao.NopGeraFinanceiro = 'S') and ((DMPedidoVenda.fdqryLISTA_RECEBIMENTO.RecordCount = 0) and (DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2.RecordCount = 0)) then
    begin
      mensagem := 'Não gerado financeiro da Nota Fiscal - VERIFIQUE';
      AjustarControleTela('FINANCEIRO');
      Result := False;
      Exit;
    end;
//    if (vNaturezaOperacao.NopGeraFinanceiro = 'S') and (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsCurrency <> DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_TOTAL_FINANCEIRO.AsCurrency) then
//    begin
//      mensagem := 'Valor Total da Nota Fiscal diferente do Total de Financeiro - VERIFIQUE';
//      AjustarControlesTela('FINANCEIRO');
//      Result := False;
//      Exit;
//    end;
  end;
  Result := True;
end;

procedure TFrmManPedidoVendaFat.VerificarCreditoCliente;
begin
  // Buscar total de créditos em aberto do cliente
  try
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CREDITO.AsCurrency := 0;
    vCreditoCliente := UClassRecebimento.TotalRecebimentosCliente(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CLIENTE.AsInteger, 'S', 'CR', DMPedidoVenda.fdtrnsPedidoVenda);
    if (vCreditoCliente > 0) then
    begin
      if (MessageDlg('Cliente possui Crédito. Deseja utilizá-lo nessa venda', mtConfirmation, mbYesNo, 0) = mrYes) then
      begin
        if (vCreditoCliente > DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_TOTAL.AsCurrency) then
        begin
          vCreditoCliente := 0;
          raise Exception.Create('Não foi possível utilizar Valor de Crédito, não pode ser maior que Total da Venda');
        end;
        DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CREDITO.AsCurrency := vCreditoCliente;
        UClassPedidoVenda.CalcularValorRecebido;
      end;
    end;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

end.

