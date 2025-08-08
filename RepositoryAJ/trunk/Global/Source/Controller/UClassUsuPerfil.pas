unit UClassUsuPerfil;

interface

uses UClassGlobal, UDMUsuPerfil, FireDAC.Comp.Client, DB, SysUtils, UDMBase;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  procedure AbrirQueryPerfilForm(pAbertura: TParametro);
  procedure FinalizarCadastro(Botao, Acao: string);
  function ProximoID(): Integer;
  procedure FiltrarQuery(pCampo, pValor: String; TodaParte: Boolean);
  procedure ExcluirPerfilForm(pUsuPerfil: integer);
  procedure MarcarTodasPermissoes(pCon:String);

  procedure AbrirQueryPesquisa();
  procedure FecharQueryPesquisa();
  // Escolher Forms
  procedure AbrirQueryHabilitado(pAbertura: TParametro);
  procedure FecharQueryHabilitado();
  procedure MarcarTodosForm(pCon:String);
  procedure IncluirFormularioPerfil(pFormulario: integer);

implementation

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMUsuarioPerfil.fdqryTB_USU_PERFIL.Close;
  DMUsuarioPerfil.fdqryTB_USU_PERFIL.ParamByName('upl_id').AsInteger := pAbertura.pInteger01;
  DMUsuarioPerfil.fdqryTB_USU_PERFIL.Open;
  AbrirQueryPerfilForm(pAbertura);
end;

procedure AbrirQueryPerfilForm(pAbertura: TParametro);
begin
  DMUsuarioPerfil.fdqryTB_USU_PERFIL_FORM.Close;
  DMUsuarioPerfil.fdqryTB_USU_PERFIL_FORM.ParamByName('uplf_usu_perfil').AsInteger := pAbertura.pInteger01;
  DMUsuarioPerfil.fdqryTB_USU_PERFIL_FORM.Open;
end;

procedure AbrirQueryLista;
begin
  DMUsuarioPerfil.fdqryLISTA_USU_PERFIL.Open();
end;

procedure FecharQueryLista;
begin
  DMUsuarioPerfil.fdqryLISTA_USU_PERFIL.Close;
  if (DMUsuarioPerfil.fdtrnsUsuPerfil.Active) then
    DMUsuarioPerfil.fdtrnsUsuPerfil.Commit;
end;

procedure FiltrarQuery(pCampo, pValor: String; TodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMUsuarioPerfil.fdqryLISTA_USU_PERFIL.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMUsuarioPerfil.fdqryLISTA_USU_PERFIL);
  DMUsuarioPerfil.fdqryLISTA_USU_PERFIL.SQL.Clear;
  DMUsuarioPerfil.fdqryLISTA_USU_PERFIL.SQL.Add(SqlPadrao);
  if (pValor <> EmptyStr) then
    DMUsuarioPerfil.fdqryLISTA_USU_PERFIL.SQL.Add(' where (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(TodaParte, '%'+pValor, pValor))+ '%')+')');
  DMUsuarioPerfil.fdqryLISTA_USU_PERFIL.SQL.Add(' order by tb_usu_perfil.upl_id desc');
  DMUsuarioPerfil.fdqryLISTA_USU_PERFIL.Open();
end;

