unit UManProdutoSelecionar;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData,
  cxCheckBox, cxImageComboBox, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridCustomView, cxGrid, JvToolEdit,
  cxTextEdit, Vcl.StdCtrls, Vcl.Mask, JvExMask, JvExStdCtrls, JvCombobox,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, UClassProdGrupo, UClassProdMarca, UClassNCM, UDMProduto,
  UntPesquisar, UDMProdGrupo, UClassGlobal, UDMProdMarca, UClassProduto,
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
  dxSkinXmas2008Blue, dxSkinscxPCPainter, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinWXI, dxUIAClasses, Vcl.Menus, dxDateRanges,
  dxScrollbarAnnotations, cxButtons;

type
  TFrmManProdutoSelecionar = class(TFrmManPadrao)
    pnl1: TPanel;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    grpTipoProduto: TGroupBox;
    cbbTipoProduto: TJvComboBox;
    grpGrupo: TGroupBox;
    edtCodigoGrupo: TJvComboEdit;
    edtDescricaoGrupo: TcxTextEdit;
    grpData: TGroupBox;
    edtDataMov: TJvDateEdit;
    grpMarca: TGroupBox;
    edtCodigoMarca: TJvComboEdit;
    edtDescricaoMarca: TcxTextEdit;
    btnFiltrar: TBitBtn;
    grpMarcar: TGroupBox;
    btnDesmarcar: TBitBtn;
    btnMarcar: TBitBtn;
    grpNCM: TGroupBox;
    edtNCM: TJvComboEdit;
    cxgrdCadastro: TcxGrid;
    cxgrdCadastroDBTableView1: TcxGridDBTableView;
    cxgrdCadastroDBTableView1PRD_SELECIONADO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_STATUS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PRD_TIPO_PRODUTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_COD_BARRAS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_PRECO_CUSTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_PRECO_VENDA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_LUCRO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_NCM: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRDT_ICMS_CST: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRDT_ICMS_CSOSN: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PRDT_CEST: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRDT_ICMS_ALIQ: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRDT_FCP_ALIQ: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRDT_FCP_ST_ALIQ: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRDT_GRUPO_TRIB: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_GRUPO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PGRU_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_SUBGRUPO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_MARCA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PMAR_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_UN_COMPRA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_UN_VENDA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_PESO_LIQUIDO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_PESO_BRUTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_ESTOQUE_MINIMO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PRD_LIGACAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PLIG_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRDT_TRIBUTACAO_ECF: TcxGridDBColumn;
    cxgrdCadastroLevel1: TcxGridLevel;
    procedure edtCodigoGrupoButtonClick(Sender: TObject);
    procedure edtCodigoGrupoExit(Sender: TObject);
    procedure edtCodigoMarcaButtonClick(Sender: TObject);
    procedure edtCodigoMarcaExit(Sender: TObject);
    procedure edtNCMButtonClick(Sender: TObject);
    procedure edtNCMExit(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnMarcarClick(Sender: TObject);
    procedure btnDesmarcarClick(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros;
    procedure CarregarDadosGrupo;
    procedure CarregarDadosMarca;
    procedure CarregarDadosNCM();
  public
    { Public declarations }
  end;

var
  FrmManProdutoSelecionar: TFrmManProdutoSelecionar;
  vStatus, vTipoProduto, vGrupo, vMarca, vNCM: string;
  vData: TDate;

implementation

{$R *.dfm}

{ TFrmManPadrao1 }

procedure TFrmManProdutoSelecionar.btnCancelarClick(Sender: TObject);
begin
  inherited;
  ModalResult := mrCancel;
end;

procedure TFrmManProdutoSelecionar.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  ModalResult := mrOk;
end;

procedure TFrmManProdutoSelecionar.btnDesmarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassProduto.AlterarSelecaoProdutos('N');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProdutoSelecionar.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  try
    PreencherFiltros;
    UClassProduto.DesmarcarTodos(DMProduto.fdtrnsProduto);
    UClassProduto.AbrirQueryAlterarVarios(vStatus, vGrupo, EmptyStr, vMarca, vTipoProduto, vNCM, vData);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProdutoSelecionar.btnMarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassProduto.AlterarSelecaoProdutos('S');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProdutoSelecionar.CarregarDadosGrupo;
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

procedure TFrmManProdutoSelecionar.CarregarDadosMarca;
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

procedure TFrmManProdutoSelecionar.CarregarDadosNCM;
var
  vNCM: TNCM;
begin
  if (edtNcm.Text = EmptyStr) then
    Exit;
  vNCM := UClassNCM.RetornarDadosNCM(edtNCM.Text);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vNCM.NcmCodigo = EmptyStr) then
      begin
        edtNCM.Clear;
        edtNCM.SetFocus;
        raise Exception.Create('NCM informado não Existe');
      end;
    end;
  finally
    FreeAndNil(vNCM);
  end;
end;

procedure TFrmManProdutoSelecionar.edtCodigoGrupoButtonClick(Sender: TObject);
begin
  inherited;
  try
    UClassProdGrupo.AbrirQueryLista;
    FrmPesquisar := TFrmPesquisar.Create(Self, DMProdGrupo.fdqryLISTA_GRUPO, 740, 600);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Grupo de Produtos';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtCodigoGrupo.Text := DMProdGrupo.fdqryLISTA_GRUPOPGRU_ID.AsString;
      CarregarDadosGrupo;
      edtCodigoGrupo.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassProdGrupo.FecharQueryLista;
  end;
end;

procedure TFrmManProdutoSelecionar.edtCodigoGrupoExit(Sender: TObject);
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

procedure TFrmManProdutoSelecionar.edtCodigoMarcaButtonClick(Sender: TObject);
begin
  inherited;
  try
    UClassProdMarca.AbrirQueryLista;
    FrmPesquisar := TFrmPesquisar.Create(Self, DMProdMarca.fdqryLISTA_MARCA, 740, 600);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Marca de Produtos';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtCodigoMarca.Text := DMProdMarca.fdqryLISTA_MARCAPMAR_ID.AsString;
      CarregarDadosMarca;
      edtCodigoMarca.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassProdGrupo.FecharQueryLista;
  end;
end;

procedure TFrmManProdutoSelecionar.edtCodigoMarcaExit(Sender: TObject);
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

procedure TFrmManProdutoSelecionar.edtNCMButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassNCM.RetornarQueryPesquisa, 600, 400);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'NCM';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtNcm.Text := UClassNCM.RetornarQueryPesquisa.FieldByName('ncm_codigo').AsString;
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

