unit UClassCostureiro;

interface

uses UClassGlobal, DB, FireDAC.Comp.Client, UDMBase, SysUtils;

Type
  TCostureiro = Class
  Protected
    FPCost_empresa : Integer;
    FPCost_Id      : Integer;
    FPCost_Nome    : string;

  Published
    property PCost_empresa : Integer read FPCost_empresa write FPCost_empresa;
    property PCost_Id : Integer read FPCost_Id write FPCost_Id;
    property PCost_Nome : string read FPCost_Nome write FPCost_Nome;
  End;

  procedure AbrirQueryLista();
  procedure AbrirQueryPesquisa();
  procedure FecharQueryLista();
  procedure FecharQueryPesquisa();
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  function RetornaDadosMarca(pCostureiro: Integer): TCostureiro;
  function RetornarQueryPesquisa(): TFDQuery;
  procedure ExportarMarcaEmpresasHeranca();
  procedure ExcluirMarcaEmpresaHeranca();

  var
    QryAnterior, QryNovo: TFDQuery;

implementation

uses UDMCostureiro, UClassAuditoria, UClassEmpresa, UDMEmpresa; //, UClassExportarCadastro;

procedure AbrirQueryLista;
begin
  DMCostureiro.fdqryLISTA_COSTUREIRO.Close;
  DMCostureiro.fdqryLISTA_COSTUREIRO.ParamByName('cost_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCostureiro.fdqryLISTA_COSTUREIRO.Open();
end;

procedure AbrirQueryPesquisa;
begin
  DMCostureiro.fdqryPESQUISA_COSTUREIRO.Close;
  DMCostureiro.fdqryPESQUISA_COSTUREIRO.ParamByName('cost_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCostureiro.fdqryPESQUISA_COSTUREIRO.Open();
end;

procedure FecharQueryLista;
begin
  DMCostureiro.fdqryLISTA_COSTUREIRO.Close;
  if (DMCostureiro.fdqryLISTA_COSTUREIRO.Active) then
    DMCostureiro.fdtransCostureiro.Commit;
end;

procedure FecharQueryPesquisa;
begin
  DMCostureiro.fdqryPESQUISA_COSTUREIRO.Close;
  if (DMCostureiro.fdqryPESQUISA_COSTUREIRO.Active) then
    DMCostureiro.fdtransCostureiro.Commit;
end;

function RetornarQueryPesquisa(): TFDQuery;
begin
  DMCostureiro.fdqryPESQUISA_COSTUREIRO.ParamByName('cost_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  Result :=  DMCostureiro.fdqryPESQUISA_COSTUREIRO;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vCasID, vCasNome: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vCasID := DMCostureiro.fdqryTB_COSTUREIROCOST_ID.AsString;
    vCasNome := DMCostureiro.fdqryTB_COSTUREIROCOST_NOME.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMCostureiro.fdqryTB_COSTUREIRO.State in [dsEdit, dsInsert]) then
          DMCostureiro.fdqryTB_COSTUREIRO.Post;

      // Exportar grupo para empresas que herdam dessa
      if (Acao = 'I') or (Acao = 'A') then
        UClassCostureiro.ExportarMarcaEmpresasHeranca();
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir grupo das Empresas que herdam dessa
      UClassCostureiro.ExcluirMarcaEmpresaHeranca();
      DMCostureiro.fdqryTB_COSTUREIRO.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMCostureiro.fdqryTB_COSTUREIRO;
      UClassAuditoria.AuditarQuery('TB_COSTUREIRO', 'COSTUREIRO', vCasID, vCasNome, Acao, getNow, QryAnterior, QryNovo, DMCostureiro.fdtransCostureiro, TGlobal.GetInstance.UsuId);
    end;
    if (DMCostureiro.fdtransCostureiro.Active) then
      DMCostureiro.fdtransCostureiro.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMCostureiro.fdqryTB_COSTUREIRO.State in [dsEdit]) then
      DMCostureiro.fdqryTB_COSTUREIRO.Cancel;
    if (DMCostureiro.fdtransCostureiro.Active) then
      DMCostureiro.fdtransCostureiro.Rollback;
  end;
  DMCostureiro.fdqryTB_COSTUREIRO.Close;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMCostureiro.fdqryLISTA_COSTUREIRO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMCostureiro.fdqryLISTA_COSTUREIRO);
  DMCostureiro.fdqryLISTA_COSTUREIRO.SQL.Clear;
  DMCostureiro.fdqryLISTA_COSTUREIRO.SQL.Add(SqlPadrao);
  DMCostureiro.fdqryLISTA_COSTUREIRO.SQL.Add(' where ( tb_costureiro.cost_empresa = '+IntToStr(TGlobal.GetInstance.EmpId)+' )');
  if (pValor <> EmptyStr) then
    DMCostureiro.fdqryLISTA_COSTUREIRO.SQL.Add(' and (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');
  DMCostureiro.fdqryLISTA_COSTUREIRO.SQL.Add(' order by tb_costureiro.cost_id desc');
  DMCostureiro.fdqryLISTA_COSTUREIRO.Open();
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMCostureiro.fdtransCostureiro.StartTransaction;
  DMCostureiro.fdqryTB_COSTUREIRO.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMCostureiro.fdqryTB_COSTUREIRO.Insert;

    // 3 - Buscar o ultimo sequencial
    DMCostureiro.fdqryTB_COSTUREIROCOST_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMCostureiro.fdqryTB_COSTUREIROCOST_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_COSTUREIRO');

    // 4 - Preecher os campos chave

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMCostureiro.fdtransCostureiro;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMCostureiro.fdqryTB_COSTUREIRO.SQL.Text;
    QryAnterior.ParamByName('cost_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('cost_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

    // 2 - Colocar o dataset em modo de edição
    DMCostureiro.fdqryTB_COSTUREIRO.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMCostureiro.fdqryTB_COSTUREIRO.Close;
  DMCostureiro.fdqryTB_COSTUREIRO.ParamByName('cost_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCostureiro.fdqryTB_COSTUREIRO.ParamByName('cost_id').AsInteger := pAbertura.pInteger01;
  DMCostureiro.fdqryTB_COSTUREIRO.Open;
end;

function RetornaDadosMarca(pCostureiro: Integer): TCostureiro;
var
  Query: TFDQuery;
  vCostureiro: TCostureiro;
begin
  vCostureiro := TCostureiro.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCostureiro.fdtransCostureiro;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                             ');
    Query.SQL.Add('    tb_costureiro.cost_id,                          ');
    Query.SQL.Add('    tb_costureiro.cost_nome                         ');
    Query.SQL.Add('from tb_costureiro                                  ');
    Query.SQL.Add('where                                               ');
    Query.SQL.Add('      (tb_costureiro.cost_empresa  = :cost_empresa) ');
    Query.SQL.Add('   and (tb_costureiro.cost_id = :cost_id)           ');
    Query.ParamByName('cost_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('cost_id').AsInteger      := pCostureiro;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vCostureiro.PCost_Id := Query.FieldByName('cost_id').AsInteger;
      vCostureiro.PCost_Nome := Query.FieldByName('cost_nome').AsString;
    end
    else
      vCostureiro.PCost_Id := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vCostureiro;
end;

procedure ExportarMarcaEmpresasHeranca();
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCostureiro.fdtransCostureiro;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' update or insert into TB_COSTUREIRO (COST_EMPRESA, COST_ID, COST_NOME) ');
    Query.SQL.Add('  values (:COST_EMPRESA, :COST_ID, :COST_NOME)                          ');
    Query.SQL.Add('  matching (COST_EMPRESA, COST_ID)                                      ');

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
        //UClassExportarCadastro.ExportarCadastro(Query, DMCostureiro.fdqryTB_COSTUREIRO, 'COST_EMPRESA', DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_EMPRESA.AsInteger);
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
    Query.Transaction := DMCostureiro.fdtransCostureiro;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' delete from TB_COSTUREIRO             ');
    Query.SQL.Add(' where (COST_EMPRESA = :empresa) and   ');
    Query.SQL.Add('       (COST_ID = :codigo)             ');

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
        //UClassExportarCadastro.ExcluirCadastro(Query, DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_EMPRESA.AsInteger, DMCostureiro.fdqryTB_COSTUREIROCOST_ID.AsInteger);
      DMEmpresa.fdqryEMPRESAS_HERANCA.Next;
    end;
    UClassEmpresa.FecharQueryEmpresaHeranca();
  finally
    FreeAndNil(Query);
  end;
end;

end.
