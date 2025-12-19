unit UManOrcamento;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, Data.DB, cxDBData, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridCustomView, cxGrid, cxTextEdit,
  cxCurrencyEdit, cxDBEdit, UClassProduto, ACBrUtil,
  dxGDIPlusClasses, System.StrUtils, JvExControls, JvGradient, cxImageComboBox, ACBrGAV,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  dxSkinscxPCPainter, Vcl.DBCtrls, cxMemo, cxGridCustomPopupMenu,
  cxGridPopupMenu, MMSystem, UClassTabelaPreco, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, JvToolEdit, Vcl.Mask, JvExMask, JvDBControls,
  JvExStdCtrls, JvCombobox, JvDBCombobox, IdBaseComponent, IdComponent,
  IdUDPBase, IdUDPServer, IdGlobal, IdSocketHandle, Winapi.ShellAPI,
  System.IniFiles, cxMaskEdit, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, Vcl.Menus, dxBarBuiltInMenu, dxDateRanges,
  dxScrollbarAnnotations, cxButtons, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls,
  System.Actions, Vcl.ActnList, Vcl.PlatformDefaultStyleActnCtrls, cxLabel,
  cxDBLabel, JvExExtCtrls, JvShape, JvHtControls, Vcl.ControlList,
  cxCustomListBox, cxListBox, dxLayoutContainer, cxGridViewLayoutContainer,
  cxGridLayoutView, cxGridDBLayoutView, cxGridCustomLayoutView,
  cxGridBandedTableView, cxGridDBBandedTableView;

type
  TFrmManOrcamento = class(TFrmManPadrao)
    btnExcluirItemSel: TBitBtn;
    btnLimparFiltro: TBitBtn;
    btnExcluiCodBarras: TBitBtn;
    btnFiltraItem: TBitBtn;
    cxStyle1: TcxStyle;
    cxStyle2: TcxStyle;
    cxStyle3: TcxStyle;
    btnParcelas: TBitBtn;
    btnSair: TBitBtn;
    cxGridPopupMenu1: TcxGridPopupMenu;
    btnDevolucao: TBitBtn;
    btnFinalizar: TBitBtn;
    btnComanda: TBitBtn;
    btnPesoRapido: TBitBtn;
    pnlCentral: TPanel;
    pnlCupom: TPanel;
    pnlTotais: TPanel;
    pnl3: TPanel;
    lbl3: TLabel;
    lbl2: TLabel;
    dbedtORC_VALOR_TOTAL: TcxDBCurrencyEdit;
    dbedtORC_NR_ITENS: TcxDBCurrencyEdit;
    pnl4: TPanel;
    Label9: TLabel;
    lblMensagem: TLabel;
    Label11: TLabel;
    dbedtORC_CLIENTE: TcxDBTextEdit;
    cxdbmskdtORC_CLIENTE_CNPJ_CPF: TcxDBMaskEdit;
    actmgrLegenda: TActionManager;
    actAcrescimoItem: TAction;
    actCancelarItem: TAction;
    actDescontoItem: TAction;
    actPesoBalanca: TAction;
    actProcurarProduto: TAction;
    actFinalizar: TAction;
    actInformarCliente: TAction;
    actSuprimento: TAction;
    actSangria: TAction;
    actTabelaPreco: TAction;
    actAlteraPreco: TAction;
    actItemRapido: TAction;
    actComanda: TAction;
    actDevolucao: TAction;
    actGravar: TAction;
    actFechar: TAction;
    actExcluirItem: TAction;
    actExcluirBarras: TAction;
    actFinanceiro: TAction;
    actCancelar: TAction;
    jvgrdnt1: TJvGradient;
    pnl1: TPanel;
    pnlLateralDireita: TPanel;
    gridItens: TcxGrid;
    gridItensDBTableView1: TcxGridDBTableView;
    gridItensDBTableView1ORCI_STATUS: TcxGridDBColumn;
    gridItensDBTableView1ORCI_SEQUENCIAL: TcxGridDBColumn;
    gridItensDBTableView1ORCI_PRODUTO_DIGITADO: TcxGridDBColumn;
    gridItensDBTableView1ORCI_PRODUTO: TcxGridDBColumn;
    cxgrdbclmnPRD_COD_BARRAS: TcxGridDBColumn;
    gridItensDBTableView1PRD_DESCRICAO: TcxGridDBColumn;
    gridItensDBTableView1ORCI_QUANTIDADE: TcxGridDBColumn;
    gridItensDBTableView1ORCI_VALOR_UNITARIO: TcxGridDBColumn;
    gridItensDBTableView1ORCI_VALOR_TOTAL: TcxGridDBColumn;
    gridItensDBTableView1ORCI_VALOR_DESCONTO: TcxGridDBColumn;
    gridItensDBTableView1ORCI_VALOR_ACRESCIMO: TcxGridDBColumn;
    gridItensDBTableView1ORCI_OBS_ITEM: TcxGridDBColumn;
    cxgrdbclmnItensDBTableView1ORCI_UNIDADE: TcxGridDBColumn;
    cxgrdbclmnItensDBTableView1ORCI_SUB_TOTAL: TcxGridDBColumn;
    cxgrdbclmnItensDBTableView1ORCI_TRIBUTACAO: TcxGridDBColumn;
    cxgrdbclmnItensDBTableView1ORCI_ALIQUOTA: TcxGridDBColumn;
    cxgrdbclmnItensDBTableView1PRD_APLICA_DESCONTO: TcxGridDBColumn;
    gridItensDBTableView1ORCI_DESCONTO_RATEADO: TcxGridDBColumn;
    gridItensDBTableView1ORCI_ACRESCIMO_RATEADO: TcxGridDBColumn;
    gridItensDBTableView1ORCI_COMISSAO: TcxGridDBColumn;
    gridItensDBTableView1PRD_COMISSAO_PERC: TcxGridDBColumn;
    gridItensDBTableView1PRD_CALCULA_COMISSAO: TcxGridDBColumn;
    gridItensDBTableView1ORCI_VENDEDOR: TcxGridDBColumn;
    gridItensDBTableView1PRDT_ICMS_CSOSN: TcxGridDBColumn;
    cxgrdbclmnNCM_STATUS: TcxGridDBColumn;
    cxgrdbclmnItensDBTableView1PRD_REFERENCIA: TcxGridDBColumn;
    cxgrdbclmnItensDBTableView1ESTOQUE_PRODUTO: TcxGridDBColumn;
    cxgrdbclmnItensDBTableView1PRD_ESTOQUE_MINIMO: TcxGridDBColumn;
    cxgrdbclmnItensDBTableView1ESTOQUE_PRODUTO_NF: TcxGridDBColumn;
    cxgrdbclmnItensDBTableView1PRD_ESTOQUE_MINIMO_NF: TcxGridDBColumn;
    gridItensLevel1: TcxGridLevel;
    pgcFotoObservacao: TPageControl;
    tsFoto: TTabSheet;
    pnlFotoProduto: TPanel;
    imgProduto: TImage;
    tsObservacao: TTabSheet;
    cxdbmORC_OBSERVACAO: TcxDBMemo;
    pFooterItens: TPanel;
    Panel1: TPanel;
    pnlDadosProduto: TPanel;
    pnl5: TPanel;
    pnl6: TPanel;
    jvshp1: TJvShape;
    lblFooterItensTitVolume: TLabel;
    jvshp2: TJvShape;
    jvshp3: TJvShape;
    lblFooterItensTitAcrescimo: TLabel;
    jvshp4: TJvShape;
    lblFooterItensTitValorTotal: TLabel;
    lblFooterItensTitDesconto: TLabel;
    jvshp6: TJvShape;
    edtQtd: TcxTextEdit;
    jvshp7: TJvShape;
    edtProdutoID: TcxTextEdit;
    Panel2: TPanel;
    jvshp8: TJvShape;
    lblProduto: TLabel;
    dblbl1: TcxDBLabel;
    cxDBLabel1: TcxDBLabel;
    cxDBLabel2: TcxDBLabel;
    cxDBLabel3: TcxDBLabel;
    pnl2: TPanel;
    jvshp5: TJvShape;
    edtRazaoSocial: TcxTextEdit;
    btnCancelar1: TcxButton;
    btnCancelar2: TcxButton;
    btnCancelar3: TcxButton;
    btnCancelar4: TcxButton;
    cxButton1: TcxButton;
    cxButton2: TcxButton;
    btnOpcoes: TcxButton;
    pmOpcoes: TPopupMenu;
    mntmExcluirItem1: TMenuItem;
    mntmExcluirporCodigo1: TMenuItem;
    mntmSuprimento1: TMenuItem;
    mntmSangria1: TMenuItem;
    mntmDescontoItem1: TMenuItem;
    mntmGravar1: TMenuItem;
    mntmBuscarpesobalanca1: TMenuItem;
    mntmIndentificarCliente1: TMenuItem;
    mntmInformarCPF1: TMenuItem;
    mntmPesquisarProduto1: TMenuItem;
    cxButton3: TcxButton;
    mntmAcrescimoItem1: TMenuItem;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure edtProdutoIDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure edtProdutoIDKeyPress(Sender: TObject; var Key: Char);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure gridItensDBTableView1FocusedRecordChanged(
      Sender: TcxCustomGridTableView; APrevFocusedRecord,
      AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure btnExcluirItemSelClick(Sender: TObject);
    procedure btnFiltraItemClick(Sender: TObject);
    procedure btnLimparFiltroClick(Sender: TObject);
    procedure btnExcluiCodBarrasClick(Sender: TObject);
    procedure btnParcelasClick(Sender: TObject);
    procedure gridItensDBTableView1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnSairClick(Sender: TObject);
    procedure FormShortCut(var Msg: TWMKey; var Handled: Boolean);
    procedure dbedtORC_TAXA_ENTREGAKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnDevolucaoClick(Sender: TObject);
    procedure gridItensDBTableView1CustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure gridItensDBTableView1GetCellHeight(Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord; AItem: TcxCustomGridTableItem; ACellViewInfo: TcxGridTableDataCellViewInfo;
      var AHeight: Integer);
    procedure FormResize(Sender: TObject);
    procedure btnFinalizarClick(Sender: TObject);
    procedure btnPesoRapidoClick(Sender: TObject);
    procedure btnComandaClick(Sender: TObject);
    procedure cxdbmskdtORC_CLIENTE_CNPJ_CPFKeyDown(Sender: TObject;
      var Key: Word; Shift: TShiftState);
    procedure actAcrescimoItemExecute(Sender: TObject);
    procedure actCancelarItemExecute(Sender: TObject);
    procedure actDescontoItemExecute(Sender: TObject);
    procedure actPesoBalancaExecute(Sender: TObject);
    procedure actProcurarProdutoExecute(Sender: TObject);
    procedure actFinalizarExecute(Sender: TObject);
    procedure actInformarClienteExecute(Sender: TObject);
    procedure actSuprimentoExecute(Sender: TObject);
    procedure actSangriaExecute(Sender: TObject);
    procedure actTabelaPrecoExecute(Sender: TObject);
    procedure actAlteraPrecoExecute(Sender: TObject);
    procedure actItemRapidoExecute(Sender: TObject);
    procedure actComandaExecute(Sender: TObject);
    procedure actDevolucaoExecute(Sender: TObject);
    procedure actGravarExecute(Sender: TObject);
    procedure actFecharExecute(Sender: TObject);
    procedure actExcluirItemExecute(Sender: TObject);
    procedure actExcluirBarrasExecute(Sender: TObject);
    procedure actFinanceiroExecute(Sender: TObject);
    procedure actCancelarExecute(Sender: TObject);
    procedure mntmInformarCPF1Click(Sender: TObject);
    procedure mntmExcluirItem1Click(Sender: TObject);
    procedure mntmExcluirporCodigo1Click(Sender: TObject);
    procedure mntmSuprimento1Click(Sender: TObject);
    procedure mntmSangria1Click(Sender: TObject);
    procedure mntmDescontoItem1Click(Sender: TObject);
    procedure mntmAcrescimoItem1Click(Sender: TObject);
    procedure mntmFinalizar1Click(Sender: TObject);
    procedure mntmGravar1Click(Sender: TObject);
    procedure mntmBuscarpesobalanca1Click(Sender: TObject);
    procedure mntmIndentificarCliente1Click(Sender: TObject);
    procedure mntmPesquisarProduto1Click(Sender: TObject);
  private
    { Private declarations }
    procedure AjustarControlesTela(pSituacao: string);
    procedure MostrarDadosProduto(pObjProduto: Tproduto);
    procedure CarregarImagemProduto();
    procedure VenderProduto(pAcao, pCodigo: string; pApenasCodBarras: Boolean);
    procedure AlterarQuantidade();
    procedure AbrirTelaPesquisaProduto(pText: string = '');
    procedure AbrirTelaFinalizarOrcamento();
    function LerPesoBalanca(): Boolean;
    procedure PrepararAjuda();
    procedure MostrarMensagem(pMensagem: string);
    procedure ImprimirSuprimentoSangria(pTipo: string);
    procedure DescontoItem(pValorItem: Currency);
    procedure AcrescimoItem(pValorItem: Currency);
    procedure AbrirTelaAcrescimoDesconto(pAcao: string);
    procedure NotaFiscalVendaConsumidor(pAcao: string);
    procedure CarregarDadosSerieD();
    procedure CarregarDadosTabelaPreco();
    procedure CarregarDadosCliente();
    procedure AbrirVendaComCliente();
    procedure InformarCPF();

    procedure BuscarProduto;

  public
    { Public declarations }
    vAbrirVenda, vDevolvendo : Boolean;
    vDescontoExcedente: Currency;
    vNumComanda: string;
  end;

var
  FrmManOrcamento: TFrmManOrcamento;
  vCancelando: BOOL;
  vNotaSerieD: Integer;
  vDataSerieD: TDate;
  vTabelaPreco: TTabelaPreco;
  vFonteGrid: Integer;
  vClientePreco: string;

implementation

{$R *.dfm}

uses UDMOrcamento, UClassOrcamento, UClassGlobal, UFrmOrcamentoPesquisaProduto,
  UFrmOrcamentoPesquisaCliente, UFrmFinalizaOrcamento,
  UFrmFiltrarItensOrcamento, UDMBase, UFrmOrcamentoLiberaAcao,
  UFrmProdutoNaoCadastrado, UFrmOrcamentoSuprimentoSangria,
  UfrmOrcamentoObservacaoItem, UfrmOrcamentoAjustaPrecoVendaItem,
  UManOrcamentoDescontoAcrescimo, UManOrcamentoChequeRecebido,
  UManOrcamentoTipoMovimento, UClassVendedor, UManOrcamentoInformarVendedor,
  UDMVendedor, UManNotaSerieD, UClassNotaSerieD, UDMTabelaPreco, UntPesquisar,
  UMovOrcamento, UClassCliente, UDMCliente, UDMColaborador, UClassColaborador, UManClienteDelivery, UManColaborador,
  UDMTaxaEntrega, UManTaxaEntrega, UClassTaxaEntrega, UFrmManMapaMesaTouch, UManAgendamentoHorario, UPrincipal, UManVendaPrecoLicitacao,
  UFrmManVendaOrcamento, UManVendaOrcamentoTouch, UFrmManTecladoComandaTouch;

procedure TFrmManOrcamento.AbrirTelaAcrescimoDesconto(pAcao: string);
begin
  try
    lblMensagem.Caption := ifthen(pAcao = 'D', 'Aplicando Desconto no Item', 'Aplicando Acréscimo no Item');
    Application.CreateForm(TFrmManOrcamentoDescontoAcrescimo, FrmManOrcamentoDescontoAcrescimo);
    try
      FrmManOrcamentoDescontoAcrescimo.lblDescricao.Caption := ifthen(pAcao = 'D', 'Desconto no Item', 'Acréscimo no Item');
      if (FrmManOrcamentoDescontoAcrescimo.ShowModal = mrOk) then
      begin
        if (pAcao = 'D') then
        begin
          if (FrmManOrcamentoDescontoAcrescimo.vIndicador = '%') and (FrmManOrcamentoDescontoAcrescimo.vValor >= 100) then
            raise Exception.Create('Não é possível aplicar 100% de desconto.')
          else
          if (FrmManOrcamentoDescontoAcrescimo.vIndicador = '$') and (FrmManOrcamentoDescontoAcrescimo.vValor >= DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_SUB_TOTAL.AsCurrency) then
            raise Exception.Create('Não é possível aplicar desconto maior Valor Total.')
        end;

        // Aplicar Desconto
        UClassOrcamento.AcrescimoDescontoOrcamentoItem(pAcao, FrmManOrcamentoDescontoAcrescimo.vIndicador, FrmManOrcamentoDescontoAcrescimo.vValor);
        // Atualizar
        DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.Refresh;
        // Calcular Total Cupom
        UClassOrcamento.CalcularOrcamento;
        if (pAcao = 'D') then
          AjustarControlesTela('DESCONTO')
        else
          AjustarControlesTela('ACRESCIMO');
      end
      else
        AjustarControlesTela('SHOW');
    finally
      FreeAndNil(FrmManOrcamentoDescontoAcrescimo);
    end;
    if (pnlDadosProduto.Visible) and (edtProdutoID.Enabled) then
      edtProdutoID.SetFocus;
  except
    on E : Exception do
    begin
       MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOrcamento.AbrirTelaFinalizarOrcamento;
var
  vTroco: Currency; // Guardar valor do troco para mostrar na tela
  vFechar: Boolean;
begin
  FrmFinalizarOrcamento := TFrmFinalizarOrcamento.Create(Owner);
  FrmFinalizarOrcamento.vAcaoForm := Acao;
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
//    if (DMOrcamento.fdqryTB_ECFECF_HABILITAR_CAIXA_RECEBER.AsString = 'S') then
//      btnSair.Click;
  end;
end;

procedure TFrmManOrcamento.AbrirTelaPesquisaProduto(pText: string);
var
  vSqlPadraoPesquisa: string;
begin
  try
    //Abrir tela pesquisa produto
    vSqlPadraoPesquisa := DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Text;
    UClassOrcamento.AbrirQueryPesquisaProduto;
    Application.CreateForm(TFrmOrcamentoPesquisaProduto, FrmOrcamentoPesquisaProduto);
    try

      if not(Trim(edtProdutoID.Text) = EmptyStr) then
      begin
        FrmOrcamentoPesquisaProduto.vTexto := Trim(edtProdutoID.Text);
        FrmOrcamentoPesquisaProduto.vTipoConsulta := 0;
      end;

      if (FrmOrcamentoPesquisaProduto.ShowModal = mrOk) then
      begin
        // Vende o item pesquisado
        VenderProduto('ID', DMOrcamento.fdqryPESQUISA_PRODUTOPRD_ID.AsString, False)
      end;
    finally
      //Fechar query pesquisa produto
      UClassOrcamento.FecharQueryPesquisaProduto;
      DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Text := vSqlPadraoPesquisa;
      FreeAndNil(FrmOrcamentoPesquisaProduto);
      // Forçar atualizar itens e recalcular orçamento independente do que aconteceu
      UClassOrcamento.AbrirQueryListaItem(ParametroAbertura);
      // Calcular Total
      UClassOrcamento.CalcularOrcamento;

      AjustarControlesTela('SHOW');
    end;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil),mtWarning,[mbOk],0);
      Self.Close;
    end;
  end;
