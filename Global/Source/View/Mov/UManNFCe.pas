unit UManNFCe;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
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
  dxSkinXmas2008Blue, cxContainer, cxEdit, dxGDIPlusClasses, cxTextEdit,
  cxCurrencyEdit, cxDBEdit, Vcl.Imaging.jpeg, cxListBox, ACBrLCB, ACBrUtil,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, Data.DB, cxDBData, cxImageComboBox, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridCustomView,
  cxGrid, cxButtonEdit, System.Actions, Vcl.ActnList, cxDBLabel, cxLabel,
  System.StrUtils, cxMemo, UClassProduto, Winapi.MMSystem,
  cxGridCustomPopupMenu, cxGridPopupMenu, Vcl.Mask, JvExMask, JvToolEdit,
  JvDBControls, Vcl.Menus, cxButtons, System.DateUtils, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinWXI, dxUIAClasses, dxDateRanges,
  dxScrollbarAnnotations, dxBarBuiltInMenu;

type
  TfrmManNFCe = class(TFrmManPadrao)
    pnlCupom: TPanel;
    pnlFundo: TPanel;
    pnlInformacaoProduto: TPanel;
    pnlVendaItem: TPanel;
    lbl1: TLabel;
    edtProdutoID: TEdit;
    edtQtd: TEdit;
    pnlMensagem: TPanel;
    tmrVendeItem: TTimer;
    AcBrFilaCodBarrasFila: TACBrLCB;
    gridItens: TcxGrid;
    gridItensDBTableView1: TcxGridDBTableView;
    gridItensDBTableView1NFI_STATUS: TcxGridDBColumn;
    gridItensDBTableView1NFI_SEQUENCIA: TcxGridDBColumn;
    gridItensDBTableView1NFI_PRODUTO_DIGITADO: TcxGridDBColumn;
    gridItensDBTableView1NFI_PRODUTO: TcxGridDBColumn;
    gridItensDBTableView1PRD_DESCRICAO: TcxGridDBColumn;
    gridItensDBTableView1NFI_QUANTIDADE: TcxGridDBColumn;
    gridItensDBTableView1NFI_VALOR_UNITARIO: TcxGridDBColumn;
    gridItensDBTableView1NFI_VALOR_TOTAL: TcxGridDBColumn;
    gridItensDBTableView1NFI_VALOR_DESCONTO: TcxGridDBColumn;
    gridItensDBTableView1NFI_VALOR_DESPESAS: TcxGridDBColumn;
    gridItensDBTableView1NFI_UNIDADE: TcxGridDBColumn;
    gridItensLevel1: TcxGridLevel;
    grpProduto: TGroupBox;
    lblProduto: TLabel;
    actlstProduto: TActionList;
    statNFCe: TStatusBar;
    pnlTotais: TPanel;
    lblMensagem: TLabel;
    pnl2: TPanel;
    lbl3: TLabel;
    dbedtNF_VALOR_PRODUTOS: TcxDBCurrencyEdit;
    dbedtNF_VOLUME: TcxDBCurrencyEdit;
    lbl2: TLabel;
    pgcFotoObservacao: TPageControl;
    tsFoto: TTabSheet;
    pnlFotoProduto: TPanel;
    imgProduto: TImage;
    tsObservacao: TTabSheet;
    dbedtNF_DADOS_ADICIONAIS: TcxDBMemo;
    btnParcelas: TBitBtn;
    cxGridPopupMenu1: TcxGridPopupMenu;
    cxstyl1: TcxStyle;
    cxstyl2: TcxStyle;
    cxstyl3: TcxStyle;
    edtRazaoSocial: TcxTextEdit;
    Label4: TLabel;
    dbedtClienteNFce: TcxDBTextEdit;
    pmOpcoes: TPopupMenu;
    NORMAL1: TMenuItem;
    mniPROMOO1: TMenuItem;
    mniPROMOOPORQUANTIDDE1: TMenuItem;
    mniDESCONTO1: TMenuItem;
    NOAPLICADESCONTO1: TMenuItem;
    img5: TImage;
    lbl5: TLabel;
    lbl8: TLabel;
    img4: TImage;
    img6: TImage;
    lbl6: TLabel;
    img3: TImage;
    lbl7: TLabel;
    pnlMenuAjuda: TPanel;
    pnlAcrescimoItem: TPanel;
    imgAcrescimoItem: TImage;
    lblAcrescimoItem: TLabel;
    pnlCancelaItem: TPanel;
    imgCancelarItem: TImage;
    lblCancelarItem: TLabel;
    pnlDescontoItem: TPanel;
    imgDescontoItem: TImage;
    lblDescontoItem: TLabel;
    Panel2: TPanel;
    Label3: TLabel;
    Image2: TImage;
    Panel4: TPanel;
    Image5: TImage;
    Label5: TLabel;
    Panel5: TPanel;
    Image6: TImage;
    Label8: TLabel;
    Panel3: TPanel;
    img7: TImage;
    lbl9: TLabel;
    pnlAlteraPreco: TPanel;
    Image1: TImage;
    Label1: TLabel;
    gridItensDBTableView1NFI_CFOP: TcxGridDBColumn;
    gridItensDBTableView1NFI_NCM: TcxGridDBColumn;
    gridItensDBTableView1NFI_CEST: TcxGridDBColumn;
    gridItensDBTableView1CST_CSOSN: TcxGridDBColumn;
    btnAtualizaNCM: TBitBtn;
    gridItensDBTableView1NCM_STATUS: TcxGridDBColumn;
    tmr1: TTimer;
    Panel1: TPanel;
    Image3: TImage;
    Label2: TLabel;
    procedure FormShow(Sender: TObject);
    procedure AcBrFilaCodBarrasFilaLeCodigo(Sender: TObject);
    procedure edtProdutoIDKeyPress(Sender: TObject; var Key: Char);
    procedure edtProdutoIDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnParcelasClick(Sender: TObject);
    procedure dbedtNF_CLIENTEExit(Sender: TObject);
    procedure gridItensDBTableView1CellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure gridItensDBTableView1NFI_NCMCustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure btnAtualizaNCMClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure dbedtClienteNFceKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    procedure AjustarControlesTela(pSituacao: string);
    procedure AlterarQuantidade();
    procedure VenderProduto(pAcao, pCodigo: string; pApenasCodBarras: Boolean);
    procedure MostrarDadosProduto(pObjProduto: Tproduto);
    procedure CarregarImagemProduto();
    procedure MostrarMensagem(pMensagem: string);
    function LerPesoBalanca(): Boolean;
    procedure AbrirTelaFinalizarNFCe();
    procedure AbrirTelaPesquisaProduto;
    procedure AbrirTelaPesquisaCliente;
    procedure AbrirTelaDescontoItem(pValorItem: Currency);
    procedure AbrirTelaAcrescimoItem(pValorItem: Currency);
    procedure CarregarDadosCliente();
    procedure CarregarDadosClienteDigitado();
    procedure CarregarDadosTabelaPreco();
    procedure VenderOrcamento();
    procedure AbrirTelaAlterarProduto();
    procedure PrepararAjuda();

  public
    { Public declarations }
    procedure AbrirTelaClienteAvulso();
    procedure PreencherDadosFixosNFCe();
    procedure IncluirItemNFCe(pObjProduto: TProduto; pQtde: Currency; pProdutoDigitado: string);
  end;

