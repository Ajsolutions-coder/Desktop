unit UManPedidoVendaItem;

interface

uses
  Winapi.Windows, System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls,
  cxContainer, cxEdit, cxDBEdit,
  JvDBCombobox, JvBaseEdits, JvDBControls, cxTextEdit, Vcl.Mask,
  UClassPedidoVenda, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxCurrencyEdit, JvExStdCtrls, JvCombobox, JvExMask,
  JvToolEdit, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, cxMemo, Vcl.Graphics, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp,
  dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridCustomView, cxGrid, UManPedidoVendaItemGrade, dxSkinscxPCPainter, cxCalc;

type
  TFrmManPedidoVendaItem = class(TFrmManPadrao)
    grpItem: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    lbl3: TLabel;
    lbl4: TLabel;
    lbl7: TLabel;
    lbl10: TLabel;
    btnAlterarProduto: TSpeedButton;
    btnIncluirProduto: TSpeedButton;
    dbedtPEVI_SEQUENCIA: TcxDBTextEdit;
    dbedtPEVI_PRODUTO: TJvDBComboEdit;
    edtDescricaoProduto: TcxTextEdit;
    dbedtPEVI_DESCRICAO: TcxDBTextEdit;
    dbedtPEVI_UN_VENDA: TJvDBComboEdit;
    grpTotais: TGroupBox;
    lbl13: TLabel;
    dbedtPEVI_TOTAL_GERAL: TcxDBCurrencyEdit;
    lbl8: TLabel;
    dbedtPEVI_SUB_TOTAL: TcxDBCurrencyEdit;
    lbl12: TLabel;
    dbedtPEVI_VALOR_ACRESCIMO: TcxDBCurrencyEdit;
    lbl16: TLabel;
    dbedtPEVI_VALOR_DESCONTO: TcxDBCurrencyEdit;
    pnlDescAcresc: TPanel;
    grpDesconto: TGroupBox;
    lbl17: TLabel;
    dbcbbPEVI_TIPO_DESCONTO: TJvDBComboBox;
    lbl18: TLabel;
    dbedtPEVI_DESCONTO: TJvDBCalcEdit;
    grpAcrescimo: TGroupBox;
    lbl9: TLabel;
    lbl11: TLabel;
    dbcbbPEVI_TIPO_ACRESCIMO: TJvDBComboBox;
    dbedtPEVI_ACRESCIMO: TJvDBCalcEdit;
    dbedtPEVI_TABELA_PRECO: TJvDBComboEdit;
    btnIncluirTabelaPreco: TSpeedButton;
    btnAlterarTabelaPreco: TSpeedButton;
    edtDescricaoTabelaPreco: TcxTextEdit;
    lbl50: TLabel;
    lbl49: TLabel;
    grpComissao: TGroupBox;
    dbedtPEVI_COMISSAO: TJvDBCalcEdit;
    lbl19: TLabel;
    lbl20: TLabel;
    dbedtPEVI_VALOR_COMISSAO: TcxDBCurrencyEdit;
    dbcbbPEVI_APLICA_DESCONTO: TJvDBComboBox;
    lbl21: TLabel;
    Label1: TLabel;
    dbedtPEVI_SALDO_FLEX: TcxDBCurrencyEdit;
    grpValores: TGroupBox;
    lbl5: TLabel;
    lbl6: TLabel;
    dbedtPEVI_QUANTIDADE: TJvDBCalcEdit;
    dbedtPEVI_VALOR_UNITARIO: TJvDBCalcEdit;
    pnlObs: TPanel;
    grpCalcularDollarNet: TGroupBox;
    Label3: TLabel;
    Label2: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    dbedtPEVI_DOLLAR_ATUAL: TJvDBCalcEdit;
    dbedtPEVI_VALOR_DOLLAR_UN: TJvDBCalcEdit;
    dbedtPEVI_TX_IMP: TJvDBCalcEdit;
    dbedtPEVI_VALOR_DOLLAR: TJvDBCalcEdit;
    grpObservacao: TGroupBox;
    dbmmoPEV_OBSERVACAO: TcxDBMemo;
    lblConvUnidades: TLabel;
    lblQtdeMovEstoque: TLabel;
    edtDescricaoConversao: TcxTextEdit;
    dbedtPEVI_QTDE_ESTOQUE: TJvDBCalcEdit;
    dbcbbPEVI_TIPO_PRODUTO: TJvDBComboBox;
    tsNotaFiscal: TTabSheet;
    Panel1: TPanel;
    grpICMS: TGroupBox;
    grpDadosItemNF: TGroupBox;
    Label33: TLabel;
    Label35: TLabel;
    Label37: TLabel;
    Label38: TLabel;
    dbedtPVNF_VALOR_UNITARIO: TJvDBCalcEdit;
    dbedtPVNF_CFOP: TJvDBComboEdit;
    dbedtPVNF_NCM: TJvDBComboEdit;
    dbedtPVNF_DESCRICAO: TcxDBTextEdit;
    pgcTributacao: TPageControl;
    tsPIS: TTabSheet;
    pnlPIS: TPanel;
    Label23: TLabel;
    Label51: TLabel;
    Label52: TLabel;
    Label53: TLabel;
    Label24: TLabel;
    dbcbbPVNF_PIS_CST: TJvDBComboBox;
    dbedtPVNF_PIS_BC: TJvDBCalcEdit;
    dbedtPVNF_PIS_VALOR: TJvDBCalcEdit;
    dbedtPVNF_PIS_ALIQ: TJvDBCalcEdit;
    dbedtPVNF_PIS_NAT_REC: TcxDBTextEdit;
    tsCONFINS: TTabSheet;
    pnlCOFINS: TPanel;
    Label25: TLabel;
    Label54: TLabel;
    Label55: TLabel;
    Label56: TLabel;
    Label26: TLabel;
    dbedtPVNF_CONFINS_BC: TJvDBCalcEdit;
    dbedtPVNF_CONFINS_VALOR: TJvDBCalcEdit;
    dbedtPVNF_CONFINS_ALIQ: TJvDBCalcEdit;
    dbcbbPVNF_CONFINS_CST: TJvDBComboBox;
    dbedtPVNF_CONFINS_NAT_REC: TcxDBTextEdit;
    tsPartIcms: TTabSheet;
    pnlPartilhaICMS: TPanel;
    Label27: TLabel;
    Label28: TLabel;
    Label29: TLabel;
    Label42: TLabel;
    Label50: TLabel;
    Label62: TLabel;
    Label63: TLabel;
    Label64: TLabel;
    Label65: TLabel;
    dbedtPVNF_ICMS_BC_UF_DEST: TJvDBCalcEdit;
    dbedtPVNF_ICMS_VALOR_DIFAL: TJvDBCalcEdit;
    dbedtPVNF_ICMS_ALIQ_INTER: TJvDBCalcEdit;
    dbedtPVNF_ICMS_ALIQ_UF_DEST: TJvDBCalcEdit;
    dbedtPVNF_ICMS_PARTILHA: TJvDBCalcEdit;
    dbedtPVNF_FCP_ALIQ: TJvDBCalcEdit;
    dbedtPVNF_FCP_VALOR: TJvDBCalcEdit;
    dbedtPVNF_ICMS_VALOR_UF_ORIGEM: TJvDBCalcEdit;
    dbedtPVNF_ICMS_VALOR_UF_DEST: TJvDBCalcEdit;
    tsFCI: TTabSheet;
    pnlFCI: TPanel;
    Label46: TLabel;
    Label47: TLabel;
    dbedtPVNF_CONTEUDO_IMPORTACAO: TJvDBCalcEdit;
    dbedtPVNF_CODIGO_FCI: TcxDBTextEdit;
    pnlICMS: TPanel;
    Label60: TLabel;
    pgcICMS: TPageControl;
    tsSimplesNacional: TTabSheet;
    Panel2: TPanel;
    Label58: TLabel;
    Label59: TLabel;
    Label61: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    dbedtPVNF_ICMS_CRED_VALOR: TJvDBCalcEdit;
    dbedtPVNF_ICMS_CRED_ALIQ: TJvDBCalcEdit;
    dbcbbPVNF_ICMS_CSOSN: TJvDBComboBox;
    dbedtPVNF_ICMS_BC_2: TJvDBCalcEdit;
    dbedtPVNF_ICMS_VALOR_2: TJvDBCalcEdit;
    dbedtPVNF_ICMS_ALIQ_2: TJvDBCalcEdit;
    dbedtPVNF_ICMS_RED_BC_2: TJvDBCalcEdit;
    dbedtPVNF_CEST_2: TJvDBComboEdit;
    tsRegimeNormal: TTabSheet;
    pnlTributacaoNormal: TPanel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label57: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    dbedtPVNF_ICMS_BC: TJvDBCalcEdit;
    dbedtPVNF_ICMS_VALOR: TJvDBCalcEdit;
    dbedtPVNF_ICMS_ALIQ: TJvDBCalcEdit;
    dbcbbPVNF_ICMS_CST: TJvDBComboBox;
    dbedtPVNF_ICMS_RED_BC: TJvDBCalcEdit;
    dbedtPVNF_CEST: TJvDBComboEdit;
    dbcbbPVNF_ICMS_ORIGEM: TJvDBComboBox;
    grpICMSST: TGroupBox;
    grpIPI: TGroupBox;
    pnlIPI: TPanel;
    Label20: TLabel;
    Label21: TLabel;
    Label22: TLabel;
    Label45: TLabel;
    Label48: TLabel;
    dbedtPVNF_IPI_ALIQ: TJvDBCalcEdit;
    dbedtPVNF_IPI_VALOR: TJvDBCalcEdit;
    dbcbbPVNF_IPI_CST: TJvDBComboBox;
    dbedtPVNF_IPI_BC: TJvDBCalcEdit;
    dbedtPVNF_IPI_ENQ: TcxDBTextEdit;
    pnlICMSST: TPanel;
    Label16: TLabel;
    Label17: TLabel;
    lbl22: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    dbedtPVNF_ICMS_ST_BC: TJvDBCalcEdit;
    dbedtPVNF_ICMS_ST_VALOR: TJvDBCalcEdit;
    dbedtPVNF_ICMS_ST_ALIQ: TJvDBCalcEdit;
    dbedtPVNF_ICMS_MVA: TJvDBCalcEdit;
    dbedtPVNF_ICMS_ST_RED_BC: TJvDBCalcEdit;
    Label30: TLabel;
    dbedtPVNF_VALOR_TOTAL: TJvDBCalcEdit;
    Label31: TLabel;
    dbedtPEVI_AJUSTE: TJvDBCalcEdit;
    pnlGrade: TPanel;
    grpGrade: TGroupBox;
    cxgrdGrade: TcxGrid;
    cxgrdbtblvwGrade: TcxGridDBTableView;
    cxgrdbtblvwGradePEVG_GRADE: TcxGridDBColumn;
    cxgrdbtblvwGradeGRA_DESCRICAO: TcxGridDBColumn;
    cxgrdbtblvwGradePEVG_QUANTIDADE: TcxGridDBColumn;
    cxgrdbtblvwGradePEVG_PRECO_VENDA: TcxGridDBColumn;
    cxGridLevel2: TcxGridLevel;
    pnlControleGrade: TPanel;
    btnIncluirGrade: TBitBtn;
    btnExcluirGrade: TBitBtn;
    cxgrdbtblvwGradePEVG_OBS: TcxGridDBColumn;
    dbedtPEVI_COMISSAO_SUPERVISOR: TJvDBCalcEdit;
    Label32: TLabel;
    cxdbcrncydtPEVI_VALOR_COMISSAO_SUPERVISOR: TcxDBCurrencyEdit;
    Label34: TLabel;
    lbl36: TLabel;
    lbl37: TLabel;
    dbedtPEVI_PEDIDO_CLIENTE: TcxDBTextEdit;
    dbedtPEVI_PEDIDO_VENDEDOR: TcxDBTextEdit;
    tsFCP: TTabSheet;
    pnlFCP: TPanel;
    Label68: TLabel;
    Label69: TLabel;
    Label70: TLabel;
    Label71: TLabel;
    Label72: TLabel;
    Label73: TLabel;
    Label74: TLabel;
    Label75: TLabel;
    Label76: TLabel;
    Label77: TLabel;
    dbedtPNNF_FCP_ICMS_BC: TJvDBCalcEdit;
    dbedtPVNF_FCP_ICMS_VALOR: TJvDBCalcEdit;
    dbedtPVNF_FCP_ICMS_ALIQ: TJvDBCalcEdit;
    dbedtPVNF_FCP_ST_BC: TJvDBCalcEdit;
    dbedtPVNF_FCP_ST_VALOR: TJvDBCalcEdit;
    dbedtPVNF_FCP_ST_ALIQ: TJvDBCalcEdit;
    dbedtPVNF_FCP_ST_RET_BC: TJvDBCalcEdit;
    dbedtPVNF_FCP_ST_RET_VALOR: TJvDBCalcEdit;
    dbedtPVNF_FCP_ST_RET_ALIQ: TJvDBCalcEdit;
    dbedtPVNF_PERC_ST: TJvDBCalcEdit;
    procedure FormShow(Sender: TObject);
    procedure dbedtPEVI_PRODUTOButtonClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure dbedtPEVI_UN_VENDAButtonClick(Sender: TObject);
    procedure dbedtPEVI_PRODUTOExit(Sender: TObject);
    procedure dbedtPEVI_QUANTIDADEExit(Sender: TObject);
    procedure dbedtPEVI_PRODUTOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnIncluirProdutoClick(Sender: TObject);
    procedure btnAlterarProdutoClick(Sender: TObject);
    procedure dbedtPEVI_DESCONTOExit(Sender: TObject);
    procedure dbedtPEVI_ACRESCIMOExit(Sender: TObject);
    procedure dbedtPEVI_TABELA_PRECOButtonClick(Sender: TObject);
    procedure dbedtPEVI_TABELA_PRECOExit(Sender: TObject);
    procedure dbedtPEVI_TABELA_PRECOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnIncluirTabelaPrecoClick(Sender: TObject);
    procedure btnAlterarTabelaPrecoClick(Sender: TObject);
    procedure dbedtPEVI_COMISSAOExit(Sender: TObject);
    procedure edtDescricaoProdutoExit(Sender: TObject);
    procedure dbedtPEVI_VALOR_UNITARIOExit(Sender: TObject);
    procedure dbedtPEVI_SALDO_FLEXPropertiesEditValueChanged(Sender: TObject);
    procedure dbedtPEVI_VALOR_DOLLAR_UNExit(Sender: TObject);
    procedure btnIncluirGradeClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnExcluirGradeClick(Sender: TObject);
    procedure pgcManutencaoChange(Sender: TObject);
    procedure dbedtPVNF_ICMS_BCExit(Sender: TObject);
    procedure dbedtPVNF_ICMS_ALIQExit(Sender: TObject);
    procedure dbedtPVNF_ICMS_RED_BCExit(Sender: TObject);
    procedure dbedtPVNF_IPI_BCExit(Sender: TObject);
    procedure dbedtPVNF_IPI_ALIQExit(Sender: TObject);
    procedure dbedtPVNF_ICMS_ST_BCExit(Sender: TObject);
    procedure dbedtPVNF_ICMS_ST_ALIQExit(Sender: TObject);
    procedure dbedtPVNF_ICMS_MVAExit(Sender: TObject);
    procedure dbedtPVNF_ICMS_ST_RED_BCExit(Sender: TObject);
    procedure dbedtPVNF_PIS_BCExit(Sender: TObject);
    procedure dbedtPVNF_PIS_ALIQExit(Sender: TObject);
    procedure dbedtPVNF_CONFINS_BCExit(Sender: TObject);
    procedure dbedtPVNF_CONFINS_ALIQExit(Sender: TObject);
    procedure dbedtPVNF_ICMS_BC_UF_DESTExit(Sender: TObject);
    procedure dbedtPVNF_FCP_ALIQExit(Sender: TObject);
    procedure dbedtPVNF_ICMS_PARTILHAExit(Sender: TObject);
    procedure dbcbbPVNF_ICMS_CSTExit(Sender: TObject);
    procedure dbcbbPVNF_ICMS_CSOSNExit(Sender: TObject);
    procedure cxgrdbtblvwGradePEVG_PRECO_VENDAPropertiesEditValueChanged(
      Sender: TObject);
    procedure cxgrdbtblvwGradePEVG_QUANTIDADEPropertiesEditValueChanged(
      Sender: TObject);
    procedure cxgrdbtblvwGradePEVG_OBSPropertiesEditValueChanged(
      Sender: TObject);
    procedure dbedtPEVI_COMISSAO_SUPERVISORExit(Sender: TObject);
  private
    { Private declarations }
    procedure AjustarcontrolesTela(pSituacao: string);
    procedure CarregarDadosProduto(pAtualizaProduto: Boolean = False);
    procedure CarregarDadosProdutoUnitario(pAtualizaProduto: Boolean = False);
