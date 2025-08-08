unit UManPedidoVendaImprimirOS;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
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
  cxGroupBox, cxRadioGroup, cxTextEdit;

type
  TFrmManPedidoVendaImprimirOS = class(TFrmManPadrao)
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    Panel1: TPanel;
    grpCodigoPedido: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    edtCodigoInicio: TcxTextEdit;
    edtCodigoFinal: TcxTextEdit;
    grpEstoque: TGroupBox;
    cxrdgrpOpcoesImpressao: TcxRadioGroup;
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmManPedidoVendaImprimirOS: TFrmManPedidoVendaImprimirOS;

implementation

uses
  UDMPedidoVenda, UClassPedidoVenda, UClassGlobal;

{$R *.dfm}

procedure TFrmManPedidoVendaImprimirOS.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TFrmManPedidoVendaImprimirOS.btnConfirmarClick(Sender: TObject);
var
  pModelo: string;
begin
  inherited;

  if (cxrdgrpOpcoesImpressao.ItemIndex = 0) then pModelo := '1';
  if (cxrdgrpOpcoesImpressao.ItemIndex = 1) then pModelo := '2';
  if (cxrdgrpOpcoesImpressao.ItemIndex = 2) then pModelo := '3';

  try
    if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_TIPO_IMPRESSAO.AsString = 'R') then
    begin
      if StrToIntDef(edtCodigoInicio.Text, 0) > StrToIntDef(edtCodigoFinal.Text, 0) then
      begin
        MessageDlg('Código inicial não pode ser maior que o código do pedido final - VERIFIQUE!', mtInformation, [mbOK], 0);
      end;
      UClassPedidoVenda.ImprimirPedido(0, StrToIntDef(edtCodigoInicio.Text, 0), StrToIntDef(edtCodigoFinal.Text, 0));
    end
    else
      //UClassPedidoVenda.ImprimePedidoFast(StrToIntDef(edtCodigoInicio.Text, 0), StrToIntDef(edtCodigoFinal.Text, 0));
      UClassPedidoVenda.ImprimePedidoFast(StrToIntDef(edtCodigoInicio.Text,0), StrToIntDef(edtCodigoFinal.Text, 0), 0, -1, pModelo);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtInformation, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaImprimirOS.FormShow(Sender: TObject);
begin
  inherited;
  if (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_ID.AsInteger > 0) then
  begin
    edtCodigoInicio.Text := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_ID.AsString;
    edtCodigoFinal.Text := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_ID.AsString;
    UClassPedidoVenda.AbrirQueryConf;
  end;
  //tsDadosPrincipais.TabVisible := False;
  //tsDadosPrincipais.Visible := True;
  btnConfirmar.SetFocus;
end;

end.
