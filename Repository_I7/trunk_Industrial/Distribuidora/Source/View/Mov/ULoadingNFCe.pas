unit ULoadingNFCe;

interface

uses
  System.Classes, StrUtils, SysUtils,
  Vcl.Controls, Vcl.Forms, Vcl.ExtCtrls,
  Vcl.StdCtrls,
  JvGradient, dxGDIPlusClasses, JvExControls, cxGraphics, cxControls,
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
  dxSkinXmas2008Blue, cxTextEdit, cxMemo;

type
  TFrmLoadingNFCe = class(TForm)
    JvGradient1: TJvGradient;
    lblMsg: TLabel;
    Image1: TImage;
    lblAguarde: TLabel;
    lblTitulo: TLabel;
    mmoResposta: TcxMemo;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure mmoRespostaPropertiesChange(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    constructor Create(AOwner: TComponent; Msg, Acao: String);
    procedure ControlarGif;
  end;

var
  FrmLoadingNFCe: TFrmLoadingNFCe;
  JanelasCongeladas: Pointer;

implementation

{$R *.dfm}

{ TFrmLoadingNFCe }

procedure TFrmLoadingNFCe.ControlarGif;
begin
  //ACBrGIF1.Active := True;

end;

constructor TFrmLoadingNFCe.Create(AOwner: TComponent; Msg, Acao: String);
begin
  inherited Create(AOwner);
  lblMsg.Caption := Msg;
  mmoResposta.Text := Msg;
  Self.Show;
  Self.Update;
end;

procedure TFrmLoadingNFCe.FormClose(Sender: TObject; var Action: TCloseAction);
begin
//  EnableTaskWindows( JanelasCongeladas ); // reabilita todas as telas
  //vThread.FreeOnTerminate := True;
  //vThread := nil;
  Action := caFree;
  Self := nil;
end;

procedure TFrmLoadingNFCe.mmoRespostaPropertiesChange(Sender: TObject);
begin
  mmoResposta.Visible := (Trim(mmoResposta.Lines.Text) <> EmptyStr);
  lblTitulo.Visible   := (Trim(mmoResposta.Lines.Text) <> EmptyStr);
  Self.Update;
end;

end.
