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

  procedure AbrirQueryPesquisa;
  procedure FecharQueryPesquisa;

  var
    QryAnterior, QryNovo: TFDQuery;

implementation

uses UClassAuditoria, UClassEmpresa, UDMEmpresa;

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
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir grupo das Empresas que herdam dessa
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

procedure AbrirQueryPesquisa;
begin
  DMProdMarca.fdqryPESQUISAR_MARCA.Close;
  DMProdMarca.fdqryPESQUISAR_MARCA.ParamByName('pmar_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMProdMarca.fdqryPESQUISAR_MARCA.Open();
end;

procedure FecharQueryPesquisa;
begin
  DMProdMarca.fdqryPESQUISAR_MARCA.Close;
end;

end.
