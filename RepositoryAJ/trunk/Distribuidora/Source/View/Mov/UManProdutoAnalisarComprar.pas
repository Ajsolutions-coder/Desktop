unit UManProdutoAnalisarComprar;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, dxSkinsCore, dxSkinBlack, dxSkinBlue,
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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.StdCtrls, cxButtons,
  Vcl.ComCtrls, Vcl.ExtCtrls, cxControls, dxSkinscxPCPainter, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData,
  cxCheckBox, cxImageComboBox, cxContainer, cxGroupBox, cxRadioGroup,
  JvBaseEdits, JvToolEdit, Vcl.Mask, JvExMask, JvExStdCtrls, JvCombobox,
  cxTextEdit, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridCustomView, cxGrid, dxDateRanges, cxImage,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, dxLayoutLookAndFeels, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, dxLayoutContainer, cxGridViewLayoutContainer,
  cxGridLayoutView, cxGridDBLayoutView, cxGridCustomLayoutView, dxLayoutControl,
  ShellApi , cxGridExportLink, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxScrollbarAnnotations, cxCalc, Vcl.Buttons;

type
  TFrmManProdutoAnalisarComprar = class(TFrmManPadrao)
    cxgrdProdutos: TcxGrid;
    cxgrdProdutosDBTableView1: TcxGridDBTableView;
    cxgrdProdutosDBTableView1PRD_SELECIONADO: TcxGridDBColumn;
    cxgrdProdutosDBTableView1PRD_STATUS: TcxGridDBColumn;
    cxgrdProdutosDBTableView1PRD_TIPO_PRODUTO: TcxGridDBColumn;
    cxgrdProdutosDBTableView1PRD_ID: TcxGridDBColumn;
    cxgrdProdutosDBTableView1PRD_DESCRICAO: TcxGridDBColumn;
    cxgrdProdutosDBTableView1PRD_PRECO_CUSTO: TcxGridDBColumn;
    cxgrdProdutosDBTableView1QTDE_VENDIDA: TcxGridDBColumn;
    cxgrdProdutosDBTableView1PRD_ESTOQUE: TcxGridDBColumn;
    cxgrdProdutosDBTableView1DIAS_DIFERENCA: TcxGridDBColumn;
    cxgrdProdutosDBTableView1FC_MEDIA_DIARIA: TcxGridDBColumn;
    cxgrdProdutosDBTableView1FC_QTDE_DIAS: TcxGridDBColumn;
    cxgrdProdutosDBTableView1FC_QTDE_COMPRAR: TcxGridDBColumn;
    cxgrdlvlProdutos: TcxGridLevel;
    pnlPesquisa: TPanel;
    lbl1: TLabel;
    edtPesquisa: TcxTextEdit;
    btnFiltrar: TcxButton;
    grpSelecionar: TGroupBox;
    chkSelecionar: TcxCheckBox;
    Label2: TLabel;
    Label7: TLabel;
    cbbTipo: TJvComboBox;
    edtDescGrupo: TcxTextEdit;
    edtGrupo: TJvComboEdit;
    GroupBox1: TGroupBox;
    edtDtInicial: TJvDateEdit;
    edtDtFinal: TJvDateEdit;
    GroupBox2: TGroupBox;
    edtDias: TJvCalcEdit;
    grpQualEstoque: TGroupBox;
    cxrdgrpTipoEstoque: TcxRadioGroup;
    grpOpcoes: TGroupBox;
    cxrdgrpOpcoes: TcxRadioGroup;
    cxgrdProdutosDBTableView1PRD_UN_VENDA: TcxGridDBColumn;
    cxgrdProdutosDBTableView1PRD_CODIGO: TcxGridDBColumn;
    cxgrdProdutosDBTableView1PRD_PRECO_CUSTO_LIQ: TcxGridDBColumn;
    cxgrdProdutosDBTableView1QTDE_DIGITADA: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure edtGrupoExit(Sender: TObject);
    procedure edtMarcaExit(Sender: TObject);
    procedure edtMarcaButtonClick(Sender: TObject);
    procedure edtGrupoButtonClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure chkSelecionarPropertiesEditValueChanged(Sender: TObject);
    procedure ExportarExcel1Click(Sender: TObject);
    procedure ExportarTexto1Click(Sender: TObject);
    procedure ExportarHTML1Click(Sender: TObject);
  private
    { Private declarations }
    procedure CarregarDadosGrupo;
    procedure CarregarDadosMarca;
    procedure AlterarSelecao(pSel: string);
  public
    { Public declarations }
    Fornecedor: Integer;
  end;

var
  FrmManProdutoAnalisarComprar: TFrmManProdutoAnalisarComprar;

implementation

{$R *.dfm}

uses UDMProduto, UClassProduto, UClassProdGrupo, UClassProdMarca, UClassGlobal,
  UntPesquisar, UDMProdGrupo, UDMProdMarca;

