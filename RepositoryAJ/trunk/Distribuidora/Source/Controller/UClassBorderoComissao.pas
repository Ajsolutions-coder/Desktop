unit UClassBorderoComissao;

interface

uses UClassGlobal, UDMBorderoComissao, System.SysUtils, DB, FireDAC.Comp.Client, UDMBase,
  UClassAuditoria, UClassPedidoVenda, UDMPedidoVenda, UClassPagamento, Vcl.Forms;

  procedure AbrirQueryLista;
  procedure FecharQueryLista();
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure AbrirQuery(pAbertura: TParametro);
  procedure FecharQuery;
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure FiltrarQueryBorderoComissao(pBordero, pConta, pAgencia, pBanco, pNumeroChequeRecebido, pStatus :string; pDataInicial, pDataFinal: TDate);
  procedure CalcularTotaisPedidos();
  procedure CalcularTotaisDevolucao();
  procedure CalcularPercDesconto(Acao: string);
  procedure CalcularPercAcrescimo(Acao: string);
  procedure CalcularValorBordero(Acao: string);
  procedure GerarPagamento(pFornecedor: Integer);

  procedure AbrirListaPedidosVenda(pVendedor: Integer; pDataInicial, pDataFinal: TDate; pTipo: string);
  procedure AbrirListaDevolucoes(pVendedor: Integer; pDataInicial, pDataFinal: TDate);
  procedure SelecionasPedidos(pSel: String);
  procedure AlterarDespFretePedido(pPedido: Integer; pFrete: Currency);
  procedure AlterarComissaoPedido(pPedido: Integer; pComissao: Currency);
  procedure AlterarComissaoPedidosSelecionados(pComissao: Currency);

implementation

