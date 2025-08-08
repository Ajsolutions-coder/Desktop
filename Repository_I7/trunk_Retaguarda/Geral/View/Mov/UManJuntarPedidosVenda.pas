unit UManJuntarPedidosVenda;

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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, Vcl.Mask,
  JvExMask, JvToolEdit, JvDBControls, cxTextEdit, dxSkinscxPCPainter,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData,
  cxImageComboBox, JvBaseEdits, dxLayoutContainer, dxLayoutControl,
  JvExExtCtrls, JvExtComponent, JvRollOut, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridCustomView, cxGrid, cxGroupBox,
  JvExStdCtrls, JvCombobox, JvDBCombobox, System.ImageList, Vcl.ImgList,
  UDMPedidoVenda, cxCheckBox, UClassCliente, UClassGlobal, UntPesquisar,
  UDMCliente, UClassPedidoVenda, UManPedidoVenda, UClassClassificacao,
  UClassVendedor, UClassFormaPagto, UDMClassificacao, UDMVendedor, UDMFormaPagto,
  UManClassificacao, UClassPlanoContas, UClassEndereco, UDMEndereco,
  UDMPlanoContas, UManVendedor, UManFormaPagto, UManEndereco, cxMemo, cxDBEdit;

type
  TFrmJuntarPedidosVenda = class(TFrmManPadrao)
    pnlCliente: TPanel;
    cxGroupBox1: TcxGroupBox;
    lbl17: TLabel;
    lbl25: TLabel;
    lbl29: TLabel;
    lbl30: TLabel;
    lbl1: TLabel;
    edtNomeFantasiaApelido: TcxTextEdit;
    edtCidade: TcxTextEdit;
    edtUF: TcxTextEdit;
    dbedtPC_CLIENTE: TJvDBComboEdit;
    edtRazaoSocial: TcxTextEdit;
    cxgrdCadastro: TcxGrid;
    cxgrdCadastroDBTableView1: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView1PEV_STATUS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_ID: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_DT_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_DT_ENTREGA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_DT_CANCELAMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1NOP_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_CLASSIFICACAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLA_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_VALOR_IPI: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_VALOR_ST: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_TOTAL_NOTA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_TOTAL_GERAL: TcxGridDBColumn;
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
    cxgrdCadastroLevel1: TcxGridLevel;
    rolCapaPedido: TJvRollOut;
    grpParcelas: TGroupBox;
    cxgrdParcelas: TcxGrid;
    cxgrdParcelasDBTableView1: TcxGridDBTableView;
    cxgrdParcelasDBTableView1PEVP_SEQUENCIA: TcxGridDBColumn;
    cxgrdParcelasDBTableView1PEVP_DIAS: TcxGridDBColumn;
    cxgrdParcelasLevel1: TcxGridLevel;
    ilTreeView: TImageList;
    pgcDadosPedido: TPageControl;
    tsDadosCompl: TTabSheet;
    tsLocalEntrega: TTabSheet;
    pnlLocalEntrega: TPanel;
    Label33: TLabel;
    Label34: TLabel;
    Label35: TLabel;
    Label36: TLabel;
    Label37: TLabel;
    Label38: TLabel;
    Label40: TLabel;
    Label52: TLabel;
    btnIncluirEnderecoEntrega: TSpeedButton;
    btnalterarEndereco: TSpeedButton;
    Label25: TLabel;
    dbedtPC_END_ENTREGA: TJvDBComboEdit;
    edtEntEndereco: TcxTextEdit;
    edtEntNumero: TcxTextEdit;
    edtEntCompl: TcxTextEdit;
    edtEntBairro: TcxTextEdit;
    edtEntCidade: TcxTextEdit;
    edtEntUF: TcxTextEdit;
    edtEntCodMunicipio: TcxTextEdit;
    edtEntCEP: TcxTextEdit;
    edtEntCNPJ: TcxTextEdit;
    Panel1: TPanel;
    lbl6: TLabel;
    btnAlterarVendedor: TSpeedButton;
    btnIncluirVendedor: TSpeedButton;
    lbl21: TLabel;
    btnIncluirClassificacao: TSpeedButton;
    btnAlterarClassificacao: TSpeedButton;
    Label14: TLabel;
    Label24: TLabel;
    btnAlterarSupervisor: TSpeedButton;
    btnIncluirSupervisor: TSpeedButton;
    Label26: TLabel;
    dbedtPC_VENDEDOR: TJvDBComboEdit;
    edtVendedor: TcxTextEdit;
    dbedtPC_CLASSIFICACAO: TJvDBComboEdit;
    edtDescClassificacao: TcxTextEdit;
    dbedtPC_SUPERVISOR: TJvDBComboEdit;
    edtNomeSupervisor: TcxTextEdit;
    cxgrdCadastroDBTableView1PEV_SELECIONADO: TcxGridDBColumn;
    grpCondPagto: TGroupBox;
    pnlCondicaoPagto: TPanel;
    lbl8: TLabel;
    btnIncluirFormaPagto: TSpeedButton;
    btnAlterarFormaPagto: TSpeedButton;
    pnlGerarParcela: TPanel;
    Label11: TLabel;
    Label12: TLabel;
    Label16: TLabel;
    btnGerarParcelas: TBitBtn;
    edtIntervaloDias: TJvCalcEdit;
    dbedtPC_NR_PARCELAS: TJvDBCalcEdit;
    dbedtPC_DESP_ACESSORIA: TJvDBCalcEdit;
    grpPlanoContas: TGroupBox;
    Label19: TLabel;
    Label20: TLabel;
    Label21: TLabel;
    edtDescPlanoContas: TcxTextEdit;
    dbedtPC_PLANO_CONTAS: TJvDBComboEdit;
    edtCodPlanoContas: TcxTextEdit;
    dbedtPC_FORMA_PGTO: TJvDBComboEdit;
    edtDescricaoFormaPagto: TcxTextEdit;
    Label13: TLabel;
    tsObservacao: TTabSheet;
    tsObsNota: TTabSheet;
    pnlObservacoes: TPanel;
    dbmmoPC_OBSERVACAO: TcxDBMemo;
    pnlObsNotaFiscal: TPanel;
    dbmmoPC_OBS_NOTA: TcxDBMemo;
    procedure dbedtPC_CLIENTEExit(Sender: TObject);
    procedure dbedtPC_CLIENTEButtonClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cxgrdCadastroDBTableView1PEV_SELECIONADOPropertiesEditValueChanged(
      Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnFecharClick(Sender: TObject);
    procedure dbedtPC_CLIENTEKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbedtPC_CLASSIFICACAOExit(Sender: TObject);
    procedure dbedtPC_VENDEDORExit(Sender: TObject);
    procedure dbedtPC_SUPERVISORExit(Sender: TObject);
    procedure dbedtPC_FORMA_PGTOExit(Sender: TObject);
    procedure dbedtPC_CLASSIFICACAOButtonClick(Sender: TObject);
    procedure dbedtPC_VENDEDORButtonClick(Sender: TObject);
    procedure dbedtPC_SUPERVISORButtonClick(Sender: TObject);
    procedure dbedtPC_FORMA_PGTOButtonClick(Sender: TObject);
    procedure btnIncluirClassificacaoClick(Sender: TObject);
    procedure btnAlterarClassificacaoClick(Sender: TObject);
    procedure dbedtPC_END_ENTREGAExit(Sender: TObject);
    procedure dbedtPC_END_ENTREGAButtonClick(Sender: TObject);
    procedure dbedtPC_PLANO_CONTASExit(Sender: TObject);
    procedure dbedtPC_PLANO_CONTASButtonClick(Sender: TObject);
    procedure btnIncluirVendedorClick(Sender: TObject);
    procedure btnAlterarVendedorClick(Sender: TObject);
    procedure btnIncluirSupervisorClick(Sender: TObject);
    procedure btnAlterarSupervisorClick(Sender: TObject);
    procedure btnIncluirFormaPagtoClick(Sender: TObject);
    procedure btnAlterarFormaPagtoClick(Sender: TObject);
    procedure btnGerarParcelasClick(Sender: TObject);
    procedure btnIncluirEnderecoEntregaClick(Sender: TObject);
    procedure btnalterarEnderecoClick(Sender: TObject);
    procedure dbedtPC_CLIENTEEnter(Sender: TObject);
  private
    { Private declarations }
    procedure LimparDados();
    procedure CarregarDadosCliente;
    procedure CarregarDadosClassificacao;
    procedure CarregarDadosVendedor;
    procedure CarregarDadosSupervisor;
    procedure CarregarDadosFormaPagto;
    procedure CarregarDadosPlanoContas;
    procedure CarregarDadosEndEntrega;
    function ValidarCamposJuntarPedidos(var vMensagem: string; pSituacao: string): Boolean;

    var
      vCarga: Integer;
      vControleCliente: Integer;
  public
    { Public declarations }
  end;

var
  FrmJuntarPedidosVenda: TFrmJuntarPedidosVenda;

implementation

{$R *.dfm}

{ TFrmJuntarPedidosVenda }

procedure TFrmJuntarPedidosVenda.btnAlterarClassificacaoClick(Sender: TObject);
var
  vAberturaClassificacao: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_CLASSIFICACAO.AsInteger > 0))then
    Exit;
  vAberturaClassificacao.pInteger01 := DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_CLASSIFICACAO.AsInteger;
  try
    FrmManClassificacao := TFrmManClassificacao.Create(Self, 'A', vAberturaClassificacao);
    FrmManClassificacao.ShowModal;
  finally
    FrmManClassificacao.Release;
  end;
  CarregarDadosClassificacao;
