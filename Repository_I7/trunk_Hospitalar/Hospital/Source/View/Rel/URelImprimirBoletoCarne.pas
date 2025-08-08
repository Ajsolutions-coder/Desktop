unit URelImprimirBoletoCarne;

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
  dxSkinXmas2008Blue, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, Vcl.StdCtrls, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls;

type
  TfrmRelImprimirBoletoCarne = class(TFrmRelPadrao)
    grpCidade: TGroupBox;
    cbbCidade: TcxLookupComboBox;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmRelImprimirBoletoCarne: TfrmRelImprimirBoletoCarne;

implementation

uses
  UClassCidade, UDMCidade, UDMBorderoCobranca, UClassGlobal, UClassBorderoCobranca;

{$R *.dfm}

procedure TfrmRelImprimirBoletoCarne.btnConfirmarClick(Sender: TObject);
var
  ParametroAbertura: TParametro;
  vCidEsc: Integer;
begin
  inherited;
  if (DMBorderoCobranca.fdqryLISTA_BORDERO_COB.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;

  ParametroAbertura.pInteger01 := DMBorderoCobranca.fdqryLISTA_BORDERO_COBBDC_ID.AsInteger;
  UClassBorderoCobranca.IniciarCadastro('V', ParametroAbertura);

  vCidEsc := 0;

  if not VarIsNull(cbbCidade.EditValue) and not VarIsEmpty(cbbCidade.EditValue) then
    vCidEsc := cbbCidade.EditValue;

  // Abrir Query Boletos
  try
    UClassBorderoCobranca.FiltrarQueryListaBoletos(DMBorderoCobranca.fdqryLISTA_BORDERO_COBBDC_ID.AsInteger,
                                                   vCidEsc);

    if (DMBorderoCobranca.fdqryLISTA_BOLETO.RecordCount > 0) then
      UClassBorderoCobranca.ImprimirBoletosCarne('C');
  finally
    DMBorderoCobranca.fdqryLISTA_BOLETO.Close;
  end;

  UClassBorderoCobranca.FinalizarCadastro('CON', 'V');
  DMBorderoCobranca.fdqryLISTA_BORDERO_COB.Refresh;

end;

procedure TfrmRelImprimirBoletoCarne.FormShow(Sender: TObject);
begin
  inherited;
  cbbCidade.SetFocus;
  UClassCidade.AbrirQueryLista;

  tsConfRDPrint.TabVisible := False;
end;

end.
