unit UClassFormulario;

interface

uses ActnMan, ActnList, FireDAC.Comp.Client, UDMBase, UDMFormulario, SysUtils, DB, Classes, Forms;

Type
  TFormulario = Class
  Protected
    FFormId: Integer;
    FFormDescricao: string;
    FFormAcao: string;

  Published
    property FormId : Integer read FFormId write FFormId;
    property FormDescricao : string read FFormDescricao write FFormDescricao;
    property FormAcao : string read FFormAcao write FFormAcao;
  End;

  procedure PreencherTabelaAcoes(PAcoes: TActionManager);//Atualiza Ações no BD
  procedure PreencherTabelaAcoesNovo(PAcoes: TActionManager);//Atualiza Ações no BD

  function ExisteAcao(NomeAcao: String): Boolean;
  procedure CadastraAcao(NomeAcao, DescricaoAcao: String; pHabilitar: String = 'S');
  function UltimoCodigoAcao: Integer;
  procedure AbrirQuery();
  procedure SalvarFormularios();
  procedure CancelarFormularios();
  function VerificarFormularioHabilitado(pNomeAcao: String): Boolean;
  procedure MarcarDesmarcarFormularios(pSituacao: string);
  function RetornaDadosFormulario(pForm: Integer): TFormulario;
  procedure AtualizarAcaoRelatorio(NomeAcao, pNovoNome, DescricaoAcao: String);
  procedure DeletarAcoes(pListaAcoes: String);

implementation

uses
  UClassGlobal;

procedure PreencherTabelaAcoes(PAcoes: TActionManager);//Atualiza Ações no BD
var
  i: Integer;
  Query: TFDQuery;
  vResult: TComponent;
  vStrAcoes: String;
  procedure MontarStrAcoes(pAcao: String);
  begin
    if (vStrAcoes <> EmptyStr) then
      vStrAcoes := vStrAcoes + ', ';

    vStrAcoes := vStrAcoes + QuotedStr(pAcao);
  end;
begin
  vStrAcoes := EmptyStr;
  for i := 0 to Pred(PAcoes.ActionCount) do
  begin
    MontarStrAcoes(PAcoes.Actions[i].Name);

    if (PAcoes.Actions[i].Category = 'Configurações') or (PAcoes.Actions[i].Name = 'act_Sis_Sair') or (PAcoes.Actions[i].Name = 'act_Sis_Logoff') or (PAcoes.Actions[i].Name = 'act_Cad_Outros') then
      Continue;

    if not(ExisteAcao(TAction(PAcoes.Actions[i]).Name)) then
      CadastraAcao(TAction(PAcoes.Actions[i]).Name, TAction(PAcoes.Actions[i]).Category + ' - ' + TAction(PAcoes.Actions[i]).Caption);
  end;

  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMFormulario.fdtrnsFormulario;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                    ');
    Query.SQL.Add('     relatorioarquivo.cdarquivo,           ');
    Query.SQL.Add('     relatorioarquivo.nome,                ');
    Query.SQL.Add('     relatoriopasta.nome as pasta          ');
    Query.SQL.Add(' from relatorioarquivo                     ');
    Query.SQL.Add('    left outer join relatoriopasta on (relatorioarquivo.cdpastamae = relatoriopasta.cdpasta) ');
    Query.SQL.Add(' where                                     ');
    Query.SQL.Add('    (coalesce(relatoriopasta.invisivel, ''N'') <> ''S'')    ');
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      while not(Query.eof) do
      begin
        MontarStrAcoes(Query.FieldByName('cdarquivo').AsString);
        if not(ExisteAcao(Query.FieldByName('cdarquivo').AsString)) then
          CadastraAcao(Query.FieldByName('cdarquivo').AsString, 'Relatório - ' + Query.FieldByName('pasta').AsString + ' - ' + Query.FieldByName('nome').AsString, 'S');
        Query.Next;
      end;
    end;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;

  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMFormulario.fdtrnsFormulario;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                    ');
    Query.SQL.Add('     sqlarquivo.cdarquivo,           ');
    Query.SQL.Add('     sqlarquivo.nome,                ');
    Query.SQL.Add('     sqlpasta.nome as pasta          ');
    Query.SQL.Add(' from sqlarquivo                     ');
    Query.SQL.Add('    left outer join sqlpasta on (sqlarquivo.cdpastamae = sqlpasta.cdpasta) ');
    Query.SQL.Add(' where                                     ');
    Query.SQL.Add('    (coalesce(sqlpasta.invisivel, ''N'') <> ''S'')    ');
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      while not(Query.eof) do
      begin
        MontarStrAcoes(Query.FieldByName('cdarquivo').AsString);
        if not(ExisteAcao(Query.FieldByName('cdarquivo').AsString)) then
          CadastraAcao(Query.FieldByName('cdarquivo').AsString, 'Tela - ' + Query.FieldByName('pasta').AsString + ' - ' + Query.FieldByName('nome').AsString, 'S');
        Query.Next;
      end;
    end;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;

  // Excluir formularios que não existam no ActionManager
  DeletarAcoes(vStrAcoes);
