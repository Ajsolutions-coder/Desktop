unit UManBorderoComissao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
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
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, Data.DB, cxDBData, cxImageComboBox, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridCustomView,
  cxGrid, cxCurrencyEdit, cxDBEdit, JvBaseEdits, JvDBControls, cxTextEdit,
  JvExStdCtrls, JvCombobox, JvDBCombobox, Vcl.Mask, JvExMask, JvToolEdit,
  UClassBorderoComissao, UDMBorderoComissao, UClassGlobal, UClassVendedor,
  UntPesquisar, UDMVendedor, cxCheckBox, UDMBase, cxCalc, UClassPedidoVenda,
  UManPagamento, dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxSkinWXI,
  dxUIAClasses, Vcl.Menus, dxBarBuiltInMenu, dxDateRanges,
  dxScrollbarAnnotations, cxPC, cxButtons;

type
  TFrmManBorderoComissao = class(TFrmManPadrao)
    pnlCabecalho: TPanel;
    Label3: TLabel;
    Label1: TLabel;
    Label6: TLabel;
    Label21: TLabel;
    Label18: TLabel;
    dbedtBDC_ID: TcxDBTextEdit;
    dbedtBDC_DT_EMISSAO: TJvDBDateEdit;
    dbcbbBDC_STATUS: TJvDBComboBox;
    dbedtBDC_VENDEDOR: TJvDBComboEdit;
    edtRazaoSocial: TcxTextEdit;
    pgcItens: TPageControl;
    tsVendas: TTabSheet;
    pnlVendas: TPanel;
    tsDevolucoes: TTabSheet;
    cxgrdPedido: TcxGrid;
    cxgrdbtblvwPedido: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView1PEV_STATUS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_ID: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_DT_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_DT_ENTREGA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_DT_CANCELAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_PEDIDO_UNIFICADO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1NOP_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_CLASSIFICACAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLA_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_VALOR_IPI: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_VALOR_ST: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_TOTAL_NOTA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_CLIENTE: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CID_NOME: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_VENDEDOR: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1VDR_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_NOTA_FISCAL: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1NF_NUMERO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_DT_FATURAMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1FPG_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_USUARIO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_AJUSTE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_SUB_TOTAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_SALDO_FLEX: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_VALOR_DESCONTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_VALOR_ACRESCIMO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_DESP_ACESSORIA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_FORMA_PAGAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_QTDE_ITENS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_VALOR_COMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_COD_PED_CLIENTE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_COD_PED_VENDEDOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_NATUREZA_OPERACAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_PEDIDO_TABLET: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_CAIXA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_CARGA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1REG_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1REG_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_PESO_BRUTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_PESO_LIQUIDO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_VOLUME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_METRAGEM_CUBICA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_TIPO_ACRESCIMO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_ACRESCIMO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_TIPO_FRETE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_TRANSPORTADOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_DESTACAR_TRANSP: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_LIMITE_CREDITO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_LIMITE_DISPONIVEL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_LIMITE_UTILIZADO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_DT_SAIDA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_RECEPCAO_PEDIDO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_VALOR_RECEBER_AVISTA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_VALOR_RECEBER_APRAZO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_VALOR_RECEBIDO_DINHEIRO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_VALOR_RECEBIDO_CARTAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_VALOR_RECEBIDO_CHEQUE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_VALOR_RECEBIDO_CREDITO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_VALOR_TOTAL_RECEBIDO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_VALOR_IMPOSTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_TABELA_PRECO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_ACRESC_DESC_NF: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_TIPO_DESCONTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_DESCONTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_VALOR_DESC_RAT: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_PLACA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_PLACA_UF: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_RNTRC: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_CARGA_ORDEM: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_USUARIO_LIBERACAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_DT_LIBERACAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_VALOR_CUSTO_MEDIO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_CALCULO_DOLLAR_NET: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_OBSERVACAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_SUPERVISOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1SUP_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_PEDIDOS_CLIENTE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_PEDIDOS_VENDEDOR: TcxGridDBColumn;
    cxGridLevel2: TcxGridLevel;
    pnlDevolucao: TPanel;
    lbl9: TLabel;
    Label23: TLabel;
    Label25: TLabel;
    dbedtBDC_DESCRICAO: TcxDBTextEdit;
    btnFiltrar: TBitBtn;
    dbedtBDC_DT_INICIAL: TJvDBDateEdit;
    dbedtBDC_DT_FINAL: TJvDBDateEdit;
    pnlTituloItens: TPanel;
    lbl57: TLabel;
    lbl60: TLabel;
    btnDesmarcar: TBitBtn;
    btnMarcar: TBitBtn;
    btnAlterarComissao: TBitBtn;
    cxgrdbtblvwPedidoPEV_SELECIONADO: TcxGridDBColumn;
    edtComissao: TJvCalcEdit;
    cxgrdCadastro: TcxGrid;
    cxgrdCadastroDBTableView1: TcxGridDBTableView;
    cxgrdCadastroDBTableView1DEV_STAUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1DEV_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1DEV_PEDIDO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1DEV_CARGA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1DEV_DT_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1DEV_CLIENTE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1DEV_GERAR_CREDITO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1DEV_TOTAL_DEVOLUCAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1DEV_SALDO_FLEX: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1DEV_VENDEDOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1VDR_FANTASIA_APELIDO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1DEV_VALOR_COMISSAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1DEV_USUARIO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1DEV_MOTIVO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1DEVM_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1DEV_PLANO_CONTAS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1DEV_CONTA_CREDITO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1DEV_CONTA_CUSTO: TcxGridDBColumn;
    cxgrdCadastroLevel1: TcxGridLevel;
    cxgrdbtblvwPedidoPEV_COMISSAO: TcxGridDBColumn;
    cxstylCorEdit: TcxStyle;
    tsGerarComissao: TTabSheet;
    pnlTotais: TPanel;
    grpVendas: TGroupBox;
    GroupBox1: TGroupBox;
    Label5: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    dbedtBDC_TOTAL_VENDAS: TJvDBCalcEdit;
    dbedtBDC_COMISSAO_VENDAS: TJvDBCalcEdit;
    dbedtBDC_SALDO_FLEX_VENDAS: TJvDBCalcEdit;
    GroupBox2: TGroupBox;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    dbedtBDC_TOTAL_DEVOLUCAO: TJvDBCalcEdit;
    dbedtBDC_COMISSAO_DEV: TJvDBCalcEdit;
    dbedtBDC_SALDO_FLEX_DEV: TJvDBCalcEdit;
    GroupBox3: TGroupBox;
    Label14: TLabel;
    Label15: TLabel;
    dbedtBDC_DESCONTO: TJvDBCalcEdit;
    dbedtBDC_VALOR_DESCONTO: TJvDBCalcEdit;
    GroupBox4: TGroupBox;
    Label13: TLabel;
    Label16: TLabel;
    dbedtBDC_ACRESCIMO: TJvDBCalcEdit;
    dbedtBDC_VALOR_ACRESCIMO: TJvDBCalcEdit;
    GroupBox5: TGroupBox;
    Label17: TLabel;
    Label19: TLabel;
    dbedtBDC_PERC_SALDO_FLEX: TJvDBCalcEdit;
    dbedtBDC_SALDO_FLEX_COMISSAO: TJvDBCalcEdit;
    Label4: TLabel;
    dbedtBDC_SALDO_FLEX: TJvDBCalcEdit;
    cxgrdbtblvwPedidoPEV_DESPESAS_FRETE: TcxGridDBColumn;
    cxgrdbtblvwPedidoPEV_VALOR_DESP_FRETE: TcxGridDBColumn;
    Label20: TLabel;
    dbedtBDC_DESP_FRETE: TJvDBCalcEdit;
    GroupBox6: TGroupBox;
    Label2: TLabel;
    Label7: TLabel;
    dbedtBDC_VALOR_COMISSAO: TJvDBCalcEdit;
    dbedtBDC_BC_COMISSAO: TJvDBCalcEdit;
    GroupBox7: TGroupBox;
    Label22: TLabel;
    dbedtBDC_TOTAL_COMISSAO: TJvDBCalcEdit;
    btnGerarPagamento: TBitBtn;
    Label24: TLabel;
    dbedtBDC_COMISSAO: TJvDBCalcEdit;
    dbcbbBDC_TIPO: TJvDBComboBox;
    Label26: TLabel;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure dbedtBDC_VENDEDORExit(Sender: TObject);
    procedure dbedtBDC_VENDEDORButtonClick(Sender: TObject);
    procedure dbedtBDC_VENDEDORKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnFiltrarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnAlterarComissaoClick(Sender: TObject);
    procedure cxgrdbtblvwPedidoPEV_COMISSAOPropertiesEditValueChanged(
      Sender: TObject);
    procedure btnMarcarClick(Sender: TObject);
    procedure btnDesmarcarClick(Sender: TObject);
    procedure cxgrdbtblvwPedidoPEV_DESPESAS_FRETEPropertiesEditValueChanged(
      Sender: TObject);
    procedure dbedtBDC_DESCONTOExit(Sender: TObject);
    procedure dbedtBDC_ACRESCIMOExit(Sender: TObject);
    procedure dbedtBDC_PERC_SALDO_FLEXExit(Sender: TObject);
    procedure dbedtBDC_VALOR_DESCONTOExit(Sender: TObject);
    procedure dbedtBDC_VALOR_ACRESCIMOExit(Sender: TObject);
    procedure btnGerarPagamentoClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure AjustarControlesTela(pSituacao: String);
    procedure CarregarDadosVendedor();
    procedure AbrirManutencaoPagamento();
    var
      vFornecedor: Integer;
  public
    { Public declarations }
  end;

