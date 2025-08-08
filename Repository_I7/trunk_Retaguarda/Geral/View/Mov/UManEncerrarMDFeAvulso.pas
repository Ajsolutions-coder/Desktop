unit UManEncerrarMDFeAvulso;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, Vcl.StdCtrls, JvExStdCtrls, JvCombobox, JvDBCombobox, cxDBEdit, cxTextEdit, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls;

type
  TfrmManEncerrarMDFeAvulso = class(TFrmManPadrao)
    pnl1: TPanel;
    lbl49: TLabel;
    lbl50: TLabel;
    lbl51: TLabel;
    lbl52: TLabel;
    lbl53: TLabel;
    lbl56: TLabel;
    lbl57: TLabel;
    pnlEncerramento: TPanel;
    btnEncerrar: TBitBtn;
    btnImprimirEnc: TBitBtn;
    edtCaminhoXmlEnc: TcxTextEdit;
    dbedtMEM_PROTOCOLO_ENC: TcxDBTextEdit;
    dbedtMEM_DATA_HORA_ENC: TcxDBTextEdit;
    dbedtMEM_COD_RETORNO_ENC: TcxDBTextEdit;
    dbedtMEM_MSG_RETORNO_ENC: TcxDBTextEdit;
    dbcbbMAN_CIDADE_ENCERRAMENTO: TJvDBComboBox;
    dbcbbMAN_UF_TERMINO_ENC: TJvDBComboBox;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmManEncerrarMDFeAvulso: TfrmManEncerrarMDFeAvulso;

implementation

{$R *.dfm}

end.
