unit UFtrDevolucao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, cxTextEdit, JvExStdCtrls, JvCombobox, JvToolEdit,
  Vcl.Mask, JvExMask, dxSkinsCore, dxSkinBasic, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkroom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringtime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinTheBezier, dxSkinValentine,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinVS2010, dxSkinWhiteprint, dxSkinWXI,
  dxSkinXmas2008Blue, dxUIAClasses, Vcl.Menus, cxButtons;

type
  TfrmFtrDevolucao = class(TFrmManPadrao)
    pnl1: TPanel;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    grpCodigoDevolucao: TGroupBox;
    edtCodigoDevolucao: TcxTextEdit;
    grpCodigoPedido: TGroupBox;
    edtCodigoPedido: TcxTextEdit;
    pnl2: TPanel;
    grpTransportador: TGroupBox;
    edtCodigoCliente: TJvComboEdit;
    edtNomeCliente: TcxTextEdit;
    grpDataEmissao: TGroupBox;
    lbl4: TLabel;
    lbl5: TLabel;
    edtEmissaoInicial: TJvDateEdit;
    edtEmissaoFinal: TJvDateEdit;
    pnl3: TPanel;
    grpUsuario: TGroupBox;
    edtCodigoUsuario: TJvComboEdit;
    edtNomeUsuario: TcxTextEdit;
    grpVendedor: TGroupBox;
    edtCodigoVendedor: TJvComboEdit;
    edtNomeVendedor: TcxTextEdit;
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure edtCodigoClienteButtonClick(Sender: TObject);
    procedure edtCodigoVendedorButtonClick(Sender: TObject);
    procedure edtCodigoClienteExit(Sender: TObject);
    procedure edtCodigoVendedorExit(Sender: TObject);
    procedure edtCodigoUsuarioExit(Sender: TObject);
    procedure edtCodigoUsuarioButtonClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros();
    procedure CarregarDadosCliente;
    procedure CarregarDadosVendedor;
    procedure CarregarDadosUsuario;

  public
    { Public declarations }
  end;

var
  frmFtrDevolucao: TfrmFtrDevolucao;
  vEmissaoInicial, vEmissaoFinal : TDate;
  vStatus, vDevolucao, vPedido, vCliente, vUsuario, vVendedor: string;

implementation

{$R *.dfm}

uses UClassGlobal, UClassDevolucao, UDMVendedor, UClassVendedor, UntPesquisar,
  UDMCliente, UClassCliente, UClassUsuario, UDMUsuario;

procedure TfrmFtrDevolucao.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmFtrDevolucao.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    PreencherFiltros();
    if (vEmissaoFinal < vEmissaoInicial) then
    begin
      edtEmissaoFinal.SetFocus;
      raise Exception.Create('Data Emissão Final não pode ser menor que a Data Emissão Inicial - VERIFIQUE!!!');
    end;
    UClassDevolucao.FiltrarQueryListaDevolucao(vStatus, vDevolucao, vPedido, vCliente, vUsuario, vVendedor, vEmissaoInicial, vEmissaoFinal);
    Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;

end;

procedure TfrmFtrDevolucao.CarregarDadosCliente;
var
  vCliente: TCliente;
begin
  if (edtCodigoCliente.Text = EmptyStr) then
  begin
    edtNomeCliente.Clear;
    Exit;
  end;
  vCliente := UClassCliente.RetornarDadosCliente(StrToInt(edtCodigoCliente.Text));
  try
    edtCodigoCliente.Text := IntToStr(vCliente.CliId);
    edtNomeCliente.Text := vCliente.CliRSocialNome;
  finally
    FreeAndNil(vCliente);
  end;
end;

procedure TfrmFtrDevolucao.CarregarDadosUsuario;
var
  vUsuario: TUsuario;
begin
  if (edtCodigoUsuario.Text = EmptyStr) then
  begin
    edtNomeUsuario.Clear;
    Exit;
  end;
  vUsuario := UClassUsuario.RetornarDadosUsuario(StrToInt(edtCodigoUsuario.Text));
  try
    edtCodigoUsuario.Text := IntToStr(vUsuario.UsuId);
    edtNomeUsuario.Text := vUsuario.UsuLogin;
  finally
    FreeAndNil(vUsuario);
  end;
end;

procedure TfrmFtrDevolucao.CarregarDadosVendedor;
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

procedure TfrmFtrDevolucao.edtCodigoClienteButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassCliente.RetornaQueryPesquisa, 800, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Clientes';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoCliente.Text := DMCliente.fdqryPESQUISA_CLIENTECLI_ID.AsString;
        CarregarDadosCliente;
        btnConfirmar.SetFocus;
      end
      else
        edtCodigoCliente.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassCliente.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmFtrDevolucao.edtCodigoClienteExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCliente;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmFtrDevolucao.edtCodigoUsuarioButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMUsuario.fdqryPESQUISA_USUARIO, 615, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Usuários';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoUsuario.Text := DMUsuario.fdqryPESQUISA_USUARIOUSU_ID.AsString;
        CarregarDadosUsuario;
        edtCodigoUsuario.SetFocus;
      end
      else
        edtCodigoUsuario.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassUsuario.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmFtrDevolucao.edtCodigoUsuarioExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosUsuario;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmFtrDevolucao.edtCodigoVendedorButtonClick(Sender: TObject);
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

procedure TfrmFtrDevolucao.edtCodigoVendedorExit(Sender: TObject);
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

procedure TfrmFtrDevolucao.FormShow(Sender: TObject);
begin
  inherited;
  cbbStatus.SetFocus;
  // Abrir Query Lista Cliente
  UClassCliente.AbrirQueryLista;
  // Abrir Query Lista Vendedor
  UClassVendedor.AbrirQueryLista;
  // Abrir Query Lista Usuario
  UClassUsuario.AbrirQueryLista;
end;

procedure TfrmFtrDevolucao.PreencherFiltros;
begin
  vStatus            := EmptyStr;
  vDevolucao         := EmptyStr;
  vPedido            := EmptyStr;
  vCliente           := EmptyStr;
  vUsuario           := EmptyStr;
  vVendedor          := EmptyStr;
  vEmissaoInicial    := 0;
  vEmissaoFinal      := 0;

  case cbbStatus.ItemIndex of
    0 : vStatus := EmptyStr;
    1 : vStatus := 'N';
    2 : vStatus := 'C';
  end;

  if (edtCodigoCliente.Text <> EmptyStr) then
    vCliente := edtCodigoCliente.Text;

  if (edtCodigoDevolucao.Text <> EmptyStr) then
    vDevolucao := edtCodigoDevolucao.Text;

  if (edtCodigoPedido.Text <> EmptyStr) then
    vPedido := edtCodigoPedido.Text;

  if (edtCodigoUsuario.Text <> EmptyStr) then
    vUsuario := edtCodigoUsuario.Text;

  if (edtCodigoVendedor.Text <> EmptyStr) then
    vVendedor := edtCodigoVendedor.Text;

  vEmissaoInicial := edtEmissaoInicial.Date;
  vEmissaoFinal   := edtEmissaoFinal.Date;
end;

end.
