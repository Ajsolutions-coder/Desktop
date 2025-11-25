unit UClassOSBalanca;

interface

uses UClassGlobal, UDMBase, UDMOSBalanca, System.SysUtils, FireDAC.Comp.Client, db, RDPrint,
     Vcl.Dialogs, frxClass, frxPrinter, Vcl.Controls, UClassCliente,
  UClassAuditoria, UClassProdGrupo, UClassProdMarca, UClassRecebimento,
  UClassChequeRecebido, UClassMovimentoCaixa, UClassProduto;

  procedure AbrirQueryLista;
  procedure FecharQueryLista();
  procedure AbrirQuerysLookup();
  procedure FecharQuerysLookup();
  procedure FiltrarQueryOrdemServico(pStatus, pNumeroOs, pCliente, pTecnico, pQualData: string; pDataInicial, pDataFinal: TDate);
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  procedure FecharQuery();
  procedure CalcularValorOSBalanca(pAcao: string);
  procedure MovimentarEstoque(pAcao : string);

  // Itens
  procedure AbrirQueryListaItens(pAberturaItem: TParametro);
  procedure FecharQueryListaItens();
  procedure FinalizarCadastroItem(Botao, Acao: string);
  procedure IniciarCadastroItem(Acao: string; pAbertura: TParametro);
  procedure AbrirQueryItem(pAbertura: TParametro);
  function SequencialOSBalancaPeca(pOSBalanca: Integer): Integer;
  procedure ExcluirOSBalancaPeca(pPedidoCompra: integer);
  procedure CalcularValorUnitario();
  procedure CalcularOSBalancaPeca();

  //Financeiro
  procedure AbrirQueryListaRecebimentos(pAberturaItem: TParametro);
  procedure FecharQueryListaRecebimentos();
  procedure AbrirQueryListaCheques(pAberturaItem: TParametro);
  procedure FecharQueryListaCheques();
  procedure GerarFinanceiro();
  procedure ExcluiFinanceiro();
  procedure LancarMovimentacaoCaixa();

  function DuplicarOrdemServido(pIdOrdemBalanca: Integer): Integer;

  //Relatório
  procedure AbrirQueryRelOSBalanca(pOS: Integer);

  procedure AbrirQueryConf();
  procedure FecharQueryConf();

var
    // Querys para Lançar a Auditoria
    QryAnterior, QryNovo: TFDQuery;
    QryItemAnterior, QryItemNovo: TFDQuery;
    vAcaoManutencao: string;

implementation

uses
  UDMOrdemServico, UClassRegistroUtilizado, UClassFormaPagto;

