unit UClassProdGrupo;

interface

uses UClassGlobal, UDMProdGrupo, DB, FireDAC.Comp.Client, UDMBase, SysUtils;
Type
  TProdGrupo = Class
  Protected
    FPGruId: Integer;
    FPGruDescricao: string;

  Published
    property PGruId : Integer read FPGruId write FPGruId;
    property PGruDescricao : string read FPGruDescricao write FPGruDescricao;
  End;
  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  function RetornaDadosGrupo(pGrupo: Integer): TProdGrupo;
  // Exportar
  procedure ExportarGrupoEmpresasHeranca();
  procedure ExcluirGrupoEmpresaHeranca();

  function VerificaSeExisteOrdem(pGrupo, pOrdem: Integer): Boolean;

  var
    // Querys para Lançar a Auditoria
    QryAnterior, QryNovo: TFDQuery;

implementation

uses UClassAuditoria, UClassEmpresa, UDMEmpresa, UClassExportarCadastro;

procedure AbrirQueryLista;
begin
  DMProdGrupo.fdqryLISTA_GRUPO.Close();
  DMProdGrupo.fdqryLISTA_GRUPO.ParamByName('pgru_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMProdGrupo.fdqryLISTA_GRUPO.Open();
end;

procedure FecharQueryLista;
begin
  DMProdGrupo.fdqryLISTA_GRUPO.Close;
  if (DMProdGrupo.fdtrnsProdGrupo.Active) then
    DMProdGrupo.fdtrnsProdGrupo.Commit;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMProdGrupo.fdqryLISTA_GRUPO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMProdGrupo.fdqryLISTA_GRUPO);
  DMProdGrupo.fdqryLISTA_GRUPO.SQL.Clear;
  DMProdGrupo.fdqryLISTA_GRUPO.SQL.Add(SqlPadrao);

  DMProdGrupo.fdqryLISTA_GRUPO.SQL.Add(' where (tb_prod_grupo.pgru_empresa = '+IntToStr(TGlobal.GetInstance.EmpId)+' )');
  if (pValor <> EmptyStr) then
    DMProdGrupo.fdqryLISTA_GRUPO.SQL.Add(' and (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');
  DMProdGrupo.fdqryLISTA_GRUPO.SQL.Add(' order by tb_prod_grupo.pgru_id');
  DMProdGrupo.fdqryLISTA_GRUPO.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMProdGrupo.fdqryTB_GRUPO.Close;
  DMProdGrupo.fdqryTB_GRUPO.ParamByName('pgru_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMProdGrupo.fdqryTB_GRUPO.ParamByName('pgru_id').AsInteger := pAbertura.pInteger01;
  DMProdGrupo.fdqryTB_GRUPO.Open;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vGrupoID, vGrupoNome: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vGrupoID := DMProdGrupo.fdqryTB_GRUPOPGRU_ID.AsString;
    vGrupoNome := DMProdGrupo.fdqryTB_GRUPOPGRU_DESCRICAO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMProdGrupo.fdqryTB_GRUPO.State in [dsEdit, dsInsert]) then
        DMProdGrupo.fdqryTB_GRUPO.Post;

      // Exportar grupo para empresas que herdam dessa
      if (Acao = 'I') or (Acao = 'A') then
        UClassProdGrupo.ExportarGrupoEmpresasHeranca();
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir grupo das Empresas que herdam dessa
      UClassProdGrupo.ExcluirGrupoEmpresaHeranca();
      DMProdGrupo.fdqryTB_GRUPO.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMProdGrupo.fdqryTB_GRUPO;
      UClassAuditoria.AuditarQuery('TB_PROD_GRUPO', 'GRUPOS DE PRODUTOS', vGrupoID, vGrupoNome, Acao, getNow, QryAnterior, QryNovo, DMProdGrupo.fdtrnsProdGrupo, TGlobal.GetInstance.UsuId);
    end;
    if (DMProdGrupo.fdtrnsProdGrupo.Active) then
      DMProdGrupo.fdtrnsProdGrupo.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMProdGrupo.fdqryTB_GRUPO.State in [dsEdit, dsInsert]) then
      DMProdGrupo.fdqryTB_GRUPO.Cancel;
    if (DMProdGrupo.fdtrnsProdGrupo.Active) then
      DMProdGrupo.fdtrnsProdGrupo.Rollback;
  end;
  DMProdGrupo.fdqryTB_GRUPO.Close;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMProdGrupo.fdtrnsProdGrupo.StartTransaction;
  DMProdGrupo.fdqryTB_GRUPO.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMProdGrupo.fdqryTB_GRUPO.Insert;

    // 3 - Buscar o ultimo sequencial
    DMProdGrupo.fdqryTB_GRUPOPGRU_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMProdGrupo.fdqryTB_GRUPOPGRU_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_PROD_GRUPO');

    // 4 - Preecher os campos chave

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMProdGrupo.fdqryTB_GRUPO.Edit;

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMProdGrupo.fdtrnsProdGrupo;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMProdGrupo.fdqryTB_GRUPO.SQL.Text;
    QryAnterior.ParamByName('pgru_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('pgru_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

function RetornaDadosGrupo(pGrupo: Integer): TProdGrupo;
var
  Query: TFDQuery;
  vGrupo: TProdGrupo;
begin
  vGrupo := TProdGrupo.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProdGrupo.fdtrnsProdGrupo;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                   ');
    Query.SQL.Add('    tb_prod_grupo.pgru_id,                                ');
    Query.SQL.Add('    tb_prod_grupo.pgru_descricao                          ');
    Query.SQL.Add('from tb_prod_grupo                                        ');
    Query.SQL.Add('where                                                     ');
    Query.SQL.Add('      (tb_prod_grupo.pgru_empresa  = :pgru_empresa)       ');
    Query.SQL.Add('   and (tb_prod_grupo.pgru_id = :pgru_id)                 ');
    Query.ParamByName('pgru_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pgru_id').AsInteger      := pGrupo;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vGrupo.PGruId := Query.FieldByName('pgru_id').AsInteger;
      vGrupo.PGruDescricao := Query.FieldByName('pgru_descricao').AsString;
    end
    else
      vGrupo.PGruId          := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vGrupo;
end;

procedure ExportarGrupoEmpresasHeranca();
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProdGrupo.fdtrnsProdGrupo;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update or insert into TB_PROD_GRUPO (PGRU_EMPRESA, PGRU_ID, PGRU_DESCRICAO)   ');
    Query.SQL.Add('                             values (:PGRU_EMPRESA, :PGRU_ID, :PGRU_DESCRICAO) ');
    Query.SQL.Add(' matching (PGRU_EMPRESA, PGRU_ID)                                              ');

    // Abrir Query de empresas que herdam dessa
    UClassEmpresa.AbrirQueryEmpresaHeranca(TGlobal.GetInstance.EmpId);
    // Verificar se existem empresas que herdam
    if not(DMEmpresa.fdqryEMPRESAS_HERANCA.RecordCount > 0) then
      Exit;
    // Percorre Empresas
    DMEmpresa.fdqryEMPRESAS_HERANCA.First;
    while not(DMEmpresa.fdqryEMPRESAS_HERANCA.Eof) do
    begin
      if (DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_HERDA_PRODUTO.AsString = 'S') then
        UClassExportarCadastro.ExportarCadastro(Query, DMProdGrupo.fdqryTB_GRUPO, 'PGRU_EMPRESA', DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_EMPRESA.AsInteger);
      DMEmpresa.fdqryEMPRESAS_HERANCA.Next;
    end;
  finally
    FreeAndNil(Query);
  end;
end;

procedure ExcluirGrupoEmpresaHeranca();
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProdGrupo.fdtrnsProdGrupo;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' delete from TB_PROD_GRUPO               ');
    Query.SQL.Add(' where (PGRU_EMPRESA = :empresa) and   ');
    Query.SQL.Add('       (PGRU_ID = :codigo)             ');

    // Abrir Query de empresas que herdam dessa
    UClassEmpresa.AbrirQueryEmpresaHeranca(TGlobal.GetInstance.EmpId);
    // Verificar se existem empresas que herdam
    if not(DMEmpresa.fdqryEMPRESAS_HERANCA.RecordCount > 0) then
      Exit;
    // Percorre Empresas
    DMEmpresa.fdqryEMPRESAS_HERANCA.First;
    while not(DMEmpresa.fdqryEMPRESAS_HERANCA.Eof) do
    begin
      if (DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_HERDA_PRODUTO.AsString = 'S') then
        UClassExportarCadastro.ExcluirCadastro(Query, DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_EMPRESA.AsInteger, DMProdGrupo.fdqryTB_GRUPOPGRU_ID.AsInteger);
      DMEmpresa.fdqryEMPRESAS_HERANCA.Next;
    end;
    UClassEmpresa.FecharQueryEmpresaHeranca();
  finally
    FreeAndNil(Query);
  end;
end;

function VerificaSeExisteOrdem(pGrupo, pOrdem: Integer): Boolean;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProdGrupo.fdtrnsProdGrupo;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                   ');
    Query.SQL.Add('    count(*) as pgru_ordem                                ');
    Query.SQL.Add('from tb_prod_grupo                                        ');
    Query.SQL.Add('where                                                     ');
    Query.SQL.Add('   (tb_prod_grupo.pgru_empresa  = :pgru_empresa)          ');
    Query.SQL.Add(' and                                                      ');
    Query.SQL.Add('   (tb_prod_grupo.pgru_ordem = :pgru_ordem)               ');
    Query.ParamByName('pgru_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pgru_ordem').AsInteger   := pOrdem;
    Query.Open;
    Result := (Query.FieldByName('pgru_ordem').AsInteger > 0);
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

end.
