unit UFtrBorderoCompensarCartao;

interface

uses
  System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  cxContainer, cxEdit, Vcl.StdCtrls,
  JvCombobox, JvToolEdit, Vcl.Mask, cxTextEdit,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  JvExMask, JvExStdCtrls, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, dxSkinsCore, dxSkinBasic,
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
  TFrmFtrBorderoCompCartao = class(TFrmManPadrao)
    pnl1: TPanel;
    grpCodBordero: TGroupBox;
    edtBordero: TcxTextEdit;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    grpDocumento: TGroupBox;
    edtDocumento: TcxTextEdit;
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
    pnl3: TPanel;
    grpCompensacao: TGroupBox;
    lbl5: TLabel;
    lbl6: TLabel;
    edtDtaCompInicial: TJvDateEdit;
    edtDataCompFinal: TJvDateEdit;
    grpDataEmissao: TGroupBox;
    lbl7: TLabel;
    lbl8: TLabel;
    edtEmissaoInicial: TJvDateEdit;
    edtEmissaoFinal: TJvDateEdit;
    procedure edtContaButtonClick(Sender: TObject);
    procedure edtContaChange(Sender: TObject);
    procedure edtContaExit(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure edtEmissaoInicialExit(Sender: TObject);
    procedure edtDtaCompInicialExit(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros();
    procedure CarregarDadosContaBancaria;
  public
    { Public declarations }
  end;

var
  FrmFtrBorderoCompCartao: TFrmFtrBorderoCompCartao;
  vBordero, vConta, vAgencia, vBanco, vDocumento, vStatus: string;
  vDataEmissaoInicial, vDataEmissaoFinal, vDataCompInicial, vDataCompFinal: TDate;

implementation

{$R *.dfm}

uses UClassContaBancaria, UntPesquisar, UClassGlobal,
  UClassBorderoCompensarCartao, UDMBorderoCompCartao;

{ TFrmFtrBorderoCompCartao }

procedure TFrmFtrBorderoCompCartao.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TFrmFtrBorderoCompCartao.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    PreencherFiltros();
    if (vDataEmissaoFinal < vDataEmissaoInicial) then
    begin
      edtEmissaoFinal.SetFocus;
      raise Exception.Create('Data Emissão Final não pode ser menor que a Data Emissão Inicial - VERIFIQUE!!!');
    end;
    if (vDataCompFinal < vDataCompInicial) then
    begin
      edtEmissaoFinal.SetFocus;
      raise Exception.Create('Data Compensação Final não pode ser menor que a Data Compensação Inicial - VERIFIQUE!!!');
    end;
    UClassBorderoCompensarCartao.FiltrarQueryBorderoCompCartao(vBordero, vConta, vAgencia, vBanco, vDocumento, vStatus, vDataEmissaoInicial, vDataEmissaoFinal, vDataCompInicial, vDataCompFinal);
    Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoCompCartao.fdqryLISTA_BD_COMP_CARTAO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrBorderoCompCartao.CarregarDadosContaBancaria;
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

procedure TFrmFtrBorderoCompCartao.edtContaButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassContaBancaria.RetornarQueryPesquisa, 905, 400);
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

procedure TFrmFtrBorderoCompCartao.edtContaChange(Sender: TObject);
begin
  inherited;
  edtAgencia.Clear;
  edtBanco.Clear;
  edtNomeBanco.Clear;
end;

procedure TFrmFtrBorderoCompCartao.edtContaExit(Sender: TObject);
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

procedure TFrmFtrBorderoCompCartao.edtDtaCompInicialExit(Sender: TObject);
begin
  inherited;
  if ((edtDtaCompInicial.Date > 0) and (edtDataCompFinal.Date < edtDtaCompInicial.Date)) then
    edtDataCompFinal.Date := edtDtaCompInicial.Date;
end;

procedure TFrmFtrBorderoCompCartao.edtEmissaoInicialExit(Sender: TObject);
begin
  inherited;
  if ((edtEmissaoInicial.Date > 0) and (edtEmissaoFinal.Date < edtEmissaoInicial.Date)) then
    edtEmissaoFinal.Date := edtEmissaoInicial.Date;
end;

procedure TFrmFtrBorderoCompCartao.FormShow(Sender: TObject);
begin
  inherited;
  // Criar Objeto para passar dados por parametro
  vBordero      := EmptyStr;
  vConta      := EmptyStr;
  vAgencia := EmptyStr;
  vBanco := EmptyStr;
  vDocumento := EmptyStr;
  vStatus       := EmptyStr;

  vDataEmissaoInicial  := 0;
  vDataEmissaoFinal    := 0;
  vDataCompInicial  := 0;
  vDataCompFinal    := 0;

  edtBordero.SetFocus;
end;

procedure TFrmFtrBorderoCompCartao.PreencherFiltros;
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
    2 : vStatus := 'C';
  end;

  vDataEmissaoInicial  := edtEmissaoInicial.Date;
  vDataEmissaoFinal    := edtEmissaoFinal.Date;
  vDataCompInicial  := edtEmissaoInicial.Date;
  vDataCompFinal    := edtEmissaoFinal.Date;
end;

end.
