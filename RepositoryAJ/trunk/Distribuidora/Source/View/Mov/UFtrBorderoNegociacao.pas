unit UFtrBorderoNegociacao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, JvToolEdit,
  Vcl.StdCtrls, Vcl.Mask, JvExMask, cxTextEdit, JvExStdCtrls, JvCombobox,
  cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls,
  Vcl.Buttons, Vcl.ExtCtrls, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle,
  dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxSkinWXI,
  dxUIAClasses, Vcl.Menus, cxButtons;

type
  TfrmFtrBorderoNegociacao = class(TFrmManPadrao)
    pnl1: TPanel;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    grpCodigo: TGroupBox;
    edtId: TcxTextEdit;
    grpDataEmissao: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    edtEmissaoInicial: TJvDateEdit;
    edtEmissaoFinal: TJvDateEdit;
    pnl2: TPanel;
    grpCliente: TGroupBox;
    edtCodCliente: TJvComboEdit;
    edtCli_Nome_RazaoSocial: TcxTextEdit;
    procedure btnCancelarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure edtCodClienteButtonClick(Sender: TObject);
    procedure edtCodClienteExit(Sender: TObject);
    procedure edtEmissaoInicialExit(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros();
    procedure CarregarDadosCliente;

  public
    { Public declarations }
  end;

var
  frmFtrBorderoNegociacao: TfrmFtrBorderoNegociacao;
  vBordero, vCliente, vStatus: string;
  vDataInicial, vDataFinal: TDate;

implementation

{$R *.dfm}

uses UClassBorderoNegociacao, UClassCliente, UClassGlobal, UntPesquisar,
  UDMCliente;

procedure TfrmFtrBorderoNegociacao.btnCancelarClick(Sender: TObject);
begin
  inherited;
  UClassCliente.FecharQueryPesquisa;
  Self.Close;
end;

procedure TfrmFtrBorderoNegociacao.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    PreencherFiltros();
    if (vDataFinal < vDataInicial) then
    begin
      edtEmissaoFinal.SetFocus;
      raise Exception.Create('Data Emissão Final não pode ser menor que a Data Emissão Inicial - VERIFIQUE!!!');
    end;
    UClassBorderoNegociacao.FiltrarQueryBorderoNegociacao(vBordero, vCliente, vStatus, vDataInicial, vDataFinal);
    Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmFtrBorderoNegociacao.CarregarDadosCliente;
var
  vCliente: TCliente;
begin
  if (edtCodCliente.Text = EmptyStr) then
  begin
    edtCli_Nome_RazaoSocial.Clear;
    Exit;
  end;
  vCliente := UClassCliente.RetornarDadosCliente(StrToInt(edtCodCliente.Text));
  try
    edtCli_Nome_RazaoSocial.Text := vCliente.CliRSocialNome;
    if (vCliente.CliId = 0) then
    begin
      edtCodCliente.Clear;
      edtCli_Nome_RazaoSocial.Clear;
      edtCodCliente.SetFocus;
      raise Exception.Create('Cliente informado não existe.');
    end;
  finally
    FreeAndNil(vCliente);
  end;
end;

procedure TfrmFtrBorderoNegociacao.edtCodClienteButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassCliente.RetornaQueryPesquisa, 800, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Clientes';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodCliente.Text := UClassCliente.RetornaQueryPesquisa.FieldByName('CLI_ID').AsString;
        CarregarDadosCliente;
      end;
    finally
      FrmPesquisar.Release;
      UClassCliente.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCliente.fdqryTB_CLIENTE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmFtrBorderoNegociacao.edtCodClienteExit(Sender: TObject);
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

procedure TfrmFtrBorderoNegociacao.edtEmissaoInicialExit(Sender: TObject);
begin
  inherited;
  if ((edtEmissaoInicial.Date > 0) and (edtEmissaoFinal.Date < edtEmissaoInicial.Date)) then
    edtEmissaoFinal.Date := edtEmissaoInicial.Date;
end;

procedure TfrmFtrBorderoNegociacao.FormShow(Sender: TObject);
begin
  inherited;
  // Criar Objeto para passar dados por parametro
  vBordero      := EmptyStr;
  vCliente      := EmptyStr;
  vStatus       := EmptyStr;

  vDataInicial  := 0;
  vDataFinal    := 0;

  cbbStatus.SetFocus;
  // Abrir Query Pesquisa Cliente para Lookup
  UClassCliente.AbrirQueryPesquisa;
end;

procedure TfrmFtrBorderoNegociacao.PreencherFiltros;
begin
  vBordero := edtId.Text;
  if (edtCodCliente.Text <> EmptyStr) then
    vCliente := edtCodCliente.Text
  else
    vCliente := EmptyStr;

  case cbbStatus.ItemIndex of
    0 : vStatus := EmptyStr;
    1 : vStatus := 'A';
    2 : vStatus := 'F';
    3 : vStatus := 'C';
  end;

  vDataInicial  := edtEmissaoInicial.Date;
  vDataFinal    := edtEmissaoFinal.Date;
end;

end.
