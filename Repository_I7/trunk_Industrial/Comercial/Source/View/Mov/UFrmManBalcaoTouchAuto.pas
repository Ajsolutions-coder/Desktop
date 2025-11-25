unit UFrmManBalcaoTouchAuto;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, Vcl.ExtCtrls, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls,
  Vcl.Buttons, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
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
  dxSkinXmas2008Blue, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, cxGridLevel,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, cxScrollBox, cxCustomPivotGrid, cxPivotGrid, cxScrollBar, Vcl.DBCGrids,
  cxContainer, Vcl.DBCtrls, cxTextEdit, cxDBEdit, cxLabel, cxDBLabel,
  dxGDIPlusClasses, JvExControls, JvLabel, Vcl.Mask, JvExMask, JvToolEdit,
  JvBaseEdits, JvDBControls, cxImage, cxGroupBox, System.StrUtils, ACBrPosPrinter,
  cxDBNavigator, ACBrTEFPayGoComum, ACBrTEFPayGoWebComum, System.TypInfo, System.DateUtils,
  frExibeMensagem, frMenuTEF,  ACBrTEFD, ACBrUtil, frObtemCampo, System.Math,
  ACBrTEFDClass, ACBrTEFDCliSiTef, ACBrTEFComum, ACBrTEFDPayGoWeb, frIncluirPagamento,

  // Ivan
  // IWVCLBaseControl, IWBaseControl, IWBaseHTMLControl, IWControl, IWDBStdCtrls,

  System.ImageList, Vcl.ImgList, JvExStdCtrls, JvCombobox,
  JvDBCombobox, UClassTabelaPreco, System.IniFiles,
  Vcl.Menus, cxButtons, System.Actions, Vcl.ActnList, Vcl.Touch.GestureMgr;

type
  TfrmManBalcaoTouchAuto = class(TFrmManPadrao)
    pnlEscolha: TPanel;
    pnlCategoriaProdutos: TPanel;
    dbctrlgrdCategoriaProdutos: TDBCtrlGrid;
    pnlProdutos: TPanel;
    pnlProdutosComplemento: TPanel;
    dbctrlgrdProdComplementoVend: TDBCtrlGrid;
    pnlDadosPedido: TPanel;
    lblVendedor: TLabel;
    lblQtdeItens: TLabel;
    lblValorTotal: TLabel;
    dbedtPGRU_ID1: TcxDBTextEdit;
    dbedtPGRU_ID2: TcxDBTextEdit;
    dbedtPRD_PRECO_VENDA: TJvDBCalcEdit;
    imgProdComplVendido: TImage;
    cxdblblOCOM_STATUS: TcxDBLabel;
    btnVender: TBitBtn;
    btnFinalizar: TBitBtn;
    lbl2: TLabel;
    lbl4: TLabel;
    cxdblblPRD_DESCRICAO: TcxDBLabel;
    imgCategoriaProduto: TImage;
    dbnvgListaProduto: TcxDBNavigator;
    Imagens: TImageList;
    btnProcurar: TBitBtn;
    btnTabelaPreco: TBitBtn;
    pnlCategoria: TPanel;
    lbl3: TLabel;
    dbctrlgrdCategoria: TDBCtrlGrid;
    imgCategoria: TImage;
    cxdblblPGRU_DESCRICAO: TcxDBLabel;
    btnSacola: TBitBtn;
    tsSacola: TTabSheet;
    pgcTouch: TPageControl;
    tsProdutos: TTabSheet;
    tsDelivery: TTabSheet;
    Panel3: TPanel;
    pnlProcTelefone: TPanel;
    lbl49: TLabel;
    lbl10: TLabel;
    btnIncluirColaborador: TSpeedButton;
    btnAlterarColaborador: TSpeedButton;
    lbl51: TLabel;
    lbl12: TLabel;
    btnIncluirTaxa: TSpeedButton;
    btnAlterarTaxa: TSpeedButton;
    Label1: TLabel;
    edtProcTelefone: TcxTextEdit;
    dbedtORC_ENTREGADOR: TJvDBComboEdit;
    edtNomeColaborador: TcxTextEdit;
    dbcbbORC_TIPO_ENTREGA: TJvDBComboBox;
    dbedtORC_TAXA_ENTREGA: TJvDBComboEdit;
    edtDescricaoTaxa: TcxTextEdit;
    dbedtORC_VLR_TAXA_ENTRGA: TJvDBCalcEdit;
    pnlDadosCliente: TPanel;
    grp1: TGroupBox;
    lbl17: TLabel;
    lbl11: TLabel;
    lbl26: TLabel;
    btnIncluirCliente: TSpeedButton;
    btnAlterarCliente: TSpeedButton;
    lbl27: TLabel;
    lbl28: TLabel;
    lbl29: TLabel;
    Label6: TLabel;
    Label9: TLabel;
    lbl30: TLabel;
    lbl31: TLabel;
    dbedtORC_CLIENTE: TJvDBComboEdit;
    edtRazaoSocial: TcxTextEdit;
    edtEndereco: TcxTextEdit;
    edtNumero: TcxTextEdit;
    edtComplemento: TcxTextEdit;
    edtCidade: TcxTextEdit;
    edtBairro: TcxTextEdit;
    edtCelular: TcxTextEdit;
    edtUF: TcxTextEdit;
    edtCEP: TcxTextEdit;
    dbrgrpORC_STATUS_DELIVERY: TDBRadioGroup;
    pnlGridTelefone: TPanel;
    cxgrdGridTelefone: TcxGrid;
    cxgrdbtblvwCadastroDBTableView1: TcxGridDBTableView;
    gridItensDBTableViewCadastroDBTableView1CLI_TELEFONE: TcxGridDBColumn;
    gridItensDBTableViewCadastroDBTableView1CLI_DELIVERY: TcxGridDBColumn;
    cxgrdlvlCadastroLevel1: TcxGridLevel;
    lbl1: TLabel;
    dbctrlgrdProdVendidos: TDBCtrlGrid;
    imgProdVendido: TImage;
    lblProdVendido: TLabel;
    btnVoltar: TBitBtn;
    btnTefAdm: TcxButton;
    mImpressao: TMemo;
    ACBrTEFD1: TACBrTEFD;
    ACBrPosPrinter1: TACBrPosPrinter;
    panTEFADM: TPanel;
    pImpressao: TPanel;
    lSaidaImpressao: TLabel;
    lURLTEF: TLabel;
    mLog: TMemo;
    pMensagem: TPanel;
    pMensagemOperador: TPanel;
    lTituloMsgOperador: TLabel;
    lMensagemOperador: TLabel;
    pMensagemCliente: TPanel;
    lTituloMensagemCliente: TLabel;
    lMensagemCliente: TLabel;
    pImpressoraBotes: TPanel;
    btLimparImpressora: TBitBtn;
    Splitter1: TSplitter;
    GestureManager1: TGestureManager;
    ActionList1: TActionList;
    ActionUp: TAction;
    ActionDown: TAction;
    ActionRight: TAction;
    procedure ACBrTEFD1AguardaResp(Arquivo: string; SegundosTimeOut: Integer; var
        Interromper: Boolean);
    procedure ACBrTEFD1ComandaECF(Operacao: TACBrTEFDOperacaoECF; Resp:
        TACBrTEFDResp; var RetornoECF: Integer);
    procedure ACBrTEFD1ComandaECFAbreVinculado(COO, IndiceECF: string; Valor:
        Double; var RetornoECF: Integer);
    procedure ACBrTEFD1ComandaECFImprimeVia(TipoRelatorio: TACBrTEFDTipoRelatorio;
        Via: Integer; ImagemComprovante: TStringList; var RetornoECF: Integer);
    procedure ACBrTEFD1ExibeMsg(Operacao: TACBrTEFDOperacaoMensagem; Mensagem:
        string; var AModalResult: TModalResult);
    procedure ACBrTEFD1InfoECF(Operacao: TACBrTEFDInfoECF; var RetornoECF: string);
    procedure ACBrTEFD1PayGoWebAguardaPinPad(OperacaoPinPad:
        TACBrTEFPGWebAPIOperacaoPinPad; var Cancelar: Boolean);
    procedure ACBrTEFD1PayGoWebAvaliarTransacaoPendente(var Status: LongWord; const
        Mensagem: string; Resp: TACBrTEFDResp);
    procedure ACBrTEFD1PayGoWebExibeMensagem(Mensagem: string; Terminal:
        TACBrTEFPGWebAPITerminalMensagem; MilissegundosExibicao: Integer);
    procedure ACBrTEFD1PayGoWebExibeMenu(Titulo: string; Opcoes: TStringList; var
        ItemSelecionado: Integer; var Cancelado: Boolean);
    procedure ACBrTEFD1PayGoWebObtemCampo(DefinicaoCampo:
        TACBrTEFPGWebAPIDefinicaoCampo; var Resposta: string; var Validado,
        Cancelado: Boolean);
    procedure FormShow(Sender: TObject);
    procedure dbctrlgrdCategoriaPaintPanel(DBCtrlGrid: TDBCtrlGrid;
      Index: Integer);
    procedure btnCancelarClick(Sender: TObject);
    procedure dbctrlgrdCategoriaProdutosPaintPanel(DBCtrlGrid: TDBCtrlGrid;
      Index: Integer);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure imgCategoriaProdutoClick(Sender: TObject);
    procedure dbctrlgrdCategoriaProdutosClick(Sender: TObject);
    procedure dbctrlgrdProdVendidosPaintPanel(DBCtrlGrid: TDBCtrlGrid; Index: Integer);
    procedure dbctrlgrdProdVendidosClick(Sender: TObject);
    procedure lblProdVendidoClick(Sender: TObject);
    procedure imgProdVendidoClick(Sender: TObject);
    procedure dbctrlgrdProdComplementoVendPaintPanel(DBCtrlGrid: TDBCtrlGrid;
      Index: Integer);
    procedure btnVenderClick(Sender: TObject);
    procedure btnFinalizarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure dbctrlgrdProdComplementoVendClick(Sender: TObject);
    procedure imgProdComplVendidoClick(Sender: TObject);
    procedure cxdblblOCOM_STATUSClick(Sender: TObject);
    procedure edtProcTelefonePropertiesChange(Sender: TObject);
    procedure edtProcTelefoneKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cxgrdbtblvwCadastroDBTableView1DblClick(Sender: TObject);
    procedure cxgrdbtblvwCadastroDBTableView1KeyDown(Sender: TObject;
      var Key: Word; Shift: TShiftState);
    procedure dbedtORC_ENTREGADORButtonClick(Sender: TObject);
    procedure dbedtORC_ENTREGADORExit(Sender: TObject);
    procedure dbedtORC_ENTREGADORKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbedtORC_TAXA_ENTREGAButtonClick(Sender: TObject);
    procedure btnIncluirColaboradorClick(Sender: TObject);
    procedure btnAlterarColaboradorClick(Sender: TObject);
    procedure dbedtORC_TAXA_ENTREGAExit(Sender: TObject);
    procedure dbedtORC_TAXA_ENTREGAKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbcbbORC_TIPO_ENTREGAKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnIncluirClienteClick(Sender: TObject);
    procedure btnAlterarClienteClick(Sender: TObject);
    procedure btnIncluirTaxaClick(Sender: TObject);
    procedure btnAlterarTaxaClick(Sender: TObject);
    procedure dbedtORC_CLIENTEExit(Sender: TObject);
    procedure dbedtORC_CLIENTEButtonClick(Sender: TObject);
    procedure dbedtORC_CLIENTEKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure pgcTouchChange(Sender: TObject);
    procedure btnProcurarClick(Sender: TObject);
    procedure btnTabelaPrecoClick(Sender: TObject);
    procedure dbedtORC_VLR_TAXA_ENTRGAKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure imgPlataformaClick(Sender: TObject);
    procedure dbctrlgrdPlataformaClick(Sender: TObject);
    procedure dbctrlgrdPlataformaEnter(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure pgcManutencaoChange(Sender: TObject);
    procedure btnVoltarClick(Sender: TObject);
    procedure btnSacolaClick(Sender: TObject);
    procedure btnTefAdmClick(Sender: TObject);
    procedure ActionUpExecute(Sender: TObject);
    procedure ActionDownExecute(Sender: TObject);
    procedure ActionRightExecute(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
    procedure AbrirFormularioComplementoTouch();
    procedure AbrirFormularioProdutosDiversos();
    procedure AbrirFormularioPesquisaProduto();
    procedure AbrirFormularioLocalVendaTouch();
    procedure AbrirFormularioGradeTouch();
    procedure AjustarControlesTela(pSituacao: String);
    procedure PintarGrid(pTipo: string);
    function BuscaPesoBalanca(pProduto: Integer): Double;
    procedure AbrirFormularioModoPreparoTouch();

    procedure HabilitaDesabilitaDeivery(pMostra: string);
    procedure ProcurarClienteDelivery();
    procedure CarregarDadosClienteDelivery();
    procedure CarregarDadosEntregador();
    procedure CarregarDadosTaxaEntrega();
    procedure CarregarDadosTabelaPreco();

    procedure AbrirTelaFinalizarOrcamento();
    procedure PodeLiberarVenda();

    function VerificarPermissao(pPermissao: string): Boolean;
    procedure MostarTabelaPreco();
    procedure AbrirVendaComCliente();

    procedure ConfigurarTelaTouch();

    procedure ContinuarComprando;
    procedure MostrarSacola;
    procedure AtivarTEF;
    procedure btImprimirClick(Sender: TObject);
    procedure btLimparImpressoraClick(Sender: TObject);
    procedure IniciarOperacao;
    procedure AdicionarLinhaLog(AMensagem: String);
    procedure Ativar;
    procedure Desativar;
    procedure AtivarPosPrinter;
    procedure ConfigurarPosPrinter;
    procedure ConfigurarTEF;
    procedure OperacaoTEF;
    procedure MensagemTEF(const MsgOperador, MsgCliente: String);
    procedure PayGoWebExibeMensagem(Mensagem: String; Terminal: TACBrTEFPGWebAPITerminalMensagem; MilissegundosExibicao: Integer);
    procedure AdicionarLinhaImpressao(ALinha: String);
    procedure PushCategorias;
  public
    { Public declarations }
    StatusVenda: string;
    lineLog: String;
    FCanceladoPeloOperador: Boolean;
    FTempoDeEspera: TDateTime;
    FTestePayGo: Integer;
    FIndicePagto,
    NSU, Rede, RedeCNPJ: String;

    FormIncluirPagamento: TFormIncluirPagamento;
    AValor: Double;

    Saque, TotalAcrescimo, Troco,
    Desconto, ValorPago, TotalDesconto,
    TotalPago , TotalVenda : Currency;
    Confirmada : Boolean;

    var
      vItemSelecionado, vGrade: Integer;
      vDescontoExcedente: Currency;
  end;

var
  frmManBalcaoTouchAuto: TfrmManBalcaoTouchAuto;
  vSemFoto: string;
  vPodeFechar: Boolean;
  vTabelaPreco: TTabelaPreco;

implementation

uses
  UDMOrcamento, UClassOrcamento, UClassGlobal, UClassProduto, UFrmManComplementoTouch,
  UManProdutosDiversosTouch, UManLocalVendaTouch, UFrmManTecladoComandaTouch, UfrmManPesoTouch, UFrmManGradeTouch,
  UFrmManBalcaoModoPreparoTouch, UClassCliente, UClassColaborador, UClassTaxaEntrega, UntPesquisar, UDMColaborador,
  UDMTaxaEntrega, UManTaxaEntrega, UManColaborador, UManClienteDelivery, UDMCliente, UDMProduto,
  UfrmManTecladoLiberacaoTouch, UDMTabelaPreco, UFrmOrcamentoPesquisaCliente, UFrmFinalizaOrcamentoAuto, UFrmManBalcaoQtdeTouchAuto;

{$R *.dfm}


procedure TfrmManBalcaoTouchAuto.AbrirFormularioComplementoTouch;
begin
  try
    ParametroAbertura.pInteger01 := DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger;
    ParametroAbertura.pInteger02 := DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_SEQUENCIAL.AsInteger;
    ParametroAbertura.pInteger04 := DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_PRODUTO.AsInteger;
    frmManComplementoTouch := TfrmManComplementoTouch.Create(Self, 'A', ParametroAbertura);
    frmManComplementoTouch.ShowModal;
  finally
    frmManComplementoTouch.Release;
  end;
end;

procedure TfrmManBalcaoTouchAuto.AbrirFormularioGradeTouch;
begin
  try
    ParametroAbertura.pInteger01 := DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger;
    ParametroAbertura.pInteger02 := DMOrcamento.fdqryLISTA_PRODUTO_TOUCHPRD_ID.AsInteger;
    FrmManGradeTouch := TFrmManGradeTouch.Create(Self, 'A', ParametroAbertura);
    FrmManGradeTouch.ShowModal;
  finally
    FrmManGradeTouch.Release;
  end;
end;

procedure TfrmManBalcaoTouchAuto.AbrirFormularioLocalVendaTouch;
begin
//  try
//    frmManLocalVendaTouch := TfrmManLocalVendaTouch.Create(Self, 'A', ParametroAbertura);
//    frmManLocalVendaTouch.ShowModal;
//  finally
//    frmManLocalVendaTouch.Release;
//  end;
end;

procedure TfrmManBalcaoTouchAuto.AbrirFormularioManutencao;
var
  vItemComplemento: Integer;
begin
  try
    //Pego Painel atual
    vItemSelecionado := dbctrlgrdProdVendidos.PanelIndex;
    vItemComplemento := DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_SEQUENCIAL.AsInteger; // colocar a sequencia do item

    UClassOrcamento.AbrirQueryListaProdutoComplementoVendidoTouch(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger,
                                                                  DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_PRODUTO.AsInteger,
                                                                  vItemComplemento);
    DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM_COMPL.Refresh;

    if (DMOrcamento.fdqryTB_ECFECF_CONTROLA_MESA.AsString = 'S') then
    begin
      if (DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_STATUS_CONTROLE.AsString = 'S') then
      begin
        if not(VerificarPermissao('Liberar Venda')) then
          Exit;
      end;
    end;

    //Abrir formulario de manutenção
    try
      Application.CreateForm(TfrmManBalcaoQtdeTouchAuto, frmManBalcaoQtdeTouchAuto);
      frmManBalcaoQtdeTouchAuto.vOrcamento  := DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger;
      frmManBalcaoQtdeTouchAuto.vProdutoTouch := DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_PRODUTO.AsInteger;
      frmManBalcaoQtdeTouchAuto.vSequencial := DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_SEQUENCIAL.AsInteger;
      if not(frmManBalcaoQtdeTouchAuto.ShowModal = mrOk) then
      begin
        DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.Refresh;
        vItemComplemento := DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_SEQUENCIAL.AsInteger; // colocar a sequencia do item
      end
      else  //Atualizo os dados dos itens
        DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.Refresh;
    finally
      frmManBalcaoQtdeTouchAuto.Release;
    end;

    //Devolvo no painel salvo anteriormente
    dbctrlgrdProdVendidos.PanelIndex := vItemSelecionado;

    //Atualiza Complementos
    UClassOrcamento.AbrirQueryListaProdutoComplementoVendidoTouch(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger,
                                                                  DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_PRODUTO.AsInteger,
                                                                  vItemComplemento);
    DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM_COMPL.Refresh;

    PintarGrid('PRODUTO VENDIDO');
    PintarGrid('COMPLEMENTO VENDIDO');
    // Atualizo o valor vendido
    UClassOrcamento.CalcularOrcamento;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOrcamento.fdqryTB_ORCAMENTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManBalcaoTouchAuto.AbrirFormularioModoPreparoTouch;
begin
  try
    ParametroAbertura.pInteger01 := DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger;
    ParametroAbertura.pInteger02 := DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_SEQUENCIAL.AsInteger;
    ParametroAbertura.pInteger03 := DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_PRODUTO.AsInteger;
    frmManBalcaoModoPreparoTouch := TfrmManBalcaoModoPreparoTouch.Create(Self, 'A', ParametroAbertura);
    frmManBalcaoModoPreparoTouch.ShowModal;
  finally
    frmManBalcaoModoPreparoTouch.Release;
  end;
end;

procedure TfrmManBalcaoTouchAuto.AbrirFormularioPesquisaProduto;
begin
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassProduto.RetornarQueryPesquisa(True, True, True, True), 960, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Produtos';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        UClassOrcamento.AbrirQueryListaProdutoTouch(DMProduto.fdqryPESQUISA_PRODUTOPRD_GRUPO.AsInteger,
                                                    DMProduto.fdqryPESQUISA_PRODUTOPRD_ID.AsInteger);
        dbctrlgrdCategoriaProdutosClick(Self);
      end;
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

procedure TfrmManBalcaoTouchAuto.AbrirFormularioProdutosDiversos;
begin
  try
    frmManProdutosDiversosTouch := TfrmManProdutosDiversosTouch.Create(Self, '', ParametroAbertura);
    frmManProdutosDiversosTouch.ShowModal;
  finally
    frmManProdutosDiversosTouch.Release;
  end;
end;

procedure TfrmManBalcaoTouchAuto.AbrirTelaFinalizarOrcamento;
var
  vTroco: Currency; // Guardar valor do troco para mostrar na tela
  vFechar: Boolean;
begin
  //Mostra o formulario de finalização
  FrmFinalizaOrcamentoAuto := TFrmFinalizaOrcamentoAuto.Create(Owner);
  try
    // Abre tela para finalizar Cupom
    if (FrmFinalizaOrcamentoAuto.ShowModal = mrOk) then
    begin
      // Finalizar
      try
        UClassOrcamento.FinalizarCadastro('CON', Acao);

        PodeFechar := True;
        Self.Close;
      except
        on E : Exception do
        begin
          MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOrcamento.fdqryTB_ORCAMENTO), mtWarning, [mbOK], 0);
        end;
      end;
    end
    else
    begin
      AjustarControlesTela('SHOW');
    end;
  finally
    FrmFinalizaOrcamentoAuto.Release;
  end;
