unit UClassClassificacao;

interface


uses UClassGlobal, UDMClassificacao, DB, FireDAC.Comp.Client, UDMBase, SysUtils,
  UClassAuditoria;
Type
  TClassificacao = Class
  Protected
    FClaId: Integer;
    FClaDescricao: string;

  Published
    property ClaId : Integer read FClaId write FClaId;
    property ClaDescricao : string read FClaDescricao write FClaDescricao;
  End;
  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  function RetornaDadosClassificacao(pClassificacao: Integer): TClassificacao;
  procedure FecharQueryPesquisa;
  function RetornarQueryPesquisa(): TFDQuery;


  var
    // Querys para Lançar a Auditoria
    QryAnterior, QryNovo: TFDQuery;

implementation
 procedure AbrirQueryLista;
begin
  DMClassificacao.fdqryLISTA_CLASSIFICACAO.Close();
  DMClassificacao.fdqryLISTA_CLASSIFICACAO.Open();
end;

procedure FecharQueryLista;
begin
  DMClassificacao.fdqryLISTA_CLASSIFICACAO.Close;
  if (DMClassificacao.fdtrnsClassificacao.Active) then
    DMClassificacao.fdtrnsClassificacao.Commit;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMClassificacao.fdqryLISTA_CLASSIFICACAO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMClassificacao.fdqryLISTA_CLASSIFICACAO);
  DMClassificacao.fdqryLISTA_CLASSIFICACAO.SQL.Clear;
  DMClassificacao.fdqryLISTA_CLASSIFICACAO.SQL.Add(SqlPadrao);

  DMClassificacao.fdqryLISTA_CLASSIFICACAO.SQL.Add(' where (tb_classificacao.cla_empresa > 0 )');
  if (pValor <> EmptyStr) then
    DMClassificacao.fdqryLISTA_CLASSIFICACAO.SQL.Add(' and (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');
  DMClassificacao.fdqryLISTA_CLASSIFICACAO.SQL.Add(' order by tb_classificacao.cla_id');
  DMClassificacao.fdqryLISTA_CLASSIFICACAO.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMClassificacao.fdqryTB_CLASSIFICACAO.Close;
  DMClassificacao.fdqryTB_CLASSIFICACAO.ParamByName('cla_id').AsInteger := pAbertura.pInteger01;
  DMClassificacao.fdqryTB_CLASSIFICACAO.Open;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vGrupoID, vGrupoNome: string; // Variavel para armazenar ID e Nome para Auditoria
  vId: Integer;
begin
  vId := DMClassificacao.fdqryTB_CLASSIFICACAOCLA_ID.AsInteger;
  if (Botao = 'CON') then
  begin
    vGrupoID := DMClassificacao.fdqryTB_CLASSIFICACAOCLA_ID.AsString;
    vGrupoNome := DMClassificacao.fdqryTB_CLASSIFICACAOCLA_DESCRICAO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMClassificacao.fdqryTB_CLASSIFICACAO.State in [dsEdit, dsInsert]) then
        DMClassificacao.fdqryTB_CLASSIFICACAO.Post;
    end
    else
    if (Acao = 'E') then
    begin
      DMClassificacao.fdqryTB_CLASSIFICACAO.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMClassificacao.fdqryTB_CLASSIFICACAO;
      UClassAuditoria.AuditarQuery('TB_CLASSIFICACAO', 'CLASSIFICACAO', vGrupoID, vGrupoNome, Acao, getNow, QryAnterior, QryNovo, DMClassificacao.fdtrnsClassificacao, TGlobal.GetInstance.UsuId);
    end;
    if (DMClassificacao.fdtrnsClassificacao.Active) then
      DMClassificacao.fdtrnsClassificacao.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMClassificacao.fdqryTB_CLASSIFICACAO.State in [dsEdit, dsInsert]) then
      DMClassificacao.fdqryTB_CLASSIFICACAO.Cancel;
    if (DMClassificacao.fdtrnsClassificacao.Active) then
      DMClassificacao.fdtrnsClassificacao.Rollback;
    if (Acao = 'I') then
      TGlobal.GetInstance.DeletarID('TB_CLASSIFICACAO', vId, False);
  end;
  DMClassificacao.fdqryTB_CLASSIFICACAO.Close;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMClassificacao.fdtrnsClassificacao.StartTransaction;
  DMClassificacao.fdqryTB_CLASSIFICACAO.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMClassificacao.fdqryTB_CLASSIFICACAO.Insert;

    // 3 - Buscar o ultimo sequencial
    DMClassificacao.fdqryTB_CLASSIFICACAOCLA_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMClassificacao.fdqryTB_CLASSIFICACAOCLA_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_CLASSIFICACAO', false);

    // 4 - Preecher os campos chave

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMClassificacao.fdqryTB_CLASSIFICACAO.Edit;

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMClassificacao.fdtrnsClassificacao;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMClassificacao.fdqryTB_CLASSIFICACAO.SQL.Text;
    QryAnterior.ParamByName('cla_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

function RetornaDadosClassificacao(pClassificacao: Integer): TClassificacao;
var
  Query: TFDQuery;
  vGrupo: TClassificacao;
begin
  vGrupo := TClassificacao.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMClassificacao.fdtrnsClassificacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                   ');
    Query.SQL.Add('    tb_classificacao.cla_id,                                ');
    Query.SQL.Add('    tb_classificacao.cla_descricao                          ');
    Query.SQL.Add('from tb_classificacao                                        ');
    Query.SQL.Add('where                                                     ');
    Query.SQL.Add('   (tb_classificacao.cla_id = :cla_id)                     ');
    Query.ParamByName('cla_id').AsInteger      := pClassificacao;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vGrupo.ClaId := Query.FieldByName('cla_id').AsInteger;
      vGrupo.ClaDescricao := Query.FieldByName('cla_descricao').AsString;
    end
    else
      vGrupo.ClaId          := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vGrupo;
end;

procedure FecharQueryPesquisa;
begin
  DMClassificacao.fdqryPESQUISA_CLASSIFICACAO.Close;
end;

function RetornarQueryPesquisa(): TFDQuery;
begin
  DMClassificacao.fdqryPESQUISA_CLASSIFICACAO.Close;
  Result := DMClassificacao.fdqryPESQUISA_CLASSIFICACAO;
end;


end.
