unit UClassPais;

interface

uses UClassGlobal, UDMPais, DB, FireDAC.Comp.Client, UDMBase, SysUtils;

type
  TPais = Class
  Protected
    FPaiId: Integer;
    FPaiNome: string;
    FPaiSigla: string;
    FPaiCodigo: string;
  Published
    property PaiId : Integer read FPaiId write FPaiId;
    property PaiNome : string read FPaiNome write FPaiNome;
    property PaiSigla : string read FPaiSigla write FPaiSigla;
    property PaiCodigo : string read FPaiCodigo write FPaiCodigo;
  end;
  function RetornarDadosPais(pCidId: Integer; pCodigo: string = ''): TPais;

implementation


function RetornarDadosPais(pCidId: Integer; pCodigo: string = ''): TPais;
var
  Query: TFDQuery;
  Pais: TPais;
begin
  Pais := TPais.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMPais.fdtrnsPais;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                            ');
    Query.SQL.Add('    tb_pais.pai_id,               ');
    Query.SQL.Add('    tb_pais.pai_sigla,            ');
    Query.SQL.Add('    tb_pais.pai_nome,             ');
    Query.SQL.Add('    tb_pais.pai_codigo            ');
    Query.SQL.Add('from tb_pais                      ');
    if (pCodigo <> EmptyStr) then
    begin
      Query.SQL.Add('where ');
      Query.SQL.Add('  (tb_pais.pai_codigo = :pai_codigo) ');
      Query.ParamByName('pai_codigo').AsString := pCodigo;
    end
    else
    begin
      Query.SQL.Add('where ');
      Query.SQL.Add('  (tb_pais.pai_id = :pai_id) ');
      Query.ParamByName('pai_id').AsInteger := PCidId;
    end;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      Pais.PaiId         := Query.FieldByName('pai_id').AsInteger;
      Pais.PaiNome       := UpperCase(Query.FieldByName('pai_nome').AsString);
      Pais.PaiSigla      := Query.FieldByName('pai_sigla').AsString;
      Pais.PaiCodigo     := Query.FieldByName('pai_codigo').AsString;
    end
    else
      Pais.PaiId := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := Pais;
end;

end.