end;

procedure TFrmJuntarPedidosVenda.btnalterarEnderecoClick(Sender: TObject);
var
  vAberturaEnd: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ENDERECO_ENTREGA.AsInteger > 0))then
    Exit;
  vAberturaEnd.pInteger01 := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ENDERECO_ENTREGA.AsInteger;
  try
    FrmManEndereco := TFrmManEndereco.Create(Self, 'A', vAberturaEnd);
    if (FrmManEndereco.ShowModal = mrOk) then
      CarregarDadosEndEntrega;
  finally
    FrmManEndereco.Release;
    dbedtPC_END_ENTREGA.SetFocus;
  end;
end;

procedure TFrmJuntarPedidosVenda.btnAlterarFormaPagtoClick(Sender: TObject);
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
    dbedtPC_FORMA_PGTO.SetFocus;
  end;
end;

procedure TFrmJuntarPedidosVenda.btnAlterarSupervisorClick(Sender: TObject);
var
  vAberturaVendedor: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_SUPERVISOR.AsInteger > 0))then
    Exit;
  vAberturaVendedor.pInteger01 := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_SUPERVISOR.AsInteger;
  try
    FrmManVendedor := TFrmManVendedor.Create(Self, 'A', vAberturaVendedor);
    FrmManVendedor.ShowModal;
  finally
    FrmManVendedor.Release;
    dbedtPC_SUPERVISOR.SetFocus;
  end;
