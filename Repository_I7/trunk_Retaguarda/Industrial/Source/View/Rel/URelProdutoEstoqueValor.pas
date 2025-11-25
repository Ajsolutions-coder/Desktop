unit URelProdutoEstoqueValor;

interface

uses
  System.SysUtils, System.Variants, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao,
  Vcl.StdCtrls,
  Vcl.Buttons, JvCombobox,


  Data.DB, FireDAC.Comp.DataSet,
  cxContainer,
  cxDBLookupComboBox,
  JvToolEdit, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxEdit, Vcl.Mask, JvExMask, cxTextEdit, cxMaskEdit, cxDropDownEdit,
  cxLookupEdit, cxDBLookupEdit, JvExStdCtrls, cxStyles, cxClasses, Vcl.AppEvnts,
  ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.ExtCtrls, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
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
  cxNavigator, cxDBData, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridCustomView, cxGrid, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Comp.Client, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxDateRanges, dxScrollbarAnnotations;

type
  TFrmRelProdutoEstoqueValor = class(TFrmRelPadrao)
    pnl1: TPanel;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    grpValor: TGroupBox;
    cbbTipoValor: TJvComboBox;
    grpEstoque: TGroupBox;
    cbbExibeEstoque: TJvComboBox;
    grpDataEstoque: TGroupBox;
    edtDataEstoque: TJvDateEdit;
    grpTipoEstoque: TGroupBox;
    cbbTipoEstoque: TJvComboBox;
    pnl3: TPanel;
    grpValorPosicao: TGroupBox;
    cbbPosicaoValor: TJvComboBox;
    pnl2: TPanel;
    grpCST: TGroupBox;
    cbbCST: TJvComboBox;
    grpNCM: TGroupBox;
    grpSubGrupo: TGroupBox;
    edtCodigoSubGrupo: TJvComboEdit;
    edtDescricaoSubGrupo: TcxTextEdit;
    grpGrupo: TGroupBox;
    edtCodigoGrupo: TJvComboEdit;
    edtDescricaoGrupo: TcxTextEdit;
    edtNCM: TJvComboEdit;
    grpMarca: TGroupBox;
    edtCodigoMarca: TJvComboEdit;
    edtDescricaoMarca: TcxTextEdit;
    grpTipoProduto: TGroupBox;
    cbbTipoProduto: TJvComboBox;
    tsGrupo: TTabSheet;
    Panel1: TPanel;
    grpSelecao: TGroupBox;
    lbl4: TLabel;
    Label9: TLabel;
    edtCodigoEscolha: TJvComboEdit;
    edtNomeEscolha: TcxTextEdit;
    cxgrdCadastro: TcxGrid;
    cxgrdCadastroDBTableView1: TcxGridDBTableView;
    cxgrdCadastroDBTableView1SEL_CODIGO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1SEL_NOME: TcxGridDBColumn;
    cxgrdCadastroLevel1: TcxGridLevel;
    btnIncluirRegistro: TBitBtn;
    btnExcluirRegistro: TBitBtn;
    dsSelecao: TDataSource;
    fdmSelecao: TFDMemTable;
    fdqrySelecaoSEL_CODIGO: TIntegerField;
    fdqrySelecaoSEL_NOME: TStringField;
    fdqrySelecaoSEL_CONTATO: TStringField;
    btnLimpar: TBitBtn;
    grp1: TGroupBox;
    cbbOrdem: TJvComboBox;
    procedure RDprintNewPage(Sender: TObject; Pagina: Integer);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure edtCodigoMarcaButtonClick(Sender: TObject);
    procedure edtCodigoGrupoButtonClick(Sender: TObject);
    procedure edtCodigoSubGrupoButtonClick(Sender: TObject);
    procedure edtCodigoMarcaExit(Sender: TObject);
    procedure edtCodigoGrupoExit(Sender: TObject);
    procedure edtCodigoSubGrupoExit(Sender: TObject);
    procedure edtNCMExit(Sender: TObject);
    procedure edtNCMButtonClick(Sender: TObject);
    procedure pgcManutencaoChange(Sender: TObject);
    procedure edtCodigoEscolhaButtonClick(Sender: TObject);
    procedure edtCodigoEscolhaExit(Sender: TObject);
    procedure btnIncluirRegistroClick(Sender: TObject);
    procedure btnExcluirRegistroClick(Sender: TObject);
    procedure btnLimparClick(Sender: TObject);
  private
    { Private declarations }
    linha : Integer;
    procedure ImprimirRelatorio;
    procedure PreencherFiltros;
    procedure CarregarDadosGrupo;
    procedure CarregarDadosGrupoEscolha;
    procedure CarregarDadosMarca;
    procedure CarregarDadosSubGrupo;
    procedure CarregarDadosNCM;

    procedure PreparaTabelaSelecao();
    procedure InserirTabelaSelecao(pCodigo: Integer; pDescricao: string);
    procedure FecharTabelaSelecao();
    function MontaSqlSelecao(): string;
    function VerificaSeExisteGrupo(pGrupo: integer): Boolean;

  public
    { Public declarations }

  end;

var
  FrmRelProdutoEstoqueValor: TFrmRelProdutoEstoqueValor;
  vTipoValor, vStatus, vGrupo, vSubGrupo, vMarca, vTipoProduto, vTipoEstoque, vExibeEstoque, vPosicaoValor, vNCM, vCST, vTribECF: string;
  vOrdem: string;
  vDataEstoque: TDate;


