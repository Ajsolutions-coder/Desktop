unit UParmaService;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.SvcMgr, Vcl.Dialogs,
  Vcl.ExtCtrls;

type
  TDMParmaService = class(TService)
    tmrLigaDesliga: TTimer;
    procedure ServiceStart(Sender: TService; var Started: Boolean);
    procedure tmrLigaDesligaTimer(Sender: TObject);
    procedure ServiceShutdown(Sender: TService);
    procedure ServicePause(Sender: TService; var Paused: Boolean);
  private
    { Private declarations }
  public
    function GetServiceController: TServiceController; override;
    { Public declarations }
  end;

var
  DMParmaService: TDMParmaService;

implementation

uses
  UClassAbrirBackup;


{$R *.dfm}

procedure ServiceController(CtrlCode: DWord); stdcall;
begin
  DMParmaService.Controller(CtrlCode);
end;

function TDMParmaService.GetServiceController: TServiceController;
begin
  Result := ServiceController;
end;

procedure TDMParmaService.ServicePause(Sender: TService; var Paused: Boolean);
begin
  tmrLigaDesliga.Enabled := False;
  PostMessage(FindWindow(nil, 'Backup.exe'), WM_QUIT,0,0);
end;

procedure TDMParmaService.ServiceShutdown(Sender: TService);
begin
  tmrLigaDesliga.Enabled := False;
  PostMessage(FindWindow(nil, 'Backup.exe'), WM_QUIT,0,0);
end;

procedure TDMParmaService.ServiceStart(Sender: TService; var Started: Boolean);
begin
  tmrLigaDesliga.Enabled := True;
end;

procedure TDMParmaService.tmrLigaDesligaTimer(Sender: TObject);
begin
  try
    if (tmrLigaDesliga.Enabled = True) then
    begin
      tmrLigaDesliga.Enabled := False;
      UClassAbrirBackup.AbrirBackup;
    end;
  except
    //
  end;
end;

end.