end;

procedure TFrmJuntarPedidosVenda.btnAlterarVendedorClick(Sender: TObject);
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
    dbedtPC_VENDEDOR.SetFocus;
  end;
end;

procedure TFrmJuntarPedidosVenda.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TFrmJuntarPedidosVenda.btnConfirmarClick(Sender: TObject);
var
  vAbertura: TParametro;
begin
  inherited;
  try
    if not(ValidarCamposJuntarPedidos(mensagem, 'JUNTAR')) then
      raise Exception.Create(mensagem);

    if (MessageDlg('Tem certeza que deseja juntar os pedidos?', mtConfirmation, mbYesNo, 0) <> mrYes) then
      exit;

    vAbertura.pInteger01 := UClassPedidoVenda.JuntarPedidos(Acao);
    if (vAbertura.pInteger01 > 0) then
    begin
      if (MessageDlg('Pedido: ' + IntToStr(vAbertura.pInteger01) + ' gerado com Sucesso!' + sLineBreak + 'Deseja alterá-lo?'  , mtConfirmation, mbYesNo, 0) = mrYes) then
      begin
        try
          FrmManPedidoVenda := TFrmManPedidoVenda.Create(Self, 'A', vAbertura);
          FrmManPedidoVenda.ShowModal;
        finally
          FrmManPedidoVenda.Release;
        end;
      end;
    end;

  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmJuntarPedidosVenda.btnFecharClick(Sender: TObject);
begin
  podeFechar := True;
  Self.Close;
end;

procedure TFrmJuntarPedidosVenda.btnGerarParcelasClick(Sender: TObject);
begin
  inherited;
  try
    UClassPedidoVenda.GerarParcelasJuntarPedidos(DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_NR_PARCELAS.AsInteger,
                                   edtIntervaloDias.AsInteger);
    DMPedidoVenda.fdmtbPEDIDO_JUNTAR_PARCELAS.Refresh;
    cxgrdParcelas.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmJuntarPedidosVenda.btnIncluirClassificacaoClick(Sender: TObject);
var
  vAberturaClassificacao: TParametro;
begin
  inherited;
  vAberturaClassificacao.pInteger01 := 0;
  try
    FrmManClassificacao := TFrmManClassificacao.Create(Self, 'I', vAberturaClassificacao);
    FrmManClassificacao.ShowModal;
  finally
    FrmManClassificacao.Release;
    dbedtPC_CLASSIFICACAO.SetFocus;
  end;
end;

procedure TFrmJuntarPedidosVenda.btnIncluirEnderecoEntregaClick(
  Sender: TObject);
var
  vAberturaEnd: TParametro;
begin
  inherited;
  vAberturaEnd.pInteger01 := 0;
  try
    FrmManEndereco := TFrmManEndereco.Create(Self, 'I', vAberturaEnd);
    if (FrmManEndereco.ShowModal = mrOk) then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ENDERECO_ENTREGA.AsInteger := FrmManEndereco.vIDEndereco;
      CarregarDadosEndEntrega;
    end;
  finally
    FrmManEndereco.Release;
  end;
end;

procedure TFrmJuntarPedidosVenda.btnIncluirFormaPagtoClick(Sender: TObject);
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
    dbedtPC_FORMA_PGTO.SetFocus;
  end;
end;

procedure TFrmJuntarPedidosVenda.btnIncluirSupervisorClick(Sender: TObject);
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
    dbedtPC_SUPERVISOR.SetFocus;
  end;
end;

procedure TFrmJuntarPedidosVenda.btnIncluirVendedorClick(Sender: TObject);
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
    dbedtPC_VENDEDOR.SetFocus;
  end;
end;

procedure TFrmJuntarPedidosVenda.CarregarDadosClassificacao;
var
  vClassificacao: TClassificacao;