//    procedure CarregarDadosFormaPgto;
    procedure CarregarDadosTabelaPreco;
    function ValidarCampos(var mensagem: string): Boolean;
    procedure HabilitaDesabilitaCampo;
  public
    { Public declarations }
  end;

var
  FrmManPedidoVendaItem: TFrmManPedidoVendaItem;
  vClientePermiteDesconto: string;

implementation

{$R *.dfm}

uses UDMPedidoVenda, UntPesquisar, UClassProduto, UDMProduto, UClassGlobal,
  UClassFormaPagto, UClassGrade, UManProduto, UClassTabelaPreco, UDMTabelaPreco,
  UManTabelaPreco, UFrmPesquisarProduto, UClassCliente, UClassEstado,
  UClassCidade;

procedure TFrmManPedidoVendaItem.AjustarcontrolesTela(pSituacao: string);
begin
  if (pSituacao = 'SHOW') then
  begin
    pnlDados.Enabled := True;
    pnlDadosPrincipais.Enabled := (Acao = 'I') or (Acao = 'A');
    grpItem.Enabled            := (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString <> 'F');
    grpDesconto.Enabled        := (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString <> 'F');
    grpAcrescimo.Enabled       := (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString <> 'F');
//    grpCalcularDollarNet.Visible := (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CALCULO_DOLLAR_NET.AsString = 'S');
//    grpCalcularDollarNet.Enabled := (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString <> 'F');
    grpCalcularDollarNet.Visible := False;

    pnlControleGrade.Visible := ((Acao = 'I') or (Acao = 'A')) and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString <> 'F');

    AjustarcontrolesTela('UN');
    pgcManutencao.ActivePage := tsDadosPrincipais;

    if (Acao = 'I') and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString <> 'F') then
      dbedtPEVI_PRODUTO.SetFocus;

    dbedtPEVI_PRODUTO.Enabled := (Acao <> 'A');
    dbedtPEVI_TABELA_PRECO.Enabled := (Acao <> 'A');

    pnlGrade.Visible := DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_UTILIZAR_GRADE.AsString = 'S';
    pnlObs.Visible := not(pnlGrade.Visible);

    dbedtPEVI_QUANTIDADE.Enabled := DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_PRODUTO.AsString <> 'G';

    if (Acao = 'A') and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString <> 'F') then
    begin
      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_PRODUTO.AsString = 'G') then
        cxgrdGrade.SetFocus;
      if (dbedtPEVI_QUANTIDADE.Enabled) then
        dbedtPEVI_QUANTIDADE.SetFocus;
    end;

    if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_ALTERA_DESCRICAO_ITEM.AsString = 'S') then
      dbedtPEVI_DESCRICAO.Enabled := True;

    if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_ALTERA_VALOR_ITEM.AsString = 'S') then
      dbedtPEVI_VALOR_UNITARIO.Enabled := True;

    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_UTILIZAR_GRADE.AsString = 'S') then
    begin
      dbedtPEVI_VALOR_UNITARIO.Enabled := False;
      dbedtPEVI_QUANTIDADE.Enabled := False;
    end;

    CarregarDadosProduto;
    CarregarDadosTabelaPreco;

    // Se for alterar e for Pedido de Tablet e tipo Desconto igual total, muda pra unitario
    if (Acao = 'A') and (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_DESCONTO.AsString = 'T') and (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCONTO.AsCurrency > 0)
        and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_PEDIDO_TABLET.AsInteger > 0) then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_DESCONTO.AsString := 'V';
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCONTO.AsCurrency    := DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_TOTAL.AsCurrency / DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsCurrency;
    end;

    // Se for alterar e for Pedido de Tablet e tipo Desconto igual total, muda pra unitario
    if (Acao = 'A') and (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_ACRESCIMO.AsString = 'T') and (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_ACRESCIMO.AsCurrency > 0)
        and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_PEDIDO_TABLET.AsInteger > 0) then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_ACRESCIMO.AsString := 'V';
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_ACRESCIMO.AsCurrency    := DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_TOTAL.AsCurrency / DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsCurrency;
    end;

    //Pedido simulando tablet
    if (TGlobal.GetInstance.UsuSimularTablet = 'S') then
    begin
      btnIncluirTabelaPreco.Enabled := False;
      btnAlterarTabelaPreco.Enabled := False;
      btnIncluirProduto.Enabled := False;
      btnAlterarProduto.Enabled := False;
    end;
  end
  else
  if (pSituacao = 'UN') then
  begin
    //lblConvUnidades.Visible       := DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_FATOR_CONVERSAO.AsString <> EmptyStr;
    //lblQtdeMovEstoque.Visible     := lblConvUnidades.Visible;
    //edtDescricaoConversao.Visible := lblConvUnidades.Visible;
    //dbedtPEVI_QTDE_ESTOQUE.Visible := lblConvUnidades.Visible;
    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_FATOR_CONVERSAO.AsString = 'M') then
      edtDescricaoConversao.Text := 'MULTIPLICAR POR ' + DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QTDE_CONVERSAO.AsString
    else
    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_FATOR_CONVERSAO.AsString = 'D') then
      edtDescricaoConversao.Text := 'DIVIDIR POR ' + DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QTDE_CONVERSAO.AsString;
  end
  else
  if (pSituacao = 'FISCAIS') then
  begin
    // Impostos
    if (TGlobal.GetInstance.EmpCrt = 1) then
    begin
      pgcICMS.ActivePage :=  tsSimplesNacional;
    end
    else
      pgcICMS.ActivePage :=  tsRegimeNormal;
    pgcTributacao.ActivePage := tsPIS;
    grpDadosItemNF.Enabled := ((Acao = 'I') or (Acao = 'A')) and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString <> 'F');
    grpICMS.Enabled := ((Acao = 'I') or (Acao = 'A')) and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString <> 'F');
    grpICMSST.Enabled := ((Acao = 'I') or (Acao = 'A')) and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString <> 'F');
    grpIPI.Enabled := ((Acao = 'I') or (Acao = 'A')) and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString <> 'F');
    pnlPIS.Enabled := ((Acao = 'I') or (Acao = 'A')) and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString <> 'F');
    pnlCOFINS.Enabled := ((Acao = 'I') or (Acao = 'A')) and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString <> 'F');
    pnlPartilhaICMS.Enabled := ((Acao = 'I') or (Acao = 'A')) and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString <> 'F');
    pnlFCI.Enabled := ((Acao = 'I') or (Acao = 'A')) and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString <> 'F');
    pnlFCP.Enabled := ((Acao = 'I') or (Acao = 'A')) and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString <> 'F');
    if ((Acao = 'I') or (Acao = 'A')) and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString <> 'F') then
      dbedtPVNF_DESCRICAO.SetFocus;
  end
  else
  if (pSituacao = 'CST') then
  begin
    dbedtPVNF_ICMS_BC.Enabled :=  DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_CST.AsInteger in [00, 10, 20, 70, 90];
    dbedtPVNF_ICMS_ALIQ.Enabled :=  dbedtPVNF_ICMS_BC.Enabled;
    dbedtPVNF_ICMS_VALOR.Enabled := dbedtPVNF_ICMS_BC.Enabled;
    dbedtPVNF_ICMS_RED_BC.Enabled :=  DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_CST.AsInteger in [20, 70];

    dbedtPVNF_ICMS_ST_BC.Enabled    := DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_CST.AsInteger in [10, 70];
    dbedtPVNF_ICMS_ST_ALIQ.Enabled  := dbedtPVNF_ICMS_ST_BC.Enabled;
    dbedtPVNF_ICMS_ST_VALOR.Enabled := dbedtPVNF_ICMS_ST_BC.Enabled;
    dbedtPVNF_ICMS_ST_RED_BC.Enabled :=  DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_CST.AsInteger in [70];
    dbedtPVNF_ICMS_MVA.Enabled      := dbedtPVNF_ICMS_ST_BC.Enabled;

    dbedtPVNF_CEST.Enabled := DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_CST.AsInteger in [10, 30, 60, 70, 90];
  end
  else
  if (pSituacao = 'CSOSN') then
  begin
    dbedtPVNF_ICMS_BC.Enabled :=  DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_CSOSN.AsString = '900';
    dbedtPVNF_ICMS_ALIQ_2.Enabled :=  dbedtPVNF_ICMS_BC.Enabled;
    dbedtPVNF_ICMS_VALOR_2.Enabled := dbedtPVNF_ICMS_BC.Enabled;
    dbedtPVNF_ICMS_RED_BC_2.Enabled :=  dbedtPVNF_ICMS_BC.Enabled;
  end;
