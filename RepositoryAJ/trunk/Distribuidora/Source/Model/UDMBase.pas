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
  IdTCPConnection, IdTCPClient, IdExplicitTLSClientServerBase, dxSkinWXI,
  FireDAC.Stan.Param, FireDAC.DatS, FireDAC.DApt.Intf, FireDAC.DApt,
  FireDAC.Comp.DataSet, cxLocalization;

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
    DTImendesApi: TDTImendes;
    fdqryUSU_CONF: TFDQuery;
    fdqryUSU_CONFUSU_ID: TIntegerField;
    fdqryUSU_CONFUSU_NOME: TStringField;
    fdqryUSU_CONFUSU_LOGIN: TStringField;
    fdqryUSU_CONFUSU_SENHA: TStringField;
    fdqryUSU_CONFUSU_PERFIL: TIntegerField;
    fdqryUSU_CONFUSU_PRIVILEGIO_ADMINISTRADOR: TStringField;
    fdqryUSU_CONFUSU_VER_CUSTO: TStringField;
    fdqryUSU_CONFUSU_FINALIZAR_ORCAMENTO: TStringField;
    fdqryUSU_CONFUSU_DEMO: TStringField;
    fdqryUSU_CONFUSU_FILTRAR_FINANCEIRO: TStringField;
    fdqryUSU_CONFUSU_FILTRAR_ORCAMENTO: TStringField;
    fdqryUSU_CONFUSU_PROD_ACABADO: TStringField;
    fdqryUSU_CONFUSU_MAT_PRIMA: TStringField;
    fdqryUSU_CONFUSU_EMBALAGEM: TStringField;
    fdqryUSU_CONFUSU_USO_CONSUMO: TStringField;
    fdqryUSU_CONFUSU_BALANCA: TStringField;
    fdqryUSU_CONFUSU_SERVICO: TStringField;
    fdqryUSU_CONFUSU_PEDIDO_QUANTIDADE: TStringField;
    fdqryUSU_CONFUSU_PEDIDO_VALOR_UNITARIO: TStringField;
    fdqryUSU_CONFUSU_PEDIDO_COMISSAO: TStringField;
    fdqryUSU_CONFUSU_PEDIDO_FORMA_PGTO: TStringField;
    fdqryUSU_CONFUSU_CLIENTE_F6: TStringField;
    fdqryUSU_CONFUSU_CLIENTE_STATUS: TStringField;
    fdqryUSU_CONFUSU_SIMULAR_TABLET: TStringField;
    fdqryUSU_CONFUSU_VENDEDOR: TIntegerField;
    fdqryUSU_CONFUSU_VER_CUSTO_PRE_VENDA: TStringField;
    fdqryUSU_CONFUSU_PEDIDO_ALTERAR_VEND: TStringField;
    fdqryUSU_CONFUSU_SETOR_MOV: TIntegerField;
    fdqryUSU_CONFUSU_PRE_VENDA_F6: TStringField;
    fdqryUSU_CONFUSU_PRE_VENDA_CAN_ITEM: TStringField;
    fdqryUSU_CONFUSU_PRE_VENDA_SEL_VARIAS: TStringField;
    fdqryUSU_CONFUSU_STATUS: TStringField;
    fdqryUSU_CONFUSU_IMPRESSORA: TIntegerField;
    fdqryUSU_CONFUSU_EMAIL_HOST: TStringField;
    fdqryUSU_CONFUSU_EMAIL_PORTA: TStringField;
    fdqryUSU_CONFUSU_EMAIL_LOGIN: TStringField;
    fdqryUSU_CONFUSU_EMAIL_NOME: TStringField;
    fdqryUSU_CONFUSU_EMAIL_SENHA: TStringField;
    fdqryUSU_CONFUSU_EMAIL_ASSUNTO: TStringField;
    fdqryUSU_CONFUSU_EMAIL_SSL: TStringField;
    fdqryUSU_CONFUSU_EMAIL_TSL: TStringField;
    fdqryUSU_CONFUSU_EMAIL_CONFIRMA: TStringField;
    fdqryUSU_CONFUSU_EMAIL_THREAD: TStringField;
    fdqryUSU_CONFUSU_EMAIL_REPLAY: TStringField;
    fdqryUSU_CONFUSU_EMAIL_REPLAY_NOME: TStringField;
    fdqryUSU_CONFUSU_SKIN: TStringField;
    fdqryUSU_CONFUSU_STYLE: TIntegerField;
    fdqryUSU_CONFUSU_APENAS_RIBBON: TStringField;
    fdqryUSU_CONFUSU_DESABILITAR_AERO: TStringField;
    fdqryUSU_CONFUSU_MENU: TBlobField;
    fdqryUSU_CONFUSU_DASHBOARD: TStringField;
    dxskncntrlr1: TdxSkinController;
    cxLocalizer: TcxLocalizer;

    procedure DataModuleCreate(Sender: TObject);
    procedure fdconBaseError(ASender: TObject;
      const AInitiator: IFDStanObject; var AException: Exception);
  private
    procedure AbrirConfEstacao;
    procedure ConectarBancoDados;
    procedure TraduzirDexExpress();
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
  dxskncntrlr1.NativeStyle := True;

  TraduzirDexExpress;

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

procedure TDMBase.TraduzirDexExpress;
begin
  //  Arquivo de tradução
  if FileExists(ExtractFilePath(Application.ExeName)+'\AJBr.ini') then // VERIFICA SE EXISTE O ARQUIVO DENTRO DA PASTA
  begin
    cxLocalizer.LoadFromFile(ExtractFilePath(Application.ExeName) + '\AJBr.ini');
    cxLocalizer.LanguageIndex := 1; // MUDA DE LINGUAGEM
    cxLocalizer.Active := TRUE;     // ATIVA O COMPONENTE
  end
  else
     cxLocalizer.Active := False;
end;

end.

