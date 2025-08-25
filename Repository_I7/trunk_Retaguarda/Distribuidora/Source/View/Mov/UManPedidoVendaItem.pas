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
  cxGridCustomView, cxGrid, UManPedidoVendaItemGrade, dxSkinscxPCPainter, UClassGlobal,
  Vcl.Menus, cxButtons, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxDateRanges, dxScrollbarAnnotations;

type
  TFrmManPedidoVendaItem = class(TFrmManPadrao)
    grpItem: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    lbl3: TLabel;
    lbl7: TLabel;
    lbl10: TLabel;
    btnAlterarProduto: TSpeedButton;
    btnIncluirProduto: TSpeedButton;
    dbedtPEVI_SEQUENCIA: TcxDBTextEdit;
    dbedtPEVI_PRODUTO: TJvDBComboEdit;
    edtDescricaoProduto: TcxTextEdit;
    dbedtPEVI_DESCRICAO: TcxDBTextEdit;
    dbedtPEVI_UN_VENDA: TJvDBComboEdit;
    pnlDescAcresc: TPanel;
    dbedtPEVI_TABELA_PRECO: TJvDBComboEdit;
    btnIncluirTabelaPreco: TSpeedButton;
    btnAlterarTabelaPreco: TSpeedButton;
    edtDescricaoTabelaPreco: TcxTextEdit;
    lbl50: TLabel;
    lbl49: TLabel;
    dbcbbPEVI_APLICA_DESCONTO: TJvDBComboBox;
    lbl21: TLabel;
    pnlObs: TPanel;
    grpObservacao: TGroupBox;
    dbmmoPEV_OBSERVACAO: TcxDBMemo;
    grpGrade: TGroupBox;
    cxgrdGrade: TcxGrid;
    cxgrdbtblvwGrade: TcxGridDBTableView;
    cxGridLevel2: TcxGridLevel;
    pnlControleGrade: TPanel;
    btnIncluirGrade: TBitBtn;
    btnExcluirGrade: TBitBtn;
    lblConvUnidades: TLabel;
    lblQtdeMovEstoque: TLabel;
    edtDescricaoConversao: TcxTextEdit;
    dbedtPEVI_QTDE_ESTOQUE: TJvDBCalcEdit;
    dbcbbPEVI_TIPO_PRODUTO: TJvDBComboBox;
    cxgrdbtblvwGradePEVG_GRADE: TcxGridDBColumn;
    cxgrdbtblvwGradePEVG_QUANTIDADE: TcxGridDBColumn;
    cxgrdbtblvwGradeGRA_DESCRICAO: TcxGridDBColumn;
    grpComissao: TGroupBox;
    lbl19: TLabel;
    Label32: TLabel;
    dbedtPEVI_COMISSAO: TJvDBCalcEdit;
    dbedtPEVI_COMISSAO_SUPERVISOR: TJvDBCalcEdit;
    lblExcedente: TLabel;
    lblDesconto: TLabel;
    edt1: TcxTextEdit;
    edt2: TcxTextEdit;
    GroupBox1: TGroupBox;
    Label6: TLabel;
    Label9: TLabel;
    dbedtPEVI_ACRESCIMO_FORMA_PAG: TJvDBCalcEdit;
    grpCalcularDollarNet: TGroupBox;
    Label3: TLabel;
    Label2: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    dbedtPEVI_DOLLAR_ATUAL: TJvDBCalcEdit;
    dbedtPEVI_VALOR_DOLLAR_UN: TJvDBCalcEdit;
    dbedtPEVI_TX_IMP: TJvDBCalcEdit;
    dbedtPEVI_VALOR_DOLLAR: TJvDBCalcEdit;
    grpTotais: TGroupBox;
    lbl13: TLabel;
    lbl8: TLabel;
    lbl12: TLabel;
    lbl16: TLabel;
    lbl20: TLabel;
    Label1: TLabel;
    Label34: TLabel;
    dbedtPEVI_VALOR_TOTAL: TcxDBCurrencyEdit;
    dbedtPEVI_SUB_TOTAL: TcxDBCurrencyEdit;
    edtdbPEVI_VALOR_IPI: TcxDBCurrencyEdit;
    edtdbPEVI_VALOR_ST: TcxDBCurrencyEdit;
    dbedtPEVI_VALOR_COMISSAO: TcxDBCurrencyEdit;
    dbedtPEVI_SALDO_FLEX: TcxDBCurrencyEdit;
    cxdbcrncydtPEVI_VALOR_COMISSAO_SUPERVISOR: TcxDBCurrencyEdit;
    dbedtPEVI_DESCONTO_FORMA_PAG: TJvDBCalcEdit;
    dbedtPEVI_REFERENCIA: TJvDBComboEdit;
    lblPromocao: TLabel;
    dbedtPEVI_QUANTIDADE: TJvDBCalcEdit;
    lbl5: TLabel;
    dbedtPEVI_VALOR_UNITARIO: TJvDBCalcEdit;
    lbl6: TLabel;
    dbedtPEVI_PERC_IPI: TJvDBCalcEdit;
    Label7: TLabel;
    dbedtPEVI_VALOR_IPI: TJvDBCalcEdit;
    Label8: TLabel;
    dbedtPEVI_PERC_ST: TJvDBCalcEdit;
    Label10: TLabel;
    dbedtPEVI_VALOR_ST: TJvDBCalcEdit;
    Label11: TLabel;
    lbl4: TLabel;
    pnlDescAcre: TPanel;
    grpDesconto: TGroupBox;
    lbl17: TLabel;
    lbl18: TLabel;
    dbcbbPEVI_TIPO_DESCONTO: TJvDBComboBox;
    dbedtPEVI_DESCONTO: TJvDBCalcEdit;
    grpAcrescimo: TGroupBox;
    lbl9: TLabel;
    lbl11: TLabel;
    dbcbbPEVI_TIPO_ACRESCIMO: TJvDBComboBox;
    dbedtPEVI_ACRESCIMO: TJvDBCalcEdit;
    dbedtPEVI_VALOR_ACRESCIMO: TcxDBCurrencyEdit;
    Label12: TLabel;
    dbedtPEVI_VALOR_DESCONTO: TcxDBCurrencyEdit;
    Label13: TLabel;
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
    procedure dbedtPEVI_COMISSAO_SUPERVISORExit(Sender: TObject);
    procedure dbcbbPEVI_TIPO_DESCONTOExit(Sender: TObject);
    procedure dbedtPEVI_REFERENCIAButtonClick(Sender: TObject);
    procedure dbedtPEVI_REFERENCIAExit(Sender: TObject);
    procedure dbedtPEVI_REFERENCIAKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
    procedure AjustarcontrolesTela(pSituacao: string);
    procedure CarregarDadosProduto;
    procedure CarregarDadosReferencia;
    procedure CarregarDadosProdutoUnitario;
