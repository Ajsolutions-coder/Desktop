unit UClassProdLigacao;

interface

uses UClassGlobal, UDMProdLigacao, DB, FireDAC.Comp.Client, UDMBase, SysUtils;

Type
  TProdLigacao = Class
  Protected
    FPLigId: Integer;
    FPLigNome: string;
    FPLigPrecoVenda: Currency;
  Published
    property PLigId : Integer read FPLigId write FPLigId;
    property PLigNome : string read FPLigNome write FPLigNome;
    property PLigPrecoVenda : Currency read FPLigPrecoVenda write FPLigPrecoVenda;
  End;
  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  procedure AbrirQueryListaProdutos(pAbertura: TParametro);
  procedure AlterarPrecoProdutos;
  function RetornarDadosLigacao(pLigacaoId: Integer; pNomeLigacao: string = ''): TProdLigacao;
  // Exportar cadastro
  procedure ExportarLigacaoEmpresasHeranca();
  procedure ExcluirLigacaoEmpresaHeranca();

  var
    // Querys para Lançar a Auditoria
    QryAnterior, QryNovo: TFDQuery;

implementation

uses UClassAuditoria, UClassEmpresa, UDMEmpresa, UClassExportarCadastro;

procedure AbrirQueryLista;
begin
  DMProdLigacao.fdqryLISTA_LIGACAO.ParamByName('plig_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMProdLigacao.fdqryLISTA_LIGACAO.Open();
end;

procedure FecharQueryLista;
begin
  DMProdLigacao.fdqryLISTA_LIGACAO.Close;
  if (DMProdLigacao.fdtrnsLigacao.Active) then
    DMProdLigacao.fdtrnsLigacao.Commit;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMProdLigacao.fdqryLISTA_LIGACAO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMProdLigacao.fdqryLISTA_LIGACAO);
  DMProdLigacao.fdqryLISTA_LIGACAO.SQL.Clear;
  DMProdLigacao.fdqryLISTA_LIGACAO.SQL.Add(SqlPadrao);
  DMProdLigacao.fdqryLISTA_LIGACAO.SQL.Add(' where ( tb_prod_ligacao.plig_empresa = '+IntToStr(TGlobal.GetInstance.EmpId)+' )');
  if (pValor <> EmptyStr) then
    DMProdLigacao.fdqryLISTA_LIGACAO.SQL.Add(' and (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');
  DMProdLigacao.fdqryLISTA_LIGACAO.SQL.Add(' order by tb_prod_ligacao.plig_id desc');
  DMProdLigacao.fdqryLISTA_LIGACAO.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMProdLigacao.fdqryTB_LIGACAO.Close;
  DMProdLigacao.fdqryTB_LIGACAO.ParamByName('plig_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMProdLigacao.fdqryTB_LIGACAO.ParamByName('plig_id').AsInteger := pAbertura.pInteger01;
  DMProdLigacao.fdqryTB_LIGACAO.Open;

  AbrirQueryListaProdutos(pAbertura);
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vLigID, vLigNome: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vLigID := DMProdLigacao.fdqryTB_LIGACAOPLIG_ID.AsString;
    vLigNome := DMProdLigacao.fdqryTB_LIGACAOPLIG_DESCRICAO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMProdLigacao.fdqryTB_LIGACAO.State in [dsEdit, dsInsert]) then
        DMProdLigacao.fdqryTB_LIGACAO.Post;

      // Exportar grupo para empresas que herdam dessa
      if (Acao = 'I') or (Acao = 'A') then
        UClassProdLigacao.ExportarLigacaoEmpresasHeranca();
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir grupo das Empresas que herdam dessa
      UClassProdLigacao.ExcluirLigacaoEmpresaHeranca();
      DMProdLigacao.fdqryTB_LIGACAO.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMProdLigacao.fdqryTB_LIGACAO;
      UClassAuditoria.AuditarQuery('TB_PROD_LIGACAO', 'LIGAÇÕES DE PRODUTOS', vLigID, vLigNome, Acao, getNow, QryAnterior, QryNovo, DMProdLigacao.fdtrnsLigacao, TGlobal.GetInstance.UsuId);
    end;
    if (DMProdLigacao.fdtrnsLigacao.Active) then
      DMProdLigacao.fdtrnsLigacao.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMProdLigacao.fdqryTB_LIGACAO.State in [dsEdit]) then
      DMProdLigacao.fdqryTB_LIGACAO.Cancel;
    if (DMProdLigacao.fdtrnsLigacao.Active) then
      DMProdLigacao.fdtrnsLigacao.Rollback;
  end;
  DMProdLigacao.fdqryTB_LIGACAO.Close;
  DMProdLigacao.fdqryLISTA_PRODUTOS.Close;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMProdLigacao.fdtrnsLigacao.StartTransaction;
  DMProdLigacao.fdqryTB_LIGACAO.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMProdLigacao.fdqryTB_LIGACAO.Insert;

    // 3 - Buscar o ultimo sequencial
    DMProdLigacao.fdqryTB_LIGACAOPLIG_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMProdLigacao.fdqryTB_LIGACAOPLIG_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_PROD_LIGACAO');

    // 4 - Preecher os campos chave

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMProdLigacao.fdqryTB_LIGACAO.Edit;

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMProdLigacao.fdtrnsLigacao;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMProdLigacao.fdqryTB_LIGACAO.SQL.Text;
    QryAnterior.ParamByName('plig_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('plig_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

procedure AbrirQueryListaProdutos(pAbertura: TParametro);
begin
  DMProdLigacao.fdqryLISTA_PRODUTOS.Close;
  DMProdLigacao.fdqryLISTA_PRODUTOS.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMProdLigacao.fdqryLISTA_PRODUTOS.ParamByName('prd_ligacao').AsInteger := pAbertura.pInteger01;
  DMProdLigacao.fdqryLISTA_PRODUTOS.Open;
end;

procedure AlterarPrecoProdutos;
var
  registro: TBookmark;
  function VerificarPromocaoQtde(pProduto: Integer): Boolean;
  var
  Query: TFDQuery;
  begin
    Query := TFDQuery.Create(nil);
    try
      Query.Connection := DMBase.fdconBase;
      Query.Transaction := DMProdLigacao.fdtrnsLigacao;
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add(' select count(*) as qtde_promocao from tb_produto_promocao  ');
      Query.SQL.Add(' where                                                      ');
      Query.SQL.Add('   (                                                        ');
      Query.SQL.Add('      (tb_produto_promocao.prdm_empresa = :prdm_empresa)    ');
      Query.SQL.Add('   and                                                      ');
      Query.SQL.Add('      (tb_produto_promocao.prdm_produto = :prdm_produto)    ');
      Query.SQL.Add('   )                                                        ');
      Query.ParamByName('prdm_empresa').AsInteger := TGlobal.GetInstance.EmpId;
      Query.ParamByName('prdm_produto').AsInteger := pProduto;
      Query.Open();
      if (Query.FieldByName('qtde_promocao').AsInteger > 0) then
        Result := True
      else
        Result := False;
      Query.Close;
    finally
      FreeAndNil(Query)
    end;
  end;
begin
  registro := DMProdLigacao.fdqryLISTA_PRODUTOS.GetBookmark;
  DMProdLigacao.fdqryLISTA_PRODUTOS.DisableControls;
  DMProdLigacao.fdqryLISTA_PRODUTOS.First;
  while not(DMProdLigacao.fdqryLISTA_PRODUTOS.Eof) do
  begin
    DMProdLigacao.fdqryLISTA_PRODUTOS.Edit;
    DMProdLigacao.fdqryLISTA_PRODUTOSPRD_PRECO_VENDA.AsCurrency := DMProdLigacao.fdqryTB_LIGACAOPLIG_PRECO_VENDA.AsCurrency;
    DMProdLigacao.fdqryLISTA_PRODUTOSPRD_LUCRO.AsCurrency := ((DMProdLigacao.fdqryLISTA_PRODUTOSPRD_PRECO_VENDA.AsCurrency
                                                               - DMProdLigacao.fdqryLISTA_PRODUTOSPRD_PRECO_CUSTO.AsCurrency)
                                                               / DMProdLigacao.fdqryLISTA_PRODUTOSPRD_PRECO_CUSTO.AsCurrency * 100);

    if (DMProdLigacao.fdqryTB_LIGACAOPLIG_DT_INI_PROM.AsDateTime > 0) then
      DMProdLigacao.fdqryLISTA_PRODUTOSPRD_DT_INI_PROM.AsDateTime := DMProdLigacao.fdqryTB_LIGACAOPLIG_DT_INI_PROM.AsDateTime
    else
      DMProdLigacao.fdqryLISTA_PRODUTOSPRD_DT_INI_PROM.Clear;

    if (DMProdLigacao.fdqryTB_LIGACAOPLIG_DT_FIM_PROM.AsDateTime > 0) then
      DMProdLigacao.fdqryLISTA_PRODUTOSPRD_DT_FIM_PROM.AsDateTime := DMProdLigacao.fdqryTB_LIGACAOPLIG_DT_FIM_PROM.AsDateTime
    else
      DMProdLigacao.fdqryLISTA_PRODUTOSPRD_DT_FIM_PROM.Clear;

    DMProdLigacao.fdqryLISTA_PRODUTOSPRD_VALOR_PROM.AsCurrency  := DMProdLigacao.fdqryTB_LIGACAOPLIG_VALOR_PROM.AsCurrency;
    if (DMProdLigacao.fdqryLISTA_PRODUTOSPRD_STATUS.AsString = 'I') then
    begin
      DMProdLigacao.fdqryLISTA_PRODUTOS.Post;
      DMProdLigacao.fdqryLISTA_PRODUTOS.Next;
      continue;
    end
    else
    if ((DMProdLigacao.fdqryLISTA_PRODUTOSPRD_DT_INI_PROM.AsDateTime <= getDate) and (DMProdLigacao.fdqryLISTA_PRODUTOSPRD_DT_FIM_PROM.AsDateTime >= getDate)
       and (DMProdLigacao.fdqryLISTA_PRODUTOSPRD_VALOR_PROM.AsCurrency > 0)) or (VerificarPromocaoQtde(DMProdLigacao.fdqryLISTA_PRODUTOSPRD_ID.AsInteger)) then
      DMProdLigacao.fdqryLISTA_PRODUTOSPRD_STATUS.AsString := 'P'
    else
      DMProdLigacao.fdqryLISTA_PRODUTOSPRD_STATUS.AsString := 'L';

    DMProdLigacao.fdqryLISTA_PRODUTOS.Post;
    DMProdLigacao.fdqryLISTA_PRODUTOS.Next;
  end;
  DMProdLigacao.fdqryLISTA_PRODUTOS.EnableControls;
  if (Registro <> nil) and (DMProdLigacao.fdqryLISTA_PRODUTOS.RecordCount > 0) then
  begin
    DMProdLigacao.fdqryLISTA_PRODUTOS.GotoBookmark(Registro);
    DMProdLigacao.fdqryLISTA_PRODUTOS.FreeBookmark(Registro);
  end;
end;

function RetornarDadosLigacao(pLigacaoId: Integer; pNomeLigacao: string = ''): TProdLigacao;
var
  Query: TFDQuery;
  vLigacao: TProdLigacao;
begin
  vLigacao := TProdLigacao.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProdLigacao.fdtrnsLigacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                    ');
    Query.SQL.Add('    tb_prod_ligacao.plig_empresa,                         ');
    Query.SQL.Add('    tb_prod_ligacao.plig_id,                              ');
    Query.SQL.Add('    tb_prod_ligacao.plig_descricao,                       ');
    Query.SQL.Add('    tb_prod_ligacao.plig_preco_venda                      ');
    Query.SQL.Add(' from tb_prod_ligacao                                     ');
    Query.SQL.Add('where                                                     ');
    Query.SQL.Add('      (tb_prod_ligacao.plig_empresa = :plig_empresa)      ');

    if not(pLigacaoId > 0) then
    begin
      Query.SQL.Add('   and (tb_prod_ligacao.plig_descricao = :plig_descricao)               ');
      Query.ParamByName('plig_descricao').AsString := pNomeLigacao;
    end
    else
    begin
      Query.SQL.Add('   and (tb_prod_ligacao.plig_id = :plig_id)               ');
      Query.ParamByName('plig_id').AsInteger := pLigacaoId;
    end;

    Query.ParamByName('plig_empresa').AsInteger := TGlobal.GetInstance.EmpId;

    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vLigacao.PLigId          :=   Query.FieldByName('plig_id').AsInteger;
      vLigacao.PLigNome        :=   Query.FieldByName('plig_descricao').AsString;
      vLigacao.PLigPrecoVenda  :=   Query.FieldByName('plig_preco_venda').AsCurrency;
    end
    else
      vLigacao.PLigId          := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vLigacao;
end;

procedure ExportarLigacaoEmpresasHeranca();
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProdLigacao.fdtrnsLigacao;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add('  update or insert into TB_PROD_LIGACAO (PLIG_EMPRESA, PLIG_ID, PLIG_DESCRICAO, PLIG_PRECO_VENDA, PLIG_DT_INI_PROM,  ');
    Query.SQL.Add('                                         PLIG_DT_FIM_PROM, PLIG_VALOR_PROM, PLIG_PRECO_CUSTO)                        ');
    Query.SQL.Add('  values (:PLIG_EMPRESA, :PLIG_ID, :PLIG_DESCRICAO, :PLIG_PRECO_VENDA, :PLIG_DT_INI_PROM, :PLIG_DT_FIM_PROM,         ');
    Query.SQL.Add('          :PLIG_VALOR_PROM, :PLIG_PRECO_CUSTO)                                                                       ');
    Query.SQL.Add('  matching (PLIG_EMPRESA, PLIG_ID)                                                                                   ');

    // Abrir Query de empresas que herdam dessa
    UClassEmpresa.AbrirQueryEmpresaHeranca(TGlobal.GetInstance.EmpId);
    // Verificar se existem empresas que herdam
    if not(DMEmpresa.fdqryEMPRESAS_HERANCA.RecordCount > 0) then
      Exit;
    // Percorre Empresas
    DMEmpresa.fdqryEMPRESAS_HERANCA.First;
    while not(DMEmpresa.fdqryEMPRESAS_HERANCA.Eof) do
    begin
      if (DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_HERDA_PRODUTO.AsString = 'S') then
        UClassExportarCadastro.ExportarCadastro(Query, DMProdLigacao.fdqryTB_LIGACAO, 'PLIG_EMPRESA', DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_EMPRESA.AsInteger);
      DMEmpresa.fdqryEMPRESAS_HERANCA.Next;
    end;
  finally
    FreeAndNil(Query);
  end;
end;

procedure ExcluirLigacaoEmpresaHeranca();
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProdLigacao.fdtrnsLigacao;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' delete from TB_PROD_LIGACAO           ');
    Query.SQL.Add(' where (PLIG_EMPRESA = :empresa) and   ');
    Query.SQL.Add('       (PLIG_ID = :codigo)             ');

    // Abrir Query de empresas que herdam dessa
    UClassEmpresa.AbrirQueryEmpresaHeranca(TGlobal.GetInstance.EmpId);
    // Verificar se existem empresas que herdam
    if not(DMEmpresa.fdqryEMPRESAS_HERANCA.RecordCount > 0) then
      Exit;
    // Percorre Empresas
    DMEmpresa.fdqryEMPRESAS_HERANCA.First;
    while not(DMEmpresa.fdqryEMPRESAS_HERANCA.Eof) do
    begin
      if (DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_HERDA_PRODUTO.AsString = 'S') then
        UClassExportarCadastro.ExcluirCadastro(Query, DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_EMPRESA.AsInteger, DMProdLigacao.fdqryTB_LIGACAOPLIG_ID.AsInteger);
      DMEmpresa.fdqryEMPRESAS_HERANCA.Next;
    end;
    UClassEmpresa.FecharQueryEmpresaHeranca();
  finally
    FreeAndNil(Query);
  end;
end;

end.