implementation

{$R *.dfm}

uses UClassGlobal, UClassProduto, UDMProduto, UDMProdGrupo,
  UDMProdMarca, UDMProdSubGrupo, UClassProdGrupo, UClassProdMarca,
  UClassProdSubGrupo, UntPesquisar, UClassNCM;

procedure TFrmRelProdutoEstoqueValor.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    try
      PreencherFiltros;
      if (edtDataEstoque.Date = 0) then
      begin
        edtDataEstoque.SetFocus;
        raise Exception.Create('Data Estoque não informada');
      end;
      UClassProduto.AbrirQueryRelProdEstoqueValor(vTipoValor,
                                                  vStatus,
                                                  vGrupo,
                                                  vSubGrupo,
                                                  vMarca,
                                                  vTipoProduto,
                                                  vTipoEstoque,
                                                  vExibeEstoque,
                                                  vNCM,
                                                  vCST,
                                                  vTribECF,
                                                  vOrdem,
                                                  vDataEstoque);
      ImprimirRelatorio;
    finally
      UClassProduto.FecharQueryRelProdEstoqueValor;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelProdutoEstoqueValor.btnExcluirRegistroClick(Sender: TObject);
begin
  inherited;
  if (fdmSelecao.RecordCount > 0) then
  begin
    if (MessageDlg('Deseja excluir o registro selecionado?', mtConfirmation, mbYesNo, 0) = mrYes) then
    begin
      fdmSelecao.Delete;
      fdmSelecao.Refresh;
    end;
  end;
end;

procedure TFrmRelProdutoEstoqueValor.btnIncluirRegistroClick(Sender: TObject);
begin
  inherited;
  if VerificaSeExisteGrupo(StrToIntDef(edtCodigoEscolha.Text, 0)) then
  begin
    edtCodigoEscolha.Clear;
    edtNomeEscolha.Clear;
  end
  else
  begin
    edtCodigoGrupo.Clear;
    edtDescricaoGrupo.Clear;
    InserirTabelaSelecao(StrToIntDef(edtCodigoEscolha.Text, 0), Trim(edtNomeEscolha.Text));
  end;
  edtCodigoEscolha.SetFocus;
end;

procedure TFrmRelProdutoEstoqueValor.btnLimparClick(Sender: TObject);
begin
  inherited;
  PreparaTabelaSelecao;
  fdmSelecao.Refresh;
  edtCodigoEscolha.SetFocus;
end;

procedure TFrmRelProdutoEstoqueValor.CarregarDadosGrupo;
var
  vProdGrupo: TProdGrupo;
begin
  if (edtCodigoGrupo.Text = EmptyStr) then
  begin
    edtDescricaoGrupo.Clear;
    Exit;
  end;
  vProdGrupo := UClassProdGrupo.RetornaDadosGrupo(StrToInt(edtCodigoGrupo.Text));
  try
    if (vProdGrupo.PGruId = 0) then
    begin
      edtDescricaoGrupo.Clear;
      edtCodigoGrupo.Clear;
      edtCodigoGrupo.SetFocus;
      raise Exception.Create('Grupo informado não existe.');
    end;
    edtDescricaoGrupo.Text := vProdGrupo.PGruDescricao;
  finally
    FreeAndNil(vProdGrupo);
  end;
end;

procedure TFrmRelProdutoEstoqueValor.CarregarDadosGrupoEscolha;
var
  vProdGrupo: TProdGrupo;
begin
  if (edtCodigoEscolha.Text = EmptyStr) then
  begin
    edtNomeEscolha.Clear;
    Exit;
  end;
  vProdGrupo := UClassProdGrupo.RetornaDadosGrupo(StrToInt(edtCodigoEscolha.Text));
  try
    if (vProdGrupo.PGruId = 0) then
    begin
      edtNomeEscolha.Clear;
      edtCodigoEscolha.Clear;
      edtCodigoEscolha.SetFocus;
      raise Exception.Create('Grupo informado não existe.');
    end;
    edtNomeEscolha.Text := vProdGrupo.PGruDescricao;
  finally
    FreeAndNil(vProdGrupo);
  end;
end;

procedure TFrmRelProdutoEstoqueValor.CarregarDadosMarca;
var
  vProdMarca: TProdMarca;
begin
  if (edtCodigoMarca.Text = EmptyStr) then
  begin
    edtDescricaoMarca.Clear;
    Exit;
  end;
  vProdMarca := UClassProdMarca.RetornaDadosMarca(StrToInt(edtCodigoMarca.Text));
  try
    if (vProdMarca.PMarId = 0) then
    begin
      edtDescricaoMarca.Clear;
      edtCodigoMarca.Clear;
      edtCodigoMarca.SetFocus;
      raise Exception.Create('Marca informada não existe.');
    end;
    edtDescricaoMarca.Text := vProdMarca.PMarNome;
  finally
    FreeAndNil(vProdMarca);
  end;
end;

procedure TFrmRelProdutoEstoqueValor.CarregarDadosNCM;
var
  vNCM: TNCM;