var
  FrmManBorderoComissao: TFrmManBorderoComissao;
  vHint: THintWindow;

implementation

{$R *.dfm}

procedure TFrmManBorderoComissao.AbrirManutencaoPagamento;
var
  AberturaPag: TParametro;
begin
  if not(DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_PAGAMENTO.AsInteger > 0) then
    Exit;
  try
    AberturaPag.pInteger01 := DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_PAGAMENTO.AsInteger;
    AberturaPag.pInteger02 := 0;
    AberturaPag.pInteger03 := 0;
    AberturaPag.pInteger04 := 0;
    AberturaPag.pInteger05 := 0;
    FrmManPagamento := TFrmManPagamento.Create(Self, 'A', AberturaPag);
    FrmManPagamento.ShowModal;
  finally
    FrmManPagamento.Release;
  end;
end;

procedure TFrmManBorderoComissao.AjustarControlesTela(pSituacao: String);
begin
  pnlDados.Enabled := True;
  pnlDadosPrincipais.Enabled := True;
  if (pSituacao = 'SHOW') then
  begin
    pnlCabecalho.Enabled := (Acao = 'I') or (Acao = 'A');
    pnlTituloItens.Visible := (Acao = 'I') or (Acao = 'A');
    btnFiltrar.Enabled := (Acao = 'I') or (Acao = 'A');
    btnAlterarComissao.Enabled := (Acao = 'I') or (Acao = 'A');
    btnGerarPagamento.Enabled := (Acao = 'I') or (Acao = 'A');
    cxgrdbtblvwPedido.OptionsData.Editing := (Acao = 'I') or (Acao = 'A');
    pnlTotais.Enabled := (Acao = 'I') or (Acao = 'A');
    pgcManutencao.ActivePage := tsDadosPrincipais;
    pgcItens.ActivePage := tsVendas;
    CarregarDadosVendedor;
  end;