end;

procedure TFrmManPedidoVendaItem.btnAlterarProdutoClick(Sender: TObject);
var
  vAberturaProduto: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (not (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PRODUTO.AsInteger > 0))then
      Exit;
    vAberturaProduto.pInteger01 := DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PRODUTO.AsInteger;
    try
      FrmManProduto := TFrmManProduto.Create(Self, 'A', vAberturaProduto);
      FrmManProduto.ShowModal;
    finally
      FrmManProduto.Release;
    end;
  finally
    dbedtPEVI_PRODUTOExit(Self);
    dbedtPEVI_UN_VENDA.SetFocus
  end;
end;

procedure TFrmManPedidoVendaItem.btnAlterarTabelaPrecoClick(Sender: TObject);
var
  vAberturaTabelaPreco: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_TABELA_PRECO.AsInteger > 0))then
    Exit;
  vAberturaTabelaPreco.pInteger01 := DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_TABELA_PRECO.AsInteger;
  try
    frmManTabelaPreco := TfrmManTabelaPreco.Create(Self, 'A', vAberturaTabelaPreco);
    frmManTabelaPreco.ShowModal;
  finally
    frmManTabelaPreco.Release;
    dbedtPEVI_TABELA_PRECO.SetFocus;
  end;
end;

procedure TFrmManPedidoVendaItem.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') and (MessageDlg('Deseja cancelar Inclusão do Item do Pedido?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassPedidoVenda.FinalizarCadastroItem('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaItem.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Item do Pedido?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

//    if (ParametroAbertura.pString02 = 'INCLUIR') then
//    begin
//      IniciarCadastroItemNF('I', ParametroAbertura);
//      ParametroAbertura.pString02 := EmptyStr;
//    end;

    UClassPedidoVenda.FinalizarCadastroItem('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaItem.btnExcluirGradeClick(Sender: TObject);
begin
  inherited;
  if not(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADE.RecordCount > 0) then
    exit;
  if (MessageDlg('Deseja excluir a Grade do Produto?', mtConfirmation, mbYesNo, 0) <> mrYes) then
    exit;
  try
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADE.Delete;
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADE.Refresh;
    UClassPedidoVenda.CalcularValorItemGrade(Acao);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaItem.btnIncluirGradeClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TFrmManPedidoVendaItemGrade, FrmManPedidoVendaItemGrade);
  try
    if (FrmManPedidoVendaItemGrade.ShowModal = mrOk) then
    begin
      DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADE.Refresh;
      UClassPedidoVenda.CalcularValorItemGrade(Acao);
    end;
  finally
    FreeAndNil(FrmManPedidoVendaItemGrade);
  end;
end;

procedure TFrmManPedidoVendaItem.btnIncluirProdutoClick(Sender: TObject);
var
  vAberturaProduto: TParametro;
begin
  inherited;
  try
    vAberturaProduto.pInteger01 := 0;
    try
      FrmManProduto := TFrmManProduto.Create(Self, 'I', vAberturaProduto);
      FrmManProduto.ShowModal;
    finally
      FrmManProduto.Release;
    end;
  finally
    dbedtPEVI_UN_VENDA.SetFocus
  end;
end;

procedure TFrmManPedidoVendaItem.btnIncluirTabelaPrecoClick(Sender: TObject);
var
  vAberturaTabelaPreco: TParametro;
begin
  inherited;
  vAberturaTabelaPreco.pInteger01 := 0;
  try
    frmManTabelaPreco := TfrmManTabelaPreco.Create(Self, 'I', vAberturaTabelaPreco);
    frmManTabelaPreco.ShowModal;
  finally
    frmManTabelaPreco.Release;
    dbedtPEVI_TABELA_PRECO.SetFocus;
  end;
  // Comita Transação Vendedor para gravar no banco
  // e não dar erro de chave estrangeira ao gravar Recebimento
  if (DMTabelaPreco.fdtrnsctnTABELA_PRECO.Active) then
    DMTabelaPreco.fdtrnsctnTABELA_PRECO.CommitRetaining;
end;

//procedure TFrmManPedidoVendaItem.CarregarDadosFormaPgto;
//var
//  objFormaPagto: TFormaPagto;
//begin
//  if not(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_FORMA_PAGAMENTO.AsInteger > 0) then
//    Exit;
//
//  objFormaPagto := UClassFormaPagto.RetornarDadosFormaPagto(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_FORMA_PAGAMENTO.AsInteger);
//  try
//    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_ACRESCIMO.AsFloat = 0) And (objFormaPagto.FpgAcrecDesc = 'A') then
//    begin
//      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_ACRESCIMO.AsFloat := objFormaPagto.FpgValorAcresDesc;
//      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_ACRESCIMO.AsString := 'P';
//    end;
//
//    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCONTO.AsFloat = 0) And (objFormaPagto.FpgAcrecDesc = 'D') then
//    begin
//      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCONTO.AsFloat := objFormaPagto.FpgValorAcresDesc;
//      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_DESCONTO.AsString := 'P';
//    end;
//  finally
//    FreeAndNil(objFormaPagto);
//  end;
//  //HabilitaDesabilitaCampo;
//end;

procedure TFrmManPedidoVendaItem.CarregarDadosProduto(pAtualizaProduto: Boolean = False);
var
  vProduto: TProduto;
  vValorPromQtde: Currency;
  vCliente: TCliente;
  vEstado: TEstado;
begin
  if (dbedtPEVI_PRODUTO.Text = EmptyStr) then
    Exit;

  vProduto := UClassProduto.RetornarDadosProduto(DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PRODUTO.AsInteger);
  try
    edtDescricaoProduto.Text := vProduto.PrdDescricao;
    if (vProduto.PrdAplicaDesconto = 'N') or (vClientePermiteDesconto = 'N') then
    begin
      grpDesconto.Enabled := False;
      dbedtPEVI_DESCONTO.Enabled := False;
    end
    else
    begin
      grpDesconto.Enabled := True;
      dbedtPEVI_DESCONTO.Enabled := True;
    end;

    if ((Acao = 'I') or (pAtualizaProduto = True)) then
    begin
      if (vProduto.PrdID = 0) then
      begin
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PRODUTO.Clear;
        dbedtPEVI_PRODUTO.SetFocus;
        raise Exception.Create('Produto informado não existe.');
      end;
      if (vProduto.PrdStatus = 'I') then
      begin
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PRODUTO.Clear;
        edtDescricaoProduto.Clear;
        dbedtPEVI_PRODUTO.SetFocus;
        raise Exception.Create('Produto INATIVO não pode ser informada na Nota Fiscal.');
      end;

      // Tributação Produto
      try
        UClassPedidoVenda.CarregarTributacao(Acao, vProduto);
      except
        on E : Exception do
        begin
          MessageDlg(E.Message, mtWarning, [mbOK], 0);
          edtDescricaoProduto.Clear;
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PRODUTO.Clear;
          dbedtPEVI_PRODUTO.SetFocus;
          Exit;
        end;
      end;

      if (vProduto.PrdDtIniProm <= getDate) and (getDate <= vProduto.PrdDtFimProm) then
        vProduto.PrdPrecoVenda := vProduto.PrdValorProm;

      vValorPromQtde := UClassProduto.RetornarPromocaoQtde(vProduto.PrdID, DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsCurrency);
      if (vValorPromQtde > 0) then
        vProduto.PrdPrecoVenda := vValorPromQtde;

      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_PRODUTO.AsInteger    := DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PRODUTO.AsInteger;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_DESCRICAO.AsString       := vProduto.PrdDescricao;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_PRODUTO.AsString    := vProduto.PrdTipoProduto;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCRICAO.AsString       := vProduto.PrdDescricao;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_UN_VENDA.AsString        := vProduto.PrdUNVenda;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO.AsFloat   := vProduto.PrdPrecoVenda;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_APLICA_DESCONTO.AsString := vProduto.PrdAplicaDesconto;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_UTILIZAR_GRADE.AsString  := vProduto.PrdUtilizarGrade;

//      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CALCULO_DOLLAR_NET.AsString = 'S') and (vProduto.PrdProdTributo.PrdtDollarNet = 'S') then
      if (vProduto.PrdProdTributo.PrdtDollarNet = 'S') then
      begin
        vCliente := UClassCliente.RetornarDadosCliente(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CLIENTE.AsInteger);
        try
          if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TRIBUTA_ICMS.AsString <> 'S') then
              DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TX_IMP.AsCurrency := TGlobal.GetInstance.Arredondar((100 - (TGlobal.GetInstance.EmpcPisAliqSai + TGlobal.GetInstance.EmpcCofinsAliqSai)) /100 , 4)
          else
          if (vCliente.CliCidade.CidUF = TGlobal.GetInstance.EstSigla) then
            DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TX_IMP.AsCurrency := TGlobal.GetInstance.Arredondar((100 - (TGlobal.GetInstance.EmpcPisAliqSai + TGlobal.GetInstance.EmpcCofinsAliqSai + vProduto.PrdProdTributo.PrdtIcmsAliq)) /100 , 4)
          else
          begin
            vEstado := UClassCidade.RetornaDadosEstado(vCliente.CliCidade.CidEstado);
            try
              if (StrToIntDef(vProduto.PrdProdTributo.PrdtIcmsOrigem, 0) in [1, 2, 3, 8])  then
                DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TX_IMP.AsCurrency := TGlobal.GetInstance.Arredondar((100 - (TGlobal.GetInstance.EmpcPisAliqSai + TGlobal.GetInstance.EmpcCofinsAliqSai + 4)) /100 , 4)
              else
                DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TX_IMP.AsCurrency := TGlobal.GetInstance.Arredondar((100 - (TGlobal.GetInstance.EmpcPisAliqSai + TGlobal.GetInstance.EmpcCofinsAliqSai + vEstado.EstICMSAliq)) /100 , 4)
            finally
              FreeAndNil(vEstado);
            end;
          end;

        finally
          FreeAndNil(vCliente);
        end;

      end;

      pnlGrade.Visible := DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_UTILIZAR_GRADE.AsString = 'S';
      pnlObs.Visible := not(pnlGrade.Visible);
      dbedtPEVI_QUANTIDADE.Enabled     := not(pnlGrade.Visible);
      dbedtPEVI_VALOR_UNITARIO.Enabled := not(pnlGrade.Visible);

      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_COMISSAO.AsCurrency > 0) and (vProduto.PrdPercentualComissao > 0) and (vProduto.PrdCalculaComissao = 'S') then
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_COMISSAO.AsCurrency      := vProduto.PrdPercentualComissao;

      if (vProduto.PrdCalculaComissao = 'N') then
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_COMISSAO.AsCurrency      := 0;

      //Pego Acrescimo e desconto se existir e puder aplicar
      UClassPedidoVenda.CarregarDadosFormaPagtoItem();

      if (vProduto.PrdAplicaDesconto = 'N') then
      begin
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCONTO.AsFloat := 0;
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_DESCONTO.AsString := 'V';
      end;

