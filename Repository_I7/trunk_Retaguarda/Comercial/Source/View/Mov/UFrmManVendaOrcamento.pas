unit UFrmManVendaOrcamento;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, Vcl.StdCtrls,
  JvExMask, JvToolEdit, JvBaseEdits, cxStyles, cxClasses, Vcl.AppEvnts,
  Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls, dxSkinsCore,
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
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer,
  cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalc, UClassGlobal,
  dxSkinMetropolis, dxSkinMetropolisDark, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, ACBrBase, ACBrEnterTab;

type
  TfrmManVendaOrcamento = class(TFrmManPadrao)
    edtNumero: TcxTextEdit;
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure edtNumeroKeyPress(Sender: TObject; var Key: Char);
    procedure edtNumeroKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
    function Ret_Numero(Key: Char; Texto: string; EhDecimal: Boolean = False): Char;
  public
    { Public declarations }
    vIDOrcamento: Integer;
  end;

var
  frmManVendaOrcamento: TfrmManVendaOrcamento;
  vPodeFechar: Boolean;
  vAbertura: TParametro;

implementation

{$R *.dfm}

uses UDMOrcamento, UClassOrcamento;

procedure TfrmManVendaOrcamento.btnCancelarClick(Sender: TObject);
begin
  inherited;
  vPodeFechar := True;
  ModalResult := mrCancel;
end;

procedure TfrmManVendaOrcamento.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  vIDOrcamento := 0;
  if (Trim(edtNumero.Text) = EmptyStr) then
    Exit;
  try
    vIDOrcamento := UClassOrcamento.VerificaSeExisteComanda(StrToInt(edtNumero.Text));

    if (vIDOrcamento > 0) then
    begin
      vPodeFechar := True;
      ModalResult := mrOk;
    end
    else
    begin
      MessageDlg('Nenhum registro encontrado.', mtError, [mbOK], 0);
      edtNumero.SetFocus;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManVendaOrcamento.edtNumeroKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((Key = VK_RETURN) and not(Trim(edtNumero.Text) = Emptystr)) then
    btnConfirmar.Click;
end;

procedure TfrmManVendaOrcamento.edtNumeroKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  Key := Ret_Numero(Key, edtNumero.Text);
end;

procedure TfrmManVendaOrcamento.FormShow(Sender: TObject);
begin
  inherited;
  vPodeFechar := False;
  edtNumero.SetFocus;
end;

function TfrmManVendaOrcamento.Ret_Numero(Key: Char; Texto: string;
  EhDecimal: Boolean): Char;
var
  DecimalSeparator: Char;
begin
  if  not EhDecimal then
  begin
    if not(Key in ['0'..'9', Chr(8)]) then
        Key := #0;
  end
  else
  begin
    if  Key = #46 then
      Key := DecimalSeparator;
    if  not(Key in ['0'..'9', Chr(8), DecimalSeparator]) then
      Key := #0
    else
    if (Key = DecimalSeparator) and (Pos(Key, Texto) > 0 ) then
      Key := #0;
  end;
  Result := Key;
end;

end.
