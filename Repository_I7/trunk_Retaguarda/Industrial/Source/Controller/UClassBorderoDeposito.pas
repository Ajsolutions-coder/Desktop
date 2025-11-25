unit UClassBorderoDeposito;

interface

uses UClassGlobal, UDMBorderoDeposito, System.SysUtils, DB, FireDAC.Comp.Client, UDMBase,
  UClassPlanoContas, UDMPlanoContas;

  procedure AbrirQueryLista;
  procedure FecharQueryLista();
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  procedure FiltrarQueryBorderoDeposito(pBordero, pConta, pAgencia, pBanco, pNumeroChequeRecebido, pStatus :string; pDataInicial, pDataFinal: TDate);
  procedure CalcularValorBordero(Acao: string);
  procedure CalcularValorDesconto();
  procedure CalcularPercDesconto();
  procedure AlterarChequesDescontados();
  procedure BaixarChequesRecebidos();

  // Lançar Plano Contas
  procedure MovimentarConta(pHistorico: String; pContaDebito, pContaCredito: Integer; pValor: Currency);
  procedure LancarMovimentacaoPlanoContas();

  // Movimentações Cheques
  procedure LancarMovimentacaoContaBancaria();
  procedure LancarMovimentacaoCaixaDeposito();
  procedure LancarMovimentacaoCaixa();

  // Movimentações Dinheiro
  procedure LancarMovDinheiroContaBancaria();
  procedure LancarMovDinheiroCaixaDeposito();
  procedure LancarMovDinheiroCaixa();

  procedure LancarDescontoBanco();

  // Itens
  procedure AbrirQueryItens(pAberturaItem: TParametro);
  procedure FecharQueryItens();
  procedure FecharQueryItensCMC7();
  procedure IncluirBorderoDepositoItem();
  procedure IncluirBorderoDepositoItemCMC7();
  function SequencialBorderoDepositoItem(pBorderoPagamento: Integer): Integer;
  procedure ExcluirBorderoDepositoItem(pBorderoDeposito: integer);
  function VerificarExisteChequeBordero(pBordero, pCheque: Integer): Boolean;

  // Cancelar Bordero Deposito
  function PodeCancelarBordero(var msg: string): Boolean;
  procedure CancelarBordero();
  procedure CancelarBaixaChequesRecebidos();
  function ExisteMovimentacaoChequeRecebidoSelecionado(var msg: string): Boolean;
  function ExisteFechamentoMovCaixa(var msg: string): Boolean;

  // Relatorio
  procedure AbrirQueryRelatorioBorderoDeposito(pCodigo: Integer);
  procedure FecharQueryRelatorioBorderoDeposito;

implementation

uses UDMChequeRecebido, UClassChequeRecebido, UClassContaBancaria,
  UClassAuditoria, UClassMovimentoCaixa, UClassCaixa, UClassMovimentoConta;