//    procedure CarregarDadosFormaPgto;
    procedure CarregarDadosTabelaPreco;
    function ValidarCampos(var mensagem: string): Boolean;
    procedure HabilitaDesabilitaCampo;
    procedure PedirLiberacaoDesconto();

  public
    { Public declarations }
  end;

var
  FrmManPedidoVendaItem: TFrmManPedidoVendaItem;
  vClientePermiteDesconto: string;
  vPrecoCustoProduto: Currency;
  vPerUsuario: TPermissao;

implementation

{$R *.dfm}

uses UDMPedidoVenda, UntPesquisar, UClassProduto, UDMProduto,
  UClassFormaPagto, UClassGrade, UManProduto, UClassTabelaPreco, UDMTabelaPreco,
  UManTabelaPreco, UFrmPesquisarProduto, UDMUsuario, UManLiberacaoSenha, UDMSetorMov, UClassSetorMov;

//procedure TFrmManPedidoVendaItem.AjustarcontrolesTela(pSituacao: string);
//begin
//  if (pSituacao = 'SHOW') then
//  begin
//    pnlDados.Enabled := True;
//    pnlDadosPrincipais.Enabled := (Acao = 'I') or (Acao = 'A');
//    grpItem.Enabled            := (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString <> 'F');
//    grpDesconto.Enabled        := (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString <> 'F');
//    grpAcrescimo.Enabled       := (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString <> 'F');
//    grpCalcularDollarNet.Visible := (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CALCULO_DOLLAR_NET.AsString = 'S');
//    grpCalcularDollarNet.Enabled := (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString <> 'F');
//    pnlControleGrade.Visible := ((Acao = 'I') or (Acao = 'A')) and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString <> 'F');
//
//    AjustarcontrolesTela('UN');
//    pgcManutencao.ActivePage := tsDadosPrincipais;
//
//    if (Acao = 'I') and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString <> 'F') then
//      dbedtPEVI_PRODUTO.SetFocus;
//
//    dbedtPEVI_PRODUTO.Enabled := (Acao <> 'A');
//    dbedtPEVI_TABELA_PRECO.Enabled := (Acao <> 'A');
//    grpGrade.Visible := DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_PRODUTO.AsString = 'G';
//
//    dbedtPEVI_QUANTIDADE.Enabled := DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_PRODUTO.AsString <> 'G';
//    if (Acao = 'A') and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString <> 'F') then
//    begin
//      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_PRODUTO.AsString = 'G') then
//        cxgrdGrade.SetFocus;
//      if (dbedtPEVI_QUANTIDADE.Enabled) then
//        dbedtPEVI_QUANTIDADE.SetFocus;
//    end;
//
//    if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_ALTERA_DESCRICAO_ITEM.AsString = 'S') then
//    begin
//      dbedtPEVI_DESCRICAO.Enabled := True;
//    end;
//
//    // Antes pegava da configuração do Pedido de Venda, mas, na Unibelle eles precisavam que fosse uma censura mais ampla. Por isto
//    // eu Jorginho, troquei ideia e fizemos pegar do cadastro de Usuários, pois, aí ficaria mais acertada essa censura pelo que eles
//    // necessitavam.
//    //if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_ALTERA_VALOR_ITEM.AsString = 'S') then
//    if (DMPedidoVenda.fdqryLISTA_PERMISSAO_USUUSU_PEDIDO_VALOR_UNITARIO.AsString = 'S') then
//    begin
//      dbedtPEVI_VALOR_UNITARIO.Enabled := True;
//    end;
//
//    CarregarDadosProduto;
//    CarregarDadosTabelaPreco;
//
//    // Se for alterar e for Pedido de Tablet e tipo Desconto igual total, muda pra unitario
//    if (Acao = 'A') and (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_DESCONTO.AsString = 'T') and (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCONTO.AsCurrency > 0)
//        and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_PEDIDO_TABLET.AsInteger > 0)
//    then
//    begin
//      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_DESCONTO.AsString := 'V';
//      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCONTO.AsCurrency    := DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_TOTAL.AsCurrency / DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsCurrency;
//    end;
//
//    // Se for alterar e for Pedido de Tablet e tipo Desconto igual total, muda pra unitario
//    if (Acao = 'A') and (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_ACRESCIMO.AsString = 'T') and (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_ACRESCIMO.AsCurrency > 0)
//        and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_PEDIDO_TABLET.AsInteger > 0) then
//    begin
//      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_ACRESCIMO.AsString := 'V';
//      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_ACRESCIMO.AsCurrency    := DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_TOTAL.AsCurrency / DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsCurrency;
//    end;
//
//  end
//  else
//  if (pSituacao = 'UN') then
//  begin
//    //lblConvUnidades.Visible       := DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_FATOR_CONVERSAO.AsString <> EmptyStr;
//    //lblQtdeMovEstoque.Visible     := lblConvUnidades.Visible;
//    //edtDescricaoConversao.Visible := lblConvUnidades.Visible;
//    //dbedtPEVI_QTDE_ESTOQUE.Visible := lblConvUnidades.Visible;
//    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_FATOR_CONVERSAO.AsString = 'M') then
//      edtDescricaoConversao.Text := 'MULTIPLICAR POR ' + DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QTDE_CONVERSAO.AsString
//    else
//    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_FATOR_CONVERSAO.AsString = 'D') then
//      edtDescricaoConversao.Text := 'DIVIDIR POR ' + DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QTDE_CONVERSAO.AsString;
//  end;
//end;

