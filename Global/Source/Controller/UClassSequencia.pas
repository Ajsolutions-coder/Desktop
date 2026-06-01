unit UClassSequencia;

interface

uses db, FireDAC.Comp.Client, SysUtils, Vcl.Dialogs;

procedure AbrirListaSeq;
procedure Finalizar(pBotao: String);

function RetornarID(pTabela: String; pEmpresa: Integer): Integer;
procedure SincronizarTodosSequenciais;
procedure SincronizarDocEletronico;

procedure AbrirQueryConfNFe;

procedure SincronizarNFe;
procedure AlterarUltimoNumeroNF(const pModelo: string; const pIdNota, pSerie, pNumero, pAmbiente: Integer);

implementation

uses UDMSequencia, UDMBase, UClassGlobal;

procedure AbrirListaSeq;
begin
  DMSequencia.fdqryLISTA_SEQ.Open;
  AbrirQueryConfNFe;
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

  DMSequencia.fdqryLISTA_NOTA_FISCAL_NUMERO.Close;
  DMSequencia.fdqryLISTA_NOTA_SERVICO_NUM.Close;
  DMSequencia.fdqryLISTA_CONHEC_TRANSP_NUM.Close;
  DMSequencia.fdqryLISTA_MANIFESTO_ELETRONICO_NUM.Close;

  DMSequencia.fdqryLISTA_SEQ.Close;
end;

function RetornarID(pTabela: String; pEmpresa: Integer): Integer;
var
  vSQL: String;
  Query: TFDQuery;
begin
  if (pTabela = 'TB_ACERTO_ESTOQUE') then
    vSQL := 'select first 1 coalesce(ACE_ID, 0) as id from TB_ACERTO_ESTOQUE order by 1 desc'
  else
  if (pTabela = 'TB_PRODUTO') then
    vSQL := 'select first 1 coalesce(PRO_ID, 0) as id from TB_PRODUTOESTOQUE order by 1 desc';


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

