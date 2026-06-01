unit USplash;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxProgressBar, Vcl.StdCtrls,
  dxGDIPlusClasses, Vcl.ExtCtrls, JvExControls, JvGradient, dxSkinsCore,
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
  dxSkinXmas2008Blue, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxUIAClasses, dxSkinWXI;

type
  TFrmSplash = class(TForm)
    pnlTop: TPanel;
    JvGradient1: TJvGradient;
    Image1: TImage;
    lblMsg: TLabel;
    tmrProgresso: TTimer;
    pbProgresso: TcxProgressBar;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }


  public
    { Public declarations }
    constructor Create(AOwner: TComponent; Msg, Acao: String; pProgreesBar: Boolean = False);
  end;

var
  FrmSplash: TFrmSplash;

implementation

{$R *.dfm}

uses UDMBase, UClassGlobal;

{ TFrmSplash }

constructor TFrmSplash.Create(AOwner: TComponent; Msg, Acao: String; pProgreesBar: Boolean = False);
begin
  inherited Create(AOwner);
  lblMsg.Caption := Msg;
  // desabilita todas as telas, exceto TelaAbertura
//  JanelasCongeladas := DisableTaskWindows( Self.Handle );
  pbProgresso.Visible := pProgreesBar;
  if pbProgresso.Visible then
    Self.Height := 90
  else
    Self.Height := 70;


  Self.Show;
  Self.Update;
end;

procedure TFrmSplash.FormClose(Sender: TObject; var Action: TCloseAction);
begin
Action := caFree;
end;

procedure TFrmSplash.FormShow(Sender: TObject);
begin
  try
//    if DMBase.FundoGradiente <> '' then
//       JvGradient1.endColor := StringtoColor(DmBase.FundoGradiente);
  except
  end;
end;

end.
