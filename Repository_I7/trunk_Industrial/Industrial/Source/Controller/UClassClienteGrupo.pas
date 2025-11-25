unit UClassClienteGrupo;

interface

uses UClassGlobal, UDMClienteGrupo, DB, FireDAC.Comp.Client, UDMBase, SysUtils, System.Classes;

Type
  TClienteGrupo = Class
  Protected
    FCGruId: Integer;
    FCGruDescricao: string;
    FCGruTabelaPreco: Integer;
    FCGruLimiteCredito: Currency;

  Published
    property CGruId : Integer read FCGruId write FCGruId;
    property CGruDescricao : string read FCGruDescricao write FCGruDescricao;
    property CGruTabelaPreco : Integer read FCGruTabelaPreco write FCGruTabelaPreco;
    property CGruLimiteCredito : Currency read FCGruLimiteCredito write FCGruLimiteCredito;
  End;

  procedure AbrirQuery(pAbertura: TParametro);
  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure FinalizarCadastro(Botao, Acao: string);
  function RetornaQueryPesquisa : TFDQuery;
  procedure FecharQueryPesquisa;
  procedure AlterarLimiteClientes(pGrupo, pEmpresa: Integer; pLimite: Currency);

  //Pesquisa
  function RetornaDadosGrupoCliente(pGrupo: Integer): TClienteGrupo;

  // limites de creditos
  procedure AbrirListaLimite(pCliente: integer);
  procedure AbrirQueryLimite(pAbertura : TParametro);
  procedure IniciarCadastroLimite(Acao: String; pAbertura: TParametro);
  procedure FinalizarCadastroLimite(Botao, Acao: string);
  function RetornarLimiteGrupo(pGrupo, pEmpresa: Integer): Currency;

  var
    // Querys para Lançar a Auditoria
    QryAnterior, QryNovo: TFDQuery;
    QryLimiteAnterior, QryLimiteNovo : TFDQuery;

implementation

uses UClassAuditoria, UClassEmpresa, UDMEmpresa;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMClienteGrupo.fdqryTB_CLIENTE_GRUPO.Close;
  DMClienteGrupo.fdqryTB_CLIENTE_GRUPO.ParamByName('clig_id').AsInteger := pAbertura.pInteger01;
  DMClienteGrupo.fdqryTB_CLIENTE_GRUPO.Open;

  UClassClienteGrupo.AbrirListaLimite(DMClienteGrupo.fdqryTB_CLIENTE_GRUPOCLIG_ID.AsInteger);
end;

