unit UClassExportarCadastro;

interface

uses FireDAC.Comp.Client, System.SysUtils, db;

procedure ExportarCadastro(pQueryIncluir, pQueryCopiar: TFDQuery; pFieldEmpresa: string; pEmpresa: Integer);
procedure ExcluirCadastro(pQueryExcluir: TFDQuery; pEmpresa, pCodigoRegistro: integer);


implementation



procedure ExportarCadastro(pQueryIncluir, pQueryCopiar: TFDQuery; pFieldEmpresa: string; pEmpresa: Integer);
var
  i: Integer;
begin
  // Alimenta Parametro da empresa
  pQueryIncluir.ParamByName(pFieldEmpresa).AsInteger := pEmpresa;
  // Percorrer Filds e alimentar parametros
  // Varre Query antes das Alterações
  for i := 0 to pQueryCopiar.Fields.Count - 1 do
  begin
    if (pQueryCopiar.Fields[i].FieldName <> pFieldEmpresa) and not(pQueryCopiar.Fields[i].ReadOnly) then
      pQueryIncluir.ParamByName(pQueryCopiar.Fields[i].FieldName).Value := pQueryCopiar.Fields[i].Value;
  end;
  pQueryIncluir.ExecSQL;
end;

procedure ExcluirCadastro(pQueryExcluir: TFDQuery; pEmpresa, pCodigoRegistro: integer);
begin
  pQueryExcluir.ParamByName('empresa').AsInteger := pEmpresa;
  pQueryExcluir.ParamByName('codigo').AsInteger := pCodigoRegistro;
  pQueryExcluir.ExecSQL;
end;


end.
