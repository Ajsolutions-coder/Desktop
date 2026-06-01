unit UFtrBorderoCobranca;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, JvExStdCtrls, JvCombobox, cxTextEdit, dxSkinsCore,
  dxSkinBasic, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkroom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringtime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinTheBezier, dxSkinValentine, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinWXI, dxSkinXmas2008Blue, dxUIAClasses, Vcl.Menus,
  cxButtons;

type
  TfrmftrBorderoCobranca = class(TFrmManPadrao)
    pnl1: TPanel;
    grpCodBordero: TGroupBox;
    edtBordero: TcxTextEdit;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    grpAno: TGroupBox;
    edtAno: TcxTextEdit;
    grpMes: TGroupBox;
    cbbMes: TJvComboBox;
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros();
  public
    { Public declarations }
  end;

var
  frmftrBorderoCobranca: TfrmftrBorderoCobranca;
  vBordero, vStatus, vMes, vAno: string;

implementation

{$R *.dfm}

uses UClassGlobal, UDMBorderoCobranca, UClassBorderoCobranca;

procedure TfrmftrBorderoCobranca.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmftrBorderoCobranca.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    PreencherFiltros();
    UClassBorderoCobranca.FiltrarQueryBorderoCobranca(vBordero, vStatus, vMes, vAno);
    Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoCobranca.fdqryLISTA_BORDERO_COB), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmftrBorderoCobranca.FormShow(Sender: TObject);
begin
  inherited;
  edtBordero.SetFocus;
end;

procedure TfrmftrBorderoCobranca.PreencherFiltros;
begin
  vBordero   := edtBordero.Text;
  vAno       := edtAno.Text;

  case cbbStatus.ItemIndex of
    0 : vStatus := EmptyStr;
    1 : vStatus := 'D';
    2 : vStatus := 'F';
    3 : vStatus := 'C';
  end;

  case cbbMes.ItemIndex of
    0 : vMes := EmptyStr;
    1 : vMes := '1';
    2 : vMes := '2';
    3 : vMes := '3';
    4 : vMes := '4';
    5 : vMes := '5';
    6 : vMes := '6';
    7 : vMes := '7';
    8 : vMes := '8';
    9 : vMes := '9';
    10: vMes := '10';
    11: vMes := '11';
    12: vMes := '12';
  end;
end;

end.
