unit UClassCascalho;

interface

uses UClassGlobal, UDMCascalho, DB, FireDAC.Comp.Client, UDMBase, SysUtils;

Type
  TCascalho = Class
  Protected
    //FPCas_empresa: Integer;
    FPCas_Id: Integer;
    FPCas_descricao: string;
    //FPCas_status: string;

  Published
    property PCas_Id : Integer read FPCas_Id write FPCas_Id;
    property PCas_descricao : string read FPCas_descricao write FPCas_descricao;

  End;

  procedure AbrirQueryLista();
  procedure AbrirQueryPesquisa();
  procedure FecharQueryLista();
  procedure FecharQueryPesquisa();
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  function RetornaDadosMarca(pCascalho: Integer): TCascalho;

  procedure ExportarMarcaEmpresasHeranca();
  procedure ExcluirMarcaEmpresaHeranca();
  var
    QryAnterior, QryNovo: TFDQuery;

implementation

uses UClassAuditoria, UClassEmpresa, UDMEmpresa, UClassExportarCadastro;

procedure AbrirQueryLista;
begin
  DMCascalho.fdqryLISTA_CASCALHO.Close;
  DMCascalho.fdqryLISTA_CASCALHO.ParamByName('cas_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCascalho.fdqryLISTA_CASCALHO.Open();
end;

procedure AbrirQueryPesquisa;
begin
  DMCascalho.fdqryPESQUISA_CASCALHO.Close;
  DMCascalho.fdqryPESQUISA_CASCALHO.ParamByName('cas_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCascalho.fdqryPESQUISA_CASCALHO.Open();
end;

procedure FecharQueryLista;
begin
  DMCascalho.fdqryLISTA_CASCALHO.Close;
  if (DMCascalho.fdqryLISTA_CASCALHO.Active) then
    DMCascalho.fdtrnsCascalho.Commit;
end;

procedure FecharQueryPesquisa;
begin
  DMCascalho.fdqryPesquisa_CASCALHO.Close;
  if (DMCascalho.fdqryPesquisa_CASCALHO.Active) then
    DMCascalho.fdtrnsCascalho.Commit;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vCasID, vCasNome: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vCasID := DMCascalho.fdqryTB_CASCALHOCAS_CASCALHO_ID.AsString;
    vCasNome := DMCascalho.fdqryTB_CASCALHOCAS_DESCRICAO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMCascalho.fdqryTB_CASCALHO.State in [dsEdit, dsInsert]) then
          DMCascalho.fdqryTB_CASCALHO.Post;

      // Exportar grupo para empresas que herdam dessa
      if (Acao = 'I') or (Acao = 'A') then
        UClassCascalho.ExportarMarcaEmpresasHeranca();
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir grupo das Empresas que herdam dessa
      UClassCascalho.ExcluirMarcaEmpresaHeranca();
      DMCascalho.fdqryTB_CASCALHO.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMCascalho.fdqryTB_CASCALHO;
      UClassAuditoria.AuditarQuery('TB_CASCALHO', 'CASCALHO', vCasID, vCasNome, Acao, getNow, QryAnterior, QryNovo, DMCascalho.fdtrnsCascalho, TGlobal.GetInstance.UsuId);
    end;
    if (DMCascalho.fdtrnsCascalho.Active) then
      DMCascalho.fdtrnsCascalho.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMCascalho.fdqryTB_CASCALHO.State in [dsEdit]) then
      DMCascalho.fdqryTB_CASCALHO.Cancel;
    if (DMCascalho.fdtrnsCascalho.Active) then
      DMCascalho.fdtrnsCascalho.Rollback;
  end;
  DMCascalho.fdqryTB_CASCALHO.Close;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMCascalho.fdqryLISTA_CASCALHO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMCascalho.fdqryLISTA_CASCALHO);
  DMCascalho.fdqryLISTA_CASCALHO.SQL.Clear;
  DMCascalho.fdqryLISTA_CASCALHO.SQL.Add(SqlPadrao);
  DMCascalho.fdqryLISTA_CASCALHO.SQL.Add(' where ( tb_cascalho.cas_empresa = '+IntToStr(TGlobal.GetInstance.EmpId)+' )');
  if (pValor <> EmptyStr) then
    DMCascalho.fdqryLISTA_CASCALHO.SQL.Add(' and (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');
  DMCascalho.fdqryLISTA_CASCALHO.SQL.Add(' order by tb_cascalho.cas_cascalho_id desc');
  DMCascalho.fdqryLISTA_CASCALHO.Open();
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMCascalho.fdtrnsCascalho.StartTransaction;
  DMCascalho.fdqryTB_CASCALHO.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMCascalho.fdqryTB_CASCALHO.Insert;

    // 3 - Buscar o ultimo sequencial
    DMCascalho.fdqryTB_CASCALHOCAS_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMCascalho.fdqryTB_CASCALHOCAS_CASCALHO_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_CASCALHO');

    // 4 - Preecher os campos chave

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMCascalho.fdtrnsCascalho;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMCascalho.fdqryTB_CASCALHO.SQL.Text;
    QryAnterior.ParamByName('cas_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('cas_cascalho_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

    // 2 - Colocar o dataset em modo de edição
    DMCascalho.fdqryTB_CASCALHO.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMCascalho.fdqryTB_CASCALHO.Close;
  DMCascalho.fdqryTB_CASCALHO.ParamByName('cas_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCascalho.fdqryTB_CASCALHO.ParamByName('cas_cascalho_id').AsInteger := pAbertura.pInteger01;
  DMCascalho.fdqryTB_CASCALHO.Open;
end;

function RetornaDadosMarca(pCascalho: Integer): TCascalho;
var
  Query: TFDQuery;
  vCascalho: TCascalho;
begin
  vCascalho := TCascalho.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCascalho.fdtrnsCascalho;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                   ');
    Query.SQL.Add('    tb_cascalho.cas_cascalho_id,                          ');
    Query.SQL.Add('    tb_cascalho.cas_descricao                             ');
    Query.SQL.Add('from tb_cascalho                                          ');
    Query.SQL.Add('where                                                     ');
    Query.SQL.Add('      (tb_cascalho.cas_empresa  = :cas_empresa)           ');
    Query.SQL.Add('   and (tb_cascalho.cas_cascalho_id = :cas_cascalho_id)   ');
    Query.ParamByName('cas_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('cas_cascalho_id').AsInteger      := pCascalho;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vCascalho.PCas_Id := Query.FieldByName('cas_cascalho_id').AsInteger;
      vCascalho.PCas_descricao := Query.FieldByName('cas_descricao').AsString;
    end
    else
      vCascalho.PCas_Id := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vCascalho;
end;

procedure ExportarMarcaEmpresasHeranca();
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCascalho.fdtrnsCascalho;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' update or insert into TB_CASCALHO (CAS_EMPRESA, CAS_CASCALHO_ID, CAS_DESCRICAO) ');
    Query.SQL.Add('  values (:CAS_EMPRESA, :CAS_CASCALHO_ID, :CAS_DESCRICAO)                          ');
    Query.SQL.Add('  matching (CAS_EMPRESA, CAS_CASCALHO_ID)                                           ');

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
        UClassExportarCadastro.ExportarCadastro(Query, DMCascalho.fdqryTB_CASCALHO, 'CAS_EMPRESA', DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_EMPRESA.AsInteger);
      DMEmpresa.fdqryEMPRESAS_HERANCA.Next;
    end;
  finally
    FreeAndNil(Query);
  end;
end;

procedure ExcluirMarcaEmpresaHeranca();
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCascalho.fdtrnsCascalho;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' delete from TB_CASCALHO         ');
    Query.SQL.Add(' where (CAS_EMPRESA = :empresa) and   ');
    Query.SQL.Add('       (CAS_CASCALHO_ID = :codigo)             ');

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
        UClassExportarCadastro.ExcluirCadastro(Query, DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_EMPRESA.AsInteger, DMCascalho.fdqryTB_CASCALHOCAS_CASCALHO_ID.AsInteger);
      DMEmpresa.fdqryEMPRESAS_HERANCA.Next;
    end;
    UClassEmpresa.FecharQueryEmpresaHeranca();
  finally
    FreeAndNil(Query);
  end;
end;



end.