end;

procedure TFrmManBorderoComissao.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  UClassBorderoComissao.AbrirListaPedidosVenda(DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_VENDEDOR.AsInteger,
                                               DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_DT_INICIAL.AsDateTime,
                                               DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_DT_FINAL.AsDateTime,
                                               DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_TIPO.AsString);

  UClassBorderoComissao.AbrirListaDevolucoes(DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_VENDEDOR.AsInteger,
                                               DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_DT_INICIAL.AsDateTime,
                                               DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_DT_FINAL.AsDateTime);

  UClassBorderoComissao.CalcularValorBordero(Acao);
end;

procedure TFrmManBorderoComissao.btnGerarPagamentoClick(Sender: TObject);
begin
  inherited;
  try
    if not(vFornecedor > 0) then
      raise Exception.Create('Vendedor não possui Fornecedor vinculado - VERIFIQUE!');

    UClassBorderoComissao.GerarPagamento(vFornecedor);
    if (DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_PAGAMENTO.AsInteger > 0) then
      AbrirManutencaoPagamento;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoComissao.fdqryTB_BORDERO_COMISSAO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBorderoComissao.btnMarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassBorderoComissao.SelecionasPedidos('S');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoComissao.fdqryTB_BORDERO_COMISSAO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBorderoComissao.btnAlterarComissaoClick(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Tem certeza que deseja alterar a comissão dos pedidos selecionados?', mtConfirmation, mbYesNo, 0) <> mrYes) then
        Exit;
    try
      vHint := TGlobal.GetInstance.MensagemAviso('RECALCULANDO COMISSÃO DO PEDIDO.', 0);
      UClassBorderoComissao.AlterarComissaoPedidosSelecionados(edtComissao.Value);

      UClassBorderoComissao.CalcularValorBordero(Acao);
    finally
      FreeAndNil(vHint);
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoComissao.fdqryTB_BORDERO_COMISSAO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBorderoComissao.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') and (MessageDlg('Deseja cancelar Inclusão do Borderô de Comissão?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassBorderoComissao.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoComissao.fdqryTB_BORDERO_COMISSAO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBorderoComissao.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem))) then
      raise Exception.Create(mensagem);
    if ((Acao = 'C')and not(MessageDlg('Deseja cancelar o Borderô de Comissão?', mtConfirmation, mbYesNo, 0) = mrYes)) then
        Exit;
    if ((Acao = 'I')and not(MessageDlg('Tem certeza que deseja gravar o Borderô de Comissão?', mtConfirmation, mbYesNo, 0) = mrYes)) then
        Exit;

    UClassBorderoComissao.FinalizarCadastro('CON', Acao);

    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoComissao.fdqryTB_BORDERO_COMISSAO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBorderoComissao.btnDesmarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassBorderoComissao.SelecionasPedidos('N');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoComissao.fdqryTB_BORDERO_COMISSAO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBorderoComissao.CarregarDadosVendedor;