procedure TFrmManPedidoVendaItem.AjustarcontrolesTela(pSituacao: string);
begin
  if (pSituacao = 'SHOW') then
  begin
    pnlDados.Enabled := True;
    pnlDadosPrincipais.Enabled := (Acao = 'I') or (Acao = 'A');
    grpItem.Enabled            := (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString <> 'F');
    grpDesconto.Enabled        := (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString <> 'F');
    grpAcrescimo.Enabled       := (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString <> 'F');
    grpCalcularDollarNet.Visible := (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CALCULO_DOLLAR_NET.AsString = 'S');
    grpCalcularDollarNet.Enabled := (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString <> 'F');
    pnlControleGrade.Visible := ((Acao = 'I') or (Acao = 'A')) and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString <> 'F');
    AjustarcontrolesTela('UN');
    pgcManutencao.ActivePage := tsDadosPrincipais;

//    if (TGlobal.GetInstance.EmpTipoEmpresa = 'B') then
//    begin
      dbedtPEVI_REFERENCIA.Visible := True;
      dbedtPEVI_PRODUTO.Visible := False;
//    end
//    else
//    begin
//      dbedtPEVI_REFERENCIA.Visible := False;
//      dbedtPEVI_PRODUTO.Visible := True;
//    end;

    if (Acao = 'I') and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString <> 'F') then
    begin
//      if (TGlobal.GetInstance.EmpTipoEmpresa = 'B') then
        dbedtPEVI_REFERENCIA.SetFocus;
//      else
//        dbedtPEVI_PRODUTO.SetFocus;
    end;

    if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_OPCAO_DESCONTO_ITEM.AsString = 'M') then
    begin
      if (Acao = 'I') or (Acao = 'A') then
      begin
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_DESCONTO.AsString := 'V';
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_ACRESCIMO.AsString := 'V';
      end;
      dbcbbPEVI_TIPO_DESCONTO.Enabled := False;
      dbcbbPEVI_TIPO_ACRESCIMO.Enabled := False;
    end;

    dbedtPEVI_PRODUTO.Enabled := (Acao <> 'A');
    dbedtPEVI_REFERENCIA.Enabled := (Acao <> 'A');
    dbedtPEVI_TABELA_PRECO.Enabled := (Acao <> 'A');
    grpGrade.Visible := DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_PRODUTO.AsString = 'G';
    dbedtPEVI_QUANTIDADE.Enabled := DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_PRODUTO.AsString <> 'G';
    if (Acao = 'A') and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString <> 'F') then
    begin
//      if (TGlobal.GetInstance.EmpTipoEmpresa = 'B') then
//      begin
        dbedtPEVI_REFERENCIA.Visible := True;
        dbedtPEVI_PRODUTO.Visible := False;
//      end
//      else
//      begin
//        dbedtPEVI_REFERENCIA.Visible := False;
//        dbedtPEVI_PRODUTO.Visible := True;
//      end;
      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_PRODUTO.AsString = 'G') then
        cxgrdGrade.SetFocus;
      if (dbedtPEVI_QUANTIDADE.Enabled) then
        dbedtPEVI_QUANTIDADE.SetFocus;
    end;
    if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_ALTERA_DESCRICAO_ITEM.AsString = 'S') then
      dbedtPEVI_DESCRICAO.Enabled := True;
    // Antes pegava da configuração do Pedido de Venda, mas, na Unibelle eles precisavam que fosse uma censura mais ampla. Por isto
    // eu Jorginho, troquei ideia e fizemos pegar do cadastro de Usuários, pois, aí ficaria mais acertada essa censura pelo que eles necessitavam.
    if not(DMPedidoVenda.fdqryLISTA_PERMISSAO_USUUSU_PEDIDO_VALOR_UNITARIO.AsString = 'S') then
      dbedtPEVI_VALOR_UNITARIO.Enabled := False;    // Censurando Valor Unitário
    if not(DMPedidoVenda.fdqryLISTA_PERMISSAO_USUUSU_PEDIDO_COMISSAO.AsString = 'S') then
    begin
      edt1.Visible := True;
      edt2.Visible := True;
      dbedtPEVI_COMISSAO.Visible := False;    // Censurando Comissão
      dbedtPEVI_COMISSAO_SUPERVISOR.Visible := False;    // Censurando Comissão
    end
    else
    begin
      edt1.Visible := False;
      edt2.Visible := False;
      dbedtPEVI_COMISSAO.Visible := True;    // Censurando Comissão
      dbedtPEVI_COMISSAO_SUPERVISOR.Visible := True;    // Censurando Comissão
    end;

    if not(DMPedidoVenda.fdqryLISTA_PERMISSAO_USUUSU_PEDIDO_QUANTIDADE.AsString = 'S') then
      dbedtPEVI_QUANTIDADE.Enabled := False;    // Censurando Comissão

    if (TGlobal.GetInstance.EmpTipoEmpresa = 'B') then
      CarregarDadosReferencia
    else
      CarregarDadosProduto;
    CarregarDadosTabelaPreco;
    if ((Acao = 'I') or (Acao = 'A')) then
      dbedtPEVI_TABELA_PRECO.Enabled := (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_ALTERAR_TABELA_NO_ITEM.AsString <> 'N');

    // Se for alterar e for Pedido de Tablet e tipo Desconto igual total, muda pra unitario
    if (Acao = 'A') and (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_DESCONTO.AsString = 'T') and
                        (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCONTO.AsCurrency > 0)
                    and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_PEDIDO_TABLET.AsInteger > 0)
    then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_DESCONTO.AsString := 'V';
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCONTO.AsCurrency    := DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_TOTAL.AsCurrency / DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsCurrency;
    end;

    // Se for alterar e for Pedido de Tablet e tipo Desconto igual total, muda pra unitario
    if (Acao = 'A') and (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_ACRESCIMO.AsString = 'T') and (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_ACRESCIMO.AsCurrency > 0)
        and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_PEDIDO_TABLET.AsInteger > 0)
    then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_ACRESCIMO.AsString := 'V';
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_ACRESCIMO.AsCurrency    := DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_TOTAL.AsCurrency / DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsCurrency;
    end;

