unit UManConsultaChequeCMC7;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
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
  dxSkinWhiteprint, dxSkinXmas2008Blue, JvDBControls, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, JvToolEdit,
  JvExStdCtrls, JvCombobox, JvDBCombobox, cxDBEdit, Vcl.Mask, JvExMask,
  JvBaseEdits, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray;

type
  TfrmManConsultaChequeCMC7 = class(TFrmManPadrao)
    pnlFiltro: TPanel;
    pnlDadosCheque: TPanel;
    GroupBox1: TGroupBox;
    grpFiltroCMC7: TGroupBox;
    edtFiltraCMC7: TcxTextEdit;
    lbl1: TLabel;
    lbl2: TLabel;
    lbl3: TLabel;
    lbl4: TLabel;
    lbl5: TLabel;
    lbl6: TLabel;
    lbl7: TLabel;
    lbl8: TLabel;
    lbl9: TLabel;
    lbl10: TLabel;
    lbl11: TLabel;
    lbl12: TLabel;
    lbl13: TLabel;
    lbl14: TLabel;
    lbl15: TLabel;
    lbl16: TLabel;
    lbl17: TLabel;
    edtCHR_VALOR_CHEQUE: TJvDBCalcEdit;
    edtCHR_ID: TcxDBTextEdit;
    edtCHR_NUMERO_CHEQUE: TcxDBTextEdit;
    cbbCHR_STATUS: TJvDBComboBox;
    cbbCHR_SITUACAO: TJvDBComboBox;
    edtCHR_DT_EMISSAO: TJvDBDateEdit;
    edtCHR_DT_VENCIMENTO: TJvDBDateEdit;
    edtCHR_NUMERO_AGENCIA: TcxDBTextEdit;
    edtCHR_NUMERO_CONTA: TcxDBTextEdit;
    cbbCHR_BANCO: TcxDBLookupComboBox;
    edtCHR_VENCIMENTO_ORIGINAL: TJvDBDateEdit;
    cbbCHR_TIPO_CHEQUE: TJvDBComboBox;
    edtEMT_RSOCIAL_NOME: TcxTextEdit;
    edtEMT_CNPJ_CPF: TcxTextEdit;
    edtCHR_CMC7: TcxDBTextEdit;
    dbedtCHR_CLIENTE: TJvDBComboEdit;
    edtRazaoSocial: TcxTextEdit;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure edtFiltraCMC7Exit(Sender: TObject);
  private
    { Private declarations }
    procedure CarregarDadosEmitente;
    procedure CarregarDadosCliente;
  public
    { Public declarations }
  end;

var
  frmManConsultaChequeCMC7: TfrmManConsultaChequeCMC7;

implementation

{$R *.dfm}

uses UClassChequeRecebido, UDMChequeRecebido, UClassGlobal, UClassCliente;

procedure TfrmManConsultaChequeCMC7.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmManConsultaChequeCMC7.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  if (edtFiltraCMC7.Text <> EmptyStr) then
    ModalResult := mrOk
  else
  begin
    MessageDlg('Nenhum CMC7 digitado. Digite e tente novamente', mtError, [mbOK], 0);
    edtFiltraCMC7.SetFocus;
  end;
end;

procedure TfrmManConsultaChequeCMC7.CarregarDadosCliente;
var
  vCliente: TCliente;
begin
  if (dbedtCHR_CLIENTE.Text = EmptyStr) then
  begin
    edtRazaoSocial.Clear;
    Exit;
  end;
  vCliente := UClassCliente.RetornarDadosCliente(StrToInt(dbedtCHR_CLIENTE.Text));
  try
    edtRazaoSocial.Text := vCliente.CliRSocialNome;
  finally
    FreeAndNil(vCliente);
  end;
end;

procedure TfrmManConsultaChequeCMC7.CarregarDadosEmitente;
var
  objChequeEmitente: TChequeEmitente;
begin
  if ((cbbCHR_BANCO.Text = EmptyStr) or (edtCHR_NUMERO_AGENCIA.Text = EmptyStr) or (edtCHR_NUMERO_CONTA.Text = EmptyStr)) then
    Exit;
  objChequeEmitente := UClassChequeRecebido.RetornarDadosEmitente(Trim(cbbCHR_BANCO.Text), Trim(edtCHR_NUMERO_AGENCIA.Text), Trim(edtCHR_NUMERO_CONTA.Text));
  try
    edtEMT_RSOCIAL_NOME.Text := objChequeEmitente.EmtRSocialNome;
    edtEMT_CNPJ_CPF.Text := objChequeEmitente.EmtCNPJCPF;
  finally
    FreeAndNil(objChequeEmitente);
  end;
end;

procedure TfrmManConsultaChequeCMC7.edtFiltraCMC7Exit(Sender: TObject);
begin
  inherited;
  if (edtFiltraCMC7.Text <> EmptyStr) then
  begin
    UClassChequeRecebido.AbrirQueryPesquisaCMC7(edtFiltraCMC7.Text);
    CarregarDadosEmitente;
    CarregarDadosCliente;
  end;
end;

procedure TfrmManConsultaChequeCMC7.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  //fecho a query
  //UClassChequeRecebido.FecharQueryPesquisaCMC7;
end;

procedure TfrmManConsultaChequeCMC7.FormShow(Sender: TObject);
begin
  inherited;
  edtFiltraCMC7.SetFocus;
end;

end.