//      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_UTILIZAR_GRADE.AsString <> 'S') and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CALCULO_DOLLAR_NET.AsString <> 'S')  then
      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_UTILIZAR_GRADE.AsString <> 'S') then
        CarregarDadosProdutoUnitario;

      dbedtPEVI_PRODUTO.Enabled := False;
    end;
    if ((Acao = 'I') or (Acao = 'A')) and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString <> 'F') then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PESO_BRUTO.AsCurrency   := vProduto.PrdPesoBruto;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PESO_LIQUIDO.AsCurrency := vProduto.PrdPesoLiquido;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_METRAGEM.AsCurrency     := vProduto.PrdMetragemCubica;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_FATOR_VOLUME.AsString   := vProduto.PrdFatorVolume;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VOLUME.AsInteger        := vProduto.PrdVolume;
      if (dbedtPEVI_QUANTIDADE.Text <> EmptyStr)  then
        UClassPedidoVenda.CalcularValorPedidoItem(Acao);
    end;

    //grpCalcularDollarNet.Visible := (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CALCULO_DOLLAR_NET.AsString = 'S') and (vProduto.PrdProdTributo.PrdtDollarNet = 'S');
    grpCalcularDollarNet.Visible := (vProduto.PrdProdTributo.PrdtDollarNet = 'S');
  finally
    FreeAndNil(vProduto);
  end;
