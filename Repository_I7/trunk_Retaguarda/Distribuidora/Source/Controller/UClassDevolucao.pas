unit UClassDevolucao;

interface

uses UClassGlobal, System.SysUtils, FireDAC.Comp.Client, UDMBase, DB, UClassAuditoria, Vcl.Controls, Vcl.Forms;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure AbrirQuery(pAbertura: TParametro);

  procedure FiltrarQueryListaDevolucao(pStatus, pDevolucao, pPedido, pCliente, pUsuario, pVendedor: string; pEmissaoInicial, pEmissaoFinal: TDate);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure CalcularValorDevolucao(Acao: string);
  procedure MovimentarEstoque(pAcao : string);
  procedure GerarFinanceiro();

  //Impressão da devolução
  procedure ImprimirDevolucao(pDevolucao: integer);
  procedure AbrirQueryImpressaoDevolucao(pDevolucao: integer);
  procedure FecharQueryImpressaoDevolucao;
  procedure AbrirQueryImpressaoDevolucaoItens(pDevolucao: integer);
  procedure FecharQueryImpressaoDevolucaoItens;
  procedure AbrirQueryRelDevolucao(pStatus, pTipo, pCliente, pVendedor: string; pDataInicial, pDataFinal: TDate);
  procedure FecharQueryRelDevolucao;

  //Consulta pedido venda
  function RetornarQueryPesquisaPedidoVenda(): TFDQuery;
  procedure FecharQueryPesquisaPedidoVenda();
  function AbrirQueryPesquisaPedidoVendaItem(pPedido: integer): TFDQuery;
  procedure FecharQueryPesquisaPedidoVendaItem();
  procedure CalcularValorDevolucaoItem(Acao: string);
  function VerificaExistenciaProduto(pPedido, pProduto, pGrade: Integer): Boolean;

  //Consulta Orçamento
  function AbrirQueryPesquisaOrcamentoItem(pOrcamento: integer): TFDQuery;
  procedure FecharQueryPesquisaOrcamentoItem();
  function RetornarQueryPesquisaOrcamento(): TFDQuery;
  procedure FecharQueryPesquisaOrcamento();

  //Itens
  procedure AbrirQueryItem(pAbertura: TParametro);
  procedure AbrirQueryListaItens(pAberturaItem: TParametro);
  procedure FecharQueryListaItens();
  procedure IniciarCadastroItem(Acao: string; pAbertura: TParametro);
  procedure FinalizarCadastroItem(Botao, Acao: string);
  procedure ExcluirItensDevolvidos(pDevolucao: Integer);
  function SequencialDevolucaoItens(pPedido: Integer): Integer;

  //Importar Pedido Vendas
  procedure AbrirQueryImportarPedidoVenda(pPedido: integer);
  procedure FecharQueryImportarPedidoVenda();
  procedure AbrirQueryImportarPedidoVendaItem(pPedido, pProduto, pSequencia: integer);
  procedure FecharQueryImportarPedidoVendaItem();

  //Importar Orçamento
  procedure AbrirQueryImportarOrcamento(pOrcamento: integer);
  procedure FecharQueryImportarOrcamento();
  procedure AbrirQueryImportarOrcamentoItem(pOrcamento, pSequencial: integer);
  procedure FecharQueryImportarOrcamentoItem();

  //Importar Consignado
  function AbrirQueryPesquisaPedidoConsignadoItem(pCliente: integer): TFDQuery;
  procedure FecharQueryPesquisaPedidoConsignadoItem();

  // Movimentar Plano de Contas
  procedure LancarMovimentacaoPlanoContas(pHistorico: String; pContaDebito, pContaCredito: Integer; pValor: Currency);

  //Selecionar Pedidos
  procedure IncluirPedido();
  procedure MarcarPedidos(str: string);
  procedure FiltrarQuerySelecionarPedidos(pDevolucao, pCliente, pVendedor: Integer; pDataVenctoInicial, pDataVenctoFinal: TDate);
  procedure FecharQuerySelecionarPedidos;
  procedure AbrirQueryListaPedidos(pAbertura: TParametro);

  var
  // Querys para Lançar a Auditoria
    QryAnterior, QryNovo: TFDQuery;
    vHint: THintWindow;
    QryItemAnterior, QryItemNovo: TFDQuery;
    vAcaoManutencao: string; // Variavel que vai controlar a Ação do formulario de Manutenção
                             // Importante para verificar se Manutenção Abriu como Edição grava Auditoria dos Itens

implementation

uses UDMDevolucao, UClassCliente, UClassProduto, UClassRecebimento,
  UClassMovimentoConta;