begin
  if (edtNCM.Text = EmptyStr) then
    Exit;
  vNCM := UClassNCM.RetornarDadosNCM(edtNCM.Text);
  try
    if (vNCM.NcmCodigo = EmptyStr) then
    begin
      edtNCM.Clear;
      edtNCM.SetFocus;
      raise Exception.Create('NCM informado não Existe');
    end;
  finally
    FreeAndNil(vNCM);
  end;
end;

procedure TFrmRelProdutoEstoqueValor.CarregarDadosSubGrupo;
var
  vProdSubGrupo: TProdSubGrupo;
begin
  if (edtCodigoSubGrupo.Text = EmptyStr) then
  begin
    edtDescricaoSubGrupo.Clear;
    Exit;
  end;
  vProdSubGrupo := UClassProdSubGrupo.RetornaDadosSubGrupo(StrToInt(edtCodigoSubGrupo.Text));
  try
    if (vProdSubGrupo.PSubGrupId = 0) then
    begin
      edtDescricaoSubGrupo.Clear;
      edtCodigoSubGrupo.Clear;
      edtCodigoSubGrupo.SetFocus;
      raise Exception.Create('Sub Grupo informado não existe.');
    end;
    edtDescricaoSubGrupo.Text := vProdSubGrupo.PSubGrupoNome;
  finally
    FreeAndNil(vProdSubGrupo);
  end;
end;

procedure TFrmRelProdutoEstoqueValor.edtCodigoEscolhaButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMProdGrupo.fdqryLISTA_GRUPO, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Grupo de Produtos';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtCodigoEscolha.Text := DMProdGrupo.fdqryLISTA_GRUPOPGRU_ID.AsString;
      CarregarDadosGrupoEscolha;
      edtCodigoEscolha.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TFrmRelProdutoEstoqueValor.edtCodigoEscolhaExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosGrupoEscolha;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelProdutoEstoqueValor.edtCodigoGrupoButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMProdGrupo.fdqryLISTA_GRUPO, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Grupo de Produtos';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtCodigoGrupo.Text := DMProdGrupo.fdqryLISTA_GRUPOPGRU_ID.AsString;
      CarregarDadosGrupo;
      edtCodigoGrupo.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TFrmRelProdutoEstoqueValor.edtCodigoGrupoExit(Sender: TObject);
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

procedure TFrmRelProdutoEstoqueValor.edtCodigoMarcaButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMProdMarca.fdqryLISTA_MARCA, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Marca de Produtos';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtCodigoMarca.Text := DMProdMarca.fdqryLISTA_MARCAPMAR_ID.AsString;
      CarregarDadosMarca;
      edtCodigoMarca.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TFrmRelProdutoEstoqueValor.edtCodigoMarcaExit(Sender: TObject);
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

procedure TFrmRelProdutoEstoqueValor.edtCodigoSubGrupoButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMProdSubGrupo.fdqryLISTA_SUB_GRUPO, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Sub Grupo de Produtos';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtCodigoSubGrupo.Text := DMProdSubGrupo.fdqryLISTA_SUB_GRUPOPSGR_ID.AsString;
      CarregarDadosSubGrupo;
      edtCodigoSubGrupo.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TFrmRelProdutoEstoqueValor.edtCodigoSubGrupoExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosSubGrupo;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelProdutoEstoqueValor.edtNCMButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassNCM.RetornarQueryPesquisa, 600, 400);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'NCM';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtNCM.Text := UClassNCM.RetornarQueryPesquisa.FieldByName('ncm_codigo').AsString;
      end;
    finally
      FrmPesquisar.Release;
      UClassNCM.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryTB_PRODUTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelProdutoEstoqueValor.edtNCMExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosNCM;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryTB_PRODUTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelProdutoEstoqueValor.FecharTabelaSelecao;
begin
  fdmSelecao.Close;
end;

procedure TFrmRelProdutoEstoqueValor.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassProdGrupo.FecharQueryLista;
  UClassProdSubGrupo.FecharQueryLista;
  UClassProdMarca.FecharQueryLista;
  FecharTabelaSelecao;
end;

procedure TFrmRelProdutoEstoqueValor.FormShow(Sender: TObject);
begin
  inherited;
  pgcManutencao.ActivePage := tsFiltros;
  edtDataEstoque.Date := getDate;
  cbbStatus.SetFocus;
  // Abrir query seleção
  PreparaTabelaSelecao;
  // Abrir Query Lista Grupo para Lookup
  UClassProdGrupo.AbrirQueryLista;
  // Abrir Query Lista SubGrupo para Lookup
  UClassProdSubGrupo.AbrirQueryLista;
  // Abrir Query Lista Marca para Lookup
  UClassProdMarca.AbrirQueryLista;
end;

procedure TFrmRelProdutoEstoqueValor.ImprimirRelatorio;
var
  vValorEstoque, vEstoqueTotal, vValorTotal, vValorGrupo, vValorSubGrupo, vPreco: Currency;
  vCodigoGrupo, vDescGrupo, vCodigoSubGrupo, vDescSubGrupo: string;
  vQtdeGrupo, vQtdeSubGrupo, vQtdeGeral: Integer;
  procedure IncrementaLinha();
  begin
    if (Linha = 65) then
      //RDprint.Novapagina
    else
      Linha := Linha + 1;
  end;
