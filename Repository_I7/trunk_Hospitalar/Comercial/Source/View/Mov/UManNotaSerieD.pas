unit UManNotaSerieD;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, JvToolEdit, Vcl.StdCtrls,
  Vcl.Mask, JvExMask, JvBaseEdits, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls;

type
  TfrmManNotaSerieD = class(TFrmManPadrao)
    lbl2: TLabel;
    edtNumero: TJvCalcEdit;
    edtDataVenda: TJvDateEdit;
    lbl3: TLabel;
    procedure edtNumeroExit(Sender: TObject);
    procedure edtNumeroKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtDataVendaExit(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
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

uses UClassOrcamento, UClassNotaSerieD;

procedure TfrmManNotaSerieD.btnCancelarClick(Sender: TObject);
begin
  inherited;
  ModalResult := mrCancel;
end;

procedure TfrmManNotaSerieD.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  ModalResult := mrOk;
end;

procedure TfrmManNotaSerieD.edtDataVendaExit(Sender: TObject);
begin
  inherited;
  if (UClassNotaSerieD.VerificaSeExisteNotaSerieD(Trunc(edtNumero.Value))) then
  begin
    UClassOrcamento.MostrarMensagem('Número Nota Fiscal de Venda a consumidor já existe.');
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
    UClassOrcamento.MostrarMensagem('Número Nota Fiscal de Venda a consumidor já existe.');
    edtNumero.Clear;
    edtNumero.SetFocus;
  end;
end;

procedure TfrmManNotaSerieD.edtNumeroKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  //Desabilita a tecla Menos (-)
  if (Key = VK_SUBTRACT) or (Key = VK_OEM_MINUS) then
  begin
    keybd_event(VK_BACK, 0, 0, 0);
    Exit;
  end;
  inherited;
end;

procedure TfrmManNotaSerieD.FormShow(Sender: TObject);
begin
  inherited;
  Self.Height := 247;
  Self.Width  := 678;
  edtNumero.SetFocus;
  btnConfirmar.Enabled := False;
  PodeFechar := False;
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
    UClassOrcamento.MostrarMensagem('Número fora do intervalo permitido. 1 a 999999.');
    Result := False;
  end;
end;

end.