end;

procedure TFrmManPedidoVendaItem.CarregarDadosProdutoUnitario(pAtualizaProduto: Boolean = False);
var
  vProduto: TProduto;
  vValorPromQtde, vValorProdutoTabela: Currency;
begin
  if (dbedtPEVI_PRODUTO.Text = EmptyStr) then
    Exit;

  vProduto := UClassProduto.RetornarDadosProduto(DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PRODUTO.AsInteger);
  try
    if ((Acao = 'I') or (pAtualizaProduto = True)) then
    begin
      if (vProduto.PrdID = 0) then
      begin
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PRODUTO.Clear;
        dbedtPEVI_PRODUTO.SetFocus;
        raise Exception.Create('Produto informado não existe.');
      end;
      if (vProduto.PrdStatus = 'I') then
      begin
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PRODUTO.Clear;
        edtDescricaoProduto.Clear;
        dbedtPEVI_PRODUTO.SetFocus;
        raise Exception.Create('Produto INATIVO não pode ser informada na Nota Fiscal.');
      end;

      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_PRECO_VENDA_CUSTO.AsString = 'C') then
        vProduto.PrdPrecoVenda := vProduto.PrdPrecoCusto
      else
      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QTDE_CONVERSAO.AsCurrency > 0) then
      begin
        if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TABELA_PRECO.AsInteger > 0) then
        begin
          if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_TABELA_PRECO.AsString = 'A') then
            vProduto.PrdPrecoVenda := (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO.AsCurrency
                                      + (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO.AsCurrency
                                      * (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TABELA_PRECO_DESC_ACRE.AsFloat / 100)))
          else
            vProduto.PrdPrecoVenda := (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO.AsCurrency
                                      - (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO.AsCurrency
                                      * (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TABELA_PRECO_DESC_ACRE.AsFloat / 100)));

        end
        else
          vProduto.PrdPrecoVenda := DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO.AsCurrency;
      end
      else
      begin
        // Se item for Grade
        if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_UTILIZAR_GRADE.AsString = 'S') then
        begin
          UClassPedidoVenda.CalcularValorItemGrade(Acao);
          vProduto.PrdPrecoVenda := DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO.AsCurrency;
        end;

        vValorPromQtde := UClassProduto.RetornarPromocaoQtde(vProduto.PrdID, DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsCurrency);
        if (vValorPromQtde > 0) then
          vProduto.PrdPrecoVenda := vValorPromQtde
        else
        if (vProduto.PrdDtIniProm <= getDate) and (getDate <= vProduto.PrdDtFimProm) then
          vProduto.PrdPrecoVenda := vProduto.PrdValorProm
        else
        if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TABELA_PRECO.AsInteger > 0) then
        begin
          vValorProdutoTabela := UClassTabelaPreco.RetornarValorProdutoTabela(DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TABELA_PRECO.AsInteger, DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PRODUTO.AsInteger);
          if (vValorProdutoTabela > 0) then
            vProduto.PrdPrecoVenda := vValorProdutoTabela
          else
          begin
            if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_TABELA_PRECO.AsString = 'A') then
              vProduto.PrdPrecoVenda := (vProduto.PrdPrecoVenda
                                        + (vProduto.PrdPrecoVenda
                                        * (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TABELA_PRECO_DESC_ACRE.AsFloat / 100)))
            else
              vProduto.PrdPrecoVenda := (vProduto.PrdPrecoVenda
                                        - (vProduto.PrdPrecoVenda
                                        * (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TABELA_PRECO_DESC_ACRE.AsFloat / 100)));
          end;
        end;
      end;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO.AsFloat   := vProduto.PrdPrecoVenda;
    end;
  finally
    FreeAndNil(vProduto);
  end;
