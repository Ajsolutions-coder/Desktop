unit UClassAcertoEstoque;

interface

uses UDMAcertoEstoque, UClassGlobal, DB, FireDAC.Comp.Client, System.SysUtils, UDMBase, UClassAuditoria;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure AbrirQuery(pAbertura: TParametro);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure FinalizarCadastro(Botao, Acao: string; pAtualizar: boolean = True);
  procedure MovimentarEstoque();
  //Filtro
  procedure FiltrarQueryAcerto(pStatus, pCodigoAcerto, pCodigoProduto, pHistorico: string; pDataInicial, pDataFinal: TDate);
  //Relatorio
  procedure FiltrarQueryRelatorio(pStatus, pCodigoProduto: string; pDataInicial, pDataFinal: TDate);
  procedure FecharQueryRelatorio();

  function VerificarExistenciaID(pId: Integer): Boolean;

  var
    // Querys para Lançar a Auditoria
    QryAnterior, QryNovo: TFDQuery;

implementation

uses UClassProduto, UDMProduto, UClassSequencia;

procedure AbrirQueryLista();
begin
  DMAcertoEstoque.fdqryLISTA_ACERTO_ESTOQUE.ParamByName('ace_empresa').AsInteger := TGlobal.GetInstance.EmpId;
//  DMAcertoEstoque.fdqryLISTA_ACERTO_ESTOQUE.ParamByName('ace_dt_emissao').AsDate := getDate;
  DMAcertoEstoque.fdqryLISTA_ACERTO_ESTOQUE.Open();
end;

