unit UFtrFechamentoCaixa;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, JvToolEdit, Vcl.Mask, JvExMask, cxTextEdit, JvExStdCtrls,
  JvCombobox, dxSkinsCore, dxSkinBasic, dxSkinBlack, dxSkinBlue,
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
  TFrmFtrFechamentoCaixa = class(TFrmManPadrao)
    pnl1: TPanel;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    grpCodigoPedido: TGroupBox;
    edtCodigo: TcxTextEdit;
    grpPerido: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    pnl2: TPanel;
    grpCaixa: TGroupBox;
    edtCaixa: TJvComboEdit;
    edtDescricaoCaixa: TcxTextEdit;
    pnl3: TPanel;
    grpProduto: TGroupBox;
    edtUsuario: TJvComboEdit;
    edtNomeUsuario: TcxTextEdit;
    grpSistema: TGroupBox;
    cbbSistema: TJvComboBox;
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure edtCaixaExit(Sender: TObject);
    procedure edtCaixaButtonClick(Sender: TObject);
    procedure edtUsuarioExit(Sender: TObject);
    procedure edtUsuarioButtonClick(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros();
    procedure CarregarDadosCaixa();
    procedure CarregarDadosUsuario();
  public
    { Public declarations }
  end;

var
  FrmFtrFechamentoCaixa: TFrmFtrFechamentoCaixa;
  vStatus, vCodigo, vSistema, vCaixa, vUsuario: string;
  vDataInicial, vDataFinal: TDate;

implementation

{$R *.dfm}

uses UClassFechamentoCaixa, UClassGlobal, UClassECF, UntPesquisar, UDMECF,
  UClassUsuario, UDMUsuario;

procedure TFrmFtrFechamentoCaixa.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TFrmFtrFechamentoCaixa.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    PreencherFiltros();
    if (vDataFinal < vDataInicial) then
    begin
      edtDataFinal.SetFocus;
      raise Exception.Create('Data Final não pode ser menor que a Data Inicial - VERIFIQUE!!!');
    end;
    UClassFechamentoCaixa.FiltrarQuery(vCodigo, vStatus, vSistema, vCaixa, vUsuario, vDataInicial, vDataFinal);
    Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrFechamentoCaixa.CarregarDadosCaixa;
var
  vCaixa: TECF;
begin
  if (edtCaixa.Text = EmptyStr) then
    Exit;

  vCaixa := UClassECF.RetornarDadosECF(StrToInt(edtCaixa.Text));
  try
    edtDescricaoCaixa.Text := vCaixa.ECFDescricao;
  finally
    FreeAndNil(vCaixa);
  end;
end;

procedure TFrmFtrFechamentoCaixa.CarregarDadosUsuario;
var
  vUsuario: TUsuario;
begin
  if (edtUsuario.Text = EmptyStr) then
    Exit;

  vUsuario := UClassUsuario.RetornarDadosUsuario(StrToInt(edtUsuario.Text));
  try
    edtNomeUsuario.Text := vUsuario.UsuNome;
  finally
    FreeAndNil(vUsuario);
  end;
end;

procedure TFrmFtrFechamentoCaixa.edtCaixaButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassECF.RetornaQueryPesquisa, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Caixas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtCaixa.Text := DMECF.fdqryPESQUISA_ECFECF_ID.AsString;
      CarregarDadosCaixa;
      edtCaixa.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TFrmFtrFechamentoCaixa.edtCaixaExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCaixa;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrFechamentoCaixa.edtUsuarioButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMUsuario.fdqryPESQUISA_USUARIO, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Usuários';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtUsuario.Text := DMUsuario.fdqryPESQUISA_USUARIOUSU_ID.AsString;
      CarregarDadosUsuario;
      edtUsuario.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TFrmFtrFechamentoCaixa.edtUsuarioExit(Sender: TObject);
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

procedure TFrmFtrFechamentoCaixa.PreencherFiltros;
begin
  vStatus          := EmptyStr;
  vSistema         := EmptyStr;
  vCaixa           := EmptyStr;
  vUsuario         := EmptyStr;
  vDataInicial     := 0;
  vDataFinal       := 0;

  vCodigo := edtCodigo.Text;

  case cbbStatus.ItemIndex of
    0 : vStatus := EmptyStr;
    1 : vStatus := 'A';
    2 : vStatus := 'C';
  end;

  case cbbSistema.ItemIndex of
    0 : vSistema := EmptyStr;
    1 : vSistema := 'S';
    2 : vSistema := 'N';
  end;

  vDataInicial := edtDataInicial.Date;
  vDataFinal   := edtDataFinal.Date;

  if (edtCaixa.Text <> EmptyStr) then
    vCaixa := edtCaixa.Text;

  if (edtUsuario.Text <> EmptyStr) then
    vUsuario := edtUsuario.Text;

end;

end.
