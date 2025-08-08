unit UClassRegiao;

interface

uses UClassGlobal, DB, FireDAC.Comp.Client, UDMBase, SysUtils;

Type
  TRegiao = Class
  Protected
    FRegId       : Integer;
    FRegDescricao: string;

  Published
    property RegId        : Integer  read FRegId        write FRegId;
    property RegDescricao : string   read FRegDescricao write FRegDescricao;
  End;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  function ProximoID: Integer;
  procedure AbrirQuery(pAbertura: TParametro);
  function RetornaDadosRegiao(pRegiao: Integer): TRegiao;
  function RetornaQueryPesquisa(): TFDQuery;
  procedure FecharQueryPesquisa();

implementation

uses UDMRegiao, UClassAuditoria, UClassEmpresa, UDMEmpresa,
  UClassExportarCadastro;

procedure AbrirQueryLista;
begin
  DMRegiao.fdqryLISTA_REGIAO.Close();
  DMRegiao.fdqryLISTA_REGIAO.Open();
end;

procedure FecharQueryLista;
begin
  DMRegiao.fdqryLISTA_REGIAO.Close;
  if (DMRegiao.fdtrnsRegiao.Active) then
    DMRegiao.fdtrnsRegiao.Commit;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMRegiao.fdqryLISTA_REGIAO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMRegiao.fdqryLISTA_REGIAO);
  DMRegiao.fdqryLISTA_REGIAO.SQL.Clear;
  DMRegiao.fdqryLISTA_REGIAO.SQL.Add(SqlPadrao);
  if (pValor <> EmptyStr) then
    DMRegiao.fdqryLISTA_REGIAO.SQL.Add(' where (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');
  DMRegiao.fdqryLISTA_REGIAO.SQL.Add(' order by tb_regiao.reg_descricao');
  DMRegiao.fdqryLISTA_REGIAO.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMRegiao.fdqryTB_REGIAO.Close;
  DMRegiao.fdqryTB_REGIAO.ParamByName('reg_id').AsInteger := pAbertura.pInteger01;
  DMRegiao.fdqryTB_REGIAO.Open;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vRegiaoID, vRegiaoNome: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vRegiaoID   := DMRegiao.fdqryTB_REGIAOREG_ID.AsString;
    vRegiaoNome := DMRegiao.fdqryTB_REGIAOREG_DESCRICAO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMRegiao.fdqryTB_REGIAO.State in [dsEdit, dsInsert]) then
        DMRegiao.fdqryTB_REGIAO.Post;
    end
    else
    if (Acao = 'E') then
    begin
      DMRegiao.fdqryTB_REGIAO.Delete;
    end;

    if (DMRegiao.fdtrnsRegiao.Active) then
      DMRegiao.fdtrnsRegiao.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMRegiao.fdqryTB_REGIAO.State in [dsEdit, dsInsert]) then
      DMRegiao.fdqryTB_REGIAO.Cancel;
    if (DMRegiao.fdtrnsRegiao.Active) then
      DMRegiao.fdtrnsRegiao.Rollback;
  end;
  DMRegiao.fdqryTB_REGIAO.Close;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMRegiao.fdtrnsRegiao.StartTransaction;
  DMRegiao.fdqryTB_REGIAO.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMRegiao.fdqryTB_REGIAO.Insert;

    // 3 - Buscar o ultimo sequencial
    DMRegiao.fdqryTB_REGIAOREG_ID.AsInteger := UClassRegiao.proximoID();

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMRegiao.fdqryTB_REGIAO.Edit;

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
    Query.Transaction := DMRegiao.fdtrnsRegiao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select max(tb_regiao.reg_id) + 1 PROXIMO_ID from tb_regiao ');
    Query.Open;
    if (Query.RecordCount > 0)and(Query.FieldByName('PROXIMO_ID').AsInteger <>0) then
      proximo_id := Query.FieldByName('PROXIMO_ID').AsInteger;
    if (DMRegiao.fdtrnsRegiao.Active) then
      DMRegiao.fdtrnsRegiao.CommitRetaining;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := proximo_id;
end;

function RetornaDadosRegiao(pRegiao: Integer): TRegiao;
var
  Query: TFDQuery;
  vRegiao: TRegiao;
begin
  vRegiao := TRegiao.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMRegiao.fdtrnsRegiao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                   ');
    Query.SQL.Add('    tb_regiao.reg_id,                                     ');
    Query.SQL.Add('    tb_regiao.reg_descricao                               ');
    Query.SQL.Add('from tb_regiao                                            ');
    Query.SQL.Add('where                                                     ');
    Query.SQL.Add('    (tb_regiao.reg_id = :reg_id)                          ');
    Query.ParamByName('reg_id').AsInteger      := pRegiao;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vRegiao.RegId        := Query.FieldByName('reg_id').AsInteger;
      vRegiao.RegDescricao := Query.FieldByName('reg_descricao').AsString;
    end
    else
      vRegiao.RegId := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vRegiao;
end;

function RetornaQueryPesquisa(): TFDQuery;
begin
  Result := DMRegiao.fdqryPESQUISA_REGIAO;
end;

procedure FecharQueryPesquisa();
begin
  DMRegiao.fdqryPESQUISA_REGIAO.Close;
end;

end.