end;

procedure TFrmManPedidoVendaItem.CarregarDadosTabelaPreco;
var
  vTabelaPreco : TTabelaPreco;
begin
  if (dbedtPEVI_TABELA_PRECO.Text = EmptyStr) then
  begin
    dbedtPEVI_TABELA_PRECO.Clear;
    Exit;
  end;
  vTabelaPreco := UClassTabelaPreco.RetornaDadosTabelaPreco(DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TABELA_PRECO.AsInteger);
  if (vTabelaPreco.TbpId <> 0)then
    edtDescricaoTabelaPreco.Text := vTabelaPreco.TbpDescricao
  else
    edtDescricaoTabelaPreco.Clear;
  if (Acao = 'I') then
  begin
    if (vTabelaPreco.TbpStatus = 'I') then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TABELA_PRECO.Clear;
      dbedtPEVI_TABELA_PRECO.SetFocus;
      raise Exception.Create('TABELA DE PREÇO INATIVA não pode ser informada.');
    end;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_TABELA_PRECO.AsString := vTabelaPreco.TbpTipo;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TABELA_PRECO_DESC_ACRE.AsCurrency := vTabelaPreco.TbpValor;
    CalcularValorPedidoItem(Acao);
  end;
end;

procedure TFrmManPedidoVendaItem.cxgrdbtblvwGradePEVG_OBSPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  try
    if (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADE.State in [dsEdit]) then
      DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADE.Post;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaItem.cxgrdbtblvwGradePEVG_PRECO_VENDAPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  try
    UClassPedidoVenda.CalcularValorItemGrade(Acao);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaItem.cxgrdbtblvwGradePEVG_QUANTIDADEPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  try
    UClassPedidoVenda.CalcularValorItemGrade(Acao);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaItem.dbedtPEVI_DESCONTOExit(Sender: TObject);
begin
  inherited;
  UClassPedidoVenda.CalcularValorPedidoItem(Acao);
  if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_DESCONTO.AsCurrency < 0) then
  begin
    MessageDlg('Valor de desconto não pode ser menor que zero - VERIFIQUE', mtInformation, [mbOK], 0);
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_DESCONTO.AsCurrency := 0;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCONTO.AsCurrency := 0;
    UClassPedidoVenda.CalcularValorPedidoItem(Acao);
  end;
end;

