unit UManPedidoVendaImprimir;

interface

uses
  System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.ComCtrls, Vcl.StdCtrls,

  cxContainer, cxTextEdit, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxEdit, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, Vcl.Buttons, Vcl.ExtCtrls, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin,
  dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, Vcl.Menus, cxButtons;

type
  TFrmManPedidoVendaImprimir = class(TFrmManPadrao)
    grpCodigoPedido: TGroupBox;
    edtCodigoInicio: TcxTextEdit;
    lbl1: TLabel;
    lbl2: TLabel;
    edtCodigoFinal: TcxTextEdit;
    procedure btnCancelarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmManPedidoVendaImprimir: TFrmManPedidoVendaImprimir;

implementation

{$R *.dfm}

uses UClassPedidoVenda, UClassGlobal, UDMPedidoVenda;

procedure TFrmManPedidoVendaImprimir.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TFrmManPedidoVendaImprimir.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassPedidoVenda.FecharQueryConf;
end;

procedure TFrmManPedidoVendaImprimir.FormShow(Sender: TObject);
begin
  inherited;
  if (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_ID.AsInteger > 0) then
  begin
    edtCodigoInicio.Text := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_ID.AsString;
    edtCodigoFinal.Text := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_ID.AsString;
    UClassPedidoVenda.AbrirQueryConf;
  end;
  tsDadosPrincipais.TabVisible := False;
  tsDadosPrincipais.Visible := True;
  edtCodigoInicio.SetFocus;
end;

end.