procedure TFrmManProdutoAnalisarComprar.CarregarDadosGrupo;
var
  vGrupo: TProdGrupo;
begin
  edtDescGrupo.Clear;
  if (edtGrupo.Text = EmptyStr) then
    Exit;
  vGrupo := UClassProdGrupo.RetornaDadosGrupo(StrToIntDef(edtGrupo.Text, 0));
  try
    if (vGrupo.PGruId = 0) then
    begin
      edtGrupo.Clear;
      edtGrupo.SetFocus;
      raise Exception.Create('Grupo informada não Existe');
    end;
    edtDescGrupo.Text := vGrupo.PGruDescricao;
  finally
    FreeAndNil(vGrupo);
  end;
end;

procedure TFrmManProdutoAnalisarComprar.CarregarDadosMarca;
var
  vMarca: TProdMarca;
begin
//  edtDescMarca.Clear;
//  if (edtMarca.Text = EmptyStr) then
//    Exit;
//  vMarca := UClassProdMarca.RetornaDadosMarca(StrToIntDef(edtMarca.Text, 0));
//  try
//    if (vMarca.PMarId = 0) then
//    begin
//      edtMarca.Clear;
//      edtMarca.SetFocus;
//      raise Exception.Create('Marca informada não Existe');
//    end;
//    edtDescMarca.Text := vMarca.PMarNome;
//  finally
//    FreeAndNil(vMarca);
//  end;
end;

procedure TFrmManProdutoAnalisarComprar.chkSelecionarPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  try
    if chkSelecionar.Checked then
      AlterarSelecao('S')
    else
      AlterarSelecao('N');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProdutoAnalisarComprar.edtGrupoButtonClick(Sender: TObject);
