unit UManConferePedidoTabletFinalizar;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls,
  Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin,
  dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, UDMconferePedidoTablet, UDMColaborador;

type
  TfrmManConferePedidoTabletFinalizar = class(TFrmManPadrao)
    dbcbbConferente: TcxDBLookupComboBox;
    dbcbbEmbalador: TcxDBLookupComboBox;
    lblConferente: TLabel;
    lblEmbalador: TLabel;
    Label1: TLabel;
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    procedure AjustarControlesTela(Situacao : String);
  public
    { Public declarations }
  end;

var
  frmManConferePedidoTabletFinalizar: TfrmManConferePedidoTabletFinalizar;

implementation

{$R *.dfm}

uses UManConferePedidoTablet, UDMPedidoVenda;

procedure TfrmManConferePedidoTabletFinalizar.AjustarControlesTela(Situacao: String);
begin
  if (Situacao = 'SHOW') then
  begin
    if (Acao = 'A') or (Acao = 'I') then
      dbcbbConferente.SetFocus;
  end;
end;

procedure TfrmManConferePedidoTabletFinalizar.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmManConferePedidoTabletFinalizar.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CONFERENTE.AsInteger > 0) or not(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_EMBALADOR.AsInteger > 0)) then
    begin
      MessageDlg('É obrigatório informar Conferente e Embalador para o Pedido!',  mtInformation, [mbOK], 0);
      Exit;
    end;
    Self.Close;
  except
    on E: Exception do
    begin
      MessageDlg('Não foi possível informar os dados.',  mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManConferePedidoTabletFinalizar.FormShow(Sender: TObject);
begin
  inherited;
  AjustarControlesTela('SHOW');
end;

end.
