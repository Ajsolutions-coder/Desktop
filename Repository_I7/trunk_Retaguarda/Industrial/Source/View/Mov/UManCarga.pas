unit UManCarga;

interface

uses
  Winapi.Windows, System.SysUtils, System.Classes, vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  cxContainer,
  Data.DB,
  cxDBEdit, cxGridLevel,
  cxGridDBTableView, cxGrid, cxTextEdit,
  JvDBControls, Vcl.StdCtrls, JvCombobox, JvDBCombobox, Vcl.Mask,
  Vcl.Buttons,
  Vcl.ComCtrls, Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxEdit, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, cxDBData, cxImageComboBox, dxGDIPlusClasses,
  cxMemo, cxCurrencyEdit, cxGridCustomTableView, cxGridTableView,
  cxGridCustomView, cxMaskEdit, cxSpinEdit, cxTimeEdit, JvExStdCtrls, JvExMask,
  JvToolEdit, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.OleCtrls,
  SHDocVw, cxGridCustomPopupMenu, cxGridPopupMenu, dxMapControlTypes,
  dxMapControlOpenStreetMapImageryDataProvider, dxCustomMapItemLayer,
  dxMapItemLayer, dxMapLayer, dxMapImageTileLayer, dxMapControl,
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
  dxSkinXmas2008Blue, dxSkinscxPCPainter, Vcl.Menus, cxButtons,
  System.ImageList, Vcl.ImgList, UManJuntarPedidosVenda, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxDateRanges, dxScrollbarAnnotations,
  dxBarBuiltInMenu;

