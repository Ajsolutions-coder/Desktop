unit URelProdutoComposicao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, cxGraphics, cxControls,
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
  dxSkinXmas2008Blue, cxTextEdit, Vcl.StdCtrls, Vcl.Mask, JvExMask, JvToolEdit,
  JvExStdCtrls, JvCombobox, cxStyles, cxClasses, Vcl.AppEvnts,
  ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, Data.DB, cxDBData, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridCustomView, cxGrid,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxDateRanges, dxScrollbarAnnotations;

type
  TfrmRelProdutoComposicao = class(TFrmRelPadrao)
    pnl1: TPanel;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    grpProduto: TGroupBox;
    edtProduto: TJvComboEdit;
    edtDescricaoProduto: TcxTextEdit;
    pnl3: TPanel;
    grpGrupo: TGroupBox;
    edtCodigoGrupo: TJvComboEdit;
    edtDescricaoGrupo: TcxTextEdit;
    tsGrupo: TTabSheet;
    pnl2: TPanel;
    grpSelecao: TGroupBox;
    lbl4: TLabel;
    lbl1: TLabel;
    edtCodEscGrupo: TJvComboEdit;
    edtNomeEscGrupo: TcxTextEdit;
    cxgrdCadastro: TcxGrid;
    cxgrdbtblvwCadastroDBTableView1: TcxGridDBTableView;
    gridItensDBTableViewCadastroDBTableView1SEL_CODIGO: TcxGridDBColumn;
    gridItensDBTableViewCadastroDBTableView1SEL_NOME: TcxGridDBColumn;
    cxgrdlvlCadastroLevel1: TcxGridLevel;
    btnGrupoIncluir: TBitBtn;
    btnGrupoExcluir: TBitBtn;
    btnGrupoLimpar: TBitBtn;
    Panel1: TPanel;
    GroupBox1: TGroupBox;
    edtCodigoSubGrupo: TJvComboEdit;
    edtDescricaoSubGrupo: TcxTextEdit;
    fdmSelGrupo: TFDMemTable;
    dsSelGrupo: TDataSource;
    dsSelSubGrupo: TDataSource;
    fdmSelSubGrupo: TFDMemTable;
    tsSubGrupo: TTabSheet;
    Panel2: TPanel;
    GroupBox2: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    edtCodEscSubGrupo: TJvComboEdit;
    edtNomeEscSubGrupo: TcxTextEdit;
    cxGrid1: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridDBColumn1: TcxGridDBColumn;
    cxGridDBColumn2: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    btnSubGrupoIncluir: TBitBtn;
    btnSubGrupoExcluir: TBitBtn;
    btnSubGrupoLimpar: TBitBtn;
    fdqrySelGrupoSEL_CODIGO: TIntegerField;
    fdqrySelGrupoSEL_NOME: TStringField;
    fdqrySelSubGrupoSEL_CODIGO: TIntegerField;
    fdqrySelSubGrupoSEL_NOME: TStringField;
    procedure edtProdutoButtonClick(Sender: TObject);
    procedure edtCodigoGrupoButtonClick(Sender: TObject);
    procedure edtCodigoSubGrupoButtonClick(Sender: TObject);
    procedure edtProdutoExit(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure edtCodigoGrupoExit(Sender: TObject);
    procedure edtCodigoSubGrupoExit(Sender: TObject);
    procedure btnGrupoIncluirClick(Sender: TObject);
    procedure btnGrupoExcluirClick(Sender: TObject);
    procedure btnGrupoLimparClick(Sender: TObject);
    procedure edtCodEscGrupoButtonClick(Sender: TObject);
    procedure edtCodEscGrupoExit(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure edtCodEscSubGrupoButtonClick(Sender: TObject);
    procedure edtCodEscSubGrupoExit(Sender: TObject);
    procedure btnSubGrupoIncluirClick(Sender: TObject);
    procedure btnSubGrupoExcluirClick(Sender: TObject);
    procedure btnSubGrupoLimparClick(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros;
    procedure CarregarDadosProduto;
    procedure CarregarDadosGrupo;
    procedure CarregarDadosGrupoEscolha;
    procedure CarregarDadosSubGrupoEscolha;
    procedure CarregarDadosSubGrupo;
    procedure GerarRelatorio;

    procedure PreparaTabelaSelecaoGrupo();
    procedure InserirTabelaSelecaoGrupo(pCodigo: Integer; pDescricao: string);
    procedure FecharTabelaSelecaoGrupo();
    function MontaSqlSelecaoGrupo(): string;
    function VerificaSeExisteGrupo(pGrupo: integer): Boolean;

    procedure PreparaTabelaSelecaoSubGrupo();
    procedure InserirTabelaSelecaoSubGrupo(pCodigo: Integer; pDescricao: string);
    procedure FecharTabelaSelecaoSubGrupo();
    function MontaSqlSelecaoSubGrupo(): string;
    function VerificaSeExisteSubGrupo(pSubGrupo: integer): Boolean;

  public
    { Public declarations }
  end;

var
  frmRelProdutoComposicao: TfrmRelProdutoComposicao;
  vStatus, vGrupo, vSubGrupo, vProduto, vTitulo: string;

implementation

uses
  UDMProduto, UClassGlobal, UClassProduto, UDMProdGrupo, UClassProdGrupo, UDMProdSubGrupo, UClassProdSubGrupo, UntPesquisar;

{$R *.dfm}

procedure TfrmRelProdutoComposicao.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  // Preencher filtros
  PreencherFiltros;
  UClassProduto.FiltrarQueryRelProdComposicao(vStatus, vGrupo, vSubGrupo, vProduto);
  try
    // Abrir Relatorio
    GerarRelatorio;
  finally
    DMProduto.fdqryREL_PROD_COMPOSICAO.Close;
  end;
end;

procedure TfrmRelProdutoComposicao.btnGrupoExcluirClick(Sender: TObject);
begin
  inherited;
  PreparaTabelaSelecaoGrupo;
  fdmSelGrupo.Refresh;
  edtCodEscGrupo.SetFocus;
end;

procedure TfrmRelProdutoComposicao.btnGrupoIncluirClick(Sender: TObject);
begin
  inherited;
  if VerificaSeExisteGrupo(StrToIntDef(edtCodEscGrupo.Text, 0)) then
  begin
    edtCodEscGrupo.Clear;
    edtNomeEscGrupo.Clear;
  end
  else
  begin
    edtCodigoGrupo.Clear;
    edtDescricaoGrupo.Clear;
    InserirTabelaSelecaoGrupo(StrToIntDef(edtCodEscGrupo.Text, 0), Trim(edtNomeEscGrupo.Text));
  end;
  edtCodEscGrupo.SetFocus;
end;

procedure TfrmRelProdutoComposicao.btnGrupoLimparClick(Sender: TObject);
begin
  inherited;
  PreparaTabelaSelecaoGrupo;
  fdmSelGrupo.Refresh;
  edtCodEscGrupo.SetFocus;
end;

procedure TfrmRelProdutoComposicao.btnSubGrupoExcluirClick(Sender: TObject);
begin
  inherited;
  PreparaTabelaSelecaoSubGrupo;
  fdmSelSubGrupo.Refresh;
  edtCodEscSubGrupo.SetFocus;
end;

procedure TfrmRelProdutoComposicao.btnSubGrupoIncluirClick(Sender: TObject);
begin
  inherited;
  if VerificaSeExisteSubGrupo(StrToIntDef(edtCodEscSubGrupo.Text, 0)) then
  begin
    edtCodEscSubGrupo.Clear;
    edtNomeEscSubGrupo.Clear;
  end
  else
  begin
    edtCodigoSubGrupo.Clear;
    edtDescricaoSubGrupo.Clear;
    InserirTabelaSelecaoSubGrupo(StrToIntDef(edtCodEscSubGrupo.Text, 0), Trim(edtNomeEscSubGrupo.Text));
  end;
  edtCodEscSubGrupo.SetFocus;
end;

procedure TfrmRelProdutoComposicao.btnSubGrupoLimparClick(Sender: TObject);
begin
  inherited;
  PreparaTabelaSelecaoSubGrupo;
  fdmSelSubGrupo.Refresh;
  edtCodEscSubGrupo.SetFocus;
end;

procedure TfrmRelProdutoComposicao.CarregarDadosGrupo;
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

procedure TfrmRelProdutoComposicao.CarregarDadosGrupoEscolha;
var
  vProdGrupo: TProdGrupo;
begin
  if (edtCodEscGrupo.Text = EmptyStr) then
  begin
    edtNomeEscGrupo.Clear;
    Exit;
  end;
  vProdGrupo := UClassProdGrupo.RetornaDadosGrupo(StrToInt(edtCodEscGrupo.Text));
  try
    if (vProdGrupo.PGruId = 0) then
    begin
      edtNomeEscGrupo.Clear;
      edtCodEscGrupo.Clear;
      edtCodEscGrupo.SetFocus;
      raise Exception.Create('Grupo informado não existe.');
    end;
    edtNomeEscGrupo.Text := vProdGrupo.PGruDescricao;
  finally
    FreeAndNil(vProdGrupo);
  end;
end;

procedure TfrmRelProdutoComposicao.CarregarDadosProduto;
var
  vProduto: TProduto;
begin
  edtDescricaoProduto.Clear;
  if (edtProduto.Text = EmptyStr) then
    Exit;
  vProduto := UClassProduto.RetornarDadosProduto(StrToInt(edtProduto.Text));
  try
    edtDescricaoProduto.Text := vProduto.PrdDescricao;
    if (vProduto.PrdID = 0) then
    begin
      edtDescricaoProduto.Clear;
      edtProduto.Clear;
      edtProduto.SetFocus;
      raise Exception.Create('Produto informado não existe.');
    end;
  finally
    FreeAndNil(vProduto);
  end;
end;

procedure TfrmRelProdutoComposicao.CarregarDadosSubGrupo;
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

procedure TfrmRelProdutoComposicao.CarregarDadosSubGrupoEscolha;
var
  vProdSubGrupo: TProdSubGrupo;
begin
  if (edtCodEscSubGrupo.Text = EmptyStr) then
  begin
    edtNomeEscSubGrupo.Clear;
    Exit;
  end;
  vProdSubGrupo := UClassProdSubGrupo.RetornaDadosSubGrupo(StrToInt(edtCodEscSubGrupo.Text));
  try
    if (vProdSubGrupo.PSubGrupId = 0) then
    begin
      edtNomeEscSubGrupo.Clear;
      edtCodEscSubGrupo.Clear;
      edtCodEscSubGrupo.SetFocus;
      raise Exception.Create('Sub Grupo informado não existe.');
    end;
    edtNomeEscSubGrupo.Text := vProdSubGrupo.PSubGrupoNome;
  finally
    FreeAndNil(vProdSubGrupo);
  end;
end;

procedure TfrmRelProdutoComposicao.edtCodEscGrupoButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMProdGrupo.fdqryLISTA_GRUPO, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Grupo de Produtos';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtCodEscGrupo.Text := DMProdGrupo.fdqryLISTA_GRUPOPGRU_ID.AsString;
      CarregarDadosGrupoEscolha;
      edtCodEscGrupo.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TfrmRelProdutoComposicao.edtCodEscGrupoExit(Sender: TObject);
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

procedure TfrmRelProdutoComposicao.edtCodEscSubGrupoButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMProdSubGrupo.fdqryLISTA_SUB_GRUPO, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Sub Grupo de Produtos';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtCodEscSubGrupo.Text := DMProdSubGrupo.fdqryLISTA_SUB_GRUPOPSGR_ID.AsString;
      CarregarDadosSubGrupoEscolha;
      edtCodEscSubGrupo.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TfrmRelProdutoComposicao.edtCodEscSubGrupoExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosSubGrupoEscolha;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelProdutoComposicao.edtCodigoGrupoButtonClick(Sender: TObject);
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

procedure TfrmRelProdutoComposicao.edtCodigoGrupoExit(Sender: TObject);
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

procedure TfrmRelProdutoComposicao.edtCodigoSubGrupoButtonClick(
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

procedure TfrmRelProdutoComposicao.edtCodigoSubGrupoExit(Sender: TObject);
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

procedure TfrmRelProdutoComposicao.edtProdutoButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassProduto.RetornarQueryPesquisa(True, True, True), 830, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Produtos';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtProduto.Text := DMProduto.fdqryPESQUISA_PRODUTOPRD_ID.AsString;
        CarregarDadosProduto;
      end
      else
        edtProduto.SetFocus;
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

procedure TfrmRelProdutoComposicao.edtProdutoExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosProduto;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelProdutoComposicao.FecharTabelaSelecaoGrupo;
begin
  fdmSelGrupo.Close;
end;

procedure TfrmRelProdutoComposicao.FecharTabelaSelecaoSubGrupo;
begin
  fdmSelSubGrupo.Close;
end;

procedure TfrmRelProdutoComposicao.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassProdGrupo.FecharQueryLista;
  UClassProdSubGrupo.FecharQueryLista;
  FecharTabelaSelecaoGrupo;
  FecharTabelaSelecaoSubGrupo;
end;

procedure TfrmRelProdutoComposicao.FormShow(Sender: TObject);
begin
  inherited;
  pgcManutencao.ActivePage := tsFiltros;
  cbbStatus.SetFocus;
  // Abrir query seleção
  PreparaTabelaSelecaoGrupo;
  PreparaTabelaSelecaoSubGrupo;
  // Abrir Query Lista Grupo para Lookup
  UClassProdGrupo.AbrirQueryLista;
  // Abrir Query Lista SubGrupo para Lookup
  UClassProdSubGrupo.AbrirQueryLista;
end;

procedure TfrmRelProdutoComposicao.GerarRelatorio;
begin
  try
   DMProduto.frxREL_PROD_COMPOSICAO.variables['vTituloRelatorio'] := QuotedStr('Listagem Produto Composição');
   DMProduto.frxREL_PROD_COMPOSICAO.variables['vDescFiltros']     := QuotedStr(vTitulo);
   DMProduto.frxREL_PROD_COMPOSICAO.variables['vNomeEmpresa']     := QuotedStr(TGlobal.GetInstance.EmpFantasia);
   DMProduto.frxREL_PROD_COMPOSICAO.ShowReport();
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;
end;

procedure TfrmRelProdutoComposicao.InserirTabelaSelecaoGrupo(pCodigo: Integer;
  pDescricao: string);
begin
  fdmSelGrupo.Insert;
    fdqrySelGrupoSEL_CODIGO.AsInteger := pCodigo;
    fdqrySelGrupoSEL_NOME.AsString  := pDescricao;
  fdmSelGrupo.Post;
  fdmSelGrupo.Refresh;
  fdmSelGrupo.Last;
  edtCodEscGrupo.Clear;
  edtNomeEscGrupo.Clear;
end;

procedure TfrmRelProdutoComposicao.InserirTabelaSelecaoSubGrupo(
  pCodigo: Integer; pDescricao: string);
begin
  fdmSelSubGrupo.Insert;
    fdqrySelSubGrupoSEL_CODIGO.AsInteger := pCodigo;
    fdqrySelSubGrupoSEL_NOME.AsString  := pDescricao;
  fdmSelSubGrupo.Post;
  fdmSelSubGrupo.Refresh;
  fdmSelSubGrupo.Last;
  edtCodEscSubGrupo.Clear;
  edtNomeEscSubGrupo.Clear;
end;

function TfrmRelProdutoComposicao.MontaSqlSelecaoGrupo: string;
var
  vSql: string;
begin
  vSql := EmptyStr;
  if (fdmSelGrupo.RecordCount > 0) then
  begin
    fdmSelGrupo.First;
    vSql := 'and (';
    while not(fdmSelGrupo.Eof) do
    begin
      vSql := vSql + '(tb_produto.prd_grupo = ' + fdqrySelGrupoSEL_CODIGO.AsString + ')';
      fdmSelGrupo.Next;
      if not(fdmSelGrupo.Eof) then
        vSql := vSql + ' or ';
    end;
    vSql := vSql + ')';
  end;
  Result := vSql;
end;

function TfrmRelProdutoComposicao.MontaSqlSelecaoSubGrupo: string;
var
  vSql: string;
begin
  vSql := EmptyStr;
  if (fdmSelSubGrupo.RecordCount > 0) then
  begin
    fdmSelSubGrupo.First;
    vSql := 'and (';
    while not(fdmSelSubGrupo.Eof) do
    begin
      vSql := vSql + '(tb_produto.prd_subgrupo = ' + fdqrySelSubGrupoSEL_CODIGO.AsString + ')';
      fdmSelSubGrupo.Next;
      if not(fdmSelSubGrupo.Eof) then
        vSql := vSql + ' or ';
    end;
    vSql := vSql + ')';
  end;
  Result := vSql;
end;

procedure TfrmRelProdutoComposicao.PreencherFiltros;
begin
  vStatus          := EmptyStr;
  vGrupo           := EmptyStr;
  vSubGrupo        := EmptyStr;
  vProduto         := EmptyStr;

  case cbbStatus.ItemIndex of
    0 : vStatus := EmptyStr;
    1 : vStatus := 'A';
    2 : vStatus := 'I';
  end;

  vTitulo := 'Status: ' + cbbStatus.Text;

  if (edtProduto.Text <> EmptyStr) then
    vProduto := edtProduto.Text;

  if (edtCodigoGrupo.Text <> EmptyStr) then
  begin
    vGrupo := edtCodigoGrupo.Text;
    vTitulo := vTitulo + ' \ Grupo: ' + edtDescricaoGrupo.Text;
  end;

  if (edtCodigoGrupo.Text <> EmptyStr) then
  begin
    vGrupo := ' and (tb_produto.prd_grupo = ' + edtCodigoGrupo.Text + ')';
    PreparaTabelaSelecaoGrupo;
  end
  else
  begin
    if (fdmSelGrupo.RecordCount > 0) then
      vGrupo := MontaSqlSelecaoGrupo
  end;

  if (edtCodigoSubGrupo.Text <> EmptyStr) then
  begin
    vSubGrupo := ' and (tb_produto.prd_subgrupo = ' + edtCodigoSubGrupo.Text + ')';
    PreparaTabelaSelecaoSubGrupo;
  end
  else
  begin
    if (fdmSelSubGrupo.RecordCount > 0) then
      vSubGrupo := MontaSqlSelecaoSubGrupo
  end;
end;

procedure TfrmRelProdutoComposicao.PreparaTabelaSelecaoGrupo;
begin
  fdmSelGrupo.Close;
  fdmSelGrupo.Open;
  fdmSelGrupo.EmptyDataSet;
end;

procedure TfrmRelProdutoComposicao.PreparaTabelaSelecaoSubGrupo;
begin
  fdmSelSubGrupo.Close;
  fdmSelSubGrupo.Open;
  fdmSelSubGrupo.EmptyDataSet;
end;

function TfrmRelProdutoComposicao.VerificaSeExisteGrupo(
  pGrupo: integer): Boolean;
begin
  Result := False;
  If fdmSelGrupo.Locate('SEL_CODIGO', VarArrayOf([pGrupo]), []) then
  begin
    Result := True;
  end;
end;

function TfrmRelProdutoComposicao.VerificaSeExisteSubGrupo(
  pSubGrupo: integer): Boolean;
begin
  Result := False;
  If fdmSelSubGrupo.Locate('SEL_CODIGO', VarArrayOf([pSubGrupo]), []) then
  begin
    Result := True;
  end;
end;

end.
