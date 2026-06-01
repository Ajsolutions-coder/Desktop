unit ULoadingiMendes;

interface

uses
  System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.ExtCtrls,
  Vcl.StdCtrls, StrUtils, SysUtils, Vcl.Graphics,
  JvGradient, dxGDIPlusClasses, JvExControls, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinMetropolis, dxSkinMetropolisDark,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, cxTextEdit, cxMemo,
  cxProgressBar, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinWXI, dxUIAClasses, ACBrGIF,
  JvAnimatedImage, JvGIFCtrl;

type
  TFrmLoadingiMendes = class(TForm)
    pnlTop: TPanel;
    mmoResposta: TcxMemo;
    pnl1: TPanel;
    jvgfnmtr1: TJvGIFAnimator;
    procedure mmoRespostaPropertiesChange(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormDestroy(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    var
      vAcao: String;

  public
    { Public declarations }
    constructor Create(AOwner: TComponent; Msg, Acao: String);
    procedure ControlarGif;
  end;

var
  FrmLoadingiMendes: TFrmLoadingiMendes;
  JanelasCongeladas: Pointer;

implementation

{$R *.dfm}

uses UDMBase;

{ TFrmLoadingiMendes }

procedure TFrmLoadingiMendes.ControlarGif;
begin

end;

constructor TFrmLoadingiMendes.Create(AOwner: TComponent; Msg, Acao: String);
begin
  inherited Create(AOwner);
  vAcao := Acao;
  Self.Show;
  Self.Update;
end;

procedure TFrmLoadingiMendes.FormClose(Sender: TObject; var Action: TCloseAction);
begin
 Action := caFree;
end;

procedure TFrmLoadingiMendes.FormDestroy(Sender: TObject);
begin
   Self.Visible := false;
end;

procedure TFrmLoadingiMendes.FormShow(Sender: TObject);
begin
  Self.BringToFront;
end;

procedure TFrmLoadingiMendes.mmoRespostaPropertiesChange(Sender: TObject);
begin
  mmoResposta.Visible := (Trim(mmoResposta.Lines.Text) <> EmptyStr);
  //lblTitulo.Visible   := (Trim(mmoResposta.Lines.Text) <> EmptyStr);
  Self.Update;
end;

end.