begin
//  vEstoqueTotal := 0;
//  vValorTotal := 0;
//  vValorGrupo := 0;
//  vQtdeGrupo := 0;
//  vQtdeSubGrupo := 0;
//  vQtdeGeral := 0;
//  vCodigoGrupo := EmptyStr;
//  vCodigoSubGrupo := EmptyStr;
//  RDprint.Abrir;
//  DMProduto.fdqryRel_Prod_Estoque_Valor.First;
//  while not(DMProduto.fdqryRel_Prod_Estoque_Valor.Eof) do
//  begin
//    vValorEstoque := 0;
//    vPreco := 0;
//    // Calcula o valor em estoque do produto
//    if vTipoValor = 'C' then
//    begin
//      if not(DMProduto.fdqryRel_Prod_Estoque_ValorPRD_PRECO_CUSTO_SP.AsCurrency > 0) then
//      begin
//        if not(DMProduto.fdqryRel_Prod_Estoque_ValorPRD_PRECO_CUSTO.AsCurrency > 0) then
//          vPreco := (DMProduto.fdqryRel_Prod_Estoque_ValorPRD_PRECO_VENDA.AsCurrency - DMProduto.fdqryRel_Prod_Estoque_ValorPRD_PRECO_VENDA.AsCurrency * 0.3)
//        else
//          vPreco := DMProduto.fdqryRel_Prod_Estoque_ValorPRD_PRECO_CUSTO.AsCurrency;
//      end
//      else
//        vPreco := DMProduto.fdqryRel_Prod_Estoque_ValorPRD_PRECO_CUSTO_SP.AsCurrency;
//
//      vValorEstoque := TGlobal.FInstance.Arredondar((DMProduto.fdqryRel_Prod_Estoque_ValorESTOQUE_PRODUTO.AsCurrency * vPreco), 4);
//    end
//    else
//    if vTipoValor = 'R' then
//    begin
//      vValorEstoque :=  TGlobal.FInstance.Arredondar(DMProduto.fdqryRel_Prod_Estoque_ValorPRD_CUSTO_REPOSICAO.AsCurrency *
//                                                     DMProduto.fdqryRel_Prod_Estoque_ValorESTOQUE_PRODUTO.AsCurrency, 4)
//    end
//    else
//    if vTipoValor = 'P' then
//    begin
//      if not(DMProduto.fdqryRel_Prod_Estoque_ValorPRD_CUSTO_PRATELEIRA_SP.AsCurrency > 0) then
//      begin
//        if not(DMProduto.fdqryRel_Prod_Estoque_ValorPRD_CUSTO_PRATELEIRA.AsCurrency > 0) then
//          vPreco := (DMProduto.fdqryRel_Prod_Estoque_ValorPRD_PRECO_VENDA.AsCurrency - DMProduto.fdqryRel_Prod_Estoque_ValorPRD_PRECO_VENDA.AsCurrency * 0.3)
//        else
//          vPreco := DMProduto.fdqryRel_Prod_Estoque_ValorPRD_CUSTO_PRATELEIRA.AsCurrency;
//      end
//      else
//        vPreco := DMProduto.fdqryRel_Prod_Estoque_ValorPRD_CUSTO_PRATELEIRA_SP.AsCurrency;
//
//      vValorEstoque := TGlobal.FInstance.Arredondar((DMProduto.fdqryRel_Prod_Estoque_ValorESTOQUE_PRODUTO.AsCurrency * vPreco), 4);
//    end
//    else
//      vValorEstoque :=  TGlobal.FInstance.Arredondar(DMProduto.fdqryRel_Prod_Estoque_ValorPRD_PRECO_VENDA.AsCurrency *
//                                                     DMProduto.fdqryRel_Prod_Estoque_ValorESTOQUE_PRODUTO.AsCurrency, 4);
//
//    vValorEstoque := Trunc(vValorEstoque * 100) / 100;
//
//    //Acumula valor grupo
//    vValorGrupo := vValorGrupo + vValorEstoque;
//    vQtdeGrupo := vQtdeGrupo + 1;
//
//    if ((vCodigoGrupo <> DMProduto.fdqryRel_Prod_Estoque_ValorPRD_GRUPO.AsString)) then
//    begin
//      //Seta o grupo corrente
//      vCodigoGrupo := DMProduto.fdqryRel_Prod_Estoque_ValorPRD_GRUPO.AsString;
//      vCodigoSubGrupo := EmptyStr;
//      vValorSubGrupo := 0;
//      vQtdeSubGrupo := 0;
//      //Mostro o grupo
//      if (vCodigoGrupo = '0') then
//      begin
//        //Quebra de grupo
//        RDprint.ImpF(linha, 01, 'Grupo: 0000' + ' - ' + 'INDEFINIDO', [negrito]);
//        IncrementaLinha;
//      end
//      else
//      begin
//        //Quebra de grupo
//        RDprint.ImpF(linha, 01, 'Grupo: ' + FormatFloat('0000', DMProduto.fdqryRel_Prod_Estoque_ValorPRD_GRUPO.AsFloat), [negrito]);
//        RDprint.ImpF(linha, 11, ' - ' + Copy(DMProduto.fdqryRel_Prod_Estoque_ValorPGRU_DESCRICAO.AsString, 01, 34), [negrito]);
//        IncrementaLinha;
//      end;
//
//      //Linha separadora
//      RDprint.LinhaH(linha, 01, 96, 0, false);
//      IncrementaLinha;
//    end;
//
//    //Acumula valor sub-grupo
//    vValorSubGrupo := vValorSubGrupo + vValorEstoque;
//    vQtdeSubGrupo := vQtdeSubGrupo + 1;
//
//    if ((vCodigoSubGrupo <> DMProduto.fdqryRel_Prod_Estoque_ValorPRD_SUBGRUPO.AsString)) then
//    begin
//      //Seta o sub-grupo corrente
//      vCodigoSubGrupo := DMProduto.fdqryRel_Prod_Estoque_ValorPRD_SUBGRUPO.AsString;
//
//      //Mostro o sub-grupo
//      if (vCodigoSubGrupo = '0') then
//      begin
//        //Quebra de sub-grupo
//        RDprint.ImpF(linha, 01, 'Sub-Grupo: 0000' + ' - ' + 'INDEFINIDO', [negrito]);
//        IncrementaLinha;
//      end
//      else
//      begin
//        //Quebra de sub-grupo
//        RDprint.ImpF(linha, 01, 'Sub-Grupo: ' + FormatFloat('0000', DMProduto.fdqryRel_Prod_Estoque_ValorPRD_SUBGRUPO.AsFloat), [negrito]);
//        RDprint.ImpF(linha, 15, ' - ' + Copy(DMProduto.fdqryRel_Prod_Estoque_ValorPSGR_DESCRICAO.AsString, 01, 34), [negrito]);
//        IncrementaLinha;
//      end;
//
//      //Linha separadora
//      RDprint.LinhaH(linha, 01, 96, 0, false);
//      IncrementaLinha;
//    end;
//
//    // Imprime Codigo produto
//    try
//      RDprint.ImpVal(linha, 01, '000000',  DMProduto.fdqryRel_Prod_Estoque_ValorPRD_CODIGO.AsInteger, [comp17]);
//    except
//      RDprint.Impf(linha, 01, DMProduto.fdqryRel_Prod_Estoque_ValorPRD_CODIGO.AsString, [comp17]);
//    end;
//
//    // Imprime Descrição produto
//    RDprint.ImpF(linha, 8, Copy(DMProduto.fdqryRel_Prod_Estoque_ValorPRD_DESCRICAO.AsString, 01, 34), [comp17]);
//
//    // CST
//    if (TGlobal.GetInstance.EmpCrt = 1) then
//      RDprint.ImpF(linha, 43, Copy(DMProduto.fdqryRel_Prod_Estoque_ValorPRDT_ICMS_CSOSN.AsString, 01, 04), [comp17])
//    else
//      RDprint.ImpF(linha, 43, Copy(DMProduto.fdqryRel_Prod_Estoque_ValorPRDT_ICMS_CST.AsString, 01, 04), [comp17]);
//
//    // NCM
//    RDprint.ImpF(linha, 48, Copy(DMProduto.fdqryRel_Prod_Estoque_ValorPRD_NCM.AsString, 01, 08), [comp17]);
//
//    // Imprime Estoque
//    RDprint.ImpVal(linha, 56, '##,##0.000', DMProduto.fdqryRel_Prod_Estoque_ValorESTOQUE_RESERVADO.AsCurrency, [comp17]);
//
//    RDprint.ImpVal(linha, 66, '##,##0.000', DMProduto.fdqryRel_Prod_Estoque_ValorESTOQUE_PRODUTO.AsCurrency, [comp17]);
//
//    vPreco := 0;
//
//    if vTipoValor = 'C' then
//    begin
//      if not(DMProduto.fdqryRel_Prod_Estoque_ValorPRD_PRECO_CUSTO_SP.AsCurrency > 0) then
//      begin
//        if not(DMProduto.fdqryRel_Prod_Estoque_ValorPRD_PRECO_CUSTO.AsCurrency > 0) then
//          vPreco := (DMProduto.fdqryRel_Prod_Estoque_ValorPRD_PRECO_VENDA.AsCurrency - DMProduto.fdqryRel_Prod_Estoque_ValorPRD_PRECO_VENDA.AsCurrency * 0.3)
//        else
//          vPreco := DMProduto.fdqryRel_Prod_Estoque_ValorPRD_PRECO_CUSTO.AsCurrency;
//      end
//      else
//        vPreco := DMProduto.fdqryRel_Prod_Estoque_ValorPRD_PRECO_CUSTO_SP.AsCurrency;
//    end
//    else
//    if vTipoValor = 'R' then
//      vPreco :=  TGlobal.FInstance.Arredondar(DMProduto.fdqryRel_Prod_Estoque_ValorPRD_CUSTO_REPOSICAO.AsCurrency, 4)
//    else
//    if vTipoValor = 'P' then
//    begin
//      if not(DMProduto.fdqryRel_Prod_Estoque_ValorPRD_CUSTO_PRATELEIRA_SP.AsCurrency > 0) then
//      begin
//        if not(DMProduto.fdqryRel_Prod_Estoque_ValorPRD_CUSTO_PRATELEIRA.AsCurrency > 0) then
//          vPreco := (DMProduto.fdqryRel_Prod_Estoque_ValorPRD_PRECO_VENDA.AsCurrency - (DMProduto.fdqryRel_Prod_Estoque_ValorPRD_PRECO_VENDA.AsCurrency * 0.3))
//        else
//          vPreco := DMProduto.fdqryRel_Prod_Estoque_ValorPRD_CUSTO_PRATELEIRA.AsCurrency;
//      end
//      else
//      vPreco := DMProduto.fdqryRel_Prod_Estoque_ValorPRD_CUSTO_PRATELEIRA_SP.AsCurrency;
//    end
//    else
//      vPreco := TGlobal.FInstance.Arredondar(DMProduto.fdqryRel_Prod_Estoque_ValorPRD_PRECO_VENDA.AsCurrency, 4);
//
//    RDprint.ImpVal(linha, 75, '#,##0.0000', vPreco, [comp17]);
//
//    // Imprime valor do estoque
//    RDprint.ImpVal(linha, 86, '###,###,##0.00', vValorEstoque, [comp17]);
//    IncrementaLinha;
//
//    vEstoqueTotal := vEstoqueTotal + DMProduto.fdqryRel_Prod_Estoque_ValorESTOQUE_PRODUTO.AsCurrency;
//    vValorTotal   := vValorTotal + vValorEstoque;
//    vQtdeGeral    := vQtdeGeral + 1;
//
//    DMProduto.fdqryRel_Prod_Estoque_Valor.Next;
//
//    if (DMProduto.fdqryRel_Prod_Estoque_Valor.Eof = False) then
//    begin
//      if (vCodigoSubGrupo <> DMProduto.fdqryRel_Prod_Estoque_ValorPRD_SUBGRUPO.AsString) then
//      begin
//        // Imprimir Total Geral
//        RDprint.LinhaH(linha, 66, 96, 0, false);
//        IncrementaLinha;
//
//        // Imprime qtde subgrupo
//        RDprint.ImpF(linha, 01, 'QTDE REG. SUB-GRUPO:', [negrito]+[comp17]);
//        RDprint.ImpVal(linha, 15, '#####0', vQtdeSubGrupo, [negrito]+[comp17]);
//
//        // Imprime valor do estoque
//        RDprint.ImpF(linha, 69, 'VALOR SUB-GRUPO:', [negrito]+[comp17]);
//        RDprint.ImpVal(linha, 86, '###,###,##0.00', vValorSubGrupo, [negrito]+[comp17]);
//        IncrementaLinha;
//
//        //Linha separadora
//        RDprint.LinhaH(linha, 01, 96, 0, false);
//        IncrementaLinha;
//
//        vValorSubGrupo := 0;
//        vQtdeSubGrupo := 0;
//      end;
//
//      if (vCodigoGrupo <> DMProduto.fdqryRel_Prod_Estoque_ValorPRD_GRUPO.AsString) then
//      begin
//        // Imprime qtde subgrupo
//        RDprint.ImpF(linha, 01, 'QTDE REG. GRUPO:', [negrito]+[comp17]);
//        RDprint.ImpVal(linha, 15, '#####0', vQtdeGrupo, [negrito]+[comp17]);
//
//        // Imprime valor do estoque
//        RDprint.ImpF(linha, 69, 'VALOR GRUPO:', [negrito]+[comp17]);
//        RDprint.ImpVal(linha, 86, '###,###,##0.00', vValorGrupo, [negrito]+[comp17]);
//        IncrementaLinha;
//
//        //Linha separadora
//        RDprint.LinhaH(linha, 01, 96, 0, false);
//        IncrementaLinha;
//
//        vValorGrupo := 0;
//        vQtdeGrupo := 0;
//      end;
//    end
//    else
//    begin
//      // Imprime qtde subgrupo
//      RDprint.ImpF(linha, 01, 'QTDE REG. SUB-GRUPO:', [negrito]+[comp17]);
//      RDprint.ImpVal(linha, 15, '#####0', vQtdeSubGrupo, [negrito]+[comp17]);
//
//      // Imprime valor do estoque
//      RDprint.ImpF(linha, 69, 'VALOR SUB-GRUPO:', [negrito]+[comp17]);
//      RDprint.ImpVal(linha, 86, '###,###,##0.00', vValorSubGrupo, [negrito]+[comp17]);
//      IncrementaLinha;
//
//      //Linha separadora
//      RDprint.LinhaH(linha, 01, 96, 0, false);
//      IncrementaLinha;
//
//      vValorSubGrupo := 0;
//      vQtdeSubGrupo := 0;
//
//      // Imprime qtde subgrupo
//      RDprint.ImpF(linha, 01, 'QTDE REG. GRUPO:', [negrito]+[comp17]);
//      RDprint.ImpVal(linha, 15, '#####0', vQtdeGrupo, [negrito]+[comp17]);
//
//      // Imprime valor do estoque
//      RDprint.ImpF(linha, 69, 'VALOR GRUPO:', [negrito]+[comp17]);
//      RDprint.ImpVal(linha, 86, '###,###,##0.00', vValorGrupo, [negrito]+[comp17]);
//      IncrementaLinha;
//
//      vValorGrupo := 0;
//      vQtdeGrupo := 0;
//    end;
//  end;
//
//  // Imprimir Total Geral
//  RDprint.LinhaH(linha, 01, 96, 0, false);
//  IncrementaLinha;
//
//  // Imprime qtde subgrupo
//  RDprint.ImpF(linha, 01, 'QTDE REG. TOTAL:', [negrito]+[comp17]);
//  RDprint.ImpVal(linha, 15, '#####0', vQtdeGeral, [negrito]+[comp17]);
//
//  RDprint.ImpF(linha, 69, 'TOTAL ESTOQUE:', [negrito]+[comp17]);
//  RDprint.ImpVal(linha, 86, '###,###,##0.00', vEstoqueTotal, [negrito]+[comp17]);
//  IncrementaLinha;
//
//  RDprint.ImpF(linha, 69, 'VALOR ESTOQUE:', [negrito]+[comp17]);
//  RDprint.ImpVal(linha, 86, '###,###,##0.00', vValorTotal, [negrito]+[comp17]);
//  IncrementaLinha;
//
//  RDprint.LinhaH(linha, 01, 96, 0, false);
//  RDprint.Fechar;
end;

