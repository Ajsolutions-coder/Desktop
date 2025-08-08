unit UfrmManTecladoMesaTouch;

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
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  cxTextEdit, Vcl.Mask, JvExMask, JvToolEdit, JvBaseEdits;

type
  TfrmManTecladoMesaTouch = class(TFrmManPadrao)
    pnl1: TPanel;
    pnl5: TPanel;
    btnNum7: TBitBtn;
    btnNum8: TBitBtn;
    btnNum9: TBitBtn;
    pnl2: TPanel;
    btnNum4: TBitBtn;
    btnNum5: TBitBtn;
    btnNum6: TBitBtn;
    pnl3: TPanel;
    btnNum1: TBitBtn;
    btnNum2: TBitBtn;
    btnNum3: TBitBtn;
    pnl4: TPanel;
    btnNum0: TBitBtn;
    btnSair: TBitBtn;
    pnl9: TPanel;
    pnl6: TPanel;
    lbl1: TLabel;
    pnl7: TPanel;
    btnIncluir: TBitBtn;
    edtMesa: TJvCalcEdit;
    btnDelete: TBitBtn;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnDeleteClick(Sender: TObject);
    procedure btnSairClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnNum0Click(Sender: TObject);
    procedure btnNum1Click(Sender: TObject);
    procedure btnNum2Click(Sender: TObject);
    procedure btnNum3Click(Sender: TObject);
    procedure btnNum4Click(Sender: TObject);
    procedure btnNum5Click(Sender: TObject);
    procedure btnNum6Click(Sender: TObject);
    procedure btnNum7Click(Sender: TObject);
    procedure btnNum8Click(Sender: TObject);
    procedure btnNum9Click(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmManTecladoMesaTouch: TfrmManTecladoMesaTouch;
  vPodeFechar: Boolean;

implementation

uses
  UClassMesa;

{$R *.dfm}

procedure TfrmManTecladoMesaTouch.btnCancelarClick(Sender: TObject);
begin
  inherited;
  vPodeFechar := True;
  ModalResult := mrCancel;
end;

procedure TfrmManTecladoMesaTouch.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  vPodeFechar := True;
  ModalResult := mrOk;
end;

procedure TfrmManTecladoMesaTouch.btnDeleteClick(Sender: TObject);
var
  vTm: Integer;
begin
  inherited;
  vTm := Length(edtMesa.Text) - 1;
  if (vTm >= 0) then
    edtMesa.Text := Copy(edtMesa.Text, 1, vTm);
end;

procedure TfrmManTecladoMesaTouch.btnIncluirClick(Sender: TObject);
var
  vMesa: TMesa;
begin
  inherited;

  if (edtMesa.Text = EmptyStr) then
  begin
    MessageDlg('Digite o número da Mesa.', mtError, [mbOK], 0);
    Exit;
  end;

  vMesa := UClassMesa.RetornaDadosMesa(StrToInt(edtMesa.Text));
  try
    if (vMesa.MesId = 0) then
    begin
      MessageDlg('Número da Mesa não encontrado. Verifique.', mtError, [mbOK], 0);
      edtMesa.Clear;
    end
    else
      btnConfirmarClick(Sender);
  finally
    FreeAndNil(vMesa);
  end;
end;

procedure TfrmManTecladoMesaTouch.btnNum0Click(Sender: TObject);
begin
  inherited;
  edtMesa.Text := edtMesa.Text + '0';
end;

procedure TfrmManTecladoMesaTouch.btnNum1Click(Sender: TObject);
begin
  inherited;
  edtMesa.Text := edtMesa.Text + '1';
end;

procedure TfrmManTecladoMesaTouch.btnNum2Click(Sender: TObject);
begin
  inherited;
  edtMesa.Text := edtMesa.Text + '2';
end;

procedure TfrmManTecladoMesaTouch.btnNum3Click(Sender: TObject);
begin
  inherited;
  edtMesa.Text := edtMesa.Text + '3';
end;

procedure TfrmManTecladoMesaTouch.btnNum4Click(Sender: TObject);
begin
  inherited;
  edtMesa.Text := edtMesa.Text + '4';
end;

procedure TfrmManTecladoMesaTouch.btnNum5Click(Sender: TObject);
begin
  inherited;
  edtMesa.Text := edtMesa.Text + '5';
end;

procedure TfrmManTecladoMesaTouch.btnNum6Click(Sender: TObject);
begin
  inherited;
  edtMesa.Text := edtMesa.Text + '6';
end;

procedure TfrmManTecladoMesaTouch.btnNum7Click(Sender: TObject);
begin
  inherited;
  edtMesa.Text := edtMesa.Text + '7';
end;

procedure TfrmManTecladoMesaTouch.btnNum8Click(Sender: TObject);
begin
  inherited;
  edtMesa.Text := edtMesa.Text + '8';
end;

procedure TfrmManTecladoMesaTouch.btnNum9Click(Sender: TObject);
begin
  inherited;
  edtMesa.Text := edtMesa.Text + '9';
end;

procedure TfrmManTecladoMesaTouch.btnSairClick(Sender: TObject);
begin
  inherited;
  btnCancelarClick(Sender);
end;

procedure TfrmManTecladoMesaTouch.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  inherited;
  CanClose := vPodeFechar;
end;

procedure TfrmManTecladoMesaTouch.FormKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_NUMPAD0) then
  begin
    btnNum0Click(Sender);
    Key := 0;
    Exit;
  end
  else
  if (Key = VK_NUMPAD1) then
  begin
    btnNum1Click(Sender);
    Key := 0;
    Exit;
  end
  else
  if (Key = VK_NUMPAD2) then
  begin
    btnNum2Click(Sender);
    Key := 0;
    Exit;
  end
  else
  if (Key = VK_NUMPAD3) then
  begin
    btnNum3Click(Sender);
    Key := 0;
    Exit;
  end
  else
  if (Key = VK_NUMPAD4) then
  begin
    btnNum4Click(Sender);
    Key := 0;
    Exit;
  end
  else
  if (Key = VK_NUMPAD5) then
  begin
    btnNum5Click(Sender);
    Key := 0;
    Exit;
  end
  else
  if (Key = VK_NUMPAD6) then
  begin
    btnNum6Click(Sender);
    Key := 0;
    Exit;
  end
  else
  if (Key = VK_NUMPAD7) then
  begin
    btnNum7Click(Sender);
    Key := 0;
    Exit;
  end
  else
  if (Key = VK_NUMPAD8) then
  begin
    btnNum8Click(Sender);
    Key := 0;
    Exit;
  end
  else
  if (Key = VK_NUMPAD9) then
  begin
    btnNum9Click(Sender);
    Key := 0;
    Exit;
  end
  else
  if (Key = VK_DELETE) then
  begin
    btnDeleteClick(Sender);
    Key := 0;
    Exit;
  end
  else
  if (Key = VK_RETURN) then
  begin
    btnIncluirClick(Sender);
    Key := 0;
    Exit;
  end
  else
  if (Key = VK_ESCAPE) then
  begin
    btnSairClick(Sender);
    Key := 0;
    Exit;
  end
end;

procedure TfrmManTecladoMesaTouch.FormShow(Sender: TObject);
begin
  inherited;
  vPodeFechar := False;
end;

end.
