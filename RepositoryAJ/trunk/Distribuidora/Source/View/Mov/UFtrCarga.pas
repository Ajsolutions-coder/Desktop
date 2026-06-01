unit UFtrCarga;

interface

uses
  System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.StdCtrls,
  Vcl.ExtCtrls,
  cxEdit, cxTextEdit, JvCombobox, Vcl.Mask,
  JvToolEdit, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, JvExMask, JvExStdCtrls, cxStyles, cxClasses, Vcl.AppEvnts,
  ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, dxSkinsCore, dxSkinBasic,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkroom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringtime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinTheBezier, dxSkinValentine, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinWXI, dxSkinXmas2008Blue, dxUIAClasses, Vcl.Menus,
  cxButtons;

type
  TfrmFtrCarga = class(TFrmManPadrao)
    pnl1: TPanel;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    grpCodigoCarga: TGroupBox;
    edtCodigoCarga: TcxTextEdit;
    grpNumeroCheque: TGroupBox;
    edtAjudante: TcxTextEdit;
    grp1: TGroupBox;
    edtCodigoPedido: TcxTextEdit;
    pnl3: TPanel;
    grpTransportador: TGroupBox;
    edtCodigoTransportador: TJvComboEdit;
    edtNomeTransportador: TcxTextEdit;
    pnl4: TPanel;
    grpDataEmissao: TGroupBox;
    lbl4: TLabel;
    lbl5: TLabel;
    edtEmissaoInicial: TJvDateEdit;
    edtEmissaoFinal: TJvDateEdit;
    grpDataVencto: TGroupBox;
    lbl6: TLabel;
    lbl7: TLabel;
    edtFaturamentoInicial: TJvDateEdit;
    edtFaturamentoFinal: TJvDateEdit;
    grpCompensacao: TGroupBox;
    lbl8: TLabel;
    lbl9: TLabel;
    edtSaidaInicial: TJvDateEdit;
    edtSaidaFinal: TJvDateEdit;
    grpTipoFrete: TGroupBox;
    cbbTipoFrete: TJvComboBox;
    grpPlaca: TGroupBox;
    edtPlaca: TcxTextEdit;
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure edtCodigoTransportadorButtonClick(Sender: TObject);
    procedure edtCodigoTransportadorExit(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros();
    procedure CarregarDadosTransportador;

  public
    { Public declarations }
  end;

var
  frmFtrCarga: TfrmFtrCarga;
  vStatus, vCarga, vPedido, vAjudante, vTipoFrete, vPlaca, vTransportador: string;
  vEmissaoInicial, vEmissaoFinal, vFatInicial, vFatFinal, vSaidaInicial, vSaidaFinal: TDate;


implementation

{$R *.dfm}

uses UClassCarga, UClassGlobal, UntPesquisar, UClassTransportador,
  UDMTransportador;

procedure TfrmFtrCarga.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmFtrCarga.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    PreencherFiltros();
    if (vEmissaoFinal < vEmissaoInicial) then
    begin
      edtEmissaoFinal.SetFocus;
      raise Exception.Create('Data Emissão Final não pode ser menor que a Data Emissão Inicial - VERIFIQUE!!!');
    end;
    if (vFatFinal < vFatFinal) then
    begin
      edtFaturamentoFinal.SetFocus;
      raise Exception.Create('Data Faturamento Final não pode ser menor que a Data Faturamento Inicial - VERIFIQUE!!!');
    end;
    if (vSaidaFinal < vSaidaInicial) then
    begin
      edtSaidaFinal.SetFocus;
      raise Exception.Create('Data Saída Final não pode ser menor que a Data Saída Inicial - VERIFIQUE!!!');
    end;
    UClassCarga.FiltrarQueryListaCarga(vStatus, vCarga, vPedido, vAjudante, vTipoFrete, vPlaca, vTransportador, vEmissaoInicial, vEmissaoFinal, vFatInicial, vFatFinal, vSaidaInicial, vSaidaFinal);
    Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmFtrCarga.CarregarDadosTransportador;
var
  vTransportador : TTransportador;
begin
  edtNomeTransportador.Clear;
  if not(edtCodigoTransportador.Text <> EmptyStr) then
    Exit;
  vTransportador := UClassTransportador.RetornarDadosTransportador(StrToInt(edtCodigoTransportador.Text));
  edtNomeTransportador.Text := vTransportador.TranspRSocialNome;
  if (vTransportador.TranspId = 0) then
  begin
    edtCodigoTransportador.Clear;
    edtCodigoTransportador.SetFocus;
    raise Exception.Create('Transportador informada não existe.');
  end;
end;

procedure TfrmFtrCarga.edtCodigoTransportadorButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassTransportador.RetornaQueryPesquisa, 895, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Transportador';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoTransportador.Text := DMTransportador.fdqryPESQUISA_TRANSPORTADORTRANSP_ID.AsString;
        CarregarDadosTransportador;
      end;
      edtCodigoTransportador.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassTransportador.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmFtrCarga.edtCodigoTransportadorExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosTransportador;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmFtrCarga.PreencherFiltros;
begin
  vStatus          := EmptyStr;
  vCarga           := EmptyStr;
  vPedido          := EmptyStr;
  vAjudante        := EmptyStr;
  vTransportador   := EmptyStr;
  vPlaca           := EmptyStr;
  vEmissaoInicial := 0;
  vEmissaoFinal   := 0;
  vFatInicial     := 0;
  vFatFinal       := 0;
  vSaidaInicial   := 0;
  vSaidaFinal     := 0;

  case (cbbStatus.ItemIndex) of
    0: vStatus := EmptyStr;
    1: vStatus := 'A';
    2: vStatus := 'P';
    3: vStatus := 'F';
    4: vStatus := 'C';
  end;

  vCarga     := Trim(edtCodigoCarga.Text);
  vPedido    := Trim(edtCodigoPedido.Text);
  vAjudante  := Trim(edtAjudante.Text);

  case (cbbTipoFrete.ItemIndex) of
    0: vTipoFrete := EmptyStr;
    1: vTipoFrete := '0';
    2: vTipoFrete := '1';
    3: vTipoFrete := '2';
    4: vTipoFrete := '9';
  end;

  if (edtCodigoTransportador.Text <> EmptyStr) then
    vTransportador   := edtCodigoTransportador.Text
  else
    vTransportador   := EmptyStr;

  vPlaca  := Trim(edtPlaca.Text);

  vEmissaoInicial := edtEmissaoInicial.Date;
  vEmissaoFinal   := edtEmissaoFinal.Date;

  vFatInicial     := edtEmissaoInicial.Date;
  vFatFinal       := edtEmissaoFinal.Date;

  vSaidaInicial   := edtSaidaInicial.Date;
  vSaidaFinal     := edtSaidaFinal.Date;

end;

end.
