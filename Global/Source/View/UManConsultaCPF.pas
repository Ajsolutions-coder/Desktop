unit UManConsultaCPF;

interface

uses
  System.Classes, Vcl.Graphics, System.StrUtils, System.SysUtils,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, Vcl.Mask, ACBrConsultaCPF, JPEG, ACBrSocket, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxCore, cxDateUtils, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary,
  dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar, Vcl.Menus, cxButtons;

type
  TFrmManConsultaCPF = class(TFrmManPadrao)
    pnl3: TPanel;
    lbl3: TLabel;
    lbl4: TLabel;
    lblRzLabel1: TLabel;
    lblRzLabel2: TLabel;
    lblRzLabel3: TLabel;
    edtRazaoSocial: TEdit;
    edtSituacao: TEdit;
    edtDigitoVerificador: TEdit;
    edtCodCtrlControle: TEdit;
    edtEmissao: TEdit;
    ACBrConsultaCPF: TACBrConsultaCPF;
    btnImportarDados: TBitBtn;
    Panel1: TPanel;
    Label1: TLabel;
    Label14: TLabel;
    Label2: TLabel;
    edtCaptcha: TEdit;
    Panel3: TPanel;
    imgCaptcha: TImage;
    btnButBuscar: TBitBtn;
    edtDtNasc: TcxDateEdit;
    edtCPF: TMaskEdit;
    lblAtualizarCaptcha: TLabel;
    procedure btnButBuscarClick(Sender: TObject);
    procedure lblAtualizarCaptchaClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnFecharClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmManConsultaCPF: TFrmManConsultaCPF;

implementation

{$R *.dfm}

uses UClassGlobal;

procedure TFrmManConsultaCPF.btnButBuscarClick(Sender: TObject);
begin
  inherited;
  if not(TGlobal.GetInstance.ValidarDocumento(mensagem, 'CPF','', TGlobal.GetInstance.RemoveMascara(edtCPF.Text))) then
  begin
    edtCPF.SetFocus;
    Exit;
  end;

  if EdtCaptcha.Text <> '' then
  begin
    if ACBrConsultaCPF.Consulta(edtCPF.Text, edtDtNasc.Text, edtCaptcha.Text) then
    begin
      edtRazaoSocial.Text      := ACBrConsultaCPF.Nome;
      edtSituacao.Text         := ACBrConsultaCPF.Situacao;
      edtEmissao.Text           := ACBrConsultaCPF.Emissao;
      edtCodCtrlControle.Text   := ACBrConsultaCPF.CodCtrlControle;
      edtDigitoVerificador.Text := ACBrConsultaCPF.DigitoVerificador;
    end;
  end
  else
  begin
    MessageDlg('É necessário digitar o captcha.', mtInformation, [mbOK], 0);
    edtCaptcha.SetFocus;
  end;
end;

procedure TFrmManConsultaCPF.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  ModalResult := mrOk;
end;

procedure TFrmManConsultaCPF.btnFecharClick(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TFrmManConsultaCPF.FormShow(Sender: TObject);
begin
  inherited;
  tsDadosPrincipais.Visible := True;
  btnFechar.Visible         := True;
  btnConfirmar.Visible      := False;
  btnCancelar.Visible       := False;

  lblAtualizarCaptchaClick(lblAtualizarCaptcha);

  if (Trim(TGlobal.GetInstance.RemoveMascara(edtCPF.Text)) = EmptyStr) then
  begin
    edtCPF.SetFocus;
    Exit;
  end
  else
  if (edtDtNasc.Date = 00/00/0000) then
  begin
    edtDtNasc.SetFocus;
    Exit;
  end;

  edtCaptcha.SetFocus;
end;

procedure TFrmManConsultaCPF.lblAtualizarCaptchaClick(Sender: TObject);
var
  Stream: TMemoryStream;
  ImgArq: String;
begin
  Stream := TMemoryStream.Create;
  try
    ACBrConsultaCPF.Captcha(Stream);
    ImgArq := ExtractFilePath(ParamStr(0))+PathDelim+'captch.png';
    Stream.SaveToFile( ImgArq );
    imgCaptcha.Picture.LoadFromFile( ImgArq );

    EdtCaptcha.Clear;
    EdtCaptcha.SetFocus;
  finally
    Stream.Free;
  end;
end;

end.
