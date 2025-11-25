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
  dxSkinXmas2008Blue, UCadProduto, System.IniFiles;

type
  TFrmFtrProduto = class(TFrmManPadrao)
    pnl1: TPanel;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    pnl2: TPanel;
    grpMarca: TGroupBox;
    edtCodigoMarca: TJvComboEdit;
    edtDescricaoMarca: TcxTextEdit;
    pnl3: TPanel;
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
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure edtCodigoMarcaButtonClick(Sender: TObject);
    procedure edtCodigoGrupoButtonClick(Sender: TObject);
    procedure edtCodigoSubGrupoButtonClick(Sender: TObject);
    procedure edtCodigoMarcaExit(Sender: TObject);
    procedure edtCodigoGrupoExit(Sender: TObject);
    procedure edtCodigoSubGrupoExit(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros();
    procedure CarregarDadosGrupo;
    procedure CarregarDadosMarca;
    procedure CarregarDadosSubGrupo;
    procedure SalvarConfigFiltro();
    procedure CarregarConfigFiltro();
  public
    { Public declarations }
  end;

var
  FrmFtrProduto: TFrmFtrProduto;
  vCodigo, vStatus, vGrupo, vSubGrupo, vMarca, vTipoProduto, vChassi: string;

implementation

{$R *.dfm}

uses UDMProdMarca, UDMProdSubGrupo, UDMProdGrupo, UClassProdMarca,
  UClassProdSubGrupo, UClassProdGrupo, UntPesquisar, UClassProduto,
  UClassGlobal;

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
    SalvarConfigFiltro();
    PreencherFiltros();
    UClassProduto.FiltrarQueryProduto(vCodigo, vStatus, vGrupo, vSubGrupo, vMarca, vTipoProduto, vChassi, FrmCadProduto.chkMostrarInativos.Checked);
    Close;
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
  CarregarConfigFiltro();
  cbbStatus.SetFocus;
  // Abrir Query Lista Grupo para Lookup
  UClassProdGrupo.AbrirQueryLista;
  // Abrir Query Lista SubGrupo para Lookup
  UClassProdSubGrupo.AbrirQueryLista;
  // Abrir Query Lista Marca para Lookup
  UClassProdMarca.AbrirQueryLista;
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
end;

procedure TFrmFtrProduto.CarregarConfigFiltro;
var
  ini: TIniFile;
  caminhoINI: String;
begin
  caminhoINI  := ExtractFilePath(Application.ExeName) + '\ConfFtr\FtrProduto.ini';
  ini := TIniFile.Create(caminhoINI);
  try
    cbbStatus.ItemIndex       := ini.ReadInteger('CONF', 'STATUS', cbbStatus.ItemIndex);
    cbbTipoProduto.ItemIndex  := ini.ReadInteger('CONF', 'TIPO', cbbTipoProduto.ItemIndex);
    edtCodigo.Text            := Ini.ReadString('CONF', 'CODIGO', edtCodigo.Text);
    edtCodigoMarca.Text       := Ini.ReadString('CONF', 'MARCA_ID', edtCodigoMarca.Text);
    edtDescricaoMarca.Text    := Ini.ReadString('CONF', 'MARCA_DESCRICAO', edtDescricaoMarca.Text);
    edtCodigoGrupo.Text       := Ini.ReadString('CONF', 'GRUPO_ID', edtCodigoGrupo.Text);
    edtDescricaoGrupo.Text    := Ini.ReadString('CONF', 'GRUPO_NOME', edtDescricaoGrupo.Text);
    edtCodigoSubGrupo.Text    := Ini.ReadString('CONF', 'SUB_GRUPO_ID', edtCodigoSubGrupo.Text);
    edtDescricaoSubGrupo.Text := Ini.ReadString('CONF', 'SUB_GRUPO_NOME', edtDescricaoSubGrupo.Text);
  finally
    ini.Free;
  end;
end;

procedure TFrmFtrProduto.SalvarConfigFiltro;
var
  arquivo, caminhoPasta : string;
  ini : TIniFile;
begin
  arquivo := ExtractFilePath(Application.ExeName);

  caminhoPasta := ExtractFileDir(arquivo);
  //se o diretório não existe crio
  if not(DirectoryExists(arquivo + '\ConfFtr')) then
    CreateDir(caminhoPasta+ '\ConfFtr');

  arquivo := ExtractFilePath(Application.ExeName) + 'ConfFtr\FtrProduto.ini';

  try
    Ini := TIniFile.Create(arquivo);

    Ini.WriteInteger('CONF', 'STATUS', cbbStatus.ItemIndex);
    Ini.WriteInteger('CONF', 'TIPO', cbbTipoProduto.ItemIndex);
    Ini.WriteString('CONF', 'CODIGO', edtCodigo.Text);
    Ini.WriteString('CONF', 'MARCA_ID', edtCodigoMarca.Text);
    Ini.WriteString('CONF', 'MARCA_DESCRICAO', edtDescricaoMarca.Text);
    Ini.WriteString('CONF', 'GRUPO_ID', edtCodigoGrupo.Text);
    Ini.WriteString('CONF', 'GRUPO_NOME', edtDescricaoGrupo.Text);
    Ini.WriteString('CONF', 'SUB_GRUPO_ID', edtCodigoSubGrupo.Text);
    Ini.WriteString('CONF', 'SUB_GRUPO_NOME', edtDescricaoSubGrupo.Text);
  finally
    Ini.Free;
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