//    if not(DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_DESCONTO_PROMOCAO.AsString = 'N') then
//    begin
//      grpDesconto.Enabled := ((Acao = 'I') or (Acao = 'A')) and not(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DESCONTO.AsCurrency > 0);
//    end;
//
//    grpAcrescimo.Enabled := ((Acao = 'I') or (Acao = 'A')) and not(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ACRESCIMO.AsCurrency > 0);

    if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_DESCONTO_CAPA_ITEM.AsString <> 'S') then
    begin
      //vejo se tem desconto na capa
      if ((Acao = 'I') or (Acao = 'A')) and
         (UClassPedidoVenda.RetornarValorDesconto(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger, 'DR') > 0)
      then
      begin
        lblDesconto.Visible := True;
        lblDesconto.Caption := 'Pedido com desconto na capa. Impossível dar DESCONTO.';
        grpDesconto.Enabled := False;
      end;

      if ((Acao = 'I') or (Acao = 'A')) and
         (UClassPedidoVenda.RetornarValorDesconto(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger, 'AR') > 0)
      then
      begin
        lblDesconto.Visible := True;
        lblDesconto.Caption := 'Pedido com acréscimo na capa. Impossível dar ACRÉSCIMO.';
        grpAcrescimo.Enabled := False;
      end;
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
    dbedtPEVI_UN_VENDA.SetFocus
  end;
end;

procedure TFrmManPedidoVendaItem.btnAlterarTabelaPrecoClick(Sender: TObject);
var
  vAberturaTabelaPreco: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TABELA_PRECO.AsInteger > 0))then
    Exit;
  vAberturaTabelaPreco.pInteger01 := DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TABELA_PRECO.AsInteger;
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
    UClassPedidoVenda.FinalizarCadastroItem('CAN',
                                            Acao,
                                            DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_OPCAO_DESCONTO_ITEM.AsString);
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

  if not(DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_OPCAO_DESCONTO_ITEM.AsString = 'M') then
  begin
    dbedtPEVI_DESCONTOExit(Self)
  end
  else
  begin

  end;

  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem))) then
      raise Exception.Create(mensagem);

    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Item do Pedido?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    if ((Acao = 'I') or (Acao = 'A')) then
    begin
      if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_VENDA_MENOR_CUSTO.AsString = 'S') then
      begin
        if (vPrecoCustoProduto >
           (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_TOTAL.AsCurrency /
            DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsCurrency))
        then
          raise Exception.Create('PREÇO DE VENDA está menor que o PREÇO DE CUSTO. Verifique.');
      end;
    end;

    UClassPedidoVenda.FinalizarCadastroItem('CON',
                                            Acao,
                                            DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_OPCAO_DESCONTO_ITEM.AsString);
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
    UClassPedidoVenda.CalcularQtdeItem;
    btnCancelar.Enabled := False;
    btnCancelar.Visible := False;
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
      UClassPedidoVenda.CalcularQtdeItem();
      CarregarDadosProdutoUnitario;
      UClassPedidoVenda.CalcularValorPedidoItem(Acao,
                                                DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_OPCAO_DESCONTO_ITEM.AsString);
      if (Acao = 'A') then
      begin
        btnCancelar.Enabled := False;
        btnCancelar.Visible := False;
      end;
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
    vAberturaProduto.pCurrency01 := 0;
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

procedure TFrmManPedidoVendaItem.CarregarDadosProduto;
var
  vProduto: TProduto;
  vValorPromQtde: Currency;
begin
  vPerUsuario := TGlobal.GetInstance.HabilitarFuncoesForm('act_Cad_Produto');
  btnIncluirProduto.Enabled := (vPerUsuario.pIncluir = 'S');
  btnAlterarProduto.Enabled := (vPerUsuario.pAlterar = 'S');

  if (dbedtPEVI_PRODUTO.Text = EmptyStr) then
    Exit;

  vProduto := UClassProduto.RetornarDadosProduto(DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PRODUTO.AsInteger);

  try
    edtDescricaoProduto.Text := vProduto.PrdDescricao;

    if not(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DESCONTO.AsCurrency > 0) then
    begin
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
    end;

    if (Acao = 'I') then
    begin
      if (vProduto.PrdID = 0) then
      begin
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PRODUTO.Clear;
        dbedtPEVI_PRODUTO.SetFocus;

        raise Exception.Create('Produto informado não existe.');
      end;

      if (TGlobal.GetInstance.EmpnVenderEstNegNFe <> 'S') then
      begin
        if (vProduto.PrdStatus = 'I') then
        begin
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PRODUTO.Clear;
          edtDescricaoProduto.Clear;
          dbedtPEVI_PRODUTO.SetFocus;

          raise Exception.Create('Produto INATIVO não pode ser informada na Nota Fiscal.');
        end;
      end;

      if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_BLOQUEAR_ESTOQUE.AsString = 'S') then
      begin
        //SALDO ZERADO OU NEGATIVO
        if (vProduto.PrdEstoqueDeposito <= 0) then
        begin
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PRODUTO.Clear;
          edtDescricaoProduto.Clear;
          dbedtPEVI_PRODUTO.SetFocus;

          if (vProduto.PrdEstoqueDeposito < 0) then
            raise Exception.Create('Produto com ESTOQUE NEGATIVO.');

          if (vProduto.PrdEstoqueDeposito = 0) then
            raise Exception.Create('Produto com ESTOQUE ZERADO.');
        end;
      end;

      if (vProduto.PrdDtIniProm <= getDate) and (getDate <= vProduto.PrdDtFimProm) then
        vProduto.PrdPrecoVenda := vProduto.PrdValorProm;

      vValorPromQtde := UClassProduto.RetornarPromocaoQtde(vProduto.PrdID, DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsCurrency);

      if (vValorPromQtde > 0) then
        vProduto.PrdPrecoVenda := vValorPromQtde;

      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PRODUTO.AsInteger        := vProduto.PrdID;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_PRODUTO.AsString    := vProduto.PrdTipoProduto;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCRICAO.AsString       := vProduto.PrdDescricao;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_UN_VENDA.AsString        := vProduto.PrdUNVenda;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO.AsFloat   := vProduto.PrdPrecoVenda;