procedure TFrmRelProdutoEstoqueValor.InserirTabelaSelecao(pCodigo: Integer;
  pDescricao: string);
begin
  fdmSelecao.Insert;
    fdqrySelecaoSEL_CODIGO.AsInteger := pCodigo;
    fdqrySelecaoSEL_NOME.AsString  := pDescricao;
  fdmSelecao.Post;
  fdmSelecao.Refresh;
  fdmSelecao.Last;
  edtCodigoEscolha.Clear;
  edtNomeEscolha.Clear;
end;

function TFrmRelProdutoEstoqueValor.MontaSqlSelecao(): string;
var
  vSql: string;
begin
  vSql := EmptyStr;
  if (fdmSelecao.RecordCount > 0) then
  begin
    fdmSelecao.First;
    vSql := 'and (';
    while not(fdmSelecao.Eof) do
    begin
      vSql := vSql + '(tb_produto.prd_grupo = ' + fdqrySelecaoSEL_CODIGO.AsString + ')';
      fdmSelecao.Next;
      if not(fdmSelecao.Eof) then
        vSql := vSql + ' or ';
    end;
    vSql := vSql + ')';
  end;
  Result := vSql;
end;

procedure TFrmRelProdutoEstoqueValor.pgcManutencaoChange(Sender: TObject);
begin
  inherited;
  if (pgcManutencao.ActivePage = tsFiltros) then
    cbbStatus.SetFocus
  else
  if (pgcManutencao.ActivePage = tsGrupo) then
  begin
    edtCodigoEscolha.SetFocus;

