unit UClassGrade;

interface

uses UDMGrade, UClassGlobal, SysUtils, UDMBase, FireDAC.Comp.Client, DB;

type
  TGrade = Class
  Protected
    GGraID          : Integer;
    GGraDescricao   : string;

  Published
    property GraID          : Integer  read GGraID          write GGraID         ;
    property GraDescricao   : string   read GGraDescricao   write GGraDescricao  ;
  End;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  procedure FinalizarCadastro(Botao, Acao: string);
  function RetornarQueryPesquisaProduto(pProduto: Integer): TFDQuery;
  procedure AbrirQueryPesquisaProdutoGrade(pProduto: integer);
  procedure FecharQueryPesquisaProduto();
  function RetornarDadosGrade(pGradeId: Integer): TGrade;
  function RetornarDadosGradeProduto(pProdutoId, pGradeId: Integer): TGrade;

  // Exportar cadastro
  procedure ExportarGradeEmpresasHeranca();
  procedure ExcluirGradeEmpresaHeranca();

  var
    QryAnterior, QryNovo: TFDQuery;

implementation

uses UClassAuditoria, UDMProduto, UClassEmpresa, UClassExportarCadastro,
  UDMEmpresa;

procedure AbrirQueryLista;
begin
  DMGrade.fdqryLISTA_GRADE.ParamByName('gra_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMGrade.fdqryLISTA_GRADE.Open();
end;

procedure FecharQueryLista;
begin
  DMGrade.fdqryLISTA_GRADE.Close;
  if (DMGrade.fdtrnsGrade.Active) then
    DMGrade.fdtrnsGrade.Commit;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin

  DMGrade.fdqryLISTA_GRADE.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMGrade.fdqryLISTA_GRADE);
  DMGrade.fdqryLISTA_GRADE.SQL.Clear;
  DMGrade.fdqryLISTA_GRADE.SQL.Add(SqlPadrao);
  DMGrade.fdqryLISTA_GRADE.SQL.Add(' where ( tb_grade.gra_empresa = '+IntToStr(TGlobal.GetInstance.EmpId)+' )');

  if (pValor <> EmptyStr) then
    DMGrade.fdqryLISTA_GRADE.SQL.Add(' and (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');

  DMGrade.fdqryLISTA_GRADE.SQL.Add(' order by tb_grade.gra_id desc');
  DMGrade.fdqryLISTA_GRADE.Open();

end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMGrade.fdtrnsGrade.StartTransaction;
  DMGrade.fdqryTB_GRADE.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMGrade.fdqryTB_GRADE.Insert;

    // 3 - Buscar o ultimo sequencial
    DMGrade.fdqryTB_GRADEGRA_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMGrade.fdqryTB_GRADEGRA_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_GRADE');

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMGrade.fdtrnsGrade;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMGrade.fdqryTB_GRADE.SQL.Text;
    QryAnterior.ParamByName('gra_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('gra_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

    // 2 - Colocar o dataset em modo de edição
    DMGrade.fdqryTB_GRADE.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMGrade.fdqryTB_GRADE.Close;
  DMGrade.fdqryTB_GRADE.ParamByName('gra_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMGrade.fdqryTB_GRADE.ParamByName('gra_id').AsInteger := pAbertura.pInteger01;
  DMGrade.fdqryTB_GRADE.Open;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vGraID, vGraDesc: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vGraID := DMGrade.fdqryTB_GRADEGRA_ID.AsString;
    vGraDesc := DMGrade.fdqryTB_GRADEGRA_DESCRICAO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMGrade.fdqryTB_GRADE.State in [dsEdit, dsInsert]) then
        DMGrade.fdqryTB_GRADE.Post;

      // Exportar grupo para empresas que herdam dessa
      if (Acao = 'I') or (Acao = 'A') then
        UClassGrade.ExportarGradeEmpresasHeranca();
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir grupo das Empresas que herdam dessa
      UClassGrade.ExcluirGradeEmpresaHeranca();
      DMGrade.fdqryTB_GRADE.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMGrade.fdqryTB_GRADE;
      UClassAuditoria.AuditarQuery('TB_GRADE', 'GRADE DE PRODUTOS', vGraID, vGraDesc, Acao, getNow, QryAnterior, QryNovo, DMGrade.fdtrnsGrade, TGlobal.GetInstance.UsuId);
    end;
    if (DMGrade.fdtrnsGrade.Active) then
      DMGrade.fdtrnsGrade.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMGrade.fdqryTB_GRADE.State in [dsEdit]) then
      DMGrade.fdqryTB_GRADE.Cancel;
    if (DMGrade.fdtrnsGrade.Active) then
      DMGrade.fdtrnsGrade.Rollback;
  end;
  DMGrade.fdqryTB_GRADE.Close;
end;

function RetornarDadosGradeProduto(pProdutoId, pGradeId: Integer): TGrade;
var
  Query: TFDQuery;
  vGrade: TGrade;