procedure FecharQueryLista();
begin
  DMAcertoEstoque.fdqryLISTA_ACERTO_ESTOQUE.Close;
  if (DMAcertoEstoque.fdtrnsAcertoEstoque.Active) then
    DMAcertoEstoque.fdtrnsAcertoEstoque.Commit;
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUE.Close;
  DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUE.ParamByName('ace_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUE.ParamByName('ace_id').AsInteger := pAbertura.pInteger01;
  DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUE.Open;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMAcertoEstoque.fdtrnsAcertoEstoque.StartTransaction;
  DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUE.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUE.Insert;

    // 3 - Buscar o ultimo sequencial
    DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUEACE_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUEACE_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_ACERTO_ESTOQUE');

    while VerificarExistenciaID(DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUEACE_ID.AsInteger) do
    begin
      DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUEACE_ID.AsInteger := UClassSequencia.RetornarID('TB_ACERTO_ESTOQUE', 0) + 1;
      TGlobal.GetInstance.AtualizarSequencia('TB_ACERTO_ESTOQUE', DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUEACE_ID.AsInteger, false);
    end;

    pAbertura.pInteger01 := DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUEACE_ID.AsInteger;

    // 4 - Preecher os campos chave
    DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUEACE_STATUS.AsString          := 'A';
    DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUEACE_TIPO_ESTOQUE.AsString    := 'D';
    DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUEACE_DT_LANCAMENTO.AsDateTime := getNow;
    DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUEACE_DT_EMISSAO.AsDateTime    := getDate;
    DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUEACE_USUARIO.AsInteger        := TGlobal.GetInstance.UsuId;
    DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUEACE_ESTOQUE_NOVO.AsCurrency  := 0;
    DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUEACE_PRECO_VENDA_NOVO.AsCurrency  := 0;

    if (pAbertura.pInteger02 > 0) then
       DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUEACE_PRODUTO.AsInteger := pAbertura.pInteger02;

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUE.Edit;

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMAcertoEstoque.fdtrnsAcertoEstoque;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUE.SQL.Text;
    QryAnterior.ParamByName('ace_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('ace_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

  end;
  if (Acao = 'C') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

procedure FinalizarCadastro(Botao, Acao: string; pAtualizar: boolean);
var
  vAudID, vAudDesc: string; // Variavel para armazenar ID e Nome para Auditoria
  ParametroAbertura: TParametro;
begin
  if (Botao = 'CON') then
  begin
    vAudID := DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUEACE_ID.AsString;
    vAudDesc := 'ACERTO CÓDIGO: ' + DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUEACE_ID.AsString;
    if (Acao = 'I') or (Acao = 'V') then
    begin
      if (Acao = 'I') then
      begin
        UClassAcertoEstoque.MovimentarEstoque();

        if pAtualizar then
        begin
          if (DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUEACE_PRECO_VENDA_NOVO.AsCurrency > 0) then
          begin
            ParametroAbertura.pInteger01 := DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUEACE_PRODUTO.AsInteger;

            UClassProduto.IniciarCadastro('A', ParametroAbertura);

            DMProduto.fdqryTB_PRODUTOPRD_PRECO_VENDA.AsCurrency := DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUEACE_PRECO_VENDA_NOVO.AsCurrency;

            UClassProduto.FinalizarCadastro('CON', 'A');
          end;
        end;
      end;

      if (DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUE.State in [dsEdit, dsInsert]) then
        DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUE.Post;
    end
    else
    if (Acao = 'C') then
    begin
      if (DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUEACE_TIPO_ESTOQUE.AsString = 'D') then
        UClassProduto.ExcluirMovimentacaoEstoque('ACERTO',
                                                 DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUEACE_ID.AsInteger,
                                                 0,
                                                 DMAcertoEstoque.fdtrnsAcertoEstoque)
      else
      if (DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUEACE_TIPO_ESTOQUE.AsString = 'L') then
        UClassProduto.ExcluirMovimentacaoEstoqueNF('ACERTO',
                                                   DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUEACE_ID.AsInteger,
                                                   0,
                                                   DMAcertoEstoque.fdtrnsAcertoEstoque);

      DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUE.Edit;
      DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUEACE_STATUS.AsString := 'C';
      DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUE.Post;

    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUE;
      UClassAuditoria.AuditarQuery('TB_ACERTO_ESTOQUE',
                                   'ACERTO DE ESTOQUE DE PRODUTOS',
                                   vAudID,
                                   vAudDesc,
                                   Acao,
                                   getNow,
                                   QryAnterior,
                                   QryNovo,
                                   DMAcertoEstoque.fdtrnsAcertoEstoque,
                                   TGlobal.GetInstance.UsuId);
    end;
    if (DMAcertoEstoque.fdtrnsAcertoEstoque.Active) then
      DMAcertoEstoque.fdtrnsAcertoEstoque.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUE.State in [dsEdit, dsInsert]) then
      DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUE.Cancel;

    if (DMAcertoEstoque.fdtrnsAcertoEstoque.Active) then
      DMAcertoEstoque.fdtrnsAcertoEstoque.Rollback;
  end;
  DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUE.Close;
end;

procedure MovimentarEstoque();
var
  objProdutoMov: TProdutoItem;
begin
  objProdutoMov := TProdutoItem.Create;
  try
    objProdutoMov.PrdmProduto          := DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUEACE_PRODUTO.AsInteger;
    objProdutoMov.PrdmOrigemMovimento  := 'ACERTO';
    objProdutoMov.PrdmOrigemNumero     := DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUEACE_ID.AsInteger;
    objProdutoMov.PrdmUsuario          := TGlobal.GetInstance.UsuId;
    objProdutoMov.PrdmQuantidade       := DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUEACE_ESTOQUE_NOVO.AsCurrency;
    objProdutoMov.PrdmDtLancamento     := getNow();
    objProdutoMov.PrdmDtMovimento      := DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUEACE_DT_EMISSAO.AsDateTime;
    objProdutoMov.PrdmTipo             := 'ACE';
    objProdutoMov.PrdmHistorico        := 'ACERTO DE ESTOQUE: '+ DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUEACE_ID.AsString;
    objProdutoMov.PrdmSetor            := DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUEACE_SETOR_MOVIMENTO.AsInteger;

    // Incluir Movimentação para o Produto
    if (DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUEACE_TIPO_ESTOQUE.AsString = 'D') then
      UClassProduto.IncluirMovimentacaoProduto(objProdutoMov, DMAcertoEstoque.fdtrnsAcertoEstoque)
    else
    if (DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUEACE_TIPO_ESTOQUE.AsString = 'L') then
      UClassProduto.IncluirMovimentacaoProdutoNF(objProdutoMov, DMAcertoEstoque.fdtrnsAcertoEstoque);
  finally
    FreeAndNil(objProdutoMov);
  end;
end;

//Filtro
procedure FiltrarQueryAcerto(pStatus, pCodigoAcerto, pCodigoProduto, pHistorico: string; pDataInicial, pDataFinal: TDate);
var
  SqlPadrao: String;
begin
  DMAcertoEstoque.fdqryLISTA_ACERTO_ESTOQUE.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMAcertoEstoque.fdqryLISTA_ACERTO_ESTOQUE);
  DMAcertoEstoque.fdqryLISTA_ACERTO_ESTOQUE.SQL.Clear;
  DMAcertoEstoque.fdqryLISTA_ACERTO_ESTOQUE.SQL.Add(SqlPadrao);
  DMAcertoEstoque.fdqryLISTA_ACERTO_ESTOQUE.SQL.Add(' where (tb_acerto_estoque.ace_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');

  if (pStatus <> EmptyStr) then
    DMAcertoEstoque.fdqryLISTA_ACERTO_ESTOQUE.SQL.Add(' and (tb_acerto_estoque.ace_status = ' + QuotedStr(pStatus) + ')' );

  if (pCodigoAcerto <> EmptyStr) then
    DMAcertoEstoque.fdqryLISTA_ACERTO_ESTOQUE.SQL.Add(' and (tb_acerto_estoque.ace_id = ' + pCodigoAcerto + ')' );

  if (pCodigoProduto <> EmptyStr) then
    DMAcertoEstoque.fdqryLISTA_ACERTO_ESTOQUE.SQL.Add(' and (tb_acerto_estoque.ace_produto = ' + pCodigoProduto + ')' );

  if (pHistorico <> EmptyStr) then
    DMAcertoEstoque.fdqryLISTA_ACERTO_ESTOQUE.SQL.Add(' and (tb_acerto_estoque.ace_historico = ' + pHistorico + ')' );


  if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial)) then
    DMAcertoEstoque.fdqryLISTA_ACERTO_ESTOQUE.SQL.Add(' and (tb_acerto_estoque.ace_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );

  DMAcertoEstoque.fdqryLISTA_ACERTO_ESTOQUE.SQL.Add(' order by tb_acerto_estoque.ace_id desc');
  DMAcertoEstoque.fdqryLISTA_ACERTO_ESTOQUE.Open();
end;

//Relatorio
procedure FiltrarQueryRelatorio(pStatus, pCodigoProduto: string; pDataInicial, pDataFinal: TDate);
var
  SqlPadrao: String;
begin
  DMAcertoEstoque.fdqryREL_ACERTO_ESTOQUE.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMAcertoEstoque.fdqryREL_ACERTO_ESTOQUE);
  DMAcertoEstoque.fdqryREL_ACERTO_ESTOQUE.SQL.Clear;
  DMAcertoEstoque.fdqryREL_ACERTO_ESTOQUE.SQL.Add(SqlPadrao);
  DMAcertoEstoque.fdqryREL_ACERTO_ESTOQUE.SQL.Add(' where (tb_acerto_estoque.ace_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');

  if (pStatus <> EmptyStr) then
    DMAcertoEstoque.fdqryREL_ACERTO_ESTOQUE.SQL.Add(' and (tb_acerto_estoque.ace_status = ' + QuotedStr(pStatus) + ')' );

  if (pCodigoProduto <> EmptyStr) then
    DMAcertoEstoque.fdqryREL_ACERTO_ESTOQUE.SQL.Add(' and (tb_acerto_estoque.ace_produto = ' + pCodigoProduto + ')' );

  if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial)) then
    DMAcertoEstoque.fdqryREL_ACERTO_ESTOQUE.SQL.Add(' and (tb_acerto_estoque.ace_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );

  DMAcertoEstoque.fdqryREL_ACERTO_ESTOQUE.SQL.Add(' order by tb_acerto_estoque.ace_dt_emissao, tb_acerto_estoque.ace_id');
  DMAcertoEstoque.fdqryREL_ACERTO_ESTOQUE.Open();
end;

procedure FecharQueryRelatorio();
begin
  DMAcertoEstoque.fdqryREL_ACERTO_ESTOQUE.Close;
  if (DMAcertoEstoque.fdtrnsAcertoEstoque.Active) then
    DMAcertoEstoque.fdtrnsAcertoEstoque.Commit;
end;

function VerificarExistenciaID(pId: Integer): Boolean;
var
  Query: TFDQuery;
  existe: Boolean;
begin
  Query := TFDQuery.Create(nil);
  existe := False;
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMAcertoEstoque.fdtrnsAcertoEstoque;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                           ');
    Query.SQL.Add('     tb_acerto_estoque.ace_id                     ');
    Query.SQL.Add(' from tb_acerto_estoque                           ');
    Query.SQL.Add(' where                                            ');
    Query.SQL.Add('  (tb_acerto_estoque.ace_empresa = :ace_empresa)  ');
    Query.SQL.Add('  and (tb_acerto_estoque.ace_id = :ace_id)        ');
    Query.ParamByName('ace_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('ace_id').AsInteger := pId;
    Query.Open;
    Result := (Query.RecordCount > 0);
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

end.