procedure AbrirQueryLista;
begin
  DMClienteGrupo.fdqryLISTA_CLIENTE_GRUPO.Close;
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
//  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMClienteGrupo.fdqryLISTA_CLIENTE_GRUPO);
  DMClienteGrupo.fdqryLISTA_CLIENTE_GRUPO.SQL.Clear;
  DMClienteGrupo.fdqryLISTA_CLIENTE_GRUPO.SQL.Add(SqlPadrao);
  DMClienteGrupo.fdqryLISTA_CLIENTE_GRUPO.SQL.Add(' select                                     ');
  DMClienteGrupo.fdqryLISTA_CLIENTE_GRUPO.SQL.Add('     tb_cliente_grupo.clig_empresa,         ');
  DMClienteGrupo.fdqryLISTA_CLIENTE_GRUPO.SQL.Add('     tb_cliente_grupo.clig_id,              ');
  DMClienteGrupo.fdqryLISTA_CLIENTE_GRUPO.SQL.Add('     tb_cliente_grupo.clig_descricao,       ');
  DMClienteGrupo.fdqryLISTA_CLIENTE_GRUPO.SQL.Add('     (select                                ');
  DMClienteGrupo.fdqryLISTA_CLIENTE_GRUPO.SQL.Add('         sum(coalesce(tb_cliente_grupo_limite.clgl_limite_credito, 0)) as limite_credito ');
  DMClienteGrupo.fdqryLISTA_CLIENTE_GRUPO.SQL.Add('     from tb_cliente_grupo_limite                                                        ');
  DMClienteGrupo.fdqryLISTA_CLIENTE_GRUPO.SQL.Add('     where                                                                               ');
  DMClienteGrupo.fdqryLISTA_CLIENTE_GRUPO.SQL.Add('         (tb_cliente_grupo_limite.clgl_grupo = tb_cliente_grupo.clig_id)                 ');
  DMClienteGrupo.fdqryLISTA_CLIENTE_GRUPO.SQL.Add('     ) as limite_credito,                                                                ');
  DMClienteGrupo.fdqryLISTA_CLIENTE_GRUPO.SQL.Add('                                                                                         ');
  DMClienteGrupo.fdqryLISTA_CLIENTE_GRUPO.SQL.Add('     (select                                                                             ');
  DMClienteGrupo.fdqryLISTA_CLIENTE_GRUPO.SQL.Add('         sum((select coalesce(valor_disponivel, 0) from sp_limite_disponivel_grupo_emp(tb_cliente_grupo_limite.clgl_empresa, tb_cliente_grupo_limite.clgl_grupo, current_date)))as limite_disponivel ');
  DMClienteGrupo.fdqryLISTA_CLIENTE_GRUPO.SQL.Add('     from tb_cliente_grupo_limite                                                        ');
  DMClienteGrupo.fdqryLISTA_CLIENTE_GRUPO.SQL.Add('     where                                                                               ');
  DMClienteGrupo.fdqryLISTA_CLIENTE_GRUPO.SQL.Add('       (tb_cliente_grupo_limite.clgl_grupo = tb_cliente_grupo.clig_id)                   ');
  DMClienteGrupo.fdqryLISTA_CLIENTE_GRUPO.SQL.Add('     )as limite_disponivel                                                               ');
  DMClienteGrupo.fdqryLISTA_CLIENTE_GRUPO.SQL.Add(' from tb_cliente_grupo                                                                   ');
  DMClienteGrupo.fdqryLISTA_CLIENTE_GRUPO.SQL.Add(' where ( tb_cliente_grupo.clig_empresa > 0)                                              ');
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
    DMClienteGrupo.fdqryTB_CLIENTE_GRUPOCLIG_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_CLIENTE_GRUPO', False);
    pAbertura.pInteger01 := DMClienteGrupo.fdqryTB_CLIENTE_GRUPOCLIG_ID.AsInteger;
    DMClienteGrupo.fdqryTB_CLIENTE_GRUPO.Post;
    AbrirQuery(pAbertura);
    DMClienteGrupo.fdqryTB_CLIENTE_GRUPO.Edit;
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
  vId: Integer;
begin
  vId := DMClienteGrupo.fdqryTB_CLIENTE_GRUPOCLIG_ID.AsInteger;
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
    if (Acao = 'I') then
      TGlobal.GetInstance.DeletarID('TB_CLIENTE_GRUPO', vId, False);
  end;
  DMClienteGrupo.fdqryLISTA_CLIENTE_GRUPO_LIMITE.Close;
  DMClienteGrupo.fdqryTB_CLIENTE_GRUPO.Close;
end;

function RetornaQueryPesquisa : TFDQuery;
begin
  DMClienteGrupo.fdqryPESQUISA_GRUPO_CLIENTE.Close;
  Result := DMClienteGrupo.fdqryPESQUISA_GRUPO_CLIENTE;
end;

procedure FecharQueryPesquisa;
begin
  DMClienteGrupo.fdqryPESQUISA_GRUPO_CLIENTE.Close;
end;

procedure AlterarLimiteClientes(pGrupo, pEmpresa: Integer; pLimite: Currency);
var
  Query, QueryClientes: TFDQuery;
