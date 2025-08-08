unit UClassClienteRede;

interface

uses UClassGlobal, UDMClienteRede, DB, FireDAC.Comp.Client, UDMBase, SysUtils, System.Classes;

Type
  TClienteRede = Class
  Protected
    FCRedId: Integer;
    FCRedDescricao: string;

  Published
    property CRedId : Integer read FCRedId write FCRedId;
    property CRedDescricao : string read FCRedDescricao write FCRedDescricao;
  End;

  procedure AbrirQuery(pAbertura: TParametro);
  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure FinalizarCadastro(Botao, Acao: string);
  function RetornaQueryPesquisa : TFDQuery;
  procedure FecharQueryPesquisa;

  // Exportar
  procedure ExportarRedeClienteEmpresasHeranca();
  procedure ExcluirRedeClienteEmpresaHeranca();

  //Pesquisa
  function RetornaDadosRedeCliente(pGrupo: Integer): TClienteRede;

  var
    // Querys para Lançar a Auditoria
    QryAnterior, QryNovo: TFDQuery;

implementation

uses UClassAuditoria, UClassEmpresa, UDMEmpresa, UClassExportarCadastro;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMClienteRede.fdqryTB_CLIENTE_REDE.Close;
  DMClienteRede.fdqryTB_CLIENTE_REDE.ParamByName('clir_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMClienteRede.fdqryTB_CLIENTE_REDE.ParamByName('clir_id').AsInteger := pAbertura.pInteger01;
  DMClienteRede.fdqryTB_CLIENTE_REDE.Open;
end;

procedure AbrirQueryLista;
begin
  DMClienteRede.fdqryLISTA_CLIENTE_REDE.ParamByName('clir_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMClienteRede.fdqryLISTA_CLIENTE_REDE.Open();
end;

procedure FecharQueryLista;
begin
  DMClienteRede.fdqryLISTA_CLIENTE_REDE.Close;
  if (DMClienteRede.fdtrnsClienteRede.Active) then
    DMClienteRede.fdtrnsClienteRede.Commit;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMClienteRede.fdqryLISTA_CLIENTE_REDE.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMClienteRede.fdqryLISTA_CLIENTE_REDE);
  DMClienteRede.fdqryLISTA_CLIENTE_REDE.SQL.Clear;
  DMClienteRede.fdqryLISTA_CLIENTE_REDE.SQL.Add(SqlPadrao);
  DMClienteRede.fdqryLISTA_CLIENTE_REDE.SQL.Add(' where ( tb_cliente_rede.clir_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) +' )');
  if (pValor <> EmptyStr) then
    DMClienteRede.fdqryLISTA_CLIENTE_REDE.SQL.Add(' and (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');
  DMClienteRede.fdqryLISTA_CLIENTE_REDE.SQL.Add(' order by tb_cliente_rede.clir_id desc ');
  DMClienteRede.fdqryLISTA_CLIENTE_REDE.Open();
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMClienteRede.fdtrnsClienteRede.StartTransaction;
  DMClienteRede.fdqryTB_CLIENTE_REDE.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMClienteRede.fdqryTB_CLIENTE_REDE.Insert;

    // 3 - Buscar o ultimo sequencial
    DMClienteRede.fdqryTB_CLIENTE_REDEclir_empresa.AsInteger := TGlobal.GetInstance.EmpId;
    DMClienteRede.fdqryTB_CLIENTE_REDEclir_id.AsInteger := TGlobal.GetInstance.proximoID('TB_CLIENTE_REDE');
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMClienteRede.fdqryTB_CLIENTE_REDE.Edit;

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMClienteRede.fdtrnsClienteRede;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMClienteRede.fdqryTB_CLIENTE_REDE.SQL.Text;
    QryAnterior.ParamByName('clir_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('clir_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vCliGrupoID, vCliGrupoDes: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vCliGrupoID  := DMClienteRede.fdqryTB_CLIENTE_REDEclir_id.AsString;
    vCliGrupoDes := DMClienteRede.fdqryTB_CLIENTE_REDECLIR_DESCRICAO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMClienteRede.fdqryTB_CLIENTE_REDE.State in [dsEdit, dsInsert]) then
        DMClienteRede.fdqryTB_CLIENTE_REDE.Post;

      // Exportar grupo cliente para empresas que herdam dessa
      if (Acao = 'I') or (Acao = 'A') then
        UClassClienteRede.ExportarRedeClienteEmpresasHeranca();
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir grupo cliente das Empresas que herdam dessa
      UClassClienteRede.ExcluirRedeClienteEmpresaHeranca();
      DMClienteRede.fdqryLISTA_CLIENTE_REDE.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMClienteRede.fdqryTB_CLIENTE_REDE;
      UClassAuditoria.AuditarQuery('TB_CLIENTE_REDE', 'REDES DE CLIENTES', vCliGrupoID, vCliGrupoDes, Acao, getNow, QryAnterior, QryNovo, DMClienteRede.fdtrnsClienteRede, TGlobal.GetInstance.UsuId);
    end;
    if (DMClienteRede.fdtrnsClienteRede.Active) then
      DMClienteRede.fdtrnsClienteRede.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMClienteRede.fdqryTB_CLIENTE_REDE.State in [dsEdit, dsInsert]) then
      DMClienteRede.fdqryTB_CLIENTE_REDE.Cancel;
    if (DMClienteRede.fdtrnsClienteRede.Active) then
      DMClienteRede.fdtrnsClienteRede.Rollback;
  end;
  DMClienteRede.fdqryTB_CLIENTE_REDE.Close;