end;

procedure TfrmManBalcaoTouchAuto.AbrirVendaComCliente;
begin
  if ((Acao = 'I') or (Acao = 'A')) then
  begin
    try
      UClassOrcamento.AbrirQueryPesquisaCliente((DMOrcamento.fdqryTB_ECFECF_TIPO_CONSULTA.AsString = 'S'));
      // Abre tela para finalizar Cupom
      if (FrmOrcamentoPesquisaCliente.ShowModal = mrOk) then
      begin
        //Pego o codigo do cliente
        DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsInteger := DMOrcamento.fdqryPESQUISA_CLIENTECLI_ID.AsInteger;
      end;
    finally
      UClassOrcamento.FecharQueryPesquisaCliente;
    end;
  end;
end;

procedure TfrmManBalcaoTouchAuto.ACBrTEFD1AguardaResp(Arquivo: string;
    SegundosTimeOut: Integer; var Interromper: Boolean);
var
  Msg : String ;
begin
  if FCanceladoPeloOperador then
  begin
    FCanceladoPeloOperador := False;
    Interromper := True ;
    Exit;
  end;

  Msg := '' ;
  if (ACBrTEFD1.GPAtual in [gpCliSiTef, gpVeSPague, gpPayGoWeb]) then   // É TEF dedicado ?
   begin
     if (Arquivo = '23') and ACBrTEFD1.TecladoBloqueado then  // Está aguardando Pin-Pad ?
     begin
       // Desbloqueia o Teclado
       ACBrTEFD1.BloquearMouseTeclado(False);
       // Ajusta Interface para Espera do TEF, com opçao de cancelamento pelo Operador
       StatusVenda := 'AguardandoTEF';

       Msg := 'Aguardando Resposta do Pinpad.  Pressione <ESC> para Cancelar';
       FCanceladoPeloOperador := False;
     end;
   end
  else if FTempoDeEspera <> SegundosTimeOut then
  begin
     Msg := 'Aguardando: '+Arquivo+' '+IntToStr(SegundosTimeOut) ;
     FTempoDeEspera := SegundosTimeOut;
  end;

  if Msg <> '' then
    AdicionarLinhaLog(Msg);

  Application.ProcessMessages;
end;