begin
  QueryClientes := TFDQuery.Create(nil);
  try
    QueryClientes.Connection := DMBase.fdconBase;
    QueryClientes.Transaction := DMClienteGrupo.fdtrnsClienteGrupo;
    QueryClientes.Close;
    QueryClientes.SQL.Clear;

    QueryClientes.SQL.Add('  select                                 ');
    QueryClientes.SQL.Add('     tb_cliente.cli_id                   ');
    QueryClientes.SQL.Add('  from tb_cliente                        ');
    QueryClientes.SQL.Add('  where                                  ');
    QueryClientes.SQL.Add('    (tb_cliente.cli_grupo = :cli_grupo)  ');

    QueryClientes.ParamByName('CLI_GRUPO').AsInteger           := pGrupo;
    QueryClientes.open;
    while not(QueryClientes.Eof) do
    begin
      Query := TFDQuery.Create(nil);
      try
        Query.Connection := DMBase.fdconBase;
        Query.Transaction := DMClienteGrupo.fdtrnsClienteGrupo;
        Query.Close;
        Query.SQL.Clear;

        Query.SQL.Add('  update or insert into TB_CLIENTE_LIMITE (CLIL_CLIENTE,                         ');
        Query.SQL.Add('                                           CLIL_EMPRESA,                         ');
        Query.SQL.Add('                                           CLIL_LIMITE_CREDITO)                  ');
        Query.SQL.Add('                                  values (:CLIL_CLIENTE,                         ');
        Query.SQL.Add('                                          :CLIL_EMPRESA,                         ');
        Query.SQL.Add('                                          :CLIL_LIMITE_CREDITO)                  ');
        Query.SQL.Add('   matching (CLIL_CLIENTE, CLIL_EMPRESA)                                         ');

        Query.ParamByName('CLIL_CLIENTE').AsInteger         :=  QueryClientes.FieldByName('cli_id').AsInteger;
        Query.ParamByName('CLIL_EMPRESA').AsInteger         :=  pEmpresa;
        Query.ParamByName('CLIL_LIMITE_CREDITO').AsCurrency := pLimite;
        Query.ExecSQL;
      finally
        FreeAndNil(Query);
      end;
      QueryClientes.Next;
    end;
  finally
    FreeAndNil(QueryClientes);
  end;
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
    Query.SQL.Add(' select                                     ');
    Query.SQL.Add('    tb_cliente_grupo.clig_id,               ');
    Query.SQL.Add('    tb_cliente_grupo.clig_descricao,        ');
    Query.SQL.Add('    tb_cliente_grupo.clig_tabela_preco,     ');
    Query.SQL.Add('    tb_cliente_grupo.clig_limite_credito    ');
    Query.SQL.Add('from tb_cliente_grupo                       ');
    Query.SQL.Add('where                                       ');
    Query.SQL.Add('   (tb_cliente_grupo.clig_id = :clig_id)    ');
    Query.ParamByName('clig_id').AsInteger      := pGrupo;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vGrupo.CGruId            := Query.FieldByName('clig_id').AsInteger;
      vGrupo.CGruDescricao     := Query.FieldByName('clig_descricao').AsString;
      vGrupo.CGruTabelaPreco   := Query.FieldByName('clig_tabela_preco').AsInteger;
      vGrupo.CGruLimiteCredito := Query.FieldByName('clig_limite_credito').AsCurrency;
    end
    else
      vGrupo.CGruId := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vGrupo;
end;

procedure AbrirQueryLimite(pAbertura : TParametro);
begin
  DMClienteGrupo.fdqryTB_CLIENTE_GRUPO_LIMITE.Close;
  DMClienteGrupo.fdqryTB_CLIENTE_GRUPO_LIMITE.ParamByName('clgl_grupo').AsInteger := pAbertura.pInteger01;
  DMClienteGrupo.fdqryTB_CLIENTE_GRUPO_LIMITE.ParamByName('clgl_empresa').AsInteger := pAbertura.pInteger02;
  DMClienteGrupo.fdqryTB_CLIENTE_GRUPO_LIMITE.Open;
end;

procedure AbrirListaLimite(pCliente : integer);
begin
  DMClienteGrupo.fdqryLISTA_CLIENTE_GRUPO_LIMITE.Close;
  DMClienteGrupo.fdqryLISTA_CLIENTE_GRUPO_LIMITE.ParamByName('clgl_grupo').AsInteger := pCliente;
  DMClienteGrupo.fdqryLISTA_CLIENTE_GRUPO_LIMITE.Open();
end;