end;

function RetornaQueryPesquisa : TFDQuery;
begin
  DMClienteRede.fdqryPESQUISA_REDE_CLIENTE.Close;
  DMClienteRede.fdqryPESQUISA_REDE_CLIENTE.ParamByName('clir_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  Result := DMClienteRede.fdqryPESQUISA_REDE_CLIENTE;
end;

procedure FecharQueryPesquisa;
begin
  DMClienteRede.fdqryPESQUISA_REDE_CLIENTE.Close;
end;

procedure ExportarRedeClienteEmpresasHeranca();
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMClienteRede.fdtrnsClienteRede;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update or insert into tb_cliente_rede (clir_empresa, clir_id, CLIR_DESCRICAO)   ');
    Query.SQL.Add('                             values (:clir_empresa, :clir_id, :CLIR_DESCRICAO) ');
    Query.SQL.Add(' matching (clir_empresa, clir_id)                                              ');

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
        UClassExportarCadastro.ExportarCadastro(Query, DMClienteRede.fdqryTB_CLIENTE_REDE, 'clir_empresa', DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_EMPRESA.AsInteger);
      DMEmpresa.fdqryEMPRESAS_HERANCA.Next;
    end;
  finally
    FreeAndNil(Query);
  end;
end;

procedure ExcluirRedeClienteEmpresaHeranca();
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMClienteRede.fdtrnsClienteRede;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' delete from tb_cliente_rede               ');
    Query.SQL.Add(' where (clir_empresa = :empresa) and   ');
    Query.SQL.Add('       (clir_id = :codigo)             ');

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
        UClassExportarCadastro.ExcluirCadastro(Query, DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_EMPRESA.AsInteger, DMClienteRede.fdqryTB_CLIENTE_REDEclir_id.AsInteger);
      DMEmpresa.fdqryEMPRESAS_HERANCA.Next;
    end;
    UClassEmpresa.FecharQueryEmpresaHeranca();
  finally
    FreeAndNil(Query);
  end;
end;

function RetornaDadosRedeCliente(pGrupo: Integer): TClienteRede;
var
  Query: TFDQuery;
  vRede: TClienteRede;
begin
  vRede := TClienteRede.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMClienteRede.fdtrnsClienteRede;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                   ');
    Query.SQL.Add('    tb_cliente_rede.clir_id,                             ');
    Query.SQL.Add('    tb_cliente_rede.clir_descricao                       ');
    Query.SQL.Add('from tb_cliente_rede                                     ');
    Query.SQL.Add('where                                                     ');
    Query.SQL.Add('      (tb_cliente_rede.clir_empresa  = :clir_empresa)    ');
    Query.SQL.Add('   and (tb_cliente_rede.clir_id = :clir_id)              ');
    Query.ParamByName('clir_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('clir_id').AsInteger      := pGrupo;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vRede.FCRedId        := Query.FieldByName('clir_id').AsInteger;
      vRede.FCRedDescricao := Query.FieldByName('clir_descricao').AsString;
    end
    else
      vRede.FCRedId        := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vRede;
end;

end.