var
  vVendedor : TVendedor;
begin
  edtRazaoSocial.Clear;
  if not(DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_VENDEDOR.AsInteger > 0) then
    Exit;

  vVendedor := UClassVendedor.RetornarDadosVendedor(DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_VENDEDOR.AsInteger);
  if ((Acao = 'I') or (Acao = 'A')) then
  begin
    if (vVendedor.VdrId = 0) then
    begin
      DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_VENDEDOR.Clear;
      dbedtBDC_VENDEDOR.SetFocus;
      raise Exception.Create('Vendedor informada não Existe');
    end;
    if (vVendedor.VdrStatus = 'I') then
    begin
      DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_VENDEDOR.Clear;
      dbedtBDC_VENDEDOR.SetFocus;
      raise Exception.Create('Vendedor INATIVO não pode ser informado');
    end;
    vFornecedor := vVendedor.VdrFornecedor;
  end;
  edtRazaoSocial.Text := vVendedor.VdrRSocialNome;
end;

procedure TFrmManBorderoComissao.cxgrdbtblvwPedidoPEV_COMISSAOPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  try
    if (DMBorderoComissao.fdqryLISTA_PEDIDO_VENDA.State in [dsEdit, dsInsert]) then
      DMBorderoComissao.fdqryLISTA_PEDIDO_VENDA.Post;

    try
      vHint := TGlobal.GetInstance.MensagemAviso('RECALCULANDO COMISSÃO DO PEDIDO.', 0);
      UClassBorderoComissao.AlterarComissaoPedido(DMBorderoComissao.fdqryLISTA_PEDIDO_VENDAPEV_ID.AsInteger, DMBorderoComissao.fdqryLISTA_PEDIDO_VENDAPEV_COMISSAO.AsCurrency);
    finally
      FreeAndNil(vHint);
    end;

    DMBorderoComissao.fdqryLISTA_PEDIDO_VENDA.Refresh;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TFrmManBorderoComissao.cxgrdbtblvwPedidoPEV_DESPESAS_FRETEPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  try
    if (DMBorderoComissao.fdqryLISTA_PEDIDO_VENDA.State in [dsEdit, dsInsert]) then
      DMBorderoComissao.fdqryLISTA_PEDIDO_VENDA.Post;

    try
      vHint := TGlobal.GetInstance.MensagemAviso('RECALCULANDO FRETE DO PEDIDO.', 0);
      UClassBorderoComissao.AlterarDespFretePedido(DMBorderoComissao.fdqryLISTA_PEDIDO_VENDAPEV_ID.AsInteger, DMBorderoComissao.fdqryLISTA_PEDIDO_VENDAPEV_DESPESAS_FRETE.AsCurrency);
    finally
      FreeAndNil(vHint);
    end;

    DMBorderoComissao.fdqryLISTA_PEDIDO_VENDA.Refresh;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TFrmManBorderoComissao.dbedtBDC_ACRESCIMOExit(Sender: TObject);
