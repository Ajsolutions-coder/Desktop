program Backup;

uses
  Vcl.Forms,
  Winapi.Windows,
  UPrincipal in 'View\UPrincipal.pas' {frmPrincipal},
  UClassGlobal in 'Controler\UClassGlobal.pas',
  UManConfigura in 'View\Cad\UManConfigura.pas' {frmManConfigura},
  UClassCompactacao in 'Controler\UClassCompactacao.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.ShowMainForm := False;
  Application.CreateForm(TfrmPrincipal, frmPrincipal);
  Application.Run;

end.
