program Atualizacao;

uses
  Vcl.Forms,
  UAtualizacao in 'View\UAtualizacao.pas' {frmPrincipal},
  UManConfiguracao in 'View\Cad\UManConfiguracao.pas' {frmManConfiguracao},
  UClassIni in 'Controller\UClassIni.pas',
  UClassDescompactar in 'Controller\UClassDescompactar.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TfrmPrincipal, frmPrincipal);
  Application.CreateForm(TfrmManConfiguracao, frmManConfiguracao);
  Application.Run;
end.