procedure TfrmManBalcaoTouchAuto.ACBrTEFD1ComandaECF(Operacao:
    TACBrTEFDOperacaoECF; Resp: TACBrTEFDResp; var RetornoECF: Integer);
  procedure PularLinhasECortar;
  begin
    AdicionarLinhaImpressao('</pular_linhas>');
    AdicionarLinhaImpressao('</corte>');
  end;

begin
  AdicionarLinhaLog('ACBrTEFD1ComandaECF: '+GetEnumName( TypeInfo(TACBrTEFDOperacaoECF), integer(Operacao) ));

  try
    case Operacao of
      opeAbreGerencial:
        AdicionarLinhaImpressao('</zera>');

      opeSubTotalizaCupom:
      begin
        if StatusVenda = 'Iniciada' then
          StatusVenda := 'EmPagamento';
      end;

      opeCancelaCupom:
        begin
          AdicionarLinhaImpressao('Está chamando cancela cupom');
        end;

      //opeFechaCupom:
        //FinalizarVenda;

      //opePulaLinhas:
        // PularLinhasECortar;

      opeFechaGerencial, opeFechaVinculado:
      begin
        PularLinhasECortar;
        if StatusVenda = 'OperacaoTEF' then
          StatusVenda := 'Finalizada';
      end;
    end;

    RetornoECF := 1 ;
  except
    RetornoECF := 0 ;
  end;
end;

procedure TfrmManBalcaoTouchAuto.ACBrTEFD1ComandaECFAbreVinculado(COO,
    IndiceECF: string; Valor: Double; var RetornoECF: Integer);
begin
  AdicionarLinhaLog( 'ACBrTEFD1ComandaECFAbreVinculado, COO:'+COO+
     ' IndiceECF: '+IndiceECF+' Valor: '+FormatFloatBr(Valor) ) ;
  AdicionarLinhaImpressao('</zera>');
  AdicionarLinhaImpressao('</linha_dupla>');
  RetornoECF := 1;
end;

procedure TfrmManBalcaoTouchAuto.ACBrTEFD1ComandaECFImprimeVia(TipoRelatorio:
    TACBrTEFDTipoRelatorio; Via: Integer; ImagemComprovante: TStringList; var
    RetornoECF: Integer);
begin
  AdicionarLinhaLog( 'ACBrTEFD1ComandaECFImprimeVia: '+IntToStr(Via) );
  AdicionarLinhaImpressao( ImagemComprovante.Text );
  RetornoECF := 1 ;
end;

procedure TfrmManBalcaoTouchAuto.ACBrTEFD1ExibeMsg(Operacao:
    TACBrTEFDOperacaoMensagem; Mensagem: string; var AModalResult:
    TModalResult);
var
   Fim : TDateTime;
   OldMensagem : String;
begin
  case Operacao of
    opmOK:
      begin
        if ACBrTEFD1.GPAtual = gpPayGoWeb then
          PayGoWebExibeMensagem( Mensagem, tmOperador, CMilissegundosMensagem)
        else
          AModalResult := MessageDlg( Mensagem, mtInformation, [mbOK], 0);
      end;

    opmYesNo:
       AModalResult := MessageDlg( Mensagem, mtConfirmation, [mbYes, mbNo], 0);

    opmExibirMsgOperador:
      MensagemTEF(Mensagem,'') ;

    opmRemoverMsgOperador:
      MensagemTEF(' ','') ;

    opmExibirMsgCliente:
      MensagemTEF('', Mensagem) ;

    opmRemoverMsgCliente:
      MensagemTEF('', ' ') ;

    opmDestaqueVia:
      begin
        // Ivan OldMensagem := lMensagemOperador.Caption;
        try
          { Aguardando 3 segundos }
          Fim := IncSecond(now, 3)  ;
          repeat
            MensagemTEF(Mensagem + ' ' + IntToStr(SecondsBetween(Fim,now)), '');
            Sleep(200) ;
          until (now > Fim) ;
        finally
          MensagemTEF(OldMensagem, '');
        end;
      end;
  end;
end;

procedure TfrmManBalcaoTouchAuto.ACBrTEFD1InfoECF(Operacao: TACBrTEFDInfoECF;
    var RetornoECF: string);
begin
  case Operacao of
    ineSubTotal :
      RetornoECF := FloatToStr( TotalVenda ) ;

    ineTotalAPagar :
      begin
        // ACBrTEFD1.RespostasPendentes.TotalPago  deve ser subtraido, pois ACBrTEFD já subtrai o total dos pagamentos em TEF internamente
        RetornoECF := FloatToStr( RoundTo(TotalPago - ACBrTEFD1.RespostasPendentes.TotalPago, -2) );
      end;

    ineEstadoECF :
      begin
        (*
          "L" - Livre
          "V" - Venda de Itens
          "P" - Pagamento (ou SubTotal efetuado)
          "C" ou "R" - CDC ou Cupom Vinculado
          "G" ou "R" - Relatório Gerencial
          "N" - Recebimento Não Fiscal
          "O" - Outro
         *)
        if StatusVenda = 'Iniciada' then RetornoECF := 'V'
          else if StatusVenda = 'EmPagamento' then RetornoECF := 'P'
          else if StatusVenda = 'NaoFiscal' then RetornoECF := 'N'
          else if ((StatusVenda = 'Livre') or (StatusVenda = 'Finalizada') or (StatusVenda = 'Cancelada') or
                   (StatusVenda = 'AguardandoTEF') or (StatusVenda = 'OperacaoTEF')) then RetornoECF := 'L'
          else RetornoECF := 'O' ;
       end;
  end;
end;

procedure TfrmManBalcaoTouchAuto.ACBrTEFD1PayGoWebAguardaPinPad(OperacaoPinPad:
    TACBrTEFPGWebAPIOperacaoPinPad; var Cancelar: Boolean);
begin
  AdicionarLinhaLog( 'PayGoWebAguardaPinPad: '+
                     GetEnumName(TypeInfo(TACBrTEFPGWebAPIOperacaoPinPad), integer(OperacaoPinPad) ) );

  if FCanceladoPeloOperador then
  begin
    FCanceladoPeloOperador := False;
    Cancelar := True ;
  end
  else if (StatusVenda <> 'AguardandoTEF') then
  begin
    StatusVenda := 'AguardandoTEF';   // Liga Botão que permite cancelar
    FCanceladoPeloOperador := False;
  end;

  Application.ProcessMessages;
end;

procedure TfrmManBalcaoTouchAuto.ACBrTEFD1PayGoWebAvaliarTransacaoPendente(var
    Status: LongWord; const Mensagem: string; Resp: TACBrTEFDResp);
var
  MR: TModalResult;
begin
  // Opção 1: Confirmando todas as transações pendentes...
  // Status := PWCNF_CNF_MANU_AUT;

  // Opção 2: Perguntando ao Operador, o que fazer com a transação pendente

  // Aqui você pode Confirmar ou Cancelar as transações pendentes de acordo com a sua lógica
  // Ou ainda, fazer uma pergunta ao usuário, como nesse exemplo...
  // Veja os valores possíveis, para "Status", em ACBrTEFPayGoWebComum.pas, procure por: "PWCNF_"


  MR := mrYes;
  ACBrTEFD1ExibeMsg( opmYesNo, Mensagem + sLineBreak + sLineBreak + 'Confirmar ?', MR);

  if (MR = mrNo) then
    Status := PWCNF_REV_MANU_AUT
  else
  begin
    // Imprimindo comrovante pendente //
    AdicionarLinhaImpressao( Resp.ImagemComprovante1aVia.Text );
    AdicionarLinhaImpressao('</pular_linhas>');
    AdicionarLinhaImpressao('</corte>');
    AdicionarLinhaImpressao( Resp.ImagemComprovante2aVia.Text );
    AdicionarLinhaImpressao('</pular_linhas>');
    AdicionarLinhaImpressao('</corte>');

    Status := PWCNF_CNF_MANU_AUT;
  end;
end;

procedure TfrmManBalcaoTouchAuto.ACBrTEFD1PayGoWebExibeMensagem(Mensagem:
    string; Terminal: TACBrTEFPGWebAPITerminalMensagem; MilissegundosExibicao:
    Integer);
var
  FormExibeMensagem: TFormExibeMensagem;
begin
  if (Mensagem = '') then
  begin
    if (Terminal in [tmCliente, tmTodas]) then
      MensagemTEF('',' ') ;
    if (Terminal in [tmOperador, tmTodas]) then
      MensagemTEF(' ','') ;
  end

  else if MilissegundosExibicao >= 0 then
  begin
    FormExibeMensagem := TFormExibeMensagem.Create(Self);
    try
      FormExibeMensagem.Mensagem := Mensagem;
      FormExibeMensagem.TempoEspera := MilissegundosExibicao;
      FormExibeMensagem.ShowModal;
    finally
      FormExibeMensagem.Free;
    end;
  end

  else
  begin
    if (Terminal in [tmCliente, tmTodas]) then
      MensagemTEF('',Mensagem) ;
    if (Terminal in [tmOperador, tmTodas]) then
      MensagemTEF(Mensagem,'') ;
  end;
end;

procedure TfrmManBalcaoTouchAuto.ACBrTEFD1PayGoWebExibeMenu(Titulo: string;
    Opcoes: TStringList; var ItemSelecionado: Integer; var Cancelado: Boolean);
var
  MR: TModalResult ;
  FormMenuTEF : TFormMenuTEF;
begin
  AdicionarLinhaLog( 'PayGoWebExibeMenu: '+Titulo + sLineBreak + Opcoes.Text );
  if Opcoes.Count < 1 then
  begin
    Cancelado := True;
    Exit;
  end;

  FormMenuTEF := TFormMenuTEF.Create(self);
  try
    FormMenuTEF.Titulo := Titulo;
    FormMenuTEF.Opcoes := Opcoes;
    FormMenuTEF.btVoltar.Visible := False;  // PayGoWeb não suporta Voltar
    FormMenuTEF.UsaTeclasDeAtalho := (copy(Opcoes[0],1,4) = '1 - ');
    FormMenuTEF.ItemSelecionado := ItemSelecionado;

    MR := FormMenuTEF.ShowModal ;

    if (MR = mrOK) then
      ItemSelecionado := FormMenuTEF.ItemSelecionado
    else
      Cancelado := True;
  finally
    FormMenuTEF.Free;
  end;
end;

procedure TfrmManBalcaoTouchAuto.ACBrTEFD1PayGoWebObtemCampo(DefinicaoCampo:
    TACBrTEFPGWebAPIDefinicaoCampo; var Resposta: string; var Validado,
    Cancelado: Boolean);
var
  MR: TModalResult ;
  FormObtemCampo: TFormObtemCampo;
begin
  AdicionarLinhaLog( 'PayGoWebObtemCampo: '+DefinicaoCampo.Titulo );

  { NOTA: Se DefinicaoCampo.ValidacaoDado = "pgvSenhaLojista"
          Você deve chamar a Tela de Senha do seu sistema, e retornar o NOME do
          Operador, NUNCA a Senha digitada

  if (DefinicaoCampo.ValidacaoDado = pgvSenhaLojista) then
  begin
    Validado := True;
    Cancelado := False;
    Resposta := fOperador;
    Exit;
  end;
  }

  FormObtemCampo := TFormObtemCampo.Create(self);
  try
    FormObtemCampo.Titulo := DefinicaoCampo.Titulo;
    FormObtemCampo.TamanhoMaximo := DefinicaoCampo.TamanhoMaximo;
    FormObtemCampo.TamanhoMinimo := DefinicaoCampo.TamanhoMinimo;
    FormObtemCampo.Resposta := DefinicaoCampo.ValorInicial;
    FormObtemCampo.Ocultar := DefinicaoCampo.OcultarDadosDigitados;
    FormObtemCampo.Mascara := DefinicaoCampo.MascaraDeCaptura;
    FormObtemCampo.btVoltar.Visible := False;  // PayGoWeb não suporta Voltar;

    if (pos('R$', DefinicaoCampo.MascaraDeCaptura) > 0) or
       (pos('@.@@@,@@', DefinicaoCampo.MascaraDeCaptura) > 0) or
       (pos('@@@@@@,@@', DefinicaoCampo.MascaraDeCaptura) > 0) then
      FormObtemCampo.TipoCampo := tcoCurrency
    else
    begin
      case DefinicaoCampo.TiposEntradaPermitidos of
        pgApenasLeitura:
          FormObtemCampo.edtResposta.ReadOnly := True;
        pgtNumerico:
          if (pos('@,@@', DefinicaoCampo.MascaraDeCaptura) > 0) then
            FormObtemCampo.TipoCampo := tcoDecimal
          else
            FormObtemCampo.TipoCampo := tcoNumeric;
        pgtAlfabetico:
          FormObtemCampo.TipoCampo := tcoAlfa;
        pgtAlfaNum:
          FormObtemCampo.TipoCampo := tcoAlfaNum;
      else
        FormObtemCampo.TipoCampo := tcoString;
      end;
    end;

    MR := FormObtemCampo.ShowModal ;

    Cancelado := (MR <> mrOK) ;
    Resposta := FormObtemCampo.Resposta;

    if (FormObtemCampo.TipoCampo = tcoCurrency) then  // PayGoWeb não precisa de ponto decimal
      Resposta := OnlyNumber(Resposta);
  finally
    FormObtemCampo.Free;
  end;