end;

procedure PreencherTabelaAcoesNovo(PAcoes: TActionManager);//Atualiza Ações no BD
var
  i: Integer;
  Query: TFDQuery;
  vResult: TComponent;
  vStrAcoes: String;
  procedure MontarStrAcoes(pAcao: String);
  begin
    if (vStrAcoes <> EmptyStr) then
      vStrAcoes := vStrAcoes + ', ';

    vStrAcoes := vStrAcoes + QuotedStr(pAcao);
  end;
begin
  vStrAcoes := EmptyStr;
  for i := 0 to Pred(PAcoes.ActionCount) do
  begin
    MontarStrAcoes(PAcoes.Actions[i].Name);

    if (PAcoes.Actions[i].Category = 'Configurações') or (PAcoes.Actions[i].Name = 'act_Sis_Sair') or (PAcoes.Actions[i].Name = 'act_Sis_Logoff') or (PAcoes.Actions[i].Name = 'act_Cad_Outros') then
      Continue;

    if not(ExisteAcao(TAction(PAcoes.Actions[i]).Name)) then
      CadastraAcao(TAction(PAcoes.Actions[i]).Name, TAction(PAcoes.Actions[i]).Category + ' - ' + TAction(PAcoes.Actions[i]).Caption);
  end;

  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMFormulario.fdtrnsFormulario;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                    ');
    Query.SQL.Add('     relatorioarquivo.cdarquivo,           ');
    Query.SQL.Add('     relatorioarquivo.nome,                ');
    Query.SQL.Add('     relatoriopasta.nome as pasta          ');
    Query.SQL.Add(' from relatorioarquivo                     ');
    Query.SQL.Add('    left outer join relatoriopasta on (relatorioarquivo.cdpastamae = relatoriopasta.cdpasta) ');
    Query.SQL.Add(' where                                     ');
    Query.SQL.Add('    (coalesce(relatoriopasta.invisivel, ''N'') <> ''S'')    ');
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      while not(Query.eof) do
      begin
        MontarStrAcoes(Query.FieldByName('cdarquivo').AsString);
        if not(ExisteAcao(Query.FieldByName('cdarquivo').AsString)) then
          CadastraAcao(Query.FieldByName('cdarquivo').AsString, 'Relatório - ' + Query.FieldByName('pasta').AsString + ' - ' + Query.FieldByName('nome').AsString, 'S');
        Query.Next;
      end;
    end;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;

  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMFormulario.fdtrnsFormulario;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                    ');
    Query.SQL.Add('     sqlarquivo.cdarquivo,           ');
    Query.SQL.Add('     sqlarquivo.nome,                ');
    Query.SQL.Add('     sqlpasta.nome as pasta          ');
    Query.SQL.Add(' from sqlarquivo                     ');
    Query.SQL.Add('    left outer join sqlpasta on (sqlarquivo.cdpastamae = sqlpasta.cdpasta) ');
    Query.SQL.Add(' where                                     ');
    Query.SQL.Add('    (coalesce(sqlpasta.invisivel, ''N'') <> ''S'')    ');
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      while not(Query.eof) do
      begin
        MontarStrAcoes(Query.FieldByName('cdarquivo').AsString);
        if not(ExisteAcao(Query.FieldByName('cdarquivo').AsString)) then
          CadastraAcao(Query.FieldByName('cdarquivo').AsString, 'Tela - ' + Query.FieldByName('pasta').AsString + ' - ' + Query.FieldByName('nome').AsString, 'S');
        Query.Next;
      end;
    end;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;

  // Excluir formularios que não existam no ActionManager
  DeletarAcoes(vStrAcoes);
end;

