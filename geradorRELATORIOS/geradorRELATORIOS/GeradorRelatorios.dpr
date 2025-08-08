program GeradorRelatorios;

uses
  Forms,
  Unit1 in 'Unit1.pas' {Form1},
  UnitfrmGeradorRelatorio in 'UnitfrmGeradorRelatorio.pas' {frmGeradorRelatorio},
  UnitfrmGeradorRelatorioDesigner in 'UnitfrmGeradorRelatorioDesigner.pas' {frmGeradorRelatorioDesigner},
  UnitfrmNovaPastaRel in 'UnitfrmNovaPastaRel.pas' {frmNovaPastaRel},
  UnitfrmNovoRelatorio in 'UnitfrmNovoRelatorio.pas' {frmNovoRelatorio},
  UnitfrmAlteraPasta in 'UnitfrmAlteraPasta.pas' {frmAlteraPasta};

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TForm1, Form1);
  Application.Run;

  end.