end;

procedure TfrmManBalcaoTouchAuto.ActionDownExecute(Sender: TObject);
begin
  inherited;

  DMOrcamento.fdqryLISTA_GRUPO_TOUCH.Prior;
end;

procedure TfrmManBalcaoTouchAuto.ActionRightExecute(Sender: TObject);
begin
  inherited;
  PushCategorias;
end;

procedure TfrmManBalcaoTouchAuto.ActionUpExecute(Sender: TObject);
begin
  inherited;

  DMOrcamento.fdqryLISTA_GRUPO_TOUCH.Next;
end;

procedure TfrmManBalcaoTouchAuto.AjustarControlesTela(pSituacao: String);
var
  vArqImagem: string;
begin
  Self.WindowState := wsMaximized;

  pnlCategoria.Visible := True;
  pnlCategoriaProdutos.Visible := True;

  if (DMOrcamento.fdqryTB_ORCAMENTOORC_PLATAFORMA.AsInteger > 0) then
  begin
    if (DMOrcamento.fdqryLISTA_PLATAFORMA.RecordCount > 0) then
    begin
      //Produto a plataforma escolhida
      DMOrcamento.fdqryLISTA_PLATAFORMA.Locate('del_id', DMOrcamento.fdqryTB_ORCAMENTOORC_PLATAFORMA.AsInteger);
      Self.Caption := 'Usando a Plataforma: ' + DMOrcamento.fdqryLISTA_PLATAFORMADEL_NOME.AsString;
    end;
  end;

  // Abrir Query Touch
  UClassOrcamento.AbrirQueryListaTouch(ParametroAbertura.pString04);

  if (ParametroAbertura.pString04 <> EmptyStr) then
  begin
    UClassOrcamento.AbrirQueryListaProdutoTouch(StrToInt(ParametroAbertura.pString04),
                                                StrToInt(ParametroAbertura.pString05));
  end;

  //Carrega imagem sem foto
  vSemFoto := DMOrcamento.fdqryTB_ECFECF_CAMINHO_IMAGENS.AsString + '/SemFoto.Jpg';
  PintarGrid('PRODUTO VENDIDO');
  PintarGrid('COMPLEMENTO VENDIDO');

  pgcTouch.ActivePage := tsProdutos;
  tsDelivery.TabVisible := False;
  tsProdutos.TabVisible := True;
  btnTabelaPreco.Visible := (DMOrcamento.fdqryTB_ORCAMENTOORC_TABELA_PRECO.AsInteger = 0);

  if (ParametroAbertura.pString05 <> EmptyStr) then
    dbctrlgrdCategoriaProdutosClick(Self);

  tsProdutos.TabVisible := True;

  if ((DMOrcamento.fdqryTB_ECFECF_DELIVERY.AsString = 'S') and (Acao = 'V')) then
    pgcTouch.ActivePage := tsDelivery
  else
    pgcTouch.ActivePage := tsProdutos;

  dbctrlgrdCategoria.Enabled := True;
  dbctrlgrdCategoriaProdutos.Enabled := True;
  dbctrlgrdProdComplementoVend.Enabled := True;

  if ((Acao = 'A') or (Acao = 'I')) then
    dbctrlgrdCategoria.SetFocus;

  if (DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.RecordCount > 0) then
  begin
    //sE FOR DELIVERY LIBERA OS CONTROLES
    if (DMOrcamento.fdqryTB_ECFECF_DELIVERY.AsString = 'S') then
    begin
      tsDelivery.TabVisible := True;
      HabilitaDesabilitaDeivery('DADOS');

      edtProcTelefone.Enabled := False;
      dbcbbORC_TIPO_ENTREGA.Enabled := False;
      dbedtORC_TAXA_ENTREGA.Enabled := False;
      dbedtORC_CLIENTE.Enabled := False;

      btnIncluirCliente.Enabled := False;
      btnAlterarCliente.Enabled := False;
      btnIncluirTaxa.Enabled := False;
      btnAlterarTaxa.Enabled := False;

      CarregarDadosClienteDelivery;
      CarregarDadosEntregador;
      CarregarDadosTaxaEntrega;
      CarregarDadosTabelaPreco;

      UClassOrcamento.AbrirQueryListaProdutoComplementoVendidoTouch(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger,
                                                                    DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_PRODUTO.AsInteger,
                                                                    DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_SEQUENCIAL.AsInteger);
     DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM_COMPL.Refresh;

    end;
  end;

  if (pgcManutencao.ActivePage = tsProdutos) then
    ContinuarComprando
  else
  if (pgcManutencao.ActivePage = tsSacola) then
    MostrarSacola;
end;

procedure TfrmManBalcaoTouchAuto.btnAlterarClienteClick(Sender: TObject);
var
  vAberturaCliente: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsInteger > 0))then
    Exit;
  vAberturaCliente.pInteger01 := DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsInteger;
  try
    frmManClienteDelivery := TfrmManClienteDelivery.Create(Self, 'A', vAberturaCliente);
    frmManClienteDelivery.ShowModal;
  finally
    frmManClienteDelivery.Release;
  end;
  CarregarDadosClienteDelivery;
end;

procedure TfrmManBalcaoTouchAuto.btnAlterarColaboradorClick(Sender: TObject);
var
  vAberturaColaborador: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMOrcamento.fdqryTB_ORCAMENTOORC_ENTREGADOR.AsInteger > 0))then
    Exit;
  vAberturaColaborador.pInteger01 := DMOrcamento.fdqryTB_ORCAMENTOORC_ENTREGADOR.AsInteger;
  try
    FrmManColaborador := TFrmManColaborador.Create(Self, 'A', vAberturaColaborador);
    FrmManColaborador.ShowModal;
  finally
    FrmManColaborador.Release;
  end;
  CarregarDadosEntregador;
end;

procedure TfrmManBalcaoTouchAuto.btnAlterarTaxaClick(Sender: TObject);
var
  vAberturaTaxa: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMOrcamento.fdqryTB_ORCAMENTOORC_TAXA_ENTREGA.AsInteger > 0))then
    Exit;
  vAberturaTaxa.pInteger01 := DMOrcamento.fdqryTB_ORCAMENTOORC_TAXA_ENTREGA.AsInteger;
  try
    frmManTaxaEntrega := TfrmManTaxaEntrega.Create(Self, 'A', vAberturaTaxa);
    frmManTaxaEntrega.ShowModal;
  finally
    frmManTaxaEntrega.Release;
  end;
  CarregarDadosTaxaEntrega;
end;

procedure TfrmManBalcaoTouchAuto.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmManBalcaoTouchAuto.btnConfirmarClick(Sender: TObject);
var
  vOrcamentoImp: Integer;
begin
  inherited;
  try
    //Guardo o número para poder imprimir
    vOrcamentoImp := DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger;

    if (Acao = 'V') then
    begin
      //Salvo
      UClassOrcamento.FinalizarCadastro('CON', Acao);
      //Fecho formulario
      Self.Close;
    end
    else
    if (Acao = 'C') then
    begin
      if (Acao = 'C')and not(UClassOrcamento.VerificarPermissao('Cancelar Venda')) then
        exit;
      //Salvo
      UClassOrcamento.FinalizarCadastro('CON', Acao);
      //Fecho formulario
      Self.Close;
    end
    else
      AbrirTelaFinalizarOrcamento;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOrcamento.fdqryTB_ORCAMENTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManBalcaoTouchAuto.btnFinalizarClick(Sender: TObject);
begin
  btnConfirmarClick(Sender);
end;

procedure TfrmManBalcaoTouchAuto.btnIncluirClienteClick(Sender: TObject);
var
  vAberturaCliente: TParametro;
begin
  inherited;
  vAberturaCliente.pInteger01 := 0;
  vAberturaCliente.pString01 := edtProcTelefone.Text;
  try
    frmManClienteDelivery := TfrmManClienteDelivery.Create(Self, 'I', vAberturaCliente);
    frmManClienteDelivery.ShowModal;
  finally
    frmManClienteDelivery.Release;
  end;
  CarregarDadosClienteDelivery;
end;

procedure TfrmManBalcaoTouchAuto.btnIncluirColaboradorClick(Sender: TObject);
var
  vAberturaColaborador: TParametro;
begin
  inherited;
  vAberturaColaborador.pInteger01 := 0;
  try
    FrmManColaborador := TFrmManColaborador.Create(Self, 'I', vAberturaColaborador);
    FrmManColaborador.ShowModal;
  finally
    FrmManColaborador.Release;
  end;
end;

procedure TfrmManBalcaoTouchAuto.btnIncluirTaxaClick(Sender: TObject);
var
  vAberturaTaxa: TParametro;
begin
  inherited;
  vAberturaTaxa.pInteger01 := 0;
  try
    frmManTaxaEntrega := TfrmManTaxaEntrega.Create(Self, 'I', vAberturaTaxa);
    frmManTaxaEntrega.ShowModal;
  finally
    frmManTaxaEntrega.Release;
  end;
end;

procedure TfrmManBalcaoTouchAuto.btnProcurarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioPesquisaProduto;
end;

procedure TfrmManBalcaoTouchAuto.btnSacolaClick(Sender: TObject);
begin
  inherited;
  MostrarSacola;
end;

procedure TfrmManBalcaoTouchAuto.btnTabelaPrecoClick(Sender: TObject);
begin
  inherited;
  MostarTabelaPreco;
end;

procedure TfrmManBalcaoTouchAuto.btnTefAdmClick(Sender: TObject);
begin
  pgcManutencao.ActivePage := tsDadosPrincipais;
  panTEFADM.Visible := True;

  AtivarTEF;
  StatusVenda := 'Livre';
  AdicionarLinhaLog('- btAdministrativoClick');
  IniciarOperacao;
  StatusVenda := 'OperacaoTEF';
  ACBrTEFD1.ADM;

  try
    // Exemplo de como modificar a Operação Administrativa, padrão //
    //if (ACBrTEFD1.GPAtual = gpPayGoWeb) then
    //  ACBrTEFD1.TEFPayGoWeb.OperacaoADM := PWOPER_SALESUMMARY;
    ACBrTEFD1.ADM;
  finally
    StatusVenda := 'Finalizada';
    if (ACBrTEFD1.GPAtual = gpPayGoWeb) then
      ACBrTEFD1.TEFPayGoWeb.OperacaoADM := PWOPER_ADMIN;

    Desativar;
    Sleep(5000);
    panTEFADM.Visible := False;
  end;
end;

procedure TfrmManBalcaoTouchAuto.btnVenderClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioProdutosDiversos;
end;

procedure TfrmManBalcaoTouchAuto.btnVoltarClick(Sender: TObject);
begin
  inherited;
  ContinuarComprando;
end;

function TfrmManBalcaoTouchAuto.BuscaPesoBalanca(pProduto: Integer): Double;
var
  vObjProduto: TProduto;
  vPesoBal: string;