begin
  inherited;
  UClassProdGrupo.AbrirQueryPesquisa();
  FrmPesquisar := TFrmPesquisar.Create(Self, DMProdGrupo.fdqryPESQUISA_GRUPO, 800,600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Grupo Produtos';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtGrupo.Text := DMProdGrupo.fdqryPESQUISA_GRUPOPGRU_ID.AsString;
        CarregarDadosGrupo;
      end;
    finally
      UClassProdGrupo.FecharQueryPesquisa;
      FrmPesquisar.Release;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProdutoAnalisarComprar.edtGrupoExit(Sender: TObject);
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

procedure TFrmManProdutoAnalisarComprar.edtMarcaButtonClick(Sender: TObject);
begin
  inherited;
//  UClassProdMarca.AbrirQueryPesquisa();
//  FrmPesquisar := TFrmPesquisar.Create(Self, DMProdMarca.fdqryPESQUISAR_MARCA);
//  try
//    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Marca Produtos';
//    try
//      if (FrmPesquisar.ShowModal = mrOk) then
//      begin
//        edtMarca.Text := DMProdMarca.fdqryPESQUISAR_MARCAPMAR_ID.AsString;
//        CarregarDadosMarca;
//      end;
//    finally
//      UClassProdMarca.FecharQueryPesquisa;
//      FrmPesquisar.Release;
//    end;
//  except
//    on E : Exception do
//    begin
//      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
//    end;
//  end;
end;

procedure TFrmManProdutoAnalisarComprar.edtMarcaExit(Sender: TObject);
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

procedure TFrmManProdutoAnalisarComprar.ExportarExcel1Click(Sender: TObject);
begin
  inherited;
  ExportGridToExcel('SugestaoCompras' + '.xls', cxgrdProdutos, False);
  ShellExecute(Handle, 'open', pchar('SugestaoCompras' + '.xls'), nil, nil, SW_SHOW);
end;

procedure TFrmManProdutoAnalisarComprar.ExportarHTML1Click(Sender: TObject);
begin
  inherited;
   ExportGridToHTML('SugestaoCompras' + '.html', cxgrdProdutos, False);
   ShellExecute(Handle, 'open', pchar('SugestaoCompras' + '.html'), nil, nil, SW_SHOW);
end;

procedure TFrmManProdutoAnalisarComprar.ExportarTexto1Click(Sender: TObject);
begin
  inherited;
  ExportGridToText('SugestaoCompras' + '.txt', cxgrdProdutos, False);
  ShellExecute(Handle, 'open', pchar('SugestaoCompras' + '.txt'), nil, nil, SW_SHOW);
end;

procedure TFrmManProdutoAnalisarComprar.AlterarSelecao(pSel: string);
var
  registro: TBookmark;
  I: Integer;
begin
  if not(DMProduto.fdqryLISTA_PRODUTO_ANALISE.Active) then
    Exit;
  registro := DMProduto.fdqryLISTA_PRODUTO_ANALISE.GetBookmark;
  DMProduto.fdqryLISTA_PRODUTO_ANALISE.DisableControls;
  try
    with cxgrdProdutosDBTableView1.ViewData do
    begin
      for I := 0 to RowCount - 1 do
      begin
        DMProduto.fdqryLISTA_PRODUTO_ANALISE.Locate('prd_id', Rows[I].Values[cxgrdProdutosDBTableView1PRD_ID.Index]);
        DMProduto.fdqryLISTA_PRODUTO_ANALISE.Edit;
        DMProduto.fdqryLISTA_PRODUTO_ANALISEPRD_SELECIONADO.AsString := pSel;
      end;
    end;
  finally
    if (registro <> nil) and (DMProduto.fdqryLISTA_PRODUTO_ANALISE.RecordCount > 0) then
    begin
      DMProduto.fdqryLISTA_PRODUTO_ANALISE.GotoBookmark(registro);
      DMProduto.fdqryLISTA_PRODUTO_ANALISE.FreeBookmark(registro);
    end;
    DMProduto.fdqryLISTA_PRODUTO_ANALISE.EnableControls;
  end;
end;

procedure TFrmManProdutoAnalisarComprar.btnCancelarClick(Sender: TObject);
begin
  inherited;
  modalResult := mrCancel;
end;

procedure TFrmManProdutoAnalisarComprar.btnConfirmarClick(Sender: TObject);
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

procedure TFrmManProdutoAnalisarComprar.btnFiltrarClick(Sender: TObject);
var
  objProduto: TProduto;
  vOpcoes, vQualEstoque: String;
  vDias: Integer;
  vDtInicial, vDtFinal: TDate;
begin
  inherited;
  objProduto := TProduto.Create;
  objProduto.PrdProdTributo := TProdutoTributo.Create;
  try
    case (cbbTipo.ItemIndex) of
      0 : objProduto.PrdTipoProduto := EmptyStr;
      1 : objProduto.PrdTipoProduto := 'N';
      2 : objProduto.PrdTipoProduto := 'B';
      3 : objProduto.PrdTipoProduto := 'S';
      4 : objProduto.PrdTipoProduto := 'M';
      5 : objProduto.PrdTipoProduto := 'E';
      6 : objProduto.PrdTipoProduto := 'U';
      7 : objProduto.PrdTipoProduto := 'R';
      8 : objProduto.PrdTipoProduto := 'P';
      9 : objProduto.PrdTipoProduto := 'C';
    end;

    objProduto.PrdGrupo := StrToIntDef(edtGrupo.Text, 0);
//    objProduto.PrdMarca := StrToIntDef(edtMarca.Text, 0);

    vDtInicial := edtDtInicial.Date;
    vDtFinal   := edtDtFinal.Date;
    vDias      := StrToIntDef(edtDias.Text, 0);

    case cxrdgrpTipoEstoque.ItemIndex of
      0 : vQualEstoque := 'I';
      1 : vQualEstoque := 'C';
    end;

    case cxrdgrpOpcoes.ItemIndex of
      0 : vOpcoes := 'T';
      1 : vOpcoes := 'N';
    end;


    UClassProduto.AbrirProdutoAnalise(objProduto, vQualEstoque, vOpcoes, vDias, vDtInicial, vDtFinal, Fornecedor);
    DMProduto.fdqryLISTA_PRODUTO_ANALISE.DisableControls;
    DMProduto.fdqryLISTA_PRODUTO_ANALISE.First;
    while not DMProduto.fdqryLISTA_PRODUTO_ANALISE.Eof do
    begin
    DMProduto.fdqryLISTA_PRODUTO_ANALISE.Edit;
    if DMProduto.fdqryLISTA_PRODUTO_ANALISEFC_QTDE_COMPRAR.Value > 0 then
      DMProduto.fdqryLISTA_PRODUTO_ANALISEFC_QTDE_DIGITADA.value := DMProduto.fdqryLISTA_PRODUTO_ANALISEFC_QTDE_COMPRAR.Value
    else
      DMProduto.fdqryLISTA_PRODUTO_ANALISEFC_QTDE_DIGITADA.value := 0;

    DMProduto.fdqryLISTA_PRODUTO_ANALISE.post;
    DMProduto.fdqryLISTA_PRODUTO_ANALISE.Next;
    end;
    DMProduto.fdqryLISTA_PRODUTO_ANALISE.First;
    DMProduto.fdqryLISTA_PRODUTO_ANALISE.EnableControls;
  finally
    FreeAndNil(objProduto);
  end;
end;

procedure TFrmManProdutoAnalisarComprar.FormShow(Sender: TObject);
begin
  inherited;
  btnConfirmar.Visible := (Acao = 'COMPRA') or (Acao = 'OP') or (Acao = 'COTACAO');
  btnCancelar.Visible  := (Acao = 'COMPRA') or (Acao = 'OP');
  btnFechar.Visible    := (Acao <> 'COMPRA') and (Acao <> 'OP');

  // Abrir Query Selecionar Recebimentos
  cxgrdProdutosDBTableView1.DataController.Filter.AutoDataSetFilter := True;
  // Desmarca os produtos
  edtPesquisa.SetFocus;
end;

end.
