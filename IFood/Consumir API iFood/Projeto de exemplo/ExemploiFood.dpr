program ExemploiFood;

uses
  Vcl.Forms,
  uMenu in 'uMenu.pas' {frmMenu},
  Vcl.Themes,
  Vcl.Styles,
  iFood.Pedidos in '..\Units iFood\iFood.Pedidos.pas',
  iFood.Polling in '..\Units iFood\iFood.Polling.pas',
  iFood.Types in '..\Units iFood\iFood.Types.pas',
  iFood.Utils in '..\Units iFood\iFood.Utils.pas',
  iFoodManager in '..\Units iFood\iFoodManager.pas',
  iFood.Restaurante in '..\Units iFood\iFood.Restaurante.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TfrmMenu, frmMenu);
  Application.Run;

end.
