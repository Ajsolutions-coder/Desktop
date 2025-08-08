unit UClassTipoServico;

interface

uses UClassGlobal, UDMTipoServico, DB, FireDAC.Comp.Client, UDMBase, SysUtils;

Type
  TTipoServico = Class
  Protected
    FTpsID: Integer;
    FTpsDescricao: string;

  Published
    property TpsID : Integer read FTpsID write FTpsID;
    property TpsDescricao : string read FTpsDescricao write FTpsDescricao;
  End;
  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  function RetornaDadosTipoServico(pTipoServico: Integer): TTipoServico;
  function RetornarQueryPesquisa (): TFDQuery;
  procedure FecharQueryPesquisa;

  procedure ExportarMarcaEmpresasHeranca();
  procedure ExcluirMarcaEmpresaHeranca();
  var
    QryAnterior, QryNovo: TFDQuery;

implementation

uses UClassAuditoria, UClassEmpresa, UDMEmpresa, UClassExportarCadastro;

procedure AbrirQueryLista;
begin
  DMTipoServico.fdqryLISTA_TIPO_SERVICO.Close;
  DMTipoServico.fdqryLISTA_TIPO_SERVICO.ParamByName('tps_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMTipoServico.fdqryLISTA_TIPO_SERVICO.Open();
end;

procedure FecharQueryLista;
begin
  DMTipoServico.fdqryLISTA_TIPO_SERVICO.Close;
  if (DMTipoServico.fdtrnsTipoServico.Active) then
    DMTipoServico.fdtrnsTipoServico.Commit;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMTipoServico.fdqryLISTA_TIPO_SERVICO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMTipoServico.fdqryLISTA_TIPO_SERVICO);
  DMTipoServico.fdqryLISTA_TIPO_SERVICO.SQL.Clear;
  DMTipoServico.fdqryLISTA_TIPO_SERVICO.SQL.Add(SqlPadrao);
  DMTipoServico.fdqryLISTA_TIPO_SERVICO.SQL.Add(' where ( tb_tipo_servico.tps_empresa = '+IntToStr(TGlobal.GetInstance.EmpId)+' )');
  if (pValor <> EmptyStr) then
    DMTipoServico.fdqryLISTA_TIPO_SERVICO.SQL.Add(' and (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');
  DMTipoServico.fdqryLISTA_TIPO_SERVICO.SQL.Add(' order by tb_tipo_servico.tps_id desc');
  DMTipoServico.fdqryLISTA_TIPO_SERVICO.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMTipoServico.fdqryTB_TIPO_SERVICO.Close;
  DMTipoServico.fdqryTB_TIPO_SERVICO.ParamByName('tps_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMTipoServico.fdqryTB_TIPO_SERVICO.ParamByName('tps_id').AsInteger := pAbertura.pInteger01;
  DMTipoServico.fdqryTB_TIPO_SERVICO.Open;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vMarcaID, vMarcaNome: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vMarcaID := DMTipoServico.fdqryTB_TIPO_SERVICOTPS_ID.AsString;
    vMarcaNome := DMTipoServico.fdqryTB_TIPO_SERVICOTPS_DESCRICAO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMTipoServico.fdqryTB_TIPO_SERVICO.State in [dsEdit, dsInsert]) then
        DMTipoServico.fdqryTB_TIPO_SERVICO.Post;

      // Exportar para empresas que herdam dessa
      if (Acao = 'I') or (Acao = 'A') then
        UClassTipoServico.ExportarMarcaEmpresasHeranca();
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir grupo das Empresas que herdam dessa
      UClassTipoServico.ExcluirMarcaEmpresaHeranca();
      DMTipoServico.fdqryTB_TIPO_SERVICO.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMTipoServico.fdqryTB_TIPO_SERVICO;
      UClassAuditoria.AuditarQuery('TB_TIPO_SERVICO', 'TIPOS DE SERVIÇO', vMarcaID, vMarcaNome, Acao, getNow, QryAnterior, QryNovo, DMTipoServico.fdtrnsTipoServico, TGlobal.GetInstance.UsuId);
    end;
    if (DMTipoServico.fdtrnsTipoServico.Active) then
      DMTipoServico.fdtrnsTipoServico.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMTipoServico.fdqryTB_TIPO_SERVICO.State in [dsEdit]) then
      DMTipoServico.fdqryTB_TIPO_SERVICO.Cancel;
    if (DMTipoServico.fdtrnsTipoServico.Active) then
      DMTipoServico.fdtrnsTipoServico.Rollback;
  end;
  DMTipoServico.fdqryTB_TIPO_SERVICO.Close;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMTipoServico.fdtrnsTipoServico.StartTransaction;
  DMTipoServico.fdqryTB_TIPO_SERVICO.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMTipoServico.fdqryTB_TIPO_SERVICO.Insert;

    // 3 - Buscar o ultimo sequencial
    DMTipoServico.fdqryTB_TIPO_SERVICOTPS_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMTipoServico.fdqryTB_TIPO_SERVICOTPS_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_TIPO_SERVICO');

    // 4 - Preecher os campos chave

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMTipoServico.fdtrnsTipoServico;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMTipoServico.fdqryTB_TIPO_SERVICO.SQL.Text;
    QryAnterior.ParamByName('tps_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('tps_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

    // 2 - Colocar o dataset em modo de edição
    DMTipoServico.fdqryTB_TIPO_SERVICO.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

function RetornaDadosTipoServico(pTipoServico: Integer): TTipoServico;
var
  Query: TFDQuery;
  vTipoServico: TTipoServico;
begin
  vTipoServico := TTipoServico.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMTipoServico.fdtrnsTipoServico;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                     ');
    Query.SQL.Add('    tb_tipo_servico.tps_id,                                 ');
    Query.SQL.Add('    tb_tipo_servico.tps_descricao                           ');
    Query.SQL.Add('from tb_tipo_servico                                        ');
    Query.SQL.Add('where                                                       ');
    Query.SQL.Add('      (tb_tipo_servico.tps_empresa  = :tps_empresa)         ');
    Query.SQL.Add('   and (tb_tipo_servico.tps_id = :tps_id)                   ');
    Query.ParamByName('tps_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('tps_id').AsInteger      := pTipoServico;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vTipoServico.TpsID := Query.FieldByName('tps_id').AsInteger;
      vTipoServico.TpsDescricao := Query.FieldByName('tps_descricao').AsString;
    end
    else
      vTipoServico.TpsID := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vTipoServico;
end;

function RetornarQueryPesquisa (): TFDQuery;
begin
  DMTipoServico.fdqryPESQUISA_TIPO_SERVICO.Close;
  DMTipoServico.fdqryPESQUISA_TIPO_SERVICO.ParamByName('tps_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  result :=  DMTipoServico.fdqryPESQUISA_TIPO_SERVICO;
end;

procedure FecharQueryPesquisa;
begin
  DMTipoServico.fdqryPESQUISA_TIPO_SERVICO.Close;
end;

procedure ExportarMarcaEmpresasHeranca();
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMTipoServico.fdtrnsTipoServico;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' update or insert into TB_TIPO_SERVICO (TPS_EMPRESA, TPS_ID, TPS_DESCRICAO) ');
    Query.SQL.Add('  values (:TPS_EMPRESA, :TPS_ID, :TPS_DESCRICAO)                          ');
    Query.SQL.Add('  matching (TPS_EMPRESA, TPS_ID)                                           ');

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
        UClassExportarCadastro.ExportarCadastro(Query, DMTipoServico.fdqryTB_TIPO_SERVICO, 'TPS_EMPRESA', DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_EMPRESA.AsInteger);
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
    Query.Transaction := DMTipoServico.fdtrnsTipoServico;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from TB_TIPO_SERVICO             ');
    Query.SQL.Add(' where (TPS_EMPRESA = :empresa) and      ');
    Query.SQL.Add('       (TPS_ID = :codigo)                ');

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
        UClassExportarCadastro.ExcluirCadastro(Query, DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_EMPRESA.AsInteger, DMTipoServico.fdqryTB_TIPO_SERVICOTPS_ID.AsInteger);
      DMEmpresa.fdqryEMPRESAS_HERANCA.Next;
    end;
    UClassEmpresa.FecharQueryEmpresaHeranca();
  finally
    FreeAndNil(Query);
  end;
end;

end.