begin
  edtDescClassificacao.StyleDisabled.TextColor := clBlack;
  edtDescClassificacao.Clear;
  if (DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_CLASSIFICACAO.AsString = EmptyStr) then
  begin
    edtDescClassificacao.StyleDisabled.TextColor := clRed;
    edtDescClassificacao.text := 'PEDIDOS COM VALORES DIFERENTE';
    Exit;
  end
  else
  if (DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_CLASSIFICACAO.AsInteger = 0) then
  begin
    edtDescClassificacao.text := 'PEDIDOS SEM CLASSIFICAÇÃO';
    Exit;
  end;

  vClassificacao := UClassClassificacao.RetornaDadosClassificacao(DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_CLASSIFICACAO.AsInteger);
  try
    if not(vClassificacao.ClaId > 0) then
    begin
      MessageDlg('Classificação não encontrada, verifique!', mtWarning, [mbOk], 0);
      DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_CLASSIFICACAO.Clear;
      dbedtPC_CLASSIFICACAO.SetFocus;
      Exit;
    end;
    edtDescClassificacao.Text := vClassificacao.ClaDescricao;
  finally
    FreeAndNil(vClassificacao);
  end;
end;

procedure TFrmJuntarPedidosVenda.CarregarDadosCliente;
var
  vCliente: TCliente;
begin
  edtRazaoSocial.Clear;
  edtNomeFantasiaApelido.Clear;
  edtCidade.Clear;
  edtUF.Clear;
  if not(DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_CLIENTE.AsInteger > 0) then
    Exit;
  vCliente := UClassCliente.RetornarDadosCliente(DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_CLIENTE.AsInteger);
  try
    if (vCliente.CliId = 0) then
    begin
      dbedtPC_CLIENTE.Clear;
      dbedtPC_CLIENTE.SetFocus;
      raise Exception.Create('Cliente informado não existe.');
    end;
    edtRazaoSocial.Text := vCliente.CliRSocialNome;
    edtNomeFantasiaApelido.Text := vCliente.CliFantasiaApelido;
    edtCidade.Text := vCliente.CliCidade.CidNome;
    edtUF.Text := vCliente.CliCidade.CidUF;
    UClassPedidoVenda.AbrirQueryJuntarPedidos(DmPedidoVenda.fdmtbPEDIDO_JUNTARPC_CLIENTE.AsInteger, vCarga);
  finally
    FreeAndNil(vCliente);
  end;
end;

procedure TFrmJuntarPedidosVenda.CarregarDadosEndEntrega;
var
  vEndereco: TEndereco;
begin
  edtEntEndereco.Clear;
  edtEntNumero.Clear;
  edtEntCompl.Clear;
  edtEntBairro.Clear;
  edtEntCidade.Clear;
  edtEntUF.Clear;
  edtEntCodMunicipio.Clear;
  edtEntCEP.Clear;
  edtEntCNPJ.Clear;

  edtEntEndereco.StyleDisabled.TextColor := clBlack;
  edtEntEndereco.Clear;
  if (DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_END_ENTREGA.AsString = EmptyStr) then
  begin
    edtEntEndereco.StyleDisabled.TextColor := clRed;
    edtEntEndereco.text := 'PEDIDOS COM VALORES DIFERENTE';
    Exit;
  end
  else
  if (DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_END_ENTREGA.AsInteger = 0) then
  begin
    edtEntEndereco.text := 'PEDIDOS SEM ENDEREÇO DE ENTREGA';
    Exit;
  end;

  vEndereco := UClassEndereco.RetornarDadosEndereco(DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_END_ENTREGA.AsInteger);
  try
    if (vEndereco.EndId = 0) then
    begin
      pgcManutencao.ActivePage := tsDadosPrincipais;
      pgcDadosPedido.ActivePage := tsLocalEntrega;
      DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_END_ENTREGA.Clear;
      dbedtPC_END_ENTREGA.SetFocus;
      raise Exception.Create('Região informada não Existe');
    end;

    edtEntEndereco.Text     := vEndereco.EndEndereco;
    edtEntNumero.Text       := vEndereco.EndNumero;
    edtEntCompl.Text        := vEndereco.EndComplemento;
    edtEntBairro.Text       := vEndereco.EndBairro;
    edtEntCidade.Text       := vEndereco.EndCidade.CidNome;
    edtEntUF.Text           := vEndereco.EndCidade.CidUF;
    edtEntCodMunicipio.Text := vEndereco.EndCidade.CidCodMunicipio;
    edtEntCEP.Text          := vEndereco.EndCep;
    edtEntCNPJ.Text         := vEndereco.EndCNPJ;
  finally
    FreeAndNil(vEndereco);
  end;
end;

procedure TFrmJuntarPedidosVenda.CarregarDadosFormaPagto;
var
  objFormaPagto: TFormaPagto;
