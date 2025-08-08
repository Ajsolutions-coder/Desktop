unit UManInformarVendedor;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, Vcl.ComCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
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
  cxDropDownEdit, cxDBLookupComboBox, UClassGlobal,
  dxSkinMetropolis, dxSkinMetropolisDark, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, cxLookupEdit, cxDBLookupEdit, ACBrBase,
  ACBrEnterTab, Vcl.StdCtrls;

type
  TfrmManInformarVendedor = class(TFrmManPadrao)
    cbbVendedor: TcxLookupComboBox;
    lblMenuFiscal: TLabel;
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnConfirmarClick(Sender: TObject);
    procedure cbbVendedorExit(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmManInformarVendedor: TfrmManInformarVendedor;
  vPodeFechar: Boolean;
  vAbertura: TParametro;

implementation

{$R *.dfm}

uses UClassCupomFiscal;

procedure TfrmManInformarVendedor.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  ModalResult := mrOk;
  vPodeFechar := True;
end;

procedure TfrmManInformarVendedor.cbbVendedorExit(Sender: TObject);
begin
  inherited;
  if (cbbVendedor.Text <> EmptyStr) then
  begin
    btnConfirmar.Enabled := True;
    btnConfirmar.SetFocus;
  end;
end;

procedure TfrmManInformarVendedor.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  CanClose := vPodeFechar;
end;

procedure TfrmManInformarVendedor.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  //Tecla [CTRL+F12] - Menu Fiscal
  if ((Shift = [ssCtrl]) and (Key = VK_F12)) then
  begin
    UClassCupomFiscal.MostrarMenuFiscal(vAbertura, true);
    Exit;
  end;
  if (Key = VK_F12) and (btnConfirmar.Enabled) then
    btnConfirmar.Click
end;

procedure TfrmManInformarVendedor.FormShow(Sender: TObject);
begin
  inherited;
  // Abrir query
  UClassCupomFiscal.AbrirQueryPesquisaVendedor();
  vPodeFechar := False;
  cbbVendedor.SetFocus;
  btnConfirmar.Enabled := False;
end;

end.
