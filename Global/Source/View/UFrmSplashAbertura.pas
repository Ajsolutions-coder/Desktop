unit UFrmSplashAbertura;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics, IniFiles,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore,
  dxSkinsDefaultPainters, cxProgressBar, Vcl.StdCtrls, JvExControls, JvGradient,
  dxGDIPlusClasses, Vcl.ExtCtrls, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  dxSkinBasic, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkroom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringtime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinTheBezier, dxSkinValentine, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, dxUIAClasses, dxSkinWXI,
  JvAnimatedImage, JvGIFCtrl, cxImage, cxDBEdit, ACBrUtil;

type
    TFrmSplashAbertura = class(TForm)
    JvGradient1: TJvGradient;
    lblMsg: TLabel;
    fdmtbDADOS: TFDMemTable;
    fdmtbDADOSID: TIntegerField;
    fdmtbDADOSNOME: TStringField;
    fdmtbDADOSCONF: TStringField;
    fdmtbDADOSPRINCIPAL: TStringField;
    imgRevenda: TImage;
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;



var
  FrmSplashAbertura: TFrmSplashAbertura;
  caminhoINI, caminhoImagem, CaminhoIcone : String;
implementation
{$R *.dfm}

uses UDMBase, UClassglobal;


procedure TFrmSplashAbertura.FormCreate(Sender: TObject);
var
  ArquivoINIBases: String;
  NomeExe, Caminho, ArquivoINi: String;
begin
  try
    ArquivoINIBases  := ExtractFilePath(Application.ExeName) + 'UpBases.INI';
    if FileExists(ArquivoINIBases) then
    begin
      fdmtbDADOS.LoadFromFile(ArquivoINIBases);
      fdmtbDADOS.Open;
      if (fdmtbDADOS.RecordCount = 1) then
        caminhoINI  := ExtractFilePath(Application.ExeName) + fdmtbDADOSCONF.AsString
      else
      if (fdmtbDADOS.RecordCount > 1) then
      begin
        if (fdmtbDADOS.Locate('PRINCIPAL', 'S')) then
          caminhoINI  := ExtractFilePath(Application.ExeName) + fdmtbDADOSCONF.AsString
        else
          caminhoINI  := ExtractFilePath(Application.ExeName) + 'Conf.INI';
      end;
    end
    else
    begin
      NomeExe := StringReplace(ExtractFileName(Application.ExeName), '.exe' , '', []);
      Caminho := ExtractFileDir(Application.ExeName);
      ArquivoIni := Caminho + '\' + NomeExe + '.ini';

      if FileExists(ArquivoIni) then
        caminhoINI := ArquivoIni
        else
        caminhoINI  := ExtractFilePath(Application.ExeName) + 'Conf.INI';
    end;

  except
    on E:Exception do
    begin
      MessageDlg('Erro ao buscar INI.' + e.message, mtError, [mbOK], 0);
      Application.Terminate;
    end;
  end;

end;

procedure TFrmSplashAbertura.FormShow(Sender: TObject);
var
  ArquivoINI: TIniFile;
  Fundo: String;
  vCaminhoLogo: string;
begin
  try
    JvGradient1.BringToFront;
    ArquivoINI := TIniFile.Create(caminhoINI);
    try
      caminhoImagem := ArquivoINI.ReadString('BASE', 'IMAGEM', CaminhoImagem);
      CaminhoIcone := ArquivoINI.ReadString('BASE', 'ICONE', CaminhoIcone);
      try
        Fundo := ArquivoINI.ReadString('BASE', 'FUNDO', fundo);
        if fundo <> '' then
          JvGradient1.endColor := StringtoColor(Fundo);
      except
      end;
    finally
      ArquivoINI.Free;
    end;

    vCaminhoLogo := ExtractFilePath(Application.ExeName) + 'Imagens\logo\Login';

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

    if FilesExists(vCaminhoLogo) then
    begin
      imgRevenda.Picture := nil;
      imgRevenda.Picture.LoadFromFile(vCaminhoLogo);
      imgRevenda.Stretch := True;
      imgRevenda.Refresh;
    end;

    lblMsg.BringToFront;
    Application.ProcessMessages;
  finally
  end;
end;

end.