//      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_CUSTO.AsFloat            := vProduto.PrdPrecoCusto;

      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_APLICA_DESCONTO.AsString := vProduto.PrdAplicaDesconto;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_LIMITE_DESCONTO.AsFloat  := vProduto.PrdLimiteDesconto;

      grpGrade.Visible := DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_PRODUTO.AsString = 'G';
      dbedtPEVI_QUANTIDADE.Enabled := DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_PRODUTO.AsString <> 'G';

      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_COMISSAO.AsCurrency > 0) and (vProduto.PrdPercentualComissao > 0) and (vProduto.PrdCalculaComissao = 'S') then
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_COMISSAO.AsCurrency      := vProduto.PrdPercentualComissao;

      if (vProduto.PrdCalculaComissao = 'N') then
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_COMISSAO.AsCurrency      := 0;

      //Pego Acrescimo e desconto se existir e puder aplicar
      if (vProduto.PrdStatus <> 'P') then
      begin
        UClassPedidoVenda.CarregarDadosFormaPagtoItem();
        lblPromocao.Visible := False;
        grpDesconto.Enabled := False;
      end
      else
      begin
        grpDesconto.Enabled := True;
        lblPromocao.Visible := True;
      end;

      if (vProduto.PrdAplicaDesconto = 'N') then
      begin
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCONTO.AsFloat := 0;
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_DESCONTO.AsString := 'V';
      end;

      dbedtPEVI_PRODUTO.Enabled := False
    end;
    if (Acao = 'I') or (Acao = 'A') then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PESO_BRUTO.AsCurrency   := vProduto.PrdPesoBruto;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PESO_LIQUIDO.AsCurrency := vProduto.PrdPesoLiquido;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_METRAGEM.AsCurrency     := vProduto.PrdMetragemCubica;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_FATOR_VOLUME.AsString   := vProduto.PrdFatorVolume;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VOLUME.AsInteger        := vProduto.PrdVolume;

      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PERC_IPI.AsCurrency       := vProduto.PrdProdTributo.PrdtIpiAliq;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PERC_ST.AsCurrency       := vProduto.PrdProdTributo.PrdtIcmsStAliq;

      //armazeno para poder comparar no final
      vPrecoCustoProduto := vProduto.PrdPrecoCusto;

      //Pego Acrescimo e desconto se existir e puder aplicar
      if (vProduto.PrdStatus <> 'P') then
      begin
        lblPromocao.Visible := False;
        grpDesconto.Enabled := True;
      end
      else
      begin
        lblPromocao.Visible := True;
        grpDesconto.Enabled := False;
      end;

      //Calculo o total do produto
      if (dbedtPEVI_QUANTIDADE.Text <> EmptyStr)  then
        UClassPedidoVenda.CalcularValorPedidoItem(Acao,
                                                  DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_OPCAO_DESCONTO_ITEM.AsString);
    end;
  finally
    FreeAndNil(vProduto);
  end;
end;

procedure TFrmManPedidoVendaItem.CarregarDadosProdutoUnitario;
var
  vProduto: TProduto;
  vObjBarra: TProdutoCodBarras;
  vValorPromQtde, vValorProdutoTabela: Currency;
begin

  if not(TGlobal.GetInstance.EmpTipoEmpresa = 'B') then
  begin
    if (dbedtPEVI_PRODUTO.Text = EmptyStr) then
      Exit;

    vProduto := UClassProduto.RetornarDadosProduto(DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PRODUTO.AsInteger);
  end
  else
  begin
    if (dbedtPEVI_REFERENCIA.Text = EmptyStr) then
      Exit;

    vObjBarra := UClassProduto.RetonarProdutoCodBarras(Trim(dbedtPEVI_REFERENCIA.Text));

    if (vObjBarra.PrdcProduto = 0) then
      Exit;

    vProduto := UClassProduto.RetornarDadosProduto(vObjBarra.PrdcProduto);
  end;

  try
    if (Acao = 'I') then
    begin
      if (vProduto.PrdID = 0) then
      begin
        if not(TGlobal.GetInstance.EmpTipoEmpresa = 'B') then
        begin
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PRODUTO.Clear;
          dbedtPEVI_PRODUTO.SetFocus;
        end
        else
        begin
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_REFERENCIA.Clear;
          dbedtPEVI_REFERENCIA.SetFocus;
        end;
        raise Exception.Create('Produto informado não existe.');
      end;
      if (vProduto.PrdStatus = 'I') then
      begin
        edtDescricaoProduto.Clear;
        if not(TGlobal.GetInstance.EmpTipoEmpresa = 'B') then
        begin
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PRODUTO.Clear;
          dbedtPEVI_PRODUTO.SetFocus;
        end
        else
        begin
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_REFERENCIA.Clear;
          dbedtPEVI_REFERENCIA.SetFocus;
        end;

        raise Exception.Create('Produto INATIVO não pode ser informada na Nota Fiscal.');
      end;

      if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_BLOQUEAR_ESTOQUE.AsString = 'S') then
      begin
        //SALDO ZERADO OU NEGATIVO
        if Acao <> 'E' then
        begin
          if ((vProduto.PrdEstoqueDeposito - DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsCurrency) < 0) then
          begin
            dbedtPEVI_QUANTIDADE.SetFocus;
            raise Exception.Create('Produto com ESTOQUE INSUFICIENTE.');
            DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.Clear;
          end;
        end;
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

      if ((TGlobal.GetInstance.EmpTipoEmpresa = 'B') and (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TABELA_PRECO.AsString = EmptyStr)) then
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO.AsFloat := vProduto.PrdPrecoVenda -
                                                                              TGlobal.GetInstance.Arredondar((vProduto.PrdPrecoVenda * TGlobal.GetInstance.EmpcSemiJoiaAtacado) / 100, 2)
      else
      if ((TGlobal.GetInstance.EmpTipoEmpresa = 'B') and (vProduto.PrdEspecial = 'S')) then
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO.AsFloat   := vProduto.PrdPrecoAtacado
      else
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO.AsFloat   := vProduto.PrdPrecoVenda;

    end;
  finally
    FreeAndNil(vProduto);
  end;