procedure TFrmManPedidoVendaItem.dbedtPEVI_TABELA_PRECOButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassTabelaPreco.RetornarQueryPesquisa, 890, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Tabela de Preço';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TABELA_PRECO.AsInteger := DMTabelaPreco.fdqryPESQUISA_TABELA_PRECOTBP_ID.AsInteger;
        CarregarDadosTabelaPreco;
        if (Acao = 'I') then
        begin
          if (dbedtPEVI_PRODUTO.Enabled = False) then
            dbedtPEVI_UN_VENDA.SetFocus
          else
            dbedtPEVI_PRODUTO.SetFocus;
        end
        else
          dbedtPEVI_TABELA_PRECO.SetFocus;
      end
      else
      begin
        if (dbedtPEVI_PRODUTO.Enabled = False) then
          dbedtPEVI_UN_VENDA.SetFocus
        else
          dbedtPEVI_PRODUTO.SetFocus;
      end
    finally
      FrmPesquisar.Release;
      UClassTabelaPreco.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaItem.dbedtPEVI_TABELA_PRECOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosTabelaPreco;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaItem.dbedtPEVI_TABELA_PRECOKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtPEVI_TABELA_PRECO.text = EmptyStr) then
    dbedtPEVI_TABELA_PRECOButtonClick(self);
end;

procedure TFrmManPedidoVendaItem.dbcbbPVNF_ICMS_CSOSNExit(Sender: TObject);
begin
  inherited;
  AjustarcontrolesTela('CSOSN');
end;

procedure TFrmManPedidoVendaItem.dbcbbPVNF_ICMS_CSTExit(Sender: TObject);
begin
  inherited;
  AjustarcontrolesTela('CST');
end;

procedure TFrmManPedidoVendaItem.dbedtPEVI_ACRESCIMOExit(Sender: TObject);
begin
  inherited;
  UClassPedidoVenda.CalcularValorPedidoItem(Acao);
  if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_ACRESCIMO.AsCurrency < 0) then
  begin
    MessageDlg('Valor de acréscimo não pode ser menor que zero - VERIFIQUE', mtInformation, [mbOK], 0);
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_ACRESCIMO.AsCurrency := 0;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_ACRESCIMO.AsCurrency := 0;
    UClassPedidoVenda.CalcularValorPedidoItem(Acao);
  end;
end;

procedure TFrmManPedidoVendaItem.dbedtPEVI_COMISSAOExit(Sender: TObject);
begin
  inherited;
  try
    UClassPedidoVenda.CalcularValorPedidoItem(Acao);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaItem.dbedtPEVI_COMISSAO_SUPERVISORExit(
  Sender: TObject);
begin
  inherited;
  try
    UClassPedidoVenda.CalcularValorPedidoItem(Acao);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaItem.dbedtPEVI_PRODUTOButtonClick(Sender: TObject);
begin
  inherited;
  try
    UClassProduto.FiltrarQueryPesquisaProduto(EmptyStr, True);
    Application.CreateForm(TFrmPesquisarProdutos, FrmPesquisarProdutos);
    try
      FrmPesquisarProdutos.vTipoEstoque := 'R';
      if (FrmPesquisarProdutos.ShowModal = mrOk) then
      begin
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PRODUTO.AsInteger := DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUEPRD_ID.AsInteger;
        CarregarDadosProduto;
        if (dbedtPEVI_QUANTIDADE.Enabled) then
          dbedtPEVI_QUANTIDADE.SetFocus;
      end
      else
        dbedtPEVI_PRODUTO.SetFocus;
    finally
      FrmPesquisarProdutos.Release;
      UClassProduto.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaItem.dbedtPEVI_PRODUTOExit(Sender: TObject);
begin
  inherited;
  try
//    if ((Acao = 'A') and (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_NCM.AsString = EmptyStr)) then
//    begin
//      CarregarDadosProduto(True);
//      ParametroAbertura.pString02 := 'INCLUIR';
//    end;
//
//    if (Acao = 'I') then
      CarregarDadosProduto(True);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaItem.dbedtPEVI_PRODUTOKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtPEVI_PRODUTO.text = EmptyStr) then
    dbedtPEVI_PRODUTOButtonClick(self);
end;

procedure TFrmManPedidoVendaItem.dbedtPEVI_QUANTIDADEExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosProdutoUnitario;
    UClassPedidoVenda.CalcularValorPedidoItem(Acao);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaItem.dbedtPEVI_SALDO_FLEXPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_SALDO_FLEX.AsCurrency > 0) then
    dbedtPEVI_SALDO_FLEX.Style.Font.Color := clGreen
  else
  if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_SALDO_FLEX.AsCurrency < 0) then
    dbedtPEVI_SALDO_FLEX.Style.Font.Color := clRed
  else
    dbedtPEVI_SALDO_FLEX.Style.Font.Color := clBlue;
end;

procedure TFrmManPedidoVendaItem.dbedtPEVI_UN_VENDAButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassProduto.RetornarQueryPesquisaUnidade(DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PRODUTO.AsInteger), 600, 400);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Unidades de Medidas';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_UN_VENDA.AsString := DMProduto.fdqryPESQUISA_UNIDADEPRDU_UNIDADE.AsString;
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QTDE_CONVERSAO.AsCurrency := DMProduto.fdqryPESQUISA_UNIDADEPRDU_QUANTIDADE.AsCurrency;
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_FATOR_CONVERSAO.AsString := DMProduto.fdqryPESQUISA_UNIDADEPRDU_FATOR_CONVERSAO.AsString;
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO.AsCurrency := DMProduto.fdqryPESQUISA_UNIDADEPRDU_PRECO_VENDA.AsCurrency;
        UClassPedidoVenda.CalcularValorPedidoItem(Acao);
        AjustarcontrolesTela('UN');
      end;
    finally
      FrmPesquisar.Release;
      UClassProduto.FecharQueryPesquisaUnidade
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaItem.dbedtPEVI_VALOR_DOLLAR_UNExit(Sender: TObject);
begin
  inherited;
  try
    UClassPedidoVenda.CalcularValorPedidoItem(Acao);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaItem.dbedtPEVI_VALOR_UNITARIOExit(Sender: TObject);
begin
  inherited;
  try
    UClassPedidoVenda.CalcularValorPedidoItem(Acao);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaItem.dbedtPVNF_CONFINS_ALIQExit(Sender: TObject);
begin
  inherited;
  try
    UClassPedidoVenda.CalcularValorPedidoItem(Acao);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaItem.dbedtPVNF_CONFINS_BCExit(Sender: TObject);
begin
  inherited;
  try
    UClassPedidoVenda.CalcularValorPedidoItem(Acao);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaItem.dbedtPVNF_FCP_ALIQExit(Sender: TObject);
begin
  inherited;
  try
    UClassPedidoVenda.CalcularValorPedidoItem(Acao);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaItem.dbedtPVNF_ICMS_ALIQExit(Sender: TObject);
begin
  inherited;
  try
    UClassPedidoVenda.CalcularValorPedidoItem(Acao);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaItem.dbedtPVNF_ICMS_BCExit(Sender: TObject);
begin
  inherited;
  try
    UClassPedidoVenda.CalcularValorPedidoItem(Acao);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaItem.dbedtPVNF_ICMS_BC_UF_DESTExit(Sender: TObject);
begin
  inherited;
  try
    UClassPedidoVenda.CalcularValorPedidoItem(Acao);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaItem.dbedtPVNF_ICMS_MVAExit(Sender: TObject);
begin
  inherited;
  try
    UClassPedidoVenda.CalcularValorPedidoItem(Acao);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaItem.dbedtPVNF_ICMS_PARTILHAExit(Sender: TObject);
