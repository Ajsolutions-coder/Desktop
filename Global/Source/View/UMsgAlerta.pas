unit UMsgAlerta;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, dxGDIPlusClasses,
  Vcl.ExtCtrls, JvExControls, JvGradient, cxGraphics, cxControls,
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
  dxSkinXmas2008Blue, cxLabel, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light;

type
  TFrmMsgAlerta = class(TForm)
    pnlTop: TPanel;
    JvGradient1: TJvGradient;
    Image1: TImage;
    lblTitulo: TLabel;
    lblEscFechar: TLabel;
    lblMsg: TcxLabel;
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure lblMsgClick(Sender: TObject);
  private
    { Private declarations }
    var
  vTipo : string;
  vPodeFechar: Boolean;

  public
    { Public declarations }
    constructor Create(AOwner: TComponent; Msg, Tipo: String);
  end;

var
  FrmMsgAlerta: TFrmMsgAlerta;

implementation

{$R *.dfm}

{ TFrmMsgAlerta }

// TIPO = LOADING "MOSTRA MSG ENQUANTO PROCESSA ALGO"
// TIPO = ALERTA  "MOTRA MSG NA TELA E Só FECHA TELA COM ESC"
constructor TFrmMsgAlerta.Create(AOwner: TComponent; Msg, Tipo: String);
begin
  inherited Create(AOwner);
  lblMsg.Caption := Msg;
  vPodeFechar := False;
  vTipo := Tipo;
  lblEscFechar.Visible := Tipo = 'ALERTA';
  if (Tipo = 'LOADING') then
  begin
    lblTitulo.Caption := 'AGUARDE ...';
    Self.Show;
    Self.Update;
  end
  else
    lblTitulo.Caption := 'ATENÇÃO!'
end;

procedure TFrmMsgAlerta.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  CanClose := vPodeFechar;
end;

procedure TFrmMsgAlerta.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (vTipo <> 'LOADING') and (key = VK_ESCAPE) then
  begin
    vPodeFechar := True;
    Self.Close;
  end;
end;

procedure TFrmMsgAlerta.lblMsgClick(Sender: TObject);
begin
  if (vTipo <> 'LOADING') then
  begin
    vPodeFechar := True;
    Self.Close;
  end;
end;

end.
