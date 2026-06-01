unit UManAbrirBackup;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, TlHelp32, Winapi.ShellAPI;

type
  TfrmManAbrirBackup = class(TForm)
    pnlMsg: TPanel;
    tmrFechar: TTimer;
    procedure FormShow(Sender: TObject);
    procedure tmrFecharTimer(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
  private
    { Private declarations }
    function ProcessExists(exeFileName: string): Boolean;
    procedure ExecFile(F: String);
  public
    { Public declarations }
    podeFechar: Boolean;
  end;

var
  frmManAbrirBackup: TfrmManAbrirBackup;

implementation

{$R *.dfm}

procedure TfrmManAbrirBackup.ExecFile(F: String);
var
r: String;
begin
  if not(ProcessExists('Backup.exe') = True) then
    ShellExecute(Handle, 'open', pchar(F), nil, nil, SW_SHOW);
  Self.Close;
end;

procedure TfrmManAbrirBackup.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  CanClose := podeFechar;
end;

procedure TfrmManAbrirBackup.FormCreate(Sender: TObject);
begin
  podeFechar := False;
end;

procedure TfrmManAbrirBackup.FormShow(Sender: TObject);
var
  vCaminhoExe: string;
begin
  podeFechar := True;
  vCaminhoExe  := ExtractFilePath(Application.ExeName) + 'Backup.exe';
  ExecFile(vCaminhoExe);
  tmrFechar.Enabled := True;
end;

function TfrmManAbrirBackup.ProcessExists(exeFileName: string): Boolean;
var
  ContinueLoop: BOOL;
  FSnapshotHandle: THandle;
  FProcessEntry32: TProcessEntry32;
begin
  FSnapshotHandle := CreateToolhelp32Snapshot(TH32CS_SNAPPROCESS, 0);
  FProcessEntry32.dwSize := SizeOf(FProcessEntry32);
  ContinueLoop := Process32First(FSnapshotHandle, FProcessEntry32);
  Result := False;
  while Integer(ContinueLoop) <> 0 do
  begin
    if ((UpperCase(ExtractFileName(FProcessEntry32.szExeFile)) =
      UpperCase(ExeFileName)) or (UpperCase(FProcessEntry32.szExeFile) =
      UpperCase(ExeFileName)))
    then
    begin
      Result := True;
    end;
    ContinueLoop := Process32Next(FSnapshotHandle, FProcessEntry32);
  end;
  CloseHandle(FSnapshotHandle);
end;

procedure TfrmManAbrirBackup.tmrFecharTimer(Sender: TObject);
begin
  pnlMsg.Caption := 'Aguarde. Abrindo o Backup...';
  if (ProcessExists('Backup.exe') = True) then
  begin
    pnlMsg.Caption := 'Backup aberto com sucesso.';
    tmrFechar.Enabled := False;
    podeFechar := True;
    Self.Close;
  end;
end;

end.