begin
  vPesoBal := EmptyStr;
  vObjProduto := UClassProduto.RetornarDadosProdutoFrenteFiscal(pProduto);
  if not(TGlobal.GetInstance.EmpTipoEmpresa = 'B') then
  begin
    if (((vObjProduto.PrdTipoProduto = 'B') and (vObjProduto.PrdUNVenda = 'KG')) or
       ((vObjProduto.PrdEspecial = 'S') and (vObjProduto.PrdUNVenda = 'KG')))
    then
    begin
      try
        ParametroAbertura.pInteger01 := pProduto;
        frmManPesoTouch := TfrmManPesoTouch.Create(Self, 'A', ParametroAbertura);
        if (frmManPesoTouch.ShowModal = mrOk) then
        begin
          vPesoBal := frmManPesoTouch.vPesoTouch;
          Result := StrToFloatDef(vPesoBal, 0);
        end;
      finally
        FreeAndNil(frmManPesoTouch);
      end;
    end
    else
      Result := 1;
  end;
end;

procedure TfrmManBalcaoTouchAuto.CarregarDadosClienteDelivery;
Var
  objCliente : TCliente;
begin
  edtRazaoSocial.Clear;
  edtEndereco.Clear;
  edtNumero.Clear;
  edtBairro.Clear;
  edtCep.Clear;
  edtCidade.Clear;
  edtUF.Clear;
  edtUF.Clear;
  edtComplemento.Clear;
  edtCelular.Clear;

  objCliente := TCliente.Create;
  try
    if (not (DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsInteger > 0)) then
      exit;
    //Carregando o objeto cliente;
    objCliente := UClassCliente.RetornarDadosCliente(DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsInteger);
    {Caso não encontrar CLIENTE para o ID informado}
    if (objCliente.CliId = 0) then
    begin
      MessageDlg('Não existe Cliente cadastrado para o ID informado', mtWarning, [mbOK], 0);
      dbedtORC_CLIENTE.Clear;
      dbedtORC_CLIENTE.SetFocus;
      Exit;
    end;

    //Carregando os campos
    edtRazaoSocial.Text    := objCliente.CliRSocialNome;
    edtEndereco.Text        := objCliente.CliEndereco;
    edtNumero.Text          := objCliente.CliNumero;
    edtBairro.Text          := objCliente.CliBairro;
    edtCep.Text             := objCliente.CliCep;
    edtCidade.Text          := objCliente.CliCidade.CidNome;
    edtUF.Text              := objCliente.CliCidade.CidUF;
    edtComplemento.Text     := objCliente.CliComplemento;
    edtCelular.Text         := objCliente.CliCelular;
  finally
    objCliente.Free;
  end;
end;

procedure TfrmManBalcaoTouchAuto.CarregarDadosEntregador;
var
  vColaborador : TColaborador;
begin
  if not(DMOrcamento.fdqryTB_ORCAMENTOORC_ENTREGADOR.AsInteger > 0) then
    Exit;
  vColaborador := UClassColaborador.RetornarDadosColaborador(DMOrcamento.fdqryTB_ORCAMENTOORC_ENTREGADOR.AsInteger);
  edtNomeColaborador.Text := vColaborador.ColNome;
  if (Acao = 'I') or (Acao = 'A') then
  begin
    if (vColaborador.ColId = 0) then
    begin
      DMOrcamento.fdqryTB_ORCAMENTOORC_ENTREGADOR.Clear;
      edtNomeColaborador.Clear;
      raise Exception.Create('Colaborador informado não existe.');
    end;
    if (vColaborador.ColStatus = 'I') then
    begin
      DMOrcamento.fdqryTB_ORCAMENTOORC_ENTREGADOR.Clear;
      edtNomeColaborador.Clear;
      raise Exception.Create('Colaborador INATIVO não pode ser informado.');
    end;
  end;
end;

procedure TfrmManBalcaoTouchAuto.CarregarDadosTabelaPreco;
begin
  // Carrego os dados da Tabela de Preço
  if (DMOrcamento.fdqryTB_ORCAMENTOORC_TABELA_PRECO.AsInteger > 0) then
  begin
    try
      vTabelaPreco := UClassTabelaPreco.RetornaDadosTabelaPreco(DMOrcamento.fdqryTB_ORCAMENTOORC_TABELA_PRECO.AsInteger);
      Self.Caption := 'Usando a Tabela de Preço: ' + vTabelaPreco.TbpDescricao;
      vDescontoExcedente := vTabelaPreco.TbpExcedente;

      if ((Acao = 'A') or (Acao = 'I')) then
      begin
        if (DMOrcamento.fdqryTB_ECFECF_TIPO_CALC_COMISSAO.AsString = 'S') then
        begin
          DMOrcamento.fdqryTB_ORCAMENTOORC_PERC_COMISSAO.AsCurrency := vTabelaPreco.TbpComissao;
          DMOrcamento.fdqryTB_ORCAMENTOORC_PERC_COMISSAO_SUP.AsCurrency := vTabelaPreco.TbpComissaoSup;
        end;
      end;
    finally
      FreeAndNil(vTabelaPreco);
    end;
  end;
end;

procedure TfrmManBalcaoTouchAuto.CarregarDadosTaxaEntrega;
var
  vTaxaEntrega : TTaxaEntrega;
begin
  edtDescricaoTaxa.Clear;
  if not(DMOrcamento.fdqryTB_ORCAMENTOORC_TAXA_ENTREGA.AsInteger > 0) then
    Exit;

  if (Acao = 'I') or (Acao = 'A') then
    DMOrcamento.fdqryTB_ORCAMENTOORC_VLR_TAXA_ENTRGA.AsCurrency := 0;

  vTaxaEntrega := UClassTaxaEntrega.RetornaDadosTaxaEntrega(DMOrcamento.fdqryTB_ORCAMENTOORC_TAXA_ENTREGA.AsInteger);

  edtDescricaoTaxa.Text := vTaxaEntrega.TxeDescricao;

  if (Acao = 'I') or (Acao = 'A') then
    DMOrcamento.fdqryTB_ORCAMENTOORC_VLR_TAXA_ENTRGA.AsCurrency := vTaxaEntrega.TxeValor;

  if (Acao = 'I') or (Acao = 'A') then
  begin
    if (vTaxaEntrega.TxeId = 0) then
    begin
      DMOrcamento.fdqryTB_ORCAMENTOORC_TAXA_ENTREGA.Clear;
      edtNomeColaborador.Clear;
      DMOrcamento.fdqryTB_ORCAMENTOORC_VLR_TAXA_ENTRGA.AsCurrency := 0;
      raise Exception.Create('Taxa Entrega informada não existe.');
    end;
    if (vTaxaEntrega.TxeStatus = 'I') then
    begin
      DMOrcamento.fdqryTB_ORCAMENTOORC_TAXA_ENTREGA.Clear;
      edtDescricaoTaxa.Clear;
      DMOrcamento.fdqryTB_ORCAMENTOORC_VLR_TAXA_ENTRGA.AsCurrency := 0;
      raise Exception.Create('Taxa Entrega INATIVO não pode ser informado.');
    end;
  end;
end;

procedure TfrmManBalcaoTouchAuto.ConfigurarTelaTouch;
var
  ArqINI: string;
  ArquivoINI : TIniFile;
  vColunaCategoria, vLinhaCategoria, vColunaProduto, vLinhaProduto: String;
begin
  inherited;
  vColunaCategoria := EmptyStr;
  vLinhaCategoria := EmptyStr;
  vColunaProduto := EmptyStr;
  vLinhaProduto := EmptyStr;

  try
    if (DMOrcamento.fdqryTB_ECFECF_DELIVERY.AsString = 'S') then
      ArqINI := ExtractFilePath(Application.ExeName) + 'ECF\' + TGlobal.GetInstance.EmpCnpj + '\ConfiguraDEL.Ini'
    else
      ArqINI := ExtractFilePath(Application.ExeName) + 'ECF\' + TGlobal.GetInstance.EmpCnpj + '\ConfiguraORC.Ini';

    ArquivoINI := TIniFile.Create(ArqINI);

    try
      vColunaCategoria := ArquivoINI.ReadString('TOUCH', 'COLUNA_CATEGORIA', vColunaCategoria);
      vLinhaCategoria := ArquivoINI.ReadString('TOUCH', 'LINHA_CATEGORIA', vLinhaCategoria);

      vColunaProduto := ArquivoINI.ReadString('TOUCH', 'COLUNA_PRODUTO', vColunaProduto);
      vLinhaProduto := ArquivoINI.ReadString('TOUCH', 'LINHA_PRODUTO', vLinhaProduto);


      if not(Trim(vColunaCategoria) = EmptyStr) then
        dbctrlgrdCategoria.ColCount := StrToIntDef(vColunaCategoria, 0);

      if not(Trim(vLinhaCategoria) = EmptyStr) then
        dbctrlgrdCategoria.RowCount := StrToIntDef(vLinhaCategoria, 0);

      if not(Trim(vColunaProduto) = EmptyStr) then
        dbctrlgrdCategoriaProdutos.ColCount := StrToIntDef(vColunaProduto, 0);

      if not(Trim(vLinhaProduto) = EmptyStr) then
        dbctrlgrdCategoriaProdutos.RowCount := StrToIntDef(vLinhaProduto, 0);

      dbctrlgrdCategoria.Refresh;
      dbctrlgrdCategoriaProdutos.Refresh;
    finally
      ArquivoINI.Free;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOrcamento.fdqryTB_ECF), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TfrmManBalcaoTouchAuto.ContinuarComprando;
begin
  pgcManutencao.ActivePage := tsDadosPrincipais;
  dbnvgListaProduto.Visible := False;
  btnFinalizar.Visible := False;
  btnSacola.Visible := False;
  btnVoltar.Visible := False;
  btnCancelar.Visible := False;

  btnSacola.Visible := True;
  btnFinalizar.Visible := True;
  dbnvgListaProduto.Visible := True;

  btnVoltar.Visible := False;
  btnCancelar.Visible := True;
end;

procedure TfrmManBalcaoTouchAuto.cxdblblOCOM_STATUSClick(Sender: TObject);
begin
  inherited;
  dbctrlgrdProdComplementoVendClick(Sender);
end;

procedure TfrmManBalcaoTouchAuto.cxgrdbtblvwCadastroDBTableView1DblClick(
  Sender: TObject);
begin
  inherited;
//  HabilitaDesabilitaDeivery('DADOS');
//  ProcurarClienteDelivery;
//  dbedtORC_ENTREGADOR.SetFocus;
  keybd_event(VK_RETURN, 0, 0, 0);
end;

procedure TfrmManBalcaoTouchAuto.cxgrdbtblvwCadastroDBTableView1KeyDown(
  Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) then
  begin
    HabilitaDesabilitaDeivery('DADOS');
    ProcurarClienteDelivery;

    if ((dbedtORC_ENTREGADOR.Text <> EmptyStr) and
        (dbcbbORC_TIPO_ENTREGA.Text <> EmptyStr) and
        (dbedtORC_TAXA_ENTREGA.Text <> EmptyStr))
    then
    begin
      if (DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsString = EmptyStr) then
        dbedtORC_CLIENTE.SetFocus
      else
        PodeLiberarVenda;
    end
    else
    begin
      if (dbedtORC_ENTREGADOR.Text = EmptyStr) then
        dbedtORC_ENTREGADOR.SetFocus
      else
      if (dbcbbORC_TIPO_ENTREGA.Text = EmptyStr) then
        dbcbbORC_TIPO_ENTREGA.SetFocus
      else
      if (dbedtORC_TAXA_ENTREGA.Text = EmptyStr) then
        dbedtORC_TAXA_ENTREGA.SetFocus;
    end;
  end;
//  else
//    dbedtORC_ENTREGADOR.SetFocus;
end;

procedure TfrmManBalcaoTouchAuto.dbctrlgrdProdComplementoVendClick(Sender: TObject);
begin
  inherited;
  if (DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM_COMPL.RecordCount > 0) then
  begin
    begin
      // Incluir Complemento
      UClassOrcamento.DeleteComplementoProdutoOrcamentoItemTouch;
      DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.Refresh;
      // Atualizo o valor vendido
      UClassOrcamento.CalcularOrcamento;
    end;
    DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM_COMPL.Refresh;
    dbctrlgrdProdVendidos.Refresh;
    dbctrlgrdProdComplementoVend.Refresh;
    PintarGrid('COMPLEMENTO VENDIDO');

    //Devolvo no painel salvo anteriormente
    dbctrlgrdProdVendidos.PanelIndex := vItemSelecionado;
  end;
end;

procedure TfrmManBalcaoTouchAuto.dbctrlgrdProdComplementoVendPaintPanel(
  DBCtrlGrid: TDBCtrlGrid; Index: Integer);
