unit UClassBanco;

interface

uses UClassGlobal, UDMBanco, DB, FireDAC.Comp.Client, UDMBase, SysUtils;

Type
  TBanco = Class
  Protected
    FBcoCodigoBanco: string;
    FBcoNomeBanco: string;
    FBcoNomeInstituicao: string;
    FBcoSite: string;

  Published
    property BcoCodigoBanco : string read FBcoCodigoBanco write FBcoCodigoBanco;
    property BcoNomeBanco : string read FBcoNomeBanco write FBcoNomeBanco;
    property BcoNomeInstituicao : string read FBcoNomeInstituicao write FBcoNomeInstituicao;
    property BcoSite : string read FBcoSite write FBcoSite;
  End;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  function RetornarDadosBanco(pCodBanco: string): TBanco;
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  procedure AbrirQueryLookups();

  implementation

uses
  UClassCidade;

procedure AbrirQueryLista;
begin
  // Abrir Query Lookup Banco
  DMBanco.fdqryLISTA_BANCO.Open();
  // Abrir Query Lookup Cidade
  UClassCidade.AbrirQueryLista;
end;

procedure FecharQueryLista;
begin
  DMBanco.fdqryLISTA_BANCO.Close;

  // Fechar Query Lookup Cidade
  UClassCidade.FecharQueryLista;

  if (DMBanco.fdtrnsBanco.Active) then
    DMBanco.fdtrnsBanco.Commit;
end;

procedure AbrirQueryLookups();
begin
  // Abrir Query Lookup Cidade
  UClassCidade.AbrirQueryLista;
end;

function RetornarDadosBanco(pCodBanco: string): TBanco;
var
  Query: TFDQuery;
  Banco: TBanco;
begin
  Banco := TBanco.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBanco.fdtrnsBanco;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select ');
    Query.SQL.Add('  tb_banco.bco_codigo_banco, ');
    Query.SQL.Add('  tb_banco.bco_nome_banco, ');
    Query.SQL.Add('  tb_banco.bco_nome_instituicao, ');
    Query.SQL.Add('  tb_banco.bco_site ');
    Query.SQL.Add('from tb_banco ');
    Query.SQL.Add('where ');
    Query.SQL.Add('  (tb_banco.bco_codigo_banco = :bco_codigo_banco) ');
    Query.ParamByName('bco_codigo_banco').AsString := pCodBanco;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      Banco.BcoCodigoBanco := Query.FieldByName('bco_codigo_banco').AsString;
      Banco.BcoNomeBanco := Query.FieldByName('bco_nome_banco').AsString;
      Banco.BcoNomeInstituicao := Query.FieldByName('bco_nome_instituicao').AsString;
      Banco.BcoSite := Query.FieldByName('bco_site').AsString;
    end
    else
      Banco.BcoCodigoBanco := EmptyStr;
    Query.Close;
    if (DMBanco.fdtrnsBanco.Active) then
      DMBanco.fdtrnsBanco.Commit;
  finally
    FreeAndNil(Query);
  end;
  Result := Banco;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMBanco.fdqryLISTA_BANCO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMBanco.fdqryLISTA_BANCO);
  DMBanco.fdqryLISTA_BANCO.SQL.Clear;
  DMBanco.fdqryLISTA_BANCO.SQL.Add(SqlPadrao);
  if (pValor <> EmptyStr) then
    DMBanco.fdqryLISTA_BANCO.SQL.Add(' where (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');
  DMBanco.fdqryLISTA_BANCO.SQL.Add(' order by tb_banco.bco_codigo_banco');
  DMBanco.fdqryLISTA_BANCO.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMBanco.fdqryTB_BANCO.Close;
  DMBanco.fdqryTB_BANCO.ParamByName('bco_codigo_banco').AsString := pAbertura.pString01;
  DMBanco.fdqryTB_BANCO.Open;
end;

procedure FinalizarCadastro(Botao, Acao: string);
begin
  if (Botao = 'CON') then
  begin
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMBanco.fdqryTB_BANCO.State in [dsEdit, dsInsert]) then
        DMBanco.fdqryTB_BANCO.Post;
      if (DMBanco.fdtrnsBanco.Active) then
        DMBanco.fdtrnsBanco.Commit;
    end
    else
    if (Acao = 'E') then
    begin
      DMBanco.fdqryTB_BANCO.Delete;
      if (DMBanco.fdtrnsBanco.Active) then
        DMBanco.fdtrnsBanco.Commit;
    end;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMBanco.fdqryTB_BANCO.State in [dsEdit]) then
      DMBanco.fdqryTB_BANCO.Cancel;
    if (DMBanco.fdtrnsBanco.Active) then
      DMBanco.fdtrnsBanco.Rollback;
  end;
  DMBanco.fdqryTB_BANCO.Close;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMBanco.fdqryTB_BANCO.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pString01 := EmptyStr;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMBanco.fdqryTB_BANCO.Insert;


  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMBanco.fdqryTB_BANCO.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

end.
