unit URelProdutoSemVenda;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.Buttons, Vcl.ExtCtrls, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, JvExStdCtrls, JvCombobox,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, Vcl.Mask, JvExMask, JvToolEdit, System.DateUtils,
  frxClass, frxDBSet, frxExportCSV, dxSkinMetropolis, dxSkinMetropolisDark,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, frxExportBaseDialog;

type
  TfrmRelProdutoSemVenda = class(TFrmRelPadrao)
    pnlDiversos: TPanel;
    grpPeriodo: TGroupBox;
    lbl2: TLabel;
    Label1: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    pnlMarca: TPanel;
    grpTipo: TGroupBox;
    cbbTipo: TJvComboBox;
    pnlGrupo: TPanel;
    grpMarca: TGroupBox;
    edtCodigoMarca: TJvComboEdit;
    grpGrupo: TGroupBox;
    edtCodigoGrupo: TJvComboEdit;
    frxdbdtstProdutoSemVenda: TfrxDBDataset;
    frxrprtProdutosSemVenda: TfrxReport;
    edtDescricaoGrupo: TcxTextEdit;
    edtDescricaoMarca: TcxTextEdit;
    frxCSVExport: TfrxCSVExport;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    procedure FormShow(Sender: TObject);
    procedure edtCodigoGrupoExit(Sender: TObject);
    procedure edtCodigoMarcaExit(Sender: TObject);
    procedure edtCodigoMarcaButtonClick(Sender: TObject);
    procedure edtCodigoGrupoButtonClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
    procedure PreencherFiltros();
    procedure GerarRelatorio();
    procedure CarregarDadosGrupo;
    procedure CarregarDadosMarca;

  public
    { Public declarations }
  end;

var
  frmRelProdutoSemVenda: TfrmRelProdutoSemVenda;
  vTitulo, vStatus, vGrupo, vMarca, vEstoque, vTipo: string;
  vDataIncial, vDataFinal: TDate;

implementation

{$R *.dfm}

uses UClassGlobal, UntPesquisar, UDMProdMarca, UDMProdGrupo, UClassProdGrupo,
  UClassProdMarca, UClassProduto, UDMProduto;

procedure TfrmRelProdutoSemVenda.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  // Preencher filtros
  PreencherFiltros;
  UClassProduto.AbrirQueryRelProdutoSemVenda(vStatus, vMarca, vGrupo, vEstoque, vTipo, vDataIncial, vDataFinal);
  try
    // Abrir Relatorio
    if (DMProduto.fdqryREL_SEM_MOVIMENTACAO.RecordCount > 0) then
      GerarRelatorio
    else
      MessageDlg('Nenhum registro encontrado.', mtError, [mbOK], 0);
  finally
    UClassProduto.FecharQueryRelProdutoSemVenda;
  end;
end;

procedure TfrmRelProdutoSemVenda.CarregarDadosGrupo;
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

procedure TfrmRelProdutoSemVenda.CarregarDadosMarca;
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

procedure TfrmRelProdutoSemVenda.edtCodigoGrupoButtonClick(Sender: TObject);
begin
  inherited;
  try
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
  end;
end;

procedure TfrmRelProdutoSemVenda.edtCodigoGrupoExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosGrupo();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelProdutoSemVenda.edtCodigoMarcaButtonClick(Sender: TObject);
begin
  inherited;
  try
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
  end;
end;

procedure TfrmRelProdutoSemVenda.edtCodigoMarcaExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosMarca();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelProdutoSemVenda.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassProdGrupo.FecharQueryLista;
  UClassProdMarca.FecharQueryLista;
end;

procedure TfrmRelProdutoSemVenda.FormShow(Sender: TObject);
begin
  inherited;
  // Preencher Data Inicial e Final com Primeiro e ultimo dia do mes
  edtDataInicial.Date := StartOfTheMonth(getNow);
  edtDataFinal.Date := EndOfTheMonth(getNow);
  tsConfRDPrint.TabVisible := False;
  cbbStatus.SetFocus;
  // Abrir Query Lista Grupo para Lookup
  UClassProdGrupo.AbrirQueryLista;
  // Abrir Query Lista Marca para Lookup
  UClassProdMarca.AbrirQueryLista;
end;

procedure TfrmRelProdutoSemVenda.GerarRelatorio;
begin
  try
   frxrprtProdutosSemVenda.variables['vTituloRelatorio'] := QuotedStr('Listagem de Produtos Sem Movimentação');
   frxrprtProdutosSemVenda.variables['vDescFiltros']     := QuotedStr(vTitulo);
   frxrprtProdutosSemVenda.variables['vNomeEmpresa']     := QuotedStr(TGlobal.GetInstance.EmpFantasia);
   frxrprtProdutosSemVenda.ShowReport();
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;
end;

procedure TfrmRelProdutoSemVenda.PreencherFiltros;
begin
  vTitulo     := EmptyStr;
  vStatus     := EmptyStr;
  vGrupo      := EmptyStr;
  vMarca      := EmptyStr;
  vTipo       := EmptyStr;
  vEstoque    := EmptyStr;
  vDataIncial := 0;
  vDataFinal  := 0;

  vDataIncial := edtDataInicial.Date;
  vDataFinal  := edtDataFinal.Date;

  vTitulo := 'Período: ' + edtDataInicial.Text + ' até ' + edtDataFinal.Text;

  case cbbStatus.ItemIndex of
    1 : begin vStatus := 'A'; end;
    2 : begin vStatus := 'I'; end;
  end;

  vTitulo := vTitulo + ' \\ Status: ' + cbbStatus.Text;

  if (edtCodigoMarca.Text <> EmptyStr) then
  begin
    vMarca  := edtCodigoMarca.Text;
    vTitulo := vTitulo + ' \\ Marca: ' + edtDescricaoMarca.Text;
  end;

  if (edtCodigoGrupo.Text <> EmptyStr) then
  begin
    vGrupo  := edtCodigoGrupo.Text;
    vTitulo := vTitulo + ' \\ Grupo: ' + edtDescricaoGrupo.Text;
  end;

  case cbbTipo.ItemIndex of
    1 : begin vTipo := 'E'; end;
    2 : begin vTipo := 'S'; end;
  end;
end;

end.
