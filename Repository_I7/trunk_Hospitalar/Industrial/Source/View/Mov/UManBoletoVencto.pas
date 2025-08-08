unit UManBoletoVencto;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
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
  dxSkinXmas2008Blue, JvToolEdit, JvBaseEdits, JvDBControls, Vcl.StdCtrls,
  Vcl.Mask, JvExMask, cxTextEdit, cxDBEdit, cxStyles, cxClasses, Vcl.AppEvnts,
  ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls, UDMBoleto,
  UClassGlobal, UClassBoleto;

type
  TFrmManBoletoVencto = class(TFrmManPadrao)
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
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    dbedtBOL_SACADO_NOME: TcxDBTextEdit;
    dbedtBOL_SACADO_CNPJ_CPF: TcxDBTextEdit;
    cxDBTextEdit1: TcxDBTextEdit;
    cxDBTextEdit2: TcxDBTextEdit;
    cxDBTextEdit3: TcxDBTextEdit;
    cxDBTextEdit4: TcxDBTextEdit;
    cxDBTextEdit5: TcxDBTextEdit;
    cxDBTextEdit6: TcxDBTextEdit;
    grpDadosBaixa: TGroupBox;
    Label9: TLabel;
    edtDataVencto: TJvDateEdit;
    Label8: TLabel;
    dbedtREC_VENC_ORIGINAL: TJvDBDateEdit;
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmManBoletoVencto: TFrmManBoletoVencto;

implementation

{$R *.dfm}

procedure TFrmManBoletoVencto.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TFrmManBoletoVencto.btnConfirmarClick(Sender: TObject);
var
  vAberturaConf: TParametro;
begin
  inherited;
  try
    if (DMBoleto.fdqryLISTA_BOLETOREC_VENC_ORIGINAL.AsDateTime > edtDataVencto.Date) then
    begin
      edtDataVencto.SetFocus;
      raise Exception.Create('Novo Vencimento não pode ser menor que Vencimento Original - VERIFIQUE!');
    end;
    if not(MessageDlg('Confirma alteração do vencimento do boleto?', mtConfirmation, mbYesNo, 0) = mrYes) then
      Exit;


    try
      // Boletos
      vAberturaConf.pInteger01 := DMBoleto.fdqryLISTA_BOLETOBOL_BOLETO_CONF.AsInteger;
      UClassBoleto.AbrirQueryBoletoConf(vAberturaConf);
      if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_PROTESTO_DIAS.AsInteger > 0) then
        UClassBoleto.AlterarVencimento(DMBoleto.fdqryLISTA_BOLETOBOL_ID.AsInteger,
                                       DMBoleto.fdqryLISTA_BOLETOBOL_RECEBIMENTO.AsInteger,
                                       edtDataVencto.Date,
                                       (edtDataVencto.Date + DMBoleto.fdqryTB_BOLETO_CONFBOLC_PROTESTO_DIAS.AsInteger))
      else
        UClassBoleto.AlterarVencimento(DMBoleto.fdqryLISTA_BOLETOBOL_ID.AsInteger,
                                       DMBoleto.fdqryLISTA_BOLETOBOL_RECEBIMENTO.AsInteger,
                                       edtDataVencto.Date, 0)
    finally
      UClassBoleto.FecharQueryBoletoConf;
    end;
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

end.
