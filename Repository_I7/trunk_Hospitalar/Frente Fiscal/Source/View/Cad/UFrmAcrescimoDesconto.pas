unit UFrmAcrescimoDesconto;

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
  TFrmAcrescimoDesconto = class(TForm)
    pnlAcrescimoDesconto: TPanel;
    lblDescricao: TLabel;
    btnOk: TBitBtn;
    btnFechar: TBitBtn;
    rgTipo: TcxRadioGroup;
    ACBrEnterTab1: TACBrEnterTab;
    pnl1: TPanel;
    lblMenuFiscal: TLabel;
    edtValor: TJvCalcEdit;
    procedure btnOkClick(Sender: TObject);
    procedure btnFecharClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormShow(Sender: TObject);
    procedure edtValorKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtValorPropertiesChange(Sender: TObject);
    procedure edtValorChange(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    var
      vValor: Currency;
      vIndicador: string;   // '%' - Percentual, '$' - Valor

  end;

var
  FrmAcrescimoDesconto: TFrmAcrescimoDesconto;
  vPodeFechar: Boolean;

implementation

{$R *.dfm}

uses UDMCupomFiscal, UClassGlobal, UClassCupomFiscal;

procedure TFrmAcrescimoDesconto.btnFecharClick(Sender: TObject);
begin
  ModalResult := mrCancel;
  vPodeFechar := True;
end;

procedure TFrmAcrescimoDesconto.btnOkClick(Sender: TObject);
begin
  case rgTipo.ItemIndex of
    0: vIndicador := '$';
    1: vIndicador := '%';
    2: vIndicador := '$';
  end;

  if (rgTipo.ItemIndex = 2) then
    vValor := TGlobal.GetInstance.Arredondar((DMCupomFiscal.fdqryTB_CUPOM_FISCALFC_TOTAL_CUPOM.AsCurrency - edtValor.Value), 2)
  else
    vValor := edtValor.Value;

  ModalResult := mrOk;
  vPodeFechar := True;
end;

procedure TFrmAcrescimoDesconto.edtValorChange(Sender: TObject);
begin
  if (edtValor.Text <> EmptyStr) then
    btnOk.Enabled := (edtValor.Value > 0);
end;

procedure TFrmAcrescimoDesconto.edtValorKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  vAbertura: TParametro;
begin
  //Desabilita a tecla Menos (-)
  if (Key = VK_SUBTRACT) or (Key = VK_OEM_MINUS) then
  begin
    keybd_event(VK_BACK, 0, 0, 0);
    Exit;
  end;
  //Tecla [CTRL+F12] - Menu Fiscal
  if ((Shift = [ssCtrl]) and (Key = VK_F12)) then
  begin
    UClassCupomFiscal.MostrarMenuFiscal(vAbertura, lblMenuFiscal.Enabled);
    Exit;
  end
  else
  if (Key = VK_F2) then
    rgTipo.ItemIndex := 0
  else
  if (Key = VK_F3) then
    rgTipo.ItemIndex := 1
  else
  if (Key = VK_F4) then
  begin
    Key := VK_SHIFT;
    rgTipo.ItemIndex := 2;
  end
  else
  if (Key = VK_F12) then
  begin
    btnOkClick(Sender);
    Exit;
  end
  else
  if (Key = VK_ESCAPE) then
  begin
    btnFecharClick(Sender);
    Exit;
  end;
end;

procedure TFrmAcrescimoDesconto.edtValorPropertiesChange(Sender: TObject);
begin
  if (edtValor.Text <> EmptyStr) then
    btnOk.Enabled := (StrToCurr(edtValor.Text) > 0);
end;

procedure TFrmAcrescimoDesconto.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  CanClose := vPodeFechar;
end;

procedure TFrmAcrescimoDesconto.FormShow(Sender: TObject);
begin
  vPodeFechar := False;
  edtValor.SetFocus;
  btnOk.Enabled := false;
end;

end.