var
  frmManNFCe: TfrmManNFCe;

implementation

uses
  UClassGlobal, UManNotaFiscalEmitida, UManNotaFiscalEmitidaItem, UDMNotaFiscalEmitida,
  UClassNotaFiscalEmitida, UClassNaturezaOperacao, UClassCidade, UFrmProdutoNaoCadastrado, UClassNCMGrupo, UClassVendedor, UDMVendedor, UManNFCeInformarVendedor, UFrmFinalizaNFCe, UDMNFCe, UFrmNFCePesquisaCliente,
  UFrmNFCePesquisaProduto, UManNFCeDescontoAcrescimo, UManNFCeCancelaItem, UClassCliente, UntPesquisar, UDMCliente, UFrmManImportarPreVenda, UMovNFCe, UClassTabelaPreco, UDMTabelaPreco, UDMBase, UFrmManNFCeClienteAvulso, UMovOrcamento, UManNFCeAjustaPrecoVendaItem, UFrmNFCeLiberaAcao, UDMOrcamento, UClassOrcamento;

{$R *.dfm}

procedure TfrmManNFCe.AbrirTelaAcrescimoItem(pValorItem: Currency);
begin
  try
    ParametroAbertura.pString01 := 'Acréscimo no Item';
    ParametroAbertura.pString02 := CurrToStr(pValorItem);
    ParametroAbertura.pString03 := 'Item';
    frmManNFCeDescontoAcrescimo := TfrmManNFCeDescontoAcrescimo.Create(Self, '', ParametroAbertura);
    if (frmManNFCeDescontoAcrescimo.ShowModal = mrOk) then
    begin
      // Aplicar Desconto
      UClassNotaFiscalEmitida.AcrescimoDescontoNFCeItem('A',
                                                        frmManNFCeDescontoAcrescimo.vIndicador,
                                                        frmManNFCeDescontoAcrescimo.vValor);
      // Atualizar
      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.Refresh;
      // Calcular Total Cupom
      UClassNotaFiscalEmitida.CalcularValorNotaFiscal(Acao);
      AjustarControlesTela('ACRESCIMO')
    end;
  finally
    FreeAndNil(frmManNFCeDescontoAcrescimo);
  end;
end;

procedure TfrmManNFCe.AbrirTelaAlterarProduto;
var
  vAberturaProduto: TParametro;
  vQtdeAntiga, vQtdeNova: Currency;
begin
  inherited;
  try
    vAberturaProduto.pInteger01 := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
    vAberturaProduto.pInteger02 := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_SEQUENCIA.AsInteger;
    vQtdeAntiga := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_QTDE_ESTOQUE.AsCurrency;
    try
      FrmManNotaFiscalEmitidaItem := TFrmManNotaFiscalEmitidaItem.Create(Self, 'A', vAberturaProduto);
      FrmManNotaFiscalEmitidaItem.ShowModal
    finally
      FrmManNotaFiscalEmitidaItem.Release;
      // Atualizar
      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.Refresh;
      // Pego a quantidade nova
      vQtdeNova := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_QTDE_ESTOQUE.AsCurrency;
      // Se alterou quantidade atualizar
      if (vQtdeNova <> vQtdeAntiga) then
      begin
        UClassNotaFiscalEmitida.AtualizasQtdeAlterada(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_PRODUTO.AsInteger,
                                                      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_SEQUENCIA.AsInteger,
                                                      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger,
                                                      vQtdeNova);
      end;
      // Calcular Total
      UClassNotaFiscalEmitida.CalcularValorNotaFiscal(Acao);
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManNFCe.AbrirTelaClienteAvulso;
begin
  Application.CreateForm(TfrmManNFCeClienteAvulso, frmManNFCeClienteAvulso);
  try
    if (frmManNFCeClienteAvulso.ShowModal = mrOk) then
      CarregarDadosCliente;
  finally
    FreeAndNil(frmManNFCeClienteAvulso);
  end;
end;

procedure TfrmManNFCe.AbrirTelaDescontoItem(pValorItem: Currency);
begin
  try
    ParametroAbertura.pString01 := 'Desconto no Item';
    ParametroAbertura.pString02 := CurrToStr(pValorItem);
    ParametroAbertura.pString03 := 'Item';
    frmManNFCeDescontoAcrescimo := TfrmManNFCeDescontoAcrescimo.Create(Self, '', ParametroAbertura);
    if (frmManNFCeDescontoAcrescimo.ShowModal = mrOk) then
    begin
      // Aplicar Desconto
      UClassNotaFiscalEmitida.AcrescimoDescontoNFCeItem('D',
                                                        frmManNFCeDescontoAcrescimo.vIndicador,
                                                        frmManNFCeDescontoAcrescimo.vValor);
      // Atualizar
      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.Refresh;
      // Calcular Total Cupom
      UClassNotaFiscalEmitida.CalcularValorNotaFiscal(Acao);
      AjustarControlesTela('DESCONTO')
    end;
  finally
    FreeAndNil(frmManNFCeDescontoAcrescimo);
  end;
