unit UClassBorderoPagamento;

interface

uses UClassGlobal, UDMBorderoPagamento, System.SysUtils, DB, FireDAC.Comp.Client, UDMBase,
  UClassPlanoContas, UDMPlanoContas, UClassMovContaRealizado;

  procedure AbrirQueryLista;
  procedure FecharQueryLista();
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  procedure CalcularValorBordero(Acao: string);
  procedure BaixarPagamentos();
  procedure LancarMovimentacaoContaBancaria();
  procedure BaixarChequesRecebidos();
  procedure AtualizarBorderoPagamentoItem(valor_pago: Real; empresa, bordero_pagamento, sequencial: Integer);
  procedure FiltrarQueryBorderoPagamento(pBordero, pFornecedor, pDocumentoPag, pNumeroChequeEmitido, pNumeroChequeRecebido, pStatus :string; pDataInicial, pDataFinal: TDate);

  // movimentação de Caixa
  procedure LancarMovimentacaoCaixa();

  // Movimentação Plano de Contas
  procedure MovimentarConta(pHistorico: String; pContaDebito, pContaCredito: Integer; pValor: Currency);
  procedure LancarMovimentacaoPlanoContas();

  // Itens
  procedure AbrirQueryItens(pAberturaItem: TParametro);
  procedure FecharQueryItens();
  procedure IncluirBorderoPagamentoItem();
  function SequencialBorderoPagamentoItem(pBorderoPagamento: Integer): Integer;
  procedure ExcluirBorderoPagamentoItem(pBorderoPagamento: integer);

  // Selecionar Pagamentos
  procedure AbrirQuerySelecionarPagamentos(pAbertura: TParametro);
  procedure FecharQuerySelecionarPagamentos;
  procedure MarcarPagamentos(str: string);
  procedure FiltrarQuerySelecionarPagamentos(pBorderoPagamento, pFornecedor, pPlanoContas: Integer; pDataVenctoInicial, pDataVenctoFinal: TDate);

  // Cheques Emitidos
  procedure AbrirQueryChequesEmitidos(pAberturaCheque: TParametro);
  procedure FecharQueryChequesEmitidos();
  procedure ExcluirChequesEmitidosBorderoPagamento();

  // Cheques Recebidos
  procedure AbrirQueryChequesRecebidos(pAberturaCheque: TParametro);
  procedure FecharQueryChequesRecebidos();
  procedure FecharQueryChequesRecebidosCMC7();
  procedure IncluirBorderoPagamentoChequeRecebido();
  procedure IncluirBorderoPagamentoChequeRecebidoCMC7();
  function SequencialBorderoPagamentoChequeRecebido(pBorderoPagamento: Integer): Integer;
  procedure ExcluirBorderoPagamentoChequeRecebido(pBorderoPagamento: integer);
  function VerificarExisteChequeBordero(pBordero, pCheque: Integer): Boolean;

  // Transferência
  procedure AbrirQueryMovBancaria(pAbertura: TParametro);
  procedure FecharQueryMovBancaria();

  // Cancelar Bordero Recebimento
  procedure CancelarBordero();
  procedure CancelarMovBancaria();
  procedure CancelarChequesEmitidos();
  procedure CancelarBaixaChequesRecebidos();
  procedure CancelarPagamentosSelecionado();
  procedure ExcluiBaixaPagamentosSelecionado(pOrigem: string; pOrigemNumero: Integer);
  procedure AtualizarStatusPagamentos();

  function PodeCancelarBordero(var msg: string): Boolean;
  function ExisteMovimentacaoChequeEmitido(var msg: string): Boolean;
  function ExisteMovimentacaoPagamentoSelecionado(var msg: string): Boolean;
  function ExisteMovimentacaoPagamentoCriado(var msg: string): Boolean;
  function ExisteMovimentacaoChequeRecebidoSelecionado(var msg: string): Boolean;

  //Relatório
  procedure AbrirQueryRelatorioBorderoPagamento(pCodigo: Integer);
  procedure FecharQueryRelatorioBorderoPagamento;

  // Plano de Contas
  procedure AbrirQueryMovPlanoContas(pAbertura: TParametro);
  procedure FecharQueryMovPlanoContas();
  procedure AbrirQueryMovPlanoContasRealizado(pAbertura: TParametro);
  procedure FecharQueryMovPlanoContasRealizado();

  procedure ImprimirChequeEmitido(pBordero: Integer);

  //Configuração da impressão dos itens de borderô
  procedure AbrirQueryConf();
  procedure IniciarCadastroConf();
  procedure FinalizarCadastroConf(Botao: string);

  procedure AbrirQueryRelResumoBordero(pFornecedor: string; pDataInicial, pDataFinal: TDate);

  var
    vAcaoConf: string;
    QryAnteriorConf, QryNovoConf: TFDQuery;

implementation

uses UClassFornecedor, UClassPagamento, UClassChequeEmitido, UDMChequeRecebido,
  UClassChequeRecebido, UClassAuditoria, UClassContaBancaria,
  UClassMovimentoCaixa, UClassCaixa, UDMContaBancaria, UClassMovimentoConta, UDMPagamento;

