unit UManNFCeAjustaPrecoVendaItem;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalc, Vcl.StdCtrls, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls;

type
  TfrmManNFCeAjustaPrecoVendaItem = class(TFrmManPadrao)
    lblProduto: TLabel;
    lblPreco: TLabel;
    lbl1: TLabel;
    lbl2: TLabel;
    edtValor: TcxCalcEdit;
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    vValor: Currency;
  end;

var
  frmManNFCeAjustaPrecoVendaItem: TfrmManNFCeAjustaPrecoVendaItem;

implementation

uses
  UDMNotaFiscalEmitida;

{$R *.dfm}

procedure TfrmManNFCeAjustaPrecoVendaItem.btnCancelarClick(Sender: TObject);
begin
  inherited;
  ModalResult := mrCancel;
end;

procedure TfrmManNFCeAjustaPrecoVendaItem.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  vValor := edtValor.Value;
  ModalResult := mrOk;
end;

procedure TfrmManNFCeAjustaPrecoVendaItem.FormShow(Sender: TObject);
begin
  inherited;
  vValor := 0;
  lblProduto.Caption := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMPRD_DESCRICAO.AsString;
  lblPreco.Caption := FormatFloat(',0.0000', DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_UNITARIO.AsCurrency);
  edtValor.SetFocus;
end;

end.
