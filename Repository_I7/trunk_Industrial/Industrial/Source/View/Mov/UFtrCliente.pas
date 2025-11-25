unit UFtrCliente;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, cxTextEdit, JvExStdCtrls, JvCombobox, cxMaskEdit,
  cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, Vcl.Mask,
  JvExMask, JvToolEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, dxSkinMetropolis, dxSkinMetropolisDark,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, system.IniFiles;

type
  TfrmFtrCliente = class(TFrmManPadrao)
    pnl1: TPanel;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    grpTipoPessoa: TGroupBox;
    cbbTipoPessoa: TJvComboBox;
    grpCodigoCliente: TGroupBox;
    edtCodigo: TcxTextEdit;
    grpIeRg: TGroupBox;
    edtIeRg: TcxTextEdit;
    pnl2: TPanel;
    grpCnpjCpf: TGroupBox;
    edtCnpjCpf: TcxTextEdit;
    grpCidade: TGroupBox;
    cbbCidade: TcxLookupComboBox;
    pnl3: TPanel;
    grpMarca: TGroupBox;
    edtCodigoTabela: TJvComboEdit;
    edtDescricaoTabela: TcxTextEdit;
    grpVendedor: TGroupBox;
    edtCodigoVendedor: TJvComboEdit;
    edtNomeVendedor: TcxTextEdit;
    grpSupervisor: TGroupBox;
    edtCodigoSupervisor: TJvComboEdit;
    edtNomeSupervisor: TcxTextEdit;
    procedure FormShow(Sender: TObject);
    procedure edtCodigoVendedorButtonClick(Sender: TObject);
    procedure edtCodigoTabelaButtonClick(Sender: TObject);
    procedure edtCodigoVendedorExit(Sender: TObject);
    procedure edtCodigoTabelaExit(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure edtCodigoSupervisorButtonClick(Sender: TObject);
    procedure edtCodigoSupervisorExit(Sender: TObject);
  private
    { Private declarations }
    procedure CarregarDadosVendedor;
    procedure CarregarDadosSupervisor;
    procedure CarregarDadosTabelaPreco;
    procedure PreencherFiltros;
    procedure SalvarConfigFiltro();
    procedure CarregarConfigFiltro();
  public
    { Public declarations }
  end;

var
  frmFtrCliente: TfrmFtrCliente;
  vCodigo, vStatus, vTipoPessoa, vIeRg, vCnpjCpf, vCidade, vTabelaPreco, vVendedor, vSupervisor: string;

implementation

{$R *.dfm}

uses UClassCidade, UntPesquisar, UClassVendedor, UDMVendedor, UClassGlobal,
  UClassTabelaPreco, UDMTabelaPreco, UClassCliente, UDMCidade;

procedure TfrmFtrCliente.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmFtrCliente.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    SalvarConfigFiltro();
    PreencherFiltros();
    UClassCliente.FiltrarQueryCliente(vCodigo, vStatus, vTipoPessoa, vIeRg, vCnpjCpf, vCidade, vTabelaPreco, vVendedor, vSupervisor);
    Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmFtrCliente.CarregarDadosSupervisor;
var
  vVendedor: TVendedor;
begin
  if (edtCodigoSupervisor.Text = EmptyStr) then
  begin
    edtNomeSupervisor.Clear;
    Exit;
  end;
  vVendedor := UClassVendedor.RetornarDadosVendedor(StrToInt(edtCodigoSupervisor.Text));
  try
    edtCodigoSupervisor.Text := IntToStr(vVendedor.VdrId);
    edtNomeSupervisor.Text := vVendedor.VdrApelido;
  finally
    FreeAndNil(vVendedor);
  end;
end;

procedure TfrmFtrCliente.CarregarDadosTabelaPreco;
var
  vTabelaPreco: TTabelaPreco;
begin
  if (edtCodigoTabela.Text = EmptyStr) then
  begin
    edtDescricaoTabela.Clear;
    Exit;
  end;
  vTabelaPreco := UClassTabelaPreco.RetornaDadosTabelaPreco(StrToInt(edtCodigoTabela.Text));
  try
    edtCodigoTabela.Text := IntToStr(vTabelaPreco.TbpId);
    edtDescricaoTabela.Text := vTabelaPreco.TbpDescricao;
  finally
    FreeAndNil(vTabelaPreco);
  end;
end;

procedure TfrmFtrCliente.CarregarDadosVendedor;
var
  vVendedor: TVendedor;
begin
  if (edtCodigoVendedor.Text = EmptyStr) then
  begin
    edtNomeVendedor.Clear;
    Exit;
  end;
  vVendedor := UClassVendedor.RetornarDadosVendedor(StrToInt(edtCodigoVendedor.Text));
  try
    edtCodigoVendedor.Text := IntToStr(vVendedor.VdrId);
    edtNomeVendedor.Text := vVendedor.VdrApelido;
  finally
    FreeAndNil(vVendedor);
  end;
end;

procedure TfrmFtrCliente.edtCodigoSupervisorButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassVendedor.RetornarQueryPesquisa(), 830, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Supervisor';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoSupervisor.Text := DMVendedor.fdqryPESQUISA_VENDEDORVDR_ID.AsString;
        CarregarDadosVendedor;
        btnConfirmar.SetFocus;
      end
      else
        edtCodigoVendedor.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassVendedor.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmFtrCliente.edtCodigoSupervisorExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosSupervisor;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmFtrCliente.edtCodigoTabelaButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassTabelaPreco.RetornarQueryPesquisa, 890, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Tabela de Preço';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtCodigoTabela.Text := DMTabelaPreco.fdqryPESQUISA_TABELA_PRECOTBP_ID.AsString;
      CarregarDadosTabelaPreco;
      edtCodigoTabela.SetFocus;
    end
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TfrmFtrCliente.edtCodigoTabelaExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosTabelaPreco;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmFtrCliente.edtCodigoVendedorButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassVendedor.RetornarQueryPesquisa(), 830, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Vendedor';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoVendedor.Text := DMVendedor.fdqryPESQUISA_VENDEDORVDR_ID.AsString;
        CarregarDadosVendedor;
        btnConfirmar.SetFocus;
      end
      else
        edtCodigoVendedor.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassVendedor.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmFtrCliente.edtCodigoVendedorExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosVendedor;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmFtrCliente.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  UClassTabelaPreco.FecharQueryLista;
  UClassVendedor.FecharQueryLista;
  UClassCidade.FecharQueryLista;
end;

procedure TfrmFtrCliente.FormShow(Sender: TObject);
begin
  inherited;
  CarregarConfigFiltro();
  cbbStatus.SetFocus;
  UClassCidade.AbrirQueryLista;
end;

procedure TfrmFtrCliente.PreencherFiltros;
begin
  vCodigo      := EmptyStr;
  vStatus      := EmptyStr;
  vTipoPessoa  := EmptyStr;
  vIeRg        := EmptyStr;
  vCnpjCpf     := EmptyStr;
  vCidade      := EmptyStr;
  vTabelaPreco := EmptyStr;
  vVendedor    := EmptyStr;
  vSupervisor  := EmptyStr;

  vCodigo := edtCodigo.Text;

  case cbbStatus.ItemIndex of
    0 : vStatus := EmptyStr;
    1 : vStatus := 'A';
    2 : vStatus := 'I';
  end;

  case cbbTipoPessoa.ItemIndex of
    0 : vTipoPessoa := EmptyStr;
    1 : vTipoPessoa := 'F';
    2 : vTipoPessoa := 'J';
  end;

  vIeRg    := edtIeRg.Text;
  vCnpjCpf := edtCnpjCpf.Text;

  if (cbbCidade.Text <> EmptyStr) then
    vCidade := DMCidade.fdqryLISTA_CIDADECID_ID.AsString;

  if (edtCodigoVendedor.Text <> EmptyStr) then
    vVendedor := edtCodigoVendedor.Text;

  if (edtCodigoSupervisor.Text <> EmptyStr) then
    vSupervisor := edtCodigoSupervisor.Text;

  if (edtCodigoTabela.Text <> EmptyStr) then
    vTabelaPreco := edtCodigoTabela.Text;
end;

procedure TfrmFtrCliente.SalvarConfigFiltro;
var
  arquivo, caminhoPasta : string;
  ini : TIniFile;
begin
  arquivo := ExtractFilePath(Application.ExeName);

  caminhoPasta := ExtractFileDir(arquivo);
  //se o diretório não existe crio
  if not(DirectoryExists(arquivo + '\ConfFtr')) then
    CreateDir(caminhoPasta+ '\ConfFtr');

  arquivo := ExtractFilePath(Application.ExeName) + 'ConfFtr\FtrCliente.ini';

  try
    Ini := TIniFile.Create(arquivo);

    Ini.WriteInteger('CONF', 'STATUS', cbbStatus.ItemIndex);
    Ini.WriteString('CONF', 'CODIGO', edtCodigo.Text);
    Ini.WriteInteger('CONF', 'TIPO', cbbTipoPessoa.ItemIndex);
    Ini.WriteString('CONF', 'IE_RG', edtIeRg.Text);
    Ini.WriteString('CONF', 'CNPJ_CPF', edtCnpjCpf.Text);
    Ini.WriteInteger('CONF', 'CIDADE', cbbCidade.ItemIndex);
    Ini.WriteString('CONF', 'VENDEDEDOR_ID', edtCodigoVendedor.Text);
    Ini.WriteString('CONF', 'VENDEDOR_NOME', edtNomeVendedor.Text);
    Ini.WriteString('CONF', 'TABELA_ID', edtCodigoTabela.Text);
    Ini.WriteString('CONF', 'TABELA_NOME', edtDescricaoTabela.Text);
  finally
    Ini.Free;
  end;
end;

procedure TfrmFtrCliente.CarregarConfigFiltro;
var
  ini: TIniFile;
  caminhoINI: String;
begin
  caminhoINI  := ExtractFilePath(Application.ExeName) + '\ConfFtr\FtrCliente.ini';
  ini := TIniFile.Create(caminhoINI);
  try
    cbbStatus.ItemIndex       := ini.ReadInteger('CONF', 'STATUS', cbbStatus.ItemIndex);
    edtCodigo.Text            := Ini.ReadString('CONF', 'CODIGO', edtCodigo.Text);
    cbbTipoPessoa.ItemIndex   := ini.ReadInteger('CONF', 'TIPO', cbbTipoPessoa.ItemIndex);
    edtIeRg.Text              := Ini.ReadString('CONF', 'IE_RG', edtIeRg.Text);
    edtCnpjCpf.Text           := Ini.ReadString('CONF', 'CNPJ_CPF', edtCnpjCpf.Text);
    cbbCidade.ItemIndex       := Ini.ReadInteger('CONF', 'CIDADE', cbbCidade.ItemIndex);
    edtCodigoVendedor.Text    := Ini.ReadString('CONF', 'VENDEDEDOR_ID', edtCodigoVendedor.Text);
    edtNomeVendedor.Text      := Ini.ReadString('CONF', 'VENDEDOR_NOME', edtNomeVendedor.Text);
    edtCodigoTabela.Text      := Ini.ReadString('CONF', 'TABELA_ID', edtCodigoTabela.Text);
    edtDescricaoTabela.Text   := Ini.ReadString('CONF', 'TABELA_NOME', edtDescricaoTabela.Text);
  finally
    ini.Free;
  end;
end;

end.
