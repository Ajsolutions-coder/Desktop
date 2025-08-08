unit UManDevolucao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, cxDBEdit, JvExStdCtrls, JvCombobox, JvDBCombobox,
  cxTextEdit, JvDBControls, Vcl.Mask, JvExMask, JvToolEdit, cxCurrencyEdit,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridCustomView, cxGrid, cxMemo, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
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
  dxSkinscxPCPainter, cxImageComboBox;

type
  TfrmManDevolucao = class(TFrmManPadrao)
    pnlItens: TPanel;
    pnlControlesItens: TPanel;
    pnlCabecalho: TPanel;
    grpCabecalho: TGroupBox;
    lbl12: TLabel;
    lbl20: TLabel;
    lbl5: TLabel;
    dbcbbDEV_STATUS: TJvDBComboBox;
    dbedtDEV_ID: TcxDBTextEdit;
    dbedtDEV_DT_EMISSAO: TJvDBDateEdit;
    dbcbbDEV_GERAR_CREDITO: TJvDBComboBox;
    Label4: TLabel;
    grpItensDevolvidos: TGroupBox;
    lbl13: TLabel;
    dbedtDEV_TOTAL_DEVOLUCAO: TcxDBCurrencyEdit;
    cxgrdItensDevolvidos: TcxGrid;
    cxgrdbtblvwItens: TcxGridDBTableView;
    cxgrdlvl1: TcxGridLevel;
    tsObservacao: TTabSheet;
    pnlObservacao: TPanel;
    dbmmoDEV_OBSERVACAO: TcxDBMemo;
    cxgrdbtblvwItensPRD_DESCRICAO: TcxGridDBColumn;
    cxgrdbtblvwItensDEVI_PRODUTO: TcxGridDBColumn;
    cxgrdbtblvwItensDEVI_QUANTIDADE: TcxGridDBColumn;
    cxgrdbtblvwItensDEVI_VALOR_UNITARIO: TcxGridDBColumn;
    cxgrdbtblvwItensDEVI_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdbtblvwItensDEVI_UN_VENDA: TcxGridDBColumn;
    Label1: TLabel;
    pgcDadosPedidoOrcamento: TPageControl;
    tsOrcamento: TTabSheet;
    tsPedido: TTabSheet;
    pnlDadosPedido: TPanel;
    Label2: TLabel;
    dbcbbOrigem: TJvDBComboBox;
    pnlDadosOrcamento: TPanel;
    Label5: TLabel;
    dbedtDEV_ORCAMENTO: TJvDBComboEdit;
    Label3: TLabel;
    dbedtORC_DT_EMISSAO: TJvDBDateEdit;
    Label7: TLabel;
    dbcbbORC_CLIENTE: TJvDBComboEdit;
    Label6: TLabel;
    edtNomeClienteOrc: TcxTextEdit;
    lbl9: TLabel;
    dbedtDEV_PEDIDO: TJvDBComboEdit;
    lbl4: TLabel;
    dbedtPDV_DT_EMISSAO: TJvDBDateEdit;
    lbl17: TLabel;
    dbcbbDEV_CLIENTE: TJvDBComboEdit;
    lbl3: TLabel;
    edtNomeCliente: TcxTextEdit;
    pgcItensVenda: TPageControl;
    tsItensPedido: TTabSheet;
    Panel1: TPanel;
    tsItensOrcamento: TTabSheet;
    Panel2: TPanel;
    cxgrdItensPedido: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridDBTableView1PEVI_PRODUTO: TcxGridDBColumn;
    cxGridDBTableView1PRD_DESCRICAO: TcxGridDBColumn;
    cxGridDBTableView1PEVI_UN_VENDA: TcxGridDBColumn;
    cxGridDBTableView1PEVI_QUANTIDADE: TcxGridDBColumn;
    cxGridDBTableView1PEVI_VALOR_UNITARIO: TcxGridDBColumn;
    cxGridDBTableView1PEVI_VALOR_TOTAL: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    cxGridItensOrcamento: TcxGrid;
    cxGridDBTableView2: TcxGridDBTableView;
    cxGridLevel2: TcxGridLevel;
    cxGridDBTableView2ORCI_PRODUTO: TcxGridDBColumn;
    cxGridDBTableView2PRD_DESCRICAO: TcxGridDBColumn;
    cxGridDBTableView2ORCI_UNIDADE: TcxGridDBColumn;
    cxGridDBTableView2ORCI_QUANTIDADE: TcxGridDBColumn;
    cxGridDBTableView2ORCI_VALOR_UNITARIO: TcxGridDBColumn;
    cxGridDBTableView2ORCI_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdbtblvwItensDEVI_COMISSAO: TcxGridDBColumn;
    cxgrdbtblvwItensDEVI_VALOR_COMISSAO: TcxGridDBColumn;
    edtTotalPedido: TcxCurrencyEdit;
    Label8: TLabel;
    dbedtDEV_VALOR_COMISSAO: TcxDBCurrencyEdit;
    Label9: TLabel;
    Label12: TLabel;
    dbedtDEV_MOTIVO: TJvDBComboEdit;
    edtDescricaoMotivo: TcxTextEdit;
    btnIncluirMotivo: TSpeedButton;
    btnAlterarMotivo: TSpeedButton;
    cxgrdbtblvwItensDEVI_QTDE_ESTOQUE: TcxGridDBColumn;
    Label10: TLabel;
    dbedtDEV_SALDO_FLEX: TcxDBCurrencyEdit;
    cxgrdbclmnPRD_COD_BARRAS: TcxGridDBColumn;
    cxgrdbclmnItensPRD_COD_BARRAS: TcxGridDBColumn;
    cxgrdbclmnPEVI_SEQUENCIA: TcxGridDBColumn;
    btnIncluirAvulsto: TBitBtn;
    pnlControle: TPanel;
    btnIncluir: TBitBtn;
    btnExcluir: TBitBtn;
    tsCliente: TTabSheet;
    Panel3: TPanel;
    Label14: TLabel;
    Label15: TLabel;
    dbedtDEV_CLIENTE: TJvDBComboEdit;
    edtNomeCliente1: TcxTextEdit;
    btnExcluirAvulso: TBitBtn;
    tsPedidos: TTabSheet;
    pnlPedidos: TPanel;
    cxgrdCadastro: TcxGrid;
    cxgrdbtblvwCadastroDBTableView1: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView1PEV_STATUS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_ID: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_DT_EMISSAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_DT_ENTREGA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_DT_CANCELAMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1NOP_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_CLIENTE: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CID_NOME: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_VENDEDOR: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1VDR_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_NOTA_FISCAL: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1NF_NUMERO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_DT_FATURAMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1FPG_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_USUARIO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_AJUSTE: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_SUB_TOTAL: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_SALDO_FLEX: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_VALOR_DESCONTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_VALOR_ACRESCIMO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_DESP_ACESSORIA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_FORMA_PAGAMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_VALOR_COMISSAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_COD_PED_CLIENTE: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_COD_PED_VENDEDOR: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_NATUREZA_OPERACAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_PEDIDO_TABLET: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_CAIXA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_CARGA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1REG_ID: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1REG_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_PESO_BRUTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_PESO_LIQUIDO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_VOLUME: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_METRAGEM_CUBICA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_TIPO_ACRESCIMO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_ACRESCIMO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_TIPO_FRETE: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_SUPERVISOR: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1SUP_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_TRANSPORTADOR: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_DESTACAR_TRANSP: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_LIMITE_CREDITO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_LIMITE_DISPONIVEL: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_LIMITE_UTILIZADO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_VALOR_COMISSAO_SUPERVISOR: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_DT_SAIDA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_TOTAL_NOTA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_RECEPCAO_PEDIDO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_VALOR_RECEBER_AVISTA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_VALOR_RECEBER_APRAZO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_VALOR_RECEBIDO_DINHEIRO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_VALOR_RECEBIDO_CARTAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_VALOR_RECEBIDO_CHEQUE: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_VALOR_RECEBIDO_CREDITO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_VALOR_TOTAL_RECEBIDO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_VALOR_IMPOSTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_TABELA_PRECO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_ACRESC_DESC_NF: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_TIPO_DESCONTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_DESCONTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_VALOR_DESC_RAT: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_PLACA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_PLACA_UF: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_RNTRC: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_CARGA_ORDEM: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_USUARIO_LIBERACAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_DT_LIBERACAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_VALOR_CUSTO_MEDIO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_OBSERVACAO: TcxGridDBColumn;
    cxgrdbclmnItensDBTableViewInventarioDBTableView1CadastroDBTableView1CLIR_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnItensDBTableView1COL_APELIDO: TcxGridDBColumn;
    cxgrdlvlCadastroLevel1: TcxGridLevel;
    pnlControlesItens1: TPanel;
    btnExcluirItem: TBitBtn;
    btnSelecionar: TBitBtn;
    procedure FormShow(Sender: TObject);
    procedure dbedtDEV_PEDIDOButtonClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure dbedtDEV_PEDIDOExit(Sender: TObject);
    procedure dbedtDEV_PEDIDOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnVisualizarItemClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnAlterarItemClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure dbedtDEV_ORCAMENTOButtonClick(Sender: TObject);
    procedure dbedtDEV_ORCAMENTOExit(Sender: TObject);
    procedure dbedtDEV_ORCAMENTOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbcbbOrigemChange(Sender: TObject);
    procedure btnIncluirMotivoClick(Sender: TObject);
    procedure btnAlterarMotivoClick(Sender: TObject);
    procedure dbedtDEV_MOTIVOExit(Sender: TObject);
    procedure dbedtDEV_MOTIVOButtonClick(Sender: TObject);
    procedure dbedtDEV_MOTIVOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbedtDEV_SALDO_FLEXPropertiesEditValueChanged(Sender: TObject);
    procedure btnIncluirAvulstoClick(Sender: TObject);
    procedure dbedtDEV_CLIENTEButtonClick(Sender: TObject);
    procedure dbedtDEV_CLIENTEExit(Sender: TObject);
    procedure dbedtDEV_CLIENTEKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnExcluirAvulsoClick(Sender: TObject);
    procedure btnSelecionarClick(Sender: TObject);
    procedure btnExcluirItemClick(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string; pSituacao: string): Boolean;
    procedure AjustarControlesTela(pSituacao: String);
    procedure CarregarDadosCliente();
    procedure CarregarDadosPedidoVenda();
    procedure CarregarDadosOrcamento();
    procedure CarregarDadosMotivo();
    procedure AbrirFormularioManutencaoItem;
    procedure HabilitarDevolucaoAvulsa();

  public
    { Public declarations }
  end;

