unit UDMBase;

interface

uses
  System.SysUtils, System.Classes,

  FireDAC.Phys,
  FireDAC.Comp.UI, FireDAC.Phys.FB, FireDAC.Comp.Client,
  IniFiles, Forms, Dialogs, ACBrValidador, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Error, FireDAC.UI.Intf,
  FireDAC.Stan.Def, FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.VCLUI.Wait,
  ACBrBase, FireDAC.Phys.IBBase, Data.DB, Vcl.ImgList, Vcl.Controls, System.UITypes,
  IdBaseComponent, IdComponent, IdTCPConnection, IdTCPClient,
  IdExplicitTLSClientServerBase, IdFTP, System.ImageList, FireDAC.Stan.Param, FireDAC.DatS,
  FireDAC.DApt, FireDAC.Phys.Intf, FireDAC.Phys.FBDef, ACBrDFe, ACBrNFe,
  cxGraphics, ACBrMail, frxClass, frxExportPDF, ACBrSocket, ACBrCEP, cxImageList,
  DTImendes, Datasnap.DSClientRest, IdHTTP, IdIOHandler, IdIOHandlerSocket,
  IdIOHandlerStack, IdSSL, IdSSLOpenSSL, frxExportMail, dxSkinsCore,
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
  dxSkinXmas2008Blue, dxCore, cxClasses, cxLookAndFeels, dxSkinsForm ;

type
  TDMBase = class(TDataModule)
    fdwcrsrBase: TFDGUIxWaitCursor;
    acbrvldrValidar: TACBrValidador;
    FTPUpdate: TIdFTP;
    ACBrMail: TACBrMail;
    ACBrCEP: TACBrCEP;
    dlgPntEscolher: TPrintDialog;
    fdlnkBase: TFDPhysFBDriverLink;
    cxmglstBancos: TcxImageList;
    cxmglstBancos24: TcxImageList;
    ilControles32: TcxImageList;
    ilControle48: TcxImageList;
    ilImagens: TcxImageList;
    ilControles: TcxImageList;
    fdtrnsBase: TFDTransaction;
    fdconBase: TFDConnection;
    DTImendesApi: TDTImendes;
    conWhatsUp: TDSRestConnection;
    frxMailExport: TfrxMailExport;
    IdSSLIOHandlerSocketOpenSSL1: TIdSSLIOHandlerSocketOpenSSL;
    IdHTTP1: TIdHTTP;
    dxskncntrlr1: TdxSkinController;
    ilCirculosStatus: TcxImageList;
    ilOpcoes: TcxImageList;
    ilBotoesFlat: TcxImageList;
    ilImagensGrandesPrincipal: TcxImageList;
    ilImagensPrincipal: TcxImageList;
    procedure DataModuleCreate(Sender: TObject);
    procedure fdconBaseError(ASender: TObject; const AInitiator: IFDStanObject;
      var AException: Exception);
  private
    { Private declarations }
    procedure ConectarBancoDados();
    procedure AbrirConfEstacao();
    function ByteArquivo(Arquivo: string): Integer;
  public
    { Public declarations }
    var
      caminhoINI: string;
      WhatsUpIp, WhatsUpPorta, WhatsUpPasta, WhatsUPTipo, LinkNews: String;
  end;

var
  DMBase: TDMBase;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UConfEstacao;

{$R *.dfm}

{ TDtmBase }

procedure TDMBase.AbrirConfEstacao;
begin
  Application.CreateForm(TFrmConfEstacao, FrmConfEstacao);
  try
    if (FrmConfEstacao.ShowModal = mrCancel) then
      Application.Terminate
    else
      ConectarBancoDados;
  finally
    FreeAndNil(FrmConfEstacao);
  end;
end;

function TDMBase.ByteArquivo(Arquivo: string): Integer;
var
  f: file of Byte;
  T: Longint;
begin
  AssignFile(f, Arquivo);
  Reset(f);
  try
    t := FileSize(f);
    Result := t;
  finally
    CloseFile(f);
  end;
end;

procedure TDMBase.ConectarBancoDados;
var
  ArquivoINI: TIniFile;
  servidor, banco, vendorLib, CharSet, vPorta: String;