end;

procedure TfrmManNFCe.AbrirTelaFinalizarNFCe;
var
  vTroco: Currency; // Guardar valor do troco para mostrar na tela
  vFechar: Boolean;
begin
  FrmFinalizarNFCe := TFrmFinalizarNFCe.Create(Owner);
  try
    // Passo a ação atual
    FrmFinalizarNFCe.vAcaoForm := Acao;
    // Abre tela para finalizar Cupom
    if (FrmFinalizarNFCe.ShowModal = mrOk) then
    begin
      // Finalizar
      try
        UClassNotaFiscalEmitida.FinalizarCadastro('CON', Acao);
        PodeFechar := True;
        Self.Close;
      except
        on E : Exception do
        begin
          MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL), mtWarning, [mbOK], 0);
        end;
      end;
    end
    else
    begin
      AjustarControlesTela('SHOW');
    end;
  finally
    FrmFinalizarNFCe.Release;
  end;
end;

procedure TfrmManNFCe.AbrirTelaPesquisaCliente;
begin
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassCliente.RetornaQueryPesquisa, 970, 600);
  FrmPesquisar.Caption := Self.Caption + 'Clientes';
  try
    if frmPesquisar.ShowModal = mrOk then
    begin
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger := DMCliente.fdqryPESQUISA_CLIENTECLI_ID.AsInteger;
      CarregarDadosCliente;
    end;
  finally
    FrmPesquisar.Release;
    UClassCliente.FecharQueryPesquisa;
  end;
end;

procedure TfrmManNFCe.AbrirTelaPesquisaProduto;
var
  vSqlPadraoPesquisa: string;
begin
  try
    //Abrir tela pesquisa produto
    vSqlPadraoPesquisa := DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Text;
    UClassNotaFiscalEmitida.AbrirQueryPesquisaProdutoNFCe;
    Application.CreateForm(TFrmNFCePesquisaProduto, FrmNFCePesquisaProduto);
    try
      if (FrmNFCePesquisaProduto.ShowModal = mrOk) then
      begin
        // Vende o item pesquisado
        VenderProduto('ID',
                      DMNFCe.fdqryPESQUISA_PRODUTOPRD_ID.AsString,
                      False)
      end;
    finally
      //Fechar query pesquisa produto
      UClassNotaFiscalEmitida.FecharQueryPesquisaProdutoNFCe;
      DMNFCe.fdqryPESQUISA_PRODUTO.SQL.Text := vSqlPadraoPesquisa;
      FreeAndNil(FrmNFCePesquisaProduto);
      // Forçar atualizar itens e recalcular orçamento independente do que aconteceu
      UClassNotaFiscalEmitida.AbrirQueryListaItens(ParametroAbertura);
      // Calcular Total
      UClassNotaFiscalEmitida.CalcularValorNotaFiscal(Acao);

      //AjustarControlesTela('SHOW');
    end;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil),mtWarning,[mbOk],0);
      Self.Close;
    end;
  end;
end;

procedure TfrmManNFCe.AcBrFilaCodBarrasFilaLeCodigo(Sender: TObject);
begin
  inherited;
  TmrVendeItem.Enabled := True;
end;

procedure TfrmManNFCe.AjustarControlesTela(pSituacao: string);
begin
  if not(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_TABELA_PRECO.AsInteger > 0) then
    tsDadosPrincipais.TabVisible := False;

  tsDadosPrincipais.Visible := True;
  btnAtualizaNCM.Visible := False;
  pnlDados.Enabled := True;
  CarregarImagemProduto;
  CarregarDadosCliente;
  CarregarDadosTabelaPreco;

  if (pSituacao = 'SHOW') then
  begin
    btnCancelar.Visible := False;
    pnlVendaItem.Visible := (Acao = 'I') or (Acao = 'A');
//    btnClienteAvulso.Visible := (Acao = 'I') or (Acao = 'A');

    btnParcelas.Visible  := (Acao = 'V');
    btnParcelas.Enabled  := (Acao = 'V');

    if (Acao = 'I') or (Acao = 'A') then
    begin
      // Limpar campos para incluir novo item
      edtProdutoID.Clear;
      edtQtd.Text := '1,000';
      if (edtProdutoID.Enabled) then
        edtProdutoID.SetFocus;
      if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.RecordCount > 0) then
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
      btnParcelas.Visible     := (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNF_STATUS.AsString <> 'C');
      btnParcelas.Enabled     := (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNF_STATUS.AsString <> 'C') and (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNF_STATUS.AsString <> 'D');
      lblMensagem.Caption := 'Visualizando Venda';
    end
    else
    if (Acao = 'C') then
    begin
      lblMensagem.Caption := 'Cancelando Venda';
    end;
  end;

end;

procedure TfrmManNFCe.AlterarQuantidade;
var
  vNovaQtd: string;
begin
  //if Key = #42 then begin {* pressionado}
  if (Trim(edtProdutoID.Text) = '') then
  begin
    edtProdutoID.Text := '';
    edtProdutoID.SetFocus;
    Exit;
  end;

  vNovaQtd := FormatFloat('0.000',strtoFloat(edtProdutoID.Text));
  edtQtd.Text :=  vNovaQtd;

  if StrToFloat(edtQtd.Text) <= 0 then
    edtQtd.Text := '1,000';

  edtProdutoID.Clear;
  keybd_event(VK_BACK, 0, 0, 0);
end;

procedure TfrmManNFCe.btnAtualizaNCMClick(Sender: TObject);
begin
  inherited;
  if (UClassNotaFiscalEmitida.AtualizarNCM) then
  begin
    btnAtualizaNCM.Visible := False;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.Refresh;
    MessageDlg('NCM atualizados com sucesso', mtInformation, [mbOK], 0);
  end;
