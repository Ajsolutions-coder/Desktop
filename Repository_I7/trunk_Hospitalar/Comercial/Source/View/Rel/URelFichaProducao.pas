unit URelFichaProducao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, RDprint, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.Buttons, Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, UClassGlobal,
  cxGroupBox, cxRadioGroup;

type
  TFrmRelFichaProducao = class(TFrmRelPadrao)
    rgFicha: TcxRadioGroup;
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmRelFichaProducao: TFrmRelFichaProducao;
  ParametroAbertura : TParametro;

implementation

{$R *.dfm}

uses UDMFichaProducao, UClassFichaProducao;

procedure TFrmRelFichaProducao.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  if rgFicha.ItemIndex = 0 then  // Modelo 01
  begin
     try
     ParametroAbertura.pInteger01 := DMFichaProducao.fdqryLISTA_FICHA_PRODUCAOFPRD_ID.AsInteger;
     UClassFichaProducao.ImprimirFichaProducaoModelo01(ParametroAbertura);
     except
        on E : Exception do
        begin
           MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
           Self.Close;
        end;
     end;
  end
  else     // Modelo 02
  begin
     try
     ParametroAbertura.pInteger01 := DMFichaProducao.fdqryLISTA_FICHA_PRODUCAOFPRD_ID.AsInteger;
     UClassFichaProducao.ImprimirFichaProducaoModelo02(ParametroAbertura);
     except
        on E : Exception do
        begin
           MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
           Self.Close;
        end;
     end;
  end;
end;

end.
