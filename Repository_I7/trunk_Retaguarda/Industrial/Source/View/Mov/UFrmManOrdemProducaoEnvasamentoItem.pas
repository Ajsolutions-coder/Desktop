unit UFrmManOrdemProducaoEnvasamentoItem;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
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
  dxSkinXmas2008Blue, JvExMask, JvToolEdit, JvBaseEdits, JvDBControls,
  Vcl.StdCtrls, Vcl.Mask, Vcl.DBCtrls, cxTextEdit, cxDBEdit, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons,
  Vcl.ExtCtrls;

type
  TfrmFrmManOrdemProducaoEnvasamentoItem = class(TFrmManPadrao)
    grpItem: TGroupBox;
    lbl3: TLabel;
    lbl7: TLabel;
    lbl1: TLabel;
    lbl2: TLabel;
    lbl6: TLabel;
    dbedtOPI_UNIDADE: TcxDBTextEdit;
    edtOPI_LOTE: TDBEdit;
    edtOPI_LOTE1: TDBEdit;
    cxDBTextEdit1: TcxDBTextEdit;
    edtOPE_QUANTIDADE: TJvDBCalcEdit;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmFrmManOrdemProducaoEnvasamentoItem: TfrmFrmManOrdemProducaoEnvasamentoItem;

implementation

{$R *.dfm}

end.