end;

procedure TFrmManOrcamento.AbrirVendaComCliente;
begin
  //if ((Acao = 'I') and not(DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_TOTAL.AsCurrency > 0)) then
  if ((Acao = 'I') or (Acao = 'A')) then
  begin
    if (UClassOrcamento.VerificarSeOrcamentoTemPgto(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger) = 0) then
    begin
      try
        UClassOrcamento.AbrirQueryPesquisaCliente((DMOrcamento.fdqryTB_ECFECF_TIPO_CONSULTA.AsString = 'S'));
        // Abre tela para finalizar Cupom
        if (FrmOrcamentoPesquisaCliente.ShowModal = mrOk) then
        begin
          //Pego o codigo do cliente
          DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsInteger := DMOrcamento.fdqryPESQUISA_CLIENTECLI_ID.AsInteger;
          DMOrcamento.fdqryTB_ORCAMENTOORC_PLACA.AsString := DMOrcamento.fdqryPESQUISA_CLIENTEVEI_PLACA.AsString;

          if (DMOrcamento.fdqryPESQUISA_CLIENTECLI_VENDEDOR.AsInteger > 0) then
            DMOrcamento.fdqryTB_ORCAMENTOORC_VENDEDOR.AsInteger := DMOrcamento.fdqryPESQUISA_CLIENTECLI_VENDEDOR.AsInteger;

          if (DMOrcamento.fdqryPESQUISA_CLIENTECLI_SUPERVISOR.AsInteger > 0) then
            DMOrcamento.fdqryTB_ORCAMENTOORC_SUPERVISOR.AsInteger := DMOrcamento.fdqryPESQUISA_CLIENTECLI_SUPERVISOR.AsInteger;

          if (DMOrcamento.fdqryPESQUISA_CLIENTECLI_TABELA_PRECO.AsInteger > 0) then
          begin
            DMOrcamento.fdqryTB_ORCAMENTOORC_TABELA_PRECO.AsInteger := DMOrcamento.fdqryPESQUISA_CLIENTECLI_TABELA_PRECO.AsInteger;
            CarregarDadosTabelaPreco;
          end;

          if (TGlobal.GetInstance.EmpTipoEmpresa = 'P') then
          begin
            if (DMOrcamento.fdqryTB_ORCAMENTO.State in [dsEdit, dsInsert]) then
              DMOrcamento.fdqryTB_ORCAMENTO.Post;

            if (DMOrcamento.fdtrnsOrcamento.Active) then
              DMOrcamento.fdtrnsOrcamento.Commit;

            if not(DMOrcamento.fdqryTB_ORCAMENTO.State in [dsInsert, dsEdit]) then
              DMOrcamento.fdqryTB_ORCAMENTO.Edit;
          end;
        end;
      finally
        UClassOrcamento.FecharQueryPesquisaCliente;
      end;
    end;
  end;
end;

procedure TFrmManOrcamento.AcrescimoItem(pValorItem: Currency);
begin
  try
    ParametroAbertura.pString01 := 'Acréscimo no Item';
    ParametroAbertura.pString02 := FormatCurr('###0.00', pValorItem);
    ParametroAbertura.pString03 := 'Item';
    frmManOrcamentoDescontoAcrescimo := TfrmManOrcamentoDescontoAcrescimo.Create(Self, '', ParametroAbertura);
    if (frmManOrcamentoDescontoAcrescimo.ShowModal = mrOk) then
    begin
      // Aplicar Desconto
      UClassOrcamento.AcrescimoDescontoOrcamentoItem('A',
                                                     frmManOrcamentoDescontoAcrescimo.vIndicador,
                                                     frmManOrcamentoDescontoAcrescimo.vValor);
      // Atualizar
      DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.Refresh;
      // Calcular Total Cupom
      UClassOrcamento.CalcularOrcamento;
      AjustarControlesTela('ACRESCIMO')
    end;
  finally
    FreeAndNil(frmManOrcamentoDescontoAcrescimo);
  end;
end;