end;

procedure TfrmManNFCe.btnConfirmarClick(Sender: TObject);

begin
  inherited;
  try
    if not(FrmMovOrcamento = nil) then
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro('NFC-e sem pagamento.', DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL), mtError, [mbOK], 0);
      Exit;
    end;

    if ((Acao = 'C')and not((MessageDlg('Deseja Cancelar a Venda?', mtConfirmation, mbYesNo, 0) = mrYes))) then
      Exit;


    UClassNotaFiscalEmitida.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManNFCe.btnParcelasClick(Sender: TObject);
begin
  inherited;
  AbrirTelaFinalizarNFCe;
end;

procedure TfrmManNFCe.CarregarDadosCliente;
var
  vCliente: TCliente;
begin
  edtRazaoSocial.Clear;
  vCliente := UClassCliente.RetornarDadosCliente(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger);

  try
    if (vCliente.CliId = 0) then
    begin
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.Clear;
      raise Exception.Create('Cliente informado não Existe');
    end;
    if (vCliente.CliStatus = 'I') then
    begin
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.Clear;
      raise Exception.Create('Cliente INATIVO não pode ser informado no Recebimento.');
    end;
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE_AVULSO.AsString = 'S') then
      edtRazaoSocial.Text := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_AVULSO_RAZAO.AsString
    else
      edtRazaoSocial.Text := vCliente.CliRSocialNome;
  finally
    FreeAndNil(vCliente);
  end;
end;

procedure TfrmManNFCe.CarregarDadosClienteDigitado;
var
  vCliente: TCliente;
begin
  edtRazaoSocial.Clear;
  vCliente := UClassCliente.RetornarDadosCliente(StrToInt(dbedtClienteNFce.Text));

  try
    if (vCliente.CliId = 0) then
    begin
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.Clear;
      raise Exception.Create('Cliente informado não Existe');
    end;
    if (vCliente.CliStatus = 'I') then
    begin
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.Clear;
      raise Exception.Create('Cliente INATIVO não pode ser informado no Recebimento.');
    end;
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE_AVULSO.AsString = 'S') then
      edtRazaoSocial.Text := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_AVULSO_RAZAO.AsString
    else
      edtRazaoSocial.Text := vCliente.CliRSocialNome;
  finally
    FreeAndNil(vCliente);
  end;
end;

procedure TfrmManNFCe.CarregarDadosTabelaPreco;
var
  vTabelaPreco: TTabelaPreco;
begin
  // Carrego os dados da Tabela de Preço
  if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_TABELA_PRECO.AsInteger > 0) then
  begin
    try
      vTabelaPreco := UClassTabelaPreco.RetornaDadosTabelaPreco(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_TABELA_PRECO.AsInteger);
      tsDadosPrincipais.TabVisible := True;
      tsDadosPrincipais.Caption := space(20) +
                                   'Usando a Tabela de Preço: ' +
                                   vTabelaPreco.TbpDescricao +
                                   Space(20);
    finally
      FreeAndNil(vTabelaPreco);
    end;
  end;
end;

procedure TfrmManNFCe.CarregarImagemProduto;
var
  vCaminhoLogo: string;
begin
  vCaminhoLogo := ExtractFilePath(Application.ExeName) + 'Imagens\parmasoft.png';
  if FilesExists(vCaminhoLogo) then
    imgProduto.Picture.LoadFromFile(vCaminhoLogo)
  else
  begin
    vCaminhoLogo := ExtractFilePath(Application.ExeName) + 'Imagens\parmasoft.jpg';
    if FilesExists(vCaminhoLogo) then
    begin
      imgProduto.Picture.LoadFromFile(vCaminhoLogo);
    end;
  end;
end;

procedure TfrmManNFCe.dbedtClienteNFceKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if Key = VK_RETURN then
  begin
    try
      CarregarDadosClienteDigitado;
      edtProdutoID.SetFocus;
    except
      on E : Exception do
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
      end;
    end;
  end;
end;

procedure TfrmManNFCe.dbedtNF_CLIENTEExit(Sender: TObject);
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