type
  TfrmManCarga = class(TFrmManPadrao)
    tsObservacao: TTabSheet;
    pnlObservacao: TPanel;
    pnl1: TPanel;
    grpObservacao: TGroupBox;
    cxdbmCARG_OBSERVACAO: TcxDBMemo;
    tsAuditoria: TTabSheet;
    pnlAuditoria: TPanel;
    pnlLegenda: TPanel;
    grpLegenda: TGroupBox;
    img7: TImage;
    img1: TImage;
    img2: TImage;
    img3: TImage;
    lbl13: TLabel;
    lbl14: TLabel;
    lbl16: TLabel;
    lbl18: TLabel;
    cxGrid1: TcxGrid;
    cxgrdbtblvw1: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView1AUD_ACAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AUD_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1AUD_TABELA_DESC: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1AUD_DESC_REGISTRO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AUD_USUARIO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    cxgrdbtblvwCadastroDBTableView2: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView2AUDI_CAMPO_DESC: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2AUDI_VALOR_ANTIGO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2AUDI_VALOR_NOVO: TcxGridDBColumn;
    cxGridLevel3: TcxGridLevel;
    cxgrdlvlCadastroLevel2: TcxGridLevel;
    tsMapaCarga: TTabSheet;
    pnlMapa: TPanel;
    wbMAPA: TWebBrowser;
    Panel2: TPanel;
    BitBtn2: TBitBtn;
    lbResults: TListBox;
    cxstylCor4: TcxStyle;
    cxGridPopupMenu1: TcxGridPopupMenu;
    grpCabecalho: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    lbl10: TLabel;
    lbl5: TLabel;
    lbl6: TLabel;
    lbl3: TLabel;
    btnIncluirTransportador: TSpeedButton;
    btnAlterarTrasnsportador: TSpeedButton;
    lbl17: TLabel;
    Label20: TLabel;
    Label1: TLabel;
    lbl7: TLabel;
    lbl8: TLabel;
    lbl11: TLabel;
    Label5: TLabel;
    btnIncluirVeiculo: TSpeedButton;
    btnAlterarVeiculo: TSpeedButton;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    dbedtCARG_DT_EMISSAO: TJvDBDateEdit;
    dbcbbPDC_STATUS: TJvDBComboBox;
    dbedtPDC_ID: TcxDBTextEdit;
    dbedtCARG_DT_FATURAMENTO: TJvDBDateEdit;
    dbedtCARG_DT_SAIDA: TJvDBDateEdit;
    dbedtCARG_TRANSPORTADOR: TJvDBComboEdit;
    edtFor_Nome_RazaoSocial: TcxTextEdit;
    dbtmdtCARG_HORA_SAIDA: TcxDBTimeEdit;
    dbedtCARG_AJUDANTE: TcxDBTextEdit;
    dbcbbCARG_TIPO_FRETE: TJvDBComboBox;
    dbedtCARG_PLACA: TcxDBTextEdit;
    dbedtCARG_UF: TcxDBTextEdit;
    dbedtCARG_VEICULO: TJvDBComboEdit;
    edtDescricaoVeiculo: TcxTextEdit;
    dbedtCARG_DESCRICAO: TcxDBTextEdit;
    dbedtCARG_RNTRC: TcxDBTextEdit;
    dbcbbCARG_TIPO: TJvDBComboBox;
    pgcCarga: TPageControl;
    tsPedidos: TTabSheet;
    pnlPedidosCarga: TPanel;
    pnlTotais: TPanel;
    lbl15: TLabel;
    lbl12: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    dbedtFC_VALOR_VENDA: TcxDBCurrencyEdit;
    btnIncluirItem: TBitBtn;
    btnExcluirItem: TBitBtn;
    btnVisualizarItem: TBitBtn;
    dbedtFC_VOLUMES: TcxDBCurrencyEdit;
    dbedtFC_PESO_BRUTO: TcxDBCurrencyEdit;
    dbedtFC_PESO_LIQUIDO: TcxDBCurrencyEdit;
    btnAlterarPedido: TBitBtn;
    dbedtFC_METRAGEM: TcxDBCurrencyEdit;
    btnMontar: TBitBtn;
    cxgrdItens: TcxGrid;
    cxgrdbtblvwItens: TcxGridDBTableView;
    cxgrdbtblvwItensCARGI_ORDEM_ENTREGA: TcxGridDBColumn;
    cxgrdbclmnItensPEV_STATUS: TcxGridDBColumn;
    cxgrdbclmnItensCARGI_PEDIDO: TcxGridDBColumn;
    cxgrdbclmnItensPEV_DT_EMISSAO: TcxGridDBColumn;
    cxgrdbtblvwItensPEV_DT_ENTREGA: TcxGridDBColumn;
    cxgrdbclmnItensPEV_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdbclmnItensPEV_CLIENTE: TcxGridDBColumn;
    cxgrdbclmnItensCLI_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdbclmnItensCID_NOME: TcxGridDBColumn;
    cxgrdbclmnItensEST_SIGLA: TcxGridDBColumn;
    cxgrdbtblvwItensREG_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnItensPEV_VENDEDOR: TcxGridDBColumn;
    cxgrdbclmnItensVDR_FANTASIA_APELIDO: TcxGridDBColumn;
    cxgrdbclmnItensPEV_VOLUME: TcxGridDBColumn;
    cxgrdbclmnItensPEV_PESO_BRUTO: TcxGridDBColumn;
    cxgrdbclmnItensPEV_PESO_LIQUIDO: TcxGridDBColumn;
    cxgrdbtblvwItensPEV_METRAGEM_CUBICA: TcxGridDBColumn;
    cxgrdbtblvwItensPRODUTO_NEGATIVO: TcxGridDBColumn;
    cxgrdbtblvwItensCARGI_SEQUENCIA: TcxGridDBColumn;
    cxgrdbtblvwItensPEV_ID: TcxGridDBColumn;
    cxgrdlvl1: TcxGridLevel;
    tsProdutos: TTabSheet;
    pnlProdutosCarga: TPanel;
    Panel1: TPanel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    cxDBCurrencyEdit1: TcxDBCurrencyEdit;
    btnIncluirProduto: TBitBtn;
    btnExcluirProduto: TBitBtn;
    btnVisualizarProduto: TBitBtn;
    dbedtCARG_VOLUMES: TcxDBCurrencyEdit;
    dbedtCARG_PESO_BRUTO: TcxDBCurrencyEdit;
    dbedtCARG_PESO_LIQUIDO: TcxDBCurrencyEdit;
    btnAlterarProduto: TBitBtn;
    dbedtCARG_METRAGEM: TcxDBCurrencyEdit;
    cxgrdProdutos: TcxGrid;
    cxgrdProdutosDBTableView1: TcxGridDBTableView;
    cxgrdProdutosLevel1: TcxGridLevel;
    cxgrdProdutosDBTableView1CARGP_SEQUENCIA: TcxGridDBColumn;
    cxgrdProdutosDBTableView1CARGP_PRODUTO: TcxGridDBColumn;
    cxgrdProdutosDBTableView1CARGP_QUANTIDADE: TcxGridDBColumn;
    cxgrdProdutosDBTableView1CARGP_METRAGEM: TcxGridDBColumn;
    cxgrdProdutosDBTableView1CARGP_PESO_BRUTO: TcxGridDBColumn;
    cxgrdProdutosDBTableView1CARGP_PESO_LIQUIDO: TcxGridDBColumn;
    cxgrdProdutosDBTableView1CARGP_VOLUMES: TcxGridDBColumn;
    cxgrdProdutosDBTableView1PRD_DESCRICAO: TcxGridDBColumn;
    cxgrdProdutosDBTableView1CARGP_UNIDADE: TcxGridDBColumn;
    cxgrdProdutosDBTableView1CARGP_VALOR_UNITARIO: TcxGridDBColumn;
    cxgrdProdutosDBTableView1CARGP_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdProdutosDBTableView1QTDE_PEDIDO: TcxGridDBColumn;
    cxgrdProdutosDBTableView1FC_QTDE_RESTANTE: TcxGridDBColumn;
    TabSheet1: TTabSheet;
    dxMapControl1: TdxMapControl;
    dxMapControl1ImageTileLayer1: TdxMapImageTileLayer;
    dxMapControl1ItemLayer1: TdxMapItemLayer;
    cxgrdbtblvwItensPEV_TOTAL_GERAL: TcxGridDBColumn;
    btnJuntar: TBitBtn;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnVisualizarItemClick(Sender: TObject);

    procedure dbedtCARG_TRANSPORTADORButtonClick(Sender: TObject);
    procedure dbedtCARG_TRANSPORTADORExit(Sender: TObject);
    procedure dbedtCARG_TRANSPORTADORKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnIncluirItemClick(Sender: TObject);
    procedure btnExcluirItemClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure pgcManutencaoChange(Sender: TObject);
    procedure btnIncluirTransportadorClick(Sender: TObject);
    procedure btnAlterarTrasnsportadorClick(Sender: TObject);
    procedure btnAlterarPedidoClick(Sender: TObject);
    procedure dbedtCARG_VEICULOExit(Sender: TObject);
    procedure dbedtCARG_VEICULOButtonClick(Sender: TObject);
    procedure dbedtCARG_VEICULOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnIncluirVeiculoClick(Sender: TObject);
    procedure btnAlterarVeiculoClick(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cxgrdbtblvwItensCARGI_ORDEM_ENTREGAPropertiesChange(
      Sender: TObject);
    procedure cxgrdbtblvwItensCARGI_ORDEM_ENTREGAPropertiesEditValueChanged(
      Sender: TObject);
    procedure cxgrdbtblvwItensCustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure btnMontarClick(Sender: TObject);
    procedure btnIncluirProdutoClick(Sender: TObject);
    procedure btnAlterarProdutoClick(Sender: TObject);
    procedure btnExcluirProdutoClick(Sender: TObject);
    procedure btnVisualizarProdutoClick(Sender: TObject);
    procedure cxgrdProdutosDBTableView1FC_QTDE_RESTANTECustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure pgcCargaChange(Sender: TObject);
    procedure btnJuntarClick(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string; pSituacao: string): Boolean;
    procedure AjustarControlesTela(pSituacao: String);
    procedure CarregarDadosTransportador();
    procedure CarregarDadosVeiculo();
    procedure AbrirFormularioManutencaoItem;
    procedure AbrirFormularioManutencaoProduto;
  public
    { Public declarations }
  end;

var
  frmManCarga: TfrmManCarga;
  vAcaoItem, vAcaoProduto: string;
  vLinha: Integer;

implementation

{$R *.dfm}

uses UDMCarga, UClassCarga, UClassGlobal, UClassUsuario, UntPesquisar,
  UClassTransportador, UDMTransportador, UManCargaItem, UClassAuditoria,
  UManTransportador, UDMBase, UManPedidoVenda, UClassVeiculo, UDMVeiculo,
  UManVeiculo, UManCargaMontagem, UManCargaProduto, UDMPedidoVenda;

procedure TfrmManCarga.AbrirFormularioManutencaoItem;
var
  vAberturaItem: TParametro;
  registro: TBookmark;
begin
  if (DMCarga.fdqryLISTA_CARGA_ITEM.RecordCount = 0) and (vAcaoItem <> 'I') then
    Exit;
  try
    vAberturaItem.pInteger01 := DMCarga.fdqryTB_CARGACARG_ID.AsInteger;
    vAberturaItem.pInteger02 := DMCarga.fdqryLISTA_CARGA_ITEMCARGI_SEQUENCIA.AsInteger;
    FrmManCargaItem := TFrmManCargaItem.Create(Self, vAcaoItem, vAberturaItem);
    FrmManCargaItem.ShowModal;
  finally
    FrmManCargaItem.Release;
  end;

  //Atualizar itens do pedido
  DMCarga.fdqryLISTA_CARGA_ITEM.Refresh;
  if (vAcaoItem = 'I') then
    DMCarga.fdqryLISTA_CARGA_ITEM.Last;

  if (vAcaoItem <> 'V') then
    UClassCarga.CalcularValorCarga(Acao);
  cxgrdItens.SetFocus;
end;

procedure TfrmManCarga.AbrirFormularioManutencaoProduto;
var
  vAberturaItem: TParametro;
  registro: TBookmark;
begin
  if (DMCarga.fdqryLISTA_CARGA_PRODUTO.RecordCount = 0) and (vAcaoProduto <> 'I') then
    Exit;
  try
    vAberturaItem.pInteger01 := DMCarga.fdqryTB_CARGACARG_ID.AsInteger;
    vAberturaItem.pInteger02 := DMCarga.fdqryLISTA_CARGA_PRODUTOCARGP_SEQUENCIA.AsInteger;
    FrmManCargaProduto := TFrmManCargaProduto.Create(Self, vAcaoProduto, vAberturaItem);
    FrmManCargaProduto.ShowModal;
  finally
    FrmManCargaProduto.Release;
  end;
  DMCarga.fdqryLISTA_CARGA_PRODUTO.Refresh;
  if (vAcaoItem = 'I') then
    DMCarga.fdqryLISTA_CARGA_PRODUTO.Last;

  UClassCarga.CalcularValorCarga(Acao);
  cxgrdProdutos.SetFocus;
end;

procedure TfrmManCarga.AjustarControlesTela(pSituacao: String);
begin
  pnlDados.Enabled := True;
  pnlDadosPrincipais.Enabled := True;
  if (pSituacao = 'SHOW') then
  begin
    grpCabecalho.Enabled   := (Acao <> 'V');
    grpObservacao.Enabled  := (Acao <> 'V');
    btnIncluirItem.Enabled := (Acao = 'I') or (Acao = 'A');
    btnExcluirItem.Enabled := (Acao = 'I') or (Acao = 'A');
    btnCancelar.Visible := (Acao <> 'V') and (Acao <> 'A');
    pgcManutencao.ActivePage := tsDadosPrincipais;
    CarregarDadosTransportador;
    CarregarDadosVeiculo();
    AjustarControlesTela('TIPO');
    if (Acao = 'I') or (Acao = 'A') then
      dbedtCARG_DT_SAIDA.SetFocus; //cxgrdItens.SetFocus
  end
  else
  if (pSituacao = 'ITEM') then
  begin
    grpCabecalho.Enabled   := False;
    cxgrdItens.SetFocus
  end
  else
  if (pSituacao = 'TIPO') then
  begin
    tsProdutos.TabVisible := DMCarga.fdqryTB_CARGACARG_TIPO.AsString = 'PRODUTOS';
    tsProdutos.Visible := tsProdutos.TabVisible;
    if (DMCarga.fdqryTB_CARGACARG_TIPO.AsString = 'PRODUTOS') then
      pgcCarga.ActivePage := tsProdutos
    else
      pgcCarga.ActivePage := tsPedidos;
  end;

end;

procedure TfrmManCarga.BitBtn2Click(Sender: TObject);
var
  i: Integer;
begin
  inherited;
  try
//    UClassCarga.ExibirRota(GMDirection);
//
//    lbResults.Clear;
//    for i := 0 to GMDirection.Count - 1 do
//      lbResults.Items.Add(GMDirection.DirectionsResult[i].FromTo);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManCarga.btnAlterarPedidoClick(Sender: TObject);
var
  ParametroPedido: TParametro;
begin
  inherited;
  try
    ParametroPedido.pInteger01 := DMCarga.fdqryLISTA_CARGA_ITEMCARGI_PEDIDO.AsInteger;
    FrmManPedidoVenda := TFrmManPedidoVenda.Create(Self, 'A', ParametroPedido);
    FrmManPedidoVenda.ShowModal;
  finally
    FrmManPedidoVenda.Release;
  end;
  //Atualizar itens do pedido
  DMCarga.fdqryLISTA_CARGA_ITEM.Refresh;
  UClassCarga.CalcularValorCarga(Acao);
  cxgrdItens.SetFocus;
end;

procedure TfrmManCarga.btnAlterarProdutoClick(Sender: TObject);
begin
  inherited;
  vAcaoProduto := 'A';
  AbrirFormularioManutencaoProduto;
end;

procedure TfrmManCarga.btnAlterarTrasnsportadorClick(Sender: TObject);
var
  vAberturaCliente: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMCarga.fdqryTB_CARGACARG_TRANSPORTADOR.AsInteger > 0))then
    Exit;
  vAberturaCliente.pInteger01 := DMCarga.fdqryTB_CARGACARG_TRANSPORTADOR.AsInteger;
  try
    frmManTransportador := TfrmManTransportador.Create(Self, 'A', vAberturaCliente);
    frmManTransportador.ShowModal;
  finally
    frmManTransportador.Release;
    dbedtCARG_TRANSPORTADOR.SetFocus;
  end;