end;

procedure TFrmManPedidoVendaItem.CarregarDadosReferencia;
var
  vProduto: TProduto;
  vValorPromQtde: Currency;
  vCodProduto: Integer;
begin
  vPerUsuario := TGlobal.GetInstance.HabilitarFuncoesForm('act_Cad_Produto');
  btnIncluirProduto.Enabled := (vPerUsuario.pIncluir = 'S');
  btnAlterarProduto.Enabled := (vPerUsuario.pAlterar = 'S');

  // Fechar Grade
  UClassProduto.FecharQueryPesquisaGrade;

  if (dbedtPEVI_REFERENCIA.Text = EmptyStr) then
    Exit;

  vCodProduto := UClassProduto.RetonarProdutoRepresentada(Trim(dbedtPEVI_REFERENCIA.Text));

  if (vCodProduto = 0) then
    Exit;

  vProduto := UClassProduto.RetornarDadosProduto(vCodProduto);

  try
    edtDescricaoProduto.Text := vProduto.PrdDescricao;

    if not(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DESCONTO.AsCurrency > 0) then
    begin
      if (vProduto.PrdAplicaDesconto = 'N') or (vClientePermiteDesconto = 'N') then
        grpDesconto.Enabled := False
      else
        grpDesconto.Enabled := True;
    end;

    if (Acao = 'I') then
    begin
      if not(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_REPRESENTADA.AsInteger = vProduto.PrdCodRepresentada) then
      begin
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_REFERENCIA.Clear;
        edtDescricaoProduto.Clear;
        dbedtPEVI_REFERENCIA.SetFocus;

        raise Exception.Create('Produto de REPRESENTADA diferente da informada capa.');
      end;

      if (vProduto.PrdID = 0) then
      begin
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_REFERENCIA.Clear;
        edtDescricaoProduto.Clear;
        dbedtPEVI_REFERENCIA.SetFocus;

        raise Exception.Create('Produto informado não existe.');
      end;

      if (TGlobal.GetInstance.EmpnVenderEstNegNFe <> 'S') then
      begin
        if (vProduto.PrdStatus = 'I') then
        begin
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_REFERENCIA.Clear;
          edtDescricaoProduto.Clear;
          dbedtPEVI_REFERENCIA.SetFocus;

          raise Exception.Create('Produto INATIVO não pode ser informada na Nota Fiscal.');
        end;
      end;

      if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_BLOQUEAR_ESTOQUE.AsString = 'S') then
      begin
        //SALDO ZERADO OU NEGATIVO
        if (vProduto.PrdEstoqueDeposito <= 0) then
        begin
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_REFERENCIA.Clear;
          edtDescricaoProduto.Clear;
          dbedtPEVI_REFERENCIA.SetFocus;

          raise Exception.Create('Produto com ESTOQUE NEGATIVO.');
        end;
      end;

      if (vProduto.PrdDtIniProm <= getDate) and (getDate <= vProduto.PrdDtFimProm) then
        vProduto.PrdPrecoVenda := vProduto.PrdValorProm;

      vValorPromQtde := UClassProduto.RetornarPromocaoQtde(vProduto.PrdID, DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsCurrency);

      if (vValorPromQtde > 0) then
        vProduto.PrdPrecoVenda := vValorPromQtde;

      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PRODUTO.AsInteger        := vProduto.PrdID;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_PRODUTO.AsString    := vProduto.PrdTipoProduto;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCRICAO.AsString       := vProduto.PrdDescricao;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_UN_VENDA.AsString        := vProduto.PrdUNVenda;

      if ((TGlobal.GetInstance.EmpTipoEmpresa = 'B') and (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TABELA_PRECO.AsString = EmptyStr)) then
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO.AsFloat := vProduto.PrdPrecoVenda -
                                                                              TGlobal.GetInstance.Arredondar((vProduto.PrdPrecoVenda * TGlobal.GetInstance.EmpcSemiJoiaAtacado) / 100, 2)
      else
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO.AsFloat   := vProduto.PrdPrecoVenda;

      if ((TGlobal.GetInstance.EmpTipoEmpresa = 'B') and (vProduto.PrdEspecial = 'S')) then
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO.AsFloat   := vProduto.PrdPrecoAtacado;

      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_APLICA_DESCONTO.AsString := vProduto.PrdAplicaDesconto;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_LIMITE_DESCONTO.AsFloat  := vProduto.PrdLimiteDesconto;

      grpGrade.Visible := DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_PRODUTO.AsString = 'G';
      dbedtPEVI_QUANTIDADE.Enabled := DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_PRODUTO.AsString <> 'G';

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

      dbedtPEVI_REFERENCIA.Enabled := False
    end;
    if (Acao = 'I') or (Acao = 'A') then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PESO_BRUTO.AsCurrency   := vProduto.PrdPesoBruto;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PESO_LIQUIDO.AsCurrency := vProduto.PrdPesoLiquido;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_METRAGEM.AsCurrency     := vProduto.PrdMetragemCubica;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_FATOR_VOLUME.AsString   := vProduto.PrdFatorVolume;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VOLUME.AsInteger        := vProduto.PrdVolume;

      //armazeno para poder comparar no final
      vPrecoCustoProduto := vProduto.PrdPrecoCusto;

      //Calculo o total do produto
      if (dbedtPEVI_QUANTIDADE.Text <> EmptyStr)  then
        UClassPedidoVenda.CalcularValorPedidoItem(Acao,
                                                  DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_OPCAO_DESCONTO_ITEM.AsString);
    end;
  finally
    FreeAndNil(vProduto);
  end;
