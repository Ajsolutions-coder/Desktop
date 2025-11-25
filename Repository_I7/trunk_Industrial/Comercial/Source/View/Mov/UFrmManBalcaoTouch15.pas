unit UFrmManBalcaoTouch15;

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
  cxDBNavigator, IWVCLBaseControl, IWBaseControl, IWBaseHTMLControl, IWControl,
  IWDBStdCtrls, System.ImageList, Vcl.ImgList, JvExStdCtrls, JvCombobox,
  JvDBCombobox, UClassTabelaPreco, System.IniFiles;

type
  TfrmManBalcaoTouch15 = class(TFrmManPadrao)
    pnlEscolha: TPanel;
    pnlCategoriaProdutos: TPanel;
    pnlCategoria: TPanel;
    dbctrlgrdCategoria: TDBCtrlGrid;
    dbctrlgrdCategoriaProdutos: TDBCtrlGrid;
    imgCategoria: TImage;
    pnlProdutos: TPanel;
    pnlProdutosComplemento: TPanel;
    dbctrlgrdProdComplementoVend: TDBCtrlGrid;
    pnlDadosPedido: TPanel;
    lblComanda: TLabel;
    lblVendedor: TLabel;
    lblQtdeItens: TLabel;
    lblValorTotal: TLabel;
    dbedtPGRU_ID: TcxDBTextEdit;
    dbedtPGRU_ID1: TcxDBTextEdit;
    dbedtPGRU_ID2: TcxDBTextEdit;
    dbedtPRD_PRECO_VENDA: TJvDBCalcEdit;
    imgProdComplVendido: TImage;
    cxdblblOCOM_STATUS: TcxDBLabel;
    btnVender: TBitBtn;
    btnFinalizar: TBitBtn;
    lbl2: TLabel;
    lbl3: TLabel;
    lbl4: TLabel;
    cxdblblPRD_DESCRICAO: TcxDBLabel;
    imgCategoriaProduto: TImage;
    dbnvgListaProduto: TcxDBNavigator;
    Imagens: TImageList;
    pgcTouch: TPageControl;
    tsProdutos: TTabSheet;
    tsDelivery: TTabSheet;
    dbctrlgrdProdVendidos: TDBCtrlGrid;
    imgProdVendido: TImage;
    lblProdVendido: TLabel;
    lbl1: TLabel;
    Panel3: TPanel;
    pnlProcTelefone: TPanel;
    lbl49: TLabel;
    lbl10: TLabel;
    btnIncluirColaborador: TSpeedButton;
    btnAlterarColaborador: TSpeedButton;
    edtProcTelefone: TcxTextEdit;
    dbedtORC_ENTREGADOR: TJvDBComboEdit;
    edtNomeColaborador: TcxTextEdit;
    pnlDadosCliente: TPanel;
    pnlGridTelefone: TPanel;
    cxgrdGridTelefone: TcxGrid;
    cxgrdbtblvwCadastroDBTableView1: TcxGridDBTableView;
    gridItensDBTableViewCadastroDBTableView1CLI_TELEFONE: TcxGridDBColumn;
    gridItensDBTableViewCadastroDBTableView1CLI_DELIVERY: TcxGridDBColumn;
    cxgrdlvlCadastroLevel1: TcxGridLevel;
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
    lbl51: TLabel;
    lbl12: TLabel;
    btnIncluirTaxa: TSpeedButton;
    btnAlterarTaxa: TSpeedButton;
    dbcbbORC_TIPO_ENTREGA: TJvDBComboBox;
    dbedtORC_TAXA_ENTREGA: TJvDBComboEdit;
    edtDescricaoTaxa: TcxTextEdit;
    btnProcurar: TBitBtn;
    btnTabelaPreco: TBitBtn;
    dbedtORC_VLR_TAXA_ENTRGA: TJvDBCalcEdit;
    Label1: TLabel;
    pnlPlataforma: TPanel;
    dbctrlgrdPlataforma: TDBCtrlGrid;
    imgPlataforma: TImage;
    Label2: TLabel;
    cxdblblPGRU_DESCRICAO: TcxDBLabel;
    procedure FormShow(Sender: TObject);
    procedure imgCategoriaClick(Sender: TObject);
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
    procedure dbctrlgrdCategoriaClick(Sender: TObject);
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
    procedure dbctrlgrdPlataformaPaintPanel(DBCtrlGrid: TDBCtrlGrid; Index: Integer);
    procedure imgPlataformaClick(Sender: TObject);
    procedure dbctrlgrdPlataformaClick(Sender: TObject);
    procedure dbctrlgrdPlataformaEnter(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure dbctrlgrdCategoriaProdutosEnter(Sender: TObject);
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

  public
    { Public declarations }
    var
      vItemSelecionado, vGrade: Integer;
      vDescontoExcedente: Currency;
  end;

var
  frmManBalcaoTouch15: TfrmManBalcaoTouch15;
  vSemFoto: string;
  vPodeFechar: Boolean;
  vTabelaPreco: TTabelaPreco;

implementation

uses
  UDMOrcamento, UClassOrcamento, UClassGlobal, UClassProduto, UFrmManBalcaoQtdeTouch, UFrmManComplementoTouch,
  UManProdutosDiversosTouch, UManLocalVendaTouch, UFrmManTecladoComandaTouch, UfrmManPesoTouch, UFrmManGradeTouch,
  UFrmManBalcaoModoPreparoTouch, UClassCliente, UClassColaborador, UClassTaxaEntrega, UntPesquisar, UDMColaborador,
  UDMTaxaEntrega, UManTaxaEntrega, UManColaborador, UManClienteDelivery, UDMCliente, UFrmFinalizaOrcamento, UDMProduto,
  UfrmManTecladoLiberacaoTouch, UDMTabelaPreco, UFrmOrcamentoPesquisaCliente;

{$R *.dfm}


procedure TfrmManBalcaoTouch15.AbrirFormularioComplementoTouch;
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

procedure TfrmManBalcaoTouch15.AbrirFormularioGradeTouch;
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

procedure TfrmManBalcaoTouch15.AbrirFormularioLocalVendaTouch;
begin
//  try
//    frmManLocalVendaTouch := TfrmManLocalVendaTouch.Create(Self, 'A', ParametroAbertura);
//    frmManLocalVendaTouch.ShowModal;
//  finally
//    frmManLocalVendaTouch.Release;
//  end;
end;

procedure TfrmManBalcaoTouch15.AbrirFormularioManutencao;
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
      Application.CreateForm(TfrmManBalcaoQtdeTouch, frmManBalcaoQtdeTouch);
      frmManBalcaoQtdeTouch.vOrcamento  := DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger;
      frmManBalcaoQtdeTouch.vProdutoTouch := DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_PRODUTO.AsInteger;
      frmManBalcaoQtdeTouch.vSequencial := DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_SEQUENCIAL.AsInteger;
      if not(frmManBalcaoQtdeTouch.ShowModal = mrOk) then
      begin
        DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.Refresh;
        vItemComplemento := DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_SEQUENCIAL.AsInteger; // colocar a sequencia do item
      end
      else  //Atualizo os dados dos itens
        DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.Refresh;
    finally
      frmManBalcaoQtdeTouch.Release;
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

procedure TfrmManBalcaoTouch15.AbrirFormularioModoPreparoTouch;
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

procedure TfrmManBalcaoTouch15.AbrirFormularioPesquisaProduto;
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

procedure TfrmManBalcaoTouch15.AbrirFormularioProdutosDiversos;
begin
  try
    frmManProdutosDiversosTouch := TfrmManProdutosDiversosTouch.Create(Self, '', ParametroAbertura);
    frmManProdutosDiversosTouch.ShowModal;
  finally
    frmManProdutosDiversosTouch.Release;
  end;
end;

procedure TfrmManBalcaoTouch15.AbrirTelaFinalizarOrcamento;
var
  vTroco: Currency; // Guardar valor do troco para mostrar na tela
  vFechar: Boolean;
begin
  //Mostra o formulario de finalização
  FrmFinalizarOrcamento := TFrmFinalizarOrcamento.Create(Owner);
  try
    // Abre tela para finalizar Cupom
    if (FrmFinalizarOrcamento.ShowModal = mrOk) then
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
    FrmFinalizarOrcamento.Release;
  end;
end;

procedure TfrmManBalcaoTouch15.AbrirVendaComCliente;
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

procedure TfrmManBalcaoTouch15.AjustarControlesTela(pSituacao: String);
var
  vArqImagem: string;
begin
  Self.WindowState := wsMaximized;

  if ((DMOrcamento.fdqryTB_ORCAMENTOORC_PLATAFORMA.AsInteger = 0) and
     (DMOrcamento.fdqryLISTA_PLATAFORMA.RecordCount > 0))
  then
  begin
    pnlCategoria.Visible := False;
    pnlCategoriaProdutos.Visible := False;
    pnlPlataforma.Visible := True;
    pnlPlataforma.Left := 1;
    pnlPlataforma.Top := 1;
  end
  else
  begin
    pnlPlataforma.Visible := False;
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

  if (DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.RecordCount = 0) then
  begin
    //sE FOR DELIVERY LIBERA OS CONTROLES
    if (DMOrcamento.fdqryTB_ECFECF_DELIVERY.AsString = 'S') then
    begin
      pgcTouch.ActivePage := tsDelivery;
      tsDelivery.TabVisible := True;
      tsProdutos.TabVisible := False;
      HabilitaDesabilitaDeivery('DADOS');

      If (DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsString = EmptyStr) then
      begin
        edtProcTelefone.Text := ParametroAbertura.pString07;

        if (DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.RecordCount = 0) then
          edtProcTelefone.SetFocus;
      end;

      CarregarDadosClienteDelivery;
      CarregarDadosEntregador;
      CarregarDadosTaxaEntrega;
      CarregarDadosTabelaPreco;

      dbctrlgrdCategoria.Enabled := False;
      dbctrlgrdCategoriaProdutos.Enabled := False;
      dbctrlgrdProdComplementoVend.Enabled := False;
    end;
  end
  else
  begin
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
  end;
end;

procedure TfrmManBalcaoTouch15.btnAlterarClienteClick(Sender: TObject);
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

procedure TfrmManBalcaoTouch15.btnAlterarColaboradorClick(Sender: TObject);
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

procedure TfrmManBalcaoTouch15.btnAlterarTaxaClick(Sender: TObject);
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

procedure TfrmManBalcaoTouch15.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmManBalcaoTouch15.btnConfirmarClick(Sender: TObject);
var
  vOrcamentoImp: Integer;
begin
  inherited;
  try
    //Guardo o número para poder imprimir
    vOrcamentoImp := DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger;

    if (DMOrcamento.fdqryTB_ECFECF_DELIVERY.AsString <> 'S') then
    begin
      //Salvo
      UClassOrcamento.FinalizarCadastro('CON', Acao);
      //Imprimo no local de preparo
      UClassOrcamento.ImprimirLocalPreparo(vOrcamentoImp);
      //Fecho formulario
      Self.Close;
    end
    else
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

procedure TfrmManBalcaoTouch15.btnFinalizarClick(Sender: TObject);
begin
  btnConfirmarClick(Sender);
end;

procedure TfrmManBalcaoTouch15.btnIncluirClienteClick(Sender: TObject);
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

procedure TfrmManBalcaoTouch15.btnIncluirColaboradorClick(Sender: TObject);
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

procedure TfrmManBalcaoTouch15.btnIncluirTaxaClick(Sender: TObject);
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

procedure TfrmManBalcaoTouch15.btnProcurarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioPesquisaProduto;
end;

procedure TfrmManBalcaoTouch15.btnTabelaPrecoClick(Sender: TObject);
begin
  inherited;
  MostarTabelaPreco;
end;

procedure TfrmManBalcaoTouch15.btnVenderClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioProdutosDiversos;
end;

function TfrmManBalcaoTouch15.BuscaPesoBalanca(pProduto: Integer): Double;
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

procedure TfrmManBalcaoTouch15.CarregarDadosClienteDelivery;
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

procedure TfrmManBalcaoTouch15.CarregarDadosEntregador;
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

procedure TfrmManBalcaoTouch15.CarregarDadosTabelaPreco;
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

procedure TfrmManBalcaoTouch15.CarregarDadosTaxaEntrega;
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

procedure TfrmManBalcaoTouch15.ConfigurarTelaTouch;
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

procedure TfrmManBalcaoTouch15.cxdblblOCOM_STATUSClick(Sender: TObject);
begin
  inherited;
  dbctrlgrdProdComplementoVendClick(Sender);
end;

procedure TfrmManBalcaoTouch15.cxgrdbtblvwCadastroDBTableView1DblClick(
  Sender: TObject);
begin
  inherited;
//  HabilitaDesabilitaDeivery('DADOS');
//  ProcurarClienteDelivery;
//  dbedtORC_ENTREGADOR.SetFocus;
  keybd_event(VK_RETURN, 0, 0, 0);
end;

procedure TfrmManBalcaoTouch15.cxgrdbtblvwCadastroDBTableView1KeyDown(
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

procedure TfrmManBalcaoTouch15.dbctrlgrdProdComplementoVendClick(Sender: TObject);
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

procedure TfrmManBalcaoTouch15.dbctrlgrdProdComplementoVendPaintPanel(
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

procedure TfrmManBalcaoTouch15.dbctrlgrdProdVendidosClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmManBalcaoTouch15.dbctrlgrdProdVendidosPaintPanel(DBCtrlGrid: TDBCtrlGrid;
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
                                'Seq: ' + FormatFloat('0000', DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_SEQUENCIAL.AsInteger) +
                                '   Qtde: ' + FormatCurr('###0.000', DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_QUANTIDADE.AsCurrency);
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
                                'Seq: ' + FormatFloat('0000', DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_SEQUENCIAL.AsInteger) +
                                '   Qtde: ' + FormatCurr('###0.000', DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_QUANTIDADE.AsCurrency);
    end;
  end
  else
    imgProdVendido.Picture := nil;
end;

procedure TfrmManBalcaoTouch15.dbctrlgrdPlataformaClick(Sender: TObject);
begin
  inherited;
  DMOrcamento.fdqryTB_ORCAMENTOORC_PLATAFORMA.AsInteger := DMOrcamento.fdqryLISTA_PLATAFORMADEL_ID.AsInteger;
  DMOrcamento.fdqryTB_ORCAMENTOORC_TABELA_PRECO_VALOR.AsCurrency := DMOrcamento.fdqryLISTA_PLATAFORMADEL_DESCONTO_ACRESCIMO.AsCurrency;
  DMOrcamento.fdqryTB_ORCAMENTOORC_TABELA_PRECO_TIPO.AsString := DMOrcamento.fdqryLISTA_PLATAFORMADEL_TIPO.AsString;
  AjustarControlesTela('SHOW');
end;

procedure TfrmManBalcaoTouch15.dbctrlgrdPlataformaEnter(Sender: TObject);
begin
  inherited;
  UClassOrcamento.AbrirQueryListaProdutoComplementoVendidoTouch(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger,
                                                                DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_PRODUTO.AsInteger,
                                                                DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_SEQUENCIAL.AsInteger);
  DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM_COMPL.Refresh;
end;

procedure TfrmManBalcaoTouch15.dbctrlgrdPlataformaPaintPanel(DBCtrlGrid: TDBCtrlGrid; Index: Integer);
var
  vArqImagem: String;
begin
  inherited;
  if (DMOrcamento.fdqryLISTA_PLATAFORMA.RecordCount > 0) then
  begin
    vArqImagem := DMOrcamento.fdqryTB_ECFECF_CAMINHO_IMAGENS.AsString +
                  '\' +
                  DMOrcamento.fdqryLISTA_PLATAFORMADEL_IMAGEM.AsString;

    if FileExists(vArqImagem) then
      imgPlataforma.Picture.LoadFromFile(vArqImagem)
    else
      imgPlataforma.Picture.LoadFromFile(vSemFoto);
  end
  else
    imgPlataforma.Picture := nil;
end;

procedure TfrmManBalcaoTouch15.dbedtORC_CLIENTEButtonClick(Sender: TObject);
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

procedure TfrmManBalcaoTouch15.dbedtORC_CLIENTEExit(Sender: TObject);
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

procedure TfrmManBalcaoTouch15.dbedtORC_CLIENTEKeyDown(Sender: TObject;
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

procedure TfrmManBalcaoTouch15.dbedtORC_ENTREGADORButtonClick(Sender: TObject);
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

procedure TfrmManBalcaoTouch15.dbedtORC_ENTREGADORExit(Sender: TObject);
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

procedure TfrmManBalcaoTouch15.dbedtORC_ENTREGADORKeyDown(Sender: TObject;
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
      dbctrlgrdCategoriaClick(Self);
    Exit;
  end;
end;

procedure TfrmManBalcaoTouch15.dbedtORC_TAXA_ENTREGAButtonClick(Sender: TObject);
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

procedure TfrmManBalcaoTouch15.dbedtORC_TAXA_ENTREGAExit(Sender: TObject);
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

procedure TfrmManBalcaoTouch15.dbedtORC_TAXA_ENTREGAKeyDown(Sender: TObject;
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

procedure TfrmManBalcaoTouch15.dbedtORC_VLR_TAXA_ENTRGAKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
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

procedure TfrmManBalcaoTouch15.edtProcTelefoneKeyDown(Sender: TObject;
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

procedure TfrmManBalcaoTouch15.edtProcTelefonePropertiesChange(Sender: TObject);
begin
  inherited;
  UClassOrcamento.ProcurarTelefoneCadastro(edtProcTelefone.Text, True);
  if (DMOrcamento.fdqryPESQUISA_DELIVERY.RecordCount > 0) then
    HabilitaDesabilitaDeivery('GRID')
  else
    HabilitaDesabilitaDeivery('DADOS');
end;

procedure TfrmManBalcaoTouch15.dbcbbORC_TIPO_ENTREGAKeyDown(Sender: TObject;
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

procedure TfrmManBalcaoTouch15.dbctrlgrdCategoriaClick(Sender: TObject);
begin
  inherited;
  UClassOrcamento.AbrirQueryListaProdutoTouch(DMOrcamento.fdqryLISTA_GRUPO_TOUCHPGRU_ID.AsInteger);
  PintarGrid('PRODUTO');
  dbctrlgrdCategoriaProdutos.Refresh;
  dbctrlgrdCategoriaProdutos.SetFocus;
end;

procedure TfrmManBalcaoTouch15.dbctrlgrdCategoriaPaintPanel(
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

procedure TfrmManBalcaoTouch15.dbctrlgrdCategoriaProdutosClick(Sender: TObject);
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

    if (vObjProduto.PrdPromoDiaSemana.PrdPrecoPromoDiaSemana > 0) then
      vObjProduto.PrdPrecoVenda := vObjProduto.PrdPromoDiaSemana.PrdPrecoPromoDiaSemana;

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
      if ((DMOrcamento.fdqryLISTA_PROD_COMPL_TOUCH_SEM.RecordCount + DMOrcamento.fdqryLISTA_PROD_COMPL_TOUCH_COM.RecordCount ) > 0) then
        AbrirFormularioComplementoTouch
      else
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
      if ((DMOrcamento.fdqryLISTA_PROD_COMPL_TOUCH_SEM.RecordCount + DMOrcamento.fdqryLISTA_PROD_COMPL_TOUCH_COM.RecordCount ) > 0) then
        AbrirFormularioComplementoTouch;
      //Atualiza Complementos
      UClassOrcamento.AbrirQueryListaProdutoComplementoVendidoTouch(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger,
                                                                    DMOrcamento.fdqryLISTA_PRODUTO_TOUCHPRD_ID.AsInteger,
                                                                    DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_SEQUENCIAL.AsInteger);
    end;

    // Abrir Query Modo de Preparo
    UClassOrcamento.AbrirQueryListaProdutoModoPreparo(DMOrcamento.fdqryLISTA_PRODUTO_TOUCHPRD_ID.AsInteger);

    if (DMOrcamento.fdqryLISTA_PROD_MODO_PREP_TOUCH.RecordCount > 0) then
    begin
      //Abrir manutenção de grade
      AbrirFormularioModoPreparoTouch;

      // Imprimir Item do Cupom na Tela
      DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.Refresh;
    end;

    // Imprimir Complemento do Cupom na Tela
    DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM_COMPL.Refresh;
    DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.Refresh;
    PintarGrid('PRODUTO VENDIDO');
    PintarGrid('COMPLEMENTO VENDIDO');
    dbctrlgrdProdVendidos.Refresh;

    // Atualizo o valor vendido
    UClassOrcamento.CalcularOrcamento;

    if (ParametroAbertura.pString05 <> EmptyStr) then
      keybd_event(VK_F12, 0, 0, 0);

    if (DMOrcamento.fdqryLISTA_PRODUTO_TOUCH.RecordCount > 0) then
    begin
      tsProdutos.TabVisible := True;
      pgcTouch.ActivePage := tsProdutos;
    end;
  end;
end;

procedure TfrmManBalcaoTouch15.dbctrlgrdCategoriaProdutosEnter(Sender: TObject);
begin
  inherited;
  if (DMOrcamento.fdqryLISTA_PRODUTO_TOUCH.RecordCount > 0) then
  begin
    DMOrcamento.fdqryLISTA_PRODUTO_TOUCH.Last;
    DMOrcamento.fdqryLISTA_PRODUTO_TOUCH.First;
  end;

  if (DMOrcamento.fdqryLISTA_PRODUTO_TOUCH.RecordCount = 1) then
  begin
    if ((DMOrcamento.fdqryLISTA_PRODUTO_TOUCHPRD_TIPO_PRODUTO.AsString = 'B') and
        (DMOrcamento.fdqryLISTA_PRODUTO_TOUCHPRD_BALANCA_TIPO.AsInteger = 0))
    then
    begin
      dbctrlgrdCategoriaProdutosClick(Self);
    end;
  end;
end;

procedure TfrmManBalcaoTouch15.dbctrlgrdCategoriaProdutosPaintPanel(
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

procedure TfrmManBalcaoTouch15.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  FecharQueryListaTouch;
  //Destroi a pesquisa do cliente
  FreeAndNil(FrmOrcamentoPesquisaCliente);
end;

procedure TfrmManBalcaoTouch15.FormCreate(Sender: TObject);
begin
  inherited;
  // Abrir Tela Pesquisa Cliente
  Application.CreateForm(TFrmOrcamentoPesquisaCliente, FrmOrcamentoPesquisaCliente);
end;

procedure TfrmManBalcaoTouch15.FormKeyDown(Sender: TObject; var Key: Word;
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

procedure TfrmManBalcaoTouch15.FormShow(Sender: TObject);
begin
  inherited;
  try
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

procedure TfrmManBalcaoTouch15.HabilitaDesabilitaDeivery(pMostra: string);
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

procedure TfrmManBalcaoTouch15.imgCategoriaClick(Sender: TObject);
begin
  inherited;
  dbctrlgrdCategoriaClick(Self);
end;

procedure TfrmManBalcaoTouch15.imgCategoriaProdutoClick(Sender: TObject);
begin
  inherited;
  dbctrlgrdCategoriaProdutosClick(Self);
end;

procedure TfrmManBalcaoTouch15.imgPlataformaClick(Sender: TObject);
begin
  inherited;
  dbctrlgrdPlataformaClick(Self);
end;

procedure TfrmManBalcaoTouch15.imgProdComplVendidoClick(Sender: TObject);
begin
  inherited;
  dbctrlgrdProdComplementoVendClick(Self);
end;

procedure TfrmManBalcaoTouch15.imgProdVendidoClick(Sender: TObject);
begin
  inherited;
  dbctrlgrdProdVendidosClick(Self);
end;

procedure TfrmManBalcaoTouch15.lblProdVendidoClick(Sender: TObject);
begin
  inherited;
  dbctrlgrdProdVendidosClick(Self);
end;

procedure TfrmManBalcaoTouch15.MostarTabelaPreco;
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

procedure TfrmManBalcaoTouch15.pgcTouchChange(Sender: TObject);
begin
  inherited;
  if (pgcTouch.ActivePage = tsDelivery) then
  begin
    if (DMOrcamento.fdqryLISTA_PRODUTO_TOUCH.RecordCount > 0) then
      dbedtORC_ENTREGADOR.SetFocus;
  end;
end;

procedure TfrmManBalcaoTouch15.PintarGrid(pTipo: string);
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


procedure TfrmManBalcaoTouch15.PodeLiberarVenda;
begin
  dbctrlgrdCategoria.Enabled := True;
  dbctrlgrdCategoriaProdutos.Enabled := True;
  dbctrlgrdProdComplementoVend.Enabled := True;
  dbctrlgrdCategoria.SetFocus;
  dbctrlgrdCategoriaClick(Self);
end;

procedure TfrmManBalcaoTouch15.ProcurarClienteDelivery;
begin
  DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsInteger := DMOrcamento.fdqryPESQUISA_DELIVERYCLI_ID.AsInteger;
  CarregarDadosClienteDelivery;
end;

function TfrmManBalcaoTouch15.VerificarPermissao(pPermissao: string): Boolean;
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

end.