begin
  edtDescricaoFormaPagto.Clear;

  edtDescricaoFormaPagto.StyleDisabled.TextColor := clBlack;
  edtDescricaoFormaPagto.Clear;
  if (DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_FORMA_PGTO.AsString = EmptyStr) then
  begin
    edtDescricaoFormaPagto.StyleDisabled.TextColor := clRed;
    edtDescricaoFormaPagto.text := 'PEDIDOS COM VALORES DIFERENTE';
    Exit;
  end
  else
  if (DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_FORMA_PGTO.AsInteger = 0) then
  begin
    edtDescricaoFormaPagto.text := 'PEDIDOS SEM CLASSIFICAÇÃO';
    Exit;
  end;

  objFormaPagto := UClassFormaPagto.RetornarDadosFormaPagto(DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_FORMA_PGTO.AsInteger);
  try
    edtDescricaoFormaPagto.Text := objFormaPagto.FpgDescricao;

      if (objFormaPagto.FpgId = 0) then
      begin
        DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_FORMA_PGTO.Clear;
        dbedtPC_FORMA_PGTO.SetFocus;
        edtDescricaoFormaPagto.Clear;
        raise Exception.Create('Forma de Pagamento informada não Existe');
      end;
      if (objFormaPagto.FpgStatus = 'I') then
      begin
        DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_FORMA_PGTO.Clear;
        dbedtPC_FORMA_PGTO.SetFocus;
        edtDescricaoFormaPagto.Clear;
        raise Exception.Create('Forma de Pagamento INATIVA não pode ser informada no Pedido.');
      end;

      //Despesa acessória
      if (objFormaPagto.FpgAplicarDespesa = 'S') then
      begin
        DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_DESP_ACESSORIA.AsCurrency := objFormaPagto.FpgValorDespesa;
      end;

      if ((objFormaPagto.FpgPlanoContas > 0) and
          not(DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_PLANO_CONTAS.AsInteger > 0)) then
      begin
        DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_PLANO_CONTAS.AsInteger := objFormaPagto.FpgPlanoContas;
//        CarregarDadosPlanoContas;
      end;

//      if not(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_PARCELAS.RecordCount > 0) then
//      begin
//        DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NR_PARCELAS.AsInteger := objFormaPagto.FpgNrParcelas;
//        UClassFormaPagto.AbrirQueryListaParcelas(objFormaPagto.FpgId);
//        try
////          DMFormaPagto.fdqryLISTA_FORMA_PAGTO_PARCELAS.First;
////          while not(DMFormaPagto.fdqryLISTA_FORMA_PAGTO_PARCELAS.Eof) do
////          begin
////            UClassPedidoVenda.IncluirParcela(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger,
////                                             DMFormaPagto.fdqryLISTA_FORMA_PAGTO_PARCELASFPGP_PRAZO_DIAS.AsInteger,
////                                             DMFormaPagto.fdqryLISTA_FORMA_PAGTO_PARCELASFPGP_ESPECIE_MOEDA.AsString);
////
////            DMFormaPagto.fdqryLISTA_FORMA_PAGTO_PARCELAS.Next;
////          end;
//          DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_PARCELAS.Refresh;
//          DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_PARCELAS.First;
//        finally
//          UClassFormaPagto.FecharQueryListaParcelas;
//        end;
//      end;
  finally
    FreeAndNil(objFormaPagto);
  end;
end;

procedure TFrmJuntarPedidosVenda.CarregarDadosPlanoContas;
var
  vPlanoContas: TPlanoConta;
begin
  edtCodPlanoContas.Clear;
  edtDescPlanoContas.StyleDisabled.TextColor := clBlack;
  edtDescPlanoContas.Clear;
  if (DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_PLANO_CONTAS.AsString = EmptyStr) then
  begin
    edtDescPlanoContas.StyleDisabled.TextColor := clRed;
    edtDescPlanoContas.text := 'PEDIDOS COM VALORES DIFERENTE';
    Exit;
  end
  else
  if (DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_PLANO_CONTAS.AsInteger = 0) then
  begin
    edtDescPlanoContas.text := 'PEDIDOS SEM PLANO DE CONTAS';
    Exit;
  end;

  vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_PLANO_CONTAS.AsInteger, EmptyStr);
  try
    if (vPlanoContas.pId = 0) then
    begin
      MessageDlg('Contas não encontrada, verifique!', mtWarning, [mbOk], 0);
      DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_PLANO_CONTAS.Clear;
      dbedtPC_PLANO_CONTAS.SetFocus;
      Exit;
    end;
    if (vPlanoContas.PTem_Filho = 'S') then   // Testar se não for ultimo nivel não pode ser informado
    begin
      MessageDlg('O Plano de Contas informado possui Filhos, verifique!', mtWarning, [mbOk], 0);
      DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_PLANO_CONTAS.Clear;
      dbedtPC_PLANO_CONTAS.SetFocus;
      Exit;
    end;
    DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_PLANO_CONTAS.AsInteger := vPlanoContas.pId;

    edtCodPlanoContas.Text  := vPlanoContas.pCodigo;
    edtDescPlanoContas.Text := vPlanoContas.pDescricao;
  finally
//    //FreeAndNil(vPlanoContas);
  end;
end;

procedure TFrmJuntarPedidosVenda.CarregarDadosSupervisor;
var
  vVendedor : TVendedor;
