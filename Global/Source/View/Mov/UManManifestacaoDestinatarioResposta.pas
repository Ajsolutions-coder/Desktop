unit UManManifestacaoDestinatarioResposta;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, dxSkinsCore, dxSkinsDefaultPainters,
  cxControls, cxContainer, cxEdit, cxGroupBox, cxRadioGroup, cxTextEdit,
  cxDBEdit, Vcl.StdCtrls, cxButtons, Vcl.ExtCtrls, cxMemo, cxGridDBTableView,
  ACBrBase, ACBrEnterTab, dxSkinBasic, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkroom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringtime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinTheBezier, dxSkinValentine,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue;

type
  TFrmManManifestacaoDestinatarioResposta = class(TForm)
    pnlControles: TPanel;
    btnConfirmar: TcxButton;
    pnlDadosPrincipais: TPanel;
    grp2: TGroupBox;
    lbl19: TLabel;
    rdgrpResposta: TcxRadioGroup;
    edtJustificativa: TcxTextEdit;
    GroupBox1: TGroupBox;
    mmoRetorno: TcxMemo;
    btnFechar: TcxButton;
    ACBrEnterTab1: TACBrEnterTab;
    procedure btnFecharClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure rdgrpRespostaPropertiesChange(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
    pRegistros: TCxGridDBTableView;
  end;

var
  FrmManManifestacaoDestinatarioResposta: TFrmManManifestacaoDestinatarioResposta;

implementation

{$R *.dfm}

uses ULoadingNFe, UClassManifestacaoDestinatario, UClassGlobal,
  UMovManifestacaoDestinatario;

procedure TFrmManManifestacaoDestinatarioResposta.btnConfirmarClick(
  Sender: TObject);
var
  mensagem: String;
  vRetorno: Boolean;
begin
  mensagem := EmptyStr;
  try
    if (rdgrpResposta.ItemIndex = 0) then
    begin
      rdgrpResposta.SetFocus;
      raise Exception.Create('Informe uma Confirmação de Resposta');
    end;
    if (rdgrpResposta.ItemIndex = 3) and
       (Length(edtJustificativa.Text) < 15) or
        (Length(edtJustificativa.Text) > 255) then
    begin
      edtJustificativa.SetFocus;
      raise Exception.Create('Informe uma Justificativa de 15 à 255 caracteres para OPERAÇÃO NÃO REALIZADA');
    end;
    FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'ENVIANDO MANIFESTAÇÃO', '');
    try
      // Enviar Evento Confirmação
      vRetorno := UClassManifestacaoDestinatario.ManifestarVarios(mensagem, IntToStr(rdgrpResposta.ItemIndex), pRegistros);
    finally
      FrmLoadingNFe.Close;
      FreeAndNil(FrmLoadingNFe);
      if (vRetorno) then
      begin
        MessageDlg('Notas manifestadas com sucesso!', mtInformation, [mbYes], 0);
        btnFechar.SetFocus;
      end
      else
      begin
        MessageDlg('Notas com erro: ' + sLineBreak + mensagem, mtWarning, [mbYes], 0);
        mmoRetorno.SetFocus;
      end
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManManifestacaoDestinatarioResposta.btnFecharClick(
  Sender: TObject);
begin
  Self.Close;
end;

procedure TFrmManManifestacaoDestinatarioResposta.FormKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if (Key = VK_ESCAPE) then
    btnFechar.Click
  else
  if (Key = VK_F12) then
    btnConfirmar.Click;
end;

procedure TFrmManManifestacaoDestinatarioResposta.rdgrpRespostaPropertiesChange(
  Sender: TObject);
begin
  inherited;
  edtJustificativa.Clear;
  edtJustificativa.Enabled := rdgrpResposta.ItemIndex = 3;
end;

end.
