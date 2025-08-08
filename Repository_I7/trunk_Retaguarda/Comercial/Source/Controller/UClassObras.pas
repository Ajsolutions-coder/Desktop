unit UClassObras;

interface

uses UClassGlobal, UDMCascalho, DB, FireDAC.Comp.Client, UDMBase, SysUtils;

Type
  TObras = Class
  Protected
    FObr_empresa: Integer;
    FObr_id: Integer;
    FObr_endereco: string;
    FObr_cliente: Integer;
    FObr_obraitens: Integer;

  Published
    property Obr_Id : Integer read FObr_Id write FObr_Id;
    property Obr_endereco : string read FObr_endereco write FObr_endereco;
    property Obr_cliente : Integer read FObr_cliente write FObr_cliente;
    property Obr_obraitens : Integer read FObr_obraitens write FObr_obraitens;

  End;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  function RetornarQueryPesquisa(): TFDQuery;
  procedure FecharQueryPesquisa();
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  procedure ExportarMarcaEmpresasHeranca();
  procedure ExcluirMarcaEmpresaHeranca();
  function RetornarDadosObra(pObras: Integer): TObras;
  var
    QryAnterior, QryNovo: TFDQuery;

implementation

uses UClassAuditoria, UClassEmpresa, UDMEmpresa, UClassExportarCadastro,
  UDMObras;

procedure AbrirQueryLista;
begin
  DMObras.fdqryLISTA_Obras.Close;
  DMObras.fdqryLISTA_Obras.ParamByName('obr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMObras.fdqryLISTA_Obras.Open();
end;

procedure FecharQueryLista;
begin
  DMObras.fdqryLISTA_Obras.Close;
  if (DMObras.fdqryLISTA_Obras.Active) then
    DMObras.fdtrnsObras.Commit;
end;

function RetornarQueryPesquisa(): TFDQuery;
begin
  DMObras.fdqryPESQUISA_OBRA.ParamByName('obr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  Result :=  DMObras.fdqryPESQUISA_OBRA;
end;

procedure FecharQueryPesquisa;
begin
  DMObras.fdqryPESQUISA_OBRA.Close;
  if (DMObras.fdtrnsObras.Active) then
    DMObras.fdtrnsObras.Commit;
end;


procedure FinalizarCadastro(Botao, Acao: string);
var
  vCasID, vCasNome: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vCasID := DMObras.fdqryTB_OBRASOBR_ID.AsString;
    vCasNome := DMObras.fdqryTB_OBRASOBR_DESCRICAO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMObras.fdqryTB_Obras.State in [dsEdit, dsInsert]) then
          DMObras.fdqryTB_Obras.Post;

      // Exportar grupo para empresas que herdam dessa
      if (Acao = 'I') or (Acao = 'A') then
        UClassObras.ExportarMarcaEmpresasHeranca();
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir grupo das Empresas que herdam dessa
      UClassObras.ExcluirMarcaEmpresaHeranca();
      DMObras.fdqryTB_Obras.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMObras.fdqryTB_Obras;
      UClassAuditoria.AuditarQuery('TB_Obras', 'Obras', vCasID, vCasNome, Acao, getNow, QryAnterior, QryNovo, DMObras.fdtrnsObras, TGlobal.GetInstance.UsuId);
    end;
    if (DMObras.fdtrnsObras.Active) then
      DMObras.fdtrnsObras.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMObras.fdqryTB_Obras.State in [dsEdit]) then
      DMObras.fdqryTB_Obras.Cancel;
    if (DMObras.fdtrnsObras.Active) then
      DMObras.fdtrnsObras.Rollback;
  end;
  DMObras.fdqryTB_Obras.Close;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMObras.fdqryLISTA_Obras.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMObras.fdqryLISTA_Obras);
  DMObras.fdqryLISTA_Obras.SQL.Clear;
  DMObras.fdqryLISTA_Obras.SQL.Add(SqlPadrao);
  DMObras.fdqryLISTA_Obras.SQL.Add(' where ( tb_Obras.obr_empresa = '+IntToStr(TGlobal.GetInstance.EmpId)+' )');
  if (pValor <> EmptyStr) then
    DMObras.fdqryLISTA_Obras.SQL.Add(' and (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');
  DMObras.fdqryLISTA_Obras.SQL.Add(' order by tb_Obras.cas_Obras_id desc');
  DMObras.fdqryLISTA_Obras.Open();
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMObras.fdtrnsObras.StartTransaction;
  DMObras.fdqryTB_Obras.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMObras.fdqryTB_Obras.Insert;

    // 3 - Buscar o ultimo sequencial
    DMObras.fdqryTB_Obrasobr_empresa.AsInteger := TGlobal.GetInstance.EmpId;
    DMObras.fdqryTB_OBRASOBR_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_Obras');

    // 4 - Preecher os campos chave

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMObras.fdtrnsObras;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMObras.fdqryTB_Obras.SQL.Text;
    QryAnterior.ParamByName('obr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('obr_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

    // 2 - Colocar o dataset em modo de edição
    DMObras.fdqryTB_Obras.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMObras.fdqryTB_Obras.Close;
  DMObras.fdqryTB_Obras.ParamByName('obr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMObras.fdqryTB_Obras.ParamByName('obr_id').AsInteger := pAbertura.pInteger01;
  DMObras.fdqryTB_Obras.Open;
end;

procedure ExportarMarcaEmpresasHeranca();
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMObras.fdtrnsObras;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' update or insert into TB_Obras (obr_empresa, obr_ID, obr_DESCRICAO) ');
    Query.SQL.Add('  values (:obr_empresa, :obr_ID, :obr_DESCRICAO)                          ');
    Query.SQL.Add('  matching (obr_empresa, obr_ID)                                           ');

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
        UClassExportarCadastro.ExportarCadastro(Query, DMObras.fdqryTB_Obras, 'obr_empresa', DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_EMPRESA.AsInteger);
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
    Query.Transaction := DMObras.fdtrnsObras;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' delete from TB_Obras         ');
    Query.SQL.Add(' where (obr_empresa = :empresa) and   ');
    Query.SQL.Add('       (obr_ID = :codigo)             ');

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
        UClassExportarCadastro.ExcluirCadastro(Query, DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_EMPRESA.AsInteger, DMObras.fdqryTB_OBRASOBR_ID.AsInteger);
      DMEmpresa.fdqryEMPRESAS_HERANCA.Next;
    end;
    UClassEmpresa.FecharQueryEmpresaHeranca();
  finally
    FreeAndNil(Query);
  end;
