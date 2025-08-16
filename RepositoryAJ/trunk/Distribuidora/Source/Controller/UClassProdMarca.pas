unit UClassProdMarca;

interface

uses UClassGlobal, UDMProdMarca, DB, FireDAC.Comp.Client, UDMBase, SysUtils;

Type
  TProdMarca = Class
  Protected
    FPMarId: Integer;
    FPMarNome: string;

  Published
    property PMarId : Integer read FPMarId write FPMarId;
    property PMarNome : string read FPMarNome write FPMarNome;
  End;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  function RetornaDadosMarca(pMarca: Integer): TProdMarca;

  procedure ExportarMarcaEmpresasHeranca();
  procedure ExcluirMarcaEmpresaHeranca();

  procedure AbrirQueryPesquisa;
  procedure FecharQueryPesquisa;

  var
    QryAnterior, QryNovo: TFDQuery;

implementation

uses UClassAuditoria, UClassEmpresa, UDMEmpresa, UClassExportarCadastro;

procedure AbrirQueryLista;
begin
  DMProdMarca.fdqryLISTA_MARCA.Close;
  DMProdMarca.fdqryLISTA_MARCA.ParamByName('pmar_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMProdMarca.fdqryLISTA_MARCA.Open();
end;

procedure FecharQueryLista;
begin
  DMProdMarca.fdqryLISTA_MARCA.Close;
  if (DMProdMarca.fdtrnsProdMarca.Active) then
    DMProdMarca.fdtrnsProdMarca.Commit;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMProdMarca.fdqryLISTA_MARCA.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMProdMarca.fdqryLISTA_MARCA);
  DMProdMarca.fdqryLISTA_MARCA.SQL.Clear;
  DMProdMarca.fdqryLISTA_MARCA.SQL.Add(SqlPadrao);
  DMProdMarca.fdqryLISTA_MARCA.SQL.Add(' where ( tb_prod_marca.pmar_empresa = '+IntToStr(TGlobal.GetInstance.EmpId)+' )');
  if (pValor <> EmptyStr) then
    DMProdMarca.fdqryLISTA_MARCA.SQL.Add(' and (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');
  DMProdMarca.fdqryLISTA_MARCA.SQL.Add(' order by tb_prod_marca.pmar_id desc');
  DMProdMarca.fdqryLISTA_MARCA.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMProdMarca.fdqryTB_MARCA.Close;
  DMProdMarca.fdqryTB_MARCA.ParamByName('pmar_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMProdMarca.fdqryTB_MARCA.ParamByName('pmar_id').AsInteger := pAbertura.pInteger01;
  DMProdMarca.fdqryTB_MARCA.Open;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vMarcaID, vMarcaNome: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vMarcaID := DMProdMarca.fdqryTB_MARCAPMAR_ID.AsString;
    vMarcaNome := DMProdMarca.fdqryTB_MARCAPMAR_DESCRICAO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMProdMarca.fdqryTB_MARCA.State in [dsEdit, dsInsert]) then
        DMProdMarca.fdqryTB_MARCA.Post;

      // Exportar grupo para empresas que herdam dessa
      if (Acao = 'I') or (Acao = 'A') then
        UClassProdMarca.ExportarMarcaEmpresasHeranca();
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir grupo das Empresas que herdam dessa
      UClassProdMarca.ExcluirMarcaEmpresaHeranca();
      DMProdMarca.fdqryTB_MARCA.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMProdMarca.fdqryTB_MARCA;
      UClassAuditoria.AuditarQuery('TB_PROD_MARCA', 'MARCAS DE PRODUTOS', vMarcaID, vMarcaNome, Acao, getNow, QryAnterior, QryNovo, DMProdMarca.fdtrnsProdMarca, TGlobal.GetInstance.UsuId);
    end;
    if (DMProdMarca.fdtrnsProdMarca.Active) then
      DMProdMarca.fdtrnsProdMarca.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMProdMarca.fdqryTB_MARCA.State in [dsEdit]) then
      DMProdMarca.fdqryTB_MARCA.Cancel;
    if (DMProdMarca.fdtrnsProdMarca.Active) then
      DMProdMarca.fdtrnsProdMarca.Rollback;
  end;
  DMProdMarca.fdqryTB_MARCA.Close;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMProdMarca.fdtrnsProdMarca.StartTransaction;
  DMProdMarca.fdqryTB_MARCA.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMProdMarca.fdqryTB_MARCA.Insert;

    // 3 - Buscar o ultimo sequencial
    DMProdMarca.fdqryTB_MARCAPMAR_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMProdMarca.fdqryTB_MARCAPMAR_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_PROD_MARCA');
    DMProdMarca.fdqryTB_MARCAPMAR_APLICA_AJUSTE.AsString := 'S';

    // 4 - Preecher os campos chave

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMProdMarca.fdtrnsProdMarca;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMProdMarca.fdqryTB_MARCA.SQL.Text;
    QryAnterior.ParamByName('pmar_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('pmar_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

    // 2 - Colocar o dataset em modo de edição
    DMProdMarca.fdqryTB_MARCA.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

function RetornaDadosMarca(pMarca: Integer): TProdMarca;
var
  Query: TFDQuery;
  vMarca: TProdMarca;
begin
  vMarca := TProdMarca.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProdMarca.fdtrnsProdMarca;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                   ');
    Query.SQL.Add('    tb_prod_marca.pmar_id,                                ');
    Query.SQL.Add('    tb_prod_marca.pmar_descricao                          ');
    Query.SQL.Add('from tb_prod_marca                                        ');
    Query.SQL.Add('where                                                     ');
    Query.SQL.Add('      (tb_prod_marca.pmar_empresa  = :pmar_empresa)       ');
    Query.SQL.Add('   and (tb_prod_marca.pmar_id = :pmar_id)                 ');
    Query.ParamByName('pmar_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pmar_id').AsInteger      := pMarca;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vMarca.PMarId := Query.FieldByName('pmar_id').AsInteger;
      vMarca.PMarNome := Query.FieldByName('pmar_descricao').AsString;
    end
    else
      vMarca.PMarId := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vMarca;
end;

procedure ExportarMarcaEmpresasHeranca();
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProdMarca.fdtrnsProdMarca;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' update or insert into TB_PROD_MARCA (PMAR_EMPRESA, PMAR_ID, PMAR_DESCRICAO, PMAR_APLICA_AJUSTE) ');
    Query.SQL.Add(' values (:PMAR_EMPRESA, :PMAR_ID, :PMAR_DESCRICAO, :PMAR_APLICA_AJUSTE)                          ');
    Query.SQL.Add(' matching (PMAR_EMPRESA, PMAR_ID)                                                                ');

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
        UClassExportarCadastro.ExportarCadastro(Query, DMProdMarca.fdqryTB_MARCA, 'PMAR_EMPRESA', DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_EMPRESA.AsInteger);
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
    Query.Transaction := DMProdMarca.fdtrnsProdMarca;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' delete from TB_PROD_MARCA         ');
    Query.SQL.Add(' where (PMAR_EMPRESA = :empresa) and   ');
    Query.SQL.Add('       (PMAR_ID = :codigo)             ');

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
        UClassExportarCadastro.ExcluirCadastro(Query, DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_EMPRESA.AsInteger, DMProdMarca.fdqryTB_MARCAPMAR_ID.AsInteger);
      DMEmpresa.fdqryEMPRESAS_HERANCA.Next;
    end;
    UClassEmpresa.FecharQueryEmpresaHeranca();
  finally
    FreeAndNil(Query);
  end;
end;

procedure AbrirQueryPesquisa;
begin
  DMProdMarca.fdqryPESQUISAR_MARCA.Close;
  DMProdMarca.fdqryPESQUISAR_MARCA.Open();
end;

procedure FecharQueryPesquisa;
begin
  DMProdMarca.fdqryPESQUISAR_MARCA.Close;
end;



end.
