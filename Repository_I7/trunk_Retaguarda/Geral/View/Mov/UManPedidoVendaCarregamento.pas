unit UManPedidoVendaCarregamento;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, cxGraphics, cxControls,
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
  dxSkinXmas2008Blue, cxTextEdit, Vcl.StdCtrls, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light;

type
  TfrmManPedidoCarregamento = class(TFrmRelPadrao)
    pnlDadosPrincipais: TPanel;
    grpCodigoPedido: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    edtCodigoInicio: TcxTextEdit;
    edtCodigoFinal: TcxTextEdit;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmManPedidoCarregamento: TfrmManPedidoCarregamento;

implementation

uses
  UDMPedidoVenda, UClassPedidoVenda, UClassGlobal;

{$R *.dfm}

procedure TfrmManPedidoCarregamento.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmManPedidoCarregamento.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    UClassPedidoVenda.ImprimePedidoCarregamento(StrToIntDef(edtCodigoInicio.Text, 0), StrToIntDef(edtCodigoFinal.Text, 0), 0);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtInformation, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManPedidoCarregamento.FormShow(Sender: TObject);
begin
  inherited;
  tsConfRDPrint.TabVisible := False;
  if (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_ID.AsInteger > 0) then
  begin
    edtCodigoInicio.Text := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_ID.AsString;
    edtCodigoFinal.Text := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_ID.AsString;
  end;
  edtCodigoInicio.SetFocus;
end;

end.
