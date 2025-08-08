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
  System.ImageList,
  cxGraphics, FireDAC.Phys.Intf, FireDAC.Phys.FBDef,
  FireDAC.Comp.ScriptCommands, FireDAC.Stan.Util, FireDAC.Comp.Script,
  cxClasses, cxLocalization, frxClass, frxExportMail, ACBrMail, dxSkinsCore,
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
  dxSkinXmas2008Blue, cxLookAndFeels, dxSkinsForm, FireDAC.Stan.Param,
  FireDAC.DatS, FireDAC.DApt.Intf, FireDAC.DApt, FireDAC.Comp.DataSet,
  IPPeerClient, Datasnap.DSClientRest, cxImageList, IdIOHandler,
  IdIOHandlerSocket, IdIOHandlerStack, IdSSL, IdSSLOpenSSL, IdBaseComponent,
  IdComponent, IdTCPConnection, IdTCPClient, IdHTTP, FireDAC.Moni.Base,
  FireDAC.Moni.FlatFile, FireDAC.Stan.StorageBin, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxCore, cxStyles, MidasLib, Vcl.ExtCtrls;

type
  TDMBase = class(TDataModule)
    fdconBase: TFDConnection;
    fdtrnsBase: TFDTransaction;
    fdwcrsrBase: TFDGUIxWaitCursor;
    fdlnkBase: TFDPhysFBDriverLink;
    acbrvldrValidar: TACBrValidador;
    ilOpcoes: TcxImageList;
    cxLocalizer: TcxLocalizer;
    frxMailExport: TfrxMailExport;
    ACBrMail: TACBrMail;
    dxskncntrlr1: TdxSkinController;
    fdqryUSU_CONF: TFDQuery;
    fdqryUSU_CONFUSU_ID: TIntegerField;
    fdqryUSU_CONFUSU_NOME: TStringField;
    fdqryUSU_CONFUSU_LOGIN: TStringField;
    fdqryUSU_CONFUSU_SENHA: TStringField;
    fdqryUSU_CONFUSU_PERFIL: TIntegerField;
    fdqryUSU_CONFUSU_ADMINISTRADOR: TStringField;
    fdqryUSU_CONFUSU_PDV_SALVAR_VENDA: TStringField;
    fdqryUSU_CONFUSU_PDV_FINALIZAR_VENDA: TStringField;
    fdqryUSU_CONFUSU_JUNTAR_PEDIDOS: TStringField;
    fdqryUSU_CONFUSU_TIPO_DESC_MAX: TStringField;
    fdqryUSU_CONFUSU_DESC_MAX: TBCDField;
    fdqryUSU_CONFUSU_VENDEDOR: TIntegerField;
    fdqryUSU_CONFUSU_SKIN: TStringField;
    fdqryUSU_CONFUSU_STYLE: TIntegerField;
    fdqryUSU_CONFUSU_APENAS_RIBBON: TStringField;
    fdqryUSU_CONFUSU_DESABILITAR_AERO: TStringField;
    fdqryUSU_CONFUSU_MENU: TBlobField;
    conWhatsUp: TDSRestConnection;
    ilControles: TcxImageList;
    ilControles32: TcxImageList;
    ilCirculosStatus: TcxImageList;
    fdmtbDADOS: TFDMemTable;
    fdmtbDADOSID: TIntegerField;
    fdmtbDADOSNOME: TStringField;
    fdmtbDADOSCONF: TStringField;
    fdmtbDADOSPRINCIPAL: TStringField;
    FDManager1: TFDManager;
    fdqryLISTA_EMPRESA: TFDQuery;
    fdqryLISTA_EMPRESAEMP_STATUS: TStringField;
    fdqryLISTA_EMPRESAEMP_ID: TIntegerField;
    fdqryLISTA_EMPRESAEMP_FANTASIA: TStringField;
    fdqryLISTA_EMPRESAEMP_RAZAO_SOCIAL: TStringField;
    fdqryLISTA_EMPRESAEMP_CNPJ: TStringField;
    fdqryLISTA_EMPRESAEMP_INSC_MUNICIPAL: TStringField;
    fdqryLISTA_EMPRESAEMP_IE: TStringField;
    fdqryLISTA_EMPRESAEMP_ENDERECO: TStringField;
    fdqryLISTA_EMPRESAEMP_COMPLEMENTO: TStringField;
    fdqryLISTA_EMPRESAEMP_NUMERO: TStringField;
    fdqryLISTA_EMPRESAEMP_BAIRRO: TStringField;
    fdqryLISTA_EMPRESAEMP_CIDADE: TIntegerField;
    fdqryLISTA_EMPRESAEMP_CEP: TStringField;
    fdqryLISTA_EMPRESAEMP_TELEFONE: TStringField;
    fdqryLISTA_EMPRESAEMP_FAX: TStringField;
    fdqryLISTA_EMPRESAEMP_CELULAR: TStringField;
    fdqryLISTA_EMPRESAEMP_EMAIL: TStringField;
    fdqryLISTA_EMPRESAEMP_CONTATO: TStringField;
    fdqryLISTA_EMPRESAEMP_DT_INSTITUICAO: TDateField;
    fdqryLISTA_EMPRESAEMP_OBSERVACAO: TStringField;
    fdqryLISTA_EMPRESACID_NOME: TStringField;
    fdqryLISTA_EMPRESAEST_SIGLA: TStringField;
    fdqryLISTA_EMPRESAEMP_LOGO: TBlobField;
    dsLISTA_EMPRESA: TDataSource;
    IdHTTP1: TIdHTTP;
    IdSSLIOHandlerSocketOpenSSL1: TIdSSLIOHandlerSocketOpenSSL;
    fdqryUSU_CONFUSU_IDIOMA: TIntegerField;
    cxstylrpstryGrids: TcxStyleRepository;
    cxstylCor1: TcxStyle;
    cxstylCor2: TcxStyle;
    cxstylCor3: TcxStyle;
    cxstylSel: TcxStyle;
    cxstylInativo: TcxStyle;
    cxmglstBancos: TcxImageList;
    cxmglstBancos24: TcxImageList;
    ilControle48: TcxImageList;
    procedure DataModuleCreate(Sender: TObject);
    procedure fdconBaseError(ASender, AInitiator: TObject;
      var AException: Exception);
  private
    { Private declarations }
    procedure ConectarBancoDados();
    procedure TraduzirDexExpress();
    procedure AbrirConfEstacao();
    procedure LogEnvio(pMensagem: String);
  public
    { Public declarations }
    procedure AtualizarInformacoes();
    procedure CarregarIcone();
    procedure IniciarPDVOFF();


    var
      TipoEstacao, CaminhoImagem, Icone, TituloAplicacao, TipoMenu, LoginTouch, UpBina, WhatsUp, Log, versao, OcultarUpBases: String;
      caminhoINI, FundoGradiente: String;
      EmpresaID: Integer;
      vLog, vErro: TStringList;
  end;