begin
  inherited;
  try
    UClassPedidoVenda.CalcularValorPedidoItem(Acao);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaItem.dbedtPVNF_ICMS_RED_BCExit(Sender: TObject);
begin
  inherited;
  try
    UClassPedidoVenda.CalcularValorPedidoItem(Acao);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaItem.dbedtPVNF_ICMS_ST_ALIQExit(Sender: TObject);
begin
  inherited;
  try
    UClassPedidoVenda.CalcularValorPedidoItem(Acao);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaItem.dbedtPVNF_ICMS_ST_BCExit(Sender: TObject);
begin
  inherited;
  try
    UClassPedidoVenda.CalcularValorPedidoItem(Acao);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaItem.dbedtPVNF_ICMS_ST_RED_BCExit(Sender: TObject);
begin
  inherited;
  try
    UClassPedidoVenda.CalcularValorPedidoItem(Acao);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaItem.dbedtPVNF_IPI_ALIQExit(Sender: TObject);
begin
  inherited;
  try
    UClassPedidoVenda.CalcularValorPedidoItem(Acao);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaItem.dbedtPVNF_IPI_BCExit(Sender: TObject);
begin
  inherited;
  try
    UClassPedidoVenda.CalcularValorPedidoItem(Acao);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaItem.dbedtPVNF_PIS_ALIQExit(Sender: TObject);
begin
  inherited;
  try
    UClassPedidoVenda.CalcularValorPedidoItem(Acao);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaItem.dbedtPVNF_PIS_BCExit(Sender: TObject);
begin
  inherited;
  try
    UClassPedidoVenda.CalcularValorPedidoItem(Acao);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaItem.edtDescricaoProdutoExit(Sender: TObject);
begin
  inherited;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCRICAO.AsString := Copy(edtDescricaoProduto.Text, 1, 100);
end;

procedure TFrmManPedidoVendaItem.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Key = VK_F2) and (grpGrade.Visible = True) and (pnlControleGrade.Visible = True) then
    btnIncluirGrade.Click
  else
  if (Key = VK_F10) and (grpGrade.Visible = True) and (pnlControleGrade.Visible = True) then
    btnExcluirGrade.Click;
end;

procedure TFrmManPedidoVendaItem.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassPedidoVenda.IniciarCadastroItem(Acao, ParametroAbertura);
    vClientePermiteDesconto := ParametroAbertura.pString01;
    AjustarcontrolesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaItem.HabilitaDesabilitaCampo;
begin
//  //Inibir se o desconto vir da forma de pagamento
//  if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCONTO.AsFloat > 0) then
//    dbedtPEVI_VALOR_DESCONTO.Enabled := False
//  else
//    dbedtPEVI_VALOR_DESCONTO.Enabled := True;
//  //Inibir se o acrescimo vir da forma de pagamento
//  if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_ACRESCIMO.AsFloat > 0) then
//    dbedtPEVI_VALOR_ACRESCIMO.Enabled := False
//  else
//    dbedtPEVI_VALOR_ACRESCIMO.Enabled := True;
end;

procedure TFrmManPedidoVendaItem.pgcManutencaoChange(Sender: TObject);
begin
  inherited;
  if (pgcManutencao.ActivePage = tsNotaFiscal) then
    AjustarcontrolesTela('FISCAIS');
end;

function TFrmManPedidoVendaItem.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'PRODUTO', DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PRODUTO.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPEVI_PRODUTO.SetFocus;
    Result := False;
    Exit;
  end;
//  if ((Acao = 'I') and (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_PRODUTO.AsString <> 'G') and
//     (UClassPedidoVenda.VerificaExistenciaProduto(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger, DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PRODUTO.AsInteger, DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_UN_VENDA.AsString)))
//  then
//  begin
//    pgcManutencao.ActivePage := tsDadosPrincipais;
//    dbedtPEVI_PRODUTO.Enabled := True;
//    dbedtPEVI_PRODUTO.SetFocus;
//    mensagem :=  'Produto já existe nesse Pedido.';
//    Result := False;
//    Exit;
//  end;
  if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsFloat <= 0) then
  begin
    mensagem := 'QUANTIDADE não pode ser menor ou igual a zero - VERIFIQUE';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    if (dbedtPEVI_QUANTIDADE.Enabled) then
      dbedtPEVI_QUANTIDADE.SetFocus;
    Result := False;
    Exit;
  end;
  if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO.AsCurrency <= 0) then
  begin
    mensagem := 'VALOR UNITÁRIO não pode ser menor ou igual a zero - VERIFIQUE';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPEVI_VALOR_UNITARIO.SetFocus;
    Result := False;
    Exit;
  end;

  if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_QUANTIDADE.AsCurrency > 0) then
  begin
    if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'NCM', DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_NCM.AsString)) then
    begin
      pgcManutencao.ActivePage := tsNotaFiscal;
      dbedtPVNF_NCM.SetFocus;
      Result := False;
      Exit;
    end;
    if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CFOP', DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_CFOP.Text)) then
    begin
      pgcManutencao.ActivePage := tsNotaFiscal;
      dbedtPVNF_CFOP.SetFocus;
      Result := False;
      Exit;
    end;

    if  (TGlobal.GetInstance.EmpCrt = 1) then
    begin
      if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CSOSN', DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_CSOSN.AsString)) then
      begin
        pgcManutencao.ActivePage := tsNotaFiscal;
        pgcICMS.ActivePage := tsSimplesNacional;
        dbcbbPVNF_ICMS_CSOSN.SetFocus;
        Result := False;
        Exit;
      end;

      if ((DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_CSOSN.AsString = '201')
           or (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_CSOSN.AsString = '202')
           or (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_CSOSN.AsString = '203')
           or (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_CSOSN.AsString = '500')
           or (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ST_VALOR.AsCurrency > 0))
          and (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_CEST.AsString = EmptyStr) then
      begin
        mensagem := 'Campo CEST Obrigatório para produto com CSOSN: ' + DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_CSOSN.AsString;
        pgcManutencao.ActivePage := tsNotaFiscal;
        pgcICMS.ActivePage := tsSimplesNacional;
        if (dbedtPVNF_CEST_2.Enabled) then
          dbedtPVNF_CEST_2.SetFocus;
        Result := False;
        Exit;
      end;
    end
    else // Se empresa não for SIMPLES NACIONAL informa CST
    begin
      if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CST', DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_CST.AsString)) then
      begin
        pgcManutencao.ActivePage := tsNotaFiscal;
        pgcICMS.ActivePage := tsRegimeNormal;
        if (dbcbbPVNF_ICMS_CST.Enabled) then
          dbcbbPVNF_ICMS_CST.SetFocus;
        Result := False;
        Exit;
      end;

      if ((DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_CST.AsInteger in [10, 30, 60, 70]) or (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_ST_VALOR.AsCurrency > 0))
          and (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_CEST.AsString = EmptyStr) then
      begin
        mensagem := 'Campo CEST Obrigatório para produto com CST: ' + DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM_NFPVNF_ICMS_CST.AsString;
        pgcManutencao.ActivePage := tsNotaFiscal;
        pgcICMS.ActivePage := tsRegimeNormal;
        if (dbedtPVNF_CEST.Enabled) then
          dbedtPVNF_CEST.SetFocus;
        Result := False;
        Exit;
      end;
    end;
  end;
  Result := True;
end;


end.
