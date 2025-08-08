unit UClassFichaProducao;

interface

Uses UClassGlobal, DB, System.SysUtils, UDMFichaProducao, FireDAC.Comp.Client, UDMBase, RDprint;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure AbrirQuery(pAbertura: TParametro);

  procedure FiltrarQueryFichaProducao(pStatus, pCodigo, pColaborador, pProduto, pTipoData: string; pDataInicial, pDataFinal: TDate);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure CalcularFichaProducao(Acao: string);
  procedure MovimentarEstoqueProdutoAcabado(pAcao : string);
  procedure MovimentarEstoqueMatPrima(pAcao : string);
  procedure MovimentarEstoque(pAcao: string);

//Itens
  procedure AbrirQueryListaItens(pAberturaItem : TParametro);
  procedure FecharQueryListaItens();
  procedure AbrirQueryItem(pAbertura: TParametro);
  procedure IniciarCadastroItem(Acao: string; pAbertura: TParametro);
  procedure FinalizarCadastroItem(Botao, Acao: string);
  function SequencialFichaProducaoItem(pFichaProducao: Integer): Integer;
  function VerificaExistenciaProduto(pPedido, pProduto, pGrade: Integer): Boolean;
  procedure ExcluirFichaProducaoItem(pFichaProducao: integer);
  procedure CalcularFichaProducaoItem(Acao: string);

  procedure AbrirQueryImpressao(pAbertura: TParametro);
  procedure FecharQueryImpressao();
  procedure ImprimirFichaProducaoModelo01(pParametro: TParametro);
  procedure ImprimirFichaProducaoModelo02(pParametro: TParametro);

var
  vAcaoManutencao: string;
  QryAnterior, QryNovo: TFDQuery;
  vNotaFiscal: Integer;
  QryItemAnterior, QryItemNovo: TFDQuery;

implementation

uses UClassAuditoria, UClassProduto;

