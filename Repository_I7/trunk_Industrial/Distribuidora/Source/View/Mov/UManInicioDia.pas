unit UManInicioDia;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin,
  dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp,
  dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  JvToolEdit, JvDBControls, cxTextEdit, cxDBEdit, Vcl.Mask, JvExMask, JvBaseEdits;

type
  TfrmManInicioDia = class(TFrmManPadrao)
    grpDadosVenda: TGroupBox;
    lbl44: TLabel;
    lblDataCadastro: TLabel;
    edtDataUltimo: TJvDateEdit;
    edtValorFechamento: TJvCalcEdit;
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmManInicioDia: TfrmManInicioDia;

implementation

uses
  UDMFechamentoCaixa, UClassFechamentoCaixa, UDMOrcamento, UClassGlobal;

{$R *.dfm}

procedure TfrmManInicioDia.btnCancelarClick(Sender: TObject);
begin
  inherited;
  ModalResult := mrCancel;
end;

procedure TfrmManInicioDia.btnConfirmarClick(Sender: TObject);
var
  objGravarDia: TGravarIniciarDia;
begin
  inherited;
  try
    if (edtDataUltimo.Date >= getDate) then
    begin
      edtDataUltimo.SetFocus;
      raise Exception.Create('Data Último Caixa não pode ser maior ou igual a data de hoje.');
    end;

    if (edtDataUltimo.Date <= 0) then
    begin
      edtDataUltimo.SetFocus;
      raise Exception.Create('Data Último Caixa não informada - VERIFIQUE!!!');
    end;

    objGravarDia := TGravarIniciarDia.Create;

    objGravarDia.CxCaixa := DMOrcamento.fdqryTB_ECFECF_ID.AsInteger;
    objGravarDia.CxDtCaixa := edtDataUltimo.Date;
    objGravarDia.CxFechado := 'S';
    objGravarDia.CxValor := edtValorFechamento.Value;
    objGravarDia.CxValor := edtValorFechamento.Value;
    objGravarDia.CxLocal := DMOrcamento.fdqryTB_ECFECF_DESCRICAO.AsString;

    UClassFechamentoCaixa.IncluirInicioDiaCx(objGravarDia, 'ABRINDO');

    ModalResult := mrOk;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManInicioDia.FormShow(Sender: TObject);
begin
  inherited;
  edtDataUltimo.SetFocus;
end;

end.