end;

procedure TFrmManPedidoVendaItem.CarregarDadosTabelaPreco;
var
  vTabelaPreco : TTabelaPreco;
begin
  vPerUsuario := TGlobal.GetInstance.HabilitarFuncoesForm('act_Cad_Tabela_Preco');
  btnIncluirTabelaPreco.Enabled := (Permissao.pIncluir = 'S');
  btnAlterarTabelaPreco.Enabled := (Permissao.pAlterar = 'S');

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

  if (Acao = 'I') or (Acao = 'A') then
  begin
    if (vTabelaPreco.TbpExcedente > 0) then
    begin
      lblExcedente.Caption := 'Excedente (%): ' +
                              FormatCurr('##0.00', vTabelaPreco.TbpExcedente);
      lblExcedente.Refresh;
    end;
  end;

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
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_COMISSAO.AsCurrency := vTabelaPreco.TbpComissao;
    CalcularValorPedidoItem(Acao,
                            DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_OPCAO_DESCONTO_ITEM.AsString);
  end;
end;

procedure TFrmManPedidoVendaItem.dbedtPEVI_DESCONTOExit(Sender: TObject);
begin
  inherited;
//  if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_DESCONTO.AsString = 'P') then
  lblDesconto.Caption := EmptyStr;
  lblDesconto.Refresh;

  if not(DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_OPCAO_DESCONTO_ITEM.AsString = 'M') then
    PedirLiberacaoDesconto;

  UClassPedidoVenda.CalcularValorPedidoItem(Acao,
                                            DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_OPCAO_DESCONTO_ITEM.AsString);

  if not(DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_OPCAO_DESCONTO_ITEM.AsString = 'M') then
  begin
    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_DESCONTO.AsCurrency < 0) then
    begin
      MessageDlg('Valor de desconto não pode ser menor que zero - VERIFIQUE', mtInformation, [mbOK], 0);
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_DESCONTO.AsCurrency := 0;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCONTO.AsCurrency := 0;
      UClassPedidoVenda.CalcularValorPedidoItem(Acao,
                                                DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_OPCAO_DESCONTO_ITEM.AsString);
    end;
  end
  else
  begin
    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO.AsCurrency <
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCONTO.AsCurrency)
    then
    begin
      MessageDlg('Valor de desconto não pode ser menor que zero - VERIFIQUE', mtInformation, [mbOK], 0);
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_DESCONTO.AsCurrency := 0;
      dbedtPEVI_DESCONTO.SetFocus;
    end;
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
          begin
            if (TGlobal.GetInstance.EmpTipoEmpresa = 'B') then
              dbedtPEVI_REFERENCIA.SetFocus
            else
              dbedtPEVI_PRODUTO.SetFocus;
          end;
        end
        else
          dbedtPEVI_TABELA_PRECO.SetFocus;
      end
      else
      begin
        if (dbedtPEVI_PRODUTO.Enabled = False) then
          dbedtPEVI_UN_VENDA.SetFocus
        else
        begin
          if (TGlobal.GetInstance.EmpTipoEmpresa = 'B') then
            dbedtPEVI_REFERENCIA.SetFocus
          else
            dbedtPEVI_PRODUTO.SetFocus;
        end;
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

procedure TFrmManPedidoVendaItem.dbcbbPEVI_TIPO_DESCONTOExit(Sender: TObject);
begin
  inherited;
  dbedtPEVI_DESCONTOExit(Self)
end;

procedure TFrmManPedidoVendaItem.dbedtPEVI_ACRESCIMOExit(Sender: TObject);
begin
  inherited;
  UClassPedidoVenda.CalcularValorPedidoItem(Acao,
                                            DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_OPCAO_DESCONTO_ITEM.AsString);

  if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_ACRESCIMO.AsCurrency < 0) then
  begin
    MessageDlg('Valor de acréscimo não pode ser menor que zero - VERIFIQUE', mtError, [mbOK], 0);
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_ACRESCIMO.AsCurrency := 0;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_ACRESCIMO.AsCurrency := 0;
    UClassPedidoVenda.CalcularValorPedidoItem(Acao,
                                              DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_OPCAO_DESCONTO_ITEM.AsString);
  end;
end;