//    if (fdmSelecao.RecordCount > 0) then
//    begin
//      if not VerificaSeExisteGrupo(StrToIntDef(edtCodigoGrupo.Text, 0)) then
//        InserirTabelaSelecao(StrToIntDef(edtCodigoGrupo.Text, 0), edtDescricaoGrupo.Text);
//    end
//    else
//    begin
//      if (edtCodigoGrupo.Text <> EmptyStr) then
//        InserirTabelaSelecao(StrToIntDef(edtCodigoGrupo.Text, 0), edtDescricaoGrupo.Text);
//    end;
  end;
end;

procedure TFrmRelProdutoEstoqueValor.PreencherFiltros;
begin
  vStatus          := EmptyStr;
  vGrupo           := EmptyStr;
  vSubGrupo        := EmptyStr;
  vMarca           := EmptyStr;
  vTipoProduto     := EmptyStr;
  vNCM             := EmptyStr;
  vTribECF         := EmptyStr;
  vCST             := EmptyStr;
  vOrdem           := EmptyStr;

  case cbbTipoValor.ItemIndex of
    0 : vTipoValor := 'V'; // VENDA
    1 : vTipoValor := 'C'; // CUSTO
    2 : vTipoValor := 'R'; // REPOSIÇÃO
    3 : vTipoValor := 'P'; // PRATELEIRA
  end;

  case cbbPosicaoValor.ItemIndex of
    0 : vPosicaoValor := 'A';
    1 : vPosicaoValor := 'R';
  end;

  case cbbStatus.ItemIndex of
    0 : vStatus := EmptyStr;
    1 : vStatus := 'A';
    2 : vStatus := 'I';
  end;

  case cbbTipoEstoque.ItemIndex of
    0 : vTipoEstoque := EmptyStr;
    1 : vTipoEstoque := 'P';
    2 : vTipoEstoque := 'Z';
    3 : vTipoEstoque := 'N';
  end;

  case cbbExibeEstoque.ItemIndex of
    0 : vExibeEstoque := 'L';
    1 : vExibeEstoque := 'D';
  end;

  case cbbCST.ItemIndex of
    0 : vCST := EmptyStr;
  else
    vCST := cbbCST.Text;
  end;

  case cbbTipoProduto.ItemIndex of
    0 : vTipoProduto := EmptyStr;
    1 : vTipoProduto := '00';
    2 : vTipoProduto := '01';
    3 : vTipoProduto := '02';
    4 : vTipoProduto := '03';
    5 : vTipoProduto := '04';
    6 : vTipoProduto := '05';
    7 : vTipoProduto := '06';
    8 : vTipoProduto := '07';
    9 : vTipoProduto := '08';
    10 : vTipoProduto := '09';
    11 : vTipoProduto := '10';
    12 : vTipoProduto := '99';
  end;

  case cbbExibeEstoque.ItemIndex of
    0 : vExibeEstoque := 'L';
    1 : vExibeEstoque := 'D';
  end;

  case cbbOrdem.ItemIndex of
    0 : vOrdem := 'A';
    1 : vOrdem := 'N';
  end;

  vDataEstoque := edtDataEstoque.Date;

  if (edtNCM.Text <> EmptyStr) then
    vNCM := edtNCM.Text;

  if (edtCodigoGrupo.Text <> EmptyStr) then
  begin
    vGrupo := ' and (tb_produto.prd_grupo = ' + edtCodigoGrupo.Text + ')';
    PreparaTabelaSelecao;
  end
  else
  begin
    if (fdmSelecao.RecordCount > 0) then
      vGrupo := MontaSqlSelecao
  end;

  if (edtCodigoSubGrupo.Text <> EmptyStr) then
    vSubGrupo := edtCodigoSubGrupo.Text;

  if (edtCodigoMarca.Text <> EmptyStr) then
    vMarca := edtCodigoMarca.Text;
