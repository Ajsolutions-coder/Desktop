unit UFrmManPDV;

interface

uses  UClassGlobal, UDMBase,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, dxSkinsCore, dxSkinBasic,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkroom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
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
  dxSkinTheBezier, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, cxGraphics, cxLookAndFeels, cxLookAndFeelPainters,
  Vcl.Menus, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  Vcl.ComCtrls, Vcl.Buttons, Vcl.StdCtrls, cxButtons, Vcl.ExtCtrls, cxControls,
  cxContainer, cxEdit, cxTextEdit, cxCurrencyEdit, cxDBEdit, dxGDIPlusClasses;

type
  TfrmManPDV = class(TFrmManPadrao)
    Panel1: TPanel;
    pnlLateralEsquerda: TPanel;
    imgProduto: TImage;
    pnl1: TPanel;
    pnlLateralDireita: TPanel;
    pnlTopo: TPanel;
    imgLogo: TImage;
    lbl1: TLabel;
    lbl2: TLabel;
    Label1: TLabel;
    lblDataHora: TLabel;
    tmr1: TTimer;
    tmrHora: TTimer;
    pnlTotais: TPanel;
    Label2: TLabel;
    pnlQtde: TPanel;
    edtdbORC_NR_ITENS: TcxDBCurrencyEdit;
    pnlTotal: TPanel;
    edtdbORC_VALOR_TOTAL: TcxDBCurrencyEdit;
    lbl3: TLabel;
    procedure tmr1Timer(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmManPDV: TfrmManPDV;

implementation

{$R *.dfm}

procedure TfrmManPDV.FormShow(Sender: TObject);
begin
  inherited;
  lblDataHora.Caption := TGlobal.getInstance.mostradata(False) + ' ' + TGlobal.getInstance.mostrahora();
  lblDataHora.Refresh;
end;

procedure TfrmManPDV.tmr1Timer(Sender: TObject);
begin
  inherited;
 tglobal.getinstance.MakeRounded(pnlTopo);
  tglobal.getinstance.MakeRounded(pnlLateralEsquerda);
  tglobal.getinstance.MakeRounded(pnlLateralDireita);
  tglobal.getinstance.MakeRounded(pnlTotal);
  tglobal.getinstance.MakeRounded(pnlQtde);

  tmr1.enabled := False;
end;

end.
