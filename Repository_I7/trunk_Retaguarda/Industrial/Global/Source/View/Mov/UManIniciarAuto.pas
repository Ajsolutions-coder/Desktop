unit UManIniciarAuto;

interface

uses
  System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics, Winapi.Windows, Winapi.Messages,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkroom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringtime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, cxGraphics, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, Vcl.StdCtrls, cxButtons, Vcl.ExtCtrls,
  JvExControls, JvGradient, dxGDIPlusClasses, dxSkinsDefaultPainters,
  dxSkinValentine, ACBrUtil;

type
  TFrmManIniciarAutoAtendimento = class(TForm)
    imgLogo: TImage;
    jvgrdntPortaria: TJvGradient;
    pnlControles: TPanel;
    btnIncluir: TcxButton;
    procedure btnSairClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnIncluirKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmManIniciarAutoAtendimento: TFrmManIniciarAutoAtendimento;

implementation

{$R *.dfm}

uses UDMBase, UManLiberacaoSenha, UClassGlobal, UFrmManBalcaoTouchAuto;

procedure TFrmManIniciarAutoAtendimento.btnIncluirClick(Sender: TObject);
var
  ParametroAbertura: TParametro;
begin
  //ModalResult := mrOk;
  try
    ParametroAbertura.pString01 := 'AUTO';
    frmManBalcaoTouchAuto := TfrmManBalcaoTouchAuto.Create(Self, 'I', ParametroAbertura);
    frmManBalcaoTouchAuto.ShowModal;
  finally
    frmManBalcaoTouchAuto.Release;
  end;
end;

procedure TFrmManIniciarAutoAtendimento.btnIncluirKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if (Key = 27) then
  begin
    if (MessageDlg('Deseja sair do Auto Atendimento?', mtConfirmation, mbYesNo, 0) = mrNo) then
      exit;

    Application.Terminate
  end;

end;

procedure TFrmManIniciarAutoAtendimento.btnSairClick(Sender: TObject);
begin
  if (MessageDlg('Deseja sair do Auto Atendimento?', mtConfirmation, mbYesNo, 0) = mrNo) then
    exit;
  Application.Terminate
end;

procedure TFrmManIniciarAutoAtendimento.FormKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if (Key = VK_END) then
    btnSairClick(Self);
end;

procedure TFrmManIniciarAutoAtendimento.FormShow(Sender: TObject);
var
  vCaminhoLogo: string;
  vAchei: Boolean;
begin
 //Carregar logo tela principal

  vAchei := False;
  vCaminhoLogo := ExtractFilePath(Application.ExeName) + 'Imagens\Logo';

  if FilesExists(vCaminhoLogo + '.png') then
  begin
    vCaminhoLogo := vCaminhoLogo + '.png';
    vAchei := True;
  end
  else
  if FilesExists(vCaminhoLogo + '.jpg') then
  begin
    vCaminhoLogo := vCaminhoLogo + '.jpg';
    vAchei := True;
  end
  else
  if FilesExists(vCaminhoLogo + '.jpeg') then
  begin
    vCaminhoLogo := vCaminhoLogo + '.jpeg';
    vAchei := True;
  end
  else
  if FilesExists(vCaminhoLogo + '.bmp') then
  begin
    vCaminhoLogo := vCaminhoLogo + '.bmp';
    vAchei := True;
  end;

  if (vAchei = False) then
  begin
    vCaminhoLogo := ExtractFilePath(Application.ExeName) + 'Imagens\Parmasoft';

    if FilesExists(vCaminhoLogo + '.png') then
      vCaminhoLogo := vCaminhoLogo + '.png'
    else
    if FilesExists(vCaminhoLogo + '.jpg') then
      vCaminhoLogo := vCaminhoLogo + '.jpg'
    else
    if FilesExists(vCaminhoLogo + '.jpeg') then
      vCaminhoLogo := vCaminhoLogo + '.jpeg'
    else
    if FilesExists(vCaminhoLogo + '.bmp') then
      vCaminhoLogo := vCaminhoLogo + '.bmp';
  end;

  if FilesExists(vCaminhoLogo) then
  begin
    imgLogo.Picture := nil;
    imgLogo.Picture.LoadFromFile(vCaminhoLogo);
    imgLogo.Stretch := True;
    imgLogo.Refresh;
  end;
end;

end.
