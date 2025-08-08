unit UClassCidade;

interface

uses UClassGlobal, UDMCidade, DB, FireDAC.Comp.Client, UDMBase, SysUtils, vcl.Controls, Classes;

Type
  TCidade = Class
  Protected
    FCidId: Integer;
    FCidNome: string;
    FCidUF: string;
    FCidCep: string;
    FCidCodMunicipio: string;
    FCidRegiao: integer;
    FCidEstado: Integer;
    FCidCodPais: Integer;
    FCidNomePais: string;

  Published
    property CidId           : Integer read FCidId           write FCidId;
    property CidNome         : string  read FCidNome         write FCidNome;
    property CidUF           : string  read FCidUF           write FCidUF;
    property CidCep          : string  read FCidCep          write FCidCep;
    property CidCodMunicipio : string  read FCidCodMunicipio write FCidCodMunicipio;
    property CidRegiao       : Integer read FCidRegiao       write FCidRegiao;
    property CidEstado       : Integer read FCidEstado       write FCidEstado;
    property CidCodPais      : Integer read FCidCodPais       write FCidCodPais;
    property CidNomePais     : string  read FCidNomePais          write FCidNomePais;
  End;

  function RetornarDadosCidade(pCidId: Integer; pDescricao: string = ''): TCidade;


implementation

{ TCidade }
function RetornarDadosCidade(pCidId: Integer; pDescricao: string = ''): TCidade;
var
  Query: TFDQuery;
  Cidade: TCidade;
begin
  Cidade := TCidade.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCidade.fdtrnsCidade;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                            ');
    Query.SQL.Add('  tb_cidade.cid_id,               ');
    Query.SQL.Add('  tb_cidade.cid_estado,           ');
    Query.SQL.Add('  tb_cidade.cid_nome,             ');
    Query.SQL.Add('  tb_estado.est_sigla,            ');
    Query.SQL.Add('  coalesce(tb_pais.pai_codigo, 1058) as pai_codigo, ');
    Query.SQL.Add('  coalesce(tb_pais.pai_nome, ''BRASIL'') as pai_nome, ');
    Query.SQL.Add('  tb_cidade.cid_cep,              ');
    Query.SQL.Add('  tb_cidade.cid_codigo_municipio, ');
    Query.SQL.Add('  tb_cidade.cid_regiao            ');
    Query.SQL.Add('from tb_cidade ');
    Query.SQL.Add('  left outer join tb_estado on (tb_cidade.cid_estado = tb_estado.est_id) ');
    Query.SQL.Add('  left outer join tb_pais on (tb_estado.est_pais = tb_pais.pai_id) ');
    if (pCidId > 0) then
    begin
      Query.SQL.Add('where ');
      Query.SQL.Add('  (tb_cidade.cid_id = :cid_id) ');
      Query.ParamByName('cid_id').AsInteger := pCidId;
    end
    else
    if (pDescricao <> EmptyStr) then
    begin
      Query.SQL.Add('where ');
      Query.SQL.Add('  UPPER(tb_cidade.cid_nome) = UPPER((select (OTEXTO) from a_converte_caracter(:texto))) ');
      Query.ParamByName('texto').AsString := pDescricao;

    end;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      Cidade.FCidId           := Query.FieldByName('cid_id').AsInteger;
      Cidade.FCidEstado       := Query.FieldByName('cid_estado').AsInteger;
      Cidade.FCidCodPais       := Query.FieldByName('pai_codigo').AsInteger;
      Cidade.FCidNome         := Query.FieldByName('cid_nome').AsString;
      Cidade.FCidUF           := Query.FieldByName('est_sigla').AsString;
      Cidade.FCidCep          := Query.FieldByName('cid_cep').AsString;
      Cidade.FCidCodMunicipio := Query.FieldByName('cid_codigo_municipio').AsString;
      Cidade.FCidRegiao       := Query.FieldByName('cid_regiao').AsInteger;
      Cidade.FCidNomePais     := Query.FieldByName('pai_nome').AsString;
    end
    else
    begin
      Cidade.FCidId := 0;
      Cidade.FCidEstado       := 0;
      Cidade.FCidCodPais       := 0;
      Cidade.FCidNome         := '';
      Cidade.FCidUF           := '';
      Cidade.FCidCep          := '';
      Cidade.FCidCodMunicipio := '';
      Cidade.FCidRegiao       := 0;
      Cidade.FCidNomePais     := '';
    end;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := Cidade;
end;



end.