var
  DMBase: TDMBase;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UConfEstacao, UClassGlobal, UFrmSplashAbertura;

{$R *.dfm}

{ TDtmBase }

procedure TDMBase.AbrirConfEstacao;
begin
  if (FrmSplashAbertura.Active) then
    FrmSplashAbertura.Close;
  Application.CreateForm(TFrmConfEstacao, FrmConfEstacao);
  try
    if (FrmConfEstacao.ShowModal = mrCancel) then
    begin
      Application.Terminate;
      KillTask(Application.ExeName);
    end
    else
      ConectarBancoDados;
  finally
    FreeAndNil(FrmConfEstacao);
  end;
end;

procedure TDMBase.AtualizarInformacoes;
var
  ArquivoINI: TIniFile;
  servidor, banco, vendorLib, Usuario, Senha: String;
begin
  ArquivoINI := TIniFile.Create(caminhoINI);
  try
    servidor := ArquivoINI.ReadString('BASE', 'SRV', servidor);
    banco := ArquivoINI.ReadString('BASE', 'BNC', banco);
    vendorLib := ArquivoINI.ReadString('BASE', 'LIB', vendorLib);
    Usuario := ArquivoINI.ReadString('BASE', 'USUARIO_BD', 'SYSDBA');
    Senha := ArquivoINI.ReadString('BASE', 'SENHA_BD', 'masterkey');
    TipoEstacao := ArquivoINI.ReadString('BASE', 'TIPO_ESTACAO', TipoEstacao);
    CaminhoImagem := ArquivoINI.ReadString('BASE', 'IMAGEM', CaminhoImagem);
    Icone := ArquivoINI.ReadString('BASE', 'ICONE', Icone);
    TituloAplicacao := ArquivoINI.ReadString('BASE', 'TITULO', TituloAplicacao);
    TipoMenu := ArquivoINI.ReadString('BASE', 'MENU', TipoMenu);
    LoginTouch := ArquivoINI.ReadString('BASE', 'LOGIN_TOUCH', 'N');
    UpBina := ArquivoINI.ReadString('BASE', 'UPBINA', 'N');
    WhatsUp := ArquivoINI.ReadString('BASE', 'WHATSUP', 'N');
    EmpresaID := ArquivoINI.ReadInteger('BASE', 'EMP_PADRAO', 0);


    if (Trim(CaminhoImagem) = EmptyStr) or not(FileExists(CaminhoImagem)) then
    begin
      if FileExists(ExtractFilePath(Application.exename) + 'logo.png') then
      begin
        CaminhoImagem := ExtractFilePath(Application.exename) + 'logo.png';
      end
      else
        CaminhoImagem := '';
    end;


    versao := TGlobal.GetInstance.VersaoExe;
  finally
    ArquivoINI.Free;
  end;
