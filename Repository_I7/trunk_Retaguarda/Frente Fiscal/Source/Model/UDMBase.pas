unit UDMBase;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.VCLUI.Wait,
  FireDAC.Comp.UI, FireDAC.Phys.IBBase, FireDAC.Phys.FB, FireDAC.Comp.Client,
  Data.DB, IniFiles, Forms, Dialogs, FireDAC.Phys.IB, ACBrBase, ACBrValidador,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  cxClasses, cxLookAndFeels, dxSkinsForm, Vcl.ImgList, Vcl.Controls,
  IdBaseComponent, IdComponent, IdTCPConnection, IdTCPClient,
  IdExplicitTLSClientServerBase, IdFTP, FireDAC.Phys.FBDef, System.ImageList;

type
  TDMBase = class(TDataModule)
    fdconBase: TFDConnection;
    fdtrnsBase: TFDTransaction;
    fdwcrsrBase: TFDGUIxWaitCursor;
    fdlnkBase: TFDPhysFBDriverLink;
    acbrvldrValidar: TACBrValidador;
    fdconBaseLocal: TFDConnection;
    fdtrnsBaseLocal: TFDTransaction;
    fdlnkBaseLocal: TFDPhysFBDriverLink;
    FTPUpdate: TIdFTP;
    ilCirculosStatus: TImageList;
    FDConnection1: TFDConnection;
    procedure DataModuleCreate(Sender: TObject);
    procedure fdconBaseError(ASender: TObject; const AInitiator: IFDStanObject;
      var AException: Exception);
  private
    { Private declarations }
    procedure ConectarBancoDados();
  public
    { Public declarations }
  end;

var
  DMBase: TDMBase;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

{ TDtmBase }

procedure TDMBase.ConectarBancoDados;
var
  ArquivoINI: TIniFile;
  servidor, banco, banco_local, local, cupom, caminhoINI, vendorLib: String;
begin
  if (fdconBase.Connected = true) then
  begin
	  MessageDlg('Conexão com o banco de dados está ativa.  Verifique!!!', mtError, [mbOK], 0);
	  Application.Terminate;
  end;
  caminhoINI  := ExtractFilePath(Application.ExeName) + 'PDV.INI';
  if not(FileExists(caminhoINI)) then
  begin
    ArquivoINI := TIniFile.Create(caminhoINI);
    try
      ArquivoINI.WriteString('BASE', 'SRV', 'localhost');
      ArquivoINI.WriteString('BASE', 'BNC', ExtractFilePath(Application.ExeName) + 'DADOS\DADOS.FDB');
      ArquivoINI.WriteString('BASE', 'BNC_LOCAL', ExtractFilePath(Application.ExeName) + 'DADOS\DADOS.FDB');
      ArquivoINI.WriteString('BASE', 'LOCAL', 'N');
//      ArquivoINI.WriteString('BASE', 'CUPOM', '0');
      ArquivoINI.WriteString('BASE', 'LIB', ExtractFilePath(Application.ExeName) + 'DADOS\fbclient.dll');
      ArquivoINI.WriteString('BASE', 'IMG', ExtractFilePath(Application.ExeName));
      ArquivoINI.WriteString('BASE', 'SOUND', ExtractFilePath(Application.ExeName));
      ArquivoINI.WriteString('BASE', 'CAMINHO_BACKUP', ExtractFilePath(Application.ExeName));
    finally
      ArquivoINI.Free;
    end;
  end;
  ArquivoINI := TIniFile.Create(caminhoINI);
  try
    servidor    := ArquivoINI.ReadString('BASE', 'SRV', servidor);
    banco       := ArquivoINI.ReadString('BASE', 'BNC', banco);
    banco_local := ArquivoINI.ReadString('BASE', 'BNC_LOCAL', banco_local);
    local       := ArquivoINI.ReadString('BASE', 'LOCAL', local);
//    cupom       := ArquivoINI.ReadString('BASE', 'CUPOM', cupom);
    vendorLib   := ArquivoINI.ReadString('BASE', 'LIB', vendorLib);
  finally
    ArquivoINI.Free;
  end;
  fdconBase.Params.Values['Database'] := Trim(banco);
  fdconBase.Params.Values['Server'] := Trim(servidor);
  fdlnkBase.VendorLib := Trim(vendorLib);

//  fdconBaseLocal.Params.Values['Database'] := Trim(banco_local);
//  fdconBaseLocal.Params.Values['Server'] := '127.0.0.1';
//  fdlnkBaseLocal.VendorLib := Trim(vendorLib);

//  try
//    if (local = 'S') then
//    begin
//      fdconBase.Params.Values['Database'] := Trim(banco_local);
//      fdconBase.Params.Values['Server'] := '127.0.0.1';
//      fdconBase.Connected := false;
//      fdconBase.Connected := true;
//    end
//    else
//    begin
//      fdconBase.Connected := false;
//      fdconBase.Connected := true;
//    end;
//  except
//    on E:Exception do
//    begin
//   	  MessageDlg(pchar('Erro ao conectar no Servidor.' + e.message), mtError, [mbOK], 0);
//    end;
//  end;
end;

procedure TDMBase.DataModuleCreate(Sender: TObject);
begin
  ConectarBancoDados();
end;

procedure TDMBase.fdconBaseError(ASender: TObject; const AInitiator: IFDStanObject; var AException: Exception);
var
  ArquivoINI: TIniFile;
begin
//  if not (fdconBase.Connected) then
//  begin
//    if MessageDlg('NÃO FOI POSSÍVEL ESTABELECER UMA CONEXÃO COM O BANCO DE DADOS. ' + #13 + ' DESEJA TRABALHAR EM MODO LOCAL?',  mtError, [mbYes, mbNo], 0) = mrYes then
//    begin
//      ArquivoINI := TIniFile.Create(ExtractFilePath(Application.ExeName) + 'PDV.INI');
//      //ArquivoINI.WriteString('BASE', 'LOCAL', 'S');
//      MessageDlg('BASE LOCAL CONECTADA COM SUCESSO!' + #13 + 'SERÁ NECESSÁRIO ABRIR NOVAMENTE O SISTEMA!',  mtInformation, [mbOK], 0);
//      Application.Terminate;
//    end
//    else
//    begin
//      MessageDlg('O SISTEMA SERÁ FINALIZADO!',  mtInformation, [mbOK], 0);
//      Application.Terminate;
//    end;
//  end;
end;

end.
