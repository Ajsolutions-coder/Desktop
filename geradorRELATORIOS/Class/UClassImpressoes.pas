unit UClassImpressoes;

interface
  uses UClassGlobal, UDMImpressoes, db, StrUtils, System.SysUtils, System.Classes, FireDAC.Comp.Client, UDMBase;

  procedure AbrirQueryLista(pGrid: String);
  procedure FecharQueryLista();
  procedure FiltrarQuery(pGrid: String; pFiltro: String = ''; pOrder: String = '');
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  procedure AtualizarLayoutPadrao(pGrid: string; pLayout: TMemoryStream);
  procedure IncluirLayoutUsuario(pGrid, pDescricaoGrid: string; pLayout: integer);
  function RetornarDadosLayoutUsuario(pGrid: String): Integer;
  procedure AbrirQueryPesquisa(pGrid: String);
  procedure FecharQueryPesquisa();
implementation

procedure AbrirQueryLista(pGrid: String);
begin
  DMImpressoes.fdqryLISTA_IMPRESSAO.Close();
  DMImpressoes.fdqryLISTA_IMPRESSAO.ParamByName('imp_tela').AsString := pGrid;
//  DMImpressoes.fdqryLISTA_IMPRESSAO.ParamByName('lay_usuario').AsInteger := TGLobal.GetInstance.UsuId;
  DMImpressoes.fdqryLISTA_IMPRESSAO.Open();
end;

procedure FecharQueryLista;
begin
  DMImpressoes.fdqryLISTA_IMPRESSAO.Close;
end;

procedure FiltrarQuery(pGrid: String; pFiltro: String = ''; pOrder: String = '');
var
  SqlPadrao: String;
begin
  DMImpressoes.fdqryLISTA_IMPRESSAO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMImpressoes.fdqryLISTA_IMPRESSAO);
  DMImpressoes.fdqryLISTA_IMPRESSAO.SQL.Clear;
  DMImpressoes.fdqryLISTA_IMPRESSAO.SQL.Add(SqlPadrao);
  DMImpressoes.fdqryLISTA_IMPRESSAO.SQL.Add(' where (tb_impressao.imp_tela = :imp_tela)');

  if (pFiltro <> EmptyStr) then
    DMImpressoes.fdqryLISTA_IMPRESSAO.SQL.Add(' and (' + pFiltro + ')');

  if (pOrder <> EmptyStr) then
    DMImpressoes.fdqryLISTA_IMPRESSAO.SQL.Add(pOrder)
  else
    DMImpressoes.fdqryLISTA_IMPRESSAO.SQL.Add(' order by tb_impressao.imp_id');

  DMImpressoes.fdqryLISTA_IMPRESSAO.ParamByName('imp_tela').AsString := pGrid;

  DMImpressoes.fdqryLISTA_IMPRESSAO.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMImpressoes.fdqryTB_IMPRESSAO.Close;
  DMImpressoes.fdqryTB_IMPRESSAO.ParamByName('imp_id').AsInteger := pAbertura.pInteger01;
  DMImpressoes.fdqryTB_IMPRESSAO.Open;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vId: Integer;
begin
  vId := DMImpressoes.fdqryTB_IMPRESSAOIMP_ID.AsInteger;
  if (Botao = 'CON') then
  begin
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMImpressoes.fdqryTB_IMPRESSAO.State in [dsEdit, dsInsert]) then
        DMImpressoes.fdqryTB_IMPRESSAO.Post;
    end
    else
    if (Acao = 'E') then
    begin
      DMImpressoes.fdqryTB_IMPRESSAO.Delete;
    end;
    if (DMImpressoes.fdtrnsImpressoes.Active) then
      DMImpressoes.fdtrnsImpressoes.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMImpressoes.fdqryTB_IMPRESSAO.State in [dsEdit, dsInsert]) then
      DMImpressoes.fdqryTB_IMPRESSAO.Cancel;
    if (DMImpressoes.fdtrnsImpressoes.Active) then
      DMImpressoes.fdtrnsImpressoes.Rollback;
    if (Acao = 'I') then
      TGlobal.GetInstance.DeletarID('TB_IMPRESSAO', vId, False);
  end;
  DMImpressoes.fdqryTB_IMPRESSAO.Close;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMImpressoes.fdtrnsImpressoes.StartTransaction;
  DMImpressoes.fdqryTB_IMPRESSAO.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMImpressoes.fdqryTB_IMPRESSAO.Insert;

    // 3 - Buscar o ultimo sequencial
    DMImpressoes.fdqryTB_IMPRESSAOIMP_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_IMPRESSAO', False);
    DMImpressoes.fdqryTB_IMPRESSAOIMP_TELA.AsString           := pAbertura.pString01;
    DMImpressoes.fdqryTB_IMPRESSAOIMP_DESCRICAO_TELA.AsString := pAbertura.pString02;
    DMImpressoes.fdqryTB_IMPRESSAOIMP_DT_LANCAMENTO.AsDateTime := getNow;
    DMImpressoes.fdqryTB_IMPRESSAOIMP_USUARIO_ADM.AsInteger := TGlobal.GetInstance.UsuId;

    DMImpressoes.fdqryTB_IMPRESSAOIMP_TODOS.AsString := 'S';
    DMImpressoes.fdqryTB_IMPRESSAOIMP_PRINCIPAL.AsString := 'N';

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMImpressoes.fdqryTB_IMPRESSAO.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

