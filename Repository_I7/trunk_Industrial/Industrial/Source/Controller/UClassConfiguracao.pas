unit UClassConfiguracao;

interface

procedure AbrirQuery;

implementation

uses UDMPDV, Data.DB, IniFiles;

procedure AbrirQuery;
begin
  DMPDV.fdqryConfiguracao.Close;
  //DMPDV.fdqryConfiguracao.ParamByName('cli_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  //DMPDV.fdqryConfiguracao.ParamByName('cli_id').AsInteger := pAbertura.pInteger01;
  DMPDV.fdqryConfiguracao.Open;
end;
end.