begin
  edtNomeSupervisor.Clear;
  edtNomeSupervisor.StyleDisabled.TextColor := clBlack;
  edtNomeSupervisor.Clear;
  if (DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_SUPERVISOR.AsString = EmptyStr) then
  begin
    edtNomeSupervisor.StyleDisabled.TextColor := clRed;
    edtNomeSupervisor.text := 'PEDIDOS COM VALORES DIFERENTE';
    Exit;
  end
  else
  if (DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_SUPERVISOR.AsInteger = 0) then
  begin
    edtNomeSupervisor.text := 'PEDIDOS SEM SUPERVISOR';
    Exit;
  end;

  vVendedor := UClassVendedor.RetornarDadosVendedor(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_SUPERVISOR.AsInteger);

  if ((Acao = 'I') or (Acao = 'DP') or (Acao = 'A')) and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString <> 'F') then
  begin
    if (vVendedor.VdrId = 0) then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_SUPERVISOR.Clear;
      dbedtPC_SUPERVISOR.SetFocus;
      raise Exception.Create('Supervisor informada não Existe');
    end;
    if (vVendedor.VdrStatus = 'I') then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_SUPERVISOR.Clear;
      dbedtPC_SUPERVISOR.SetFocus;
      raise Exception.Create('Supervisor INATIVO não pode ser informado');
    end;
    if (vVendedor.VdrSupervisor <> 'S') then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_SUPERVISOR.Clear;
      dbedtPC_SUPERVISOR.SetFocus;
      raise Exception.Create('Supervisor informado não é SUPERVISOR.');
    end;
  end;
  if (vVendedor.VdrApelido <> EmptyStr) then
    edtNomeSupervisor.Text := vVendedor.VdrApelido
  else
    edtNomeSupervisor.Text := vVendedor.VdrRSocialNome;
end;

procedure TFrmJuntarPedidosVenda.CarregarDadosVendedor;
var
  vVendedor : TVendedor;
begin
  edtVendedor.StyleDisabled.TextColor := clBlack;
  edtVendedor.Clear;
  if (DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_VENDEDOR.AsString = EmptyStr) then
  begin
    edtVendedor.StyleDisabled.TextColor := clRed;
    edtVendedor.text := 'PEDIDOS COM VALORES DIFERENTE';
    Exit;
  end
  else
  if (DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_VENDEDOR.AsInteger = 0) then
  begin
    edtVendedor.text := 'PEDIDOS SEM VENDEDOR';
    Exit;
  end;

  vVendedor := UClassVendedor.RetornarDadosVendedor(DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_VENDEDOR.AsInteger);
  if (vVendedor.VdrApelido <> EmptyStr) then
    edtVendedor.Text := vVendedor.VdrApelido
  else
    edtVendedor.Text := vVendedor.VdrRSocialNome;

  if (vVendedor.VdrId = 0) then
  begin
    DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_VENDEDOR.Clear;
    dbedtPC_VENDEDOR.SetFocus;
    raise Exception.Create('Vendedor informada não Existe');
  end;
  if (vVendedor.VdrStatus = 'I') then
  begin
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VENDEDOR.Clear;
    edtVendedor.Clear;
    dbedtPC_VENDEDOR.SetFocus;
    raise Exception.Create('Vendedor INATIVO não pode ser informado');
  end;
end;

procedure TFrmJuntarPedidosVenda.cxgrdCadastroDBTableView1PEV_SELECIONADOPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  try
    if (DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTAR.State in [dsEdit]) then
      DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTAR.Post;
    if (DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_SELECIONADO.AsString = 'S') then
    begin
      if not(ValidarCamposJuntarPedidos(mensagem, 'SEL')) then
      begin
        DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTAR.Edit;
        DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_SELECIONADO.AsString := 'N';
        DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTAR.Post;
        raise Exception.Create(mensagem);
      end;
    end;
    UClassPedidoVenda.PreencherDadosCapaPedido();
    CarregarDadosClassificacao;
    CarregarDadosVendedor;
    CarregarDadosSupervisor;
    CarregarDadosFormaPagto;
    CarregarDadosEndEntrega;
    CarregarDadosPlanoContas;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmJuntarPedidosVenda.dbedtPC_CLASSIFICACAOButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassClassificacao.RetornarQueryPesquisa, 890, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Classificação';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_CLASSIFICACAO.AsInteger := DMClassificacao.fdqryPESQUISA_CLASSIFICACAOCLA_ID.AsInteger;
        CarregarDadosClassificacao;
      end;
      dbedtPC_CLASSIFICACAO.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassClassificacao.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmJuntarPedidosVenda.dbedtPC_CLASSIFICACAOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosClassificacao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmJuntarPedidosVenda.dbedtPC_CLIENTEButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassCliente.RetornaQueryPesquisa, 800, 600);
  FrmPesquisar.Caption := Self.Caption + 'Clientes';
  try
    if frmPesquisar.ShowModal = mrOk then
    begin
      DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_CLIENTE.AsInteger := DMCliente.fdqryPESQUISA_CLIENTECLI_ID.AsInteger;
      CarregarDadosCliente;
    end;
  finally
    FrmPesquisar.Release;
    UClassCliente.FecharQueryPesquisa;
  end;
