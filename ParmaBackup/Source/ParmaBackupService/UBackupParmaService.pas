unit UBackupParmaService;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.SvcMgr, Vcl.Dialogs, Vcl.ExtCtrls;

type
  TDMParmaBackupService = class(TService)
    tmrLigaDesliga: TTimer;
    procedure ServiceStop(Sender: TService; var Stopped: Boolean);
    procedure ServiceExecute(Sender: TService);
    procedure tmrLigaDesligaTimer(Sender: TObject);
    procedure ServiceAfterInstall(Sender: TService);
    procedure ServiceBeforeInstall(Sender: TService);
  private
    { Private declarations }
  public
    function GetServiceController: TServiceController; override;
    { Public declarations }
  end;

var
  DMParmaBackupService: TDMParmaBackupService;

implementation

uses
  UClassAbrirBackup;

{$R *.dfm}

procedure ServiceController(CtrlCode: DWord); stdcall;
begin
  DMParmaBackupService.Controller(CtrlCode);
end;

function TDMParmaBackupService.GetServiceController: TServiceController;
begin
  Result := ServiceController;
end;

procedure TDMParmaBackupService.ServiceAfterInstall(Sender: TService);
begin
  tmrLigaDesliga.Enabled := True;
end;

procedure TDMParmaBackupService.ServiceBeforeInstall(Sender: TService);
begin
  tmrLigaDesliga.Enabled := false;
end;

procedure TDMParmaBackupService.ServiceExecute(Sender: TService);
begin
  tmrLigaDesliga.Enabled := True;
end;

procedure TDMParmaBackupService.ServiceStop(Sender: TService; var Stopped: Boolean);
begin
  tmrLigaDesliga.Enabled := False;
end;

procedure TDMParmaBackupService.tmrLigaDesligaTimer(Sender: TObject);
begin
  if (tmrLigaDesliga.Enabled = True) then
  begin
    tmrLigaDesliga.Enabled := False;
    UClassAbrirBackup.AbrirBackup;
  end;
end;

end.
