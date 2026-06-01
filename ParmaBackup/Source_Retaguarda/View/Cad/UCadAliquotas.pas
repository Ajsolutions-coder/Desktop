unit UCadAliquotas;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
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
  Vcl.StdCtrls, Vcl.Mask, JvExMask, JvToolEdit, JvBaseEdits, JvDBControls,
  cxRadioGroup, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls;

type
  TfrmCadAliquotas = class(TFrmManPadrao)
    grp1: TGroupBox;
    rbIcms: TcxRadioButton;
    rbIss: TcxRadioButton;
    grp2: TGroupBox;
    edtValor: TJvCalcEdit;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure edtValorKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmCadAliquotas: TfrmCadAliquotas;

implementation

uses
  UDMECF;

{$R *.dfm}

procedure TfrmCadAliquotas.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmCadAliquotas.btnConfirmarClick(Sender: TObject);
var
  vTipo: Char;
  vValor: Double;
begin
  inherited;
  vValor := edtValor.Value;

  if (rbIcms.Checked = True) then
    vTipo := 'T'
  else
    vTipo := 'S';

  if MessageDlg('A aliquota: [' + FloatToStr(vValor) + '] do Tipo: [' + vTipo + '] será programada.' + sLineBreak + sLineBreak +
    'Cuidado !! A programação de Aliquotas é irreversivel' + sLineBreak + 'Confirma a operação ?', mtConfirmation, mbYesNoCancel, 0) <> mrYes
  then
  begin
    Self.Close;
    exit;
  end;

  DMECF.ECFImpressora.ProgramaAliquota(vValor, vTipo);

  Self.Close;
end;

procedure TfrmCadAliquotas.edtValorKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
//  if (Key = VK_RETURN) then
//  begin
//    btnConfirmar.SetFocus;
//    Exit;
//  end;
end;

procedure TfrmCadAliquotas.FormShow(Sender: TObject);
begin
  inherited;
  edtValor.SetFocus;
end;

end.