procedure AbrirQueryLista;
begin
  DMBorderoComissao.fdqryLISTA_BORDERO_COMISSAO.Close;
  DMBorderoComissao.fdqryLISTA_BORDERO_COMISSAO.ParamByName('bdc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBorderoComissao.fdqryLISTA_BORDERO_COMISSAO.Open;
end;

procedure FecharQueryLista;
begin
  DMBorderoComissao.fdqryLISTA_BORDERO_COMISSAO.Close;
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMBorderoComissao.fdqryTB_BORDERO_COMISSAO.Close;
  DMBorderoComissao.fdqryTB_BORDERO_COMISSAO.ParamByName('bdc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBorderoComissao.fdqryTB_BORDERO_COMISSAO.ParamByName('bdc_id').AsInteger := pAbertura.pInteger01;
  DMBorderoComissao.fdqryTB_BORDERO_COMISSAO.Open;
end;

procedure FecharQuery;
begin
  DMBorderoComissao.fdqryLISTA_PEDIDO_VENDA.Close;
  DMBorderoComissao.fdqryTB_BORDERO_COMISSAO.Close;
end;

procedure FiltrarQueryBorderoComissao(pBordero, pConta, pAgencia, pBanco, pNumeroChequeRecebido, pStatus :string; pDataInicial, pDataFinal: TDate);
var
  SqlPadrao: String;
begin
  DMBorderoComissao.fdqryLISTA_BORDERO_COMISSAO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMBorderoComissao.fdqryLISTA_BORDERO_COMISSAO);
  DMBorderoComissao.fdqryLISTA_BORDERO_COMISSAO.SQL.Clear;
  DMBorderoComissao.fdqryLISTA_BORDERO_COMISSAO.SQL.Add(SqlPadrao);
  DMBorderoComissao.fdqryLISTA_BORDERO_COMISSAO.SQL.Add(' where ( tb_bordero_deposito.bdd_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');

  if (pBordero <> EmptyStr) then
    DMBorderoComissao.fdqryLISTA_BORDERO_COMISSAO.SQL.Add(' and ( tb_bordero_deposito.bdd_id = ' + pBordero + ')' );

  if (pConta <> EmptyStr) then
  begin
    DMBorderoComissao.fdqryLISTA_BORDERO_COMISSAO.SQL.Add(' and ( tb_bordero_deposito.bdd_conta = ' + QuotedStr(pConta) + ')' );
    DMBorderoComissao.fdqryLISTA_BORDERO_COMISSAO.SQL.Add(' and ( tb_bordero_deposito.bdd_banco_agencia = ' + QuotedStr(pAgencia) + ')' );
    DMBorderoComissao.fdqryLISTA_BORDERO_COMISSAO.SQL.Add(' and ( tb_bordero_deposito.bdd_banco = ' + QuotedStr(pBanco) + ')' );
  end;

  if (pStatus <> 'TODOS') then
    DMBorderoComissao.fdqryLISTA_BORDERO_COMISSAO.SQL.Add(' and ( tb_bordero_deposito.bdd_status = ''' + pStatus + ''')' );

  if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial)) then
    DMBorderoComissao.fdqryLISTA_BORDERO_COMISSAO.SQL.Add(' and ( tb_bordero_deposito.bdd_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );


  if (pNumeroChequeRecebido <> EmptyStr) then
  begin
    DMBorderoComissao.fdqryLISTA_BORDERO_COMISSAO.SQL.Add(' and (tb_bordero_deposito.bdd_id in (select distinct(tb_bordero_deposito_cheque.bddc_bordero_deposito) ');
    DMBorderoComissao.fdqryLISTA_BORDERO_COMISSAO.SQL.Add(' from tb_bordero_deposito_cheque ');
    DMBorderoComissao.fdqryLISTA_BORDERO_COMISSAO.SQL.Add(' left outer join tb_cheque_recebido on');
    DMBorderoComissao.fdqryLISTA_BORDERO_COMISSAO.SQL.Add('  (tb_bordero_deposito_cheque.bddc_cheque_recebido = tb_cheque_recebido.chr_id) ');
    DMBorderoComissao.fdqryLISTA_BORDERO_COMISSAO.SQL.Add('  and (tb_bordero_deposito_cheque.bddc_empresa = tb_cheque_recebido.chr_empresa) ');
    DMBorderoComissao.fdqryLISTA_BORDERO_COMISSAO.SQL.Add(' where (tb_cheque_recebido.chr_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ') ');
    DMBorderoComissao.fdqryLISTA_BORDERO_COMISSAO.SQL.Add('  and (tb_cheque_recebido.chr_numero_cheque = '''+ pNumeroChequeRecebido +'''))) ');
  end;

  DMBorderoComissao.fdqryLISTA_BORDERO_COMISSAO.SQL.Add(' order by tb_bordero_deposito.bdd_id desc');
  DMBorderoComissao.fdqryLISTA_BORDERO_COMISSAO.Open();

end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  mensagem: string;
  vBorderoID, vBorderoDesc: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vBorderoID   := DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_ID.AsString;
    vBorderoDesc := 'BORDERO: ' + DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_ID.AsString;
    if (Acao = 'I') or (Acao = 'A')then
    begin
      // Calcular totais Bordero
      UClassBorderoComissao.CalcularValorBordero(Acao);

      if (DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_PAGAMENTO.AsInteger > 0) then
        DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_STATUS.AsString := 'F';

      // Gravar Bordero Deposito
      if (DMBorderoComissao.fdqryTB_BORDERO_COMISSAO.State in [dsEdit, dsInsert]) then
        DMBorderoComissao.fdqryTB_BORDERO_COMISSAO.Post;
    end
    else
    if (Acao = 'V') then
    begin
      if (DMBorderoComissao.fdqryTB_BORDERO_COMISSAO.State in [dsEdit, dsInsert]) then
        DMBorderoComissao.fdqryTB_BORDERO_COMISSAO.Post;
    end
    else
    if (Acao = 'E') then
    begin
      UClassPagamento.ExcluirPagamentosGerados('BD.COMISSAO', DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_ID.AsInteger, DMBorderoComissao.fdtrnsBorderoComissao);
      DMBorderoComissao.fdqryTB_BORDERO_COMISSAO.Delete;
    end
    else
    if (Acao = 'C') then
    begin
      DMBorderoComissao.fdqryTB_BORDERO_COMISSAO.Edit;
      UClassPagamento.CancelarPagamentoCriado('BD.COMISSAO', DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_ID.AsInteger, DMBorderoComissao.fdtrnsBorderoComissao);
      DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_STATUS.AsString := 'C';
      DMBorderoComissao.fdqryTB_BORDERO_COMISSAO.Post;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      UClassAuditoria.AuditarQuery('TB_BORDERO_COMISSAO', 'BODERÔ DE COMISSÃO', vBorderoID, vBorderoDesc, Acao, getNow, Nil, Nil, DMBorderoComissao.fdtrnsBorderoComissao, TGlobal.GetInstance.UsuId);
    end;
    // Comitar e fechar Transação
    if (DMBorderoComissao.fdtrnsBorderoComissao.Active) then
      DMBorderoComissao.fdtrnsBorderoComissao.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (Acao = 'I') then
    begin
      if (not(DMBorderoComissao.fdqryTB_BORDERO_COMISSAO.Active)) then
        Exit;
      // Excluir Usuairio
      DMBorderoComissao.fdqryTB_BORDERO_COMISSAO.Delete;
      if (DMBorderoComissao.fdtrnsBorderoComissao.Active) then
        DMBorderoComissao.fdtrnsBorderoComissao.Commit;
    end
    else
    begin
      if (DMBorderoComissao.fdqryTB_BORDERO_COMISSAO.State in [dsEdit]) then
        DMBorderoComissao.fdqryTB_BORDERO_COMISSAO.Cancel;
      if (DMBorderoComissao.fdtrnsBorderoComissao.Active) then
        DMBorderoComissao.fdtrnsBorderoComissao.Rollback;
    end;
  end;
  // Fechar Query Manutenção Pagamento
  UClassBorderoComissao.FecharQuery;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
//  DMBorderoComissao.fdtrnsBorderoComissao.StartTransaction;
  DMBorderoComissao.fdqryTB_BORDERO_COMISSAO.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMBorderoComissao.fdqryTB_BORDERO_COMISSAO.Insert;

    // 3 - Buscar o ultimo sequencial
    DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_BORDERO_COMISSAO');

    // 4 - Preecher os campos chave
    DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_STATUS.AsString := 'A';
    DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_TIPO.AsString := 'F';
    DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_DT_LANCAMENTO.AsDateTime := getNow;
    DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_DT_EMISSAO.AsDateTime :=getDate;

    // 5 - Aplicar um commit não cíclico
    DMBorderoComissao.fdqryTB_BORDERO_COMISSAO.Post;
    if (DMBorderoComissao.fdtrnsBorderoComissao.Active) then
      DMBorderoComissao.fdtrnsBorderoComissao.CommitRetaining;

    // 6 - Colocar o dataset em modo de edição
    DMBorderoComissao.fdqryTB_BORDERO_COMISSAO.Edit;

  end;
  if (Acao = 'A') or (Acao = 'D') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMBorderoComissao.fdqryTB_BORDERO_COMISSAO.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C')  then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

procedure CalcularTotaisPedidos();
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBorderoComissao.fdtrnsBorderoComissao ;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                                                                                      ');
    Query.SQL.Add('   coalesce(sum(tb_pedido_venda.pev_valor_total), 0) as valor_total,                                                         ');
    Query.SQL.Add('   coalesce(sum(tb_pedido_venda.pev_saldo_flex), 0) as saldo_flex,                                                           ');
    Query.SQL.Add('   coalesce(sum(tb_pedido_venda.pev_valor_desp_frete), 0) as desp_frete,                                                     ');
    Query.SQL.Add('   coalesce(sum(tb_pedido_venda.pev_valor_comissao), 0) as valor_comissao,                                                   ');
    Query.SQL.Add('   coalesce(sum((tb_pedido_venda.pev_valor_total - coalesce(tb_pedido_venda.pev_desp_acessoria, 0))) ,0) as pev_valor_geral  ');
    Query.SQL.Add(' from tb_pedido_venda                                                             ');
    Query.SQL.Add(' where                                                                            ');
    Query.SQL.Add('       (tb_pedido_venda.pev_empresa = :pev_empresa)                               ');
    Query.SQL.Add('    and                                                                           ');
    Query.SQL.Add('       (tb_pedido_venda.pev_status = ''F'')                                       ');
    Query.SQL.Add('    and                                                                           ');
    Query.SQL.Add('       (tb_pedido_venda.pev_vendedor = :pev_vendedor)                             ');

//    Query.SQL.Add('    and                                                                           ');
//    Query.SQL.Add('       (tb_pedido_venda.pev_dt_faturamento between :data_inicial and :data_final) ');

    if (DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_TIPO.AsString = 'F') then
    begin
      Query.SQL.Add('    and                                                                              ');
      Query.SQL.Add('       (tb_pedido_venda.pev_dt_faturamento between :data_inicial and :data_final)    ');
    end
    else
    begin
      Query.SQL.Add('   and                                                                               ');
      Query.SQL.Add('      (exists (select tb_recebimento_item.rit_valor                                  ');
      Query.SQL.Add('               from tb_recebimento_item                                              ');
      Query.SQL.Add('                  left outer join tb_recebimento on (tb_recebimento_item.rit_empresa = tb_recebimento.rec_empresa) and (tb_recebimento_item.rit_recebimento = tb_recebimento.rec_id) ');
      Query.SQL.Add('               where                                                                 ');
      Query.SQL.Add('                  (tb_recebimento_item.rit_empresa = tb_pedido_venda.pev_empresa)    ');
      Query.SQL.Add('                and                                                                  ');
      Query.SQL.Add('                  (tb_recebimento_item.rit_dt_acao between :data_inicial and :data_final)    ');
      Query.SQL.Add('                and                                                                  ');
      Query.SQL.Add('                  (tb_recebimento_item.rit_acao = ''RC'')                            ');
      Query.SQL.Add('                and                                                                  ');
      Query.SQL.Add('                  (tb_recebimento_item.rit_especie_moeda <> ''RS'')                  ');
      Query.SQL.Add('                and                                                                  ');
      Query.SQL.Add('                  (tb_recebimento.rec_origem = ''VENDA'')                            ');
      Query.SQL.Add('                and                                                                  ');
      Query.SQL.Add('                   (tb_recebimento.rec_id_origem = tb_pedido_venda.pev_id)))         ');
    end;

    Query.ParamByName('pev_empresa').AsInteger  := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pev_vendedor').AsInteger := DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_VENDEDOR.AsInteger;
    Query.ParamByName('data_inicial').AsDate    := DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_DT_INICIAL.AsDateTime;
    Query.ParamByName('data_final').AsDate      := DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_DT_FINAL.AsDateTime;
    Query.Open;

    DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_TOTAL_VENDAS.AsCurrency      := Query.FieldByName('pev_valor_geral').AsCurrency;
    DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_SALDO_FLEX_VENDAS.AsCurrency := Query.FieldByName('saldo_flex').AsCurrency;
    DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_COMISSAO_VENDAS.AsCurrency   := Query.FieldByName('valor_comissao').AsCurrency;
    DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_DESP_FRETE.AsCurrency        := Query.FieldByName('desp_frete').AsCurrency;

    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure CalcularTotaisDevolucao();
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBorderoComissao.fdtrnsBorderoComissao ;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                                    ');
    Query.SQL.Add('   coalesce(sum(tb_devolucao.dev_total_devolucao), 0) as valor_total,      ');
    Query.SQL.Add('   coalesce(sum(tb_devolucao.dev_saldo_flex), 0) as saldo_flex,            ');
    Query.SQL.Add('   coalesce(sum(tb_devolucao.dev_valor_comissao), 0) as valor_comissao     ');
    Query.SQL.Add(' from tb_devolucao                                                         ');
    Query.SQL.Add(' where                                                                     ');
    Query.SQL.Add('       (tb_devolucao.dev_empresa = :dev_empresa)                           ');
    Query.SQL.Add('    and                                                                    ');
    Query.SQL.Add('       (tb_devolucao.dev_status = ''N'')                                   ');
    Query.SQL.Add('    and                                                                    ');
    Query.SQL.Add('       (tb_devolucao.dev_vendedor = :dev_vendedor)                         ');
    Query.SQL.Add('    and                                                                    ');
    Query.SQL.Add('       (tb_devolucao.dev_dt_emissao between :data_inicial and :data_final) ');

    Query.ParamByName('dev_empresa').AsInteger  := TGlobal.GetInstance.EmpId;
    Query.ParamByName('dev_vendedor').AsInteger := DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_VENDEDOR.AsInteger;
    Query.ParamByName('data_inicial').AsDate    := DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_DT_INICIAL.AsDateTime;
    Query.ParamByName('data_final').AsDate      := DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_DT_FINAL.AsDateTime;
    Query.Open;

    DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_TOTAL_DEVOLUCAO.AsCurrency := Query.FieldByName('valor_total').AsCurrency;
    DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_SALDO_FLEX_DEV.AsCurrency := Query.FieldByName('saldo_flex').AsCurrency;
    DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_COMISSAO_DEV.AsCurrency := Query.FieldByName('valor_comissao').AsCurrency;

    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure CalcularPercDesconto(Acao: string);
begin
  if (DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_VALOR_COMISSAO.AsCurrency > 0) then
    DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_DESCONTO.AsCurrency := (DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_VALOR_DESCONTO.AsCurrency * 100
                                                                                   / DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_VALOR_COMISSAO.AsCurrency)
  else
    DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_DESCONTO.AsCurrency := 0;

  UClassBorderoComissao.CalcularValorBordero(Acao);
end;

procedure CalcularPercAcrescimo(Acao: string);
begin
  if (DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_VALOR_COMISSAO.AsCurrency > 0) then
    DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_ACRESCIMO.AsCurrency := (DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_VALOR_ACRESCIMO.AsCurrency * 100
                                                                                   / DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_VALOR_COMISSAO.AsCurrency)
  else
    DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_ACRESCIMO.AsCurrency := 0;

  UClassBorderoComissao.CalcularValorBordero(Acao);
end;

procedure CalcularValorBordero(Acao: string);
begin
  if (Acao = 'I') or (Acao = 'A') then
  begin
    CalcularTotaisPedidos;
    CalcularTotaisDevolucao;

    DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_BC_COMISSAO.AsCurrency := DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_TOTAL_VENDAS.AsCurrency - DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_TOTAL_DEVOLUCAO.AsCurrency - DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_DESP_FRETE.AsCurrency;
    DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_VALOR_COMISSAO.AsCurrency := DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_COMISSAO_VENDAS.AsCurrency - DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_COMISSAO_DEV.AsCurrency;
    if (DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_BC_COMISSAO.AsCurrency > 0) then
      DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_COMISSAO.AsCurrency := TGlobal.GetInstance.Arredondar((DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_VALOR_COMISSAO.AsCurrency * 100 / DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_BC_COMISSAO.AsCurrency), 2)
    else
      DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_COMISSAO.AsCurrency := 0;

    DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_SALDO_FLEX.AsCurrency := DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_SALDO_FLEX_VENDAS.AsCurrency - DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_SALDO_FLEX_DEV.AsCurrency;
    DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_SALDO_FLEX_COMISSAO.AsCurrency := TGlobal.GetInstance.Arredondar((DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_SALDO_FLEX.AsCurrency
                                                                                   * DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_PERC_SALDO_FLEX.AsCurrency / 100), 2);
    DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_VALOR_ACRESCIMO.AsCurrency := TGlobal.GetInstance.Arredondar((DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_VALOR_COMISSAO.AsCurrency
                                                                                   * DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_ACRESCIMO.AsCurrency / 100), 2);
    DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_VALOR_DESCONTO.AsCurrency := TGlobal.GetInstance.Arredondar((DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_VALOR_COMISSAO.AsCurrency
                                                                                   * DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_DESCONTO.AsCurrency / 100), 2);

    DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_TOTAL_COMISSAO.AsCurrency := TGlobal.GetInstance.Arredondar((DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_VALOR_COMISSAO.AsCurrency
                                                                                                             - DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_VALOR_DESCONTO.AsCurrency
                                                                                                             + DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_VALOR_ACRESCIMO.AsCurrency
                                                                                                             + DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_SALDO_FLEX_COMISSAO.AsCurrency) , 2);
  end;
end;

procedure GerarPagamento(pFornecedor: Integer);
var
  ObjPagamento: TPagamento;
begin
  UClassPagamento.ExcluirPagamentosGerados('BD.COMISSAO', DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_ID.AsInteger, DMBorderoComissao.fdtrnsBorderoComissao);
  ObjPagamento := TPagamento.Create;
  try
    ObjPagamento.PagTipo := 'DP';
    ObjPagamento.PagStatus := 'AB';
    ObjPagamento.PagFornecedor := pFornecedor;
    ObjPagamento.PagDtEmissao := getDate;
    ObjPagamento.PagDtVencimento := getDate;
    ObjPagamento.PagDtLancamento := getNow;
    ObjPagamento.PagDocumento := 'COMISSAO' + DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_ID.AsString;
    ObjPagamento.PagValor := DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_TOTAL_COMISSAO.AsCurrency;
    ObjPagamento.PagValorDesconto := 0;
    ObjPagamento.PagValorAcrescimo := 0;
    ObjPagamento.PagUsuario := TGlobal.GetInstance.UsuId;
    ObjPagamento.PagAberto := 'S';
    ObjPagamento.PagObservacao := 'INCLUSÃO DE DEBITO PELO BORDERO DE COMISSÃO: ' + DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_ID.AsString + ' ' + DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_DESCRICAO.AsString;
    ObjPagamento.PagOrigem := 'BD.COMISSAO';
    ObjPagamento.PagIdOrigem := DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_ID.AsInteger;
    DMBorderoComissao.fdqryTB_BORDERO_COMISSAOBDC_PAGAMENTO.AsInteger := UClassPagamento.IncluirPagamento(ObjPagamento, DMBorderoComissao.fdtrnsBorderoComissao);
  finally
    FreeAndNil(ObjPagamento);
  end;
end;

procedure AbrirListaPedidosVenda(pVendedor: Integer; pDataInicial, pDataFinal: TDate; pTipo: string);
var
  SqlPadrao: String;
begin
  DMBorderoComissao.fdqryLISTA_PEDIDO_VENDA.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMBorderoComissao.fdqryLISTA_PEDIDO_VENDA);
  DMBorderoComissao.fdqryLISTA_PEDIDO_VENDA.SQL.Clear;
  DMBorderoComissao.fdqryLISTA_PEDIDO_VENDA.SQL.Add(SqlPadrao);

  DMBorderoComissao.fdqryLISTA_PEDIDO_VENDA.SQL.Add(' where                                                                               ');
  DMBorderoComissao.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    (                                                                                ');
  DMBorderoComissao.fdqryLISTA_PEDIDO_VENDA.SQL.Add('       (tb_pedido_venda.pev_empresa = :pev_empresa)                                  ');
  DMBorderoComissao.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    and                                                                              ');
  DMBorderoComissao.fdqryLISTA_PEDIDO_VENDA.SQL.Add('       (tb_pedido_venda.pev_status = ''F'')                                          ');
  DMBorderoComissao.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    and                                                                              ');
  DMBorderoComissao.fdqryLISTA_PEDIDO_VENDA.SQL.Add('       (tb_pedido_venda.pev_vendedor = :pev_vendedor)                                ');

  if (pTipo = 'F') then
  begin
    DMBorderoComissao.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    and                                                                              ');
    DMBorderoComissao.fdqryLISTA_PEDIDO_VENDA.SQL.Add('       (tb_pedido_venda.pev_dt_faturamento between :data_inicial and :data_final)    ');
  end
  else
  begin
    DMBorderoComissao.fdqryLISTA_PEDIDO_VENDA.SQL.Add('   and                                                                               ');
    DMBorderoComissao.fdqryLISTA_PEDIDO_VENDA.SQL.Add('      (exists (select tb_recebimento_item.rit_valor                                  ');
    DMBorderoComissao.fdqryLISTA_PEDIDO_VENDA.SQL.Add('               from tb_recebimento_item                                              ');
    DMBorderoComissao.fdqryLISTA_PEDIDO_VENDA.SQL.Add('                  left outer join tb_recebimento on (tb_recebimento_item.rit_empresa = tb_recebimento.rec_empresa) and (tb_recebimento_item.rit_recebimento = tb_recebimento.rec_id) ');
    DMBorderoComissao.fdqryLISTA_PEDIDO_VENDA.SQL.Add('               where                                                                 ');
    DMBorderoComissao.fdqryLISTA_PEDIDO_VENDA.SQL.Add('                  (tb_recebimento_item.rit_empresa = tb_pedido_venda.pev_empresa)    ');
    DMBorderoComissao.fdqryLISTA_PEDIDO_VENDA.SQL.Add('                and                                                                  ');
    DMBorderoComissao.fdqryLISTA_PEDIDO_VENDA.SQL.Add('                  (tb_recebimento_item.rit_dt_acao between :data_inicial and :data_final)    ');
    DMBorderoComissao.fdqryLISTA_PEDIDO_VENDA.SQL.Add('                and                                                                  ');
    DMBorderoComissao.fdqryLISTA_PEDIDO_VENDA.SQL.Add('                  (tb_recebimento_item.rit_acao = ''RC'')                            ');
    DMBorderoComissao.fdqryLISTA_PEDIDO_VENDA.SQL.Add('                and                                                                  ');
    DMBorderoComissao.fdqryLISTA_PEDIDO_VENDA.SQL.Add('                  (tb_recebimento_item.rit_especie_moeda <> ''RS'')                  ');
    DMBorderoComissao.fdqryLISTA_PEDIDO_VENDA.SQL.Add('                and                                                                  ');
    DMBorderoComissao.fdqryLISTA_PEDIDO_VENDA.SQL.Add('                  (tb_recebimento.rec_origem = ''VENDA'')                            ');
    DMBorderoComissao.fdqryLISTA_PEDIDO_VENDA.SQL.Add('                and                                                                  ');
    DMBorderoComissao.fdqryLISTA_PEDIDO_VENDA.SQL.Add('                   (tb_recebimento.rec_id_origem = tb_pedido_venda.pev_id)))         ');
  end;

  DMBorderoComissao.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    )                                                                                ');
  DMBorderoComissao.fdqryLISTA_PEDIDO_VENDA.SQL.Add(' order by tb_pedido_venda.pev_id desc                                                ');

  DMBorderoComissao.fdqryLISTA_PEDIDO_VENDA.ParamByName('pev_empresa').AsInteger  := TGlobal.GetInstance.EmpId;
  DMBorderoComissao.fdqryLISTA_PEDIDO_VENDA.ParamByName('pev_vendedor').AsInteger := pVendedor;
  DMBorderoComissao.fdqryLISTA_PEDIDO_VENDA.ParamByName('data_inicial').AsDate    := pDataInicial;
  DMBorderoComissao.fdqryLISTA_PEDIDO_VENDA.ParamByName('data_final').AsDate      := pDataFinal;

//  DMBorderoComissao.fdqryLISTA_PEDIDO_VENDA.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqlborrec.txt');

  DMBorderoComissao.fdqryLISTA_PEDIDO_VENDA.Open;
end;

procedure AbrirListaDevolucoes(pVendedor: Integer; pDataInicial, pDataFinal: TDate);
begin
  DMBorderoComissao.fdqryLISTA_DEVOLUCAO.Close;
  DMBorderoComissao.fdqryLISTA_DEVOLUCAO.ParamByName('dev_empresa').AsInteger  := TGlobal.GetInstance.EmpId;
  DMBorderoComissao.fdqryLISTA_DEVOLUCAO.ParamByName('dev_vendedor').AsInteger := pVendedor;
  DMBorderoComissao.fdqryLISTA_DEVOLUCAO.ParamByName('data_inicial').AsDate    := pDataInicial;
  DMBorderoComissao.fdqryLISTA_DEVOLUCAO.ParamByName('data_final').AsDate      := pDataFinal;
  DMBorderoComissao.fdqryLISTA_DEVOLUCAO.Open;
end;

procedure SelecionasPedidos(pSel: String);
var
  vRegistro: Integer;
begin
  vRegistro := DMBorderoComissao.fdqryLISTA_PEDIDO_VENDAPEV_ID.AsInteger;
  DMBorderoComissao.fdqryLISTA_PEDIDO_VENDA.DisableControls;
  try
    DMBorderoComissao.fdqryLISTA_PEDIDO_VENDA.First;
    while not(DMBorderoComissao.fdqryLISTA_PEDIDO_VENDA.EOF) do
    begin
      if (DMBorderoComissao.fdqryLISTA_PEDIDO_VENDAPEV_SELECIONADO.AsString <> pSel) then
      begin
        DMBorderoComissao.fdqryLISTA_PEDIDO_VENDA.Edit;
        DMBorderoComissao.fdqryLISTA_PEDIDO_VENDAPEV_SELECIONADO.AsString := pSel;
      end;
      DMBorderoComissao.fdqryLISTA_PEDIDO_VENDA.Next;
    end;
  finally
    if (vRegistro > 0) then
      DMBorderoComissao.fdqryLISTA_PEDIDO_VENDA.Locate('pev_id', vRegistro, []);
    DMBorderoComissao.fdqryLISTA_PEDIDO_VENDA.EnableControls;
  end;
end;

procedure AlterarDespFretePedido(pPedido: Integer; pFrete: Currency);
var
  vAbertura: TParametro;
begin
  vAbertura.pInteger01 := pPedido;
  try
    UClassPedidoVenda.IniciarCadastro('A', vAbertura);
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DESPESAS_FRETE.AsCurrency := pFrete;
    UClassPedidoVenda.FinalizarCadastro('CON', 'A');
  except
    on E : Exception do
    begin
      UClassPedidoVenda.FinalizarCadastro('CAN', 'A');
      raise Exception.Create(E.Message);
    end;
  end;
end;

procedure AlterarComissaoPedido(pPedido: Integer; pComissao: Currency);
var
  vAbertura: TParametro;
begin
  vAbertura.pInteger01 := pPedido;
  try
    UClassPedidoVenda.IniciarCadastro('A', vAbertura);
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_COMISSAO.AsCurrency := pComissao;
    UClassPedidoVenda.RecalcularComissao(pComissao);
    UClassPedidoVenda.FinalizarCadastro('CON', 'A');
  except
    on E : Exception do
    begin
      UClassPedidoVenda.FinalizarCadastro('CAN', 'A');
      raise Exception.Create(E.Message);
    end;
  end;
end;

procedure AlterarComissaoPedidosSelecionados(pComissao: Currency);
var
  vRegistro: Integer;
  vFiltro: String;
begin
  vRegistro := DMBorderoComissao.fdqryLISTA_PEDIDO_VENDAPEV_ID.AsInteger;
  vFiltro := DMBorderoComissao.fdqryLISTA_PEDIDO_VENDA.Filter;
  DMBorderoComissao.fdqryLISTA_PEDIDO_VENDA.DisableControls;
  try
    DMBorderoComissao.fdqryLISTA_PEDIDO_VENDA.Filtered := False;
    DMBorderoComissao.fdqryLISTA_PEDIDO_VENDA.Filter := 'pev_selecionado = ''S''';
    DMBorderoComissao.fdqryLISTA_PEDIDO_VENDA.Filtered := True;
    DMBorderoComissao.fdqryLISTA_PEDIDO_VENDA.First;
    while not(DMBorderoComissao.fdqryLISTA_PEDIDO_VENDA.EOF) do
    begin
      UclassBorderoComissao.AlterarComissaoPedido(DMBorderoComissao.fdqryLISTA_PEDIDO_VENDAPEV_ID.AsInteger, pComissao);
      DMBorderoComissao.fdqryLISTA_PEDIDO_VENDA.Next;
    end;
  finally
    DMBorderoComissao.fdqryLISTA_PEDIDO_VENDA.Filtered := False;
    DMBorderoComissao.fdqryLISTA_PEDIDO_VENDA.Refresh;
    if (vRegistro > 0) then
      DMBorderoComissao.fdqryLISTA_PEDIDO_VENDA.Locate('pev_id', vRegistro, []);
    DMBorderoComissao.fdqryLISTA_PEDIDO_VENDA.EnableControls;
    DMBorderoComissao.fdqryLISTA_PEDIDO_VENDA.Filter := vFiltro;
    if (vFiltro <> EmptyStr) then
      DMBorderoComissao.fdqryLISTA_PEDIDO_VENDA.Filtered := True;
  end;
end;

end.