procedure AbrirQueryLista;
begin
  DMBorderoDeposito.fdqryLISTA_BORDERO_DEPOSITO.ParamByName('bdd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBorderoDeposito.fdqryLISTA_BORDERO_DEPOSITO.ParamByName('bdd_dt_emissao').AsDate := getDate;
  DMBorderoDeposito.fdqryLISTA_BORDERO_DEPOSITO.Open();
end;

procedure FecharQueryLista;
begin
  DMBorderoDeposito.fdqryLISTA_BORDERO_DEPOSITO.Close;
  if (DMBorderoDeposito.fdtrnsBorderoDeposito.Active) then
    DMBorderoDeposito.fdtrnsBorderoDeposito.Commit;
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  // Abrir Query Lista Itens
  UClassBorderoDeposito.AbrirQueryItens(pAbertura);

  // Abrir Query para manutenção do Pagamento
  DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITO.Close;
  DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITO.ParamByName('bdd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITO.ParamByName('bdd_id').AsInteger := pAbertura.pInteger01;
  DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITO.Open;

end;

procedure FiltrarQueryBorderoDeposito(pBordero, pConta, pAgencia, pBanco, pNumeroChequeRecebido, pStatus :string; pDataInicial, pDataFinal: TDate);
var
  SqlPadrao: String;
begin
  DMBorderoDeposito.fdqryLISTA_BORDERO_DEPOSITO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMBorderoDeposito.fdqryLISTA_BORDERO_DEPOSITO);
  DMBorderoDeposito.fdqryLISTA_BORDERO_DEPOSITO.SQL.Clear;
  DMBorderoDeposito.fdqryLISTA_BORDERO_DEPOSITO.SQL.Add(SqlPadrao);
  DMBorderoDeposito.fdqryLISTA_BORDERO_DEPOSITO.SQL.Add(' where ( tb_bordero_deposito.bdd_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');

  if (pBordero <> EmptyStr) then
    DMBorderoDeposito.fdqryLISTA_BORDERO_DEPOSITO.SQL.Add(' and ( tb_bordero_deposito.bdd_id = ' + pBordero + ')' );

  if (pConta <> EmptyStr) then
  begin
    DMBorderoDeposito.fdqryLISTA_BORDERO_DEPOSITO.SQL.Add(' and ( tb_bordero_deposito.bdd_conta = ' + QuotedStr(pConta) + ')' );
    DMBorderoDeposito.fdqryLISTA_BORDERO_DEPOSITO.SQL.Add(' and ( tb_bordero_deposito.bdd_banco_agencia = ' + QuotedStr(pAgencia) + ')' );
    DMBorderoDeposito.fdqryLISTA_BORDERO_DEPOSITO.SQL.Add(' and ( tb_bordero_deposito.bdd_banco = ' + QuotedStr(pBanco) + ')' );
  end;

  if (pStatus <> 'TODOS') then
    DMBorderoDeposito.fdqryLISTA_BORDERO_DEPOSITO.SQL.Add(' and ( tb_bordero_deposito.bdd_status = ''' + pStatus + ''')' );

  if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial)) then
    DMBorderoDeposito.fdqryLISTA_BORDERO_DEPOSITO.SQL.Add(' and ( tb_bordero_deposito.bdd_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );


  if (pNumeroChequeRecebido <> EmptyStr) then
  begin
    DMBorderoDeposito.fdqryLISTA_BORDERO_DEPOSITO.SQL.Add(' and (tb_bordero_deposito.bdd_id in (select distinct(tb_bordero_deposito_cheque.bddc_bordero_deposito) ');
    DMBorderoDeposito.fdqryLISTA_BORDERO_DEPOSITO.SQL.Add(' from tb_bordero_deposito_cheque ');
    DMBorderoDeposito.fdqryLISTA_BORDERO_DEPOSITO.SQL.Add(' left outer join tb_cheque_recebido on');
    DMBorderoDeposito.fdqryLISTA_BORDERO_DEPOSITO.SQL.Add('  (tb_bordero_deposito_cheque.bddc_cheque_recebido = tb_cheque_recebido.chr_id) ');
    DMBorderoDeposito.fdqryLISTA_BORDERO_DEPOSITO.SQL.Add('  and (tb_bordero_deposito_cheque.bddc_empresa = tb_cheque_recebido.chr_empresa) ');
    DMBorderoDeposito.fdqryLISTA_BORDERO_DEPOSITO.SQL.Add(' where (tb_cheque_recebido.chr_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ') ');
    DMBorderoDeposito.fdqryLISTA_BORDERO_DEPOSITO.SQL.Add('  and (tb_cheque_recebido.chr_numero_cheque = '''+ pNumeroChequeRecebido +'''))) ');
  end;

  DMBorderoDeposito.fdqryLISTA_BORDERO_DEPOSITO.SQL.Add(' order by tb_bordero_deposito.bdd_id desc');
  DMBorderoDeposito.fdqryLISTA_BORDERO_DEPOSITO.Open();

end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  mensagem: string;
  vBorderoID, vBorderoDesc: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vBorderoID   := DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_ID.AsString;
    vBorderoDesc := 'CONTA: ' + DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_CONTA.AsString;
    if (Acao = 'I') or (Acao = 'A')then
    begin
      // Calcular totais Bordero
      UClassBorderoDeposito.CalcularValorBordero(Acao);

      if (DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_TIPO.AsString = 'C') then
      begin
        DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_CONTA.Clear;
        DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_BANCO_AGENCIA.Clear;
        DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_BANCO.Clear;
      end
      else
        DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_CAIXA_DEPOSITO.Clear;

      // Se status for A = DEPOSITADO
      if (DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_STATUS.AsString = 'A') then
      begin
        // Baixar Cheque Recebido
        UClassBorderoDeposito.BaixarChequesRecebidos();

        // Movimentar Dinheiro Caixa e Conta bancaria
        if (DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_TIPO.AsString = 'C') then
          UClassBorderoDeposito.LancarMovDinheiroCaixaDeposito()
        else
          UClassBorderoDeposito.LancarMovDinheiroContaBancaria();

        UClassBorderoDeposito.LancarMovDinheiroCaixa();
        // Debitar Desconto do banco se houver
        UClassBorderoDeposito.LancarDescontoBanco();
        // Lançar Plano de Contas
        UClassBorderoDeposito.LancarMovimentacaoPlanoContas;
      end;

      // Gravar Bordero Deposito
      if (DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITO.State in [dsEdit, dsInsert]) then
        DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITO.Post;
    end
    else // Desconto
    if (Acao = 'D') then
    begin
      // Calcular totais Bordero
      UClassBorderoDeposito.CalcularValorBordero(Acao);
      // Mudar Cheques Para Descontado
      UClassBorderoDeposito.AlterarChequesDescontados();
      // Debitar Desconto do banco se houver
      UClassBorderoDeposito.LancarDescontoBanco();
      // Gravar Bordero Deposito
      if (DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITO.State in [dsEdit, dsInsert]) then
        DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITO.Post;
    end
    else
    if (Acao = 'V') then
    begin
      if (DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITO.State in [dsEdit, dsInsert]) then
        DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITO.Post;
    end
    else
    if (Acao = 'E') then     // EXCLUSÃO DESABILITADO
    begin
       // Excluir Bordero Deposito Itens
      //UClassBorderoPagamento.ExcluirBorderoPagamentoItem(DMBorderoDeposito.fdqryTB_BORDERO_RECBDR_ID.AsInteger);
      // Excluir Baixa Cheques Recebidos do Borderô
      //UClassBorderoPagamento.ExcluirChequesBorderoRecebimento(DMBorderoDeposito.fdqryTB_BORDERO_RECBDR_ID.AsInteger);
      // Excluir Pagamento
      DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITO.Delete;
    end
    else
    if (Acao = 'C') then
    begin
     {
      ( 1°) - Verificar se o borderô pode ser cancelado
         ( ) - O Borderô tem cheques, os cheques foram utilizados em outro processamento
      }
      if not(PodeCancelarBordero(mensagem)) then
        raise Exception.Create(mensagem);
      {
       ( 2°) - Excutar os seguintes passos para cancelar o Borderô
         ( ) - Primeiro cancelar as baixas dos cheques lançados.
         ( ) - Cancelar o Boderô
      }
      CancelarBordero();
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      UClassAuditoria.AuditarQuery('TB_BORDERO_DEPOSITO', 'BODERÔ DE DEPOSITO', vBorderoID, vBorderoDesc, Acao, getNow, Nil, Nil, DMBorderoDeposito.fdtrnsBorderoDeposito, TGlobal.GetInstance.UsuId);
    end;
    // Comitar e fechar Transação
    if (DMBorderoDeposito.fdtrnsBorderoDeposito.Active) then
      DMBorderoDeposito.fdtrnsBorderoDeposito.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (Acao = 'I') then
    begin
      if (not(DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITO.Active)) then
        Exit;
      // Excluir Bordero Deposito Itens
       UClassBorderoDeposito.ExcluirBorderoDepositoItem(DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_ID.AsInteger);
      // Excluir Usuairio
      DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITO.Delete;
      if (DMBorderoDeposito.fdtrnsBorderoDeposito.Active) then
        DMBorderoDeposito.fdtrnsBorderoDeposito.Commit;
    end
    else
    begin
      if (DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITO.State in [dsEdit]) then
        DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITO.Cancel;
      if (DMBorderoDeposito.fdtrnsBorderoDeposito.Active) then
        DMBorderoDeposito.fdtrnsBorderoDeposito.Rollback;
    end;
  end;
  // Fechar Query Manutenção Pagamento
  DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITO.Close;
  // Fechar Query Lista Itens
  UClassBorderoDeposito.FecharQueryItens;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
var
  vobjCaixa: TCaixa;
begin
  DMBorderoDeposito.fdtrnsBorderoDeposito.StartTransaction;
  DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITO.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITO.Insert;

    // 3 - Buscar o ultimo sequencial
    DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_BORDERO_DEPOSITO');

    // 4 - Preecher os campos chave
    DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_STATUS.AsString := 'D';
    DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_TIPO.AsString := 'B';
    DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_USUARIO.AsInteger := TGlobal.GetInstance.UsuId;
    DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_DT_LANCAMENTO.AsDateTime := getNow;
    DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_DT_EMISSAO.AsDateTime :=getDate;
    DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_QUANTIDADE_CHEQUE.AsInteger := 0;
    DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_VALOR_CHEQUE.AsCurrency := 0;
    DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_DESCONTO.AsCurrency := 0;
    DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_VALOR_DESCONTO.AsCurrency := 0;
    DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_VALOR_DINHEIRO.AsCurrency := 0;
    DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_VALOR_DEPOSITO.AsCurrency := 0;
    DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_VALOR_TOTAL.AsCurrency := 0;
    DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_TAXA_MENSAL.AsCurrency := 0;

    // Buscar Caixa vinculado a Usuario
    vobjCaixa := UClassCaixa.RetornaDadosCaixa(0, DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_USUARIO.AsInteger);
    try
      if (vobjCaixa.PCaxId > 0) then
        DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_CAIXA.AsInteger := vobjCaixa.PCaxId;
    finally
      FreeAndNil(vobjCaixa);
    end;

    // 5 - Aplicar um commit não cíclico
    DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITO.Post;
    if (DMBorderoDeposito.fdtrnsBorderoDeposito.Active) then
      DMBorderoDeposito.fdtrnsBorderoDeposito.CommitRetaining;

    // 6 - Colocar o dataset em modo de edição
    DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITO.Edit;

  end;
  if (Acao = 'A') or (Acao = 'D') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITO.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C')  then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

procedure CalcularValorBordero(Acao: string);
begin
  // Gravar Capa para Atualizar
  if (DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITO.State in [dsEdit]) then
  begin
    DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITO.Post;
    DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITO.Edit;
    DMBorderoDeposito.fdqryLISTA_BORDERO_DEPOSITO_ITEM.Refresh;
  end;

  if ((Acao = 'I') or (Acao = 'A') or (Acao = 'D')) then
  begin
    // CalcularValorBordero
    DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITO.OnCalcFields(DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITO);
    DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_QUANTIDADE_CHEQUE.AsInteger :=  DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOFC_QTDE_CHEQUE.AsInteger;
    DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_VALOR_CHEQUE.AsCurrency     :=  DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOFC_TOTAL_CHEQUE.AsCurrency;
    DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_VALOR_DEPOSITO.AsCurrency   :=  DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOFC_TOTAL_DEPOSITO.AsCurrency;

    // Total Borderô
    if (DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOFC_VALOR_DESCONTO.AsFloat > 0) then
    begin
      DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_VALOR_DESCONTO.AsCurrency := DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOFC_VALOR_DESCONTO.AsFloat;
      UClassBorderoDeposito.CalcularPercDesconto();
    end;

    DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_VALOR_TOTAL.AsCurrency      :=  DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOFC_TOTAL_DEPOSITO.AsCurrency - DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_VALOR_DESCONTO.AsCurrency;
  end;
end;

procedure CalcularValorDesconto();
begin
  DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_VALOR_DESCONTO.AsCurrency := TGlobal.GetInstance.Arredondar((DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_VALOR_CHEQUE.AsCurrency
                                                                           * DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_DESCONTO.AsCurrency / 100), 2);
end;

procedure CalcularPercDesconto();
begin
  DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_DESCONTO.AsCurrency := TGlobal.GetInstance.Arredondar((DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_VALOR_DESCONTO.AsCurrency * 100
                                                                           / DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_VALOR_CHEQUE.AsCurrency), 2);
end;

procedure AlterarChequesDescontados();
var
  ObjChequeRecebidoItem: TChequeRecebidoItem;
begin
  if not(DMBorderoDeposito.fdqryLISTA_BORDERO_DEPOSITO_ITEM.RecordCount > 0) then
    Exit;
  try
    DMBorderoDeposito.fdqryLISTA_BORDERO_DEPOSITO_ITEM.First;
    while not(DMBorderoDeposito.fdqryLISTA_BORDERO_DEPOSITO_ITEM.Eof) do
    begin
      UClassChequeRecebido.AlterarStatusSituacaoCheque(DMBorderoDeposito.fdqryLISTA_BORDERO_DEPOSITO_ITEMBDDC_CHEQUE_RECEBIDO.AsInteger,
                                                       'BX', 'DS', DMBorderoDeposito.fdtrnsBorderoDeposito);
      DMBorderoDeposito.fdqryLISTA_BORDERO_DEPOSITO_ITEM.Next;
    end;
  except
    on E : Exception do
    begin
      raise Exception.Create('Erro Baixar Cheques Recebidos' + E.Message);
    end;
  end;
end;

procedure BaixarChequesRecebidos();
var
  ObjChequeRecebidoItem: TChequeRecebidoItem;
begin
  if not(DMBorderoDeposito.fdqryLISTA_BORDERO_DEPOSITO_ITEM.RecordCount > 0) then
    Exit;
  try
    DMBorderoDeposito.fdqryLISTA_BORDERO_DEPOSITO_ITEM.First;
    while not(DMBorderoDeposito.fdqryLISTA_BORDERO_DEPOSITO_ITEM.Eof) do
    begin
      ObjChequeRecebidoItem := TChequeRecebidoItem.Create;
      try
        // Alimentar Objeto para passar por parametro
        ObjChequeRecebidoItem.ChriChequeRecebido := DMBorderoDeposito.fdqryLISTA_BORDERO_DEPOSITO_ITEMBDDC_CHEQUE_RECEBIDO.AsInteger;
        if (DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_VALOR_DESCONTO.AsCurrency > 0) then
          ObjChequeRecebidoItem.ChriAcao := 'DS'
        else
          ObjChequeRecebidoItem.ChriAcao := 'CD';
        ObjChequeRecebidoItem.ChriDtAcao := DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_DT_DEPOSITO.AsDateTime;
        ObjChequeRecebidoItem.ChriDtLancamento := DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_DT_LANCAMENTO.AsDateTime;
        ObjChequeRecebidoItem.ChriHistorico := 'BAIXADO PELO BORDERÔ NR: '+DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_ID.AsString;
        ObjChequeRecebidoItem.ChriOrigemMovimento := 'BD.DEP';
        ObjChequeRecebidoItem.ChriOrigemNumero := DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_ID.AsInteger;
        ObjChequeRecebidoItem.ChriUsuario := TGlobal.GetInstance.UsuId;
        // Lançar Baixa no pagamento
        UClassChequeRecebido.BaixarChequeRecebido(ObjChequeRecebidoItem, DMBorderoDeposito.fdtrnsBorderoDeposito);

        // Lançar Movimentação na conta bancária
        if (DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_TIPO.AsString = 'C') then
          UClassBorderoDeposito.LancarMovimentacaoCaixaDeposito()
        else
          UClassBorderoDeposito.LancarMovimentacaoContaBancaria();

        // Lançar Movimentação na conta Caixa
        UClassBorderoDeposito.LancarMovimentacaoCaixa();
      finally
        FreeAndnil(ObjChequeRecebidoItem);
      end;
      DMBorderoDeposito.fdqryLISTA_BORDERO_DEPOSITO_ITEM.Next;
    end;
  except
    on E : Exception do
    begin
      raise Exception.Create('Erro Baixar Cheques Recebidos' + E.Message);
    end;
  end;
end;

procedure MovimentarConta(pHistorico: String; pContaDebito, pContaCredito: Integer; pValor: Currency);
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
    ObjMovConta.MovDtCompensado  := DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_DT_DEPOSITO.AsDateTime;
    ObjMovConta.MovDtAgendado    := DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_DT_DEPOSITO.AsDateTime;
    ObjMovConta.MovDtLancamento  := getNow;
    ObjMovConta.MovValor         := pValor;
    ObjMovConta.MovCompensado    := 'S';
    ObjMovConta.MovUsuario       := TGlobal.GetInstance.UsuId;
    ObjMovConta.MovHistorico     := 'MOVIMENTO REF ' + pHistorico + ' BD.DEP: ' + DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_ID.AsString;
    ObjMovConta.MovObservacao    := EmptyStr;
    ObjMovConta.MovOrigem        := 'BD.DEP';
    ObjMovConta.MovIdOrigem      := DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_ID.AsInteger;

    UClassMovimentoConta.IncluirMovimentacaoConta(ObjMovConta, DMBorderoDeposito.fdtrnsBorderoDeposito)
  finally
    FreeAndnil(ObjMovConta);
  end;
end;

// Lançar Plano Contas
procedure LancarMovimentacaoPlanoContas();
var
  registro: TBookmark;
  objCaixa: TCaixa;
begin
  if not(DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_PLANO_CONTAS.AsInteger > 0) then
    Exit;
  // Debitar o valor do Dinheiro
  if (DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_VALOR_DINHEIRO.AsCurrency > 0) then
  begin
    objCaixa := UClassCaixa.RetornaDadosCaixa(DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_CAIXA.AsInteger);
    try
      if (objCaixa.PCaxContaAtivo > 0) then
        MovimentarConta('DINHEIRO', DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_PLANO_CONTAS.AsInteger, objCaixa.PCaxContaAtivo, DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_VALOR_DINHEIRO.AsCurrency);
    finally
      FreeAndNil(objCaixa);
    end;
  end;
  // Debitar o Valor do Cheques Recebidos
  if (DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_VALOR_CHEQUE.AsCurrency > 0) then
  begin
    UClassPlanoContas.AbrirConfPlanoContas;
    try
      if (DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CHEQUE_RECEBER.AsInteger > 0) then
        MovimentarConta('DEP.CHQ.REC', DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_PLANO_CONTAS.AsInteger, DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CHEQUE_RECEBER.AsInteger, DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_VALOR_CHEQUE.AsCurrency);
    finally
      UClassPlanoContas.FecharConfPlanoContas
    end;
  end;
end;


procedure LancarMovimentacaoContaBancaria();
var
  ObjContaBancariaMov : TContaBancariaMov;
begin
  ObjContaBancariaMov := TContaBancariaMov.Create;
  try
    // Alimentar Objeto para passar por parametro
    ObjContaBancariaMov.CbcmBanco         := DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_BANCO.AsString;
    ObjContaBancariaMov.CbcmBancoAgencia  := DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_BANCO_AGENCIA.AsString;
    ObjContaBancariaMov.CbcmNumeroConta   := DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_CONTA.AsString;
    ObjContaBancariaMov.CbcmDebitoCredito := 'C';
    ObjContaBancariaMov.CbcmDtEmissao     := getDate;
    ObjContaBancariaMov.CbcmValor         := DMBorderoDeposito.fdqryLISTA_BORDERO_DEPOSITO_ITEMCHR_VALOR_CHEQUE.AsCurrency;
    ObjContaBancariaMov.CbcmCompensado    := 'S';
    ObjContaBancariaMov.CbcmStatus        := 'P';
    ObjContaBancariaMov.CbcmDtCompensado  := DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_DT_DEPOSITO.AsDateTime;
    ObjContaBancariaMov.CbcmDtAgendado    := DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_DT_DEPOSITO.AsDateTime;
    ObjContaBancariaMov.CbcmUsuario       := TGlobal.GetInstance.UsuId;
    ObjContaBancariaMov.CbcmDtLancamento  := getNow;
    ObjContaBancariaMov.CbcmHistorico     := 'CREDITO REF CHQ.REC: ' + DMBorderoDeposito.fdqryLISTA_BORDERO_DEPOSITO_ITEMCHR_NUMERO_CHEQUE.AsString + ' BD.DEP: ' + DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_ID.AsString;
    ObjContaBancariaMov.CbcmObservacao    := EmptyStr;
    ObjContaBancariaMov.CbcmOrigem        := 'CHQ.REC';
    ObjContaBancariaMov.CbcmIdOrigem      := DMBorderoDeposito.fdqryLISTA_BORDERO_DEPOSITO_ITEMCHR_ID.AsInteger;

    // Lançar movimentação conta bancária
    UClassContaBancaria.IncluirMovimentacaoContaBancaria('I', ObjContaBancariaMov, DMBorderoDeposito.fdtrnsBorderoDeposito);
  finally
    FreeAndnil(ObjContaBancariaMov);
  end;
end;

procedure LancarMovimentacaoCaixaDeposito();
var
  ObjMovCaixa : TMovimentoCaixa;
begin
  if not(DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_CAIXA_DEPOSITO.AsInteger > 0) then
    Exit;
  ObjMovCaixa := TMovimentoCaixa.Create;
  try
    // Alimentar Objeto para passar por parametro
    ObjMovCaixa.MovCaixa         := DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_CAIXA_DEPOSITO.AsInteger;
    ObjMovCaixa.MovDebitoCredito := 'C';
    ObjMovCaixa.MovDtEmissao     := getDate;
    ObjMovCaixa.MovValor         := DMBorderoDeposito.fdqryLISTA_BORDERO_DEPOSITO_ITEMCHR_VALOR_CHEQUE.AsCurrency;
    ObjMovCaixa.MovCompensado    := 'S';
    ObjMovCaixa.MovStatus        := 'P';
    ObjMovCaixa.MovDtCompensado  := DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_DT_DEPOSITO.AsDateTime;
    ObjMovCaixa.MovDtAgendado    := DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_DT_DEPOSITO.AsDateTime;
    ObjMovCaixa.MovUsuario       := TGlobal.GetInstance.UsuId;
    ObjMovCaixa.MovDtLancamento  := getNow;
    ObjMovCaixa.MovHistorico     := 'CREDITO REF DEPOSITO CHQ.REC ' + DMBorderoDeposito.fdqryLISTA_BORDERO_DEPOSITO_ITEMCHR_NUMERO_CHEQUE.AsString + ' BD.DEP: ' + DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_ID.AsString;
    ObjMovCaixa.MovObservacao    := EmptyStr;
    ObjMovCaixa.MovOrigem        := 'BD.DEP';
    ObjMovCaixa.MovEspecieMoeda  := 'DN';
    ObjMovCaixa.MovIdOrigem      := DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_ID.AsInteger;
    ObjMovCaixa.MovCliente       := DMBorderoDeposito.fdqryLISTA_BORDERO_DEPOSITO_ITEMCHR_CLIENTE.AsInteger;

    // Lançar movimentação conta bancária
    UClassMovimentoCaixa.IncluirMovimentacaoCaixa(ObjMovCaixa, DMBorderoDeposito.fdtrnsBorderoDeposito);
  finally
    FreeAndnil(ObjMovCaixa);
  end;
end;

// movimentação de Caixa
procedure LancarMovimentacaoCaixa();
var
  ObjMovCaixa : TMovimentoCaixa;
begin
  if not(DMBorderoDeposito.fdqryLISTA_BORDERO_DEPOSITO_ITEMCHR_CAIXA.AsInteger > 0) then
    Exit;
  ObjMovCaixa := TMovimentoCaixa.Create;
  try
    // Alimentar Objeto para passar por parametro
    ObjMovCaixa.MovCaixa         := DMBorderoDeposito.fdqryLISTA_BORDERO_DEPOSITO_ITEMCHR_CAIXA.AsInteger;
    ObjMovCaixa.MovDebitoCredito := 'D';
    ObjMovCaixa.MovDtEmissao     := getDate;
    ObjMovCaixa.MovValor         := DMBorderoDeposito.fdqryLISTA_BORDERO_DEPOSITO_ITEMCHR_VALOR_CHEQUE.AsCurrency;
    ObjMovCaixa.MovCompensado    := 'S';
    ObjMovCaixa.MovStatus        := 'P';
    ObjMovCaixa.MovDtCompensado  := DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_DT_DEPOSITO.AsDateTime;
    ObjMovCaixa.MovDtAgendado    := DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_DT_DEPOSITO.AsDateTime;
    ObjMovCaixa.MovUsuario       := TGlobal.GetInstance.UsuId;
    ObjMovCaixa.MovDtLancamento  := getNow;
    ObjMovCaixa.MovHistorico     := 'DEBITO REF DEPOSITO CHQ.REC ' + DMBorderoDeposito.fdqryLISTA_BORDERO_DEPOSITO_ITEMCHR_NUMERO_CHEQUE.AsString + ' BD.DEP: ' + DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_ID.AsString;
    ObjMovCaixa.MovObservacao    := EmptyStr;
    ObjMovCaixa.MovOrigem        := 'BD.DEP';
    ObjMovCaixa.MovEspecieMoeda  := 'CH';
    ObjMovCaixa.MovIdOrigem      := DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_ID.AsInteger;
    ObjMovCaixa.MovCliente       := DMBorderoDeposito.fdqryLISTA_BORDERO_DEPOSITO_ITEMCHR_CLIENTE.AsInteger;

    // Lançar movimentação conta bancária
    UClassMovimentoCaixa.IncluirMovimentacaoCaixa(ObjMovCaixa, DMBorderoDeposito.fdtrnsBorderoDeposito);
  finally
    FreeAndnil(ObjMovCaixa);
  end;
end;

// Movimentações Dinheiro
procedure LancarMovDinheiroContaBancaria();
var
  ObjContaBancariaMov : TContaBancariaMov;
begin
  if not(DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_VALOR_DINHEIRO.AsCurrency > 0) then
    Exit;

  ObjContaBancariaMov := TContaBancariaMov.Create;
  try
    // Alimentar Objeto para passar por parametro
    ObjContaBancariaMov.CbcmBanco         := DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_BANCO.AsString;
    ObjContaBancariaMov.CbcmBancoAgencia  := DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_BANCO_AGENCIA.AsString;
    ObjContaBancariaMov.CbcmNumeroConta   := DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_CONTA.AsString;
    ObjContaBancariaMov.CbcmDebitoCredito := 'C';
    ObjContaBancariaMov.CbcmDtEmissao     := getDate;
    ObjContaBancariaMov.CbcmValor         := DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_VALOR_DINHEIRO.AsCurrency;
    ObjContaBancariaMov.CbcmCompensado    := 'S';
    ObjContaBancariaMov.CbcmStatus        := 'P';
    ObjContaBancariaMov.CbcmDtCompensado  := DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_DT_DEPOSITO.AsDateTime;
    ObjContaBancariaMov.CbcmDtAgendado    := DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_DT_DEPOSITO.AsDateTime;
    ObjContaBancariaMov.CbcmUsuario       := TGlobal.GetInstance.UsuId;
    ObjContaBancariaMov.CbcmDtLancamento  := getNow;
    ObjContaBancariaMov.CbcmHistorico     := 'CREDITO REF DINHEIRO BD.DEP: ' + DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_ID.AsString;
    ObjContaBancariaMov.CbcmObservacao    := EmptyStr;
    ObjContaBancariaMov.CbcmOrigem        := 'BD.DEP';
    ObjContaBancariaMov.CbcmIdOrigem      := DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_ID.AsInteger;

    // Lançar movimentação conta bancária
    UClassContaBancaria.IncluirMovimentacaoContaBancaria('I', ObjContaBancariaMov, DMBorderoDeposito.fdtrnsBorderoDeposito);
  finally
    FreeAndnil(ObjContaBancariaMov);
  end;
end;

procedure LancarMovDinheiroCaixaDeposito();
var
  ObjMovCaixa : TMovimentoCaixa;
begin
  if not((DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_VALOR_DINHEIRO.AsCurrency > 0)
     and(DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_CAIXA_DEPOSITO.AsInteger > 0)) then
    Exit;

  ObjMovCaixa := TMovimentoCaixa.Create;
  try
    // Alimentar Objeto para passar por parametro
    ObjMovCaixa.MovCaixa         := DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_CAIXA_DEPOSITO.AsInteger;
    ObjMovCaixa.MovDebitoCredito := 'C';
    ObjMovCaixa.MovDtEmissao     := getDate;
    ObjMovCaixa.MovValor         := DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_VALOR_DINHEIRO.AsCurrency;
    ObjMovCaixa.MovCompensado    := 'S';
    ObjMovCaixa.MovStatus        := 'P';
    ObjMovCaixa.MovDtCompensado  := DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_DT_DEPOSITO.AsDateTime;
    ObjMovCaixa.MovDtAgendado    := DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_DT_DEPOSITO.AsDateTime;
    ObjMovCaixa.MovUsuario       := TGlobal.GetInstance.UsuId;
    ObjMovCaixa.MovDtLancamento  := getNow;
    ObjMovCaixa.MovHistorico     := 'CREDITO REF DEPOSITO DINHEIRO BD.DEP: ' + DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_ID.AsString;
    ObjMovCaixa.MovObservacao    := EmptyStr;
    ObjMovCaixa.MovOrigem        := 'BD.DEP';
    ObjMovCaixa.MovEspecieMoeda  := 'DN';
    ObjMovCaixa.MovIdOrigem      := DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_ID.AsInteger;

    // Lançar movimentação conta bancária
    UClassMovimentoCaixa.IncluirMovimentacaoCaixa(ObjMovCaixa, DMBorderoDeposito.fdtrnsBorderoDeposito);
  finally
    FreeAndnil(ObjMovCaixa);
  end;
end;

procedure LancarMovDinheiroCaixa();
var
  ObjMovCaixa : TMovimentoCaixa;
begin
  if not((DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_VALOR_DINHEIRO.AsCurrency > 0)
     and(DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_CAIXA.AsInteger > 0)) then
    Exit;

  ObjMovCaixa := TMovimentoCaixa.Create;
  try
    // Alimentar Objeto para passar por parametro
    ObjMovCaixa.MovCaixa         := DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_CAIXA.AsInteger;
    ObjMovCaixa.MovDebitoCredito := 'D';
    ObjMovCaixa.MovDtEmissao     := getDate;
    ObjMovCaixa.MovValor         := DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_VALOR_DINHEIRO.AsCurrency;
    ObjMovCaixa.MovCompensado    := 'S';
    ObjMovCaixa.MovStatus        := 'P';
    ObjMovCaixa.MovDtCompensado  := DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_DT_DEPOSITO.AsDateTime;
    ObjMovCaixa.MovDtAgendado    := DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_DT_DEPOSITO.AsDateTime;
    ObjMovCaixa.MovUsuario       := TGlobal.GetInstance.UsuId;
    ObjMovCaixa.MovDtLancamento  := getNow;
    ObjMovCaixa.MovHistorico     := 'DEBITO REF DEPOSITO DINHEIRO BD.DEP: ' + DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_ID.AsString;
    ObjMovCaixa.MovObservacao    := EmptyStr;
    ObjMovCaixa.MovOrigem        := 'BD.DEP';
    ObjMovCaixa.MovEspecieMoeda  := 'DN';
    ObjMovCaixa.MovIdOrigem      := DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_ID.AsInteger;

    // Lançar movimentação conta bancária
    UClassMovimentoCaixa.IncluirMovimentacaoCaixa(ObjMovCaixa, DMBorderoDeposito.fdtrnsBorderoDeposito);
  finally
    FreeAndnil(ObjMovCaixa);
  end;
end;

procedure LancarDescontoBanco();
var
  ObjContaBancariaMov : TContaBancariaMov;
  objContaBancaria: TContaBancaria;
begin
  if (DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_TIPO.AsString = 'C') then
    Exit;
  if not(DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_VALOR_DESCONTO.AsCurrency > 0) then
    Exit;

  ObjContaBancariaMov := TContaBancariaMov.Create;
  try
    // Alimentar Objeto para passar por parametro
    ObjContaBancariaMov.CbcmBanco         := DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_BANCO.AsString;
    ObjContaBancariaMov.CbcmBancoAgencia  := DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_BANCO_AGENCIA.AsString;
    ObjContaBancariaMov.CbcmNumeroConta   := DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_CONTA.AsString;
    ObjContaBancariaMov.CbcmDebitoCredito := 'D';
    ObjContaBancariaMov.CbcmDtEmissao     := getDate;
    ObjContaBancariaMov.CbcmValor         := DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_VALOR_DESCONTO.AsCurrency;
    ObjContaBancariaMov.CbcmCompensado    := 'S';
    ObjContaBancariaMov.CbcmStatus        := 'P';
    ObjContaBancariaMov.CbcmDtCompensado  := DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_DT_DEPOSITO.AsDateTime;
    ObjContaBancariaMov.CbcmDtAgendado    := DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_DT_DEPOSITO.AsDateTime;
    ObjContaBancariaMov.CbcmUsuario       := TGlobal.GetInstance.UsuId;
    ObjContaBancariaMov.CbcmDtLancamento  := getNow;
    ObjContaBancariaMov.CbcmHistorico     := 'DEBITO REF DESCONTO BANCO BD.DEP: ' + DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_ID.AsString;
    ObjContaBancariaMov.CbcmObservacao    := EmptyStr;
    ObjContaBancariaMov.CbcmOrigem        := 'BD.DEP';
    ObjContaBancariaMov.CbcmIdOrigem      := DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_ID.AsInteger;

    // Lançar movimentação conta bancária
    UClassContaBancaria.IncluirMovimentacaoContaBancaria('I', ObjContaBancariaMov, DMBorderoDeposito.fdtrnsBorderoDeposito);
  finally
    FreeAndnil(ObjContaBancariaMov);
  end;

  // Creditar o Valor de Desconto cobrado pelo Banco
  if (DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_PLANO_CONTAS.AsInteger > 0) then
  begin
    objContaBancaria := UClassContaBancaria.RetornarDadosContaBancaria(DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_CONTA.AsString,
                                                                       DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_BANCO.AsString,
                                                                       DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_BANCO_AGENCIA.AsString);
    try
      if (objContaBancaria.CbcContaDespesas > 0) then
        MovimentarConta('DESC.CHQ.REC', objContaBancaria.CbcContaDespesas, DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_PLANO_CONTAS.AsInteger, DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_VALOR_DESCONTO.AsCurrency);
    finally
      FreeAndNil(objContaBancaria);
    end;
  end;
end;

// Itens
procedure AbrirQueryItens(pAberturaItem: TParametro);
begin
  DMBorderoDeposito.fdqryLISTA_BORDERO_DEPOSITO_ITEM.Close;
  DMBorderoDeposito.fdqryLISTA_BORDERO_DEPOSITO_ITEM.ParamByName('bddc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBorderoDeposito.fdqryLISTA_BORDERO_DEPOSITO_ITEM.ParamByName('bddc_bordero_deposito').AsInteger := pAberturaItem.pInteger01;
  DMBorderoDeposito.fdqryLISTA_BORDERO_DEPOSITO_ITEM.Open();
end;

procedure FecharQueryItens();
begin
  DMBorderoDeposito.fdqryLISTA_BORDERO_DEPOSITO_ITEM.Close;
end;

procedure IncluirBorderoDepositoItem();
var
  Query: TFDQuery;
begin
  // Incluir Cheque no Borderô
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DmBase.fdconBase;
    Query.Transaction := DMBorderoDeposito.fdtrnsBorderoDeposito;

    DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDO.First;
    while (not(DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDO.Eof)) do
    begin
      if (Trim(DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDOCHR_SELECIONADO.AsString) = 'S') then
      begin
        Query.Close;
        Query.SQL.Clear;
        Query.SQL.Add('insert into tb_bordero_deposito_cheque (bddc_empresa,              ');
        Query.SQL.Add('                                        bddc_bordero_deposito,     ');
        Query.SQL.Add('                                        bddc_sequencial,           ');
        Query.SQL.Add('                                        bddc_cheque_recebido)      ');
        Query.SQL.Add('                               values (:bddc_empresa,              ');
        Query.SQL.Add('                                       :bddc_bordero_deposito,     ');
        Query.SQL.Add('                                       :bddc_sequencial,           ');
        Query.SQL.Add('                                       :bddc_cheque_recebido)      ');
        Query.ParamByName('bddc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
        Query.ParamByName('bddc_bordero_deposito').AsInteger := DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_ID.AsInteger;
        Query.ParamByName('bddc_sequencial').AsInteger := UClassBorderoDeposito.SequencialBorderoDepositoItem(DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_ID.AsInteger);
        Query.ParamByName('bddc_cheque_recebido').AsInteger := DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDOCHR_ID.AsInteger;
//        if (DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_TAXA_MENSAL.AsCurrency > 0) then
//          //  valor do cheque * (taxa / 30 x Dias p/ Vencer)
//          Query.ParamByName('bddc_valor_descontado').AsCurrency := (DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDOCHR_VALOR_CHEQUE.AsCurrency
//          * (DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_TAXA_MENSAL.AsCurrency / 30 * (DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDOCHR_DT_VENCIMENTO.AsDateTime - DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_DT_BASE_DESCONTO.AsDateTime)) / 100)
//        else
//          Query.ParamByName('bddc_valor_descontado').AsCurrency := 0;
        Query.ExecSQL;
      end;
      DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDO.Next
    end;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure IncluirBorderoDepositoItemCMC7();
var
  Query: TFDQuery;
begin
  // Incluir Cheque no Borderô
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DmBase.fdconBase;
    Query.Transaction := DMBorderoDeposito.fdtrnsBorderoDeposito;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('insert into tb_bordero_deposito_cheque (bddc_empresa,              ');
    Query.SQL.Add('                                        bddc_bordero_deposito,    ');
    Query.SQL.Add('                                        bddc_sequencial,           ');
    Query.SQL.Add('                                        bddc_cheque_recebido)      ');
    Query.SQL.Add('                               values (:bddc_empresa,              ');
    Query.SQL.Add('                                       :bddc_bordero_deposito,    ');
    Query.SQL.Add('                                       :bddc_sequencial,           ');
    Query.SQL.Add('                                       :bddc_cheque_recebido)      ');
    Query.ParamByName('bddc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('bddc_bordero_deposito').AsInteger := DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_ID.AsInteger;
    Query.ParamByName('bddc_sequencial').AsInteger := UClassBorderoDeposito.SequencialBorderoDepositoItem(DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_ID.AsInteger);
    Query.ParamByName('bddc_cheque_recebido').AsInteger := DMChequeRecebido.fdqryPESQUISA_CMC7CHR_ID.AsInteger;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure FecharQueryItensCMC7();
begin
  DMBorderoDeposito.fdqryLISTA_BORDERO_DEPOSITO_ITEM.Close;
//  if (DMBorderoDeposito.fdtrnsBorderoDeposito.Active) then
//    DMBorderoDeposito.fdtrnsBorderoDeposito.CommitRetaining;
end;

function SequencialBorderoDepositoItem(pBorderoPagamento: Integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBorderoDeposito.fdtrnsBorderoDeposito;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_bordero_deposito_cheque.bddc_sequencial), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_bordero_deposito_cheque                                                   ');
    Query.SQL.Add('where                                                                              ');
    Query.SQL.Add('  (tb_bordero_deposito_cheque.bddc_empresa = :bddc_empresa) and                     ');
    Query.SQL.Add('  (tb_bordero_deposito_cheque.bddc_bordero_deposito = :bddc_bordero_deposito) ');
    Query.ParamByName('bddc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('bddc_bordero_deposito').AsInteger := pBorderoPagamento;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

procedure ExcluirBorderoDepositoItem(pBorderoDeposito: integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBorderoDeposito.fdtrnsBorderoDeposito;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_bordero_deposito_cheque    ');
    Query.SQL.Add(' where (bddc_empresa = :bddc_empresa) and     ');
    Query.SQL.Add('      (bddc_bordero_deposito = :bddc_bordero_deposito)  ');
    Query.ParamByName('bddc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('bddc_bordero_deposito').AsInteger := pBorderoDeposito;
    Query.ExecSQL;
//    if (DMBorderoDeposito.fdtrnsBorderoDeposito.Active) then
//      DMBorderoDeposito.fdtrnsBorderoDeposito.CommitRetaining;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

function VerificarExisteChequeBordero(pBordero, pCheque: Integer): Boolean;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBorderoDeposito.fdtrnsBorderoDeposito;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select  count(tb_bordero_deposito_cheque.bddc_cheque_recebido) as Qtde      ');
    Query.SQL.Add(' from tb_bordero_deposito_cheque                                             ');
    Query.SQL.Add(' where                                                                        ');
    Query.SQL.Add('       (tb_bordero_deposito_cheque.bddc_empresa = :bddc_empresa)             ');
    Query.SQL.Add('    and                                                                       ');
    Query.SQL.Add('       (tb_bordero_deposito_cheque.bddc_bordero_deposito = :bddc_bordero)   ');
    Query.SQL.Add('    and                                                                       ');
    Query.SQL.Add('       (tb_bordero_deposito_cheque.bddc_cheque_recebido = :bddc_cheque)      ');
    Query.ParamByName('bddc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('bddc_bordero').AsInteger := pBordero;
    Query.ParamByName('bddc_cheque').AsInteger := pCheque;
    Query.Open();
    if (Query.FieldByName('Qtde').AsInteger > 0) then
      Result := True
    else
      Result := False;
  finally
    FreeAndNil(Query);
  end;
end;


// Cancelar Bordero Deposito
function PodeCancelarBordero(var msg: string): Boolean;
var
  PodeCancelar: Boolean;
begin
  PodeCancelar := True;
  {
  ( 1°) - Verificar se o borderô pode ser cancelado
    (x) - O Borderô tem cheques recebidos, os cheques recebidos tiveram movimentação posterior ao borderô
    (x) - Verificar se as movimentações de caixa dos Cheques do Bordeô já possui fechamento
  }
  if (PodeCancelar) then
  begin
    if (ExisteFechamentoMovCaixa(msg)) then
    begin
      PodeCancelar := False;
    end;

    if (ExisteMovimentacaoChequeRecebidoSelecionado(msg)) then
    begin
      PodeCancelar := False;
    end;
  end;
  Result := PodeCancelar;
end;

procedure CancelarBordero();
begin
{
  ( 2°) - Excutar os seguintes passos para cancelar o Borderô
   (x) - Cancelar a baixa de todos Recebimentos selecionados
   (x) - Cancelar o Boderô
}
  if (DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_STATUS.AsString = 'A') then
  begin
    CancelarBaixaChequesRecebidos();
    // Excluir Mov Bancaria do Bordero (Dinheiro por exemplo)
    UClassContaBancaria.ExcluirMovimentacaoContaBancaria('BD.DEP', DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_ID.AsInteger, DMBorderoDeposito.fdtrnsBorderoDeposito, False);
    // Cancelar Mov caixa Dinheiro e Cheque
    UClassMovimentoCaixa.CancelarMovimentacaoCaixa('BD.DEP', DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_ID.AsInteger, DMBorderoDeposito.fdtrnsBorderoDeposito);
    // Cancelar Mov Plano de Contas
    UClassMovimentoConta.CancelarMovimentacaoConta('BD.DEP', DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_ID.AsInteger, DMBorderoDeposito.fdtrnsBorderoDeposito);
  end;
  // Coloca Query em Edição e muda Status para CANCELADO
  if not(DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITO.State in [dsInsert, dsEdit]) then
    DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITO.Edit;
  DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_STATUS.AsString := 'C';
  DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITO.Post;

end;

function ExisteMovimentacaoChequeRecebidoSelecionado(var msg: string): Boolean;
var
  ExisteMovimentacao: Boolean;
  Query: TFDQuery;
begin
  // - Verificar se existe alguma movimentação após o processamento do borderô
  // para os Cheques Recebidos selecionados.
  ExisteMovimentacao := False;
  if (DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_QUANTIDADE_CHEQUE.AsInteger > 0) then
  begin
    Query := TFDQuery.Create(nil);
    try
      Query.Connection := DMBase.fdconBase;
      Query.Transaction := DMBorderoDeposito.fdtrnsBorderoDeposito;
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add('select ');
      Query.SQL.Add('  tb_cheque_recebido_item.chri_cheque_recebido, ');
      Query.SQL.Add('  tb_cheque_recebido_item.chri_sequencial, ');
      Query.SQL.Add('  (select max(tb_chr.chri_sequencial) ');
      Query.SQL.Add('   from tb_cheque_recebido_item tb_chr ');
      Query.SQL.Add('   where ');
      Query.SQL.Add('     (tb_chr.chri_empresa = tb_cheque_recebido_item.chri_empresa) and ');
      Query.SQL.Add('     (tb_chr.chri_cheque_recebido = tb_cheque_recebido_item.chri_cheque_recebido) ');
      Query.SQL.Add('   ) ultimo_sequencial ');
      Query.SQL.Add('from tb_cheque_recebido_item ');
      Query.SQL.Add('where ');
      Query.SQL.Add('  (tb_cheque_recebido_item.chri_empresa = :empresa) and ');
      Query.SQL.Add('  (tb_cheque_recebido_item.chri_origem_movimento = ''BD.DEP'') and ');
      Query.SQL.Add('  (tb_cheque_recebido_item.chri_origem_numero = :origem_numero) ');
      Query.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
      Query.ParamByName('origem_numero').AsInteger := DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_ID.AsInteger;
      Query.Open;
      if (Query.RecordCount > 0) then
      begin
        Query.First;
        while not(Query.Eof) do
        begin
          if (Query.FieldByName('ultimo_sequencial').AsInteger > Query.FieldByName('chri_sequencial').AsInteger) then
          begin
            msg := 'Não podemos cancelar o Borderô, existe outra movimentação para o Cheque Recebido: ' + Query.FieldByName('chri_cheque_recebido').AsString;
            ExisteMovimentacao := True;
            Result := ExisteMovimentacao;
            Exit;
          end;
          Query.Next;
        end;
      end;
      Query.Close;
    finally
      FreeAndNil(Query);
    end;
  end;
  Result := ExisteMovimentacao;
end;

function ExisteFechamentoMovCaixa(var msg: string): Boolean;
var
  ExisteMovimentacao: Boolean;
  Query: TFDQuery;
begin
  // - Verificar se existe alguma movimentação após o processamento do borderô
  // para os Cheques Recebidos selecionados.
  ExisteMovimentacao := False;
  if (DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_QUANTIDADE_CHEQUE.AsInteger > 0) then
  begin
    Query := TFDQuery.Create(nil);
    try
      Query.Connection := DMBase.fdconBase;
      Query.Transaction := DMBorderoDeposito.fdtrnsBorderoDeposito;
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add(' select first 1                                           ');
      Query.SQL.Add('     coalesce(tb_movimento_caixa.mov_id, 0) as mov_id     ');
      Query.SQL.Add(' from tb_movimento_caixa                                  ');
      Query.SQL.Add(' where                                                    ');
      Query.SQL.Add('       (tb_movimento_caixa.mov_empresa = :empresa)    ');
      Query.SQL.Add('    and                                                   ');
      Query.SQL.Add('       (tb_movimento_caixa.mov_fechamento > 0)            ');
      Query.SQL.Add('    and                                                   ');
      Query.SQL.Add('       (tb_movimento_caixa.mov_origem = ''BD.DEP'')       ');
      Query.SQL.Add('    and                                                   ');
      Query.SQL.Add('       (tb_movimento_caixa.mov_id_origem = :origem_numero) ');


      Query.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
      Query.ParamByName('origem_numero').AsInteger := DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_ID.AsInteger;
      Query.Open;

      Query.First;
      if (Query.FieldByName('mov_id').AsInteger > 0) then
      begin
        msg := 'Não podemos cancelar o Borderô, existe fechamento de caixa para movimentação: ' + Query.FieldByName('mov_id').AsString;
        ExisteMovimentacao := True;
      end;
      Query.Close;
    finally
      FreeAndNil(Query);
    end;
  end;
  Result := ExisteMovimentacao;
end;

procedure CancelarBaixaChequesRecebidos();
var
  Query: TFDQuery;
  objChequeEmitidoItem: TChequeRecebidoItem;
begin
  // Se existir cheque lançado no Borderô
  if (DMBorderoDeposito.fdqryLISTA_BORDERO_DEPOSITO_ITEM.RecordCount > 0) then
  begin
    Query := TFDQuery.Create(nil);
    try
      Query.Connection  := DMBase.fdconBase;
      Query.Transaction := DMBorderoDeposito.fdtrnsBorderoDeposito;
      DMBorderoDeposito.fdqryLISTA_BORDERO_DEPOSITO_ITEM.First;
      while not(DMBorderoDeposito.fdqryLISTA_BORDERO_DEPOSITO_ITEM.Eof) do
      begin
        // (1) - Inseri registro de cancelamento de cheque no tb_cheque_recebido_item
        // Alimentar Objeto ChequeRecebidoItem para inclusão do registro de Movimentação
        objChequeEmitidoItem := TChequeRecebidoItem.Create;
        try
          objChequeEmitidoItem.ChriChequeRecebido     := DMBorderoDeposito.fdqryLISTA_BORDERO_DEPOSITO_ITEMBDDC_CHEQUE_RECEBIDO.AsInteger;
          objChequeEmitidoItem.ChriAcao               := 'CN';
          objChequeEmitidoItem.ChriDtAcao             := getDate;
          objChequeEmitidoItem.ChriHistorico          := 'CANC BAIXA CHQ.REC: ' + DMBorderoDeposito.fdqryLISTA_BORDERO_DEPOSITO_ITEMCHR_NUMERO_CHEQUE.AsString + ' BD.DEP: ' + DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_ID.AsString;
          objChequeEmitidoItem.ChriDtLancamento       := getNow();
          objChequeEmitidoItem.ChriOrigemMovimento    := 'BD.DEP';
          objChequeEmitidoItem.ChriOrigemNumero       := DMBorderoDeposito.fdqryTB_BORDERO_DEPOSITOBDD_ID.AsInteger;
          objChequeEmitidoItem.ChriUsuario            := TGlobal.GetInstance.UsuId;
          // Incluir Movimentação para o Recebimento
          UClassChequeRecebido.CancelarBaixaChequeRecebido(objChequeEmitidoItem, DMBorderoDeposito.fdtrnsBorderoDeposito);

          // Lançar Movimentação na conta bancária
//          UClassBorderoDeposito.LancarMovimentacaoContaBancaria('D');
          UClassContaBancaria.ExcluirMovimentacaoContaBancaria('CHQ.REC', DMBorderoDeposito.fdqryLISTA_BORDERO_DEPOSITO_ITEMBDDC_CHEQUE_RECEBIDO.AsInteger, DMBorderoDeposito.fdtrnsBorderoDeposito);
        finally
          FreeAndNil(objChequeEmitidoItem);
        end;

        DMBorderoDeposito.fdqryLISTA_BORDERO_DEPOSITO_ITEM.Next;
      end;
      Query.Close;
    finally
      FreeAndNil(Query);
    end;
  end;
end;

procedure AbrirQueryRelatorioBorderoDeposito(pCodigo: Integer);
begin
  DMBorderoDeposito.fdqryRELATORIO_BORDERO_DEPOSITO.Close;
  DMBorderoDeposito.fdqryRELATORIO_BORDERO_DEPOSITO.ParamByName('bdd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBorderoDeposito.fdqryRELATORIO_BORDERO_DEPOSITO.ParamByName('bdd_id').AsInteger := pCodigo;
  DMBorderoDeposito.fdqryRELATORIO_BORDERO_DEPOSITO.Open();
end;

procedure FecharQueryRelatorioBorderoDeposito;
begin
  DMBorderoDeposito.fdqryRELATORIO_BORDERO_DEPOSITO.Close;
  if (DMBorderoDeposito.fdtrnsBorderoDeposito.Active) then
    DMBorderoDeposito.fdtrnsBorderoDeposito.Commit;
end;


end.