var
  vArqImagem: String;
begin
  inherited;
  if (DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM_COMPL.RecordCount > 0) then
  begin
    PintarGrid('COMPLEMENTO VENDIDO');

    vArqImagem := DMOrcamento.fdqryTB_ECFECF_CAMINHO_IMAGENS.AsString +
                  '\' +
                  DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM_COMPLCOM_FOTO.AsString;

    if FileExists(vArqImagem) then
      imgProdComplVendido.Picture.LoadFromFile(vArqImagem)
    else
      imgProdComplVendido.Picture.LoadFromFile(vSemFoto);
  end
  else
    imgProdComplVendido.Picture := nil;
end;

procedure TfrmManBalcaoTouchAuto.dbctrlgrdProdVendidosClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmManBalcaoTouchAuto.dbctrlgrdProdVendidosPaintPanel(DBCtrlGrid: TDBCtrlGrid;
  Index: Integer);
var
  vArqImagem: String;
begin
  inherited;
  if (DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.RecordCount > 0) then
  begin
    PintarGrid('PRODUTO VENDIDO');

    vArqImagem := DMOrcamento.fdqryTB_ECFECF_CAMINHO_IMAGENS.AsString +
                  '\' +
                  DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMPRD_FOTO.AsString;

    if FileExists(vArqImagem) then
      imgProdVendido.Picture.LoadFromFile(vArqImagem)
    else
      imgProdVendido.Picture.LoadFromFile(vSemFoto);

    lblProdVendido.Caption := EmptyStr;

    if not(DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_STATUS_CONTROLE.AsString = 'S') then
    begin
      lblProdVendido.Font.Color := clRed;
      lblProdVendido.Font.Style := lblProdVendido.Font.Style + [fsBold];
    end
    else
    begin
      lblProdVendido.Font.Color := clNavy;
      lblProdVendido.Font.Style := lblProdVendido.Font.Style - [fsBold];
    end;

    if not(DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMPRD_UTILIZAR_GRADE.AsString = 'S') then
    begin
      lblProdVendido.Caption := lblProdVendido.Caption +
                                Copy(DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMPRD_DESCRICAO.AsString, 1, 20) +
                                sLineBreak;

      if (Trim(DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMMDP_DESCRICAO.AsString) <> EmptyStr) then
         lblProdVendido.Caption := lblProdVendido.Caption +
                                   Copy('** ' + DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMMDP_DESCRICAO.AsString, 1, 20) +
                                   sLineBreak;

      lblProdVendido.Caption := lblProdVendido.Caption + 'R$ ' + FormatCurr('###0.00', DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_VALOR_TOTAL.AsCurrency) + sLineBreak;
      lblProdVendido.Caption := lblProdVendido.Caption +
                                'Seq: ' + FormatFloat('0000', DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_SEQUENCIAL.AsInteger) + sLineBreak +
                                'Qtde: ' + FormatCurr('###0.000', DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_QUANTIDADE.AsCurrency);
    end
    else
    begin
      lblProdVendido.Caption := lblProdVendido.Caption + Copy(DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMPRD_DESCRICAO.AsString, 1, 20) + sLineBreak;

      if (Trim(DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMGRA_DESCRICAO.AsString) <> EmptyStr) then
      begin
        lblProdVendido.Caption := lblProdVendido.Caption + Copy('** ' + DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMGRA_DESCRICAO.AsString, 1, 20);
        lblProdVendido.Caption := lblProdVendido.Caption + Copy(' - ' + DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMPRDGI_DESCRICAO.AsString, 1, 20) + sLineBreak;
      end;

      if (Trim(DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMMDP_DESCRICAO.AsString) <> EmptyStr) then
        lblProdVendido.Caption := lblProdVendido.Caption + Copy('** ' + DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMMDP_DESCRICAO.AsString, 1, 20) + sLineBreak;

      lblProdVendido.Caption := lblProdVendido.Caption + 'R$ ' + FormatCurr('###0.00', DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_VALOR_TOTAL.AsCurrency) + sLineBreak;
      lblProdVendido.Caption := lblProdVendido.Caption +
                                'Seq: ' + FormatFloat('0000', DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_SEQUENCIAL.AsInteger) + sLineBreak +
                                'Qtde: ' + FormatCurr('###0.000', DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_QUANTIDADE.AsCurrency);
    end;
  end
  else
    imgProdVendido.Picture := nil;
end;

procedure TfrmManBalcaoTouchAuto.dbctrlgrdPlataformaClick(Sender: TObject);
begin
  inherited;
  DMOrcamento.fdqryTB_ORCAMENTOORC_PLATAFORMA.AsInteger := DMOrcamento.fdqryLISTA_PLATAFORMADEL_ID.AsInteger;
  DMOrcamento.fdqryTB_ORCAMENTOORC_TABELA_PRECO_VALOR.AsCurrency := DMOrcamento.fdqryLISTA_PLATAFORMADEL_DESCONTO_ACRESCIMO.AsCurrency;
  DMOrcamento.fdqryTB_ORCAMENTOORC_TABELA_PRECO_TIPO.AsString := DMOrcamento.fdqryLISTA_PLATAFORMADEL_TIPO.AsString;
  AjustarControlesTela('SHOW');
end;

procedure TfrmManBalcaoTouchAuto.dbctrlgrdPlataformaEnter(Sender: TObject);
begin
  inherited;
  UClassOrcamento.AbrirQueryListaProdutoComplementoVendidoTouch(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger,
                                                                DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_PRODUTO.AsInteger,
                                                                DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_SEQUENCIAL.AsInteger);
  DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM_COMPL.Refresh;
end;

procedure TfrmManBalcaoTouchAuto.dbedtORC_CLIENTEButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassCliente.RetornaQueryPesquisa, 900, 600);
  FrmPesquisar.Caption := Self.Caption + 'Clientes';
  try
    if frmPesquisar.ShowModal = mrOk then
    begin
      DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsInteger := DMCliente.fdqryPESQUISA_CLIENTECLI_ID.AsInteger;
      CarregarDadosClienteDelivery;
      pgcTouch.ActivePage := tsDelivery;
      dbedtORC_ENTREGADOR.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassCliente.FecharQueryPesquisa;
  end;
end;

procedure TfrmManBalcaoTouchAuto.dbedtORC_CLIENTEExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosClienteDelivery;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManBalcaoTouchAuto.dbedtORC_CLIENTEKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) then
  begin
    if ((DMOrcamento.fdqryTB_ORCAMENTOORC_ENTREGADOR.AsInteger > 0) or
       (DMOrcamento.fdqryTB_ORCAMENTOORC_TAXA_ENTREGA.AsInteger > 0))
    then
    begin
      tsProdutos.TabVisible := True;
      dbctrlgrdCategoria.Enabled := True;
      dbctrlgrdCategoriaProdutos.Enabled := True;
      dbctrlgrdProdComplementoVend.Enabled := True;
      dbctrlgrdCategoria.SetFocus;
      pgcTouch.ActivePage := tsProdutos;
    end;
    Exit;
  end;
end;

procedure TfrmManBalcaoTouchAuto.dbedtORC_ENTREGADORButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassColaborador.RetornaQueryPesquisa(), 830, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Colaborador';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMOrcamento.fdqryTB_ORCAMENTOORC_ENTREGADOR.AsString := DMColaborador.fdqryPESQUISA_COLABORADORCOL_ID.AsString;
        CarregarDadosEntregador;
      end;
      dbedtORC_ENTREGADOR.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassColaborador.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManBalcaoTouchAuto.dbedtORC_ENTREGADORExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosEntregador;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TfrmManBalcaoTouchAuto.dbedtORC_ENTREGADORKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) then
  begin
    if (dbedtORC_ENTREGADOR.Text = EmptyStr) then
    begin
      MessageDlg('O campo obrigatório ENTREGADOR está em branco! - VERIFIQUE', mtError, [mbOK], 0);
      dbedtORC_ENTREGADOR.SetFocus;
      Exit;
    end;
    if (dbcbbORC_TIPO_ENTREGA.Text = EmptyStr) then
      dbcbbORC_TIPO_ENTREGA.SetFocus
    else
    if (dbedtORC_TAXA_ENTREGA.Text = EmptyStr) then
      dbedtORC_TAXA_ENTREGA.SetFocus
    else
      PushCategorias; // dbctrlgrdCategoriaClick(Self);
    Exit;
  end;
end;

procedure TfrmManBalcaoTouchAuto.dbedtORC_TAXA_ENTREGAButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassTaxaEntrega.RetornarQueryPesquisa(), 560, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Taxa de Entrega';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMOrcamento.fdqryTB_ORCAMENTOORC_TAXA_ENTREGA.AsString := DMTaxaEntrega.fdqryPESQUISA_TAXA_ENTREGATXE_ID.AsString;
        CarregarDadosTaxaEntrega;
      end;
      dbedtORC_TAXA_ENTREGA.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassColaborador.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManBalcaoTouchAuto.dbedtORC_TAXA_ENTREGAExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosTaxaEntrega;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TfrmManBalcaoTouchAuto.dbedtORC_TAXA_ENTREGAKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) then
  begin
    if (dbedtORC_TAXA_ENTREGA.Text = EmptyStr) then
    begin
      MessageDlg('O campo obrigatório TAXA DE ENTREGA está em branco! - VERIFIQUE', mtError, [mbOK], 0);
      dbedtORC_TAXA_ENTREGA.SetFocus;
      Exit;
    end;

    if (DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsString = EmptyStr) then
      dbedtORC_CLIENTE.SetFocus
    else
      PodeLiberarVenda;
    Exit;
  end;
end;

procedure TfrmManBalcaoTouchAuto.dbedtORC_VLR_TAXA_ENTRGAKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) then
  begin
    if (dbedtORC_TAXA_ENTREGA.Text = EmptyStr) then
    begin
      MessageDlg('O campo obrigatório TAXA DE ENTREGA está em branco! - VERIFIQUE', mtError, [mbOK], 0);
      dbedtORC_TAXA_ENTREGA.SetFocus;
      Exit;
    end;

    if (DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsString = EmptyStr) then
      dbedtORC_CLIENTE.SetFocus
    else
      PodeLiberarVenda;
    Exit;
  end;
end;

procedure TfrmManBalcaoTouchAuto.edtProcTelefoneKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((Key = VK_RETURN) and ((edtProcTelefone.Text <> EmptyStr) or (DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsInteger > 0))) then
  begin

    if (DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsInteger > 0) then
    begin
      UClassOrcamento.ProcurarTelefoneCadastro(edtProcTelefone.Text, True);
      dbedtORC_ENTREGADOR.SetFocus;
    end
    else
    if (DMOrcamento.fdqryPESQUISA_DELIVERY.RecordCount > 0) then
      cxgrdGridTelefone.SetFocus
    else
    begin
      btnIncluirCliente.Click;
      dbedtORC_ENTREGADOR.SetFocus;
    end;
    Exit;
  end
end;

procedure TfrmManBalcaoTouchAuto.edtProcTelefonePropertiesChange(Sender: TObject);
begin
  inherited;
  UClassOrcamento.ProcurarTelefoneCadastro(edtProcTelefone.Text, True);
  if (DMOrcamento.fdqryPESQUISA_DELIVERY.RecordCount > 0) then
    HabilitaDesabilitaDeivery('GRID')
  else
    HabilitaDesabilitaDeivery('DADOS');
end;

procedure TfrmManBalcaoTouchAuto.dbcbbORC_TIPO_ENTREGAKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) then
  begin
    if (dbcbbORC_TIPO_ENTREGA.Text = EmptyStr) then
    begin
      MessageDlg('O campo obrigatório TIPO ENTREGA está em branco! - VERIFIQUE', mtError, [mbOK], 0);
      dbcbbORC_TIPO_ENTREGA.SetFocus;
      Exit;
    end;
    dbedtORC_TAXA_ENTREGA.SetFocus;
    Exit;
  end;
end;

procedure TfrmManBalcaoTouchAuto.PushCategorias;
begin
  inherited;
  UClassOrcamento.AbrirQueryListaProdutoTouch(DMOrcamento.fdqryLISTA_GRUPO_TOUCHPGRU_ID.AsInteger);
  PintarGrid('PRODUTO');
  dbctrlgrdCategoriaProdutos.Refresh;
  dbctrlgrdCategoriaProdutos.SetFocus;
