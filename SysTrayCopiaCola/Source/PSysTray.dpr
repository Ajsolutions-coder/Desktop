program PSysTray;

uses
  Vcl.Forms,
  UPrincipal in 'Source\UPrincipal.pas' {frmPrincipal},
  UClassGlobal in 'Source\Controller\UClassGlobal.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TfrmPrincipal, frmPrincipal);
  Application.Run;
end.