procedure AbrirQueryLista();
begin
  DMDevolucao.fdqryLISTA_DEVOLUCAO.Close;
  DMDevolucao.fdqryLISTA_DEVOLUCAO.ParamByName('dev_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMDevolucao.fdqryLISTA_DEVOLUCAO.ParamByName('dev_dt_emissao').AsDate := getDate;
  DMDevolucao.fdqryLISTA_DEVOLUCAO.Open();
end;

procedure FecharQueryLista();
begin
  DMDevolucao.fdqryLISTA_DEVOLUCAO.Close;
  if (DMDevolucao.fdtrnsDevolucao.Active) then
    DMDevolucao.fdtrnsDevolucao.Commit;
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  // Abrir Query Lista Itens
  UClassDevolucao.AbrirQueryListaItens(pAbertura);
  // Abrir Query Pedidos
  UClassDevolucao.AbrirQueryListaPedidos(pAbertura);

  // Abrir Query para manutenção da devolução
  DMDevolucao.fdqryTB_DEVOLUCAO.Close;
  DMDevolucao.fdqryTB_DEVOLUCAO.ParamByName('dev_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMDevolucao.fdqryTB_DEVOLUCAO.ParamByName('dev_id').AsInteger := pAbertura.pInteger01;
  DMDevolucao.fdqryTB_DEVOLUCAO.Open;
  if (DMDevolucao.fdqryTB_DEVOLUCAODEV_ORIGEM.AsString = 'O') then
    UClassDevolucao.AbrirQueryPesquisaOrcamentoItem(DMDevolucao.fdqryTB_DEVOLUCAODEV_ORCAMENTO.AsInteger)
  else
    UClassDevolucao.AbrirQueryPesquisaPedidoVendaItem(DMDevolucao.fdqryTB_DEVOLUCAODEV_PEDIDO.AsInteger);
end;

procedure FiltrarQueryListaDevolucao(pStatus, pDevolucao, pPedido, pCliente, pUsuario, pVendedor: string; pEmissaoInicial, pEmissaoFinal: TDate);
var
  vSqlPadrao: String;
begin
  // Salvar sql padrao e retorna-la qdo fechar query
  if (vSqlPadrao = EmptyStr) then
    vSqlPadrao := DMDevolucao.fdqryLISTA_DEVOLUCAO.SQL.Text;

  DMDevolucao.fdqryLISTA_DEVOLUCAO.Close;
  vSqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMDevolucao.fdqryLISTA_DEVOLUCAO);
  DMDevolucao.fdqryLISTA_DEVOLUCAO.SQL.Clear;
  DMDevolucao.fdqryLISTA_DEVOLUCAO.SQL.Add(vSqlPadrao);
  DMDevolucao.fdqryLISTA_DEVOLUCAO.SQL.Add('where (tb_devolucao.dev_empresa = :dev_empresa)');

  if (pStatus <> EmptyStr)then
   DMDevolucao.fdqryLISTA_DEVOLUCAO.SQL.Add(' and (tb_devolucao.dev_status = ' + QuotedStr(pStatus) + ')');

  if (pDevolucao <> EmptyStr)then
    DMDevolucao.fdqryLISTA_DEVOLUCAO.SQL.Add(' and (tb_devolucao.dev_id = ' + QuotedStr(pDevolucao) + ')');

  if (pPedido <> EmptyStr)then
    DMDevolucao.fdqryLISTA_DEVOLUCAO.SQL.Add(' and (tb_devolucao.dev_pedido = ' + QuotedStr(pPedido) + ')');

  if (pCliente <> EmptyStr)then
    DMDevolucao.fdqryLISTA_DEVOLUCAO.SQL.Add(' and (tb_devolucao.dev_cliente = ' + (pCliente) + ')');

  if (pVendedor <> EmptyStr)then
    DMDevolucao.fdqryLISTA_DEVOLUCAO.SQL.Add(' and (tb_devolucao.dev_vendedor = ' + (pVendedor) + ')');

  if (pUsuario <> EmptyStr)then
    DMDevolucao.fdqryLISTA_DEVOLUCAO.SQL.Add(' and (tb_devolucao.dev_usuario = ' + (pUsuario) + ')');

  if (pEmissaoFinal >= pEmissaoInicial) and (pEmissaoFinal > 0) then
    DMDevolucao.fdqryLISTA_DEVOLUCAO.SQL.Add(' and (tb_devolucao.dev_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pEmissaoInicial) + ' and '+ TGlobal.GetInstance.DataSQL(pEmissaoFinal) + ' ) ');

  DMDevolucao.fdqryLISTA_DEVOLUCAO.SQL.Add(' order by tb_devolucao.dev_id desc');

  DMDevolucao.fdqryLISTA_DEVOLUCAO.ParamByName('dev_empresa').AsInteger := TGlobal.GetInstance.EmpId;

  DMDevolucao.fdqryLISTA_DEVOLUCAO.Open();
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMDevolucao.fdtrnsDevolucao.StartTransaction;
  DMDevolucao.fdqryTB_DEVOLUCAO.Close;
  vAcaoManutencao := Acao;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    UClassDevolucao.AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMDevolucao.fdqryTB_DEVOLUCAO.Insert;

    // 3 - Buscar o ultimo sequencial
    DMDevolucao.fdqryTB_DEVOLUCAODEV_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMDevolucao.fdqryTB_DEVOLUCAODEV_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_DEVOLUCAO');
    pAbertura.pInteger01 := DMDevolucao.fdqryTB_DEVOLUCAODEV_ID.AsInteger;

    // 4 - Preecher os campos chave
    DMDevolucao.fdqryTB_DEVOLUCAODEV_STATUS.AsString := 'N';
    DMDevolucao.fdqryTB_DEVOLUCAODEV_ORIGEM.AsString := 'P';
    DMDevolucao.fdqryTB_DEVOLUCAODEV_DT_EMISSAO.AsDateTime := getDate;
    DMDevolucao.fdqryTB_DEVOLUCAODEV_GERAR_CREDITO.AsString := 'S';
    DMDevolucao.fdqryTB_DEVOLUCAODEV_TOTAL_DEVOLUCAO.AsFloat := 0;
    DMDevolucao.fdqryTB_DEVOLUCAODEV_USUARIO.AsInteger := TGlobal.GetInstance.UsuId;
    DMDevolucao.fdqryTB_DEVOLUCAODEV_AVULSA.AsString := 'N';

    if (pAbertura.pInteger02 > 0) then
      DMDevolucao.fdqryTB_DEVOLUCAODEV_CARGA.AsInteger := pAbertura.pInteger02;

    // 5 - Aplicar um commit não cíclico
    if (DMDevolucao.fdqryTB_DEVOLUCAO.State in [dsEdit, dsInsert]) then
      DMDevolucao.fdqryTB_DEVOLUCAO.Post;
    if (DMDevolucao.fdtrnsDevolucao.Active) then
      DMDevolucao.fdtrnsDevolucao.CommitRetaining;

    // 6 - Colocar o dataset em modo de edição
    DMDevolucao.fdqryTB_DEVOLUCAO.Edit;
  end;

  if (Acao = 'A') or (Acao = 'F')then
  begin
    // 1 - Abrir o dataset
    UClassDevolucao.AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMDevolucao.fdqryTB_DEVOLUCAO.Edit;
    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMDevolucao.fdtrnsDevolucao;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMDevolucao.fdqryTB_DEVOLUCAO.SQL.Text;
    QryAnterior.ParamByName('dev_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('dev_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C') then
  begin
    // 1 - Abrir o dataset
    UClassDevolucao.AbrirQuery(pAbertura);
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
    vAudID   := DMDevolucao.fdqryTB_DEVOLUCAODEV_ID.AsString;
    vAudDescricao := 'DEVOLUÇÃO : ' + DMDevolucao.fdqryTB_DEVOLUCAODEV_ID.AsString +' - '+  UClassCliente.RetornarDadosCliente(DMDevolucao.fdqryTB_DEVOLUCAODEV_CLIENTE.AsInteger).CliRSocialNome;
    if ((Acao = 'I') or (Acao = 'A')) then
    begin
      //Calcular totais
      UClassDevolucao.CalcularValorDevolucao(Acao);

      if not(DMDevolucao.fdqryTB_DEVOLUCAODEV_AVULSA.AsString = 'S') then
      begin
        //Gero o crédito para o cliente
        if ((DMDevolucao.fdqryTB_DEVOLUCAODEV_GERAR_CREDITO.AsString = 'S') and
           (DMDevolucao.fdqryTB_DEVOLUCAODEV_TOTAL_DEVOLUCAO.AsCurrency > 0))
        then
          UClassDevolucao.GerarFinanceiro;
      end
      else
      begin
        //Gero o crédito para o cliente
        if (DMDevolucao.fdqryTB_DEVOLUCAODEV_TOTAL_DEVOLUCAO.AsCurrency > 0) then
          UClassDevolucao.GerarFinanceiro;
      end;

      if (DMDevolucao.fdqryTB_DEVOLUCAODEV_ORIGEM.AsString = 'P') then
        DMDevolucao.fdqryTB_DEVOLUCAODEV_ORCAMENTO.Clear;

      if (DMDevolucao.fdqryTB_DEVOLUCAODEV_ORIGEM.AsString = 'O') then
        DMDevolucao.fdqryTB_DEVOLUCAODEV_PEDIDO.Clear;

      // Movimento o estoque do produto
      UClassDevolucao.MovimentarEstoque(Acao);

      // Gravar Devolução
      if (DMDevolucao.fdqryTB_DEVOLUCAO.State in [dsEdit, dsInsert]) then
        DMDevolucao.fdqryTB_DEVOLUCAO.Post;
    end
    else
    if (Acao = 'C') then
    begin
      // Se estiver Cancelando Devolução
      if (DMDevolucao.fdqryTB_DEVOLUCAODEV_STATUS.AsString = 'N') then
      begin
        // Cancelando o credito lançado para o cliente
        UClassRecebimento.ExcluirRecebimentosGerados('DEVOLUÇÃO', DMDevolucao.fdqryTB_DEVOLUCAODEV_ID.AsInteger, DMDevolucao.fdtrnsDevolucao);

        // Cancelar Movimentação de Plano de Contas
        UClassMovimentoConta.CancelarMovimentacaoConta('DEVOLUCAO', DMDevolucao.fdqryTB_DEVOLUCAODEV_ID.AsInteger, DMDevolucao.fdtrnsDevolucao);

        // Cancelando a Devolução com os produtos
        UClassDevolucao.MovimentarEstoque(Acao);

        // Cancelando o credito lançado para o cliente
        UClassRecebimento.ExcluirPedidosSelecionados(DMDevolucao.fdqryTB_DEVOLUCAODEV_ID.AsInteger, DMDevolucao.fdtrnsDevolucao);

        DMDevolucao.fdqryTB_DEVOLUCAO.Edit;
          DMDevolucao.fdqryTB_DEVOLUCAODEV_STATUS.AsString := 'C';
        DMDevolucao.fdqryTB_DEVOLUCAO.Post;
      end
    end
    else
    if (Acao = 'E') then
    begin
      UClassDevolucao.ExcluirItensDevolvidos(DMDevolucao.fdqryTB_DEVOLUCAODEV_ID.AsInteger);
      // Cancelando o credito lançado para o cliente
      UClassRecebimento.ExcluirRecebimentosGerados('DEVOLUÇÃO', DMDevolucao.fdqryTB_DEVOLUCAODEV_ID.AsInteger, DMDevolucao.fdtrnsDevolucao);
      // Cancelando o credito lançado para o cliente
      UClassRecebimento.ExcluirPedidosSelecionados(DMDevolucao.fdqryTB_DEVOLUCAODEV_ID.AsInteger, DMDevolucao.fdtrnsDevolucao);
      // Excluir devolução
      DMDevolucao.fdqryTB_DEVOLUCAO.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMDevolucao.fdqryTB_DEVOLUCAO;
      UClassAuditoria.AuditarQuery('TB_DEVOLUCAO', 'DEVOLUÇÃO', vAudID, vAudDescricao, Acao, getNow, QryAnterior, QryNovo, DMDevolucao.fdtrnsDevolucao, TGlobal.GetInstance.UsuId);
    end;
    // Comitar e fechar Transação
    if (DMDevolucao.fdtrnsDevolucao.Active) then
      DMDevolucao.fdtrnsDevolucao.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (Acao = 'I') then
    begin
      // Excluir Devolução
      UClassDevolucao.ExcluirItensDevolvidos(DMDevolucao.fdqryTB_DEVOLUCAODEV_ID.AsInteger);
      // Cancelando o credito lançado para o cliente
      UClassRecebimento.ExcluirPedidosSelecionados(DMDevolucao.fdqryTB_DEVOLUCAODEV_ID.AsInteger, DMDevolucao.fdtrnsDevolucao);
      DMDevolucao.fdqryTB_DEVOLUCAO.Delete;
      if (DMDevolucao.fdtrnsDevolucao.Active) then
        DMDevolucao.fdtrnsDevolucao.Commit;
    end
    else
    begin
      if (DMDevolucao.fdqryTB_DEVOLUCAO.State in [dsEdit]) then
        DMDevolucao.fdqryTB_DEVOLUCAO.Cancel;
      if (DMDevolucao.fdtrnsDevolucao.Active) then
        DMDevolucao.fdtrnsDevolucao.Rollback;
    end;
  end;
  // Fechar Query Manutenção Devolução
  DMDevolucao.fdqryTB_DEVOLUCAO.Close;
  // Fechar Query Lista Itens
  UClassDevolucao.FecharQueryListaItens;
  // Fechar Query Lista Itens
  UClassDevolucao.FecharQueryPesquisaPedidoVendaItem;
  // Fechar lista dos Itens do Orçamento
  UClassDevolucao.FecharQueryPesquisaOrcamentoItem;
  // Fehar Query que mostra auditoria do registro
  UClassAuditoria.FecharQueryAuditoriaRegistro;
end;

procedure CalcularValorDevolucao(Acao: string);
begin
  if ((Acao = 'I') or (Acao = 'A')) then
  begin
    // Calcular Valor NOTA FISCAL
    DMDevolucao.fdqryTB_DEVOLUCAO.OnCalcFields(DMDevolucao.fdqryTB_DEVOLUCAO);
    // Total
    DMDevolucao.fdqryTB_DEVOLUCAODEV_TOTAL_DEVOLUCAO.AsCurrency := TGlobal.GetInstance.Arredondar(DMDevolucao.fdqryTB_DEVOLUCAOFC_TOTAL_DEVOLUCAO.AsCurrency, 2);
    // Valor Comissão
    DMDevolucao.fdqryTB_DEVOLUCAODEV_VALOR_COMISSAO.AsCurrency := TGlobal.GetInstance.Arredondar(DMDevolucao.fdqryTB_DEVOLUCAOFC_TOTAL_COMISSAO.AsCurrency, 2);
    // Saldo Flex
    DMDevolucao.fdqryTB_DEVOLUCAODEV_SALDO_FLEX.AsCurrency := TGlobal.GetInstance.Arredondar(DMDevolucao.fdqryTB_DEVOLUCAOFC_SALDO_FLEX.AsCurrency, 2);
  end;
end;


procedure MovimentarEstoque(pAcao : string);
var
  objProdutoMov: TProdutoItem;
  objProdutoChassi: TProdutoVeicChassi;
  pAberturaVeiculo: TParametro;
  vStatus, vSaida: string;
  vSaidaNumero: Integer;
  vPrecoCusto: Currency;
begin
  vPrecoCusto := 0;
  // Se acao for INCLUIR ou ALTERAR ou EXCLUIR exclui toda movimentação existente para essa Devolucao
  if (pAcao = 'I') or (pAcao = 'A') or (pAcao = 'E')then
  begin
    UClassProduto.ExcluirMovimentacaoEstoque('DEVOLUCAO', DMDevolucao.fdqryTB_DEVOLUCAODEV_ID.AsInteger, 0, DMDevolucao.fdtrnsDevolucao);
  end;

  // Se for igual a EXCLUI não processa
  if (pAcao <> 'E') then
  begin
    DMDevolucao.fdqryLISTA_DEVOLUCAO_ITEM.DisableConstraints;
    DMDevolucao.fdqryLISTA_DEVOLUCAO_ITEM.First;
    while not(DMDevolucao.fdqryLISTA_DEVOLUCAO_ITEM.Eof) do
    begin
      // Alimentar Objeto ProdutoItem para inclusão do registro de Movimentação
      objProdutoMov := TProdutoItem.Create;
      try
        objProdutoMov.PrdmProduto          := DMDevolucao.fdqryLISTA_DEVOLUCAO_ITEMDEVI_PRODUTO.AsInteger;
        objProdutoMov.PrdmOrigemMovimento  := 'DEVOLUCAO';
        objProdutoMov.PrdmOrigemNumero     := DMDevolucao.fdqryTB_DEVOLUCAODEV_ID.AsInteger;
        objProdutoMov.PrdmUsuario          := TGlobal.GetInstance.UsuId;
        if (DMDevolucao.fdqryLISTA_DEVOLUCAO_ITEMDEVI_QTDE_ESTOQUE.AsFloat > 0) then
          objProdutoMov.PrdmQuantidade       := DMDevolucao.fdqryLISTA_DEVOLUCAO_ITEMDEVI_QTDE_ESTOQUE.AsFloat
        else
          objProdutoMov.PrdmQuantidade       := DMDevolucao.fdqryLISTA_DEVOLUCAO_ITEMDEVI_QUANTIDADE.AsFloat;
        objProdutoMov.PrdmDtLancamento     := getNow();
        objProdutoMov.PrdmCustoUN          := UClassProduto.RetornarCustoMedio(DMDevolucao.fdqryLISTA_DEVOLUCAO_ITEMDEVI_PRODUTO.AsInteger, getDate);
        objProdutoMov.PrdmCusto            := (objProdutoMov.PrdmCustoUN * objProdutoMov.PrdmQuantidade);
        if (DMDevolucao.fdqryLISTA_DEVOLUCAO_ITEMDEVI_TIPO_PRODUTO.AsString = 'G') then
          objProdutoMov.PrdmProdGrade      := DMDevolucao.fdqryLISTA_DEVOLUCAO_ITEMDEVI_GRADE.AsInteger;
        if (pAcao = 'I') or (pAcao = 'A') then
        begin
          objProdutoMov.PrdmDtMovimento      := getDate;
          objProdutoMov.PrdmTipo           := 'ENT';
          objProdutoMov.PrdmHistorico      := 'ENTRADA REFERENTE A DEVOLUÇÃO: ' + DMDevolucao.fdqryTB_DEVOLUCAODEV_ID.AsString;
        end;
        // Se for Cancelamento
        if (pAcao = 'C') then
        begin
          objProdutoMov.PrdmDtMovimento      := getDate;
          objProdutoMov.PrdmTipo             := 'SAI';
          objProdutoMov.PrdmHistorico        := 'SAIDA REFERENTE AO CANCELAMENTO DA DEVOLUÇÃO: ' + DMDevolucao.fdqryTB_DEVOLUCAODEV_ID.AsString;
        end;
        // Incluir Movimentação para o Produto
        UClassProduto.IncluirMovimentacaoProduto(objProdutoMov, DMDevolucao.fdtrnsDevolucao);

       // Lançar Movimento Plano de Contas
        if (pAcao = 'I') or (pAcao = 'A') or (pAcao = 'F') then
        begin
          vPrecoCusto := vPrecoCusto + objProdutoMov.PrdmCusto;
        end;
      finally
        FreeAndNil(objProdutoMov);
      end;
       DMDevolucao.fdqryLISTA_DEVOLUCAO_ITEM.Next;
    end;
    DMDevolucao.fdqryLISTA_DEVOLUCAO_ITEM.EnableControls;
  end;
  // Lançar Movimentação Creditando do Estoque e Debitando no Custo
  if (vPrecoCusto > 0) and (TGlobal.GetInstance.EmpcContaEstDep > 0) and (DMDevolucao.fdqryTB_DEVOLUCAODEV_CONTA_CUSTO.AsInteger > 0) then
  begin
  // Lançar movimentação conta bancária
    UClassDevolucao.LancarMovimentacaoPlanoContas('MOVIMENTO ESTOQUE REF DEVOLUCAO: ' + DMDevolucao.fdqryTB_DEVOLUCAODEV_ID.AsString,
                                                  TGlobal.GetInstance.EmpcContaEstDep,
                                                  DMDevolucao.fdqryTB_DEVOLUCAODEV_CONTA_CUSTO.AsInteger,
                                                  vPrecoCusto);
  end;
end;

procedure GerarFinanceiro();
var
  objRecebimento: TRecebimento;
begin
  // Gravar Plano de contas Credito
  if (TGlobal.GetInstance.EmpcContaCreditoCli > 0) then
    DMDevolucao.fdqryTB_DEVOLUCAODEV_CONTA_CREDITO.AsInteger := TGlobal.GetInstance.EmpcContaCreditoCli;
  // Incluir Recebimento
  objRecebimento := TRecebimento.Create;
  try
    objRecebimento.RecTipo          := 'CR';
    objRecebimento.RecValor         :=  DMDevolucao.fdqryTB_DEVOLUCAODEV_TOTAL_DEVOLUCAO.AsCurrency;
    objRecebimento.RecStatus        := 'AB';
    objRecebimento.RecCliente       := DMDevolucao.fdqryTB_DEVOLUCAODEV_CLIENTE.AsInteger;
    objRecebimento.RecDtEmissao     := DMDevolucao.fdqryTB_DEVOLUCAODEV_DT_EMISSAO.AsDateTime;
    objRecebimento.RecDtVencimento  := getDate; // Verificar Vencimento
    objRecebimento.RecDtLancamento  := getNow();
    objRecebimento.RecDocumento     := 'DV-' + DMDevolucao.fdqryTB_DEVOLUCAODEV_ID.AsString;
    objRecebimento.RecAberto        := 'S';
    objRecebimento.RecUsuario       :=  TGlobal.GetInstance.UsuId;
    objRecebimento.RecOrigem        := 'DEVOLUÇÃO';
    objRecebimento.RecIdOrigem      := DMDevolucao.fdqryTB_DEVOLUCAODEV_ID.AsInteger;
    objRecebimento.RecObservacao    := 'INCLUSÃO DO RECEBIMENTO PELA DEVOLUÇÃO DE NUMERO: '+ DMDevolucao.fdqryTB_DEVOLUCAODEV_ID.AsString;
    objRecebimento.RecVendedor      := DMDevolucao.fdqryTB_DEVOLUCAODEV_VENDEDOR.AsInteger;
    objRecebimento.RecPercComissao  := TGlobal.GetInstance.Arredondar(((DMDevolucao.fdqryTB_DEVOLUCAODEV_VALOR_COMISSAO.AsCurrency / DMDevolucao.fdqryTB_DEVOLUCAODEV_TOTAL_DEVOLUCAO.AsCurrency) * 100), 2) ;
    objRecebimento.RecValorComissao := DMDevolucao.fdqryTB_DEVOLUCAODEV_VALOR_COMISSAO.AsCurrency;
    if (DMDevolucao.fdqryTB_DEVOLUCAODEV_PLANO_CONTAS.AsInteger > 0) and (DMDevolucao.fdqryTB_DEVOLUCAODEV_CONTA_CREDITO.AsInteger > 0) then
    begin
      objRecebimento.RecContaDebito  := DMDevolucao.fdqryTB_DEVOLUCAODEV_PLANO_CONTAS.AsInteger;
      objRecebimento.RecContaCredito := DMDevolucao.fdqryTB_DEVOLUCAODEV_CONTA_CREDITO.AsInteger;
    end;
    UClassRecebimento.IncluirRecebimento(objRecebimento, DMDevolucao.fdtrnsDevolucao);
  finally
    FreeAndNil(objRecebimento);
  end;
  // Lançar Movimentação Creditando do Estoque e Debitando no Custo
  if (DMDevolucao.fdqryTB_DEVOLUCAODEV_PLANO_CONTAS.AsInteger  > 0) and (DMDevolucao.fdqryTB_DEVOLUCAODEV_CONTA_CREDITO.AsInteger  > 0) then
    UClassDevolucao.LancarMovimentacaoPlanoContas('MOVIMENTO REF DEVOLUCAO: ' + DMDevolucao.fdqryTB_DEVOLUCAODEV_ID.AsString,
                                                  DMDevolucao.fdqryTB_DEVOLUCAODEV_PLANO_CONTAS.AsInteger,
                                                  DMDevolucao.fdqryTB_DEVOLUCAODEV_CONTA_CREDITO.AsInteger,
                                                  DMDevolucao.fdqryTB_DEVOLUCAODEV_TOTAL_DEVOLUCAO.AsCurrency);
end;

//Itens do pedido
procedure AbrirQueryItem(pAbertura: TParametro);
begin
  // Abrir Query para manutenção do Item devolução
  DMDevolucao.fdqryTB_DEVOLUCAO_ITEM.Close; //estava inibido verificar se vai fazer diferença
  DMDevolucao.fdqryTB_DEVOLUCAO_ITEM.ParamByName('devi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMDevolucao.fdqryTB_DEVOLUCAO_ITEM.ParamByName('devi_devolucao').AsInteger := pAbertura.pInteger01;
  DMDevolucao.fdqryTB_DEVOLUCAO_ITEM.ParamByName('devi_sequencia').AsInteger := pAbertura.pInteger02;
  DMDevolucao.fdqryTB_DEVOLUCAO_ITEM.Open;
end;

procedure AbrirQueryListaItens(pAberturaItem: TParametro);
begin
  // Abrir Query Pedido Itens
  DMDevolucao.fdqryLISTA_DEVOLUCAO_ITEM.Close;
  DMDevolucao.fdqryLISTA_DEVOLUCAO_ITEM.ParamByName('devi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMDevolucao.fdqryLISTA_DEVOLUCAO_ITEM.ParamByName('devi_devolucao').AsInteger := pAberturaItem.pInteger01;
  DMDevolucao.fdqryLISTA_DEVOLUCAO_ITEM.Open();
end;

procedure FecharQueryListaItens();
begin
  // Abrir Query Pedido Itens
  DMDevolucao.fdqryLISTA_DEVOLUCAO_ITEM.Close;
  if (DMDevolucao.fdtrnsDevolucao.Active) then
    DMDevolucao.fdtrnsDevolucao.CommitRetaining;
end;

procedure IniciarCadastroItem(Acao: string; pAbertura: TParametro);
begin
  DMDevolucao.fdqryTB_DEVOLUCAO_ITEM.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger02 := 0;
    AbrirQueryItem(pAbertura);

    // 2 - Incluir o novo registro
    DMDevolucao.fdqryTB_DEVOLUCAO_ITEM.Insert;

    // 3 - Buscar o ultimo sequencial
    DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_EMPRESA.AsInteger   := TGlobal.GetInstance.EmpId;
    DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_DEVOLUCAO.AsInteger := pAbertura.pInteger01;

    if (DMDevolucao.fdqryTB_DEVOLUCAODEV_AVULSA.AsString = 'N') then
    begin
      DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_SEQUENCIA.AsInteger := pAbertura.pInteger05;
      DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_COMISSAO.AsCurrency := pAbertura.pCurrency01;
      DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_PRODUTO.AsInteger := pAbertura.pInteger04;
      DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_SEQUENCIAL_ORIGEM.AsInteger := pAbertura.pInteger05;
      DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_VALOR_UNITARIO.AsCurrency := 0;
      DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_VALOR_TOTAL.AsCurrency := 0;
    end
    else
      DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_SEQUENCIA.AsInteger := SequencialDevolucaoItens(pAbertura.pInteger01);

    // 4 - Preecher os campos chave
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryItem(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMDevolucao.fdqryTB_DEVOLUCAO_ITEM.Edit;

    // Copiar Query para Auditar
    QryItemAnterior := TFDQuery.Create(nil);
    QryItemAnterior.Connection := DMBase.fdconBase;
    QryItemAnterior.Transaction := DMDevolucao.fdtrnsDevolucao;
    QryItemAnterior.Close;
    QryItemAnterior.SQL.Clear;
    QryItemAnterior.SQL.Text := DMDevolucao.fdqryTB_DEVOLUCAO_ITEM.SQL.Text;
    QryItemAnterior.ParamByName('devi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryItemAnterior.ParamByName('devi_devolucao').AsInteger := pAbertura.pInteger01;
    QryItemAnterior.ParamByName('devi_sequencia').AsInteger := pAbertura.pInteger02;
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
  vDevolucaoID, vDescDevolucao: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vDevolucaoID   := DMDevolucao.fdqryLISTA_DEVOLUCAODEV_ID.AsString;
    vDescDevolucao := Copy('Item: ' + DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_PRODUTO.AsString + ' - ' + UClassProduto.RetornarDadosProduto(DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_PRODUTO.AsInteger).PrdDescricao,01,100);
    if (Acao = 'I') then
    begin
      // Gravar Pedido
      if (DMDevolucao.fdqryTB_DEVOLUCAO_ITEM.State in [dsEdit, dsInsert]) then
        DMDevolucao.fdqryTB_DEVOLUCAO_ITEM.Post;
    end
    else
    if (Acao = 'V') or (Acao = 'A') then
    begin
      if (DMDevolucao.fdqryTB_DEVOLUCAO_ITEM.State in [dsEdit, dsInsert]) then
        DMDevolucao.fdqryTB_DEVOLUCAO_ITEM.Post;
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir item pedido
      DMDevolucao.fdqryTB_DEVOLUCAO_ITEM.Delete;
    end;
    // Auditar se Estiver Alterando Pedido e Ação do Item for diferente de Visualizar
    if (vAcaoManutencao = 'A') and (Acao <> 'V') then
    begin
      QryItemNovo := DMDevolucao.fdqryTB_DEVOLUCAO_ITEM;
      UClassAuditoria.AuditarQuery('TB_DEVOLUCAO', 'DEVOLUÇÃO ITEM', vDevolucaoID, vDescDevolucao, Acao, getNow, QryItemAnterior, QryItemNovo, DMDevolucao.fdtrnsDevolucao, TGlobal.GetInstance.UsuId);
    end;
    if (DMDevolucao.fdtrnsDevolucao.Active) then
      DMDevolucao.fdtrnsDevolucao.CommitRetaining;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMDevolucao.fdqryTB_DEVOLUCAO_ITEM.State in [dsEdit, dsInsert]) then
      DMDevolucao.fdqryTB_DEVOLUCAO_ITEM.Cancel;
    if (DMDevolucao.fdtrnsDevolucao.Active) then
      DMDevolucao.fdtrnsDevolucao.Rollback;
  end;
  DMDevolucao.fdqryTB_DEVOLUCAO_ITEM.Close;
end;

procedure ExcluirItensDevolvidos(pDevolucao: Integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMDevolucao.fdtrnsDevolucao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('delete from tb_devolucao_item ');
    Query.SQL.Add('where                                                                    ');
    Query.SQL.Add('  (tb_devolucao_item.devi_empresa   = :devi_empresa) and                 ');
    Query.SQL.Add('  (tb_devolucao_item.devi_devolucao = :devi_devolucao)                   ');
    Query.ParamByName('devi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('devi_devolucao').AsInteger := pDevolucao;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

function SequencialDevolucaoItens(pPedido: Integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMDevolucao.fdtrnsDevolucao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_devolucao_item.devi_sequencia), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_devolucao_item                                                   ');
    Query.SQL.Add('where                                                                    ');
    Query.SQL.Add('  (tb_devolucao_item.devi_empresa   = :devi_empresa) and                 ');
    Query.SQL.Add('  (tb_devolucao_item.devi_devolucao = :devi_devolucao)                   ');
    Query.ParamByName('devi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('devi_devolucao').AsInteger := pPedido;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

// Importar Pedido Venda
procedure AbrirQueryImportarPedidoVenda(pPedido: integer);
begin
  DMDevolucao.fdqryIMPORTAR_PEDIDO_VENDA.Close;
  DMDevolucao.fdqryIMPORTAR_PEDIDO_VENDA.ParamByName('pev_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMDevolucao.fdqryIMPORTAR_PEDIDO_VENDA.ParamByName('pev_id').AsInteger := pPedido;
  DMDevolucao.fdqryIMPORTAR_PEDIDO_VENDA.Open;
end;

procedure FecharQueryImportarPedidoVenda();
begin
  DMDevolucao.fdqryIMPORTAR_PEDIDO_VENDA.Close;
end;

procedure AbrirQueryImportarPedidoVendaItem(pPedido, pProduto, pSequencia: integer);
begin
  DMDevolucao.fdqryIMPORTAR_PEDIDO_VENDA_ITEM.Close;
  DMDevolucao.fdqryIMPORTAR_PEDIDO_VENDA_ITEM.ParamByName('pevi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMDevolucao.fdqryIMPORTAR_PEDIDO_VENDA_ITEM.ParamByName('pevi_pedido_venda').AsInteger := pPedido;
  DMDevolucao.fdqryIMPORTAR_PEDIDO_VENDA_ITEM.ParamByName('pevi_produto').AsInteger := pProduto;
  DMDevolucao.fdqryIMPORTAR_PEDIDO_VENDA_ITEM.ParamByName('pevi_sequencia').AsInteger := pSequencia;
  DMDevolucao.fdqryIMPORTAR_PEDIDO_VENDA_ITEM.Open;
end;

procedure FecharQueryImportarPedidoVendaItem();
begin
  DMDevolucao.fdqryIMPORTAR_PEDIDO_VENDA_ITEM.Close;
end;

// Importar Orçamento
procedure AbrirQueryImportarOrcamento(pOrcamento: integer);
begin
  DMDevolucao.fdqryIMPORTAR_ORCAMENTO.Close;
  DMDevolucao.fdqryIMPORTAR_ORCAMENTO.ParamByName('orc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMDevolucao.fdqryIMPORTAR_ORCAMENTO.ParamByName('orc_id').AsInteger := pOrcamento;
  DMDevolucao.fdqryIMPORTAR_ORCAMENTO.Open;
end;

procedure FecharQueryImportarOrcamento();
begin
  DMDevolucao.fdqryIMPORTAR_ORCAMENTO.Close;
end;

procedure AbrirQueryImportarOrcamentoItem(pOrcamento, pSequencial: integer);
begin
  DMDevolucao.fdqryIMPORTAR_ORCAMENTO_ITEM.Close;
  DMDevolucao.fdqryIMPORTAR_ORCAMENTO_ITEM.ParamByName('orci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMDevolucao.fdqryIMPORTAR_ORCAMENTO_ITEM.ParamByName('orci_orcamento').AsInteger := pOrcamento;
  DMDevolucao.fdqryIMPORTAR_ORCAMENTO_ITEM.ParamByName('orci_sequencial').AsInteger := pSequencial;
  DMDevolucao.fdqryIMPORTAR_ORCAMENTO_ITEM.Open;
end;

procedure FecharQueryImportarOrcamentoItem();
begin
  DMDevolucao.fdqryIMPORTAR_ORCAMENTO_ITEM.Close;
end;

function RetornarQueryPesquisaPedidoVenda(): TFDQuery;
begin
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA.Close;
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA.ParamByName('pev_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  Result := DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA;
end;

procedure FecharQueryPesquisaPedidoVenda();
begin
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA.Close;
end;

function RetornarQueryPesquisaOrcamento(): TFDQuery;
begin
  DMDevolucao.fdqryPESQUISA_ORCAMENTO.Close;
  DMDevolucao.fdqryPESQUISA_ORCAMENTO.ParamByName('orc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  Result := DMDevolucao.fdqryPESQUISA_ORCAMENTO;
end;

procedure FecharQueryPesquisaOrcamento();
begin
  DMDevolucao.fdqryPESQUISA_ORCAMENTO.Close;
end;

function AbrirQueryPesquisaPedidoVendaItem(pPedido: integer): TFDQuery;
begin
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.Close;
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Clear;
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add(' select                                                                                                                                  ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('    tb_pedido_venda_item.pevi_sequencia,                                                                                                 ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('    tb_pedido_venda_item.pevi_produto,                                                                                                   ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('    tb_produto.prd_descricao,                                                                                                            ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('    tb_grade.gra_descricao,                                                                                                              ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('    tb_pedido_venda_item.pevi_grade,                                                                                                     ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('    tb_pedido_venda_item.pevi_un_venda,                                                                                                  ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('    (tb_pedido_venda_item.pevi_quantidade - (select coalesce(SUM(tb_devolucao_item.devi_quantidade),0) as QtdeDevolvida                  ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('                                             from tb_devolucao_item                                                                      ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('                                               left outer join tb_devolucao on (tb_devolucao_item.devi_empresa = tb_devolucao.dev_empresa) and (tb_devolucao_item.devi_devolucao = tb_devolucao.dev_id) ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('                                             where                                                                                       ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('                                               (tb_devolucao_item.devi_empresa = :pevi_empresa)                                          ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('                                             and                                                                                         ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('                                               (tb_devolucao.dev_pedido = :pevi_pedido_venda)                                            ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('                                             and                                                                                         ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('                                               (tb_devolucao_item.devi_produto = tb_pedido_venda_item.pevi_produto)                      ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('                                             and                                                                                         ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('                                               (tb_devolucao_item.devi_sequencia = tb_pedido_venda_item.pevi_sequencia)                  ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('                                             and                                                                                         ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('                                               (tb_devolucao.dev_status <> ''C'')                                                        ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('                                              )                                                                                          ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('     ) as pevi_quantidade,                                                                                                               ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('    tb_pedido_venda_item.pevi_valor_unitario,                                                                                            ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('    tb_pedido_venda_item.pevi_valor_total,                                                                                               ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('    tb_pedido_venda_item.pevi_comissao,                                                                                                  ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('    tb_pedido_venda_item.pevi_valor_comissao,                                                                                            ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('     (select first 1 tb_prod_codigo_barras.prdc_cod_barras from tb_prod_codigo_barras                                                    ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('         where (tb_prod_codigo_barras.prdc_empresa = :pevi_empresa)                                                                      ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('            and (tb_prod_codigo_barras.prdc_produto = tb_produto.prd_id)                                                                 ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('            and (tb_prod_codigo_barras.prdc_principal =  ''S'')                                                                          ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('      ) as prd_cod_barras                                                                                                                ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add(' from tb_pedido_venda_item                                                                                                               ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('   left outer join tb_produto on (tb_pedido_venda_item.pevi_empresa = tb_produto.prd_empresa) and (tb_pedido_venda_item.pevi_produto = tb_produto.prd_id) ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('   left outer join tb_grade on (tb_pedido_venda_item.pevi_empresa = tb_grade.gra_empresa) and (tb_pedido_venda_item.pevi_grade = tb_grade.gra_id)         ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add(' where                                                                                                                                   ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('   (                                                                                                                                     ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('      (tb_pedido_venda_item.pevi_empresa = :pevi_empresa)                                                                                ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('   and                                                                                                                                   ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('      (tb_pedido_venda_item.pevi_pedido_venda = :pevi_pedido_venda)                                                                      ');

  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('   and                                                                                                                                   ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('      (tb_pedido_venda_item.pevi_quantidade > (select coalesce(SUM(tb_devolucao_item.devi_quantidade),0) as QtdeDevolvida                ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('                                             from tb_devolucao_item                                                                      ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('                                               left outer join tb_devolucao on (tb_devolucao_item.devi_empresa = tb_devolucao.dev_empresa) and (tb_devolucao_item.devi_devolucao = tb_devolucao.dev_id) ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('                                             where                                                                                       ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('                                               (tb_devolucao_item.devi_empresa = :pevi_empresa)                                          ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('                                             and                                                                                         ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('                                               (tb_devolucao.dev_pedido = :pevi_pedido_venda)                                            ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('                                             and                                                                                         ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('                                               (tb_devolucao_item.devi_produto = tb_pedido_venda_item.pevi_produto)                      ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('                                             and                                                                                         ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('                                               (tb_devolucao_item.devi_sequencia = tb_pedido_venda_item.pevi_sequencia)                  ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('                                             and                                                                                         ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('                                               (tb_devolucao.dev_status <> ''C'')                                                        ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('                                              )                                                                                          ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('       )                                                                                                                                 ');

  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('   )                                                                                                                                     ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add(' order by tb_pedido_venda_item.pevi_sequencia                                                                                            ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.ParamByName('pevi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.ParamByName('pevi_pedido_venda').AsInteger := pPedido;

//  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sql.txt');

  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.Open();
end;

procedure FecharQueryPesquisaPedidoVendaItem();
begin
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.Close;
end;

function AbrirQueryPesquisaOrcamentoItem(pOrcamento: integer): TFDQuery;
begin
  DMDevolucao.fdqryPESQUISA_ORCAMENTO_ITEM.Close;
  DMDevolucao.fdqryPESQUISA_ORCAMENTO_ITEM.ParamByName('orci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMDevolucao.fdqryPESQUISA_ORCAMENTO_ITEM.ParamByName('orci_orcamento').AsInteger := pOrcamento;
  DMDevolucao.fdqryPESQUISA_ORCAMENTO_ITEM.Open();
end;

procedure FecharQueryPesquisaOrcamentoItem();
begin
  DMDevolucao.fdqryPESQUISA_ORCAMENTO_ITEM.Close;
end;

procedure CalcularValorDevolucaoItem(Acao: string);
var
  vProduto: TProduto;
begin
  if ((Acao = 'I') or (Acao = 'A')) then
  begin
    // Calcular Valor
    DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_VALOR_TOTAL.AsCurrency := TGlobal.GetInstance.Arredondar((DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_QUANTIDADE.AsFloat
                                                                                                    * DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_VALOR_UNITARIO.AsFloat), 2);
     // Calcular Comissão do item
    DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_VALOR_COMISSAO.AsCurrency := TGlobal.GetInstance.Arredondar((DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_VALOR_TOTAL.AsCurrency
                                                                                                        * DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_COMISSAO.AsFloat) / 100, 4);

    DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_SALDO_FLEX.AsCurrency := TGlobal.GetInstance.Arredondar(DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_QUANTIDADE.AsFloat *
                                                                                                   (DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_VALOR_UNITARIO.AsCurrency -
                                                                                                    DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_UNITARIO_FLEX.AsFloat), 4);


   // Calcular Qtde que irá movimentar o estoque
    // Se fator de conversão for Multiplicar
    if (DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_FATOR_CONVERSAO.AsString = 'M') then
      DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_QTDE_ESTOQUE.AsFloat := (DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_QUANTIDADE.AsFloat
                                                                                  * DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_QTDE_CONVERSAO.AsFloat)
    else // Se for Dividir
    if (DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_FATOR_CONVERSAO.AsString = 'D') then
      DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_QTDE_ESTOQUE.AsFloat := (DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_QUANTIDADE.AsFloat
                                                                                  / DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_QTDE_CONVERSAO.AsFloat)
    else
      DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_QTDE_ESTOQUE.AsFloat := (DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_QUANTIDADE.AsFloat);

    // Garantir quantidade a baixar no estoque
    if not (DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_QTDE_ESTOQUE.AsFloat > 0) then
      DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_QTDE_ESTOQUE.AsFloat := (DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_QUANTIDADE.AsFloat);
  end;
end;

function VerificaExistenciaProduto(pPedido, pProduto, pGrade: Integer): Boolean;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMDevolucao.fdtrnsDevolucao;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add('select first 1 tb_pedido_venda_item.pevi_produto                              ');
    Query.SQL.Add('from tb_pedido_venda_item                                                     ');
    Query.SQL.Add('where                                                                         ');
    Query.SQL.Add('       (tb_pedido_venda_item.pevi_empresa =         :pevi_empresa)            ');
    Query.SQL.Add('   and (tb_pedido_venda_item.pevi_pedido_venda =    :pevi_pedido_venda)       ');
    Query.SQL.Add('   and (tb_pedido_venda_item.pevi_produto =         :pevi_produto)            ');
    if (pGrade > 0) then
      Query.SQL.Add('   and (tb_pedido_venda_item.pevi_grade =           :pevi_grade)              ');

    Query.ParamByName('pevi_empresa').AsInteger  := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pevi_pedido_venda').AsInteger := pPedido;
    Query.ParamByName('pevi_produto').AsInteger  := pProduto;
    if (pGrade > 0) then
      Query.ParamByName('pevi_grade').AsInteger  := pGrade;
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

//Impressão da Devolução
procedure ImprimirDevolucao(pDevolucao: integer);
  procedure IncrementaLinha();
  begin
    if (DMDevolucao.vLinha = 31) then
    begin
//        DMDevolucao.rdprntDevolucao.Novapagina;
    end
    else
      DMDevolucao.vLinha := DMDevolucao.vLinha + 1;
  end;
begin
  vHint := TGlobal.GetInstance.MensagemAviso('AGUARDE... GERANDO IMPRESSÃO...', 0);
//  try
//    AbrirQueryImpressaoDevolucao(pDevolucao);
//
//    if not(DMDevolucao.fdqryIMPRIMIR_DEVOLUCAO.RecordCount > 0) then
//      raise Exception.Create('Não existe pedido a ser impresso no intervalo informado');

//    DMDevolucao.rdprntDevolucao.Abrir;
//
//    DMDevolucao.fdqryIMPRIMIR_DEVOLUCAO.First;
//    while not (DMDevolucao.fdqryIMPRIMIR_DEVOLUCAO.Eof) do
//    begin
//      if not(DMDevolucao.fdqryIMPRIMIR_DEVOLUCAO.Bof) then
//        DMDevolucao.rdprntDevolucao.Novapagina;
//
//      DMDevolucao.rdprntDevolucao.Imp(1, 1, '+---------------------------------------------------------------------------------------------+');
//      DMDevolucao.rdprntDevolucao.Imp(2, 1, '|');
//      DMDevolucao.rdprntDevolucao.Imp(2, 95, '|');
//      DMDevolucao.rdprntDevolucao.Impf(2, 30, UClassGlobal.TGlobal.GetInstance.EmpFantasia, [expandido]);
//      DMDevolucao.rdprntDevolucao.Impf(3, 38, 'FONE: ' + UClassGlobal.TGlobal.GetInstance.EmpTelefone, []);
//      DMDevolucao.rdprntDevolucao.Imp(3, 1, '|');
//      DMDevolucao.rdprntDevolucao.Imp(3, 95, '|');
//      DMDevolucao.rdprntDevolucao.Imp(3, 78, FormatDateTime('DD/MM/YYYY HH:MM', getNow));
//
//      DMDevolucao.rdprntDevolucao.Imp(4, 1, '|---------------------------------------------------------------------------------------------|');
//      DMDevolucao.vLinha := 5;
//      DMDevolucao.rdprntDevolucao.Imp(5, 01, '| DEVOLUCAO: ' + FormatFloat('0000000', DMDevolucao.fdqryIMPRIMIR_DEVOLUCAODEV_ID.AsInteger));
//      DMDevolucao.rdprntDevolucao.Imp(5, 23, 'PEDIDO ORIGEM: ' + FormatFloat('0000000', DMDevolucao.fdqryIMPRIMIR_DEVOLUCAODEV_PEDIDO.AsInteger));
//      DMDevolucao.rdprntDevolucao.Imp(5, 77, 'EMISSAO: ' + FormatDateTime('DD/MM/YY', DMDevolucao.fdqryIMPRIMIR_DEVOLUCAODEV_DT_EMISSAO.AsDateTime));
//      DMDevolucao.rdprntDevolucao.Imp(5, 95, '|');
//
//      DMDevolucao.rdprntDevolucao.Imp(6, 01, copy('| CLIENTE..: ' + DMDevolucao.fdqryIMPRIMIR_DEVOLUCAODEV_CLIENTE.AsString, 1, 58));
//      DMDevolucao.rdprntDevolucao.Imp(7, 01, copy('| FANTASIA.: ' + DMDevolucao.fdqryIMPRIMIR_DEVOLUCAOCLI_RSOCIAL_NOME.AsString, 01, 69) );
//      DMDevolucao.rdprntDevolucao.Imp(7, 70, 'CNPJ: ' + TGlobal.GetInstance.FormatarCampo('CNPJ', DMDevolucao.fdqryIMPRIMIR_DEVOLUCAOCLI_CNPJ_CPF.AsString));
//      DMDevolucao.rdprntDevolucao.Imp(7, 95, '|');
//      DMDevolucao.rdprntDevolucao.Imp(6, 95, '|');
//
//      DMDevolucao.rdprntDevolucao.Imp(8, 01, '| ENDERECO.: ' + copy(DMDevolucao.fdqryIMPRIMIR_DEVOLUCAOCLI_ENDERECO.AsString, 1 ,69) + ', ' + copy(DMDevolucao.fdqryIMPRIMIR_DEVOLUCAOCLI_NUMERO.AsString, 1, 8));
//      DMDevolucao.rdprntDevolucao.Imp(8, 79, ' CEP: ' + copy(TGlobal.GetInstance.FormatarCampo('CEP', DMDevolucao.fdqryIMPRIMIR_DEVOLUCAOCLI_CEP.AsString),1 ,9));
//      DMDevolucao.rdprntDevolucao.Imp(8, 95, '|');
//
//      DMDevolucao.rdprntDevolucao.Imp(9, 01, '| BAIRRO...: ' + copy(DMDevolucao.fdqryIMPRIMIR_DEVOLUCAOCLI_BAIRRO.AsString,1 ,28));
//      DMDevolucao.rdprntDevolucao.Imp(9, 39, 'CIDADE: ' + copy(DMDevolucao.fdqryIMPRIMIR_DEVOLUCAOCID_NOME.AsString, 1, 24) + ' - ' + copy(DMDevolucao.fdqryIMPRIMIR_DEVOLUCAOEST_SIGLA.AsString, 1, 2));
//
//      DMDevolucao.rdprntDevolucao.Imp(9, 76, 'TEL: ' + copy(DMDevolucao.fdqryIMPRIMIR_DEVOLUCAOCLI_TELEFONE.AsString, 1, 13));
//      DMDevolucao.rdprntDevolucao.Imp(9, 95, '|');
//
//      DMDevolucao.rdprntDevolucao.Imp(10, 1, '|---------------------------------------------------------------------------------------------|');
//
//      if (TGlobal.GetInstance.EmpTipoEmpresa = 'B') then
//        DMDevolucao.rdprntDevolucao.Imp(11, 1, '| REF.    DESCRICAO MERCADORIA                                        QTDE UNITARIO     TOTAL |')
//      else
//        DMDevolucao.rdprntDevolucao.Imp(11, 1, '| PRODUTO DESCRICAO MERCADORIA                                        QTDE UNITARIO     TOTAL |');
//
//      DMDevolucao.rdprntDevolucao.Imp(12, 1, '|---------------------------------------------------------------------------------------------|');
//      DMDevolucao.vLinha := 13;
//
//      AbrirQueryImpressaoDevolucaoItens(DMDevolucao.fdqryIMPRIMIR_DEVOLUCAODEV_ID.AsInteger);
//      DMDevolucao.fdqryIMPRIMIR_DEVOLUCAO_ITEM.First;
//
//      while not (DMDevolucao.fdqryIMPRIMIR_DEVOLUCAO_ITEM.Eof) do
//      begin
//        with DMDevolucao.rdprntDevolucao do
//        begin
//          Imp(DMDevolucao.vLinha, 1, '|');
//
//          if (TGlobal.GetInstance.EmpTipoEmpresa = 'B') then
//          begin
//            Impf(DMDevolucao.vLinha, 03, copy(DMDevolucao.fdqryIMPRIMIR_DEVOLUCAO_ITEMPRD_COD_BARRAS.AsString, 1, 13), [comp20], 0);
//            Impf(DMDevolucao.vLinha, 11, copy(DMDevolucao.fdqryIMPRIMIR_DEVOLUCAO_ITEMPRD_DESCRICAO.AsString, 1, 70), [comp20], 0);
//          end
//          else
//          begin
//            ImpVal(DMDevolucao.vLinha, 03, '######0',DMDevolucao.fdqryIMPRIMIR_DEVOLUCAO_ITEMDEVI_PRODUTO.AsInteger, []);
//            Impf(DMDevolucao.vLinha, 11, copy(DMDevolucao.fdqryIMPRIMIR_DEVOLUCAO_ITEMPRD_DESCRICAO.AsString, 1, 70), [comp20], 0);
//          end;
//
//          ImpVal(DMDevolucao.vLinha, 69, '#####0', DMDevolucao.fdqryIMPRIMIR_DEVOLUCAO_ITEMDEVI_QUANTIDADE.AsCurrency, []);
//          ImpVal(DMDevolucao.vLinha, 76, '#,##0.00', DMDevolucao.fdqryIMPRIMIR_DEVOLUCAO_ITEMDEVI_VALOR_UNITARIO.AsCurrency, []);
//          ImpVal(DMDevolucao.vLinha, 85, '##,##0.00', DMDevolucao.fdqryIMPRIMIR_DEVOLUCAO_ITEMDEVI_VALOR_TOTAL.AsCurrency, []);
//          Imp(DMDevolucao.vLinha, 95, '|');
//
//          IncrementaLinha();
//        end;
//        DMDevolucao.fdqryIMPRIMIR_DEVOLUCAO_ITEM.Next;
//      end;
//      FecharQueryImpressaoDevolucaoItens;
//
//      DMDevolucao.rdprntDevolucao.Imp(DMDevolucao.vLinha, 1, '|---------------------------------------------------------------------------------------------|');
//      IncrementaLinha();
//      DMDevolucao.rdprntDevolucao.Imp(DMDevolucao.vLinha, 1, '|');
//      DMDevolucao.rdprntDevolucao.Imp(DMDevolucao.vLinha, 67, '  TOTAL DEVOLUCAO: ');
//      DMDevolucao.rdprntDevolucao.ImpVal(DMDevolucao.vLinha, 84, '###,##0.00', DMDevolucao.fdqryIMPRIMIR_DEVOLUCAODEV_TOTAL_DEVOLUCAO.AsCurrency, []);
//      DMDevolucao.rdprntDevolucao.Imp(DMDevolucao.vLinha, 95, '|');
//      IncrementaLinha();
//      DMDevolucao.rdprntDevolucao.Imp(DMDevolucao.vLinha, 1, '|---------------------------------------------------------------------------------------------|');
//      IncrementaLinha();
//      DMDevolucao.rdprntDevolucao.Imp(DMDevolucao.vLinha, 1, '| OBSERVACAO: ');
//      DMDevolucao.rdprntDevolucao.Imp(DMDevolucao.vLinha, 95, '|');
//      IncrementaLinha();
//      DMDevolucao.rdprntDevolucao.Imp(DMDevolucao.vLinha, 1, '| ' + Copy(DMDevolucao.fdqryIMPRIMIR_DEVOLUCAODEV_OBSERVACAO.AsString, 01, 90));
//      DMDevolucao.rdprntDevolucao.Imp(DMDevolucao.vLinha, 95, '|');
//      IncrementaLinha();
//      DMDevolucao.rdprntDevolucao.Imp(DMDevolucao.vLinha, 1, '| ' + Copy(DMDevolucao.fdqryIMPRIMIR_DEVOLUCAODEV_OBSERVACAO.AsString, 91, 180));
//      DMDevolucao.rdprntDevolucao.Imp(DMDevolucao.vLinha, 95, '|');
//      IncrementaLinha();
//      DMDevolucao.rdprntDevolucao.Imp(DMDevolucao.vLinha, 1, '| ' + Copy(DMDevolucao.fdqryIMPRIMIR_DEVOLUCAODEV_OBSERVACAO.AsString, 181, 271));
//      DMDevolucao.rdprntDevolucao.Imp(DMDevolucao.vLinha, 95, '|');
//      IncrementaLinha();
//      DMDevolucao.rdprntDevolucao.Imp(DMDevolucao.vLinha, 1, '+---------------------------------------------------------------------------------------------+');
//      IncrementaLinha();
//      DMDevolucao.fdqryIMPRIMIR_DEVOLUCAO.Next;
//    end;
//
//  finally
//    FreeAndNil(vHint);
//    DMDevolucao.rdprntDevolucao.Fechar;
//    FecharQueryImpressaoDevolucao;
//  end;
end;

procedure AbrirQueryImpressaoDevolucao(pDevolucao: integer);
begin
  // Abrir Query para manutenção da Pedido
  DMDevolucao.fdqryIMPRIMIR_DEVOLUCAO.Close;
  DMDevolucao.fdqryIMPRIMIR_DEVOLUCAO.ParamByName('dev_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMDevolucao.fdqryIMPRIMIR_DEVOLUCAO.ParamByName('dev_devolucao').AsInteger := pDevolucao;
  DMDevolucao.fdqryIMPRIMIR_DEVOLUCAO.Open;
end;

procedure FecharQueryImpressaoDevolucao;
begin
  DMDevolucao.fdqryIMPRIMIR_DEVOLUCAO.Close;
  if (DMDevolucao.fdtrnsDevolucao.Active) then
    DMDevolucao.fdtrnsDevolucao.Commit;
end;

procedure AbrirQueryImpressaoDevolucaoItens(pDevolucao: integer);
begin
  // Abrir Query para manutenção da Pedido
  DMDevolucao.fdqryIMPRIMIR_DEVOLUCAO_ITEM.Close;
  DMDevolucao.fdqryIMPRIMIR_DEVOLUCAO_ITEM.ParamByName('devi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMDevolucao.fdqryIMPRIMIR_DEVOLUCAO_ITEM.ParamByName('devi_devolucao').AsInteger := pDevolucao;
  DMDevolucao.fdqryIMPRIMIR_DEVOLUCAO_ITEM.Open;
end;

procedure FecharQueryImpressaoDevolucaoItens;
begin
  DMDevolucao.fdqryIMPRIMIR_DEVOLUCAO_ITEM.Close;
end;

procedure AbrirQueryRelDevolucao(pStatus, pTipo, pCliente, pVendedor: string; pDataInicial, pDataFinal: TDate);
var
  vSqlPadrao: string;
begin
  DMDevolucao.fdqryRELATORIO_DEVOLUCAO.Close;
  vSqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMDevolucao.fdqryRELATORIO_DEVOLUCAO);
  DMDevolucao.fdqryRELATORIO_DEVOLUCAO.SQL.Clear;
  DMDevolucao.fdqryRELATORIO_DEVOLUCAO.SQL.Add(vSqlPadrao);
  DMDevolucao.fdqryRELATORIO_DEVOLUCAO.SQL.Add('where (tb_devolucao.dev_empresa = :dev_empresa)');

  if (pTipo <> EmptyStr)then
   DMDevolucao.fdqryRELATORIO_DEVOLUCAO.SQL.Add(' and (tb_devolucao.dev_origem = ' + QuotedStr(pTipo) + ')');

  if (pStatus <> EmptyStr)then
   DMDevolucao.fdqryRELATORIO_DEVOLUCAO.SQL.Add(' and (tb_devolucao.dev_status = ' + QuotedStr(pStatus) + ')');

  if (pCliente <> EmptyStr)then
    DMDevolucao.fdqryRELATORIO_DEVOLUCAO.SQL.Add(' and (tb_devolucao.dev_cliente = ' + (pCliente) + ')');

  if (pVendedor <> EmptyStr)then
    DMDevolucao.fdqryRELATORIO_DEVOLUCAO.SQL.Add(' and (tb_devolucao.dev_vendedor = ' + (pVendedor) + ')');

  if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial)) then
    DMDevolucao.fdqryRELATORIO_DEVOLUCAO.SQL.Add(' and (tb_devolucao.dev_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and '+ TGlobal.GetInstance.DataSQL(pDataFinal) + ' ) ');

  DMDevolucao.fdqryRELATORIO_DEVOLUCAO.SQL.Add(' order by devm_descricao, tb_devolucao.dev_dt_emissao, tb_devolucao.dev_id');

  DMDevolucao.fdqryRELATORIO_DEVOLUCAO.ParamByName('dev_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMDevolucao.fdqryRELATORIO_DEVOLUCAO.Open();
end;

procedure FecharQueryRelDevolucao;
begin
  DMDevolucao.fdqryRELATORIO_DEVOLUCAO.Close;
end;

// Movimentar Plano de Contas
procedure LancarMovimentacaoPlanoContas(pHistorico: String; pContaDebito, pContaCredito: Integer; pValor: Currency);
var
  ObjMovConta : TMovimentoConta;
  vDescMoeda: string;
begin
  ObjMovConta := TMovimentoConta.Create;
  try
    // Alimentar Objeto para passar por parametro
    ObjMovConta.MovContaDebito   := pContaDebito;
    ObjMovConta.MovContaCredito  := pContaCredito;
    ObjMovConta.MovStatus        := 'P';
    ObjMovConta.MovDtEmissao     := getDate;
    ObjMovConta.MovDtCompensado  := getDate;
    ObjMovConta.MovDtAgendado    := getDate;
    ObjMovConta.MovDtLancamento  := getNow;
    ObjMovConta.MovValor         := pValor;
    ObjMovConta.MovCompensado    := 'S';
    ObjMovConta.MovUsuario       := TGlobal.GetInstance.UsuId;
    ObjMovConta.MovHistorico     :=  pHistorico;
    ObjMovConta.MovObservacao    := EmptyStr;
    ObjMovConta.MovOrigem        := 'DEVOLUCAO';
    ObjMovConta.MovIdOrigem      := DMDevolucao.fdqryTB_DEVOLUCAODEV_ID.AsInteger;

    UClassMovimentoConta.IncluirMovimentacaoConta(ObjMovConta, DMDevolucao.fdtrnsDevolucao)
  finally
    FreeAndnil(ObjMovConta);
  end;
end;

function AbrirQueryPesquisaPedidoConsignadoItem(pCliente: integer): TFDQuery;
begin
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.Close;
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Clear;
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add(' select                                                                                                                                   ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('    1 as pevi_sequencia,                                                                                                                  ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('    tb_pedido_venda_item.pevi_produto,                                                                                                    ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('    tb_produto.prd_descricao,                                                                                                             ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('    tb_grade.gra_descricao,                                                                                                               ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('    tb_pedido_venda_item.pevi_grade,                                                                                                      ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('    tb_pedido_venda_item.pevi_un_venda,                                                                                                   ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('    tb_pedido_venda_item.pevi_valor_unitario,                                                                                             ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('   (select first 1 tb_prod_codigo_barras.prdc_cod_barras from tb_prod_codigo_barras                                                       ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('    where (tb_prod_codigo_barras.prdc_empresa = :pevi_empresa)                                                                            ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('        and (tb_prod_codigo_barras.prdc_produto = tb_pedido_venda_item.pevi_produto)                                                      ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('        and (tb_prod_codigo_barras.prdc_principal =  ''S'')                                                                               ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('    ) as prd_cod_barras,                                                                                                                  ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('        ((sum(coalesce(tb_pedido_venda_item.pevi_quantidade, 0) - coalesce(tb_pedido_venda_item.pevi_consgnado_devol, 0)) - (select coalesce(SUM(tb_devolucao_item.devi_quantidade),0) as QtdeDevolvida ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('                                                                                                                             from tb_devolucao_item                                                     ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('                                                                                                                             where                                                                      ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('                                                                                                                                 (tb_devolucao_item.devi_empresa = :pevi_empresa)                       ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('                                                                                                                               and                                                                      ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('                                                                                                                                 (tb_devolucao_item.devi_devolucao = :pevi_pedido_venda)                ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('                                                                                                                               and                                                                      ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('                                                                                                                                 (tb_devolucao_item.devi_produto = tb_pedido_venda_item.pevi_produto)   ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('                                                                                                                            ))            ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('     ) as pevi_quantidade,                                                                                                                ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('    sum(coalesce(tb_pedido_venda_item.pevi_quantidade, 0) - coalesce(tb_pedido_venda_item.pevi_consgnado_devol, 0)) as pevi_quantidade,   ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('    sum(tb_pedido_venda_item.pevi_valor_total) as pevi_valor_total,                                                                       ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('    sum(tb_pedido_venda_item.pevi_comissao) as pevi_comissao,                                                                             ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('    sum(tb_pedido_venda_item.pevi_valor_comissao) as pevi_valor_comissao                                                                  ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add(' from tb_pedido_venda_item                                                                                                                ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('   left outer join tb_pedido_venda on (tb_pedido_venda_item.pevi_empresa = tb_pedido_venda.pev_empresa) and (tb_pedido_venda_item.pevi_pedido_venda = tb_pedido_venda.pev_id) ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('   left outer join tb_produto on (tb_pedido_venda_item.pevi_empresa = tb_produto.prd_empresa) and (tb_pedido_venda_item.pevi_produto = tb_produto.prd_id)                     ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('   left outer join tb_grade on (tb_pedido_venda_item.pevi_empresa = tb_grade.gra_empresa) and (tb_pedido_venda_item.pevi_grade = tb_grade.gra_id)                             ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add(' where                                                                                                                                    ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('   (                                                                                                                                      ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('      (tb_pedido_venda_item.pevi_empresa = :pevi_empresa)                                                                                 ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('   and                                                                                                                                    ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('      (((coalesce(tb_pedido_venda_item.pevi_quantidade, 0) - coalesce(tb_pedido_venda_item.pevi_consgnado_devol, 0)) - (select coalesce(SUM(tb_devolucao_item.devi_quantidade),0) as QtdeDevolvida ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('                                                                                                                       from tb_devolucao_item                                                      ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('                                                                                                                       where                                                                       ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('                                                                                                                         (tb_devolucao_item.devi_empresa = :pevi_empresa)                          ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('                                                                                                                       and                                                                         ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('                                                                                                                         (tb_devolucao_item.devi_devolucao = :pevi_pedido_venda)                   ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('                                                                                                                       and                                                                         ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('                                                                                                                         (tb_devolucao_item.devi_produto = tb_pedido_venda_item.pevi_produto)      ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('                                                                                                                       ))                 ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('      > 0)                                                                                                                                ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('   and                                                                                                                                    ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('      (tb_pedido_venda.pev_cliente = :pevi_cliente)                                                                                       ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('   and                                                                                                                                    ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('      (tb_pedido_venda.pev_consignado = ''S'')                                                                                            ');

  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('    and                                                                            ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('      (                                                                            ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('         exists                                                                    ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('            (select '''' from tb_devolucao_pedido                                  ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('             where (tb_devolucao_pedido.dvp_empresa = ' +  IntToStr(TGlobal.GetInstance.EmpId) + ') and                                   ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('                   (tb_devolucao_pedido.dvp_devolucao = ' + IntToStr(DMDevolucao.fdqryTB_DEVOLUCAODEV_ID.AsInteger) + ')                  ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('             )                                                                                                                            ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('      )                                                                                                                                   ');

  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add('   )                                                                                                                                      ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add(' group by 1,2,3,4,5,6,7,8                                                                                                                 ');
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.Add(' order by tb_produto.prd_descricao                                                                                                        ');

//  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sql.txt');

  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.ParamByName('pevi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.ParamByName('pevi_cliente').AsInteger := pCliente;
  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.ParamByName('pevi_pedido_venda').AsInteger := DMDevolucao.fdqryTB_DEVOLUCAODEV_ID.AsInteger;

  DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEM.Open();
end;

procedure FecharQueryPesquisaPedidoConsignadoItem();
begin
  DMDevolucao.fdqryIMPORTAR_ORCAMENTO_ITEM.Close;
end;

procedure IncluirPedido();
var
  Query: TFDQuery;
begin
  // Incluir Recebimento no Borderô
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMDevolucao.fdtrnsDevolucao;

    DMDevolucao.fdqrySEL_PEDIDOS.First;

    while (not(DMDevolucao.fdqrySEL_PEDIDOS.Eof)) do
    begin
      if (Trim(DMDevolucao.fdqrySEL_PEDIDOSPEV_SELECIONADO.AsString) = 'S') then
      begin
        Query.Close;
        Query.SQL.Clear;
        Query.SQL.Add('insert into tb_devolucao_pedido (dvp_empresa, dvp_devolucao, dvp_pedido) ');
        Query.SQL.Add('values (:dvp_empresa, :dvp_devolucao, :dvp_pedido)                     ');
        Query.ParamByName('dvp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
        Query.ParamByName('dvp_devolucao').AsInteger := DMDevolucao.fdqryTB_DEVOLUCAODEV_ID.AsInteger;
        Query.ParamByName('dvp_pedido').AsInteger := DMDevolucao.fdqrySEL_PEDIDOSPEV_ID.AsInteger;
        Query.ExecSQL;
        if (DMDevolucao.fdtrnsDevolucao.Active) then
          DMDevolucao.fdtrnsDevolucao.CommitRetaining;
      end;
      DMDevolucao.fdqrySEL_PEDIDOS.Next;
    end;
    Query.Close;
    DMDevolucao.fdqryLISTA_PEDIDO_VENDA.Refresh;
  finally
    FreeAndNil(Query);
  end;
end;

procedure MarcarPedidos(str: string);
var
  registro: TBookmark;
begin
  if not(DMDevolucao.fdqrySEL_PEDIDOS.Active) then
    Exit;
  registro := DMDevolucao.fdqrySEL_PEDIDOS.GetBookmark;
  try
    DMDevolucao.fdqrySEL_PEDIDOS.First;
    while not(DMDevolucao.fdqrySEL_PEDIDOS.Eof) do
    begin
      DMDevolucao.fdqrySEL_PEDIDOS.Edit;
      DMDevolucao.fdqrySEL_PEDIDOSPEV_SELECIONADO.AsString := str;
      DMDevolucao.fdqrySEL_PEDIDOS.Post;
      DMDevolucao.fdqrySEL_PEDIDOS.Next
    end;
  finally
    if (registro <> nil) and (DMDevolucao.fdqrySEL_PEDIDOS.RecordCount > 0) then
    begin
      DMDevolucao.fdqrySEL_PEDIDOS.GotoBookmark(registro);
      DMDevolucao.fdqrySEL_PEDIDOS.FreeBookmark(registro);
    end;
    DMDevolucao.fdqrySEL_PEDIDOS.EnableControls;
  end;
end;

procedure FiltrarQuerySelecionarPedidos(pDevolucao,
  pCliente, pVendedor: Integer; pDataVenctoInicial, pDataVenctoFinal: TDate);
var
  SqlPadrao: String;
begin
  DMDevolucao.fdqrySEL_PEDIDOS.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql
    (DMDevolucao.fdqrySEL_PEDIDOS);
  DMDevolucao.fdqrySEL_PEDIDOS.SQL.Clear;
  DMDevolucao.fdqrySEL_PEDIDOS.SQL.Add(SqlPadrao);
  DMDevolucao.fdqrySEL_PEDIDOS.SQL.Add(' where  (tb_pedido_venda.pev_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ') ');

  if (pVendedor > 0) then
    DMDevolucao.fdqrySEL_PEDIDOS.SQL.Add('    and (tb_pedido_venda.pev_vendedor = ' + IntToStr(pVendedor) + ') ');

  if (pCliente > 0) then
    DMDevolucao.fdqrySEL_PEDIDOS.SQL.Add('    and (tb_pedido_venda.pev_cliente = ' + IntToStr(pCliente) + ') ');

  DMDevolucao.fdqrySEL_PEDIDOS.SQL.Add('      and (tb_pedido_venda.pev_consignado = ''S'')                      ');
  DMDevolucao.fdqrySEL_PEDIDOS.SQL.Add('      and (tb_pedido_venda.pev_status <> ''C'')                         ');
  DMDevolucao.fdqrySEL_PEDIDOS.SQL.Add('      and (coalesce(tb_pedido_venda.pev_origem, ''NFE'') <> ''NFCE'')   ');

  if (pDataVenctoFinal >= pDataVenctoInicial) and (pDataVenctoFinal > 0) then
    DMDevolucao.fdqrySEL_PEDIDOS.SQL.Add(' and ( tb_pedido_venda.pev_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataVenctoInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataVenctoFinal) + ')');

  DMDevolucao.fdqrySEL_PEDIDOS.SQL.Add('    and(                                                                           ');
  DMDevolucao.fdqrySEL_PEDIDOS.SQL.Add('         not exists                                                                ');
  DMDevolucao.fdqrySEL_PEDIDOS.SQL.Add('            (select '''' from tb_devolucao_pedido                                  ');
  DMDevolucao.fdqrySEL_PEDIDOS.SQL.Add('             where (tb_devolucao_pedido.dvp_empresa = ' +  IntToStr(TGlobal.GetInstance.EmpId) + ') and       ');
  DMDevolucao.fdqrySEL_PEDIDOS.SQL.Add('                   (tb_devolucao_pedido.dvp_devolucao = ' + IntToStr(pDevolucao) + ') and            ');
  DMDevolucao.fdqrySEL_PEDIDOS.SQL.Add('                   (tb_devolucao_pedido.dvp_pedido = tb_pedido_venda.pev_id))                                 ');
  DMDevolucao.fdqrySEL_PEDIDOS.SQL.Add('         )                                                                                                    ');

  DMDevolucao.fdqrySEL_PEDIDOS.SQL.Add('   order by tb_pedido_venda.pev_id desc  ');

//  DMDevolucao.fdqrySEL_PEDIDOS.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sql.txt');

  DMDevolucao.fdqrySEL_PEDIDOS.Open();
end;

procedure FecharQuerySelecionarPedidos;
begin
  DMDevolucao.fdqrySEL_PEDIDOS.Close;
end;

procedure AbrirQueryListaPedidos(pAbertura: TParametro);
begin
  DMDevolucao.fdqryLISTA_PEDIDO_VENDA.Close;
  DMDevolucao.fdqryLISTA_PEDIDO_VENDA.ParamByName('dvp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMDevolucao.fdqryLISTA_PEDIDO_VENDA.ParamByName('dvp_devolucao').AsInteger := pAbertura.pInteger01;
  DMDevolucao.fdqryLISTA_PEDIDO_VENDA.Open;
end;
end.