end;

procedure TfrmManBalcaoTouchAuto.dbctrlgrdCategoriaPaintPanel(
  DBCtrlGrid: TDBCtrlGrid; Index: Integer);
var
  vArqImagem: String;
begin
  inherited;
  if (DMOrcamento.fdqryLISTA_GRUPO_TOUCH.RecordCount > 0) then
  begin
    vArqImagem := DMOrcamento.fdqryTB_ECFECF_CAMINHO_IMAGENS.AsString +
                  '\' +
                  DMOrcamento.fdqryLISTA_GRUPO_TOUCHPGRU_FOTO.AsString;

    if FileExists(vArqImagem) then
      imgCategoria.Picture.LoadFromFile(vArqImagem)
    else
      imgCategoria.Picture.LoadFromFile(vSemFoto);
  end
  else
    imgCategoria.Picture := nil;
end;

procedure TfrmManBalcaoTouchAuto.dbctrlgrdCategoriaProdutosClick(Sender: TObject);
var
  vObjProduto: TProduto;
  objOrcUltimoItem : TOrcUltimoItem;
  vParteFracionada, vValorFracionado, vTabelaValor: Currency;
begin
  inherited;
  vTabelaValor := 0;
  ParametroAbertura.pString03 := EmptyStr;
  ParametroAbertura.pCurrency01 := 1;

  //Devolvo no painel salvo anteriormente
  dbctrlgrdProdVendidos.PanelIndex := 0;
  vItemSelecionado := 0;

  If (DMOrcamento.fdqryLISTA_PRODUTO_TOUCH.RecordCount > 0) then
  begin
    //Limpo a figura quando não tem
    imgProdComplVendido.Picture := nil;
    //Abro a query
    UClassOrcamento.AbrirQueryListaProdutoComplementoTouch(DMOrcamento.fdqryLISTA_PRODUTO_TOUCHPRD_ID.AsInteger);

    vObjProduto := UClassProduto.RetornarDadosProdutoFrenteFiscal(DMOrcamento.fdqryLISTA_PRODUTO_TOUCHPRD_ID.AsInteger);

    // Vender o Produto
    vObjProduto.PrdQtdeEstoque := BuscaPesoBalanca(DMOrcamento.fdqryLISTA_PRODUTO_TOUCHPRD_ID.AsInteger);

    if (DMOrcamento.fdqryTB_ORCAMENTOORC_TABELA_PRECO_VALOR.AsCurrency > 0) then
    begin
      vTabelaValor := TGlobal.GetInstance.Arredondar(((TGlobal.GetInstance.Arredondar(vObjProduto.PrdPrecoVenda, 4) * DMOrcamento.fdqryTB_ORCAMENTOORC_TABELA_PRECO_VALOR.AsCurrency) / 100), 2);
      if (DMOrcamento.fdqryTB_ORCAMENTOORC_TABELA_PRECO_TIPO.AsString = 'A') then
        vObjProduto.PrdPrecoVenda := vObjProduto.PrdPrecoVenda + vTabelaValor
      else
        vObjProduto.PrdPrecoVenda := vObjProduto.PrdPrecoVenda - vTabelaValor;
    end;

    if (vObjProduto.PrdQtdeEstoque = 0) then
      Exit;

    if not(DMOrcamento.fdqryLISTA_PRODUTO_TOUCHPRD_UTILIZAR_GRADE.AsString = 'S') then
    begin
      UClassOrcamento.IncluirOrcamentoItem(vObjProduto,
                                           vObjProduto.PrdQtdeEstoque,
                                           DMOrcamento.fdqryLISTA_PRODUTO_TOUCHPRD_ID.AsString);

      // Imprimir Item do Cupom na Tela
      DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.Refresh;

      //Abrir manutenção de complementos
//      if ((DMOrcamento.fdqryLISTA_PROD_COMPL_TOUCH_SEM.RecordCount + DMOrcamento.fdqryLISTA_PROD_COMPL_TOUCH_COM.RecordCount ) > 0) then
//        AbrirFormularioComplementoTouch
//      else
        AbrirFormularioLocalVendaTouch;

      //Atualiza Complementos
      UClassOrcamento.AbrirQueryListaProdutoComplementoVendidoTouch(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger,
                                                                    DMOrcamento.fdqryLISTA_PRODUTO_TOUCHPRD_ID.AsInteger,
                                                                    DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_SEQUENCIAL.AsInteger);
    end
    else
    begin
      //Verificar ultimo item vendido
      //Se é grade
      //Se a grade identificação é > 0
      //E sumarizar a quantidade
      vParteFracionada := UClassOrcamento.VerificaOrcUltimoItem(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger);

      objOrcUltimoItem := TOrcUltimoItem.Create;
      try
        vValorFracionado := Frac(vParteFracionada);

        if (vValorFracionado > 0) then
        begin
          objOrcUltimoItem := UClassOrcamento.RetornaDadosOrcUltimoItem(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger);

          if (objOrcUltimoItem.OrcItemProd > 0) then
          begin
            ParametroAbertura.pString03 := IntToStr(objOrcUltimoItem.OrcItemGrade);
            if (vValorFracionado > 0) then
              ParametroAbertura.pCurrency01 := vValorFracionado;
          end
          else
          begin
            ParametroAbertura.pString03 := EmptyStr;
          end;
        end;

      finally
        objOrcUltimoItem.Free;
      end;

      //Abrir manutenção de grade
      try
        ParametroAbertura.pString01 := DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsString;
        ParametroAbertura.pString02 := DMOrcamento.fdqryLISTA_PRODUTO_TOUCHPRD_ID.AsString;
        FrmManGradeTouch := TFrmManGradeTouch.Create(Self, 'A', ParametroAbertura);
        FrmManGradeTouch.ShowModal;
      finally
        FrmManGradeTouch.Release;
      end;

      //Verifico se é quebrado para inibir a parte dos grupos
      vParteFracionada := UClassOrcamento.VerificaOrcUltimoItem(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger);
      vValorFracionado := Frac(vParteFracionada);
      if (vValorFracionado > 0) then
      begin
        dbctrlgrdCategoria.Enabled := False;
        dbctrlgrdProdVendidos.Enabled := False;
        dbctrlgrdProdComplementoVend.Enabled := False;
      end
      else
      begin
        dbctrlgrdCategoria.Enabled := True;
        dbctrlgrdProdVendidos.Enabled := True;
        dbctrlgrdProdComplementoVend.Enabled := True;
      end;

      // Imprimir Item do Cupom na Tela
      DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.Refresh;

      //Abrir manutenção de complementos
//      if ((DMOrcamento.fdqryLISTA_PROD_COMPL_TOUCH_SEM.RecordCount + DMOrcamento.fdqryLISTA_PROD_COMPL_TOUCH_COM.RecordCount ) > 0) then
//        AbrirFormularioComplementoTouch;
//      //Atualiza Complementos
//      UClassOrcamento.AbrirQueryListaProdutoComplementoVendidoTouch(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger,
//                                                                    DMOrcamento.fdqryLISTA_PRODUTO_TOUCHPRD_ID.AsInteger,
//                                                                    DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_SEQUENCIAL.AsInteger);
    end;

    // Abrir Query Modo de Preparo
//    UClassOrcamento.AbrirQueryListaProdutoModoPreparo(DMOrcamento.fdqryLISTA_PRODUTO_TOUCHPRD_ID.AsInteger);
//
//    if (DMOrcamento.fdqryLISTA_PROD_MODO_PREP_TOUCH.RecordCount > 0) then
//    begin
//      //Abrir manutenção de grade
//      AbrirFormularioModoPreparoTouch;
//
//      // Imprimir Item do Cupom na Tela
//      DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.Refresh;
//    end;
//
    // Imprimir Complemento do Cupom na Tela
    DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM_COMPL.Refresh;
    DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.Refresh;
    PintarGrid('PRODUTO VENDIDO');
    PintarGrid('COMPLEMENTO VENDIDO');
    dbctrlgrdProdVendidos.Refresh;

    if (ParametroAbertura.pString05 <> EmptyStr) then
      keybd_event(VK_F12, 0, 0, 0);

    if (DMOrcamento.fdqryLISTA_PRODUTO_TOUCH.RecordCount > 0) then
    begin
      tsProdutos.TabVisible := True;
      pgcTouch.ActivePage := tsProdutos;
      AbrirFormularioManutencao;
    end;

    // Atualizo o valor vendido
    UClassOrcamento.CalcularOrcamento;
  end;
end;

procedure TfrmManBalcaoTouchAuto.dbctrlgrdCategoriaProdutosPaintPanel(
  DBCtrlGrid: TDBCtrlGrid; Index: Integer);
var
  vArqImagem: String;
begin
  inherited;
  if (DMOrcamento.fdqryLISTA_PRODUTO_TOUCH.RecordCount > 0) then
  begin
    vArqImagem := DMOrcamento.fdqryTB_ECFECF_CAMINHO_IMAGENS.AsString +
                  '\' +
                  DMOrcamento.fdqryLISTA_PRODUTO_TOUCHPRD_FOTO.AsString;

    if FileExists(vArqImagem) then
      imgCategoriaProduto.Picture.LoadFromFile(vArqImagem)
    else
      imgCategoriaProduto.Picture.LoadFromFile(vSemFoto);

    PintarGrid('COMPLEMENTO VENDIDO');
  end
  else
    imgCategoriaProduto.Picture := nil;
end;

procedure TfrmManBalcaoTouchAuto.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  FecharQueryListaTouch;
  //Destroi a pesquisa do cliente
  FreeAndNil(FrmOrcamentoPesquisaCliente);
end;

procedure TfrmManBalcaoTouchAuto.FormCreate(Sender: TObject);
begin
  inherited;
  // Abrir Tela Pesquisa Cliente
  Application.CreateForm(TFrmOrcamentoPesquisaCliente, FrmOrcamentoPesquisaCliente);

  // TEF
  try
    Ativar;
  finally
    Desativar;
  end;
end;

procedure TfrmManBalcaoTouchAuto.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Key = VK_INSERT) then
  begin
    if DMOrcamento.fdqryTB_ECFECF_CONTROLA_COMANDA.AsString = 'S' then
      btnCancelarClick(Sender);
  end
//  else
//  if (Key = VK_F12) then
//  begin
//    btnConfirmarClick(Self);
//    Exit;
//  end
  else
  if (Key = VK_F9) then
  begin
    btnVenderClick(Self);
    Exit;
  end
  else
  if (Key = VK_F4) then
  begin
    btnProcurarClick(Self);
    Exit;
  end
  else
  if (Key = VK_F8) then
  begin
    AbrirVendaComCliente;
    CarregarDadosClienteDelivery;
    exit;
  end;

  //Tecla [CTRL+T] - Tabela de preço
  if ((Shift = [ssCtrl]) and (Key = Ord('T'))) and ((Acao = 'I') or (Acao = 'A'))then
  begin
    MostarTabelaPreco;
    Exit;
  end;
end;

procedure TfrmManBalcaoTouchAuto.FormShow(Sender: TObject);
begin
  inherited;
  try
    ParametroAbertura.pInteger02 := 0;
    ParametroAbertura.pInteger04 := 0;

    UClassOrcamento.IniciarCadastroTouch(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger;
    AjustarControlesTela('SHOW');
    ConfigurarTelaTouch;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOrcamento.fdqryTB_ORCAMENTO), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TfrmManBalcaoTouchAuto.HabilitaDesabilitaDeivery(pMostra: string);
begin
  if (pMostra = 'DADOS') then
  begin
    pnlDadosCliente.Align := alClient;
    pnlGridTelefone.Visible := False;
    pnlDadosCliente.Visible := True;
  end
  else
  if (pMostra = 'GRID') then
  begin
    pnlGridTelefone.Align := alClient;
    pnlGridTelefone.Visible := True;
    pnlDadosCliente.Visible := False;
  end;
end;

procedure TfrmManBalcaoTouchAuto.imgCategoriaProdutoClick(Sender: TObject);
begin
  inherited;
  dbctrlgrdCategoriaProdutosClick(Self);
end;

