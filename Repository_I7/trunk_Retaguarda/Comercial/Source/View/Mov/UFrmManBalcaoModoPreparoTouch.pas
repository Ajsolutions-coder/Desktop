unit UFrmManBalcaoModoPreparoTouch;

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
  dxSkinXmas2008Blue, cxLabel, cxDBLabel, Vcl.DBCGrids, Vcl.StdCtrls, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxNavigator, cxDBNavigator, System.ImageList, Vcl.ImgList;

type
  TfrmManBalcaoModoPreparoTouch = class(TFrmManPadrao)
    grpModoPreparo: TGroupBox;
    dbctrlgrd1: TDBCtrlGrid;
    cxdblblMDP_DESCRICAO: TcxDBLabel;
    Imagens: TImageList;
    dbnvgListaProduto: TcxDBNavigator;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmManBalcaoModoPreparoTouch: TfrmManBalcaoModoPreparoTouch;

implementation

uses
  UDMOrcamento, UClassOrcamento;

{$R *.dfm}

procedure TfrmManBalcaoModoPreparoTouch.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  UClassOrcamento.SalvarModoPreparo(ParametroAbertura.pInteger01,
                                    ParametroAbertura.pInteger02,
                                    DMOrcamento.fdqryLISTA_PROD_MODO_PREP_TOUCHPRMP_MODO_PREPARO.AsInteger);
  Self.Close;
end;

procedure TfrmManBalcaoModoPreparoTouch.FormShow(Sender: TObject);
begin
  inherited;
  UClassOrcamento.AbrirQueryListaProdutoModoPreparo(ParametroAbertura.pInteger03);
  DMOrcamento.fdqryLISTA_PROD_MODO_PREP_TOUCH.Refresh;
end;

end.