procedure IniciarCadastroLimite(Acao: String; pAbertura: TParametro);
begin
  DMClienteGrupo.fdqryTB_CLIENTE_GRUPO_LIMITE.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger02 := 0;
    AbrirQueryLimite(pAbertura);

    // 2 - Incluir o novo registro
    DMClienteGrupo.fdqryTB_CLIENTE_GRUPO_LIMITE.Insert;

    // 3 - Buscar o ultimo sequencial
    DMClienteGrupo.fdqryTB_CLIENTE_GRUPO_LIMITECLGL_GRUPO.AsInteger := pAbertura.pInteger01;
    DMClienteGrupo.fdqryTB_CLIENTE_GRUPO_LIMITECLGL_EMPRESA.AsInteger := pAbertura.pInteger02;
    DMClienteGrupo.fdqryTB_CLIENTE_GRUPO_LIMITECLGL_LIMITE_CREDITO.AsCurrency := 0;
  end;
  if (Acao = 'A') or (Acao = 'B') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryLimite(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMClienteGrupo.fdqryTB_CLIENTE_GRUPO_LIMITE.Edit;

    // Copiar Query para Auditar
    QrylimiteAnterior := TFDQuery.Create(nil);
    QrylimiteAnterior.Connection := DMBase.fdconBase;
    QrylimiteAnterior.Transaction := DMClienteGrupo.fdtrnsClienteGrupo;
    QrylimiteAnterior.Close;
    QrylimiteAnterior.SQL.Clear;
    QrylimiteAnterior.SQL.Text := DMClienteGrupo.fdqryTB_CLIENTE_GRUPO_LIMITE.SQL.Text;
    QrylimiteAnterior.ParamByName('clgl_grupo').AsInteger := pAbertura.pInteger01;
    QrylimiteAnterior.ParamByName('clgl_empresa').AsInteger := pAbertura.pInteger02;
    QrylimiteAnterior.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryLimite(pAbertura);
  end;
end;

procedure FinalizarCadastroLimite(Botao, Acao: string);
var
  vPreco : string;
begin
  vPreco := 'EMP. :'  + DMClienteGrupo.fdqryTB_CLIENTE_GRUPO_LIMITECLGL_EMPRESA.AsString;
  if (Botao = 'CON') then
  begin
    if (Acao = 'I') then
    begin
      if (DMClienteGrupo.fdqryTB_CLIENTE_GRUPO_LIMITE.State in [dsInsert, dsEdit]) then
        DMClienteGrupo.fdqryTB_CLIENTE_GRUPO_LIMITE.Post;
    end
    else
    if (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMClienteGrupo.fdqryTB_CLIENTE_GRUPO_LIMITE.State in [dsInsert, dsEdit]) then
        DMClienteGrupo.fdqryTB_CLIENTE_GRUPO_LIMITE.Post;
    end
    else
    if (Acao = 'E') then
    begin
      if (DMClienteGrupo.fdqryTB_CLIENTE_GRUPO_LIMITE.Active) then
        DMClienteGrupo.fdqryTB_CLIENTE_GRUPO_LIMITE.Delete;
    end;
    if (Acao <> 'V') then
    begin
      QryLimiteNovo := DMClienteGrupo.fdqryTB_CLIENTE_GRUPO_LIMITE;
      UClassAuditoria.AuditarQuery('TB_CLIENTE_GRUPO', 'LIMITE GRUPO CLIENTE', DMClienteGrupo.fdqryTB_CLIENTE_GRUPO_LIMITECLGL_GRUPO.AsString, vPreco, Acao, getNow, QrylimiteAnterior, QrylimiteNovo, DMClienteGrupo.fdtrnsClienteGrupo, TGlobal.GetInstance.UsuId);
    end;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMClienteGrupo.fdqryTB_CLIENTE_GRUPO_LIMITE.State in [dsEdit, dsInsert]) then
      DMClienteGrupo.fdqryTB_CLIENTE_GRUPO_LIMITE.Cancel;
  end;
  DMClienteGrupo.fdqryTB_CLIENTE_GRUPO_LIMITE.Close;
end;

function RetornarLimiteGrupo(pGrupo, pEmpresa: Integer): Currency;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMClienteGrupo.fdtrnsClienteGrupo;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                                  ');
    Query.SQL.Add('    coalesce(tb_cliente_grupo_limite.clgl_limite_credito, 0) as limite  ');
    Query.SQL.Add('from tb_cliente_grupo_limite                                 ');
    Query.SQL.Add('where                                                        ');
    Query.SQL.Add('      (tb_cliente_grupo_limite.clgl_grupo = :clgl_grupo)     ');
    Query.SQL.Add('   and                                                       ');
    Query.SQL.Add('      (tb_cliente_grupo_limite.clgl_empresa = :clgc_empresa) ');
    Query.ParamByName('clgl_grupo').AsInteger := pGrupo;
    Query.ParamByName('clgc_empresa').AsInteger := pEmpresa;
    Query.Open();
    Result := Query.FieldByName('limite').AsCurrency;
  finally
    FreeAndNil(Query);
  end;
end;

end.
