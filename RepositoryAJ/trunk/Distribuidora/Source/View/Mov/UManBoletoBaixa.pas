unit UManBoletoBaixa;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, JvBaseEdits, JvDBControls, Vcl.Mask, JvExMask,
  JvToolEdit, cxTextEdit, cxDBEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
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
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, Vcl.Menus, cxButtons;

type
  TFrmManBoletoBaixa = class(TFrmManPadrao)
    grpBoleto: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    dbedtBOL_DOCUMENTO: TcxDBTextEdit;
    dbedtBOL_RECEBIMENTO: TcxDBTextEdit;
    dbedtBOL_DT_DOCUMENTO: TJvDBDateEdit;
    dbedtBOL_DT_VENCIMENTO: TJvDBDateEdit;
    dbedtBOL_VALOR_DOCUMENTO: TJvDBCalcEdit;
    grpDadosSacado: TGroupBox;
    Label3: TLabel;
    Label7: TLabel;
    dbedtBOL_SACADO_NOME: TcxDBTextEdit;
    dbedtBOL_SACADO_CNPJ_CPF: TcxDBTextEdit;
    Label10: TLabel;
    cxDBTextEdit1: TcxDBTextEdit;
    Label11: TLabel;
    cxDBTextEdit2: TcxDBTextEdit;
    Label12: TLabel;
    cxDBTextEdit3: TcxDBTextEdit;
    Label13: TLabel;
    cxDBTextEdit4: TcxDBTextEdit;
    Label14: TLabel;
    cxDBTextEdit5: TcxDBTextEdit;
    Label15: TLabel;
    cxDBTextEdit6: TcxDBTextEdit;
    grpDadosBaixa: TGroupBox;
    Label8: TLabel;
    Label9: TLabel;
    edtVALOR_RECEBIDO: TJvCalcEdit;
    edtDataBaixa: TJvDateEdit;
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmManBoletoBaixa: TFrmManBoletoBaixa;

implementation

{$R *.dfm}

uses UDMBoleto, UClassGlobal, UClassBoleto;

procedure TFrmManBoletoBaixa.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TFrmManBoletoBaixa.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if (DMBoleto.fdqryLISTA_BOLETOBOL_VALOR_DOCUMENTO.AsCurrency > edtVALOR_RECEBIDO.Value) then
    begin
      //Fixei pq na SR Farinha a Katrine precisa de dar baixa manual nos boletos com valor menor
      //nos outros continua igual
      if TGlobal.GetInstance.EmpCnpj = '04289768000188' then
      begin
        if not(MessageDlg('Valor digitado menor que valor do Boleto. ' + sLineBreak + 'Confirma recebimento no valor informado?', mtConfirmation, mbYesNo, 0) = mrYes) then
          Exit;
      end
      else
      begin
        edtVALOR_RECEBIDO.SetFocus;
        raise Exception.Create('Valor recebido não pode ser menor que valor do Boleto - VERIFIQUE!');
      end;
    end;

    if (DMBoleto.fdqryLISTA_BOLETOBOL_VALOR_DOCUMENTO.AsCurrency < edtVALOR_RECEBIDO.Value) then
    begin
      if not(MessageDlg('Valor recebido maior que valor do Boleto. ' + sLineBreak + 'Confirma recebimento no valor informado?', mtConfirmation, mbYesNo, 0) = mrYes) then
        Exit;
    end
    else
    if not(MessageDlg('Confirma baixa do boleto?', mtConfirmation, mbYesNo, 0) = mrYes) then
      Exit;
    UClassBoleto.BaixarBoletoManual(DMBoleto.fdqryLISTA_BOLETOBOL_RECEBIMENTO.AsInteger, edtDataBaixa.Date, edtVALOR_RECEBIDO.Value);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBoletoBaixa.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassBoleto.FecharQueryBoletoConf;
end;

procedure TFrmManBoletoBaixa.FormShow(Sender: TObject);
var
  vAberturaConf: TParametro;
begin
  inherited;
  vAberturaConf.pInteger01 := DMBoleto.fdqryLISTA_BOLETOBOL_BOLETO_CONF.AsInteger;
  UClassBoleto.AbrirQueryBoletoConf(vAberturaConf);
  edtDataBaixa.Date := getDate;
  edtVALOR_RECEBIDO.SetFocus;
end;

end.
