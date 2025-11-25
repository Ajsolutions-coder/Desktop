unit UClassBorderoRecebimento;

interface

uses UClassGlobal, UDMBorderoRecebimento, System.SysUtils, UClassCliente, DB, FireDAC.Comp.Client, UDMBase, System.Variants,
     Vcl.Dialogs, frxClass, frxPrinter, System.StrUtils, Vcl.Controls,
  UClassPlanoContas, UDMPlanoContas, UClassMovContaRealizado, Vcl.Forms;

  procedure AbrirQueryLista;
  procedure FecharQueryLista();
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure IniciarCadastroPrevisao(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  procedure CalcularValorBordero(Acao: string);
  procedure CalcularValorBorderoPrevisao();
  procedure BaixarRecebimentos();
  procedure AtualizarJurosRecebimentos();
  procedure AtualizarBorderoRecebimentoItem(valor_recebido: Real; empresa, bordero_recebimento, sequencial: Integer);
  procedure FiltrarQueryBorderoRecebimento(pBordero, pCliente, pDocumentoRec, pNumeroCheque, pStatus :string; pDataInicial, pDataFinal: TDate);
  function VerificarExisteBorderoAberto(pRecebimento: Integer): Integer;
  procedure LancarJurosCombinado(pValor: Currency; pObs: String);

  // movimentação de Caixa
  procedure LancarMovimentacaoCaixa();

  // Movimentação Plano de Contas
  procedure MovimentarConta(pHistorico: String; pContaDebito, pContaCredito: Integer; pValor: Currency);
  procedure LancarMovimentacaoPlanoContas();

  // Itens
  procedure AbrirQueryItens(pAberturaItem: TParametro);
  procedure FecharQueryItens();
  procedure MarcarJurosSelecionados(pMarcar: string);
  procedure IncluirBorderoRecebimentoItem(pRecebimento: integer; pValor, pValorMulta, pValorJuros: Currency);
  procedure IncluirBorderoRecebimentoSelecionados();
  procedure IncluirBorderoRecebimentoItemPrevisao();
  function SequencialBorderoRecebimentoItem(borderoRecebimento: Integer): Integer;
  procedure ExcluirBorderoRecebimentoItem(pBorderoRecebimento: integer);

  // Selecionar Recebimentos
  procedure AbrirQuerySelecionarRecebimentos(pAbertura: TParametro);
  procedure FecharQuerySelecionarRecebimentos;
  procedure MarcarRecebimentos(str: string);
  procedure FiltrarQuerySelecionarRecebimentos(pBorderoRecebimento, pCliente, pGrupoCliente: Integer; pDataVenctoInicial, pDataVenctoFinal: TDate);
  procedure FiltrarQuerySelecionarRecebimentosPrevisao(pCliente, pGrupoCliente: Integer; pDataVenctoInicial, pDataVenctoFinal: TDate; pTipo: string);

  // Cheques
  procedure AbrirQueryChequesRecebidos(pAberturaCheque: TParametro);
  procedure FecharQueryChequesRecebidos();
  procedure ExcluirChequesBorderoRecebimento();

  // Transferência
  procedure AbrirQueryMovBancaria(pAbertura: TParametro);
  procedure FecharQueryMovBancaria();

  // Cancelar Bordero Recebimento
  procedure CancelarCheques();
  procedure CancelarMovBancaria();
  procedure ExcluirMovBancaria();
  procedure CancelarBordero();
  procedure CancelarRecebimentoSelecionado();
  procedure ExcluiBaixaRecebimentosSelecionado(pOrigem: string; pOrigemNumero: Integer);
  procedure ExcluirRecebimentosBorderoGerados(pIdRec: Integer);
  procedure AtualizarStatusRecebimentos();

  function PodeCancelarBordero(var msg: string): Boolean;
  function ExisteMovimentacaoCheque(var msg: string): Boolean;
  function ExisteMovimentacaoRecebimentoSelecionado(var msg: string): Boolean;
  function ExisteMovimentacaoRecebimentoCriado(var msg: string): Boolean;

  //Configuração da impressão dos itens de borderô
  procedure AbrirQueryConf();
  procedure IniciarCadastroConf();
  procedure FinalizarCadastroConf(Botao: string);

  //Impressão do Recibo de Pagamento Cliente.
  procedure AbrirQueryReciboPagamento(pIdBordero, pIdCliente: Integer);
  procedure FecharQueryReciboPagamento;
  procedure ImprimirReciboPagamento();
  procedure ImprimirReciboPagamentoFast();
  procedure ImprimirRelatorioBordero();

  //Impressão do Relatório do Borderô de Pagamento.
  procedure AbrirQueryRelBorderoRecebimento(pIdBordero : integer);
  procedure FecharQueryRelBorderoRecebimento();

  // Plano de Contas
  procedure AbrirQueryMovPlanoContas(pAbertura: TParametro);
  procedure FecharQueryMovPlanoContas();

  function VerificaTipoSistema(pIdBordero: integer): string;

  var
    vAcaoConf: string;
    QryAnteriorConf, QryNovoConf: TFDQuery;
    vHint: THintWindow;

implementation

uses UClassRecebimento, UClassChequeRecebido, UClassAuditoria,
  UClassContaBancaria, UClassCaixa, UClassMovimentoCaixa, UClassProduto,
  UClassMovimentoConta, UDMContaBancaria, UClassFormaPagto;

procedure AbrirQueryLista;
begin
  DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.Close;
  DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.ParamByName('bdr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.ParamByName('bdr_dt_emissao').AsDate := getDate;
  DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.Open();
end;

procedure FecharQueryLista;
begin
  DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.Close;
  DMBorderoRecebimento.fdqryBORDERO_RECEBIMENTO_CONFIG.Close;
  if (DMBorderoRecebimento.fdtrnsBorderoRecebimento.Active) then
    DMBorderoRecebimento.fdtrnsBorderoRecebimento.Commit;
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  // Abrir Query Lista Itens
  UClassBorderoRecebimento.AbrirQueryItens(pAbertura);
  // Abrir Query Lista Cheques Recebidos
  UClassBorderoRecebimento.AbrirQueryChequesRecebidos(pAbertura);
  // Abrir Query Lista Mov. Conta Bancaria
  UClassBorderoRecebimento.AbrirQueryMovBancaria(pAbertura);

  // Abrir Query Lista Mov. Conta Bancaria
  UClassBorderoRecebimento.AbrirQueryMovPlanoContas(pAbertura);

  // Abrir Query para manutenção do Recebimento
  DMBorderoRecebimento.fdqryTB_BORDERO_REC.Close;
  DMBorderoRecebimento.fdqryTB_BORDERO_REC.ParamByName('bdr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBorderoRecebimento.fdqryTB_BORDERO_REC.ParamByName('bdr_id').AsInteger := pAbertura.pInteger01;
  DMBorderoRecebimento.fdqryTB_BORDERO_REC.Open;

  //Abrir query de Configuração
  UClassBorderoRecebimento.AbrirQueryConf;
end;


procedure FinalizarCadastro(Botao, Acao: string);
var
  mensagem: string;
  vBorderoID, vBorderoDesc: string; // Variavel para armazenar ID e Nome para Auditoria
  vCliente: TCliente;
begin
  if (Botao <> 'CAN') then
  begin
    vBorderoID   := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsString;
    if (DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CLIENTE.AsInteger > 0) then
    begin
      vCliente := UClassCliente.RetornarDadosCliente(DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CLIENTE.AsInteger);
      try
        vBorderoDesc := 'RECEBIDO DE: ' + vCliente.CliRSocialNome;
      finally
        FreeAndNil(vCliente);
      end;
    end;
  end;
  if (Botao = 'SALVAR') then
  begin
    // Calcular totais Bordero
    UClassBorderoRecebimento.CalcularValorBordero(Acao);
    // Gravar Bordero Recebimento
    if (DMBorderoRecebimento.fdqryTB_BORDERO_REC.State in [dsEdit, dsInsert]) then
      DMBorderoRecebimento.fdqryTB_BORDERO_REC.Post;

    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      UClassAuditoria.AuditarQuery('TB_BORDERO_RECEBIMENTO', 'BODERÔ DE RECEBIMENTO', vBorderoID, vBorderoDesc, Acao, getNow, Nil, Nil, DMBorderoRecebimento.fdtrnsBorderoRecebimento, TGlobal.GetInstance.UsuId);
    end;
    // Comitar e fechar Transação
    if (DMBorderoRecebimento.fdtrnsBorderoRecebimento.Active) then
      DMBorderoRecebimento.fdtrnsBorderoRecebimento.Commit;
  end
  else
  if (Botao = 'CON') then
  begin
    if (Acao = 'I') or (Acao = 'A')  then
    begin
      // Calcular totais Bordero
      UClassBorderoRecebimento.CalcularValorBordero(Acao);
      // Lançar Movimentação do Caixa
      if (DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CAIXA.AsInteger > 0) then
      begin
        UClassBorderoRecebimento.LancarMovimentacaoCaixa;
      end;
      // Baixar Recebimentos
      UClassBorderoRecebimento.BaixarRecebimentos();

      // Lançar Movimentação do Plano de Contas
      if (DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CONTA.AsInteger > 0) then
      begin
        DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEM.Refresh;
        UClassBorderoRecebimento.CalcularValorBordero(Acao);
        UClassBorderoRecebimento.LancarMovimentacaoPlanoContas;
      end;
      DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_STATUS.AsString := 'A';
      // Gravar Bordero Recebimento
      if (DMBorderoRecebimento.fdqryTB_BORDERO_REC.State in [dsEdit, dsInsert]) then
        DMBorderoRecebimento.fdqryTB_BORDERO_REC.Post;
    end
    else
    if (Acao = 'V') then
    begin
      if (DMBorderoRecebimento.fdqryTB_BORDERO_REC.State in [dsEdit, dsInsert]) then
        DMBorderoRecebimento.fdqryTB_BORDERO_REC.Post;
    end
    else
    if (Acao = 'E') then     // EXCLUSÃO DESABILITADO
    begin
       // Excluir Movimentações dos recebimentos
       // Excluir Bordero Recebimento Itens
      UClassBorderoRecebimento.ExcluirBorderoRecebimentoItem(DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsInteger);
      // Excluir Cheques Recebidos do Borderô
      UClassBorderoRecebimento.ExcluirChequesBorderoRecebimento();

      //Excluir Créditos Gerados
      UClassRecebimento.CancelarRecebimentoCriado('BD.REC',
                                                  DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsInteger,
                                                  DMBorderoRecebimento.fdtrnsBorderoRecebimento);
      // Excluir Mov Bancária do Borderô
      UClassBorderoRecebimento.ExcluirMovBancaria();
      //UClassContaBancaria.ExcluirMovimentacaoContaBancaria('BD.REC', DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsInteger, DMBorderoRecebimento.fdtrnsBorderoRecebimento, False);
      // Excluir Recebimento
      DMBorderoRecebimento.fdqryTB_BORDERO_REC.Delete;
    end
    else
    if (Acao = 'C') then
    begin
     {
      ( 1°) - Verificar se o borderô pode ser cancelado
         ( ) - O Borderô foi lançado dentro do mês corrente
         ( ) - O Borderô tem cheques, os cheques foram utilizados em outro processamento
         ( ) - O Borderô criou um Recebimento [CR - JR], o Recebimento criado foi utilizado?
         ( ) - Algum dos Recebimentos selecionados tiveram movimentação posterior ao borderô?
      }
      if not(PodeCancelarBordero(mensagem)) then
        raise Exception.Create(mensagem);
      {
       ( 2°) - Excutar os seguintes passos para cancelar o Borderô
         ( ) - Se foram lançados cheques no Borderô, primeiro cancelar os cheques lançados.
         ( ) - Cancelar a baixa de todos Recebimentos selecionados
         ( ) - Cancelar os documentos de Juros ou Crédito criados no borderô
         ( ) - Cancelar o Boderô
      }
      CancelarBordero();
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      UClassAuditoria.AuditarQuery('TB_BORDERO_RECEBIMENTO', 'BODERÔ DE RECEBIMENTO', vBorderoID, vBorderoDesc, Acao, getNow, Nil, Nil, DMBorderoRecebimento.fdtrnsBorderoRecebimento, TGlobal.GetInstance.UsuId);
    end;
    // Comitar e fechar Transação
    if (DMBorderoRecebimento.fdtrnsBorderoRecebimento.Active) then
      DMBorderoRecebimento.fdtrnsBorderoRecebimento.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (Acao = 'I') then
    begin
      if (not(DMBorderoRecebimento.fdqryTB_BORDERO_REC.Active)) then
        Exit;
      // Excluir baixa desse bordero se houver
      UClassBorderoRecebimento.ExcluiBaixaRecebimentosSelecionado('BD.REC', DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsInteger);
      // Excluir Bordero Recebimento Itens
      UClassBorderoRecebimento.ExcluirBorderoRecebimentoItem(DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsInteger);

      UClassRecebimento.CancelarRecebimentoCriado('BD.REC', DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsInteger, DMBorderoRecebimento.fdtrnsBorderoRecebimento);
      // Excluir Cheques Recebidos do Borderô
      UClassBorderoRecebimento.ExcluirChequesBorderoRecebimento();
      // Excluir Mov Bancária do Borderô
      UClassBorderoRecebimento.ExcluirMovBancaria();
//      UClassContaBancaria.ExcluirMovimentacaoContaBancaria('BD.REC', DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsInteger, DMBorderoRecebimento.fdtrnsBorderoRecebimento, False);
      // Cancelar movimentação Caixa
      UClassMovimentoCaixa.ExcluirMovimentacaoCaixa('BD.REC', DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsInteger, DMBorderoRecebimento.fdtrnsBorderoRecebimento);
      UClassMovimentoConta.ExcluirMovimentacaoConta('BD.REC', DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsInteger, DMBorderoRecebimento.fdtrnsBorderoRecebimento);
      DMBorderoRecebimento.fdqryTB_BORDERO_REC.Delete;
      if (DMBorderoRecebimento.fdtrnsBorderoRecebimento.Active) then
        DMBorderoRecebimento.fdtrnsBorderoRecebimento.Commit;
    end
    else
    begin
      if (DMBorderoRecebimento.fdqryTB_BORDERO_REC.State in [dsEdit]) then
        DMBorderoRecebimento.fdqryTB_BORDERO_REC.Cancel;
      if (DMBorderoRecebimento.fdtrnsBorderoRecebimento.Active) then
        DMBorderoRecebimento.fdtrnsBorderoRecebimento.Rollback;
    end;
  end;
  // Fechar Query Lista Itens
  UClassBorderoRecebimento.FecharQueryItens;
  // Fechar Query Lista Cheques Recebidos
  UClassBorderoRecebimento.FecharQueryChequesRecebidos;
  // Fechar Query Lista Mov Bancaria
  UClassBorderoRecebimento.FecharQueryMovBancaria;
  // Fechar Query Plano Contas
  UClassBorderoRecebimento.FecharQueryMovPlanoContas();
  // Fechar Query Manutenção Recebimento
  DMBorderoRecebimento.fdqryTB_BORDERO_REC.Close;
  // Fechar Query Lookup Cliente
  UClassCliente.FecharQueryPesquisa;

  // Comita transação da conta bancaria
  // Os Movimentos de Conta bancaria traalham com CommitRetaining por isso é importante esse commit para fechar a transação
  if (DMContaBancaria.fdtrnsContaBancaria.Active) then
    DMContaBancaria.fdtrnsContaBancaria.Commit;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
var
  vobjCaixa: TCaixa;
begin
  if (DMContaBancaria.fdtrnsContaBancaria.Active) then
    DMContaBancaria.fdtrnsContaBancaria.Commit;
  DMBorderoRecebimento.fdtrnsBorderoRecebimento.StartTransaction;
  DMBorderoRecebimento.fdqryTB_BORDERO_REC.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMBorderoRecebimento.fdqryTB_BORDERO_REC.Insert;

    // 3 - Buscar o ultimo sequencial
    DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_BORDERO_RECEBIMENTO');

    // 4 - Preecher os campos chave
    DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_STATUS.AsString := 'D';
    DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_DT_LANCAMENTO.AsDateTime := getNow;
    DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_DT_EMISSAO.AsDateTime := getDate;
    DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_QUANTIDADE_CHEQUE.AsFloat := 0;
    DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_CHEQUE.AsFloat := 0;
    DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_QUANTIDADE_RECEBIMENTO.AsFloat := 0;
    DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_RECEBIMENTO.AsFloat := 0;
    DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_QUANTIDADE_CREDITO.AsFloat := 0;
    DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_CREDITO.AsFloat := 0;
    DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_QUANTIDADE_JUROS.AsFloat := 0;
    DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_JUROS.AsFloat := 0;
    DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_RECEBIDO_DINHEIRO.AsFloat := 0;
    DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_RECEBIDO_CARTAO.AsFloat := 0;
    DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_RECEBIDO_TOTAL.AsFloat := 0;

    DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_USUARIO.AsInteger := TGlobal.GetInstance.UsuId;

    if (pAbertura.pString01 <> EmptyStr) then
      DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ORIGEM.AsString := pAbertura.pString01;
    if (pAbertura.pInteger02 > 0) then
      DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID_ORIGEM.AsInteger := pAbertura.pInteger02;


    // Buscar Caxa Padrão
    if (TGlobal.GetInstance.EmpcCaixaPadrao > 0) then
      DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CAIXA.AsInteger := TGlobal.GetInstance.EmpcCaixaPadrao;

    UClassPlanoContas.AbrirConfPlanoContas;
    try
      if (DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CONTA_RECEBER.AsInteger > 0) then
        DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CONTA.AsInteger := DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CONTA_RECEBER.AsInteger;
    finally
      UClassPlanoContas.FecharConfPlanoContas;
    end;

    // Buscar Caixa vinculado a Usuario
    vobjCaixa := UClassCaixa.RetornaDadosCaixa(0, DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_USUARIO.AsInteger);
    try
      if (vobjCaixa.PCaxId > 0) then
        DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CAIXA.AsInteger := vobjCaixa.PCaxId;
    finally
      FreeAndNil(vobjCaixa);
    end;

    // 5 - Aplicar um commit não cíclico
    DMBorderoRecebimento.fdqryTB_BORDERO_REC.Post;
    if (DMBorderoRecebimento.fdtrnsBorderoRecebimento.Active) then
      DMBorderoRecebimento.fdtrnsBorderoRecebimento.CommitRetaining;

    // 6 - Colocar o dataset em modo de edição
    DMBorderoRecebimento.fdqryTB_BORDERO_REC.Edit;

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMBorderoRecebimento.fdqryTB_BORDERO_REC.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C')  then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

procedure IniciarCadastroPrevisao(Acao: string; pAbertura: TParametro);
begin
  DMBorderoRecebimento.fdtrnsBorderoRecebimento.StartTransaction;
  DMBorderoRecebimento.fdmtblBorderoPrevisao.Close;
  DMBorderoRecebimento.fdmtblBorderoPrevisao.Open;
  DMBorderoRecebimento.fdmtblBorderoPrevisao.EmptyDataSet;

  DMBorderoRecebimento.fdmtblBorderoPrevisaoItens.Close;
  DMBorderoRecebimento.fdmtblBorderoPrevisaoItens.Open;
  DMBorderoRecebimento.fdmtblBorderoPrevisaoItens.EmptyDataSet;

  DMBorderoRecebimento.fdmtblBorderoPrevisao.Insert;
  DMBorderoRecebimento.fdqryBorderoPrevisaoBDRP_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_BORDERO_RECEBIMENTO_PREVISAO');
  DMBorderoRecebimento.fdqryBorderoPrevisaoBDRP_DATA_LANCAMENTO.AsDateTime := getNow;
  DMBorderoRecebimento.fdqryBorderoPrevisaoBDRP_USUARIO.AsInteger := TGlobal.GetInstance.UsuId;
  DMBorderoRecebimento.fdqryBorderoPrevisaoBDRP_VALOR_CREDITO.AsCurrency := 0;
  DMBorderoRecebimento.fdqryBorderoPrevisaoBDRP_VALOR_MORA_JUROS.AsCurrency := 0;
  DMBorderoRecebimento.fdqryBorderoPrevisaoBDRP_TOTAL_DESCONTO.AsCurrency := 0;
  DMBorderoRecebimento.fdqryBorderoPrevisaoBDRP_TOTAL_RECEBER.AsCurrency := 0;
  DMBorderoRecebimento.fdqryBorderoPrevisaoBDRP_QTDE_CREDITO.AsCurrency := 0;
  DMBorderoRecebimento.fdqryBorderoPrevisaoBDRP_QTDE_JUROS.AsCurrency := 0;
  DMBorderoRecebimento.fdqryBorderoPrevisaoBDRP_QTDE_RECEBIMENTO.AsCurrency := 0;
  DMBorderoRecebimento.fdmtblBorderoPrevisao.Post;
end;

procedure CalcularValorBordero(Acao: string);
begin
  if ((Acao = 'I') or (Acao = 'A')) then
  begin
    // CalcularValorBordero
    DMBorderoRecebimento.fdqryTB_BORDERO_REC.OnCalcFields(DMBorderoRecebimento.fdqryTB_BORDERO_REC);
    // Mov. Conta Bancária
    DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_MOV_BANCARIA.AsCurrency := DMBorderoRecebimento.fdqryTB_BORDERO_RECFC_VALOR_MOV_BANCARIA.AsCurrency;
    // Cheques
    DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_QUANTIDADE_CHEQUE.AsInteger := DMBorderoRecebimento.fdqryTB_BORDERO_RECFC_QTDE_CHEQUE.AsInteger;
    DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_CHEQUE.AsFloat := DMBorderoRecebimento.fdqryTB_BORDERO_RECFC_VALOR_CHEQUE.AsFloat;
    // Recebimentos
    DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_QUANTIDADE_RECEBIMENTO.AsInteger := DMBorderoRecebimento.fdqryTB_BORDERO_RECFC_QTDE_RECEBIMENTO.AsInteger;
    DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_RECEBIMENTO.AsFloat := DMBorderoRecebimento.fdqryTB_BORDERO_RECFC_VALOR_RECEBIMENTO.AsFloat;
    // Crédito
    DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_QUANTIDADE_CREDITO.AsInteger := DMBorderoRecebimento.fdqryTB_BORDERO_RECFC_QTDE_CREDITO.AsInteger;
    DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_CREDITO.AsFloat := DMBorderoRecebimento.fdqryTB_BORDERO_RECFC_VALOR_CREDITO.AsFloat;
    // Juros
    DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_QUANTIDADE_JUROS.AsInteger := DMBorderoRecebimento.fdqryTB_BORDERO_RECFC_QTDE_JUROS.AsInteger;
    DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_JUROS.AsFloat := DMBorderoRecebimento.fdqryTB_BORDERO_RECFC_VALOR_JUROS.AsFloat;
    // Total à receber
    DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_TOTAL_RECEBER.AsFloat :=  DMBorderoRecebimento.fdqryTB_BORDERO_RECFC_TOTAL_RECEBER.AsFloat;
    // Total à recebido
    DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_RECEBIDO_TOTAL.AsFloat :=  DMBorderoRecebimento.fdqryTB_BORDERO_RECFC_TOTAL_RECEBIDO.AsFloat;

  end;
end;

procedure CalcularValorBorderoPrevisao();
begin
  DMBorderoRecebimento.fdmtblBorderoPrevisao.Edit;

    // CalcularValorBordero
    DMBorderoRecebimento.fdmtblBorderoPrevisao.OnCalcFields(DMBorderoRecebimento.fdmtblBorderoPrevisao);

    // Recebimentos
    DMBorderoRecebimento.fdqryBorderoPrevisaoBDRP_QTDE_RECEBIMENTO.AsInteger := DMBorderoRecebimento.fdqryBorderoPrevisaoFC_QTDE_RECEBIMENTO.AsInteger;
    DMBorderoRecebimento.fdqryBorderoPrevisaoBDRP_TOTAL_RECEBER.AsFloat := DMBorderoRecebimento.fdqryBorderoPrevisaoFC_TOTAL_RECEBER.AsFloat;

    // Crédito
    DMBorderoRecebimento.fdqryBorderoPrevisaoBDRP_QTDE_CREDITO.AsInteger := DMBorderoRecebimento.fdqryBorderoPrevisaoFC_QTDE_CREDITO.AsInteger;
    DMBorderoRecebimento.fdqryBorderoPrevisaoBDRP_VALOR_CREDITO.AsFloat := DMBorderoRecebimento.fdqryBorderoPrevisaoFC_VALOR_CREDITO.AsFloat;

    // Desconto
    DMBorderoRecebimento.fdqryBorderoPrevisaoBDRP_TOTAL_DESCONTO.AsFloat := DMBorderoRecebimento.fdqryBorderoPrevisaoFC_TOTAL_DESCONTO.AsFloat;

    // Juros
    DMBorderoRecebimento.fdqryBorderoPrevisaoBDRP_QTDE_JUROS.AsInteger := DMBorderoRecebimento.fdqryBorderoPrevisaoFC_QTDE_JUROS.AsInteger;
    //DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_JUROS.AsFloat := DMBorderoRecebimento.fdqryBorderoPrevisaoFC_VALOR_JUROS.AsFloat;

    // Total Selecionado
    DMBorderoRecebimento.fdqryBorderoPrevisaoBDRP_VALOR_SELECIONADO.AsFloat :=  DMBorderoRecebimento.fdqryBorderoPrevisaoFC_VALOR_SELECIONADO.AsFloat;

    // Total à receber
    DMBorderoRecebimento.fdqryBorderoPrevisaoBDRP_TOTAL_RECEBER.AsFloat :=  DMBorderoRecebimento.fdqryBorderoPrevisaoFC_TOTAL_RECEBER.AsFloat;

  DMBorderoRecebimento.fdmtblBorderoPrevisao.Post;
end;

procedure BaixarRecebimentos();
var
  ValorRecebido, ValorRecebidoItem, ValorControleMoeda, ValorRecebidoMoeda: Currency;
  vValorControleEnt, vValorRecDinheiro, vValorRecCartao, vValorRecCheque, vValorRecCredito: Currency; // variavel usada para testar se o valor da moeda informada vai dar entrada nos recebimentos do Sistema N ou no sistema S
  ObjRecebimentoItem: TRecebimentoItem;
  ObjRecebimento: TRecebimento;
  vObjTipoMoeda: Array  of TEspecieMoeda;
  ObjMovCaixa: TMovimentoCaixa;
  objCaixa: TCaixa;
  i, j: Integer;
begin
  try
     // VERIFICAR SE EXISTE CRÉDITO, SE EXISTIR BAIXAR OS CRÉDITOS PRIMEIRO
    DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEM.First;
    while not(DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEM.Eof) do
    begin
      if (DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEMREC_TIPO.AsString = 'CR') then
      begin
        ObjRecebimentoItem := TRecebimentoItem.Create;
        try
          // Alimentar Objeto para passar por parametro
          ObjRecebimentoItem.RitRecebimento := DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEMBRI_RECEBIMENTO.AsInteger;
          ObjRecebimentoItem.RitAcao := 'RC';
          ObjRecebimentoItem.RitDtAcao := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_DT_EMISSAO.AsDateTime;
          ObjRecebimentoItem.RitDtLancamento := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_DT_LANCAMENTO.AsDateTime;
          ObjRecebimentoItem.RitValor := DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEMBRI_VALOR_ABERTO.AsFloat;
          ObjRecebimentoItem.RitHistorico := 'BAIXADO PELO BORDERÔ NR: '+DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsString;
          ObjRecebimentoItem.RitOrigemMovimento := 'BD.REC';
          ObjRecebimentoItem.RitOrigemNumero := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsInteger;
          ObjRecebimentoItem.RitUsuario := TGlobal.GetInstance.UsuId;
          ObjRecebimentoItem.RitCaixa   := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CAIXA.AsInteger;
          // Lançar Baixa no Recebimento
          UClassRecebimento.LancarBaixaRecebimento(ObjRecebimentoItem, DMBorderoRecebimento.fdtrnsBorderoRecebimento);

        finally
          FreeAndnil(ObjRecebimentoItem);
        end;
        // Atualizar Bordero Recebimento Item (Valor Recebido)
        UClassBorderoRecebimento.AtualizarBorderoRecebimentoItem(DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEMBRI_VALOR_ABERTO.AsFloat,
                                                                DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEMBRI_EMPRESA.AsInteger,
                                                                DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEMBRI_BORDERO_RECEBIMENTO.AsInteger,
                                                                DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEMBRI_SEQUENCIAL.AsInteger);

        UClassMovContaRealizado.LancarMovContaRealizado('BD.REC', 'REC',
                                                          DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEMBRI_BORDERO_RECEBIMENTO.AsInteger,
                                                          DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEMBRI_RECEBIMENTO.AsInteger,
                                                          DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEMBRI_VALOR_ABERTO.AsFloat,
                                                          DMBorderoRecebimento.fdtrnsBorderoRecebimento);
      end;
      DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEM.Next;
    end;

    i := 0;
    if (DmBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_CREDITO.AsCurrency > 0) then
    begin
      SetLength(vObjTipoMoeda, i + 1);
      vObjTipoMoeda[i].EspMoeda   := 'CR';
      vObjTipoMoeda[i].EspValor   := DmBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_CREDITO.AsCurrency;
      i := i + 1;
    end;
    if (DmBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_CHEQUE.AsCurrency > 0) then
    begin
      SetLength(vObjTipoMoeda, i + 1);
      vObjTipoMoeda[i].EspMoeda   := 'CH';
      vObjTipoMoeda[i].EspValor   := DmBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_CHEQUE.AsCurrency;
      i := i + 1;
    end;
    if (DmBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_MOV_BANCARIA.AsCurrency > 0) then
    begin
      SetLength(vObjTipoMoeda, i + 1);
      vObjTipoMoeda[i].EspMoeda   := 'TB';
      vObjTipoMoeda[i].EspValor   := DmBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_MOV_BANCARIA.AsCurrency;
      i := i + 1;
    end;
    if (DmBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_RECEBIDO_CARTAO.AsCurrency > 0) then
    begin
      SetLength(vObjTipoMoeda, i + 1);
      vObjTipoMoeda[i].EspMoeda   := 'CC';
      vObjTipoMoeda[i].EspValor   := DmBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_RECEBIDO_CARTAO.AsCurrency;
      i := i + 1;
    end;
    if (DmBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_RECEBIDO_DINHEIRO.AsCurrency > 0) then
    begin
      SetLength(vObjTipoMoeda, i + 1);
      vObjTipoMoeda[i].EspMoeda   := 'DN';
      vObjTipoMoeda[i].EspValor   := DmBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_RECEBIDO_DINHEIRO.AsCurrency;
      i := i + 1;
    end;

    ValorRecebido := DmBorderoRecebimento.fdqryTB_BORDERO_RECFC_TOTAL_RECEBIDO.AsFloat;

    DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEM.First;
    while not(DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEM.Eof) do
    begin
      //
      if not(DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEMREC_TIPO.AsString = 'CR') then
      begin
        if (ValorRecebido > 0) then
        begin
          ValorRecebidoItem := DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEMBRI_VALOR_ABERTO.AsFloat;
          if (ValorRecebido > ValorRecebidoItem) then
          begin
            ValorRecebido := ValorRecebido - ValorRecebidoItem;
          end
          else
          begin
            ValorRecebidoItem := ValorRecebido;
            ValorRecebido := 0;
          end;

          ValorControleMoeda := 0;
          j := 0;

          // Gravar valor de Juros no Campo se Houver
          if (DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEMBRI_VALOR_JUROS.AsCurrency > 0) then
            UClassRecebimento.AtualizarJurosRecebimento('RC', DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEMBRI_RECEBIMENTO.AsInteger,
                                                        DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEMBRI_VALOR_JUROS.AsCurrency,
                                                        DMBorderoRecebimento.fdtrnsBorderoRecebimento);

          while (TGlobal.GetInstance.Arredondar(ValorControleMoeda, 2) < TGlobal.GetInstance.Arredondar(ValorRecebidoItem, 2)) do
          begin
            for j := Low(vObjTipoMoeda) to High(vObjTipoMoeda) do
            begin
              if (vObjTipoMoeda[j].EspValor <= 0) or (ValorControleMoeda = ValorRecebidoItem)then
                Continue;

              if (vObjTipoMoeda[j].EspValor > (ValorRecebidoItem - ValorControleMoeda)) then
                ValorRecebidoMoeda := ValorRecebidoItem - ValorControleMoeda
              else
                ValorRecebidoMoeda :=  vObjTipoMoeda[j].EspValor;

              vObjTipoMoeda[j].EspValor := vObjTipoMoeda[j].EspValor - ValorRecebidoMoeda;
              ValorControleMoeda := ValorControleMoeda + ValorRecebidoMoeda;

              ObjRecebimentoItem := TRecebimentoItem.Create;
              try
                // Alimentar Objeto para passar por parametro
                ObjRecebimentoItem.RitRecebimento := DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEMBRI_RECEBIMENTO.AsInteger;
                ObjRecebimentoItem.RitAcao := 'RC';
                ObjRecebimentoItem.RitDtAcao := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_DT_EMISSAO.AsDateTime;
                ObjRecebimentoItem.RitDtLancamento := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_DT_LANCAMENTO.AsDateTime;
                ObjRecebimentoItem.RitValor := ValorRecebidoMoeda;
                ObjRecebimentoItem.RitHistorico := 'BAIXADO PELO BORDERÔ NR: '+DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsString;
                ObjRecebimentoItem.RitOrigemMovimento := 'BD.REC';
                ObjRecebimentoItem.RitOrigemNumero := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsInteger;
                ObjRecebimentoItem.RitUsuario := TGlobal.GetInstance.UsuId;
                ObjRecebimentoItem.RitEspecieMoeda := vObjTipoMoeda[j].EspMoeda;
                ObjRecebimentoItem.RitCaixa   := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CAIXA.AsInteger;
                // Lançar Baixa no Recebimento
                UClassRecebimento.LancarBaixaRecebimento(ObjRecebimentoItem, DMBorderoRecebimento.fdtrnsBorderoRecebimento);
              finally
                FreeAndnil(ObjRecebimentoItem);
              end;

            end;
          end;

          UClassBorderoRecebimento.AtualizarBorderoRecebimentoItem(ValorRecebidoItem,
                                                                  DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEMBRI_EMPRESA.AsInteger,
                                                                  DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEMBRI_BORDERO_RECEBIMENTO.AsInteger,
                                                                  DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEMBRI_SEQUENCIAL.AsInteger);

          UClassMovContaRealizado.LancarMovContaRealizado('BD.REC', 'REC',
                                                          DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEMBRI_BORDERO_RECEBIMENTO.AsInteger,
                                                          DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEMBRI_RECEBIMENTO.AsInteger,
                                                          ValorRecebidoItem, DMBorderoRecebimento.fdtrnsBorderoRecebimento);

        end;
      end;
      DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEM.Next;
    end;

    // Se houver Diferença
    if (DMBorderoRecebimento.fdqryTB_BORDERO_RECFC_TOTAL_DIFERENCA.AsFloat > 0) then
    begin
      // Se Usuário escolheu gerar Crédito
      if (DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_GERA_CREDITO.AsString = 'S') then
      begin
        j := 0;
        for j := Low(vObjTipoMoeda) to High(vObjTipoMoeda) do
        begin
          if (vObjTipoMoeda[j].EspValor <= 0) then
            Continue;
          ObjRecebimento := TRecebimento.Create;
          try
            ObjRecebimento.RecTipo := 'CR';
            ObjRecebimento.RecStatus := 'AB';
            ObjRecebimento.RecCliente := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CLIENTE.AsInteger;
            ObjRecebimento.RecDtEmissao := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_DT_EMISSAO.AsDateTime;
            //ObjRecebimento.RecDtVencimento := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_DT_EMISSAO.AsDateTime + 30;
            ObjRecebimento.RecDtVencimento := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_DT_EMISSAO.AsDateTime;
            ObjRecebimento.RecDtLancamento := getNow;
            ObjRecebimento.RecDocumento := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsString + '-CR';
            ObjRecebimento.RecValor := vObjTipoMoeda[j].EspValor;
            ObjRecebimento.RecValorDesconto := 0;
            ObjRecebimento.RecValorAcrescimo := 0;
            ObjRecebimento.RecUsuario := TGlobal.GetInstance.UsuId;
            ObjRecebimento.RecAberto := 'S';
            ObjRecebimento.RecObservacao := 'INCLUSÃO DE CREDITO PELO BORDERO DE RECEBIMENTO: ' + DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsString;
            ObjRecebimento.RecOrigem := 'BD.REC';
            ObjRecebimento.RecEspecieMoeda := vObjTipoMoeda[j].EspMoeda;
            ObjRecebimento.RecIdOrigem := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsInteger;
            ObjRecebimento.RecCaixa    := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CAIXA.AsInteger;
            ObjRecebimento.RecContaDebito := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CONTA.AsInteger;
            ObjRecebimento.RecSistema := UClassBorderoRecebimento.VerificaTipoSistema(DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsInteger);
            UClassPlanoContas.AbrirConfPlanoContas;
            try
              ObjRecebimento.RecContaCredito := DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CREDITO_RECEBIMENTO.AsInteger;
            finally
              UClassPlanoContas.FecharConfPlanoContas;
            end;
            UClassRecebimento.IncluirRecebimento(ObjRecebimento, DMBorderoRecebimento.fdtrnsBorderoRecebimento);
          finally
            FreeAndNil(ObjRecebimento);
          end;
        end;
      end
      else // Se Usuário escolheu dar troco
      if (DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_GERA_CREDITO.AsString = 'T') then
      begin
        ObjMovCaixa := TMovimentoCaixa.Create;
        try
          // Alimentar Objeto para passar por parametro
          ObjMovCaixa.MovCaixa         := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CAIXA_TROCO.AsInteger;
          ObjMovCaixa.MovDebitoCredito := 'D';
          ObjMovCaixa.MovDtEmissao     := getDate;
          ObjMovCaixa.MovValor         := DMBorderoRecebimento.fdqryTB_BORDERO_RECFC_TOTAL_DIFERENCA.AsFloat;
          ObjMovCaixa.MovCompensado    := 'S';
          ObjMovCaixa.MovStatus        := 'P';
          ObjMovCaixa.MovDtCompensado  := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_DT_EMISSAO.AsDateTime;
          ObjMovCaixa.MovDtAgendado    := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_DT_EMISSAO.AsDateTime;
          ObjMovCaixa.MovUsuario       := TGlobal.GetInstance.UsuId;
          ObjMovCaixa.MovDtLancamento  := getNow;
          ObjMovCaixa.MovHistorico     := 'DEBITO REF TROCO BD.REC: ' + DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsString;
          ObjMovCaixa.MovObservacao    := EmptyStr;
          ObjMovCaixa.MovOrigem        := 'BD.REC';
          ObjMovCaixa.MovEspecieMoeda  := 'DN';
          ObjMovCaixa.MovIdOrigem      := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsInteger;
          ObjMovCaixa.MovCliente       := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CLIENTE.AsInteger;
          // Lançar movimentação conta bancária
          UClassMovimentoCaixa.IncluirMovimentacaoCaixa(ObjMovCaixa, DMBorderoRecebimento.fdtrnsBorderoRecebimento);
        finally
          FreeAndnil(ObjMovCaixa);
        end;

        objCaixa := UClassCaixa.RetornaDadosCaixa(DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CAIXA_TROCO.AsInteger);
        try
          if (objCaixa.PCaxContaAtivo > 0) and (DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_RECEBIDO_DINHEIRO.AsCurrency > 0) then
            MovimentarConta('TROCO', DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CONTA.AsInteger, objCaixa.PCaxContaAtivo, DMBorderoRecebimento.fdqryTB_BORDERO_RECFC_TOTAL_DIFERENCA.AsFloat);
        finally
          FreeAndNil(objCaixa);
        end;

      end;
    end;
  except
    on E : Exception do
    begin
      raise Exception.Create('Erro Baixar Recebimento' + E.Message);
    end;
  end;
end;

procedure AtualizarJurosRecebimentos();
begin
  try
    DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEM.First;
    while not(DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEM.Eof) do
    begin
      // Se tiver Recebido algum valor tirar Retirar valor de Juros do recebimento que gravou ao lançar o borderô
      if (DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEMBRI_VALOR_RECEBIDO.AsCurrency > 0) and (DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEMBRI_VALOR_JUROS.AsCurrency > 0) then
        UClassRecebimento.AtualizarJurosRecebimento('CN', DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEMBRI_RECEBIMENTO.AsInteger,
                                                     DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEMBRI_VALOR_JUROS.AsCurrency,
                                                     DMBorderoRecebimento.fdtrnsBorderoRecebimento);

      DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEM.Next;
    end;

  except
    on E : Exception do
    begin
      raise Exception.Create('Erro Atualiza Juros Recebimentos' + E.Message);
    end;
  end;
end;

procedure AtualizarBorderoRecebimentoItem(valor_recebido: Real; empresa, bordero_recebimento, sequencial: Integer);
var
  Query: TFDQuery;
begin
  // Atualizar Bordero Recebimento Item
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBorderoRecebimento.fdtrnsBorderoRecebimento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('update tb_bordero_recebimento_item ');
    Query.SQL.Add('set tb_bordero_recebimento_item.bri_valor_recebido = :bri_valor_recebido ');
    Query.SQL.Add('where (tb_bordero_recebimento_item.bri_empresa = :bri_empresa) and ');
    Query.SQL.Add('      (tb_bordero_recebimento_item.bri_bordero_recebimento = :bri_bordero_recebimento) and ');
    Query.SQL.Add('      (tb_bordero_recebimento_item.bri_sequencial = :bri_sequencial) ');
    Query.ParamByName('bri_valor_recebido').AsFloat := valor_recebido;
    Query.ParamByName('bri_empresa').AsInteger := empresa;
    Query.ParamByName('bri_bordero_recebimento').AsInteger := bordero_recebimento;
    Query.ParamByName('bri_sequencial').AsInteger := sequencial;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure FiltrarQueryBorderoRecebimento(pBordero, pCliente, pDocumentoRec, pNumeroCheque, pStatus :string; pDataInicial, pDataFinal: TDate);
var
  SqlPadrao: String;
begin
  DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMBorderoRecebimento.fdqryLISTA_BORDERO_REC);
  DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Clear;
  DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add(SqlPadrao);
  DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add(' where ( tb_bordero_recebimento.bdr_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');

  if (pBordero <> EmptyStr) then
    DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add(' and ( tb_bordero_recebimento.bdr_id = ' + pBordero + ')' );

  if (pCliente <> EmptyStr) then
    DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add(' and ( tb_bordero_recebimento.bdr_cliente = ' + pCliente + ')' );

  if (pStatus <> EmptyStr) then
    DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add(' and ( tb_bordero_recebimento.bdr_status = ''' + pStatus + ''')' );

  if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial)) then
    DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add(' and ( tb_bordero_recebimento.bdr_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );


  if (pDocumentoRec <> EmptyStr) then
  begin
    DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add(' and (tb_bordero_recebimento.bdr_id in (select distinct(tb_bordero_recebimento_item.bri_bordero_recebimento) ');
    DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add(' from tb_bordero_recebimento_item ');
    DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add(' left outer join tb_recebimento on');
    DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add('  (tb_bordero_recebimento_item.bri_recebimento = tb_recebimento.rec_id) ');
    DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add('  and (tb_bordero_recebimento_item.bri_empresa = tb_recebimento.rec_empresa) ');
    DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add(' where (tb_recebimento.rec_empresa = '+ IntToStr(TGlobal.GetInstance.EmpId) +') ');
    DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add(' and (tb_recebimento.rec_documento = '''+ pDocumentoRec +'''))) ');
  end;

  if (pNumeroCheque <> EmptyStr) then
  begin
    DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add(' and( tb_bordero_recebimento.bdr_id in( select distinct (tb_cheque_recebido.chr_id_origem) ');
    DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add('                                         from tb_cheque_recebido');
    DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add('                                       where (tb_cheque_recebido.chr_empresa = '+ IntToStr(TGlobal.GetInstance.EmpId) +' )');
    DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add('                                       and (tb_cheque_recebido.chr_numero_cheque = '+ pNumeroCheque + ' )');
    DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add('                                          and (tb_cheque_recebido.chr_origem = ''BD.REC'' ))) ');
  end;

  DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add(' order by tb_bordero_recebimento.bdr_id desc');
  DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.Open();
end;

function VerificarExisteBorderoAberto(pRecebimento: Integer): Integer;
var
  Query: TFDQuery;
begin
  // Atualizar Bordero Recebimento Item
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBorderoRecebimento.fdtrnsBorderoRecebimento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                   ');
    Query.SQL.Add('     coalesce(tb_bordero_recebimento.bdr_id, 0) as bdr_id ');
    Query.SQL.Add(' from tb_bordero_recebimento_item                         ');
    Query.SQL.Add('    left outer join tb_bordero_recebimento on (tb_bordero_recebimento_item.bri_empresa = tb_bordero_recebimento.bdr_empresa) and (tb_bordero_recebimento_item.bri_bordero_recebimento = tb_bordero_recebimento.bdr_id) ');
    Query.SQL.Add(' where                                                                      ');
    Query.SQL.Add('    (                                                                       ');
    Query.SQL.Add('       (tb_bordero_recebimento_item.bri_empresa = :bri_empresa)             ');
    Query.SQL.Add('    and                                                                     ');
    Query.SQL.Add('       (tb_bordero_recebimento_item.bri_recebimento = :bri_recebimento)     ');
    Query.SQL.Add('    and                                                                     ');
    Query.SQL.Add('       (tb_bordero_recebimento.bdr_status = ''D'')                          ');
    Query.SQL.Add('    )                                                                       ');

    Query.ParamByName('bri_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('bri_recebimento').AsInteger := pRecebimento;
    Query.Open;
    Result := Query.FieldByName('bdr_id').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;

end;

procedure LancarJurosCombinado(pValor: Currency; pObs: String);
var
  ObjRecebimento: TRecebimento;
  vIdRecebimento: Integer;
begin
  ObjRecebimento := TRecebimento.Create;
  try
    ObjRecebimento.RecTipo := 'JR';
    ObjRecebimento.RecStatus := 'AB';
    ObjRecebimento.RecCliente := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CLIENTE.AsInteger;
    ObjRecebimento.RecDtEmissao := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_DT_EMISSAO.AsDateTime;
    ObjRecebimento.RecDtVencimento := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_DT_EMISSAO.AsDateTime;
    ObjRecebimento.RecDtLancamento := getNow;
    ObjRecebimento.RecDocumento := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsString + '-JR';
    ObjRecebimento.RecValor := pValor;
    ObjRecebimento.RecValorDesconto := 0;
    ObjRecebimento.RecValorAcrescimo := 0;
    ObjRecebimento.RecUsuario := TGlobal.GetInstance.UsuId;
    ObjRecebimento.RecAberto := 'S';
    ObjRecebimento.RecObservacao := 'INCLUSÃO DE JUROS COMB PELO BORDERO DE RECEBIMENTO: ' + DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsString;
    if (pObs <> EmptyStr) then
      ObjRecebimento.RecObservacao := ObjRecebimento.RecObservacao + sLineBreak + pObs;
    ObjRecebimento.RecOrigem := 'BD.REC';
    ObjRecebimento.RecIdOrigem := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsInteger;
    ObjRecebimento.RecCaixa    := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CAIXA.AsInteger;
    ObjRecebimento.RecContaDebito := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CONTA.AsInteger;
    ObjRecebimento.RecSistema := UClassBorderoRecebimento.VerificaTipoSistema(DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsInteger);
    UClassPlanoContas.AbrirConfPlanoContas;
    try
      ObjRecebimento.RecContaCredito := DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_JUROS_RECEBIDOS.AsInteger;
    finally
      UClassPlanoContas.FecharConfPlanoContas;
    end;
    vIdRecebimento := UClassRecebimento.IncluirRecebimento(ObjRecebimento, DMBorderoRecebimento.fdtrnsBorderoRecebimento);
  finally
    FreeAndNil(ObjRecebimento);
  end;

  UClassBorderoRecebimento.IncluirBorderoRecebimentoItem(vIdRecebimento, pValor, 0, 0);

end;

// movimentação de Caixa
procedure LancarMovimentacaoCaixa();
var
  registro: TBookmark;
  procedure MovimentarCaixa(pMoeda: string; pValor: Currency);
  var
    ObjMovCaixa : TMovimentoCaixa;
    vCliente: TCliente;
    vDescMoeda: string;
  begin
    if (pMoeda = 'DN') then
      vDescMoeda := 'DINHEIRO'
    else
    if (pMoeda = 'CC') then
      vDescMoeda := 'CARTAO'
    else
    if (pMoeda = 'TB') then
      vDescMoeda := 'TRANS.BANC.'
    else
    if (pMoeda = 'CH') then
      vDescMoeda := 'CHEQUE:  ' + DMBorderoRecebimento.fdqryLISTA_CHEQUE_RECEBIDOCHR_NUMERO_CHEQUE.AsString;

    ObjMovCaixa := TMovimentoCaixa.Create;
    try
      // Alimentar Objeto para passar por parametro
      ObjMovCaixa.MovCaixa         := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CAIXA.AsInteger;
      ObjMovCaixa.MovDebitoCredito := 'C';
      ObjMovCaixa.MovDtEmissao     := getDate;
      ObjMovCaixa.MovValor         := pValor;
      ObjMovCaixa.MovCompensado    := 'S';
      ObjMovCaixa.MovStatus        := 'P';
      ObjMovCaixa.MovDtCompensado  := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_DT_EMISSAO.AsDateTime;
      ObjMovCaixa.MovDtAgendado    := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_DT_EMISSAO.AsDateTime;
      ObjMovCaixa.MovUsuario       := TGlobal.GetInstance.UsuId;
      ObjMovCaixa.MovDtLancamento  := getNow;
      ObjMovCaixa.MovHistorico     := 'CREDITO REF ' + vDescMoeda + ' BD.REC: ' + DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsString;
      ObjMovCaixa.MovObservacao    := EmptyStr;
      ObjMovCaixa.MovOrigem        := 'BD.REC';
      ObjMovCaixa.MovEspecieMoeda  := pMoeda;
      ObjMovCaixa.MovIdOrigem      := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsInteger;
      ObjMovCaixa.MovCliente       := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CLIENTE.AsInteger;

//      vCliente := UClassCliente.RetornarDadosCliente(DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CLIENTE.AsInteger);
//      try
//        if ((vCliente.CliId > 0) and (vCliente.cliPlanoContas > 0)) then
//          ObjMovCaixa.MovPlanoConta    := vFornecedor.ForPlanoContas;
//      finally
//        FreeAndNil(vFornecedor);
//      end;


      // Lançar movimentação conta bancária
      UClassMovimentoCaixa.IncluirMovimentacaoCaixa(ObjMovCaixa, DMBorderoRecebimento.fdtrnsBorderoRecebimento);
    finally
      FreeAndnil(ObjMovCaixa);
    end;
  end;
begin
  // Primeiro exclui possivl movimentação de caixa
  UClassMovimentoCaixa.ExcluirMovimentacaoCaixa('BD.REC', DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsInteger, DMBorderoRecebimento.fdtrnsBorderoRecebimento);

  // Dinheiro
  if (DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_RECEBIDO_DINHEIRO.AsCurrency > 0) then
    MovimentarCaixa('DN', DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_RECEBIDO_DINHEIRO.AsCurrency);
   // Cartao
  if (DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_RECEBIDO_CARTAO.AsCurrency > 0) then
    MovimentarCaixa('CC', DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_RECEBIDO_CARTAO.AsCurrency);
   // Cheques
  if (DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_CHEQUE.AsCurrency > 0) then
  begin
    // Já foi movimentado Ao lançar o cheque
//    registro := DMBorderoRecebimento.fdqryLISTA_CHEQUE_RECEBIDO.GetBookmark;
//    DMBorderoRecebimento.fdqryLISTA_CHEQUE_RECEBIDO.DisableControls;
//    try
//      DMBorderoRecebimento.fdqryLISTA_CHEQUE_RECEBIDO.First;
//      while not(DMBorderoRecebimento.fdqryLISTA_CHEQUE_RECEBIDO.Eof) do
//      begin
//        MovimentarCaixa('CH', DMBorderoRecebimento.fdqryLISTA_CHEQUE_RECEBIDOCHR_VALOR_CHEQUE.AsCurrency);
//        DMBorderoRecebimento.fdqryLISTA_CHEQUE_RECEBIDO.Next;
//      end;
//    finally
//      if (Registro <> nil) and (DMBorderoRecebimento.fdqryLISTA_CHEQUE_RECEBIDO.RecordCount > 0) then
//      begin
//        DMBorderoRecebimento.fdqryLISTA_CHEQUE_RECEBIDO.GotoBookmark(Registro);
//        DMBorderoRecebimento.fdqryLISTA_CHEQUE_RECEBIDO.FreeBookmark(Registro);
//      end;
//      DMBorderoRecebimento.fdqryLISTA_CHEQUE_RECEBIDO.EnableControls;
//    end;

  end;
   // Transferência Bancária
  if (DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_MOV_BANCARIA.AsCurrency > 0) then
    MovimentarCaixa('TB', DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_MOV_BANCARIA.AsCurrency);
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
    ObjMovConta.MovDtEmissao     := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_DT_EMISSAO.AsDateTime;
    ObjMovConta.MovDtCompensado  := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_DT_EMISSAO.AsDateTime;
    ObjMovConta.MovDtAgendado    := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_DT_EMISSAO.AsDateTime;
    ObjMovConta.MovDtLancamento  := getNow;
    ObjMovConta.MovValor         := pValor;
    ObjMovConta.MovCompensado    := 'S';
    ObjMovConta.MovUsuario       := TGlobal.GetInstance.UsuId;
    ObjMovConta.MovHistorico     := 'MOVIMENTO REF ' + pHistorico + ' BD.REC: ' + DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsString;
    ObjMovConta.MovObservacao    := EmptyStr;
    ObjMovConta.MovOrigem        := 'BD.REC';
    ObjMovConta.MovIdOrigem      := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsInteger;

    UClassMovimentoConta.IncluirMovimentacaoConta(ObjMovConta, DMBorderoRecebimento.fdtrnsBorderoRecebimento)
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
  UClassMovimentoConta.ExcluirMovimentacaoConta('BD.REC', DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsInteger, DMBorderoRecebimento.fdtrnsBorderoRecebimento);

  // Dinheiro
  objCaixa := UClassCaixa.RetornaDadosCaixa(DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CAIXA.AsInteger);
  UClassPlanoContas.AbrirConfPlanoContas;
  try
    if (objCaixa.PCaxContaAtivo > 0) and (DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_RECEBIDO_DINHEIRO.AsCurrency > 0) then
      MovimentarConta('DINHEIRO', objCaixa.PCaxContaAtivo, DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CONTA.AsInteger, DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_RECEBIDO_DINHEIRO.AsCurrency);

     // Mora Juros
    if (DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_JUROS_RECEBIDOS.AsInteger > 0) and ((DMBorderoRecebimento.fdqryTB_BORDERO_RECFC_VALOR_JUROS_REC.AsCurrency + DMBorderoRecebimento.fdqryTB_BORDERO_RECFC_VALOR_MULTA_REC.AsCurrency) >0) then
    begin
      MovimentarConta('JUROS REC', DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CONTA.AsInteger, DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_JUROS_RECEBIDOS.AsInteger, (DMBorderoRecebimento.fdqryTB_BORDERO_RECFC_VALOR_JUROS_REC.AsCurrency + DMBorderoRecebimento.fdqryTB_BORDERO_RECFC_VALOR_MULTA_REC.AsCurrency));


    end;

     // Credito Baixados
    if (DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_CREDITO.AsCurrency > 0) and (DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CREDITO_RECEBIMENTO.AsInteger > 0)  then
      MovimentarConta('BX CREDITO', DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CREDITO_RECEBIMENTO.AsInteger, DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CONTA.AsInteger, DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_CREDITO.AsCurrency);

    // Credito ou diferença
    if (DMBorderoRecebimento.fdqryTB_BORDERO_RECFC_TOTAL_DIFERENCA.AsCurrency > 0) then
    begin
      if (DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_GERA_CREDITO.AsString = 'S') and (DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CREDITO_RECEBIMENTO.AsInteger > 0) then
        MovimentarConta('CREDITO', DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CONTA.AsInteger, DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CREDITO_RECEBIMENTO.AsInteger, DMBorderoRecebimento.fdqryTB_BORDERO_RECFC_TOTAL_DIFERENCA.AsCurrency)
      else
      if (DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_GERA_CREDITO.AsString = 'N') and (DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_DESCONTOS_RECEBIDOS.AsInteger > 0) then
        MovimentarConta('CREDITO NAO GERADO', DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CONTA.AsInteger,  DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_DESCONTOS_RECEBIDOS.AsInteger, DMBorderoRecebimento.fdqryTB_BORDERO_RECFC_TOTAL_DIFERENCA.AsCurrency)
    end;

    // Descontos Concedidos
    if (DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_DESCONTOS_CONCEDIDOS.AsInteger > 0) and (DMBorderoRecebimento.fdqryTB_BORDERO_RECFC_VALOR_DESCONTO_CONCEDIDO.AsCurrency > 0) then
      MovimentarConta('DESCONTO CONCEDIDO', DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_DESCONTOS_CONCEDIDOS.AsInteger, DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CONTA.AsInteger, DMBorderoRecebimento.fdqryTB_BORDERO_RECFC_VALOR_DESCONTO_CONCEDIDO.AsCurrency);

  finally
    UClassPlanoContas.FecharConfPlanoContas;
    FreeAndNil(objCaixa);
  end;
end;

// Bordero Recebimento Itens
procedure AbrirQueryItens(pAberturaItem: TParametro);
begin
  DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEM.Close;
  DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEM.ParamByName('bri_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEM.ParamByName('bri_bordero_recebimento').AsInteger := pAberturaItem.pInteger01;
  DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEM.Open();
end;

procedure FecharQueryItens();
begin
   DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEM.Close;
end;

procedure MarcarJurosSelecionados(pMarcar: string);
var
  Query: TFDQuery;
begin
  // Incluir Recebimento no Borderô
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DmBase.fdconBase;
    Query.Transaction := DmBorderoRecebimento.fdtrnsBorderoRecebimento;

    DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.First;
    while (not(DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.Eof)) do
    begin
      if (Trim(DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSREC_SELECIONADO.AsString) = 'S') then
      begin
        DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.Edit;
        DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSREC_COBRAR_JUROS.AsString := pMarcar;

      end;
      DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.Next
    end;
    if (DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.State in [dsEdit]) then
      DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.Post;

    Query.Close;
  finally
    FreeAndNil(Query);
    DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.Refresh;
  end;
end;

procedure IncluirBorderoRecebimentoItem(pRecebimento: integer; pValor, pValorMulta, pValorJuros: Currency);
var
  Query: TFDQuery;
begin
  // Incluir Recebimento no Borderô
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DmBase.fdconBase;
    Query.Transaction := DmBorderoRecebimento.fdtrnsBorderoRecebimento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('insert into tb_bordero_recebimento_item (bri_empresa, bri_bordero_recebimento, bri_sequencial, bri_recebimento, ');
    Query.SQL.Add('                                         bri_valor_aberto, bri_valor_recebido, bri_valor_juros, bri_valor_multa)                                  ');
    Query.SQL.Add('values (:bri_empresa, :bri_bordero_recebimento, :bri_sequencial, :bri_recebimento, :bri_valor_aberto,           ');
    Query.SQL.Add('        :bri_valor_recebido, :bri_valor_juros, :bri_valor_multa)                                                                                    ');
    Query.ParamByName('bri_empresa').AsInteger             := TGlobal.GetInstance.EmpId;
    Query.ParamByName('bri_bordero_recebimento').AsInteger := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsInteger;
    Query.ParamByName('bri_sequencial').AsInteger          := SequencialBorderoRecebimentoItem(DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsInteger);
    Query.ParamByName('bri_recebimento').AsInteger         := pRecebimento;
    Query.ParamByName('bri_valor_aberto').AsFloat          := pValor;
    Query.ParamByName('bri_valor_juros').AsFloat           := pValorJuros;
    Query.ParamByName('bri_valor_multa').AsFloat           := pValorMulta;
    Query.ParamByName('bri_valor_recebido').AsFloat        := 0;
    Query.ExecSQL;
    if (DMBorderoRecebimento.fdtrnsBorderoRecebimento.Active) then
      DmBorderoRecebimento.fdtrnsBorderoRecebimento.CommitRetaining;

    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure IncluirBorderoRecebimentoSelecionados();
var
  vMulta, vJuros: Currency;
begin
    DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.First;

    while (not(DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.Eof)) do
    begin
      if (Trim(DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSREC_SELECIONADO.AsString) = 'S') then
      begin
        if (DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSREC_COBRAR_JUROS.AsString = 'S') then
        begin
          vJuros := DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSJUROS_ABERTO.AsFloat;
          vMulta := TGlobal.GetInstance.iif(DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSDIAS_ATRASO.AsInteger > 0, DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSREC_VALOR_MULTA.AsFloat, 0);
        end
        else
        begin
          vJuros := 0;
          vMulta:= 0;
        end;

        UClassBorderoRecebimento.IncluirBorderoRecebimentoItem(DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSREC_ID.AsInteger,
                                                               DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSVALOR_ABERTO.AsFloat,
                                                               vMulta, vJuros);

      end;
      DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.Next
    end;

end;

procedure IncluirBorderoRecebimentoItemPrevisao();
var
  Query: TFDQuery;
  i: Integer;
  vCliente: TCliente;
  vFromaPgto: TFormaPagto;
begin
  // Incluir Recebimento no Borderô
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DmBase.fdconBase;
    Query.Transaction := DmBorderoRecebimento.fdtrnsBorderoRecebimento;

    DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.First;
    i := 0;

    while (not(DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.Eof)) do
    begin
      if (Trim(DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSREC_SELECIONADO.AsString) = 'S') then
      begin
        i := i + 1;
        DMBorderoRecebimento.fdmtblBorderoPrevisaoItens.Insert;
          DMBorderoRecebimento.fdqryBorderoPrevisaoItensBDRIP_SEQUENCIAL.AsInteger  := i;
          DMBorderoRecebimento.fdqryBorderoPrevisaoItensBDRIP_SISTEMA.AsString      := DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSREC_SISTEMA.AsString;
          DMBorderoRecebimento.fdqryBorderoPrevisaoItensBDRIP_DT_EMISSAO.AsDateTime := DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSREC_DT_EMISSAO.AsDateTime;
          DMBorderoRecebimento.fdqryBorderoPrevisaoItensBDRIP_DT_VCTO.AsDateTime    := DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSREC_DT_VENCIMENTO.AsDateTime;

          case AnsiIndexStr(DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSREC_STATUS.AsString, ['AB', 'CN', 'BX', 'PB', 'BL']) of
            0: DMBorderoRecebimento.fdqryBorderoPrevisaoItensBDRIP_STATUS.AsString := 'ABERTO';
            1: DMBorderoRecebimento.fdqryBorderoPrevisaoItensBDRIP_STATUS.AsString := 'CANCELADO';
            2: DMBorderoRecebimento.fdqryBorderoPrevisaoItensBDRIP_STATUS.AsString := 'BAIXADO';
            3: DMBorderoRecebimento.fdqryBorderoPrevisaoItensBDRIP_STATUS.AsString := 'PARC. BX';
            4: DMBorderoRecebimento.fdqryBorderoPrevisaoItensBDRIP_STATUS.AsString := 'BOLETO';
          end;

          case AnsiIndexStr(DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSREC_TIPO.AsString, ['DP', 'JR', 'CR']) of
            0: DMBorderoRecebimento.fdqryBorderoPrevisaoItensBDRIP_TIPO.AsString := 'DEBITO';
            1: DMBorderoRecebimento.fdqryBorderoPrevisaoItensBDRIP_TIPO.AsString := 'JUROS';
            2: DMBorderoRecebimento.fdqryBorderoPrevisaoItensBDRIP_TIPO.AsString := 'CREDITO';
          end;

          DMBorderoRecebimento.fdqryBorderoPrevisaoItensBDRIP_RECEBIMENTO.AsInteger := DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSREC_ID.AsInteger;
          DMBorderoRecebimento.fdqryBorderoPrevisaoItensBDRIP_DOCUMENTO.AsString    := DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSREC_DOCUMENTO.AsString;
          DMBorderoRecebimento.fdqryBorderoPrevisaoItensBDRIP_VLR_DOCUMENTO.AsFloat := DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSREC_VALOR.AsFloat;
          DMBorderoRecebimento.fdqryBorderoPrevisaoItensBDRIP_VLR_ACRESCIMO.AsFloat := DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSREC_VALOR_ACRESCIMO.AsFloat;
          DMBorderoRecebimento.fdqryBorderoPrevisaoItensBDRIP_VLR_DESCONTO.AsFloat  := DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSREC_VALOR_DESCONTO.AsFloat;

          if (DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSREC_COBRAR_JUROS.AsString = 'S') then
          begin
            DMBorderoRecebimento.fdqryBorderoPrevisaoItensBDRIP_VLR_JUROS.AsFloat := DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSJUROS_ABERTO.AsFloat;
            DMBorderoRecebimento.fdqryBorderoPrevisaoItensBDRIP_VLR_MULTA.AsFloat := TGlobal.GetInstance.iif(DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSDIAS_ATRASO.AsInteger > 0, DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSREC_VALOR_MULTA.AsFloat, 0);
          end
          else
          begin
            DMBorderoRecebimento.fdqryBorderoPrevisaoItensBDRIP_VLR_JUROS.AsFloat := 0;
            DMBorderoRecebimento.fdqryBorderoPrevisaoItensBDRIP_VLR_MULTA.AsFloat := 0;
          end;

          if (DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSREC_COBRAR_JUROS.AsString = 'S') then
          begin
            DMBorderoRecebimento.fdqryBorderoPrevisaoItensBDRIP_VLR_TOTAL.AsFloat := (DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSREC_VALOR.AsFloat
                                                                - DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSREC_VALOR_DESCONTO.AsFloat
                                                                + DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSREC_VALOR_ACRESCIMO.AsFloat
                                                                + DMBorderoRecebimento.fdqryBorderoPrevisaoItensBDRIP_VLR_JUROS.AsFloat
                                                                + DMBorderoRecebimento.fdqryBorderoPrevisaoItensBDRIP_VLR_MULTA.AsFloat);
          end
          else
          begin
            DMBorderoRecebimento.fdqryBorderoPrevisaoItensBDRIP_VLR_TOTAL.AsFloat := (DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSREC_VALOR.AsFloat
                                                                 - DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSREC_VALOR_DESCONTO.AsFloat
                                                                 + DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSREC_VALOR_ACRESCIMO.AsFloat);
          end;

          DMBorderoRecebimento.fdqryBorderoPrevisaoItensBDRIP_VLR_ABERTO.AsFloat := DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSVALOR_ABERTO.AsFloat;

          if (DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSREC_TIPO.AsString <> 'CR') then
            DMBorderoRecebimento.fdqryBorderoPrevisaoItensBDRIP_VALOR_RECEBER.AsFloat := DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSVALOR_ABERTO.AsFloat;

          DMBorderoRecebimento.fdqryBorderoPrevisaoItensBDRIP_CLIENTE.AsInteger := DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSREC_CLIENTE.AsInteger;

          vCliente := UClassCliente.RetornarDadosCliente(DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSREC_CLIENTE.AsInteger);
          try
            if (vCliente.CliId > 0) then
              DMBorderoRecebimento.fdqryBorderoPrevisaoItensBDRIP_RAZAO_SOCIAL.AsString := vCliente.CliRSocialNome;
          finally
            FreeAndNil(vCliente);
          end;

          vFromaPgto := UClassFormaPagto.RetornarDadosFormaPagto(DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSREC_FORMA_PAGTO.AsInteger);
          try
            if (vFromaPgto.FpgId > 0) then
              DMBorderoRecebimento.fdqryBorderoPrevisaoItensBDRIP_FORMA_PGTO.AsString := vFromaPgto.FpgDescricao;
          finally
            FreeAndNil(vFromaPgto);
          end;

          if (DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSREC_TIPO.AsString = 'CR') then
            DMBorderoRecebimento.fdqryBorderoPrevisaoItensBDRIP_FORMA_PGTO.AsString := 'CREDITO';

        DMBorderoRecebimento.fdmtblBorderoPrevisaoItens.Post;

        if (DMBorderoRecebimento.fdtrnsBorderoRecebimento.Active) then
          DmBorderoRecebimento.fdtrnsBorderoRecebimento.CommitRetaining;
      end;
      DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.Next
    end;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

function SequencialBorderoRecebimentoItem(borderoRecebimento: Integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBorderoRecebimento.fdtrnsBorderoRecebimento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_bordero_recebimento_item.bri_sequencial), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_bordero_recebimento_item                                                   ');
    Query.SQL.Add('where                                                                              ');
    Query.SQL.Add('  (tb_bordero_recebimento_item.bri_empresa = :bri_empresa) and                     ');
    Query.SQL.Add('  (tb_bordero_recebimento_item.bri_bordero_recebimento = :bri_bordero_recebimento) ');
    Query.ParamByName('bri_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('bri_bordero_recebimento').AsInteger := borderoRecebimento;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

procedure ExcluirBorderoRecebimentoItem(pBorderoRecebimento: integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBorderoRecebimento.fdtrnsBorderoRecebimento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from TB_BORDERO_RECEBIMENTO_ITEM            ');
    Query.SQL.Add(' where (BRI_EMPRESA = :BRI_EMPRESA) and     ');
    Query.SQL.Add('      (BRI_BORDERO_RECEBIMENTO = :BRI_BORDERO_RECEBIMENTO)  ');
    Query.ParamByName('BRI_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('BRI_BORDERO_RECEBIMENTO').AsInteger := pBorderoRecebimento;
    Query.ExecSQL;
    if (DMBorderoRecebimento.fdtrnsBorderoRecebimento.Active) then
      DMBorderoRecebimento.fdtrnsBorderoRecebimento.CommitRetaining;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

// Selecionar Recebimentos
procedure AbrirQuerySelecionarRecebimentos(pAbertura: TParametro);
begin
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.Close;
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.ParamByName('rec_cliente').AsInteger := pAbertura.pInteger02;
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.Open();
end;

procedure FecharQuerySelecionarRecebimentos;
begin
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.Close;
end;

procedure MarcarRecebimentos(str: string);
var
  registro: TBookmark;
begin
  if not(DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.active) then
    exit;
  registro := DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.GetBookmark;
  try
    DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.First;
    while not(DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.Eof) do
    begin
      DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.Edit;
      DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSREC_SELECIONADO.AsString := str;
      DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.Post;
      DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.Next
    end;
  finally
    if (Registro <> nil) and (DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.RecordCount > 0) then
    begin
      DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.GotoBookmark(Registro);
      DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.FreeBookmark(Registro);
    end;
    DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.EnableControls;
  end;
end;

procedure FiltrarQuerySelecionarRecebimentos(pBorderoRecebimento, pCliente, pGrupoCliente: Integer; pDataVenctoInicial, pDataVenctoFinal: TDate);
var
  SqlPadrao: String;
begin
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS);
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Clear;
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add(SqlPadrao);
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add(' where  (tb_recebimento.rec_empresa = :rec_empresa) ');
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add('    and (tb_recebimento.rec_aberto = ''S'')                                        ');
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add('    and (tb_recebimento.rec_status <> ''PC'') and (tb_recebimento.rec_status <> ''BL'') ');

  if (pCliente > 0) then
    DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add('    and (tb_recebimento.rec_cliente = :rec_cliente) ');

  if (pGrupoCliente > 0) then
    DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add('    and (tb_cliente.cli_grupo = ' + IntToStr(pGrupoCliente) + ') ');

  if (pDataVenctoFinal  >= pDataVenctoInicial) and (pDataVenctoFinal > 0) then
    DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add(' and ( tb_recebimento.rec_dt_vencimento between ' + TGlobal.GetInstance.DataSQL(pDataVenctoInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataVenctoFinal) + ')' );

  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add('    and(                                                                           ');
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add('      not exists                                                                                                                                                                                                              ');
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add('         (select '''' from tb_bordero_recebimento_item                                                                                                                                                                          ');
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add('           left outer join tb_bordero_recebimento on (tb_bordero_recebimento_item.bri_empresa = tb_bordero_recebimento.bdr_empresa) and (tb_bordero_recebimento_item.bri_bordero_recebimento = tb_bordero_recebimento.bdr_id) ');
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add('          where (tb_bordero_recebimento_item.bri_empresa = tb_recebimento.rec_empresa) and                                                                                                                                    ');
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add('                (tb_bordero_recebimento.bdr_status = ''D'') and                                                                                                                                                               ');
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add('                (tb_bordero_recebimento_item.bri_recebimento = tb_recebimento.rec_id))                                                                                                                                        ');
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add('     )                                                                                                                                                                                                                        ');

  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add('   order by tb_recebimento.rec_dt_vencimento  ');
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  if (pCliente > 0) then
    DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.ParamByName('rec_cliente').AsInteger := pCliente;

  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.Open();
end;

procedure FiltrarQuerySelecionarRecebimentosPrevisao(pCliente, pGrupoCliente: Integer; pDataVenctoInicial, pDataVenctoFinal: TDate; pTipo: string);
var
  SqlPadrao, vSqlBorderoRecebimento: String;
begin
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.Close;
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Clear;
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add(' select                                                                                                                      ');
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add('     tb_recebimento.rec_empresa,                                                                                             ');
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add('     tb_recebimento.rec_selecionado,                                                                                         ');
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add('     tb_recebimento.rec_tipo,                                                                                                ');
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add('     tb_recebimento.rec_status,                                                                                              ');
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add('     tb_recebimento.rec_id,                                                                                                  ');
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add('     tb_recebimento.rec_cliente,                                                                                             ');
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add('     tb_recebimento.rec_sistema,                                                                                             ');
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add('     tb_recebimento.rec_documento,                                                                                           ');
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add('     tb_recebimento.rec_forma_pagto,                                                                                         ');
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add('     tb_recebimento.rec_dt_emissao,                                                                                          ');
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add('     tb_recebimento.rec_dt_vencimento,                                                                                       ');
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add('     tb_recebimento.rec_origem,                                                                                              ');
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add('     tb_recebimento.rec_id_origem,                                                                                           ');
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add('     tb_recebimento.rec_cobrar_juros,                                                                                        ');
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add('     tb_recebimento.rec_juros,                                                                                               ');
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add('     tb_recebimento.rec_valor,                                                                                               ');
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add('     tb_recebimento.rec_valor_desconto,                                                                                      ');
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add('     tb_recebimento.rec_valor_juros,                                                                                         ');
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add('     tb_recebimento.rec_valor_desc_cartao,                                                                                   ');
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add('     tb_recebimento.rec_valor_acrescimo,                                                                                     ');
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add('     tb_recebimento.rec_multa,                                                                                               ');
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add('     tb_recebimento.rec_conta_debito,                                                                                        ');
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add('     tb_recebimento.rec_valor_multa,                                                                                         ');
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add('     tb_recebimento.rec_perc_comissao,                                                                                       ');
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add('     tb_recebimento.rec_valor_comissao,                                                                                      ');
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add('     (current_date - (select(DATA) from SP_PROXIMO_DIA_UTIL(tb_recebimento.rec_dt_vencimento))) as DIAS_ATRASO,              ');
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add('     (coalesce(tb_recebimento.rec_valor, 0) - coalesce(tb_recebimento.rec_valor_desconto, 0) + coalesce(tb_recebimento.rec_valor_acrescimo, 0) + coalesce(tb_recebimento.rec_valor_juros, 0) ) valor_documento, ');
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add('     (coalesce(tb_recebimento.rec_valor, 0)                                                                                  ');
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add('      - coalesce(tb_recebimento.rec_valor_desc_cartao, 0)                                                                    ');
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add('      - coalesce(tb_recebimento.rec_valor_desconto, 0)                                                                       ');
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add('      + coalesce(tb_recebimento.rec_valor_acrescimo, 0)                                                                      ');
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add('      + coalesce(tb_recebimento.rec_valor_juros, 0)                                                                          ');
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add('      + coalesce(iif(tb_recebimento.rec_cobrar_juros = ''S'' and current_date > tb_recebimento.rec_dt_vencimento,            ');
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add('      tb_recebimento.rec_valor_multa + (select coalesce(valor_juros, 0) from sp_rec_juros_aberto(tb_recebimento.rec_empresa, tb_recebimento.rec_id, current_date)), 0), 0) ');
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add('     ) as VALOR_TOTAL,                                                                                                       ');
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add('     (select coalesce(valor_aberto, 0) from sp_recebimento_aberto(tb_recebimento.rec_empresa, tb_recebimento.rec_id, current_date)) as VALOR_ABERTO, ');
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add('     (select coalesce(valor_juros, 0) from sp_rec_juros_aberto(tb_recebimento.rec_empresa, tb_recebimento.rec_id, current_date)) as JUROS_ABERTO,    ');
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add('     tb_cliente.cli_grupo,                                                                                                                           ');
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add('     tb_cliente_grupo.clig_descricao,                                                                                                                ');
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add('     tb_cliente.cli_rsocial_nome                                                                                                                     ');
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add(' from tb_recebimento                                                                                                         ');
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add('    left outer join tb_cliente on (tb_recebimento.rec_cliente = tb_cliente.cli_id)                                           ');
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add('    left outer join tb_cliente_grupo on (tb_cliente.cli_grupo = tb_cliente_grupo.clig_id)                                    ');
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add(' where  (tb_recebimento.rec_empresa = :rec_empresa)                                                                          ');

  if (pCliente > 0) then
  begin
    DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add('    and (tb_recebimento.rec_cliente = :rec_cliente)                                                                          ');
    DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.ParamByName('rec_cliente').AsInteger := pCliente;
  end;

  if (pGrupoCliente > 0) then
  begin
    DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add('    and (tb_cliente.cli_grupo = :rec_cliente_grupo)                                                                          ');
    DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.ParamByName('rec_cliente_grupo').AsInteger := pGrupoCliente;
  end;

  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add('    and (tb_recebimento.rec_aberto = ''S'')                                                                                  ');

  if (pTipo = 'PREVISAO') then
    DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add('    and (tb_recebimento.rec_status <> ''PC'') and (tb_recebimento.rec_status <> ''BL'')                                      ')
  else
  if (pTipo = 'PRORROGACAO') then
    DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add('    and (tb_recebimento.rec_status = ''BL'')                                      ');

  if (pDataVenctoFinal  >= pDataVenctoInicial) and (pDataVenctoFinal > 0) then
    DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add(' and ( tb_recebimento.rec_dt_vencimento between ' + TGlobal.GetInstance.DataSQL(pDataVenctoInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataVenctoFinal) + ')' );

  if (DMBorderoRecebimento.fdmtblBorderoPrevisaoItens.RecordCount > 0) then
  begin
    DMBorderoRecebimento.fdmtblBorderoPrevisaoItens.First;

    vSqlBorderoRecebimento := EmptyStr;
    vSqlBorderoRecebimento := vSqlBorderoRecebimento + ' and (';

    while not(DMBorderoRecebimento.fdmtblBorderoPrevisaoItens.Eof) do
    begin

      vSqlBorderoRecebimento := vSqlBorderoRecebimento +
                                '(tb_recebimento.rec_id <> ' +
                                DMBorderoRecebimento.fdqryBorderoPrevisaoItensBDRIP_RECEBIMENTO.AsString +
                                ')';

      DMBorderoRecebimento.fdmtblBorderoPrevisaoItens.Next;

      if not(DMBorderoRecebimento.fdmtblBorderoPrevisaoItens.Eof) then
      begin
        vSqlBorderoRecebimento := vSqlBorderoRecebimento + ' and ';
      end;

    end;

    vSqlBorderoRecebimento := vSqlBorderoRecebimento + ')';

  end;

  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add(vSqlBorderoRecebimento);
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add('   order by tb_recebimento.rec_dt_vencimento     ');
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sql.txt');
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.Open();
end;

// Cheques
procedure AbrirQueryChequesRecebidos(pAberturaCheque: TParametro);
begin
  DMBorderoRecebimento.fdqryLISTA_CHEQUE_RECEBIDO.ParamByName('chr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBorderoRecebimento.fdqryLISTA_CHEQUE_RECEBIDO.ParamByName('bordero_recebimento').AsInteger := pAberturaCheque.pInteger01;
  DMBorderoRecebimento.fdqryLISTA_CHEQUE_RECEBIDO.Open();
end;

procedure FecharQueryChequesRecebidos();
begin
  DMBorderoRecebimento.fdqryLISTA_CHEQUE_RECEBIDO.Close;
  if (DMBorderoRecebimento.fdtrnsBorderoRecebimento.Active) then
    DMBorderoRecebimento.fdtrnsBorderoRecebimento.CommitRetaining;
end;

procedure ExcluirChequesBorderoRecebimento();
var
  registro: TBookmark;
begin
  registro := DMBorderoRecebimento.fdqryLISTA_CHEQUE_RECEBIDO.GetBookmark;
  DMBorderoRecebimento.fdqryLISTA_CHEQUE_RECEBIDO.DisableControls;
  try
    DMBorderoRecebimento.fdqryLISTA_CHEQUE_RECEBIDO.First;
    while not(DMBorderoRecebimento.fdqryLISTA_CHEQUE_RECEBIDO.Eof) do
    begin
      UClassChequeRecebido.ExcluirChequeRecebidoItem(DMBorderoRecebimento.fdqryLISTA_CHEQUE_RECEBIDOCHR_ID.AsInteger, DMBorderoRecebimento.fdtrnsBorderoRecebimento);
      // Excluir Movimentação Caixa
      UClassMovimentoCaixa.ExcluirMovimentacaoCaixa('CHQ.REC', DMBorderoRecebimento.fdqryLISTA_CHEQUE_RECEBIDOCHR_ID.AsInteger, DMBorderoRecebimento.fdtrnsBorderoRecebimento);
      // Excluir Movimentação Plano Contas
      UClassMovimentoConta.ExcluirMovimentacaoConta('CHQ.REC', DMBorderoRecebimento.fdqryLISTA_CHEQUE_RECEBIDOCHR_ID.AsInteger, DMBorderoRecebimento.fdtrnsBorderoRecebimento);

      DMBorderoRecebimento.fdqryLISTA_CHEQUE_RECEBIDO.Delete;
      if (DMBorderoRecebimento.fdtrnsBorderoRecebimento.Active) then
        DMBorderoRecebimento.fdtrnsBorderoRecebimento.CommitRetaining;
    end;
  finally
    if (Registro <> nil) and (DMBorderoRecebimento.fdqryLISTA_CHEQUE_RECEBIDO.RecordCount > 0) then
    begin
      DMBorderoRecebimento.fdqryLISTA_CHEQUE_RECEBIDO.GotoBookmark(Registro);
      DMBorderoRecebimento.fdqryLISTA_CHEQUE_RECEBIDO.FreeBookmark(Registro);
    end;
    DMBorderoRecebimento.fdqryLISTA_CHEQUE_RECEBIDO.EnableControls;
  end;
end;

// Transferência
procedure AbrirQueryMovBancaria(pAbertura: TParametro);
begin
  DMBorderoRecebimento.fdqryLISTA_CONTA_BANCARIA_MOV.Close;
  DMBorderoRecebimento.fdqryLISTA_CONTA_BANCARIA_MOV.ParamByName('cbcm_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBorderoRecebimento.fdqryLISTA_CONTA_BANCARIA_MOV.ParamByName('cbcm_id_origem').AsInteger := pAbertura.pInteger01;
  DMBorderoRecebimento.fdqryLISTA_CONTA_BANCARIA_MOV.Open();
end;

procedure FecharQueryMovBancaria();
begin
  DMBorderoRecebimento.fdqryLISTA_CONTA_BANCARIA_MOV.Close;
end;

// Cancelar Bordero Recebimento
procedure CancelarBordero();
begin
{
  ( 2°) - Excutar os seguintes passos para cancelar o Borderô
   (x) - Se foram lançados cheques no Borderô, primeiro cancelar os cheques lançados.
   (x) - Cancelar as Movimentações Bancarias
   (x) - Atualizar valor de Juros Recebido
   (x) - Cancelar a baixa de todos Recebimentos selecionados
   (x) - Cancelar os documentos de Juros ou Crédito criados no borderô
   (x) - Cancelar o Boderô
}
  UClassBorderoRecebimento.CancelarCheques();
  UClassBorderoRecebimento.CancelarMovBancaria();
  UClassBorderoRecebimento.AtualizarJurosRecebimentos;
  UClassBorderoRecebimento.ExcluiBaixaRecebimentosSelecionado('BD.REC', DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsInteger);
  // Alterado por diego dia 14/06 por causa de juros combinado -------------------------------------------------------------------------------------------------------------
//  UClassRecebimento.ExcluirRecebimentosGerados('BD.REC', DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsInteger, DMBorderoRecebimento.fdtrnsBorderoRecebimento);
  UClassRecebimento.CancelarRecebimentoCriado('BD.REC', DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsInteger, DMBorderoRecebimento.fdtrnsBorderoRecebimento);
// -------------------------------------------------------------------------------------------------------------------------------------------------------------------------
  UClassMovimentoCaixa.CancelarMovimentacaoCaixa('BD.REC', DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsInteger, DMBorderoRecebimento.fdtrnsBorderoRecebimento);
  UClassMovimentoConta.CancelarMovimentacaoConta('BD.REC', DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsInteger, DMBorderoRecebimento.fdtrnsBorderoRecebimento);
  UClassMovContaRealizado.ExcluirMovContaRealizado('BD.REC', DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsInteger, DMBorderoRecebimento.fdtrnsBorderoRecebimento);
  //  CancelarRecebimentoSelecionado();


  // Coloca Query em Edição e muda Status para CANCELADO
  if not(DMBorderoRecebimento.fdqryTB_BORDERO_REC.State in [dsInsert, dsEdit]) then
    DMBorderoRecebimento.fdqryTB_BORDERO_REC.Edit;
  DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_STATUS.AsString := 'CN';
  DMBorderoRecebimento.fdqryTB_BORDERO_REC.Post;
end;

procedure CancelarCheques();
var
  Query: TFDQuery;
  objChequeRecebidoItem: TChequeRecebidoItem;
begin
  // Se existir cheque lançado no Borderô
  if (DMBorderoRecebimento.fdqryLISTA_CHEQUE_RECEBIDO.RecordCount > 0) then
  begin
    DMBorderoRecebimento.fdqryLISTA_CHEQUE_RECEBIDO.First;
    while not(DMBorderoRecebimento.fdqryLISTA_CHEQUE_RECEBIDO.Eof) do
    begin
      if (DMBorderoRecebimento.fdqryLISTA_CHEQUE_RECEBIDOCHR_STATUS.AsString = 'CN') then
      begin
        DMBorderoRecebimento.fdqryLISTA_CHEQUE_RECEBIDO.Next;
        Continue;
      end;
      // (1) - Inseri registro de cancelamento de cheque no tb_cheque_recebido_item
      // Alimentar Objeto RecebimentoItem para inclusão do registro de Movimentação
      objChequeRecebidoItem := TChequeRecebidoItem.Create;
      try
        objChequeRecebidoItem.ChriChequeRecebido     := DMBorderoRecebimento.fdqryLISTA_CHEQUE_RECEBIDOCHR_ID.AsInteger;
        objChequeRecebidoItem.ChriAcao               := 'CN';
        objChequeRecebidoItem.ChriDtAcao    := getDate;
        objChequeRecebidoItem.ChriHistorico          := 'CANCELAMENTO CHEQUE RECEBIDO PELO BORDERÔ DE RECEBIMENTO NÚMERO: ' + DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsString;
        objChequeRecebidoItem.ChriDtLancamento       := getNow();
        objChequeRecebidoItem.ChriOrigemMovimento    := 'BD.REC';
        objChequeRecebidoItem.ChriOrigemNumero       := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsInteger;
        objChequeRecebidoItem.ChriUsuario             := TGlobal.GetInstance.UsuId;
        // Incluir Movimentação para o Cheque
        UClassChequeRecebido.IncluirMovimentacaoChequeRecebidoItem(objChequeRecebidoItem, DMBorderoRecebimento.fdtrnsBorderoRecebimento);
        UClassMovimentoCaixa.CancelarMovimentacaoCaixa('CHQ.REC', DMBorderoRecebimento.fdqryLISTA_CHEQUE_RECEBIDOCHR_ID.AsInteger, DMBorderoRecebimento.fdtrnsBorderoRecebimento);
        UClassMovimentoConta.CancelarMovimentacaoConta('CHQ.REC', DMBorderoRecebimento.fdqryLISTA_CHEQUE_RECEBIDOCHR_ID.AsInteger, DMBorderoRecebimento.fdtrnsBorderoRecebimento);
      finally
        FreeAndNil(objChequeRecebidoItem);
      end;
      // (2) - Atualiza tb_cheque_recebido para cancelado
      UClassChequeRecebido.AlterarStatusSituacaoCheque(DMBorderoRecebimento.fdqryLISTA_CHEQUE_RECEBIDOCHR_ID.AsInteger, 'CN', 'CC', DMBorderoRecebimento.fdtrnsBorderoRecebimento);
      DMBorderoRecebimento.fdqryLISTA_CHEQUE_RECEBIDO.Next;
    end;
  end;
end;

procedure CancelarMovBancaria();
var
  pAberturaMovBancaria: TParametro;
begin
  // Se existir cheque lançado no Borderô
  if (DMBorderoRecebimento.fdqryLISTA_CONTA_BANCARIA_MOV.RecordCount > 0) then
  begin
    DMBorderoRecebimento.fdqryLISTA_CONTA_BANCARIA_MOV.First;
    while not(DMBorderoRecebimento.fdqryLISTA_CONTA_BANCARIA_MOV.Eof) do
    begin
      pAberturaMovBancaria.pInteger01 := DMBorderoRecebimento.fdqryLISTA_CONTA_BANCARIA_MOVCBCM_ID.AsInteger;
      UClassContaBancaria.IniciarCadastroMov('C', pAberturaMovBancaria);
      UClassContaBancaria.FinalizarCadastroMov('CON', 'C');

      DMBorderoRecebimento.fdqryLISTA_CONTA_BANCARIA_MOV.Next;
    end;
  end;
end;

procedure ExcluirMovBancaria();
var
  pAberturaMovBancaria: TParametro;
begin
  // Se existir cheque lançado no Borderô
  if (DMBorderoRecebimento.fdqryLISTA_CONTA_BANCARIA_MOV.RecordCount > 0) then
  begin
    DMBorderoRecebimento.fdqryLISTA_CONTA_BANCARIA_MOV.First;
    while not(DMBorderoRecebimento.fdqryLISTA_CONTA_BANCARIA_MOV.Eof) do
    begin
      pAberturaMovBancaria.pInteger01 := DMBorderoRecebimento.fdqryLISTA_CONTA_BANCARIA_MOVCBCM_ID.AsInteger;
      UClassContaBancaria.IniciarCadastroMov('E', pAberturaMovBancaria);
      UClassContaBancaria.FinalizarCadastroMov('CON', 'E');

      DMBorderoRecebimento.fdqryLISTA_CONTA_BANCARIA_MOV.Next;
    end;
  end;
end;

procedure CancelarRecebimentoSelecionado();
var
  ObjRecebimentoItem: TRecebimentoItem;
  i, j: Integer;
  vObjTipoMoeda: array of TEspecieMoeda;
  ValorRecebidoMoeda, ValorControleMoeda: Currency;
begin
  // Cancelar primeiro Creditos
  DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEM.First;
  while not(DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEM.Eof) do
  begin
    if (DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEMREC_TIPO.AsString = 'CR') then
    begin
      // (1) - Inseri registro de cancelamento de recebimento no tb_recebimento_item
      ObjRecebimentoItem := TRecebimentoItem.Create;
      try
        // Alimentar Objeto para passar por parametro
        ObjRecebimentoItem.RitRecebimento := DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEMBRI_RECEBIMENTO.AsInteger;
        ObjRecebimentoItem.RitAcao := 'CN';
        ObjRecebimentoItem.RitDtAcao := getDate;
        ObjRecebimentoItem.RitDtLancamento := getNow();
        ObjRecebimentoItem.RitValor := DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEMBRI_VALOR_RECEBIDO.AsCurrency ;
        ObjRecebimentoItem.RitHistorico := 'CANCELADO PELO BORDERÔ NR: '+DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsString;
        ObjRecebimentoItem.RitOrigemMovimento := 'BD.REC';
        ObjRecebimentoItem.RitOrigemNumero := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsInteger;
        ObjRecebimentoItem.RitUsuario := TGlobal.GetInstance.UsuId;
        // Lançar Baixa no Recebimento
        UClassRecebimento.LancarBaixaRecebimento(ObjRecebimentoItem, DMBorderoRecebimento.fdtrnsBorderoRecebimento);
      finally
        FreeAndnil(ObjRecebimentoItem);
      end;
    end;
    DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEM.Next;
  end;
  // CANCELAR AS BAIXAS DOS RECEBIMENTOS SELECIONADOS
  if (DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEM.RecordCount > 0) then
  begin
    i := 0;
    if (DmBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_CREDITO.AsCurrency > 0) then
    begin
      SetLength(vObjTipoMoeda, i + 1);
      vObjTipoMoeda[i].EspMoeda   := 'CR';
      vObjTipoMoeda[i].EspValor   := DmBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_CREDITO.AsCurrency;
      i := i + 1;
    end;
    if (DmBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_CHEQUE.AsCurrency > 0) then
    begin
      SetLength(vObjTipoMoeda, i + 1);
      vObjTipoMoeda[i].EspMoeda   := 'CH';
      vObjTipoMoeda[i].EspValor   := DmBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_CHEQUE.AsCurrency;
      i := i + 1;
    end;
    if (DmBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_RECEBIDO_CARTAO.AsCurrency > 0) then
    begin
      SetLength(vObjTipoMoeda, i + 1);
      vObjTipoMoeda[i].EspMoeda   := 'CC';
      vObjTipoMoeda[i].EspValor   := DmBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_RECEBIDO_CARTAO.AsCurrency;
      i := i + 1;
    end;
    if (DmBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_RECEBIDO_DINHEIRO.AsCurrency > 0) then
    begin
      SetLength(vObjTipoMoeda, i + 1);
      vObjTipoMoeda[i].EspMoeda   := 'DN';
      vObjTipoMoeda[i].EspValor   := DmBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_RECEBIDO_DINHEIRO.AsCurrency;
      i := i + 1;
    end;
    DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEM.First;
    while not(DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEM.Eof) do
    begin
      if (DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEMBRI_VALOR_RECEBIDO.AsCurrency <= 0) then
      begin
        DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEM.Next;
        Continue;
      end;
      // Baixar primeiro Creditos
      if (DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEMREC_TIPO.AsString <> 'CR') then
      begin
        ValorControleMoeda := 0;
        for j := Low(vObjTipoMoeda) to High(vObjTipoMoeda) do
        begin
          if (vObjTipoMoeda[j].EspValor <= 0) or (ValorControleMoeda >= DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEMBRI_VALOR_RECEBIDO.AsCurrency) then
            Continue;

          if (vObjTipoMoeda[j].EspValor > DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEMBRI_VALOR_RECEBIDO.AsCurrency - ValorControleMoeda) then
            ValorRecebidoMoeda := DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEMBRI_VALOR_RECEBIDO.AsCurrency - ValorControleMoeda
          else
            ValorRecebidoMoeda :=  vObjTipoMoeda[j].EspValor;

          vObjTipoMoeda[j].EspValor := vObjTipoMoeda[j].EspValor - ValorRecebidoMoeda;
          ValorControleMoeda := ValorControleMoeda + ValorRecebidoMoeda;

          // (1) - Inseri registro de cancelamento de recebimento no tb_recebimento_item
          ObjRecebimentoItem := TRecebimentoItem.Create;
          try
            // Alimentar Objeto para passar por parametro
            ObjRecebimentoItem.RitRecebimento := DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEMBRI_RECEBIMENTO.AsInteger;
            ObjRecebimentoItem.RitAcao := 'CN';
            ObjRecebimentoItem.RitDtAcao := getDate;
            ObjRecebimentoItem.RitDtLancamento := getNow();
            ObjRecebimentoItem.RitValor := ValorRecebidoMoeda;
            ObjRecebimentoItem.RitHistorico := 'CANCELADO PELO BORDERÔ NR: '+DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsString;
            ObjRecebimentoItem.RitOrigemMovimento := 'BD.REC';
            ObjRecebimentoItem.RitOrigemNumero := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsInteger;
            ObjRecebimentoItem.RitUsuario := TGlobal.GetInstance.UsuId;
            ObjRecebimentoItem.RitEspecieMoeda := vObjTipoMoeda[j].EspMoeda;
            // Lançar Baixa no Recebimento
            UClassRecebimento.LancarBaixaRecebimento(ObjRecebimentoItem, DMBorderoRecebimento.fdtrnsBorderoRecebimento);
          finally
            FreeAndnil(ObjRecebimentoItem);
          end;
        end;
      end;
      DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEM.Next;
    end;
  end;
end;

procedure ExcluiBaixaRecebimentosSelecionado(pOrigem: string; pOrigemNumero: Integer);
var
  Query: TFDQuery;
  vSituacao: string;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBorderoRecebimento.fdtrnsBorderoRecebimento;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' delete from tb_recebimento_item                                                  ');
    Query.SQL.Add(' where (tb_recebimento_item.rit_empresa = :rit_empresa) and                       ');
    Query.SQL.Add('       (tb_recebimento_item.rit_origem_movimento = :rit_origem_movimento) and     ');
    Query.SQL.Add('       (tb_recebimento_item.rit_origem_numero = :rit_origem_numero)               ');

    Query.ParamByName('rit_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('rit_origem_movimento').AsString := pOrigem;
    Query.ParamByName('rit_origem_numero').AsInteger := pOrigemNumero;
    Query.ExecSQL;

    AtualizarStatusRecebimentos;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AtualizarStatusRecebimentos();
var
  Query: TFDQuery;
  vSituacao: string;
begin
  // Cancelar primeiro Creditos
  DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEM.First;
  while not(DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEM.Eof) do
  begin
    // Passar Recebimento para aberto pra testar o STATUS corretamente
    Query := TFDQuery.Create(nil);
    try
      Query.Connection := DMBase.fdconBase;
      Query.Transaction := DMBorderoRecebimento.fdtrnsBorderoRecebimento;
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add(' update tb_recebimento set                    ');
      Query.SQL.Add('    tb_recebimento.rec_aberto = ''S''         ');
      Query.SQL.Add(' where                                        ');
      Query.SQL.Add('  (tb_recebimento.rec_empresa = :rec_empresa) ');
      Query.SQL.Add('  and (tb_recebimento.rec_id = :rec_id)       ');

      Query.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
      Query.ParamByName('rec_id').AsInteger := DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEMBRI_RECEBIMENTO.AsInteger;
      Query.ExecSQL;
      Query.Close;
    finally
      FreeAndNil(Query);
    end;

    vSituacao := UClassRecebimento.RetornaStatusRecebimento(DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEMBRI_RECEBIMENTO.AsInteger,
                                                            getDate,
                                                            DMBorderoRecebimento.fdtrnsBorderoRecebimento);
    Query := TFDQuery.Create(nil);
    try
      Query.Connection := DMBase.fdconBase;
      Query.Transaction := DMBorderoRecebimento.fdtrnsBorderoRecebimento;
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add('update tb_recebimento                            ');
      Query.SQL.Add('set tb_recebimento.rec_status = :rec_status,     ');
      Query.SQL.Add('    tb_recebimento.rec_aberto = :rec_aberto      ');
      Query.SQL.Add('where                                            ');
      Query.SQL.Add('  (tb_recebimento.rec_empresa = :rec_empresa)    ');
      Query.SQL.Add('  and (tb_recebimento.rec_id = :rec_id)          ');
      Query.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
      Query.ParamByName('rec_id').AsInteger := DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEMBRI_RECEBIMENTO.AsInteger;
      Query.ParamByName('rec_status').AsString := vSituacao;

      if (vSituacao = 'BX') then
        Query.ParamByName('rec_aberto').AsString := 'N'
      else
        Query.ParamByName('rec_aberto').AsString := 'S';
      Query.ExecSQL;
      Query.Close;
    finally
      FreeAndNil(Query);
    end;
    DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEM.Next;
  end;
end;

function PodeCancelarBordero(var msg: string): Boolean;
var
  PodeCancelar: Boolean;
begin
  PodeCancelar := True;
  {
  ( 1°) - Verificar se o borderô pode ser cancelado
    (x) - O Borderô foi lançado dentro do mês corrente
    (x) - O Borderô tem cheques, os cheques foram utilizados em outro processamento
    (x) - O Borderô criou um Recebimento [CR - JR], o Recebimento criado foi utilizado?
    (x) - Algum dos Recebimentos selecionados tiveram movimentação posterior ao borderô?
  }

  if (PodeCancelar) then
  begin
    if (ExisteMovimentacaoCheque(msg)) then
    begin
      PodeCancelar := False;
    end;
  end;
  if (PodeCancelar) then
  begin
    if (ExisteMovimentacaoRecebimentoCriado(msg)) then
    begin
      PodeCancelar := False;
    end;
  end;
  if (PodeCancelar) then
  begin
    if (ExisteMovimentacaoRecebimentoSelecionado(msg)) then
    begin
      PodeCancelar := False;
    end;
  end;
  Result := PodeCancelar;
end;

function ExisteMovimentacaoCheque(var msg: string): Boolean;
var
  ExisteMovimentacao: Boolean;
  Registros: Integer;
  Query: TFDQuery;
begin
  ExisteMovimentacao := False;
  Registros := 1;
  if (DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_QUANTIDADE_CHEQUE.AsInteger > 0) then
  begin
    Query := TFDQuery.Create(nil);
    try
      Query.Connection := DmBase.fdconBase;
      Query.Transaction := DMBorderoRecebimento.fdtrnsBorderoRecebimento;
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add('select count(*) as registros from tb_cheque_recebido_item ');
      Query.SQL.Add(' left outer join tb_cheque_recebido on (tb_cheque_recebido_item.chri_empresa = tb_cheque_recebido.chr_empresa) and (tb_cheque_recebido_item.chri_cheque_recebido = tb_cheque_recebido.chr_id) ');
      Query.SQL.Add('where ');
      Query.SQL.Add('   (tb_cheque_recebido_item.chri_empresa = :chri_empresa) ');
      Query.SQL.Add('   and (tb_cheque_recebido_item.chri_cheque_recebido = :chri_cheque_recebido) ');
      Query.SQL.Add('   and (tb_cheque_recebido.chr_status <> ''CN'' ) ');
      DMBorderoRecebimento.fdqryLISTA_CHEQUE_RECEBIDO.First;
      while not(DMBorderoRecebimento.fdqryLISTA_CHEQUE_RECEBIDO.Eof) do
      begin
        Query.Close;
        Query.ParamByName('chri_empresa').AsInteger := TGlobal.GetInstance.EmpId;
        Query.ParamByName('chri_cheque_recebido').AsInteger := DMBorderoRecebimento.fdqryLISTA_CHEQUE_RECEBIDOCHR_ID.AsInteger;
        Query.Open;
        if (Query.RecordCount > 0) then
          Registros := Query.FieldByName('registros').AsInteger;
        if (Registros > 1) then
        begin
          msg := 'Não podemos cancelar o Borderô, existe movimentação para o cheque: ' + DMBorderoRecebimento.fdqryLISTA_CHEQUE_RECEBIDOCHR_NUMERO_CHEQUE.AsString;
          ExisteMovimentacao := True;
          Result := ExisteMovimentacao;
          Exit;
        end;
        DMBorderoRecebimento.fdqryLISTA_CHEQUE_RECEBIDO.Next;
      end;
      Query.Close;
    finally
      FreeAndNil(Query);
    end;
  end;
  Result := ExisteMovimentacao;
end;

function ExisteMovimentacaoRecebimentoCriado(var msg: string): Boolean;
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
    Query.Transaction := DMBorderoRecebimento.fdtrnsBorderoRecebimento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select count(*) as registros from tb_recebimento_item ');
    Query.SQL.Add('where ');
    Query.SQL.Add('  (tb_recebimento_item.rit_empresa = :empresa) and ');
    Query.SQL.Add('  (tb_recebimento_item.rit_recebimento in  (select tb_recebimento.rec_id from tb_recebimento ');
    Query.SQL.Add('                                            where ');
    Query.SQL.Add('                                              (tb_recebimento.rec_empresa = tb_recebimento_item.rit_empresa) and ');
    Query.SQL.Add('                                              (tb_recebimento.rec_tipo = ''CR'') and ');
    Query.SQL.Add('                                              (tb_recebimento.rec_origem = ''BD.REC'') and ');
    Query.SQL.Add('                                              (tb_recebimento.rec_id_origem = :bordero) )) ');
    Query.SQL.Add('  and (tb_recebimento_item.rit_acao <> ''IN'')  ');
    Query.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('bordero').AsInteger := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsInteger;
    Query.Open;
    Query.FetchAll;
    if (Query.RecordCount > 0) then
      Registros := Query.FieldByName('registros').AsInteger;
    if (Registros > 0) then
    begin
      msg := 'Não podemos cancelar o Borderô, existe movimentação para crédito gerado ';
      ExisteMovimentacao := True;
    end;
    // TESTAR COM O JURO GERADO
//    if not(ExisteMovimentacao) then
//    begin
//      Query.Close;
//      Query.SQL.Clear;
//      Query.SQL.Add('select count(*) as registros from tb_recebimento_item ');
//      Query.SQL.Add('where ');
//      Query.SQL.Add('  (tb_recebimento_item.rit_empresa = :empresa) and ');
//      Query.SQL.Add('  (tb_recebimento_item.rit_recebimento in  (select tb_recebimento.rec_id from tb_recebimento ');
//      Query.SQL.Add('                                            where ');
//      Query.SQL.Add('                                              (tb_recebimento.rec_empresa = tb_recebimento_item.rit_empresa) and ');
//      Query.SQL.Add('                                              (tb_recebimento.rec_tipo = ''JR'') and ');
//      Query.SQL.Add('                                              (tb_recebimento.rec_origem = ''BD.REC'') and ');
//    Query.SQL.Add('                                              (tb_recebimento.rec_id_origem = :bordero) )) ');
//      Query.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
//      Query.ParamByName('bordero').AsInteger := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsInteger;
//      Query.Open;
//      Query.FetchAll;
//      if (Query.RecordCount > 0) then
//        Registros := Query.FieldByName('registros').AsInteger;
//      if (Registros > 1) then
//      begin
//        msg := 'Não podemos cancelar o Borderô, existe movimentação para juros gerado ';
//        ExisteMovimentacao := True;
//      end;
//    end;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := ExisteMovimentacao;
end;

function ExisteMovimentacaoRecebimentoSelecionado(var msg: string): Boolean;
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
    Query.Transaction := DMBorderoRecebimento.fdtrnsBorderoRecebimento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select first 1 ');
    Query.SQL.Add('  tb_recebimento.rec_documento, ');
    Query.SQL.Add('  tb_recebimento_item.rit_recebimento, ');
    Query.SQL.Add('  tb_recebimento_item.rit_sequencial, ');
    Query.SQL.Add('  (select max(tb_rec.rit_sequencial) ');
    Query.SQL.Add('   from tb_recebimento_item tb_rec ');
    Query.SQL.Add('   where ');
    Query.SQL.Add('     (tb_rec.rit_empresa = tb_recebimento_item.rit_empresa) and ');
    Query.SQL.Add('     (tb_rec.rit_recebimento = tb_recebimento_item.rit_recebimento) ');
    Query.SQL.Add('   ) ultimo_sequencial ');
    Query.SQL.Add('from tb_recebimento_item ');
    Query.SQL.Add('  left outer join tb_recebimento on (tb_recebimento_item.rit_empresa = tb_recebimento.rec_empresa) and (tb_recebimento_item.rit_recebimento = tb_recebimento.rec_id) ');
    Query.SQL.Add('where ');
    Query.SQL.Add('  (tb_recebimento_item.rit_empresa = :empresa) and ');
    Query.SQL.Add('  (tb_recebimento_item.rit_origem_movimento = ''BD.REC'') and ');
    Query.SQL.Add('  (tb_recebimento_item.rit_origem_numero = :origem_numero) ');
    Query.SQL.Add('  order by tb_recebimento_item.rit_sequencial desc');

    Query.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('origem_numero').AsInteger := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsInteger;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      Query.First;
      while not(Query.Eof) do
      begin
        if (Query.FieldByName('ultimo_sequencial').AsInteger > Query.FieldByName('rit_sequencial').AsInteger) then
        begin
          msg := 'Não podemos cancelar o Borderô, existe outra movimentação para o documento: ' + Query.FieldByName('rec_documento').AsString;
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

procedure AbrirQueryReciboPagamento(pIdBordero, pIdCliente: Integer);
begin
  // Abrir Query Configuração
  UClassBorderoRecebimento.AbrirQueryConf;

  with DMBorderoRecebimento do
  begin
    fdqryReciboPagamento.Close;
    fdqryReciboPagamento.ParamByName('bdr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    fdqryReciboPagamento.ParamByName('bdr_id').AsInteger := pIdBordero;
    fdqryReciboPagamento.Open;

    fdqryItensReciboPagamento.Close;
    fdqryItensReciboPagamento.ParamByName('bdr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    fdqryItensReciboPagamento.ParamByName('bdr_id').AsInteger := pIdBordero;
    fdqryItensReciboPagamento.Open;

    fdqryValorAbertoCliente.Close;
    fdqryValorAbertoCliente.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    fdqryValorAbertoCliente.ParamByName('rec_cliente').AsInteger := pIdCliente;
    fdqryValorAbertoCliente.Open;
  end;
end;

procedure FecharQueryReciboPagamento;
begin
  DMBorderoRecebimento.fdqryReciboPagamento.Close;
  DMBorderoRecebimento.fdqryItensReciboPagamento.Close;
  DMBorderoRecebimento.fdqryValorAbertoCliente.Close;
end;

procedure AbrirQueryRelBorderoRecebimento(pIdBordero : integer);
begin
  with DMBorderoRecebimento do
  begin
    fdqryREL_BORDERO_REC.Close;
    fdqryREL_BORDERO_REC.ParamByName('bdr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    fdqryREL_BORDERO_REC.ParamByName('bdr_id').AsInteger := pIdBordero;
    fdqryREL_BORDERO_REC.Open;

    fdqryREL_BORDERO_REC_ITEM.Close;
    fdqryREL_BORDERO_REC_ITEM.ParamByName('bri_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    fdqryREL_BORDERO_REC_ITEM.ParamByName('bri_bordero_recebimento').AsInteger := pIdBordero;
    fdqryREL_BORDERO_REC_ITEM.Open;

    fdqryREL_BORDERO_REC_CHEQUE.Close;
    fdqryREL_BORDERO_REC_CHEQUE.ParamByName('chr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    fdqryREL_BORDERO_REC_CHEQUE.ParamByName('bordero_recebimento').AsInteger := pIdBordero;
    fdqryREL_BORDERO_REC_CHEQUE.Open;

    fdqryREL_BORDERO_REC_MOV_CONTA.Close;
    fdqryREL_BORDERO_REC_MOV_CONTA.ParamByName('cbcm_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    fdqryREL_BORDERO_REC_MOV_CONTA.ParamByName('cbcm_id_origem').AsInteger := pIdBordero;
    fdqryREL_BORDERO_REC_MOV_CONTA.Open;
  end;
end;

procedure FecharQueryRelBorderoRecebimento();
begin
  with DMBorderoRecebimento do
  begin
    fdqryREL_BORDERO_REC.Close;
    fdqryREL_BORDERO_REC_ITEM.Close;
  end;
end;

procedure ImprimirReciboPagamento();
var
  vLinha: Integer;
begin
//  DMBorderoRecebimento.print.OpcoesPreview.Preview := True;
//
//  if not(DMBorderoRecebimento.fdqryReciboPagamento.RecordCount > 0) then
//    Exit;
//
//  DMBorderoRecebimento.print.Abrir;
//  try
//    vLinha := 1;
//    DMBorderoRecebimento.print.Imp(vLinha, 1, '--------------------------------------------------------');
//    Inc(vLinha);
//    DMBorderoRecebimento.print.ImpF(vLinha, Round(28 - (Length(TGlobal.GetInstance.EmpRazao_social)/2)), TGlobal.GetInstance.EmpRazao_social, []);
//    Inc(vLinha);
//    DMBorderoRecebimento.print.Imp(vLinha, 02, FormatDateTime('dd/mm/yyyy', getDate));
//    DMBorderoRecebimento.print.Imp(vLinha, 48, FormatDateTime('hh:mm:ss', getNow));
//    Inc(vLinha);
//    DMBorderoRecebimento.print.Imp(vLinha, 1, '--------------------------------------------------------');
//    Inc(vLinha);
//    DMBorderoRecebimento.print.Imp(vLinha, 19, 'RECIBO DE PAGAMENTO');
//    Inc(vLinha);
//    DMBorderoRecebimento.print.Imp(vLinha, 1, '--------------------------------------------------------');
//    Inc(vLinha);
//    DMBorderoRecebimento.print.Imp(vLinha, 2, copy('Cliente: ' + DMBorderoRecebimento.fdqryReciboPagamentoBDR_CLIENTE.AsString + ' - ' + DMBorderoRecebimento.fdqryReciboPagamentoCLI_RSOCIAL_NOME.AsString, 1, 54));
//    Inc(vLinha);
//    DMBorderoRecebimento.print.Imp(vLinha, 2, copy(DMBorderoRecebimento.fdqryReciboPagamentoCLI_ENDERECO.AsString, 1 ,45) + ', ' + copy(DMBorderoRecebimento.fdqryReciboPagamentoCLI_NUMERO.AsString, 1, 8));
//    Inc(vLinha);
//    DMBorderoRecebimento.print.Imp(vLinha, 2, copy(DMBorderoRecebimento.fdqryReciboPagamentoCLI_BAIRRO.AsString, 1 ,20) + ' - ' + copy(DMBorderoRecebimento.fdqryReciboPagamentoCID_NOME.AsString, 1, 30));
//    Inc(vLinha);
//    DMBorderoRecebimento.print.Imp(vLinha, 2, copy(TGlobal.GetInstance.FormatarCampo('CEP', DMBorderoRecebimento.fdqryReciboPagamentoCLI_CEP.AsString),1 ,9));
//    DMBorderoRecebimento.print.Imp(vLinha, 23, 'UF: ' + copy(DMBorderoRecebimento.fdqryReciboPagamentoEST_SIGLA.AsString, 1, 2));
//    DMBorderoRecebimento.print.Imp(vLinha, 38, 'TEL: ' + copy(DMBorderoRecebimento.fdqryReciboPagamentoCLI_TELEFONE.AsString, 1, 13));
//    Inc(vLinha);
//    DMBorderoRecebimento.print.Imp(vLinha, 1, '--------------------------------------------------------');
//    Inc(vLinha);
//    DMBorderoRecebimento.print.Imp(vLinha, 2, 'RECEBEMOS DO REFERIDO CLIENTE QUANTIA CITADA ABAIXO     ');
//    Inc(vLinha);
//    DMBorderoRecebimento.print.Imp(vLinha, 2, 'POR QUITACAO DOS SEGUINTES DEBITOS: ');
//    Inc(vLinha);
//    Inc(vLinha);
//    DMBorderoRecebimento.print.Imp(vLinha, 2, 'RECEBIMENTO | VALOR EM ABERTO (R$) | VALOR RECEBIDO (R$)');
//    Inc(vLinha);
//
//    DMBorderoRecebimento.fdqryItensReciboPagamento.First;
//    while not (DMBorderoRecebimento.fdqryItensReciboPagamento.Eof) do
//    begin
//      DMBorderoRecebimento.print.Imp(vLinha, 6, DMBorderoRecebimento.fdqryItensReciboPagamentoBRI_RECEBIMENTO.AsString);
//      DMBorderoRecebimento.print.ImpVal(vLinha, 24, '#,##0.00', DMBorderoRecebimento.fdqryItensReciboPagamentoBRI_VALOR_ABERTO.AsCurrency, []);
//      DMBorderoRecebimento.print.ImpVal(vLinha, 42, '#,##0.00', DMBorderoRecebimento.fdqryItensReciboPagamentoBRI_VALOR_RECEBIDO.AsCurrency, []);
//      Inc(vLinha);
//      DMBorderoRecebimento.fdqryItensReciboPagamento.Next;
//    end;
//
//    Inc(vLinha);
//    DMBorderoRecebimento.print.Imp(vLinha, 1, ' DATA DO RECEBIMENTO :.......................  ');
//    DMBorderoRecebimento.print.Imp(vLinha, 46, DMBorderoRecebimento.fdqryReciboPagamentoBDR_DT_EMISSAO.AsString);
//    Inc(vLinha);
//    DMBorderoRecebimento.print.Imp(vLinha, 1, ' VALOR TOTAL RECEBIDO(R$) :..................  ');
//    DMBorderoRecebimento.print.ImpVal(vLinha, 46, '#,##0.00', DMBorderoRecebimento.fdqryReciboPagamentoBDR_VALOR_RECEBIDO_TOTAL.AsCurrency, []);
//    Inc(vLinha);
//    DMBorderoRecebimento.print.Imp(vLinha, 1, ' TROCO(R$) :.................................  ');
//    DMBorderoRecebimento.print.ImpVal(vLinha, 46, '#,##0.00', DMBorderoRecebimento.fdqryReciboPagamentoBDR_VALOR_RECEBIDO_TOTAL.AsCurrency - DMBorderoRecebimento.fdqryReciboPagamentoBDR_VALOR_TOTAL_RECEBER.AsCurrency, []);
//    Inc(vLinha);
//    DMBorderoRecebimento.print.Imp(vLinha, 1, ' VALOR TOTAL RESTANTE EM ABERTO(R$) :........  ');
//    DMBorderoRecebimento.print.ImpVal(vLinha, 46, '#,##0.00', DMBorderoRecebimento.fdqryValorAbertoClienteVALOR_ABERTO.AsCurrency, []);
//    Inc(vLinha);
//    DMBorderoRecebimento.print.Imp(vLinha, 1, '--------------------------------------------------------');
//    Inc(vLinha);
//    DMBorderoRecebimento.print.Imp(vLinha, 02, 'ESTE RECIBO NAO QUITA DEBITOS ANTERIORES.');
//    vLinha := vLinha + 15;
//    DMBorderoRecebimento.print.TamanhoQteLinhas := vLinha;
//  finally
//    DMBorderoRecebimento.print.Fechar;
//  end;
end;

procedure ImprimirReciboPagamentoFast();
begin
  try
    if FileExists(DMBorderoRecebimento.fdqryBORDERO_RECEBIMENTO_CONFIGBRC_ARQUIVO_IMPRESSAO.AsString) then
    begin
      // Abro o arquivo para impressão
      DMBorderoRecebimento.frxRecibo.Clear;
      DMBorderoRecebimento.frxRecibo.LoadFromFile(DMBorderoRecebimento.fdqryBORDERO_RECEBIMENTO_CONFIGBRC_ARQUIVO_IMPRESSAO.AsString);

      DMBorderoRecebimento.frxRecibo.variables['vMostraDados']:= QuotedStr('S');
      DMBorderoRecebimento.frxRecibo.variables['vEmpresa']:= QuotedStr(TGlobal.GetInstance.EmpFantasia);
      DMBorderoRecebimento.frxRecibo.variables['vDadosEmpresa']:= TGlobal.GetInstance.EmpEndereco + ', ' +
                                                                  TGlobal.GetInstance.EmpNumero   + sLineBreak +
                                                                  TGlobal.GetInstance.CidNome     + ' - ' +
                                                                  TGlobal.GetInstance.EstSigla    + ' - ' +
                                                                  TGlobal.GetInstance.FormatarCampo('CEP', TGlobal.GetInstance.EmpCep) + sLineBreak +
                                                                  TGlobal.GetInstance.FormataTelefone(TGlobal.GetInstance.EmpTelefone);

      // Mostrar opção para escolher a impressora
      if (DMBorderoRecebimento.fdqryBORDERO_RECEBIMENTO_CONFIGBRC_MOSTRAR_IMPRESSORA.AsString = 'N') then
        DMBorderoRecebimento.frxRecibo.PrintOptions.ShowDialog := False
      else
        DMBorderoRecebimento.frxRecibo.PrintOptions.ShowDialog := True;

      // Mostrar Preview
      if (DMBorderoRecebimento.fdqryBORDERO_RECEBIMENTO_CONFIGBRC_MOSTRAR_PREVIEW.AsString = 'N') then
      begin
        DMBorderoRecebimento.frxRecibo.PrepareReport();
        DMBorderoRecebimento.frxRecibo.Print;
      end
      else
        DMBorderoRecebimento.frxRecibo.ShowReport();
    end
    else
    begin
      MessageDlg('Impressão não configurada. Faltando o arquivo (.fr3).',  mtError, [mbOK], 0);
    end;
  finally
    UClassBorderoRecebimento.FecharQueryReciboPagamento;
  end;
end;

procedure ImprimirRelatorioBordero();
var
  vLinha: Integer;

  procedure IncremetarLinha;
  begin
//    if (vLinha = 31) then
//    begin
//      DMBorderoRecebimento.printA4.Novapagina;
//      vLinha := 1
//    end
//    else
//      vLinha := vLinha + 1;
  end;

begin
//  with DMBorderoRecebimento do
//  begin
//    printA4.OpcoesPreview.Preview := True;
//
//    if not(fdqryREL_BORDERO_REC.RecordCount > 0) then
//      Exit;
//
//    printA4.Abrir;
//    try
//      vLinha := 1;
//      printA4.Imp(vLinha, 1, 'Listagem Bordero Recebimento');
//      printA4.ImpF(vLinha, 41, '|' + TGlobal.GetInstance.EmpRazao_social, []);
//      IncremetarLinha;
//      printA4.Imp(vLinha, 1, 'Bordero Numero: ');
//      printA4.ImpF(vLinha, 17, fdqryREL_BORDERO_RECBDR_ID.AsString, []);
//      printA4.ImpF(vLinha, 41, '|' + Copy(fdqryREL_BORDERO_RECCLI_ENDERECO.AsString, 1, 39) + ', ', []);
//      printA4.ImpF(vLinha, 85, fdqryREL_BORDERO_RECCLI_NUMERO.AsString, []);
//      IncremetarLinha;
//      printA4.Imp(vLinha, 01, 'Emissao: ' + FormatDateTime('dd/mm/yyyy', getDate));
//      printA4.Imp(vLinha, 25, 'Hora: ' + FormatDateTime('hh:mm:ss', getNow));
//      printA4.ImpF(vLinha, 41, '|' + Copy(fdqryREL_BORDERO_RECCLI_BAIRRO.AsString, 1, 15) + ' - ', []);
//      printA4.ImpF(vLinha, 61, Copy(fdqryREL_BORDERO_RECCID_NOME.AsString, 1, 14), []);
//      printA4.ImpF(vLinha, 76, 'Telefone: ' + fdqryREL_BORDERO_RECCLI_TELEFONE.AsString, []);
//      IncremetarLinha;
//      printA4.Imp(vLinha, 1, '-----------------------------------------------------------------------------------------------');
//      IncremetarLinha;
//      printA4.Imp(vLinha, 01, 'Data da Operacao: ' + fdqryREL_BORDERO_RECBDR_DT_EMISSAO.AsString);
//      printA4.Imp(vLinha, 31, 'Status: ' + fdqryREL_BORDERO_RECBRD_STATUS.AsString);
//      IncremetarLinha;
//      printA4.Imp(vLinha, 01, 'Cliente: ' + fdqryREL_BORDERO_RECCLI_RSOCIAL_NOME.AsString);
//      IncremetarLinha;
//      printA4.Imp(vLinha, 1, '-----------------------------------------------------------------------------------------------');
//      IncremetarLinha;
//      printA4.Imp(vLinha, 40, 'RECEBIMENTOS');
//      IncremetarLinha;
//      printA4.Imp(vLinha, 1, '-----------------------------------------------------------------------------------------------');
//      IncremetarLinha;
//      printA4.Imp(vLinha, 1, 'Status Pgto | Tipo Pgto | Num. Documento | Data Emissao | Data Vencimento | Valor Documento');
//      IncremetarLinha;
//
//      fdqryREL_BORDERO_REC_ITEM.First;
//      while not (fdqryREL_BORDERO_REC_ITEM.Eof) do
//      begin
//        printA4.Imp(vLinha, 2, fdqryREL_BORDERO_REC_ITEMREC_STATUS.AsString);
//        printA4.Imp(vLinha, 15, fdqryREL_BORDERO_REC_ITEMREC_TIPO.AsString);
//        printA4.Imp(vLinha, 27, fdqryREL_BORDERO_REC_ITEMREC_DOCUMENTO.AsString);
//        printA4.Imp(vLinha, 44, fdqryREL_BORDERO_REC_ITEMREC_DT_EMISSAO.AsString);
//        printA4.Imp(vLinha, 59, fdqryREL_BORDERO_REC_ITEMREC_DT_VENCIMENTO.AsString);
//        printA4.ImpVal(vLinha, 77, '#,##0.00', fdqryREL_BORDERO_REC_ITEMREC_VALOR.AsCurrency, []);
//        IncremetarLinha;
//        fdqryREL_BORDERO_REC_ITEM.Next;
//      end;
//
//      IncremetarLinha;
//      printA4.Imp(vLinha, 1, '-----------------------------------------------------------------------------------------------');
//      IncremetarLinha;
//      printA4.Imp(vLinha, 1, 'Total de Registros: ');
//      printA4.Imp(vLinha, 22, fdqryREL_BORDERO_RECBDR_QUANTIDADE_RECEBIMENTO.AsString);
//      printA4.Imp(vLinha, 57, '| Total de Pagamentos :' + fdqryREL_BORDERO_RECBDR_VALOR_RECEBIMENTO.AsString);
//      IncremetarLinha;
//      printA4.Imp(vLinha, 1, '-----------------------------------------------------------------------------------------------');
//      IncremetarLinha;
//      printA4.Imp(vLinha, 40, 'TOTALIZADORES');
//      IncremetarLinha;
//      printA4.Imp(vLinha, 1, '-----------------------------------------------------------------------------------------------');
//      IncremetarLinha;
//      printA4.Imp(vLinha, 1, 'Total a Pagar | Dinheiro | Cartao | Cheque | Juro Bx | Credito Bx | Total Pago | Diferenca |  ');
//      IncremetarLinha;
//      printA4.ImpVal(vLinha, 2, '#,##0.00', fdqryREL_BORDERO_RECBDR_VALOR_TOTAL_RECEBER.AsCurrency, []);
//      printA4.ImpVal(vLinha, 17, '#,##0.00', fdqryREL_BORDERO_RECBDR_VALOR_RECEBIDO_DINHEIRO.AsCurrency, []);
//      printA4.ImpVal(vLinha, 25, '#,##0.00', fdqryREL_BORDERO_RECBDR_VALOR_RECEBIDO_CARTAO.AsCurrency, []);
//      printA4.ImpVal(vLinha, 34, '#,##0.00', fdqryREL_BORDERO_RECBDR_VALOR_CHEQUE.AsCurrency, []);
//      printA4.ImpVal(vLinha, 43, '#,##0.00', fdqryREL_BORDERO_RECBDR_VALOR_JUROS.AsCurrency, []);
//      printA4.ImpVal(vLinha, 56, '#,##0.00', fdqryREL_BORDERO_RECBDR_VALOR_CREDITO.AsCurrency, []);
//      printA4.ImpVal(vLinha, 69, '#,##0.00', fdqryReciboPagamentoBDR_VALOR_RECEBIDO_TOTAL.AsCurrency, []);
//      printA4.ImpVal(vLinha, 82, '#,##0.00', fdqryREL_BORDERO_RECBDR_VALOR_TOTAL_RECEBER.AsCurrency - fdqryREL_BORDERO_RECBDR_VALOR_RECEBIDO_TOTAL.AsCurrency, []);
//      IncremetarLinha;
//    finally
//      printA4.Fechar;
//    end;
//  end;
end;

//Configuração da impressão dos itens de recebimento no borderô.
procedure AbrirQueryConf();
begin
  // Abrir Query para manutenção das configurações de impressão.
  DMBorderoRecebimento.fdqryBORDERO_RECEBIMENTO_CONFIG.Close;
  DMBorderoRecebimento.fdqryBORDERO_RECEBIMENTO_CONFIG.ParamByName('brc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBorderoRecebimento.fdqryBORDERO_RECEBIMENTO_CONFIG.Open;
end;

procedure IniciarCadastroConf();
begin
  // Abrir Query Configuração
  UClassBorderoRecebimento.AbrirQueryConf;
  // Se não encontrar registro inclui um registro de configuração
  if (DMBorderoRecebimento.fdqryBORDERO_RECEBIMENTO_CONFIG.RecordCount = 0) then
  begin
    vAcaoConf := 'I';
    DMBorderoRecebimento.fdqryBORDERO_RECEBIMENTO_CONFIG.Insert;
    DMBorderoRecebimento.fdqryBORDERO_RECEBIMENTO_CONFIGBRC_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMBorderoRecebimento.fdqryBORDERO_RECEBIMENTO_CONFIGBRC_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_BORDERO_RECEBIMENTO_CONFIG');
  end
  else // Se encontrar coloca em edição
  begin
    DMBorderoRecebimento.fdqryBORDERO_RECEBIMENTO_CONFIG.Edit;
    vAcaoConf := 'A';
    // Copiar Query para Auditar
    QryAnteriorConf := TFDQuery.Create(nil);
    QryAnteriorConf.Connection := DMBase.fdconBase;
    QryAnteriorConf.Transaction := DMBorderoRecebimento.fdtrnsBorderoRecebimento;
    QryAnteriorConf.Close;
    QryAnteriorConf.SQL.Clear;
    QryAnteriorConf.SQL.Text := DMBorderoRecebimento.fdqryBORDERO_RECEBIMENTO_CONFIG.SQL.Text;
    QryAnteriorConf.ParamByName('brc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnteriorConf.Open;
  end;
end;

procedure FinalizarCadastroConf(Botao: string);
begin
  if (Botao = 'CON') then
  begin
    // Gravar Auditoria
    QryNovoConf := DMBorderoRecebimento.fdqryBORDERO_RECEBIMENTO_CONFIG;
    UClassAuditoria.AuditarQuery('TB_BORDERO_RECEBIMENTO_CONFIG', 'BORDERO RECEBIMENTO CONFIG', DMBorderoRecebimento.fdqryBORDERO_RECEBIMENTO_CONFIGBRC_EMPRESA.AsString, 'CONFIGURACAO PEDIDO COMPRA', vAcaoConf, getNow, QryAnteriorConf, QryNovoConf, DMBorderoRecebimento.fdtrnsBorderoRecebimento, TGlobal.GetInstance.UsuId);
    // Gravar configuração
    if (DMBorderoRecebimento.fdqryBORDERO_RECEBIMENTO_CONFIG.State in [dsEdit, dsInsert]) then
    DMBorderoRecebimento.fdqryBORDERO_RECEBIMENTO_CONFIG.Post;
    // Comitar e fechar Transação
    if (DMBorderoRecebimento.fdtrnsBorderoRecebimento.Active) then
      DMBorderoRecebimento.fdtrnsBorderoRecebimento.Commit;
  end
  else
  if (Botao = 'CAN') then
  begin
    if (DMBorderoRecebimento.fdqryBORDERO_RECEBIMENTO_CONFIG.State in [dsEdit]) then
      DMBorderoRecebimento.fdqryBORDERO_RECEBIMENTO_CONFIG.Cancel;
    if (DMBorderoRecebimento.fdtrnsBorderoRecebimento.Active) then
      DMBorderoRecebimento.fdtrnsBorderoRecebimento.Rollback;
  end;
  DMBorderoRecebimento.fdqryBORDERO_RECEBIMENTO_CONFIG.Close;
  UClassAuditoria.FecharQueryAuditoriaRegistro;
end;

// Abrir Query Mov. Contas
procedure AbrirQueryMovPlanoContas(pAbertura: TParametro);
begin
  DMBorderoRecebimento.fdqryLISTA_MOVIMENTO_CONTA.Close;
  DMBorderoRecebimento.fdqryLISTA_MOVIMENTO_CONTA.ParamByName('mov_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBorderoRecebimento.fdqryLISTA_MOVIMENTO_CONTA.ParamByName('mov_origem').AsString := 'BD.REC';
  DMBorderoRecebimento.fdqryLISTA_MOVIMENTO_CONTA.ParamByName('mov_id_origem').AsInteger := pAbertura.pInteger01;
  DMBorderoRecebimento.fdqryLISTA_MOVIMENTO_CONTA.Open();
end;

procedure FecharQueryMovPlanoContas();
begin
  DMBorderoRecebimento.fdqryLISTA_MOVIMENTO_CONTA.Close;
end;

function VerificaTipoSistema(pIdBordero: integer): string;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBorderoRecebimento.fdtrnsBorderoRecebimento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' Select                                      ');
    Query.SQL.Add('     count(*) as rec_qtde,                   ');
    Query.SQL.Add('     tb_recebimento.rec_sistema              ');
    Query.SQL.Add(' from tb_bordero_recebimento_item            ');
    Query.SQL.Add('    left outer join tb_recebimento on (tb_bordero_recebimento_item.bri_recebimento = tb_recebimento.rec_id) and (tb_bordero_recebimento_item.bri_empresa = tb_recebimento.rec_empresa) ');
    Query.SQL.Add(' where                                       ');
    Query.SQL.Add('    (                                        ');
    Query.SQL.Add('       (tb_bordero_recebimento_item.bri_empresa = :bri_empresa) ');
    Query.SQL.Add('    and                                                         ');
    Query.SQL.Add('       (tb_bordero_recebimento_item.bri_bordero_recebimento = :bri_bordero_recebimento) ');
    Query.SQL.Add('    and                                                         ');
    Query.SQL.Add('       (tb_recebimento.rec_tipo <> ''CR'')                      ');
    Query.SQL.Add('    )                                                           ');
    Query.SQL.Add(' group by tb_recebimento.rec_sistema                            ');
    Query.ParamByName('bri_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('bri_bordero_recebimento').AsInteger := pIdBordero;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      if Query.RecordCount > 1 then
        Result := 'N'
      else
        Result := Query.FieldByName('rec_sistema').AsString;
    end;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure ExcluirRecebimentosBorderoGerados(pIdRec: Integer);
var
  Query: TFDQuery;
begin
  try
    Query := TFDQuery.Create(nil);
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBorderoRecebimento.fdtrnsBorderoRecebimento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_RECEBIMENTO set                       ');
    Query.SQL.Add('     REC_STATUS = ''CN''                         ');
    Query.SQL.Add(' where (REC_ID = :REC_ID) and                    ');
    Query.SQL.Add('       (REC_EMPRESA = :REC_EMPRESA)              ');
    Query.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('rec_id').AsInteger := pIdRec;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

end.
