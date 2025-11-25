unit UClassCEST;

interface

uses UClassGlobal, UDMCest, DB, FireDAC.Comp.Client, UDMBase, SysUtils, Vcl.Forms,
     Vcl.Controls, Vcl.Dialogs;

type
  TCEST = Class
  Protected
    FCestCodigo: string;
    FCestNcm: string;
    FCestDescricao: string;
  Published
    property CestCodigo    : string   read FCestCodigo    write FCestCodigo;
    property CestNcm       : string   read FCestNcm       write FCestNcm;
    property CestDescricao : string   read FCestDescricao write FCestDescricao;
  End;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  function RetornarQueryPesquisa(): TFDQuery;
  procedure FecharQueryPesquisa();
  function RetornarDadosCEST(pCest, pNcm: string): TCEST;
  function EncontrarCestNcm(pNCM: string): TCEST;
  procedure AtualizarCESTProdutos();

  implementation

{ TCidade }

uses UDMCidade, UCadNCM, UClassProduto, UDMProduto;

procedure AbrirQueryLista;
begin
  DMCEST.fdqryLISTA_CEST.Open();
end;

procedure FecharQueryLista;
begin
  DMCEST.fdqryLISTA_CEST.Close;
  if (DMCEST.fdtrnsCEST.Active) then
    DMCEST.fdtrnsCEST.Commit;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMCEST.fdqryLISTA_CEST.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMCEST.fdqryLISTA_CEST);
  DMCEST.fdqryLISTA_CEST.SQL.Clear;
  DMCEST.fdqryLISTA_CEST.SQL.Add(SqlPadrao);
  if (pValor <> EmptyStr) then
    DMCEST.fdqryLISTA_CEST.SQL.Add(' where (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');
  DMCEST.fdqryLISTA_CEST.SQL.Add(' order by tb_cest.cest_codigo');
  DMCEST.fdqryLISTA_CEST.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMCEST.fdqryTB_CEST.Close;
  DMCEST.fdqryTB_CEST.ParamByName('cest_codigo').AsString := pAbertura.pString01;
  DMCEST.fdqryTB_CEST.ParamByName('cest_ncm').AsString := pAbertura.pString02;
  DMCEST.fdqryTB_CEST.Open;
end;

procedure FinalizarCadastro(Botao, Acao: string);
begin
  if (Botao = 'CON') then
  begin
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMCEST.fdqryTB_CEST.State in [dsEdit, dsInsert]) then
        DMCEST.fdqryTB_CEST.Post;
      if (DMCEST.fdtrnsCEST.Active) then
        DMCEST.fdtrnsCEST.Commit;
    end
    else
    if (Acao = 'E') then
    begin
      DMCEST.fdqryTB_CEST.Delete;
      if (DMCEST.fdtrnsCEST.Active) then
        DMCEST.fdtrnsCEST.Commit;
    end;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMCEST.fdqryTB_CEST.State in [dsEdit]) then
      DMCEST.fdqryTB_CEST.Cancel;
    if (DMCEST.fdtrnsCEST.Active) then
      DMCEST.fdtrnsCEST.Rollback;
  end;
  DMCEST.fdqryTB_CEST.Close;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMCEST.fdqryTB_CEST.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pString01 := EmptyStr;
    pAbertura.pString02 := EmptyStr;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMCEST.fdqryTB_CEST.Insert;
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMCEST.fdqryTB_CEST.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

function RetornarQueryPesquisa(): TFDQuery;
begin
  DMCEST.fdqryPESQUISA_CEST.Close;
  Result := DMCEST.fdqryPESQUISA_CEST;
end;

procedure FecharQueryPesquisa();
begin
  DMCEST.fdqryPESQUISA_CEST.Close;
end;

function RetornarDadosCEST(pCest, pNcm: string): TCEST;
var
  Query: TFDQuery;
  vCest: TCEST;