procedure DeletarAcoes(pListaAcoes: String);
var
  Query: TFDQuery;
  vSql: String;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMFormulario.fdtrnsFormulario;
    Query.Close;
    Query.SQL.Clear;
    vSql := ' delete from TB_USU_PERMISSOES                             ' +
            ' where (UPER_FORMULARIO in                              ' +
            '           (select FORM_ID from TB_FORMULARIO              ' +
            '             where not(FORM_ACAO in (' + pListaAcoes + ')) ' +
            '            )                                              ' +
            '           )                                               ';
    Query.SQL.Text := vSql;
    Query.ExecSQL;
    if (DMFormulario.fdtrnsFormulario.Active) then
      DMFormulario.fdtrnsFormulario.CommitRetaining;

    Query.Close;
    Query.SQL.Clear;
    vSql := ' delete from TB_USU_PERFIL_FORM                           ' +
            ' where (UPLF_FORMULARIO in                             ' +
            '           (select FORM_ID from TB_FORMULARIO             ' +
            '             where not(FORM_ACAO in (' + pListaAcoes + '))' +
            '            )                                             ' +
            '           )                                              ';


    Query.SQL.Text := vSql;
    Query.ExecSQL;
    if (DMFormulario.fdtrnsFormulario.Active) then
      DMFormulario.fdtrnsFormulario.CommitRetaining;

    Query.Close;
    Query.SQL.Clear;
    vSql := ' delete from TB_FORMULARIO                       ' +
            ' where not(FORM_ACAO in (' + pListaAcoes + '))   ';
    Query.SQL.Text := vSql;
    Query.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + 'sqlteste.text');
    Query.ExecSQL;

    if (DMFormulario.fdtrnsFormulario.Active) then
      DMFormulario.fdtrnsFormulario.Commit;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

function ExisteAcao(NomeAcao: String): Boolean;
var
  Query: TFDQuery;
  existe: Boolean;
begin
  existe := false;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMFormulario.fdtrnsFormulario;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select tb_formulario.form_id from tb_formulario where (tb_formulario.form_acao = :form_acao)');
    Query.ParamByName('form_acao').AsString := NomeAcao;
    Query.Open;
    if (Query.RecordCount > 0) then
      existe := True;
    if (DMFormulario.fdtrnsFormulario.Active) then
      DMFormulario.fdtrnsFormulario.Commit;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := existe;
end;

procedure CadastraAcao(NomeAcao, DescricaoAcao: String; pHabilitar: String = 'S');
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMFormulario.fdtrnsFormulario;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('insert into tb_formulario (form_id, form_acao, form_descricao, form_escolher, form_habilitar) ');
    Query.SQL.Add('values (:form_id, :form_acao, :form_descricao, :form_escolher, :form_habilitar) ');
    Query.ParamByName('form_id').AsInteger := UltimoCodigoAcao() + 1;
    Query.ParamByName('form_acao').AsString := NomeAcao;
    Query.ParamByName('form_descricao').AsString := DescricaoAcao;
    Query.ParamByName('form_escolher').AsString := 'F';
    Query.ParamByName('form_habilitar').AsString := pHabilitar; //'F';
    Query.ExecSQL;
    if (DMFormulario.fdtrnsFormulario.Active) then
      DMFormulario.fdtrnsFormulario.Commit;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

function UltimoCodigoAcao: Integer;
var
  Query: TFDQuery;
  proximo_id: Integer;
begin
  proximo_id := 1;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMFormulario.fdtrnsFormulario;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select max(form_id)as ULTIMO_ID from tb_formulario ');
    Query.Open;
    if (Query.RecordCount > 0) then
      proximo_id := Query.FieldByName('ULTIMO_ID').AsInteger;
    if (DMFormulario.fdtrnsFormulario.Active) then
      DMFormulario.fdtrnsFormulario.Commit;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := proximo_id;
end;

procedure AbrirQuery();
begin
  DMFormulario.fdqryTB_FORMULARIO.Close;
  DMFormulario.fdqryTB_FORMULARIO.Open;
end;

procedure SalvarFormularios();
begin
  if (DMFormulario.fdqryTB_FORMULARIO.State in [dsEdit, dsInsert]) then
    DMFormulario.fdqryTB_FORMULARIO.Post;
  if (DMFormulario.fdtrnsFormulario.Active) then
    DMFormulario.fdtrnsFormulario.Commit;
end;

procedure CancelarFormularios();
begin
  if (DMFormulario.fdqryTB_FORMULARIO.State in [dsEdit, dsInsert]) then
    DMFormulario.fdqryTB_FORMULARIO.Cancel;
  if (DMFormulario.fdtrnsFormulario.Active) then
    DMFormulario.fdtrnsFormulario.Rollback;
