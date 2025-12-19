unit UManManifestacaoDestinatarioConsNFe;

interface

uses
  System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls,
  cxContainer, cxEdit, cxTextEdit, JvBaseEdits, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, Vcl.Mask, JvExMask, JvToolEdit,
  cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls,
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
  dxSkinXmas2008Blue, cxMaskEdit, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, Vcl.Menus, cxButtons;

type
  TFrmManManifestacaoDestinatarioConsNFe = class(TFrmManPadrao)
    grp3: TGroupBox;
    rgFormaPesquisa: TRadioGroup;
    edtNSU: TcxTextEdit;
    edtUltimoNSU: TcxTextEdit;
    mskChaveAcesso: TcxMaskEdit;
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure rgFormaPesquisaClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmManManifestacaoDestinatarioConsNFe: TFrmManManifestacaoDestinatarioConsNFe;

implementation

{$R *.dfm}

uses ULoadingNFe, UClassManifestacaoDestinatario, UClassGlobal;

procedure TFrmManManifestacaoDestinatarioConsNFe.btnCancelarClick(
  Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TFrmManManifestacaoDestinatarioConsNFe.btnConfirmarClick(
  Sender: TObject);
var
  vChaveAcesso, vNSU, vFormaPesquisa: string;
begin
  inherited;
  try
    vFormaPesquisa := IntToStr(rgFormaPesquisa.ItemIndex);
    if (vFormaPesquisa = '1') then
      vNSU := edtUltimoNSU.Text
    else
    if (vFormaPesquisa = '2') then
      vNSU := edtNSU.Text;
    vChaveAcesso := Trim(TGlobal.GetInstance.RemoveMascara(mskChaveAcesso.Text));

    if (vFormaPesquisa = '1') and (vNSU = EmptyStr) then
    begin
      edtUltimoNSU.SetFocus;
      raise Exception.Create('Informe o NSU pelo qual deve-se iniciar a pesquisa.');
    end;
    if (vFormaPesquisa = '2') and (vNSU = EmptyStr) then
    begin
      edtNSU.SetFocus;
      raise Exception.Create('Informe o NSU que deseja pesquisar.');
    end;
    if (vFormaPesquisa = '3') and (vChaveAcesso = EmptyStr) then
    begin
      mskChaveAcesso.SetFocus;
      raise Exception.Create('Informe a Chave de Acesso da NF-e que deseja pesquisar.');
    end;

    //Tela de Aguarde
    if not Assigned(FrmLoadingNFe) then
      FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'Pesquisando notas destinadas', '')
    else
      FrmLoadingNFe.mmoResposta.Lines.Add('Pesquisando notas destinadas');

    try
      // Resquisar Notas Destinadas
      UClassManifestacaoDestinatario.PesquisarNotasDestinadasDist(mensagem, vFormaPesquisa, vNSU, vChaveAcesso);
      MessageDlg(mensagem, mtInformation, [mbYes], 0);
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

procedure TFrmManManifestacaoDestinatarioConsNFe.FormShow(Sender: TObject);
begin
  inherited;
  btnConfirmar.Caption := 'Consultar [F12]';
  edtUltimoNSU.Visible := False;
  edtNSU.Visible := False;
  mskChaveAcesso.Visible := False;
end;

procedure TFrmManManifestacaoDestinatarioConsNFe.rgFormaPesquisaClick(
  Sender: TObject);
begin
  inherited;
  edtUltimoNSU.Visible := rgFormaPesquisa.ItemIndex = 1;
  edtNSU.Visible := rgFormaPesquisa.ItemIndex = 2;
  mskChaveAcesso.Visible := rgFormaPesquisa.ItemIndex = 3;
end;

end.
