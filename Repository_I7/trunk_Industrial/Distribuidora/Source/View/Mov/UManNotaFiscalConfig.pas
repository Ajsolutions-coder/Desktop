unit UManNotaFiscalConfig;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, JvExStdCtrls, JvCombobox, JvDBCombobox, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, cxCheckBox, cxDBEdit;

type
  TFrmManNotaFiscalConfig = class(TFrmManPadrao)
    Label3: TLabel;
    Label2: TLabel;
    dbcbbNFC_OBRIGAR_CUSTOS: TJvDBComboBox;
    Label1: TLabel;
    dbcbbNFC_CONVERSAO_UNIDADE: TJvDBComboBox;
    chckNFC_CNPJ_DIFERENTE: TcxDBCheckBox;
    chckNFC_ALTERAR_LIGACAO: TcxDBCheckBox;
    chckNFC_PRODUTO_COM_IMPOSTO: TcxDBCheckBox;
    cxDBCheckBox1: TcxDBCheckBox;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmManNotaFiscalConfig: TFrmManNotaFiscalConfig;

implementation

{$R *.dfm}

uses UDMNotaFiscalRecebida, UClassNotaFiscalRecebida, UClassGlobal;

procedure TFrmManNotaFiscalConfig.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Deseja cancelar Alteração na Configuração de Nota Fiscal?', mtConfirmation, mbYesNo, 0) = mrNo) then
      Exit;
    UClassNotaFiscalRecebida.FinalizarCadastroConf('CAN');
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_CONFIG), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalConfig.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Tem certeza que deseja gravar a Configuração de Nota Fiscal?', mtConfirmation, mbYesNo, 0) = mrNo) then
      Exit;
    UClassNotaFiscalRecebida.FinalizarCadastroConf('CON');
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_CONFIG), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalConfig.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassNotaFiscalRecebida.IniciarCadastroConf();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_CONFIG), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end
end;

end.