procedure TfrmManNFCe.edtProdutoIDKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  // Se pressionar a tecla(*) altera quantidade
  // Tecla END Finaliza Cupom

  //Tecla [CTRL+C] - Venda de orcamento
  if ((Shift = [ssCtrl]) and (Key = Ord('C'))) then
  begin
    VenderOrcamento;
    exit;
  end
  else  //Tecla [CTRL+T] - Tabela de preço
  if ((Shift = [ssCtrl]) and (Key = Ord('T'))) and ((Acao = 'I') or (Acao = 'A'))then
  begin
    if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.RecordCount = 0) then
    begin
      try
        FrmPesquisar := TFrmPesquisar.Create(Self, UClassTabelaPreco.RetornarQueryPesquisa, 890, 600);
        try
          FrmPesquisar.Caption := FrmPesquisar.Caption + 'Tabela de Preço';
          if (FrmPesquisar.ShowModal = mrOk) then
          begin
            DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_TABELA_PRECO.AsInteger := DMTabelaPreco.fdqryPESQUISA_TABELA_PRECOTBP_ID.AsInteger;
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
    end;
    exit;
  end
  else
  if (Key = VK_END) and (btnConfirmar.Enabled) and ((Acao = 'I') or (Acao = 'A')) then
  begin
    if (edtProdutoID.Enabled) then
    begin
      if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsCurrency > 0) then
      begin
        if (DMNFCe.fdqryTB_NFCeECF_IMPRIMIR_VENDEDOR.AsString = 'S') and (not(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VENDEDOR.AsInteger > 0)) then
        begin
          UClassVendedor.AbrirQueryPesquisa();
          Application.CreateForm(TFrmManNFCeInformarVendedor, FrmManNFCeInformarVendedor);
          try
            if (FrmManNFCeInformarVendedor.ShowModal = mrOk) then
              DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VENDEDOR.AsInteger := DMVendedor.fdqryPESQUISA_VENDEDORVDR_ID.AsInteger
            else
              Exit;
          finally
            FreeAndNil(FrmManNFCeInformarVendedor);
            UClassVendedor.FecharQueryPesquisa;
          end;
        end;
      end;
      AbrirTelaFinalizarNFCe;
    end;
    exit;
  end
  else
  if (Key = VK_MULTIPLY)  then
  begin
    AlterarQuantidade;
    exit;
  end
  else
  if (Key = VK_RETURN) then // Se pressionar Enter vende Produto ou cancela item cupom
  begin
    gridItens.ActiveView.DataController.BeginUpdate;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.DisableControls;
    try
      if (StrToCurr(edtQtd.Text) > 0) and (edtProdutoID.Text <> EmptyStr) then
        VenderProduto('EAN', Trim(edtProdutoID.Text), False);
      //AjustarControlesTela('SHOW');
    finally
      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.EnableControls;
      gridItens.ActiveView.DataController.EndUpdate;
    end;
    Key := 0;
    Exit;
  end
  else
  //Tecla de ajuda
  if (Key = VK_F1) then
  begin
    PrepararAjuda;
    Exit;
  end
  else
  // Tecla F3 - Preparar pra Cancelar
  if (Key = VK_F3) then
  begin
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_TOTAL_NOTA.AsCurrency > 0) then
    begin
      if ((edtProdutoID.Enabled) And (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_TOTAL_PRODUTOS.AsCurrency > 0)) then
      begin
        if (VerificarPermissaoNFCe('Cancelar Item')) then
        begin
          try
            ParametroAbertura.pInteger01 := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
            frmManNFCeCancelaItem := TfrmManNFCeCancelaItem.Create(Self, 'A', ParametroAbertura);
            frmManNFCeCancelaItem.ShowModal;
          finally
            frmManNFCeCancelaItem.Release;
          end;
        end;
      end;

      UClassNotaFiscalEmitida.AtualizarQueryListaItens(ParametroAbertura);
    end;
    exit;
  end
  else
  // Tecla F4 - Pesquisar produto
  if (Key = VK_F4) then
  begin
    if (edtProdutoID.Enabled) then
    begin
      AbrirTelaPesquisaProduto;
      edtProdutoID.Enabled := True;
      if (pnlVendaItem.Visible) and (edtProdutoID.Enabled) then
        edtProdutoID.SetFocus;
    end;
    exit;
  end
  else
  if (Key = VK_F8) and ((Acao = 'I') or (Acao = 'A')) then
  begin
    AbrirTelaPesquisaCliente;
    exit;
  end
  else
  // Tecla F11 - Acrescimo no item
  if (Key = VK_F11) and ((Acao = 'I') or (Acao = 'A')) then
  begin
    //btnAcrescimo.Click;
    if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_SEQUENCIA.AsInteger > 0) then
    begin
      AbrirTelaAcrescimoItem(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_SUB_TOTAL.AsCurrency);
    end;
    exit;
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
  end;
end;

procedure TfrmManNFCe.edtProdutoIDKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TfrmManNFCe.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.Close;

  // Gravar Grid
  if not(DirectoryExists(ExtractFilePath(Application.ExeName) + '\Grids')) then
    CreateDir(ExtractFilePath(Application.ExeName) + '\Grids');

  gridItensDBTableView1.StoreToIniFile(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini');
end;

procedure TfrmManNFCe.FormCreate(Sender: TObject);
begin
  inherited;
  Self.WindowState := wsMaximized;
end;

procedure TfrmManNFCe.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if ((Shift = [ssCtrl]) and (Key = VK_F3)) then
  begin
    AbrirTelaAlterarProduto;
    Key := VK_SHIFT;
    Exit;
  end
  else
  if (Key = VK_F5) then
  begin
    AbrirTelaClienteAvulso;
    Exit;
  end
  else
  if (Key = VK_ESCAPE) then
  begin
    if ((Acao = 'A') or (Acao = 'I')) then
    begin
      edtProdutoID.Clear;
      edtQtd.Text := '1,000';
      if (edtProdutoID.Enabled) then
        edtProdutoID.SetFocus;
      if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.RecordCount > 0) then
        lblMensagem.Caption := 'Venda em Andamento'
      else
      begin
        lblMensagem.Caption := 'Aguardando Produtos';
        lblProduto.Caption := 'Aguardando Produtos';
      end;
    end;
    Exit;
  end
  else
  if (Key = VK_F7) and ((Acao = 'I') or (Acao = 'A'))then // Tecla F7 - Desconto no item
  begin
    //btnDesconto.Click;
    if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_DESCONTO.AsCurrency > 0) then
    begin
      MessageDlg('Orçamento possui desconto final.', mtInformation, [mbOk], 0);
      Exit;
    end;
    if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_SEQUENCIA.AsInteger > 0) then
    begin
      if ((DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_STATUS.AsString = 'N') or
          (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_STATUS.AsString = 'P') or
          (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_STATUS.AsString = 'Q'))
      then
      begin
        MessageDlg('Não é possível aplicar desconto nesse Produto.', mtInformation, [mbOk], 0);
        Exit;
      end;
      if (UClassNotaFiscalEmitida.VerificarPermissaoNFCe('Desconto Item')) then
        AbrirTelaDescontoItem(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_SUB_TOTAL.AsCurrency);
    end;
    keybd_event(VK_ESCAPE, 0, 0, 0);
    exit;
  end
  else
  //Tecla [CTRL+P] - Alteração de Preço de Venda do Item.
  if ((Shift = [ssCtrl]) and (Key = Ord('P'))) and ((Acao = 'I') or (Acao = 'A')) then
  begin
    if (UClassNotaFiscalEmitida.VerificarPermissaoNFCe('Alt. Preco Item')) then
    begin
      try
        Application.CreateForm(TfrmManNFCeAjustaPrecoVendaItem, frmManNFCeAjustaPrecoVendaItem);
        if (frmManNFCeAjustaPrecoVendaItem.ShowModal = mrOk) then
        begin
          // Aplicar o novo preço de venda.
          UClassNotaFiscalEmitida.AlteraValorProdutoNFCeItem(frmManNFCeAjustaPrecoVendaItem.vValor);
          // Atualizar
          DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.Refresh;
          // Calcular Total Cupom
          UClassNotaFiscalEmitida.CalcularValorNotaFiscal(acao);
          AjustarControlesTela('SHOW');
         end;
      finally
        FreeAndNil(FrmNFCeLiberaAcao);
      end;
    end;
  end;