end;

procedure TFrmJuntarPedidosVenda.dbedtPC_CLIENTEEnter(Sender: TObject);
begin
  inherited;
  vControleCliente := DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_CLIENTE.AsInteger;
end;

procedure TFrmJuntarPedidosVenda.dbedtPC_CLIENTEExit(Sender: TObject);
begin
  inherited;
  try
    if (DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_CLIENTE.AsInteger <> vControleCliente) and
       (DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_CLIENTE.AsInteger > 0) then
    begin
      vControleCliente := DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_CLIENTE.AsInteger;
      LimparDados;
      DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_CLIENTE.AsInteger := vControleCliente;
    end;
    CarregarDadosCliente;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmJuntarPedidosVenda.dbedtPC_CLIENTEKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtPC_CLIENTE.Text = EmptyStr) then
    dbedtPC_CLIENTEButtonClick(Self);
end;

procedure TFrmJuntarPedidosVenda.dbedtPC_FORMA_PGTOButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassFormaPagto.RetornarQueryPesquisa, 640, 400);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Forma Pagamento';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_FORMA_PGTO.AsInteger := DMFormaPagto.fdqryPESQUISA_FORMA_PAGTOFPG_ID.AsInteger;
        CarregarDadosFormaPagto;
      end;
      dbedtPC_FORMA_PGTO.SetFocus;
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

procedure TFrmJuntarPedidosVenda.dbedtPC_FORMA_PGTOExit(Sender: TObject);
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

procedure TFrmJuntarPedidosVenda.dbedtPC_PLANO_CONTASButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    try
      UClassPlanoContas.AbrirQueryPesquisa(EmptyStr, 'S');
      FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_PLANO_CONTAS.AsInteger := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsInteger;
        CarregarDadosPlanoContas();
        dbedtPC_PLANO_CONTAS.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
      UClassPlanoContas.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmJuntarPedidosVenda.dbedtPC_PLANO_CONTASExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosPlanoContas();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryTB_PEDIDO_VENDA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmJuntarPedidosVenda.dbedtPC_SUPERVISORButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassVendedor.RetornarQueryPesquisa('S'), 830, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Supervisor';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_SUPERVISOR.AsString := DMVendedor.fdqryPESQUISA_VENDEDORVDR_ID.AsString;
        CarregarDadosSupervisor;
      end;
      dbedtPC_SUPERVISOR.SetFocus;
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

procedure TFrmJuntarPedidosVenda.dbedtPC_SUPERVISORExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosSupervisor;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmJuntarPedidosVenda.dbedtPC_VENDEDORButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassVendedor.RetornarQueryPesquisa(), 830, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Vendedor';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_VENDEDOR.AsString := DMVendedor.fdqryPESQUISA_VENDEDORVDR_ID.AsString;
        CarregarDadosVendedor;
      end;
      dbedtPC_VENDEDOR.SetFocus;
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

procedure TFrmJuntarPedidosVenda.dbedtPC_VENDEDORExit(Sender: TObject);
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

procedure TFrmJuntarPedidosVenda.dbedtPC_END_ENTREGAButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassEndereco.RetornarQueryPesquisa, 890, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Endereço';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_END_ENTREGA.AsInteger := DMEndereco.fdqryPESQUISA_ENDERECOEND_ID.AsInteger;
        CarregarDadosEndEntrega;
        dbedtPC_END_ENTREGA.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
      UClassEndereco.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmJuntarPedidosVenda.dbedtPC_END_ENTREGAExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosEndEntrega;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmJuntarPedidosVenda.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassPedidoVenda.DesmarcarTodosPedidosSelecionados(DMPedidoVenda.fdtrnsPedidoVenda);
  UClassPedidoVenda.FecharQueryJuntarPedidos;
end;

procedure TFrmJuntarPedidosVenda.FormShow(Sender: TObject);
begin
  inherited;
  if (Acao = 'CARGA') then
    vCarga := ParametroAbertura.pInteger01
  else
    vCarga := 0;
  rolCapaPedido.Collapsed := True;
  pgcDadosPedido.ActivePage := tsDadosCompl;
  btnConfirmar.Caption := 'Juntar [F12]';
  btnConfirmar.Visible := True;
  btnCancelar.Visible := False;
  btnFechar.Visible := True;
  DMPedidoVenda.fdmtbPEDIDO_JUNTAR.Open;
  DMPedidoVenda.fdmtbPEDIDO_JUNTAR.insert;
  dbedtPC_CLIENTE.SetFocus;
end;

procedure TFrmJuntarPedidosVenda.LimparDados;
begin
  if (DMPedidoVenda.fdmtbPEDIDO_JUNTAR_PARCELAS.Active) then
    DMPedidoVenda.fdmtbPEDIDO_JUNTAR_PARCELAS.EmptyDataSet;
  DMPedidoVenda.fdmtbPEDIDO_JUNTAR.EmptyDataSet;
  DMPedidoVenda.fdmtbPEDIDO_JUNTAR.Insert;
  CarregarDadosCliente;
  CarregarDadosClassificacao;
  CarregarDadosVendedor;
  CarregarDadosSupervisor;
  CarregarDadosFormaPagto;
  CarregarDadosPlanoContas;
  CarregarDadosEndEntrega;
