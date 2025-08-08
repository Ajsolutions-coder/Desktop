unit UClassUnidadeMedida;

interface

uses UClassGlobal, UDMUnidadeMedida, DB, FireDAC.Comp.Client, UDMBase, SysUtils;

Type
  TUnidadeMedida = Class
  Protected
    FUnSigla: string;
    FUnDescricao: string;
    FUnFracionado: string;

  Published
    property UnSigla : string read FUnSigla write FUnSigla;
    property UnDescricao : string read FUnDescricao write FUnDescricao;
    property UnFracionado : string read FUnFracionado write FUnFracionado;
  End;
  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure AbrirQueryPesquisa;
  procedure FecharQueryPesquisa;
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  function RetornarDadosUnidadeMedida(pUnSigla: string): TUnidadeMedida;

  var
    QryAnterior, QryNovo: TFDQuery;

implementation



procedure AbrirQueryLista;
begin
  DMUnidadeMedida.fdqryLISTA_UNIDADE_MEDIDA.Close;
  DMUnidadeMedida.fdqryLISTA_UNIDADE_MEDIDA.Open();
end;

procedure FecharQueryLista;
begin
  DMUnidadeMedida.fdqryLISTA_UNIDADE_MEDIDA.Close;
  if (DMUnidadeMedida.fdtrnsUnidadeMedida.Active) then
    DMUnidadeMedida.fdtrnsUnidadeMedida.Commit;
end;

procedure AbrirQueryPesquisa;
begin
  DMUnidadeMedida.fdqryPESQUISA_UNIDADE_MEDIDA.Close;
  DMUnidadeMedida.fdqryPESQUISA_UNIDADE_MEDIDA.Open();
end;

procedure FecharQueryPesquisa;
begin
  DMUnidadeMedida.fdqryPESQUISA_UNIDADE_MEDIDA.Close;
  if (DMUnidadeMedida.fdtrnsUnidadeMedida.Active) then
    DMUnidadeMedida.fdtrnsUnidadeMedida.Commit;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMUnidadeMedida.fdqryLISTA_UNIDADE_MEDIDA.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMUnidadeMedida.fdqryLISTA_UNIDADE_MEDIDA);
  DMUnidadeMedida.fdqryLISTA_UNIDADE_MEDIDA.SQL.Clear;
  DMUnidadeMedida.fdqryLISTA_UNIDADE_MEDIDA.SQL.Add(SqlPadrao);
  if (pValor <> EmptyStr) then
    DMUnidadeMedida.fdqryLISTA_UNIDADE_MEDIDA.SQL.Add('  where (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');
  DMUnidadeMedida.fdqryLISTA_UNIDADE_MEDIDA.SQL.Add(' order by tb_unidade_medida.un_sigla desc');
  DMUnidadeMedida.fdqryLISTA_UNIDADE_MEDIDA.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMUnidadeMedida.fdqryTB_UNIDADE_MEDIDA.Close;
  DMUnidadeMedida.fdqryTB_UNIDADE_MEDIDA.ParamByName('un_sigla').AsString := pAbertura.pString01;
  DMUnidadeMedida.fdqryTB_UNIDADE_MEDIDA.Open;
end;

procedure FinalizarCadastro(Botao, Acao: string);
begin
  if (Botao = 'CON') then
  begin
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMUnidadeMedida.fdqryTB_UNIDADE_MEDIDA.State in [dsEdit, dsInsert]) then
        DMUnidadeMedida.fdqryTB_UNIDADE_MEDIDA.Post;
    end
    else
    if (Acao = 'E') then
    begin
      DMUnidadeMedida.fdqryTB_UNIDADE_MEDIDA.Delete;
    end;
    if (DMUnidadeMedida.fdtrnsUnidadeMedida.Active) then
      DMUnidadeMedida.fdtrnsUnidadeMedida.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMUnidadeMedida.fdqryTB_UNIDADE_MEDIDA.State in [dsEdit]) then
      DMUnidadeMedida.fdqryTB_UNIDADE_MEDIDA.Cancel;
    if (DMUnidadeMedida.fdtrnsUnidadeMedida.Active) then
      DMUnidadeMedida.fdtrnsUnidadeMedida.Rollback;
  end;
  DMUnidadeMedida.fdqryTB_UNIDADE_MEDIDA.Close;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMUnidadeMedida.fdtrnsUnidadeMedida.StartTransaction;
  DMUnidadeMedida.fdqryTB_UNIDADE_MEDIDA.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMUnidadeMedida.fdqryTB_UNIDADE_MEDIDA.Insert;


    // 4 - Preecher os campos chave

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMUnidadeMedida.fdqryTB_UNIDADE_MEDIDA.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

function RetornarDadosUnidadeMedida(pUnSigla: string): TUnidadeMedida;
var
  Query: TFDQuery;
  vUnidadeMedida: TUnidadeMedida;
begin
  vUnidadeMedida := TUnidadeMedida.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMUnidadeMedida.fdtrnsUnidadeMedida;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                                 ');
    Query.SQL.Add('    tb_unidade_medida.un_sigla,                                        ');
    Query.SQL.Add('    tb_unidade_medida.un_descricao,                                    ');
    Query.SQL.Add('    coalesce(tb_unidade_medida.un_fracionado, ''N'') as un_fracionado  ');
    Query.SQL.Add('from tb_unidade_medida                                                 ');
    Query.SQL.Add('where                                                                  ');
    Query.SQL.Add('   (tb_unidade_medida.un_sigla = ' + QuotedStr(pUnSigla) + ')          ');

    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vUnidadeMedida.UnSigla      :=   Query.FieldByName('un_sigla').AsString;
      vUnidadeMedida.UnDescricao  :=   Query.FieldByName('un_descricao').AsString;
      vUnidadeMedida.UnFracionado :=   Query.FieldByName('un_fracionado').AsString;
    end
    else
      vUnidadeMedida.UnSigla          := EmptyStr;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vUnidadeMedida;
end;

end.