procedure FinalizarCadastro(Botao, Acao: string);
begin
  if (Botao = 'CON') then
  begin
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMUsuarioPerfil.fdqryTB_USU_PERFIL.State in [dsEdit, dsInsert]) then
        DMUsuarioPerfil.fdqryTB_USU_PERFIL.Post;
      if (DMUsuarioPerfil.fdqryTB_USU_PERFIL_FORM.State in [dsEdit, dsInsert]) then
        DMUsuarioPerfil.fdqryTB_USU_PERFIL_FORM.Post;
      if (DMUsuarioPerfil.fdtrnsUsuPerfil.Active) then
        DMUsuarioPerfil.fdtrnsUsuPerfil.Commit;
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir Permissoes
      ExcluirPerfilForm(DMUsuarioPerfil.fdqryTB_USU_PERFILUPL_ID.AsInteger);
      // Excluir Usuairio
      DMUsuarioPerfil.fdqryTB_USU_PERFIL.Delete;
      if (DMUsuarioPerfil.fdtrnsUsuPerfil.Active) then
        DMUsuarioPerfil.fdtrnsUsuPerfil.Commit;
    end;
  end;
  if (Botao = 'CAN') then
  begin
    if (Acao = 'I') then
    begin
      // Excluir Permissoes
      ExcluirPerfilForm(DMUsuarioPerfil.fdqryTB_USU_PERFILUPL_ID.AsInteger);
      // Excluir Usuairio
      DMUsuarioPerfil.fdqryTB_USU_PERFIL.Delete;
      if (DMUsuarioPerfil.fdtrnsUsuPerfil.Active) then
        DMUsuarioPerfil.fdtrnsUsuPerfil.Commit;
    end
    else
    begin
      if (DMUsuarioPerfil.fdqryTB_USU_PERFIL.State in [dsEdit]) then
        DMUsuarioPerfil.fdqryTB_USU_PERFIL.Cancel;
      if (DMUsuarioPerfil.fdtrnsUsuPerfil.Active) then
        DMUsuarioPerfil.fdtrnsUsuPerfil.Rollback;
    end;

  end;
  DMUsuarioPerfil.fdqryTB_USU_PERFIL.Close;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMUsuarioPerfil.fdqryTB_USU_PERFIL.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMUsuarioPerfil.fdqryTB_USU_PERFIL.Insert;

    // 3 - Buscar o ultimo sequencial
    DMUsuarioPerfil.fdqryTB_USU_PERFILUPL_ID.AsInteger := ProximoID;

    // 4 - Preecher os campos chave

    // 5 - Aplicar um commit não cíclico
    DMUsuarioPerfil.fdqryTB_USU_PERFIL.Post;
    if (DMUsuarioPerfil.fdtrnsUsuPerfil.Active) then
      DMUsuarioPerfil.fdtrnsUsuPerfil.CommitRetaining;

    // 6 - Colocar o dataset em modo de edição
    DMUsuarioPerfil.fdqryTB_USU_PERFIL.Edit;

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMUsuarioPerfil.fdqryTB_USU_PERFIL.Edit;
    DMUsuarioPerfil.fdqryTB_USU_PERFIL_FORM.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

function ProximoID: Integer;
var
  Query: TFDQuery;
  proximo_id: Integer;
begin
  proximo_id := 1;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMUsuarioPerfil.fdtrnsUsuPerfil;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select max(tb_usu_perfil.upl_id) + 1 PROXIMO_ID from tb_usu_perfil ');
    Query.Open;
    if (Query.RecordCount > 0)and(Query.FieldByName('PROXIMO_ID').AsInteger <>0) then
      proximo_id := Query.FieldByName('PROXIMO_ID').AsInteger;
    if (DMUsuarioPerfil.fdtrnsUsuPerfil.Active) then
      DMUsuarioPerfil.fdtrnsUsuPerfil.Commit;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := proximo_id;
end;