end;

procedure TfrmManCarga.btnAlterarVeiculoClick(Sender: TObject);
var
  vAberturaVeiculo: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMCarga.fdqryTB_CARGACARG_VEICULO.AsInteger > 0))then
    Exit;
  vAberturaVeiculo.pInteger01 := DMCarga.fdqryTB_CARGACARG_VEICULO.AsInteger;
  try
    frmManVeiculo := TfrmManVeiculo.Create(Self, 'A', vAberturaVeiculo);
    frmManVeiculo.ShowModal;
  finally
    frmManVeiculo.Release;
    dbedtCARG_VEICULO.SetFocus;
  end;
end;

procedure TfrmManCarga.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') and (MessageDlg('Deseja cancelar Inclusão da Carga?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassCarga.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCarga.fdqryTB_CARGA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManCarga.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem, 'GRAVAR')))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir a Carga?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    if ((Acao = 'I')and (MessageDlg('Tem certeza que deseja gravar a Carga?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassCarga.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCarga.fdqryTB_CARGA), mtWarning, [mbOK], 0);
    end;
  end;
end;


procedure TfrmManCarga.btnExcluirItemClick(Sender: TObject);
begin
  inherited;
  vAcaoItem := 'E';
  if (DMCarga.fdqryLISTA_CARGA_ITEMPEV_STATUS.AsString = 'F') then
  begin
    MessageDlg('Não é possível excluir da carga pedido com status FATURADO!', mtInformation, [mbOk], 0);
    Exit;
  end;
  AbrirFormularioManutencaoItem;
end;

procedure TfrmManCarga.btnExcluirProdutoClick(Sender: TObject);
begin
  inherited;
  vAcaoProduto := 'E';
  AbrirFormularioManutencaoProduto;
end;

procedure TfrmManCarga.btnIncluirItemClick(Sender: TObject);
begin
  inherited;
  vAcaoItem := 'I';
  AbrirFormularioManutencaoItem;
end;

procedure TfrmManCarga.btnIncluirProdutoClick(Sender: TObject);
begin
  inherited;
  vAcaoProduto := 'I';
  AbrirFormularioManutencaoProduto;
end;

procedure TfrmManCarga.btnIncluirTransportadorClick(Sender: TObject);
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
    dbedtCARG_TRANSPORTADOR.SetFocus;
  end;
end;

procedure TfrmManCarga.btnIncluirVeiculoClick(Sender: TObject);
var
  vAberturaVeiculo: TParametro;
begin
  inherited;
  vAberturaVeiculo.pInteger01 := 0;
  try
    FrmManVeiculo := TFrmManVeiculo.Create(Self, 'I', vAberturaVeiculo);
    FrmManVeiculo.ShowModal;
  finally
    FrmManVeiculo.Release;
    dbedtCARG_VEICULO.SetFocus;
  end;
end;

procedure TfrmManCarga.btnJuntarClick(Sender: TObject);
var
  AberturaJuntar: TParametro;
begin
  inherited;
  AberturaJuntar.pInteger01 := DMCarga.fdqryTB_CARGACARG_ID.AsInteger;
  FrmJuntarPedidosVenda := TFrmJuntarPedidosVenda.Create(Self, 'CARGA', AberturaJuntar);
  try
    FrmJuntarPedidosVenda.ShowModal;
  finally
    FreeAndNil(FrmJuntarPedidosVenda);
    DMCarga.fdqryLISTA_CARGA_ITEM.Refresh;
    UClassCarga.CalcularValorCarga(Acao);
  end;
end;

procedure TfrmManCarga.btnMontarClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TFrmManCargaMotagem, FrmManCargaMotagem);
  try
    if (FrmManCargaMotagem.ShowModal = mrOk) then
    begin
      DMCarga.fdqryLISTA_CARGA_ITEM.Refresh;
      if (vAcaoItem = 'I') then
        DMCarga.fdqryLISTA_CARGA_ITEM.Last;
      UClassCarga.CalcularValorCarga(Acao);
    end;
  finally
    FreeAndNil(FrmManCargaMotagem);
  end;
  cxgrdItens.SetFocus;
end;

procedure TfrmManCarga.btnVisualizarItemClick(Sender: TObject);
var
  ParametroPedido: TParametro;
begin
  inherited;
  try
    ParametroPedido.pInteger01 := DMCarga.fdqryLISTA_CARGA_ITEMCARGI_PEDIDO.AsInteger;
    FrmManPedidoVenda := TFrmManPedidoVenda.Create(Self, 'V', ParametroPedido);
    FrmManPedidoVenda.ShowModal;
  finally
    FrmManPedidoVenda.Release;
  end;
end;

procedure TfrmManCarga.btnVisualizarProdutoClick(Sender: TObject);
begin
  inherited;
  vAcaoProduto := 'V';
  AbrirFormularioManutencaoProduto;
end;

procedure TfrmManCarga.CarregarDadosTransportador;
var
  vTransportador : TTransportador;
begin
  if not(DMCarga.fdqryTB_CARGACARG_TRANSPORTADOR.AsInteger > 0) then
    Exit;
  vTransportador := UClassTransportador.RetornarDadosTransportador(DMCarga.fdqryTB_CARGACARG_TRANSPORTADOR.AsInteger);
  edtFor_Nome_RazaoSocial.Text := vTransportador.TranspRSocialNome;
  if (Acao = 'I') or (Acao = 'A') then
  begin
    if (vTransportador.TranspId = 0) then
    begin
      DMCarga.fdqryTB_CARGACARG_TRANSPORTADOR.Clear;
      dbedtCARG_TRANSPORTADOR.Clear;
      dbedtCARG_TRANSPORTADOR.SetFocus;
      raise Exception.Create('Transportador informada não existe.');
    end;
    if (vTransportador.TranspStatus = 'I') then
    begin
      DMCarga.fdqryTB_CARGACARG_TRANSPORTADOR.Clear;
      dbedtCARG_TRANSPORTADOR.Clear;
      dbedtCARG_TRANSPORTADOR.SetFocus;
      raise Exception.Create('Transportador INATIVO não pode ser informado.');
    end;
  end;
end;

procedure TfrmManCarga.CarregarDadosVeiculo;
var
  vVeiculo : TVeiculo;
begin
  if not(DMCarga.fdqryTB_CARGACARG_VEICULO.AsInteger > 0) then
    Exit;
  vVeiculo := UClassVeiculo.RetornarDadosVeiculo(DMCarga.fdqryTB_CARGACARG_VEICULO.AsInteger);
  edtDescricaoVeiculo.Text := vVeiculo.VeiDescricao;
  if (Acao = 'I') or (Acao = 'A') then
  begin
    if (vVeiculo.VeiId = 0) then
    begin
      DMCarga.fdqryTB_CARGACARG_VEICULO.Clear;
      dbedtCARG_VEICULO.Clear;
      dbedtCARG_VEICULO.SetFocus;
      raise Exception.Create('Veículo informado não existe.');
    end;
    if (vVeiculo.VeiStatus = 'I') then
    begin
      DMCarga.fdqryTB_CARGACARG_VEICULO.Clear;
      dbedtCARG_VEICULO.Clear;
      dbedtCARG_VEICULO.SetFocus;
      raise Exception.Create('Veículo INATIVO não pode ser informado.');
    end;
    if (DMCarga.fdqryTB_CARGACARG_PLACA.AsString = EmptyStr) then
    begin
      DMCarga.fdqryTB_CARGACARG_PLACA.AsString := vVeiculo.VeiPlaca;
      DMCarga.fdqryTB_CARGACARG_UF.AsString    := vVeiculo.VeiPlacaUf;
    end;
    if (DMCarga.fdqryTB_CARGACARG_RNTRC.AsString = EmptyStr) then
      DMCarga.fdqryTB_CARGACARG_RNTRC.AsString := vVeiculo.VeiRNTRC;

  end;
end;

procedure TfrmManCarga.cxgrdbtblvwItensCARGI_ORDEM_ENTREGAPropertiesChange(
  Sender: TObject);
begin
  inherited;
  vOrdemVelha := DMCarga.fdqryLISTA_CARGA_ITEMCARGI_ORDEM_ENTREGA.AsInteger;
end;

procedure TfrmManCarga.cxgrdbtblvwItensCARGI_ORDEM_ENTREGAPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  DMCarga.fdqryLISTA_CARGA_ITEM.Post;
  vPedidoAlterado := DMCarga.fdqryLISTA_CARGA_ITEMCARGI_PEDIDO.AsInteger;
  vOrdemNova := DMCarga.fdqryLISTA_CARGA_ITEMCARGI_ORDEM_ENTREGA.AsInteger;
  UClassCarga.ReordenarCarga(DMCarga.fdqryTB_CARGACARG_ID.AsInteger, vPedidoAlterado, vOrdemVelha, vOrdemNova);
  DMCarga.fdqryLISTA_CARGA_ITEM.Refresh;
end;

procedure TfrmManCarga.cxgrdbtblvwItensCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if (AViewInfo.GridRecord.Values[16] > 0) then
    ACanvas.Canvas.Font.Color := $000000B9;
end;

procedure TfrmManCarga.cxgrdProdutosDBTableView1FC_QTDE_RESTANTECustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if ((AViewInfo.GridRecord.Values[cxgrdProdutosDBTableView1FC_QTDE_RESTANTE.Index]) > 0) then
  begin
    ACanvas.Canvas.Font.Color := clBlack;
    ACanvas.Canvas.Font.Style := [fsBold];
    ACanvas.Canvas.Brush.Color := $009F9FFF;
  end
end;

procedure TfrmManCarga.dbedtCARG_TRANSPORTADORButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassTransportador.RetornaQueryPesquisa, 895, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Transportador';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMCarga.fdqryTB_CARGACARG_TRANSPORTADOR.AsString := DMTransportador.fdqryPESQUISA_TRANSPORTADORTRANSP_ID.AsString;
        CarregarDadosTransportador;
      end;
      dbedtCARG_TRANSPORTADOR.SetFocus;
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

procedure TfrmManCarga.dbedtCARG_TRANSPORTADORExit(Sender: TObject);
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

procedure TfrmManCarga.dbedtCARG_TRANSPORTADORKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtCARG_TRANSPORTADOR.text = EmptyStr) then
    dbedtCARG_TRANSPORTADORButtonClick(self);
end;

procedure TfrmManCarga.dbedtCARG_VEICULOButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassVeiculo.RetornarQueryPesquisa, 895, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Veículo';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMCarga.fdqryTB_CARGACARG_VEICULO.AsString := DMVeiculo.fdqryPESQUISA_VEICULOVEI_ID.AsString;
        CarregarDadosVeiculo;
      end;
      dbedtCARG_VEICULO.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassVeiculo.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManCarga.dbedtCARG_VEICULOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosVeiculo;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManCarga.dbedtCARG_VEICULOKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtCARG_VEICULO.text = EmptyStr) then
    dbedtCARG_VEICULOButtonClick(self);
