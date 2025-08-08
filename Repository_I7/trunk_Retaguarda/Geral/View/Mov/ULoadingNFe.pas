unit ULoadingNFe;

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
  TFrmLoadingNFe = class(TForm)
    JvGradient1: TJvGradient;
    lblMsg: TLabel;
    Image1: TImage;
    C: TImage;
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
  FrmLoadingNFe: TFrmLoadingNFe;
  JanelasCongeladas: Pointer;

implementation

{$R *.dfm}

{ TFrmLoadingNFe }

procedure TFrmLoadingNFe.ControlarGif;
begin
  //ACBrGIF1.Active := True;

end;

constructor TFrmLoadingNFe.Create(AOwner: TComponent; Msg, Acao: String);
begin
  inherited Create(AOwner);
  lblMsg.Caption := Msg;
  // desabilita todas as telas, exceto TelaAbertura
//  JanelasCongeladas := DisableTaskWindows( Self.Handle );
  lblMsg.Caption := Msg;
  mmoResposta.Visible := False;
  lblTitulo.Visible   := False;
  Self.Show;
  Self.Update;
  //vThread := Thread.Create(Self);
  //vThread.Start;
end;

procedure TFrmLoadingNFe.FormClose(Sender: TObject; var Action: TCloseAction);
begin
//  EnableTaskWindows( JanelasCongeladas ); // reabilita todas as telas
  //vThread.FreeOnTerminate := True;
  //vThread := nil;
end;

procedure TFrmLoadingNFe.mmoRespostaPropertiesChange(Sender: TObject);
begin
  mmoResposta.Visible := (Trim(mmoResposta.Lines.Text) <> EmptyStr);
  lblTitulo.Visible   := (Trim(mmoResposta.Lines.Text) <> EmptyStr);
  Self.Update;
end;

end.
