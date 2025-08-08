unit UManCaixaEmailConf;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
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
  cxTextEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, Vcl.Mask, JvExMask, JvToolEdit, JvBaseDlg,
  JvSelectDirectory, Vcl.ExtDlgs, cxDBEdit, cxSpinEdit, cxTimeEdit, JvDBControls,
  cxCheckBox;

type
  TFrmManCaixaEmailConf = class(TFrmManPadrao)
    JvSelectDirectory1: TJvSelectDirectory;
    Label118: TLabel;
    Label119: TLabel;
    Label120: TLabel;
    Label121: TLabel;
    dbedtHSPC_EMAIL_HOST: TcxDBTextEdit;
    dbedtHSPC_EMAIL_PORTA: TcxDBTextEdit;
    dbedtHSPC_EMAIL_USUARIO: TcxDBTextEdit;
    dbedtHSPC_EMAIL_SENHA: TcxDBTextEdit;
    grpOpcoesEnvio: TGroupBox;
    chckHSPC_EMAIL_SSL: TcxDBCheckBox;
    chckHSPC_EMAIL_CONFIRMA: TcxDBCheckBox;
    chckHSPC_EMAIL_TSL: TcxDBCheckBox;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }

  public
    { Public declarations }
  end;

var
  FrmManCaixaEmailConf: TFrmManCaixaEmailConf;

implementation

{$R *.dfm}

uses UClassCaixa, UClassGlobal, UntPesquisar, UDMCaixa, UManCaixa,
  UClassHospedagem, UDMHospedagem, UManHospedagemValores;

{ TFrmManCaixaEmailConf }

procedure TFrmManCaixaEmailConf.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Deseja cancelar Alteração na Configuração do E-Mail?', mtConfirmation, mbYesNo, 0) = mrNo) then
      Exit;
    UClassHospedagem.FinalizarCadastroConf('CAN');
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMHospedagem.fdqryTB_HOSP_CONFIG), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCaixaEmailConf.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Tem certeza que deseja gravar a Configuração do E-Mail?', mtConfirmation, mbYesNo, 0) = mrNo) then
      Exit;
    UClassHospedagem.FinalizarCadastroConf('CON');
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMHospedagem.fdqryTB_HOSP_CONFIG), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCaixaEmailConf.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassHospedagem.IniciarCadastroConf();
    dbedtHSPC_EMAIL_HOST.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMHospedagem.fdqryTB_HOSP_CONFIG), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end
end;

end.