end;

procedure TfrmManNFCe.FormShow(Sender: TObject);
var
  vPodeAtualizarData: Boolean;
begin
  inherited;
  // Carregar Configuração do grid
  if FileExists(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini') then
    gridItensDBTableView1.RestoreFromIniFile(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini');

  vPodeFechar := False;
  vPodeAtualizarData := False;

  //Configuro a balança
  //UClassECF.ConfigurarBalanca;

  //Buscar ID ECF
  //vECF := TConfiguracaoECF.GetInstance.ECF_ID;

  //Carrega Configuração do NFC-e
  UClassNotaFiscalEmitida.CarregarConfiguracaoNFCe;

  try
    //ParametroAbertura.pString01 := 'NOTA';
    UClassNotaFiscalEmitida.IniciarCadastro(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;

    if not(FrmMovNFCe = nil) then
      FrmMovNFCe.vIdNFCe := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;

    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger = 0) then
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger := DMNFCe.fdqryTB_NFCeECF_CODIGO_CONSUMIDOR.AsInteger;

    PreencherDadosFixosNFCe;

    //Carregar Logomarca
    AjustarControlesTela('SHOW');

    if ((Acao = 'I') or (Acao = 'A')) then
      UClassNotaFiscalEmitida.OnCalcFieldsNFCe;

    statNFce.Panels[0].Text := 'Ambiente: ' + IfThen(IntToStr(TGlobal.GetInstance.EmpnWsAmbienteNFCe)  = '1', 'PRODUÇÃO', 'HOMOLOCAÇÃO');
    statNFce.Panels[1].Text := 'Id Venda: ' + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsString;
    statNFce.Panels[2].Text := 'Número: ' + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NUMERO.AsString;
    statNFce.Panels[3].Text := 'Série: ' + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_SERIE.AsString;
    statNFce.Panels[4].Text := 'Modelo: ' + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString;

    if ((Acao = 'I') or (Acao = 'A')) then
      statNFce.Panels[5].Text := '[F1] - Painel de ajuda';

    tmr1.Enabled := False;

    if ((Acao = 'I') or (Acao = 'A')) then
    begin
      if ((DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString <> 'T') and
         (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString <> 'E') and
         (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString <> 'C'))
      then
      begin
        if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString = '65') then
        begin
          if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_FORMA_EMISSAO.AsString <> '9') then
          begin
            if ((DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_DATA_SAIDA.AsDateTime <> getDate) or
               (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_DT_EMISSAO.AsDateTime <> getDate) or
               (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_HORA_SAIDA.AsDateTime <> GetTime))
            then
              vPodeAtualizarData := True;

            if MonthOf(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_DATA_SAIDA.AsDateTime) <> MonthOf(getDate) then
            begin
              if (MessageDlg('Data Emissão diferente do mês atual. Deseja alterar a data mesmo assim?', mtConfirmation, mbYesNo, 0) = mrNo) then
                vPodeAtualizarData := False;
            end;

            if (vPodeAtualizarData = True) then
            begin
              DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_DATA_SAIDA.AsDateTime := getDate;
              DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_DT_EMISSAO.AsDateTime := getDate;
              DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_HORA_SAIDA.AsDateTime := GetTime;
            end;
          end;
        end;
      end;
    end;

  except
    on E : Exception do
    begin
      tmr1.Enabled := False;
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TfrmManNFCe.gridItensDBTableView1CellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
begin
  inherited;
  AbrirTelaAlterarProduto;
end;

procedure TfrmManNFCe.gridItensDBTableView1NFI_NCMCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if (AViewInfo.GridRecord.Values[gridItensDBTableView1NCM_STATUS.Index] <> 'A') then
  begin
    ACanvas.Canvas.Font.Color := $000000B9;
    if ((Acao = 'I') or (Acao = 'A')) then
    begin
      if (btnAtualizaNCM.Visible = False) then
        btnAtualizaNCM.Visible := True;
    end;
  end;
end;

procedure TfrmManNFCe.IncluirItemNFCe(pObjProduto: TProduto; pQtde: Currency;
  pProdutoDigitado: string);
var
  pAbertura: TParametro;
  pObjNCMTributacao: TNCMTributo;
  vProduto: TProduto;
  vTipoProd: string;
  vSeqItem: Integer;