begin
  vCest := TCEST.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCEST.fdtrnsCEST;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                        ');
    Query.SQL.Add('    tb_cest.cest_codigo,                      ');
    Query.SQL.Add('    tb_cest.cest_descricao,                   ');
    Query.SQL.Add('    tb_cest.cest_ncm                          ');
    Query.SQL.Add('from tb_cest                                  ');
    Query.SQL.Add('where                                         ');

    if (pCest <> EmptyStr) then
      Query.SQL.Add('      (tb_cest.cest_codigo = ' + QuotedStr(pCest)+ ')  ');
    if (pCest <> EmptyStr) and (pNcm <> EmptyStr) then
      Query.SQL.Add('      and    ');
    if (pNcm <> EmptyStr) then
      Query.SQL.Add('      (tb_cest.cest_ncm = ' + QuotedStr(pNcm)+ ')      ');

    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vCest.CestCodigo     := Query.FieldByName('cest_codigo').AsString;
      vCest.CestNcm        := Query.FieldByName('cest_ncm').AsString;
      vCest.CestDescricao := Query.FieldByName('cest_descricao').AsString;
    end
    else
      vCest.FCestCodigo := EmptyStr;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vCest;
end;

function EncontrarCestNcm(pNCM: string): TCEST;
var
  Query: TFDQuery;
  vCest: TCEST;
  I: Integer;
begin
  vCest := TCEST.Create;
  vCest.CestCodigo := EmptyStr;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCEST.fdtrnsCEST;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                        ');
    Query.SQL.Add('    tb_cest.cest_codigo,                      ');
    Query.SQL.Add('    tb_cest.cest_descricao,                   ');
    Query.SQL.Add('    tb_cest.cest_ncm                          ');
    Query.SQL.Add('from tb_cest                                  ');
    Query.SQL.Add('where                                         ');
    Query.SQL.Add('    (tb_cest.cest_ncm = :cest_ncm)            ');
    vCest.CestCodigo := EmptyStr;
//    for I := 8 downto 0 do
//    begin
//      Query.Close;
//      Query.ParamByName('cest_ncm').AsString := Copy(pNCM, 01, I);
      Query.ParamByName('cest_ncm').AsString := pNCM;
      Query.Open();
      if (Query.RecordCount = 1) then
      begin
        vCest.CestCodigo    := Query.FieldByName('cest_codigo').AsString;
        vCest.CestNcm       := Query.FieldByName('cest_ncm').AsString;
        vCest.CestDescricao := Query.FieldByName('cest_descricao').AsString;
//        Break;
      end;
//    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vCest;
end;


procedure AtualizarCESTProdutos();
var
  Query: TFDQuery;
  vCest: TCEST;
  I: Integer;
  vParametro: TParametro;
begin
  vCest := TCEST.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCEST.fdtrnsCEST;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                                       ');
    Query.SQL.Add('     tb_produto.prd_id,                                                       ');
    Query.SQL.Add('     tb_produto.prd_ncm                                                       ');
    Query.SQL.Add(' from tb_produto                                                              ');
    Query.SQL.Add('    left outer join tb_produto_tributo on (tb_produto.prd_empresa = tb_produto_tributo.prdt_empresa) and (tb_produto.prd_id = tb_produto_tributo.prdt_produto) ');
    Query.SQL.Add(' where                                                                        ');
    Query.SQL.Add('       (tb_produto.prd_empresa = :prd_empresa)                                ');
    Query.SQL.Add('   and (tb_produto.prd_status <> ''I'')                                       ');
    if ((TGlobal.GetInstance.EmpCrt = 1) or (TGlobal.GetInstance.EmpCrt = 4)) then
      Query.SQL.Add('  and  (tb_produto_tributo.prdt_icms_csosn in (''201'', ''202'', ''203'', ''500'')) ')
    else
      Query.SQL.Add('  and  (tb_produto_tributo.prdt_icms_cst in (''60'', ''10'', ''30'', ''70'')) ');
    Query.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.Open();
    Query.First;
    while not(Query.Eof) do
    begin
      vCest := UClassCEST.EncontrarCestNcm(Query.FieldByName('prd_ncm').AsString);
      if (vCest.CestCodigo <> EmptyStr) then
      begin
        vParametro.pInteger01 := Query.FieldByName('prd_id').AsInteger;
        UClassProduto.IniciarCadastro('A', vParametro);
        try
          DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_CEST.AsString := vCest.CestCodigo;
          DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_CEST_NCM.AsString := vCest.CestNcm;
        finally
          UClassProduto.FinalizarCadastro('CON', 'A');
        end;
      end;
      Query.Next;
    end;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;
end.


