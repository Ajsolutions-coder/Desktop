unit UDMBase;

interface

uses
  System.SysUtils, System.Classes, System.IniFiles,
  Vcl.Forms, Vcl.Dialogs, Data.DB,

  FireDAC.Comp.Client,
  FireDAC.Comp.UI,
  FireDAC.Phys,
  FireDAC.Phys.FB,
  FireDAC.Phys.FBDef,
  FireDAC.Phys.IBBase,
  FireDAC.Stan.Intf,
  FireDAC.Stan.Option,
  FireDAC.Stan.Def,
  FireDAC.Stan.Error,
  FireDAC.Stan.Pool,
  FireDAC.Stan.Async,
  FireDAC.UI.Intf,
  FireDAC.VCLUI.Wait,

  ACBrBase, ACBrValidador, ACBrMail, ACBrCEP,
  IdFTP, IdHTTP, IdSSL, IdSSLOpenSSL,
  Datasnap.DSClientRest,

  cxGraphics, cxImageList, dxSkinsCore, dxSkinsForm, dxCore, FireDAC.Phys.Intf,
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
  dxSkinTheBezier, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, cxClasses, cxLookAndFeels, IdIOHandler, IdIOHandlerSocket,
  IdIOHandlerStack, frxClass, frxExportMail, DTImendes, System.ImageList,
  Vcl.ImgList, Vcl.Controls, ACBrSocket, IdBaseComponent, IdComponent,
  IdTCPConnection, IdTCPClient, IdExplicitTLSClientServerBase, dxSkinWXI;

type
  TDMBase = class(TDataModule)
    fdconBase: TFDConnection;
    fdtrnsBase: TFDTransaction;
    fdlnkBase: TFDPhysFBDriverLink;
    fdwcrsrBase: TFDGUIxWaitCursor;

    acbrvldrValidar: TACBrValidador;
    ACBrMail: TACBrMail;
    ACBrCEP: TACBrCEP;
    FTPUpdate: TIdFTP;
    IdHTTP1: TIdHTTP;
    IdSSLIOHandlerSocketOpenSSL1: TIdSSLIOHandlerSocketOpenSSL;
    conWhatsUp: TDSRestConnection;
    DTImendesApi: TDTImendes;
    dxskncntrlr1: TdxSkinController;
    dlgPntEscolher: TPrintDialog;
    cxmglstBancos24: TcxImageList;
    ilControles32: TcxImageList;
    ilControle48: TcxImageList;
    ilImagens: TcxImageList;
    ilControles: TcxImageList;
    frxMailExport: TfrxMailExport;
    ilCirculosStatus: TcxImageList;
    ilOpcoes: TcxImageList;
    ilBotoesFlat: TcxImageList;
    ilImagensGrandesPrincipal: TcxImageList;
    ilImagensPrincipal: TcxImageList;

    procedure DataModuleCreate(Sender: TObject);
    procedure fdconBaseError(ASender: TObject;
      const AInitiator: IFDStanObject; var AException: Exception);
  private
    procedure AbrirConfEstacao;
    procedure ConectarBancoDados;
  public
    caminhoINI: string;
    WhatsUpIp, WhatsUpPorta, WhatsUpPasta, WhatsUPTipo, LinkNews: string;
  end;

var
  DMBase: TDMBase;

implementation

{$R *.dfm}

uses UConfEstacao;

procedure TDMBase.DataModuleCreate(Sender: TObject);
begin
  caminhoINI := ExtractFilePath(Application.ExeName) + 'Conf.ini';

  if not FileExists(caminhoINI) then
    AbrirConfEstacao
  else
    ConectarBancoDados;
end;

procedure TDMBase.AbrirConfEstacao;
begin
  Application.CreateForm(TFrmConfEstacao, FrmConfEstacao);
  try
    if FrmConfEstacao.ShowModal <> mrOk then
      Application.Terminate
    else
      ConectarBancoDados;
  finally
    FreeAndNil(FrmConfEstacao);
  end;
end;

procedure TDMBase.ConectarBancoDados;
var
  Ini: TIniFile;
  Servidor, Banco, VendorLib, Porta: string;
begin
  if fdconBase.Connected then
    fdconBase.Connected := False;

  Ini := TIniFile.Create(caminhoINI);
  try
    Servidor  := Ini.ReadString('BASE', 'SRV', '');
    Banco     := Ini.ReadString('BASE', 'BNC', '');
    VendorLib := Ini.ReadString('BASE', 'LIB', '');
    Porta     := Ini.ReadString('BASE', 'PORTA', '');

    WhatsUpIp    := Ini.ReadString('WHATSAPP', 'IP', '');
    WhatsUpPorta := Ini.ReadString('WHATSAPP', 'PORTA', '');
    WhatsUpPasta := Ini.ReadString('WHATSAPP', 'PASTA', '');
    WhatsUPTipo  := Ini.ReadString('WHATSAPP', 'TIPO', '');
  finally
    Ini.Free;
  end;

  fdlnkBase.VendorLib := VendorLib;

  fdconBase.Params.Clear;
  fdconBase.Params.DriverID := 'FB';
  fdconBase.Params.Database := Banco;
  fdconBase.Params.UserName := 'SYSDBA';
  fdconBase.Params.Password := 'masterkey';
  fdconBase.Params.Add('Server=' + Servidor + '/' + Porta);
  fdconBase.Params.Add('CharacterSet=WIN1252');
  fdconBase.Params.Add('LockTimeout=3000'); // CONTROLE DE LOCK
  fdconBase.Params.Add('PageSize=16384');

  fdconBase.FormatOptions.OwnMapRules := True;
  fdconBase.FormatOptions.MapRules.Clear;

  with fdconBase.FormatOptions.MapRules.Add do
  begin
    SourceDataType := dtInt64;
    TargetDataType := dtInt32;
  end;

  with fdconBase.FormatOptions.MapRules.Add do
  begin
    SourceDataType := dtFmtBCD;
    TargetDataType := dtBCD;
  end;

  fdtrnsBase.Options.Isolation := xiReadCommitted;
  fdtrnsBase.Options.ReadOnly := False;
  fdtrnsBase.Options.AutoStop := False;

  fdconBase.Transaction := fdtrnsBase;

  try
    fdconBase.Connected := True;
  except
    on E: Exception do
    begin
      MessageDlg(
        'Erro ao conectar ao banco de dados.' + sLineBreak + E.Message,
        mtError, [mbOK], 0
      );
      AbrirConfEstacao;
    end;
  end;
end;

procedure TDMBase.fdconBaseError(ASender: TObject;
  const AInitiator: IFDStanObject; var AException: Exception);
begin
  // Tratamento genérico e COMPATÍVEL com qualquer FireDAC
  if AException is EFDDBEngineException then
  begin
    AException := Exception.Create(
      'O registro está sendo utilizado por outro usuário.' + sLineBreak +
      'Tente novamente em instantes.'
    );
    Exit;
  end;

  if not fdconBase.Connected then
  begin
    MessageDlg(
      'Não foi possível conectar ao banco de dados.' + sLineBreak +
      'Verifique rede, servidor, firewall ou antivírus.',
      mtError, [mbOK], 0
    );
  end;
end;

end.