end;

function TFrmJuntarPedidosVenda.ValidarCamposJuntarPedidos(
  var vMensagem: string; pSituacao: string): Boolean;
begin
  Result := False;
  if (pSituacao = 'SEL') then
  begin
    if (DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_NAT_OP.AsInteger > 0)
      and not(DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_NATUREZA_OPERACAO.AsString = DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_NAT_OP.AsString) then
    begin
      mensagem := 'Não é possível juntar pedidos com Natureza de Operação diferentes - VERIFIQUE!';
      Exit;
    end;
    if (DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_TIPO_DESC.AsString <> EmptyStr) and
      not(DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_TIPO_DESCONTO.AsString = DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_TIPO_DESC.AsString) then
    begin
      mensagem := 'Não é possível juntar pedidos com Tipo de Desconto diferentes - VERIFIQUE!';
      Exit;
    end;
    if (DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_DESCONTO.AsString <> EmptyStr) and
      not(DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_DESCONTO.AsString = DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_DESCONTO.AsString) then
    begin
      mensagem := 'Não é possível juntar pedidos com Descontos diferentes - VERIFIQUE!';
      Exit;
    end;
    if (DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_TIPO_ACRESC.AsString <> EmptyStr) and
      not(DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_TIPO_ACRESCIMO.AsString = DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_TIPO_ACRESC.AsString) then
    begin
      mensagem := 'Não é possível juntar pedidos com Tipo Acréscimo diferentes - VERIFIQUE!';
      Exit;
    end;
    if (DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_ACRESCIMO.AsString <> EmptyStr) and
      not(DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_ACRESCIMO.AsString = DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_ACRESCIMO.AsString) then
    begin
      mensagem := 'Não é possível juntar pedidos com Acréscimo diferentes - VERIFIQUE!';
      Exit;
    end;
    if (DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_ACRSC_DESC_NF.AsString <> EmptyStr) and
       not(DMPedidoVenda.fdqryLISTA_PEDIDO_JUNTARPEV_ACRESC_DESC_NF.AsString = DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_ACRSC_DESC_NF.AsString) then
    begin
      mensagem := 'Não é possível juntar pedidos com Destacar Desconto NF diferentes - VERIFIQUE!';
      Exit;
    end;
  end
  else
  if (pSituacao = 'JUNTAR') then
  begin
    if (DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_CLASSIFICACAO.AsString = EmptyStr) then
    begin
      mensagem := 'Existem pedidos com Classificação diferentes, informe a correta.';
      rolCapaPedido.Expand;
      pgcDadosPedido.ActivePage := tsDadosCompl;
      dbedtPC_CLASSIFICACAO.SetFocus;
      Exit;
    end;
    if (DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_VENDEDOR.AsString = EmptyStr) then
    begin
      mensagem := 'Existem pedidos com Vendedor diferentes, informe o correto.';
      rolCapaPedido.Expand;
      pgcDadosPedido.ActivePage := tsDadosCompl;
      dbedtPC_VENDEDOR.SetFocus;
      Exit;
    end;
    if (DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_SUPERVISOR.AsString = EmptyStr) then
    begin
      mensagem := 'Existem pedido com Supervisor diferentes, informe o correto.';
      rolCapaPedido.Expand;
      pgcDadosPedido.ActivePage := tsDadosCompl;
      dbedtPC_SUPERVISOR.SetFocus;
      Exit;
    end;
    if (DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_END_ENTREGA.AsString = EmptyStr) then
    begin
      mensagem := 'Existem pedido com Endereço de Entrega diferentes, informe o correto.';
      rolCapaPedido.Expand;
      pgcDadosPedido.ActivePage := tsLocalEntrega;
      dbedtPC_END_ENTREGA.SetFocus;
      Exit;
    end;
    if (DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_FORMA_PGTO.AsString = EmptyStr) then
    begin
      mensagem := 'Existem pedido com Formas de Pagamento diferentes, informe o correto.';
      rolCapaPedido.Expand;
      dbedtPC_FORMA_PGTO.SetFocus;
      Exit;
    end;
    if (DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_PLANO_CONTAS.AsString = EmptyStr) then
    begin
      mensagem := 'Existem pedido com Plano de Contas diferentes, informe o correto.';
      rolCapaPedido.Expand;
      dbedtPC_PLANO_CONTAS.SetFocus;
      Exit;
    end;
    if (DMPedidoVenda.fdmtbPEDIDO_JUNTARPC_PRAZO_PARCELAS.AsString = EmptyStr) then
    begin
      mensagem := 'Existem pedido com Parcelas diferentes, informe as parcelas do pedido.';
      rolCapaPedido.Expand;
      dbedtPC_NR_PARCELAS.SetFocus;
      Exit;
    end;
  end;
  Result := True;
end;

end.
