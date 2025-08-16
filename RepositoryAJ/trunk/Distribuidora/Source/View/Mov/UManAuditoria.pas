unit UManAuditoria;

interface

uses
  System.Classes,
  Vcl.Controls, Vcl.Forms, UManPadrao,
  Vcl.StdCtrls,

  JvDBCombobox,
  cxDBEdit, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, JvExStdCtrls, JvCombobox, cxTextEdit, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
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
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, Vcl.Menus, cxButtons;

type
  TFrmManAuditoria = class(TFrmManPadrao)
    lbl1: TLabel;
    lbl2: TLabel;
    dbedtAUD_TABELA_DESC: TcxDBTextEdit;
    dbcbbAUD_ACAO: TJvDBComboBox;
    lbl3: TLabel;
    dbedtAUDI_ID_REGISTRO: TcxDBTextEdit;
    lbl4: TLabel;
    dbedtAUD_DESC_REGISTRO: TcxDBTextEdit;
    lbl5: TLabel;
    dbedtAUD_DT_LANCAMENTO: TcxDBTextEdit;
    lbl6: TLabel;
    dbedtAUD_USUARIO: TcxDBTextEdit;
    lbl7: TLabel;
    dbedtUSU_NOME: TcxDBTextEdit;
    lbl8: TLabel;
    dbedtAUDI_CAMPO_DESC: TcxDBTextEdit;
    lbl9: TLabel;
    dbedtAUDI_VALOR_ANTIGO: TcxDBTextEdit;
    dbedtAUDI_VALOR_NOVO: TcxDBTextEdit;
    lbl10: TLabel;
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmManAuditoria: TFrmManAuditoria;

implementation

{$R *.dfm}



procedure TFrmManAuditoria.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

end.
