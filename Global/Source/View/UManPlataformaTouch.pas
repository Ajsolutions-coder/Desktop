unit UManPlataformaTouch;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, cxLabel, cxDBLabel, Vcl.ExtCtrls, Vcl.DBCGrids, Vcl.StdCtrls, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  Vcl.ComCtrls, Vcl.Buttons;

type
  TfrmManPlataformaTouch = class(TFrmManPadrao)
    pnlCategoria: TPanel;
    lbl3: TLabel;
    dbctrlgrdPlataforma: TDBCtrlGrid;
    imgPlataforma: TImage;
    cxdblblDEL_NOME: TcxDBLabel;
    procedure dbctrlgrdPlataformaPaintPanel(DBCtrlGrid: TDBCtrlGrid; Index: Integer);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmManPlataformaTouch: TfrmManPlataformaTouch;
  vSemFoto: string;

implementation

uses
  UDMOrcamento;

{$R *.dfm}

procedure TfrmManPlataformaTouch.dbctrlgrdPlataformaPaintPanel(DBCtrlGrid: TDBCtrlGrid; Index: Integer);
var
  vArqImagem: String;
begin
  inherited;
  if (DMOrcamento.fdqryLISTA_PLATAFORMA.RecordCount > 0) then
  begin
    vArqImagem := DMOrcamento.fdqryTB_ECFECF_CAMINHO_IMAGENS.AsString +
                  '\' +
                  DMOrcamento.fdqryLISTA_PLATAFORMADEL_IMAGEM.AsString;

    if FileExists(vArqImagem) then
      imgPlataforma.Picture.LoadFromFile(vArqImagem)
    else
      imgPlataforma.Picture.LoadFromFile(vSemFoto);
  end
  else
    imgPlataforma.Picture := nil;
end;

procedure TfrmManPlataformaTouch.FormShow(Sender: TObject);
begin
  inherited;
  vSemFoto := DMOrcamento.fdqryTB_ECFECF_CAMINHO_IMAGENS.AsString + '/SemFoto.Jpg';
end;

end.