// Configurações NFe
procedure AbrirQueryConfNFe();
begin
  DMSequencia.fdqryLISTA_NOTA_FISCAL_NUMERO.Close;
  DMSequencia.fdqryLISTA_NOTA_FISCAL_NUMERO.ParamByName('nfn_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSequencia.fdqryLISTA_NOTA_FISCAL_NUMERO.Open;

  DMSequencia.fdqryLISTA_MANIFESTO_ELETRONICO_NUM.Close;
  DMSequencia.fdqryLISTA_MANIFESTO_ELETRONICO_NUM.ParamByName('men_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSequencia.fdqryLISTA_MANIFESTO_ELETRONICO_NUM.Open;

//  DMSequencia.fdqryLISTA_CONHEC_TRANSP_NUM.Close;
//  DMSequencia.fdqryLISTA_CONHEC_TRANSP_NUM.ParamByName('ctn_empresa').AsInteger := TGlobal.GetInstance.EmpId;
//  DMSequencia.fdqryLISTA_CONHEC_TRANSP_NUM.Open;

  DMSequencia.fdqryLISTA_NOTA_SERVICO_NUM.Close;
  DMSequencia.fdqryLISTA_NOTA_SERVICO_NUM.ParamByName('nsn_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSequencia.fdqryLISTA_NOTA_SERVICO_NUM.Open;
end;

procedure SincronizarTodosSequenciais;
var
  qry: TFDQuery;
begin
  qry := TFDQuery.Create(nil);
  try
    qry.Connection := DMBase.fdconBase;

    qry.SQL.Text :=
      'EXECUTE BLOCK ' +
      'RETURNS ( ' +
      '    TABELA VARCHAR(31), ' +
      '    CAMPO_ID VARCHAR(31), ' +
      '    ULTIMO_ID BIGINT ' +
      ') ' +
      'AS ' +
      'DECLARE VARIABLE SQL_DINAMICO VARCHAR(255); ' +
      'BEGIN ' +
      '  FOR ' +
      '    SELECT ' +
      '      TRIM(RC.RDB$RELATION_NAME), ' +
      '      TRIM((SELECT FIRST 1 ISG2.RDB$FIELD_NAME ' +
      '            FROM RDB$INDEX_SEGMENTS ISG2 ' +
      '            WHERE ISG2.RDB$INDEX_NAME = RC.RDB$INDEX_NAME ' +
      '            ORDER BY ' +
      '              CASE ' +
      '                WHEN UPPER(ISG2.RDB$FIELD_NAME) LIKE ''%EMPRESA%'' THEN 2 ' +
      '                WHEN UPPER(ISG2.RDB$FIELD_NAME) LIKE ''%EMP%'' THEN 2 ' +
      '                ELSE 1 ' +
      '              END ASC, ' + // Prioridade 1 para quem NÃO é empresa
      '              ISG2.RDB$FIELD_POSITION ASC)) ' + // Posição 0 ganha (No seu caso, REC_ID)
      '    FROM RDB$RELATION_CONSTRAINTS RC ' +
      '    JOIN RDB$RELATIONS R ON R.RDB$RELATION_NAME = RC.RDB$RELATION_NAME ' +
      '    WHERE RC.RDB$CONSTRAINT_TYPE = ''PRIMARY KEY'' ' +
      '      AND R.RDB$SYSTEM_FLAG = 0 ' +
      '    INTO :TABELA, :CAMPO_ID ' +
      '  DO ' +
      '  BEGIN ' +
      '    SQL_DINAMICO = ''SELECT MAX("'' || :CAMPO_ID || ''") FROM "'' || :TABELA || ''"''; ' +
      ' ' +
      '    BEGIN ' +
      '      EXECUTE STATEMENT (SQL_DINAMICO) INTO :ULTIMO_ID; ' +
      '    WHEN ANY DO ' +
      '      ULTIMO_ID = 0; ' +
      '    END ' +
      ' ' +
      '    IF (ULTIMO_ID IS NULL) THEN ULTIMO_ID = 0; ' +
      '    SUSPEND; ' +
      '  END ' +
      'END';

    qry.Open;

    while not qry.Eof do
    begin
      if ((qry.FieldByName('TABELA').AsString <> 'TB_SEQUENCIAL') and
         (qry.FieldByName('TABELA').AsString <> 'TB_NCM'))
      then
      begin
        if (qry.FieldByName('ULTIMO_ID').AsInteger > 0) then
        begin
          TGlobal.GetInstance.AtualizarSequencia(
            qry.FieldByName('TABELA').AsString,
            qry.FieldByName('ULTIMO_ID').AsInteger,
            True
          );
        end;
      end;
      qry.Next;
    end;

    if Assigned(DMSequencia.fdqryLISTA_SEQ) then
       DMSequencia.fdqryLISTA_SEQ.Refresh;
  finally
    FreeAndNil(qry);
  end;
end;

procedure SincronizarDocEletronico;
begin
  SincronizarNFe;

end;

procedure SincronizarNFe;
var
  qry: TFDQuery;
begin
  qry := TFDQuery.Create(nil);
  try
    qry.Connection  := DMBase.fdconBase;
    qry.Transaction := DMBase.fdtrnsBase;

    qry.SQL.Text :=
      'select                                      ' +
      '    max(n.nf_numero)      as nf_numero,     ' +
      '    max(n.nf_id)          as nf_id,         ' +
      '    n.nf_modelo           as nf_modelo,     ' +
      '    n.nf_serie            as nf_serie,      ' +
      '    nfe.nfe_ambiente      as nfe_ambiente   ' +
      'from tb_nota_fiscal n                       ' +
      'left join tb_nota_fiscal_nfe nfe            ' +
      '       on nfe.nfe_empresa    = n.nf_empresa ' +
      '      and nfe.nfe_notafiscal = n.nf_id      ' +
      'where n.nf_empresa = :nf_empresa            ' +
      'group by                                    ' +
      '    n.nf_modelo,                            ' +
      '    n.nf_serie,                             ' +
      '    nfe.nfe_ambiente                        ' +
      'order by                                    ' +
      '    n.nf_modelo,                            ' +
      '    n.nf_serie,                             ' +
      '    nfe.nfe_ambiente                        ';

    qry.ParamByName('nf_empresa').AsInteger := TGlobal.GetInstance.EmpId;

    qry.Open;

    while not qry.Eof do
    begin
      if qry.FieldByName('nf_numero').AsInteger > 0 then
      begin
        AlterarUltimoNumeroNF(
          qry.FieldByName('nf_modelo').AsString,
          qry.FieldByName('nf_id').AsInteger,
          qry.FieldByName('nf_serie').AsInteger,
          qry.FieldByName('nf_numero').AsInteger,
          qry.FieldByName('nfe_ambiente').AsInteger
        );
      end;

      qry.Next;
    end;

    if Assigned(DMSequencia.fdqryLISTA_NOTA_FISCAL_NUMERO) and
       DMSequencia.fdqryLISTA_NOTA_FISCAL_NUMERO.Active
    then
      DMSequencia.fdqryLISTA_NOTA_FISCAL_NUMERO.Refresh;
  finally
    FreeAndNil(qry);
  end;
end;

procedure AlterarUltimoNumeroNF(const pModelo: string; const pIdNota, pSerie, pNumero, pAmbiente: Integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);

  try
    Query.Connection  := DMBase.fdconBase;
    Query.Transaction := DMBase.fdtrnsBase;

    try
      Query.SQL.Text :=
        'update or insert into tb_nota_fiscal_numero ( ' +
        '    nfn_empresa,                              ' +
        '    nfn_nota_fiscal,                          ' +
        '    nfn_modelo,                               ' +
        '    nfn_serie,                                ' +
        '    nfn_numero,                               ' +
        '    nfn_ambiente                              ' +
        ') values (                                    ' +
        '    :nfn_empresa,                             ' +
        '    :nfn_nota_fiscal,                         ' +
        '    :nfn_modelo,                              ' +
        '    :nfn_serie,                               ' +
        '    :nfn_numero,                              ' +
        '    :nfn_ambiente                             ' +
        ')                                             ' +
        'matching (                                    ' +
        '    nfn_empresa,                              ' +
        '    nfn_modelo,                               ' +
        '    nfn_serie,                                ' +
        '    nfn_ambiente                              ' +
        ')';

      Query.ParamByName('nfn_empresa').AsInteger     := TGlobal.GetInstance.EmpId;
      Query.ParamByName('nfn_nota_fiscal').AsInteger := pIdNota;
      Query.ParamByName('nfn_modelo').AsString       := pModelo;
      Query.ParamByName('nfn_serie').AsInteger       := pSerie;
      Query.ParamByName('nfn_numero').AsInteger      := pNumero;
      Query.ParamByName('nfn_ambiente').AsInteger    := pAmbiente;

      Query.ExecSQL;

      if (DMBase.fdtrnsBase.Active) then
        DMBase.fdtrnsBase.Commit;

    except
      on E: Exception do
      begin
        if DMBase.fdtrnsBase.Active then
          DMBase.fdtrnsBase.Rollback;

        raise Exception.Create('Erro ao alterar último número da nota fiscal: ' + E.Message);
      end;
    end;

  finally
    FreeAndNil(Query);
  end;
end;

end.