begin
  //   Abrir Query Nota Fiscal Item
  pAbertura.pInteger01 := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
  pAbertura.pInteger02 := 0;
  try
    // Testando NCM
    vProduto := UClassProduto.RetornarDadosProduto(pObjProduto.PrdID);

    if (vProduto.PrdProdTributo.PrdtIcmsCsosn = EmptyStr) and (tglobal.GetInstance.EmpCrt = 1) then
      raise Exception.Create('Produto: ' +
                             IntToStr(vProduto.PrdID) +
                             ' - ' +
                             vProduto.PrdDescricao +
                             sLineBreak +
                             'não possui CSOSN cadastrada.');

    // Inserir Nota Fiscal Item
    UClassNotaFiscalEmitida.IniciarCadastroItem('I', pAbertura);
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO.AsInteger         := pObjProduto.PrdID;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_DESCRICAO.AsString        := pObjProduto.PrdDescricao;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_QUANTIDADE.AsFloat        := pQtde;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_UNITARIO.AsFloat    := pObjProduto.PrdPrecoVenda;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FATOR_CONVERSAO.AsString  := pObjProduto.PrdFatorConv;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_CONVERSAO.AsString   := pObjProduto.PrdFatorVolume;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO_DIGITADO.AsString := pProdutoDigitado;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_STATUS.AsString           := pObjProduto.PrdStatus;

    // Apenas desconto rateado
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESCONTO.AsFloat   := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESPESAS.AsFloat   := 0;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_UNIDADE.AsString         := pObjProduto.PrdUNVenda;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_TIPO_PRODUTO.AsString    := pObjProduto.PrdTipoProduto;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_NCM.AsString             := pObjProduto.PrdNCM;

    try
      // Tributação Produto
      UClassNotaFiscalEmitida.CarregarTributacao('I', vProduto);
    finally
      FreeAndNil(vProduto);
    end;

    vSeqItem := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_SEQUENCIA.AsInteger;

    UClassNotaFiscalEmitida.CalcularValorNotaFiscalItem('I');
    UClassNotaFiscalEmitida.FinalizarCadastroItem('CON', 'I');

    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.Refresh;

    UClassNotaFiscalEmitida.MovimentarEstoqueItemNF('I',
                                                    pAbertura.pInteger01,
                                                    vSeqItem,
                                                    pObjProduto.PrdID,
                                                    0,
                                                    pObjProduto.PrdQtdeEstoque,
                                                    pObjProduto.PrdPrecoCusto);
  except
    on E : Exception do
    begin
      raise Exception.Create('Erro ao carregar Tributação produto: ' + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO.AsString + sLineBreak + e.Message);
    end;
  end;
end;

function TfrmManNFCe.LerPesoBalanca: Boolean;
var
  vRetornoBal, vTimeOut: Integer;
  cRetorno : String;
  Peso: Double;