end;

procedure TFrmRelProdutoEstoqueValor.PreparaTabelaSelecao;
begin
  fdmSelecao.Close;
  fdmSelecao.Open;
  fdmSelecao.EmptyDataSet;
end;

procedure TFrmRelProdutoEstoqueValor.RDprintNewPage(Sender: TObject;
  Pagina: Integer);
var
  vTitulo: string;
begin
  inherited;
//         10        20        30        40        50        60        70        80        90    96
//123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456
//                               RAZAO SOCIAL DA EMPRESA
// LISTAGEM PRODUTOS EM ESTOQUE - ANALITICO
// ESTOQUE NO DIA 01/01/9999                                  EMISSAO: 01/01/9999         PAG: 999
//------------------------------------------------------------------------------------------------
//CODIGO DESCRICAO DO PRODUTO               CST  NCM     RESERVADO   ESTOQUE PRC VENDA VLR ESTOQUE
//------------------------------------------------------------------------------------------------
//000000 XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX 060 12345678 00.000,00 00.000,00 00.000,00  000.000,00
//-------------------------------------------------------------------------------------------------
//	 TOTAL GERAL ->                             ESTOQUE: 0.000.000,00  VALOR ESTOQUE: 0.000.000,00
//-------------------------------------------------------------------------------------------------

