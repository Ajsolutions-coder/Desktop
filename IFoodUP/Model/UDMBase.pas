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
  IPPeerClient, Datasnap.DSClientRest, cxImageList;

type
  TDMBase = class(TDataModule)
    fdwcrsrBase: TFDGUIxWaitCursor;
    fdlnkBase: TFDPhysFBDriverLink;
    acbrvldrValidar: TACBrValidador;
    ilOpcoes: TcxImageList;
    ilCirculosStatus: TcxImageList;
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
    procedure fdconBaseError(ASender, AInitiator: TObject;
      var AException: Exception);
  private
    { Private declarations }
    procedure ConectarBancoDados();
    procedure TraduzirDexExpress();
    procedure AbrirConfEstacao();
  public
    { Public declarations }
    procedure AtualizarInformacoes();
    var
      TipoEstacao, CaminhoImagem, Icone, TituloAplicacao, TipoMenu, LoginTouch, UpBina, WhatsUp: String;
      vLog, vErro: TStringList;
  end;

var
  DMBase: TDMBase;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UClassGlobal, FrmPrincipalDS, uBotDAO;

{$R *.dfm}

{ TDtmBase }

procedure TDMBase.AbrirConfEstacao;
begin

end;

procedure TDMBase.AtualizarInformacoes;
var
  ArquivoINI: TIniFile;
  servidor, banco, caminhoINI, vendorLib: String;
begin
  caminhoINI  := ExtractFilePath(Application.ExeName) + 'Conf.INI';
  ArquivoINI := TIniFile.Create(caminhoINI);
  try
    CaminhoImagem := ArquivoINI.ReadString('BASE', 'IMAGEM', CaminhoImagem);
    Icone := ArquivoINI.ReadString('BASE', 'ICONE', Icone);
    TituloAplicacao := ArquivoINI.ReadString('BASE', 'TITULO', TituloAplicacao);
    TipoMenu := ArquivoINI.ReadString('BASE', 'MENU', TipoMenu);
    LoginTouch := ArquivoINI.ReadString('BASE', 'LOGIN_TOUCH', 'N');
    UpBina := ArquivoINI.ReadString('BASE', 'UPBINA', 'N');
    WhatsUp := ArquivoINI.ReadString('BASE', 'WHATSUP', 'N');
  finally
    ArquivoINI.Free;
  end;
end;

procedure TDMBase.ConectarBancoDados;
var
  ArquivoINI: TIniFile;
  servidor, banco, caminhoINI, vendorLib: String;
begin
  with BotDAO.CN.FormatOptions
  do begin
    OwnMapRules := True;
    DefaultParamDataType := ftVariant;

    MapRules.Clear;
//    with MapRules.Add do
//    begin
//      PrecMax        := 4;
//      PrecMin        := 0;
//      ScaleMax       := 0;
//      ScaleMin       := 0;
//      SourceDataType := dtFmtBCD;
//      TargetDataType := dtInt16;
//    end;
//
//    with MapRules.Add do
//    begin
//      PrecMax        := 10;
//      PrecMin        := 5;
//      ScaleMax       := 0;
//      ScaleMin       := 0;
//      SourceDataType := dtFmtBCD;
//      TargetDataType := dtInt32;
//    end;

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

  end;

  if (BotDAO.CN.Connected = true) then
  begin
    MessageDlg('Conexão com o banco de dados está ativa.  Verifique!!!', mtError, [mbOK], 0);
    Application.Terminate;
    Exit;
  end;


end;

procedure TDMBase.fdconBaseError(ASender, AInitiator: TObject;
  var AException: Exception);
begin
  if not(BotDAO.CN.Connected) then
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
      Application.Terminate;
  end;
end;

procedure TDMBase.TraduzirDexExpress;
begin
  //  Arquivo de tradução
  if FileExists(ExtractFilePath(Application.ExeName)+'\UpBr.ini') then // VERIFICA SE EXISTE O ARQUIVO DENTRO DA PASTA
  begin
    cxLocalizer.LoadFromFile(ExtractFilePath(Application.ExeName)+'\UpBr.ini');
    cxLocalizer.LanguageIndex := 1; // MUDA DE LINGUAGEM
    cxLocalizer.Active := TRUE;     // ATIVA O COMPONENTE
  end
  else
     cxLocalizer.Active := False;
end;

end.
