unit UClassAbrirBackup;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.SvcMgr, Vcl.Dialogs,
  Vcl.ExtCtrls;

  procedure AbrirBackup();

implementation

uses
  UManAbrirBackup;

procedure AbrirBackup();
begin
  Application.CreateForm(TfrmManAbrirBackup, frmManAbrirBackup);
  try
    frmManAbrirBackup.ShowModal
  finally
    FreeAndNil(frmManAbrirBackup);
  end;
end;

end.
