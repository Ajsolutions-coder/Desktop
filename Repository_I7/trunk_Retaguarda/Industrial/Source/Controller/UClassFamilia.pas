unit UClassFamilia;

interface

uses UClassGlobal, UDMFamilia, DB, FireDAC.Comp.Client, UDMBase, SysUtils,
  UClassProduto;
Type
  TFamilia = Class
  Protected
    FFamId: Integer;
    FFamDescricao: string;

  Published
    property FamId : Integer read FFamId write FFamId;
    property FamDescricao : string read FFamDescricao write FFamDescricao;
  End;
  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  function RetornaDadosFamilia(pFamilia: Integer): TFamilia;

  // Produtos
  procedure AbrirQueryListaItem(pAbertura: TParametro);
  procedure FecharQueryListaItem();
  procedure AbrirQueryItem(pAbertura: TParametro);
  procedure ExcluirProdutosFamilia(pFamilia: Integer);
  function SequencialFamiliaItens(pFamilia: Integer): Integer;
  procedure FinalizarCadastroItem(Botao, Acao: string);
  procedure IniciarCadastroItem(Acao: string; pAbertura: TParametro);

  var
    // Querys para Lançar a Auditoria
    QryAnterior, QryNovo: TFDQuery;
    QryItemAnterior, QryItemNovo: TFDQuery;

implementation

uses UClassAuditoria, UClassEmpresa, UDMEmpresa;

