unit UManCardapioAgenda;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, Vcl.DBCtrls, cxGraphics, cxControls, cxLookAndFeels,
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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  cxTextEdit, cxDBEdit, cxMaskEdit, cxSpinEdit, cxTimeEdit, Vcl.Mask, JvExMask,
  JvToolEdit, JvDBControls, cxCheckBox;

type
  TfrmManCardapioAgenda = class(TFrmManPadrao)
    grpDescansoSemanal: TGroupBox;
    dbchkCOL_DESCANSO_DOMINGO: TDBCheckBox;
    dbchkCOL_DESCANSO_SEGUNDA: TDBCheckBox;
    dbchkCOL_DESCANSO_TERCA: TDBCheckBox;
    dbchkCOL_DESCANSO_QUARTA: TDBCheckBox;
    dbchkCOL_DESCANSO_QUINTA: TDBCheckBox;
    dbchkCOL_DESCANSO_SEXTA: TDBCheckBox;
    dbchkCOL_DESCANSO_SABADO: TDBCheckBox;
    lbl1: TLabel;
    dbedtPSGR_ID: TcxDBTextEdit;
    cxdbtmdtCOL_HORARIO_ENTRADA: TcxDBTimeEdit;
    lbl2: TLabel;
    cxdbtmdtCOL_HORARIO_SAIDA: TcxDBTimeEdit;
    lbl3: TLabel;
    dbedtCOL_BANCO: TJvDBComboEdit;
    lbl4: TLabel;
    dbedtCOL_BANCO1: TJvDBComboEdit;
    lbl5: TLabel;
    edtNomeBanco: TcxTextEdit;
    lbl6: TLabel;
    edt1: TcxTextEdit;
    lbl7: TLabel;
    chckPMAR_APLICA_AJUSTE: TcxDBCheckBox;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmManCardapioAgenda: TfrmManCardapioAgenda;

implementation

uses
  UDMCardapioAgenda;

{$R *.dfm}

end.
