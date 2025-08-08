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
  cxTextEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, UDMColaborador,
  dxSkinMetropolis, dxSkinMetropolisDark, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray;

type
  TfrmManConferePedidoTabletFinalizar = class(TFrmManPadrao)
    grpConferente: TGroupBox;
    lblConferente: TLabel;
    lblEmbalador: TLabel;
    dbcbbConferente: TcxDBLookupComboBox;
    dbcbbEmbalador: TcxDBLookupComboBox;
    procedure btnCancelarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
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

uses UManConferePedidoTablet, UDMRecepcaoPedido, UClassColaborador;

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

procedure TfrmManConferePedidoTabletFinalizar.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassColaborador.FecharQueryPesquisa;
end;

procedure TfrmManConferePedidoTabletFinalizar.FormShow(Sender: TObject);
begin
  inherited;
  UClassColaborador.AbrirQueryPesquisa;
  AjustarControlesTela('SHOW');
end;

end.
