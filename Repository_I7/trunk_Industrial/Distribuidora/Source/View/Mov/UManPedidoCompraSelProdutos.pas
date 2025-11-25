unit UManPedidoCompraSelProdutos;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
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
  dxSkinXmas2008Blue, cxStyles, dxSkinscxPCPainter, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData, cxCheckBox,
  cxImageComboBox, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridCustomView, cxGrid, cxTextEdit, Vcl.StdCtrls,
  Vcl.Mask, JvExMask, JvToolEdit, JvExStdCtrls, JvCombobox, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls,
  JvBaseEdits, cxGroupBox, cxRadioGroup, UDMPedidoCompra, UClassProdMarca,
  UClassProdGrupo, UClassGlobal, UntPesquisar, UDMProdGrupo, UDMProdMarca,
  UClassPedidoCompra;

type
  TFrmManPedidoCompraSelProdutos = class(TFrmManPadrao)
    pnlCabecalho: TPanel;
    btnFiltrar: TBitBtn;
    grpStatus: TGroupBox;
    grpGrupo: TGroupBox;
    edtCodGrupo: TJvComboEdit;
    edtDescricaoGrupo: TcxTextEdit;
    grpMarca: TGroupBox;
    edtCodMarca: TJvComboEdit;
    edtDescricaoMarca: TcxTextEdit;
    cxgrdProdutos: TcxGrid;
    cxgrdProdutosDBTableView1: TcxGridDBTableView;
    cxgrdProdutosDBTableView1PRD_SELECIONADO: TcxGridDBColumn;
    cxgrdProdutosDBTableView1PRD_STATUS: TcxGridDBColumn;
    cxgrdProdutosDBTableView1PRD_TIPO_PRODUTO: TcxGridDBColumn;
    cxgrdProdutosDBTableView1PRD_ID: TcxGridDBColumn;
    cxgrdProdutosDBTableView1PRD_DESCRICAO: TcxGridDBColumn;
    cxgrdProdutosDBTableView1PRD_PRECO_CUSTO: TcxGridDBColumn;
    cxgrdProdutosDBTableView1PRD_ESTOQUE: TcxGridDBColumn;
    cxgrdlvlProdutos: TcxGridLevel;
    grpVenda: TGroupBox;
    edtDatainicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    grpDias: TGroupBox;
    edtDias: TJvCalcEdit;
    grpTipoEstoque: TGroupBox;
    rdgrpTipoEstoque: TcxRadioGroup;
    cxgrdProdutosDBTableView1QTDE_VENDIDA: TcxGridDBColumn;
    grpOpcoesProdutos: TGroupBox;
    rdgrpOpcoesProduto: TcxRadioGroup;
    cbbTipoProduto: TJvComboBox;
    cxgrdProdutosDBTableView1FC_MEDIA_DIARIA: TcxGridDBColumn;
    cxgrdProdutosDBTableView1FC_QTDE_COMPRAR: TcxGridDBColumn;
    cxgrdProdutosDBTableView1FC_QTDE_DIAS: TcxGridDBColumn;
    cxgrdProdutosDBTableView1DIAS_DIFERENCA: TcxGridDBColumn;
    cxgrdProdutosDBTableView1PRD_UN_COMPRA: TcxGridDBColumn;
    cxgrdProdutosDBTableView1PRD_CAIXA_MASTER: TcxGridDBColumn;
    btnImprimir: TBitBtn;
    gridItensDBTableView1FC_QTDE_PEDIR: TcxGridDBColumn;
    grpPosicao: TGroupBox;
    cbbPosicaoEstoque: TJvComboBox;
    grpMarcar: TGroupBox;
    btnDesmarcar: TBitBtn;
    btnMarcar: TBitBtn;
    procedure edtCodGrupoExit(Sender: TObject);
    procedure edtCodGrupoButtonClick(Sender: TObject);
    procedure edtCodMarcaButtonClick(Sender: TObject);
    procedure edtCodMarcaExit(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnFiltrarClick(Sender: TObject);
    procedure btnMarcarClick(Sender: TObject);
    procedure btnDesmarcarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros();
    procedure CarregarDadosGrupo;
    procedure CarregarDadosMarca;
    var
      vSqlPadrao: string;
      vTipoProd, vQualEstoque, vOpcao, vPosicao: string;
      vGrupo, vMarca, vDias: Integer;
      vDtInicial, vDtFinal: TDate;
  public
    { Public declarations }
  end;

var
  FrmManPedidoCompraSelProdutos: TFrmManPedidoCompraSelProdutos;

implementation

{$R *.dfm}

{ TFrmManPadrao2 }

procedure TFrmManPedidoCompraSelProdutos.btnCancelarClick(Sender: TObject);
begin
  inherited;
  modalResult := mrCancel;
end;

procedure TFrmManPedidoCompraSelProdutos.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    modalResult := mrOk;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoCompraSelProdutos.btnDesmarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassPedidoCompra.MarcarProdutos('N');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoCompraSelProdutos.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  try
    PreencherFiltros;
    UClassPedidoCompra.FiltrarQuerySelecionarProdutos(vTipoProd,
                                                      vQualEstoque,
                                                      vOpcao,
                                                      vPosicao,
                                                      vDias,
                                                      vGrupo,
                                                      vMarca,
                                                      vDtInicial,
                                                      vDtFinal);
    UClassPedidoCompra.MarcarProdutos('N');
    DMPedidoCompra.fdqrySEL_PRODUTO.Refresh;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoCompra.fdqrySEL_PRODUTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoCompraSelProdutos.btnMarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassPedidoCompra.MarcarProdutos('S');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoCompraSelProdutos.CarregarDadosGrupo;
var
  vProdGrupo: TProdGrupo;
begin
  if (edtCodGrupo.Text = EmptyStr) then
  begin
    edtDescricaoGrupo.Clear;
    Exit;
  end;
  vProdGrupo := UClassProdGrupo.RetornaDadosGrupo(StrToInt(edtCodGrupo.Text));
  try
    if (vProdGrupo.PGruId = 0) then
    begin
      edtDescricaoGrupo.Clear;
      edtCodGrupo.Clear;
      edtCodGrupo.SetFocus;
      raise Exception.Create('Grupo informado não existe.');
    end;
    edtDescricaoGrupo.Text := vProdGrupo.PGruDescricao;
  finally
    FreeAndNil(vProdGrupo);
  end;
end;

procedure TFrmManPedidoCompraSelProdutos.CarregarDadosMarca;
var
  vProdMarca: TProdMarca;
begin
  if (edtCodMarca.Text = EmptyStr) then
  begin
    edtDescricaoMarca.Clear;
    Exit;
  end;
  vProdMarca := UClassProdMarca.RetornaDadosMarca(StrToInt(edtCodMarca.Text));
  try
    if (vProdMarca.PMarId = 0) then
    begin
      edtDescricaoMarca.Clear;
      edtCodMarca.Clear;
      edtCodMarca.SetFocus;
      raise Exception.Create('Marca informada não existe.');
    end;
    edtDescricaoMarca.Text := vProdMarca.PMarNome;
  finally
    FreeAndNil(vProdMarca);
  end;

end;

procedure TFrmManPedidoCompraSelProdutos.edtCodGrupoButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    UClassProdGrupo.AbrirQueryLista;
    FrmPesquisar := TFrmPesquisar.Create(Self, DMProdGrupo.fdqryLISTA_GRUPO, 740, 600);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Grupo de Produtos';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtCodGrupo.Text := DMProdGrupo.fdqryLISTA_GRUPOPGRU_ID.AsString;
      CarregarDadosGrupo;
      edtCodGrupo.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassProdGrupo.FecharQueryLista;
  end;
end;

procedure TFrmManPedidoCompraSelProdutos.edtCodGrupoExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosGrupo;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoCompraSelProdutos.edtCodMarcaButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    UClassProdMarca.AbrirQueryLista;
    FrmPesquisar := TFrmPesquisar.Create(Self, DMProdMarca.fdqryLISTA_MARCA, 740, 600);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Marca de Produtos';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtCodMarca.Text := DMProdMarca.fdqryLISTA_MARCAPMAR_ID.AsString;
      CarregarDadosMarca;
      edtCodMarca.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassProdMarca.FecharQueryLista;
  end;
end;

procedure TFrmManPedidoCompraSelProdutos.edtCodMarcaExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosMarca;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoCompraSelProdutos.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  cxgrdProdutosDBTableView1.DataController.Filter.AutoDataSetFilter := False;
end;

procedure TFrmManPedidoCompraSelProdutos.FormShow(Sender: TObject);
begin
  inherited;
  btnConfirmar.Visible := (Acao = 'COMPRA');
  btnCancelar.Visible  := (Acao = 'COMPRA');
  btnFechar.Visible    := (Acao <> 'COMPRA');

  // Abrir Query Selecionar Recebimentos
  cxgrdProdutosDBTableView1.DataController.Filter.AutoDataSetFilter := True;

  // Desmarca os produtos
  UClassPedidoCompra.MarcarProdutos('N');
  cbbTipoProduto.SetFocus;
end;

procedure TFrmManPedidoCompraSelProdutos.PreencherFiltros;
begin
  vTipoProd    := EmptyStr;
  vQualEstoque := EmptyStr;
  vPosicao     := EmptyStr;
  vGrupo       := 0;
  vMarca       := 0;
  vDtInicial   := 0;
  vDtFinal     := 0;

  case cbbTipoProduto.ItemIndex of
    0 : vTipoProd := EmptyStr;
    1 : vTipoProd := 'N';
    2 : vTipoProd := 'B';
    3 : vTipoProd := 'G';
    4 : vTipoProd := 'V';
    5 : vTipoProd := 'S';
    6 : vTipoProd := 'M';
    7 : vTipoProd := 'U';
    8 : vTipoProd := 'P';
  end;

  case cbbPosicaoEstoque.ItemIndex of
    0 : vPosicao := EmptyStr;
    1 : vPosicao := 'P';
    2 : vPosicao := 'Z';
    3 : vPosicao := 'N';
    4 : vPosicao := 'A';
  end;

  if (edtCodGrupo.Text <> EmptyStr) then
    vGrupo   := StrToInt(edtCodGrupo.Text);

  if (edtCodMarca.Text <> EmptyStr) then
    vMarca   := StrToInt(edtCodMarca.Text);

  vDtInicial := edtDatainicial.Date;
  vDtFinal   := edtDataFinal.Date;
  vDias      := StrToIntDef(edtDias.Text, 0);

  case rdgrpTipoEstoque.ItemIndex of
    0 : vQualEstoque := 'D';
    1 : vQualEstoque := 'L';
  end;

  case rdgrpOpcoesProduto.ItemIndex of
    0 : vOpcao := 'T';
    1 : vOpcao := 'N';
  end;
end;

end.