var
  frmManDevolucao: TfrmManDevolucao;
  vAcaoItem: string;

implementation

{$R *.dfm}

uses UDMDevolucao, UClassDevolucao, UClassGlobal, UDMCliente, UClassCliente,
  UDMVendedor, UClassVendedor, UDMPedidoVenda, UntPesquisar, UClassPedidoVenda,
  UClassUsuario, UManDevoluacaoItem, UManDevolucaoMotivo, UClassDevolucaoMotivo,
  UDMDevolucaoMotivo, UManDevolucaoSelecionarPedido;

procedure TfrmManDevolucao.AbrirFormularioManutencaoItem;
var
  vAberturaItem: TParametro;
  registro: TBookmark;
begin
  if (DMDevolucao.fdqryLISTA_DEVOLUCAO_ITEM.RecordCount = 0) and (vAcaoItem <> 'I') then
    Exit;
  try
    vAberturaItem.pString01 := ParametroAbertura.pString01;
    vAberturaItem.pInteger01 := DMDevolucao.fdqryTB_DEVOLUCAODEV_ID.AsInteger;

    if (vAberturaItem.pString01 = 'O') then
    begin
      if not(vAcaoItem = 'E') then
      begin
        vAberturaItem.pInteger02 := DMDevolucao.fdqryPESQUISA_ORCAMENTO_ITEMORCI_SEQUENCIAL.AsInteger; //DMDevolucao.fdqryLISTA_DEVOLUCAO_ITEMDEVI_SEQUENCIA.AsInteger;
        vAberturaItem.pInteger03 := DMDevolucao.fdqryTB_DEVOLUCAODEV_ORCAMENTO.AsInteger;
        vAberturaItem.pInteger04 := DMDevolucao.fdqryPESQUISA_ORCAMENTO_ITEMORCI_PRODUTO.AsInteger;
        vAberturaItem.pInteger05 := DMDevolucao.fdqryPESQUISA_ORCAMENTO_ITEMORCI_SEQUENCIAL.AsInteger;
        if not(DMDevolucao.fdqryTB_DEVOLUCAODEV_AVULSA.AsString = 'S') then
          vAberturaItem.pCurrency01 := TGlobal.GetInstance.Arredondar((DMDevolucao.fdqryPESQUISA_ORCAMENTO_ITEMORCI_COMISSAO.AsCurrency * 100 / DMDevolucao.fdqryPESQUISA_ORCAMENTO_ITEMORCI_VALOR_TOTAL.AsCurrency), 2)
      end;
    end
    else
    begin
      if not(vAcaoItem = 'E') then
      begin
        vAberturaItem.pInteger02 := DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEMPEVI_SEQUENCIA.AsInteger;
        vAberturaItem.pInteger03 := DMDevolucao.fdqryTB_DEVOLUCAODEV_PEDIDO.AsInteger;
        vAberturaItem.pInteger04 := DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEMPEVI_PRODUTO.AsInteger;

        if (DMDevolucao.fdqryTB_DEVOLUCAODEV_ORIGEM.AsString = 'C') and ((TGlobal.GetInstance.EmpTipoEmpresa = 'B')) then
          vAberturaItem.pInteger05 := UClassDevolucao.SequencialDevolucaoItens(vAberturaItem.pInteger01)
        else
          vAberturaItem.pInteger05 := DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEMPEVI_SEQUENCIA.AsInteger;
        vAberturaItem.pCurrency01 := DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEMPEVI_COMISSAO.AsCurrency;
      end;
    end;

    if (vAcaoItem = 'E') then
    begin
      vAberturaItem.pInteger02 := DMDevolucao.fdqryLISTA_DEVOLUCAO_ITEMDEVI_SEQUENCIA.AsInteger;
      vAberturaItem.pInteger03 := DMDevolucao.fdqryLISTA_DEVOLUCAO_ITEMDEVI_DEVOLUCAO.AsInteger;
      vAberturaItem.pInteger04 := DMDevolucao.fdqryLISTA_DEVOLUCAO_ITEMDEVI_PRODUTO.AsInteger;
      vAberturaItem.pInteger05 := DMDevolucao.fdqryLISTA_DEVOLUCAO_ITEMDEVI_SEQUENCIA.AsInteger;
    end;

    FrmManDevolucaoItem := TFrmManDevolucaoItem.Create(Self, vAcaoItem, vAberturaItem);
    FrmManDevolucaoItem.ShowModal;
  finally
    FrmManDevolucaoItem.Release;
  end;
  //Atualizar itens do pedido
  UClassDevolucao.AbrirQueryListaItens(ParametroAbertura);

  if (vAcaoItem = 'I') then
    DMDevolucao.fdqryLISTA_DEVOLUCAO_ITEM.Last;

  UClassDevolucao.CalcularValorDevolucao(Acao);

  if not(DMDevolucao.fdqryTB_DEVOLUCAODEV_AVULSA.AsString = 'S') then
  begin
    if (DMDevolucao.fdqryTB_DEVOLUCAODEV_ORIGEM.AsString = 'O') then
      DMDevolucao.fdqryPESQUISA_ORCAMENTO_ITEM.Refresh
    else
      DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.Refresh;
  end;

  AjustarControlesTela('');

  if not(DMDevolucao.fdqryTB_DEVOLUCAODEV_AVULSA.AsString = 'S') then
  begin
    if (ParametroAbertura.pString01 = 'O') then
      cxGridItensOrcamento.SetFocus
    else
      cxgrdItensPedido.SetFocus;
  end;
