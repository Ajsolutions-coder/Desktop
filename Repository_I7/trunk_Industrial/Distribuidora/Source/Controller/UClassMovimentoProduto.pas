unit UClassMovimentoProduto;

interface

uses UClassGlobal, db, UDMMovProduto, FireDAC.Comp.Client, UDMBase, System.SysUtils, UClassProduto;

  procedure AbrirQueryLista;
  procedure FecharQueryLista();
  procedure AbrirQuery(pAbertura: TParametro);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure CalcularValorMovProduto(Acao: String);
  procedure MovimentarEstoque(pAcao : string);
  procedure ExcluirMovProdItem(pMovProd: integer);

  procedure AbrirQueryListaItens(pAberturaItem : TParametro);
  procedure AbrirQueryItem(pAbertura: TParametro);
  function SequencialItens(pMovProduto: Integer): Integer;
  procedure IniciarCadastroItem(Acao: string; pAbertura: TParametro);
  procedure FinalizarCadastroItem(Botao, Acao: string);
  procedure CalcularValorMovProdutoItem(Acao: String);

  procedure AbrirQueryRelMovimentoProduto(pStatus, pTipo, pDestinatario, pProduto, pQuebra: string; pDataInicial, pDataFinal: TDate);
  procedure FiltrarQueryMovimentoProduto(pStatus, pCodigo: string; pDataInicial, pDataFinal: TDate);

  procedure AbrirQueryImpressaoOutrasMovimentacoes(pId: Integer);

  //Configuração
  procedure AbrirQueryConf();
  procedure IniciarCadastroConf();
  procedure FinalizarCadastroConf(Botao: string);

  var
    QryAnterior, QryNovo: TFDQuery;
    QryItemAnterior, QryItemNovo: TFDQuery;
    QryAnteriorConf, QryNovoConf: TFDQuery;
    vAcaoManutencao, vAcaoConf: string;

implementation

uses UClassAuditoria;

