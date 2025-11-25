unit UFrmSuprimentoSangria;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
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
  cxLookAndFeelPainters, cxContainer, cxEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, cxTextEdit, cxMaskEdit, cxCalc, UClassGlobal;

type
  TfrmSuprimentoSangria = class(TFrmManPadrao)
    pnl1: TPanel;
    lblDescricao: TLabel;
    pnl2: TPanel;
    lbl1: TLabel;
    Label1: TLabel;
    edtValor: TcxCalcEdit;
    cbbEspecieMoeda: TcxComboBox;
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure edtValorExit(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmSuprimentoSangria: TfrmSuprimentoSangria;
  vPodeFechar: Boolean;
  vValor: Currency;
  vEspecieMoeda: string;
  vAbertura: TParametro;
  vTipo: String;

implementation

{$R *.dfm}

uses UDMCupomFiscal, UClassCupomFiscal, UClassOrcamento, UDMOrcamento;

procedure TfrmSuprimentoSangria.btnCancelarClick(Sender: TObject);
begin
  inherited;
  ModalResult := mrCancel;
  vPodeFechar := True;
end;

procedure TfrmSuprimentoSangria.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  //Gero o arquivo para saber se inicei o dia
  vValor := edtValor.Value;
  case (cbbEspecieMoeda.ItemIndex) of
    0: vEspecieMoeda := 'DN';
    1: vEspecieMoeda := 'CC';
    2: vEspecieMoeda := 'CH';
  end;
  if (ParametroAbertura.pString01 = 'Suprimento') then
    vTipo := 'S'
  else
  if (ParametroAbertura.pString01 = 'Sangria') then
    vTipo := 'R';

  UClassOrcamento.IncluirSuprimentoSagria(DMOrcamento.fdqryTB_ECFECF_ID.AsInteger, vTipo, vEspecieMoeda, vValor);
  ModalResult := mrOk;
  vPodeFechar := True;
end;

procedure TfrmSuprimentoSangria.edtValorExit(Sender: TObject);
begin
  inherited;
  if (edtValor.Value > 0) then
  begin
    btnConfirmar.Enabled := True;
    btnConfirmar.SetFocus;
  end;
end;

procedure TfrmSuprimentoSangria.FormShow(Sender: TObject);
begin
  inherited;
  tsDadosPrincipais.TabVisible := False;
  tsDadosPrincipais.Visible := True;
  //Tipo da operação
  lblDescricao.Caption := ParametroAbertura.pString01;
  vPodeFechar := False;
//  cbbMoeda.SetFocus;
  keybd_event(VK_DOWN, 0, 0, 0);
  keybd_event(VK_UP, 0, 0, 0);
  btnConfirmar.Enabled := False;
end;

end.
