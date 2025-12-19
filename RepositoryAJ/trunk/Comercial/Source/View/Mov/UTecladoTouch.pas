unit UTecladoTouch;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Buttons, Vcl.Mask,
  JvExMask, JvToolEdit, JvBaseEdits, Vcl.ExtCtrls, cxGraphics, cxControls,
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
  dxSkinXmas2008Blue, cxTextEdit, StrUtils, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxGDIPlusClasses, JvExExtCtrls, JvShape;

type
  TFrmTecladoTouch = class(TForm)
    pnl8: TPanel;
    Panel1: TPanel;
    Panel2: TPanel;
    pnl5: TPanel;
    pnl2: TPanel;
    pnl3: TPanel;
    pnl4: TPanel;
    img9: TImage;
    img8: TImage;
    img7: TImage;
    img4: TImage;
    img5: TImage;
    img6: TImage;
    img1: TImage;
    img2: TImage;
    img3: TImage;
    imgDelete: TImage;
    img0: TImage;
    imgLimpar: TImage;
    imgEnter: TImage;
    imgEsc: TImage;
    imgVirgula: TImage;
    jvshp1: TJvShape;
    lblCaption: TLabel;
    jvshp2: TJvShape;
    edtResultado: TcxTextEdit;
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnNum7Click(Sender: TObject);
    procedure btnNum8Click(Sender: TObject);
    procedure btnNum9Click(Sender: TObject);
    procedure btnNum4Click(Sender: TObject);
    procedure btnNum5Click(Sender: TObject);
    procedure btnNum6Click(Sender: TObject);
    procedure btnNum1Click(Sender: TObject);
    procedure btnNum2Click(Sender: TObject);
    procedure btnNum3Click(Sender: TObject);
    procedure btnNum0Click(Sender: TObject);
    procedure btnDeleteClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure btnSairClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnVirgulaClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }

  public
    { Public declarations }
    var
      vResultado: string;
      vDigitou: Boolean;
  end;

var
  FrmTecladoTouch: TFrmTecladoTouch;

implementation

{$R *.dfm}

uses UClassGlobal;

procedure TFrmTecladoTouch.BitBtn1Click(Sender: TObject);
begin
  edtResultado.Text := '';
end;

procedure TFrmTecladoTouch.btnDeleteClick(Sender: TObject);
var
  vTm: Integer;
begin
  inherited;
  vDigitou := True;
  vTm := Length(edtResultado.Text) - 1;
  if (vTm >= 0) then
    edtResultado.Text := Copy(edtResultado.Text, 1, vTm);
end;

procedure TFrmTecladoTouch.btnIncluirClick(Sender: TObject);
begin
  vResultado := edtResultado.Text;
  ModalResult := mrOk;
end;

procedure TFrmTecladoTouch.btnNum0Click(Sender: TObject);
begin
  edtResultado.Text := iif(vDigitou, edtResultado.Text  + '0', '0');
  vDigitou := True;
end;

procedure TFrmTecladoTouch.btnNum1Click(Sender: TObject);
begin
  edtResultado.Text := iif(vDigitou, edtResultado.Text  + '1', '1');
  vDigitou := True;
end;

procedure TFrmTecladoTouch.btnNum2Click(Sender: TObject);
begin
  edtResultado.Text := iif(vDigitou, edtResultado.Text  + '2', '2');
  vDigitou := True;
end;

procedure TFrmTecladoTouch.btnNum3Click(Sender: TObject);
begin
  edtResultado.Text := iif(vDigitou, edtResultado.Text  + '3', '3');
  vDigitou := True;
end;

procedure TFrmTecladoTouch.btnNum4Click(Sender: TObject);
begin
  edtResultado.Text := iif(vDigitou, edtResultado.Text  + '4', '4');
  vDigitou := True;
end;

procedure TFrmTecladoTouch.btnNum5Click(Sender: TObject);
begin
  edtResultado.Text := iif(vDigitou, edtResultado.Text  + '5', '5');
  vDigitou := True;
end;

procedure TFrmTecladoTouch.btnNum6Click(Sender: TObject);
begin
  edtResultado.Text := iif(vDigitou, edtResultado.Text  + '6', '6');
  vDigitou := True;
end;

procedure TFrmTecladoTouch.btnNum7Click(Sender: TObject);
begin
  edtResultado.Text := iif(vDigitou, edtResultado.Text  + '7', '7');
  vDigitou := True;
end;

procedure TFrmTecladoTouch.btnNum8Click(Sender: TObject);
begin
  edtResultado.Text := iif(vDigitou, edtResultado.Text  + '8', '8');
  vDigitou := True;
end;

procedure TFrmTecladoTouch.btnNum9Click(Sender: TObject);
begin
  edtResultado.Text := iif(vDigitou, edtResultado.Text  + '9', '9');
  vDigitou := True;
end;

procedure TFrmTecladoTouch.btnSairClick(Sender: TObject);
begin
  vResultado := EmptyStr;
  ModalResult := mrCancel;
end;

procedure TFrmTecladoTouch.btnVirgulaClick(Sender: TObject);
begin
  if (vDigitou) and (PosEx(',', edtResultado.text) > 0) then
    exit;

  if (edtResultado.Text = EmptyStr) or not(vDigitou) then
    edtResultado.Text := '0,'
  else
    edtResultado.Text := edtResultado.Text  + ',';

  vDigitou := True;
end;

procedure TFrmTecladoTouch.FormCreate(Sender: TObject);
begin
  Self.DoubleBuffered := True;
end;

procedure TFrmTecladoTouch.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
//    if (Key = VK_NUMPAD0) then
//  begin
//    btnNum0Click(Sender);
//    Key := 0;
//    Exit;
//  end
//  else
//  if (Key = VK_NUMPAD1) then
//  begin
//    btnNum1Click(Sender);
//    Key := 0;
//    Exit;
//  end
//  else
//  if (Key = VK_NUMPAD2) then
//  begin
//    btnNum2Click(Sender);
//    Key := 0;
//    Exit;
//  end
//  else
//  if (Key = VK_NUMPAD3) then
//  begin
//    btnNum3Click(Sender);
//    Key := 0;
//    Exit;
//  end
//  else
//  if (Key = VK_NUMPAD4) then
//  begin
//    btnNum4Click(Sender);
//    Key := 0;
//    Exit;
//  end
//  else
//  if (Key = VK_NUMPAD5) then
//  begin
//    btnNum5Click(Sender);
//    Key := 0;
//    Exit;
//  end
//  else
//  if (Key = VK_NUMPAD6) then
//  begin
//    btnNum6Click(Sender);
//    Key := 0;
//    Exit;
//  end
//  else
//  if (Key = VK_NUMPAD7) then
//  begin
//    btnNum7Click(Sender);
//    Key := 0;
//    Exit;
//  end
//  else
//  if (Key = VK_NUMPAD8) then
//  begin
//    btnNum8Click(Sender);
//    Key := 0;
//    Exit;
//  end
//  else
//  if (Key = VK_NUMPAD9) then
//  begin
//    btnNum9Click(Sender);
//    Key := 0;
//    Exit;
//  end
//  else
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

procedure TFrmTecladoTouch.FormShow(Sender: TObject);
begin
  vDigitou := False;
  //DMHistoricoLigacoes.tmrLigacoes.Enabled := False;
  lblCaption.Caption := Self.Caption;
  edtResultado.SetFocus;
end;

end.
