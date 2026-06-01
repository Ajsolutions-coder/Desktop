unit UFtrBorderoBoleto;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, JvToolEdit, Vcl.Mask, JvExMask, JvExStdCtrls, JvCombobox,
  cxTextEdit, dxSkinsCore, dxSkinBasic, dxSkinBlack, dxSkinBlue,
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
  TFrmFtrBorderoBoleto = class(TFrmManPadrao)
    pnl1: TPanel;
    grpCodBordero: TGroupBox;
    edtBordero: TcxTextEdit;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    pnl2: TPanel;
    grpConta: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    lbl3: TLabel;
    lbl4: TLabel;
    edtBanco: TcxTextEdit;
    edtAgencia: TcxTextEdit;
    edtConta: TJvComboEdit;
    edtNomeBanco: TcxTextEdit;
    grpDataEmissao: TGroupBox;
    lbl5: TLabel;
    lbl6: TLabel;
    edtEmissaoInicial: TJvDateEdit;
    edtEmissaoFinal: TJvDateEdit;
    grpDocumento: TGroupBox;
    edtDocumento: TcxTextEdit;
    procedure FormShow(Sender: TObject);
    procedure edtContaExit(Sender: TObject);
    procedure edtContaButtonClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros();
    procedure CarregarDadosContaBancaria;
  public
    { Public declarations }
  end;

var
  FrmFtrBorderoBoleto: TFrmFtrBorderoBoleto;
  vBordero, vConta, vAgencia, vBanco, vDocumento, vStatus: string;
  vDataInicial, vDataFinal: TDate;

implementation

{$R *.dfm}

uses UClassContaBancaria, UClassGlobal, UntPesquisar, UDMContaBancaria,
  UClassBorderoBoleto;

{ TFrmFtrBorderoBoleto }

procedure TFrmFtrBorderoBoleto.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TFrmFtrBorderoBoleto.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    PreencherFiltros();
    if (vDataFinal < vDataInicial) then
    begin
      edtEmissaoFinal.SetFocus;
      raise Exception.Create('Data Emissão Final não pode ser menor que a Data Emissão Inicial - VERIFIQUE!!!');
    end;
    UClassBorderoBoleto.FiltrarQueryBorderoBoleto(vBordero, vConta, vAgencia, vBanco, vDocumento, vStatus, vDataInicial, vDataFinal);
    Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrBorderoBoleto.CarregarDadosContaBancaria;
Var
  vContaBancaria: TContaBancaria;
begin
  if (edtConta.Text = EmptyStr) then
    exit;
  vContaBancaria := UClassContaBancaria.RetornarDadosContaBancaria(edtConta.Text, edtBanco.Text , edtAgencia.Text);
  try
    if (vContaBancaria.CbcNumeroConta <> EmptyStr) then
    begin
      edtAgencia.Text   := vContaBancaria.CbcBancoAgencia.BcaCodigoAgencia;
      edtBanco.Text     := vContaBancaria.CbcBancoAgencia.BcaCodigoBanco.BcoCodigoBanco;
      edtNomeBanco.Text := vContaBancaria.CbcBancoAgencia.BcaCodigoBanco.BcoNomeBanco;
    end
    else
    begin
      MessageDlg('Conta Bancária não existe.', mtWarning, [mbOK], 0);
      edtAgencia.Clear;
      edtBanco.Clear;
      edtNomeBanco.Clear;
      edtConta.SetFocus;
    end;
  finally
    FreeAndNil(vContaBancaria);
  end;

end;

procedure TFrmFtrBorderoBoleto.edtContaButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassContaBancaria.RetornarQueryPesquisa, 900, 400);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Conta Bancária';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtConta.Text   := DMContaBancaria.fdqryPESQUISA_CONTA_BANCARIACBC_NUMERO_CONTA.AsString;
      edtAgencia.Text := DMContaBancaria.fdqryPESQUISA_CONTA_BANCARIACBC_BANCO_AGENCIA.AsString;
      edtBanco.Text   := DMContaBancaria.fdqryPESQUISA_CONTA_BANCARIACBC_BANCO.AsString;
      CarregarDadosContaBancaria;
      edtConta.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassContaBancaria.FecharQueryPesquisa
  end;
end;

procedure TFrmFtrBorderoBoleto.edtContaExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosContaBancaria;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrBorderoBoleto.FormShow(Sender: TObject);
begin
  inherited;
  // Criar Objeto para passar dados por parametro
  vBordero      := EmptyStr;
  vConta        := EmptyStr;
  vAgencia      := EmptyStr;
  vBanco        := EmptyStr;
  vDocumento    := EmptyStr;
  vStatus       := EmptyStr;

  vDataInicial  := 0;
  vDataFinal    := 0;

  edtBordero.SetFocus;
end;

procedure TFrmFtrBorderoBoleto.PreencherFiltros;
begin
  CarregarDadosContaBancaria();

  vBordero   := edtBordero.Text;
  vConta     := edtConta.Text;
  vAgencia   := edtAgencia.Text;
  vBanco     := edtBanco.Text;
  vDocumento := edtDocumento.Text;

  case cbbStatus.ItemIndex of
    0 : vStatus := 'TODOS';
    1 : vStatus := 'A';
    2 : vStatus := 'N';
    3 : vStatus := 'C';
  end;

  vDataInicial  := edtEmissaoInicial.Date;
  vDataFinal    := edtEmissaoFinal.Date;
end;

end.
