unit UClassClienteGrupo;

interface

uses UClassGlobal, UDMClienteGrupo, DB, FireDAC.Comp.Client, UDMBase, SysUtils, System.Classes;

Type
  TClienteGrupo = Class
  Protected
    FCGruId: Integer;
    FCGruDescricao: string;

  Published
    property CGruId : Integer read FCGruId write FCGruId;
    property CGruDescricao : string read FCGruDescricao write FCGruDescricao;
  End;

  procedure AbrirQuery(pAbertura: TParametro);
  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure FinalizarCadastro(Botao, Acao: string);
  function RetornaQueryPesquisa : TFDQuery;
  procedure FecharQueryPesquisa;

  //Pesquisa
  function RetornaDadosGrupoCliente(pGrupo: Integer): TClienteGrupo;

  var
    // Querys para Lançar a Auditoria
    QryAnterior, QryNovo: TFDQuery;

implementation

uses UClassAuditoria, UClassEmpresa, UDMEmpresa;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMClienteGrupo.fdqryTB_CLIENTE_GRUPO.Close;
  DMClienteGrupo.fdqryTB_CLIENTE_GRUPO.ParamByName('clig_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMClienteGrupo.fdqryTB_CLIENTE_GRUPO.ParamByName('clig_id').AsInteger := pAbertura.pInteger01;
  DMClienteGrupo.fdqryTB_CLIENTE_GRUPO.Open;
end;

procedure AbrirQueryLista;
begin
  DMClienteGrupo.fdqryLISTA_CLIENTE_GRUPO.ParamByName('clig_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMClienteGrupo.fdqryLISTA_CLIENTE_GRUPO.Open();
end;

procedure FecharQueryLista;
begin
  DMClienteGrupo.fdqryLISTA_CLIENTE_GRUPO.Close;
  if (DMClienteGrupo.fdtrnsClienteGrupo.Active) then
    DMClienteGrupo.fdtrnsClienteGrupo.Commit;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMClienteGrupo.fdqryLISTA_CLIENTE_GRUPO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMClienteGrupo.fdqryLISTA_CLIENTE_GRUPO);
  DMClienteGrupo.fdqryLISTA_CLIENTE_GRUPO.SQL.Clear;
  DMClienteGrupo.fdqryLISTA_CLIENTE_GRUPO.SQL.Add(SqlPadrao);
  DMClienteGrupo.fdqryLISTA_CLIENTE_GRUPO.SQL.Add(' where ( tb_cliente_grupo.clig_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) +' )');
  if (pValor <> EmptyStr) then
    DMClienteGrupo.fdqryLISTA_CLIENTE_GRUPO.SQL.Add(' and (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');
  DMClienteGrupo.fdqryLISTA_CLIENTE_GRUPO.SQL.Add(' order by tb_cliente_grupo.clig_id desc ');
  DMClienteGrupo.fdqryLISTA_CLIENTE_GRUPO.Open();
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMClienteGrupo.fdtrnsClienteGrupo.StartTransaction;
  DMClienteGrupo.fdqryTB_CLIENTE_GRUPO.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMClienteGrupo.fdqryTB_CLIENTE_GRUPO.Insert;

    // 3 - Buscar o ultimo sequencial
    DMClienteGrupo.fdqryTB_CLIENTE_GRUPOCLIG_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMClienteGrupo.fdqryTB_CLIENTE_GRUPOCLIG_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_CLIENTE_GRUPO');
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMClienteGrupo.fdqryTB_CLIENTE_GRUPO.Edit;

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMClienteGrupo.fdtrnsClienteGrupo;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMClienteGrupo.fdqryTB_CLIENTE_GRUPO.SQL.Text;
    QryAnterior.ParamByName('clig_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('clig_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vCliGrupoID, vCliGrupoDes: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vCliGrupoID  := DMClienteGrupo.fdqryTB_CLIENTE_GRUPOCLIG_ID.AsString;
    vCliGrupoDes := DMClienteGrupo.fdqryTB_CLIENTE_GRUPOCLIG_DESCRICAO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMClienteGrupo.fdqryTB_CLIENTE_GRUPO.State in [dsEdit, dsInsert]) then
        DMClienteGrupo.fdqryTB_CLIENTE_GRUPO.Post;
    end
    else
    if (Acao = 'E') then
    begin
      DMClienteGrupo.fdqryLISTA_CLIENTE_GRUPO.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMClienteGrupo.fdqryTB_CLIENTE_GRUPO;
      UClassAuditoria.AuditarQuery('TB_CLIENTE_GRUPO', 'GRUPOS DE CLIENTES', vCliGrupoID, vCliGrupoDes, Acao, getNow, QryAnterior, QryNovo, DMClienteGrupo.fdtrnsClienteGrupo, TGlobal.GetInstance.UsuId);
    end;
    if (DMClienteGrupo.fdtrnsClienteGrupo.Active) then
      DMClienteGrupo.fdtrnsClienteGrupo.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMClienteGrupo.fdqryTB_CLIENTE_GRUPO.State in [dsEdit, dsInsert]) then
      DMClienteGrupo.fdqryTB_CLIENTE_GRUPO.Cancel;
    if (DMClienteGrupo.fdtrnsClienteGrupo.Active) then
      DMClienteGrupo.fdtrnsClienteGrupo.Rollback;
  end;
  DMClienteGrupo.fdqryTB_CLIENTE_GRUPO.Close;
end;

function RetornaQueryPesquisa : TFDQuery;
begin
  DMClienteGrupo.fdqryPESQUISA_GRUPO_CLIENTE.Close;
  DMClienteGrupo.fdqryPESQUISA_GRUPO_CLIENTE.ParamByName('clig_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  Result := DMClienteGrupo.fdqryPESQUISA_GRUPO_CLIENTE;
end;

procedure FecharQueryPesquisa;
begin
  DMClienteGrupo.fdqryPESQUISA_GRUPO_CLIENTE.Close;
end;

function RetornaDadosGrupoCliente(pGrupo: Integer): TClienteGrupo;
var
  Query: TFDQuery;
  vGrupo: TClienteGrupo;
begin
  vGrupo := TClienteGrupo.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMClienteGrupo.fdtrnsClienteGrupo;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                   ');
    Query.SQL.Add('    tb_cliente_grupo.clig_id,                             ');
    Query.SQL.Add('    tb_cliente_grupo.clig_descricao                       ');
    Query.SQL.Add('from tb_cliente_grupo                                     ');
    Query.SQL.Add('where                                                     ');
    Query.SQL.Add('      (tb_cliente_grupo.clig_empresa  = :clig_empresa)    ');
    Query.SQL.Add('   and (tb_cliente_grupo.clig_id = :clig_id)              ');
    Query.ParamByName('clig_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('clig_id').AsInteger      := pGrupo;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vGrupo.CGruId := Query.FieldByName('clig_id').AsInteger;
      vGrupo.CGruDescricao := Query.FieldByName('clig_descricao').AsString;
    end
    else
      vGrupo.CGruId          := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vGrupo;
end;

end.