procedure AtualizarLayoutPadrao(pGrid: string; pLayout: TMemoryStream);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBase.fdtrnsBase;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_IMPRESSAO                                     ');
    Query.SQL.Add(' set                                                      ');
    Query.SQL.Add('     IMP_TELA = :LAY_LAYOUT                             ');
    Query.SQL.Add(' where (LAY_GRID = :LAY_GRID) AND (LAY_PADRAO = ''S'')    ');

    Query.ParamByName('LAY_LAYOUT').LoadFromStream(pLayout, ftBlob);
    Query.ParamByName('LAY_GRID').AsString := pGrid;
    Query.ExecSQL;
    Query.Close;
    if (DMBase.fdtrnsBase.Active) then
      DMBase.fdtrnsBase.Commit;
  finally
    FreeAndNil(Query);
  end;
end;



procedure IncluirLayoutUsuario(pGrid, pDescricaoGrid: string; pLayout: integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBase.fdtrnsBase;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update or insert into TB_USU_LAYOUT (ULAY_EMPRESA,        ');
    Query.SQL.Add('                                      ULAY_USUARIO,        ');
    Query.SQL.Add('                                      ULAY_LAYOUT,         ');
    Query.SQL.Add('                                      ULAY_GRID,           ');
    Query.SQL.Add('                                      ULAY_GRID_DESCRICAO) ');
    Query.SQL.Add('                             values (:ULAY_EMPRESA,        ');
    Query.SQL.Add('                                     :ULAY_USUARIO,        ');
    Query.SQL.Add('                                     :ULAY_LAYOUT,         ');
    Query.SQL.Add('                                     :ULAY_GRID,           ');
    Query.SQL.Add('                                     :ULAY_GRID_DESCRICAO) ');
    Query.SQL.Add(' matching (ULAY_EMPRESA, ULAY_USUARIO, ULAY_GRID)          ');
    Query.ParamByName('ULAY_EMPRESA').AsInteger        := TGlobal.GetInstance.EmpId;
    Query.ParamByName('ULAY_USUARIO').AsInteger        := TGlobal.GetInstance.UsuId;
    Query.ParamByName('ULAY_LAYOUT').AsInteger         := pLayout;
    Query.ParamByName('ULAY_GRID').AsString            := pGrid;
    Query.ParamByName('ULAY_GRID_DESCRICAO').AsString  := pDescricaoGrid;
    Query.ExecSQL;
    Query.Close;
    if (DMBase.fdtrnsBase.Active) then
      DMBase.fdtrnsBase.Commit;
  finally
    FreeAndNil(Query);
  end;
end;

function RetornarDadosLayoutUsuario(pGrid: String): Integer;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBase.fdtrnsBase;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select ');
    Query.SQL.Add('  tb_usu_layout.ulay_layout ');
    Query.SQL.Add('from tb_usu_layout ');
    Query.SQL.Add('where ');
    Query.SQL.Add('  (tb_usu_layout.ulay_empresa = :ulay_empresa) ');
    Query.SQL.Add('  and ');
    Query.SQL.Add('  (tb_usu_layout.ulay_usuario = :ulay_usuario) ');
    Query.SQL.Add('  and ');
    Query.SQL.Add('  (tb_usu_layout.ulay_grid = :ulay_grid) ');

    Query.ParamByName('ulay_empresa').AsInteger := tglobal.GetInstance.EmpId;
    Query.ParamByName('ulay_usuario').AsInteger := tglobal.GetInstance.UsuId;
    Query.ParamByName('ulay_grid').AsString := pGrid;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      Result:= Query.FieldByName('ulay_layout').AsInteger;
    end
    else
      result := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AbrirQueryPesquisa(pGrid: String);
begin
  DMImpressoes.fdqryPESQUISA_IMPRESSAO.Close();
  DMImpressoes.fdqryPESQUISA_IMPRESSAO.ParamByName('imp_tela').AsString := pGrid;
  DMImpressoes.fdqryPESQUISA_IMPRESSAO.ParamByName('imp_usuario').AsInteger := TGLobal.GetInstance.UsuId;
  DMImpressoes.fdqryPESQUISA_IMPRESSAO.Open();
end;

procedure FecharQueryPesquisa();
begin
  DMImpressoes.fdqryPESQUISA_IMPRESSAO.Close();
end;

end.
