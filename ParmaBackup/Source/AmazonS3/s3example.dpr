program s3example;

uses
  Forms,
  ufrmMain in 'ufrmMain.pas' {frmMain},
  uS3Storage in 'uS3Storage.pas',
  us3thread in 'us3thread.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TfrmMain, frmMain);
  Application.Run;
end.