procedure AbrirQueryLista();
begin
  DMFichaProducao.fdqryLISTA_FICHA_PRODUCAO.Close;
  DMFichaProducao.fdqryLISTA_FICHA_PRODUCAO.ParamByName('fprd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMFichaProducao.fdqryLISTA_FICHA_PRODUCAO.ParamByName('fprd_dt_emissao').AsDate := getDate;
  DMFichaProducao.fdqryLISTA_FICHA_PRODUCAO.Open();
end;

procedure FecharQueryLista();
begin
  DMFichaProducao.fdqryLISTA_FICHA_PRODUCAO.Close;
  if (DMFichaProducao.fdtrnsFichaProducao.Active) then
    DMFichaProducao.fdtrnsFichaProducao.Commit;
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  //   Abrir Query Lista Itens por casa dos campos calculados
  UClassFichaProducao.AbrirQueryListaItens(pAbertura);

  // Abrir Query para manutenção da Pedido
  DMFichaProducao.fdqryTB_FICHA_PRODUCAO.Close;
  DMFichaProducao.fdqryTB_FICHA_PRODUCAO.ParamByName('fprd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMFichaProducao.fdqryTB_FICHA_PRODUCAO.ParamByName('fprd_id').AsInteger := pAbertura.pInteger01;
  DMFichaProducao.fdqryTB_FICHA_PRODUCAO.Open;

  //   Abrir Query Lista Itens e composição de produtos novamente para utilizar a data de produção da capa
  UClassFichaProducao.AbrirQueryListaItens(pAbertura);
end;

procedure FiltrarQueryFichaProducao(pStatus, pCodigo, pColaborador, pProduto, pTipoData: string; pDataInicial, pDataFinal: TDate);
var
  SqlPadrao: String;
begin
  DMFichaProducao.fdqryLISTA_FICHA_PRODUCAO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMFichaProducao.fdqryLISTA_FICHA_PRODUCAO);
  DMFichaProducao.fdqryLISTA_FICHA_PRODUCAO.SQL.Clear;
  DMFichaProducao.fdqryLISTA_FICHA_PRODUCAO.SQL.Add(SqlPadrao);
  DMFichaProducao.fdqryLISTA_FICHA_PRODUCAO.SQL.Add(' where (tb_ficha_producao.fprd_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');
  //Status
  if (pStatus <> EmptyStr) then
    DMFichaProducao.fdqryLISTA_FICHA_PRODUCAO.SQL.Add(' and (tb_ficha_producao.fprd_status = ' + QuotedStr(pStatus) + ')' );

  //Código
  if (pCodigo <> EmptyStr) then
    DMFichaProducao.fdqryLISTA_FICHA_PRODUCAO.SQL.Add(' and (tb_ficha_producao.fprd_id = ' + pCodigo + ')' );

  //Cólaborador
  if (pColaborador <> EmptyStr) then
    DMFichaProducao.fdqryLISTA_FICHA_PRODUCAO.SQL.Add(' and (tb_ficha_producao.fprd_colaborador = ' + pColaborador + ')' );

  //Data Emissao
  if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial)) and (pTipoData = 'EMISSAO') then
    DMFichaProducao.fdqryLISTA_FICHA_PRODUCAO.SQL.Add(' and (tb_ficha_producao.fprd_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );

  //Data Producao
  if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial)) and (pTipoData = 'PRODUCAO') then
    DMFichaProducao.fdqryLISTA_FICHA_PRODUCAO.SQL.Add(' and (tb_ficha_producao.fprd_dt_producao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );

  // Producao
  if (pProduto <> EmptyStr) then
  begin
    DMFichaProducao.fdqryLISTA_FICHA_PRODUCAO.SQL.Add(' and (tb_ficha_producao.fprd_id in (select tb_ficha_producao_item.fprdi_ficha_producao                                               ');
    DMFichaProducao.fdqryLISTA_FICHA_PRODUCAO.SQL.Add('                                   from tb_ficha_producao_item                                                                 ');
    DMFichaProducao.fdqryLISTA_FICHA_PRODUCAO.SQL.Add('                                   where                                                                                     ');
    DMFichaProducao.fdqryLISTA_FICHA_PRODUCAO.SQL.Add('                                     (tb_ficha_producao_item.fprdi_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')       ');
    DMFichaProducao.fdqryLISTA_FICHA_PRODUCAO.SQL.Add('                                     and                                                                                     ');
    DMFichaProducao.fdqryLISTA_FICHA_PRODUCAO.SQL.Add('                                     (tb_ficha_producao_item.fprdi_ficha_producao = tb_ficha_producao.fprd_id)                                  ');
    DMFichaProducao.fdqryLISTA_FICHA_PRODUCAO.SQL.Add('                                     and                                                                                     ');
    DMFichaProducao.fdqryLISTA_FICHA_PRODUCAO.SQL.Add('                                     (tb_ficha_producao_item.fprdi_produto = ' + pProduto + ')                                  ');
    DMFichaProducao.fdqryLISTA_FICHA_PRODUCAO.SQL.Add('                                )                                                                                            ');
    DMFichaProducao.fdqryLISTA_FICHA_PRODUCAO.SQL.Add('     )                                                                                                                       ');
  end;

  DMFichaProducao.fdqryLISTA_FICHA_PRODUCAO.SQL.Add(' order by tb_ficha_producao.fprd_id desc');
  DMFichaProducao.fdqryLISTA_FICHA_PRODUCAO.Open();
end;


procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMFichaProducao.fdtrnsFichaProducao.StartTransaction;
  DMFichaProducao.fdqryTB_FICHA_PRODUCAO.Close;
  vAcaoManutencao := Acao;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    pAbertura.pInteger02 := 0;
    UClassFichaProducao.AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMFichaProducao.fdqryTB_FICHA_PRODUCAO.Insert;

    // 3 - Buscar o ultimo sequencial
    DMFichaProducao.fdqryTB_FICHA_PRODUCAOFPRD_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMFichaProducao.fdqryTB_FICHA_PRODUCAOFPRD_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_FICHA_PRODUCAO');

    // 4 - Preecher os campos chave
    DMFichaProducao.fdqryTB_FICHA_PRODUCAOFPRD_USUARIO.asinteger := TGlobal.GetInstance.UsuId;
    DMFichaProducao.fdqryTB_FICHA_PRODUCAOFPRD_STATUS.AsString := 'A';
    DMFichaProducao.fdqryTB_FICHA_PRODUCAOFPRD_QTDE_PRODUTOS.AsInteger := 0;

    // 5 - Aplicar um commit não cíclico
    if (DMFichaProducao.fdqryTB_FICHA_PRODUCAO.State in [dsEdit, dsInsert]) then
      DMFichaProducao.fdqryTB_FICHA_PRODUCAO.Post;
    if (DMFichaProducao.fdtrnsFichaProducao.Active) then
      DMFichaProducao.fdtrnsFichaProducao.CommitRetaining;

    // 6 - Colocar o dataset em modo de edição
    DMFichaProducao.fdqryTB_FICHA_PRODUCAO.Edit;
  end;

  if (Acao = 'A') or (Acao = 'F')then
  begin
    // 1 - Abrir o dataset
    UClassFichaProducao.AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMFichaProducao.fdqryTB_FICHA_PRODUCAO.Edit;

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMFichaProducao.fdtrnsFichaProducao;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMFichaProducao.fdqryTB_FICHA_PRODUCAO.SQL.Text;
    QryAnterior.ParamByName('fprd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('fprd_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C') then
  begin
    // 1 - Abrir o dataset
    UClassFichaProducao.AbrirQuery(pAbertura);
  end;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  mensagem: string;
  vStatusNF: string;
  vAudID, vAudDescricao: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vAudID   := DMFichaProducao.fdqryTB_FICHA_PRODUCAOFPRD_ID.AsString;
    vAudDescricao := 'FICHA PRODUCAO : ' + DMFichaProducao.fdqryTB_FICHA_PRODUCAOFPRD_ID.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      UClassFichaProducao.CalcularFichaProducao(Acao);

      if (Acao <> 'V') then
        UClassFichaProducao.MovimentarEstoque(Acao);

      // Gravar Nota Fiscal
      if (DMFichaProducao.fdqryTB_FICHA_PRODUCAO.State in [dsEdit, dsInsert]) then
        DMFichaProducao.fdqryTB_FICHA_PRODUCAO.Post;
    end
    else
    if (Acao = 'C') then
    begin
      // Cancelar Movimentação de Estoque
      UClassFichaProducao.MovimentarEstoque(Acao);
      // Cancelando o pedido
      DMFichaProducao.fdqryTB_FICHA_PRODUCAO.Edit;
      DMFichaProducao.fdqryTB_FICHA_PRODUCAOFPRD_STATUS.AsString := 'C';
      DMFichaProducao.fdqryTB_FICHA_PRODUCAO.Post;
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir Pedido de venda
      UClassFichaProducao.ExcluirFichaProducaoItem(DMFichaProducao.fdqryTB_FICHA_PRODUCAOFPRD_ID.AsInteger);
      DMFichaProducao.fdqryTB_FICHA_PRODUCAO.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      if Acao = 'F' then Acao := 'A';
      QryNovo := DMFichaProducao.fdqryTB_FICHA_PRODUCAO;
      UClassAuditoria.AuditarQuery('TB_FICHA_PRODUCAO', 'FICHA PRODUCAO', vAudID, vAudDescricao, Acao, getNow, QryAnterior, QryNovo, DMFichaProducao.fdtrnsFichaProducao, TGlobal.GetInstance.UsuId);
    end;
    // Comitar e fechar Transação
    if (DMFichaProducao.fdtrnsFichaProducao.Active) then
      DMFichaProducao.fdtrnsFichaProducao.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (Acao = 'I') then
    begin
      if (not(DMFichaProducao.fdqryTB_FICHA_PRODUCAO.Active)) then
        Exit;
      // Excluir Pedido de venda
      UClassFichaProducao.ExcluirFichaProducaoItem(DMFichaProducao.fdqryTB_FICHA_PRODUCAOFPRD_ID.AsInteger);
      DMFichaProducao.fdqryTB_FICHA_PRODUCAO.Delete;
      if (DMFichaProducao.fdtrnsFichaProducao.Active) then
        DMFichaProducao.fdtrnsFichaProducao.Commit;
    end
    else
    begin
      if (DMFichaProducao.fdqryTB_FICHA_PRODUCAO.State in [dsEdit]) then
        DMFichaProducao.fdqryTB_FICHA_PRODUCAO.Cancel;
      if (DMFichaProducao.fdtrnsFichaProducao.Active) then
        DMFichaProducao.fdtrnsFichaProducao.Rollback;
    end;
  end;
  // Fechar Query Manutenção Nota Fiscal
  DMFichaProducao.fdqryTB_FICHA_PRODUCAO.Close;
  // Fechar Query Itens
  // Fechar Query Lista Itens
  UClassFichaProducao.FecharQueryListaItens;
  // Fehar Query que mostra auditoria do registro
  UClassAuditoria.FecharQueryAuditoriaRegistro;
end;

procedure MovimentarEstoqueProdutoAcabado(pAcao : string);
var
  objProdutoMov: TProdutoItem;
  vStatus, vSaida: string;
  vSaidaNumero: Integer;
begin
  // Se for igual a EXCLUI não processa
  if (pAcao <> 'E') then
  begin
    DMFichaProducao.fdqryLISTA_FICHA_PRODUCAO_ITEM.DisableConstraints;
    DMFichaProducao.fdqryLISTA_FICHA_PRODUCAO_ITEM.First;
    while not(DMFichaProducao.fdqryLISTA_FICHA_PRODUCAO_ITEM.Eof) do
    begin
      // Alimentar Objeto ProdutoItem para inclusão do registro de Movimentação
      objProdutoMov := TProdutoItem.Create;
      try
        objProdutoMov.PrdmProduto          := DMFichaProducao.fdqryLISTA_FICHA_PRODUCAO_ITEMFPRDI_PRODUTO.AsInteger;
        objProdutoMov.PrdmOrigemMovimento  := 'PRODUCAO';
        objProdutoMov.PrdmOrigemNumero     := DMFichaProducao.fdqryLISTA_FICHA_PRODUCAO_ITEMFPRDI_FICHA_PRODUCAO.AsInteger;
        objProdutoMov.PrdmOrigemItem       := DMFichaProducao.fdqryLISTA_FICHA_PRODUCAO_ITEMFPRDI_SEQUENCIA.AsInteger;
        objProdutoMov.PrdmUsuario          := TGlobal.GetInstance.UsuId;
        objProdutoMov.PrdmQuantidade       := DMFichaProducao.fdqryLISTA_FICHA_PRODUCAO_ITEMFPRDI_QTDE_ESTOQUE.AsFloat;
        objProdutoMov.PrdmDtLancamento     := getNow();
        if (DMFichaProducao.fdqryLISTA_FICHA_PRODUCAO_ITEMFPRDI_TIPO_PRODUTO.AsString = 'G') then
          objProdutoMov.PrdmProdGrade      := DMFichaProducao.fdqryLISTA_FICHA_PRODUCAO_ITEMFPRDI_GRADE.AsInteger;
        if (pAcao = 'I') or (pAcao = 'A') then
        begin
          objProdutoMov.PrdmDtMovimento    := DMFichaProducao.fdqryTB_FICHA_PRODUCAOFPRD_DT_PRODUCAO.AsDateTime;
          objProdutoMov.PrdmTipo           := 'ENT';
          objProdutoMov.PrdmHistorico      := 'ENTRADA REFERENTE A FICHA DE PRODUCAO: '+ DMFichaProducao.fdqryLISTA_FICHA_PRODUCAO_ITEMFPRDI_FICHA_PRODUCAO.AsString;
        end;
        // Se for Cancelamento
        if (pAcao = 'C') then
        begin
          objProdutoMov.PrdmDtMovimento      := getDate;
          objProdutoMov.PrdmTipo             := 'SAI';
          objProdutoMov.PrdmHistorico        := 'SAÍDA REF. CANCELAMENTO DA FICHA DE PRODUCAO: '+ DMFichaProducao.fdqryLISTA_FICHA_PRODUCAO_ITEMFPRDI_FICHA_PRODUCAO.AsString;
        end;
        // Incluir Movimentação para o Produto (ESTOQUE REAL)
        UClassProduto.IncluirMovimentacaoProduto(objProdutoMov, DMFichaProducao.fdtrnsFichaProducao);
        // Incluir Movimentação para o Produto (ESTOQUE FISCAL)
        UClassProduto.IncluirMovimentacaoProdutoNF(objProdutoMov, DMFichaProducao.fdtrnsFichaProducao);
      finally
        FreeAndNil(objProdutoMov);
      end;
       DMFichaProducao.fdqryLISTA_FICHA_PRODUCAO_ITEM.Next;
    end;
    DMFichaProducao.fdqryLISTA_FICHA_PRODUCAO_ITEM.EnableControls;
  end;
end;

procedure MovimentarEstoqueMatPrima(pAcao : string);
var
  objProdutoMov: TProdutoItem;
  vStatus, vSaida: string;
  vSaidaNumero: Integer;
begin
  // Se for igual a EXCLUI não processa
  if (pAcao <> 'E') then
  begin
    DMFichaProducao.fdqryLISTA_PRODUTO_COMPOSICAO.DisableConstraints;
    DMFichaProducao.fdqryLISTA_PRODUTO_COMPOSICAO.First;
    while not(DMFichaProducao.fdqryLISTA_PRODUTO_COMPOSICAO.Eof) do
    begin
      // Alimentar Objeto ProdutoItem para inclusão do registro de Movimentação
      objProdutoMov := TProdutoItem.Create;
      try
        objProdutoMov.PrdmProduto          := DMFichaProducao.fdqryLISTA_PRODUTO_COMPOSICAOPRDC_MATERIA_PRIMA.AsInteger;
        objProdutoMov.PrdmOrigemMovimento  := 'PRODUCAO';
        objProdutoMov.PrdmOrigemNumero     := DMFichaProducao.fdqryTB_FICHA_PRODUCAOFPRD_ID.AsInteger;
        objProdutoMov.PrdmOrigemItem       := DMFichaProducao.fdqryLISTA_PRODUTO_COMPOSICAOFPRDI_SEQUENCIA.AsInteger;
        objProdutoMov.PrdmUsuario          := TGlobal.GetInstance.UsuId;
        objProdutoMov.PrdmQuantidade       := DMFichaProducao.fdqryLISTA_PRODUTO_COMPOSICAOQTDE_ESTOQUE.AsFloat;
        objProdutoMov.PrdmDtLancamento     := getNow();
        if (pAcao = 'I') or (pAcao = 'A') then
        begin
          objProdutoMov.PrdmDtMovimento    := DMFichaProducao.fdqryTB_FICHA_PRODUCAOFPRD_DT_PRODUCAO.AsDateTime;
          objProdutoMov.PrdmTipo           := 'SAI';
          objProdutoMov.PrdmHistorico      := 'SAIDA REFERENTE FICHA DE PRODUCAO: '+ DMFichaProducao.fdqryTB_FICHA_PRODUCAOFPRD_ID.AsString + ' PRODUTO: ' + DMFichaProducao.fdqryLISTA_PRODUTO_COMPOSICAOPRDC_PRODUTO.AsString;
        end;
        // Se for Cancelamento
        if (pAcao = 'C') then
        begin
          objProdutoMov.PrdmDtMovimento      := getDate;
          objProdutoMov.PrdmTipo             := 'ENT';
          objProdutoMov.PrdmHistorico        := 'ENTRADA REF. CANCELAMENTO DA FICHA DE PRODUCAO: '+ DMFichaProducao.fdqryTB_FICHA_PRODUCAOFPRD_ID.AsString + ' PRODUTO: ' + DMFichaProducao.fdqryLISTA_PRODUTO_COMPOSICAOPRDC_PRODUTO.AsString;
        end;
        // Incluir Movimentação para o Produto (ESTOQUE REAL)
        UClassProduto.IncluirMovimentacaoProduto(objProdutoMov, DMFichaProducao.fdtrnsFichaProducao);
        // Incluir Movimentação para o Produto (ESTOQUE FISCAL)
        UClassProduto.IncluirMovimentacaoProdutoNF(objProdutoMov, DMFichaProducao.fdtrnsFichaProducao);
      finally
        FreeAndNil(objProdutoMov);
      end;
       DMFichaProducao.fdqryLISTA_PRODUTO_COMPOSICAO.Next;
    end;
    DMFichaProducao.fdqryLISTA_PRODUTO_COMPOSICAO.EnableControls;
  end;
end;

procedure MovimentarEstoque(pAcao: string);
begin
  // Se acao for INCLUIR ou ALTERAR ou EXCLUIR exclui toda movimentação existente para essa Producao
  if (pAcao = 'I') or (pAcao = 'A') or (pAcao = 'E')then
  begin
    UClassProduto.ExcluirMovimentacaoEstoque('PRODUCAO', DMFichaProducao.fdqryTB_FICHA_PRODUCAOFPRD_ID.AsInteger, 0, DMFichaProducao.fdtrnsFichaProducao);
  end;
  // Movimentar Estoque Materia Prima
  UClassFichaProducao.MovimentarEstoqueMatPrima(pAcao);
  // Movimentar Estoque Produto Acabado
  UClassFichaProducao.MovimentarEstoqueProdutoAcabado(pAcao);
end;

//Itens
procedure AbrirQueryListaItens(pAberturaItem : TParametro);
begin
  // Abrir Query Pedido Itens
  DMFichaProducao.fdqryLISTA_FICHA_PRODUCAO_ITEM.Close;
  DMFichaProducao.fdqryLISTA_FICHA_PRODUCAO_ITEM.ParamByName('fprdi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMFichaProducao.fdqryLISTA_FICHA_PRODUCAO_ITEM.ParamByName('fprdi_ficha_producao').AsInteger := pAberturaItem.pInteger01;
  DMFichaProducao.fdqryLISTA_FICHA_PRODUCAO_ITEM.Open();

  DMFichaProducao.fdqryLISTA_PRODUTO_COMPOSICAO.Close;
  DMFichaProducao.fdqryLISTA_PRODUTO_COMPOSICAO.ParamByName('prdc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMFichaProducao.fdqryLISTA_PRODUTO_COMPOSICAO.ParamByName('fprdi_ficha_producao').AsInteger := pAberturaItem.pInteger01;
  DMFichaProducao.fdqryLISTA_PRODUTO_COMPOSICAO.ParamByName('prdc_dt_inicio').AsDateTime := DMFichaProducao.fdqryTB_FICHA_PRODUCAOFPRD_DT_PRODUCAO.AsDateTime;
  DMFichaProducao.fdqryLISTA_PRODUTO_COMPOSICAO.Open();
end;

procedure FecharQueryListaItens();
begin
  // Fechar Query Itens
  DMFichaProducao.fdqryLISTA_FICHA_PRODUCAO_ITEM.Close;
  // Fechar Query Composicao Produto
  DMFichaProducao.fdqryLISTA_PRODUTO_COMPOSICAO.Close;
  if (DMFichaProducao.fdtrnsFichaProducao.Active) then
    DMFichaProducao.fdtrnsFichaProducao.CommitRetaining;
end;

procedure AbrirQueryItem(pAbertura: TParametro);
begin
  // Abrir Query para manutenção do Item do Pedido
  DMFichaProducao.fdqryTB_FICHA_PRODUCAO_ITEM.Close;
  DMFichaProducao.fdqryTB_FICHA_PRODUCAO_ITEM.ParamByName('fprdi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMFichaProducao.fdqryTB_FICHA_PRODUCAO_ITEM.ParamByName('fprdi_ficha_producao').AsInteger := pAbertura.pInteger01;
  DMFichaProducao.fdqryTB_FICHA_PRODUCAO_ITEM.ParamByName('fprdi_sequencia').AsInteger := pAbertura.pInteger02;
  DMFichaProducao.fdqryTB_FICHA_PRODUCAO_ITEM.Open;
end;

procedure IniciarCadastroItem(Acao: string; pAbertura: TParametro);
begin
  DMFichaProducao.fdqryTB_FICHA_PRODUCAO_ITEM.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger02 := 0;
    AbrirQueryItem(pAbertura);

    // 2 - Incluir o novo registro
    DMFichaProducao.fdqryTB_FICHA_PRODUCAO_ITEM.Insert;

    // 3 - Buscar o ultimo sequencial
    DMFichaProducao.fdqryTB_FICHA_PRODUCAO_ITEMFPRDI_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMFichaProducao.fdqryTB_FICHA_PRODUCAO_ITEMFPRDI_FICHA_PRODUCAO.AsInteger := pAbertura.pInteger01;
    DMFichaProducao.fdqryTB_FICHA_PRODUCAO_ITEMFPRDI_SEQUENCIA.AsInteger := SequencialFichaProducaoItem(pAbertura.pInteger01);

    DMFichaProducao.fdqryTB_FICHA_PRODUCAO_ITEMFPRDI_QUANTIDADE.AsCurrency := 0;

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryItem(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMFichaProducao.fdqryTB_FICHA_PRODUCAO_ITEM.Edit;

    // Copiar Query para Auditar
    QryItemAnterior := TFDQuery.Create(nil);
    QryItemAnterior.Connection := DMBase.fdconBase;
    QryItemAnterior.Transaction := DMFichaProducao.fdtrnsFichaProducao;
    QryItemAnterior.Close;
    QryItemAnterior.SQL.Clear;
    QryItemAnterior.SQL.Text := DMFichaProducao.fdqryTB_FICHA_PRODUCAO_ITEM.SQL.Text;
    QryItemAnterior.ParamByName('fprdi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryItemAnterior.ParamByName('fprdi_ficha_producao').AsInteger := pAbertura.pInteger01;
    QryItemAnterior.ParamByName('fprdi_sequencia').AsInteger := pAbertura.pInteger02;
    QryItemAnterior.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C')  then
  begin
    // 1 - Abrir o dataset
    AbrirQueryItem(pAbertura);
  end;
end;

procedure FinalizarCadastroItem(Botao, Acao: string);
var
  mensagem: string;
  vPedidoID, vDescPedido: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vPedidoID   := DMFichaProducao.fdqryTB_FICHA_PRODUCAO_ITEMFPRDI_FICHA_PRODUCAO.AsString;
    vDescPedido := Copy('Item: ' + DMFichaProducao.fdqryTB_FICHA_PRODUCAO_ITEMFPRDI_PRODUTO.AsString + ' - ' + UClassProduto.RetornarDadosProduto(DMFichaProducao.fdqryTB_FICHA_PRODUCAO_ITEMFPRDI_PRODUTO.AsInteger).PrdDescricao,01,100);
    if (Acao = 'I') or (Acao = 'V') or (Acao = 'A')then
    begin
      // Gravar Pedido
      if (DMFichaProducao.fdqryTB_FICHA_PRODUCAO_ITEM.State in [dsEdit, dsInsert]) then
        DMFichaProducao.fdqryTB_FICHA_PRODUCAO_ITEM.Post;
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir item pedido
      DMFichaProducao.fdqryTB_FICHA_PRODUCAO_ITEM.Delete;
    end;
    // Auditar se Estiver Alterando Pedido e Ação do Item for diferente de Visualizar
    if (vAcaoManutencao = 'A') and (Acao <> 'V') then
    begin
      QryItemNovo := DMFichaProducao.fdqryTB_FICHA_PRODUCAO_ITEM;
      UClassAuditoria.AuditarQuery('TB_FICHA_PRODUCAO', 'FICHA PRODUCAO ITEM', vPedidoID, vDescPedido, Acao, getNow, QryItemAnterior, QryItemNovo, DMFichaProducao.fdtrnsFichaProducao, TGlobal.GetInstance.UsuId);
    end;
    if (DMFichaProducao.fdtrnsFichaProducao.Active) then
      DMFichaProducao.fdtrnsFichaProducao.CommitRetaining;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMFichaProducao.fdqryTB_FICHA_PRODUCAO_ITEM.State in [dsEdit, dsInsert]) then
      DMFichaProducao.fdqryTB_FICHA_PRODUCAO_ITEM.Cancel;
    if (DMFichaProducao.fdtrnsFichaProducao.Active) then
      DMFichaProducao.fdtrnsFichaProducao.Rollback;
  end;
  DMFichaProducao.fdqryTB_FICHA_PRODUCAO_ITEM.Close;
end;

function SequencialFichaProducaoItem(pFichaProducao: Integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMFichaProducao.fdtrnsFichaProducao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_ficha_producao_item.fprdi_sequencia), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_ficha_producao_item                                                    ');
    Query.SQL.Add('where                                                                          ');
    Query.SQL.Add('  (tb_ficha_producao_item.fprdi_empresa = :fprdi_empresa) and                   ');
    Query.SQL.Add('  (tb_ficha_producao_item.fprdi_ficha_producao = :fprdi_ficha_producao)        ');
    Query.ParamByName('fprdi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('fprdi_ficha_producao').AsInteger := pFichaProducao;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

function VerificaExistenciaProduto(pPedido, pProduto, pGrade: Integer): Boolean;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMFichaProducao.fdtrnsFichaProducao;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add('select first 1 tb_ficha_producao_item.fprdi_produto                             ');
    Query.SQL.Add('from tb_ficha_producao_item                                                     ');
    Query.SQL.Add('where                                                                           ');
    Query.SQL.Add('       (tb_ficha_producao_item.fprdi_empresa =         :fprdi_empresa)          ');
    Query.SQL.Add('   and (tb_ficha_producao_item.fprdi_ficha_producao =  :fprdi_ficha_producao)   ');
    Query.SQL.Add('   and (tb_ficha_producao_item.fprdi_produto =         :fprdi_produto)          ');
    if (pGrade > 0) then
      Query.SQL.Add('   and (tb_ficha_producao_item.fprdi_grade =           :fprdi_grade)          ');

    Query.ParamByName('fprdi_empresa').AsInteger  := TGlobal.GetInstance.EmpId;
    Query.ParamByName('fprdi_ficha_producao').AsInteger := pPedido;
    Query.ParamByName('fprdi_produto').AsInteger  := pProduto;
    if (pGrade > 0) then
      Query.ParamByName('fprdi_grade').AsInteger  := pGrade;
    Query.Open;

    if (Query.RecordCount > 0) then
      Result := True
    else
      Result := False;

    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure ExcluirFichaProducaoItem(pFichaProducao: integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMFichaProducao.fdtrnsFichaProducao;
    // Exclui todos os itens
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_ficha_producao_item               ');
    Query.SQL.Add(' where (fprdi_empresa = :fprdi_empresa) and       ');
    Query.SQL.Add('      (fprdi_ficha_producao = :fprdi_ficha_producao)  ');
    Query.ParamByName('fprdi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('fprdi_ficha_producao').AsInteger := pFichaProducao;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure CalcularFichaProducaoItem(Acao: string);
begin
  if ((Acao = 'I') or (Acao = 'A')) then
  begin
    // Calcular Qtde que irá movimentar o estoque
    // Se fator de conversão for Multiplicar
    if (DMFichaProducao.fdqryTB_FICHA_PRODUCAO_ITEMFPRDI_FATOR_CONVERSAO.AsString = 'M') then
      DMFichaProducao.fdqryTB_FICHA_PRODUCAO_ITEMFPRDI_QTDE_ESTOQUE.AsFloat := (DMFichaProducao.fdqryTB_FICHA_PRODUCAO_ITEMFPRDI_QUANTIDADE.AsFloat
                                                                                  * DMFichaProducao.fdqryTB_FICHA_PRODUCAO_ITEMFPRDI_QTDE_CONVERSAO.AsFloat)
    else // Se for Dividir
    if (DMFichaProducao.fdqryTB_FICHA_PRODUCAO_ITEMFPRDI_FATOR_CONVERSAO.AsString = 'D') then
      DMFichaProducao.fdqryTB_FICHA_PRODUCAO_ITEMFPRDI_QTDE_ESTOQUE.AsFloat := (DMFichaProducao.fdqryTB_FICHA_PRODUCAO_ITEMFPRDI_QUANTIDADE.AsFloat
                                                                                  / DMFichaProducao.fdqryTB_FICHA_PRODUCAO_ITEMFPRDI_QTDE_CONVERSAO.AsFloat)
    else
      DMFichaProducao.fdqryTB_FICHA_PRODUCAO_ITEMFPRDI_QTDE_ESTOQUE.AsFloat := (DMFichaProducao.fdqryTB_FICHA_PRODUCAO_ITEMFPRDI_QUANTIDADE.AsFloat);

    // Garantir quantidade a baixar no estoque
    if not (DMFichaProducao.fdqryTB_FICHA_PRODUCAO_ITEMFPRDI_QTDE_ESTOQUE.AsFloat > 0) then
      DMFichaProducao.fdqryTB_FICHA_PRODUCAO_ITEMFPRDI_QTDE_ESTOQUE.AsFloat := (DMFichaProducao.fdqryTB_FICHA_PRODUCAO_ITEMFPRDI_QUANTIDADE.AsFloat);
  end;
end;

procedure CalcularFichaProducao(Acao: string);
begin
  if ((Acao = 'I') or (Acao = 'A')) then
  begin
    // Calcular Valor total do pedido.
    DMFichaProducao.fdqryTB_FICHA_PRODUCAO.OnCalcFields(DMFichaProducao.fdqryTB_FICHA_PRODUCAO);
    // Total
    DMFichaProducao.fdqryTB_FICHA_PRODUCAOFPRD_QTDE_PRODUTOS.AsInteger       := DMFichaProducao.fdqryTB_FICHA_PRODUCAOFC_QTDE_PRODUTO.AsInteger;
    DMFichaProducao.fdqryTB_FICHA_PRODUCAOFPRD_PESO_BRUTO.AsCurrency         := DMFichaProducao.fdqryTB_FICHA_PRODUCAOFC_PESO_BRUTO.AsCurrency;
    DMFichaProducao.fdqryTB_FICHA_PRODUCAOFPRD_PESO_LIQUIDO.AsCurrency       := DMFichaProducao.fdqryTB_FICHA_PRODUCAOFC_PESO_LIQUIDO.AsCurrency;
  end;
end;

procedure AbrirQueryImpressao(pAbertura: TParametro);
begin
  UClassFichaProducao.AbrirQueryListaItens(pAbertura);

  DMFichaProducao.fdqryIMPRESSAO_FICHA_PRODUCAO.Close;
  DMFichaProducao.fdqryIMPRESSAO_FICHA_PRODUCAO.ParamByName('fprd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMFichaProducao.fdqryIMPRESSAO_FICHA_PRODUCAO.ParamByName('fprd_id').AsInteger := pAbertura.pInteger01;
  DMFichaProducao.fdqryIMPRESSAO_FICHA_PRODUCAO.Open();
end;

procedure FecharQueryImpressao();
begin
  DMFichaProducao.fdqryIMPRESSAO_FICHA_PRODUCAO.Close;
  if (DMFichaProducao.fdtrnsFichaProducao.Active) then
    DMFichaProducao.fdtrnsFichaProducao.Commit;
end;

procedure ImprimirFichaProducaoModelo01(pParametro: TParametro);
  procedure IncrementaLinha();
  begin
    if (DMFichaProducao.Linha = 62) then
    begin
      DMFichaProducao.rdprntFichaProducaoModelo01.Imp(DMFichaProducao.Linha, 1, ' ');
      DMFichaProducao.rdprntFichaProducaoModelo01.Imp(DMFichaProducao.Linha, 95, ' ');
      DMFichaProducao.rdprntFichaProducaoModelo01.Imp(DMFichaProducao.Linha + 1, 1, ' ');
      DMFichaProducao.rdprntFichaProducaoModelo01.Imp(DMFichaProducao.Linha + 1, 95, ' ');
      DMFichaProducao.rdprntFichaProducaoModelo01.Imp(DMFichaProducao.Linha + 2, 1, ' ');
      DMFichaProducao.rdprntFichaProducaoModelo01.Imp(DMFichaProducao.Linha + 2, 83, 'CONTINUA -> ');
      DMFichaProducao.rdprntFichaProducaoModelo01.Imp(DMFichaProducao.Linha + 2, 95, ' ');
//      DMCarga.rdprntFichaProducaoModelo01.Imp(DMCarga.Linha + 3, 1, '+---------------------------------------------------------------------------------------------+');
      DMFichaProducao.rdprntFichaProducaoModelo01.LinhaH(DMFichaProducao.Linha, 01, 96, 0, false); //Imprime linha separando
      DMFichaProducao.rdprntFichaProducaoModelo01.Novapagina;
    end
    else
      DMFichaProducao.Linha := DMFichaProducao.Linha + 1;
  end;
begin
//  vHint := TGlobal.GetInstance.MensagemAviso('AGUARDE... GERANDO IMPRESSÃO...', 0);
  try
    AbrirQueryImpressao(pParametro);
    DMFichaProducao.rdprntFichaProducaoModelo01.Abrir;

    while not (DMFichaProducao.fdqryLISTA_FICHA_PRODUCAO_ITEM.Eof) do
      begin
        with DMFichaProducao.rdprntFichaProducaoModelo01 do
        begin
          ImpVal(DMFichaProducao.Linha, 02, '0000000', DMFichaProducao.fdqryLISTA_FICHA_PRODUCAO_ITEMFPRDI_PRODUTO.AsInteger, []);
          Impf(DMFichaProducao.Linha, 11, Copy(DMFichaProducao.fdqryLISTA_FICHA_PRODUCAO_ITEMPRD_DESCRICAO.AsString, 01, 47), []);
          ImpVal(DMFichaProducao.Linha, 62, '##,##0.0000', DMFichaProducao.fdqryLISTA_FICHA_PRODUCAO_ITEMFPRDI_QUANTIDADE.AsCurrency, []);
          ImpVal(DMFichaProducao.Linha, 76, '##,##0.00', DMFichaProducao.fdqryLISTA_FICHA_PRODUCAO_ITEMFPRDI_PESO_BRUTO_TOTAL.AsCurrency, []);
          ImpVal(DMFichaProducao.Linha, 86, '##,##0.00', DMFichaProducao.fdqryLISTA_FICHA_PRODUCAO_ITEMFPRDI_PESO_LIQUIDO_TOTAL.AsCurrency, []);
          IncrementaLinha();

          //Linha 1 observação
          if (Trim(Copy(DMFichaProducao.fdqryLISTA_FICHA_PRODUCAO_ITEMFPRDI_OBSERVACAO.AsString, 01, 158)) <> EmptyStr) then
          begin
            Impf(DMFichaProducao.Linha, 02, Copy(DMFichaProducao.fdqryLISTA_FICHA_PRODUCAO_ITEMFPRDI_OBSERVACAO.AsString, 01, 158), [comp20]);
            IncrementaLinha();
          end;

          //Linha 2 observação
          if (Trim(Copy(DMFichaProducao.fdqryLISTA_FICHA_PRODUCAO_ITEMFPRDI_OBSERVACAO.AsString, 159, 158)) <> EmptyStr) then
          begin
            Impf(DMFichaProducao.Linha, 02, Copy(DMFichaProducao.fdqryLISTA_FICHA_PRODUCAO_ITEMFPRDI_OBSERVACAO.AsString, 159, 158), [comp20]);
            IncrementaLinha();
          end;

          //Linha 3 observação
          if (Trim(Copy(DMFichaProducao.fdqryLISTA_FICHA_PRODUCAO_ITEMFPRDI_OBSERVACAO.AsString, 317, 158)) <> EmptyStr) then
          begin
            Impf(DMFichaProducao.Linha, 02, Copy(DMFichaProducao.fdqryLISTA_FICHA_PRODUCAO_ITEMFPRDI_OBSERVACAO.AsString, 317, 158), [comp20]);
            IncrementaLinha();
          end;

          //Linha 4 observação
          if (Trim(Copy(DMFichaProducao.fdqryLISTA_FICHA_PRODUCAO_ITEMFPRDI_OBSERVACAO.AsString, 475, 158)) <> EmptyStr) then
          begin
            Impf(DMFichaProducao.Linha, 02, Copy(DMFichaProducao.fdqryLISTA_FICHA_PRODUCAO_ITEMFPRDI_OBSERVACAO.AsString, 475, 158), [comp20]);
            IncrementaLinha();
          end;

          //Linha 5 observação
          if (Trim(Copy(DMFichaProducao.fdqryLISTA_FICHA_PRODUCAO_ITEMFPRDI_OBSERVACAO.AsString, 633, 158)) <> EmptyStr) then
          begin
            Impf(DMFichaProducao.Linha, 02, Copy(DMFichaProducao.fdqryLISTA_FICHA_PRODUCAO_ITEMFPRDI_OBSERVACAO.AsString, 633, 158), [comp20]);
            IncrementaLinha();
          end;

          //Linha 6 observação
          if (Trim(Copy(DMFichaProducao.fdqryLISTA_FICHA_PRODUCAO_ITEMFPRDI_OBSERVACAO.AsString, 791, 158)) <> EmptyStr) then
          begin
            Impf(DMFichaProducao.Linha, 02, Copy(DMFichaProducao.fdqryLISTA_FICHA_PRODUCAO_ITEMFPRDI_OBSERVACAO.AsString, 791, 158), [comp20]);
            IncrementaLinha();
          end;

          //Linha 7 observação
          if (Trim(Copy(DMFichaProducao.fdqryLISTA_FICHA_PRODUCAO_ITEMFPRDI_OBSERVACAO.AsString, 949, 158)) <> EmptyStr) then
          begin
            Impf(DMFichaProducao.Linha, 02, Copy(DMFichaProducao.fdqryLISTA_FICHA_PRODUCAO_ITEMFPRDI_OBSERVACAO.AsString, 949, 158), [comp20]);
            IncrementaLinha();
          end;

        end;
        DMFichaProducao.fdqryLISTA_FICHA_PRODUCAO_ITEM.Next;
      end;
      FecharQueryListaItens;

      DMFichaProducao.rdprntFichaProducaoModelo01.LinhaH(DMFichaProducao.Linha, 01, 96, 0, false); //Imprime linha separando
      IncrementaLinha();
      DMFichaProducao.rdprntFichaProducaoModelo01.Imp(DMFichaProducao.Linha, 05, '  QTDE PRODUTOS: ');
      DMFichaProducao.rdprntFichaProducaoModelo01.ImpVal(DMFichaProducao.Linha, 20, '###,##0', DMFichaProducao.fdqryIMPRESSAO_FICHA_PRODUCAOFPRD_QTDE_PRODUTOS.AsInteger, []);
      DMFichaProducao.rdprntFichaProducaoModelo01.Imp(DMFichaProducao.Linha, 39, 'PESO BRUTO:');
      DMFichaProducao.rdprntFichaProducaoModelo01.ImpVal(DMFichaProducao.Linha, 51, '###,##0.00', DMFichaProducao.fdqryIMPRESSAO_FICHA_PRODUCAOFPRD_PESO_BRUTO.AsCurrency, []);
      DMFichaProducao.rdprntFichaProducaoModelo01.Imp(DMFichaProducao.Linha, 72, 'PESO LIQUIDO:');
      DMFichaProducao.rdprntFichaProducaoModelo01.ImpVal(DMFichaProducao.Linha, 84, '###,##0.00', DMFichaProducao.fdqryIMPRESSAO_FICHA_PRODUCAOFPRD_PESO_LIQUIDO.AsCurrency, []);
      IncrementaLinha();
      DMFichaProducao.rdprntFichaProducaoModelo01.LinhaH(DMFichaProducao.Linha, 01, 96, 0, false); //Imprime linha separando
      IncrementaLinha();
      DMFichaProducao.rdprntFichaProducaoModelo01.Imp(DMFichaProducao.Linha, 2, 'OBSERVACAO: ');
      IncrementaLinha();
      DMFichaProducao.rdprntFichaProducaoModelo01.Imp(DMFichaProducao.Linha, 2, Copy(DMFichaProducao.fdqryIMPRESSAO_FICHA_PRODUCAOFPRD_OBSERVACAO.AsString, 01, 90));
      IncrementaLinha();
      DMFichaProducao.rdprntFichaProducaoModelo01.Imp(DMFichaProducao.Linha, 2, Copy(DMFichaProducao.fdqryIMPRESSAO_FICHA_PRODUCAOFPRD_OBSERVACAO.AsString, 91, 180));
      IncrementaLinha();
      DMFichaProducao.rdprntFichaProducaoModelo01.Imp(DMFichaProducao.Linha, 2, Copy(DMFichaProducao.fdqryIMPRESSAO_FICHA_PRODUCAOFPRD_OBSERVACAO.AsString, 181, 271));
      IncrementaLinha();
      DMFichaProducao.rdprntFichaProducaoModelo01.LinhaH(DMFichaProducao.Linha, 01, 96, 0, false); //Imprime linha separando
      IncrementaLinha();
  finally
    UClassFichaProducao.FecharQueryImpressao;
    DMFichaProducao.rdprntFichaProducaoModelo01.Fechar;
  end;
end;

procedure ImprimirFichaProducaoModelo02(pParametro: TParametro);
var
  Nome, Obs : string;
  procedure IncrementaLinha();
  begin
    if (DMFichaProducao.Linha = 62) then
    begin
      DMFichaProducao.rdprntFichaProducaoModelo02.Imp(DMFichaProducao.Linha, 1, ' ');
      DMFichaProducao.rdprntFichaProducaoModelo02.Imp(DMFichaProducao.Linha, 95, ' ');
      DMFichaProducao.rdprntFichaProducaoModelo02.Imp(DMFichaProducao.Linha + 1, 1, ' ');
      DMFichaProducao.rdprntFichaProducaoModelo02.Imp(DMFichaProducao.Linha + 1, 95, ' ');
      DMFichaProducao.rdprntFichaProducaoModelo02.Imp(DMFichaProducao.Linha + 2, 1, ' ');
      DMFichaProducao.rdprntFichaProducaoModelo02.Imp(DMFichaProducao.Linha + 2, 83, 'CONTINUA -> ');
      DMFichaProducao.rdprntFichaProducaoModelo02.Imp(DMFichaProducao.Linha + 2, 95, ' ');
//      DMCarga.rdprntFichaProducaoModelo02.Imp(DMCarga.Linha + 3, 1, '+---------------------------------------------------------------------------------------------+');
      DMFichaProducao.rdprntFichaProducaoModelo02.LinhaH(DMFichaProducao.Linha, 01, 96, 0, false); //Imprime linha separando
      DMFichaProducao.rdprntFichaProducaoModelo02.Novapagina;
    end
    else
      DMFichaProducao.Linha := DMFichaProducao.Linha + 1;
  end;
begin
//  vHint := TGlobal.GetInstance.MensagemAviso('AGUARDE... GERANDO IMPRESSÃO...', 0);
  try
    AbrirQueryImpressao(pParametro);
    DMFichaProducao.rdprntFichaProducaoModelo02.Abrir;

    while not (DMFichaProducao.fdqryLISTA_FICHA_PRODUCAO_ITEM.Eof) do
      begin
        with DMFichaProducao.rdprntFichaProducaoModelo02 do
        begin
          ImpVal(DMFichaProducao.Linha, 02, ',##0', DMFichaProducao.fdqryLISTA_FICHA_PRODUCAO_ITEMFPRDI_QUANTIDADE.AsCurrency, []);
             Nome := DMFichaProducao.fdqryLISTA_FICHA_PRODUCAO_ITEMPRD_DESCRICAO.AsString;
             Obs  := DMFichaProducao.fdqryLISTA_FICHA_PRODUCAO_ITEMFPRDI_OBSERVACAO.AsString;
          Impf(DMFichaProducao.Linha, 08, Nome + ' ' + Obs, []);
          ImpVal(DMFichaProducao.Linha, 91, '000000', DMFichaProducao.fdqryLISTA_FICHA_PRODUCAO_ITEMFPRDI_PRODUTO.AsInteger, []);
          IncrementaLinha();
        end;
        DMFichaProducao.fdqryLISTA_FICHA_PRODUCAO_ITEM.Next;
      end;
      FecharQueryListaItens;

      DMFichaProducao.rdprntFichaProducaoModelo02.LinhaH(DMFichaProducao.Linha, 01, 96, 0, false); //Imprime linha separando
      IncrementaLinha();
      DMFichaProducao.rdprntFichaProducaoModelo02.Imp(DMFichaProducao.Linha, 2, 'QTDE PRODUTOS: ');
      DMFichaProducao.rdprntFichaProducaoModelo02.ImpVal(DMFichaProducao.Linha, 11, '###,##0', DMFichaProducao.fdqryIMPRESSAO_FICHA_PRODUCAOFPRD_QTDE_PRODUTOS.AsInteger, []);
      IncrementaLinha();
      DMFichaProducao.rdprntFichaProducaoModelo02.LinhaH(DMFichaProducao.Linha, 01, 96, 0, false); //Imprime linha separando
      IncrementaLinha();
      DMFichaProducao.rdprntFichaProducaoModelo02.Imp(DMFichaProducao.Linha, 2, 'OBSERVACAO: ');
      IncrementaLinha();
      DMFichaProducao.rdprntFichaProducaoModelo02.Imp(DMFichaProducao.Linha, 2, Copy(DMFichaProducao.fdqryIMPRESSAO_FICHA_PRODUCAOFPRD_OBSERVACAO.AsString, 01, 90));
      IncrementaLinha();
      DMFichaProducao.rdprntFichaProducaoModelo02.Imp(DMFichaProducao.Linha, 2, Copy(DMFichaProducao.fdqryIMPRESSAO_FICHA_PRODUCAOFPRD_OBSERVACAO.AsString, 91, 180));
      IncrementaLinha();
      DMFichaProducao.rdprntFichaProducaoModelo02.Imp(DMFichaProducao.Linha, 2, Copy(DMFichaProducao.fdqryIMPRESSAO_FICHA_PRODUCAOFPRD_OBSERVACAO.AsString, 181, 271));
      IncrementaLinha();
      DMFichaProducao.rdprntFichaProducaoModelo02.LinhaH(DMFichaProducao.Linha, 01, 96, 0, false); //Imprime linha separando
      IncrementaLinha();
  finally
    UClassFichaProducao.FecharQueryImpressao;
    DMFichaProducao.rdprntFichaProducaoModelo02.Fechar;
  end;
end;

end.