procedure AbrirQueryLista;
begin
  DMOSBalanca.fdqryLISTA_OS_BALANCA.Close;
  DMOSBalanca.fdqryLISTA_OS_BALANCA.ParamByName('osb_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOSBalanca.fdqryLISTA_OS_BALANCA.Open();
end;

procedure FecharQueryLista;
begin
  DMOSBalanca.fdqryLISTA_OS_BALANCA.Close;
  if (DMOSBalanca.fdtrnsOSBalanca.Active) then
    DMOSBalanca.fdtrnsOSBalanca.Commit;
end;

procedure AbrirQuerysLookup();
begin
  UClassProdGrupo.AbrirQueryLista;
  UClassProdMarca.AbrirQueryLista;
end;

procedure FecharQuerysLookup();
begin
  UClassProdGrupo.FecharQueryLista;
  UClassProdMarca.FecharQueryLista;
end;

procedure FiltrarQueryOrdemServico(pStatus, pNumeroOs, pCliente, pTecnico, pQualData: string; pDataInicial, pDataFinal: TDate);
var
  SqlPadrao: String;
begin
  DMOSBalanca.fdqryLISTA_OS_BALANCA.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMOSBalanca.fdqryLISTA_OS_BALANCA);
  DMOSBalanca.fdqryLISTA_OS_BALANCA.SQL.Clear;
  DMOSBalanca.fdqryLISTA_OS_BALANCA.SQL.Add(SqlPadrao);
  DMOSBalanca.fdqryLISTA_OS_BALANCA.SQL.Add(' where (tb_os_balanca.osb_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');

  if (pStatus <> EmptyStr) then
    DMOSBalanca.fdqryLISTA_OS_BALANCA.SQL.Add(' and (tb_os_balanca.osb_status = ''' + pStatus + ''')' );

  if (pNumeroOs <> EmptyStr) then
    DMOSBalanca.fdqryLISTA_OS_BALANCA.SQL.Add(' and (tb_os_balanca.osb_id = ' + pNumeroOs + ')' );

  if (pCliente <> EmptyStr) then
    DMOSBalanca.fdqryLISTA_OS_BALANCA.SQL.Add(' and (tb_os_balanca.osb_cliente = ' + pCliente + ')' );

  if (pTecnico <> EmptyStr) then
    DMOSBalanca.fdqryLISTA_OS_BALANCA.SQL.Add(' and (tb_os_balanca.osb_tecnico = ' + pTecnico  + ')' );

  if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial) and (pQualData = 'EMISSAO')) then
    DMOSBalanca.fdqryLISTA_OS_BALANCA.SQL.Add(' and (tb_os_balanca.osb_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );

  if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial) and (pQualData = 'FECHADA')) then
    DMOSBalanca.fdqryLISTA_OS_BALANCA.SQL.Add(' and (tb_os_balanca.osb_dt_fechamento between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );

  if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial) and (pQualData = 'FATURADA')) then
    DMOSBalanca.fdqryLISTA_OS_BALANCA.SQL.Add(' and (tb_os_balanca.osb_dt_faturamento between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );

  DMOSBalanca.fdqryLISTA_OS_BALANCA.SQL.Add(' order by tb_os_balanca.osb_id desc');
  DMOSBalanca.fdqryLISTA_OS_BALANCA.Open();
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  mensagem: string;
  vOSID, vOSDesc: string; // Variavel para armazenar ID e Nome para Auditoria
  objFormaPagto: TFormaPagto;
begin
  if (Botao = 'CON') then
  begin
    vOSID   := DMOSBalanca.fdqryTB_OS_BALANCAOSB_ID.AsString;
    vOSDesc := 'O.S P/: ' + UClassCliente.RetornarDadosCliente(DMOSBalanca.fdqryTB_OS_BALANCAOSB_CLIENTE.AsInteger).CliRSocialNome;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') or (Acao = 'F') then
    begin
      // Calcular totais OS se em edição
      if (Acao <> 'V') then
        UClassOSBalanca.CalcularValorOSBalanca(Acao);

      // Gravar Estoque e Movimentações dos serviços
      if (Acao = 'I') or (Acao = 'A') then
      begin
        // Se tiver financeiro gerado Muda Status pra Faturado
        if ((DMOSBalanca.fdqryTB_OS_BALANCAFC_TOTAL_FINANCEIRO.AsCurrency > 0) and
         not(DMOSBalanca.fdqryTB_OS_BALANCAOSB_DT_FATURAMENTO.AsDateTime > 0) or
            (DMOSBalanca.fdqryTB_OS_BALANCAOSB_GARANTIA.AsString = 'S'))
        then
        begin
          UClassOSBalanca.MovimentarEstoque(Acao);
          if not(DMOSBalanca.fdqryTB_OS_BALANCAOSB_DT_FECHAMENTO.AsDateTime > 0) then
            DMOSBalanca.fdqryTB_OS_BALANCAOSB_DT_FECHAMENTO.AsDateTime := getDate;

          DMOSBalanca.fdqryTB_OS_BALANCAOSB_DT_FATURAMENTO.AsDateTime := getDate;

          DMOSBalanca.fdqryTB_OS_BALANCAOSB_STATUS.AsString := 'F';

          // Lançar Movimentação do Caixa
          if (DMOSBalanca.fdqryTB_OS_BALANCAOSB_CAIXA.AsInteger > 0) then
            UClassOSBalanca.LancarMovimentacaoCaixa;
        end
        else
        begin
          if (DMOSBalanca.fdqryTB_OS_BALANCAOSB_DT_FECHAMENTO.AsDateTime = 0) then
          begin
            DMOSBalanca.fdqryTB_OS_BALANCAOSB_DT_FECHAMENTO.Clear;
            if (DMOSBalanca.fdqryTB_OS_BALANCAOSB_STATUS.AsString <> 'G') then
              DMOSBalanca.fdqryTB_OS_BALANCAOSB_STATUS.AsString := 'A';
          end
          else
          begin
            if (DMOSBalanca.fdqryTB_OS_BALANCAOSB_STATUS.AsString <> 'G') then
              DMOSBalanca.fdqryTB_OS_BALANCAOSB_STATUS.AsString := 'E';
          end;
        end;

        if (DMOSBalanca.fdqryTB_OS_BALANCAOSB_STATUS.AsString = 'E') and
           (DMOSBalanca.fdqryTB_OS_BALANCAOSB_DT_FATURAMENTO.AsDateTime > 0)
        then
          DMOSBalanca.fdqryTB_OS_BALANCAOSB_STATUS.AsString := 'F';
      end;

      // Gravar OS
      if (DMOSBalanca.fdqryTB_OS_BALANCA.State in [dsEdit, dsInsert]) then
        DMOSBalanca.fdqryTB_OS_BALANCA.Post;
    end
    else
    if (Acao = 'C') then
    begin
      if (DMOSBalanca.fdqryTB_OS_BALANCAOSB_STATUS.AsString <> 'F') then
      begin
        // Cancelando o pedido
        DMOSBalanca.fdqryTB_OS_BALANCA.Edit;
        DMOSBalanca.fdqryTB_OS_BALANCAOSB_STATUS.AsString := 'C';
        DMOSBalanca.fdqryTB_OS_BALANCA.Post;
      end
      else
      begin
        // Excluir Movimentação de Estoque feita pela OS
        UClassOSBalanca.MovimentarEstoque(Acao);
        DMOSBalanca.fdqryTB_OS_BALANCA.Edit;
        // Excluir Financeiro Gerado
        UClassOSBalanca.ExcluiFinanceiro();
        // Cancelando o pedido
        DMOSBalanca.fdqryTB_OS_BALANCAOSB_STATUS.AsString := 'E';
        DMOSBalanca.fdqryTB_OS_BALANCA.Post;
      end;
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir Financeiro Gerado
      UClassOSBalanca.ExcluiFinanceiro();

      // Excluir Movimentação de Estoque feita pela OS
      UClassOSBalanca.MovimentarEstoque(Acao);

       // Excluir OS Itens
      UClassOSBalanca.ExcluirOSBalancaPeca(DMOSBalanca.fdqryTB_OS_BALANCAOSB_ID.AsInteger);

      // Excluir OS
      DMOSBalanca.fdqryTB_OS_BALANCA.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      if Acao = 'F' then Acao := 'A';
      QryNovo := DMOSBalanca.fdqryTB_OS_BALANCA;
      UClassAuditoria.AuditarQuery('TB_OS_BALANCA',
                                   'O.S BALANÇA',
                                   vOSID,
                                   vOSDesc,
                                   Acao,
                                   getNow,
                                   QryAnterior,
                                   QryNovo,
                                   DMOSBalanca.fdtrnsOSBalanca,
                                   TGlobal.GetInstance.UsuId);
    end;
    // Comitar e fechar Transação
    if (DMOSBalanca.fdtrnsOSBalanca.Active) then
      DMOSBalanca.fdtrnsOSBalanca.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (Acao = 'I') then
    begin
      // Excluir Financeiro Gerado
      UClassOSBalanca.ExcluiFinanceiro();
      // Excluir Movimentação de Estoque feita pela OS
      UClassOSBalanca.MovimentarEstoque(Acao);
       // Excluir OS Itens
      UClassOSBalanca.ExcluirOSBalancaPeca(DMOSBalanca.fdqryTB_OS_BALANCAOSB_ID.AsInteger);
      // Excluir OS
      DMOSBalanca.fdqryTB_OS_BALANCA.Delete;
      if (DMOSBalanca.fdtrnsOSBalanca.Active) then
        DMOSBalanca.fdtrnsOSBalanca.Commit;
    end
    else
    begin
      if (DMOSBalanca.fdqryTB_OS_BALANCA.State in [dsEdit]) then
        DMOSBalanca.fdqryTB_OS_BALANCA.Cancel;
      if (DMOSBalanca.fdtrnsOSBalanca.Active) then
        DMOSBalanca.fdtrnsOSBalanca.Rollback;
    end;
  end;
  UClassOSBalanca.FecharQuery();
  // Fehar Query que mostra auditoria do registro
  UClassAuditoria.FecharQueryAuditoriaRegistro;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMOSBalanca.fdtrnsOSBalanca.StartTransaction;
  DMOSBalanca.fdqryTB_OS_BALANCA.Close;
  vAcaoManutencao := Acao;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    UClassOSBalanca.AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMOSBalanca.fdqryTB_OS_BALANCA.Insert;

    // 3 - Buscar o ultimo sequencial
    DMOSBalanca.fdqryTB_OS_BALANCAOSB_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMOSBalanca.fdqryTB_OS_BALANCAOSB_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_OS_BALANCA');
    pAbertura.pInteger01 := DMOSBalanca.fdqryTB_OS_BALANCAOSB_ID.AsInteger;

    // 4 - Preecher os campos chave
    DMOSBalanca.fdqryTB_OS_BALANCAOSB_STATUS.AsString := 'A';
    DMOSBalanca.fdqryTB_OS_BALANCAOSB_GARANTIA.AsString := 'N';
    DMOSBalanca.fdqryTB_OS_BALANCAOSB_DT_LANCAMENTO.AsDateTime := getNow;
    DMOSBalanca.fdqryTB_OS_BALANCAOSB_DT_EMISSAO.AsDateTime := getDate;

    DMOSBalanca.fdqryTB_OS_BALANCAOSB_VALOR_SERVICO.AsFloat := 0;
    DMOSBalanca.fdqryTB_OS_BALANCAOSB_VALOR_PECAS.AsFloat := 0;
    DMOSBalanca.fdqryTB_OS_BALANCAOSB_VALOR_DESCONTO.AsFloat := 0;
    DMOSBalanca.fdqryTB_OS_BALANCAOSB_VALOR_TOTAL.AsFloat := 0;

    // 5 - Aplicar um commit não cíclico
    if (DMOSBalanca.fdqryTB_OS_BALANCA.State in [dsEdit, dsInsert]) then
      DMOSBalanca.fdqryTB_OS_BALANCA.Post;

    UClassOSBalanca.AbrirQuery(pAbertura);

    if (DMOSBalanca.fdtrnsOSBalanca.Active) then
      DMOSBalanca.fdtrnsOSBalanca.CommitRetaining;

    // 6 - Colocar o dataset em modo de edição
    DMOSBalanca.fdqryTB_OS_BALANCA.Edit;
  end;
  if (Acao = 'A') or (Acao = 'F') then
  begin
    // 1 - Abrir o dataset
    UClassOSBalanca.AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMOSBalanca.fdqryTB_OS_BALANCA.Edit;
    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMOSBalanca.fdtrnsOSBalanca;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMOSBalanca.fdqryTB_OS_BALANCA.SQL.Text;
    QryAnterior.ParamByName('osb_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('osb_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C') then
  begin
    // 1 - Abrir o dataset
    UClassOSBalanca.AbrirQuery(pAbertura);
  end;
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  UClassOSBalanca.AbrirQueryListaRecebimentos(pAbertura);
  UClassOSBalanca.AbrirQueryListaCheques(pAbertura);
  // Abrir todas Querys Lookups Necessárias
  UClassOSBalanca.AbrirQueryListaItens(pAbertura);

  // Abrir Query para manutenção da Nota Fiscal
  DMOSBalanca.fdqryTB_OS_BALANCA.Close;
  DMOSBalanca.fdqryTB_OS_BALANCA.ParamByName('osb_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOSBalanca.fdqryTB_OS_BALANCA.ParamByName('osb_id').AsInteger := pAbertura.pInteger01;
  DMOSBalanca.fdqryTB_OS_BALANCA.Open;
end;

procedure FecharQuery();
begin
  UClassOSBalanca.FecharQueryListaRecebimentos();
  UClassOSBalanca.FecharQueryListaCheques();
  UClassOSBalanca.FecharQueryListaItens();
  DMOSBalanca.fdqryTB_OS_BALANCA.Close;
end;

procedure CalcularValorOSBalanca(pAcao: string);
begin
  if ((pAcao = 'I') or (pAcao = 'A') or (pAcao = 'F')) then
  begin
    // Calcular Valor Pedido
    DMOSBalanca.fdqryTB_OS_BALANCA.OnCalcFields(DMOSBalanca.fdqryTB_OS_BALANCA);

    DMOSBalanca.fdqryTB_OS_BALANCAOSB_VALOR_PECAS.AsCurrency := DMOSBalanca.fdqryTB_OS_BALANCAFC_TOTAL_PECAS.AsCurrency;

    DMOSBalanca.fdqryTB_OS_BALANCAOSB_VALOR_TOTAL.AsCurrency := DMOSBalanca.fdqryTB_OS_BALANCAOSB_VALOR_SERVICO.AsCurrency +
                                                                DMOSBalanca.fdqryTB_OS_BALANCAOSB_VALOR_PECAS.AsCurrency;

    if (DMOSBalanca.fdqryTB_OS_BALANCAOSB_DESCONTO.AsCurrency > 0) then
      DMOSBalanca.fdqryTB_OS_BALANCAOSB_VALOR_DESCONTO.AsCurrency := TGlobal.GetInstance.Arredondar((DMOSBalanca.fdqryTB_OS_BALANCAOSB_VALOR_TOTAL.AsCurrency * DMOSBalanca.fdqryTB_OS_BALANCAOSB_DESCONTO.AsCurrency /100), 2)
    else
      DMOSBalanca.fdqryTB_OS_BALANCAOSB_VALOR_DESCONTO.AsCurrency := 0;

    DMOSBalanca.fdqryTB_OS_BALANCAOSB_VALOR_TOTAL.AsCurrency := DMOSBalanca.fdqryTB_OS_BALANCAOSB_VALOR_TOTAL.AsCurrency - DMOSBalanca.fdqryTB_OS_BALANCAOSB_VALOR_DESCONTO.AsCurrency;

    DMOSBalanca.fdqryTB_OS_BALANCAOSB_VALOR_RECEBIDO_CHEQUE.AsCurrency := DMOSBalanca.fdqryTB_OS_BALANCAFC_VALOR_RECEBIDO_CHEQUE.AsCurrency;

    DMOSBalanca.fdqryTB_OS_BALANCAOSB_VALOR_TOTAL_RECEBIDO.AsCurrency := TGlobal.GetInstance.Arredondar(DMOSBalanca.fdqryTB_OS_BALANCAOSB_VALOR_RECEBIDO_DINHEIRO.AsCurrency, 2)
                                                              + TGlobal.GetInstance.Arredondar(DMOSBalanca.fdqryTB_OS_BALANCAOSB_VALOR_RECEBIDO_CARTAO.AsCurrency, 2)
                                                              + TGlobal.GetInstance.Arredondar(DMOSBalanca.fdqryTB_OS_BALANCAOSB_VALOR_RECEBIDO_CHEQUE.AsCurrency, 2)
                                                              + TGlobal.GetInstance.Arredondar(DMOSBalanca.fdqryTB_OS_BALANCAOSB_VALOR_RECEBIDO_CREDITO.AsCurrency, 2);


  end;
end;

procedure MovimentarEstoque(pAcao : string);
var
  objProdutoMov: TProdutoItem;
  pAberturaVeiculo: TParametro;
  vStatus, vSaida: string;
  vSaidaNumero: Integer;
  vPrecoCusto: Currency;
begin
  vPrecoCusto := 0;
  // Se acao for INCLUIR ou ALTERAR ou EXCLUIR exclui toda movimentação existente para essa Nota Fiscal
  if (pAcao = 'I') or (pAcao = 'A') or (pAcao = 'E')then
  begin
    UClassProduto.ExcluirMovimentacaoEstoque('O.S BALANCA', DMOSBalanca.fdqryTB_OS_BALANCAOSB_ID.AsInteger, 0, DMOSBalanca.fdtrnsOSBalanca);
  end;

  // Se for igual a EXCLUI não processa
  if (pAcao <> 'E') then
  begin
    DMOSBalanca.fdqryLISTA_OS_BALANCA_PECA.DisableControls;
    try
      DMOSBalanca.fdqryLISTA_OS_BALANCA_PECA.First;
      while not(DMOSBalanca.fdqryLISTA_OS_BALANCA_PECA.Eof) do
      begin
        // Alimentar Objeto ProdutoItem para inclusão do registro de Movimentação
        objProdutoMov := TProdutoItem.Create;
        try
          objProdutoMov.PrdmProduto          := DMOSBalanca.fdqryLISTA_OS_BALANCA_PECAOSP_PRODUTO.AsInteger;
          objProdutoMov.PrdmOrigemMovimento  := 'O.S BALANCA';
          objProdutoMov.PrdmOrigemNumero     := DMOSBalanca.fdqryLISTA_OS_BALANCA_PECAOSP_OS_BALANCA.AsInteger;
          objProdutoMov.PrdmUsuario          := TGlobal.GetInstance.UsuId;
          objProdutoMov.PrdmQuantidade       := DMOSBalanca.fdqryLISTA_OS_BALANCA_PECAOSP_QUANTIDADE.AsFloat;
//          objProdutoMov.PrdmCustoUN          := UClassProduto.RetornarCustoMedio(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_PRODUTO.AsInteger);
//          objProdutoMov.PrdmCusto            := (objProdutoMov.PrdmQuantidade * objProdutoMov.PrdmCustoUN);
          objProdutoMov.PrdmDtLancamento     := getNow();
//          if (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_TIPO_PRODUTO.AsString = 'G') then
//            objProdutoMov.PrdmProdGrade      := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_GRADE.AsInteger;
          if (pAcao = 'I') or (pAcao = 'A') or (pAcao = 'F') then
          begin
            objProdutoMov.PrdmDtMovimento      := getDate;
            objProdutoMov.PrdmTipo             := 'SAI';
            objProdutoMov.PrdmHistorico        := 'SAÍDA REF A O.S BALANCA: '+ DMOSBalanca.fdqryTB_OS_BALANCAOSB_ID.AsString;
          end;
          // Se for Cancelamento
          if (pAcao = 'C') then
          begin
            objProdutoMov.PrdmDtMovimento      := getDate;
            objProdutoMov.PrdmTipo           := 'ENT';
            objProdutoMov.PrdmHistorico      := 'ENTRADA REF AO CANC. O.S BALANCA: '+ DMOSBalanca.fdqryTB_OS_BALANCAOSB_ID.AsString;
          end;
          // Incluir Movimentação para o Produto
          UClassProduto.IncluirMovimentacaoProduto(objProdutoMov, DMOSBalanca.fdtrnsOSBalanca);
          // Lançar Movimento Plano de Contas
          if (pAcao = 'I') or (pAcao = 'A') or (pAcao = 'F') then
          begin
            vPrecoCusto := vPrecoCusto + objProdutoMov.PrdmCusto;
          end;
        finally
          FreeAndNil(objProdutoMov);
        end;
        DMOSBalanca.fdqryLISTA_OS_BALANCA_PECA.Next;
      end;
    finally
      DMOSBalanca.fdqryLISTA_OS_BALANCA_PECA.EnableControls;
    end;
  end;
end;

// Itens
procedure AbrirQueryListaItens(pAberturaItem: TParametro);
begin
  DMOSBalanca.fdqryLISTA_OS_BALANCA_PECA.Close;
  DMOSBalanca.fdqryLISTA_OS_BALANCA_PECA.ParamByName('osp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOSBalanca.fdqryLISTA_OS_BALANCA_PECA.ParamByName('osp_os_balanca').AsInteger := pAberturaItem.pInteger01;
  DMOSBalanca.fdqryLISTA_OS_BALANCA_PECA.Open();
end;

procedure FecharQueryListaItens();
begin
   DMOSBalanca.fdqryLISTA_OS_BALANCA_PECA.Close;
  if (DMOSBalanca.fdtrnsOSBalanca.Active) then
    DMOSBalanca.fdtrnsOSBalanca.CommitRetaining;
end;

procedure FinalizarCadastroItem(Botao, Acao: string);
var
  mensagem: string;
  vPedidoID, vDescPedido: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vPedidoID   := DMOSBalanca.fdqryTB_OS_BALANCAOSB_ID.AsString;
    vDescPedido := 'Item: ' + DMOSBalanca.fdqryTB_OS_BALANCA_PECAOSP_SEQUENCIA.AsString;
    if (Acao = 'V') or (Acao = 'A') or (Acao = 'I') then
    begin
      // Calcular totais
      if (Acao <> 'V') then
      begin
//        UClassOSBalanca.CalcularValorPedidoCompraItem(Acao);
      end;
      if (DMOSBalanca.fdqryTB_OS_BALANCA_PECA.State in [dsEdit, dsInsert]) then
        DMOSBalanca.fdqryTB_OS_BALANCA_PECA.Post;
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir Nota Fiscal
      DMOSBalanca.fdqryTB_OS_BALANCA_PECA.Delete;
    end;
    // Auditar se Estiver Alterando OS e Ação do Item for diferente de Visualizar
    if (vAcaoManutencao = 'A') and (Acao <> 'V') then
    begin
      QryItemNovo := DMOSBalanca.fdqryTB_OS_BALANCA_PECA;
      UClassAuditoria.AuditarQuery('TB_OS_BALANCA', 'OS BALANCA PECA', vPedidoID, vDescPedido, Acao, getNow, QryItemAnterior, QryItemNovo, DMOSBalanca.fdtrnsOSBalanca, TGlobal.GetInstance.UsuId);
    end;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMOSBalanca.fdqryTB_OS_BALANCA_PECA.State in [dsEdit, dsInsert]) then
      DMOSBalanca.fdqryTB_OS_BALANCA_PECA.Cancel;
  end;
  DMOSBalanca.fdqryTB_OS_BALANCA_PECA.Close;
end;

procedure IniciarCadastroItem(Acao: string; pAbertura: TParametro);
begin
  DMOSBalanca.fdqryTB_OS_BALANCA_PECA.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger02 := 0;
    AbrirQueryItem(pAbertura);

    // 2 - Incluir o novo registro
    DMOSBalanca.fdqryTB_OS_BALANCA_PECA.Insert;

    // 3 - Buscar o ultimo sequencial
    DMOSBalanca.fdqryTB_OS_BALANCA_PECAOSP_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMOSBalanca.fdqryTB_OS_BALANCA_PECAOSP_OS_BALANCA.AsInteger := pAbertura.pInteger01;
    DMOSBalanca.fdqryTB_OS_BALANCA_PECAOSP_SEQUENCIA.AsInteger := UClassOSBalanca.SequencialOSBalancaPeca(pAbertura.pInteger01);

    // 4 - Preecher os campos chave
    DMOSBalanca.fdqryTB_OS_BALANCA_PECAOSP_QUANTIDADE.AsInteger           := 0;
    DMOSBalanca.fdqryTB_OS_BALANCA_PECAOSP_VALOR_UNITARIO.AsFloat         := 0;
    DMOSBalanca.fdqryTB_OS_BALANCA_PECAOSP_VALOR_TOTAL.AsFloat            := 0;
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryItem(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMOSBalanca.fdqryTB_OS_BALANCA_PECA.Edit;

    // Copiar Query para Auditar
    QryItemAnterior := TFDQuery.Create(nil);
    QryItemAnterior.Connection := DMBase.fdconBase;
    QryItemAnterior.Transaction := DMOSBalanca.fdtrnsOSBalanca;
    QryItemAnterior.Close;
    QryItemAnterior.SQL.Clear;
    QryItemAnterior.SQL.Text := DMOSBalanca.fdqryTB_OS_BALANCA_PECA.SQL.Text;
    QryItemAnterior.ParamByName('osp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryItemAnterior.ParamByName('osp_os_balanca').AsInteger := pAbertura.pInteger01;
    QryItemAnterior.ParamByName('osp_sequencia').AsInteger := pAbertura.pInteger02;
    QryItemAnterior.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C')  then
  begin
    // 1 - Abrir o dataset
    AbrirQueryItem(pAbertura);
  end;
end;

procedure AbrirQueryItem(pAbertura: TParametro);
begin
  // Abrir Query para manutenção do Item Nf
  DMOSBalanca.fdqryTB_OS_BALANCA_PECA.Close;
  DMOSBalanca.fdqryTB_OS_BALANCA_PECA.ParamByName('osp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOSBalanca.fdqryTB_OS_BALANCA_PECA.ParamByName('osp_os_balanca').AsInteger := pAbertura.pInteger01;
  DMOSBalanca.fdqryTB_OS_BALANCA_PECA.ParamByName('osp_sequencia').AsInteger := pAbertura.pInteger02;
  DMOSBalanca.fdqryTB_OS_BALANCA_PECA.Open;
end;

function SequencialOSBalancaPeca(pOSBalanca: Integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOSBalanca.fdtrnsOSBalanca;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_os_balanca_peca.osp_sequencia), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_os_balanca_peca                                                   ');
    Query.SQL.Add('where                                                                              ');
    Query.SQL.Add('  (tb_os_balanca_peca.osp_empresa = :osp_empresa) and                     ');
    Query.SQL.Add('  (tb_os_balanca_peca.osp_os_balanca = :osp_os_balanca) ');
    Query.ParamByName('osp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('osp_os_balanca').AsInteger := pOSBalanca;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

procedure ExcluirOSBalancaPeca(pPedidoCompra: integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOSBalanca.fdtrnsOSBalanca;

    // Exclui todos os itens
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_os_balanca_peca            ');
    Query.SQL.Add(' where (osp_empresa = :osp_empresa) and     ');
    Query.SQL.Add('      (osp_os_balanca = :osp_os_balanca)  ');
    Query.ParamByName('osp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('osp_os_balanca').AsInteger := pPedidoCompra;
    Query.ExecSQL;
    if (DMOSBalanca.fdtrnsOSBalanca.Active) then
      DMOSBalanca.fdtrnsOSBalanca.CommitRetaining;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure CalcularValorUnitario();
begin
  // Calcular Valor unitario
  if (DMOSBalanca.fdqryTB_OS_BALANCA_PECAOSP_QUANTIDADE.AsFloat > 0) then
    DMOSBalanca.fdqryTB_OS_BALANCA_PECAOSP_VALOR_UNITARIO.AsCurrency := TGlobal.GetInstance.Arredondar((DMOSBalanca.fdqryTB_OS_BALANCA_PECAOSP_VALOR_TOTAL.AsFloat /
                                                                                                        DMOSBalanca.fdqryTB_OS_BALANCA_PECAOSP_QUANTIDADE.AsFloat), 4);
end;

procedure CalcularOSBalancaPeca();
begin
    // Calcular Valor Produtos ou SubTotal (Qtde * Unitário)
    DMOSBalanca.fdqryTB_OS_BALANCA_PECAOSP_VALOR_TOTAL.AsCurrency := TGlobal.GetInstance.Arredondar((DMOSBalanca.fdqryTB_OS_BALANCA_PECAOSP_QUANTIDADE.AsFloat *
                                                                                                     DMOSBalanca.fdqryTB_OS_BALANCA_PECAOSP_VALOR_UNITARIO.AsFloat), 2);
end;

// Recebimentos
procedure AbrirQueryListaRecebimentos(pAberturaItem: TParametro);
begin
  DMOSBalanca.fdqryLISTA_RECEBIMENTO.close;
  DMOSBalanca.fdqryLISTA_RECEBIMENTO.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOSBalanca.fdqryLISTA_RECEBIMENTO.ParamByName('ordem_servico').AsInteger := pAberturaItem.pInteger01;
  DMOSBalanca.fdqryLISTA_RECEBIMENTO.Open();
end;

procedure FecharQueryListaRecebimentos();
begin
   DMOSBalanca.fdqryLISTA_RECEBIMENTO.Close;
end;

// Cheques
procedure AbrirQueryListaCheques(pAberturaItem: TParametro);
begin
  DMOSBalanca.fdqryLISTA_CHEQUE_RECEBIDO.Close;
  DMOSBalanca.fdqryLISTA_CHEQUE_RECEBIDO.ParamByName('chr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOSBalanca.fdqryLISTA_CHEQUE_RECEBIDO.ParamByName('ordem_servico').AsInteger := pAberturaItem.pInteger01;
  DMOSBalanca.fdqryLISTA_CHEQUE_RECEBIDO.Open();
end;

procedure FecharQueryListaCheques();
begin
   DMOSBalanca.fdqryLISTA_CHEQUE_RECEBIDO.Close;
end;

procedure GerarFinanceiro();
var
  vObjTipoMoedaSistemaS: Array of TEspecieMoeda;
  i : Integer;
begin
  // Separar o o valor a ser baixado em cada especie de pagamento DINHEIRO, CARTAO, CHEQUE  no recebimentos Sistema N
  i := 0;
  if (DMOSBalanca.fdqryTB_OS_BALANCAOSB_VALOR_RECEBIDO_CREDITO.AsCurrency > 0) then
  begin
    SetLength(vObjTipoMoedaSistemaS, i + 1);
    vObjTipoMoedaSistemaS[i].EspMoeda := 'CR';
    vObjTipoMoedaSistemaS[i].EspValor := DMOSBalanca.fdqryTB_OS_BALANCAOSB_VALOR_RECEBIDO_CREDITO.AsCurrency;
    i := i + 1;
  end;
  if (DMOSBalanca.fdqryTB_OS_BALANCAOSB_VALOR_RECEBIDO_DINHEIRO.AsCurrency > 0) then
  begin
    SetLength(vObjTipoMoedaSistemaS, i + 1);
    vObjTipoMoedaSistemaS[i].EspMoeda := 'DN';
    vObjTipoMoedaSistemaS[i].EspValor := DMOSBalanca.fdqryTB_OS_BALANCAOSB_VALOR_RECEBIDO_DINHEIRO.AsCurrency;
    i := i + 1;
  end;
  if (DMOSBalanca.fdqryTB_OS_BALANCAOSB_VALOR_RECEBIDO_CARTAO.AsCurrency > 0) then
  begin
    SetLength(vObjTipoMoedaSistemaS, i + 1);
    vObjTipoMoedaSistemaS[i].EspMoeda   := 'CC';
    vObjTipoMoedaSistemaS[i].EspValor := DMOSBalanca.fdqryTB_OS_BALANCAOSB_VALOR_RECEBIDO_CARTAO.AsCurrency;
    i := i + 1;
  end;
  if (DMOSBalanca.fdqryTB_OS_BALANCAOSB_VALOR_RECEBIDO_CHEQUE.AsCurrency > 0) then
  begin
    SetLength(vObjTipoMoedaSistemaS, i + 1);
    vObjTipoMoedaSistemaS[i].EspMoeda   := 'CH';
    vObjTipoMoedaSistemaS[i].EspValor := DMOSBalanca.fdqryTB_OS_BALANCAOSB_VALOR_RECEBIDO_CHEQUE.AsCurrency;
    i := i + 1;
  end;

  // Gerar Recebimentos
  UClassRecebimento.GerarRecebimentos(DMOSBalanca.fdqryTB_OS_BALANCAOSB_FORMA_PAGTO.AsInteger,
                                      DMOSBalanca.fdqryTB_OS_BALANCAOSB_ID.AsInteger,
                                      0,
                                      DMOSBalanca.fdqryTB_OS_BALANCAOSB_CLIENTE.AsInteger,
                                      0,
                                      0,
                                      0,
                                      'O.S BALANCA',
                                      'OS'+ DMOSBalanca.fdqryTB_OS_BALANCAOSB_ID.AsString,
                                      'INCLUSÃO DO RECEBIMENTO PELA O.S BALANÇA NÚMERO:' + DMOSBalanca.fdqryTB_OS_BALANCAOSB_ID.AsString,
                                      'N',
                                      vObjTipoMoedaSistemaS,
                                      DMOSBalanca.fdqryTB_OS_BALANCAOSB_VALOR_TOTAL.AsCurrency,
                                      DMOSBalanca.fdqryTB_OS_BALANCAOSB_VALOR_TOTAL_RECEBIDO.AsCurrency,
                                      0,
                                      0,
                                      DMOSBalanca.fdqryTB_OS_BALANCAOSB_DT_FECHAMENTO.AsDateTime,
                                      DMOSBalanca.fdtrnsOSBalanca,
                                      0,
                                      0,
                                      EmptyStr);

end;

procedure ExcluiFinanceiro();
var
  registro: TBookmark;
begin
  // Excluir Baixa dos Créditos
  if (DMOSBalanca.fdqryTB_OS_BALANCAOSB_VALOR_RECEBIDO_CREDITO.AsCurrency > 0) then
    UClassRecebimento.ExcluirBaixaCredito('O.S BALANCA', DMOSBalanca.fdqryTB_OS_BALANCAOSB_ID.AsInteger, DMOSBalanca.fdtrnsOSBalanca);
  // Excluir Recebimentos
  if (DMOSBalanca.fdqryLISTA_RECEBIMENTO.RecordCount > 0) then
    UClassRecebimento.ExcluirRecebimentosGerados('O.S BALANCA', DMOSBalanca.fdqryTB_OS_BALANCAOSB_ID.AsInteger,DMOSBalanca.fdtrnsOSBalanca);

    // Excluir Movimentação de caixa
  UClassMovimentoCaixa.CancelarMovimentacaoCaixa('O.S BALANCA', DMOSBalanca.fdqryTB_OS_BALANCAOSB_ID.AsInteger,DMOSBalanca.fdtrnsOSBalanca);

  // Excluir Cheques
  if (DMOSBalanca.fdqryLISTA_CHEQUE_RECEBIDO.RecordCount > 0) then
  begin
    registro := DMOSBalanca.fdqryLISTA_CHEQUE_RECEBIDO.GetBookmark;
    try
      DMOSBalanca.fdqryLISTA_CHEQUE_RECEBIDO.First;
      while not(DMOSBalanca.fdqryLISTA_CHEQUE_RECEBIDO.Eof) do
      begin
        UClassChequeRecebido.ExcluirChequeRecebidoItem(DMOSBalanca.fdqryLISTA_CHEQUE_RECEBIDOCHR_ID.AsInteger, DMOSBalanca.fdtrnsOSBalanca);
        DMOSBalanca.fdqryLISTA_CHEQUE_RECEBIDO.Delete;
      end;
    finally
      if (Registro <> nil) and (DMOSBalanca.fdqryLISTA_CHEQUE_RECEBIDO.RecordCount > 0) then
      begin
        DMOSBalanca.fdqryLISTA_CHEQUE_RECEBIDO.GotoBookmark(Registro);
        DMOSBalanca.fdqryLISTA_CHEQUE_RECEBIDO.FreeBookmark(Registro);
      end;
      DMOSBalanca.fdqryLISTA_CHEQUE_RECEBIDO.EnableControls;
    end;
  end;
  // Limpar Valor Recebido Dinheiro e Cartão se Query estiver em Edição ou inserção
  if (DMOSBalanca.fdqryTB_OS_BALANCA.State in [dsEdit, dsInsert]) then
  begin
    DMOSBalanca.fdqryTB_OS_BALANCAOSB_DT_FATURAMENTO.Clear;
    DMOSBalanca.fdqryTB_OS_BALANCAOSB_VALOR_RECEBIDO_DINHEIRO.AsFloat := 0;
    DMOSBalanca.fdqryTB_OS_BALANCAOSB_VALOR_RECEBIDO_CARTAO.AsFloat   := 0;
    DMOSBalanca.fdqryTB_OS_BALANCAOSB_VALOR_RECEBIDO_CREDITO.AsFloat  := 0;
    UClassOSBalanca.CalcularValorOSBalanca('A');
  end;
end;

// movimentação de Caixa
procedure LancarMovimentacaoCaixa();
  procedure MovimentarCaixa(pMoeda: string; pValor: Currency);
  var
    ObjMovCaixa : TMovimentoCaixa;
    vDescMoeda: string;
  begin
    if (pMoeda = 'DN') then
      vDescMoeda := 'DINHEIRO'
    else
    if (pMoeda = 'CC') then
      vDescMoeda := 'CARTAO';

    ObjMovCaixa := TMovimentoCaixa.Create;
    try
      // Alimentar Objeto para passar por parametro
      ObjMovCaixa.MovCaixa         := DMOSBalanca.fdqryTB_OS_BALANCAOSB_CAIXA.AsInteger;
      ObjMovCaixa.MovDebitoCredito := 'C';
      ObjMovCaixa.MovDtEmissao     := getDate;
      ObjMovCaixa.MovValor         := pValor;
      ObjMovCaixa.MovCompensado    := 'S';
      ObjMovCaixa.MovStatus        := 'P';
      ObjMovCaixa.MovDtCompensado  := getDate;
      ObjMovCaixa.MovDtAgendado    := getDate;
      ObjMovCaixa.MovUsuario       := TGlobal.GetInstance.UsuId;
      ObjMovCaixa.MovDtLancamento  := getNow;
      ObjMovCaixa.MovHistorico     := 'CREDITO REF ' + vDescMoeda + ' O.S. BALANCA: ' + DMOSBalanca.fdqryTB_OS_BALANCAOSB_ID.AsString;
      ObjMovCaixa.MovObservacao    := EmptyStr;
      ObjMovCaixa.MovOrigem        := 'O.S BALANCA';
      ObjMovCaixa.MovEspecieMoeda  := pMoeda;
      ObjMovCaixa.MovIdOrigem      := DMOSBalanca.fdqryTB_OS_BALANCAOSB_ID.AsInteger;
      ObjMovCaixa.MovCliente       := DMOSBalanca.fdqryTB_OS_BALANCAOSB_CLIENTE.AsInteger;

      // Lançar movimentação conta bancária
      UClassMovimentoCaixa.IncluirMovimentacaoCaixa(ObjMovCaixa, DMOSBalanca.fdtrnsOSBalanca);
    finally
      FreeAndnil(ObjMovCaixa);
    end;
  end;
begin
  // Dinheiro
  if (DMOSBalanca.fdqryTB_OS_BALANCAOSB_VALOR_RECEBIDO_DINHEIRO.AsCurrency > 0) then
    MovimentarCaixa('DN', DMOSBalanca.fdqryTB_OS_BALANCAOSB_VALOR_RECEBIDO_DINHEIRO.AsCurrency);
   // Cartao
  if (DMOSBalanca.fdqryTB_OS_BALANCAOSB_VALOR_RECEBIDO_CARTAO.AsCurrency > 0) then
    MovimentarCaixa('CC', DMOSBalanca.fdqryTB_OS_BALANCAOSB_VALOR_RECEBIDO_CARTAO.AsCurrency);
end;

//Relatório
procedure AbrirQueryRelOSBalanca(pOS: Integer);
begin
  DMOSBalanca.fdqryIMP_OS.close;
  DMOSBalanca.fdqryIMP_OS.ParamByName('osb_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOSBalanca.fdqryIMP_OS.ParamByName('osb_id').AsInteger := pOS;
  DMOSBalanca.fdqryIMP_OS.Open();
  //Filtrar os itens
  DMOSBalanca.fdqryIMP_OS_PECAS.close;
  DMOSBalanca.fdqryIMP_OS_PECAS.ParamByName('osp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOSBalanca.fdqryIMP_OS_PECAS.ParamByName('osp_os_balanca').AsInteger := pOS;
  DMOSBalanca.fdqryIMP_OS_PECAS.Open();
end;

function DuplicarOrdemServido(pIdOrdemBalanca: Integer): Integer;
  var
  vParametro: TParametro;
  vIDOrdem: Integer;
  objProdutoMov: TProdutoItem;
  Query: TFDQuery;
begin
  DMOSBalanca.fdtrnsOSBalanca.StartTransaction;
  try
    vParametro.pInteger01 := pIdOrdemBalanca;
    UClassOsBalanca.AbrirQuery(vParametro);
    vIDOrdem := Tglobal.GetInstance.proximoID('TB_OS_BALANCA');
    try
      // Duplicar Pedido
      TGlobal.GetInstance.DuplicarQuery(DMOSBalanca.fdqryTB_OS_BALANCA,
                                        'OSB_ID',
                                        vIDOrdem,
                                        DMOSBalanca.fdtrnsOSBalanca);

      //ACERTO ALGUNS DADOS DA OS
      Query := TFDQuery.Create(nil);
      try
        Query.Connection := DMBase.fdconBase;
        Query.Transaction := DMOSBalanca.fdtrnsOSBalanca;
        Query.Close;
        Query.SQL.Clear;
        Query.SQL.Add(' update TB_OS_BALANCA                              ');
        Query.SQL.Add(' set                                               ');
        Query.SQL.Add('     OSB_STATUS = ''A'',                           ');
        Query.SQL.Add('     OSB_GARANTIA = ''N'',                         ');
        Query.SQL.Add('     OSB_DT_FATURAMENTO = null,                    ');
        Query.SQL.Add('     OSB_DT_FECHAMENTO = null,                     ');
        Query.SQL.Add('     OSB_FORMA_PAGTO = null,                       ');
        Query.SQL.Add('     OSB_DT_LANCAMENTO = :OSB_DT_LANCAMENTO,       ');
        Query.SQL.Add('     OSB_DT_EMISSAO = :OSB_DT_EMISSAO,             ');
        Query.SQL.Add('     OSB_OBSERVACAO = null,                        ');
        Query.SQL.Add('     OSB_DESCRICAO_SERVICOS = null,                ');
        Query.SQL.Add('     OSB_VALOR_SERVICO = 0,                        ');
        Query.SQL.Add('     OSB_VALOR_PECAS = 0,                          ');
        Query.SQL.Add('     OSB_VALOR_TOTAL = 0                           ');
        Query.SQL.Add(' where (OSB_EMPRESA = :OSB_EMPRESA) and            ');
        Query.SQL.Add('       (OSB_ID = :OSB_ID)                          ');
        Query.ParamByName('OSB_EMPRESA').AsInteger  := TGlobal.GetInstance.EmpId;
        Query.ParamByName('OSB_ID').AsInteger := vIDOrdem;
        Query.ParamByName('OSB_DT_LANCAMENTO').AsDateTime := getNow;
        Query.ParamByName('OSB_DT_EMISSAO').AsDateTime := getNow;
        Query.ExecSQL;
        Query.Close;
      finally
        FreeAndNil(Query);
      end;

      UClassRegistroUtilizado.ExcluirRegistroUtilizado('O.S BALANCA',
                                                       IntToStr(vIDOrdem));

    finally
      UClassProduto.FecharQuery;
    end;
    UClassAuditoria.AuditarQuery('TB_OS_BALANCA',
                                 'O.S BALANÇA',
                                 IntToStr(vIDOrdem),
                                 'INCLUSAO POR DUPLICACAO DA OS : ' + IntToStr(pIdOrdemBalanca),
                                 'I',
                                 getNow,
                                 QryAnterior,
                                 QryNovo,
                                 DMOSBalanca.fdtrnsOSBalanca,
                                 TGlobal.GetInstance.UsuId);
    DMOSBalanca.fdtrnsOSBalanca.Commit;
    Result := vIDOrdem;
  except
    on E : Exception do
    begin
      DMOSBalanca.fdtrnsOSBalanca.Rollback;
      raise Exception.Create(e.Message);
    end;
  end;
end;

procedure AbrirQueryConf();
begin
  DMOrdemServico.fdqryTB_ORDEM_SERVICO_CONF.Close;
  DMOrdemServico.fdqryTB_ORDEM_SERVICO_CONF.ParamByName('osc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrdemServico.fdqryTB_ORDEM_SERVICO_CONF.Open;
end;

procedure FecharQueryConf();
begin
  DMOrdemServico.fdqryTB_ORDEM_SERVICO_CONF.Close;
end;

end.
