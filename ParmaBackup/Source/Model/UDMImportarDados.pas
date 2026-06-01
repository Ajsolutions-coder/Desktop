unit UDMImportarDados;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def, FireDAC.Stan.Pool, FireDAC.Stan.Async,
  FireDAC.Phys, FireDAC.Phys.FB, FireDAC.Phys.FBDef, FireDAC.VCLUI.Wait, FireDAC.Phys.IBBase, FireDAC.Comp.UI, FireDAC.Comp.Client, Data.DB,
  System.IniFiles, Vcl.Dialogs, Vcl.Forms;

type
  TDMImportarDados = class(TDataModule)
    fdconBaseParmasoft: TFDConnection;
    fdtrnsBaseParmasoft: TFDTransaction;
    fdwcrsrBaseParmasoft: TFDGUIxWaitCursor;
    fdInkBaseParmasoft: TFDPhysFBDriverLink;
  private
    { Private declarations }
  public
    { Public declarations }
    procedure ConectarBancoParmasoft();
    procedure DesconectarBancoParmasoft();

  end;

var
  DMImportarDados: TDMImportarDados;

implementation

uses
  UClassGlobal;

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

{ TDMImportarDados }

procedure TDMImportarDados.ConectarBancoParmasoft;
var
  ArquivoINI: TIniFile;
  servidor, banco, caminhoINI, vendorLib: String;
  vDatabase, vServer: string;
begin
  if (fdconBaseParmasoft.Connected = true) then
    Exit;

  caminhoINI  := ExtractFilePath('C:\Parmasoft\') + 'Conf.INI';
  ArquivoINI := TIniFile.Create(caminhoINI);

  try
    vendorLib := ArquivoINI.ReadString('BASE', 'LIB', vendorLib);
    vServer := ArquivoINI.ReadString('BASE', 'SRV', vServer);
    vDatabase := ArquivoINI.ReadString('BASE', 'BNC', vDatabase);
  finally
    ArquivoINI.Free;
  end;
  fdconBaseParmasoft.Params.Values['Database'] := vDatabase;
  fdconBaseParmasoft.Params.Values['Server'] := vServer;
  fdInkBaseParmasoft.VendorLib := Trim(vendorLib);
  try
    fdconBaseParmasoft.Connected := false;
    fdconBaseParmasoft.Connected := true;
  except
    on E:Exception do
    begin
      raise Exception.Create('Erro ao conectar no Servidor.' + e.message);
    end;
  end;
end;

procedure TDMImportarDados.DesconectarBancoParmasoft;
begin
  try
    fdconBaseParmasoft.Connected := false;
  except
    on E:Exception do
    begin
      raise Exception.Create('Erro ao desconectar no Servidor.' + e.message);
    end;
  end;
end;

end.