begin
  vGrade := TGrade.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMGrade.fdtrnsGrade;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('  select                                                                                                                                ');
    Query.SQL.Add('    tb_grade.gra_id,                                                                                                                      ');
    Query.SQL.Add('    tb_grade.gra_descricao                                                                                                                ');
    Query.SQL.Add('from tb_produto_grade                                                                                                                     ');
    Query.SQL.Add('   left outer join tb_grade on (tb_produto_grade.prdg_empresa = tb_grade.gra_empresa) and (tb_produto_grade.prdg_grade = tb_grade.gra_id) ');
    Query.SQL.Add('where                                                                                                                                     ');
    Query.SQL.Add('   (                                                                                                                                      ');
    Query.SQL.Add('      (tb_produto_grade.prdg_empresa = :prdg_empresa)                                                                                     ');
    Query.SQL.Add('   and                                                                                                                                    ');
    Query.SQL.Add('      (tb_produto_grade.prdg_produto = :prdg_produto)                                                                                     ');
    Query.SQL.Add('   and                                                                                                                                    ');
    Query.SQL.Add('      (tb_produto_grade.prdg_grade   = :prdg_grade)                                                                                       ');
    Query.SQL.Add('   )                                                                                                                                      ');
    Query.SQL.Add('order by tb_grade.gra_descricao                                                                                                           ');
    Query.ParamByName('prdg_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('prdg_produto').AsInteger := pProdutoId;
    Query.ParamByName('prdg_grade').AsInteger := pGradeId;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vGrade.GraID          :=   Query.FieldByName('gra_id').AsInteger;
      vGrade.GraDescricao   :=   Query.FieldByName('gra_descricao').AsString;
    end
    else
      vGrade.GraID          := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vGrade;
end;

function RetornarQueryPesquisaProduto(pProduto: Integer): TFDQuery;
begin
  DMProduto.fdqryPESQUISA_PRODUTO_GRADE.ParamByName('prdg_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMProduto.fdqryPESQUISA_PRODUTO_GRADE.ParamByName('prdg_produto').AsInteger := pProduto;
  Result := DMProduto.fdqryPESQUISA_PRODUTO_GRADE;
end;

procedure AbrirQueryPesquisaProdutoGrade(pProduto: integer);
begin
  DMProduto.fdqryPESQUISA_PRODUTO_GRADE.Close;
  DMProduto.fdqryPESQUISA_PRODUTO_GRADE.ParamByName('prdg_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMProduto.fdqryPESQUISA_PRODUTO_GRADE.ParamByName('prdg_produto').AsInteger := pProduto;
  DMProduto.fdqryPESQUISA_PRODUTO_GRADE.open;
end;

procedure FecharQueryPesquisaProduto();
begin
  DMProduto.fdqryPESQUISA_PRODUTO_GRADE.Close;
  if (DMProduto.fdtrnsProduto.Active) then
    DMProduto.fdtrnsProduto.Commit;
end;

function RetornarDadosGrade(pGradeId: Integer): TGrade;
var
  Query: TFDQuery;
  vGrade: TGrade;
begin
  vGrade := TGrade.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMGrade.fdtrnsGrade;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('    select                                                                                                                                ');
    Query.SQL.Add('    tb_grade.gra_id,                                                                                                                      ');
    Query.SQL.Add('    tb_grade.gra_descricao                                                                                                                ');
    Query.SQL.Add('from tb_grade                                                                                                                             ');
    Query.SQL.Add('where                                                                                                                                     ');
    Query.SQL.Add('   (                                                                                                                                      ');
    Query.SQL.Add('      (tb_grade.gra_empresa = :gra_empresa)                                                                                               ');
    Query.SQL.Add('   and                                                                                                                                    ');
    Query.SQL.Add('      (tb_grade.gra_id   = :gra_id)                                                                                                       ');
    Query.SQL.Add('   )                                                                                                                                      ');
    Query.SQL.Add('order by tb_grade.gra_descricao                                                                                                           ');
    Query.ParamByName('gra_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('gra_id').AsInteger := pGradeId;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vGrade.GraID          :=   Query.FieldByName('gra_id').AsInteger;
      vGrade.GraDescricao   :=   Query.FieldByName('gra_descricao').AsString;
    end
    else
      vGrade.GraID          := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vGrade;
end;

procedure FecharQueryPesquisaGrade();
begin
  DMGrade.fdqryPESQUISA_GRADE.Close;
  if (DMGrade.fdtrnsGrade.Active) then
    DMGrade.fdtrnsGrade.Commit;
end;

procedure ExportarGradeEmpresasHeranca();
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMGrade.fdtrnsGrade;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' update or insert into TB_GRADE (GRA_EMPRESA, GRA_ID, GRA_DESCRICAO) ');
    Query.SQL.Add(' values (:GRA_EMPRESA, :GRA_ID, :GRA_DESCRICAO)                      ');
    Query.SQL.Add(' matching (GRA_EMPRESA, GRA_ID)                                      ');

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
        UClassExportarCadastro.ExportarCadastro(Query, DMGrade.fdqryTB_GRADE, 'GRA_EMPRESA', DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_EMPRESA.AsInteger);
      DMEmpresa.fdqryEMPRESAS_HERANCA.Next;
    end;
  finally
    FreeAndNil(Query);
  end;
end;

procedure ExcluirGradeEmpresaHeranca();
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMGrade.fdtrnsGrade;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' delete from TB_GRADE           ');
    Query.SQL.Add(' where (GRA_EMPRESA = :empresa) and   ');
    Query.SQL.Add('       (GRA_ID = :codigo)             ');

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
        UClassExportarCadastro.ExcluirCadastro(Query, DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_EMPRESA.AsInteger, DMGrade.fdqryTB_GRADEGRA_ID.AsInteger);
      DMEmpresa.fdqryEMPRESAS_HERANCA.Next;
    end;
    UClassEmpresa.FecharQueryEmpresaHeranca();
  finally
    FreeAndNil(Query);
  end;
end;
end.