end;

procedure TfrmManCarga.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
//  GMMap.Active := False;
//  wbMAPA.Stop;
end;

procedure TfrmManCarga.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (pgcCarga.ActivePage = tsPedidos) then
  begin
    if (Key = VK_F4) and (btnVisualizarItem.Enabled) then
      btnVisualizarItem.Click
    else
    if (Key = VK_F2) and (btnIncluirItem.Enabled) then
      btnIncluirItem.Click
    else
    if (Key = VK_F3) and (btnAlterarPedido.Enabled) then
      btnAlterarPedido.Click
    else
    if (Key = VK_F5) and (btnMontar.Enabled) then
      btnMontar.Click
    else
    if (Key = VK_F6) and (btnJuntar.Enabled) then
      btnJuntar.Click
    else
    if (Key = VK_F10) and (btnExcluirItem.Enabled) then
      btnExcluirItem.Click;
  end
  else
  if (pgcCarga.ActivePage = tsProdutos) then
  begin
    if (Key = VK_F4) and (btnVisualizarProduto.Enabled) then
      btnVisualizarProduto.Click;

    if (Key = VK_F2) and (btnIncluirProduto.Enabled) then
      btnIncluirProduto.Click;

    if (Key = VK_F3) and (btnAlterarProduto.Enabled) then
      btnAlterarProduto.Click;

    if (Key = VK_F10) and (btnExcluirProduto.Enabled) then
      btnExcluirProduto.Click;
  end
