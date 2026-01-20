unit UClassSequencia;

interface

uses db, FireDAC.Comp.Client, SysUtils;

procedure AbrirListaSeq;
procedure Finalizar(pBotao: String);
function RetornarID(pTabela: String; pEmpresa: Integer): Integer;

implementation

uses UDMSequencia, UDMBase;

procedure AbrirListaSeq;
begin
  DMSequencia.fdqryLISTA_SEQ.Open;
end;

procedure Finalizar(pBotao: String);
begin
  if (pBotao = 'CON') then
  begin
    if (DMSequencia.fdqryLISTA_SEQ.State in [dsEdit]) then
      DMSequencia.fdqryLISTA_SEQ.Post;
    if (DMSequencia.fdtrnsSeq.Active) then
      DMSequencia.fdtrnsSeq.Commit;
  end
  else
  if (pBotao = 'CAN') then
  begin
    if (DMSequencia.fdqryLISTA_SEQ.State in [dsEdit]) then
      DMSequencia.fdqryLISTA_SEQ.Cancel;
    if (DMSequencia.fdtrnsSeq.Active) then
      DMSequencia.fdtrnsSeq.Rollback;
  end;
  DMSequencia.fdqryLISTA_SEQ.Close;
end;

function RetornarID(pTabela: String; pEmpresa: Integer): Integer;
var
  vSQL: String;
  Query: TFDQuery;
begin
  if (pTabela = 'TB_ACERTO_ESTOQUE') then
    vSQL := 'select first 1 coalesce(ACE_ID, 0) as id from TB_ACERTO_ESTOQUE order by 1 desc';

  if (vSQL = EmptyStr) then
  begin
    Result := 0;
    Exit;
  end;

  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBase.fdtrnsBase;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(vSql);
    Query.Open;
    Result := Query.FieldByName('id').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

end.