end;

procedure TDMBase.CarregarIcone;
begin
  try
    if (FileExists(DMBase.Icone) and (ExtractFileExt(DMBase.Icone) = '.ico')) then
      Application.Icon.LoadFromFile(DMBase.Icone)
    else
    if FileExists(ExtractFilePath(Application.exename) + 'icone.ico') then
        Application.Icon.LoadFromFile(ExtractFilePath(Application.exename) + 'icone.ico')
    else
      DmBase.ilControles.GetIcon(36, Application.Icon);
  except
    Application.Icon := nil;
  end;
end;

procedure TDMBase.ConectarBancoDados;
var
  ArquivoINI: TIniFile;
  servidor, banco, vendorLib, Usuario, Senha, CharSet: String;
begin
  ArquivoINI := TIniFile.Create(caminhoINI);
  CharSet := ArquivoINI.ReadString('BASE', 'CHARSET', Charset);
    if Charset = '' then
    CharSet:= 'WIN1252';

  with fdconBase.FormatOptions
  do begin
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
    KillTask(Application.ExeName);
    Exit;
  end;


  try
    servidor := ArquivoINI.ReadString('BASE', 'SRV', servidor);
    banco := ArquivoINI.ReadString('BASE', 'BNC', banco);
    vendorLib := ArquivoINI.ReadString('BASE', 'LIB', vendorLib);

    Usuario := ArquivoINI.ReadString('BASE', 'USUARIO_BD', 'SYSDBA');
    Senha := ArquivoINI.ReadString('BASE', 'SENHA_BD', 'masterkey');
    TipoEstacao := ArquivoINI.ReadString('BASE', 'TIPO_ESTACAO', TipoEstacao);
    CaminhoImagem := ArquivoINI.ReadString('BASE', 'IMAGEM', CaminhoImagem);
    Icone := ArquivoINI.ReadString('BASE', 'ICONE', Icone);
    TituloAplicacao := ArquivoINI.ReadString('BASE', 'TITULO', TituloAplicacao);
    TipoMenu := ArquivoINI.ReadString('BASE', 'MENU', TipoMenu);
    LoginTouch := ArquivoINI.ReadString('BASE', 'LOGIN_TOUCH', 'N');
    UpBina := ArquivoINI.ReadString('BASE', 'UPBINA', 'N');
    WhatsUp := ArquivoINI.ReadString('BASE', 'WHATSUP', 'N');
    Log := ArquivoINI.ReadString('BASE', 'LOG', 'N');
    EmpresaID := ArquivoINI.ReadInteger('BASE', 'EMP_PADRAO', 0);
    FundoGradiente := ArquivoINI.ReadString('BASE', 'FUNDO', '');
    versao := TGlobal.GetInstance.VersaoExe;

    OcultarUpBases := ArquivoINI.ReadString('BASE', 'OCULTARUPBASES', 'N');

    if (Trim(CaminhoImagem) = EmptyStr) or not(FileExists(CaminhoImagem)) then
    begin
      if FileExists(ExtractFilePath(Application.exename) + 'logo.png') then
      begin
        CaminhoImagem := ExtractFilePath(Application.exename) + 'logo.png';
      end
      else
        CaminhoImagem := '';
    end;


  finally
    ArquivoINI.Free;
  end;
  fdconBase.Params.Values['Database'] := Trim(banco);
  fdconBase.Params.Values['UserName'] := iif(Trim(Usuario) <> EmptyStr, Trim(Usuario), 'SYSDBA');
  fdconBase.Params.Values['Password'] := iif(Trim(senha) <> EmptyStr, Trim(senha), 'masterkey');
  fdconBase.Params.Values['CharacterSet'] :=  CharSet;
  if (UpperCase(Trim(servidor)) = 'LOCAL') then
  begin
    fdconBase.Params.Values['Protocol'] := 'Local';
    fdconBase.Params.Values['Server'] := '';
    fdconBase.Params.Values['Port'] := '';
  end
  else
  if (Copy(UpperCase(Trim(servidor)), 1, 6) = 'LOCAL/') then
  begin
    fdconBase.Params.Values['Protocol'] := 'Local';
    fdconBase.Params.Values['Server'] := '';
    fdconBase.Params.Values['Port'] := Copy(UpperCase(Trim(servidor)), Pos('/', Trim(servidor)) + 1, Length(Trim(servidor)));
  end
  else
  begin
    fdconBase.Params.Values['Protocol'] := 'TCPIP';
    fdconBase.Params.Values['Server'] := Trim(servidor);
    fdconBase.Params.Values['Port'] := '';
  end;

  fdlnkBase.VendorLib := Trim(vendorLib);

  fdconBase.ResourceOptions.AssignedValues := [rvAutoReconnect];
  fdconBase.ResourceOptions.AutoReconnect := True;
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
var
  ArquivoINIBases: String;
  NomeExe, Caminho, ArquivoIni: string;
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
    if not(FileExists(caminhoINI)) then
      AbrirConfEstacao
    else
      ConectarBancoDados();
    TraduzirDexExpress;
  except
    on E:Exception do
    begin
      MessageDlg('Erro ao conectar no Servidor. ' + sLineBreak + e.message, mtError, [mbOK], 0);
      Application.Terminate;
      KillTask(Application.ExeName);
    end;
  end;