end;


function RetornarDadosObra(pObras: Integer): TObras;
var
  Query: TFDQuery;
  vObjObra: TObras;
begin
  vObjObra := TObras.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMObras.fdtrnsObras;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                       ');
    Query.SQL.Add('    tb_obras.obr_empresa,                    ');
    Query.SQL.Add('    tb_obras.obr_id,                         ');
    Query.SQL.Add('    tb_obras.obr_endereco,                   ');
    Query.SQL.Add('    tb_obras.obr_obraitens                   ');
    Query.SQL.Add('from tb_obras                                ');
    Query.SQL.Add('where                                        ');
    Query.SQL.Add('   (                                         ');
    Query.SQL.Add('      (tb_obras.obr_empresa = :obr_empresa)  ');
    Query.SQL.Add('   and                                       ');
    Query.SQL.Add('      (tb_obras.obr_id = :obr_id)            ');
    Query.SQL.Add('   )                                         ');
    Query.ParamByName('obr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('obr_id').AsInteger := pObras;
    Query.Open;

    if (Query.RecordCount > 0) then
    begin
      vObjObra.Obr_Id             :=   Query.FieldByName('obr_id').AsInteger;
      vObjObra.Obr_endereco       :=   Query.FieldByName('obr_endereco').AsString;
      //vObjObra.Obr_cliente        :=   Query.FieldByName('obr_cliente').AsInteger;
      vObjObra.Obr_obraitens      :=   Query.FieldByName('obr_obraitens').AsInteger;
    end
    else
      vObjObra.Obr_Id := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vObjObra;
end;




end.