begin
  //Se houver conexão aberta, Fecha a conexão
  if DMNotaFiscalEmitida.ECFBuscaPeso.Ativo then
    DMNotaFiscalEmitida.ECFBuscaPeso.Desativar;
  {Conecta com a balança}
  try
    Result := False;
    DMNotaFiscalEmitida.ECFBuscaPeso.Ativar;
    vTimeOut := 2000;
    Peso := DMNotaFiscalEmitida.ECFBuscaPeso.LePeso(vTimeOut);
    cRetorno := FormatFloat('##0.000', Peso);
    vRetornoBal := Trunc(DMNotaFiscalEmitida.ECFBuscaPeso.UltimoPesoLido);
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
      if (pnlVendaItem.Visible) and (edtProdutoID.Enabled) then
        edtProdutoID.SetFocus;
    end;

    DMNotaFiscalEmitida.ECFBuscaPeso.Desativar;
  except
    on E : Exception do
    begin
      MessageBox(Handle, PWideChar('Erro ao ler peso' + #13 + E.Message), 'Atenção', MB_ICONEXCLAMATION + MB_OK);
      Exit;
    end;
  end;
end;

procedure TfrmManNFCe.MostrarDadosProduto(pObjProduto: Tproduto);
begin
  lblProduto.Font.Color := clBlack;
  lblProduto.Caption          := pObjProduto.PrdDescricao;

  if FilesExists(pObjProduto.PrdFoto) then
    imgProduto.Picture.LoadFromFile(pObjProduto.PrdFoto)
  else
    CarregarImagemProduto;
end;

procedure TfrmManNFCe.MostrarMensagem(pMensagem: string);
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

procedure TfrmManNFCe.PreencherDadosFixosNFCe;
var
  vNatOp: TNaturezaOperacao;
  vCidade: TCidade;
begin
  if ((Acao = 'I') or (Acao = 'A')) then
  begin
    vNatOp := UClassNaturezaOperacao.RetornarDadosNatOp(TGlobal.GetInstance.EmpnCodNatOperNFCe);
    try
      if (vNatOp.NopId <= 0) then
        raise Exception.Create('Não foi encontrado Natureza de Operaação Padrão - VERIFIQUE!');

      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger := vNatOp.NopId;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ENTRADA_SAIDA.AsString      := vNatOp.NopTipo;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ALIQ_CRED_ICMS.AsCurrency   := vNatOp.NopAliqCreditoIcms;
    finally
      FreeAndNil(vNatOp);
    end;
  end;
end;

procedure TfrmManNFCe.PrepararAjuda;
begin
  pnlMenuAjuda.Visible := not pnlMenuAjuda.Visible;
  pnlMenuAjuda.Top    := 180;
  pnlMenuAjuda.Height := 364;
  pnlMenuAjuda.Width  := 300;
  pnlMenuAjuda.Left   := pnlFundo.Left + 10;
end;

procedure TfrmManNFCe.VenderOrcamento;
var
  vStatusOrc: string;
  vNumeroOrcamento, vNumeroComanda: Integer;
begin
  try
    try
      //Abre tela para digitar o número do orcamento
      frmManImportarPreVenda := TfrmManImportarPreVenda.Create(Self, '', ParametroAbertura);
      if (frmManImportarPreVenda.ShowModal = mrOk) then
      begin

        //Abre tela para digitar o número do orcamento
        if (DMNFCe.fdqryPESQUISA_ORCAMENTOORC_STATUS.AsString <> 'I') then
        begin
          if (DMNFCe.fdqryPESQUISA_ORCAMENTO.RecordCount > 0) then
          begin
            //Pego número do orçamento
            vNumeroOrcamento := frmManImportarPreVenda.vIDOrcamento;
            vNumeroComanda := frmManImportarPreVenda.vIDComanda;
            vStatusOrc := DMNFCe.fdqryPESQUISA_ORCAMENTOORC_STATUS.AsString;

            UClassNotaFiscalEmitida.GerarItensNFCe(vNumeroOrcamento);

            //Incluir comanda
            UClassNotaFiscalEmitida.IncluirNFCePreVenda(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger,
                                                        vNumeroOrcamento,
                                                        vNumeroComanda,
                                                        vStatusOrc);
          end;
        end
        else
        begin
          if (DMNFCe.fdqryTB_NFCeECF_Restaurante.AsString = 'S') then
            UClassNotaFiscalEmitida.MostrarMensagem('Mesa/Comanda já foi importada.')
          else
            UClassNotaFiscalEmitida.MostrarMensagem('Venda já foi importada.');
        end;
      end;
    finally
      UClassNotaFiscalEmitida.FecharQueryPesquisaOrcamento();
      FreeAndNil(frmManImportarPreVenda);
      // Forçar atualizar itens e recalcular orçamento independente do que aconteceu
      UClassNotaFiscalEmitida.AbrirQueryListaItens(ParametroAbertura);
      // Calcular Total
      UClassNotaFiscalEmitida.CalcularValorNotaFiscal(Acao);
    end;
  except
    UClassNotaFiscalEmitida.MostrarMensagem('Erro ao importar a venda.');
  end;
end;

procedure TfrmManNFCe.VenderProduto(pAcao, pCodigo: string;
  pApenasCodBarras: Boolean);
var
  vObjProduto: TProduto;
  vobjProdCodBarras: TProdutoCodBarras;
  vObjProdConvUN: TProdutoUnidade;
  vObjTabelaPreco: TTabelaPreco;
  vQtde, vQtdeEstoque, vValorPromQtde, vValorBalanca, vFracionado, vTabelaValor: Currency;
  vProdutoId, vProdFracao: Integer;
  vProdutoDigitado, vStatus: string;
begin
  try
    vProdutoDigitado := Trim(pCodigo);
    vProdFracao      := 0;
    vProdutoId       := 0;
    vValorBalanca    := 0;
    vFracionado      := 0;
    vTabelaValor     := 0;

    // Verifica se esta em promoção
    vStatus := 'A';

    // Armazena qtde
    if (StrToCurr(edtQtd.Text) > 0) then
      vQtde := StrToCurr(edtQtd.Text)
    else
      vQtde := 1;

    // Verifica se EAN é de Etiqueta de balança
    if (Length(vProdutoDigitado) >= 13) and (Copy(vProdutoDigitado, 01, 01) = DMNFCe.fdqryTB_NFCeECF_BAL_CODIGO.AsString) then
    begin
      pAcao := 'BALANCA';
      pCodigo := Copy(vProdutoDigitado,
                      DMNFCe.fdqryTB_NFCeECF_BAL_INICIO.AsInteger,
                      DMNFCe.fdqryTB_NFCeECF_BAL_TAMANHO.AsInteger);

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

    //Retorna os dados do produto
    vObjProduto := UClassProduto.RetornarDadosProdutoFrenteFiscal(vProdutoId);
    try
      //Vejo qual preço é o padrão
      if (DMNFCe.fdqryTB_NFCeECF_PRECO_PADRAO.AsString = 'C') then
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
//      if (vObjProduto.PrdStatus = 'I') then
//      begin
//        MostrarMensagem('Produto Inativo!');
//        Exit;
//      end
//      else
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
        if DMNFCe.fdqryTB_NFCeECF_BAL_BUSCA_PESO.AsString = 'A' then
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
          vQtde := StrToFloat(edtQtd.Text);;
          vObjProduto.PrdQtdeEstoque := vQtde;
          lblMensagem.Caption := EmptyStr;
          lblMensagem.Refresh;
        end;
      end;

      if ((DMNFCe.fdqryTB_NFCeECF_VENDER_ESTOQUE_NEGATIVO.AsString = 'N') and (vObjProduto.PrdControlaEstoque <> 'N')) then
      begin
        vObjProduto.PrdEstoque := UClassProduto.RetornarEstoqueProdutoNF(vObjProduto.PrdID);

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

      //Verifico se posso vender fracionado
      vProdFracao := UClassNotaFiscalEmitida.VerificaSeProdutoFracionado(DMNFCe.fdqryTB_NFCeECF_ID.AsInteger,
                                                                         vObjProduto.PrdUNVenda);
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

      if ((DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_TABELA_PRECO.AsInteger > 0) and
         not(vObjProduto.PrdStatus = 'P'))
      then
      begin
        vObjTabelaPreco := UClassTabelaPreco.RetornaDadosTabelaPreco(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_TABELA_PRECO.AsInteger);
        try
          vTabelaValor := TGlobal.GetInstance.Arredondar(((TGlobal.GetInstance.Arredondar(vObjProduto.PrdPrecoVenda, 4) *
                                                           vObjTabelaPreco.TbpValor) / 100), 2);

          if (vObjTabelaPreco.TbpTipo = 'A') then
            vObjProduto.PrdPrecoVenda := vObjProduto.PrdPrecoVenda + vTabelaValor
          else
            vObjProduto.PrdPrecoVenda := vObjProduto.PrdPrecoVenda - vTabelaValor;

        finally
          FreeAndNil(vObjTabelaPreco);
        end;
      end;

      // Exibe descrição do Produto no cabeçalho da tela
      MostrarDadosProduto(vObjProduto);

      if (edtProdutoID.Text = EmptyStr) then
        edtProdutoID.Text := pCodigo;

      if (vObjProduto.PrdAplicaDesconto = 'N') then
        vObjProduto.PrdStatus := 'N';

      if (DMNFCe.fdqryTB_NFCeECF_NFCE_SERIE.AsInteger > 0) then
      begin
        if (vObjProduto.PrdNCMStatus = 'I') then
        begin
          MostrarMensagem('NCM do produto Inativo.');
          Exit;
        end;
      end;

      // Vender o Produto
      IncluirItemNFCe(vObjProduto,
                      vQtde,
                      vProdutoDigitado);

      // Imprimir Item do Cupom na Tela
      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.Refresh;
      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEM.First;

      // Calcular Total
      UClassNotaFiscalEmitida.CalcularValorNotaFiscal(Acao);

      // Limpar tela
      AjustarControlesTela('SHOW');

      if (DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active) then
        DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.CommitRetaining;
    finally
      FreeAndNil(vObjProduto);
    end;
  except
    on E : Exception do
    begin
      edtProdutoID.Clear;
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL), mtWarning, [mbOK], 0);
    end;
  end;
end;

end.
