unit UManManifestacaoDestinatarioConfirmacao;

interface

uses
  System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.StdCtrls, Vcl.Buttons,

  cxContainer, cxEdit, cxDBEdit,
  JvDBControls,
  JvDBCombobox, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  JvExStdCtrls, JvCombobox, cxMaskEdit, cxDropDownEdit, cxCalendar,
  cxCurrencyEdit, Vcl.Mask, JvExMask, JvToolEdit, cxTextEdit, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.ExtCtrls,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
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
  dxSkinXmas2008Blue, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, Vcl.Menus, cxButtons;

type
  TFrmManManifestacaoDestinatarioConfirmacao = class(TFrmManPadrao)
    grp1: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    lbl3: TLabel;
    lbl4: TLabel;
    lbl5: TLabel;
    lbl6: TLabel;
    lbl7: TLabel;
    lbl8: TLabel;
    lbl9: TLabel;
    lbl11: TLabel;
    lbl12: TLabel;
    lbl13: TLabel;
    dbedtNFD_CHAVE_ACESSO: TcxDBTextEdit;
    dbedtNFD_CNPJ_CPF: TcxDBTextEdit;
    dbedtNFD_IE: TcxDBTextEdit;
    dbedtNFD_DT_EMISSAO: TJvDBDateEdit;
    dbedtNFD_TIPO_NF: TcxDBCurrencyEdit;
    dbedtNFD_DIG_VAL: TcxDBTextEdit;
    dbedtNFD_DH_RECEBIMENTO: TcxDBDateEdit;
    dbedtNFD_ULTIMO_NSU: TcxDBTextEdit;
    dbedtNFD_DH_RESPOSTA: TcxDBDateEdit;
    dbedtNFD_RSOCIAL_NOME: TcxDBTextEdit;
    dbcbbNFD_TIPO_NF: TJvDBComboBox;
    dbcbbNFD_SITUACAO_NF: TJvDBComboBox;
    grp2: TGroupBox;
    lbl10: TLabel;
    dbcbbNFD_CONFIRMACAO: TJvDBComboBox;
    lbl14: TLabel;
    lbl15: TLabel;
    dbedtNFD_MSG_RETORNO: TcxDBTextEdit;
    dbedtNFD_COD_RETORNO: TcxDBTextEdit;
    lbl16: TLabel;
    dbedtNFD_PROTOCOLO_CONFIRMACAO: TcxDBTextEdit;
    lbl17: TLabel;
    dbedt4: TcxDBDateEdit;
    lbl18: TLabel;
    dbedtNFD_NSU: TcxDBTextEdit;
    lbl19: TLabel;
    dbedtNFD_JUSTIFICATIVA: TcxDBTextEdit;
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure dbcbbNFD_CONFIRMACAOChange(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    var
      vTipoResposta: Integer;
  end;

var
  FrmManManifestacaoDestinatarioConfirmacao: TFrmManManifestacaoDestinatarioConfirmacao;
  vConfirmacaoAnt: string;

implementation

{$R *.dfm}

uses UDMManifestacaoDestinario, UClassManifestacaoDestinatario, UClassGlobal,
  ULoadingNFe;

procedure TFrmManManifestacaoDestinatarioConfirmacao.btnCancelarClick(
  Sender: TObject);
begin
  inherited;
  try
    UClassManifestacaoDestinatario.CancelarConfirmacao;
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManManifestacaoDestinatarioConfirmacao.btnConfirmarClick(
  Sender: TObject);
begin
  inherited;
  try
    if (DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADANFD_CONFIRMACAO.AsString = '0') then
    begin
      dbcbbNFD_CONFIRMACAO.SetFocus;
      raise Exception.Create('Informe uma Confirmação de Resposta');
    end;
    if (DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADANFD_CONFIRMACAO.AsString = '3') and
       ((Length(DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADANFD_JUSTIFICATIVA.AsString) < 15) or
        (Length(DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADANFD_JUSTIFICATIVA.AsString) > 255)) then
    begin
      dbedtNFD_JUSTIFICATIVA.SetFocus;
      raise Exception.Create('Informe uma Justificativa de 15 à 255 caracteres para OPERAÇÃO NÃO REALIZADA');
    end;

    //Tela de Aguarde
    if not Assigned(FrmLoadingNFe) then
      FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'Enviando manifestação', '')
    else
      FrmLoadingNFe.mmoResposta.Lines.Add('Enviando manifestação');

    try
      // Enviar Evento Confirmação
      if (UClassManifestacaoDestinatario.EnviarConfirmacao(mensagem,
                                                           DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADANFD_CHAVE_ACESSO.AsString,
                                                           DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADANFD_CONFIRMACAO.AsString,
                                                           vConfirmacaoAnt))
      then
      begin
        MessageDlg('Manifestação Enviada com Sucesso: ' + sLineBreak + mensagem, mtInformation, [mbYes], 0);
        Self.Close;
      end
      else
      begin
        raise Exception.Create('Erro ao Enviar Manifestação: ' + sLineBreak + mensagem);
      end;
    finally
      FrmLoadingNFe.Close;
      FreeAndNil(FrmLoadingNFe);
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManManifestacaoDestinatarioConfirmacao.dbcbbNFD_CONFIRMACAOChange(
  Sender: TObject);
begin
  inherited;
  dbedtNFD_JUSTIFICATIVA.Clear;
  dbedtNFD_JUSTIFICATIVA.Enabled := DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADANFD_CONFIRMACAO.AsString = '3';
end;

procedure TFrmManManifestacaoDestinatarioConfirmacao.FormShow(Sender: TObject);
begin
  inherited;
  btnConfirmar.Caption := 'Enviar [F12]';

  dbedtNFD_JUSTIFICATIVA.Enabled := DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADANFD_CONFIRMACAO.AsString = '3';

  if (Length(DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADANFD_CNPJ_CPF.AsString) = 14) then
    DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADANFD_CNPJ_CPF.EditMask := '99.999.999/9999-99;0;'
  else
    DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADANFD_CNPJ_CPF.EditMask := '999.999.999-99;0;';

  vConfirmacaoAnt := DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADANFD_CONFIRMACAO.AsString;
end;

end.
