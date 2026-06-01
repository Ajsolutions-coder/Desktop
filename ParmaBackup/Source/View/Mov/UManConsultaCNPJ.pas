unit UManConsultaCNPJ;

interface

uses
  System.SysUtils, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, Vcl.Mask, PNGIMAGE, ACBrConsultaCNPJ, ACBrSocket, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab;

type
  TFrmManConsultaCNPJ = class(TFrmManPadrao)
    pnl1: TPanel;
    lbl1: TLabel;
    btnButBuscar: TBitBtn;
    medtCNPJ: TMaskEdit;
    pnl2: TPanel;
    pnl3: TPanel;
    lbl3: TLabel;
    lbl4: TLabel;
    lbl5: TLabel;
    lbl6: TLabel;
    lbl7: TLabel;
    lbl8: TLabel;
    lbl9: TLabel;
    lbl10: TLabel;
    lbl11: TLabel;
    lbl12: TLabel;
    lbl13: TLabel;
    lbl14: TLabel;
    edtTipo: TEdit;
    edtRazaoSocial: TEdit;
    edtAbertura: TEdit;
    edtEndereco: TEdit;
    edtNumero: TEdit;
    edtComplemento: TEdit;
    edtBairro: TEdit;
    edtCidade: TEdit;
    edtUF: TEdit;
    edtCEP: TEdit;
    edtSituacao: TEdit;
    ACBrConsultaCNPJ: TACBrConsultaCNPJ;
    edtFantasia: TEdit;
    btnImportarDados: TBitBtn;
    procedure FormShow(Sender: TObject);
//    procedure lblAtualizarCaptchaClick(Sender: TObject);
    procedure btnButBuscarClick(Sender: TObject);
    procedure btnFecharClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmManConsultaCNPJ: TFrmManConsultaCNPJ;

implementation

uses
  UClassGlobal;

{$R *.dfm}

procedure TFrmManConsultaCNPJ.btnButBuscarClick(Sender: TObject);
begin
//  inherited;
//  if EdtCaptcha.Text <> '' then
//  begin
//    if ACBrConsultaCNPJ.Consulta then
//    begin
      EdtTipo.Text        := ACBrConsultaCNPJ.EmpresaTipo;
      EdtRazaoSocial.Text := ACBrConsultaCNPJ.RazaoSocial;
      EdtAbertura.Text    := DateToStr( ACBrConsultaCNPJ.Abertura );
      EdtFantasia.Text    := ACBrConsultaCNPJ.Fantasia;
      EdtEndereco.Text    := ACBrConsultaCNPJ.Endereco;
      EdtNumero.Text      := ACBrConsultaCNPJ.Numero;
      EdtComplemento.Text := ACBrConsultaCNPJ.Complemento;
      EdtBairro.Text      := ACBrConsultaCNPJ.Bairro;
      EdtComplemento.Text := ACBrConsultaCNPJ.Complemento;
      EdtCidade.Text      := ACBrConsultaCNPJ.Cidade;
      EdtUF.Text          := ACBrConsultaCNPJ.UF;
      EdtCEP.Text         := ACBrConsultaCNPJ.CEP;
      EdtSituacao.Text    := ACBrConsultaCNPJ.Situacao;
//    end;
//  end
//  else
//  begin
//    MessageDlg('É necessário digitar o captcha.', mtInformation, [mbOK], 0);
//    EdtCaptcha.SetFocus;
//  end;
end;

procedure TFrmManConsultaCNPJ.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  ModalResult := mrOk;
end;

procedure TFrmManConsultaCNPJ.btnFecharClick(Sender: TObject);
begin
  inherited;
  ModalResult := mrCancel;
end;

procedure TFrmManConsultaCNPJ.FormShow(Sender: TObject);
begin
  inherited;
  tsDadosPrincipais.Visible := True;
  btnFechar.Visible         := True;
  // Se ação for igual a IMPORTAR habilita o botão importar dados
  btnImportarDados.Visible  := Acao = 'IMP';
  btnConfirmar.Visible      := False;
  btnCancelar.Visible       := False;

//  lblAtualizarCaptchaClick(sender);

  if (Trim(TGlobal.GetInstance.RemoveMascara(medtCNPJ.Text)) = EmptyStr) then
  begin
    medtCNPJ.SetFocus;
    Exit;
  end;

end;

//procedure TFrmManConsultaCNPJ.lblAtualizarCaptchaClick(Sender: TObject);
//var
//  Stream: TMemoryStream;
//  png: TPngImage;
//begin
//  Stream:= TMemoryStream.Create;
//  ACBrConsultaCNPJ.Captcha(Stream);
//  png:= TPngImage.Create;
//  try
//    png.LoadFromStream(Stream);
//    imgCaptcha.Picture.Assign(png);
//
//    EdtCaptcha.Clear;
//    EdtCaptcha.SetFocus;
//  finally
//    FreeAndNil(png);
//    FreeAndNil(Stream);
//  end;
//end;

end.
