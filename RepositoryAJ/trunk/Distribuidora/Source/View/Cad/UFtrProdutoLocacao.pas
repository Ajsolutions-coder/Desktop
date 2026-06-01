unit UFtrProdutoLocacao;

interface

uses
  System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.StdCtrls,
  Vcl.ExtCtrls,
  cxEdit, cxTextEdit,

  JvCombobox, Vcl.Mask, JvToolEdit, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, JvExMask, JvExStdCtrls, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons,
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
  dxSkinXmas2008Blue, UCadProduto, Vcl.Menus, cxButtons, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, cxCheckBox, dxSkinWXI, dxUIAClasses;

type
  TFrmFtrProdutoLocacao = class(TFrmManPadrao)
    pnlDiversos: TPanel;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    pnlData: TPanel;
    pnlGrupo: TPanel;
    grpGrupo: TGroupBox;
    edtCodigoGrupo: TJvComboEdit;
    edtDescricaoGrupo: TcxTextEdit;
    grpCodigoProduto: TGroupBox;
    edtCodigo: TcxTextEdit;
    pnlFornecedor: TPanel;
    GroupBox1: TGroupBox;
    edtCodigoFornecedor: TJvComboEdit;
    edtNomefornecedor: TcxTextEdit;
    chkMostrarInativos: TcxCheckBox;
    grpMarca: TGroupBox;
    edtCodigoMarca: TJvComboEdit;
    edtDescricaoMarca: TcxTextEdit;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure edtCodigoMarcaButtonClick(Sender: TObject);
    procedure edtCodigoGrupoButtonClick(Sender: TObject);
    procedure edtCodigoMarcaExit(Sender: TObject);
    procedure edtCodigoGrupoExit(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros();
    procedure CarregarDadosGrupo;
    procedure CarregarDadosMarca;
  public
    { Public declarations }
  end;

var
  FrmFtrProdutoLocacao: TFrmFtrProdutoLocacao;
  vCodigo, vStatus, vGrupo, vSubGrupo, vMarca, vTipoProduto, vChassi, vFornecedor: string;
  vDataInicial, vDataFinal: TDate;

implementation

{$R *.dfm}

uses UDMProdMarca, UDMProdSubGrupo, UDMProdGrupo, UClassProdMarca,
  UClassProdSubGrupo, UClassProdGrupo, UntPesquisar, UClassProduto,
  UClassGlobal, UDMFornecedor, UClassFornecedor;

procedure TFrmFtrProdutoLocacao.btnCancelarClick(Sender: TObject);
begin
  inherited;
  UClassProdGrupo.FecharQueryLista;
  UClassProdSubGrupo.FecharQueryLista;
  UClassProdMarca.FecharQueryLista;
  Self.Close;
end;

procedure TFrmFtrProdutoLocacao.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    PreencherFiltros();

    UClassProduto.FiltrarQueryProduto(vCodigo,
                                      vStatus,
                                      vGrupo,
                                      vSubGrupo,
                                      vMarca,
                                      vTipoProduto,
                                      vChassi,
                                      vFornecedor,
                                      chkMostrarInativos.Checked,
                                      vDataInicial,
                                      vDataFinal);


    Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrProdutoLocacao.edtCodigoGrupoButtonClick(Sender: TObject);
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

procedure TFrmFtrProdutoLocacao.edtCodigoGrupoExit(Sender: TObject);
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

procedure TFrmFtrProdutoLocacao.edtCodigoMarcaButtonClick(Sender: TObject);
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

procedure TFrmFtrProdutoLocacao.edtCodigoMarcaExit(Sender: TObject);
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

procedure TFrmFtrProdutoLocacao.FormShow(Sender: TObject);
begin
  inherited;
  cbbStatus.SetFocus;
  // Abrir Query Lista Grupo para Lookup
  UClassProdGrupo.AbrirQueryLista;
  // Abrir Query Lista SubGrupo para Lookup
  UClassProdSubGrupo.AbrirQueryLista;
  // Abrir Query Lista Marca para Lookup
  UClassProdMarca.AbrirQueryLista;
end;

procedure TFrmFtrProdutoLocacao.PreencherFiltros;
begin
  vStatus          := EmptyStr;
  vCodigo          := EmptyStr;
  vGrupo           := EmptyStr;
  vSubGrupo        := EmptyStr;
  vMarca           := EmptyStr;
  vTipoProduto     := EmptyStr;
  vChassi          := EmptyStr;
  vFornecedor      := EmptyStr;

  vCodigo      := edtCodigo.Text;

  case cbbStatus.ItemIndex of
    0 : vStatus := EmptyStr;
    1 : vStatus := 'A';
    2 : vStatus := 'P';
    3 : vStatus := 'L';
    4 : vStatus := 'I';
  end;

  if (edtCodigoGrupo.Text <> EmptyStr) then
    vGrupo := edtCodigoGrupo.Text;

  if (edtCodigoMarca.Text <> EmptyStr) then
    vMarca := edtCodigoMarca.Text;

  vChassi := EmptyStr;
end;

procedure TFrmFtrProdutoLocacao.CarregarDadosGrupo;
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

procedure TFrmFtrProdutoLocacao.CarregarDadosMarca;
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

end.