begin
  with fdconBase.FormatOptions do
  begin
    OwnMapRules := True;
    DefaultParamDataType := ftVariant;

    MapRules.Clear;
    with MapRules.Add do
    begin
      SourceDataType := dtInt64;
      TargetDataType := dtInt32;
    end;

    with MapRules.Add do
    begin
      SourceDataType := dtFmtBCD;
      TargetDataType := dtBCD;
    end;

    if CharSet <> 'WIN1252' then
    with MapRules.Add do
    begin
      SourceDataType := dtWideString;
      TargetDataType := dtAnsiString;
    end;

  end;

  if (fdconBase.Connected = true) then
  begin
    MessageDlg('Conexão com o banco de dados está ativa.  Verifique!!!', mtError, [mbOK], 0);
    Application.Terminate;
  end;

  caminhoINI  := ExtractFilePath(Application.ExeName) + 'Conf.INI';
  ArquivoINI := TIniFile.Create(caminhoINI);
  try
    servidor := ArquivoINI.ReadString('BASE', 'SRV', servidor);
    banco := ArquivoINI.ReadString('BASE', 'BNC', banco);
    vendorLib := ArquivoINI.ReadString('BASE', 'LIB', vendorLib);
    vPorta := ArquivoINI.ReadString('BASE', 'PORTA', vPorta);

    WhatsUpIp    := ArquivoINI.ReadString('WHATSAPP', 'IP', '');
    WhatsUpPorta := ArquivoINI.ReadString('WHATSAPP', 'PORTA', '');
    WhatsUpPasta := ArquivoINI.ReadString('WHATSAPP', 'PASTA', '');
    WhatsUPTipo  := ArquivoINI.ReadString('WHATSAPP', 'TIPO', '');
  finally
    ArquivoINI.Free;
  end;
  fdconBase.Params.Values['Database'] := Trim(banco);//Trim(banco);
  //fdconBase.Params.Values['Server'] := Trim(servidor);
  fdconBase.Params.Values['Server'] := Trim(servidor) + '/' + Trim(vPorta);
  fdlnkBase.VendorLib := Trim(vendorLib);
  try
    fdconBase.Connected := false;
    fdconBase.Connected := true;
  except
    on E:Exception do
    begin
      raise Exception.Create('Erro ao conectar no Servidor.' + e.message);
    end;
  end;
end;

procedure TDMBase.DataModuleCreate(Sender: TObject);
begin
  try
    caminhoINI  := ExtractFilePath(Application.ExeName) + 'Conf.INI';
    if not(FileExists(caminhoINI)) then
      AbrirConfEstacao
    else
      ConectarBancoDados();
  except
    on E:Exception do
    begin
      MessageDlg('Erro ao conectar no Servidor.' + e.message, mtError, [mbOK], 0);
      AbrirConfEstacao;
    end;
  end;
end;

procedure TDMBase.fdconBaseError(ASender: TObject;
  const AInitiator: IFDStanObject; var AException: Exception);
begin
  if not(fdconBase.Connected) then
  begin
    MessageDlg('NÃO FOI POSSÍVEL ESTABELECER UMA CONEXÃO COM O BANCO DE DADOS.'
      + #13#10#13#10 + 'POR FAVOR, VERIFIQUE: ' + #13#10#13#10 +
      '     - CONEXÕES DE REDE: CABOS NÃO CONECTADOS, ROTEADORES DESLIGADOS, PLACAS DE REDE, SINAL WI-FI.'
      + #13#13#10 + '     - SERVIDOR: VERIFIQUE SE O MESMO ENCONTRA-SE CONECTADO E OPERANTE.'
      + #13#13#10 +
      '     - FIREWALL: CERTIFIQUE-SE DE QUE O FIREWALL ESTEJA CONFIGURADO CORRETAMENTE.'
      + #13#13#10 +
      '     - ANTI-VIRUS: CERTIFIQUE-SE QUE SEU ANTI-VIRUS NÃO ESTEJA BARRANDO CONEXÕES EXTERNAS.'
      + #13#13#10 +
      '     - SOFTWARES DE TERCEIROS: CERTIFIQUE-SE DE QUE NÃO HÁ NENHUM SOFTWARE DE TERCEIROS INTERFERINDO NAS CONEXÕES DE REDE.'
      + #13#10#13#10 +
      'CASO APÓS A VERIFICAÇÃO DOS REFERIDOS ITENS O PROBLEMA PERSISTA, ENTRE EM CONTATO COM O SUPORTE TÉCNICO.',
       mtError, [mbOK], 0);
  end;
end;

end.
