unit UManEMailXmlContador;

interface

uses
  Winapi.Windows, System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls,
  cxContainer, cxEdit, cxDBEdit,
  JvDBCombobox, JvDBControls,
  cxTextEdit,
  cxDBLookupComboBox, cxMemo, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, JvExStdCtrls, JvCombobox, Vcl.Mask, JvExMask,
  JvToolEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit,
  cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, dxSkinsCore,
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
  dxSkinXmas2008Blue, Vcl.Menus, cxButtons;

type
  TFrmManEMailXmlContador = class(TFrmManPadrao)
    grpDestinatario: TGroupBox;
    edtDestinatarioEmail: TcxTextEdit;
    grpEmail: TGroupBox;
    mmoMensagem: TcxMemo;
    edtAssunto: TcxTextEdit;
    lbl4: TLabel;
    btnIncluirDestinatario: TSpeedButton;
    btnExcluiDestinatario: TSpeedButton;
    btnEnviarEmail: TBitBtn;
    mmoListaAnexos: TcxMemo;
    lbl6: TLabel;
    lbl8: TLabel;
    btnAnexar: TSpeedButton;
    btnExcluirAnexo: TSpeedButton;
    dlgOpen: TOpenDialog;
    mmoListaDestinatarios: TcxMemo;
    procedure btnIncluirDestinatarioClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnExcluiDestinatarioClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnEnviarEmailClick(Sender: TObject);
    procedure btnAnexarClick(Sender: TObject);
    procedure btnExcluirAnexoClick(Sender: TObject);
  private
    { Private declarations }
    procedure AjustarControlesTela(pSituacao: String);
    function ValidarCampos(var mensagem: string; pSituacao: string): Boolean;
    procedure PreencherEmailPadrao;
    procedure EnviarEmailXML(pAssunto, pMensagem: string; pListaDestinatarios, pListaAnexos: TStringList);

  public
    { Public declarations }
  end;

var
  FrmManEMailXmlContador: TFrmManEMailXmlContador;
  vListaDestinatarios, vListaAnexo: TStringList;

implementation

{$R *.dfm}

uses UClassGlobal, ULoadingNFe, UDMNotaFiscalEmitida;


procedure TFrmManEMailXmlContador.AjustarControlesTela(pSituacao: String);
begin
  if (pSituacao = 'SHOW') then
  begin
    PreencherEmailPadrao;
  end
  else
  if (pSituacao = 'DEST') then
  begin
    mmoListaDestinatarios.Clear;
    mmoListaDestinatarios.Lines := vListaDestinatarios;
  end
  else
  if (pSituacao = 'ANEXO') then
  begin
    mmoListaAnexos.Clear;
    mmoListaAnexos.Lines := vListaAnexo;
  end;
end;

procedure TFrmManEMailXmlContador.btnAnexarClick(Sender: TObject);
begin
  inherited;
  dlgOpen.Title := 'Selecione um arquivo para ser Anexado';
  dlgOpen.InitialDir := ExtractFileDir(application.ExeName);
  if dlgOpen.Execute then
   begin
     vListaAnexo.Add(dlgOpen.FileName);
     AjustarControlesTela('ANEXO');
   end;
   SetForegroundWindow(Handle);
end;

procedure TFrmManEMailXmlContador.btnCancelarClick(Sender: TObject);
begin
  inherited;
  if (MessageDlg('Deseja cancelar Envio do E-Mail?', mtConfirmation, mbYesNo, 0) = mrNo) then
      Exit;
  Self.Close;
end;

procedure TFrmManEMailXmlContador.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManEMailXmlContador.btnEnviarEmailClick(Sender: TObject);
begin
  inherited;
  try
    if (not(ValidarCampos(mensagem, 'EMAIL')))   then
      raise Exception.Create(mensagem);

    //Tela de Aguarde
    if not Assigned(FrmLoadingNFe) then
      FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'Enviando arquivo por E-mail.' +
                                                   sLineBreak +
                                                   'Isso pode demorar alguns minutos.' + sLineBreak +
                                                   'Aguarde a mensagem de OK.', 'E')
    else
      FrmLoadingNFe.mmoResposta.Lines.Add('Enviando arquivo por E-mail.' +
                                          sLineBreak +
                                          'Isso pode demorar alguns minutos.' + sLineBreak +
                                          'Aguarde a mensagem de OK.');

    try
//      // Validando NF-e
//      EnviarEmailXML(Trim(edtAssunto.Text),
//                     Trim(mmoMensagem.Text),
//                     vListaDestinatarios,
//                     vListaAnexo);

      TGlobal.GetInstance.EnviarEmail(TGlobal.GetInstance.EmpnEmailHost,
                                      TGlobal.GetInstance.EmpnEmailUsuario,
                                      TGlobal.GetInstance.EmpnEmailSenha,
                                      edtAssunto.Text,
                                      mmoMensagem.Text,
                                      StrToInt(TGlobal.GetInstance.EmpnEmailPorta),
                                      100,
                                      vListaAnexo,
                                      vListaDestinatarios);

    finally
      FrmLoadingNFe.Close;
      FreeAndNil(FrmLoadingNFe);
    end;
    MessageDlg('EMAIL ENVIADO COM SUCESSO !!!', mtInformation, [mbOk], 0);
    btnCancelar.Enabled := False;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManEMailXmlContador.btnExcluiDestinatarioClick(Sender: TObject);