procedure TfrmManBalcaoTouchAuto.imgPlataformaClick(Sender: TObject);
begin
  inherited;
  dbctrlgrdPlataformaClick(Self);
end;

procedure TfrmManBalcaoTouchAuto.imgProdComplVendidoClick(Sender: TObject);
begin
  inherited;
  dbctrlgrdProdComplementoVendClick(Self);
end;

procedure TfrmManBalcaoTouchAuto.imgProdVendidoClick(Sender: TObject);
begin
  inherited;
  dbctrlgrdProdVendidosClick(Self);
end;

procedure TfrmManBalcaoTouchAuto.lblProdVendidoClick(Sender: TObject);
begin
  inherited;
  dbctrlgrdProdVendidosClick(Self);
end;

procedure TfrmManBalcaoTouchAuto.MostarTabelaPreco;
begin
  if (DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.RecordCount = 0) then
  begin
    try
      FrmPesquisar := TFrmPesquisar.Create(Self, UClassTabelaPreco.RetornarQueryPesquisa, 890, 600);
      try
        FrmPesquisar.Caption := FrmPesquisar.Caption + 'Tabela de Preço';
        if (FrmPesquisar.ShowModal = mrOk) then
        begin
          DMOrcamento.fdqryTB_ORCAMENTOORC_TABELA_PRECO.AsInteger := DMTabelaPreco.fdqryPESQUISA_TABELA_PRECOTBP_ID.AsInteger;
          DMOrcamento.fdqryTB_ORCAMENTOORC_TABELA_PRECO_TIPO.AsString := DMTabelaPreco.fdqryPESQUISA_TABELA_PRECOTBP_TIPO.AsString;
          DMOrcamento.fdqryTB_ORCAMENTOORC_TABELA_PRECO_VALOR.AsCurrency := DMTabelaPreco.fdqryPESQUISA_TABELA_PRECOTBP_DESCONTO_ACRESCIMO.AsCurrency;
          AjustarControlesTela('SHOW');
        end;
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
  end
  else
  begin
    MessageDlg('Delivery já contêm itens.', mtInformation, [mbOk], 0);
  end;
end;

procedure TfrmManBalcaoTouchAuto.MostrarSacola;
begin
  pgcManutencao.ActivePage := tsSacola;
  dbnvgListaProduto.Visible := False;
  btnFinalizar.Visible := True;
  btnSacola.Visible := False;
  btnVoltar.Visible := True;
  btnCancelar.Visible := False;
end;

procedure TfrmManBalcaoTouchAuto.pgcManutencaoChange(Sender: TObject);
begin
  inherited;
  if (pgcManutencao.ActivePage = tsDadosPrincipais) then
    ContinuarComprando
  else
  if (pgcManutencao.ActivePage = tsSacola) then
    MostrarSacola;
end;

procedure TfrmManBalcaoTouchAuto.pgcTouchChange(Sender: TObject);
begin
  inherited;
  if (pgcTouch.ActivePage = tsDelivery) then
  begin
    if (DMOrcamento.fdqryLISTA_PRODUTO_TOUCH.RecordCount > 0) then
      dbedtORC_ENTREGADOR.SetFocus;
  end;
end;

procedure TfrmManBalcaoTouchAuto.PintarGrid(pTipo: string);
begin
  if (pTipo = 'PRODUTO') then
  begin
    if (DMOrcamento.fdqryLISTA_PRODUTO_TOUCH.RecordCount > 0) then
      dbctrlgrdCategoriaProdutos.SelectedColor := $00CAE4FF
    else
      dbctrlgrdCategoriaProdutos.SelectedColor := clBtnFace;
  end
  else
  if (pTipo = 'PRODUTO VENDIDO') then
  begin
    if (DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.RecordCount > 0) then
      dbctrlgrdProdVendidos.SelectedColor := $00CAE4FF
    else
    begin
      dbctrlgrdProdVendidos.SelectedColor := clBtnFace;
      lblProdVendido.Caption := EmptyStr;
    end;
  end
  else
  if (pTipo = 'COMPLEMENTO VENDIDO') then
  begin
    if (DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM_COMPL.RecordCount > 0) then
      dbctrlgrdProdComplementoVend.SelectedColor := $00CAE4FF
    else
      dbctrlgrdProdComplementoVend.SelectedColor := clBtnFace;
  end;
end;

procedure TfrmManBalcaoTouchAuto.PodeLiberarVenda;
begin
  dbctrlgrdCategoria.Enabled := True;
  dbctrlgrdCategoriaProdutos.Enabled := True;
  dbctrlgrdProdComplementoVend.Enabled := True;
  dbctrlgrdCategoria.SetFocus;
  PushCategorias; // dbctrlgrdCategoriaClick(Self);
end;

procedure TfrmManBalcaoTouchAuto.ProcurarClienteDelivery;
begin
  DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsInteger := DMOrcamento.fdqryPESQUISA_DELIVERYCLI_ID.AsInteger;
  CarregarDadosClienteDelivery;
end;

function TfrmManBalcaoTouchAuto.VerificarPermissao(pPermissao: string): Boolean;
begin
  Application.CreateForm(TfrmManTecladoLiberacaoTouch, frmManTecladoLiberacaoTouch);
  try
    frmManTecladoLiberacaoTouch.vTipoAcao.pString01 := pPermissao;
    if (frmManTecladoLiberacaoTouch.ShowModal = mrOk) then
      Result := True
    else
      Result := False;
  finally
    FreeAndNil(frmManTecladoLiberacaoTouch);
  end;
end;


// TEF ADM rotinas ---------------------------------------
procedure TfrmManBalcaoTouchAuto.AtivarTEF;
begin
  AdicionarLinhaLog('- AtivarTEF');
  ConfigurarTEF;
  ACBrTEFD1.Inicializar(TACBrTEFDTipo.gpPayGoWeb);
  StatusVenda := 'NaoFiscal';
end;

procedure TfrmManBalcaoTouchAuto.Desativar;
begin
  AdicionarLinhaLog('- Desativar');
  ACBrPosPrinter1.Desativar;
  ACBrTEFD1.DesInicializar(TACBrTEFDTipo.gpPayGoWeb);
end;

procedure TfrmManBalcaoTouchAuto.btImprimirClick(Sender: TObject);
begin
  ACBrPosPrinter1.Buffer.Assign(mImpressao.Lines);
  ACBrPosPrinter1.Imprimir;
end;

procedure TfrmManBalcaoTouchAuto.btLimparImpressoraClick(Sender: TObject);
begin
  mImpressao.Lines.Clear;
end;

procedure TfrmManBalcaoTouchAuto.IniciarOperacao;
var
  ProxVenda: Integer;
begin
  FCanceladoPeloOperador := False;
  FTempoDeEspera := 0;
end;

procedure TfrmManBalcaoTouchAuto.AdicionarLinhaLog(AMensagem: String);
begin
  if (AMensagem <> lineLog) then
  begin
    lineLog := AMensagem;
    mLog.Lines.Add(AMensagem);
  end;
end;

procedure TfrmManBalcaoTouchAuto.ConfigurarTEF;
begin
  AdicionarLinhaLog('- ConfigurarTEF');
  ACBrTEFD1.ArqLOG := 'c:\temp\parma.txt';
  ACBrTEFD1.ImprimirViaClienteReduzida := true;
  ACBrTEFD1.MultiplosCartoes := true;
  ACBrTEFD1.ConfirmarAntesDosComprovantes := true;
  ACBrTEFD1.NumeroMaximoCartoes := 5;
  ACBrTEFD1.SuportaDesconto := true;
  ACBrTEFD1.SuportaSaque := true;

  ACBrTEFD1.Identificacao.SoftwareHouse := 'ParmaSoft';
  ACBrTEFD1.Identificacao.RegistroCertificacao := '95968';
  ACBrTEFD1.Identificacao.NomeAplicacao := 'ParmaGestor';
  ACBrTEFD1.Identificacao.VersaoAplicacao := '1.0';

  ACBrTEFD1.TEFPayGo.SuportaReajusteValor := true;
  ACBrTEFD1.TEFPayGo.SuportaNSUEstendido := True;
  ACBrTEFD1.TEFPayGo.SuportaViasDiferenciadas := True;

  ACBrTEFD1.TEFPayGoWeb.ExibicaoQRCode := qreExibirNoPinPad;
  ACBrTEFD1.TEFPayGoWeb.ExibicaoQRCode := qreAuto;

  // Configurações abaixo são obrigatórios, para funcionamento de Não Fiscal //
  ACBrTEFD1.AutoEfetuarPagamento := False;
  ACBrTEFD1.AutoFinalizarCupom := False;
  ACBrTEFD1.TEFPayGo.ConfirmarTransacoesAnteriores;
end;

procedure TfrmManBalcaoTouchAuto.ConfigurarPosPrinter;
begin
  AdicionarLinhaLog('- ConfigurarPosPrinter');
  ACBrPosPrinter1.Desativar;
  ACBrPosPrinter1.Modelo := TACBrPosPrinterModelo.ppTexto;
  ACBrPosPrinter1.PaginaDeCodigo := TACBrPosPaginaCodigo.pc850;
  ACBrPosPrinter1.Porta := 'c:\temp\parma.txt';
  ACBrPosPrinter1.ColunasFonteNormal := 40;
  ACBrPosPrinter1.LinhasEntreCupons := 0;
  ACBrPosPrinter1.EspacoEntreLinhas := 0;
end;

procedure TfrmManBalcaoTouchAuto.AtivarPosPrinter;
begin
  AdicionarLinhaLog('- AtivarPosPrinter');
  ConfigurarPosPrinter;
  if (ACBrPosPrinter1.Porta <> '') then
    ACBrPosPrinter1.Ativar
  else
    raise Exception.Create('Porta não definida');
end;

procedure TfrmManBalcaoTouchAuto.Ativar;
begin
  AdicionarLinhaLog('- Ativar');

(*
  try
    AtivarPosPrinter;
  except
    On E: Exception do
    begin
      ShowMessage(e.Message);
    end;
  end;
*)
  AtivarTEF;
end;

procedure TfrmManBalcaoTouchAuto.OperacaoTEF;
begin
  AdicionarLinhaLog('- IrParaOperacaoTEF');
  Ativar;
  StatusVenda := 'Livre';
end;

procedure TfrmManBalcaoTouchAuto.MensagemTEF(const MsgOperador, MsgCliente: String);
begin
  if (MsgOperador <> '') then
    lMensagemOperador.Caption := MsgOperador;

  if (MsgCliente <> '') then
    lMensagemCliente.Caption := MsgCliente;

  pMensagemOperador.Visible := (Trim(lMensagemOperador.Caption) <> '');
  pMensagemCliente.Visible := (Trim(lMensagemCliente.Caption) <> '');
  pMensagem.Visible := pMensagemOperador.Visible or pMensagemCliente.Visible;

  Application.ProcessMessages;
end;

procedure TfrmManBalcaoTouchAuto.PayGoWebExibeMensagem(Mensagem: String;
  Terminal: TACBrTEFPGWebAPITerminalMensagem; MilissegundosExibicao: Integer);
var
  FormExibeMensagem: TFormExibeMensagem;
begin
  if (Mensagem = '') then
  begin
    if (Terminal in [tmCliente, tmTodas]) then
      MensagemTEF('',' ') ;
    if (Terminal in [tmOperador, tmTodas]) then
      MensagemTEF(' ','') ;
  end

  else if MilissegundosExibicao >= 0 then
  begin
    FormExibeMensagem := TFormExibeMensagem.Create(Self);
    try
      FormExibeMensagem.Mensagem := Mensagem;
      FormExibeMensagem.TempoEspera := MilissegundosExibicao;
      FormExibeMensagem.ShowModal;
    finally
      FormExibeMensagem.Free;
    end;
  end

  else
  begin
    if (Terminal in [tmCliente, tmTodas]) then
      MensagemTEF('',Mensagem) ;
    if (Terminal in [tmOperador, tmTodas]) then
      MensagemTEF(Mensagem,'') ;
  end;
end;

procedure TfrmManBalcaoTouchAuto.AdicionarLinhaImpressao(ALinha: String);
begin
  mLog.Lines.Add(ALinha);

  if ACBrPosPrinter1.Ativo then
    ACBrPosPrinter1.Imprimir(ALinha);
end;

end.