end;

procedure TfrmManDevolucao.AjustarControlesTela(pSituacao: String);
begin
  pnlDados.Enabled := True;
  // Dados Principais
  pnlDadosPrincipais.Enabled := True;
  pnlCabecalho.Enabled := ((Acao = 'I') or (Acao = 'A'));
  // Itens
  btnIncluir.Enabled := ((Acao = 'I') or (Acao = 'A'));
  btnExcluir.Enabled := ((Acao = 'I') or (Acao = 'A'));

  dbedtDEV_ORCAMENTO.Enabled := not(DMDevolucao.fdqryLISTA_DEVOLUCAO_ITEM.RecordCount > 0);
  dbedtDEV_PEDIDO.Enabled    := not(DMDevolucao.fdqryLISTA_DEVOLUCAO_ITEM.RecordCount > 0);
  dbcbbOrigem.Enabled        := not(DMDevolucao.fdqryLISTA_DEVOLUCAO_ITEM.RecordCount > 0);

  if (TGlobal.GetInstance.EmpTipoEmpresa = 'B') then
  begin
    cxGridDBTableView1PEVI_PRODUTO.Visible := False;
    cxgrdbtblvwItensDEVI_PRODUTO.Visible := False;
    cxgrdbclmnPRD_COD_BARRAS.Visible := True;
    cxgrdbclmnItensPRD_COD_BARRAS.Visible := True;
  end
  else
  begin
    cxGridDBTableView1PEVI_PRODUTO.Visible := True;
    cxgrdbtblvwItensDEVI_PRODUTO.Visible := True;
    cxgrdbclmnPRD_COD_BARRAS.Visible := False;
    cxgrdbclmnItensPRD_COD_BARRAS.Visible := False;
  end;

  if (pSituacao = 'SHOW') then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;

    if (DMDevolucao.fdqryTB_DEVOLUCAODEV_ORIGEM.AsString = 'P') then
    //    if (DMDevolucao.fdqryIMPORTAR_PEDIDO_VENDA.RecordCount > 0) then
    begin
      CarregarDadosPedidoVenda;
      ParametroAbertura.pString01 := 'P';
      tsPedido.TabVisible := True;
      tsOrcamento.TabVisible := False;
      tsCliente.TabVisible := False;
      pgcDadosPedidoOrcamento.ActivePage := tsPedido;

      pgcItensVenda.Pages[1].TabVisible := False;
      pgcItensVenda.Pages[0].TabVisible := True;
      pgcItensVenda.ActivePage := tsItensPedido;

      if (Acao = 'I') or (Acao = 'A') then
        dbedtDEV_PEDIDO.SetFocus;
    end
    else
    //if (DMDevolucao.fdqryIMPORTAR_ORCAMENTO.RecordCount > 0) then
    begin
      CarregarDadosOrcamento;
      ParametroAbertura.pString01 := 'O';
      tsPedido.TabVisible := False;
      tsOrcamento.TabVisible := True;
      tsCliente.TabVisible := False;
      pgcDadosPedidoOrcamento.ActivePage := tsOrcamento;

      pgcItensVenda.Pages[0].TabVisible := False;
      pgcItensVenda.Pages[1].TabVisible := True;
      pgcItensVenda.ActivePage := tsItensOrcamento;
    end;

    CarregarDadosCliente;
    CarregarDadosMotivo;

    if (Acao = 'I') then
    begin
      ParametroAbertura.pString01 := 'P';
      pgcDadosPedidoOrcamento.Pages[1].TabVisible := False;
      pgcDadosPedidoOrcamento.Pages[0].TabVisible := True;
      pgcDadosPedidoOrcamento.ActivePage := tsPedido;

      pgcItensVenda.Pages[1].TabVisible := False;
      pgcItensVenda.Pages[0].TabVisible := True;
      pgcItensVenda.ActivePage := tsItensPedido;

      if (Acao = 'I') or (Acao = 'A') then
        dbcbbOrigem.SetFocus;
    end;

    if (DMDevolucao.fdqryTB_DEVOLUCAODEV_AVULSA.AsString = 'S') then
    begin
      tsPedido.TabVisible := False;
      tsOrcamento.TabVisible := False;
      tsCliente.TabVisible := True;

      pgcItensVenda.Visible := False;
      pnlControle.Visible := False;
      pgcDadosPedidoOrcamento.Enabled := False;
    end;
  end;
