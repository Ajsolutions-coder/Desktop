unit UManNotaSerieD;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  cxTextEdit, cxStyles, cxClasses, Vcl.AppEvnts,
  Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls, db, JvExMask,
  JvToolEdit, JvBaseEdits, Vcl.Mask, ACBrBase, ACBrEnterTab;

type
  TfrmManNotaSerieD = class(TFrmManPadrao)
    lbl1: TLabel;
    edtNumero: TJvCalcEdit;
    edtDataVenda: TJvDateEdit;
    lbl2: TLabel;
    lbl3: TLabel;
    procedure btnCancelarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure edtNumeroKeyPress(Sender: TObject; var Key: Char);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure edtNumeroPropertiesChange(Sender: TObject);
    procedure edtNumeroKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtDataVendaExit(Sender: TObject);
    procedure edtNumeroExit(Sender: TObject);
  private
    { Private declarations }
    function Ret_Numero(Key: Char; Texto: string; EhDecimal: Boolean = False): Char;
    function VerificaIntervalo(vNumero: Integer): Boolean;
  public
    { Public declarations }
  end;

var
  frmManNotaSerieD: TfrmManNotaSerieD;

implementation

{$R *.dfm}

uses UPrincipal, UClassCupomFiscal,
  UClassNotaSerieD;

procedure TfrmManNotaSerieD.btnCancelarClick(Sender: TObject);
begin
  inherited;
  FrmPrincipal.lblNotaSerieD.Visible := False;
  Close;
end;

procedure TfrmManNotaSerieD.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  //Preenche a variavel que indica que é nota série D
  FrmPrincipal.vNotaSerieD := Trunc(edtNumero.Value);
  FrmPrincipal.vDataSerieD := edtDataVenda.Date;
  //Abrir cupom
  FrmPrincipal.AbrirCupomFiscal;
  Close;
end;

procedure TfrmManNotaSerieD.edtNumeroKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  Key := Ret_Numero(Key, edtNumero.Text);
  if (edtNumero.Text = EmptyStr) then
    Exit;
end;

procedure TfrmManNotaSerieD.edtNumeroPropertiesChange(Sender: TObject);
var
  vNumeroDigitado: Integer;
begin
  inherited;
  vNumeroDigitado := StrToInt(Trim(edtNumero.Text));
  if not(VerificaIntervalo(vNumeroDigitado)) then
    edtNumero.SetFocus;
end;

procedure TfrmManNotaSerieD.edtDataVendaExit(Sender: TObject);
begin
  inherited;
  if (UClassNotaSerieD.VerificaSeExisteNotaSerieD(Trunc(edtNumero.Value))) then
  begin
    UClassCupomFiscal.MostrarMensagem('Número Nota Fiscal de Venda a consumidor já existe.');
    edtNumero.Clear;
    edtNumero.SetFocus;
    Exit;
  end;
  if (edtNumero.Value > 0) and (edtDataVenda.Date > 0) then
  begin
    btnConfirmar.Enabled := True;
    btnConfirmar.SetFocus;
  end;
end;

procedure TfrmManNotaSerieD.edtNumeroExit(Sender: TObject);
begin
  inherited;
  if (UClassNotaSerieD.VerificaSeExisteNotaSerieD(Trunc(edtNumero.Value))) then
  begin
    UClassCupomFiscal.MostrarMensagem('Número Nota Fiscal de Venda a consumidor já existe.');
    edtNumero.Clear;
    edtNumero.SetFocus;
  end;
end;

procedure TfrmManNotaSerieD.edtNumeroKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  //Desabilita a tecla Menos (-)
  if (Key = VK_SUBTRACT) or (Key = VK_OEM_MINUS) then
  begin
    keybd_event(VK_BACK, 0, 0, 0);
    Exit;
  end;
  inherited;
end;

procedure TfrmManNotaSerieD.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  //Tecla [CTRL+F12] - Menu Fiscal
  if ((Shift = [ssCtrl]) and (Key = VK_F12)) then
  begin
    UClassCupomFiscal.MostrarMenuFiscal(vAbertura, true);
    Exit;
  end;
  inherited;
end;

procedure TfrmManNotaSerieD.FormShow(Sender: TObject);
begin
  inherited;
  Self.Height := 254;
  Self.Width  := 678;
  edtNumero.SetFocus;
  btnConfirmar.Enabled := False;
end;

function TfrmManNotaSerieD.Ret_Numero(Key: Char; Texto: string;
  EhDecimal: Boolean): Char;
var
  DecimalSeparator: Char;
begin
  if  not EhDecimal then
  begin
    if not(Key in ['1'..'9', Chr(8)]) then
        Key := #0;
  end
  else
  begin
    if  Key = #46 then
      Key := DecimalSeparator;
    if  not(Key in ['1'..'9', Chr(8), DecimalSeparator]) then
      Key := #0
    else
    if (Key = DecimalSeparator) and (Pos(Key, Texto) > 1 ) then
      Key := #0;
  end;
  Result := Key;
end;

function TfrmManNotaSerieD.VerificaIntervalo(vNumero: Integer): Boolean;
begin
  Result := True;
  if not((vNumero >= 1) and (vNumero <= 999999)) then
  begin
    UClassCupomFiscal.MostrarMensagem('Número fora do intervalo permitido. 1 a 999999.');
    Result := False;
  end;
end;

end.
