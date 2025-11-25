unit UFrmOrcamentoAcresDesc;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, cxCalc, cxGroupBox, cxRadioGroup, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, ACBrBase, ACBrEnterTab, Vcl.Mask, JvExMask, JvToolEdit,
  JvBaseEdits;

type
  TFrmOrcamentoAcresDesc = class(TForm)
    pnlAcrescimoDesconto: TPanel;
    lblDescricao: TLabel;
    btnOk: TBitBtn;
    btnFechar: TBitBtn;
    rgTipo: TcxRadioGroup;
    edtValor: TcxCalcEdit;
    ACBrEnterTab1: TACBrEnterTab;
    procedure btnOkClick(Sender: TObject);
    procedure btnFecharClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormShow(Sender: TObject);
    procedure edtValorKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
  public
    { Public declarations }
    var
      vValor: Currency;
      vIndicador: string;   // '%' - Percentual, '$' - Valor

  end;

var
  FrmOrcamentoAcresDesc: TFrmOrcamentoAcresDesc;
  vPodeFechar: Boolean;

implementation

{$R *.dfm}

procedure TFrmOrcamentoAcresDesc.btnFecharClick(Sender: TObject);
begin
  ModalResult := mrCancel;
  vPodeFechar := True;
end;

procedure TFrmOrcamentoAcresDesc.btnOkClick(Sender: TObject);
begin
  case rgTipo.ItemIndex of
    0: vIndicador := '$';
    1: vIndicador := '%';
  end;
  vValor := edtValor.Value;
  ModalResult := mrOk;
  vPodeFechar := True;
end;

procedure TFrmOrcamentoAcresDesc.edtValorKeyPress(Sender: TObject;
  var Key: Char);
begin
  if (Key = #45) then
    key := #0;
end;

procedure TFrmOrcamentoAcresDesc.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  CanClose := vPodeFechar;
end;

procedure TFrmOrcamentoAcresDesc.FormShow(Sender: TObject);
begin
  vPodeFechar := False;
  edtValor.SetFocus;
end;

end.
