unit UClassProdSubGrupo;

interface

uses UClassGlobal, UClassProdGrupo, UDMProdSubGrupo, DB, FireDAC.Comp.Client, UDMBase, SysUtils;

Type
  TProdSubGrupo = Class
  Protected
    FPSubGrupoId: Integer;
    FPSubGrupoNome: string;

  Published
    property PSubGrupId : Integer read FPSubGrupoId write FPSubGrupoId;
    property PSubGrupoNome : string read FPSubGrupoNome write FPSubGrupoNome;
  End;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure AbrirQueryPesquisa(pGrupo: integer);
  procedure FecharQueryPesquisa;
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQuery(pCampo, pValor: String; TodaParte: Boolean);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  function RetornaDadosSubGrupo(pSubGrupo: Integer; pNomeSubGrupo: string = ''): TProdSubGrupo;

  // Exportar
  procedure ExportarSubGrupoEmpresasHeranca();
  procedure ExcluirSubGrupoEmpresaHeranca();
  var
    // Querys para Lançar a Auditoria
    QryAnterior, QryNovo: TFDQuery;

implementation

uses UClassAuditoria, UDMProdGrupo, UClassEmpresa, UDMEmpresa,
  UClassExportarCadastro;

procedure AbrirQueryLista;
begin
  DMProdSubGrupo.fdqryLISTA_SUB_GRUPO.Close;
  DMProdSubGrupo.fdqryLISTA_SUB_GRUPO.ParamByName('psgr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMProdSubGrupo.fdqryLISTA_SUB_GRUPO.Open();
end;

procedure FecharQueryLista;
begin
  DMProdSubGrupo.fdqryLISTA_SUB_GRUPO.Close;
  if (DMProdSubGrupo.fdtrnsProdSubGrupo.Active) then
    DMProdSubGrupo.fdtrnsProdSubGrupo.Commit;
end;

procedure AbrirQueryPesquisa(pGrupo: integer);
begin
  DMProdSubGrupo.fdqryPESQUISA_SUB_GRUPO.Close;
  DMProdSubGrupo.fdqryPESQUISA_SUB_GRUPO.ParamByName('psgr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMProdSubGrupo.fdqryPESQUISA_SUB_GRUPO.ParamByName('psgr_grupo').AsInteger := pGrupo;
  DMProdSubGrupo.fdqryPESQUISA_SUB_GRUPO.Open();
end;

procedure FecharQueryPesquisa;
begin
  DMProdSubGrupo.fdqryPESQUISA_SUB_GRUPO.Close;
  if (DMProdSubGrupo.fdtrnsProdSubGrupo.Active) then
    DMProdSubGrupo.fdtrnsProdSubGrupo.Commit;
end;

procedure FiltrarQuery(pCampo, pValor: String; TodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMProdSubGrupo.fdqryLISTA_SUB_GRUPO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMProdSubGrupo.fdqryLISTA_SUB_GRUPO);
  DMProdSubGrupo.fdqryLISTA_SUB_GRUPO.SQL.Clear;
  DMProdSubGrupo.fdqryLISTA_SUB_GRUPO.SQL.Add(SqlPadrao);
  DMProdSubGrupo.fdqryLISTA_SUB_GRUPO.SQL.Add(' where ( tb_prod_sub_grupo.psgr_empresa = '+IntToStr(TGlobal.GetInstance.EmpId)+' )');
  if (pValor <> EmptyStr) then
  begin
    DMProdSubGrupo.fdqryLISTA_SUB_GRUPO.SQL.Add(' and (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(TodaParte, '%'+pValor, pValor))+ '%')+')');
  end;
  DMProdSubGrupo.fdqryLISTA_SUB_GRUPO.SQL.Add(' order by tb_prod_grupo.pgru_id desc');
  DMProdSubGrupo.fdqryLISTA_SUB_GRUPO.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  UClassProdGrupo.AbrirQueryLista;
  DMProdSubGrupo.fdqryTB_SUB_GRUPO.Close;
  DMProdSubGrupo.fdqryTB_SUB_GRUPO.ParamByName('psgr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMProdSubGrupo.fdqryTB_SUB_GRUPO.ParamByName('psgr_id').AsInteger := pAbertura.pInteger01;
  DMProdSubGrupo.fdqryTB_SUB_GRUPO.Open;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vSubGrupoID, vSubGrupoNome: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vSubGrupoID := DMProdSubGrupo.fdqryTB_SUB_GRUPOPSGR_ID.AsString;
    vSubGrupoNome := DMProdSubGrupo.fdqryTB_SUB_GRUPOPSGR_DESCRICAO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMProdSubGrupo.fdqryTB_SUB_GRUPO.State in [dsEdit, dsInsert]) then
        DMProdSubGrupo.fdqryTB_SUB_GRUPO.Post;

      // Exportar grupo para empresas que herdam dessa
      if (Acao = 'I') or (Acao = 'A') then
        UClassProdSubGrupo.ExportarSubGrupoEmpresasHeranca();
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir grupo das Empresas que herdam dessa
      UClassProdSubGrupo.ExcluirSubGrupoEmpresaHeranca();
      DMProdSubGrupo.fdqryTB_SUB_GRUPO.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMProdSubGrupo.fdqryTB_SUB_GRUPO;
      UClassAuditoria.AuditarQuery('TB_PROD_SUB_GRUPO', 'SUB GRUPOS DE PRODUTOS', vSubGrupoID, vSubGrupoNome, Acao, getNow, QryAnterior, QryNovo, DMProdSubGrupo.fdtrnsProdSubGrupo, TGlobal.GetInstance.UsuId);
    end;
    if (DMProdSubGrupo.fdtrnsProdSubGrupo.Active) then
      DMProdSubGrupo.fdtrnsProdSubGrupo.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMProdSubGrupo.fdqryTB_SUB_GRUPO.State in [dsEdit, dsInsert]) then
      DMProdSubGrupo.fdqryTB_SUB_GRUPO.Cancel;
    if (DMProdSubGrupo.fdtrnsProdSubGrupo.Active) then
      DMProdSubGrupo.fdtrnsProdSubGrupo.Rollback;
  end;
  DMProdSubGrupo.fdqryTB_SUB_GRUPO.Close;
  UClassProdGrupo.FecharQueryLista;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMProdSubGrupo.fdtrnsProdSubGrupo.StartTransaction;
  DMProdSubGrupo.fdqryTB_SUB_GRUPO.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMProdSubGrupo.fdqryTB_SUB_GRUPO.Insert;

    // 3 - Buscar o ultimo sequencial
    DMProdSubGrupo.fdqryTB_SUB_GRUPOPSGR_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMProdSubGrupo.fdqryTB_SUB_GRUPOPSGR_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_PROD_SUB_GRUPO');

    // 4 - Preecher os campos chave

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMProdSubGrupo.fdqryTB_SUB_GRUPO.Edit;

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMProdSubGrupo.fdtrnsProdSubGrupo;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMProdSubGrupo.fdqryTB_SUB_GRUPO.SQL.Text;
    QryAnterior.ParamByName('psgr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('psgr_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

function RetornaDadosSubGrupo(pSubGrupo: Integer; pNomeSubGrupo: string = ''): TProdSubGrupo;
var
  Query: TFDQuery;
  vSubGrupo: TProdSubGrupo;
begin
  vSubGrupo := TProdSubGrupo.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProdSubGrupo.fdtrnsProdSubGrupo;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                   ');
    Query.SQL.Add('    tb_prod_sub_grupo.psgr_id,                            ');
    Query.SQL.Add('    tb_prod_sub_grupo.psgr_descricao                      ');
    Query.SQL.Add('from tb_prod_sub_grupo                                    ');
    Query.SQL.Add('where                                                     ');
    Query.SQL.Add('      (tb_prod_sub_grupo.psgr_empresa  = :psgr_empresa)   ');

    if not(pSubGrupo > 0) then
    begin
      Query.SQL.Add('   and (tb_prod_sub_grupo.psgr_descricao = :psgr_descricao)             ');
      Query.ParamByName('psgr_descricao').AsString := pNomeSubGrupo;
    end
    else
    begin
      Query.SQL.Add('   and (tb_prod_sub_grupo.psgr_id = :psgr_id)             ');
      Query.ParamByName('psgr_id').AsInteger      := pSubGrupo;
    end;

    Query.ParamByName('psgr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vSubGrupo.PSubGrupId := Query.FieldByName('psgr_id').AsInteger;
      vSubGrupo.PSubGrupoNome := Query.FieldByName('psgr_descricao').AsString;
    end
    else
      vSubGrupo.PSubGrupId := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vSubGrupo;
end;

procedure ExportarSubGrupoEmpresasHeranca();
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProdGrupo.fdtrnsProdGrupo;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' update or insert into TB_PROD_SUB_GRUPO (PSGR_EMPRESA, PSGR_ID, PSGR_DESCRICAO, PSGR_GRUPO)     ');
    Query.SQL.Add('                                  values (:PSGR_EMPRESA, :PSGR_ID, :PSGR_DESCRICAO, :PSGR_GRUPO) ');
    Query.SQL.Add(' matching (PSGR_EMPRESA, PSGR_ID)                                                                ');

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
        UClassExportarCadastro.ExportarCadastro(Query, DMProdSubGrupo.fdqryTB_SUB_GRUPO, 'PSGR_EMPRESA', DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_EMPRESA.AsInteger);
      DMEmpresa.fdqryEMPRESAS_HERANCA.Next;
    end;
  finally
    FreeAndNil(Query);
  end;
end;

procedure ExcluirSubGrupoEmpresaHeranca();
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProdGrupo.fdtrnsProdGrupo;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' delete from TB_PROD_SUB_GRUPO         ');
    Query.SQL.Add(' where (PSGR_EMPRESA = :empresa) and   ');
    Query.SQL.Add('       (PSGR_ID = :codigo)             ');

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
        UClassExportarCadastro.ExcluirCadastro(Query, DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_EMPRESA.AsInteger, DMProdSubGrupo.fdqryTB_SUB_GRUPOPSGR_ID.AsInteger);
      DMEmpresa.fdqryEMPRESAS_HERANCA.Next;
    end;
    UClassEmpresa.FecharQueryEmpresaHeranca();
  finally
    FreeAndNil(Query);
  end;
end;

end.
