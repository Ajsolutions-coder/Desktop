unit UManVendaOrcamentoTouch;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, cxTextEdit, Vcl.StdCtrls, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls, UClassGlobal;

type
  TfrmManVendaOrcamentoTouch = class(TFrmManPadrao)
    grpNumero: TGroupBox;
    edtNumero: TcxTextEdit;
    GroupBox1: TGroupBox;
    edtQtde: TcxTextEdit;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure edtNumeroKeyPress(Sender: TObject; var Key: Char);
    procedure edtQtdeKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
    function Ret_Numero(Key: Char; Texto: string; EhDecimal: Boolean = False): Char;
  public
    { Public declarations }
    vIDOrcamento, vQtdePessoas: Integer;
  end;

var
  frmManVendaOrcamentoTouch: TfrmManVendaOrcamentoTouch;
  vPodeFechar: Boolean;
  vAbertura: TParametro;

implementation

uses
  UClassOrcamento;

{$R *.dfm}

procedure TfrmManVendaOrcamentoTouch.btnCancelarClick(Sender: TObject);
begin
  inherited;
  vPodeFechar := True;
  ModalResult := mrCancel;
end;

procedure TfrmManVendaOrcamentoTouch.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  vIDOrcamento := 0;
  if (Trim(edtNumero.Text) = EmptyStr) then
    Exit;
  try
    vIDOrcamento := UClassOrcamento.VerificaSeExisteComanda(StrToInt(edtNumero.Text));
    vQtdePessoas := StrToIntDef(edtQtde.Text, 0);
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

procedure TfrmManVendaOrcamentoTouch.edtNumeroKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  Key := Ret_Numero(Key, edtNumero.Text );
end;

procedure TfrmManVendaOrcamentoTouch.edtQtdeKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  Key := Ret_Numero(Key, edtQtde.Text );
end;

procedure TfrmManVendaOrcamentoTouch.FormShow(Sender: TObject);
begin
  inherited;
  vPodeFechar := False;
  edtNumero.SetFocus;
end;

function TfrmManVendaOrcamentoTouch.Ret_Numero(Key: Char; Texto: string;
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
