unit UFtrBorderoDeposito;

interface

uses
  System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.StdCtrls,
  Vcl.ExtCtrls,
  cxContainer, cxEdit, JvCombobox,
  JvToolEdit, Vcl.Mask, cxTextEdit, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, JvExMask, JvExStdCtrls, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, dxSkinsCore,
  dxSkinBasic, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkroom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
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
  TFrmFtrBorderoDeposito = class(TFrmManPadrao)
    pnl1: TPanel;
    grpCodBordero: TGroupBox;
    edtBordero: TcxTextEdit;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    grpNumeroCheque: TGroupBox;
    edtNumeroChequeRecebido: TcxTextEdit;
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
    procedure btnCancelarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure edtEmissaoInicialExit(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure edtContaExit(Sender: TObject);
    procedure edtContaButtonClick(Sender: TObject);
    procedure edtContaChange(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros();
    procedure CarregarDadosContaBancaria;
  public
    { Public declarations }
  end;

var
  FrmFtrBorderoDeposito: TFrmFtrBorderoDeposito;
  vBordero, vConta, vAgencia, vBanco, vNumeroChequeRecebido, vStatus: string;
  vDataInicial, vDataFinal: TDate;

implementation

{$R *.dfm}

uses UClassGlobal, UClassBorderoDeposito, UDMBorderoDeposito,
  UClassContaBancaria, UntPesquisar;

procedure TFrmFtrBorderoDeposito.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TFrmFtrBorderoDeposito.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    PreencherFiltros();
    if (vDataFinal < vDataInicial) then
    begin
      edtEmissaoFinal.SetFocus;
      raise Exception.Create('Data Emissão Final não pode ser menor que a Data Emissão Inicial - VERIFIQUE!!!');
    end;
    UClassBorderoDeposito.FiltrarQueryBorderoDeposito(vBordero, vConta, vAgencia, vBanco, vNumeroChequeRecebido, vStatus, vDataInicial, vDataFinal);
    Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoDeposito.fdqryLISTA_BORDERO_DEPOSITO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrBorderoDeposito.CarregarDadosContaBancaria;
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

procedure TFrmFtrBorderoDeposito.edtContaButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassContaBancaria.RetornarQueryPesquisa, 900, 400);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Conta Bancária';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtConta.Text := UClassContaBancaria.RetornarQueryPesquisa.FieldByName('cbc_numero_conta').AsString;
      edtAgencia.Text := UClassContaBancaria.RetornarQueryPesquisa.FieldByName('cbc_banco_agencia').AsString;
      edtBanco.Text := UClassContaBancaria.RetornarQueryPesquisa.FieldByName('cbc_banco').AsString;
      CarregarDadosContaBancaria;
      edtConta.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassContaBancaria.FecharQueryPesquisa
  end;
end;

procedure TFrmFtrBorderoDeposito.edtContaChange(Sender: TObject);
begin
  inherited;
  edtAgencia.Clear;
  edtBanco.Clear;
  edtNomeBanco.Clear;
end;

procedure TFrmFtrBorderoDeposito.edtContaExit(Sender: TObject);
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

procedure TFrmFtrBorderoDeposito.edtEmissaoInicialExit(Sender: TObject);
begin
  inherited;
  if ((edtEmissaoInicial.Date > 0) and (edtEmissaoFinal.Date < edtEmissaoInicial.Date)) then
    edtEmissaoFinal.Date := edtEmissaoInicial.Date;
end;

procedure TFrmFtrBorderoDeposito.FormShow(Sender: TObject);
begin
  inherited;
  // Criar Objeto para passar dados por parametro
  vBordero      := EmptyStr;
  vConta      := EmptyStr;
  vAgencia := EmptyStr;
  vBanco := EmptyStr;
  vNumeroChequeRecebido := EmptyStr;
  vStatus       := EmptyStr;

  vDataInicial  := 0;
  vDataFinal    := 0;

  edtBordero.SetFocus;
end;

procedure TFrmFtrBorderoDeposito.PreencherFiltros;
begin
  CarregarDadosContaBancaria();

  vBordero   := edtBordero.Text;
  vConta     := edtConta.Text;
  vAgencia   := edtAgencia.Text;
  vBanco     := edtBanco.Text;
  vNumeroChequeRecebido := edtNumeroChequeRecebido.Text;

  case cbbStatus.ItemIndex of
    0 : vStatus := 'TODOS';
    1 : vStatus := 'D';
    2 : vStatus := 'A';
    3 : vStatus := 'C';
  end;

  vDataInicial  := edtEmissaoInicial.Date;
  vDataFinal    := edtEmissaoFinal.Date;
end;

end.