begin
  inherited;
  vListaDestinatarios.Delete(vListaDestinatarios.Count - 1);
  AjustarControlesTela('DEST');
end;

procedure TFrmManEMailXmlContador.btnExcluirAnexoClick(Sender: TObject);
begin
  inherited;
  if (vListaAnexo.Count = 1) then
    Exit;
  vListaAnexo.Delete(vListaAnexo.Count - 1);
  AjustarControlesTela('ANEXO');
end;

procedure TFrmManEMailXmlContador.btnIncluirDestinatarioClick(
  Sender: TObject);
begin
  inherited;
  if (edtDestinatarioEmail.Text <> EmptyStr)then
    vListaDestinatarios.Add(Trim(edtDestinatarioEmail.Text));
  AjustarControlesTela('DEST');
  edtDestinatarioEmail.Text := EmptyStr;
end;

procedure TFrmManEMailXmlContador.EnviarEmailXML(pAssunto, pMensagem: string;
  pListaDestinatarios, pListaAnexos: TStringList);
var
  i: integer;
begin
  try
    // Enviar Email
    DMNotaFiscalEmitida.ACBrMail.Clear;
    DMNotaFiscalEmitida.ACBrMail.Host := TGlobal.GetInstance.EmpnEmailHost;
    DMNotaFiscalEmitida.ACBrMail.Port := TGlobal.GetInstance.EmpnEmailPorta;
    DMNotaFiscalEmitida.ACBrMail.Username := TGlobal.GetInstance.EmpnEmailUsuario;
    DMNotaFiscalEmitida.ACBrMail.Password := TGlobal.GetInstance.EmpnEmailSenha;
    DMNotaFiscalEmitida.ACBrMail.From := TGlobal.GetInstance.EmpnEmailUsuario;
    DMNotaFiscalEmitida.ACBrMail.SetSSL := (TGlobal.GetInstance.EmpnEmailSSL = 'S');
    DMNotaFiscalEmitida.ACBrMail.SetTLS := (TGlobal.GetInstance.EmpnEmailTSL = 'S');
    DMNotaFiscalEmitida.ACBrMail.Subject := pAssunto;
    DMNotaFiscalEmitida.ACBrMail.AltBody.Text := pMensagem;
    DMNotaFiscalEmitida.ACBrMail.Body.Text := pMensagem;

    for i := 0 to pListaDestinatarios.Count -1 do
    begin
      DMNotaFiscalEmitida.ACBrMail.AddAddress(pListaDestinatarios[i]);
    end;

    // Anexos
    if Assigned(pListaAnexos) then
    begin
      for i := 0 to pListaAnexos.Count - 1 do
      begin
        DMNotaFiscalEmitida.ACBrMail.AddAttachment(pListaAnexos[i]);
      end;
    end;
    DMNotaFiscalEmitida.ACBrMail.Send(false);
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Enviar Email: ' + E.Message);
    end;
  end;
end;

procedure TFrmManEMailXmlContador.FormShow(Sender: TObject);
begin
  inherited;
  vListaDestinatarios := TStringList.Create;
  vListaAnexo := TStringList.Create;
  AjustarControlesTela('SHOW');
end;

procedure TFrmManEMailXmlContador.PreencherEmailPadrao;
begin
  // Preencher Anexo
  vListaAnexo.Add(ParametroAbertura.pString01);
  AjustarControlesTela('ANEXO');

  if (ParametroAbertura.pString02 <> EmptyStr) then
  begin
    vListaDestinatarios.Add(ParametroAbertura.pString02);
    AjustarControlesTela('DEST');
  end;

  // Preencher Assunto
  edtAssunto.Text := ParametroAbertura.pString03;

  // Preencher mensagem
  mmoMensagem.Text := ParametroAbertura.pString04;
end;

function TFrmManEMailXmlContador.ValidarCampos(var mensagem: string; pSituacao: string): Boolean;
begin
  if (pSituacao = 'EMAIL') then
  begin
    if (vListaDestinatarios.Count = 0) then
    begin
      mensagem := 'Não foi informado Destinatário para envio do E-mail - Verifique';
      pgcManutencao.ActivePage := tsDadosPrincipais;
      edtAssunto.SetFocus;
      Result := False;
      Exit;
    end;
    if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'ASSUNTO', edtAssunto.Text)) then
    begin
      pgcManutencao.ActivePage := tsDadosPrincipais;
      edtAssunto.SetFocus;
      Result := False;
      Exit;
    end;
  end;
  Result := True;
end;

end.
