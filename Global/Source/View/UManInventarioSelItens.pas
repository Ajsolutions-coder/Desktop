unit UManInventarioSelItens;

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
  cxImageComboBox, cxCalc, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridCustomView, cxGrid, Vcl.StdCtrls, JvToolEdit,
  cxTextEdit, Vcl.Mask, JvExMask, cxClasses, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls, JvExStdCtrls,
  JvCombobox, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmManInventarioSelItens = class(TFrmManPadrao)
    pnlCabecalho: TPanel;
    btnFiltrar: TBitBtn;
    grpMarcar: TGroupBox;
    btnDesmarcar: TBitBtn;
    btnMarcar: TBitBtn;
    cxgrdInventario: TcxGrid;
    cxgrdInventarioDBTableView1: TcxGridDBTableView;
    cxgrdInventarioItens: TcxGridLevel;
    cxgrdInventarioDBTableView1PRD_ID: TcxGridDBColumn;
    cxgrdInventarioDBTableView1PRD_STATUS: TcxGridDBColumn;
    cxgrdInventarioDBTableView1PRD_TIPO_PRODUTO: TcxGridDBColumn;
    cxgrdInventarioDBTableView1PRD_COD_BARRAS: TcxGridDBColumn;
    cxgrdInventarioDBTableView1PRD_DESCRICAO: TcxGridDBColumn;
    cxgrdInventarioDBTableView1PRD_PRECO_CUSTO: TcxGridDBColumn;
    cxgrdInventarioDBTableView1PRD_PRECO_VENDA: TcxGridDBColumn;
    cxgrdInventarioDBTableView1PRD_SELECIONADO: TcxGridDBColumn;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    grpGrupo: TGroupBox;
    edtCodGrupo: TJvComboEdit;
    edtDescricaoGrupo: TcxTextEdit;
    grpMarca: TGroupBox;
    edtCodMarca: TJvComboEdit;
    edtDescricaoMarca: TcxTextEdit;
    grpEstoque: TGroupBox;
    edtDataEstoque: TJvDateEdit;
    cxgrdInventarioDBTableView1PRD_UN_VENDA: TcxGridDBColumn;
    cxgrdInventarioDBTableView1PRD_ESTOQUE: TcxGridDBColumn;
    grpPosicao: TGroupBox;
    cbbPosicaoEstoque: TJvComboBox;
    gridItensDBTableViewInventarioDBTableView1PRD_CUSTO_PRATELEIRA: TcxGridDBColumn;
    gridItensDBTableViewInventarioDBTableView1PRD_PRECO_CUSTO_SP: TcxGridDBColumn;
    gridItensDBTableViewInventarioDBTableView1PSGR_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnPRD_CUSTO_MEDIO: TcxGridDBColumn;
    fdmSelecao: TFDMemTable;
    fdqrySelecaoSEL_CODIGO: TIntegerField;
    fdqrySelecaoSEL_NOME: TStringField;
    fdqrySelecaoSEL_CONTATO: TStringField;
    dsSelecao: TDataSource;
    grpSelecao: TGroupBox;
    cbbEscolhaTipoProduto: TJvComboBox;
    btnIncluirRegistro: TBitBtn;
    btnExcluirRegistro: TBitBtn;
    btnLimpar: TBitBtn;
    cxgrdCadastro: TcxGrid;
    cxgrdbtblvwCadastroDBTableView1: TcxGridDBTableView;
    cxgrdbclmnItensDBTableView1ItensDBTableViewCadastroDBTableView1SEL_NOME: TcxGridDBColumn;
    cxgrdlvlCadastroLevel1: TcxGridLevel;
    procedure FormShow(Sender: TObject);
    procedure edtCodGrupoButtonClick(Sender: TObject);
    procedure edtCodGrupoExit(Sender: TObject);
    procedure edtCodMarcaButtonClick(Sender: TObject);
    procedure edtCodMarcaExit(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnDesmarcarClick(Sender: TObject);
    procedure btnMarcarClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnIncluirRegistroClick(Sender: TObject);
    procedure btnLimparClick(Sender: TObject);
    procedure btnExcluirRegistroClick(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros();
    procedure CarregarDadosGrupo;
    procedure CarregarDadosMarca;

    procedure PreparaTabelaSelecao();
    procedure InserirTabelaSelecao(pDescricao: string);
    procedure FecharTabelaSelecao();
    function MontaSqlSelecao(): string;
    function VerificaSeExisteProduto(pDescricao: string): Boolean;

  public
    { Public declarations }
  end;

var
  frmManInventarioSelItens: TfrmManInventarioSelItens;
  vSqlPadrao, vStatus, vQualEstoque, vPosicao, vTipoProduto: string;
  vGrupo, vMarca: Integer;
  vEstoque: TDate;

implementation

uses
  UDMInventario, UClassInventario, UntPesquisar, UDMProdGrupo, UClassProdGrupo, UClassGlobal, UDMProdMarca, UClassProdMarca, UDMBase;

{$R *.dfm}

procedure TfrmManInventarioSelItens.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmManInventarioSelItens.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    // Incluir os registros selecionados
    if (DMInventario.fdqrySEL_PRODUTO.Active) then
    begin
      UClassInventario.IncluirInventarioItem();
      // Desmarca os produtos
      UClassInventario.MarcarProdutos('N');
    end;
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMInventario.fdqrySEL_PRODUTO), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TfrmManInventarioSelItens.btnDesmarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassInventario.MarcarProdutos('N');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManInventarioSelItens.btnExcluirRegistroClick(Sender: TObject);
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

procedure TfrmManInventarioSelItens.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  // Validar Data
  try
    PreencherFiltros;
    if (edtDataEstoque.Date = 0) then
    begin
      raise Exception.Create('A Data do Estoque do dia não pode ser vazio.');
      edtDataEstoque.SetFocus;
    end;
    UClassInventario.FiltrarQuerySelecionarProdutos(vStatus,
                                                    vQualEstoque,
                                                    vPosicao,
                                                    ParametroAbertura.pString02,
                                                    vTipoProduto,
                                                    vGrupo,
                                                    vMarca,
                                                    vEstoque);
    UClassInventario.MarcarProdutos('N');
    DMInventario.fdqrySEL_PRODUTO.Refresh;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMInventario.fdqrySEL_PRODUTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManInventarioSelItens.btnIncluirRegistroClick(Sender: TObject);
begin
  inherited;
  if not VerificaSeExisteProduto(cbbEscolhaTipoProduto.Text) then
  begin
    InserirTabelaSelecao(Trim(cbbEscolhaTipoProduto.Text));
    cbbEscolhaTipoProduto.ItemIndex := -1;
  end;
  cbbEscolhaTipoProduto.SetFocus;
end;

procedure TfrmManInventarioSelItens.btnLimparClick(Sender: TObject);
begin
  inherited;
  PreparaTabelaSelecao;
  fdmSelecao.Refresh;
  cbbEscolhaTipoProduto.SetFocus;
end;

procedure TfrmManInventarioSelItens.btnMarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassInventario.MarcarProdutos('S');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManInventarioSelItens.CarregarDadosGrupo;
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

procedure TfrmManInventarioSelItens.CarregarDadosMarca;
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

procedure TfrmManInventarioSelItens.edtCodGrupoButtonClick(Sender: TObject);
begin
  inherited;
  try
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
  end;
end;

procedure TfrmManInventarioSelItens.edtCodGrupoExit(Sender: TObject);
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

procedure TfrmManInventarioSelItens.edtCodMarcaButtonClick(Sender: TObject);
begin
  inherited;
  try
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
  end;
end;

procedure TfrmManInventarioSelItens.edtCodMarcaExit(Sender: TObject);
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

procedure TfrmManInventarioSelItens.FecharTabelaSelecao;
begin

end;

procedure TfrmManInventarioSelItens.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  // Limpar Seleção dos documentos
  UClassInventario.MarcarProdutos('N');
  // Fechar Query Selecionar Produtos
  UClassInventario.FecharQuerySelecionarProdutos();
  DMInventario.fdqrySEL_PRODUTO.SQL.Text := vSqlPadrao;
  cxgrdInventarioDBTableView1.DataController.Filter.AutoDataSetFilter := False;
end;

procedure TfrmManInventarioSelItens.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if ((Key = VK_F1) and (btnFiltrar.Enabled)) then
  begin
    btnFiltrarClick(Sender);
    Exit;
  end
end;

procedure TfrmManInventarioSelItens.FormShow(Sender: TObject);
begin
  inherited;
  // Abrir Query Selecionar Recebimentos
  cxgrdInventarioDBTableView1.DataController.Filter.AutoDataSetFilter := True;
  // Guarda sql
  vSqlPadrao := DMInventario.fdqrySEL_PRODUTO.SQL.Text;
  // Abrir Query Lista Grupo para Lookup
  UClassProdGrupo.AbrirQueryLista;
  // Abrir Query Lista Marca para Lookup
  UClassProdMarca.AbrirQueryLista;
  // Desmarca os produtos
  UClassInventario.MarcarProdutos('N');
  // Preencher data posição
  edtDataEstoque.Date := ParametroAbertura.pData01;
  //Prepara selecao
  PreparaTabelaSelecao;

  cbbStatus.SetFocus;
end;

procedure TfrmManInventarioSelItens.InserirTabelaSelecao(pDescricao: string);
var
  vPegaTipo: string;
begin

  case (cbbEscolhaTipoProduto.ItemIndex) of
    0 : vPegaTipo := 'N';
    1 : vPegaTipo := 'B';
    2 : vPegaTipo := 'G';
    3 : vPegaTipo := 'V';
    4 : vPegaTipo := 'S';
    5 : vPegaTipo := 'M';
    6 : vPegaTipo := 'U';
    7 : vPegaTipo := 'P';
  end;

  if cbbEscolhaTipoProduto.ItemIndex <> -1 then
  begin
    fdmSelecao.Insert;
      fdqrySelecaoSEL_CODIGO.AsInteger := 0;
      fdqrySelecaoSEL_NOME.AsString  := pDescricao;
      fdqrySelecaoSEL_CONTATO.AsString  := vPegaTipo;
    fdmSelecao.Post;
    fdmSelecao.Refresh;
    fdmSelecao.Last;
  end;
  cbbEscolhaTipoProduto.ItemIndex := -1;

end;

function TfrmManInventarioSelItens.MontaSqlSelecao: string;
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
      vSql := vSql + '(tb_produto.prd_tipo_produto = ' + QuotedStr(fdqrySelecaoSEL_CONTATO.AsString) + ')';
      fdmSelecao.Next;
      if not(fdmSelecao.Eof) then
        vSql := vSql + ' or ';
    end;
    vSql := vSql + ')';
  end;
  Result := vSql;
end;

procedure TfrmManInventarioSelItens.PreencherFiltros;
begin
  vStatus      := EmptyStr;
  vQualEstoque := EmptyStr;
  vGrupo       := 0;
  vMarca       := 0;
  vEstoque     := 0;

  case cbbStatus.ItemIndex of
    0 : vStatus := EmptyStr;
    1 : vStatus := 'A';
    2 : vStatus := 'I';
  end;

  vQualEstoque := ParametroAbertura.pString01;

  if (edtCodGrupo.Text <> EmptyStr) then
    vGrupo   := StrToInt(edtCodGrupo.Text);

  if (edtCodMarca.Text <> EmptyStr) then
    vMarca   := StrToInt(edtCodMarca.Text);

  vEstoque := edtDataEstoque.Date;

  case cbbPosicaoEstoque.ItemIndex of
    0 : vPosicao := EmptyStr;
    1 : vPosicao := 'P';
    2 : vPosicao := 'Z';
    3 : vPosicao := 'N';
  end;

  vTipoProduto := MontaSqlSelecao;
end;

procedure TfrmManInventarioSelItens.PreparaTabelaSelecao;
begin
  fdmSelecao.Close;
  fdmSelecao.Open;
  fdmSelecao.EmptyDataSet;
end;

function TfrmManInventarioSelItens.VerificaSeExisteProduto(pDescricao: string): Boolean;
begin
  Result := False;

  If fdmSelecao.Locate('SEL_NOME', pDescricao, []) then
  begin
    Result := True;
  end;
end;

end.