procedure AbrirQueryLista;
begin
  DMFamilia.fdqryLISTA_FAMILIA.Close();
  DMFamilia.fdqryLISTA_FAMILIA.ParamByName('fam_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMFamilia.fdqryLISTA_FAMILIA.Open();
end;

procedure FecharQueryLista;
begin
  DMFamilia.fdqryLISTA_FAMILIA.Close;
  if (DMFamilia.fdtrnsFamilia.Active) then
    DMFamilia.fdtrnsFamilia.Commit;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMFamilia.fdqryLISTA_FAMILIA.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMFamilia.fdqryLISTA_FAMILIA);
  DMFamilia.fdqryLISTA_FAMILIA.SQL.Clear;
  DMFamilia.fdqryLISTA_FAMILIA.SQL.Add(SqlPadrao);

  DMFamilia.fdqryLISTA_FAMILIA.SQL.Add(' where (tb_familia.fam_empresa = :fam_empresa)');
  if (pValor <> EmptyStr) then
    DMFamilia.fdqryLISTA_FAMILIA.SQL.Add(' and (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');
  DMFamilia.fdqryLISTA_FAMILIA.SQL.Add(' order by tb_familia.fam_descricao');
  DMFamilia.fdqryLISTA_FAMILIA.ParamByName('fam_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMFamilia.fdqryLISTA_FAMILIA.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMFamilia.fdqryTB_FAMILIA.Close;
  DMFamilia.fdqryTB_FAMILIA.ParamByName('fam_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMFamilia.fdqryTB_FAMILIA.ParamByName('fam_id').AsInteger := pAbertura.pInteger01;
  DMFamilia.fdqryTB_FAMILIA.Open;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vGrupoID, vGrupoNome: string; // Variavel para armazenar ID e Nome para Auditoria
  vId: Integer;
begin
  vId := DMFamilia.fdqryTB_FAMILIAFAM_ID.AsInteger;
  if (Botao = 'CON') then
  begin
    vGrupoID := DMFamilia.fdqryTB_FAMILIAFAM_ID.AsString;
    vGrupoNome := DMFamilia.fdqryTB_FAMILIAFAM_DESCRICAO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMFamilia.fdqryTB_FAMILIA.State in [dsEdit, dsInsert]) then
        DMFamilia.fdqryTB_FAMILIA.Post;
    end
    else
    if (Acao = 'E') then
    begin
      DMFamilia.fdqryTB_FAMILIA.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMFamilia.fdqryTB_FAMILIA;
      UClassAuditoria.AuditarQuery('TB_FAMILIA', 'FMAILIA', vGrupoID, vGrupoNome, Acao, getNow, QryAnterior, QryNovo, DMFamilia.fdtrnsFamilia, TGlobal.GetInstance.UsuId);
    end;
    if (DMFamilia.fdtrnsFamilia.Active) then
      DMFamilia.fdtrnsFamilia.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMFamilia.fdqryTB_FAMILIA.State in [dsEdit, dsInsert]) then
      DMFamilia.fdqryTB_FAMILIA.Cancel;
    if (DMFamilia.fdtrnsFamilia.Active) then
      DMFamilia.fdtrnsFamilia.Rollback;
    if (Acao = 'I') then
      TGlobal.GetInstance.DeletarID('TB_FAMILIA', vId, False);
  end;
  DMFamilia.fdqryTB_FAMILIA.Close;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMFamilia.fdtrnsFamilia.StartTransaction;
  DMFamilia.fdqryTB_FAMILIA.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMFamilia.fdqryTB_FAMILIA.Insert;

    // 3 - Buscar o ultimo sequencial
    DMFamilia.fdqryTB_FAMILIAFAM_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMFamilia.fdqryTB_FAMILIAFAM_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_FAMILIA');

    DMFamilia.fdqryTB_FAMILIA.Post;

    UClassFamilia.AbrirQuery(pAbertura);
    DMFamilia.fdqryTB_FAMILIA.Edit;

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMFamilia.fdqryTB_FAMILIA.Edit;

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMFamilia.fdtrnsFamilia;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMFamilia.fdqryTB_FAMILIA.SQL.Text;
    QryAnterior.ParamByName('fam_empresa').AsInteger := TGLobal.GetInstance.EmpId;
    QryAnterior.ParamByName('fam_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

function RetornaDadosFamilia(pFamilia: Integer): TFamilia;
var
  Query: TFDQuery;
  vGrupo: TFamilia;
begin
  vGrupo := TFamilia.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMFamilia.fdtrnsFamilia;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                              ');
    Query.SQL.Add('    tb_familia.fam_id,                               ');
    Query.SQL.Add('    tb_familia.fam_descricao                         ');
    Query.SQL.Add('from tb_familia                                      ');
    Query.SQL.Add('where                                                ');
    Query.SQL.Add('   (tb_familia.fam_empresa = :fam_empresa)           ');
    Query.SQL.Add('  and                                                ');
    Query.SQL.Add('   (tb_familia.fam_id = :fam_id)                     ');
    Query.ParamByName('fam_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('fam_id').AsInteger      := pFamilia;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vGrupo.FamId := Query.FieldByName('fam_id').AsInteger;
      vGrupo.FamDescricao := Query.FieldByName('fam_descricao').AsString;
    end
    else
      vGrupo.FamId          := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vGrupo;
end;

// Produtos com preços diferenciados
procedure AbrirQueryListaItem(pAbertura: TParametro);
begin
  DMFamilia.fdqryLISTA_FAMILIA_ITEM.Close;
  DMFamilia.fdqryLISTA_FAMILIA_ITEM.ParamByName('fami_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMFamilia.fdqryLISTA_FAMILIA_ITEM.ParamByName('fami_familia').AsInteger := pAbertura.pInteger01;
  DMFamilia.fdqryLISTA_FAMILIA_ITEM.Open();
end;

procedure FecharQueryListaItem;
begin
  DMFamilia.fdqryLISTA_FAMILIA_ITEM.Close;
end;

procedure AbrirQueryItem(pAbertura: TParametro);
begin
  DMFamilia.fdqryTB_FAMILIA_ITEM.Close;
  DMFamilia.fdqryTB_FAMILIA_ITEM.ParamByName('fami_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMFamilia.fdqryTB_FAMILIA_ITEM.ParamByName('fami_familia').AsInteger := pAbertura.pInteger01;
  DMFamilia.fdqryTB_FAMILIA_ITEM.ParamByName('fami_sequencia').AsInteger := pAbertura.pInteger02;
  DMFamilia.fdqryTB_FAMILIA_ITEM.Open;
end;

procedure ExcluirProdutosFamilia(pFamilia: Integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMFamilia.fdtrnsFamilia;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_familia_item                          ');
    Query.SQL.Add('where                                                 ');
    Query.SQL.Add('  (tb_familia_item.fami_empresa = :fami_empresa)      ');
    Query.SQL.Add('  and (tb_familia_item.fami_familia = :fami_familia)  ');
    Query.ParamByName('fami_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('fami_familia').AsInteger := pFamilia;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

function SequencialFamiliaItens(pFamilia: Integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMFamilia.fdtrnsFamilia;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_familia_item.fami_sequencia), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_familia_item                                                   ');
    Query.SQL.Add('where                                                                  ');
    Query.SQL.Add('  (tb_familia_item.fami_empresa = :fami_empresa)                       ');
    Query.SQL.Add('  and (tb_familia_item.fami_familia = :fami_familia)                   ');
    Query.ParamByName('fami_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('fami_familia').AsInteger := pFamilia;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

procedure FinalizarCadastroItem(Botao, Acao: string);
var
  vTabID, vTabDescricao: string; // Variavel para armazenar ID e Nome para Auditoria
  vProd: TProduto;
begin
  if (Botao = 'CON') then
  begin
    vTabID := DMFamilia.fdqryTB_FAMILIAFAM_ID.AsString;
    vProd := UclassProduto.RetornarDadosProduto(DMFamilia.fdqryTB_FAMILIA_ITEMFAMI_PRODUTO.AsInteger);
    try
      vTabDescricao := IntToStr(vProd.PrdID) + ' - ' + vProd.PrdDescricao;
    finally
      FreeAndNil(vProd);
    end;

    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMFamilia.fdqryTB_FAMILIA_ITEM.State in [dsEdit, dsInsert]) then
        DMFamilia.fdqryTB_FAMILIA_ITEM.Post;
    end
    else
    if (Acao = 'E') then
    begin
      DMFamilia.fdqryTB_FAMILIA_ITEM.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryItemNovo := DMFamilia.fdqryTB_FAMILIA_ITEM;
      UClassAuditoria.AuditarQuery('TB_FAMILIA', 'FAMILIA ITEM', vTabID, vTabDescricao, Acao, getNow, QryItemAnterior, QryItemNovo, DMFamilia.fdtrnsFamilia, TGlobal.GetInstance.UsuId);
    end;

  end;
  if (Botao = 'CAN') then
  begin
    if (DMFamilia.fdqryTB_FAMILIA_ITEM.State in [dsEdit]) then
      DMFamilia.fdqryTB_FAMILIA_ITEM.Cancel;
  end;
  DMFamilia.fdqryTB_FAMILIA_ITEM.Close;
end;

procedure IniciarCadastroItem(Acao: string; pAbertura: TParametro);
begin
  DMFamilia.fdqryTB_FAMILIA_ITEM.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger02 := 0;
    AbrirQueryItem(pAbertura);

    // 2 - Incluir o novo registro
    DMFamilia.fdqryTB_FAMILIA_ITEM.Insert;
    DMFamilia.fdqryTB_FAMILIA_ITEMFAMI_EMPRESA.AsInteger := TGLobal.GetInstance.EmpId;
    DMFamilia.fdqryTB_FAMILIA_ITEMFAMI_FAMILIA.AsInteger := pAbertura.pInteger01;
    // 3 - Buscar o ultimo sequencial
    DMFamilia.fdqryTB_FAMILIA_ITEMFAMI_SEQUENCIA.AsInteger := SequencialFamiliaItens(pAbertura.pInteger01);

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryItem(pAbertura);

    // Copiar Query para Auditar
    QryItemAnterior := TFDQuery.Create(nil);
    QryItemAnterior.Connection := DMBase.fdconBase;
    QryItemAnterior.Transaction := DMFamilia.fdtrnsFamilia;
    QryItemAnterior.Close;
    QryItemAnterior.SQL.Clear;
    QryItemAnterior.SQL.Text := DMFamilia.fdqryTB_FAMILIA_ITEM.SQL.Text;
    QryItemAnterior.ParamByName('fami_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryItemAnterior.ParamByName('fami_familia').AsInteger := pAbertura.pInteger01;
    QryItemAnterior.ParamByName('fami_sequencia').AsInteger := pAbertura.pInteger02;
    QryItemAnterior.Open;

    // 2 - Colocar o dataset em modo de edição
    DMFamilia.fdqryTB_FAMILIA_ITEM.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryItem(pAbertura);
  end;
end;

end.
