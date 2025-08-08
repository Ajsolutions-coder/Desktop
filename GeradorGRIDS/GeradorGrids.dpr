program GeradorGrids;

uses
  Vcl.Forms,
  UFrmConsultaSQL in 'UFrmConsultaSQL.pas' {FrmConsultaSQL},
  UnitfrmNovaPastaRelSQL in 'UnitfrmNovaPastaRelSQL.pas' {frmNovaPastaSQL},
  UnitfrmNovoSQL in 'UnitfrmNovoSQL.pas' {frmNovoSQL},
  UnitfrmGeradorSQL in 'UnitfrmGeradorSQL.pas' {frmGeradorSQL},
  UGeradorSQL in 'Class\UGeradorSQL.pas',
  TDBXtreeSQL in 'TDBXtreeSQL.pas',
  UDMGeradorSQL in 'Model\UDMGeradorSQL.pas' {DMGeradorSQL: TDataModule},
  UnitfrmAlteraPastaSQL in 'UnitfrmAlteraPastaSQL.pas' {frmAlteraPastaSQL},
  UFrmParametros in 'UFrmParametros.pas' {FrmParametros};

{R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TDMGeradorSQL, DMGeradorSQL);
  Application.CreateForm(TfrmGeradorSQL, frmGeradorSQL);
  Application.CreateForm(TfrmNovoSQL, frmNovoSQL);
  Application.Run;
end.