end;

procedure TfrmManCarga.FormShow(Sender: TObject);
begin
  btnFechar.Left := 0;
  inherited;
  try
    UClassCarga.IniciarCadastro(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := DMCarga.fdqryTB_CARGACARG_ID.AsInteger;
    AjustarControlesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCarga.fdqryTB_CARGA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManCarga.pgcCargaChange(Sender: TObject);
begin
  inherited;
  if (pgcCarga.ActivePage = tsPedidos) then
    DMCarga.fdqryLISTA_CARGA_ITEM.Refresh
  else
  if (pgcCarga.ActivePage = tsProdutos) then
    DMCarga.fdqryLISTA_CARGA_PRODUTO.Refresh
end;

procedure TfrmManCarga.pgcManutencaoChange(Sender: TObject);
begin
  inherited;
  if (pgcManutencao.ActivePage = tsAuditoria) then
  begin
    // Abrir Query Auditoria
    UClassAuditoria.AbrirQueryAuditoriaRegistro('TB_CARGA', DMCarga.fdqryLISTA_CARGACARG_ID.AsString, DMCarga.fdtrnsCarga);
  end
  else
  if (pgcManutencao.ActivePage = tsMapaCarga) then
  begin
//    GMMap.Active := True;
  end
end;

function TfrmManCarga.ValidarCampos(var mensagem: string;
  pSituacao: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CÓDIGO', dbedtPDC_ID.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPDC_ID.SetFocus;
    Result := False;
    Exit;
  end;
//  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'TRANSPORTADOR', dbedtCARG_TRANSPORTADOR.Text)) then
//  begin
//    pgcManutencao.ActivePage := tsDadosPrincipais;
//    dbedtCARG_TRANSPORTADOR.SetFocus;
//    Result := False;
//    Exit;
//  end;
//  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'TIPO FRETE', dbcbbCARG_TIPO_FRETE.Text)) then
//  begin
//    pgcManutencao.ActivePage := tsDadosPrincipais;
//    dbcbbCARG_TIPO_FRETE.SetFocus;
//    Result := False;
//    Exit;
//  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DATA EMISSÃO', dbedtCARG_DT_EMISSAO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtCARG_DT_EMISSAO.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
