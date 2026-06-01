unit UFtrProduto;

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
  TFrmFtrProduto = class(TFrmManPadrao)
    pnlDiversos: TPanel;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    pnlData: TPanel;
    grpMarca: TGroupBox;
    edtCodigoMarca: TJvComboEdit;
    edtDescricaoMarca: TcxTextEdit;
    pnlGrupo: TPanel;
    grpGrupo: TGroupBox;
    edtCodigoGrupo: TJvComboEdit;
    edtDescricaoGrupo: TcxTextEdit;
    grpSubGrupo: TGroupBox;
    edtCodigoSubGrupo: TJvComboEdit;
    edtDescricaoSubGrupo: TcxTextEdit;
    grpTipoProduto: TGroupBox;
    cbbTipoProduto: TJvComboBox;
    grpCodigoProduto: TGroupBox;
    edtCodigo: TcxTextEdit;
    grpPeriodo: TGroupBox;
    lbl3: TLabel;
    lbl4: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    pnlFornecedor: TPanel;
    GroupBox1: TGroupBox;
    edtCodigoFornecedor: TJvComboEdit;
    edtNomefornecedor: TcxTextEdit;
    chkMostrarInativos: TcxCheckBox;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure edtCodigoMarcaButtonClick(Sender: TObject);
    procedure edtCodigoGrupoButtonClick(Sender: TObject);
    procedure edtCodigoSubGrupoButtonClick(Sender: TObject);
    procedure edtCodigoMarcaExit(Sender: TObject);
    procedure edtCodigoGrupoExit(Sender: TObject);
    procedure edtCodigoSubGrupoExit(Sender: TObject);
    procedure edtCodigoFornecedorButtonClick(Sender: TObject);
    procedure edtCodigoFornecedorExit(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros();
    procedure CarregarDadosGrupo;
    procedure CarregarDadosMarca;
    procedure CarregarDadosSubGrupo;
    procedure CarregarDadosFornecedor;
  public
    { Public declarations }
  end;

var
  FrmFtrProduto: TFrmFtrProduto;
  vCodigo, vStatus, vGrupo, vSubGrupo, vMarca, vTipoProduto, vChassi, vFornecedor: string;
  vDataInicial, vDataFinal: TDate;

implementation

{$R *.dfm}

uses UDMProdMarca, UDMProdSubGrupo, UDMProdGrupo, UClassProdMarca,
  UClassProdSubGrupo, UClassProdGrupo, UntPesquisar, UClassProduto,
  UClassGlobal, UDMFornecedor, UClassFornecedor;

procedure TFrmFtrProduto.btnCancelarClick(Sender: TObject);
begin
  inherited;
  UClassProdGrupo.FecharQueryLista;
  UClassProdSubGrupo.FecharQueryLista;
  UClassProdMarca.FecharQueryLista;
  Self.Close;
end;

procedure TFrmFtrProduto.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    PreencherFiltros();
//    if (vDataFinal <= 0) then
//    begin
//      edtDataFinal.SetFocus;
//      raise Exception.Create('Data Final não informada - VERIFIQUE!!!');
//    end;
//
//    if (vDataInicial > vDataFinal) then
//    begin
//      edtDataFinal.SetFocus;
//      raise Exception.Create('Data Final não pode ser menor que a Data Inicial - VERIFIQUE!!!');
//    end;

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

procedure TFrmFtrProduto.edtCodigoFornecedorButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassFornecedor.RetornaQueryPesquisa, 800, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Fornecedores';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoFornecedor.Text := UClassFornecedor.RetornaQueryPesquisa.FieldByName('FOR_ID').AsString;
        CarregarDadosFornecedor;
      end;
    finally
      FrmPesquisar.Release;
      UClassFornecedor.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
       MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;

end;

procedure TFrmFtrProduto.edtCodigoFornecedorExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosFornecedor;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrProduto.edtCodigoGrupoButtonClick(Sender: TObject);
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

procedure TFrmFtrProduto.edtCodigoGrupoExit(Sender: TObject);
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

procedure TFrmFtrProduto.edtCodigoMarcaButtonClick(Sender: TObject);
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

procedure TFrmFtrProduto.edtCodigoMarcaExit(Sender: TObject);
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

procedure TFrmFtrProduto.edtCodigoSubGrupoButtonClick(Sender: TObject);
begin
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMProdSubGrupo.fdqryLISTA_SUB_GRUPO, 688, 400);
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

procedure TFrmFtrProduto.edtCodigoSubGrupoExit(Sender: TObject);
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

procedure TFrmFtrProduto.FormShow(Sender: TObject);
begin
  inherited;
  cbbStatus.SetFocus;
  // Abrir Query Lista Grupo para Lookup
  UClassProdGrupo.AbrirQueryLista;
  // Abrir Query Lista SubGrupo para Lookup
  UClassProdSubGrupo.AbrirQueryLista;
  // Abrir Query Lista Marca para Lookup
  UClassProdMarca.AbrirQueryLista;

  if (TGlobal.GetInstance.EmpTipoEmpresa = 'B') then
  begin
    Self.Height := 444;
    pnlFornecedor.Visible := True;
  end;
end;

procedure TFrmFtrProduto.PreencherFiltros;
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

  if (edtCodigoSubGrupo.Text <> EmptyStr) then
    vSubGrupo := edtCodigoSubGrupo.Text;

  if (edtCodigoMarca.Text <> EmptyStr) then
    vMarca := edtCodigoMarca.Text;

  if (edtCodigoFornecedor.Text <> EmptyStr) then
    vFornecedor := edtCodigoFornecedor.Text;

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

  vChassi := EmptyStr;

  vDataInicial := edtDataInicial.Date;
  vDataFinal   := edtDataFinal.Date;
end;

procedure TFrmFtrProduto.CarregarDadosFornecedor;
var
  vFornecedor: TFornecedor;
begin
  if (edtCodigoFornecedor.Text = EmptyStr) then
  begin
    edtNomeFornecedor.Clear;
    Exit;
  end;
  vFornecedor := UClassFornecedor.RetornarDadosFornecedor(StrToIntDef(edtCodigoFornecedor.Text, 0));
  try
    edtNomeFornecedor.Text := vFornecedor.ForRSocialNome;
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vFornecedor.ForId = 0) then
      begin
        edtCodigoFornecedor.Clear;
        edtCodigoFornecedor.SetFocus;
        raise Exception.Create('Fornecedor informado não Existe');
      end;
      if (vFornecedor.ForStatus = 'I') then
      begin
        edtCodigoFornecedor.Clear;
        edtNomeFornecedor.Clear;
        edtCodigoFornecedor.SetFocus;
        raise Exception.Create('Fornecedor INATIVO não pode ser informado no Pagamento.');
      end;
    end;
  finally
    FreeAndNil(vFornecedor);
  end;
end;

procedure TFrmFtrProduto.CarregarDadosGrupo;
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

procedure TFrmFtrProduto.CarregarDadosMarca;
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

procedure TFrmFtrProduto.CarregarDadosSubGrupo;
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

end.