begin
  inherited;
  try
    CalcularValorBordero(Acao);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBorderoComissao.dbedtBDC_DESCONTOExit(Sender: TObject);
begin
  inherited;
  try
    CalcularValorBordero(Acao);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBorderoComissao.dbedtBDC_PERC_SALDO_FLEXExit(Sender: TObject);
begin
  inherited;
  try
    CalcularValorBordero(Acao);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBorderoComissao.dbedtBDC_VALOR_ACRESCIMOExit(Sender: TObject);
begin
  inherited;
  try
    CalcularPercAcrescimo(Acao);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBorderoComissao.dbedtBDC_VALOR_DESCONTOExit(Sender: TObject);
begin
  inherited;
  try
    CalcularPercDesconto(Acao);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBorderoComissao.dbedtBDC_VENDEDORButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassVendedor.RetornarQueryPesquisa(), 830, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Vendedor';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_VENDEDOR.AsString := DMVendedor.fdqryPESQUISA_VENDEDORVDR_ID.AsString;
        CarregarDadosVendedor;
      end;
      dbedtBDC_VENDEDOR.SetFocus;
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

procedure TFrmManBorderoComissao.dbedtBDC_VENDEDORExit(Sender: TObject);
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

procedure TFrmManBorderoComissao.dbedtBDC_VENDEDORKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtBDC_VENDEDOR.text = EmptyStr) then
    dbedtBDC_VENDEDORButtonClick(self);
end;

procedure TFrmManBorderoComissao.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  cxgrdbtblvwPedido.DataController.Filter.AutoDataSetFilter := False;
  UClassPedidoVenda.DesmarcarTodosPedidosSelecionados(DMBorderoComissao.fdtrnsBorderoComissao);
end;

procedure TFrmManBorderoComissao.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (key = vk_F1) and (btnFiltrar.Visible) and (btnFiltrar.Enabled) then
    btnFiltrar.Click;
  if (pgcManutencao.ActivePage.Name = 'tsVendas') then
  begin
    if (key = vk_F9) and (btnAlterarComissao.Visible) and (btnAlterarComissao.Enabled) then
      btnAlterarComissao.Click;
  end;
  if (pgcManutencao.ActivePage.Name = 'tsGerarComissao') then
  begin
    if (key = vk_F9) and (btnGerarPagamento.Visible) and (btnGerarPagamento.Enabled) then
      btnGerarPagamento.Click;
  end;
end;

procedure TFrmManBorderoComissao.FormShow(Sender: TObject);
begin
  inherited;
  try
    cxgrdbtblvwPedido.DataController.Filter.AutoDataSetFilter := True;
    UClassBorderoComissao.IniciarCadastro(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_ID.AsInteger;
    if (Acao <> 'I') then
      btnFiltrar.Click;
    AjustarControlesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoComissao.fdqryTB_BORDERO_COMISSAO), mtWarning, [mbOK], 0);
    end;
  end;
end;

function TFrmManBorderoComissao.ValidarCampos(var mensagem: string): Boolean;
begin
  Result := True;
end;

end.