end;

procedure TfrmManDevolucao.btnIncluirAvulstoClick(Sender: TObject);
begin
  inherited;
  HabilitarDevolucaoAvulsa;
end;

procedure TfrmManDevolucao.btnAlterarItemClick(Sender: TObject);
begin
  inherited;
  vAcaoItem := 'A';
  AbrirFormularioManutencaoItem;
end;

procedure TfrmManDevolucao.btnAlterarMotivoClick(Sender: TObject);
var
  vAberturaMotivo: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMDevolucao.fdqryTB_DEVOLUCAODEV_MOTIVO.AsInteger > 0))then
    Exit;
  vAberturaMotivo.pInteger01 := DMDevolucao.fdqryTB_DEVOLUCAODEV_MOTIVO.AsInteger;
  try
    FrmManDevolucaoMotivo := TFrmManDevolucaoMotivo.Create(Self, 'A', vAberturaMotivo);
    FrmManDevolucaoMotivo.ShowModal;
  finally
    FrmManDevolucaoMotivo.Release;
  end;
//  CarregarDadosCliente;
end;

procedure TfrmManDevolucao.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') and (MessageDlg('Deseja cancelar Inclusão da Devolução?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassDevolucao.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMDevolucao.fdqryTB_DEVOLUCAO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManDevolucao.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem, 'GRAVAR')))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'C')and (MessageDlg('Deseja cancelar a Devolução?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    if (((Acao = 'I') or (Acao = 'A')) and (MessageDlg('Tem certeza que deseja gravar a Devolução?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassDevolucao.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMDevolucao.fdqryTB_DEVOLUCAO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManDevolucao.btnExcluirAvulsoClick(Sender: TObject);
begin
  inherited;
  btnExcluir.Click;
end;

procedure TfrmManDevolucao.btnExcluirClick(Sender: TObject);
begin
  inherited;
  vAcaoItem := 'E';
  AbrirFormularioManutencaoItem;
end;

procedure TfrmManDevolucao.btnExcluirItemClick(Sender: TObject);
begin
  inherited;
  if not(DMDevolucao.fdqryLISTA_PEDIDO_VENDA.RecordCount > 0) then
    Exit;
  DMDevolucao.fdqryLISTA_PEDIDO_VENDA.Delete;
  // Se excluir todos recebimentos a Conta de Contrapartida é limpa
  if (DMDevolucao.fdtrnsDevolucao.Active) then
    DMDevolucao.fdtrnsDevolucao.CommitRetaining;
end;

procedure TfrmManDevolucao.btnIncluirClick(Sender: TObject);
begin
  inherited;
  vAcaoItem := 'I';
  AbrirFormularioManutencaoItem;
end;

procedure TfrmManDevolucao.btnIncluirMotivoClick(Sender: TObject);
var
  vAberturaMotivo: TParametro;
begin
  inherited;
  vAberturaMotivo.pInteger01 := 0;
  try
    FrmManDevolucaoMotivo := TFrmManDevolucaoMotivo.Create(Self, 'I', vAberturaMotivo);
    FrmManDevolucaoMotivo.ShowModal;
  finally
    FrmManDevolucaoMotivo.Release;
  end;
end;

procedure TfrmManDevolucao.btnSelecionarClick(Sender: TObject);
var
  pAberturaSel: TParametro;
begin
  inherited;
  // Verifica se Cliente foi informado
  if (not(DMDevolucao.fdqryTB_DEVOLUCAODEV_CLIENTE.AsInteger > 0)) then
  begin
    MessageDlg('Antes de Selecionar os Pedidos informe o Cliente!', mtInformation, [mbYes], 0);
    dbedtDEV_CLIENTE.SetFocus;
    Exit;
  end;

  // Abre Formulário de Seleção de PEDIDOS
  pAberturaSel.pInteger01 := DMDevolucao.fdqryTB_DEVOLUCAODEV_ID.AsInteger;
  pAberturaSel.pInteger02 := DMDevolucao.fdqryTB_DEVOLUCAODEV_CLIENTE.AsInteger;
  FrmManDevolucaoSelecionarPedido := TFrmManDevolucaoSelecionarPedido.Create(Self, '', pAberturaSel);
  try
    FrmManDevolucaoSelecionarPedido.ShowModal;
    // Abrir Query dos ítens
    UClassDevolucao.AbrirQueryListaPedidos(ParametroAbertura);
//    // Ajustar Controles Tela
//    AjustarControlesTela('CONF.CABECALHO');
  finally
    FrmManDevolucaoSelecionarPedido.Release;
    DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.Refresh;
  end;
end;

procedure TfrmManDevolucao.btnVisualizarItemClick(Sender: TObject);
begin
  inherited;
  vAcaoItem := 'V';
  AbrirFormularioManutencaoItem;;
end;

procedure TfrmManDevolucao.CarregarDadosCliente;
Var
  objCliente : TCliente;
begin
  objCliente := TCliente.Create;
  try
    if (not (DMDevolucao.fdqryTB_DEVOLUCAODEV_CLIENTE.AsInteger > 0)) then
      exit;

    //Filtro a query para importar os dados do PEDIDOS CONSIGNADOS.
    if (TGlobal.GetInstance.EmpTipoEmpresa = 'B') then
      UClassDevolucao.AbrirQueryPesquisaPedidoConsignadoItem(DMDevolucao.fdqryTB_DEVOLUCAODEV_CLIENTE.AsInteger);

    //Carregando o objeto cliente;
    objCliente := UClassCliente.RetornarDadosCliente(DMDevolucao.fdqryTB_DEVOLUCAODEV_CLIENTE.AsInteger);
    //Carregando os campos
    if (ParametroAbertura.pString01 = 'O') then
      edtNomeClienteOrc.Text := objCliente.CliRSocialNome
    else
      edtNomeCliente.Text := objCliente.CliRSocialNome;

    edtNomeCliente1.Text := objCliente.CliRSocialNome;
  finally
    objCliente.Free;
  end;
end;

procedure TfrmManDevolucao.CarregarDadosMotivo;
Var
  objMotivo : TDevolucaoMotivo;
begin
  edtDescricaoMotivo.Clear;
  objMotivo := TDevolucaoMotivo.Create;
  try
    if (not (DMDevolucao.fdqryTB_DEVOLUCAODEV_MOTIVO.AsInteger > 0)) then
      exit;
    //Carregando o objeto cliente;
    objMotivo := UClassDevolucaoMotivo.RetornarDadosMotivo(DMDevolucao.fdqryTB_DEVOLUCAODEV_MOTIVO.AsInteger);
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (objMotivo.DevmId = 0) then
      begin
        DMDevolucao.fdqryTB_DEVOLUCAODEV_MOTIVO.Clear;
        edtDescricaoMotivo.Clear;
        dbedtDEV_MOTIVO.SetFocus;
        raise Exception.Create('Motivo informado não Existe');
      end;
      if (objMotivo.DevmPlanoContas > 0) then
        DMDevolucao.fdqryTB_DEVOLUCAODEV_PLANO_CONTAS.AsInteger := objMotivo.DevmPlanoContas;
    end;
    edtDescricaoMotivo.Text := objMotivo.DevmNome;
  finally
    FreeAndNil(objMotivo);
  end;
end;

procedure TfrmManDevolucao.CarregarDadosOrcamento;
begin
  if not(DMDevolucao.fdqryTB_DEVOLUCAODEV_ORCAMENTO.AsInteger > 0) then
    Exit;

  if (Acao = 'I') then
  begin
    //Filtro a query para importar os dados do orçamento.
    UClassDevolucao.AbrirQueryImportarOrcamento(DMDevolucao.fdqryTB_DEVOLUCAODEV_ORCAMENTO.AsInteger);
    if (DMDevolucao.fdqryIMPORTAR_ORCAMENTO.RecordCount > 0) then
    begin
      if (DMDevolucao.fdqryIMPORTAR_ORCAMENTOORC_STATUS.AsString = 'F') or (DMDevolucao.fdqryIMPORTAR_ORCAMENTOORC_STATUS.AsString = 'I') then
      begin
        //Preencho os campos que preciso
        dbedtORC_DT_EMISSAO.Date := DMDevolucao.fdqryIMPORTAR_ORCAMENTOORC_DT_EMISSAO.AsDateTime;
        DMDevolucao.fdqryTB_DEVOLUCAODEV_CLIENTE.AsInteger := DMDevolucao.fdqryIMPORTAR_ORCAMENTOORC_CLIENTE.AsInteger;
        DMDevolucao.fdqryTB_DEVOLUCAODEV_VENDEDOR.AsInteger := DMDevolucao.fdqryIMPORTAR_ORCAMENTOORC_VENDEDOR.AsInteger;
      end
      else
      begin
        MessageDlg('Orcamento não foi finalizado.', mtWarning, [mbOK], 0);
        dbedtDEV_ORCAMENTO.SetFocus;
        DMDevolucao.fdqryTB_DEVOLUCAODEV_ORCAMENTO.Clear;
      end;
    end
    else
    begin
      MessageDlg('Orçamento não encontrado.', mtError, [mbOK], 0);
      dbedtDEV_ORCAMENTO.SetFocus;
      DMDevolucao.fdqryTB_DEVOLUCAODEV_ORCAMENTO.Clear;
    end;
    // Gravar cabeçalho e volta-lo para edição
    if (DMDevolucao.fdqryTB_DEVOLUCAO.State in [dsInsert, dsEdit]) then
    begin
      DMDevolucao.fdqryTB_DEVOLUCAO.Post;
      DMDevolucao.fdqryTB_DEVOLUCAO.Edit;
    end;
    UClassDevolucao.AbrirQueryPesquisaOrcamentoItem(DMDevolucao.fdqryTB_DEVOLUCAODEV_ORCAMENTO.AsInteger);
    //Carregar dados do cliente
    CarregarDadosCliente;
  end;
  edtTotalPedido.Value := DMDevolucao.fdqryIMPORTAR_ORCAMENTOORC_VALOR_TOTAL.AsCurrency;
  btnIncluirAvulsto.Visible := ((DMDevolucao.fdqryTB_DEVOLUCAODEV_PEDIDO.AsInteger = 0) and
                                (DMDevolucao.fdqryTB_DEVOLUCAODEV_ORCAMENTO.AsInteger = 0));
  btnExcluirAvulso.Visible := ((DMDevolucao.fdqryTB_DEVOLUCAODEV_PEDIDO.AsInteger = 0) and
                                (DMDevolucao.fdqryTB_DEVOLUCAODEV_ORCAMENTO.AsInteger = 0));
end;

procedure TfrmManDevolucao.CarregarDadosPedidoVenda;

begin

  if not(DMDevolucao.fdqryTB_DEVOLUCAODEV_PEDIDO.AsInteger > 0) then
    Exit;

  if (Acao = 'I') then
  begin
    //Filtro a query para importar os dados do pedido de venda
    UClassDevolucao.AbrirQueryImportarPedidoVenda(DMDevolucao.fdqryTB_DEVOLUCAODEV_PEDIDO.AsInteger);
    if (DMDevolucao.fdqryIMPORTAR_PEDIDO_VENDA.RecordCount > 0) then
    begin
      if (DMDevolucao.fdqryIMPORTAR_PEDIDO_VENDAPEV_STATUS.AsString = 'F') then
      begin
        //Preencho os campos que preciso
        dbedtPDV_DT_EMISSAO.Date := DMDevolucao.fdqryIMPORTAR_PEDIDO_VENDAPEV_DT_EMISSAO.AsDateTime;
        DMDevolucao.fdqryTB_DEVOLUCAODEV_CLIENTE.AsInteger := DMDevolucao.fdqryIMPORTAR_PEDIDO_VENDAPEV_CLIENTE.AsInteger;
        DMDevolucao.fdqryTB_DEVOLUCAODEV_VENDEDOR.AsInteger := DMDevolucao.fdqryIMPORTAR_PEDIDO_VENDAPEV_VENDEDOR.AsInteger;
        // Se nat op do Pedido Movimenta estoque e não gera financeiro, então a conta custo deve ser a da Nat de operação
        if (DMDevolucao.fdqryIMPORTAR_PEDIDO_VENDANOP_MOVIMENTA_ESTOQUE.AsString = 'S') and (DMDevolucao.fdqryIMPORTAR_PEDIDO_VENDANOP_GERA_FINANCEIRO.AsString <> 'S') then
          DMDevolucao.fdqryTB_DEVOLUCAODEV_CONTA_CUSTO.AsInteger := DMDevolucao.fdqryIMPORTAR_PEDIDO_VENDANOP_CONTA_DEBITO_APRAZO.AsInteger
        else
          DMDevolucao.fdqryTB_DEVOLUCAODEV_CONTA_CUSTO.AsInteger := TGlobal.GetInstance.EmpcContaCustoDep;
      end
      else
      begin
        MessageDlg('Pedido não foi faturado.', mtWarning, [mbOK], 0);
        dbedtDEV_PEDIDO.SetFocus;
        DMDevolucao.fdqryTB_DEVOLUCAODEV_PEDIDO.Clear;
      end;
    end
    else
    begin
      MessageDlg('Pedido não encontrado.', mtError, [mbOK], 0);
      dbedtDEV_PEDIDO.SetFocus;
      DMDevolucao.fdqryTB_DEVOLUCAODEV_PEDIDO.Clear;
    end;
    // Gravar cabeçalho e volta-lo para edição
    if (DMDevolucao.fdqryTB_DEVOLUCAO.State in [dsInsert, dsEdit]) then
    begin
      DMDevolucao.fdqryTB_DEVOLUCAO.Post;
      DMDevolucao.fdqryTB_DEVOLUCAO.Edit;
    end;
    UClassDevolucao.AbrirQueryPesquisaPedidoVendaItem(DMDevolucao.fdqryTB_DEVOLUCAODEV_PEDIDO.AsInteger);
    //Carregar dados do cliente
    CarregarDadosCliente;
  end;
  edtTotalPedido.Value := DMDevolucao.fdqryIMPORTAR_PEDIDO_VENDAPEV_VALOR_TOTAL.AsCurrency;
  btnIncluirAvulsto.Visible := ((DMDevolucao.fdqryTB_DEVOLUCAODEV_PEDIDO.AsInteger = 0) and
                                (DMDevolucao.fdqryTB_DEVOLUCAODEV_ORCAMENTO.AsInteger = 0));
  btnExcluirAvulso.Visible := ((DMDevolucao.fdqryTB_DEVOLUCAODEV_PEDIDO.AsInteger = 0) and
                                (DMDevolucao.fdqryTB_DEVOLUCAODEV_ORCAMENTO.AsInteger = 0));
end;

procedure TfrmManDevolucao.dbedtDEV_CLIENTEButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassCliente.RetornaQueryPesquisa, 800, 600);
  FrmPesquisar.Caption := Self.Caption + 'Clientes';
  try
    if frmPesquisar.ShowModal = mrOk then
    begin
      DMDevolucao.fdqryTB_DEVOLUCAODEV_CLIENTE.AsInteger := DMCliente.fdqryPESQUISA_CLIENTECLI_ID.AsInteger;
      CarregarDadosCliente;
    end;
  finally
    FrmPesquisar.Release;
    UClassCliente.FecharQueryPesquisa;
  end;

end;

procedure TfrmManDevolucao.dbedtDEV_CLIENTEExit(Sender: TObject);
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

procedure TfrmManDevolucao.dbedtDEV_CLIENTEKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((dbedtDEV_CLIENTE.Text = EmptyStr) and (key = VK_RETURN)) then
    dbedtDEV_CLIENTEButtonClick(Sender);
end;

procedure TfrmManDevolucao.dbedtDEV_MOTIVOButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassDevolucaoMotivo.RetornaQueryPesquisa, 600, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + ' Motivos de Devolução ';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMDevolucao.fdqryTB_DEVOLUCAODEV_MOTIVO.AsInteger := DMDevolucaoMotivo.fdqryPESQUISA_MOTIVODEVM_ID.AsInteger;
        CarregarDadosMotivo;
      end
      else
        dbedtDEV_MOTIVO.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassDevolucaoMotivo.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManDevolucao.dbedtDEV_MOTIVOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosMotivo;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TfrmManDevolucao.dbedtDEV_MOTIVOKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((dbedtDEV_MOTIVO.Text = EmptyStr) and (key = VK_RETURN)) then
    dbedtDEV_MOTIVOButtonClick(Sender);
end;

procedure TfrmManDevolucao.dbedtDEV_ORCAMENTOButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassDevolucao.RetornarQueryPesquisaOrcamento, 1200, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + ' Orçamentos ';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMDevolucao.fdqryTB_DEVOLUCAODEV_ORCAMENTO.AsInteger := DMDevolucao.fdqryPESQUISA_ORCAMENTOORC_ID.AsInteger;
        CarregarDadosOrcamento;
      end
      else
        dbedtDEV_ORCAMENTO.SetFocus;
    finally
      FrmPesquisar.Release;
      FecharQueryPesquisaOrcamento;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManDevolucao.dbedtDEV_ORCAMENTOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosOrcamento;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TfrmManDevolucao.dbedtDEV_ORCAMENTOKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((dbedtDEV_ORCAMENTO.Text = EmptyStr) and (key = VK_RETURN)) then
    dbedtDEV_ORCAMENTOButtonClick(Sender);
end;

procedure TfrmManDevolucao.dbedtDEV_PEDIDOButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassDevolucao.RetornarQueryPesquisaPedidoVenda, 1200, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + ' Pedidos de Venda ';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMDevolucao.fdqryTB_DEVOLUCAODEV_PEDIDO.AsInteger := DMDevolucao.fdqryPESQUISA_PEDIDO_VENDAPEV_ID.AsInteger;
        CarregarDadosPedidoVenda;
      end
      else
        dbedtDEV_PEDIDO.SetFocus;
    finally
      FrmPesquisar.Release;
      FecharQueryPesquisaPedidoVenda;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManDevolucao.dbedtDEV_PEDIDOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosPedidoVenda;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TfrmManDevolucao.dbedtDEV_PEDIDOKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((dbedtDEV_PEDIDO.Text = EmptyStr) and (key = VK_RETURN)) then
    dbedtDEV_PEDIDOButtonClick(Sender);
end;

procedure TfrmManDevolucao.dbedtDEV_SALDO_FLEXPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  if (DMDevolucao.fdqryTB_DEVOLUCAODEV_SALDO_FLEX.AsCurrency > 0) then
    dbedtDEV_SALDO_FLEX.Style.Font.Color := clGreen
  else
  if (DMDevolucao.fdqryTB_DEVOLUCAODEV_SALDO_FLEX.AsCurrency < 0) then
    dbedtDEV_SALDO_FLEX.Style.Font.Color := clRed
  else
    dbedtDEV_SALDO_FLEX.Style.Font.Color := clBlue;
end;

procedure TfrmManDevolucao.dbcbbOrigemChange(Sender: TObject);
begin
  inherited;
  if (dbcbbOrigem.ItemIndex = 0) then
  begin
    ParametroAbertura.pString01 := 'O';
    Label1.Caption := 'Total do Orçamento';
    tsPedido.TabVisible := False;
    tsOrcamento.TabVisible := True;
    tsCliente.TabVisible := False;

    pgcDadosPedidoOrcamento.ActivePage := tsOrcamento;

    pgcItensVenda.Pages[0].TabVisible := False;
    pgcItensVenda.Pages[1].TabVisible := True;
    pgcItensVenda.ActivePage := tsItensOrcamento;
    //dbedtDEV_ORCAMENTO.SetFocus;
  end
  else
  if (dbcbbOrigem.ItemIndex = 1) then
  begin
    ParametroAbertura.pString01 := 'P';
    Label1.Caption := 'Total do Pedido';
    tsPedido.TabVisible := True;
    tsOrcamento.TabVisible := False;
    tsCliente.TabVisible := False;

    pgcDadosPedidoOrcamento.ActivePage := tsPedido;

    pgcItensVenda.Pages[1].TabVisible := False;
    pgcItensVenda.Pages[0].TabVisible := True;
    pgcItensVenda.ActivePage := tsItensPedido;
    //dbedtDEV_PEDIDO.SetFocus;
  end
  else
  if (dbcbbOrigem.ItemIndex = 2) then
  begin
    ParametroAbertura.pString01 := 'C';
    Label1.Caption := 'Total do Pedido';
    tsPedido.TabVisible := False;
    tsOrcamento.TabVisible := False;
    tsCliente.TabVisible := True;

    pgcDadosPedidoOrcamento.ActivePage := tsCliente;

    pgcItensVenda.Pages[1].TabVisible := False;
    pgcItensVenda.Pages[0].TabVisible := True;
    pgcItensVenda.ActivePage := tsItensPedido;
    //dbedtDEV_PEDIDO.SetFocus;
  end;
end;

procedure TfrmManDevolucao.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (pgcManutencao.ActivePage = tsDadosPrincipais) then
  begin
    if (Key = VK_F2) and (btnIncluir.Enabled) then
      btnIncluir.Click
    else
    if (Key = VK_F10) and (btnExcluir.Enabled) then
      btnExcluir.Click
    else
    if ((Key = VK_F9) and (DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.RecordCount = 0)) then
      btnIncluirAvulsto.Click
  end;
end;

procedure TfrmManDevolucao.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassDevolucao.IniciarCadastro(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := DMDevolucao.fdqryTB_DEVOLUCAODEV_ID.AsInteger;
    AjustarControlesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMDevolucao.fdqryTB_DEVOLUCAO), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TfrmManDevolucao.HabilitarDevolucaoAvulsa;
begin
  if ((DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.RecordCount = 0) and
     ((DMDevolucao.fdqryTB_DEVOLUCAODEV_ORCAMENTO.AsInteger = 0) and
     (DMDevolucao.fdqryTB_DEVOLUCAODEV_ORCAMENTO.AsInteger = 0)))
  then
  begin
    DMDevolucao.fdqryTB_DEVOLUCAODEV_AVULSA.AsString := 'S';

    tsPedido.TabVisible := False;
    tsOrcamento.TabVisible := False;
    tsCliente.TabVisible := True;
    pgcItensVenda.ActivePage := tsCliente;

    pgcItensVenda.Visible := False;
    pnlControle.Visible := False;

    if not(DMDevolucao.fdqryTB_DEVOLUCAODEV_CLIENTE.AsInteger > 0) then
      dbedtDEV_CLIENTEButtonClick(Self);

    vAcaoItem := 'I';
    AbrirFormularioManutencaoItem;
  end;
end;

function TfrmManDevolucao.ValidarCampos(var mensagem: string; pSituacao: string): Boolean;
begin
  Result := False;
  if (pSituacao = 'GRAVAR') then
  begin
    if not(DMDevolucao.fdqryTB_DEVOLUCAODEV_AVULSA.AsString = 'S') then
    begin
      if (ParametroAbertura.pString01 = 'P') then
      begin
        if (DMDevolucao.fdqryIMPORTAR_PEDIDO_VENDA.RecordCount <= 0) then
        begin
          mensagem := 'Não é possível gravar sem informa Pedido de Venda - VERIFIQUE';
          dbedtDEV_PEDIDO.SetFocus;
          Exit;
        end;
      end
      else
      if (ParametroAbertura.pString01 = 'O') then
      begin
        if (DMDevolucao.fdqryIMPORTAR_ORCAMENTO.RecordCount <= 0) then
        begin
          mensagem := 'Não é possível gravar sem informa Orçamento - VERIFIQUE';
          dbedtDEV_ORCAMENTO.SetFocus;
          Exit;
        end;
      end
      else
      if (ParametroAbertura.pString01 = 'C') then
      begin
        if (DMDevolucao.fdqryLISTA_PEDIDO_VENDA.RecordCount <= 0) then
        begin
          mensagem := 'Não é possível gravar sem informa Pedido de Venda - VERIFIQUE';
          Exit;
        end;
      end;
    end
    else
    begin
      if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CLIENTE', dbedtDEV_CLIENTE.Text)) then
      begin
        pgcManutencao.ActivePage := tsDadosPrincipais;
        dbedtDEV_CLIENTE.SetFocus;
        Result := False;
        Exit;
      end;
    end;
  end
  else
  if (pSituacao = 'PEDIDO') then
  begin
    if (DMDevolucao.fdqryIMPORTAR_PEDIDO_VENDA.RecordCount <= 0) then
    begin
      mensagem := 'Não foi encontrada Pedido de Venda com esse código - VERIFIQUE';
      DMDevolucao.fdqryTB_DEVOLUCAODEV_PEDIDO.Clear;
      dbedtDEV_PEDIDO.SetFocus;
      Exit;
    end;
  end
  else
  if (pSituacao = 'ORCAMENTO') then
  begin
    if (DMDevolucao.fdqryIMPORTAR_ORCAMENTO.RecordCount <= 0) then
    begin
      mensagem := 'Não foi encontrado Orçamento com esse código - VERIFIQUE';
      DMDevolucao.fdqryTB_DEVOLUCAODEV_ORCAMENTO.Clear;
      dbedtDEV_ORCAMENTO.SetFocus;
      Exit;
    end;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'MOTIVO', dbedtDEV_MOTIVO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtDEV_MOTIVO.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