procedure AbrirQueryLista;
begin
  DMBorderoPagamento.fdqryLISTA_BORDERO_PAG.ParamByName('bdp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBorderoPagamento.fdqryLISTA_BORDERO_PAG.ParamByName('bdp_dt_emissao').AsDate := getDate;
  DMBorderoPagamento.fdqryLISTA_BORDERO_PAG.Open();
end;

procedure FecharQueryLista;
begin
  DMBorderoPagamento.fdqryLISTA_BORDERO_PAG.Close;
  if (DMBorderoPagamento.fdtrnsBorderoPagamento.Active) then
    DMBorderoPagamento.fdtrnsBorderoPagamento.Commit;
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  // Abrir Query Lista Itens
  UClassBorderoPagamento.AbrirQueryItens(pAbertura);
  // Abrir Query Lista Cheques Recebidos
  UClassBorderoPagamento.AbrirQueryChequesRecebidos(pAbertura);
  // Abrir Query Lista Cheques Emitidos
  UClassBorderoPagamento.AbrirQueryChequesEmitidos(pAbertura);
  // Abrir Query Lista Mov. Conta Bancaria
  UClassBorderoPagamento.AbrirQueryMovBancaria(pAbertura);
  // Abrir Query Lista Mov. Conta
  UClassBorderoPagamento.AbrirQueryMovPlanoContas(pAbertura);
  // Abrir Query Lista Mov. Conta Realizado
  UClassBorderoPagamento.AbrirQueryMovPlanoContasRealizado(pAbertura);

  // Abrir Query para manutenção do Pagamento
  DMBorderoPagamento.fdqryTB_BORDERO_PAG.Close;
  DMBorderoPagamento.fdqryTB_BORDERO_PAG.ParamByName('bdp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBorderoPagamento.fdqryTB_BORDERO_PAG.ParamByName('bdp_id').AsInteger := pAbertura.pInteger01;
  DMBorderoPagamento.fdqryTB_BORDERO_PAG.Open;

  //Abrir query de Configuração
  UClassBorderoPagamento.AbrirQueryConf;

end;

procedure AbrirQueryLookups();
begin
  // Abrir Query para Lookup com Fornecedor
  UClassfornecedor.AbrirQueryPesquisa;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  mensagem: string;
  vBorderoID, vBorderoDesc: string; // Variavel para armazenar ID e Nome para Auditoria
  vFornecedor: TFornecedor;
begin
  if (Botao <> 'CAN') then
  begin
    vBorderoID   := DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_ID.AsString;
    if (DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_FORNECEDOR.AsInteger > 0) then
    begin
      vFornecedor := UClassFornecedor.RetornarDadosFornecedor(DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_FORNECEDOR.AsInteger);
      try
        vBorderoDesc := 'RECEBIDO DE: ' + vFornecedor.ForRSocialNome;
      finally
        FreeAndNil(vFornecedor);
      end;
    end;
  end;
  if (Botao = 'SALVAR') then
  begin
    // Calcular totais Bordero
    UClassBorderoPagamento.CalcularValorBordero(Acao);
    // Gravar Bordero Recebimento
    if (DMBorderoPagamento.fdqryTB_BORDERO_PAG.State in [dsEdit, dsInsert]) then
      DMBorderoPagamento.fdqryTB_BORDERO_PAG.Post;

    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      UClassAuditoria.AuditarQuery('TB_BORDERO_PAGAMENTO', 'BODERÔ DE PAGAMENTO', vBorderoID, vBorderoDesc, Acao, getNow, Nil, Nil, DMBorderoPagamento.fdtrnsBorderoPagamento, TGlobal.GetInstance.UsuId);
    end;
    // Comitar e fechar Transação
    if (DMBorderoPagamento.fdtrnsBorderoPagamento.Active) then
      DMBorderoPagamento.fdtrnsBorderoPagamento.Commit;
  end
  else
  if (Botao = 'CON') then
  begin
    if (Acao = 'I') or (Acao = 'A')  then
    begin
      // Calcular totais Bordero
      UClassBorderoPagamento.CalcularValorBordero(Acao);
      // Lançar Movimentação do Caixa
      if (DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_CAIXA.AsInteger > 0) then
      begin
        UClassBorderoPagamento.LancarMovimentacaoCaixa;
      end;
      // Baixar Pagamentos
      UClassBorderoPagamento.BaixarChequesRecebidos();
      // Baixar Pagamentos
      UClassBorderoPagamento.BaixarPagamentos();

      // Lançar Movimentação do Plano de Contas
      if (DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_CONTA.AsInteger > 0) then
      begin
        DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_ITEM.Refresh;
        UClassBorderoPagamento.CalcularValorBordero(Acao);
        UClassBorderoPagamento.LancarMovimentacaoPlanoContas;
      end;

      DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_STATUS.AsString := 'A';
      // Gravar Bordero Pagamento
      if (DMBorderoPagamento.fdqryTB_BORDERO_PAG.State in [dsEdit, dsInsert]) then
        DMBorderoPagamento.fdqryTB_BORDERO_PAG.Post;
    end
    else
    if (Acao = 'V') then
    begin
      if (DMBorderoPagamento.fdqryTB_BORDERO_PAG.State in [dsEdit, dsInsert]) then
        DMBorderoPagamento.fdqryTB_BORDERO_PAG.Post;
    end
    else
    if (Acao = 'E') then     // EXCLUSÃO DESABILITADO
    begin
       // Excluir Movimentações dos Pagamento
       //Excluir Créditos Gerados
       // Excluir Bordero Pagamento Itens
      //UClassBorderoPagamento.ExcluirBorderoPagamentoItem(DMBorderoPagamento.fdqryTB_BORDERO_RECBDR_ID.AsInteger);
      // Excluir Cheques Recebidos do Borderô
      //UClassBorderoPagamento.ExcluirChequesBorderoRecebimento(DMBorderoPagamento.fdqryTB_BORDERO_RECBDR_ID.AsInteger);
      // Excluir Mov Bancária do Borderô
      UClassContaBancaria.ExcluirMovimentacaoContaBancaria('BD.PAG', DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_ID.AsInteger, DMBorderoPagamento.fdtrnsBorderoPagamento, False);

      // Excluir Pagamento
      DMBorderoPagamento.fdqryTB_BORDERO_PAG.Delete;
    end
    else
    if (Acao = 'C') then
    begin
     {
      ( 1°) - Verificar se o borderô pode ser cancelado
         ( ) - O Borderô foi lançado dentro do mês corrente
         ( ) - O Borderô tem cheques, os cheques foram utilizados em outro processamento
         ( ) - O Borderô criou um Pagamento [CR - JR], o Pagamento criado foi utilizado?
         ( ) - Algum dos Pagamentos selecionados tiveram movimentação posterior ao borderô?
      }
      if not(PodeCancelarBordero(mensagem)) then
        raise Exception.Create(mensagem);
      {
       ( 2°) - Excutar os seguintes passos para cancelar o Borderô
         ( ) - Se foram lançados cheques no Borderô, primeiro cancelar os cheques lançados.
         ( ) - Cancelar a baixa de todos Pagamentos selecionados
         ( ) - Cancelar os documentos de Juros ou Crédito criados no borderô
         ( ) - Cancelar o Boderô
      }
      CancelarBordero();
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      UClassAuditoria.AuditarQuery('TB_BORDERO_PAGAMENTO', 'BODERÔ DE PAGAMENTO', vBorderoID, vBorderoDesc, Acao, getNow, Nil, Nil, DMBorderoPagamento.fdtrnsBorderoPagamento, TGlobal.GetInstance.UsuId);
    end;
    // Comitar e fechar Transação
    if (DMBorderoPagamento.fdtrnsBorderoPagamento.Active) then
      DMBorderoPagamento.fdtrnsBorderoPagamento.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (Acao = 'I') then
    begin
      if (not(DMBorderoPagamento.fdqryTB_BORDERO_PAG.Active)) then
        Exit;
      // Excluir baixa nos Pagamentos
      ExcluiBaixaPagamentosSelecionado('BD.PAG', DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_ID.AsInteger);
      // Excluir Bordero Pagamento Itens
      UClassBorderoPagamento.ExcluirBorderoPagamentoItem(DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_ID.AsInteger);
      // Excluir Cheques Emitidos do Borderô
      UClassBorderoPagamento.ExcluirChequesEmitidosBorderoPagamento();
      // Excluir Cheques Recebidos do Borderô
      UClassBorderoPagamento.ExcluirBorderoPagamentoChequeRecebido(DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_ID.AsInteger);
      // Excluir Mov Bancária do Borderô
      UClassContaBancaria.ExcluirMovimentacaoContaBancaria('BD.PAG', DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_ID.AsInteger, DMBorderoPagamento.fdtrnsBorderoPagamento, False);
      // Excluir Mov Bancária do Borderô
      UClassMovimentoConta.ExcluirMovimentacaoConta('BD.PAG', DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_ID.AsInteger, DMBorderoPagamento.fdtrnsBorderoPagamento);
      // Cancelar Movimentação Caixa
      UClassMovimentoCaixa.CancelarMovimentacaoCaixa('BD.PAG', DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_ID.AsInteger, DMBorderoPagamento.fdtrnsBorderoPagamento);
      // Excluir Usuairio
      DMBorderoPagamento.fdqryTB_BORDERO_PAG.Delete;
      if (DMBorderoPagamento.fdtrnsBorderoPagamento.Active) then
        DMBorderoPagamento.fdtrnsBorderoPagamento.Commit;
    end
    else
    begin
      if (DMBorderoPagamento.fdqryTB_BORDERO_PAG.State in [dsEdit]) then
        DMBorderoPagamento.fdqryTB_BORDERO_PAG.Cancel;
      if (DMBorderoPagamento.fdtrnsBorderoPagamento.Active) then
        DMBorderoPagamento.fdtrnsBorderoPagamento.Rollback;
    end;
  end;
  // Fechar Query Lista Itens
  UClassBorderoPagamento.FecharQueryItens;
  // Fechar Query Lista Cheques Emitidos
  UClassBorderoPagamento.FecharQueryChequesEmitidos;
  // Fechar Query Lista Cheques Recebidos
  UClassBorderoPagamento.FecharQueryChequesRecebidos;
  // Fechar Query Lista Mov Bancaria
  UClassBorderoPagamento.FecharQueryMovBancaria;
  // Fechar Query Lista Mov Conta
  UClassBorderoPagamento.FecharQueryMovPlanoContasRealizado;
  // Fechar Query Manutenção Pagamento
  DMBorderoPagamento.fdqryBORDERO_PAG_CONFIG.Close;
  DMBorderoPagamento.fdqryTB_BORDERO_PAG.Close;
  // Fechar Query Lookup
  UClassFornecedor.FecharQueryPesquisa;

  // Comita transação da conta bancaria
  // Os Movimentos de Conta bancaria traalham com CommitRetaining por isso é importante esse commit para fechar a transação
  if (DMContaBancaria.fdtrnsContaBancaria.Active) then
    DMContaBancaria.fdtrnsContaBancaria.Commit;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
var
  vobjCaixa: TCaixa;
begin
  if (DMBorderoPagamento.fdtrnsBorderoPagamento.Active) then
    DMBorderoPagamento.fdtrnsBorderoPagamento.Commit;

  DMBorderoPagamento.fdtrnsBorderoPagamento.StartTransaction;
  DMBorderoPagamento.fdqryTB_BORDERO_PAG.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMBorderoPagamento.fdqryTB_BORDERO_PAG.Insert;

    // 3 - Buscar o ultimo sequencial
    DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_BORDERO_PAGAMENTO');

    // 4 - Preecher os campos chave
    DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_STATUS.AsString := 'D';
    DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_DT_LANCAMENTO.AsDateTime := getNow;
    DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_DT_EMISSAO.AsDateTime := getDate;
    DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_QTDE_CHEQUE_EMITIDO.AsFloat := 0;
    DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_VALOR_CHEQUE_EMITIDO.AsFloat := 0;
    DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_QUANTIDADE_PAGAMENTO.AsFloat := 0;
    DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_VALOR_PAGAMENTO.AsFloat := 0;
    DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_QUANTIDADE_CREDITO.AsFloat := 0;
    DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_VALOR_CREDITO.AsFloat := 0;
    DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_QUANTIDADE_JUROS.AsFloat := 0;
    DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_VALOR_JUROS.AsFloat := 0;
    DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_QTDE_CHEQUE_REC.AsFloat := 0;
    DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_VALOR_PAGO_CHEQUE_REC.AsFloat := 0;
    DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_VALOR_PAGO_DINHEIRO.AsFloat := 0;
    DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_VALOR_PAGO_CARTAO.AsFloat := 0;
    DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_VALOR_PAGO_TOTAL.AsFloat := 0;
    DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_USUARIO.AsInteger := TGlobal.GetInstance.UsuId;

    // Buscar Caxa Padrão
    if (TGlobal.GetInstance.EmpcCaixaPadrao > 0) then
      DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_CAIXA.AsInteger := TGlobal.GetInstance.EmpcCaixaPadrao;


    // Buscar Caixa vinculado a Usuario
    vobjCaixa := UClassCaixa.RetornaDadosCaixa(0, DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_USUARIO.AsInteger);
    try
      if (vobjCaixa.PCaxId > 0) then
        DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_CAIXA.AsInteger := vobjCaixa.PCaxId;
    finally
      FreeAndNil(vobjCaixa);
    end;

    // 5 - Aplicar um commit não cíclico
    DMBorderoPagamento.fdqryTB_BORDERO_PAG.Post;
    if (DMBorderoPagamento.fdtrnsBorderoPagamento.Active) then
      DMBorderoPagamento.fdtrnsBorderoPagamento.CommitRetaining;

    // 6 - Colocar o dataset em modo de edição
    DMBorderoPagamento.fdqryTB_BORDERO_PAG.Edit;

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMBorderoPagamento.fdqryTB_BORDERO_PAG.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C')  then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

procedure CalcularValorBordero(Acao: string);
begin
  if ((Acao = 'I') or (Acao = 'A')) then
  begin
    // CalcularValorBordero
    DMBorderoPagamento.fdqryTB_BORDERO_PAG.OnCalcFields(DMBorderoPagamento.fdqryTB_BORDERO_PAG);
    // Mov. Conta Bancária
    DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_VALOR_MOV_BANCARIA.AsCurrency := DMBorderoPagamento.fdqryTB_BORDERO_PAGFC_VALOR_MOV_BANCARIA.AsCurrency;
    // Cheques Emitidos
    DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_QTDE_CHEQUE_EMITIDO.AsInteger := DMBorderoPagamento.fdqryTB_BORDERO_PAGFC_QTDE_CHEQUE_EMI.AsInteger;
    DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_VALOR_CHEQUE_EMITIDO.AsFloat := DMBorderoPagamento.fdqryTB_BORDERO_PAGFC_VALOR_CHEQUE_EMI.AsFloat;
    // Cheques Recebidos
    DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_QTDE_CHEQUE_REC.AsInteger := DMBorderoPagamento.fdqryTB_BORDERO_PAGFC_QTDE_CHEQUE_REC.AsInteger;
    DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_VALOR_PAGO_CHEQUE_REC.AsFloat := DMBorderoPagamento.fdqryTB_BORDERO_PAGFC_VALOR_CHEQUE_REC.AsFloat;
    // Pagamentos
    DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_QUANTIDADE_PAGAMENTO.AsInteger := DMBorderoPagamento.fdqryTB_BORDERO_PAGFC_QTDE_PAGAMENTO.AsInteger;
    DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_VALOR_PAGAMENTO.AsFloat := DMBorderoPagamento.fdqryTB_BORDERO_PAGFC_VALOR_PAGAMENTO.AsFloat;
    // Crédito
    DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_QUANTIDADE_CREDITO.AsInteger := DMBorderoPagamento.fdqryTB_BORDERO_PAGFC_QTDE_CREDITO.AsInteger;
    DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_VALOR_CREDITO.AsFloat := DMBorderoPagamento.fdqryTB_BORDERO_PAGFC_VALOR_CREDITO.AsFloat;
    // Juros
    DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_QUANTIDADE_JUROS.AsInteger := DMBorderoPagamento.fdqryTB_BORDERO_PAGFC_QTDE_JUROS.AsInteger;
    DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_VALOR_JUROS.AsFloat := DMBorderoPagamento.fdqryTB_BORDERO_PAGFC_VALOR_JUROS.AsFloat;
    // Total à pagar
    DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_VALOR_TOTAL_PAGAR.AsFloat :=  DMBorderoPagamento.fdqryTB_BORDERO_PAGFC_TOTAL_PAGAR.AsFloat;
    // Total à pago
    DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_VALOR_PAGO_TOTAL.AsFloat :=  DMBorderoPagamento.fdqryTB_BORDERO_PAGFC_TOTAL_PAGO.AsFloat;
  end;
end;

procedure BaixarPagamentos();
var
  ValorPago, ValorPagoItem, ValorControleMoeda, ValorPagoMoeda: Real;
  ObjPagamentoItem: TPagamentoItem;
  ObjPagamento: TPagamento;
  ObjMovCaixa: TMovimentoCaixa;
  objCaixa: TCaixa;
  vObjTipoMoeda: Array  of TEspecieMoeda;
  i, j: Integer;
begin
  try
     // VERIFICAR SE EXISTE CRÉDITO, SE EXISTIR BAIXAR OS CRÉDITOS PRIMEIRO
    DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_ITEM.First;
    while not(DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_ITEM.Eof) do
    begin
      if (DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_ITEMPAG_TIPO.AsString = 'CR') then
      begin
        ObjPagamentoItem := TPagamentoItem.Create;
        try
          // Alimentar Objeto para passar por parametro
          ObjPagamentoItem.PitPagamento := DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_ITEMBPI_PAGAMENTO.AsInteger;
          ObjPagamentoItem.PitAcao := 'PG';
          ObjPagamentoItem.PitDtAcao := DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_DT_EMISSAO.AsDateTime;
          ObjPagamentoItem.PitDtLancamento := DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_DT_LANCAMENTO.AsDateTime;
          ObjPagamentoItem.PitValor := DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_ITEMBPI_VALOR_ABERTO.AsFloat;
          ObjPagamentoItem.PitHistorico := 'BAIXADO PELO BORDERÔ NR: '+DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_ID.AsString;
          ObjPagamentoItem.PitOrigemMovimento := 'BD.PAG';
          ObjPagamentoItem.PitOrigemNumero := DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_ID.AsInteger;
          ObjPagamentoItem.PitUsuario := TGlobal.GetInstance.UsuId;
          // Lançar Baixa no pagamento
          UClassPagamento.LancarBaixaPagamento(ObjPagamentoItem, DMBorderoPagamento.fdtrnsBorderoPagamento);
        finally
          FreeAndnil(ObjPagamentoItem);
        end;
        // Atualizar Bordero Pagamento Item (Valor Pago)
        UClassBorderoPagamento.AtualizarBorderoPagamentoItem(DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_ITEMBPI_VALOR_ABERTO.AsFloat,
                                                             DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_ITEMBPI_EMPRESA.AsInteger,
                                                             DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_ITEMBPI_BORDERO_PAGAMENTO.AsInteger,
                                                             DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_ITEMBPI_SEQUENCIAL.AsInteger);
      end;
      DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_ITEM.Next;
    end;

    i := 0;
    if (DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_VALOR_CREDITO.AsCurrency > 0) then
    begin
      SetLength(vObjTipoMoeda, i + 1);
      vObjTipoMoeda[i].EspMoeda   := 'CR';
      vObjTipoMoeda[i].EspValor   := DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_VALOR_CREDITO.AsCurrency;
      i := i + 1;
    end;
    if (DMBorderoPagamento.fdqryTB_BORDERO_PAGFC_TOTAL_CHEQUE.AsCurrency > 0) then
    begin
      SetLength(vObjTipoMoeda, i + 1);
      vObjTipoMoeda[i].EspMoeda   := 'CH';
      vObjTipoMoeda[i].EspValor   := DMBorderoPagamento.fdqryTB_BORDERO_PAGFC_TOTAL_CHEQUE.AsCurrency;
      i := i + 1;
    end;
    if (DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_VALOR_MOV_BANCARIA.AsCurrency > 0) then
    begin
      SetLength(vObjTipoMoeda, i + 1);
      vObjTipoMoeda[i].EspMoeda   := 'TB';
      vObjTipoMoeda[i].EspValor   := DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_VALOR_MOV_BANCARIA.AsCurrency;
      i := i + 1;
    end;
    if (DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_VALOR_PAGO_CARTAO.AsCurrency > 0) then
    begin
      SetLength(vObjTipoMoeda, i + 1);
      vObjTipoMoeda[i].EspMoeda   := 'CC';
      vObjTipoMoeda[i].EspValor   := DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_VALOR_PAGO_CARTAO.AsCurrency;
      i := i + 1;
    end;
    if (DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_VALOR_PAGO_DINHEIRO.AsCurrency > 0) then
    begin
      SetLength(vObjTipoMoeda, i + 1);
      vObjTipoMoeda[i].EspMoeda   := 'DN';
      vObjTipoMoeda[i].EspValor   := DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_VALOR_PAGO_DINHEIRO.AsCurrency;
      i := i + 1;
    end;

    ValorPago := DMBorderoPagamento.fdqryTB_BORDERO_PAGFC_TOTAL_PAGO.AsFloat;

    DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_ITEM.First;
    while not(DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_ITEM.Eof) do
    begin
      if not(DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_ITEMPAG_TIPO.AsString = 'CR') then
      begin
        if (ValorPago > 0) then
        begin
          ValorPagoItem := DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_ITEMBPI_VALOR_ABERTO.AsFloat;
          if (ValorPago > ValorPagoItem) then
          begin
            ValorPago := ValorPago - ValorPagoItem;
          end
          else
          begin
            ValorPagoItem := ValorPago;
            ValorPago := 0;
          end;

          ValorControleMoeda := 0;
          j := 0;

          while (TGlobal.GetInstance.Arredondar(ValorControleMoeda, 2) < TGlobal.GetInstance.Arredondar(ValorPagoItem, 2)) do
          begin
            for j := Low(vObjTipoMoeda) to High(vObjTipoMoeda) do
            begin
              if (vObjTipoMoeda[j].EspValor <= 0) or (ValorControleMoeda = ValorPagoItem)then
                Continue;

              if (vObjTipoMoeda[j].EspValor > (ValorPagoItem - ValorControleMoeda)) then
                ValorPagoMoeda := ValorPagoItem - ValorControleMoeda
              else
                ValorPagoMoeda :=  vObjTipoMoeda[j].EspValor;

              vObjTipoMoeda[j].EspValor := vObjTipoMoeda[j].EspValor - ValorPagoMoeda;
              ValorControleMoeda := ValorControleMoeda + ValorPagoMoeda;

              ObjPagamentoItem := TPagamentoItem.Create;
              try
                // Alimentar Objeto para passar por parametro
                ObjPagamentoItem.PitPagamento := DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_ITEMBPI_PAGAMENTO.AsInteger;
                ObjPagamentoItem.PitAcao := 'PG';
                ObjPagamentoItem.PitDtAcao := DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_DT_EMISSAO.AsDateTime;
                ObjPagamentoItem.PitDtLancamento := DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_DT_LANCAMENTO.AsDateTime;
                ObjPagamentoItem.PitValor := ValorPagoMoeda;
                ObjPagamentoItem.PitHistorico := 'BAIXADO PELO BORDERÔ NR: '+DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_ID.AsString;
                ObjPagamentoItem.PitOrigemMovimento := 'BD.PAG';
                ObjPagamentoItem.PitOrigemNumero := DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_ID.AsInteger;
                ObjPagamentoItem.PitUsuario := TGlobal.GetInstance.UsuId;
                ObjPagamentoItem.PitEspecieMoeda := vObjTipoMoeda[j].EspMoeda;
                // Lançar Baixa no Pagamento
                UClassPagamento.LancarBaixaPagamento(ObjPagamentoItem, DMBorderoPagamento.fdtrnsBorderoPagamento);
              finally
                FreeAndnil(ObjPagamentoItem);
              end;

            end;
          end;

          UClassBorderoPagamento.AtualizarBorderoPagamentoItem(ValorPagoItem,
                                                                  DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_ITEMBPI_EMPRESA.AsInteger,
                                                                  DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_ITEMBPI_BORDERO_PAGAMENTO.AsInteger,
                                                                  DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_ITEMBPI_SEQUENCIAL.AsInteger);

          UClassMovContaRealizado.LancarMovContaRealizado('BD.PAG', 'PAG',
                                                          DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_ITEMBPI_BORDERO_PAGAMENTO.AsInteger,
                                                          DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_ITEMBPI_PAGAMENTO.AsInteger,
                                                          ValorPagoItem, DMBorderoPagamento.fdtrnsBorderoPagamento);
        end;
      end;
      DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_ITEM.Next;
    end;

    // Se houver Diferença Lançar o valor da diferença positiva como crédito
    if (DMBorderoPagamento.fdqryTB_BORDERO_PAGFC_TOTAL_DIFERENCA.AsFloat > 0) then
    begin
      // Se Usuário escolheu gerar Crédito
      if (DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_GERA_CREDITO.AsString = 'S') then
      begin
        j := 0;
        for j := Low(vObjTipoMoeda) to High(vObjTipoMoeda) do
        begin
          if (vObjTipoMoeda[j].EspValor <= 0) then
            Continue;
          ObjPagamento := TPagamento.Create;
          try
            ObjPagamento.PagTipo := 'CR';
            ObjPagamento.PagStatus := 'AB';
            ObjPagamento.PagFornecedor := DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_FORNECEDOR.AsInteger;
            ObjPagamento.PagDtEmissao := DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_DT_EMISSAO.AsDateTime;
            ObjPagamento.PagDtVencimento := DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_DT_EMISSAO.AsDateTime + 30;
            ObjPagamento.PagDtLancamento := getNow;
            ObjPagamento.PagDocumento := DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_ID.AsString + '-CR';
            ObjPagamento.PagValor := vObjTipoMoeda[j].EspValor;;
            ObjPagamento.PagValorDesconto := 0;
            ObjPagamento.PagValorAcrescimo := 0;
            ObjPagamento.PagUsuario := TGlobal.GetInstance.UsuId;
            ObjPagamento.PagAberto := 'S';
            ObjPagamento.PagObservacao := 'INCLUSÃO DE CREDITO PELO BORDERO DE PAGAMENTO: '+DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_ID.AsString;
            ObjPagamento.PagOrigem := 'BD.PAG';
            ObjPagamento.PagIdOrigem := DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_ID.AsInteger;
            ObjPagamento.PagEspecieMoeda := vObjTipoMoeda[j].EspMoeda;
            UClassPagamento.IncluirPagamento(ObjPagamento, DMBorderoPagamento.fdtrnsBorderoPagamento);
          finally
            FreeAndNil(ObjPagamento);
          end;
        end;
      end
      else // Se Usuário escolheu dar troco
      if (DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_GERA_CREDITO.AsString = 'T') then
      begin
        ObjMovCaixa := TMovimentoCaixa.Create;
        try
          // Alimentar Objeto para passar por parametro
          ObjMovCaixa.MovCaixa         := DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_CAIXA_TROCO.AsInteger;
          ObjMovCaixa.MovDebitoCredito := 'C';
          ObjMovCaixa.MovDtEmissao     := getDate;
          ObjMovCaixa.MovValor         := DMBorderoPagamento.fdqryTB_BORDERO_PAGFC_TOTAL_DIFERENCA.AsFloat;
          ObjMovCaixa.MovCompensado    := 'S';
          ObjMovCaixa.MovStatus        := 'P';
          ObjMovCaixa.MovDtCompensado  := DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_DT_EMISSAO.AsDateTime;
          ObjMovCaixa.MovDtAgendado    := DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_DT_EMISSAO.AsDateTime;
          ObjMovCaixa.MovUsuario       := TGlobal.GetInstance.UsuId;
          ObjMovCaixa.MovDtLancamento  := getNow;
          ObjMovCaixa.MovHistorico     := 'DEBITO REF TROCO BD.PAG: ' + DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_ID.AsString;
          ObjMovCaixa.MovObservacao    := EmptyStr;
          ObjMovCaixa.MovOrigem        := 'BD.PAG';
          ObjMovCaixa.MovEspecieMoeda  := 'DN';
          ObjMovCaixa.MovIdOrigem      := DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_ID.AsInteger;
          ObjMovCaixa.MovFornecedor       := DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_FORNECEDOR.AsInteger;
          // Lançar movimentação conta bancária
          UClassMovimentoCaixa.IncluirMovimentacaoCaixa(ObjMovCaixa, DMBorderoPagamento.fdtrnsBorderoPagamento);
        finally
          FreeAndnil(ObjMovCaixa);
        end;

        objCaixa := UClassCaixa.RetornaDadosCaixa(DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_CAIXA_TROCO.AsInteger);
        try
          if (objCaixa.PCaxContaAtivo > 0) and (DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_VALOR_PAGO_DINHEIRO.AsCurrency > 0) then
            MovimentarConta('TROCO', DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_CONTA.AsInteger, objCaixa.PCaxContaAtivo, DMBorderoPagamento.fdqryTB_BORDERO_PAGFC_TOTAL_DIFERENCA.AsFloat);
        finally
          FreeAndNil(objCaixa);
        end;

      end;
    end;
  except
    on E : Exception do
    begin
      raise Exception.Create('Erro Baixar Pagamento' + E.Message);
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
    ObjContaBancariaMov.CbcmBanco         := DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_CHEQUECHR_BANCO.AsString;
    ObjContaBancariaMov.CbcmBancoAgencia  := DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_CHEQUECHR_NUMERO_AGENCIA.AsString;
    ObjContaBancariaMov.CbcmNumeroConta   := DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_CHEQUECHR_NUMERO_CONTA.AsString;
    ObjContaBancariaMov.CbcmDebitoCredito := 'C';
    ObjContaBancariaMov.CbcmDtEmissao     := getDate;
    ObjContaBancariaMov.CbcmValor         := DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_CHEQUECHR_VALOR_CHEQUE.AsCurrency;
    ObjContaBancariaMov.CbcmCompensado    := 'S';
    ObjContaBancariaMov.CbcmDtCompensado  := getDate;
    ObjContaBancariaMov.CbcmDtAgendado    := 0;
    ObjContaBancariaMov.CbcmUsuario       := TGlobal.GetInstance.UsuId;
    ObjContaBancariaMov.CbcmDtLancamento  := getNow;
    ObjContaBancariaMov.CbcmHistorico     := 'CREDITO REF DO CHQ.REC: ' + DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_CHEQUECHR_NUMERO_CHEQUE.AsString + ' BAIXADO NO BORDERO: ' + DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_ID.AsString;
    ObjContaBancariaMov.CbcmObservacao    := EmptyStr;
    ObjContaBancariaMov.CbcmOrigem        := 'CHQ.REC';
    ObjContaBancariaMov.CbcmIdOrigem      := DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_CHEQUECHR_ID.AsInteger;

    // Lançar movimentação conta bancária
    UClassContaBancaria.IncluirMovimentacaoContaBancaria('I', ObjContaBancariaMov, DMBorderoPagamento.fdtrnsBorderoPagamento);
  finally
    FreeAndnil(ObjContaBancariaMov);
  end;
end;

procedure BaixarChequesRecebidos();
var
  ObjChequeRecebidoItem: TChequeRecebidoItem;
begin
  try
     // VERIFICAR SE EXISTE CRÉDITO, SE EXISTIR BAIXAR OS CRÉDITOS PRIMEIRO
    DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_CHEQUE.First;
    while not(DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_CHEQUE.Eof) do
    begin
      ObjChequeRecebidoItem := TChequeRecebidoItem.Create;
      try
        // Alimentar Objeto para passar por parametro
        ObjChequeRecebidoItem.ChriChequeRecebido := DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_CHEQUEBPIC_CHEQUE_RECEBIDO.AsInteger;
        ObjChequeRecebidoItem.ChriAcao := 'CP';
        ObjChequeRecebidoItem.ChriDtAcao := DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_DT_EMISSAO.AsDateTime;
        ObjChequeRecebidoItem.ChriDtLancamento := DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_DT_LANCAMENTO.AsDateTime;
        ObjChequeRecebidoItem.ChriHistorico := 'BAIXADO PELO BORDERÔ NR: '+DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_ID.AsString;
        ObjChequeRecebidoItem.ChriOrigemMovimento := 'BD.PAG';
        ObjChequeRecebidoItem.ChriOrigemNumero := DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_ID.AsInteger;
        ObjChequeRecebidoItem.ChriUsuario := TGlobal.GetInstance.UsuId;
        // Lançar Baixa no pagamento
        UClassChequeRecebido.BaixarChequeRecebido(ObjChequeRecebidoItem, DMBorderoPagamento.fdtrnsBorderoPagamento);
        
      finally
        FreeAndnil(ObjChequeRecebidoItem);
      end;
      DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_CHEQUE.Next;
    end;
  except
    on E : Exception do
    begin
      raise Exception.Create('Erro Baixar Cheques Recebidos' + E.Message);
    end;
  end;
end;

procedure AtualizarBorderoPagamentoItem(valor_pago: Real; empresa, bordero_pagamento, sequencial: Integer);
var
  Query: TFDQuery;
begin
  // Atualizar Bordero Recebimento Item
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBorderoPagamento.fdtrnsBorderoPagamento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('update tb_bordero_pagamento_item ');
    Query.SQL.Add('set tb_bordero_pagamento_item.bpi_valor_pago = :bpi_valor_pago ');
    Query.SQL.Add('where (tb_bordero_pagamento_item.bpi_empresa = :bpi_empresa) and ');
    Query.SQL.Add('      (tb_bordero_pagamento_item.bpi_bordero_pagamento = :bpi_bordero_pagamento) and ');
    Query.SQL.Add('      (tb_bordero_pagamento_item.bpi_sequencial = :bpi_sequencial) ');
    Query.ParamByName('bpi_valor_pago').AsFloat := valor_pago;
    Query.ParamByName('bpi_empresa').AsInteger := empresa;
    Query.ParamByName('bpi_bordero_pagamento').AsInteger := bordero_pagamento;
    Query.ParamByName('bpi_sequencial').AsInteger := sequencial;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure FiltrarQueryBorderoPagamento(pBordero, pFornecedor, pDocumentoPag, pNumeroChequeEmitido, pNumeroChequeRecebido, pStatus :string; pDataInicial, pDataFinal: TDate);
var
  SqlPadrao: String;
begin
  DMBorderoPagamento.fdqryLISTA_BORDERO_PAG.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMBorderoPagamento.fdqryLISTA_BORDERO_PAG);
  DMBorderoPagamento.fdqryLISTA_BORDERO_PAG.SQL.Clear;
  DMBorderoPagamento.fdqryLISTA_BORDERO_PAG.SQL.Add(SqlPadrao);
  DMBorderoPagamento.fdqryLISTA_BORDERO_PAG.SQL.Add(' where ( tb_bordero_pagamento.bdp_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');

  if (pBordero <> EmptyStr) then
    DMBorderoPagamento.fdqryLISTA_BORDERO_PAG.SQL.Add(' and ( tb_bordero_pagamento.bdp_id = ' + pBordero + ')' );

  if (pFornecedor <> EmptyStr) then
    DMBorderoPagamento.fdqryLISTA_BORDERO_PAG.SQL.Add(' and ( tb_bordero_pagamento.bdp_fornecedor = ' + pFornecedor + ')' );

  if (pStatus <> EmptyStr) then
    DMBorderoPagamento.fdqryLISTA_BORDERO_PAG.SQL.Add(' and ( tb_bordero_pagamento.bdp_status = ''' + pStatus + ''')' );

  if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial)) then
    DMBorderoPagamento.fdqryLISTA_BORDERO_PAG.SQL.Add(' and ( tb_bordero_pagamento.bdp_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );


  if (pDocumentoPag <> EmptyStr) then
  begin
    DMBorderoPagamento.fdqryLISTA_BORDERO_PAG.SQL.Add(' and (tb_bordero_pagamento.bdp_id in (select distinct(tb_bordero_pagamento_item.bpi_bordero_pagamento) ');
    DMBorderoPagamento.fdqryLISTA_BORDERO_PAG.SQL.Add(' from tb_bordero_pagamento_item ');
    DMBorderoPagamento.fdqryLISTA_BORDERO_PAG.SQL.Add(' left outer join tb_pagamento on');
    DMBorderoPagamento.fdqryLISTA_BORDERO_PAG.SQL.Add('  (tb_bordero_pagamento_item.bpi_pagamento = tb_pagamento.pag_id) ');
    DMBorderoPagamento.fdqryLISTA_BORDERO_PAG.SQL.Add('  and (tb_bordero_pagamento_item.bpi_empresa = tb_pagamento.pag_empresa) ');
    DMBorderoPagamento.fdqryLISTA_BORDERO_PAG.SQL.Add(' where (tb_pagamento.pag_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ') ');
    DMBorderoPagamento.fdqryLISTA_BORDERO_PAG.SQL.Add('  and (tb_pagamento.pag_documento = '''+ pDocumentoPag +'''))) ');
  end;

  if (pNumeroChequeEmitido <> EmptyStr) then
  begin
    DMBorderoPagamento.fdqryLISTA_BORDERO_PAG.SQL.Add(' and( tb_bordero_pagamento.bdp_id in( select distinct (tb_cheque_emitido.che_id_origem) ');
    DMBorderoPagamento.fdqryLISTA_BORDERO_PAG.SQL.Add('                                         from tb_cheque_emitido');
    DMBorderoPagamento.fdqryLISTA_BORDERO_PAG.SQL.Add('                                       where (tb_cheque_emitido.che_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');
    DMBorderoPagamento.fdqryLISTA_BORDERO_PAG.SQL.Add('                                          and (tb_cheque_emitido.che_numero_cheque = '+ pNumeroChequeEmitido + ' ) ');
    DMBorderoPagamento.fdqryLISTA_BORDERO_PAG.SQL.Add('                                          and (tb_cheque_emitido.che_origem = ''BD.PAG'' ))) ');
  end;

  if (pNumeroChequeRecebido <> EmptyStr) then
  begin
    DMBorderoPagamento.fdqryLISTA_BORDERO_PAG.SQL.Add(' and (tb_bordero_pagamento.bdp_id in (select distinct(tb_bordero_pagamento_cheque.bpic_bordero_pagamento) ');
    DMBorderoPagamento.fdqryLISTA_BORDERO_PAG.SQL.Add(' from tb_bordero_pagamento_cheque ');
    DMBorderoPagamento.fdqryLISTA_BORDERO_PAG.SQL.Add(' left outer join tb_cheque_recebido on');
    DMBorderoPagamento.fdqryLISTA_BORDERO_PAG.SQL.Add('  (tb_bordero_pagamento_cheque.bpic_cheque_recebido = tb_cheque_recebido.chr_id) ');
    DMBorderoPagamento.fdqryLISTA_BORDERO_PAG.SQL.Add('  and (tb_bordero_pagamento_cheque.bpic_empresa = tb_cheque_recebido.chr_empresa) ');
    DMBorderoPagamento.fdqryLISTA_BORDERO_PAG.SQL.Add(' where (tb_cheque_recebido.chr_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ') ');
    DMBorderoPagamento.fdqryLISTA_BORDERO_PAG.SQL.Add('  and (tb_cheque_recebido.chr_numero_cheque = '''+ pNumeroChequeRecebido +'''))) ');
  end;

  DMBorderoPagamento.fdqryLISTA_BORDERO_PAG.SQL.Add(' order by tb_bordero_pagamento.bdp_id desc');
  DMBorderoPagamento.fdqryLISTA_BORDERO_PAG.Open();
end;

// movimentação de Caixa
procedure LancarMovimentacaoCaixa();
var
  registro: TBookmark;
  procedure MovimentarCaixa(pCaixa: Integer; pMoeda: string; pValor: Currency);
  var
    ObjMovCaixa : TMovimentoCaixa;
    vFornecedor: TFornecedor;
    vDescMoeda: string;
  begin
    if (pMoeda = 'DN') then
      vDescMoeda := 'DINHEIRO'
    else
    if (pMoeda = 'CH') then
      vDescMoeda := 'CHEQUE: '+ DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_CHEQUECHR_NUMERO_CHEQUE.AsString
    else
    if (pMoeda = 'CC') then
      vDescMoeda := 'CARTAO'
    else
    if (pMoeda = 'TB') then
      vDescMoeda := 'TRANS.BANC.';

    ObjMovCaixa := TMovimentoCaixa.Create;
    try
      // Alimentar Objeto para passar por parametro
      ObjMovCaixa.MovCaixa         := pCaixa;
      ObjMovCaixa.MovDebitoCredito := 'D';
      ObjMovCaixa.MovDtEmissao     := getDate;
      ObjMovCaixa.MovValor         := pValor;
      ObjMovCaixa.MovCompensado    := 'S';
      ObjMovCaixa.MovStatus        := 'P';
      ObjMovCaixa.MovDtCompensado  := DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_DT_EMISSAO.AsDateTime;
      ObjMovCaixa.MovDtAgendado    := DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_DT_EMISSAO.AsDateTime;
      ObjMovCaixa.MovUsuario       := TGlobal.GetInstance.UsuId;
      ObjMovCaixa.MovDtLancamento  := getNow;
      ObjMovCaixa.MovHistorico     := 'DEBITO REF ' + vDescMoeda + ' BD.PAG: ' + DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_ID.AsString;
      ObjMovCaixa.MovObservacao    := EmptyStr;
      ObjMovCaixa.MovOrigem        := 'BD.PAG';
      ObjMovCaixa.MovEspecieMoeda  := pMoeda;
      ObjMovCaixa.MovIdOrigem      := DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_ID.AsInteger;
      ObjMovCaixa.MovFornecedor    := DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_FORNECEDOR.AsInteger;

      vFornecedor := UClassFornecedor.RetornarDadosFornecedor(DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_FORNECEDOR.AsInteger);
      try
        if ((vFornecedor.ForId > 0) and (vFornecedor.ForPlanoContas > 0)) then
          ObjMovCaixa.MovPlanoConta    := vFornecedor.ForPlanoContas;
      finally
        FreeAndNil(vFornecedor);
      end;

      // Lançar movimentação conta bancária
      UClassMovimentoCaixa.IncluirMovimentacaoCaixa(ObjMovCaixa, DMBorderoPagamento.fdtrnsBorderoPagamento);
    finally
      FreeAndnil(ObjMovCaixa);
    end;
  end;
begin
  UClassMovimentoCaixa.ExcluirMovimentacaoCaixa('BD.PAG', DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_ID.AsInteger, DMBorderoPagamento.fdtrnsBorderoPagamento);
  // Dinheiro
  if (DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_VALOR_PAGO_DINHEIRO.AsCurrency > 0) then
    MovimentarCaixa(DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_CAIXA.AsInteger,
                    'DN',
                    DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_VALOR_PAGO_DINHEIRO.AsCurrency);
   // Cartao
  if (DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_VALOR_PAGO_CARTAO.AsCurrency > 0) then
    MovimentarCaixa(DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_CAIXA.AsInteger,
                    'CC',
                    DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_VALOR_PAGO_CARTAO.AsCurrency);
   // Cheque
  if (DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_VALOR_PAGO_CHEQUE_REC.AsCurrency > 0) then
  begin
    registro := DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_CHEQUE.GetBookmark;
    DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_CHEQUE.DisableControls;
    try
      DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_CHEQUE.First;
      while not(DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_CHEQUE.Eof) do
      begin
        MovimentarCaixa(DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_CHEQUECHR_CAIXA.Asinteger, 'CH', DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_CHEQUECHR_VALOR_CHEQUE.AsCurrency);
        DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_CHEQUE.Next;
      end;
    finally
      if (Registro <> nil) and (DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_CHEQUE.RecordCount > 0) then
      begin
        DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_CHEQUE.GotoBookmark(Registro);
        DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_CHEQUE.FreeBookmark(Registro);
      end;
      DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_CHEQUE.EnableControls;
    end;
  end;
   // Transferência Bancária
  if (DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_VALOR_MOV_BANCARIA.AsCurrency > 0) then
    MovimentarCaixa(DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_CAIXA.AsInteger, 'TB', DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_VALOR_MOV_BANCARIA.AsCurrency);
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
    ObjMovConta.MovDtEmissao     := DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_DT_EMISSAO.AsDateTime;
    ObjMovConta.MovDtCompensado  := DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_DT_EMISSAO.AsDateTime;
    ObjMovConta.MovDtAgendado    := DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_DT_EMISSAO.AsDateTime;
    ObjMovConta.MovDtLancamento  := getNow;
    ObjMovConta.MovValor         := pValor;
    ObjMovConta.MovCompensado    := 'S';
    ObjMovConta.MovUsuario       := TGlobal.GetInstance.UsuId;
    ObjMovConta.MovHistorico     := 'MOVIMENTO REF ' + pHistorico + ' BD.PAG: ' + DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_ID.AsString;
    ObjMovConta.MovObservacao    := EmptyStr;
    ObjMovConta.MovOrigem        := 'BD.PAG';
    ObjMovConta.MovIdOrigem      := DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_ID.AsInteger;

    UClassMovimentoConta.IncluirMovimentacaoConta(ObjMovConta, DMBorderoPagamento.fdtrnsBorderoPagamento)
  finally
    FreeAndnil(ObjMovConta);
  end;
end;

// Movimentação Plano de Contas
procedure LancarMovimentacaoPlanoContas();
var
  registro: TBookmark;
  objCaixa: TCaixa;
begin
  UClassMovimentoConta.ExcluirMovimentacaoConta('BD.PAG', DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_ID.AsInteger, DMBorderoPagamento.fdtrnsBorderoPagamento);
  // Dinheiro
  objCaixa := UClassCaixa.RetornaDadosCaixa(DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_CAIXA.AsInteger);
  UClassPlanoContas.AbrirConfPlanoContas;
  try
    if (objCaixa.PCaxContaAtivo > 0) and (DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_VALOR_PAGO_DINHEIRO.AsCurrency > 0) then
      MovimentarConta('DINHEIRO', DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_CONTA.AsInteger, objCaixa.PCaxContaAtivo, DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_VALOR_PAGO_DINHEIRO.AsCurrency);

    if (DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CHEQUE_RECEBER.AsInteger > 0) and (DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_VALOR_PAGO_CHEQUE_REC.AsCurrency > 0) then
      MovimentarConta('CHQ.REC PASSADOS', DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_CONTA.AsInteger, DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CHEQUE_RECEBER.AsInteger, DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_VALOR_PAGO_CHEQUE_REC.AsCurrency);

     // Mora Juros
    if (DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_JUROS_PAGOS.AsInteger > 0) and ((DMBorderoPagamento.fdqryTB_BORDERO_PAGFC_VALOR_JUROS_PAG.AsCurrency) >0) then
      MovimentarConta('JUROS PAGOS', DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_JUROS_PAGOS.AsInteger, DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_CONTA.AsInteger, (DMBorderoPagamento.fdqryTB_BORDERO_PAGFC_VALOR_JUROS_PAG.AsCurrency));

    // Credito Baixados
    if (DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CREDITO_PAGAMENTO.AsInteger > 0) and (DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_VALOR_CREDITO.AsCurrency > 0) then
      MovimentarConta('BX CREDITO', DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_CONTA.AsInteger, DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CREDITO_PAGAMENTO.AsInteger, DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_VALOR_CREDITO.AsCurrency);

    // Credito ou diferença
    if (DMBorderoPagamento.fdqryTB_BORDERO_PAGFC_TOTAL_DIFERENCA.AsCurrency > 0) then
    begin
      if (DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_GERA_CREDITO.AsString = 'S') and (DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CREDITO_PAGAMENTO.AsInteger > 0) then
        MovimentarConta('CREDITO', DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CREDITO_PAGAMENTO.AsInteger, DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_CONTA.AsInteger, DMBorderoPagamento.fdqryTB_BORDERO_PAGFC_TOTAL_DIFERENCA.AsCurrency);
//      else
//      if (DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_GERA_CREDITO.AsString = 'N') and (DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_DESCONTOS_CONCEDIDOS.AsInteger > 0) then
//        MovimentarConta('CREDITO NAO GERADO', DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_DESCONTOS_CONCEDIDOS.AsInteger, DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_CONTA.AsInteger, DMBorderoPagamento.fdqryTB_BORDERO_PAGFC_TOTAL_DIFERENCA.AsCurrency)
    end;


    // Descontos Baixados
    if (DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_DESCONTOS_RECEBIDOS.AsInteger > 0) and (DMBorderoPagamento.fdqryTB_BORDERO_PAGFC_VALOR_DESCONTO_RECEBIDO.AsCurrency > 0) then
      MovimentarConta('DESCONTOS OBTIDOS', DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_CONTA.AsInteger, DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_DESCONTOS_RECEBIDOS.AsInteger, DMBorderoPagamento.fdqryTB_BORDERO_PAGFC_VALOR_DESCONTO_RECEBIDO.AsCurrency);
  finally
    UClassPlanoContas.FecharConfPlanoContas;
    FreeAndNil(objCaixa);
  end;
end;

// Bordero Pagamento Itens
procedure AbrirQueryItens(pAberturaItem: TParametro);
begin
  DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_ITEM.Close;
  DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_ITEM.ParamByName('bpi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_ITEM.ParamByName('bpi_bordero_pagamento').AsInteger := pAberturaItem.pInteger01;
  DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_ITEM.Open();
end;

procedure FecharQueryItens();
begin
  DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_ITEM.Close;
  if (DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_ITEM.Active) then
    DMBorderoPagamento.fdtrnsBorderoPagamento.CommitRetaining;
end;

procedure IncluirBorderoPagamentoItem();
var
  Query: TFDQuery;
begin
  if not(DMBorderoPagamento.fdqrySEL_PAGAMENTOS.Active) then
    Exit;
  // Incluir Recebimento no Borderô
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DmBase.fdconBase;
    Query.Transaction := DMBorderoPagamento.fdtrnsBorderoPagamento;

    DMBorderoPagamento.fdqrySEL_PAGAMENTOS.First;
    while (not(DMBorderoPagamento.fdqrySEL_PAGAMENTOS.Eof)) do
    begin
      if (Trim(DMBorderoPagamento.fdqrySEL_PAGAMENTOSPAG_SELECIONADO.AsString) = 'S') then
      begin
        Query.Close;
        Query.SQL.Clear;
        Query.SQL.Add('insert into tb_bordero_pagamento_item (bpi_empresa, bpi_bordero_pagamento, bpi_sequencial, bpi_pagamento, ');
        Query.SQL.Add('                                         bpi_valor_aberto, bpi_valor_pago)                                  ');
        Query.SQL.Add('values (:bpi_empresa, :bpi_bordero_pagamento, :bpi_sequencial, :bpi_pagamento, :bpi_valor_aberto,           ');
        Query.SQL.Add('        :bpi_valor_pago)                                                                                    ');
        Query.ParamByName('bpi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
        Query.ParamByName('bpi_bordero_pagamento').AsInteger := DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_ID.AsInteger;
        Query.ParamByName('bpi_sequencial').AsInteger := UClassBorderopagamento.SequencialBorderoPagamentoItem(DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_ID.AsInteger);
        Query.ParamByName('bpi_pagamento').AsInteger := DMBorderoPagamento.fdqrySEL_PAGAMENTOSPAG_ID.AsInteger;
        Query.ParamByName('bpi_valor_aberto').AsFloat := DMBorderoPagamento.fdqrySEL_PAGAMENTOSVALOR_ABERTO.AsFloat;
        Query.ParamByName('bpi_valor_pago').AsFloat := 0;
        Query.ExecSQL;
        if (DMBorderoPagamento.fdtrnsBorderoPagamento.Active) then
          DMBorderoPagamento.fdtrnsBorderoPagamento.CommitRetaining;
      end;
      DMBorderoPagamento.fdqrySEL_PAGAMENTOS.Next
    end;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

function SequencialBorderoPagamentoItem(pBorderoPagamento: Integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBorderoPagamento.fdtrnsBorderoPagamento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_bordero_pagamento_item.bpi_sequencial), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_bordero_pagamento_item                                                   ');
    Query.SQL.Add('where                                                                              ');
    Query.SQL.Add('  (tb_bordero_pagamento_item.bpi_empresa = :bpi_empresa) and                     ');
    Query.SQL.Add('  (tb_bordero_pagamento_item.bpi_bordero_pagamento = :bpi_bordero_pagamento) ');
    Query.ParamByName('bpi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('bpi_bordero_pagamento').AsInteger := pBorderoPagamento;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

procedure ExcluirBorderoPagamentoItem(pBorderoPagamento: integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBorderoPagamento.fdtrnsBorderoPagamento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_bordero_pagamento_item            ');
    Query.SQL.Add(' where (bpi_empresa = :bpi_empresa) and     ');
    Query.SQL.Add('      (bpi_bordero_pagamento = :bpi_bordero_pagamento)  ');
    Query.ParamByName('bpi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('bpi_bordero_pagamento').AsInteger := pBorderoPagamento;
    Query.ExecSQL;
    if (DMBorderoPagamento.fdtrnsBorderoPagamento.Active) then
      DMBorderoPagamento.fdtrnsBorderoPagamento.CommitRetaining;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

// Selecionar Recebimentos

procedure AbrirQuerySelecionarPagamentos(pAbertura: TParametro);
begin
  DMBorderoPagamento.fdqrySEL_PAGAMENTOS.Close;
  DMBorderoPagamento.fdqrySEL_PAGAMENTOS.ParamByName('pag_empresa').AsInteger := TGlobal.GetInstance.EmpId;
//  DMBorderoPagamento.fdqrySEL_PAGAMENTOS.ParamByName('bpi_bordero_pagamento').AsInteger := pAbertura.pInteger01;
  DMBorderoPagamento.fdqrySEL_PAGAMENTOS.ParamByName('pag_fornecedor').AsInteger := pAbertura.pInteger02;
  DMBorderoPagamento.fdqrySEL_PAGAMENTOS.Open();
end;

procedure FecharQuerySelecionarPagamentos;
begin
  DMBorderoPagamento.fdqrySEL_PAGAMENTOS.Close;
  if (DMBorderoPagamento.fdtrnsBorderoPagamento.Active) then
    DMBorderoPagamento.fdtrnsBorderoPagamento.CommitRetaining;
end;

procedure MarcarPagamentos(str: string);
var
  registro: TBookmark;
begin
  if not(DMBorderoPagamento.fdqrySEL_PAGAMENTOS.Active) then
    Exit;

  registro := DMBorderoPagamento.fdqrySEL_PAGAMENTOS.GetBookmark;
  try
    DMBorderoPagamento.fdqrySEL_PAGAMENTOS.First;
    while not(DMBorderoPagamento.fdqrySEL_PAGAMENTOS.Eof) do
    begin
      DMBorderoPagamento.fdqrySEL_PAGAMENTOS.Edit;
      DMBorderoPagamento.fdqrySEL_PAGAMENTOSPAG_SELECIONADO.AsString := str;
      DMBorderoPagamento.fdqrySEL_PAGAMENTOS.Post;
      DMBorderoPagamento.fdqrySEL_PAGAMENTOS.Next
    end;
  finally
    if (Registro <> nil) and (DMBorderoPagamento.fdqrySEL_PAGAMENTOS.RecordCount > 0) then
    begin
      DMBorderoPagamento.fdqrySEL_PAGAMENTOS.GotoBookmark(Registro);
      DMBorderoPagamento.fdqrySEL_PAGAMENTOS.FreeBookmark(Registro);
    end;
    DMBorderoPagamento.fdqrySEL_PAGAMENTOS.EnableControls;
  end;
end;

procedure FiltrarQuerySelecionarPagamentos(pBorderoPagamento, pFornecedor, pPlanoContas: Integer; pDataVenctoInicial, pDataVenctoFinal: TDate);
var
  SqlPadrao: String;
begin
  DMBorderoPagamento.fdqrySEL_PAGAMENTOS.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMBorderoPagamento.fdqrySEL_PAGAMENTOS);
  DMBorderoPagamento.fdqrySEL_PAGAMENTOS.SQL.Clear;
  DMBorderoPagamento.fdqrySEL_PAGAMENTOS.SQL.Add(SqlPadrao);
  DMBorderoPagamento.fdqrySEL_PAGAMENTOS.SQL.Add(' where  (tb_pagamento.pag_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ') ');
  if (pFornecedor > 0) then
    DMBorderoPagamento.fdqrySEL_PAGAMENTOS.SQL.Add('    and (tb_pagamento.pag_fornecedor = ' + IntToStr(pFornecedor) + ') ');
  if (pPlanoContas > 0) then
    DMBorderoPagamento.fdqrySEL_PAGAMENTOS.SQL.Add('    and (tb_pagamento.pag_conta_credito = ' + IntToStr(pPlanoContas) + ') ');
  DMBorderoPagamento.fdqrySEL_PAGAMENTOS.SQL.Add('    and (tb_pagamento.pag_aberto = ''S'')                                        ');
  if (pDataVenctoFinal  >= pDataVenctoInicial) and (pDataVenctoFinal > 0) then
    DMBorderoPagamento.fdqrySEL_PAGAMENTOS.SQL.Add(' and (tb_pagamento.pag_dt_vencimento between ' + TGlobal.GetInstance.DataSQL(pDataVenctoInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataVenctoFinal) + ')' );

  DMBorderoPagamento.fdqrySEL_PAGAMENTOS.SQL.Add('    and (                                                        ');
  DMBorderoPagamento.fdqrySEL_PAGAMENTOS.SQL.Add('         not exists                                                                                                         ');
  DMBorderoPagamento.fdqrySEL_PAGAMENTOS.SQL.Add('            (select '''' from tb_bordero_pagamento_item                                                                      ');
  DMBorderoPagamento.fdqrySEL_PAGAMENTOS.SQL.Add('               left outer join tb_bordero_pagamento on (tb_bordero_pagamento_item.bpi_empresa = tb_bordero_pagamento.bdp_empresa) and (tb_bordero_pagamento_item.bpi_bordero_pagamento = tb_bordero_pagamento.bdp_id)  ');
  DMBorderoPagamento.fdqrySEL_PAGAMENTOS.SQL.Add('             where (tb_bordero_pagamento_item.bpi_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ') and                ');
  DMBorderoPagamento.fdqrySEL_PAGAMENTOS.SQL.Add('                   (tb_bordero_pagamento.bdp_status = ''D'') and                                                            ');
  DMBorderoPagamento.fdqrySEL_PAGAMENTOS.SQL.Add('                   (tb_bordero_pagamento_item.bpi_pagamento = tb_pagamento.pag_id))                                         ');
  DMBorderoPagamento.fdqrySEL_PAGAMENTOS.SQL.Add('         )                                                                                                                  ');
  DMBorderoPagamento.fdqrySEL_PAGAMENTOS.SQL.Add('   order by tb_pagamento.pag_dt_vencimento  ');

  DMBorderoPagamento.fdqrySEL_PAGAMENTOS.Open();
end;

// Cheques Emitidos
procedure AbrirQueryChequesEmitidos(pAberturaCheque: TParametro);
begin
  DMBorderoPagamento.fdqryLISTA_CHEQUE_EMITIDO.Close;
  DMBorderoPagamento.fdqryLISTA_CHEQUE_EMITIDO.ParamByName('che_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBorderoPagamento.fdqryLISTA_CHEQUE_EMITIDO.ParamByName('bordero_pagamento').AsInteger := pAberturaCheque.pInteger01;
  DMBorderoPagamento.fdqryLISTA_CHEQUE_EMITIDO.Open();
end;

procedure FecharQueryChequesEmitidos();
begin
  DMBorderoPagamento.fdqryLISTA_CHEQUE_EMITIDO.Close;
  if (DMBorderoPagamento.fdtrnsBorderoPagamento.Active) then
    DMBorderoPagamento.fdtrnsBorderoPagamento.CommitRetaining;
end;

procedure ExcluirChequesEmitidosBorderoPagamento();
var
  registro: TBookmark;
begin
  registro := DMBorderoPagamento.fdqryLISTA_CHEQUE_EMITIDO.GetBookmark;
  DMBorderoPagamento.fdqryLISTA_CHEQUE_EMITIDO.DisableControls;
  try
    DMBorderoPagamento.fdqryLISTA_CHEQUE_EMITIDO.First;
    while not(DMBorderoPagamento.fdqryLISTA_CHEQUE_EMITIDO.Eof) do
    begin
      UClassChequeEmitido.ExcluirChequeEmitidoItem(DMBorderoPagamento.fdqryLISTA_CHEQUE_EMITIDOCHE_ID.AsInteger, DMBorderoPagamento.fdtrnsBorderoPagamento);
      UClassContaBancaria.ExcluirMovimentacaoContaBancaria('CHQ.EMIT', DMBorderoPagamento.fdqryLISTA_CHEQUE_EMITIDOCHE_ID.AsInteger, DMBorderoPagamento.fdtrnsBorderoPagamento);
      // Excluir Mov Plano Contas
      UClassMovimentoConta.ExcluirMovimentacaoConta('CHQ.EMIT', DMBorderoPagamento.fdqryLISTA_CHEQUE_EMITIDOCHE_ID.AsInteger, DMBorderoPagamento.fdtrnsBorderoPagamento);

      DMBorderoPagamento.fdqryLISTA_CHEQUE_EMITIDO.Delete;

      if (DMBorderoPagamento.fdtrnsBorderoPagamento.Active) then
        DMBorderoPagamento.fdtrnsBorderoPagamento.CommitRetaining;
    end;
  finally
    if (Registro <> nil) and (DMBorderoPagamento.fdqryLISTA_CHEQUE_EMITIDO.RecordCount > 0) then
    begin
      DMBorderoPagamento.fdqryLISTA_CHEQUE_EMITIDO.GotoBookmark(Registro);
      DMBorderoPagamento.fdqryLISTA_CHEQUE_EMITIDO.FreeBookmark(Registro);
    end;
    DMBorderoPagamento.fdqryLISTA_CHEQUE_EMITIDO.EnableControls;
  end;
end;

// Cheques Recebidos
procedure AbrirQueryChequesRecebidos(pAberturaCheque: TParametro);
begin
  DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_CHEQUE.ParamByName('bpic_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_CHEQUE.ParamByName('bpic_bordero_pagamento').AsInteger := pAberturaCheque.pInteger01;
  DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_CHEQUE.Open();
end;

procedure FecharQueryChequesRecebidos();
begin
  DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_CHEQUE.Close;
  if (DMBorderoPagamento.fdtrnsBorderoPagamento.Active) then
    DMBorderoPagamento.fdtrnsBorderoPagamento.CommitRetaining;
end;

procedure FecharQueryChequesRecebidosCMC7();
begin
  DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_CHEQUE.Close;
  if (DMBorderoPagamento.fdtrnsBorderoPagamento.Active) then
    DMBorderoPagamento.fdtrnsBorderoPagamento.CommitRetaining;
end;

procedure IncluirBorderoPagamentoChequeRecebido();
var
  Query: TFDQuery;
begin
  // Incluir Cheque no Borderô
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DmBase.fdconBase;
    Query.Transaction := DMBorderoPagamento.fdtrnsBorderoPagamento;

    DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDO.First;
    while (not(DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDO.Eof)) do
    begin
      if (Trim(DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDOCHR_SELECIONADO.AsString) = 'S') then
      begin
        Query.Close;
        Query.SQL.Clear;
        Query.SQL.Add('insert into tb_bordero_pagamento_cheque (bpic_empresa,              ');
        Query.SQL.Add('                                         bpic_bordero_pagamento,    ');
        Query.SQL.Add('                                         bpic_sequencial,           ');
        Query.SQL.Add('                                         bpic_cheque_recebido)      ');
        Query.SQL.Add('                                values (:bpic_empresa,              ');
        Query.SQL.Add('                                        :bpic_bordero_pagamento,    ');
        Query.SQL.Add('                                        :bpic_sequencial,           ');
        Query.SQL.Add('                                        :bpic_cheque_recebido)      ');
        Query.ParamByName('bpic_empresa').AsInteger := TGlobal.GetInstance.EmpId;
        Query.ParamByName('bpic_bordero_pagamento').AsInteger := DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_ID.AsInteger;
        Query.ParamByName('bpic_sequencial').AsInteger := UClassBorderopagamento.SequencialBorderoPagamentoChequeRecebido(DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_ID.AsInteger);
        Query.ParamByName('bpic_cheque_recebido').AsInteger := DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDOCHR_ID.AsInteger;
        Query.ExecSQL;
        if (DMBorderoPagamento.fdtrnsBorderoPagamento.Active) then
          DMBorderoPagamento.fdtrnsBorderoPagamento.CommitRetaining;
      end;
      DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDO.Next
    end;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

function SequencialBorderoPagamentoChequeRecebido(pBorderoPagamento: Integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBorderoPagamento.fdtrnsBorderoPagamento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_bordero_pagamento_cheque.bpic_sequencial), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_bordero_pagamento_cheque                                                   ');
    Query.SQL.Add('where                                                                              ');
    Query.SQL.Add('  (tb_bordero_pagamento_cheque.bpic_empresa = :bpic_empresa) and                     ');
    Query.SQL.Add('  (tb_bordero_pagamento_cheque.bpic_bordero_pagamento = :bpic_bordero_pagamento) ');
    Query.ParamByName('bpic_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('bpic_bordero_pagamento').AsInteger := pBorderoPagamento;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

procedure ExcluirBorderoPagamentoChequeRecebido(pBorderoPagamento: integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBorderoPagamento.fdtrnsBorderoPagamento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_bordero_pagamento_cheque    ');
    Query.SQL.Add(' where (bpic_empresa = :bpic_empresa) and     ');
    Query.SQL.Add('      (bpic_bordero_pagamento = :bpic_bordero_pagamento)  ');
    Query.ParamByName('bpic_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('bpic_bordero_pagamento').AsInteger := pBorderoPagamento;
    Query.ExecSQL;
    if (DMBorderoPagamento.fdtrnsBorderoPagamento.Active) then
      DMBorderoPagamento.fdtrnsBorderoPagamento.CommitRetaining;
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
    Query.Transaction := DMBorderoPagamento.fdtrnsBorderoPagamento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select  count(tb_bordero_pagamento_cheque.bpic_cheque_recebido) as Qtde      ');
    Query.SQL.Add(' from tb_bordero_pagamento_cheque                                             ');
    Query.SQL.Add(' where                                                                        ');
    Query.SQL.Add('       (tb_bordero_pagamento_cheque.bpic_empresa = :bpic_empresa)             ');
    Query.SQL.Add('    and                                                                       ');
    Query.SQL.Add('       (tb_bordero_pagamento_cheque.bpic_bordero_pagamento = :bpic_bordero)   ');
    Query.SQL.Add('    and                                                                       ');
    Query.SQL.Add('       (tb_bordero_pagamento_cheque.bpic_cheque_recebido = :bpic_cheque)      ');
    Query.ParamByName('bpic_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('bpic_bordero').AsInteger := pBordero;
    Query.ParamByName('bpic_cheque').AsInteger := pCheque;
    Query.Open();
    if (Query.FieldByName('Qtde').AsInteger > 0) then
      Result := True
    else
      Result := False;
  finally
    FreeAndNil(Query);
  end;
end;

// Transferência
procedure AbrirQueryMovBancaria(pAbertura: TParametro);
begin
  DMBorderoPagamento.fdqryLISTA_CONTA_BANCARIA_MOV.Close;
  DMBorderoPagamento.fdqryLISTA_CONTA_BANCARIA_MOV.ParamByName('cbcm_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBorderoPagamento.fdqryLISTA_CONTA_BANCARIA_MOV.ParamByName('cbcm_id_origem').AsInteger := pAbertura.pInteger01;
  DMBorderoPagamento.fdqryLISTA_CONTA_BANCARIA_MOV.Open();
end;

procedure FecharQueryMovBancaria();
begin
  DMBorderoPagamento.fdqryLISTA_CONTA_BANCARIA_MOV.Close;
end;

// Cancelar Bordero Recebimento
procedure CancelarBordero();
begin
{
  ( 2°) - Excutar os seguintes passos para cancelar o Borderô
   (x) - Se foram lançados cheques no Borderô, primeiro cancelar os cheques lançados.
   (x) - Cancelar a baixa de todos Recebimentos selecionados
   (x) - Cancelar os documentos de Juros ou Crédito criados no borderô
   (x) - Cancelar o Boderô
}
  CancelarChequesEmitidos();
  UClassBorderoPagamento.CancelarMovBancaria();
  CancelarBaixaChequesRecebidos();
  ExcluiBaixaPagamentosSelecionado('BD.PAG', DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_ID.AsInteger);
  UClassPagamento.ExcluirPagamentosGerados('BD.PAG', DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_ID.AsInteger, DMBorderoPagamento.fdtrnsBorderoPagamento);
  UClassMovimentoCaixa.CancelarMovimentacaoCaixa('BD.PAG', DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_ID.AsInteger, DMBorderoPagamento.fdtrnsBorderoPagamento);
  UClassMovimentoConta.CancelarMovimentacaoConta('BD.PAG', DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_ID.AsInteger, DMBorderoPagamento.fdtrnsBorderoPagamento);
  UClassMovContaRealizado.ExcluirMovContaRealizado('BD.PAG', DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_ID.AsInteger, DMBorderoPagamento.fdtrnsBorderoPagamento);
  //  CancelarPagamentosSelecionado();
//  UClassPagamento.CancelarPagamentoCriado('BD.PAG', DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_ID.AsInteger, DMBorderoPagamento.fdtrnsBorderoPagamento);

  // Coloca Query em Edição e muda Status para CANCELADO
  if not(DMBorderoPagamento.fdqryTB_BORDERO_PAG.State in [dsInsert, dsEdit]) then
    DMBorderoPagamento.fdqryTB_BORDERO_PAG.Edit;
  DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_STATUS.AsString := 'CN';
  DMBorderoPagamento.fdqryTB_BORDERO_PAG.Post;
end;

procedure CancelarMovBancaria();
var
  pAberturaMovBancaria: TParametro;
begin
  // Se existir cheque lançado no Borderô
  if (DMBorderoPagamento.fdqryLISTA_CONTA_BANCARIA_MOV.RecordCount > 0) then
  begin
    DMBorderoPagamento.fdqryLISTA_CONTA_BANCARIA_MOV.First;
    while not(DMBorderoPagamento.fdqryLISTA_CONTA_BANCARIA_MOV.Eof) do
    begin
      pAberturaMovBancaria.pInteger01 := DMBorderoPagamento.fdqryLISTA_CONTA_BANCARIA_MOVCBCM_ID.AsInteger;
      UClassContaBancaria.IniciarCadastroMov('C', pAberturaMovBancaria);
      UClassContaBancaria.FinalizarCadastroMov('CON', 'C');
      DMBorderoPagamento.fdqryLISTA_CONTA_BANCARIA_MOV.Next;
    end;
  end;
end;

procedure CancelarChequesEmitidos();
var
  Query: TFDQuery;
  objChequeEmitidoItem: TChequeEmitidoItem;
begin
  // Se existir cheque lançado no Borderô
  if (DMBorderoPagamento.fdqryLISTA_CHEQUE_EMITIDO.RecordCount > 0) then
  begin
    Query := TFDQuery.Create(nil);
    try
      Query.Connection  := DMBase.fdconBase;
      Query.Transaction := DMBorderoPagamento.fdtrnsBorderoPagamento;
      DMBorderoPagamento.fdqryLISTA_CHEQUE_EMITIDO.First;
      while not(DMBorderoPagamento.fdqryLISTA_CHEQUE_EMITIDO.Eof) do
      begin
        // (1) - Inseri registro de cancelamento de cheque no tb_cheque_recebido_item
        // Alimentar Objeto RecebimentoItem para inclusão do registro de Movimentação
        objChequeEmitidoItem := TChequeEmitidoItem.Create;
        try
          objChequeEmitidoItem.CheiChequeEmitido := DMBorderoPagamento.fdqryLISTA_CHEQUE_EMITIDOCHE_ID.AsInteger;
          objChequeEmitidoItem.CheiAcao               := 'CN';
          objChequeEmitidoItem.CheiDtProcessamento    := getDate;
          objChequeEmitidoItem.CheiHistorico          := 'CANCELAMENTO CHEQUE EMITIDO PELO BORDERÔ DE PAGAMENTO NÚMERO: ' + DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_ID.AsString;
          objChequeEmitidoItem.CheiDtLancamento       := getNow();
          objChequeEmitidoItem.CheiOrigemMovimento    := 'BD.PAG';
          objChequeEmitidoItem.CheiOrigemNumero       := DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_ID.AsInteger;
          objChequeEmitidoItem.CheiUsuario             := TGlobal.GetInstance.UsuId;
          // Incluir Movimentação para o Recebimento
          UClassChequeEmitido.IncluirMovimentacaoChequeEmitido(objChequeEmitidoItem, DMBorderoPagamento.fdtrnsBorderoPagamento);
        finally
          FreeAndNil(objChequeEmitidoItem);
        end;
        UClassContaBancaria.ExcluirMovimentacaoContaBancaria('CHQ.EMIT', DMBorderoPagamento.fdqryLISTA_CHEQUE_EMITIDOCHE_ID.AsInteger, DMBorderoPagamento.fdtrnsBorderoPagamento);
        // (2) - Atualiza tb_cheque emitido para cancelado
        UClassChequeEmitido.AlterarStatusSituacaoCheque(DMBorderoPagamento.fdqryLISTA_CHEQUE_EMITIDOCHE_ID.AsInteger, 'CN', 'CN', DMBorderoPagamento.fdtrnsBorderoPagamento);
          // Cancelar Movimentações Plano de Contas
        UClassMovimentoConta.CancelarMovimentacaoConta('CHQ.EMIT', DMBorderoPagamento.fdqryLISTA_CHEQUE_EMITIDOCHE_ID.AsInteger, DMBorderoPagamento.fdtrnsBorderoPagamento);

        DMBorderoPagamento.fdqryLISTA_CHEQUE_EMITIDO.Next;
      end;
      Query.Close;
    finally
      FreeAndNil(Query);
    end;
  end;
end;

procedure CancelarBaixaChequesRecebidos();
var
  Query: TFDQuery;
  objChequeEmitidoItem: TChequeRecebidoItem;
begin
  // Se existir cheque lançado no Borderô
  if (DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_CHEQUE.RecordCount > 0) then
  begin
    Query := TFDQuery.Create(nil);
    try
      Query.Connection  := DMBase.fdconBase;
      Query.Transaction := DMBorderoPagamento.fdtrnsBorderoPagamento;
      DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_CHEQUE.First;
      while not(DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_CHEQUE.Eof) do
      begin
        // (1) - Inseri registro de cancelamento de cheque no tb_cheque_recebido_item
        // Alimentar Objeto ChequeRecebidoItem para inclusão do registro de Movimentação
        objChequeEmitidoItem := TChequeRecebidoItem.Create;
        try
          objChequeEmitidoItem.ChriChequeRecebido     := DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_CHEQUEBPIC_CHEQUE_RECEBIDO.AsInteger;
          objChequeEmitidoItem.ChriAcao               := 'CN';
          objChequeEmitidoItem.ChriDtAcao             := getDate;
          objChequeEmitidoItem.ChriHistorico          := 'CANCELAMENTO CHEQUE EMITIDO PELO BORDERÔ DE PAGAMENTO NÚMERO: ' + DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_ID.AsString;
          objChequeEmitidoItem.ChriDtLancamento       := getNow();
          objChequeEmitidoItem.ChriOrigemMovimento    := 'BD.PAG';
          objChequeEmitidoItem.ChriOrigemNumero       := DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_ID.AsInteger;
          objChequeEmitidoItem.ChriUsuario            := TGlobal.GetInstance.UsuId;
          // Incluir Movimentação para o Recebimento
          UClassChequeRecebido.CancelarBaixaChequeRecebido(objChequeEmitidoItem, DMBorderoPagamento.fdtrnsBorderoPagamento);
        finally
          FreeAndNil(objChequeEmitidoItem);
        end;
        DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_CHEQUE.Next;
      end;
      Query.Close;
    finally
      FreeAndNil(Query);
    end;
  end;
end;

procedure CancelarPagamentosSelecionado();
var
  ObjPagamentoItem: TPagamentoItem;
begin
  // CANCELAR AS BAIXAS DOS RECEBIMENTOS SELECIONADOS
  if (DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_ITEM.RecordCount > 0) then
  begin
    DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_ITEM.First;
    while not(DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_ITEM.Eof) do
    begin
      if (DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_ITEMBPI_VALOR_PAGO.AsFloat > 0) then
      begin
        // (1) - Inseri registro de cancelamento de recebimento no tb_recebimento_item
        ObjPagamentoItem := TPagamentoItem.Create;
        try
          // Alimentar Objeto para passar por parametro
          ObjPagamentoItem.PitPagamento := DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_ITEMBPI_PAGAMENTO.AsInteger;
          ObjPagamentoItem.PitAcao := 'CN';
          ObjPagamentoItem.PitDtAcao := getDate;
          ObjPagamentoItem.PitDtLancamento := getNow();
          ObjPagamentoItem.PitValor := DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_ITEMBPI_VALOR_PAGO.AsFloat;
          ObjPagamentoItem.PitHistorico := 'CANCELADO PELO BORDERÔ NR: '+DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_ID.AsString;
          ObjPagamentoItem.PitOrigemMovimento := 'BD.PAG';
          ObjPagamentoItem.PitOrigemNumero := DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_ID.AsInteger;
          ObjPagamentoItem.PitUsuario := TGlobal.GetInstance.UsuId;
          // Lançar Baixa no Recebimento
          UClassPagamento.LancarBaixaPagamento(ObjPagamentoItem, DMBorderoPagamento.fdtrnsBorderoPagamento);
        finally
          FreeAndnil(ObjPagamentoItem);
        end;
      end;
      DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_ITEM.Next;
    end;
  end;
end;

procedure ExcluiBaixaPagamentosSelecionado(pOrigem: string; pOrigemNumero: Integer);
var
  Query: TFDQuery;
  vSituacao: string;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBorderoPagamento.fdtrnsBorderoPagamento;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' delete from tb_pagamento_item                                                  ');
    Query.SQL.Add(' where (tb_pagamento_item.pit_empresa = :pit_empresa) and                       ');
    Query.SQL.Add('       (tb_pagamento_item.pit_origem_movimento = :pit_origem_movimento) and     ');
    Query.SQL.Add('       (tb_pagamento_item.pit_origem_numero = :pit_origem_numero)               ');

    Query.ParamByName('pit_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pit_origem_movimento').AsString := pOrigem;
    Query.ParamByName('pit_origem_numero').AsInteger := pOrigemNumero;
    Query.ExecSQL;

    AtualizarStatusPagamentos;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AtualizarStatusPagamentos();
var
  Query: TFDQuery;
  vSituacao: string;
begin
  // Cancelar primeiro Creditos
  DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_ITEM.First;
  while not(DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_ITEM.Eof) do
  begin
    Query := TFDQuery.Create(nil);
    try
      vSituacao := UClassPagamento.RetornaStatusPagamento(DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_ITEMBPI_PAGAMENTO.AsInteger, DMBorderoPagamento.fdtrnsBorderoPagamento);

      Query.Connection := DMBase.fdconBase;
      Query.Transaction := DMBorderoPagamento.fdtrnsBorderoPagamento;
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add('update tb_pagamento                            ');
      Query.SQL.Add('set tb_pagamento.pag_status = :pag_status, ');
      Query.SQL.Add('    tb_pagamento.pag_aberto = :pag_aberto      ');
      Query.SQL.Add('where                                            ');
      Query.SQL.Add('  (tb_pagamento.pag_empresa = :pag_empresa)    ');
      Query.SQL.Add('  and (tb_pagamento.pag_id = :pag_id)          ');
      Query.ParamByName('pag_empresa').AsInteger := TGlobal.GetInstance.EmpId;
      Query.ParamByName('pag_id').AsInteger := DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_ITEMBPI_PAGAMENTO.AsInteger;
      Query.ParamByName('pag_status').AsString := vSituacao;

      if (vSituacao = 'BX') then
        Query.ParamByName('pag_aberto').AsString := 'N'
      else
        Query.ParamByName('pag_aberto').AsString := 'S';
      Query.ExecSQL;
      Query.Close;
    finally
      FreeAndNil(Query);
    end;
    DMBorderoPagamento.fdqryLISTA_BORDERO_PAG_ITEM.Next;
  end;
end;

function PodeCancelarBordero(var msg: string): Boolean;
var
  PodeCancelar: Boolean;
begin
  PodeCancelar := True;
  {
  ( 1°) - Verificar se o borderô pode ser cancelado
    (x) - O Borderô tem cheques emitidos, os cheques emitidos foram utilizados em outro processamento
    (x) - O Borderô criou um Recebimento [CR - JR], o Recebimento criado foi utilizado
    (x) - Algum dos Recebimentos selecionados tiveram movimentação posterior ao borderô
    (x) - O Borderô tem cheques recebidos, os cheques recebidos tiveram movimentação posterior ao borderô
  }

  if (PodeCancelar) then
  begin
    if (ExisteMovimentacaoChequeEmitido(msg)) then
    begin
      PodeCancelar := False;
    end;
  end;
  if (PodeCancelar) then
  begin
    if (ExisteMovimentacaoPagamentoCriado(msg)) then
    begin
      PodeCancelar := False;
    end;
  end;
  if (PodeCancelar) then
  begin
    if (ExisteMovimentacaoChequeRecebidoSelecionado(msg)) then
    begin
      PodeCancelar := False;
    end;
  end;
  if (PodeCancelar) then
  begin
    if (ExisteMovimentacaoPagamentoSelecionado(msg)) then
    begin
      PodeCancelar := False;
    end;
  end;
  Result := PodeCancelar;
end;

function ExisteMovimentacaoChequeEmitido(var msg: string): Boolean;
var
  ExisteMovimentacao: Boolean;
  Registros: Integer;
  Query: TFDQuery;
begin
  ExisteMovimentacao := False;
  Registros := 1;
  if (DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_QTDE_CHEQUE_EMITIDO.AsInteger > 0) then
  begin
    Query := TFDQuery.Create(nil);
    try
      Query.Connection := DmBase.fdconBase;
      Query.Transaction := DMBorderoPagamento.fdtrnsBorderoPagamento;
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add('select count(*) as registros from tb_cheque_emitido_item ');
      Query.SQL.Add('where ');
      Query.SQL.Add('   (tb_cheque_emitido_item.chei_empresa = :chei_empresa) and ');
      Query.SQL.Add('   (tb_cheque_emitido_item.chei_cheque_emitido = :chei_cheque_emitido) ');
      DMBorderoPagamento.fdqryLISTA_CHEQUE_EMITIDO.First;
      while not(DMBorderoPagamento.fdqryLISTA_CHEQUE_EMITIDO.Eof) do
      begin
        Query.Close;
        Query.ParamByName('chei_empresa').AsInteger := TGlobal.GetInstance.EmpId;
        Query.ParamByName('chei_cheque_emitido').AsInteger := DMBorderoPagamento.fdqryLISTA_CHEQUE_EMITIDOCHE_ID.AsInteger;
        Query.Open;
        if (Query.RecordCount > 0) then
          Registros := Query.FieldByName('registros').AsInteger;
        if (Registros > 1) then
        begin
          msg := 'Não podemos cancelar o Borderô, existe movimentação para o Cheque Emitido: ' + DMBorderoPagamento.fdqryLISTA_CHEQUE_EMITIDOCHE_NUMERO_CHEQUE.AsString;
          ExisteMovimentacao := True;
          Result := ExisteMovimentacao;
          Exit;
        end;
        DMBorderoPagamento.fdqryLISTA_CHEQUE_EMITIDO.Next;
      end;
      Query.Close;
    finally
      FreeAndNil(Query);
    end;
  end;
  Result := ExisteMovimentacao;
end;

function ExisteMovimentacaoPagamentoCriado(var msg: string): Boolean;
var
  ExisteMovimentacao: Boolean;
  Registros: Integer;
  Query: TFDQuery;
begin
  // OBS: Borderô de Recebimento somente pode criar documentos de CR -> Crédito ou JR -> Juros
  ExisteMovimentacao := False;
  Registros := 1;
  // Testar primeiro a movimentação do crédito gerado
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBorderoPagamento.fdtrnsBorderoPagamento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select count(*) as registros from tb_pagamento_item ');
    Query.SQL.Add('where ');
    Query.SQL.Add('  (tb_pagamento_item.pit_empresa = :empresa) and ');
    Query.SQL.Add('  (tb_pagamento_item.pit_pagamento in  (select tb_pagamento.pag_id from tb_pagamento ');
    Query.SQL.Add('                                            where ');
    Query.SQL.Add('                                              (tb_pagamento.pag_empresa = tb_pagamento_item.pit_empresa) and ');
    Query.SQL.Add('                                              (tb_pagamento.pag_tipo = ''CR'') and ');
    Query.SQL.Add('                                              (tb_pagamento.pag_origem = ''BD.PAG'') and ');
    Query.SQL.Add('                                              (tb_pagamento.pag_id_origem = :bordero) )) ');
    Query.SQL.Add('  and (tb_pagamento_item.pit_acao <> ''IN'')  ');
    Query.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('bordero').AsInteger := DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_ID.AsInteger;
    Query.Open;
    Query.FetchAll;
    if (Query.RecordCount > 0) then
      Registros := Query.FieldByName('registros').AsInteger;
    if (Registros > 1) then
    begin
      msg := 'Não podemos cancelar o Borderô, existe movimentação para crédito gerado ';
      ExisteMovimentacao := True;
    end;
    // TESTAR COM O JURO GERADO
    if not(ExisteMovimentacao) then
    begin
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add('select count(*) as registros from tb_pagamento_item ');
      Query.SQL.Add('where ');
      Query.SQL.Add('  (tb_pagamento_item.pit_empresa = :empresa) and ');
      Query.SQL.Add('  (tb_pagamento_item.pit_pagamento in  (select tb_pagamento.pag_id from tb_pagamento ');
      Query.SQL.Add('                                            where ');
      Query.SQL.Add('                                              (tb_pagamento.pag_empresa = tb_pagamento_item.pit_empresa) and ');
      Query.SQL.Add('                                              (tb_pagamento.pag_tipo = ''JR'') and ');
      Query.SQL.Add('                                              (tb_pagamento.pag_origem = ''BD.PAG'') and ');
      Query.SQL.Add('                                              (tb_pagamento.pag_id_origem = :bordero) )) ');
      Query.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
      Query.ParamByName('bordero').AsInteger := DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_ID.AsInteger;
      Query.Open;
      Query.FetchAll;
      if (Query.RecordCount > 0) then
        Registros := Query.FieldByName('registros').AsInteger;
      if (Registros > 1) then
      begin
        msg := 'Não podemos cancelar o Borderô, existe movimentação para juros gerado ';
        ExisteMovimentacao := True;
      end;
    end;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := ExisteMovimentacao;
end;

function ExisteMovimentacaoPagamentoSelecionado(var msg: string): Boolean;
var
  ExisteMovimentacao: Boolean;
  Query: TFDQuery;
begin
  // - Verificar se existe alguma movimentação após o processamento do borderô
  // para os documentos selecionados.
  ExisteMovimentacao := False;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBorderoPagamento.fdtrnsBorderoPagamento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select first 1 ');
    Query.SQL.Add('  tb_pagamento.pag_documento, ');
    Query.SQL.Add('  tb_pagamento_item.pit_pagamento, ');
    Query.SQL.Add('  tb_pagamento_item.pit_sequencial, ');
    Query.SQL.Add('  (select max(tb_pag.pit_sequencial) ');
    Query.SQL.Add('   from tb_pagamento_item tb_pag ');
    Query.SQL.Add('   where ');
    Query.SQL.Add('     (tb_pag.pit_empresa = tb_pagamento_item.pit_empresa) and ');
    Query.SQL.Add('     (tb_pag.pit_pagamento = tb_pagamento_item.pit_pagamento) ');
    Query.SQL.Add('   ) ultimo_sequencial ');
    Query.SQL.Add('from tb_pagamento_item ');
    Query.SQL.Add('  left outer join tb_pagamento on (tb_pagamento_item.pit_empresa = tb_pagamento.pag_empresa) and (tb_pagamento_item.pit_pagamento = tb_pagamento.pag_id) ');
    Query.SQL.Add('where ');
    Query.SQL.Add('  (tb_pagamento_item.pit_empresa = :empresa) and ');
    Query.SQL.Add('  (tb_pagamento_item.pit_origem_movimento = ''BD.PAG'') and ');
    Query.SQL.Add('  (tb_pagamento_item.pit_origem_numero = :origem_numero) ');
    Query.SQL.Add('  order by tb_pagamento_item.pit_sequencial desc');

    Query.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('origem_numero').AsInteger := DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_ID.AsInteger;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      Query.First;
      while not(Query.Eof) do
      begin
        if (Query.FieldByName('ultimo_sequencial').AsInteger > Query.FieldByName('pit_sequencial').AsInteger) then
        begin
          msg := 'Não podemos cancelar o Borderô, existe outra movimentação para o documento: ' + Query.FieldByName('pag_documento').AsString;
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
  Result := ExisteMovimentacao;
end;

function ExisteMovimentacaoChequeRecebidoSelecionado(var msg: string): Boolean;
var
  ExisteMovimentacao: Boolean;
  Query: TFDQuery;
begin
  // - Verificar se existe alguma movimentação após o processamento do borderô
  // para os Cheques Recebidos selecionados.
  ExisteMovimentacao := False;
  if (DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_QTDE_CHEQUE_REC.AsInteger > 0) then
  begin
    Query := TFDQuery.Create(nil);
    try
      Query.Connection := DMBase.fdconBase;
      Query.Transaction := DMBorderoPagamento.fdtrnsBorderoPagamento;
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
      Query.SQL.Add('  (tb_cheque_recebido_item.chri_origem_movimento = ''BD.PAG'') and ');
      Query.SQL.Add('  (tb_cheque_recebido_item.chri_origem_numero = :origem_numero) ');
      Query.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
      Query.ParamByName('origem_numero').AsInteger := DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_ID.AsInteger;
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

procedure IncluirBorderoPagamentoChequeRecebidoCMC7();
var
  Query: TFDQuery;
begin
  // Incluir Cheque no Borderô
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DmBase.fdconBase;
    Query.Transaction := DMBorderoPagamento.fdtrnsBorderoPagamento;

    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('insert into tb_bordero_pagamento_cheque (bpic_empresa,              ');
    Query.SQL.Add('                                         bpic_bordero_pagamento,    ');
    Query.SQL.Add('                                         bpic_sequencial,           ');
    Query.SQL.Add('                                         bpic_cheque_recebido)      ');
    Query.SQL.Add('                                values (:bpic_empresa,              ');
    Query.SQL.Add('                                        :bpic_bordero_pagamento,    ');
    Query.SQL.Add('                                        :bpic_sequencial,           ');
    Query.SQL.Add('                                        :bpic_cheque_recebido)      ');
    Query.ParamByName('bpic_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('bpic_bordero_pagamento').AsInteger := DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_ID.AsInteger;
    Query.ParamByName('bpic_sequencial').AsInteger := UClassBorderopagamento.SequencialBorderoPagamentoChequeRecebido(DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_ID.AsInteger);
    Query.ParamByName('bpic_cheque_recebido').AsInteger := DMChequeRecebido.fdqryPESQUISA_CMC7CHR_ID.AsInteger;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AbrirQueryRelatorioBorderoPagamento(pCodigo: Integer);
begin
  //Abrir Configuracao
  UClassBorderoPagamento.AbrirQueryConf;

  //Fecho antes para garantir
  DMBorderoPagamento.fdqryREL_BORDERO_PAG.Close;
  DMBorderoPagamento.fdqryREL_BORDERO_PAG_ITEM.Close;
  DMBorderoPagamento.fdqryREL_BORDERO_PAG_CHEQUE.Close;
  DMBorderoPagamento.fdqryREL_BORDERO_PAG_CH_EMITIDO.Close;
  //Cabeçalho
  DMBorderoPagamento.fdqryREL_BORDERO_PAG.ParamByName('bdp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBorderoPagamento.fdqryREL_BORDERO_PAG.ParamByName('bdp_id').AsInteger := pCodigo;
  DMBorderoPagamento.fdqryREL_BORDERO_PAG.Open();
  //Itens Pagamento
  DMBorderoPagamento.fdqryREL_BORDERO_PAG_ITEM.ParamByName('bpi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBorderoPagamento.fdqryREL_BORDERO_PAG_ITEM.ParamByName('bpi_bordero').AsInteger := pCodigo;
  DMBorderoPagamento.fdqryREL_BORDERO_PAG_ITEM.ParamByName('bpiordem').AsString := DMBorderoPagamento.fdqryBORDERO_PAG_CONFIGBPC_ORDEM_RELATORIO.AsString;
  DMBorderoPagamento.fdqryREL_BORDERO_PAG_ITEM.Open();
  //Cheques Emitidos
  DMBorderoPagamento.fdqryREL_BORDERO_PAG_CHEQUE.ParamByName('bpic_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBorderoPagamento.fdqryREL_BORDERO_PAG_CHEQUE.ParamByName('bpic_bordero').AsInteger := pCodigo;
  DMBorderoPagamento.fdqryREL_BORDERO_PAG_CHEQUE.Open();
  //Cheques recebidos
  DMBorderoPagamento.fdqryREL_BORDERO_PAG_CH_EMITIDO.ParamByName('che_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBorderoPagamento.fdqryREL_BORDERO_PAG_CH_EMITIDO.ParamByName('che_bordero').AsInteger := pCodigo;
  DMBorderoPagamento.fdqryREL_BORDERO_PAG_CH_EMITIDO.Open();
  //Tansferencia
  DMBorderoPagamento.fdqryREL_BORDERO_PAG_TRANS.ParamByName('cbcm_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBorderoPagamento.fdqryREL_BORDERO_PAG_TRANS.ParamByName('cbcm_id_origem').AsInteger := pCodigo;
  DMBorderoPagamento.fdqryREL_BORDERO_PAG_TRANS.Open();

  if (DMBorderoPagamento.fdqryREL_BORDERO_PAG_TRANS.RecordCount > 0) then
  begin
    DMBorderoPagamento.fdqryREL_BORDERO_PAG_TRANS.Open();
  end;
end;

procedure FecharQueryRelatorioBorderoPagamento;
begin
  DMBorderoPagamento.fdqryREL_BORDERO_PAG.Close;
  DMBorderoPagamento.fdqryREL_BORDERO_PAG_ITEM.Close;
  DMBorderoPagamento.fdqryREL_BORDERO_PAG_CHEQUE.Close;
  DMBorderoPagamento.fdqryREL_BORDERO_PAG_CH_EMITIDO.Close;
  DMBorderoPagamento.fdqryREL_BORDERO_PAG_TRANS.Close;
  if (DMChequeRecebido.fdtrnsChequeRecebido.Active) then
    DMChequeRecebido.fdtrnsChequeRecebido.Commit;
end;

// Abrir Query Mov. Contas
procedure AbrirQueryMovPlanoContas(pAbertura: TParametro);
begin
  DMBorderoPagamento.fdqryLISTA_MOVIMENTO_CONTA.Close;
  DMBorderoPagamento.fdqryLISTA_MOVIMENTO_CONTA.ParamByName('mov_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBorderoPagamento.fdqryLISTA_MOVIMENTO_CONTA.ParamByName('mov_origem').AsString := 'BD.PAG';
  DMBorderoPagamento.fdqryLISTA_MOVIMENTO_CONTA.ParamByName('mov_id_origem').AsInteger := pAbertura.pInteger01;
  DMBorderoPagamento.fdqryLISTA_MOVIMENTO_CONTA.Open();
end;

procedure FecharQueryMovPlanoContas();
begin
  DMBorderoPagamento.fdqryLISTA_MOVIMENTO_CONTA.Close;
end;

// Abrir Query Mov. Contas Realizado
procedure AbrirQueryMovPlanoContasRealizado(pAbertura: TParametro);
begin
  DMBorderoPagamento.fdqryLISTA_MOV_CONTA_REALIZADO.Close;
  DMBorderoPagamento.fdqryLISTA_MOV_CONTA_REALIZADO.ParamByName('movr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBorderoPagamento.fdqryLISTA_MOV_CONTA_REALIZADO.ParamByName('movr_origem').AsString := 'BD.PAG';
  DMBorderoPagamento.fdqryLISTA_MOV_CONTA_REALIZADO.ParamByName('movr_id_origem').AsInteger := pAbertura.pInteger01;
  DMBorderoPagamento.fdqryLISTA_MOV_CONTA_REALIZADO.Open();
end;

procedure FecharQueryMovPlanoContasRealizado();
begin
  DMBorderoPagamento.fdqryLISTA_MOV_CONTA_REALIZADO.Close;
end;

procedure ImprimirChequeEmitido(pBordero: Integer);
var
  Query: TFDQuery;
  vDataCheque, vExtenso, vTexto, vObservacao: string;
begin
  // Incluir Cheque no Borderô
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DmBase.fdconBase;
    Query.Transaction := DMBorderoPagamento.fdtrnsBorderoPagamento;

    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' select                                                ');
    Query.SQL.Add('     tb_cheque_emitido.che_id,                         ');
    Query.SQL.Add('     tb_cheque_emitido.che_numero_cheque,              ');
    Query.SQL.Add('     tb_cheque_emitido.che_banco_agencia,              ');
    Query.SQL.Add('     tb_cheque_emitido.che_conta_bancaria,             ');
    Query.SQL.Add('     tb_cheque_emitido.che_banco,                      ');
    Query.SQL.Add('     tb_cheque_emitido.che_valor_cheque,               ');
    Query.SQL.Add('     tb_cheque_emitido.che_dt_emissao,                 ');
    Query.SQL.Add('     tb_cheque_emitido.che_dt_vencimento,              ');
    Query.SQL.Add('     tb_cheque_emitido.che_dt_compesacao,                 ');
    Query.SQL.Add('     tb_fornecedor.for_rsocial_nome,                      ');
    Query.SQL.Add('     (upper(tb_banco.bco_nome_banco)) as bco_nome_banco,  ');
    Query.SQL.Add('     tb_cheque_emitido.che_nominal,                       ');
    Query.SQL.Add('     tb_cheque_emitido.che_observacao                     ');
    Query.SQL.Add(' from tb_cheque_emitido                                   ');
    Query.SQL.Add('     left outer join tb_fornecedor on (tb_cheque_emitido.che_fornecedor = tb_fornecedor.for_id) ');
    Query.SQL.Add('     left outer join tb_banco on (tb_cheque_emitido.che_banco = tb_banco.bco_codigo_banco) ');
    Query.SQL.Add(' where                                                    ');
    Query.SQL.Add('    (                                                     ');
    Query.SQL.Add('       (tb_cheque_emitido.che_empresa = :che_empresa)     ');
    Query.SQL.Add('    and                                                   ');
    Query.SQL.Add('       (tb_cheque_emitido.che_origem = ''BD.PAG'')        ');
    Query.SQL.Add('    and                                                   ');
    Query.SQL.Add('       (tb_cheque_emitido.che_id_origem = :che_bordero)   ');
    Query.SQL.Add('    )                                                     ');
    Query.SQL.Add(' order by tb_cheque_emitido.che_id                        ');


    Query.ParamByName('che_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('che_bordero').AsInteger := pBordero;
    Query.Open;

    if (Query.RecordCount > 0) then
    begin
      DMBorderoPagamento.fdqryIMPRIMIR_CHEQUE.Close;
      DMBorderoPagamento.fdqryIMPRIMIR_CHEQUE.Open;
      DMBorderoPagamento.fdqryIMPRIMIR_CHEQUE.EmptyDataSet;

      Query.First;
      while not (Query.Eof) do
      begin

        vTexto := EmptyStr;
        vDataCheque := EmptyStr;
        vExtenso := EmptyStr;
        vObservacao := EmptyStr;

        vDataCheque := TGlobal.GetInstance.CidNome +
                       '(' +
                       TGlobal.GetInstance.EstSigla +
                       ')' +
                       StringOfChar(' ', 10) +
                       FormatDateTime('dd', Query.FieldByName('che_dt_vencimento').AsDateTime) +
                       StringOfChar(' ', 10) +
                       FormatDateTime('mmmm', Query.FieldByName('che_dt_vencimento').AsDateTime) +
                       StringOfChar(' ', 10) +
                       FormatDateTime('yyyy', Query.FieldByName('che_dt_vencimento').AsDateTime);

        vExtenso := TGlobal.GetInstance.PreencherEspacoDireita(TGlobal.GetInstance.valorPorExtenso(Query.FieldByName('che_valor_cheque').AsCurrency) +
                                                                    ' ',
                                                                    '*',
                                                                    255);
        vTexto := vTexto + Copy(vExtenso, 1, 100) + ' ';
        vTexto := vTexto + Copy(vExtenso, 101, 100);

        vObservacao := 'Complemento do bordero de pagamento ' +
                       FormatFloat('00000000', pBordero) +
                       sLineBreak +
                       Query.FieldByName('che_observacao').AsString;

          DMBorderoPagamento.fdqryIMPRIMIR_CHEQUE.Insert;
            DMBorderoPagamento.fdqryIMPRIMIR_CHEQUECHE_EMPRESA.AsString    := TGlobal.GetInstance.EmpFantasia;
            DMBorderoPagamento.fdqryIMPRIMIR_CHEQUECHE_BANCO.AsString      := Query.FieldByName('che_banco').AsString;
            DMBorderoPagamento.fdqryIMPRIMIR_CHEQUECHE_AGENCIA.AsString    := Query.FieldByName('che_banco_agencia').AsString;
            DMBorderoPagamento.fdqryIMPRIMIR_CHEQUECHE_CONTA.AsString      := Query.FieldByName('che_conta_bancaria').AsString;
            DMBorderoPagamento.fdqryIMPRIMIR_CHEQUECHE_NUMERO.AsString     := Query.FieldByName('che_numero_cheque').AsString;
            DMBorderoPagamento.fdqryIMPRIMIR_CHEQUECHE_EXTENSO.AsString    := vTexto;
            DMBorderoPagamento.fdqryIMPRIMIR_CHEQUECHE_NOME_BANCO.AsString := Query.FieldByName('bco_nome_banco').AsString;
            DMBorderoPagamento.fdqryIMPRIMIR_CHEQUECHE_DATA.AsString       := vDataCheque;
            DMBorderoPagamento.fdqryIMPRIMIR_CHEQUECHE_NOMINAL.AsString    := Query.FieldByName('che_nominal').AsString;
            DMBorderoPagamento.fdqryIMPRIMIR_CHEQUECHE_OBSERVACAO.AsString := vObservacao;

          DMBorderoPagamento.fdqryIMPRIMIR_CHEQUE.Post;

        Query.Next;
      end;

      DMBorderoPagamento.fdqryIMPRIMIR_CHEQUE.Refresh;

    end;

  finally
    FreeAndNil(Query);
  end;

end;

//Configuração da impressão dos itens de recebimento no borderô.
procedure AbrirQueryConf();
begin
  // Abrir Query para manutenção das configurações de impressão.
  DMBorderoPagamento.fdqryBORDERO_PAG_CONFIG.Close;
  DMBorderoPagamento.fdqryBORDERO_PAG_CONFIG.ParamByName('bpc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBorderoPagamento.fdqryBORDERO_PAG_CONFIG.Open;
end;

procedure IniciarCadastroConf();
begin
  // Abrir Query Configuração
  UClassBorderoPagamento.AbrirQueryConf;
  // Se não encontrar registro inclui um registro de configuração
  if (DMBorderoPagamento.fdqryBORDERO_PAG_CONFIG.RecordCount = 0) then
  begin
    vAcaoConf := 'I';
    DMBorderoPagamento.fdqryBORDERO_PAG_CONFIG.Insert;
    DMBorderoPagamento.fdqryBORDERO_PAG_CONFIGBPC_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMBorderoPagamento.fdqryBORDERO_PAG_CONFIGBPC_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_BORDERO_PAGAMENTO_CONFIG');
  end
  else // Se encontrar coloca em edição
  begin
    DMBorderoPagamento.fdqryBORDERO_PAG_CONFIG.Edit;
    vAcaoConf := 'A';
    // Copiar Query para Auditar
    QryAnteriorConf := TFDQuery.Create(nil);
    QryAnteriorConf.Connection := DMBase.fdconBase;
    QryAnteriorConf.Transaction := DMBorderoPagamento.fdtrnsBorderoPagamento;
    QryAnteriorConf.Close;
    QryAnteriorConf.SQL.Clear;
    QryAnteriorConf.SQL.Text := DMBorderoPagamento.fdqryBORDERO_PAG_CONFIG.SQL.Text;
    QryAnteriorConf.ParamByName('bpc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnteriorConf.Open;
  end;
end;

procedure FinalizarCadastroConf(Botao: string);
begin
  if (Botao = 'CON') then
  begin
    // Gravar Auditoria
    QryNovoConf := DMBorderoPagamento.fdqryBORDERO_PAG_CONFIG;
    UClassAuditoria.AuditarQuery('TB_BORDERO_PAGAMENTO_CONFIG', 'BORDERO PAGAMENTO CONFIG', DMBorderoPagamento.fdqryBORDERO_PAG_CONFIGBPC_EMPRESA.AsString, 'CONFIGURACAO PEDIDO COMPRA', vAcaoConf, getNow, QryAnteriorConf, QryNovoConf, DMBorderoPagamento.fdtrnsBorderoPagamento, TGlobal.GetInstance.UsuId);
    // Gravar configuração
    if (DMBorderoPagamento.fdqryBORDERO_PAG_CONFIG.State in [dsEdit, dsInsert]) then
      DMBorderoPagamento.fdqryBORDERO_PAG_CONFIG.Post;
    // Comitar e fechar Transação
    if (DMBorderoPagamento.fdtrnsBorderoPagamento.Active) then
      DMBorderoPagamento.fdtrnsBorderoPagamento.Commit;
  end
  else
  if (Botao = 'CAN') then
  begin
    if (DMBorderoPagamento.fdqryBORDERO_PAG_CONFIG.State in [dsEdit]) then
      DMBorderoPagamento.fdqryBORDERO_PAG_CONFIG.Cancel;
    if (DMBorderoPagamento.fdtrnsBorderoPagamento.Active) then
      DMBorderoPagamento.fdtrnsBorderoPagamento.Rollback;
  end;
  DMBorderoPagamento.fdqryBORDERO_PAG_CONFIG.Close;
  UClassAuditoria.FecharQueryAuditoriaRegistro;
end;

procedure AbrirQueryRelResumoBordero(pFornecedor: string; pDataInicial, pDataFinal: TDate);
var
  SqlPadrao: String;
begin
  DMBorderoPagamento.fdqryREL_RESUMO_BORDERO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMBorderoPagamento.fdqryREL_RESUMO_BORDERO);
  DMBorderoPagamento.fdqryREL_RESUMO_BORDERO.SQL.Clear;
  DMBorderoPagamento.fdqryREL_RESUMO_BORDERO.SQL.Add(SqlPadrao);
  DMBorderoPagamento.fdqryREL_RESUMO_BORDERO.SQL.Add(' where  (tb_bordero_pagamento_item.bpi_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ') ');

  if (pFornecedor <> EmptyStr) then
    DMBorderoPagamento.fdqryREL_RESUMO_BORDERO.SQL.Add('    and (tb_pagamento.pag_fornecedor = ' + pFornecedor + ') ');

  if (pDataFinal  >= pDataInicial) and (pDataFinal > 0) then
    DMBorderoPagamento.fdqryREL_RESUMO_BORDERO.SQL.Add(' and (tb_bordero_pagamento.bdp_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );

  DMBorderoPagamento.fdqryREL_RESUMO_BORDERO.SQL.Add(' order by tb_bordero_pagamento_item.bpi_valor_pago desc');
  DMBorderoPagamento.fdqryREL_RESUMO_BORDERO.Open();
end;

end.