procedure TFrmManProdutoSelecionar.edtNCMExit(Sender: TObject);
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

procedure TFrmManProdutoSelecionar.FormShow(Sender: TObject);
begin
  inherited;
  cxgrdCadastroDBTableView1.DataController.Filter.AutoDataSetFilter := True;
  btnFechar.Visible    := False;
  btnFechar.Left := 0;
  btnCancelar.Visible  := True;
  btnConfirmar.Visible := True;
end;

procedure TFrmManProdutoSelecionar.PreencherFiltros;
begin
    vStatus          := EmptyStr;
  vGrupo           := EmptyStr;
  vMarca           := EmptyStr;
  vTipoProduto     := EmptyStr;
  vNCM             := EmptyStr;

  case cbbStatus.ItemIndex of
    0 : vStatus := EmptyStr;
    1 : vStatus := 'A';
    2 : vStatus := 'I';
  end;

  if (edtCodigoGrupo.Text <> EmptyStr) then
    vGrupo := edtCodigoGrupo.Text;

  if (edtCodigoMarca.Text <> EmptyStr) then
    vMarca := edtCodigoMarca.Text;

  if (edtNcm.Text <> EmptyStr) then
    vNCM := edtNcm.Text;

  case cbbTipoProduto.ItemIndex of
    0 : vTipoProduto := EmptyStr;
    1 : vTipoProduto := 'N';
    2 : vTipoProduto := 'B';
    3 : vTipoProduto := 'G';
    4 : vTipoProduto := 'V';
    5 : vTipoProduto := 'S';
    6 : vTipoProduto := 'M';
    7 : vTipoProduto := 'U';
    8 : vTipoProduto := 'P';
  end;
  vNCM := edtNCM.Text;

  vData := edtDataMov.Date;
end;

end.
