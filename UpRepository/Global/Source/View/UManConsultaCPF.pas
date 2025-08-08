unit UManConsultaCPF;

interface

uses
  System.Classes, Vcl.Graphics, System.StrUtils, System.SysUtils,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, Vcl.Mask, ACBrConsultaCPF, JPEG, ACBrSocket, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab;

type
  TFrmManConsultaCPF = class(TFrmManPadrao)
    pnl1: TPanel;
    lbl1: TLabel;
    lbl2: TLabel;
    btnButBuscar: TBitBtn;
    edtCaptcha: TEdit;
    medtCPF: TMaskEdit;
    pnl2: TPanel;
    imgCaptcha: TImage;
    lblAtualizarCaptcha: TLabel;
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
  if not(TGlobal.GetInstance.ValidarDocumento(mensagem, 'CPF','', TGlobal.GetInstance.RemoveMascara(medtCPF.Text))) then
  begin
    medtCPF.SetFocus;
    Exit;
  end;

  if EdtCaptcha.Text <> '' then
  begin
    if ACBrConsultaCPF.Consulta(medtCPF.Text, EmptyStr, edtCaptcha.Text) then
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
  medtCPF.SetFocus;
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
