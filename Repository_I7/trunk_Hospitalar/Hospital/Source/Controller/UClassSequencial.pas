unit UClassSequencial;

interface

uses UClassGlobal, DB, FireDAC.Comp.Client, UDMBase, SysUtils;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);

  function RetornarID(pTabela: String; pEmpresa: Integer): Integer;

  var
    QryAnterior, QryNovo: TFDQuery;

implementation

uses UClassAuditoria, UClassEmpresa, UDMSequencial;

procedure AbrirQueryLista;
begin
  DMSequencial.fdqryLISTA_SEQUENCIAL.Close;
  DMSequencial.fdqryLISTA_SEQUENCIAL.ParamByName('seq_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSequencial.fdqryLISTA_SEQUENCIAL.Open();
end;

procedure FecharQueryLista;
begin
  DMSequencial.fdqryLISTA_SEQUENCIAL.Close;
  if (DMSequencial.fdtrnsSequencial.Active) then
    DMSequencial.fdtrnsSequencial.Commit;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMSequencial.fdqryLISTA_SEQUENCIAL.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMSequencial.fdqryLISTA_SEQUENCIAL);
  DMSequencial.fdqryLISTA_SEQUENCIAL.SQL.Clear;
  DMSequencial.fdqryLISTA_SEQUENCIAL.SQL.Add(SqlPadrao);
  DMSequencial.fdqryLISTA_SEQUENCIAL.SQL.Add(' where ( tb_sequencial.seq_empresa = '+IntToStr(TGlobal.GetInstance.EmpId)+' )');
  if (pValor <> EmptyStr) then
    DMSequencial.fdqryLISTA_SEQUENCIAL.SQL.Add(' and (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');
  DMSequencial.fdqryLISTA_SEQUENCIAL.SQL.Add(' order by tb_sequencial.seq_tabela');
  DMSequencial.fdqryLISTA_SEQUENCIAL.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMSequencial.fdqryTB_SEQUENCIAL.Close;
  DMSequencial.fdqryTB_SEQUENCIAL.ParamByName('seq_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSequencial.fdqryTB_SEQUENCIAL.ParamByName('seq_tabela').AsString := pAbertura.pString01;
  DMSequencial.fdqryTB_SEQUENCIAL.Open;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vMarcaID, vMarcaNome: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vMarcaNome := DMSequencial.fdqryTB_SEQUENCIALSEQ_TABELA.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMSequencial.fdqryTB_SEQUENCIAL.State in [dsEdit, dsInsert]) then
        DMSequencial.fdqryTB_SEQUENCIAL.Post;
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir grupo das Empresas que herdam dessa
      DMSequencial.fdqryTB_SEQUENCIAL.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMSequencial.fdqryTB_SEQUENCIAL;
      UClassAuditoria.AuditarQuery('TB_SEQUENCIAL',
                                   'SEQUENCIAL',
                                   EmptyStr,
                                   vMarcaNome,
                                   Acao,
                                   getNow,
                                   QryAnterior,
                                   QryNovo,
                                   DMSequencial.fdtrnsSequencial,
                                   TGlobal.GetInstance.UsuId);
    end;
    if (DMSequencial.fdtrnsSequencial.Active) then
      DMSequencial.fdtrnsSequencial.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMSequencial.fdqryTB_SEQUENCIAL.State in [dsEdit]) then
      DMSequencial.fdqryTB_SEQUENCIAL.Cancel;
    if (DMSequencial.fdtrnsSequencial.Active) then
      DMSequencial.fdtrnsSequencial.Rollback;
  end;
  DMSequencial.fdqryTB_SEQUENCIAL.Close;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMSequencial.fdtrnsSequencial.StartTransaction;
  DMSequencial.fdqryTB_SEQUENCIAL.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pString01 := EmptyStr;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMSequencial.fdqryTB_SEQUENCIAL.Insert;

    // 3 - Buscar o ultimo sequencial
    DMSequencial.fdqryTB_SEQUENCIALSEQ_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;

    // 4 - Preecher os campos chave

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMSequencial.fdtrnsSequencial;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMSequencial.fdqryTB_SEQUENCIAL.SQL.Text;
    QryAnterior.ParamByName('seq_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('seq_tabela').AsString := pAbertura.pString01;
    QryAnterior.Open;

    // 2 - Colocar o dataset em modo de edição
    DMSequencial.fdqryTB_SEQUENCIAL.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

function RetornarID(pTabela: String; pEmpresa: Integer): Integer;
var
  vSQL: String;
  Query: TFDQuery;
begin
  if (pTabela = 'TB_GUIAS') then
    vSQL := 'select first 1 coalesce(pev_id, 0) as id from TB_GUIAS order by 1 desc'
  else
  if (pTabela = 'TB_RECEBIMENTO') then
    vSQL := 'select first 1 coalesce(rec_id, 0) as id from TB_RECEBIMENTO order by 1 desc'
  else
  if (pTabela = 'TB_AUDITORIA') then
    vSQL := 'select first 1 coalesce(aud_sequencia, 0) as id from TB_AUDITORIA order by 1 desc'
  else
  if (pTabela = 'TB_CLIENTE') then
    vSQL := 'select first 1 coalesce(cli_id, 0) as id from TB_CLIENTE order by 1 desc'
  else
  if (pTabela = 'TB_CARTEIRINHA') then
    vSQL := 'select first 1 coalesce(cast(cli_carteira as integer), 0) as id from TB_CLIENTE order by 1 desc';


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