//  vTitulo := 'LISTAGEM DE ESTOQUE DE PRODUTOS';
//
//  if (vTipoEstoque = 'P') then
//    vTitulo := vTitulo + ' - COM ESTOQUE'
//  else
//
//  if (vTipoEstoque = 'Z') then
//    vTitulo := vTitulo + ' - SEM ESTOQUE'
//  else
//  if (vTipoEstoque = 'N') then
//    vTitulo := vTitulo + ' - ESTOQUE NEGATIVO';
//
//  RDprint.ImpF(01, Round(48 - (Length(TGlobal.GetInstance.EmpRazao_social)/2)), TGlobal.GetInstance.EmpRazao_social, [negrito]);
//  RDprint.ImpF(02, 01, vTitulo, [negrito]);
//  RDprint.ImpF(03, 01, 'ESTOQUE NO DIA: ' + FormatDateTime('dd/mm/yyyy', vDataEstoque), []);
//
//  RDprint.ImpF(04, 60, 'DATA EMISSÃO: ' + FormatDateTime('dd/mm/yyyy', Date), []);
//  RDprint.ImpF(04, 88, 'PAG: ' + IntToStr(Pagina), []);
//  RDprint.LinhaH(05, 01, 96, 0, false);
//
//  if (cbbPosicaoValor.ItemIndex = 1) and (cbbTipoValor.ItemIndex = 1) then
//  begin
//    RDprint.ImpF(06, 01, 'CODIGO', [negrito]+[comp17]);
//    RDprint.ImpF(06, 08, 'DESCRICAO DO PRODUTO', [negrito]+[comp17]);
//    RDprint.ImpF(06, 43, 'CST', [negrito]+[comp17]);
//    RDprint.ImpF(06, 48, 'NCM', [negrito]+[comp17]);
//    RDprint.ImpF(06, 56, 'RESERVADO', [negrito]+[comp17]);
//    RDprint.ImpF(06, 67, 'ESTOQUE', [negrito]+[comp17]);
//    RDprint.ImpF(06, 76, 'CUSTO MEDIO', [negrito]+[comp17]);
//    RDprint.ImpF(06, 87, 'VLR ESTOQUE', [negrito]+[comp17]);
//  end
//  else
//  begin
//    RDprint.ImpF(06, 01, 'CODIGO', [negrito]+[comp17]);
//    RDprint.ImpF(06, 08, 'DESCRICAO DO PRODUTO', [negrito]+[comp17]);
//    RDprint.ImpF(06, 43, 'CST', [negrito]+[comp17]);
//    RDprint.ImpF(06, 48, 'NCM', [negrito]+[comp17]);
//    RDprint.ImpF(06, 56, 'RESERVADO', [negrito]+[comp17]);
//    RDprint.ImpF(06, 67, 'ESTOQUE', [negrito]+[comp17]);
//    RDprint.ImpF(06, 76, cbbTipoValor.Text, [negrito]+[comp17]);
//    RDprint.ImpF(06, 87, 'VLR ESTOQUE', [negrito]+[comp17]);
//  end;
//
//  RDprint.LinhaH(07, 01, 96, 0, false);

  linha := 8;
end;

function TFrmRelProdutoEstoqueValor.VerificaSeExisteGrupo(
  pGrupo: integer): Boolean;
begin
  Result := False;
  If fdmSelecao.Locate('SEL_CODIGO', VarArrayOf([pGrupo]), []) then
  begin
    Result := True;
  end;
end;

end.