procedure TFrmManPedidoVendaItem.dbedtPEVI_COMISSAOExit(Sender: TObject);
begin
  inherited;
  try
    UClassPedidoVenda.CalcularValorPedidoItem(Acao,
                                              DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_OPCAO_DESCONTO_ITEM.AsString);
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
    UClassPedidoVenda.CalcularValorPedidoItem(Acao,
                                              DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_OPCAO_DESCONTO_ITEM.AsString);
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
    UClassProduto.FiltrarQueryPesquisaProduto(EmptyStr,
                                              False,
                                              DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_REPRESENTADA.AsString);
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
    CarregarDadosProduto;
    CarregarDadosProdutoUnitario;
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
    UClassPedidoVenda.CalcularValorPedidoItem(Acao,
                                              DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_OPCAO_DESCONTO_ITEM.AsString);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaItem.dbedtPEVI_REFERENCIAButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassProduto.RetornarQueryPesquisa(True,
                                                                                   True,
                                                                                   True,
                                                                                   False,
                                                                                   DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_REPRESENTADA.AsString), 1030, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Produtos';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PRODUTO.AsInteger := DMProduto.fdqryPESQUISA_PRODUTOPRD_ID.AsInteger;
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_REFERENCIA.AsString := DMProduto.fdqryPESQUISA_PRODUTOPRD_PRODUTO_REPRESENTADA.AsString;
        CarregarDadosReferencia;
      end
      else
        dbedtPEVI_QUANTIDADE.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassProduto.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaItem.dbedtPEVI_REFERENCIAExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosReferencia();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaItem.dbedtPEVI_REFERENCIAKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((Trim(dbedtPEVI_REFERENCIA.Text) = EmptyStr) and (key = VK_RETURN)) then
    dbedtPEVI_REFERENCIAButtonClick(Sender);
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
        if (DMProduto.fdqryPESQUISA_UNIDADEPRDU_UNIDADE.AsString <> EmptyStr) then
        begin
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_UN_VENDA.AsString := DMProduto.fdqryPESQUISA_UNIDADEPRDU_UNIDADE.AsString;
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QTDE_CONVERSAO.AsCurrency := DMProduto.fdqryPESQUISA_UNIDADEPRDU_QUANTIDADE.AsCurrency;
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_FATOR_CONVERSAO.AsString := DMProduto.fdqryPESQUISA_UNIDADEPRDU_FATOR_CONVERSAO.AsString;
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO.AsCurrency := DMProduto.fdqryPESQUISA_UNIDADEPRDU_PRECO_VENDA.AsCurrency;
          UClassPedidoVenda.CalcularValorPedidoItem(Acao,
                                                    DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_OPCAO_DESCONTO_ITEM.AsString);
          AjustarcontrolesTela('UN');
        end;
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
    UClassPedidoVenda.CalcularValorPedidoItem(Acao,
                                              DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_OPCAO_DESCONTO_ITEM.AsString);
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
    UClassPedidoVenda.CalcularValorPedidoItem(Acao,
                                              DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_OPCAO_DESCONTO_ITEM.AsString);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM), mtWarning, [mbOK], 0);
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

procedure TFrmManPedidoVendaItem.PedirLiberacaoDesconto;
var
  vTabelaPreco : TTabelaPreco;
  vPedirLiberacao: Boolean;
  vPercDesconto, vValorDiferenca: Currency;
begin
  vPedirLiberacao := False;
  vValorDiferenca := 0;

  if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TABELA_PRECO.AsInteger > 0) then
  begin
    vTabelaPreco := UClassTabelaPreco.RetornaDadosTabelaPreco(DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TABELA_PRECO.AsInteger);

    if ((vTabelaPreco.TbpExcedente > 0) and (dbedtPEVI_DESCONTO.Value > 0)) then
    begin
      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_DESCONTO.AsString = 'V') then
      begin
        vPercDesconto := ((DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCONTO.AsCurrency * 100) /
                         (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_SUB_TOTAL.AsCurrency +
                          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_ACRESCIMO.AsCurrency)) *
                          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsCurrency;
      end
      else
      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_DESCONTO.AsString = 'T') then
      begin
        vValorDiferenca := Abs((DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_SUB_TOTAL.AsCurrency +
                               DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_ACRESCIMO.AsCurrency) -
                               dbedtPEVI_DESCONTO.Value);

        vPercDesconto := ((vValorDiferenca * 100) /
                         (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_SUB_TOTAL.AsCurrency +
                          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_ACRESCIMO.AsCurrency));
      end
      else
        vPercDesconto := DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCONTO.AsCurrency;

      if (vTabelaPreco.TbpExcedente > 0) then
      begin
        lblDesconto.Caption := 'Valor representa ' +
                                FormatCurr('##0.00', vPercDesconto) +
                                '(%) de desconto.' ;
        lblDesconto.Refresh;
      end;

      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TABELA_PRECO.AsInteger > 0) then
      begin
        if (vPercDesconto > vTabelaPreco.TbpExcedente) then
        begin
          dbcbbPEVI_TIPO_DESCONTO.SetFocus;
          raise Exception.Create('Valor de desconto extrapola % máxima da Tabela de Preço. Verifique!');
        end;
      end;
    end
    else
    begin
      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCONTO.AsCurrency > vTabelaPreco.TbpValor) then
        vPedirLiberacao := True;
    end;

    if vPedirLiberacao then
    begin
      if (Assigned(FrmManLiberacaoSenha)) then
        Exit;
      Application.CreateForm(TFrmManLiberacaoSenha, FrmManLiberacaoSenha);
      try
        if not(FrmManLiberacaoSenha.ShowModal = mrOk) then
        begin
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCONTO.AsCurrency := 0;
          dbedtPEVI_DESCONTO.SetFocus;
        end;
      finally
        FreeAndNil(FrmManLiberacaoSenha);
      end
    end
  end;
end;

function TFrmManPedidoVendaItem.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'PRODUTO', DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PRODUTO.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    if (TGlobal.GetInstance.EmpTipoEmpresa = 'B') then
      dbedtPEVI_REFERENCIA.SetFocus
    else
      dbedtPEVI_PRODUTO.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'UNIDADE MEDIDA', DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_UN_VENDA.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPEVI_UN_VENDA.SetFocus;
    Result := False;
    Exit;
  end;


  if not(DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_REPETIR_PRODUTO.AsString = 'S') then
  begin
    if ((Acao = 'I') and (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_PRODUTO.AsString <> 'G') and
       (UClassPedidoVenda.VerificaExistenciaProduto(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger,
                                                    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PRODUTO.AsInteger,
                                                    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_UN_VENDA.AsString)))
    then
    begin
      pgcManutencao.ActivePage := tsDadosPrincipais;
      if not(TGlobal.GetInstance.EmpTipoEmpresa = 'B') then
      begin
        dbedtPEVI_PRODUTO.Enabled := True;
        dbedtPEVI_PRODUTO.SetFocus;
        mensagem :=  'Produto já existe nesse Pedido.';
        Result := False;
        Exit;
      end;
    end;
  end;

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

  Result := True;
end;


end.
