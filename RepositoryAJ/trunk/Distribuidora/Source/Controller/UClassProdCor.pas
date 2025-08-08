unit UClassProdCor;

interface

uses UClassGlobal, UDMProdCor, DB, FireDAC.Comp.Client, UDMBase, SysUtils;

Type
  TProdCor = Class
  Protected
    FPCorId: Integer;
    FPCorNome: string;
    FPCorStatus: string;

  Published
    property PCorId : Integer read FPCorId write FPCorId;
    property PCorNome : string read FPCorNome write FPCorNome;
    property PCorStatus : string read FPCorStatus write FPCorStatus;
  End;
  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  procedure AbrirQueryPesquisa ();
  procedure FecharQueryPesquisa;

  // Exportar cadastro
  procedure ExportarCorEmpresasHeranca();
  procedure ExcluirCorEmpresaHeranca();

  var
    QryAnterior, QryNovo: TFDQuery;

implementation

uses UClassAuditoria, UClassEmpresa, UDMEmpresa, UClassExportarCadastro;

procedure AbrirQueryLista;
begin
  DMProdCor.fdqryLISTA_COR.Close();
  DMProdCor.fdqryLISTA_COR.ParamByName('pcor_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMProdCor.fdqryLISTA_COR.Open();
end;

procedure FecharQueryLista;
begin
  DMProdCor.fdqryLISTA_COR.Close;
  if (DMProdCor.fdtrnsProdCor.Active) then
    DMProdCor.fdtrnsProdCor.Commit;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMProdCor.fdqryLISTA_COR.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMProdCor.fdqryLISTA_COR);
  DMProdCor.fdqryLISTA_COR.SQL.Clear;
  DMProdCor.fdqryLISTA_COR.SQL.Add(SqlPadrao);
  DMProdCor.fdqryLISTA_COR.SQL.Add(' where ( tb_prod_cor.pcor_empresa = '+IntToStr(TGlobal.GetInstance.EmpId)+' )');
  if (pValor <> EmptyStr) then
    DMProdCor.fdqryLISTA_COR.SQL.Add(' and (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');
  DMProdCor.fdqryLISTA_COR.SQL.Add(' order by tb_prod_cor.pcor_id desc');
  DMProdCor.fdqryLISTA_COR.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMProdCor.fdqryTB_COR.Close;
  DMProdCor.fdqryTB_COR.ParamByName('pcor_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMProdCor.fdqryTB_COR.ParamByName('pcor_id').AsInteger := pAbertura.pInteger01;
  DMProdCor.fdqryTB_COR.Open;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vCorID, vCorDesc: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vCorID := DMProdCor.fdqryTB_CORPCOR_ID.AsString;
    vCorDesc := DMProdCor.fdqryTB_CORPCOR_DESCRICAO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMProdCor.fdqryTB_COR.State in [dsEdit, dsInsert]) then
        DMProdCor.fdqryTB_COR.Post;

        // Exportar grupo para empresas que herdam dessa
      if (Acao = 'I') or (Acao = 'A') then
        UClassProdCor.ExportarCorEmpresasHeranca();
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir grupo das Empresas que herdam dessa
      UClassProdCor.ExcluirCorEmpresaHeranca();
      DMProdCor.fdqryTB_COR.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMProdCor.fdqryTB_COR;
      UClassAuditoria.AuditarQuery('TB_PROD_COR', 'CORES DE PRODUTOS', vCorID, vCorDesc, Acao, getNow, QryAnterior, QryNovo, DMProdCor.fdtrnsProdCor, TGlobal.GetInstance.UsuId);
    end;
    if (DMProdCor.fdtrnsProdCor.Active) then
      DMProdCor.fdtrnsProdCor.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMProdCor.fdqryTB_COR.State in [dsEdit]) then
      DMProdCor.fdqryTB_COR.Cancel;
    if (DMProdCor.fdtrnsProdCor.Active) then
      DMProdCor.fdtrnsProdCor.Rollback;
  end;
  DMProdCor.fdqryTB_COR.Close;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMProdCor.fdtrnsProdCor.StartTransaction;
  DMProdCor.fdqryTB_COR.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMProdCor.fdqryTB_COR.Insert;

    // 3 - Buscar o ultimo sequencial
    DMProdCor.fdqryTB_CORpcor_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMProdCor.fdqryTB_CORpcor_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_PROD_COR');

    // 4 - Preecher os campos chave
    DMProdCor.fdqryTB_CORPCOR_STATUS.AsString := 'A';

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMProdCor.fdtrnsProdCor;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMProdCor.fdqryTB_COR.SQL.Text;
    QryAnterior.ParamByName('pcor_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('pcor_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

    // 2 - Colocar o dataset em modo de edição
    DMProdCor.fdqryTB_COR.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

procedure AbrirQueryPesquisa();
begin
  DMProdCor.fdqryPESQUISA_COR.Close;
  DMProdCor.fdqryPESQUISA_COR.ParamByName('pcor_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMProdCor.fdqryPESQUISA_COR.Open;
end;

procedure FecharQueryPesquisa;
begin
  DMProdCor.fdqryPESQUISA_COR.Close;
  if (DMProdCor.fdtrnsProdCor.Active) then
    DMProdCor.fdtrnsProdCor.Commit;
end;

procedure ExportarCorEmpresasHeranca();
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProdCor.fdtrnsProdCor;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' update or insert into TB_PROD_COR (PCOR_EMPRESA, PCOR_ID, PCOR_DESCRICAO, PCOR_STATUS) ');
    Query.SQL.Add(' values (:PCOR_EMPRESA, :PCOR_ID, :PCOR_DESCRICAO, :PCOR_STATUS)                        ');
    Query.SQL.Add(' matching (PCOR_EMPRESA, PCOR_ID)                                                       ');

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
        UClassExportarCadastro.ExportarCadastro(Query, DMProdCor.fdqryTB_COR, 'PCOR_EMPRESA', DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_EMPRESA.AsInteger);
      DMEmpresa.fdqryEMPRESAS_HERANCA.Next;
    end;
  finally
    FreeAndNil(Query);
  end;
end;

procedure ExcluirCorEmpresaHeranca();
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProdCor.fdtrnsProdCor;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' delete from TB_PROD_COR           ');
    Query.SQL.Add(' where (PCOR_EMPRESA = :empresa) and   ');
    Query.SQL.Add('       (PCOR_ID = :codigo)             ');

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
        UClassExportarCadastro.ExcluirCadastro(Query, DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_EMPRESA.AsInteger, DMProdCor.fdqryTB_CORPCOR_ID.AsInteger);
      DMEmpresa.fdqryEMPRESAS_HERANCA.Next;
    end;
    UClassEmpresa.FecharQueryEmpresaHeranca();
  finally
    FreeAndNil(Query);
  end;
end;

end.


