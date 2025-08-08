unit UfrmManTecladoVendedorTouch;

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
  TfrmManTecladoVendedorTouch = class(TFrmManPadrao)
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
    edtVendedor: TJvCalcEdit;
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
  frmManTecladoVendedorTouch: TfrmManTecladoVendedorTouch;
  vPodeFechar: Boolean;

implementation

uses
  UClassVendedor;

{$R *.dfm}

procedure TfrmManTecladoVendedorTouch.btnCancelarClick(Sender: TObject);
begin
  inherited;
  vPodeFechar := True;
  ModalResult := mrCancel;
end;

procedure TfrmManTecladoVendedorTouch.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  vPodeFechar := True;
  ModalResult := mrOk;
end;

procedure TfrmManTecladoVendedorTouch.btnDeleteClick(Sender: TObject);
var
  vTm: Integer;
begin
  inherited;
  vTm := Length(edtVendedor.Text) - 1;
  if (vTm >= 0) then
    edtVendedor.Text := Copy(edtVendedor.Text, 1, vTm);
end;

procedure TfrmManTecladoVendedorTouch.btnIncluirClick(Sender: TObject);
var
  vVendedor: TVendedor;
begin
  inherited;

  if (edtVendedor.Text = EmptyStr) then
  begin
    MessageDlg('Digite o número do vendedor.', mtError, [mbOK], 0);
    Exit;
  end;

  vVendedor := UClassVendedor.RetornarDadosVendedor(StrToInt(edtVendedor.Text));
  try
    if (vVendedor.VdrId = 0) then
    begin
      MessageDlg('Número do vendedor não encontrado. Verifique.', mtError, [mbOK], 0);
      edtVendedor.Clear;
    end
    else
      btnConfirmarClick(Sender);
  finally
    FreeAndNil(vVendedor);
  end;
end;

procedure TfrmManTecladoVendedorTouch.btnNum0Click(Sender: TObject);
begin
  inherited;
  edtVendedor.Text := edtVendedor.Text + '0';
end;

procedure TfrmManTecladoVendedorTouch.btnNum1Click(Sender: TObject);
begin
  inherited;
  edtVendedor.Text := edtVendedor.Text + '1';
end;

procedure TfrmManTecladoVendedorTouch.btnNum2Click(Sender: TObject);
begin
  inherited;
  edtVendedor.Text := edtVendedor.Text + '2';
end;

procedure TfrmManTecladoVendedorTouch.btnNum3Click(Sender: TObject);
begin
  inherited;
  edtVendedor.Text := edtVendedor.Text + '3';
end;

procedure TfrmManTecladoVendedorTouch.btnNum4Click(Sender: TObject);
begin
  inherited;
  edtVendedor.Text := edtVendedor.Text + '4';
end;

procedure TfrmManTecladoVendedorTouch.btnNum5Click(Sender: TObject);
begin
  inherited;
  edtVendedor.Text := edtVendedor.Text + '5';
end;

procedure TfrmManTecladoVendedorTouch.btnNum6Click(Sender: TObject);
begin
  inherited;
  edtVendedor.Text := edtVendedor.Text + '6';
end;

procedure TfrmManTecladoVendedorTouch.btnNum7Click(Sender: TObject);
begin
  inherited;
  edtVendedor.Text := edtVendedor.Text + '7';
end;

procedure TfrmManTecladoVendedorTouch.btnNum8Click(Sender: TObject);
begin
  inherited;
  edtVendedor.Text := edtVendedor.Text + '8';
end;

procedure TfrmManTecladoVendedorTouch.btnNum9Click(Sender: TObject);
begin
  inherited;
  edtVendedor.Text := edtVendedor.Text + '9';
end;

procedure TfrmManTecladoVendedorTouch.btnSairClick(Sender: TObject);
begin
  inherited;
  btnCancelarClick(Sender);
end;

procedure TfrmManTecladoVendedorTouch.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  inherited;
  CanClose := vPodeFechar;
end;

procedure TfrmManTecladoVendedorTouch.FormKeyDown(Sender: TObject;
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

procedure TfrmManTecladoVendedorTouch.FormShow(Sender: TObject);
begin
  inherited;
  vPodeFechar := False;
end;

end.