procedure ExcluirPerfilForm(pUsuPerfil: integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMUsuarioPerfil.fdtrnsUsuPerfil;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from TB_USU_PERFIL_FORM        ');
    Query.SQL.Add(' where (uplf_usu_perfil = :uplf_usu_perfil) ');
    Query.ParamByName('uplf_usu_perfil').AsInteger := pUsuPerfil;
    Query.ExecSQL;
    if (DMUsuarioPerfil.fdtrnsUsuPerfil.Active) then
      DMUsuarioPerfil.fdtrnsUsuPerfil.CommitRetaining;
  finally
    FreeAndNil(Query);
  end;
end;

procedure MarcarTodasPermissoes(pCon:String);
begin
  DMUsuarioPerfil.fdqryTB_USU_PERFIL_FORM.First;
  while (not (DMUsuarioPerfil.fdqryTB_USU_PERFIL_FORM.Eof)) do
  begin
    DMUsuarioPerfil.fdqryTB_USU_PERFIL_FORM.Edit;
    DMUsuarioPerfil.fdqryTB_USU_PERFIL_FORMUPLF_INCLUIR.AsString := pCon;
    DMUsuarioPerfil.fdqryTB_USU_PERFIL_FORMUPLF_ALTERAR.AsString := pCon;
    DMUsuarioPerfil.fdqryTB_USU_PERFIL_FORMUPLF_EXCLUIR.AsString := pCon;
    DMUsuarioPerfil.fdqryTB_USU_PERFIL_FORMUPLF_CANCELAR.AsString := pCon;
    DMUsuarioPerfil.fdqryTB_USU_PERFIL_FORM.post;
    DMUsuarioPerfil.fdqryTB_USU_PERFIL_FORM.Next;
  end;
  if (DMUsuarioPerfil.fdtrnsUsuPerfil.Active) then
    DMUsuarioPerfil.fdtrnsUsuPerfil.CommitRetaining;
end;

procedure AbrirQueryPesquisa;
begin
  DMUsuarioPerfil.fdqryTB_USU_PERFIL_PESQUISA.Open();
end;

procedure FecharQueryPesquisa;
begin
  DMUsuarioPerfil.fdqryTB_USU_PERFIL_PESQUISA.Close;
  if (DMUsuarioPerfil.fdtrnsUsuPerfil.Active) then
    DMUsuarioPerfil.fdtrnsUsuPerfil.Commit;
end;

// Escolher Forms

procedure AbrirQueryHabilitado(pAbertura: TParametro);
begin
  DMUsuarioPerfil.fdqryTB_FORMULARIO_HABILITADO.Close;
  DMUsuarioPerfil.fdqryTB_FORMULARIO_HABILITADO.ParamByName('form_habilitar').AsString := 'S';
  DMUsuarioPerfil.fdqryTB_FORMULARIO_HABILITADO.ParamByName('uplf_usu_perfil').AsInteger := pAbertura.pInteger01;
  DMUsuarioPerfil.fdqryTB_FORMULARIO_HABILITADO.Open;
end;

procedure FecharQueryHabilitado();
begin
  DMUsuarioPerfil.fdqryTB_FORMULARIO_HABILITADO.Close;
  if (DMUsuarioPerfil.fdtrnsUsuPerfil.Active) then
    DMUsuarioPerfil.fdtrnsUsuPerfil.Commit;
end;

procedure MarcarTodosForm (pCon:String);
begin
  DMUsuarioPerfil.fdqryTB_FORMULARIO_HABILITADO.First;
  while (not (DMUsuarioPerfil.fdqryTB_FORMULARIO_HABILITADO.Eof)) do
  begin
    DMUsuarioPerfil.fdqryTB_FORMULARIO_HABILITADO.Edit;
    DMUsuarioPerfil.fdqryTB_FORMULARIO_HABILITADO.FieldByName('form_escolher').Value:=pCon;
    DMUsuarioPerfil.fdqryTB_FORMULARIO_HABILITADO.post;
    DMUsuarioPerfil.fdqryTB_FORMULARIO_HABILITADO.Next;
  end;
  if (DMUsuarioPerfil.fdtrnsUsuPerfil.Active) then
     DMUsuarioPerfil.fdtrnsUsuPerfil.CommitRetaining;
end;

procedure IncluirFormularioPerfil(pFormulario: integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMUsuarioPerfil.fdtrnsUsuPerfil;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('insert into TB_USU_PERFIL_FORM (UPLF_USU_PERFIL,     ');
    Query.SQL.Add('                                UPLF_FORMULARIO,     ');
    Query.SQL.Add('                                UPLF_INCLUIR,        ');
    Query.SQL.Add('                                UPLF_ALTERAR,        ');
    Query.SQL.Add('                                UPLF_EXCLUIR,        ');
    Query.SQL.Add('                                UPLF_CANCELAR)       ');
    Query.SQL.Add('                       values (:UPLF_USU_PERFIL,     ');
    Query.SQL.Add('                               :UPLF_FORMULARIO,     ');
    Query.SQL.Add('                               :UPLF_INCLUIR,        ');
    Query.SQL.Add('                               :UPLF_ALTERAR,        ');
    Query.SQL.Add('                               :UPLF_EXCLUIR,        ');
    Query.SQL.Add('                               :UPLF_CANCELAR)       ');

    Query.ParamByName('UPLF_USU_PERFIL').AsInteger := DMUsuarioPerfil.fdqryTB_USU_PERFILUPL_ID.AsInteger;
    Query.ParamByName('UPLF_FORMULARIO').AsInteger := pFormulario;
    Query.ParamByName('UPLF_INCLUIR').AsString := 'F';
    Query.ParamByName('UPLF_ALTERAR').AsString := 'F';
    Query.ParamByName('UPLF_EXCLUIR').AsString := 'F';
    Query.ParamByName('UPLF_CANCELAR').AsString := 'F';
    Query.ExecSQL;

    if (DMUsuarioPerfil.fdtrnsUsuPerfil.Active) then
      DMUsuarioPerfil.fdtrnsUsuPerfil.CommitRetaining;

  finally
    FreeAndNil(Query);
  end;
end;

end.