end;

function VerificarFormularioHabilitado(pNomeAcao: String): Boolean;
var
  Query: TFDQuery;
  Habilitado: Boolean;
begin
  if (TGLobal.GetInstance.Demo) then
  begin
    Result := True;
    exit;
  end;
  Habilitado := false;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMFormulario.fdtrnsFormulario;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                         ');
    Query.SQL.Add('      tb_formulario.form_id,                    ');
    Query.SQL.Add('      tb_formulario.form_habilitar              ');
    Query.SQL.Add(' from tb_formulario                             ');
    Query.SQL.Add('  where (tb_formulario.form_acao = :form_acao)  ');
    Query.ParamByName('form_acao').AsString := pNomeAcao;
    Query.Open;
    if (Query.RecordCount > 0) and (Query.FieldByName('form_habilitar').AsString = 'S')then
      Habilitado := True;
    if (DMFormulario.fdtrnsFormulario.Active) then
      DMFormulario.fdtrnsFormulario.Commit;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := Habilitado;
end;

procedure MarcarDesmarcarFormularios(pSituacao: string);
var
  registro: TBookmark;
begin
  registro := DMFormulario.fdqryTB_FORMULARIO.GetBookmark;
  DMFormulario.fdqryTB_FORMULARIO.DisableControls;
  try
    DMFormulario.fdqryTB_FORMULARIO.First;
    while (not (DMFormulario.fdqryTB_FORMULARIO.Eof)) do
    begin
      DMFormulario.fdqryTB_FORMULARIO.Edit;
      DMFormulario.fdqryTB_FORMULARIOFORM_HABILITAR.AsString := pSituacao;
      DMFormulario.fdqryTB_FORMULARIO.post;
      DMFormulario.fdqryTB_FORMULARIO.Next;
    end;
    if (DMFormulario.fdtrnsFormulario.Active) then
      DMFormulario.fdtrnsFormulario.CommitRetaining;
  finally
    if (Registro <> nil) and (DMFormulario.fdqryTB_FORMULARIO.RecordCount > 0) then
    begin
      DMFormulario.fdqryTB_FORMULARIO.GotoBookmark(Registro);
      DMFormulario.fdqryTB_FORMULARIO.FreeBookmark(Registro);
    end;
    DMFormulario.fdqryTB_FORMULARIO.EnableControls;
  end;
end;

function RetornaDadosFormulario(pForm: Integer): TFormulario;
var
  Query: TFDQuery;
  vForm: TFormulario;
begin
  vForm := TFormulario.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMFormulario.fdtrnsFormulario;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                   ');
    Query.SQL.Add('    tb_formulario.form_id,                                ');
    Query.SQL.Add('    tb_formulario.form_descricao,                         ');
    Query.SQL.Add('    tb_formulario.form_acao                               ');
    Query.SQL.Add('from tb_formulario                                        ');
    Query.SQL.Add('where                                                     ');
    Query.SQL.Add('    (tb_formulario.form_id = :form_id)                    ');
    Query.ParamByName('form_id').AsInteger      := pForm;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vForm.FormId        := Query.FieldByName('form_id').AsInteger;
      vForm.FormDescricao := Query.FieldByName('form_descricao').AsString;
      vForm.FormAcao      := Query.FieldByName('form_acao').AsString;
    end
    else
      vForm.FormId          := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vForm;
end;

procedure AtualizarAcaoRelatorio(NomeAcao, pNovoNome, DescricaoAcao: String);
var
  Query: TFDQuery;
begin
  if not(ExisteAcao(NomeAcao)) then
  begin
    CadastraAcao(NomeAcao, DescricaoAcao, 'S');
    exit;
  end;

  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMFormulario.fdtrnsFormulario;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_FORMULARIO                  ');
    Query.SQL.Add(' set           ');
    Query.SQL.Add('     FORM_ACAO      = :NOVO_ACAO, ');
    Query.SQL.Add('     FORM_DESCRICAO = :FORM_DESCRICAO  ');
    Query.SQL.Add(' where (FORM_ACAO = :FORM_ACAO)            ');

    Query.ParamByName('form_acao').AsString := NomeAcao;
    Query.ParamByName('NOVO_ACAO').AsString := pNovoNome;
    Query.ParamByName('form_descricao').AsString := DescricaoAcao;
    Query.ExecSQL;
    if (DMFormulario.fdtrnsFormulario.Active) then
      DMFormulario.fdtrnsFormulario.Commit;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;


end.