procedure AbrirQueryLista;
begin
  DMMovProduto.fdqryLISTA_MOV_PRODUTO.Close;
  DMMovProduto.fdqryLISTA_MOV_PRODUTO.ParamByName('mvp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMMovProduto.fdqryLISTA_MOV_PRODUTO.ParamByName('mvp_dt_emissao').AsDate := getDate;
  DMMovProduto.fdqryLISTA_MOV_PRODUTO.Open();
end;

procedure FecharQueryLista();
begin
  DMMovProduto.fdqryLISTA_MOV_PRODUTO.Close;
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  //Abrir Configuracao
  UClassMovimentoProduto.AbrirQueryConf;

  // Abrir Query Lista Itens
  UClassMovimentoProduto.AbrirQueryListaItens(pAbertura);

  // Abrir Query para manutenção da Nota Fiscal
  DMMovProduto.fdqryTB_MOV_PRODUTO.Close;
  DMMovProduto.fdqryTB_MOV_PRODUTO.ParamByName('mvp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMMovProduto.fdqryTB_MOV_PRODUTO.ParamByName('mvp_id').AsInteger := pAbertura.pInteger01;
  DMMovProduto.fdqryTB_MOV_PRODUTO.Open;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMMovProduto.fdtrnsMovProduto.StartTransaction;
  DMMovProduto.fdqryTB_MOV_PRODUTO.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    UClassMovimentoProduto.AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMMovProduto.fdqryTB_MOV_PRODUTO.Insert;

//     3 - Buscar o ultimo sequencial
    DMMovProduto.fdqryTB_MOV_PRODUTOMVP_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMMovProduto.fdqryTB_MOV_PRODUTOMVP_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_MOV_PRODUTO');
    pAbertura.pInteger01 := DMMovProduto.fdqryTB_MOV_PRODUTOMVP_ID.AsInteger;

    // 4 - Preecher os campos chave
    DMMovProduto.fdqryTB_MOV_PRODUTOMVP_STATUS.AsString          := 'A';
    DMMovProduto.fdqryTB_MOV_PRODUTOMVP_DT_LANCAMENTO.AsDateTime := getNow;
    DMMovProduto.fdqryTB_MOV_PRODUTOMVP_DT_EMISSAO.AsDateTime    := getDate;
    DMMovProduto.fdqryTB_MOV_PRODUTOMVP_USUARIO.AsInteger        := TGlobal.GetInstance.UsuId;

    // Abrir Query Lista Itens
    UClassMovimentoProduto.AbrirQueryListaItens(pAbertura);
//
//    // 5 - Aplicar um commit não cíclico
    if (DMMovProduto.fdqryTB_MOV_PRODUTO.State in [dsEdit, dsInsert]) then
      DMMovProduto.fdqryTB_MOV_PRODUTO.Post;
    // 6 - Colocar o dataset em modo de edição
    DMMovProduto.fdqryTB_MOV_PRODUTO.Edit;

  end;
  if (Acao = 'A') or (Acao = 'R') or (Acao = 'N') then
  begin
    // 1 - Abrir o dataset
    UClassMovimentoProduto.AbrirQuery(pAbertura);
    DMMovProduto.fdqryTB_MOV_PRODUTO.edit;
    // 2 - Colocar o dataset em modo de edição

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMMovProduto.fdtrnsMovProduto;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMMovProduto.fdqryTB_MOV_PRODUTO.SQL.Text;
    QryAnterior.ParamByName('mvp_empresa').AsInteger := pAbertura.pInteger01;
    QryAnterior.ParamByName('mvp_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C') then
  begin
    // 1 - Abrir o dataset
    UClassMovimentoProduto.AbrirQuery(pAbertura);
  end;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  mensagem: string;
  vPedidoId, vDesc: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vPedidoId   := DMMovProduto.fdqryTB_MOV_PRODUTOMVP_ID.AsString;
    vDesc := 'MOV. PRODUTO: ' + DMMovProduto.fdqryTB_MOV_PRODUTOMVP_ID.AsString;
    if (Acao = 'I') or (Acao = 'A') then
    begin
      //  Movimenta Estoque
      UClassMovimentoProduto.MovimentarEstoque(Acao);
    end
    else
    if (Acao = 'C') then
    begin
      // Se acao for INCLUIR ou ALTERAR exclui toda movimentação existente para essa Compra
      UClassMovimentoProduto.MovimentarEstoque(Acao);
      DMMovProduto.fdqryTB_MOV_PRODUTO.Edit;
      DMMovProduto.fdqryTB_MOV_PRODUTOMVP_STATUS.AsString := 'C';
    end
    else
    if (Acao = 'E') then
    begin
      //  Movimenta Estoque
      UClassMovimentoProduto.MovimentarEstoque(Acao);
      // Excluir Itens
      UClassMovimentoProduto.ExcluirMovProdItem(DMMovProduto.fdqryTB_MOV_PRODUTOMVP_ID.AsInteger);
      // Excluir Nota Fiscal
      DMMovProduto.fdqryTB_MOV_PRODUTO.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMMovProduto.fdqryTB_MOV_PRODUTO;
      UClassAuditoria.AuditarQuery('TB_MOV_PRODUTO', 'MOVIMENTO PRODUTO', vPedidoId, vDesc, Acao, getNow, QryAnterior, QryNovo, DMMovProduto.fdtrnsMovProduto, TGlobal.GetInstance.UsuId);
    end;
    // Gravar Pedido
    if (DMMovProduto.fdqryTB_MOV_PRODUTO.State in [dsEdit, dsInsert]) then
      DMMovProduto.fdqryTB_MOV_PRODUTO.Post;
    // Comitar e fechar Transação
    if (DMMovProduto.fdtrnsMovProduto.Active) then
      DMMovProduto.fdtrnsMovProduto.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMMovProduto.fdqryTB_MOV_PRODUTO.State in [dsEdit]) then
      DMMovProduto.fdqryTB_MOV_PRODUTO.Cancel;
    if (DMMovProduto.fdtrnsMovProduto.Active) then
      DMMovProduto.fdtrnsMovProduto.Rollback;
  end;
  // Fechar Query Lista Itens
  DMMovProduto.fdqryLISTA_MOV_PRODUTO_ITEM.Close;
  // Fechar Query Manutenção
  DMMovProduto.fdqryTB_MOV_PRODUTO.Close;
  // Fechar configuração
  DMMovProduto.fdqryTB_MOV_PROD_CONF.Close;

  // Fehar Query que mostra auditoria do registro
  UClassAuditoria.FecharQueryAuditoriaRegistro;
end;

procedure CalcularValorMovProduto(Acao: String);
begin
  if ((Acao = 'I') or (Acao = 'A')) then
  begin
    // Calcular Valor total do pedido.
    DMMovProduto.fdqryTB_MOV_PRODUTO.OnCalcFields(DMMovProduto.fdqryTB_MOV_PRODUTO);
    // Total
    DMMovProduto.fdqryTB_MOV_PRODUTOMVP_VALOR_ENTRADA.AsCurrency   := TGlobal.GetInstance.Arredondar(DMMovProduto.fdqryTB_MOV_PRODUTOFC_TOTAL_ENTRADAS.AsCurrency, 2);
    DMMovProduto.fdqryTB_MOV_PRODUTOMVP_VALOR_SAIDA.AsCurrency     := TGlobal.GetInstance.Arredondar(DMMovProduto.fdqryTB_MOV_PRODUTOFC_TOTAL_SAIDAS.AsCurrency, 2);
    DMMovProduto.fdqryTB_MOV_PRODUTOMVP_VALOR_DIFERENCA.AsCurrency := TGlobal.GetInstance.Arredondar(DMMovProduto.fdqryTB_MOV_PRODUTOMVP_VALOR_SAIDA.AsCurrency - DMMovProduto.fdqryTB_MOV_PRODUTOMVP_VALOR_ENTRADA.AsCurrency, 2);
  end;
end;

procedure MovimentarEstoque(pAcao : string);
var
  objProdutoMov: TProdutoItem;
  objProdutoChassi: TProdutoVeicChassi;
  pAberturaVeiculo: TParametro;
  vStatus, vSaida: string;
  vSaidaNumero: Integer;
begin
  // Se acao for INCLUIR ou ALTERAR ou EXCLUIR exclui toda movimentação existente para essa Nota Fiscal
  if (pAcao = 'I') or (pAcao = 'A') or (pAcao = 'E')then
  begin
    UClassProduto.ExcluirMovimentacaoEstoque('MOV.PROD', DMMovProduto.fdqryTB_MOV_PRODUTOMVP_ID.AsInteger, 0, DMMovProduto.fdtrnsMovProduto);
  end;

  // Se for igual a EXCLUI não processa
  if (pAcao <> 'E') then
  begin
    DMMovProduto.fdqryLISTA_MOV_PRODUTO_ITEM.DisableControls;
    try
      DMMovProduto.fdqryLISTA_MOV_PRODUTO_ITEM.First;
      while not(DMMovProduto.fdqryLISTA_MOV_PRODUTO_ITEM.Eof) do
      begin
        // Alimentar Objeto ProdutoItem para inclusão do registro de Movimentação
        objProdutoMov := TProdutoItem.Create;
        try
          objProdutoMov.PrdmProduto          := DMMovProduto.fdqryLISTA_MOV_PRODUTO_ITEMMVPI_PRODUTO.AsInteger;
          objProdutoMov.PrdmOrigemMovimento  := 'MOV.PROD';
          objProdutoMov.PrdmOrigemNumero     := DMMovProduto.fdqryLISTA_MOV_PRODUTO_ITEMMVPI_MOV_PRODUTO.AsInteger;
          objProdutoMov.PrdmUsuario          := TGlobal.GetInstance.UsuId;
          objProdutoMov.PrdmQuantidade       := DMMovProduto.fdqryLISTA_MOV_PRODUTO_ITEMMVPI_QUANTIDADE.AsFloat;
          objProdutoMov.PrdmDtLancamento     := getNow();
          if (pAcao = 'I') or (pAcao = 'A') then
          begin
            if (DMMovProduto.fdqryLISTA_MOV_PRODUTO_ITEMMVPI_TIPO_MOV.AsString = 'S') then
            begin
              objProdutoMov.PrdmDtMovimento      := getDate;
              objProdutoMov.PrdmTipo             := 'SAI';
              objProdutoMov.PrdmHistorico        := 'SAÍDA REF. A MOV.PROD: '+ DMMovProduto.fdqryTB_MOV_PRODUTOMVP_ID.AsString;
            end
            else
            if (DMMovProduto.fdqryLISTA_MOV_PRODUTO_ITEMMVPI_TIPO_MOV.AsString = 'E') then
            begin
              objProdutoMov.PrdmDtMovimento      := getDate;
              objProdutoMov.PrdmTipo           := 'ENT';
              objProdutoMov.PrdmHistorico      := 'ENTRADA REF. A MOV.PROD: '+ DMMovProduto.fdqryTB_MOV_PRODUTOMVP_ID.AsString;
            end;
          end
          else
          // Se for Cancelamento
          if (pAcao = 'C') then
          begin
            if (DMMovProduto.fdqryLISTA_MOV_PRODUTO_ITEMMVPI_TIPO_MOV.AsString = 'E') then
            begin
              objProdutoMov.PrdmDtMovimento      := getDate;
              objProdutoMov.PrdmTipo             := 'SAI';
              objProdutoMov.PrdmHistorico        := 'SAÍDA REF. AO CANC. DO MOV.PROD: '+ DMMovProduto.fdqryTB_MOV_PRODUTOMVP_ID.AsString;
            end
            else
            if (DMMovProduto.fdqryLISTA_MOV_PRODUTO_ITEMMVPI_TIPO_MOV.AsString = 'S') then
            begin
              objProdutoMov.PrdmDtMovimento      := getDate;
              objProdutoMov.PrdmTipo           := 'ENT';
              objProdutoMov.PrdmHistorico      := 'ENTRADA REF. AO CANC. DO MOV.PROD: '+ DMMovProduto.fdqryTB_MOV_PRODUTOMVP_ID.AsString;
            end;
          end;
          // Incluir Movimentação para o Produto
          UClassProduto.IncluirMovimentacaoProduto(objProdutoMov, DMMovProduto.fdtrnsMovProduto);
        finally
          FreeAndNil(objProdutoMov);
        end;
         DMMovProduto.fdqryLISTA_MOV_PRODUTO_ITEM.Next;
      end;
    finallY
      DMMovProduto.fdqryLISTA_MOV_PRODUTO_ITEM.EnableControls;
    end;
  end;
end;

procedure ExcluirMovProdItem(pMovProd: integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMMovProduto.fdtrnsMovProduto;
    // Exclui todos os itens
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_mov_produto_item               ');
    Query.SQL.Add(' where (mvpi_empresa = :mvpi_empresa) and      ');
    Query.SQL.Add('      (mvpi_mov_produto = :mvpi_mov_produto)   ');
    Query.ParamByName('mvpi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('mvpi_mov_produto').AsInteger := pMovProd;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AbrirQueryListaItens(pAberturaItem : TParametro);
begin
  // Abrir Query Pedido Itens
  DMMovProduto.fdqryLISTA_MOV_PRODUTO_ITEM.Close;
  DMMovProduto.fdqryLISTA_MOV_PRODUTO_ITEM.ParamByName('mvpi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMMovProduto.fdqryLISTA_MOV_PRODUTO_ITEM.ParamByName('mvpi_mov_produto').AsInteger := pAberturaItem.pInteger01;
  DMMovProduto.fdqryLISTA_MOV_PRODUTO_ITEM.Open();
end;

//Itens do pedido
procedure AbrirQueryItem(pAbertura: TParametro);
begin
  // Abrir Query para manutenção do Item do Pedido
  DMMovProduto.fdqryTB_MOV_PRODUTO_ITEM.Close;
  DMMovProduto.fdqryTB_MOV_PRODUTO_ITEM.ParamByName('mvpi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMMovProduto.fdqryTB_MOV_PRODUTO_ITEM.ParamByName('mvpi_mov_produto').AsInteger := pAbertura.pInteger01;
  DMMovProduto.fdqryTB_MOV_PRODUTO_ITEM.ParamByName('mvpi_sequencia').AsInteger := pAbertura.pInteger02;
  DMMovProduto.fdqryTB_MOV_PRODUTO_ITEM.Open;
end;

function SequencialItens(pMovProduto: Integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMMovProduto.fdtrnsMovProduto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_mov_produto_item.mvpi_sequencia), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_mov_produto_item                                                   ');
    Query.SQL.Add('where                                                                       ');
    Query.SQL.Add('  (tb_mov_produto_item.mvpi_empresa = :mvpi_empresa) and                   ');
    Query.SQL.Add('  (tb_mov_produto_item.mvpi_mov_produto = :mvpi_mov_produto)             ');
    Query.ParamByName('mvpi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('mvpi_mov_produto').AsInteger := pMovProduto;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

procedure IniciarCadastroItem(Acao: string; pAbertura: TParametro);
begin
  DMMovProduto.fdqryTB_MOV_PRODUTO_ITEM.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger02 := 0;
    AbrirQueryItem(pAbertura);

    // 2 - Incluir o novo registro
    DMMovProduto.fdqryTB_MOV_PRODUTO_ITEM.Insert;

    // 3 - Buscar o ultimo sequencial
    DMMovProduto.fdqryTB_MOV_PRODUTO_ITEMMVPI_EMPRESA.AsInteger         := TGlobal.GetInstance.EmpId;
    DMMovProduto.fdqryTB_MOV_PRODUTO_ITEMMVPI_MOV_PRODUTO.AsInteger     := pAbertura.pInteger01;
    DMMovProduto.fdqryTB_MOV_PRODUTO_ITEMMVPI_SEQUENCIA.AsInteger       := SequencialItens(pAbertura.pInteger01);
    DMMovProduto.fdqryTB_MOV_PRODUTO_ITEMMVPI_QUANTIDADE.AsCurrency     := 0;
    DMMovProduto.fdqryTB_MOV_PRODUTO_ITEMMVPI_VALOR_UNITARIO.AsCurrency := 0;
    DMMovProduto.fdqryTB_MOV_PRODUTO_ITEMMVPI_VALOR_TOTAL.AsCurrency    := 0;
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryItem(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMMovProduto.fdqryTB_MOV_PRODUTO_ITEM.Edit;

    // Copiar Query para Auditar
    QryItemAnterior := TFDQuery.Create(nil);
    QryItemAnterior.Connection := DMBase.fdconBase;
    QryItemAnterior.Transaction := DMMovProduto.fdtrnsMovProduto;
    QryItemAnterior.Close;
    QryItemAnterior.SQL.Clear;
    QryItemAnterior.SQL.Text := DMMovProduto.fdqryTB_MOV_PRODUTO_ITEM.SQL.Text;
    QryItemAnterior.ParamByName('mvpi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryItemAnterior.ParamByName('mvpi_mov_produto').AsInteger := pAbertura.pInteger01;
    QryItemAnterior.ParamByName('mvpi_sequencia').AsInteger := pAbertura.pInteger02;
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
    vPedidoID   := DMMovProduto.fdqryTB_MOV_PRODUTO_ITEMMVPI_MOV_PRODUTO.AsString;
    vDescPedido := Copy('Item: ' + DMMovProduto.fdqryTB_MOV_PRODUTO_ITEMMVPI_PRODUTO.AsString + ' - ' + UClassProduto.RetornarDadosProduto(DMMovProduto.fdqryTB_MOV_PRODUTO_ITEMMVPI_PRODUTO.AsInteger).PrdDescricao,01,100);
    if (Acao = 'I') or (Acao = 'V') or (Acao = 'A')then
    begin
      UClassMovimentoProduto.CalcularValorMovProdutoItem(Acao);

      // Gravar Pedido
      if (DMMovProduto.fdqryTB_MOV_PRODUTO_ITEM.State in [dsEdit, dsInsert]) then
        DMMovProduto.fdqryTB_MOV_PRODUTO_ITEM.Post;
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir item pedido
      DMMovProduto.fdqryTB_MOV_PRODUTO_ITEM.Delete;
    end;
    // Auditar se Estiver Alterando Pedido e Ação do Item for diferente de Visualizar
    if (vAcaoManutencao = 'A') and (Acao <> 'V') then
    begin
      QryItemNovo := DMMovProduto.fdqryTB_MOV_PRODUTO_ITEM;
      UClassAuditoria.AuditarQuery('TB_MOV_PRODUTO', 'MOVIMENTO PRODUTO ITEM', vPedidoID, vDescPedido, Acao, getNow, QryItemAnterior, QryItemNovo, DMMovProduto.fdtrnsMovProduto, TGlobal.GetInstance.UsuId);
    end;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMMovProduto.fdqryTB_MOV_PRODUTO_ITEM.State in [dsEdit, dsInsert]) then
      DMMovProduto.fdqryTB_MOV_PRODUTO_ITEM.Cancel;
  end;
  DMMovProduto.fdqryTB_MOV_PRODUTO_ITEM.Close;
end;

procedure CalcularValorMovProdutoItem(Acao: String);
begin
  if (Acao = 'I') or (Acao = 'A') then
  begin
    DMMovProduto.fdqryTB_MOV_PRODUTO_ITEMMVPI_VALOR_TOTAL.AsCurrency := TGlobal.GetInstance.Arredondar(DMMovProduto.fdqryTB_MOV_PRODUTO_ITEMMVPI_QUANTIDADE.AsCurrency * DMMovProduto.fdqryTB_MOV_PRODUTO_ITEMMVPI_VALOR_UNITARIO.AsCurrency, 2);
  end;
end;

procedure AbrirQueryRelMovimentoProduto(pStatus, pTipo, pDestinatario, pProduto, pQuebra: string; pDataInicial, pDataFinal: TDate);
begin
  DMMovProduto.fdqryREL_MOVIMENTACAO.Close;
  DMMovProduto.fdqryREL_MOVIMENTACAO.SQL.Clear;
  DMMovProduto.fdqryREL_MOVIMENTACAO.SQL.Add(' select                                                                    ');
  DMMovProduto.fdqryREL_MOVIMENTACAO.SQL.Add('     tb_mov_produto.mvp_id,                                                ');
  DMMovProduto.fdqryREL_MOVIMENTACAO.SQL.Add('     tb_mov_produto.mvp_tipo,                                              ');
  DMMovProduto.fdqryREL_MOVIMENTACAO.SQL.Add('     tb_mov_produto.mvp_dest_id,                                           ');
  DMMovProduto.fdqryREL_MOVIMENTACAO.SQL.Add('     tb_mov_produto.mvp_dest_nome,                                         ');
  DMMovProduto.fdqryREL_MOVIMENTACAO.SQL.Add('     case tb_mov_produto.mvp_status                                        ');
  DMMovProduto.fdqryREL_MOVIMENTACAO.SQL.Add('       when ''A'' then ''ATIVO''                                           ');
  DMMovProduto.fdqryREL_MOVIMENTACAO.SQL.Add('       when ''C'' then ''CANCELADO''                                       ');
  DMMovProduto.fdqryREL_MOVIMENTACAO.SQL.Add('     end as mvp_status,                                                    ');
  DMMovProduto.fdqryREL_MOVIMENTACAO.SQL.Add('     case tb_mov_produto.mvp_destinatario                                  ');
  DMMovProduto.fdqryREL_MOVIMENTACAO.SQL.Add('       when ''C'' then ''CLI''                                             ');
  DMMovProduto.fdqryREL_MOVIMENTACAO.SQL.Add('       when ''F'' then ''FOR''                                             ');
  DMMovProduto.fdqryREL_MOVIMENTACAO.SQL.Add('       when ''O'' then ''COM''                                             ');
  DMMovProduto.fdqryREL_MOVIMENTACAO.SQL.Add('     end as mvp_tipo_destinatario,                                         ');
  DMMovProduto.fdqryREL_MOVIMENTACAO.SQL.Add('     case tb_mov_produto_item.mvpi_tipo_mov                                ');
  DMMovProduto.fdqryREL_MOVIMENTACAO.SQL.Add('       when ''E'' then ''ENTRADA''                                         ');
  DMMovProduto.fdqryREL_MOVIMENTACAO.SQL.Add('       when ''S'' then ''SAÍDA''                                           ');
  DMMovProduto.fdqryREL_MOVIMENTACAO.SQL.Add('     end as mvpi_tipo_mov,                                                 ');
  DMMovProduto.fdqryREL_MOVIMENTACAO.SQL.Add('     tb_mov_produto_tipo.mvpt_descricao,                                   ');
  DMMovProduto.fdqryREL_MOVIMENTACAO.SQL.Add('     tb_mov_produto_item.mvpi_mov_produto,                                 ');
  DMMovProduto.fdqryREL_MOVIMENTACAO.SQL.Add('     tb_mov_produto_item.mvpi_produto,                                     ');
  DMMovProduto.fdqryREL_MOVIMENTACAO.SQL.Add('     tb_mov_produto_item.mvpi_unidade,                                     ');
  DMMovProduto.fdqryREL_MOVIMENTACAO.SQL.Add('     tb_produto.prd_descricao,                                             ');
  DMMovProduto.fdqryREL_MOVIMENTACAO.SQL.Add('     case :pTipoQuebra                                                     ');
  DMMovProduto.fdqryREL_MOVIMENTACAO.SQL.Add('       when ''0'' then tb_mov_produto_tipo.mvpt_descricao                  ');
  DMMovProduto.fdqryREL_MOVIMENTACAO.SQL.Add('       when ''1'' then tb_mov_produto.mvp_dest_nome                        ');
  DMMovProduto.fdqryREL_MOVIMENTACAO.SQL.Add('       when ''2'' then tb_produto.prd_descricao                            ');
  DMMovProduto.fdqryREL_MOVIMENTACAO.SQL.Add('     end as mvpi_quebra,                                                   ');
  DMMovProduto.fdqryREL_MOVIMENTACAO.SQL.Add('     case :pTipoQuebra                                                     ');
  DMMovProduto.fdqryREL_MOVIMENTACAO.SQL.Add('       when ''0'' then ''Tipo:''                                           ');
  DMMovProduto.fdqryREL_MOVIMENTACAO.SQL.Add('       when ''1'' then ''Destinatário:''                                   ');
  DMMovProduto.fdqryREL_MOVIMENTACAO.SQL.Add('       when ''2'' then ''Produto:''                                        ');
  DMMovProduto.fdqryREL_MOVIMENTACAO.SQL.Add('     end as mvpi_tit_quebra,                                               ');
  DMMovProduto.fdqryREL_MOVIMENTACAO.SQL.Add('     sum(coalesce(tb_mov_produto_item.mvpi_quantidade, 0)) as mvpi_quantidade,   ');
  DMMovProduto.fdqryREL_MOVIMENTACAO.SQL.Add('     sum(coalesce(tb_mov_produto_item.mvpi_valor_total, 0)) as mvpi_valor_total  ');
  DMMovProduto.fdqryREL_MOVIMENTACAO.SQL.Add(' from tb_mov_produto_item                                                        ');
  DMMovProduto.fdqryREL_MOVIMENTACAO.SQL.Add('    left outer join tb_mov_produto on (tb_mov_produto_item.mvpi_empresa = tb_mov_produto.mvp_empresa) and (tb_mov_produto_item.mvpi_mov_produto = tb_mov_produto.mvp_id) ');
  DMMovProduto.fdqryREL_MOVIMENTACAO.SQL.Add('    left outer join tb_mov_produto_tipo on (tb_mov_produto.mvp_empresa = tb_mov_produto_tipo.mvpt_empresa) and (tb_mov_produto.mvp_tipo = tb_mov_produto_tipo.mvpt_id)   ');
  DMMovProduto.fdqryREL_MOVIMENTACAO.SQL.Add('    left outer join tb_produto on (tb_mov_produto_item.mvpi_empresa = tb_produto.prd_empresa) and (tb_mov_produto_item.mvpi_produto = tb_produto.prd_id)                 ');
  DMMovProduto.fdqryREL_MOVIMENTACAO.SQL.Add(' where                                                                     ');
  DMMovProduto.fdqryREL_MOVIMENTACAO.SQL.Add('    (                                                                      ');
  DMMovProduto.fdqryREL_MOVIMENTACAO.SQL.Add('       (tb_mov_produto.mvp_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');

  //Status venda
  if (pStatus <> EmptyStr) then
    DMMovProduto.fdqryREL_MOVIMENTACAO.SQL.Add(' and (tb_mov_produto.mvp_status = ' + QuotedStr(pStatus) + ')' );

  //Tipo
  if (pTipo <> EmptyStr) then
    DMMovProduto.fdqryREL_MOVIMENTACAO.SQL.Add(' and (tb_mov_produto.mvp_tipo = ' + QuotedStr(pTipo) + ')' );

  //Destinatario
  if (pDestinatario <> EmptyStr) then
    DMMovProduto.fdqryREL_MOVIMENTACAO.SQL.Add(' and (tb_mov_produto.mvp_dest_id = ' + QuotedStr(pDestinatario) + ')' );

  //Produto
  if (pProduto <> EmptyStr) then
    DMMovProduto.fdqryREL_MOVIMENTACAO.SQL.Add(' and (tb_mov_produto_item.mvpi_produto = ' + QuotedStr(pProduto) + ')' );

  //Data Emissao
  if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial)) then
  begin
    DMMovProduto.fdqryREL_MOVIMENTACAO.SQL.Add(' and (tb_mov_produto.mvp_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );
  end;

  DMMovProduto.fdqryREL_MOVIMENTACAO.SQL.Add('    )                                                                      ');
  DMMovProduto.fdqryREL_MOVIMENTACAO.SQL.Add('                                                                           ');
  DMMovProduto.fdqryREL_MOVIMENTACAO.SQL.Add(' group by tb_mov_produto.mvp_id,                                           ');
  DMMovProduto.fdqryREL_MOVIMENTACAO.SQL.Add('          tb_mov_produto.mvp_tipo,                                         ');
  DMMovProduto.fdqryREL_MOVIMENTACAO.SQL.Add('          tb_mov_produto.mvp_dest_id,                                      ');
  DMMovProduto.fdqryREL_MOVIMENTACAO.SQL.Add('          tb_mov_produto.mvp_dest_nome,                                    ');
  DMMovProduto.fdqryREL_MOVIMENTACAO.SQL.Add('          mvp_status,                                                      ');
  DMMovProduto.fdqryREL_MOVIMENTACAO.SQL.Add('          mvp_tipo_destinatario,                                           ');
  DMMovProduto.fdqryREL_MOVIMENTACAO.SQL.Add('          mvpi_tipo_mov,                                                   ');
  DMMovProduto.fdqryREL_MOVIMENTACAO.SQL.Add('          tb_mov_produto_tipo.mvpt_descricao,                              ');
  DMMovProduto.fdqryREL_MOVIMENTACAO.SQL.Add('          tb_mov_produto_item.mvpi_mov_produto,                            ');
  DMMovProduto.fdqryREL_MOVIMENTACAO.SQL.Add('          tb_mov_produto_item.mvpi_produto,                                ');
  DMMovProduto.fdqryREL_MOVIMENTACAO.SQL.Add('          tb_mov_produto_item.mvpi_unidade,                                ');
  DMMovProduto.fdqryREL_MOVIMENTACAO.SQL.Add('          tb_produto.prd_descricao,                                        ');
  DMMovProduto.fdqryREL_MOVIMENTACAO.SQL.Add('          mvpi_quebra,                                                     ');
  DMMovProduto.fdqryREL_MOVIMENTACAO.SQL.Add('          mvpi_tit_quebra                                                  ');
  DMMovProduto.fdqryREL_MOVIMENTACAO.SQL.Add('                                                                           ');
  DMMovProduto.fdqryREL_MOVIMENTACAO.SQL.Add(' order by mvpi_quebra, tb_mov_produto.mvp_dest_nome                        ');


  DMMovProduto.fdqryREL_MOVIMENTACAO.ParamByName('pTipoQuebra').AsString := pQuebra;

  //raise Exception.Create(DMMovProduto.fdqryREL_MOVIMENTACAO.SQL.Text);

  DMMovProduto.fdqryREL_MOVIMENTACAO.Open();
end;

procedure FiltrarQueryMovimentoProduto(pStatus, pCodigo: string; pDataInicial, pDataFinal: TDate);
var
  SqlPadrao: String;
begin
  DMMovProduto.fdqryLISTA_MOV_PRODUTO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMMovProduto.fdqryLISTA_MOV_PRODUTO);
  DMMovProduto.fdqryLISTA_MOV_PRODUTO.SQL.Clear;
  DMMovProduto.fdqryLISTA_MOV_PRODUTO.SQL.Add(SqlPadrao);
  DMMovProduto.fdqryLISTA_MOV_PRODUTO.SQL.Add(' where (tb_mov_produto.mvp_empresa = :mvp_empresa)');
  DMMovProduto.fdqryLISTA_MOV_PRODUTO.ParamByName('mvp_empresa').AsInteger := TGlobal.FInstance.GetInstance.EmpId;

  //Status venda
  if (pStatus <> EmptyStr) then
    DMMovProduto.fdqryLISTA_MOV_PRODUTO.SQL.Add(' and (tb_mov_produto.mvp_status = ' + QuotedStr(pStatus) + ')' );

  //Código
  if (pCodigo <> EmptyStr) then
    DMMovProduto.fdqryLISTA_MOV_PRODUTO.SQL.Add(' and (tb_mov_produto.mvp_id = ' + QuotedStr(pCodigo) + ')' );

  //Data Emissao
  if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial)) then
    DMMovProduto.fdqryLISTA_MOV_PRODUTO.SQL.Add(' and (tb_mov_produto.mvp_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );


  DMMovProduto.fdqryLISTA_MOV_PRODUTO.Open();
end;

procedure AbrirQueryImpressaoOutrasMovimentacoes(pId: Integer);
begin
  DMMovProduto.fdqryREL_OUTRAS_MOV.Close;
  DMMovProduto.fdqryREL_OUTRAS_MOV.ParamByName('mvpi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMMovProduto.fdqryREL_OUTRAS_MOV.ParamByName('mvpi_mov_produto').AsInteger := pId;
  DMMovProduto.fdqryREL_OUTRAS_MOV.Open;
end;

//Configuração
procedure AbrirQueryConf();
begin
  // Abrir Query para manutenção das configurações de impressão.
  DMMovProduto.fdqryTB_MOV_PROD_CONF.Close;
  DMMovProduto.fdqryTB_MOV_PROD_CONF.ParamByName('mvpc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMMovProduto.fdqryTB_MOV_PROD_CONF.Open;
end;

procedure IniciarCadastroConf();
begin
  // Abrir Query Configuração
  UClassMovimentoProduto.AbrirQueryConf;
  // Se não encontrar registro inclui um registro de configuração
  if (DMMovProduto.fdqryTB_MOV_PROD_CONF.RecordCount = 0) then
  begin
    vAcaoConf := 'I';
    DMMovProduto.fdqryTB_MOV_PROD_CONF.Insert;
    DMMovProduto.fdqryTB_MOV_PROD_CONFMVPC_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
  end
  else // Se encontrar coloca em edição
  begin
    DMMovProduto.fdqryTB_MOV_PROD_CONF.Edit;
    vAcaoConf := 'A';
    // Copiar Query para Auditar
    QryAnteriorConf := TFDQuery.Create(nil);
    QryAnteriorConf.Connection := DMBase.fdconBase;
    QryAnteriorConf.Transaction := DMMovProduto.fdtrnsMovProduto;
    QryAnteriorConf.Close;
    QryAnteriorConf.SQL.Clear;
    QryAnteriorConf.SQL.Text := DMMovProduto.fdqryTB_MOV_PROD_CONF.SQL.Text;
    QryAnteriorConf.ParamByName('mvpc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnteriorConf.Open;
  end;
end;

procedure FinalizarCadastroConf(Botao: string);
begin
  if (Botao = 'CON') then
  begin
    // Gravar Auditoria
    QryNovoConf := DMMovProduto.fdqryTB_MOV_PROD_CONF;
    UClassAuditoria.AuditarQuery('TB_MOV_PROD_CONF',
                                 'MOV OUTRAS PROD',
                                 DMMovProduto.fdqryTB_MOV_PROD_CONFMVPC_EMPRESA.AsString,
                                 'CONFIGURACAO OUTRAS MOV',
                                 vAcaoConf,
                                 getNow,
                                 QryAnteriorConf,
                                 QryNovoConf,
                                 DMMovProduto.fdtrnsMovProduto,
                                 TGlobal.GetInstance.UsuId);
    // Gravar configuração
    if (DMMovProduto.fdqryTB_MOV_PROD_CONF.State in [dsEdit, dsInsert]) then
    DMMovProduto.fdqryTB_MOV_PROD_CONF.Post;
    // Comitar e fechar Transação
    if (DMMovProduto.fdtrnsMovProduto.Active) then
      DMMovProduto.fdtrnsMovProduto.Commit;
  end
  else
  if (Botao = 'CAN') then
  begin
    if (DMMovProduto.fdqryTB_MOV_PROD_CONF.State in [dsEdit]) then
      DMMovProduto.fdqryTB_MOV_PROD_CONF.Cancel;
    if (DMMovProduto.fdtrnsMovProduto.Active) then
      DMMovProduto.fdtrnsMovProduto.Rollback;
  end;
  DMMovProduto.fdqryTB_MOV_PROD_CONF.Close;
  UClassAuditoria.FecharQueryAuditoriaRegistro;
end;

end.
