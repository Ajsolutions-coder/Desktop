unit UClassMovProdutoTipo;

interface

uses UClassGlobal, DB, FireDAC.Comp.Client, UDMBase, SysUtils;

type
  TMovProdutoTipo = Class
  Protected
    FmvptId: Integer;
    FmvptDescricao: string;

  Published
    property MvptId : integer read FmvptId write FmvptId;
    property MvptDescricao : string read FmvptDescricao write FmvptDescricao;
  End;
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  function RetornarQueryPesquisa(): TFDQuery;
  procedure FecharQueryPesquisa();
  function RetornarDadosMovProdutoTipo(pTipo: Integer): TMovProdutoTipo;

implementation

uses UDMMovProdutoTipo;


procedure AbrirQuery(pAbertura: TParametro);
begin
  DMMovProdutoTipo.fdqryTB_MOV_PRODUTO_TIPO.Close;
  DMMovProdutoTipo.fdqryTB_MOV_PRODUTO_TIPO.ParamByName('mvpt_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMMovProdutoTipo.fdqryTB_MOV_PRODUTO_TIPO.ParamByName('mvpt_id').AsInteger := pAbertura.pInteger01;
  DMMovProdutoTipo.fdqryTB_MOV_PRODUTO_TIPO.Open;
end;

procedure FinalizarCadastro(Botao, Acao: string);
begin
  if (Botao = 'CON') then
  begin
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMMovProdutoTipo.fdqryTB_MOV_PRODUTO_TIPO.State in [dsEdit, dsInsert]) then
        DMMovProdutoTipo.fdqryTB_MOV_PRODUTO_TIPO.Post;
      if (DMMovProdutoTipo.fdtrnsMovProdutoTipo.Active) then
        DMMovProdutoTipo.fdtrnsMovProdutoTipo.Commit;
    end
    else
    if (Acao = 'E') then
    begin
      DMMovProdutoTipo.fdqryTB_MOV_PRODUTO_TIPO.Delete;
      if (DMMovProdutoTipo.fdtrnsMovProdutoTipo.Active) then
        DMMovProdutoTipo.fdtrnsMovProdutoTipo.Commit;
    end;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMMovProdutoTipo.fdqryTB_MOV_PRODUTO_TIPO.State in [dsEdit]) then
      DMMovProdutoTipo.fdqryTB_MOV_PRODUTO_TIPO.Cancel;
    if (DMMovProdutoTipo.fdtrnsMovProdutoTipo.Active) then
      DMMovProdutoTipo.fdtrnsMovProdutoTipo.Rollback;
  end;
  DMMovProdutoTipo.fdqryTB_MOV_PRODUTO_TIPO.Close;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMMovProdutoTipo.fdqryTB_MOV_PRODUTO_TIPO.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);
    // 2 - Incluir o novo registro
    DMMovProdutoTipo.fdqryTB_MOV_PRODUTO_TIPO.Insert;
    DMMovProdutoTipo.fdqryTB_MOV_PRODUTO_TIPOMVPT_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    // 3 - Buscar o ultimo sequencial
    DMMovProdutoTipo.fdqryTB_MOV_PRODUTO_TIPOMVPT_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_MOV_PRODUTO_TIPO');
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMMovProdutoTipo.fdqryTB_MOV_PRODUTO_TIPO.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

function RetornarQueryPesquisa(): TFDQuery;
begin
  DMMovProdutoTipo.fdqryPESQUISA_MOV_PRODUTO_TIPO.Close;
  DMMovProdutoTipo.fdqryPESQUISA_MOV_PRODUTO_TIPO.ParamByName('mvpt_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  Result := DMMovProdutoTipo.fdqryPESQUISA_MOV_PRODUTO_TIPO;
end;

procedure FecharQueryPesquisa();
begin
  DMMovProdutoTipo.fdqryPESQUISA_MOV_PRODUTO_TIPO.Close;
end;

function RetornarDadosMovProdutoTipo(pTipo: Integer): TMovProdutoTipo;
var
  Query: TFDQuery;
  vMovProdutoTipo: TMovProdutoTipo;
begin
  vMovProdutoTipo := TMovProdutoTipo.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMMovProdutoTipo.fdtrnsMovProdutoTipo;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                   ');
    Query.SQL.Add('    tb_mov_produto_tipo.mvpt_empresa,                    ');
    Query.SQL.Add('    tb_mov_produto_tipo.mvpt_id,                         ');
    Query.SQL.Add('    tb_mov_produto_tipo.mvpt_descricao                   ');
    Query.SQL.Add('from tb_mov_produto_tipo                                 ');
    Query.SQL.Add('where                                                    ');
    Query.SQL.Add('   (                                                     ');
    Query.SQL.Add('      (tb_mov_produto_tipo.mvpt_empresa = :mvpt_empresa) ');
    Query.SQL.Add('   and                                                   ');
    Query.SQL.Add('      (tb_mov_produto_tipo.mvpt_id = :mvpt_id)           ');
    Query.SQL.Add('   )                                                     ');
    Query.ParamByName('mvpt_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('mvpt_id').AsInteger := pTipo;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vMovProdutoTipo.MvptId        := Query.FieldByName('mvpt_id').AsInteger;
      vMovProdutoTipo.MvptDescricao := Query.FieldByName('mvpt_descricao').AsString;
    end
    else
      vMovProdutoTipo.MvptId := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vMovProdutoTipo;
end;

end.