end;

procedure TDMBase.fdconBaseError(ASender, AInitiator: TObject;
  var AException: Exception);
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
//      Application.Terminate;
//      KillTask(Application.ExeName);
  end;
end;

procedure TDMBase.IniciarPDVOFF;
begin

end;

procedure TDMBase.LogEnvio(pMensagem: String);
var
  log: TextFile;
  vCaminho: String;
begin
  vCaminho := ExtractFilePath(Application.ExeName) + 'log.log';
  try
    if FileExists(vCaminho) then
      AssignFile(log, vCaminho)
    else
      Rewrite(log,vCaminho);

    Append(log);
    WriteLn(log, pMensagem);
  finally
    CloseFile(log);
  end;
end;


procedure TDMBase.TraduzirDexExpress;
begin
  //  Arquivo de tradução
  if FileExists(ExtractFilePath(Application.ExeName)+'\UpBr.ini') then // VERIFICA SE EXISTE O ARQUIVO DENTRO DA PASTA
  begin
    cxLocalizer.LoadFromFile(ExtractFilePath(Application.ExeName) + '\UpBr.ini');
    cxLocalizer.LanguageIndex := 1; // MUDA DE LINGUAGEM
    cxLocalizer.Active := TRUE;     // ATIVA O COMPONENTE
  end
  else
     cxLocalizer.Active := False;
end;

end.