procedure TFrmManOrcamento.actComandaExecute(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmManOrcamento.actDevolucaoExecute(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmManOrcamento.actGravarExecute(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmManOrcamento.actFecharExecute(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmManOrcamento.actExcluirItemExecute(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmManOrcamento.actExcluirBarrasExecute(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmManOrcamento.actFinanceiroExecute(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmManOrcamento.actCancelarExecute(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmManOrcamento.actPesoBalancaExecute(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmManOrcamento.actProcurarProdutoExecute(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmManOrcamento.actFinalizarExecute(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmManOrcamento.actInformarClienteExecute(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmManOrcamento.actSuprimentoExecute(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmManOrcamento.actSangriaExecute(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmManOrcamento.actTabelaPrecoExecute(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmManOrcamento.actAlteraPrecoExecute(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmManOrcamento.actItemRapidoExecute(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmManOrcamento.actAcrescimoItemExecute(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmManOrcamento.actCancelarItemExecute(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmManOrcamento.actDescontoItemExecute(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmManOrcamento.AjustarControlesTela(pSituacao: string);
begin
  tsDadosPrincipais.TabVisible := False;
  tsDadosPrincipais.Visible := True;
  pnlDados.Enabled := True;
  vAbrirVenda := True;
  //actntlbrAtalhos.Visible := (Acao = 'I') or (Acao = 'A');
  if (pSituacao = 'SHOW') then
  begin
    btnCancelar.Visible := False;
    btnExcluiCodBarras.Visible := (Acao = 'I') or (Acao = 'A');
    btnExcluiCodBarras.Enabled := (Acao = 'I') or (Acao = 'A');
    btnExcluirItemSel.Visible  := (Acao = 'I') or (Acao = 'A');
    btnExcluirItemSel.Enabled  := (Acao = 'I') or (Acao = 'A');
    btnLimparFiltro.Enabled    := False;
    pnlDadosProduto.Visible       := (Acao = 'I') or (Acao = 'A');

    if (TGlobal.GetInstance.EmpTipoEmpresa = 'B') then
      btnDevolucao.Visible  := (Acao = 'I') or (Acao = 'A');

    btnParcelas.Visible  := (Acao = 'V');
    btnParcelas.Enabled  := (Acao = 'V');
    btnSair.Visible  := (Acao <> 'V');
    btnSair.Enabled  := (Acao <> 'V');

    CarregarDadosSerieD;
    CarregarDadosTabelaPreco;

    btnExcluirItemSel.Enabled := (TGlobal.GetInstance.UsuPreVendaCancItem = 'S');
    btnExcluiCodBarras.Enabled := (TGlobal.GetInstance.UsuPreVendaCancItem = 'S');

    btnPesoRapido.Visible := (TGlobal.GetInstance.EmpTipoEmpresa = 'R') and (DMOrcamento.fdqryTB_ECFECF_ITEM_KG.AsInteger > 0);
    btnComanda.Visible := (TGlobal.GetInstance.EmpTipoEmpresa = 'R');

    actItemRapido.Visible := (TGlobal.GetInstance.EmpTipoEmpresa = 'R') and (DMOrcamento.fdqryTB_ECFECF_ITEM_KG.AsInteger > 0);
    actComanda.Visible := (TGlobal.GetInstance.EmpTipoEmpresa = 'R');
    actDevolucao.Visible := ((TGlobal.GetInstance.EmpTipoEmpresa = 'B') and ((Acao = 'I') or (Acao = 'A')));
    actFinanceiro.Visible :=  (Acao = 'V');

    if (Acao = 'I') or (Acao = 'A') then
    begin
      // Limpar campos para incluir novo item
      edtProdutoID.Clear;
      edtQtd.Text := '1,000';

      if (edtProdutoID.Enabled) then
        edtProdutoID.SetFocus;

      if (DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.RecordCount > 0) then
        lblMensagem.Caption := 'Venda em Andamento'
      else
      begin
        lblMensagem.Caption := 'Aguardando Produtos';
        lblProduto.Caption := 'Aguardando Produtos';
      end;
    end
    else
    if (Acao = 'V') then
    begin
      btnParcelas.Visible     := (DMOrcamento.fdqryTB_ORCAMENTOORC_STATUS.AsString <> 'C');
      btnParcelas.Enabled     := (DMOrcamento.fdqryTB_ORCAMENTOORC_STATUS.AsString <> 'C') and (DMOrcamento.fdqryTB_ORCAMENTOORC_STATUS.AsString <> 'D');
      btnFiltraItem.Visible   := (DMOrcamento.fdqryTB_ORCAMENTOORC_STATUS.AsString <> 'C');
      btnFiltraItem.Enabled   := (DMOrcamento.fdqryTB_ORCAMENTOORC_STATUS.AsString <> 'C');
      btnLimparFiltro.Visible := False;
      btnLimparFiltro.Enabled := False;
      lblMensagem.Caption := 'Visualizando Venda';
    end
    else
    if (Acao = 'C') then
    begin
      lblMensagem.Caption := 'Cancelando Venda';
    end;
  end;

  if (pSituacao = 'FILTRA ITEM') then
  begin
    btnFiltraItem.Enabled := False;
    btnLimparFiltro.Enabled := True;
    btnLimparFiltro.Visible := True;
    btnLimparFiltro.BringToFront;
    btnExcluirItemSel.BringToFront;
    lblMensagem.Caption := 'Filtro aplicado! Tecle F5 para retornar à venda!';
    btnExcluiCodBarras.Enabled := False;
    btnConfirmar.Enabled := False;
    btnFechar.Enabled := False;
    gridItens.SetFocus;
    edtProdutoID.Enabled := False;
  end
  else
  if (pSituacao = 'LIMPA FILTRO') or (pSituacao = 'CANCELADO') then
  begin
    vCancelando := False;
    edtQtd.Text := '1,000';
    edtProdutoID.Enabled := True;
    edtProdutoID.Clear;
    btnLimparFiltro.Enabled := False;
    btnLimparFiltro.Visible := False;
    btnLimparFiltro.SendToBack;
    btnFiltraItem.Enabled := True;
    btnExcluiCodBarras.Enabled := True;
    btnConfirmar.Enabled := True;
    btnFechar.Enabled := True;
    if (pSituacao = 'CANCELADO') then
      lblMensagem.Caption := 'Item cancelado com sucesso! Aguardando itens!'
    else
      lblMensagem.Caption := 'Filtro removido!' + IfThen((Acao = 'I'), ' Aguardando itens!', '');
    if (Acao = 'I') then
      edtProdutoID.SetFocus;
  end;
  if (pSituacao = 'DESCONTO') or (pSituacao = 'ACRESCIMO') then
  begin
    if (pSituacao = 'DESCONTO') then
    begin
      if (DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.Filtered = True) then
        lblMensagem.Caption := 'Desconto Aplicado com sucesso! Filtro aplicado!'
      else
        lblMensagem.Caption := 'Desconto Aplicado com sucesso! Aguardando itens!';
    end
    else
    begin
      if (DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.Filtered = True) then
        lblMensagem.Caption := 'Acréscimo Aplicado com sucesso! Filtro aplicado!'
      else
        lblMensagem.Caption := 'Acréscimo Aplicado com sucesso! Aguardando itens!';
    end;
    if (pnlDadosProduto.Visible) and (edtProdutoID.Enabled) then
      edtProdutoID.SetFocus;
  end;
end;

procedure TFrmManOrcamento.AlterarQuantidade;
begin
  if (Trim(edtProdutoID.Text) <> EmptyStr) then
  begin
    edtQtd.Text :=  FormatCurr('###0.000', StrToCurr(Copy(edtProdutoID.Text, 1, Length(edtProdutoID.Text))));

    if StrToFloatDef(edtQtd.Text, 0) <= 0 then
      edtQtd.Text := '1,000';
  end;
  edtProdutoID.Text := EmptyStr;
end;

procedure TFrmManOrcamento.btnComandaClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TfrmManTecladoComandaTouch, frmManTecladoComandaTouch);
  try
    frmManTecladoComandaTouch.pTipoVenda := 'ORCAMENTO';
    frmManTecladoComandaTouch.ShowModal;
  finally
    if not(vNumComanda = EmptyStr) then
      DMOrcamento.fdqryTB_ORCAMENTOORC_COMANDA.AsString := vNumComanda;
    FreeAndNil(frmManTecladoComandaTouch);
  end;
end;

procedure TFrmManOrcamento.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  // Tecla F12 - se for venda continua não faz nada
//  if (DMOrcamento.fdqryTB_ECFECF_ORCAMENTO_VENDA_CONTINUA.AsString = 'C') then
//  begin
//    UClassOrcamento.FinalizarCadastro('CON', Acao);
//    vNotaSerieD := 0;
//    vDataSerieD := 0;
//    Self.Close;
//    Exit;
//  end;

  try
    if (DMOrcamento.fdqryTB_ECFECF_HABILITAR_CANCELAR_FAT.AsString = 'S') then
    begin
      if ((DMOrcamento.fdqryTB_ORCAMENTOORC_STATUS.AsString = 'F') and
         not(DMOrcamento.fdqryTB_ECFECF_ORCAMENTO_VENDA_CONTINUA.AsString = 'C'))
      then
      begin
        if (Acao = 'C')and not(UClassOrcamento.VerificarPermissao('Cancelar Faturamento')) then
          exit;

        if ((Acao = 'C')and not((MessageDlg('Deseja Cancelar o Faturamento?', mtConfirmation, mbYesNo, 0) = mrYes))) then
          Exit;
      end
      else
      begin
        if (Acao = 'C')and not(UClassOrcamento.VerificarPermissao('Cancelar Venda')) then
          exit;

        if ((Acao = 'C')and not((MessageDlg('Deseja Cancelar a Venda?', mtConfirmation, mbYesNo, 0) = mrYes))) then
          Exit;
      end;
    end
    else
    begin
      if ((Acao = 'C')and not((MessageDlg('Deseja Cancelar a Venda?', mtConfirmation, mbYesNo, 0) = mrYes))) then
        Exit;

      if (Acao = 'C')and not(UClassOrcamento.VerificarPermissao('Cancelar Venda')) then
        exit;
    end;

    UClassOrcamento.FinalizarCadastro('CON', Acao);
    vNotaSerieD := 0;
    vDataSerieD := 0;
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOrcamento.fdqryTB_ORCAMENTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOrcamento.btnDevolucaoClick(Sender: TObject);
begin
  inherited;
  vDevolvendo := True;
  lblProduto.Font.Color := clRed;
  lblProduto.Caption := 'Devolução! Aguardando itens ...';
  edtProdutoID.SetFocus;
  //Passo para devolulção
  DMOrcamento.fdqryTB_ORCAMENTOORC_TIPO_VENDA.AsString := 'R';
end;

procedure TFrmManOrcamento.btnExcluiCodBarrasClick(Sender: TObject);
begin
  inherited;
  if (UClassOrcamento.VerificarPermissao('Cancelar Item')) then
  begin
    Application.CreateForm(TFrmFiltrarItensOrcamento, FrmFiltrarItensOrcamento);
    FrmFiltrarItensOrcamento.vAcao := 'C';
    try
      if (FrmFiltrarItensOrcamento.ShowModal = mrOk) then
      begin
        if (DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.RecordCount = 1) then
        begin
          UClassOrcamento.CancelarItem;
          UClassOrcamento.LimparQueryItens;
          UClassOrcamento.AbrirQueryListaItem(ParametroAbertura);
          UClassOrcamento.CalcularOrcamento;
          AjustarControlesTela('CANCELADO');
        end
        else
        begin
          vCancelando := True;
          MessageDlg('Existe mais de um item para este código.' + #13#10 + #13#10 + 'Selecione qual deseja cancelar!',  mtInformation, [mbOK], 0);
          AjustarControlesTela('FILTRA ITEM');
        end;
      end
    finally
      FreeAndNil(FrmFiltrarItensOrcamento);
    end;
  end;
end;

procedure TFrmManOrcamento.btnExcluirItemSelClick(Sender: TObject);
begin
  inherited;
  // Excluir Item
  try
    if (UClassOrcamento.VerificarPermissao('Cancelar Item')) then
    begin
      UClassOrcamento.CancelarItem;
      UClassOrcamento.LimparQueryItens;
      UClassOrcamento.AbrirQueryListaItem(ParametroAbertura);
      UClassOrcamento.CalcularOrcamento;
      AjustarControlesTela('CANCELADO');
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOrcamento.fdqryTB_ORCAMENTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOrcamento.btnFiltraItemClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TFrmFiltrarItensOrcamento, FrmFiltrarItensOrcamento);
  try
    if (FrmFiltrarItensOrcamento.ShowModal = mrOk) then
    begin
      AjustarControlesTela('FILTRA ITEM');
    end
  finally
    FreeAndNil(FrmFiltrarItensOrcamento);
  end;
end;

procedure TFrmManOrcamento.btnFinalizarClick(Sender: TObject);
var
 MeuKey: word;
begin
 MeuKey := VK_END;
 edtProdutoIDKeyDown(edtProdutoID ,
                     MeuKey,
                     []);
end;

procedure TFrmManOrcamento.btnParcelasClick(Sender: TObject);
begin
  inherited;
  AbrirTelaFinalizarOrcamento;
end;

procedure TFrmManOrcamento.btnPesoRapidoClick(Sender: TObject);
var
  vProduto: TProduto;
begin
  inherited;
  if (DMOrcamento.fdqryTB_ECFECF_ITEM_KG.AsInteger > 0) then
  begin
    edtProdutoID.Text := DMOrcamento.fdqryTB_ECFECF_ITEM_KG.AsString;
    try
      vProduto := UClassProduto.RetornarDadosProduto(DMOrcamento.fdqryTB_ECFECF_ITEM_KG.AsInteger);

      if (vProduto.PrdID > 0) then
      begin
        if (vProduto.PrdTipoProduto = 'B') then
        begin
          if not(LerPesoBalanca) then
          Exit;
        end;

        VenderProduto('ID', DMOrcamento.fdqryTB_ECFECF_ITEM_KG.AsString, False);

        AjustarControlesTela('SHOW');
      end;
    finally
      FreeAndNil(vProduto);
    end;
  end;
end;

procedure TFrmManOrcamento.btnSairClick(Sender: TObject);
begin
  inherited;
  if ((UClassOrcamento.VerificarPermissao('Sair do Sistema')) = False) then
    Exit;

  try
    if (Acao = 'I') then
      UClassOrcamento.FinalizarCadastro('CON', Acao, True)
    else
      UClassOrcamento.FinalizarCadastro('CAN', Acao);

    podeFechar := True;
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOrcamento.fdqryTB_ORCAMENTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOrcamento.BuscarProduto;
var
  vProVenda: TProduto;
  vProdCodBarras: TProdutoCodBarras;
  pDescProduto: String;
begin
  vProVenda := nil;
  pDescProduto := EmptyStr;

  try
    // Procurando produto balança
    if (Length(Trim(edtProdutoID.Text)) >= 13) and (Copy(Trim(edtProdutoID.Text), 01, 01) = DMOrcamento.fdqryTB_ECFECF_BAL_CODIGO.AsString) then
    begin
      Self.VenderProduto('ID', Trim(edtProdutoID.Text), False);
      Exit;
    end;

    // Procurando produto pelo codigo de barras
    vProdCodBarras := UClassProduto.RetonarProdutoCodBarras(Trim(edtProdutoID.Text));
    try
      if (vProdCodBarras.PrdcProduto > 0) then
        vProVenda := UClassProduto.RetornarDadosProduto(vProdCodBarras.PrdcProduto);
    finally
      FreeAndNil(vProdCodBarras);
    end;

    // Procurando produto pelo codigo do produto
    if not(Assigned(vProVenda)) or not(vProVenda.PrdID > 0) then
      vProVenda := UClassProduto.RetornarDadosProduto(StrToIntDef(Trim(edtProdutoID.Text), 0));

    if (vProVenda.PrdID > 0) then
        Self.VenderProduto('ID', IntToStr(vProVenda.PrdID), False)
    else
    if TGlobal.GetInstance.StringTemLetras(Trim(edtProdutoID.Text)) then // Procurando produto pela descrição
      AbrirTelaPesquisaProduto(Trim(edtProdutoID.Text))
    else
    begin
      try
        PlaySound('ProdutoNaoCadastrado.wav', 1, SND_ASYNC);
      except
        //Except Silencioso
      end;

      pDescProduto := UclassProduto.ConsultarGTIN(Trim(edtProdutoID.Text),
                                                  False,
                                                  False,
                                                  True);

      if not(pDescProduto = EmptyStr) then
        MostrarMensagem('O produto ' +
                        sLineBreak +
                        pDescProduto +
                        sLineBreak +
                        ' não está cadastrado!')
      else
        MostrarMensagem('Produto não cadastrado!');

      Exit;
    end;
  finally
    if (Assigned(vProVenda)) then
      FreeAndNil(vProVenda);
  end;
end;

procedure TFrmManOrcamento.btnLimparFiltroClick(Sender: TObject);
begin
  inherited;
  UClassOrcamento.LimparQueryItens;
  AjustarControlesTela('LIMPA FILTRO');
end;

procedure TFrmManOrcamento.CarregarDadosCliente;
var
  vCliente: TCliente;
begin
  edtRazaoSocial.Clear;
  vCliente := UClassCliente.RetornarDadosCliente(DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsInteger,
                                                 EmptyStr,
                                                 EmptyStr,
                                                 (DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsInteger = DMOrcamento.fdqryTB_ECFECF_CODIGO_CONSUMIDOR.AsInteger));

  try
    if (vCliente.CliId = 0) then
    begin
      DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.Clear;
      raise Exception.Create('Cliente informado não Existe');
    end;

    if (vCliente.CliStatus = 'I') then
    begin
      DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.Clear;
      raise Exception.Create('Cliente INATIVO não pode ser informado no Recebimento.');
    end;

    if (DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE_AVULSO.AsString = 'S') then
      edtRazaoSocial.Text := 'CLIENTE: ' + DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE_NOME.AsString
    else
    begin
      edtRazaoSocial.Text := 'CLIENTE: ' + IntToStr(vCliente.CliId) + ' - ' +  vCliente.CliRSocialNome;
      if ((DMOrcamento.fdqryTB_ECFECF_BUSCAR_VEND_CADASTRO.AsString = 'S') and (vCliente.CliVendedor > 0)) then
          DMOrcamento.fdqryTB_ORCAMENTOORC_VENDEDOR.AsInteger := vCliente.CliVendedor;
    end;

    if not(trim(DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE_CNPJ_CPF.AsString) = EmptyStr) then
      edtRazaoSocial.Text := edtRazaoSocial.Text +
                             ifthen(Length(DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE_CNPJ_CPF.AsString) = 11,
                             ' - CPF: ' + DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE_CNPJ_CPF.AsString,
                             ' - CNPJ: ' + DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE_CNPJ_CPF.AsString);

    vClientePreco := vCliente.CliPrecoVendaCusto;

    if (DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.RecordCount = 0) then
    begin
      if (vCliente.CliTabelaPreco > 0) then
      begin
        DMOrcamento.fdqryTB_ORCAMENTOORC_TABELA_PRECO.AsInteger := vCliente.CliTabelaPreco;
        CarregarDadosTabelaPreco;
      end;
    end;
  finally
    FreeAndNil(vCliente);
  end;
end;

procedure TFrmManOrcamento.CarregarDadosSerieD;
begin
end;

procedure TFrmManOrcamento.CarregarDadosTabelaPreco;
begin
  // Carrego os dados da Tabela de Preço
  if (DMOrcamento.fdqryTB_ORCAMENTOORC_TABELA_PRECO.AsInteger > 0) then
  begin
    try
      vTabelaPreco := UClassTabelaPreco.RetornaDadosTabelaPreco(DMOrcamento.fdqryTB_ORCAMENTOORC_TABELA_PRECO.AsInteger);
//      lblTabelaPreco.Visible := True;
//      lblTabelaPreco.Caption := 'Usando a Tabela de Preço: ' + vTabelaPreco.TbpDescricao;
      vDescontoExcedente := vTabelaPreco.TbpExcedente;

      if ((Acao = 'A') or (Acao = 'I')) then
      begin
        if (DMOrcamento.fdqryTB_ECFECF_TIPO_CALC_COMISSAO.AsString = 'S') then
        begin
          DMOrcamento.fdqryTB_ORCAMENTOORC_PERC_COMISSAO.AsCurrency := vTabelaPreco.TbpComissao;
          DMOrcamento.fdqryTB_ORCAMENTOORC_PERC_COMISSAO_SUP.AsCurrency := vTabelaPreco.TbpComissaoSup;
        end;

        if (DMOrcamento.fdqryTB_ORCAMENTOORC_TABELA_PRECO_TIPO.AsString = EmptyStr) then
        begin
          DMOrcamento.fdqryTB_ORCAMENTOORC_TABELA_PRECO_TIPO.AsString := vTabelaPreco.TbpTipo;
          DMOrcamento.fdqryTB_ORCAMENTOORC_TABELA_PRECO_VALOR.AsCurrency := vTabelaPreco.TbpValor;
        end;
      end;
    finally
      FreeAndNil(vTabelaPreco);
    end;
  end;
end;

procedure TFrmManOrcamento.CarregarImagemProduto;
var
  vCaminhoLogo: string;
begin
  vCaminhoLogo := ExtractFilePath(Application.ExeName) + 'Imagens\SemFoto.png';
  if FilesExists(vCaminhoLogo) then
    imgProduto.Picture.LoadFromFile(vCaminhoLogo)
  else
  begin
    vCaminhoLogo := ExtractFilePath(Application.ExeName) + 'Imagens\SemFoto.jpg';
    if FilesExists(vCaminhoLogo) then
    begin
      imgProduto.Picture.LoadFromFile(vCaminhoLogo);
    end;
  end;
end;

procedure TFrmManOrcamento.cxdbmskdtORC_CLIENTE_CNPJ_CPFKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_END) then // Se pressionar Enter vende Produto ou cancela item cupom
    edtProdutoIDKeyDown(edtProdutoID, Key, [])
  else
  if (Key = VK_RETURN) or (Key = VK_TAB) then // Se pressionar Enter vende Produto ou cancela item cupom
    edtProdutoID.SetFocus;
end;

procedure TFrmManOrcamento.dbedtORC_TAXA_ENTREGAKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) then
  begin
    edtProdutoID.SetFocus;
    Exit;
  end;
end;

procedure TFrmManOrcamento.DescontoItem(pValorItem: Currency);
begin
  try
    ParametroAbertura.pString01 := 'Desconto no Item';
    ParametroAbertura.pString02 := CurrToStr(pValorItem);
    ParametroAbertura.pString03 := 'Item';
    frmManOrcamentoDescontoAcrescimo := TfrmManOrcamentoDescontoAcrescimo.Create(Self, '', ParametroAbertura);
    if (frmManOrcamentoDescontoAcrescimo.ShowModal = mrOk) then
    begin
      // Aplicar Desconto
      UClassOrcamento.AcrescimoDescontoOrcamentoItem('D',
                                                     frmManOrcamentoDescontoAcrescimo.vIndicador,
                                                     frmManOrcamentoDescontoAcrescimo.vValor);
      // Atualizar
      DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.Refresh;
      // Calcular Total Cupom
      UClassOrcamento.CalcularOrcamento;
      AjustarControlesTela('DESCONTO')
    end;
  finally
    FreeAndNil(frmManOrcamentoDescontoAcrescimo);
  end;
end;

procedure TFrmManOrcamento.edtProdutoIDKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  // Tecla END Finaliza Cupom
  if (Key = VK_END) and (btnConfirmar.Enabled) and ((Acao = 'I') or (Acao = 'A')) then
  begin
    if (edtProdutoID.Enabled) then
    begin
      if (DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_TOTAL.AsCurrency > 0) then
      begin
        if (DMOrcamento.fdqryTB_ECFECF_IMPRIMIR_VENDEDOR.AsString = 'S') and (not(DMOrcamento.fdqryTB_ORCAMENTOORC_VENDEDOR.AsInteger > 0)) then
        begin
          UClassVendedor.AbrirQueryPesquisa();
          Application.CreateForm(TFrmManOrcamentoInformarVendedor, FrmManOrcamentoInformarVendedor);
          try
            if (FrmManOrcamentoInformarVendedor.ShowModal = mrOk) then
            begin
              DMOrcamento.fdqryTB_ORCAMENTOORC_VENDEDOR.AsInteger := DMVendedor.fdqryPESQUISA_VENDEDORVDR_ID.AsInteger;
              DMOrcamento.fdqryTB_ORCAMENTOORC_SUPERVISOR.AsInteger := DMVendedor.fdqryPESQUISA_VENDEDORVDR_COD_SUPERVISOR.AsInteger;
            end
            else
              Exit;
          finally
            FreeAndNil(FrmManOrcamentoInformarVendedor);
            UClassVendedor.FecharQueryPesquisa;
          end;
        end;

        AbrirTelaFinalizarOrcamento;
      end;
    end
  end
  else
  if (Key = VK_RETURN) then // Se pressionar Enter vende Produto ou cancela item cupom
  begin
    gridItens.ActiveView.DataController.BeginUpdate;
    DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.DisableControls;
    try
      if (StrToCurr(edtQtd.Text) > 0) and (edtProdutoID.Text <> EmptyStr) then
      begin
        try
//          UClassOrcamento.PesquisarProduto(Trim(edtProdutoID.Text), 2); //0 - CONTÉM NA PALAVRA //1 - COMEÇA NA PALAVRA //2 - PESQUISA SÓ NUMERO
//
//          if (DMOrcamento.fdqryPESQUISA_PRODUTO.RecordCount > 1) then
//          begin
//            Application.CreateForm(TFrmOrcamentoPesquisaProduto, FrmOrcamentoPesquisaProduto);
//            try
//              FrmOrcamentoPesquisaProduto.vTipoConsulta := 2;
//              if (FrmOrcamentoPesquisaProduto.ShowModal = mrOk) then
//              begin
//                // Vende o item pesquisado
//                VenderProduto('ID', DMOrcamento.fdqryPESQUISA_PRODUTOPRD_ID.AsString, False)
//              end;
//            finally
//              //Fechar query pesquisa produto
//              UClassOrcamento.FecharQueryPesquisaProduto;
//              FreeAndNil(FrmOrcamentoPesquisaProduto);
//            end;
//          end
//          else
//          begin
//            if not(DMOrcamento.fdqryPESQUISA_PRODUTO.RecordCount > 1) then
//              VenderProduto('EAN', Trim(edtProdutoID.Text), False)
//            else
//              VenderProduto('ID', DMOrcamento.fdqryPESQUISA_PRODUTOPRD_ID.AsString, False);
//          end;
          BuscarProduto;

        except
          on E : Exception do
          begin
            MessageDlg(E.Message, mtWarning, [mbOK], 0);
          end;
        end;
      end;
      AjustarControlesTela('SHOW');
    finally
      DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.EnableControls;
      gridItens.ActiveView.DataController.EndUpdate;
    end;
  end
  else
  if (Key = VK_ESCAPE) then
  begin
    if (TGlobal.GetInstance.EmpTipoEmpresa = 'B') then
    begin
      if (vDevolvendo = True) then
      begin
        vDevolvendo := False;
        lblProduto.Font.Color := clBlack;
      end;

      If (DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_TOTAL.AsCurrency < 0) then
        lblProduto.Caption := 'Aguardando Produtos';
    end;

    AjustarControlesTela('SHOW');
  end
  else
  // Tecla F4 - Pesquisar produto
  if (Key = VK_F4) then
  begin
    if (edtProdutoID.Enabled) then
    begin
      AbrirTelaPesquisaProduto;
      edtProdutoID.Enabled := True;
      if (pnlDadosProduto.Visible) and (edtProdutoID.Enabled) then
        edtProdutoID.SetFocus;
    end;
  end
  else
  if (Key = VK_F8) and ((Acao = 'I') or (Acao = 'A')) then
  begin
    if (TGlobal.GetInstance.EmpTipoEmpresa = 'P') then
    begin
      If not(DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.RecordCount > 0) then
        AbrirVendaComCliente
      else
        MostrarMensagem('Venda em andamento. Impossível informar o cliente!');
    end
    else
      AbrirVendaComCliente;
    CarregarDadosCliente;
    exit;
  end
  else
  if (Key = VK_F5) and ((Acao = 'I') or (Acao = 'A')) and btnPesoRapido.Visible then
  begin
    if (TGlobal.GetInstance.EmpTipoEmpresa = 'R') then
    begin
      btnPesoRapido.Click;
      Exit;
    end;
  end;
end;

procedure TFrmManOrcamento.edtProdutoIDKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  if (Key = #42) then
  begin
    key := #0;
    AlterarQuantidade()
  end;
//  else
//  if (Key <> #44) and not(TGlobal.GetInstance.VerificarCaracterNumerais(key)) then
//    key := #0
//  else
//  if (Key = #39) then
//    key := #0;
end;

procedure TFrmManOrcamento.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  //Destroi a pesquisa do cliente
  FreeAndNil(FrmOrcamentoPesquisaCliente);

  // Gravar Grid
  if not(DirectoryExists(ExtractFilePath(Application.ExeName) + '\Grids')) then
    CreateDir(ExtractFilePath(Application.ExeName) + '\Grids');

  gridItensDBTableView1.StoreToIniFile(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini');
end;

procedure TFrmManOrcamento.FormCreate(Sender: TObject);
begin
  inherited;
  // Abrir Tela Pesquisa Cliente
  Application.CreateForm(TFrmOrcamentoPesquisaCliente, FrmOrcamentoPesquisaCliente);
end;

procedure TFrmManOrcamento.FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  // Tecla F12 - se for venda continua não faz nada
  if (Key = VK_F12) and (DMOrcamento.fdqryTB_ECFECF_ORCAMENTO_VENDA_CONTINUA.AsString = 'C') then
    exit;

  inherited;
  if (Key = VK_INSERT) and (btnSair.Enabled) then
  begin
    if (DMOrcamento.fdqryTB_ECFECF_ORCAMENTO_VENDA_CONTINUA.AsString = 'C') then
    begin
      vAbrirVenda := False;
      vDevolvendo := False;
      btnSair.Click;
    end
    else
    begin
      btnSair.Click;
      //btnConfirmar.Click;
      exit;
    end;
  end
  else
  // Tecla F7 - Desconto no item
  if (Key = VK_F7) and ((Acao = 'I') or (Acao = 'A'))then
  begin
    //btnDesconto.Click;
    if not(DMOrcamento.fdqryTB_ECFECF_PERMITIR_DESCONTO_TABELA.AsString = 'S') then
    begin
      if (vDescontoExcedente > 0) then
      begin
        MessageDlg('Pré-Venda possui Tabela de preço que não permite desconto.', mtInformation, [mbOk], 0);
        Exit;
      end
    end;

    if (DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_DESCONTO_RATEADO.AsCurrency > 0) then
    begin
      MessageDlg('Pré-Venda possui desconto final.', mtInformation, [mbOk], 0);
      Exit;
    end;

    if (DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_SEQUENCIAL.AsInteger > 0) then
    begin
      if ((DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_STATUS.AsString = 'N') or
          (DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_STATUS.AsString = 'P') or
          (DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_STATUS.AsString = 'Q'))
      then
      begin
        MessageDlg('Não é possível aplicar desconto nesse Produto.', mtInformation, [mbOk], 0);
        Exit;
      end;

      if (UClassOrcamento.VerificarPermissao('Desconto Item')) then
        DescontoItem(DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_SUB_TOTAL.AsCurrency);
    end;
  end
  else
  if ((Shift = [ssCtrl]) and (Key = VK_F9)) then
    InformarCPF
  else
  if ((Shift = [ssCtrl]) and (Key = Ord('A'))) then
    btnOpcoes.Click
  else
  if ((Key = VK_F9) and (TGlobal.GetInstance.EmpTipoEmpresa = 'B')) then
  begin
    btnDevolucao.Click;
  end
  else
  // Tecla F11 - Acrescimo no item
  if (Key = VK_F11) and ((Acao = 'I') or (Acao = 'A')) then
  begin
    //btnAcrescimo.Click;
    if (DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_SEQUENCIAL.AsInteger > 0) then
    begin
      AcrescimoItem(DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_SUB_TOTAL.AsCurrency);
    end;
  end
  else
  //Tecla F6 - Busca Peso Balança
  if (Key = VK_F6) and ((Acao = 'I') or (Acao = 'A')) then
  begin
    if (edtProdutoID.Enabled) then
    begin
      if not(LerPesoBalanca) then
      begin
        Exit;
      end;
    end;
    Exit;
  end
  else
  if (Key = VK_F10) and (btnExcluirItemSel.Enabled) and ((Acao = 'I') or (Acao = 'A')) then
  begin
    btnExcluirItemSel.Click;
    Exit;
  end
  else
  if (Key = VK_F3) and (btnExcluiCodBarras.Enabled) and ((Acao = 'I') or (Acao = 'A'))then
  begin
    btnExcluiCodBarras.Click;
    Exit;
  end
  else
  // Tecla F2 - Filtrar itens
  if (Key = VK_F2) and (btnFiltraItem.Enabled) then
  begin
    btnFiltraItem.Click;
    exit;
  end
  else
  // Tecla F5 - Limpar Filtro
  if (Key = VK_F5) and (btnLimparFiltro.Enabled) then
  begin
//    PrepararAjuda;
    btnLimparFiltro.Click;
    exit;
  end
  else
  if (Key = VK_F4) and (btnParcelas.Enabled) then
  begin
//    PrepararAjuda;
    btnParcelas.Click;
    exit;
  end
  else
  //Tecla [CTRL+G] - Abrir Gaveta
  if ((Shift = [ssCtrl]) and (Key = Ord('G'))) then
  begin
    if (UClassOrcamento.VerificarPermissao('Abrir Gaveta')) then
    begin
      UClassOrcamento.AbrirGaveta;
    end;
    Exit;
  end
  else
  //Tecla [CTRL+G] - Abrir Gaveta
  if ((Shift = [ssCtrl]) and (Key = Ord('C'))) then
  begin
    try
      if (DMOrcamento.fdqryTB_ECFECF_CONTROLA_MESA.AsString <> 'S') then
      begin
        Application.CreateForm(TfrmManVendaOrcamento, frmManVendaOrcamento);
        try
          if (frmManVendaOrcamento.ShowModal = mrOk) then
          begin
            vVenda := frmManVendaOrcamento.vIDOrcamento;
            UClassOrcamento.ImportarComanda(vVenda);
            UClassOrcamento.AbrirQueryListaItem(ParametroAbertura);
            UClassOrcamento.CalcularOrcamento;
          end;
        finally
          FreeAndNil(frmManVendaOrcamento);
        end
      end;
    except
      raise Exception.Create('Erro ao importar a Mesa/Comanda.');
    end;
  end
  else
  if (Shift = [ssAlt]) and (UpperCase(char(Key)) = 'C') then
  begin
    btnComanda.Click;
    Exit;
  end;

  // Tecla F1 - Menu de Ajuda
  if (Key = VK_F1) then
  begin
    PrepararAjuda;
    exit;
  end
  else
  //Tecla [CTRL+S] - Suprimento
  if ((Shift = [ssCtrl]) and (Key = Ord('S'))) then
  begin
    if (VerificarPermissao('Suprimento')) then
      ImprimirSuprimentoSangria('S');
  end
  else
  //Tecla [CTRL+R] - Sangria
  if ((Shift = [ssCtrl]) and (Key = Ord('R'))) then
  begin
    if (VerificarPermissao('Sangria')) then
      ImprimirSuprimentoSangria('R');
  end
  else
  //Tecla [CTRL+P] - Alteração de Preço de Venda do Item.
  if ((Shift = [ssCtrl]) and (Key = Ord('P'))) and ((Acao = 'I') or (Acao = 'A')) then
  begin
    //if not(DMOrcamento.fdqryTB_ORCAMENTOORC_TABELA_PRECO.AsInteger > 0) then
    if (DMOrcamento.fdqryTB_ECFECF_PERMITIR_MUDAR_PRECO.AsString = 'S') then
    begin
      if (VerificarPermissao('Alt. Preco Item')) then
      begin
        try
          Application.CreateForm(TFrmManOrcamentoAjustaPrecoVendaItem, FrmManOrcamentoAjustaPrecoVendaItem);
          if (FrmManOrcamentoAjustaPrecoVendaItem.ShowModal = mrOk) then
          begin
            // Aplicar o novo preço de venda.
            UClassOrcamento.AlteraValorProdutoOrcamentoItem(FrmManOrcamentoAjustaPrecoVendaItem.vValor);
            // Atualizar
            DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.Refresh;
            // Calcular Total Cupom
            UClassOrcamento.CalcularOrcamento;
            AjustarControlesTela('SHOW');
          end;
        finally
          FreeAndNil(FrmOrcamentoLiberaAcao);
        end;
      end;
    end
    else
    begin
      if ((TGlobal.GetInstance.EmpTipoEmpresa = 'B') or (TGlobal.GetInstance.EmpTipoEmpresa = 'R'))  then
      begin
        Application.CreateForm(TFrmManOrcamentoAjustaPrecoVendaItem, FrmManOrcamentoAjustaPrecoVendaItem);
        if (FrmManOrcamentoAjustaPrecoVendaItem.ShowModal = mrOk) then
        begin
          // Aplicar o novo preço de venda.
          UClassOrcamento.AlteraValorProdutoOrcamentoItem(FrmManOrcamentoAjustaPrecoVendaItem.vValor);
          // Atualizar
          DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.Refresh;
          // Calcular Total Cupom
          UClassOrcamento.CalcularOrcamento;
          AjustarControlesTela('SHOW');
        end;
      end
      else
      begin
        MessageDlg('Operação inválida. Venda possui Tabela de preço.', mtInformation, [mbOk], 0);
        Exit;
      end;
    end;
  end
  else
  //Tecla [CTRL+T] - Tabela de preço
  if ((Shift = [ssCtrl]) and (Key = Ord('T'))) and ((Acao = 'I') or (Acao = 'A'))then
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
      MessageDlg('Orçamento já contêm itens.', mtInformation, [mbOk], 0);
    end;
  end;
end;

procedure TFrmManOrcamento.FormResize(Sender: TObject);
begin
  inherited;
  //pnlFundo.Width := Round((Self.Width * 35) / 100);
  pnlCentral.Left := (ClientWidth - pnlCentral.Width) div 2;
  pnlCentral.Top  := (ClientHeight - pnlCentral.Height) div 2;

end;

procedure TFrmManOrcamento.FormShortCut(var Msg: TWMKey; var Handled: Boolean);
begin
  inherited;
  if (Msg.CharCode = VK_TAB) and (edtProdutoID.Focused) and (edtProdutoID.Text <> EmptyStr) then
  begin
    Msg.CharCode := 0;
    gridItens.ActiveView.DataController.BeginUpdate;
    DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.DisableControls;
    try
      if (Length(edtProdutoID.Text) >= 8) then
      begin
        if (StrToCurr(edtQtd.Text) > 0) and (edtProdutoID.Text <> EmptyStr) then
          VenderProduto('EAN', Trim(edtProdutoID.Text), True);
      end
      else
      begin
        MostrarMensagem('Código de Barras não encontrado!');
        Exit;
      end;
    finally
      DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.EnableControls;
      gridItens.ActiveView.DataController.EndUpdate;
    end;
  end;
end;

procedure TFrmManOrcamento.FormShow(Sender: TObject);
var
  ArquivoINI : TIniFile;
begin
  inherited;
  try
    //Self.Height := 734;
    //Self.Width := 1030;
    Self.WindowState := wsMaximized;

    // Carregar Configuração do grid
    if FileExists(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini') then
      gridItensDBTableView1.RestoreFromIniFile(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini');

    ArquivoINI := TIniFile.Create(ExtractFilePath(Application.ExeName) + 'Conf.INI');
    try
      vFonteGrid := ArquivoINI.ReadInteger('CONSULTA', 'GRID_FONTE', vFonteGrid);
    finally
      ArquivoINI.Free;
    end;

    vCancelando := False;
    vDevolvendo := False;
    vDescontoExcedente := 0;

    UClassOrcamento.IniciarCadastro(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger;
    AjustarControlesTela('SHOW');
    CarregarImagemProduto;

    if (Acao = 'I') then
    begin
      if TGlobal.GetInstance.VerificaFormularioAberto(TFrmMovOrcamento) then
        TGlobal.GetInstance.vIdOrigemNFCe := DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger;
    end;

    if TGlobal.GetInstance.VerificaFormularioAberto(TfrmManMapaMesaTouch) then
      TGlobal.GetInstance.vIdOrigemNFCe := DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger;

    if ((Acao = 'I') or (Acao = 'A')) then
      UClassOrcamento.OnCalcFields;

    //Mostrar os dados do cliente
    CarregarDadosCliente;

    //Se for pra carregar a consulta com os dados
    if (DMOrcamento.fdqryTB_ECFECF_TIPO_CONSULTA.AsString = 'S') then
    begin
      if not(DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_TOTAL.AsCurrency > 0) then
      begin
        AbrirVendaComCliente;
        CarregarDadosCliente;
      end;
    end;

  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOrcamento.fdqryTB_ORCAMENTO), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TFrmManOrcamento.gridItensDBTableView1CustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;

  if (vFonteGrid > 0) then
    ACanvas.Canvas.Font.Size := vFonteGrid;

  if (AViewInfo.GridRecord.Values[cxgrdbclmnNCM_STATUS.Index] = 'I') then
    ACanvas.Canvas.Font.Color := $000000B9;

  if (AViewInfo.GridRecord.Values[cxgrdbclmnNCM_STATUS.Index] = 'I') then
    ACanvas.Canvas.Font.Color := $000000B9;

  if (ifthen(DMOrcamento.fdqryTB_ECFECF_VENDER_ESTOQUE_NEGATIVO.AsString = 'S', 'S', 'N') = 'S') and
     (ifthen(DMOrcamento.fdqryTB_ECFECF_MOSTRAR_ABAIXO_MINIMO.AsString = 'S', 'S', 'N') = 'S')
  then
  begin
    if (DMOrcamento.fdqryTB_ECFECF_MOSTRAR_QUAL_ESTOQUE.AsString = 'D') then
    begin
      if (AViewInfo.GridRecord.Values[cxgrdbclmnItensDBTableView1ESTOQUE_PRODUTO.Index] <=
         AViewInfo.GridRecord.Values[cxgrdbclmnItensDBTableView1PRD_ESTOQUE_MINIMO.Index])
      then
        ACanvas.Canvas.Font.Color := $00004AE6;
    end
    else
    if (DMOrcamento.fdqryTB_ECFECF_MOSTRAR_QUAL_ESTOQUE.AsString = 'L') then
    begin
      if (AViewInfo.GridRecord.Values[cxgrdbclmnItensDBTableView1ESTOQUE_PRODUTO_NF.Index] <=
         AViewInfo.GridRecord.Values[cxgrdbclmnItensDBTableView1PRD_ESTOQUE_MINIMO_NF.Index])
      then
        ACanvas.Canvas.Font.Color := $00004AE6;
    end;
  end;
end;

procedure TFrmManOrcamento.gridItensDBTableView1FocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
//var
//  vObjProduto : TProduto;
begin
  inherited;
//  vObjProduto := UClassProduto.RetornarDadosProduto(DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_PRODUTO.AsInteger);
//  try
//    MostrarDadosProduto(vObjProduto);
//  finally
//    FreeAndNil(vObjProduto);
//  end;
end;

procedure TFrmManOrcamento.gridItensDBTableView1GetCellHeight(Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord; AItem: TcxCustomGridTableItem; ACellViewInfo: TcxGridTableDataCellViewInfo;
  var AHeight: Integer);
begin
  inherited;
  if (vFonteGrid > 0) then
    AHeight := Round(vFonteGrid * 2.1);
end;

procedure TFrmManOrcamento.gridItensDBTableView1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (vCancelando) and (Key = VK_RETURN)then
  begin
    vCancelando := False;
    UClassOrcamento.CancelarItem;
    UClassOrcamento.LimparQueryItens;
    UClassOrcamento.AbrirQueryListaItem(ParametroAbertura);
    UClassOrcamento.CalcularOrcamento;
    AjustarControlesTela('CANCELADO');
  end;
end;

procedure TFrmManOrcamento.ImprimirSuprimentoSangria(pTipo: string);
var
  ParametroAberturaSupSan: TParametro;
begin
    //Abre tela para digitar o suprimento
  if (pTipo = 'S') then
    ParametroAberturaSupSan.pString01 := 'Suprimento'
  else
  if (pTipo = 'R') then
    ParametroAberturaSupSan.pString01 := 'Sangria';
  try
    FrmOrcamentoSuprimentoSangria := TFrmOrcamentoSuprimentoSangria.Create(Self, '', ParametroAberturaSupSan);
    if (FrmOrcamentoSuprimentoSangria.ShowModal = mrOk) then
    begin
      lblProduto.Caption := IfThen(pTipo = 'S', 'Suprimento', 'Sangria') + ' emitido com sucesso.';
    end;
  finally
    FreeAndNil(FrmOrcamentoSuprimentoSangria);
  end;
end;

procedure TFrmManOrcamento.InformarCPF;
var
  vValor: String;
begin
  vValor := UClassOrcamento.RetornarValorTecladoTouch('Informar CPF/CNPJ', false);
  if (vValor = EmptyStr) then
    exit
  else
  if (vValor = '-1') then
    exit;

  DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE_CNPJ_CPF.AsString := vValor;

  CarregarDadosCliente;
end;

function TFrmManOrcamento.LerPesoBalanca(): Boolean;
var
  vRetornoBal, vTimeOut: Integer;
  cRetorno : String;
  Peso: Double;
begin
  //Se houver conexão aberta, Fecha a conexão
  if DMOrcamento.ECFBuscaPeso.Ativo then
    DMOrcamento.ECFBuscaPeso.Desativar;
  {Conecta com a balança}
  try
    Result := False;
    DMOrcamento.ECFBuscaPeso.Ativar;
    vTimeOut := 2000;
    Peso := DMOrcamento.ECFBuscaPeso.LePeso(vTimeOut);
    cRetorno := FormatFloat('##0.000', Peso);
    vRetornoBal := Trunc(DMOrcamento.ECFBuscaPeso.UltimoPesoLido);
    case vRetornoBal of
      -1 : lblMensagem.Caption := 'Peso Instável! Tente Nova Leitura' ;
      -2 : lblMensagem.Caption := 'Peso Negativo!' ;
     -10 : lblMensagem.Caption := 'Sobrepeso!' ;
    end;

    if (Peso > 0) then
    begin
      Result := True;
      edtQtd.Text := cRetorno;
      edtProdutoID.Enabled := True;
      if (pnlDadosProduto.Visible) and (edtProdutoID.Enabled) then
        edtProdutoID.SetFocus;
    end;

    DMOrcamento.ECFBuscaPeso.Desativar;
  except
    on E : Exception do
    begin
      MessageBox(Handle, PWideChar('Erro ao ler peso' + #13 + E.Message), 'Atenção', MB_ICONEXCLAMATION + MB_OK);
      Exit;
    end;
  end;
end;

procedure TFrmManOrcamento.mntmAcrescimoItem1Click(Sender: TObject);
var
  KeyCode: Word; // <--- Declare uma variável local
begin
  inherited;
  // Se o objetivo é apenas simular a tecla F3 no FormKeyDown:
  KeyCode := VK_F11; // <--- Atribua a constante à variável
  FormKeyDown(Self, KeyCode, []); // <--- Passe a variável aqui
end;

procedure TFrmManOrcamento.mntmBuscarpesobalanca1Click(Sender: TObject);
var
  KeyCode: Word; // <--- Declare uma variável local
begin
  inherited;
  // Se o objetivo é apenas simular a tecla F3 no FormKeyDown:
  KeyCode := VK_F6; // <--- Atribua a constante à variável
  FormKeyDown(Self, KeyCode, []); // <--- Passe a variável aqui
end;

procedure TFrmManOrcamento.mntmDescontoItem1Click(Sender: TObject);
var
  KeyCode: Word; // <--- Declare uma variável local
begin
  inherited;
  // Se o objetivo é apenas simular a tecla F3 no FormKeyDown:
  KeyCode := VK_F7; // <--- Atribua a constante à variável
  FormKeyDown(Self, KeyCode, []); // <--- Passe a variável aqui
end;

procedure TFrmManOrcamento.mntmExcluirItem1Click(Sender: TObject);
var
  KeyCode: Word; // <--- Declare uma variável local
begin
  inherited;
  // Se o objetivo é apenas simular a tecla F3 no FormKeyDown:
  KeyCode := VK_F10; // <--- Atribua a constante à variável
  FormKeyDown(Self, KeyCode, []); // <--- Passe a variável aqui
end;

procedure TFrmManOrcamento.mntmExcluirporCodigo1Click(Sender: TObject);
var
  KeyCode: Word; // <--- Declare uma variável local
begin
  inherited;
  // Se o objetivo é apenas simular a tecla F3 no FormKeyDown:
  KeyCode := VK_F3; // <--- Atribua a constante à variável
  FormKeyDown(Self, KeyCode, []); // <--- Passe a variável aqui
end;

procedure TFrmManOrcamento.mntmFinalizar1Click(Sender: TObject);
var
  KeyCode: Word; // <--- Declare uma variável local
begin
  inherited;
  // Se o objetivo é apenas simular a tecla F3 no FormKeyDown:
  KeyCode := VK_F10; // <--- Atribua a constante à variável
  FormKeyDown(Self, KeyCode, []); // <--- Passe a variável aqui
end;

procedure TFrmManOrcamento.mntmGravar1Click(Sender: TObject);
var
  KeyCode: Word; // <--- Declare uma variável local
begin
  inherited;
  // Se o objetivo é apenas simular a tecla F3 no FormKeyDown:
  KeyCode := VK_F12; // <--- Atribua a constante à variável
  FormKeyDown(Self, KeyCode, []); // <--- Passe a variável aqui
end;

procedure TFrmManOrcamento.mntmIndentificarCliente1Click(Sender: TObject);
var
  KeyCode: Word; // <--- Declare uma variável local
begin
  inherited;
  // Se o objetivo é apenas simular a tecla F3 no FormKeyDown:
  KeyCode := VK_F8; // <--- Atribua a constante à variável
  FormKeyDown(Self, KeyCode, []); // <--- Passe a variável aqui
end;

procedure TFrmManOrcamento.mntmInformarCPF1Click(Sender: TObject);
var
  KeyCode: Word; // <--- Declare uma variável local
begin
  inherited;
  // Se o objetivo é apenas simular a tecla F3 no FormKeyDown:
  KeyCode := VK_F9; // <--- Atribua a constante à variável
  FormKeyDown(Self, KeyCode, [ssCtrl]); // <--- Passe a variável aqui
end;

procedure TFrmManOrcamento.mntmPesquisarProduto1Click(Sender: TObject);
var
  KeyCode: Word; // <--- Declare uma variável local
begin
  inherited;
  // Se o objetivo é apenas simular a tecla F3 no FormKeyDown:
  KeyCode := VK_F4; // <--- Atribua a constante à variável
  FormKeyDown(Self, KeyCode, []); // <--- Passe a variável aqui
end;

procedure TFrmManOrcamento.mntmSangria1Click(Sender: TObject);
var
  KeyCode: Word; // <--- Declare uma variável local
begin
  inherited;
  // Se o objetivo é apenas simular a tecla F3 no FormKeyDown:
  KeyCode := Ord('R');  // <--- Atribua a constante à variável
  FormKeyDown(Self, KeyCode, [ssCtrl]); // <--- Passe a variável aqui
end;

procedure TFrmManOrcamento.mntmSuprimento1Click(Sender: TObject);
var
  KeyCode: Word; // <--- Declare uma variável local
begin
  inherited;
  // Se o objetivo é apenas simular a tecla F3 no FormKeyDown:
  KeyCode := Ord('S');  // <--- Atribua a constante à variável
  FormKeyDown(Self, KeyCode, [ssCtrl]); // <--- Passe a variável aqui
end;

procedure TFrmManOrcamento.MostrarDadosProduto(pObjProduto: Tproduto);
begin
  if (vDevolvendo = True) then
  begin
    lblProduto.Font.Color       := clRed;
    lblProduto.Caption          := 'DEVOLUÇÃO DO PRODUTO: ' + sLineBreak + pObjProduto.PrdDescricao;
    //lblDescricaoProduto.Caption := pObjProduto.PrdDescricao;
  end
  else
  begin
    lblProduto.Font.Color       := clBlack;
    lblProduto.Caption          := pObjProduto.PrdDescricao;
    //lblDescricaoProduto.Caption := pObjProduto.PrdDescricao;
  end;

  if FilesExists(pObjProduto.PrdFoto) then
    imgProduto.Picture.LoadFromFile(pObjProduto.PrdFoto)
  else
    CarregarImagemProduto;
end;

procedure TFrmManOrcamento.MostrarMensagem(pMensagem: string);
begin
  Application.CreateForm(TFrmProdutoNaoCadastrado, FrmProdutoNaoCadastrado);
  try
    FrmProdutoNaoCadastrado.vDescricao := pMensagem;
    FrmProdutoNaoCadastrado.ShowModal;
    edtProdutoID.Clear;
  finally
    FreeAndNil(FrmProdutoNaoCadastrado);
  end;
end;

procedure TFrmManOrcamento.NotaFiscalVendaConsumidor(pAcao: string);
begin
end;

procedure TFrmManOrcamento.PrepararAjuda;
begin
end;

procedure TFrmManOrcamento.VenderProduto(pAcao, pCodigo: string; pApenasCodBarras: Boolean);  // ID, EAN, BALANCA
var
  vObjProduto: TProduto;
  vobjProdCodBarras: TProdutoCodBarras;
  vObjProdConvUN: TProdutoUnidade;
  vQtde, vQtdeEstoque, vValorPromQtde, vValorBalanca, vFracionado, vTabelaValor, vValorProdutoTabela: Currency;
  vProdutoId, vProdFracao: Integer;
  vProdutoDigitado, vStatus, pReferencia: string;
  vAgenda: TParametro;
begin
  try
    vProdutoDigitado := Trim(pCodigo);
    vProdFracao      := 0;
    vProdutoId       := 0;
    vValorBalanca    := 0;
    vFracionado      := 0;
    vTabelaValor     := 0;
    vValorProdutoTabela := 0;
    pReferencia      := EmptyStr;
    // Verifica se esta em promoção
    vStatus := 'A';

    // Armazena qtde
    if (StrToCurr(edtQtd.Text) > 0) then
      vQtde := StrToCurr(edtQtd.Text)
    else
      vQtde := 1;

    // Verifica se EAN é de Etiqueta de balança
    if (Length(vProdutoDigitado) >= 13) and (Copy(vProdutoDigitado, 01, 01) = DMOrcamento.fdqryTB_ECFECF_BAL_CODIGO.AsString) then
    begin
      pAcao := 'BALANCA';
      pCodigo := Copy(vProdutoDigitado,
                      DMOrcamento.fdqryTB_ECFECF_BAL_INICIO.AsInteger,
                      DMOrcamento.fdqryTB_ECFECF_BAL_TAMANHO.AsInteger);
      vValorBalanca := (StrToCurr(Copy(vProdutoDigitado, 8, 5)) / 100);
      vProdutoId := UClassProduto.RetonarProdutoCodBalanca(pCodigo);
    end;

    // Buscar Id do produto pelo Codigo de barras
    if (pAcao = 'EAN') then
    begin
      vobjProdCodBarras := UClassProduto.RetonarProdutoCodBarras(pCodigo);
      try
        vProdutoId := vobjProdCodBarras.PrdcProduto;
        if (vobjProdCodBarras.PrdcConversao = 'S') then
          pAcao := 'CONV.UN';
      finally
        FreeAndNil(vobjProdCodBarras);
      end;
    end;

    // Se não encontrar pelo cod barras busca pelo ID
    if (not(pApenasCodBarras)) and (vProdutoId = 0) then
      vProdutoId := StrToIntDef(pCodigo, 0);

    if (TGlobal.GetInstance.EmpTipoEmpresa = 'B') then
    begin
      if (vProdutoId = 0) then
        pReferencia := vProdutoDigitado;
    end;

    //Retorna os dados do produto
    vObjProduto := UClassProduto.RetornarDadosProdutoFrenteFiscal(vProdutoId,
                                                                  vProdutoDigitado,
                                                                 (DMOrcamento.fdqryTB_ECFECF_VENDER_ESTOQUE_NEGATIVO.AsString = 'N'));
    try
      //Vejo qual preço é o padrão
      if (DMOrcamento.fdqryTB_ECFECF_PRECO_PADRAO.AsString = 'C') then
        vObjProduto.PrdPrecoVenda := vObjProduto.PrdPrecoCusto;

      if (vObjProduto.PrdID = 0) then
      begin
        try
          PlaySound('ProdutoNaoCadastrado.wav', 1, SND_ASYNC);
        except
          //Except Silencioso
        end;
        MostrarMensagem('Produto não cadastrado!');
        Exit;
      end
      else
      if (vObjProduto.PrdStatus = 'I') then
      begin
        MostrarMensagem('Produto Inativo!');
        Exit;
      end
      else
      if (vObjProduto.PrdPrecoVenda <= 0) then
      begin
        MostrarMensagem('Produto sem preço de venda!');
        Exit;
      end
      else
      if (pAcao = 'BALANCA') and (vObjProduto.PrdTipoProduto <> 'B') then
      begin
        MostrarMensagem('Produto encontrado não é de Balança!');
        Exit;
      end;

      //Buscar peso automático
      if ((vObjProduto.PrdTipoProduto = 'B') and (pAcao <> 'BALANCA')) then
      begin
        if DMOrcamento.fdqryTB_ECFECF_BAL_BUSCA_PESO.AsString = 'A' then
        begin
          lblMensagem.Caption := 'Lendo peso da balança. Aguarde...';
          lblMensagem.Refresh;
          if not(LerPesoBalanca) then
          begin
            lblMensagem.Caption := 'Erro ao ler o peso da balança.';
            lblMensagem.Refresh;
            MostrarMensagem('Erro ao ler o peso da balança.');
            Exit;
          end;
          vQtde := StrToFloat(edtQtd.Text);
          vObjProduto.PrdQtdeEstoque := vQtde;
          lblMensagem.Caption := EmptyStr;
          lblMensagem.Refresh;
        end;
      end;

      if ((DMOrcamento.fdqryTB_ECFECF_VENDER_ESTOQUE_NEGATIVO.AsString = 'N') and (vObjProduto.PrdControlaEstoque <> 'N')) then
      begin
         //Estoque deposito
         if (DMOrcamento.fdqryTB_ECFECF_QUAL_ESTOQUE_BAIXAR.AsString = 'P') then
           vObjProduto.PrdEstoque := UClassProduto.RetornarEstoqueProduto(vObjProduto.PrdID)
         else //Estoque Loja
           vObjProduto.PrdEstoque := UClassProduto.RetornarEstoqueProdutoNF(vObjProduto.PrdID);

        if not(vObjProduto.PrdGrupoExportar = 'N') then
        begin
          //Estoque zerado
          if (vObjProduto.PrdEstoque = 0) then
          begin
            MostrarMensagem('Produto com estoque zerado.');
            Exit;
          end;
          //Estoque menor que zero
          if (vObjProduto.PrdEstoque < 0) then
          begin
            MostrarMensagem('Produto com estoque negativo.');
            Exit;
          end;
          //Estoque insuficiente
          if ((vObjProduto.PrdEstoque - vQtde) < 0) then
          begin
            MostrarMensagem('Produto com estoque insuficiente.' + sLineBreak + 'Estoque Atual: ' + FormatFloat('###,##0.000', vObjProduto.PrdEstoque));
            Exit;
          end;
        end;
      end;

      //Verifico se posso vender fracionado
      vProdFracao := UClassOrcamento.VerificaSeProdutoFracionado(DMOrcamento.fdqryTB_ECFECF_ID.AsInteger, vObjProduto.PrdUNVenda);
      if ((vProdFracao = 0) and (Frac(vQtde) > 0)) then
      begin
        MostrarMensagem('Produto não pode ser fracionado.');
        AjustarControlesTela('SHOW');
        Exit;
      end;

      if (pAcao = 'CONV.UN') then
      begin
        vObjProdConvUN := UClassProduto.RetornarDadosConvUN(vObjProduto.PrdID, 0, pCodigo);
        try
          vObjProduto.PrdCodBarras  := vObjProdConvUN.PrduCodBarras;
          vObjProduto.PrdPrecoVenda := vObjProdConvUN.PrduPrecoVenda;
          vObjProduto.PrdUNVenda    := vObjProdConvUN.PrduUnidade;
          vObjProduto.PrdFatorConv  := vObjProdConvUN.PrduFatorConversao;
          vObjProduto.PrdQtdeConversao  := vObjProdConvUN.PrduQuantidade;
          vObjProduto.PrdFatorConv  := vObjProdConvUN.PrduFatorConversao;
          if (vObjProduto.PrdFatorConv = 'M') then
            vObjProduto.PrdQtdeEstoque := (vQtde * vObjProduto.PrdQtdeConversao)
          else // Se for Dividir
          if (vObjProduto.PrdFatorConv = 'D') then
            vObjProduto.PrdQtdeEstoque := (vQtde / vObjProduto.PrdQtdeConversao)
          else
            vObjProduto.PrdQtdeEstoque := (vQtde);
        finally
          FreeAndNil(vObjProdConvUN);
        end;
      end
      else
      begin
        if (vObjProduto.PrdCodBarras = EmptyStr) then
          vObjProduto.PrdCodBarras := pCodigo;

        vObjProduto.PrdQtdeEstoque := (vQtde);

        if (vObjProduto.PrdDtIniProm <= getDate) and (getDate <= vObjProduto.PrdDtFimProm) then
        begin
          vObjProduto.PrdPrecoVenda := vObjProduto.PrdValorProm;
          vStatus := 'P';
        end;

        if (pAcao = 'BALANCA') then
        begin
          //Aqui pego a quantidade que veio da etiqueta da balança
          vQtde := StrToFloat(FormatFloat('###,##0.000', (vValorBalanca / vObjProduto.PrdPrecoVenda)));
          vObjProduto.PrdQtdeEstoque := vQtde;
        end
        else
        begin
          vValorPromQtde := UClassProduto.RetornarPromocaoQtde(vObjProduto.PrdID, vQtde);
          if (vValorPromQtde > 0) then
          begin
            vObjProduto.PrdPrecoVenda := vValorPromQtde;
            vStatus := 'Q';
          end;
          vObjProduto.PrdStatus := vStatus;
        end;
      end;

      if (vDevolvendo = True) then
      begin
        vObjProduto.PrdStatus := 'R';
        if not(vObjProduto.PrdEspecial = 'S') then
          vObjProduto.PrdPrecoVenda := (vObjProduto.PrdPrecoVenda * -1)
        else
          vObjProduto.PrdPrecoVenda := (vObjProduto.PrdPrecoVarejo * -1);
      end;

      if not(vObjProduto.PrdEspecial = 'S') then
      begin
        //Se for semijoias não aplica a tabela
//        if (TGlobal.GetInstance.EmpTipoEmpresa = 'B') then
//        begin
//          if (vStatus <> 'P') then
//          begin
//            if (DMOrcamento.fdqryTB_ECFECF_VAREJO_SHOPPING.AsInteger = 1) then
//            begin
//              vTabelaValor := TGlobal.GetInstance.Arredondar(((TGlobal.GetInstance.Arredondar(vObjProduto.PrdPrecoVenda, 4) *
//                                                               TGlobal.GetInstance.EmpcSemiJoiaShopping) / 100), 2);
//
//              vObjProduto.PrdPrecoVenda := vObjProduto.PrdPrecoVenda + vTabelaValor;
//            end
//            else
//            begin
//              vTabelaValor := TGlobal.GetInstance.Arredondar(((TGlobal.GetInstance.Arredondar(vObjProduto.PrdPrecoVenda, 4) *
//                                                               TGlobal.GetInstance.EmpcSemiJoiaVarejo) / 100), 2);
//
//              vObjProduto.PrdPrecoVenda := vObjProduto.PrdPrecoVenda - vTabelaValor;
//            end;
//          end;
//        end
//        else
//        begin
          if ((DMOrcamento.fdqryTB_ORCAMENTOORC_TABELA_PRECO.AsInteger > 0) and
             not(vObjProduto.PrdStatus = 'P'))
          then
          begin
            vValorProdutoTabela := UClassTabelaPreco.RetornarValorProdutoTabela(DMOrcamento.fdqryTB_ORCAMENTOORC_TABELA_PRECO.AsInteger,
                                                                                vObjProduto.PrdID);

            if (vValorProdutoTabela > 0) then
              vObjProduto.PrdPrecoVenda := vValorProdutoTabela
            else
            begin
              vTabelaValor := TGlobal.GetInstance.Arredondar(((TGlobal.GetInstance.Arredondar(vObjProduto.PrdPrecoVenda, 4) *
                                                               DMOrcamento.fdqryTB_ORCAMENTOORC_TABELA_PRECO_VALOR.AsCurrency) / 100), 2);

              if (DMOrcamento.fdqryTB_ORCAMENTOORC_TABELA_PRECO_TIPO.AsString = 'A') then
                vObjProduto.PrdPrecoVenda := vObjProduto.PrdPrecoVenda + vTabelaValor
              else
                vObjProduto.PrdPrecoVenda := vObjProduto.PrdPrecoVenda - vTabelaValor;
            end;
          end;
//        end;
      end
      else
      begin
        if (TGlobal.GetInstance.EmpTipoEmpresa = 'B') then
        begin
          if (DMOrcamento.fdqryTB_ECFECF_VAREJO_SHOPPING.AsInteger = 1) then
            vObjProduto.PrdPrecoVenda := vObjProduto.PrdPrecoShopping
          else
            vObjProduto.PrdPrecoVenda := vObjProduto.PrdPrecoVarejo;
        end;
      end;

      if ((TGlobal.GetInstance.EmpcUsarPrecoPrazoProduto = 'S') and
         (DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsInteger <>
          DMOrcamento.fdqryTB_ECFECF_CODIGO_CONSUMIDOR.AsInteger))
      then
        vObjProduto.PrdPrecoVenda := vObjProduto.PrdPrecoShopping;

      if (edtProdutoID.Text = EmptyStr) then
        edtProdutoID.Text := pCodigo;

      if (vObjProduto.PrdTipoProduto = 'G') then
      begin
        Application.CreateForm(TFrmManOrcamentoObservacaoItem, FrmManOrcamentoObservacaoItem);
        try
          FrmManOrcamentoObservacaoItem.ShowModal;
        finally
          vObjProduto.PrdObsItem := ParametroAbertura.pString01;
          ParametroAbertura.pString01 := EmptyStr;
          FreeAndNil(FrmManOrcamentoObservacaoItem);
        end;
      end;

      if (vObjProduto.PrdAplicaDesconto = 'N') then
        vObjProduto.PrdStatus := 'N';

      if (DMOrcamento.fdqryTB_ECFECF_NFCE_SERIE.AsInteger > 0) then
      begin
        if (vObjProduto.PrdNCMStatus = 'I') then
        begin
//          MostrarMensagem('NCM do produto Inativo.');
//          Exit;
        end;
      end;

      //se for vender no preço de custo
      if (vClientePreco = 'C') Then
        vObjProduto.PrdPrecoVenda := vObjProduto.PrdPrecoCusto;

      vObjProduto.PrdDescricao := vObjProduto.PrdDescricao +
                                  sLineBreak +
                                  FormatFloat('###0.0000', vQtde) +
                                  ' X ' +
                                  FormatFloat('###0.00', vObjProduto.PrdPrecoVenda) +
                                  ' = ' +
                                  FormatFloat('###0.00', vObjProduto.PrdPrecoVenda * vQtde);

      // Exibe descrição do Produto no cabeçalho da tela
      MostrarDadosProduto(vObjProduto);

      if (TGlobal.GetInstance.EmpTipoEmpresa = 'P') then
      begin
        if (UClassOrcamento.VerificarSeExistePrecoExcluisivo(vObjProduto.PrdID) > 0) then
        begin
          Application.CreateForm(TfrmManVendaPrecoLicitacao, frmManVendaPrecoLicitacao);
          try
            frmManVendaPrecoLicitacao.ParametroAbertura.pInteger01 := vObjProduto.PrdID;

            if (frmManVendaPrecoLicitacao.ShowModal = mrOk) then
            begin
              // Vender o Produto
              vObjProduto.PrdSeqPrcLicitacao := DMOrcamento.fdqryLISTA_PRC_LICITACAOPRPL_ID.AsInteger;
              vObjProduto.PrdPrecoVenda := DMOrcamento.fdqryLISTA_PRC_LICITACAOPRPL_PRECO_VENDA.AsCurrency;
              UClassOrcamento.IncluirOrcamentoItem(vObjProduto,
                                                   vQtde,
                                                   vProdutoDigitado);
            end;
          finally
            FreeAndNil(frmManVendaPrecoLicitacao);
            DMOrcamento.fdqryLISTA_PRC_LICITACAO.Close;
          end;
        end
        else
        if ((vObjProduto.PrdEspecial = 'S') and (vObjProduto.PrdValidade > 0)) then
        begin
          Application.CreateForm(TfrmManAgendamentoHorario, frmManAgendamentoHorario);
          try
            frmManAgendamentoHorario.Acao := 'I';
            frmManAgendamentoHorario.ParametroAbertura.pInteger02 := vObjProduto.PrdValidade;
            frmManAgendamentoHorario.ParametroAbertura.pInteger03 := DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsInteger;
            frmManAgendamentoHorario.ParametroAbertura.pInteger04 := vObjProduto.PrdID;
            frmManAgendamentoHorario.ParametroAbertura.pString01 := 'PROXIMA APLICACAO ' + vObjProduto.PrdDescricao;
            if (frmManAgendamentoHorario.ShowModal = mrOk) then
            begin
              FrmPrincipal.MostrarDadosAgendamentoPetShop;
              // Vender o Produto
              UClassOrcamento.IncluirOrcamentoItem(vObjProduto,
                                                   vQtde,
                                                   vProdutoDigitado);
            end;
          finally
            FreeAndNil(frmManAgendamentoHorario);
          end;
        end
        else
        begin
          UClassOrcamento.IncluirOrcamentoItem(vObjProduto,
                                               vQtde,
                                               vProdutoDigitado);

        end;
      end
      else
      begin
        // Vender o Produto
        UClassOrcamento.IncluirOrcamentoItem(vObjProduto,
                                             vQtde,
                                             vProdutoDigitado);
      end;

      // Imprimir Item do Cupom na Tela
      UClassOrcamento.AbrirQueryListaItem(ParametroAbertura);
      // Calcular Total
      UClassOrcamento.CalcularOrcamento;
      if (DMOrcamento.fdtrnsOrcamento.Active) then
        DMOrcamento.fdtrnsOrcamento.CommitRetaining;
    finally
      FreeAndNil(vObjProduto);
    end;
  except
    on E : Exception do
    begin
      edtProdutoID.Clear;
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOrcamento.fdqryTB_ORCAMENTO), mtWarning, [mbOK], 0);
    end;
  end;
end;


end.



