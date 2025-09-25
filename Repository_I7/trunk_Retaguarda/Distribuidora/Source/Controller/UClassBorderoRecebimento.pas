unit UClassBorderoRecebimento;

interface

uses UClassGlobal, UDMBorderoRecebimento, System.SysUtils, UClassRepresentada, DB,
  FireDAC.Comp.Client, UDMBase, System.Variants,
  Vcl.Dialogs, frxClass, frxPrinter, System.StrUtils, Vcl.Controls,
  System.Classes, ACBrPosPrinter, System.IniFiles,
  Vcl.Forms, cxGridDBTableView;

procedure AbrirQueryLista;
procedure FecharQueryLista();
procedure FinalizarCadastro(Botao, Acao: string; pAlterarStatus: Boolean = True);
procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
procedure AbrirQuery(pAbertura: TParametro);
procedure CalcularValorBordero(Acao: string);
procedure MovimentarConta(pHistorico: String;
  pContaDebito, pContaCredito: Integer; pValor: Currency);
procedure BaixarRecebimentos();
procedure AtualizarJurosRecebimentos();
procedure AtualizarBorderoRecebimentoItem(valor_recebido: Real;
  empresa, bordero_recebimento, sequencial: Integer);
procedure FiltrarQueryBorderoRecebimento(pBordero, pID, pDocumentoRec,
  pNumeroCheque, pStatus: string; pDataInicial, pDataFinal: TDate);

// movimentação de Caixa
procedure LancarMovimentacaoCaixa();

// Movimentação Plano de Contas
procedure LancarMovimentacaoPlanoContas();

// Itens
procedure AbrirQueryItens(pAberturaItem: TParametro);
procedure FecharQueryItens();
procedure IncluirBorderoRecebimentoItem(pRecebimento: Integer; pValor, pValorMulta, pValorJuros: Currency);
function SequencialBorderoRecebimentoItem(borderoRecebimento: Integer): Integer;
procedure ExcluirBorderoRecebimentoItem(pBorderoRecebimento: Integer);

// Selecionar Recebimentos
procedure AbrirQuerySelecionarRecebimentos(pAbertura: TParametro);
procedure FecharQuerySelecionarRecebimentos;
procedure MarcarRecebimentos(str: string);
procedure FiltrarQuerySelecionarRecebimentos(pBorderoRecebimento,
  pID: Integer; pDataVenctoInicial, pDataVenctoFinal: TDate);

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
procedure ExcluiBaixaRecebimentosSelecionado(pOrigem: string;
  pOrigemNumero: Integer);
procedure AtualizarStatusRecebimentos();

function PodeCancelarBordero(var msg: string): Boolean;
function ExisteMovimentacaoCheque(var msg: string): Boolean;
function ExisteMovimentacaoRecebimentoSelecionado(var msg: string): Boolean;
function ExisteMovimentacaoRecebimentoCriado(var msg: string): Boolean;

// Configuração da impressão dos itens de borderô
procedure AbrirQueryConf();
procedure FecharQueryConf();
procedure IniciarCadastroConf();
procedure FinalizarCadastroConf(Botao: string);

// Impressão do Recibo de Pagamento Cliente.
procedure AbrirQueryReciboPagamento(pIdBordero, pID: Integer);
procedure FecharQueryReciboPagamento;
procedure ImprimirReciboPagamento();
procedure ImprimirReciboPagamentoFast();
procedure ImprimirRelatorioBordero();

// Impressão do Relatório do Borderô de Pagamento.
procedure AbrirQueryRelBorderoRecebimento(pIdBordero: Integer);
procedure FecharQueryRelBorderoRecebimento();

// Plano de Contas
procedure AbrirQueryMovPlanoContas(pAbertura: TParametro);
procedure FecharQueryMovPlanoContas();

{ Impressão de Itens Vendidos dos Recebimentos Selcionados (Relatório Itens Compras Cliente) }
function SelecionaItensComprasRecebimentos(pIdBordero: Integer): Integer;
procedure ImprimirItensComprasRecebimentos(pRec, pID: Integer);
function SelecionaItensComprasRecebimentosFast(pIdBordero: Integer): Integer;
procedure ImprimirItensComprasRecebimentosFast(pIdBordero, pID: Integer);
procedure BuscaDadosRecebimento(pRecebimento: Integer);
procedure PreparaPosPrinter;

function RetornaCaixaConfigurado(): Integer;
function RetornarValorAberto(pRecebimento: integer): Currency;
procedure AtualizarVencimentoRecebimento(pRecebimento: Integer; vVencimento: TDate);
procedure AtualizarCobrarJurosCliente(pRecebimento: integer; pValor: string);

procedure IncluirRecebimentosBordero(pRegistros: TCxGridDBTableView);

var
  vAcaoConf, vDescRecebimento: string;
  QryAnteriorConf, QryNovoConf: TFDQuery;
  vHint: THintWindow;
  vImpRel: TStrings;

implementation

uses UClassRecebimento, UClassChequeRecebido, UClassAuditoria,
  UClassContaBancaria, UClassCaixa, UClassMovimentoCaixa, UClassProduto,
  UClassMovimentoConta, UDMContaBancaria, UDMFechamentoCaixa,
  UClassFechamentoCaixa;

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
  // Abrir Query config caixa
  UClassFechamentoCaixa.AbrirQueryConf;

  // Abrir Query para manutenção do Recebimento
  DMBorderoRecebimento.fdqryTB_BORDERO_REC.Close;
  DMBorderoRecebimento.fdqryTB_BORDERO_REC.ParamByName('bdr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBorderoRecebimento.fdqryTB_BORDERO_REC.ParamByName('bdr_id').AsInteger :=  pAbertura.pInteger01;
  DMBorderoRecebimento.fdqryTB_BORDERO_REC.Open;

  // Abrir query de Configuração
  DMBorderoRecebimento.fdqryBORDERO_RECEBIMENTO_CONFIG.Open;
end;

procedure FinalizarCadastro(Botao, Acao: string; pAlterarStatus: Boolean = True);
var
  mensagem: string;
  vBorderoID, vBorderoDesc: string;
  // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vBorderoID := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsString;
    vBorderoDesc := 'RECEBIDO DE: ' + UClassRepresentada.RetornarDadosRepresentada(DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CLIENTE.AsInteger).RepRSocialNome;
    if ((Acao = 'I') or (Acao = 'A')) then
    begin

      if (pAlterarStatus) then
      begin
        if (DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_STATUS.AsString = 'D') then
          DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_STATUS.AsString := 'R';
      end;

      // Calcular totais Bordero
      UClassBorderoRecebimento.CalcularValorBordero(Acao);

      // Lançar Movimentação do Caixa
      if (DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CAIXA.AsInteger > 0) then
      begin
        if (DMFechamentoCaixa.fdqryTB_FX_CX_CONFIGFCG_TIPO_CX.AsString <> 'T')
        then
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

      // Gravar Bordero Recebimento
      if (DMBorderoRecebimento.fdqryTB_BORDERO_REC.State in [dsEdit, dsInsert])
      then
        DMBorderoRecebimento.fdqryTB_BORDERO_REC.Post;
    end
    else
    if (Acao = 'V') then
    begin
      if (DMBorderoRecebimento.fdqryTB_BORDERO_REC.State in [dsEdit, dsInsert])
      then
        DMBorderoRecebimento.fdqryTB_BORDERO_REC.Post;
    end
    else
    if (Acao = 'E') then // EXCLUSÃO DESABILITADO
    begin
      // Excluir Movimentações dos recebimentos
      // Excluir Créditos Gerados
      // Excluir Bordero Recebimento Itens
      UClassBorderoRecebimento.ExcluirBorderoRecebimentoItem(DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsInteger);
      // Excluir Cheques Recebidos do Borderô
      UClassBorderoRecebimento.ExcluirChequesBorderoRecebimento();
      // Excluir Mov Bancária do Borderô
      UClassBorderoRecebimento.ExcluirMovBancaria();
      // UClassContaBancaria.ExcluirMovimentacaoContaBancaria('BD.REC', DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsInteger, DMBorderoRecebimento.fdtrnsBorderoRecebimento, False);
      // Excluir Recebimento
      DMBorderoRecebimento.fdqryTB_BORDERO_REC.Delete;
    end
    else if (Acao = 'C') then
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
      UClassAuditoria.AuditarQuery('TB_BORDERO_RECEBIMENTO',
        'BODERÔ DE RECEBIMENTO', vBorderoID, vBorderoDesc, Acao, getNow, Nil,
        Nil, DMBorderoRecebimento.fdtrnsBorderoRecebimento,
        TGlobal.GetInstance.UsuId);
    end;
    // Comitar e fechar Transação
    if (DMBorderoRecebimento.fdtrnsBorderoRecebimento.Active) then
      DMBorderoRecebimento.fdtrnsBorderoRecebimento.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (not(DMBorderoRecebimento.fdqryTB_BORDERO_REC.Active)) then
        Exit;
      // Excluir baixa desse bordero se houver
      UClassBorderoRecebimento.ExcluiBaixaRecebimentosSelecionado('BD.REC', DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsInteger);
      // Excluir Bordero Recebimento Itens
      UClassBorderoRecebimento.ExcluirBorderoRecebimentoItem(DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsInteger);
      // Excluir Cheques Recebidos do Borderô
      UClassBorderoRecebimento.ExcluirChequesBorderoRecebimento();
      // Excluir Mov Bancária do Borderô
      UClassBorderoRecebimento.ExcluirMovBancaria();
      // UClassContaBancaria.ExcluirMovimentacaoContaBancaria('BD.REC', DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsInteger, DMBorderoRecebimento.fdtrnsBorderoRecebimento, False);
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
  // Fechar Query Lookup Cliente
  UClassRepresentada.FecharQueryPesquisa;
  // Fechar Query Manutenção Recebimento
  DMBorderoRecebimento.fdqryTB_BORDERO_REC.Close;
  // Fechar Query configuracao caixa
  DMFechamentoCaixa.fdqryTB_FX_CX_CONFIG.Close;

  // Comita transação da conta bancaria
  // Os Movimentos de Conta bancaria traalham com CommitRetaining por isso é importante esse commit para fechar a transação
  if (DMContaBancaria.fdtrnsContaBancaria.Active) then
    DMContaBancaria.fdtrnsContaBancaria.Commit;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
var
  vobjCaixa: TCaixa;
  ParametroAbertura: TParametro;
begin
  if (DMBorderoRecebimento.fdtrnsBorderoRecebimento.Active) then
    DMBorderoRecebimento.fdtrnsBorderoRecebimento.Commit;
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
    DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_EMPRESA.AsInteger :=
      TGlobal.GetInstance.EmpId;
    DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsInteger :=
      TGlobal.GetInstance.proximoID('TB_BORDERO_RECEBIMENTO');

    if (pAbertura.pInteger03 > 0) then
      DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CLIENTE.AsInteger :=
        pAbertura.pInteger03;

    // 4 - Preecher os campos chave
    DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_STATUS.AsString := 'A';
    DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_DT_LANCAMENTO.AsDateTime
      := getNow;
    DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_DT_EMISSAO.AsDateTime
      := getDate;
    DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_QUANTIDADE_CHEQUE.AsFloat := 0;
    DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_CHEQUE.AsFloat := 0;
    DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_QUANTIDADE_RECEBIMENTO.
      AsFloat := 0;
    DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_RECEBIMENTO.AsFloat := 0;
    DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_QUANTIDADE_CREDITO.AsFloat := 0;
    DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_CREDITO.AsFloat := 0;
    DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_QUANTIDADE_JUROS.AsFloat := 0;
    DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_JUROS.AsFloat := 0;
    DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_RECEBIDO_DINHEIRO.
      AsFloat := 0;
    DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_RECEBIDO_CARTAO.
      AsFloat := 0;
    DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_RECEBIDO_TOTAL.
      AsFloat := 0;

    DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_USUARIO.AsInteger :=
      TGlobal.GetInstance.UsuId;

    // Pego o caixa do ecf que foi pago
    DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ECF.AsInteger := UClassBorderoRecebimento.RetornaCaixaConfigurado;

    if (pAbertura.pString01 <> EmptyStr) then
      DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ORIGEM.AsString :=
        pAbertura.pString01;

    if (pAbertura.pInteger02 > 0) then
      DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID_ORIGEM.AsInteger :=
        pAbertura.pInteger02;

    // Buscar Caxa Padrão
    if (TGlobal.GetInstance.EmpcCaixaPadrao > 0) then
      DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CAIXA.AsInteger :=
        TGlobal.GetInstance.EmpcCaixaPadrao;

    if (TGlobal.GetInstance.EmpcRecPlanoContas > 0) then
      DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CONTA.AsInteger :=
        TGlobal.GetInstance.EmpcRecPlanoContas;

    // Buscar Caixa vinculado a Usuario
    vobjCaixa := UClassCaixa.RetornaDadosCaixa(0,
      DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_USUARIO.AsInteger);
    try
      if (vobjCaixa.PCaxId > 0) then
        DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CAIXA.AsInteger :=
          vobjCaixa.PCaxId;
    finally
      FreeAndNil(vobjCaixa);
    end;

    // 5 - Aplicar um commit não cíclico
    DMBorderoRecebimento.fdqryTB_BORDERO_REC.Post;

    if (DMBorderoRecebimento.fdtrnsBorderoRecebimento.Active) then
      DMBorderoRecebimento.fdtrnsBorderoRecebimento.CommitRetaining;

    // 6 - Colocar o dataset em modo de edição
    DMBorderoRecebimento.fdqryTB_BORDERO_REC.Edit;

    // //Quando chamo o bordero pelo cliente
    // if (pAbertura.pInteger03 > 0) then
    // begin
    // ParametroAbertura.pInteger01 := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsInteger;
    // ParametroAbertura.pInteger02 := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CLIENTE.AsInteger;
    // UClassBorderoRecebimento.AbrirQuerySelecionarRecebimentos(ParametroAbertura);
    // UClassBorderoRecebimento.IncluirBorderoRecebimentoItem;
    //
    // // Abrir Query dos ítens
    // UClassBorderoRecebimento.AbrirQueryItens(ParametroAbertura);
    // // Atualizar os valores do bordero
    // UClassBorderoRecebimento.CalcularValorBordero(Acao);
    // end;

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMBorderoRecebimento.fdqryTB_BORDERO_REC.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C') then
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
    DMBorderoRecebimento.fdqryTB_BORDERO_REC.OnCalcFields
      (DMBorderoRecebimento.fdqryTB_BORDERO_REC);
    // Mov. Conta Bancária
    DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_MOV_BANCARIA.AsCurrency :=
      DMBorderoRecebimento.fdqryTB_BORDERO_RECFC_VALOR_MOV_BANCARIA.AsCurrency;
    // Cheques
    DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_QUANTIDADE_CHEQUE.AsInteger :=
      DMBorderoRecebimento.fdqryTB_BORDERO_RECFC_QTDE_CHEQUE.AsInteger;
    DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_CHEQUE.AsFloat :=
      DMBorderoRecebimento.fdqryTB_BORDERO_RECFC_VALOR_CHEQUE.AsFloat;
    // Recebimentos
    DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_QUANTIDADE_RECEBIMENTO.AsInteger
      := DMBorderoRecebimento.fdqryTB_BORDERO_RECFC_QTDE_RECEBIMENTO.AsInteger;
    DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_RECEBIMENTO.AsFloat :=
      DMBorderoRecebimento.fdqryTB_BORDERO_RECFC_VALOR_RECEBIMENTO.AsFloat;
    // Crédito
    DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_QUANTIDADE_CREDITO.AsInteger :=
      DMBorderoRecebimento.fdqryTB_BORDERO_RECFC_QTDE_CREDITO.AsInteger;
    DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_CREDITO.AsFloat :=
      DMBorderoRecebimento.fdqryTB_BORDERO_RECFC_VALOR_CREDITO.AsFloat;
    // Juros
    DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_QUANTIDADE_JUROS.AsInteger :=
      DMBorderoRecebimento.fdqryTB_BORDERO_RECFC_QTDE_JUROS.AsInteger;
    DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_JUROS.AsFloat :=
      DMBorderoRecebimento.fdqryTB_BORDERO_RECFC_VALOR_JUROS.AsFloat;
    // Total à receber
    DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_TOTAL_RECEBER.AsFloat :=
      DMBorderoRecebimento.fdqryTB_BORDERO_RECFC_TOTAL_RECEBER.AsFloat;
    // Total à recebido
    DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_RECEBIDO_TOTAL.AsFloat :=
      DMBorderoRecebimento.fdqryTB_BORDERO_RECFC_TOTAL_RECEBIDO.AsFloat;

  end;
end;

procedure MovimentarConta(pHistorico: String;
  pContaDebito, pContaCredito: Integer; pValor: Currency);
var
  ObjMovConta: TMovimentoConta;
  vDescMoeda: string;
begin
  ObjMovConta := TMovimentoConta.Create;
  try
    // Alimentar Objeto para passar por parametro
    ObjMovConta.MovContaDebito := pContaDebito;
    ObjMovConta.MovContaCredito := pContaCredito;
    ObjMovConta.MovStatus := 'P';
    ObjMovConta.MovDtEmissao :=
      DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_DT_EMISSAO.AsDateTime;
    ObjMovConta.MovDtCompensado :=
      DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_DT_EMISSAO.AsDateTime;
    ObjMovConta.MovDtAgendado :=
      DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_DT_EMISSAO.AsDateTime;
    ObjMovConta.MovDtLancamento := getNow;
    ObjMovConta.MovValor := pValor;
    ObjMovConta.MovCompensado := 'S';
    ObjMovConta.MovUsuario := TGlobal.GetInstance.UsuId;
    ObjMovConta.MovHistorico := 'MOVIMENTO REF ' + pHistorico + ' BD.REC: ' +
      DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsString;
    ObjMovConta.MovObservacao := EmptyStr;
    ObjMovConta.MovOrigem := 'BD.REC';
    ObjMovConta.MovIdOrigem :=
      DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsInteger;

    UClassMovimentoConta.IncluirMovimentacaoConta(ObjMovConta,
      DMBorderoRecebimento.fdtrnsBorderoRecebimento)
  finally
    FreeAndNil(ObjMovConta);
  end;
end;

procedure BaixarRecebimentos();
var
  ValorRecebido, ValorRecebidoItem, ValorControleMoeda, ValorRecebidoMoeda
    : Currency;
  vValorControleEnt, vValorRecDinheiro, vValorRecCartao, vValorRecCheque,
    vValorRecCredito: Currency;
  // variavel usada para testar se o valor da moeda informada vai dar entrada nos recebimentos do Sistema N ou no sistema S
  ObjRecebimentoItem: TRecebimentoItem;
  ObjRecebimento: TRecebimento;
  vObjTipoMoeda: Array of TEspecieMoeda;
  ObjMovCaixa: TMovimentoCaixa;
  objCaixa: TCaixa;
  objRepresentada: TRepresentada;
  i, j: Integer;
  vVendedor: integer;
  registro: TBookmark;
begin
  registro := DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEM.GetBookmark;
  DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEM.DisableControls;
  try
    DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEM.First;
    vVendedor := DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEMREC_VENDEDOR.AsInteger;
    while not(DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEM.Eof) do
    begin
      if not(vVendedor = DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEMREC_VENDEDOR.AsInteger) then
        vVendedor := 0;

      DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEM.Next;
    end;
  finally
    if (Registro <> nil) and (DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEM.RecordCount > 0) then
    begin
      DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEM.GotoBookmark(Registro);
      DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEM.FreeBookmark(Registro);
    end;
    DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEM.EnableControls;
  end;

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
          ObjRecebimentoItem.RitHistorico := 'BAIXADO PELO BORDERÔ NR: ' + DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsString;
          ObjRecebimentoItem.RitOrigemMovimento := 'BD.REC';
          ObjRecebimentoItem.RitOrigemNumero := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsInteger;
          ObjRecebimentoItem.RitUsuario := TGlobal.GetInstance.UsuId;
          ObjRecebimentoItem.RitCaixa := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CAIXA.AsInteger;
          // Lançar Baixa no Recebimento
          UClassRecebimento.LancarBaixaRecebimento(ObjRecebimentoItem,
            DMBorderoRecebimento.fdtrnsBorderoRecebimento);
        finally
          FreeAndNil(ObjRecebimentoItem);
        end;
        // Atualizar Bordero Recebimento Item (Valor Recebido)
        UClassBorderoRecebimento.AtualizarBorderoRecebimentoItem
          (DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEMBRI_VALOR_ABERTO.AsFloat,
          DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEMBRI_EMPRESA.AsInteger,
          DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEMBRI_BORDERO_RECEBIMENTO.AsInteger,
          DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEMBRI_SEQUENCIAL.AsInteger);
      end;
      DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEM.Next;
    end;

    i := 0;
    if (DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_CREDITO.AsCurrency > 0)
    then
    begin
      SetLength(vObjTipoMoeda, i + 1);
      vObjTipoMoeda[i].EspMoeda := 'CR';
      vObjTipoMoeda[i].EspValor :=
        DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_CREDITO.AsCurrency;
      i := i + 1;
    end;
    if (DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_CHEQUE.AsCurrency > 0)
    then
    begin
      SetLength(vObjTipoMoeda, i + 1);
      vObjTipoMoeda[i].EspMoeda := 'CH';
      vObjTipoMoeda[i].EspValor := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_CHEQUE.AsCurrency;
      i := i + 1;
    end;
    if (DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_MOV_BANCARIA.AsCurrency > 0) then
    begin
      SetLength(vObjTipoMoeda, i + 1);
      vObjTipoMoeda[i].EspMoeda := 'TB';
      vObjTipoMoeda[i].EspValor := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_MOV_BANCARIA.AsCurrency;
      i := i + 1;
    end;
    if (DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_RECEBIDO_CARTAO.AsCurrency > 0) then
    begin
      SetLength(vObjTipoMoeda, i + 1);
      vObjTipoMoeda[i].EspMoeda := 'CC';
      vObjTipoMoeda[i].EspValor :=
        DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_RECEBIDO_CARTAO.AsCurrency;
      i := i + 1;
    end;
    if (DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_RECEBIDO_DINHEIRO.AsCurrency > 0)
    then
    begin
      SetLength(vObjTipoMoeda, i + 1);
      vObjTipoMoeda[i].EspMoeda := 'DN';
      vObjTipoMoeda[i].EspValor :=
        DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_RECEBIDO_DINHEIRO.
        AsCurrency;
      i := i + 1;
    end;

    ValorRecebido := DMBorderoRecebimento.fdqryTB_BORDERO_RECFC_TOTAL_RECEBIDO.AsFloat;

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
          if (DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEMBRI_VALOR_JUROS. AsCurrency > 0) then
            UClassRecebimento.AtualizarJurosRecebimento('RC',
                                                        DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEMBRI_RECEBIMENTO.AsInteger,
                                                        DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEMBRI_VALOR_JUROS.AsCurrency,
                                                        DMBorderoRecebimento.fdtrnsBorderoRecebimento);

          while (TGlobal.GetInstance.Arredondar(ValorControleMoeda, 2) < TGlobal.GetInstance.Arredondar(ValorRecebidoItem, 2)) do
          begin
            for j := Low(vObjTipoMoeda) to High(vObjTipoMoeda) do
            begin
              if (vObjTipoMoeda[j].EspValor <= 0) or (ValorControleMoeda = ValorRecebidoItem) then
                Continue;

              if (vObjTipoMoeda[j].EspValor > (ValorRecebidoItem - ValorControleMoeda)) then
                ValorRecebidoMoeda := ValorRecebidoItem - ValorControleMoeda
              else
                ValorRecebidoMoeda := vObjTipoMoeda[j].EspValor;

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
                ObjRecebimentoItem.RitHistorico := 'BAIXADO PELO BORDERÔ NR: ' + DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsString;
                ObjRecebimentoItem.RitOrigemMovimento := 'BD.REC';
                ObjRecebimentoItem.RitOrigemNumero := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsInteger;
                ObjRecebimentoItem.RitUsuario := TGlobal.GetInstance.UsuId;
                ObjRecebimentoItem.RitEspecieMoeda := vObjTipoMoeda[j].EspMoeda;
                ObjRecebimentoItem.RitCaixa := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CAIXA.AsInteger;
                //ObjRecebimentoItem.RitPIX := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CAIXA.AsInteger;
                // Lançar Baixa no Recebimento
                UClassRecebimento.LancarBaixaRecebimento(ObjRecebimentoItem, DMBorderoRecebimento.fdtrnsBorderoRecebimento);
              finally
                FreeAndNil(ObjRecebimentoItem);
              end;

            end;
          end;

          UClassBorderoRecebimento.AtualizarBorderoRecebimentoItem(ValorRecebidoItem,
                                                                   DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEMBRI_EMPRESA.AsInteger,
                                                                   DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEMBRI_BORDERO_RECEBIMENTO.AsInteger,
                                                                   DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEMBRI_SEQUENCIAL.AsInteger);
        end;

      end;

      DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEM.Next;
    end;

    // Se houver Diferença e usuário escolheu por gerar o crédito Lançar o valor da diferença positiva como crédito
    if (DMBorderoRecebimento.fdqryTB_BORDERO_RECFC_TOTAL_DIFERENCA.AsFloat > 0) and
       (DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_GERA_CREDITO.AsString = 'S')
    then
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
          ObjRecebimento.RecDtVencimento := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_DT_EMISSAO.AsDateTime + 30;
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
          ObjRecebimento.RecCaixa := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CAIXA.AsInteger;
          ObjRecebimento.RecContaDebito := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CONTA.AsInteger;
          ObjRecebimento.RecContaCredito := TGlobal.GetInstance.EmpcContaCreditoCli;
          UClassRecebimento.IncluirRecebimento(ObjRecebimento, DMBorderoRecebimento.fdtrnsBorderoRecebimento);
        finally
          FreeAndNil(ObjRecebimento);
        end;
      end;
    end;

    // Trato o recebimento quando for configurado a baixa como no sistema do wgestor
    if (DMBorderoRecebimento.fdqryBORDERO_RECEBIMENTO_CONFIGBRC_TIPO_RECEBIMENTO.AsString = 'A') then
    begin
      // Atualizo a tabela pra trazer os status atuais
      DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEM.Refresh;

      // Passo os recebimentos para baixado
      DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEM.First;
      while not(DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEM.Eof) do
      begin

        if (DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEMREC_STATUS.AsString = 'AB') then
        begin
          ObjRecebimentoItem := TRecebimentoItem.Create;
          try
            // Alimentar Objeto para passar por parametro
            ObjRecebimentoItem.RitRecebimento := DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEMBRI_RECEBIMENTO.AsInteger;
            ObjRecebimentoItem.RitAcao := 'RC';
            ObjRecebimentoItem.RitDtAcao := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_DT_EMISSAO.AsDateTime;
            ObjRecebimentoItem.RitDtLancamento := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_DT_LANCAMENTO.AsDateTime;
            ObjRecebimentoItem.RitValor := 0;
            ObjRecebimentoItem.RitHistorico := 'BAIXADO PELO BORDERÔ NR: ' + DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsString;
            ObjRecebimentoItem.RitOrigemMovimento := 'BD.REC';
            ObjRecebimentoItem.RitOrigemNumero := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsInteger;
            ObjRecebimentoItem.RitUsuario := TGlobal.GetInstance.UsuId;

            if (Trim(vObjTipoMoeda[(j - 1)].EspMoeda) = EmptyStr) then
              ObjRecebimentoItem.RitEspecieMoeda := 'DN'
            else
              ObjRecebimentoItem.RitEspecieMoeda := vObjTipoMoeda[(j - 1)].EspMoeda;

            ObjRecebimentoItem.RitCaixa := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CAIXA.AsInteger;
            // Lançar Baixa no Recebimento
            UClassRecebimento.LancarBaixaRecebimento(ObjRecebimentoItem, DMBorderoRecebimento.fdtrnsBorderoRecebimento);
          finally
            FreeAndNil(ObjRecebimentoItem);
          end;
        end;

        UClassRecebimento.AlterarStatusRecebimentoAntigo(DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEMBRI_RECEBIMENTO.AsInteger,
                                                         DMBorderoRecebimento.fdtrnsBorderoRecebimento,
                                                         DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_DT_EMISSAO.AsDateTime);

        DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEM.Next;
      end;

      // Agora lanço o restante em um novo recebimento
      if (DMBorderoRecebimento.fdqryTB_BORDERO_RECFC_TOTAL_DIFERENCA.AsFloat < 0) then
      begin
        ObjRecebimento := TRecebimento.Create;
        try
          ObjRecebimento.RecTipo := 'DP';
          ObjRecebimento.RecStatus := 'AB';
          ObjRecebimento.RecCliente := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CLIENTE.AsInteger;
          ObjRecebimento.RecDtEmissao := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_DT_EMISSAO.AsDateTime;
          ObjRecebimento.RecDtVencimento := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_DT_EMISSAO.AsDateTime +
          DMBorderoRecebimento.fdqryBORDERO_RECEBIMENTO_CONFIGBRC_VENCIMENTO.AsInteger;
          ObjRecebimento.RecDtLancamento := getNow;
          ObjRecebimento.RecDocumento := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsString + '-RE';
          ObjRecebimento.RecValor := Abs(DMBorderoRecebimento.fdqryTB_BORDERO_RECFC_TOTAL_DIFERENCA.AsFloat);
          ObjRecebimento.RecValorDesconto := 0;
          ObjRecebimento.RecValorAcrescimo := 0;
          ObjRecebimento.RecUsuario := TGlobal.GetInstance.UsuId;
          ObjRecebimento.RecAberto := 'S';
          ObjRecebimento.RecObservacao := 'INCLUSÃO DE RESTANTE PELO BORDERO DE RECEBIMENTO: ' + DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsString;
          ObjRecebimento.RecOrigem := 'BD.REC';
          ObjRecebimento.RecEspecieMoeda := 'DN';
          ObjRecebimento.RecIdOrigem := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsInteger;
          ObjRecebimento.RecCaixa := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CAIXA.AsInteger;
          ObjRecebimento.RecContaDebito := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CONTA.AsInteger;
          ObjRecebimento.RecContaCredito := TGlobal.GetInstance.EmpcContaCreditoCli;
          ObjRecebimento.RecVendedor := vVendedor;
          UClassRecebimento.IncluirRecebimento(ObjRecebimento, DMBorderoRecebimento.fdtrnsBorderoRecebimento);

          if FileExists(DMBorderoRecebimento.fdqryBORDERO_RECEBIMENTO_CONFIGBRC_ARQUIVO_IMPRESSAO_RESTANTE.AsString) then
          begin
            // Abro o arquivo para impressão

            objRepresentada := TRepresentada.Create;
            objRepresentada := UClassRepresentada.RetornarDadosRepresentada(ObjRecebimento.RecCliente);

            DMBorderoRecebimento.frxRestantePgto.Clear;
            DMBorderoRecebimento.frxRestantePgto.LoadFromFile(DMBorderoRecebimento.fdqryBORDERO_RECEBIMENTO_CONFIGBRC_ARQUIVO_IMPRESSAO_RESTANTE.AsString);
            DMBorderoRecebimento.frxRestantePgto.variables['vNomeEmpresa'] := QuotedStr(TGlobal.GetInstance.EmpFantasia);
            DMBorderoRecebimento.frxRestantePgto.variables['vNumeroDcto'] := QuotedStr(ObjRecebimento.RecDocumento);
            DMBorderoRecebimento.frxRestantePgto.variables['vDataDcto'] := QuotedStr(FormatDateTime('DD/MM/YYYY', getNow) + ' ' + FormatDateTime('HH:MM;SS', getNow));
            DMBorderoRecebimento.frxRestantePgto.variables['vNomeCliente'] := QuotedStr(IntToStr(objRepresentada.RepId) + ' - ' + objRepresentada.RepRSocialNome);
            DMBorderoRecebimento.frxRestantePgto.variables['vEnderecoCliente'] := QuotedStr(objRepresentada.RepEndereco + ' ' + objRepresentada.RepNumero);
            DMBorderoRecebimento.frxRestantePgto.variables['vBairroCliente'] := QuotedStr(objRepresentada.RepBairro + ' - ' + objRepresentada.RepCidade.CidNome);
            DMBorderoRecebimento.frxRestantePgto.variables['vEstadoCliente'] := QuotedStr(objRepresentada.RepCidade.CidUF + ' - ' + objRepresentada.RepCidade.CidCep + ' - TEL: ' + objRepresentada.RepTelefone);
            DMBorderoRecebimento.frxRestantePgto.variables['vCnpjCpf'] := QuotedStr(objRepresentada.RepCnpjCpf);
            DMBorderoRecebimento.frxRestantePgto.variables['vIECI'] := QuotedStr(objRepresentada.RepIeRg);
            DMBorderoRecebimento.frxRestantePgto.variables['vVctoDcto'] := QuotedStr(FormatDateTime('DD/MM/YYYY', ObjRecebimento.RecDtVencimento));
            DMBorderoRecebimento.frxRestantePgto.variables['vValorDcto'] := QuotedStr(FormatCurr('#,##0.00', ObjRecebimento.RecValor));

            // Mostrar opção para escolher a impressora
            if (DMBorderoRecebimento.fdqryBORDERO_RECEBIMENTO_CONFIGBRC_MOSTRAR_IMPRESSORA.AsString = 'N') then
              DMBorderoRecebimento.frxRestantePgto.PrintOptions.ShowDialog := False
            else
              DMBorderoRecebimento.frxRestantePgto.PrintOptions.ShowDialog := True;

            // Mostrar Preview
            if (DMBorderoRecebimento.fdqryBORDERO_RECEBIMENTO_CONFIGBRC_MOSTRAR_PREVIEW.AsString = 'N') then
            begin
              DMBorderoRecebimento.frxRestantePgto.PrepareReport();
              DMBorderoRecebimento.frxRestantePgto.Print;
            end
            else
              DMBorderoRecebimento.frxRestantePgto.ShowReport();

            FreeAndNil(objRepresentada);
          end;

        finally
          FreeAndNil(ObjRecebimento);
        end;
      end;
    end
    else
    begin
//      //Mudo o vencimento para dar certo o juros
//      DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEM.Refresh;
//      DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEM.First;
//      while not(DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEM.Eof) do
//      begin
//        if not(DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEMREC_TIPO.AsString = 'CR') then
//        begin
//          if ((DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEMREC_STATUS.AsString = 'PB') and
//             (UClassBorderoRecebimento.RetornarValorAberto(DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEMBRI_RECEBIMENTO.AsInteger) > 0))
//          then
//          begin
//            UClassBorderoRecebimento.AtualizarVencimentoRecebimento(DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEMBRI_RECEBIMENTO.AsInteger,
//                                                                    (getNow + DMBorderoRecebimento.fdqryBORDERO_RECEBIMENTO_CONFIGBRC_VENCIMENTO.AsInteger));
//          end;
//        end;
//        DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEM.Next;
//      end;
    end;
  except
    on E: Exception do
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
      if (DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEMBRI_VALOR_RECEBIDO.
        AsCurrency > 0) and
        (DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEMBRI_VALOR_JUROS.
        AsCurrency > 0) then
        UClassRecebimento.AtualizarJurosRecebimento('CN',
          DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEMBRI_RECEBIMENTO.
          AsInteger,
          DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEMBRI_VALOR_JUROS.
          AsCurrency, DMBorderoRecebimento.fdtrnsBorderoRecebimento);

      DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEM.Next;
    end;

  except
    on E: Exception do
    begin
      raise Exception.Create('Erro Atualiza Juros Recebimentos' + E.Message);
    end;
  end;
end;

procedure AtualizarBorderoRecebimentoItem(valor_recebido: Real;
  empresa, bordero_recebimento, sequencial: Integer);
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
    Query.SQL.Add
      ('set tb_bordero_recebimento_item.bri_valor_recebido = :bri_valor_recebido ');
    Query.SQL.Add
      ('where (tb_bordero_recebimento_item.bri_empresa = :bri_empresa) and ');
    Query.SQL.Add
      ('      (tb_bordero_recebimento_item.bri_bordero_recebimento = :bri_bordero_recebimento) and ');
    Query.SQL.Add
      ('      (tb_bordero_recebimento_item.bri_sequencial = :bri_sequencial) ');
    Query.ParamByName('bri_valor_recebido').AsFloat := valor_recebido;
    Query.ParamByName('bri_empresa').AsInteger := empresa;
    Query.ParamByName('bri_bordero_recebimento').AsInteger :=
      bordero_recebimento;
    Query.ParamByName('bri_sequencial').AsInteger := sequencial;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure FiltrarQueryBorderoRecebimento(pBordero, pID, pDocumentoRec,
  pNumeroCheque, pStatus: string; pDataInicial, pDataFinal: TDate);
var
  SqlPadrao: String;
begin
  DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.Close;
  DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Clear;
  DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add('select                                                                           ');
  DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add('   tb_bordero_recebimento.bdr_empresa,                                           ');
  DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add('   tb_bordero_recebimento.bdr_id,                                                ');
  DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add('   tb_bordero_recebimento.bdr_fechamento,                                        ');
  DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add('   tb_bordero_recebimento.bdr_cliente,                                           ');
  DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add('   tb_bordero_recebimento.bdr_dt_lancamento,                                     ');
  DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add('   tb_bordero_recebimento.bdr_dt_emissao,                                        ');
  DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add('   tb_bordero_recebimento.bdr_quantidade_cheque,                                 ');
  DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add('   tb_bordero_recebimento.bdr_valor_cheque,                                      ');
  DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add('   tb_bordero_recebimento.bdr_quantidade_recebimento,                            ');
  DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add('   tb_bordero_recebimento.bdr_valor_recebimento,                                 ');
  DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add('   tb_bordero_recebimento.bdr_quantidade_credito,                                ');
  DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add('   tb_bordero_recebimento.bdr_valor_credito,                                     ');
  DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add('   tb_bordero_recebimento.bdr_quantidade_juros,                                  ');
  DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add('   tb_bordero_recebimento.bdr_valor_juros,                                       ');
  DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add('   tb_bordero_recebimento.bdr_valor_mov_bancaria,                                ');
  DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add('   tb_bordero_recebimento.bdr_valor_recebido_dinheiro,                           ');
  DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add('   tb_bordero_recebimento.bdr_valor_recebido_cartao,                             ');
  DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add('   tb_bordero_recebimento.bdr_valor_recebido_total,                              ');
  DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add('   tb_bordero_recebimento.bdr_valor_total_receber,                               ');
  DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add('   tb_bordero_recebimento.bdr_usuario,                                           ');
  DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add('   tb_bordero_recebimento.bdr_status,                                            ');
  DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add('   tb_representada.rep_rsocial_nome as cli_rsocial_nome,                         ');
  DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add('    coalesce((select                                                             ');
  DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add('                  sum(tb_conta_bancaria_mov.cbcm_valor) as cbcm_valor            ');
  DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add('             from tb_conta_bancaria_mov                                          ');
  DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add('             where                                                               ');
  DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add('                 (tb_conta_bancaria_mov.cbcm_empresa = ' +  IntToStr(TGlobal.GetInstance.EmpId) + ' )');
  DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add('               and                                                               ');
  DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add('                 (tb_conta_bancaria_mov.cbcm_origem = ''BD.REC'')                ');
  DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add('               and                                                               ');
  DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add('                 (tb_conta_bancaria_mov.cbcm_tipo_operacao = ''P'')              ');
  DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add('               and                                                               ');
  DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add('                (tb_conta_bancaria_mov.cbcm_id_origem = tb_bordero_recebimento.bdr_id)), 0) as bdr_valor_pix, ');
  DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add('    coalesce((select                                                             ');
  DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add('                  sum(tb_conta_bancaria_mov.cbcm_valor) as cbcm_valor            ');
  DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add('              from tb_conta_bancaria_mov                                         ');
  DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add('              where                                                              ');
  DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add('                  (tb_conta_bancaria_mov.cbcm_empresa = ' +  IntToStr(TGlobal.GetInstance.EmpId) + ' )');
  DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add('                and                                                              ');
  DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add('                  (tb_conta_bancaria_mov.cbcm_origem = ''BD.REC'')               ');
  DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add('                and                                                              ');
  DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add('                  (tb_conta_bancaria_mov.cbcm_tipo_operacao <> ''P'')            ');
  DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add('                and                                                              ');
  DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add('                  (tb_conta_bancaria_mov.cbcm_id_origem = tb_bordero_recebimento.bdr_id)), 0) as bdr_valor_ted ');
  DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add('from tb_bordero_recebimento                                                      ');
  DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add('  left outer join tb_representada on (tb_bordero_recebimento.bdr_empresa = tb_representada.rep_empresa) and (tb_bordero_recebimento.bdr_cliente = tb_representada.rep_id) ');
  DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add(' where ( tb_bordero_recebimento.bdr_empresa = ' +  IntToStr(TGlobal.GetInstance.EmpId) + ' )');

  if (pBordero <> EmptyStr) then
    DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add
      (' and ( tb_bordero_recebimento.bdr_id = ' + pBordero + ')');

  if (pID <> EmptyStr) then
    DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add
      (' and ( tb_bordero_recebimento.bdr_cliente = ' + pID + ')');

  if (pStatus <> EmptyStr) then
    DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add
      (' and ( tb_bordero_recebimento.bdr_status = ''' + pStatus + ''')');

  if ((pDataInicial > 0) and (pDataFinal >= pDataInicial)) then
    DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add
      (' and ( tb_bordero_recebimento.bdr_dt_emissao between ' +
      TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' +
      TGlobal.GetInstance.DataSQL(pDataFinal) + ')');

  if (pDocumentoRec <> EmptyStr) then
  begin
    DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add
      (' and (tb_bordero_recebimento.bdr_id in (select distinct(tb_bordero_recebimento_item.bri_bordero_recebimento) ');
    DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add
      (' from tb_bordero_recebimento_item ');
    DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add
      (' left outer join tb_recebimento on');
    DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add
      ('  (tb_bordero_recebimento_item.bri_recebimento = tb_recebimento.rec_id) ');
    DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add
      ('  and (tb_bordero_recebimento_item.bri_empresa = tb_recebimento.rec_empresa) ');
    DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add
      (' where (tb_recebimento.rec_empresa = ' +
      IntToStr(TGlobal.GetInstance.EmpId) + ') ');
    DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add
      (' and (tb_recebimento.rec_documento = ''' + pDocumentoRec + '''))) ');
  end;

  if (pNumeroCheque <> EmptyStr) then
  begin
    DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add
      (' and( tb_bordero_recebimento.bdr_id in( select distinct (tb_cheque_recebido.chr_id_origem) ');
    DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add
      ('                                         from tb_cheque_recebido');
    DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add
      ('                                       where (tb_cheque_recebido.chr_empresa = '
      + IntToStr(TGlobal.GetInstance.EmpId) + ' )');
    DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add
      ('                                       and (tb_cheque_recebido.chr_numero_cheque = '
      + pNumeroCheque + ' )');
    DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add
      ('                                          and (tb_cheque_recebido.chr_origem = ''BD.REC'' ))) ');
  end;

  DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Add
    (' order by tb_bordero_recebimento.bdr_id desc');
  DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.Open();
end;

// movimentação de Caixa
procedure LancarMovimentacaoCaixa();
var
  registro: TBookmark;
  procedure MovimentarCaixa(pMoeda: string; pValor: Currency);
  var
    ObjMovCaixa: TMovimentoCaixa;
    vDescMoeda: string;
    vPlanoRec: Integer;
  begin
    vPlanoRec := 0;
    if (pMoeda = 'DN') then
    begin
      vDescMoeda := 'DINHEIRO';
      if (DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_REC_PLANO_CONTAS_DINHEIRO.AsInteger > 0) then
        vPlanoRec := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_REC_PLANO_CONTAS_DINHEIRO.AsInteger;
    end
    else
    if (pMoeda = 'CC') then
    begin
      vDescMoeda := 'CARTAO';
      if (DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_REC_PLANO_CONTAS_CARTAO.AsInteger > 0) then
        vPlanoRec := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_REC_PLANO_CONTAS_CARTAO.AsInteger;
    end
    else
    if (pMoeda = 'TB') then
    begin
      vDescMoeda := 'TRANS.BANC.';
      if (DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_REC_PLANO_CONTAS_TRANSF.AsInteger > 0) then
        vPlanoRec := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_REC_PLANO_CONTAS_TRANSF.AsInteger;
    end
    else
    if (pMoeda = 'CH') then
    begin
      vDescMoeda := 'CHEQUE:  ' + DMBorderoRecebimento.fdqryLISTA_CHEQUE_RECEBIDOCHR_NUMERO_CHEQUE.AsString;
      if (DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_REC_PLANO_CONTAS_CHEQUE.AsInteger > 0) then
        vPlanoRec := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_REC_PLANO_CONTAS_CHEQUE.AsInteger;
    end;

    if (DMBorderoRecebimento.fdqryBORDERO_RECEBIMENTO_CONFIGBRC_LOCAL_PLANO_CONTAS.AsString = 'C') then
      vPlanoRec := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CONTA.AsInteger;

    ObjMovCaixa := TMovimentoCaixa.Create;
    try
      // Alimentar Objeto para passar por parametro
      ObjMovCaixa.MovCaixa := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CAIXA.AsInteger;
      ObjMovCaixa.MovDebitoCredito := 'C';
      ObjMovCaixa.MovDtEmissao := getDate;
      ObjMovCaixa.MovValor := pValor;
      ObjMovCaixa.MovCompensado := 'S';
      ObjMovCaixa.MovStatus := 'P';
      ObjMovCaixa.MovDtCompensado := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_DT_EMISSAO.AsDateTime;
      ObjMovCaixa.MovDtAgendado := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_DT_EMISSAO.AsDateTime;
      ObjMovCaixa.MovUsuario := TGlobal.GetInstance.UsuId;
      ObjMovCaixa.MovDtLancamento := getNow;
      ObjMovCaixa.MovHistorico := 'CREDITO REF ' + vDescMoeda + ' BD.REC: ' +  DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsString;
      ObjMovCaixa.MovObservacao := EmptyStr;
      ObjMovCaixa.MovOrigem := 'BD.REC';
      ObjMovCaixa.MovEspecieMoeda := pMoeda;
      ObjMovCaixa.MovIdOrigem := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsInteger;
      ObjMovCaixa.MovCliente := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CLIENTE.AsInteger;
      ObjMovCaixa.MovPlanoConta := vPlanoRec;

      // Lançar movimentação conta bancária
      UClassMovimentoCaixa.IncluirMovimentacaoCaixa(ObjMovCaixa, DMBorderoRecebimento.fdtrnsBorderoRecebimento);
    finally
      FreeAndNil(ObjMovCaixa);
    end;
  end;

begin
  // Dinheiro
  if (DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_RECEBIDO_DINHEIRO.AsCurrency > 0) then
    MovimentarCaixa('DN', DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_RECEBIDO_DINHEIRO.AsCurrency);

  // Cartao
  if (DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_RECEBIDO_CARTAO.AsCurrency > 0) then
    MovimentarCaixa('CC', DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_RECEBIDO_CARTAO.AsCurrency);

  // Transferência Bancária
  if (DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_MOV_BANCARIA.AsCurrency > 0) then
    MovimentarCaixa('TB', DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_MOV_BANCARIA.AsCurrency);

  //quando da baixa em credito e o bordero fica zerado
  if ((DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_RECEBIDO_DINHEIRO.AsCurrency +
      DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_RECEBIDO_CARTAO.AsCurrency +
      DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_MOV_BANCARIA.AsCurrency +
      DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_CHEQUE.AsCurrency = 0) and
      (DMBorderoRecebimento.fdqryTB_BORDERO_RECFC_VALOR_CREDITO.AsCurrency > 0))
  then
  begin
    MovimentarCaixa('DN', DMBorderoRecebimento.fdqryTB_BORDERO_RECFC_TOTAL_RECEBIDO.AsCurrency);
    MovimentarCaixa('DN', (DMBorderoRecebimento.fdqryTB_BORDERO_RECFC_VALOR_CREDITO.AsCurrency * -1));
  end;
end;

// Movimentação Plano de Contas
procedure LancarMovimentacaoPlanoContas();
var
  registro: TBookmark;
  objCaixa: TCaixa;
  procedure MovimentarConta(pHistorico: String;
    pContaDebito, pContaCredito: Integer; pValor: Currency);
  var
    ObjMovConta: TMovimentoConta;
    vDescMoeda: string;
  begin
    ObjMovConta := TMovimentoConta.Create;
    try
      // Alimentar Objeto para passar por parametro
      ObjMovConta.MovContaDebito := pContaDebito;
      ObjMovConta.MovContaCredito := pContaCredito;
      ObjMovConta.MovStatus := 'P';
      ObjMovConta.MovDtEmissao :=
        DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_DT_EMISSAO.AsDateTime;
      ObjMovConta.MovDtCompensado :=
        DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_DT_EMISSAO.AsDateTime;
      ObjMovConta.MovDtAgendado :=
        DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_DT_EMISSAO.AsDateTime;
      ObjMovConta.MovDtLancamento := getNow;
      ObjMovConta.MovValor := pValor;
      ObjMovConta.MovCompensado := 'S';
      ObjMovConta.MovUsuario := TGlobal.GetInstance.UsuId;
      ObjMovConta.MovHistorico := 'MOVIMENTO REF ' + pHistorico + ' BD.REC: ' +
        DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsString;
      ObjMovConta.MovObservacao := EmptyStr;
      ObjMovConta.MovOrigem := 'BD.REC';
      ObjMovConta.MovIdOrigem :=
        DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsInteger;

      UClassMovimentoConta.IncluirMovimentacaoConta(ObjMovConta,
        DMBorderoRecebimento.fdtrnsBorderoRecebimento)
    finally
      FreeAndNil(ObjMovConta);
    end;
  end;

begin
  // Dinheiro
  objCaixa := UClassCaixa.RetornaDadosCaixa
    (DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CAIXA.AsInteger);
  try
    if (objCaixa.PCaxContaAtivo > 0) and
      (DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_RECEBIDO_DINHEIRO.
      AsCurrency > 0) then
      MovimentarConta('DINHEIRO', objCaixa.PCaxContaAtivo,
        DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CONTA.AsInteger,
        DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_RECEBIDO_DINHEIRO.
        AsCurrency);

    // Mora Juros
    if (TGlobal.GetInstance.EmpcContaMoraJuros > 0) and
      ((DMBorderoRecebimento.fdqryTB_BORDERO_RECFC_VALOR_JUROS_REC.AsCurrency +
      DMBorderoRecebimento.fdqryTB_BORDERO_RECFC_VALOR_MULTA_REC.AsCurrency) > 0)
    then
      MovimentarConta('JUROS REC',
        DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CONTA.AsInteger,
        TGlobal.GetInstance.EmpcContaMoraJuros,
        (DMBorderoRecebimento.fdqryTB_BORDERO_RECFC_VALOR_JUROS_REC.AsCurrency +
        DMBorderoRecebimento.fdqryTB_BORDERO_RECFC_VALOR_MULTA_REC.AsCurrency));

    // Credito Baixados
    if (DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_CREDITO.AsCurrency >
      0) and (TGlobal.GetInstance.EmpcContaCreditoCli > 0) then
      MovimentarConta('BX CREDITO', TGlobal.GetInstance.EmpcContaCreditoCli,
        DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CONTA.AsInteger,
        DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_CREDITO.AsCurrency);

    // Credito ou diferença
    if (DMBorderoRecebimento.fdqryTB_BORDERO_RECFC_TOTAL_DIFERENCA.
      AsCurrency > 0) then
    begin
      if (DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_GERA_CREDITO.AsString =
        'S') and (TGlobal.GetInstance.EmpcContaCreditoCli > 0) then
        MovimentarConta('CREDITO',
          DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CONTA.AsInteger,
          TGlobal.GetInstance.EmpcContaCreditoCli,
          DMBorderoRecebimento.fdqryTB_BORDERO_RECFC_TOTAL_DIFERENCA.AsCurrency)
      else if (DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_GERA_CREDITO.AsString
        <> 'S') and (TGlobal.GetInstance.EmpcContaDescRec > 0) then
        MovimentarConta('CREDITO NAO GERADO',
          DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CONTA.AsInteger,
          TGlobal.GetInstance.EmpcContaDescRec,
          DMBorderoRecebimento.fdqryTB_BORDERO_RECFC_TOTAL_DIFERENCA.AsCurrency)
    end;

    // Descontos Concedidos
    if (TGlobal.GetInstance.EmpcContaDescConcedido > 0) and
      (DMBorderoRecebimento.fdqryTB_BORDERO_RECFC_VALOR_DESCONTO_CONCEDIDO.
      AsCurrency > 0) then
      MovimentarConta('DESCONTO CONCEDIDO',
        TGlobal.GetInstance.EmpcContaDescConcedido,
        DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CONTA.AsInteger,
        DMBorderoRecebimento.fdqryTB_BORDERO_RECFC_VALOR_DESCONTO_CONCEDIDO.
        AsCurrency);

  finally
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

procedure IncluirBorderoRecebimentoItem(pRecebimento: Integer; pValor, pValorMulta, pValorJuros: Currency);
var
  Query: TFDQuery;
begin
  // Incluir Recebimento no Borderô
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DmBase.fdconBase;
    Query.Transaction := DMBorderoRecebimento.fdtrnsBorderoRecebimento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('insert into tb_bordero_recebimento_item (bri_empresa, bri_bordero_recebimento, bri_sequencial, bri_recebimento,                                               ');
    Query.SQL.Add('                                         bri_valor_aberto, bri_valor_recebido, bri_valor_juros, bri_valor_multa)                       ');
    Query.SQL.Add('values (:bri_empresa, :bri_bordero_recebimento, :bri_sequencial, :bri_recebimento,                                                    ');
    Query.SQL.Add('        :bri_valor_aberto, :bri_valor_recebido, :bri_valor_juros, :bri_valor_multa)                                                                           ');
    Query.ParamByName('bri_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('bri_bordero_recebimento').AsInteger := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsInteger;
    Query.ParamByName('bri_sequencial').AsInteger := SequencialBorderoRecebimentoItem(DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsInteger);
    Query.ParamByName('bri_recebimento').AsInteger := pRecebimento;
    //Query.ParamByName('bri_valor_recebimento').AsFloat := pValor;
    Query.ParamByName('bri_valor_aberto').AsFloat := pValor;
    Query.ParamByName('bri_valor_juros').AsFloat := pValorJuros;
    Query.ParamByName('bri_valor_multa').AsFloat := pValorMulta;
    Query.ParamByName('bri_valor_recebido').AsFloat := 0;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;

//  // Incluir Recebimento no Borderô
//  Query := TFDQuery.Create(nil);
//  try
//    Query.Connection := DMBase.fdconBase;
//    Query.Transaction := DMBorderoRecebimento.fdtrnsBorderoRecebimento;
//
//    DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.First;
//
//    while (not(DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.Eof)) do
//    begin
//      if (Trim(DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSREC_SELECIONADO.
//        AsString) = 'S') then
//      begin
//        Query.Close;
//        Query.SQL.Clear;
//        Query.SQL.Add('insert into tb_bordero_recebimento_item (bri_empresa, bri_bordero_recebimento, bri_sequencial, bri_recebimento, ');
//        Query.SQL.Add('                                         bri_valor_aberto, bri_valor_recebido, bri_valor_juros, bri_valor_multa)                                  ');
//        Query.SQL.Add('values (:bri_empresa, :bri_bordero_recebimento, :bri_sequencial, :bri_recebimento, :bri_valor_aberto,           ');
//        Query.SQL.Add('        :bri_valor_recebido, :bri_valor_juros, :bri_valor_multa)                                                                                    ');
//        Query.ParamByName('bri_empresa').AsInteger := TGlobal.GetInstance.EmpId;
//        Query.ParamByName('bri_bordero_recebimento').AsInteger := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsInteger;
//        Query.ParamByName('bri_sequencial').AsInteger := SequencialBorderoRecebimentoItem(DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsInteger);
//        Query.ParamByName('bri_recebimento').AsInteger := pRecebimento; //DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSREC_ID.AsInteger;
//        Query.ParamByName('bri_valor_aberto').AsFloat := pValor; //DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSVALOR_ABERTO.AsFloat;
//        Query.ParamByName('bri_valor_recebimento').AsFloat := pValor;
//        if (DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSREC_COBRAR_JUROS.AsString = 'S') then
//        begin
//          Query.ParamByName('bri_valor_juros').AsFloat := DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSJUROS_ABERTO.AsFloat;
//          Query.ParamByName('bri_valor_multa').AsFloat := TGlobal.GetInstance.iif(DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSDIAS_ATRASO.AsInteger > 0, DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSREC_VALOR_MULTA.AsFloat, 0);
//        end
//        else
//        begin
//          Query.ParamByName('bri_valor_juros').AsFloat := 0;
//          Query.ParamByName('bri_valor_multa').AsFloat := 0;
//        end;
//        Query.ParamByName('bri_valor_recebido').AsFloat := 0;
//        Query.ExecSQL;
//        if (DMBorderoRecebimento.fdtrnsBorderoRecebimento.Active) then
//          DMBorderoRecebimento.fdtrnsBorderoRecebimento.CommitRetaining;
//      end;
//      DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.Next
//    end;
//    Query.Close;
//  finally
//    FreeAndNil(Query);
//  end;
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

procedure ExcluirBorderoRecebimentoItem(pBorderoRecebimento: Integer);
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
    Query.SQL.Add('       (BRI_BORDERO_RECEBIMENTO = :BRI_BORDERO_RECEBIMENTO)  ');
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
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.ParamByName('bri_bordero_recebimento').AsInteger := pAbertura.pInteger01;
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.ParamByName('rec_representada').AsInteger := pAbertura.pInteger02;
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
  if not(DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.Active) then
    Exit;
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
    if (registro <> nil) and (DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.RecordCount > 0) then
    begin
      DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.GotoBookmark(registro);
      DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.FreeBookmark(registro);
    end;
    DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.EnableControls;
  end;
end;

procedure FiltrarQuerySelecionarRecebimentos(pBorderoRecebimento,
  pID: Integer; pDataVenctoInicial, pDataVenctoFinal: TDate);
var
  SqlPadrao: String;
begin
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql
    (DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS);
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Clear;
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add(SqlPadrao);
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add(' where  (tb_recebimento.rec_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ') ');

  if (pID > 0) then
    DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add('    and (tb_recebimento.rec_representada = ' + IntToStr(pID) + ') ');

  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add('    and (tb_recebimento.rec_aberto = ''S'')                                        ');
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add('    and ((tb_recebimento.rec_status <> ''PC'') and (tb_recebimento.rec_status <> ''BL'') and (tb_recebimento.rec_status <> ''BX'')) ');

  if (pDataVenctoFinal >= pDataVenctoInicial) and (pDataVenctoFinal > 0) then
    DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add(' and ( tb_recebimento.rec_dt_vencimento between ' + TGlobal.GetInstance.DataSQL(pDataVenctoInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataVenctoFinal) + ')');

  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add('    and(                                                                           ');
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add('         not exists                                                                ');
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add('            (select '''' from tb_bordero_recebimento_item                            ');
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add('             where (tb_bordero_recebimento_item.bri_empresa = ' +  IntToStr(TGlobal.GetInstance.EmpId) + ') and                ');
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add('                   (tb_bordero_recebimento_item.bri_bordero_recebimento = ' + IntToStr(pBorderoRecebimento) + ') and      ');
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add('                   (tb_bordero_recebimento_item.bri_recebimento = tb_recebimento.rec_id))                    ');
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add('         )                                                                                                    ');

  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Add('   order by tb_recebimento.rec_dt_vencimento  ');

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
      UClassChequeRecebido.ExcluirChequeRecebidoItem
        (DMBorderoRecebimento.fdqryLISTA_CHEQUE_RECEBIDOCHR_ID.AsInteger,
        DMBorderoRecebimento.fdtrnsBorderoRecebimento);
      // Excluir Movimentação Caixa
      UClassMovimentoCaixa.ExcluirMovimentacaoCaixa('CHQ.REC', DMBorderoRecebimento.fdqryLISTA_CHEQUE_RECEBIDOCHR_ID.AsInteger, DMBorderoRecebimento.fdtrnsBorderoRecebimento);
      // Excluir Movimentação Plano Contas
      UClassMovimentoConta.ExcluirMovimentacaoConta('CHQ.REC', DMBorderoRecebimento.fdqryLISTA_CHEQUE_RECEBIDOCHR_ID.AsInteger, DMBorderoRecebimento.fdtrnsBorderoRecebimento);
      DMBorderoRecebimento.fdqryLISTA_CHEQUE_RECEBIDO.Delete;
    end;
  finally
    if (registro <> nil) and  (DMBorderoRecebimento.fdqryLISTA_CHEQUE_RECEBIDO.RecordCount > 0) then
    begin
      DMBorderoRecebimento.fdqryLISTA_CHEQUE_RECEBIDO.GotoBookmark(registro);
      DMBorderoRecebimento.fdqryLISTA_CHEQUE_RECEBIDO.FreeBookmark(registro);
    end;
    DMBorderoRecebimento.fdqryLISTA_CHEQUE_RECEBIDO.EnableControls;
  end;
end;

// Transferência
procedure AbrirQueryMovBancaria(pAbertura: TParametro);
begin
  DMBorderoRecebimento.fdqryLISTA_CONTA_BANCARIA_MOV.Close;
  DMBorderoRecebimento.fdqryLISTA_CONTA_BANCARIA_MOV.ParamByName('cbcm_empresa')
    .AsInteger := TGlobal.GetInstance.EmpId;
  DMBorderoRecebimento.fdqryLISTA_CONTA_BANCARIA_MOV.ParamByName
    ('cbcm_id_origem').AsInteger := pAbertura.pInteger01;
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
  UClassRecebimento.ExcluirRecebimentosGerados('BD.REC', DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsInteger, DMBorderoRecebimento.fdtrnsBorderoRecebimento);
  UClassMovimentoCaixa.CancelarMovimentacaoCaixa('BD.REC', DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsInteger, DMBorderoRecebimento.fdtrnsBorderoRecebimento);
  UClassMovimentoConta.CancelarMovimentacaoConta('BD.REC', DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsInteger,
    DMBorderoRecebimento.fdtrnsBorderoRecebimento);
  // CancelarRecebimentoSelecionado();
  // UClassRecebimento.CancelarRecebimentoCriado('BD.REC', DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsInteger, DMBorderoRecebimento.fdtrnsBorderoRecebimento);

  // Coloca Query em Edição e muda Status para CANCELADO
  if not(DMBorderoRecebimento.fdqryTB_BORDERO_REC.State in [dsInsert, dsEdit]) then
    DMBorderoRecebimento.fdqryTB_BORDERO_REC.Edit;
  DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_STATUS.AsString := 'CN';
  DMBorderoRecebimento.fdqryTB_BORDERO_REC.Post;

//  if (DMBorderoRecebimento.fdqryBORDERO_RECEBIMENTO_CONFIGBRC_TIPO_RECEBIMENTO.AsString = 'N') then
//  begin
//    //Mudo o vencimento para dar certo o juros
//    DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEM.Refresh;
//    DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEM.First;
//    while not(DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEM.Eof) do
//    begin
//      if not(DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEMREC_TIPO.AsString = 'CR') then
//      begin
//        if ((DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEMREC_STATUS.AsString = 'AB') and
//           (DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEMREC_VENC_ORIGINAL.AsDateTime <>
//            DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEMREC_DT_VENCIMENTO.AsDateTime))
//        then
//        begin
//          UClassBorderoRecebimento.AtualizarVencimentoRecebimento(DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEMBRI_RECEBIMENTO.AsInteger,
//                                                                  DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEMREC_VENC_ORIGINAL.AsDateTime);
//        end;
//      end;
//      DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEM.Next;
//    end;
//  end;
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
        objChequeRecebidoItem.ChriChequeRecebido := DMBorderoRecebimento.fdqryLISTA_CHEQUE_RECEBIDOCHR_ID.AsInteger;
        objChequeRecebidoItem.ChriAcao := 'CN';
        objChequeRecebidoItem.ChriDtAcao := getDate;
        objChequeRecebidoItem.ChriHistorico := 'CANCELAMENTO CHEQUE RECEBIDO PELO BORDERÔ DE RECEBIMENTO NÚMERO: ' + DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsString;
        objChequeRecebidoItem.ChriDtLancamento := getNow();
        objChequeRecebidoItem.ChriOrigemMovimento := 'BD.REC';
        objChequeRecebidoItem.ChriOrigemNumero := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsInteger;
        objChequeRecebidoItem.ChriUsuario := TGlobal.GetInstance.UsuId;
        // Incluir Movimentação para o Cheque
        UClassChequeRecebido.IncluirMovimentacaoChequeRecebidoItem
          (objChequeRecebidoItem,
          DMBorderoRecebimento.fdtrnsBorderoRecebimento);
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
      pAberturaMovBancaria.pInteger01 :=
        DMBorderoRecebimento.fdqryLISTA_CONTA_BANCARIA_MOVCBCM_ID.AsInteger;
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
      pAberturaMovBancaria.pInteger01 :=
        DMBorderoRecebimento.fdqryLISTA_CONTA_BANCARIA_MOVCBCM_ID.AsInteger;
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
    if (DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEMREC_TIPO.AsString = 'CR')
    then
    begin
      // (1) - Inseri registro de cancelamento de recebimento no tb_recebimento_item
      ObjRecebimentoItem := TRecebimentoItem.Create;
      try
        // Alimentar Objeto para passar por parametro
        ObjRecebimentoItem.RitRecebimento :=
          DMBorderoRecebimento.
          fdqryLISTA_BORDERO_REC_ITEMBRI_RECEBIMENTO.AsInteger;
        ObjRecebimentoItem.RitAcao := 'CN';
        ObjRecebimentoItem.RitDtAcao := getDate;
        ObjRecebimentoItem.RitDtLancamento := getNow();
        ObjRecebimentoItem.RitValor :=
          DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEMBRI_VALOR_RECEBIDO.
          AsCurrency;
        ObjRecebimentoItem.RitHistorico := 'CANCELADO PELO BORDERÔ NR: ' +
          DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsString;
        ObjRecebimentoItem.RitOrigemMovimento := 'BD.REC';
        ObjRecebimentoItem.RitOrigemNumero :=
          DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsInteger;
        ObjRecebimentoItem.RitUsuario := TGlobal.GetInstance.UsuId;
        // Lançar Baixa no Recebimento
        UClassRecebimento.LancarBaixaRecebimento(ObjRecebimentoItem,
          DMBorderoRecebimento.fdtrnsBorderoRecebimento);
      finally
        FreeAndNil(ObjRecebimentoItem);
      end;
    end;
    DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEM.Next;
  end;
  // CANCELAR AS BAIXAS DOS RECEBIMENTOS SELECIONADOS
  if (DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEM.RecordCount > 0) then
  begin
    i := 0;
    if (DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_CREDITO.AsCurrency > 0)
    then
    begin
      SetLength(vObjTipoMoeda, i + 1);
      vObjTipoMoeda[i].EspMoeda := 'CR';
      vObjTipoMoeda[i].EspValor :=
        DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_CREDITO.AsCurrency;
      i := i + 1;
    end;
    if (DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_CHEQUE.AsCurrency > 0)
    then
    begin
      SetLength(vObjTipoMoeda, i + 1);
      vObjTipoMoeda[i].EspMoeda := 'CH';
      vObjTipoMoeda[i].EspValor :=
        DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_CHEQUE.AsCurrency;
      i := i + 1;
    end;
    if (DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_RECEBIDO_CARTAO.
      AsCurrency > 0) then
    begin
      SetLength(vObjTipoMoeda, i + 1);
      vObjTipoMoeda[i].EspMoeda := 'CC';
      vObjTipoMoeda[i].EspValor :=
        DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_RECEBIDO_CARTAO.
        AsCurrency;
      i := i + 1;
    end;
    if (DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_RECEBIDO_DINHEIRO.
      AsCurrency > 0) then
    begin
      SetLength(vObjTipoMoeda, i + 1);
      vObjTipoMoeda[i].EspMoeda := 'DN';
      vObjTipoMoeda[i].EspValor :=
        DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_RECEBIDO_DINHEIRO.
        AsCurrency;
      i := i + 1;
    end;
    DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEM.First;
    while not(DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEM.Eof) do
    begin
      if (DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEMBRI_VALOR_RECEBIDO.
        AsCurrency <= 0) then
      begin
        DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEM.Next;
        Continue;
      end;
      // Baixar primeiro Creditos
      if (DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEMREC_TIPO.AsString <>
        'CR') then
      begin
        ValorControleMoeda := 0;
        for j := Low(vObjTipoMoeda) to High(vObjTipoMoeda) do
        begin
          if (vObjTipoMoeda[j].EspValor <= 0) or
            (ValorControleMoeda >=
            DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEMBRI_VALOR_RECEBIDO.
            AsCurrency) then
            Continue;

          if (vObjTipoMoeda[j].EspValor >
            DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEMBRI_VALOR_RECEBIDO.
            AsCurrency - ValorControleMoeda) then
            ValorRecebidoMoeda :=
              DMBorderoRecebimento.
              fdqryLISTA_BORDERO_REC_ITEMBRI_VALOR_RECEBIDO.AsCurrency -
              ValorControleMoeda
          else
            ValorRecebidoMoeda := vObjTipoMoeda[j].EspValor;

          vObjTipoMoeda[j].EspValor := vObjTipoMoeda[j].EspValor -
            ValorRecebidoMoeda;
          ValorControleMoeda := ValorControleMoeda + ValorRecebidoMoeda;

          // (1) - Inseri registro de cancelamento de recebimento no tb_recebimento_item
          ObjRecebimentoItem := TRecebimentoItem.Create;
          try
            // Alimentar Objeto para passar por parametro
            ObjRecebimentoItem.RitRecebimento :=
              DMBorderoRecebimento.
              fdqryLISTA_BORDERO_REC_ITEMBRI_RECEBIMENTO.AsInteger;
            ObjRecebimentoItem.RitAcao := 'CN';
            ObjRecebimentoItem.RitDtAcao := getDate;
            ObjRecebimentoItem.RitDtLancamento := getNow();
            ObjRecebimentoItem.RitValor := ValorRecebidoMoeda;
            ObjRecebimentoItem.RitHistorico := 'CANCELADO PELO BORDERÔ NR: ' +
              DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsString;
            ObjRecebimentoItem.RitOrigemMovimento := 'BD.REC';
            ObjRecebimentoItem.RitOrigemNumero :=
              DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsInteger;
            ObjRecebimentoItem.RitUsuario := TGlobal.GetInstance.UsuId;
            ObjRecebimentoItem.RitEspecieMoeda := vObjTipoMoeda[j].EspMoeda;
            // Lançar Baixa no Recebimento
            UClassRecebimento.LancarBaixaRecebimento(ObjRecebimentoItem,
              DMBorderoRecebimento.fdtrnsBorderoRecebimento);
          finally
            FreeAndNil(ObjRecebimentoItem);
          end;
        end;
      end;
      DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEM.Next;
    end;
  end;
end;

procedure ExcluiBaixaRecebimentosSelecionado(pOrigem: string;
  pOrigemNumero: Integer);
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

    Query.SQL.Add
      (' delete from tb_recebimento_item                                                  ');
    Query.SQL.Add
      (' where (tb_recebimento_item.rit_empresa = :rit_empresa) and                       ');
    Query.SQL.Add
      ('       (tb_recebimento_item.rit_origem_movimento = :rit_origem_movimento) and     ');
    Query.SQL.Add
      ('       (tb_recebimento_item.rit_origem_numero = :rit_origem_numero)               ');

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
                                                            DMBorderoRecebimento.fdtrnsBorderoRecebimento,
                                                            DMBorderoRecebimento.fdqryBORDERO_RECEBIMENTO_CONFIGBRC_TIPO_RECEBIMENTO.AsString);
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
      Query.ParamByName('rec_id').AsInteger :=
        DMBorderoRecebimento.
        fdqryLISTA_BORDERO_REC_ITEMBRI_RECEBIMENTO.AsInteger;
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
  if (DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_QUANTIDADE_CHEQUE.
    AsInteger > 0) then
  begin
    Query := TFDQuery.Create(nil);
    try
      Query.Connection := DMBase.fdconBase;
      Query.Transaction := DMBorderoRecebimento.fdtrnsBorderoRecebimento;
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add
        ('select count(*) as registros from tb_cheque_recebido_item ');
      Query.SQL.Add
        (' left outer join tb_cheque_recebido on (tb_cheque_recebido_item.chri_empresa = tb_cheque_recebido.chr_empresa) and (tb_cheque_recebido_item.chri_cheque_recebido = tb_cheque_recebido.chr_id) ');
      Query.SQL.Add('where ');
      Query.SQL.Add
        ('   (tb_cheque_recebido_item.chri_empresa = :chri_empresa) ');
      Query.SQL.Add
        ('   and (tb_cheque_recebido_item.chri_cheque_recebido = :chri_cheque_recebido) ');
      Query.SQL.Add('   and (tb_cheque_recebido.chr_status <> ''CN'' ) ');
      DMBorderoRecebimento.fdqryLISTA_CHEQUE_RECEBIDO.First;
      while not(DMBorderoRecebimento.fdqryLISTA_CHEQUE_RECEBIDO.Eof) do
      begin
        Query.Close;
        Query.ParamByName('chri_empresa').AsInteger :=
          TGlobal.GetInstance.EmpId;
        Query.ParamByName('chri_cheque_recebido').AsInteger :=
          DMBorderoRecebimento.fdqryLISTA_CHEQUE_RECEBIDOCHR_ID.AsInteger;
        Query.Open;
        if (Query.RecordCount > 0) then
          Registros := Query.FieldByName('registros').AsInteger;
        if (Registros > 1) then
        begin
          msg := 'Não podemos cancelar o Borderô, existe movimentação para o cheque: '
            + DMBorderoRecebimento.
            fdqryLISTA_CHEQUE_RECEBIDOCHR_NUMERO_CHEQUE.AsString;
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
    Query.SQL.Add
      ('  (tb_recebimento_item.rit_recebimento in  (select tb_recebimento.rec_id from tb_recebimento ');
    Query.SQL.Add('                                            where ');
    Query.SQL.Add
      ('                                              (tb_recebimento.rec_empresa = tb_recebimento_item.rit_empresa) and ');
    Query.SQL.Add
      ('                                              (tb_recebimento.rec_tipo = ''CR'') and ');
    Query.SQL.Add
      ('                                              (tb_recebimento.rec_origem = ''BD.REC'') and ');
    Query.SQL.Add
      ('                                              (tb_recebimento.rec_id_origem = :bordero) )) ');
    Query.SQL.Add('  and (tb_recebimento_item.rit_acao <> ''IN'')  ');
    Query.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('bordero').AsInteger :=
      DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsInteger;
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
    if not(ExisteMovimentacao) then
    begin
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add('select count(*) as registros from tb_recebimento_item ');
      Query.SQL.Add('where ');
      Query.SQL.Add('  (tb_recebimento_item.rit_empresa = :empresa) and ');
      Query.SQL.Add
        ('  (tb_recebimento_item.rit_recebimento in  (select tb_recebimento.rec_id from tb_recebimento ');
      Query.SQL.Add('                                            where ');
      Query.SQL.Add
        ('                                              (tb_recebimento.rec_empresa = tb_recebimento_item.rit_empresa) and ');
      Query.SQL.Add
        ('                                              (tb_recebimento.rec_tipo = ''JR'') and ');
      Query.SQL.Add
        ('                                              (tb_recebimento.rec_origem = ''BD.REC'') and ');
      Query.SQL.Add
        ('                                              (tb_recebimento.rec_id_origem = :bordero) )) ');
      Query.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
      Query.ParamByName('bordero').AsInteger :=
        DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsInteger;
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
    Query.SQL.Add
      ('     (tb_rec.rit_empresa = tb_recebimento_item.rit_empresa) and ');
    Query.SQL.Add
      ('     (tb_rec.rit_recebimento = tb_recebimento_item.rit_recebimento) ');
    Query.SQL.Add('   ) ultimo_sequencial ');
    Query.SQL.Add('from tb_recebimento_item ');
    Query.SQL.Add
      ('  left outer join tb_recebimento on (tb_recebimento_item.rit_empresa = tb_recebimento.rec_empresa) and (tb_recebimento_item.rit_recebimento = tb_recebimento.rec_id) ');
    Query.SQL.Add('where ');
    Query.SQL.Add('  (tb_recebimento_item.rit_empresa = :empresa) and ');
    Query.SQL.Add
      ('  (tb_recebimento_item.rit_origem_movimento = ''BD.REC'') and ');
    Query.SQL.Add
      ('  (tb_recebimento_item.rit_origem_numero = :origem_numero) ');
    Query.SQL.Add('  order by tb_recebimento_item.rit_sequencial desc');

    Query.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('origem_numero').AsInteger :=
      DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsInteger;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      Query.First;
      while not(Query.Eof) do
      begin
        if (Query.FieldByName('ultimo_sequencial').AsInteger >
          Query.FieldByName('rit_sequencial').AsInteger) then
        begin
          msg := 'Não podemos cancelar o Borderô, existe outra movimentação para o documento: '
            + Query.FieldByName('rec_documento').AsString;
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

procedure AbrirQueryReciboPagamento(pIdBordero, pID: Integer);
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
    fdqryValorAbertoCliente.ParamByName('rec_representada').AsInteger := pID;
    fdqryValorAbertoCliente.Open;
  end;
end;

procedure FecharQueryReciboPagamento;
begin
  DMBorderoRecebimento.fdqryReciboPagamento.Close;
  DMBorderoRecebimento.fdqryItensReciboPagamento.Close;
  DMBorderoRecebimento.fdqryValorAbertoCliente.Close;
end;

procedure AbrirQueryRelBorderoRecebimento(pIdBordero: Integer);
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
  end;
end;

procedure FecharQueryRelBorderoRecebimento();
begin
  with DMBorderoRecebimento do
  begin
    fdqryREL_BORDERO_REC.Close;
    fdqryREL_BORDERO_REC_ITEM.Close;
    fdqryREL_BORDERO_REC_CHEQUE.Close;
  end;
end;

procedure ImprimirReciboPagamento();
var
  vLinha: Integer;
begin
//  DMBorderoRecebimento.Print.OpcoesPreview.Preview := True;
//
//  if not(DMBorderoRecebimento.fdqryReciboPagamento.RecordCount > 0) then
//    Exit;
//
//  DMBorderoRecebimento.Print.Abrir;
//  try
//    vLinha := 1;
//    DMBorderoRecebimento.Print.Imp(vLinha, 1,
//      '--------------------------------------------------------');
//    Inc(vLinha);
//    DMBorderoRecebimento.Print.ImpF(vLinha,
//      Round(28 - (Length(TGlobal.GetInstance.EmpRazao_social) / 2)),
//      TGlobal.GetInstance.EmpRazao_social, []);
//    Inc(vLinha);
//    DMBorderoRecebimento.Print.Imp(vLinha, 02, FormatDateTime('dd/mm/yyyy',
//      getDate));
//    DMBorderoRecebimento.Print.Imp(vLinha, 48,
//      FormatDateTime('hh:mm:ss', getNow));
//    Inc(vLinha);
//    DMBorderoRecebimento.Print.Imp(vLinha, 1,
//      '--------------------------------------------------------');
//    Inc(vLinha);
//    DMBorderoRecebimento.Print.Imp(vLinha, 19, 'RECIBO DE PAGAMENTO');
//    Inc(vLinha);
//    DMBorderoRecebimento.Print.Imp(vLinha, 1,
//      '--------------------------------------------------------');
//    Inc(vLinha);
//    DMBorderoRecebimento.Print.Imp(vLinha, 2,
//      copy('Cliente: ' + DMBorderoRecebimento.fdqryReciboPagamentoBDR_CLIENTE.
//      AsString + ' - ' + DMBorderoRecebimento.
//      fdqryReciboPagamentoCLI_RSOCIAL_NOME.AsString, 1, 54));
//    Inc(vLinha);
//    DMBorderoRecebimento.Print.Imp(vLinha, 2,
//      copy(DMBorderoRecebimento.fdqryReciboPagamentoCLI_ENDERECO.AsString, 1,
//      45) + ', ' + copy(DMBorderoRecebimento.fdqryReciboPagamentoCLI_NUMERO.
//      AsString, 1, 8));
//    Inc(vLinha);
//    DMBorderoRecebimento.Print.Imp(vLinha, 2,
//      copy(DMBorderoRecebimento.fdqryReciboPagamentoCLI_BAIRRO.AsString, 1, 20)
//      + ' - ' + copy(DMBorderoRecebimento.fdqryReciboPagamentoCID_NOME.
//      AsString, 1, 30));
//    Inc(vLinha);
//    DMBorderoRecebimento.Print.Imp(vLinha, 2,
//      copy(TGlobal.GetInstance.FormatarCampo('CEP',
//      DMBorderoRecebimento.fdqryReciboPagamentoCLI_CEP.AsString), 1, 9));
//    DMBorderoRecebimento.Print.Imp(vLinha, 23,
//      'UF: ' + copy(DMBorderoRecebimento.fdqryReciboPagamentoEST_SIGLA.
//      AsString, 1, 2));
//    DMBorderoRecebimento.Print.Imp(vLinha, 38,
//      'TEL: ' + copy(DMBorderoRecebimento.fdqryReciboPagamentoCLI_TELEFONE.
//      AsString, 1, 13));
//    Inc(vLinha);
//    DMBorderoRecebimento.Print.Imp(vLinha, 1,
//      '--------------------------------------------------------');
//    Inc(vLinha);
//    DMBorderoRecebimento.Print.Imp(vLinha, 2,
//      'RECEBEMOS DO REFERIDO CLIENTE QUANTIA CITADA ABAIXO     ');
//    Inc(vLinha);
//    DMBorderoRecebimento.Print.Imp(vLinha, 2,
//      'POR QUITACAO DOS SEGUINTES DEBITOS: ');
//    Inc(vLinha);
//    Inc(vLinha);
//    DMBorderoRecebimento.Print.Imp(vLinha, 2,
//      'RECEBIMENTO | VALOR EM ABERTO (R$) | VALOR RECEBIDO (R$)');
//    Inc(vLinha);
//
//    DMBorderoRecebimento.fdqryItensReciboPagamento.First;
//    while not(DMBorderoRecebimento.fdqryItensReciboPagamento.Eof) do
//    begin
//      DMBorderoRecebimento.Print.Imp(vLinha, 6,
//        DMBorderoRecebimento.fdqryItensReciboPagamentoBRI_RECEBIMENTO.AsString);
//      DMBorderoRecebimento.Print.ImpVal(vLinha, 24, '#,##0.00',
//        DMBorderoRecebimento.fdqryItensReciboPagamentoBRI_VALOR_ABERTO.
//        AsCurrency, []);
//      DMBorderoRecebimento.Print.ImpVal(vLinha, 42, '#,##0.00',
//        DMBorderoRecebimento.fdqryItensReciboPagamentoBRI_VALOR_RECEBIDO.
//        AsCurrency, []);
//      Inc(vLinha);
//      DMBorderoRecebimento.fdqryItensReciboPagamento.Next;
//    end;
//
//    Inc(vLinha);
//    DMBorderoRecebimento.Print.Imp(vLinha, 1,
//      ' DATA DO RECEBIMENTO :.......................  ');
//    DMBorderoRecebimento.Print.Imp(vLinha, 46,
//      DMBorderoRecebimento.fdqryReciboPagamentoBDR_DT_EMISSAO.AsString);
//    Inc(vLinha);
//    DMBorderoRecebimento.Print.Imp(vLinha, 1,
//      ' VALOR TOTAL RECEBIDO(R$) :..................  ');
//    DMBorderoRecebimento.Print.ImpVal(vLinha, 46, '#,##0.00',
//      DMBorderoRecebimento.fdqryReciboPagamentoBDR_VALOR_RECEBIDO_TOTAL.
//      AsCurrency, []);
//    Inc(vLinha);
//    DMBorderoRecebimento.Print.Imp(vLinha, 1,
//      ' TROCO(R$) :.................................  ');
//    DMBorderoRecebimento.Print.ImpVal(vLinha, 46, '#,##0.00',
//      DMBorderoRecebimento.fdqryReciboPagamentoBDR_VALOR_RECEBIDO_TOTAL.
//      AsCurrency - DMBorderoRecebimento.
//      fdqryReciboPagamentoBDR_VALOR_TOTAL_RECEBER.AsCurrency, []);
//    Inc(vLinha);
//    DMBorderoRecebimento.Print.Imp(vLinha, 1,
//      ' VALOR TOTAL RESTANTE EM ABERTO(R$) :........  ');
//    DMBorderoRecebimento.Print.ImpVal(vLinha, 46, '#,##0.00',
//      DMBorderoRecebimento.fdqryValorAbertoClienteVALOR_ABERTO.AsCurrency, []);
//    Inc(vLinha);
//    DMBorderoRecebimento.Print.Imp(vLinha, 1,
//      '--------------------------------------------------------');
//    Inc(vLinha);
//    DMBorderoRecebimento.Print.Imp(vLinha, 02,
//      'ESTE RECIBO NAO QUITA DEBITOS ANTERIORES.');
//    vLinha := vLinha + 15;
//    DMBorderoRecebimento.Print.TamanhoQteLinhas := vLinha;
//  finally
//    DMBorderoRecebimento.Print.Fechar;
//  end;
end;

procedure ImprimirReciboPagamentoFast();
begin
  try
    if FileExists
      (DMBorderoRecebimento.
      fdqryBORDERO_RECEBIMENTO_CONFIGBRC_ARQUIVO_IMPRESSAO.AsString) then
    begin
      // Abro o arquivo para impressão
      DMBorderoRecebimento.frxRecibo.Clear;
      DMBorderoRecebimento.frxRecibo.LoadFromFile
        (DMBorderoRecebimento.
        fdqryBORDERO_RECEBIMENTO_CONFIGBRC_ARQUIVO_IMPRESSAO.AsString);

      DMBorderoRecebimento.frxRecibo.variables['vMostraDados'] :=
        QuotedStr('S');
      DMBorderoRecebimento.frxRecibo.variables['vEmpresa'] :=
        QuotedStr(TGlobal.GetInstance.EmpFantasia);
      DMBorderoRecebimento.frxRecibo.variables['vDadosEmpresa'] :=
        TGlobal.GetInstance.EmpEndereco + ', ' + TGlobal.GetInstance.EmpNumero +
        sLineBreak + TGlobal.GetInstance.CidNome + ' - ' +
        TGlobal.GetInstance.EstSigla + ' - ' + TGlobal.GetInstance.FormatarCampo
        ('CEP', TGlobal.GetInstance.EmpCep) + sLineBreak +
        TGlobal.GetInstance.FormataTelefone(TGlobal.GetInstance.EmpTelefone);

      // Mostrar opção para escolher a impressora
      if (DMBorderoRecebimento.
        fdqryBORDERO_RECEBIMENTO_CONFIGBRC_MOSTRAR_IMPRESSORA.AsString = 'N')
      then
        DMBorderoRecebimento.frxRecibo.PrintOptions.ShowDialog := False
      else
        DMBorderoRecebimento.frxRecibo.PrintOptions.ShowDialog := True;

      // Mostrar Preview
      if (DMBorderoRecebimento.
        fdqryBORDERO_RECEBIMENTO_CONFIGBRC_MOSTRAR_PREVIEW.AsString = 'N') then
      begin
        DMBorderoRecebimento.frxRecibo.PrepareReport();
        DMBorderoRecebimento.frxRecibo.Print;
      end
      else
        DMBorderoRecebimento.frxRecibo.ShowReport();
    end
    else
    begin
      MessageDlg('Impressão não configurada. Faltando o arquivo (.fr3).',
        mtError, [mbOK], 0);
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
    if (vLinha = 31) then
    begin
//      DMBorderoRecebimento.printA4.Novapagina;
      vLinha := 1
    end
    else
      vLinha := vLinha + 1;
  end;

begin
  with DMBorderoRecebimento do
  begin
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
//      printA4.ImpF(vLinha, 41,
//        '|' + copy(fdqryREL_BORDERO_RECCLI_ENDERECO.AsString, 1, 39) +
//        ', ', []);
//      printA4.ImpF(vLinha, 85, fdqryREL_BORDERO_RECCLI_NUMERO.AsString, []);
//      IncremetarLinha;
//      printA4.Imp(vLinha, 01, 'Emissao: ' + FormatDateTime('dd/mm/yyyy',
//        getDate));
//      printA4.Imp(vLinha, 25, 'Hora: ' + FormatDateTime('hh:mm:ss', getNow));
//      printA4.ImpF(vLinha, 41,
//        '|' + copy(fdqryREL_BORDERO_RECCLI_BAIRRO.AsString, 1, 15) + ' - ', []);
//      printA4.ImpF(vLinha, 61, copy(fdqryREL_BORDERO_RECCID_NOME.AsString,
//        1, 14), []);
//      printA4.ImpF(vLinha, 76, 'Telefone: ' + fdqryREL_BORDERO_RECCLI_TELEFONE.
//        AsString, []);
//      IncremetarLinha;
//      printA4.Imp(vLinha, 1,
//        '-----------------------------------------------------------------------------------------------');
//      IncremetarLinha;
//      printA4.Imp(vLinha, 01, 'Data da Operacao: ' +
//        fdqryREL_BORDERO_RECBDR_DT_EMISSAO.AsString);
//      printA4.Imp(vLinha, 31, 'Status: ' +
//        fdqryREL_BORDERO_RECBRD_STATUS.AsString);
//      IncremetarLinha;
//      printA4.Imp(vLinha, 01, 'Cliente: ' +
//        fdqryREL_BORDERO_RECCLI_RSOCIAL_NOME.AsString);
//      IncremetarLinha;
//      printA4.Imp(vLinha, 1,
//        '-----------------------------------------------------------------------------------------------');
//      IncremetarLinha;
//      printA4.Imp(vLinha, 40, 'RECEBIMENTOS');
//      IncremetarLinha;
//      printA4.Imp(vLinha, 1,
//        '-----------------------------------------------------------------------------------------------');
//      IncremetarLinha;
//      printA4.Imp(vLinha, 1,
//        'Status Pgto | Tipo Pgto | Num. Documento | Data Emissao | Data Vencimento | Valor Documento');
//      IncremetarLinha;
//
//      fdqryREL_BORDERO_REC_ITEM.First;
//      while not(fdqryREL_BORDERO_REC_ITEM.Eof) do
//      begin
//        printA4.Imp(vLinha, 2, fdqryREL_BORDERO_REC_ITEMREC_STATUS.AsString);
//        printA4.Imp(vLinha, 15, fdqryREL_BORDERO_REC_ITEMREC_TIPO.AsString);
//        printA4.Imp(vLinha, 27,
//          fdqryREL_BORDERO_REC_ITEMREC_DOCUMENTO.AsString);
//        printA4.Imp(vLinha, 44,
//          fdqryREL_BORDERO_REC_ITEMREC_DT_EMISSAO.AsString);
//        printA4.Imp(vLinha, 59,
//          fdqryREL_BORDERO_REC_ITEMREC_DT_VENCIMENTO.AsString);
//        printA4.ImpVal(vLinha, 77, '#,##0.00',
//          fdqryREL_BORDERO_REC_ITEMREC_VALOR.AsCurrency, []);
//        IncremetarLinha;
//        fdqryREL_BORDERO_REC_ITEM.Next;
//      end;
//
//      IncremetarLinha;
//      printA4.Imp(vLinha, 1,
//        '-----------------------------------------------------------------------------------------------');
//      IncremetarLinha;
//      printA4.Imp(vLinha, 1, 'Total de Registros: ');
//      printA4.Imp(vLinha, 22,
//        fdqryREL_BORDERO_RECBDR_QUANTIDADE_RECEBIMENTO.AsString);
//      printA4.Imp(vLinha, 57, '| Total de Pagamentos :' +
//        fdqryREL_BORDERO_RECBDR_VALOR_RECEBIMENTO.AsString);
//      IncremetarLinha;
//      printA4.Imp(vLinha, 1,
//        '-----------------------------------------------------------------------------------------------');
//      IncremetarLinha;
//      printA4.Imp(vLinha, 40, 'TOTALIZADORES');
//      IncremetarLinha;
//      printA4.Imp(vLinha, 1,
//        '-----------------------------------------------------------------------------------------------');
//      IncremetarLinha;
//      printA4.Imp(vLinha, 1,
//        'Total a Pagar | Dinheiro | Cartao | Cheque | Juro Bx | Credito Bx | Total Pago | Diferenca |  ');
//      IncremetarLinha;
//      printA4.ImpVal(vLinha, 2, '#,##0.00',
//        fdqryREL_BORDERO_RECBDR_VALOR_TOTAL_RECEBER.AsCurrency, []);
//      printA4.ImpVal(vLinha, 17, '#,##0.00',
//        fdqryREL_BORDERO_RECBDR_VALOR_RECEBIDO_DINHEIRO.AsCurrency, []);
//      printA4.ImpVal(vLinha, 25, '#,##0.00',
//        fdqryREL_BORDERO_RECBDR_VALOR_RECEBIDO_CARTAO.AsCurrency, []);
//      printA4.ImpVal(vLinha, 34, '#,##0.00',
//        fdqryREL_BORDERO_RECBDR_VALOR_CHEQUE.AsCurrency, []);
//      printA4.ImpVal(vLinha, 43, '#,##0.00',
//        fdqryREL_BORDERO_RECBDR_VALOR_JUROS.AsCurrency, []);
//      printA4.ImpVal(vLinha, 56, '#,##0.00',
//        fdqryREL_BORDERO_RECBDR_VALOR_CREDITO.AsCurrency, []);
//      printA4.ImpVal(vLinha, 69, '#,##0.00',
//        fdqryReciboPagamentoBDR_VALOR_RECEBIDO_TOTAL.AsCurrency, []);
//      printA4.ImpVal(vLinha, 82, '#,##0.00',
//        fdqryREL_BORDERO_RECBDR_VALOR_TOTAL_RECEBER.AsCurrency -
//        fdqryREL_BORDERO_RECBDR_VALOR_RECEBIDO_TOTAL.AsCurrency, []);
//      IncremetarLinha;
//    finally
//      printA4.Fechar;
//    end;
  end;
end;

// Configuração da impressão dos itens de recebimento no borderô.
procedure AbrirQueryConf();
begin
  // Abrir Query para manutenção das configurações de impressão.
  DMBorderoRecebimento.fdqryBORDERO_RECEBIMENTO_CONFIG.Close;
  DMBorderoRecebimento.fdqryBORDERO_RECEBIMENTO_CONFIG.ParamByName('brc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBorderoRecebimento.fdqryBORDERO_RECEBIMENTO_CONFIG.Open;
end;

procedure FecharQueryConf();
begin
  DMBorderoRecebimento.fdqryBORDERO_RECEBIMENTO_CONFIG.Close;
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
    DMBorderoRecebimento.fdqryBORDERO_RECEBIMENTO_CONFIGBRC_EMPRESA.AsInteger :=
      TGlobal.GetInstance.EmpId;
    DMBorderoRecebimento.fdqryBORDERO_RECEBIMENTO_CONFIGBRC_ID.AsInteger :=
      TGlobal.GetInstance.proximoID('TB_BORDERO_RECEBIMENTO_CONFIG');
  end
  else // Se encontrar coloca em edição
  begin
    DMBorderoRecebimento.fdqryBORDERO_RECEBIMENTO_CONFIG.Edit;
    vAcaoConf := 'A';
    // Copiar Query para Auditar
    QryAnteriorConf := TFDQuery.Create(nil);
    QryAnteriorConf.Connection := DMBase.fdconBase;
    QryAnteriorConf.Transaction :=
      DMBorderoRecebimento.fdtrnsBorderoRecebimento;
    QryAnteriorConf.Close;
    QryAnteriorConf.SQL.Clear;
    QryAnteriorConf.SQL.Text :=
      DMBorderoRecebimento.fdqryBORDERO_RECEBIMENTO_CONFIG.SQL.Text;
    QryAnteriorConf.ParamByName('brc_empresa').AsInteger :=
      TGlobal.GetInstance.EmpId;
    QryAnteriorConf.Open;
  end;
end;

procedure FinalizarCadastroConf(Botao: string);
begin
  if (Botao = 'CON') then
  begin
    // Gravar Auditoria
    QryNovoConf := DMBorderoRecebimento.fdqryBORDERO_RECEBIMENTO_CONFIG;
    UClassAuditoria.AuditarQuery('TB_BORDERO_RECEBIMENTO_CONFIG',
      'BORDERO RECEBIMENTO CONFIG',
      DMBorderoRecebimento.fdqryBORDERO_RECEBIMENTO_CONFIGBRC_EMPRESA.AsString,
      'CONFIGURACAO PEDIDO COMPRA', vAcaoConf, getNow, QryAnteriorConf,
      QryNovoConf, DMBorderoRecebimento.fdtrnsBorderoRecebimento,
      TGlobal.GetInstance.UsuId);
    // Gravar configuração
    if (DMBorderoRecebimento.fdqryBORDERO_RECEBIMENTO_CONFIG.State
      in [dsEdit, dsInsert]) then
      DMBorderoRecebimento.fdqryBORDERO_RECEBIMENTO_CONFIG.Post;
    // Comitar e fechar Transação
    if (DMBorderoRecebimento.fdtrnsBorderoRecebimento.Active) then
      DMBorderoRecebimento.fdtrnsBorderoRecebimento.Commit;
  end
  else if (Botao = 'CAN') then
  begin
    if (DMBorderoRecebimento.fdqryBORDERO_RECEBIMENTO_CONFIG.State in [dsEdit])
    then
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
  DMBorderoRecebimento.fdqryLISTA_MOVIMENTO_CONTA.ParamByName('mov_empresa')
    .AsInteger := TGlobal.GetInstance.EmpId;
  DMBorderoRecebimento.fdqryLISTA_MOVIMENTO_CONTA.ParamByName('mov_origem')
    .AsString := 'BD.REC';
  DMBorderoRecebimento.fdqryLISTA_MOVIMENTO_CONTA.ParamByName('mov_id_origem')
    .AsInteger := pAbertura.pInteger01;
  DMBorderoRecebimento.fdqryLISTA_MOVIMENTO_CONTA.Open();
end;

procedure FecharQueryMovPlanoContas();
begin
  DMBorderoRecebimento.fdqryLISTA_MOVIMENTO_CONTA.Close;
end;

function SelecionaItensComprasRecebimentos(pIdBordero: Integer): Integer;
var
  Query, QueryRecebimentos: TFDQuery;
begin
  Result := 0;

  Query := TFDQuery.Create(nil);
  Query.Connection := DMBase.fdconBase;
  Query.Transaction := DMBorderoRecebimento.fdtrnsBorderoRecebimento;

  QueryRecebimentos := TFDQuery.Create(nil);
  QueryRecebimentos.Connection := DMBase.fdconBase;
  QueryRecebimentos.Transaction :=
    DMBorderoRecebimento.fdtrnsBorderoRecebimento;

  // Liberando Memory table
  DMBorderoRecebimento.fdmmtImprimeItensComprasBordero.Close;
  DMBorderoRecebimento.fdmmtImprimeItensComprasBordero.Open;
  DMBorderoRecebimento.fdmmtImprimeItensComprasBordero.EmptyDataSet;

  try
    with DMBorderoRecebimento do
    begin
      QueryRecebimentos.Close;
      QueryRecebimentos.SQL.Clear;
      QueryRecebimentos.SQL.Add('select                                                                                                                                                                                                                ');
      QueryRecebimentos.SQL.Add('    tb_bordero_recebimento_item.bri_recebimento,                                                                                                                                                                      ');
      QueryRecebimentos.SQL.Add('    coalesce(tb_recebimento.rec_id_origem, 0) as rec_id_origem,                                                                                                                                                        ');
      QueryRecebimentos.SQL.Add('    tb_recebimento.rec_id,                                                                                                                                                                                            ');
      QueryRecebimentos.SQL.Add('    tb_recebimento.rec_dt_emissao,                                                                                                                                                                                    ');
      QueryRecebimentos.SQL.Add('    tb_recebimento.rec_origem,                                                                                                                                                                                        ');
      QueryRecebimentos.SQL.Add('    tb_cliente.cli_rsocial_nome,                                                                                                                                                                                      ');
      QueryRecebimentos.SQL.Add('    tb_bordero_recebimento.bdr_cliente,                                                                                                                                                                               ');
      QueryRecebimentos.SQL.Add('    cast(tb_recebimento.rec_observacao as varchar(100)) as rec_observacao                                                                                                                                             ');
      QueryRecebimentos.SQL.Add('from tb_bordero_recebimento_item                                                                                                                                                                                      ');
      QueryRecebimentos.SQL.Add('   left outer join tb_recebimento on (tb_bordero_recebimento_item.bri_recebimento = tb_recebimento.rec_id) and (tb_bordero_recebimento_item.bri_empresa = tb_recebimento.rec_empresa)                                 ');
      QueryRecebimentos.SQL.Add('   left outer join tb_bordero_recebimento on (tb_bordero_recebimento_item.bri_empresa = tb_bordero_recebimento.bdr_empresa) and (tb_bordero_recebimento_item.bri_bordero_recebimento = tb_bordero_recebimento.bdr_id) ');
      QueryRecebimentos.SQL.Add('   left outer join tb_cliente on (tb_bordero_recebimento.bdr_empresa = tb_cliente.cli_empresa) and (tb_bordero_recebimento.bdr_cliente = tb_cliente.cli_id)                                                           ');
      QueryRecebimentos.SQL.Add('where                                                                                                                                                                                                                 ');
      QueryRecebimentos.SQL.Add
        ('   (                                                                                                                                                                                                                  ');
      QueryRecebimentos.SQL.Add
        ('(tb_bordero_recebimento_item.bri_empresa = :bri_empresa)                                                                                                                                                              ');
      QueryRecebimentos.SQL.Add
        ('   and                                                                                                                                                                                                                ');
      QueryRecebimentos.SQL.Add
        ('      (tb_bordero_recebimento_item.bri_bordero_recebimento = :bri_bordero_recebimento)                                                                                                                                ');
      QueryRecebimentos.SQL.Add
        ('   )                                                                                                                                                                                                                  ');
      QueryRecebimentos.ParamByName('bri_empresa').AsInteger :=
        TGlobal.GetInstance.EmpId;
      QueryRecebimentos.ParamByName('bri_bordero_recebimento').AsInteger :=
        pIdBordero;
      QueryRecebimentos.Open;

      QueryRecebimentos.First;

      while not(QueryRecebimentos.Eof) do
      begin
        // Buscar os itens comprados pelo cliente neste recebimento
        // Testar se já existe na memory.
        fdmmtImprimeItensComprasBordero.Open;
        if not(fdmmtImprimeItensComprasBordero.Locate('ORIGEM; ID_ORIGEM',
          VarArrayOf([QueryRecebimentos.FieldByName('REC_ORIGEM').AsString,
          QueryRecebimentos.FieldByName('REC_ID_ORIGEM').AsString]), [])) then
        begin
          Query.Close;
          Query.SQL.Clear;
          if (QueryRecebimentos.FieldByName('REC_ORIGEM').AsString = 'ORCAMENTO')
          then
          begin
            Query.SQL.Add
              ('select                                                                                                                                              ');
            Query.SQL.Add
              ('    tb_orcamento.orc_dt_emissao,                                                                                                                    ');
            Query.SQL.Add
              ('    tb_orcamento_item.orci_produto,                                                                                                                 ');
            Query.SQL.Add
              ('    tb_orcamento_item.orci_quantidade,                                                                                                              ');
            Query.SQL.Add
              ('    tb_orcamento_item.orci_valor_unitario,                                                                                                          ');
            Query.SQL.Add
              ('    tb_orcamento_item.orci_valor_total,                                                                                                             ');
            Query.SQL.Add
              ('    tb_produto.prd_descricao                                                                                                                        ');
            Query.SQL.Add
              ('from tb_orcamento_item                                                                                                                              ');
            Query.SQL.Add
              ('   left outer join tb_produto on (tb_orcamento_item.orci_empresa = tb_produto.prd_empresa) and (tb_orcamento_item.orci_produto = tb_produto.prd_id) ');
            Query.SQL.Add
              ('   left outer join tb_orcamento on (tb_orcamento_item.orci_empresa = tb_orcamento.orc_empresa) and (tb_orcamento_item.orci_orcamento = tb_orcamento.orc_id) ');
            Query.SQL.Add
              ('where                                                                                                                                               ');
            Query.SQL.Add
              ('   (                                                                                                                                                ');
            Query.SQL.Add
              ('      (tb_orcamento_item.orci_empresa = :empresa)                                                                                                   ');
            Query.SQL.Add
              ('   and                                                                                                                                              ');
            Query.SQL.Add
              ('      (tb_orcamento_item.orci_orcamento = :origem)                                                                                                  ');
            Query.SQL.Add
              ('   )                                                                                                                                                ');
            Query.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
            if (QueryRecebimentos.FieldByName('REC_ID_ORIGEM')
              .AsString = EmptyStr) then
              Query.ParamByName('origem').AsInteger :=
                QueryRecebimentos.FieldByName('REC_ID').AsInteger
            else
              Query.ParamByName('origem').AsInteger :=
                QueryRecebimentos.FieldByName('REC_ID_ORIGEM').AsInteger;
            Query.Open;
            if (Query.RecordCount > 0) then
            begin
              // Pupular a tabela para imprimir
              Query.First;
              while not(Query.Eof) do
              begin
                with fdmmtImprimeItensComprasBordero do
                begin
                  Insert;
                  FieldByName('DT_EMISSAO').AsDateTime :=
                    Query.FieldByName('orc_dt_emissao').AsDateTime;
                  FieldByName('ORIGEM').AsString :=
                    QueryRecebimentos.FieldByName('REC_ORIGEM').AsString;
                  FieldByName('ID_ORIGEM').AsInteger :=
                    QueryRecebimentos.FieldByName('REC_ID_ORIGEM').AsInteger;
                  FieldByName('CODIGO').AsInteger :=
                    Query.FieldByName('orci_produto').AsInteger;
                  FieldByName('DESCRICAO').AsString :=
                    Query.FieldByName('prd_descricao').AsString;
                  FieldByName('QUANTIDADE').AsCurrency :=
                    Query.FieldByName('orci_quantidade').AsCurrency;
                  { Se usar o valor unitário observa-se diferença no total do item devido a descontos }
                  FieldByName('VALOR_UNITARIO').AsCurrency :=
                    Query.FieldByName('orci_valor_total').AsCurrency /
                    Query.FieldByName('orci_quantidade').AsCurrency;
                  FieldByName('VALOR_TOTAL').AsCurrency :=
                    Query.FieldByName('orci_valor_total').AsCurrency;
                  FieldByName('OBSERVACAO').AsString :=
                    QueryRecebimentos.FieldByName('rec_observacao').AsString;
                  Post;
                end;
                Query.Next;
              end;
            end
            else
            begin
              UClassBorderoRecebimento.BuscaDadosRecebimento
                (QueryRecebimentos.FieldByName('REC_ID').AsInteger);
              with fdmmtImprimeItensComprasBordero do
              begin
                Insert;
                FieldByName('DT_EMISSAO').AsDateTime :=
                  QueryRecebimentos.FieldByName('REC_DT_EMISSAO').AsDateTime;
                FieldByName('ORIGEM').AsString := QueryRecebimentos.FieldByName
                  ('REC_ORIGEM').AsString;
                FieldByName('ID_ORIGEM').AsInteger :=
                  QueryRecebimentos.FieldByName('REC_ID').AsInteger;
                FieldByName('CODIGO').AsInteger := 9999;
                FieldByName('DESCRICAO').AsString := vDescRecebimento;
                FieldByName('QUANTIDADE').AsCurrency := 1;
                FieldByName('VALOR_UNITARIO').AsCurrency :=
                  Query.FieldByName('orci_valor_total').AsCurrency;
                FieldByName('VALOR_TOTAL').AsCurrency :=
                  Query.FieldByName('orci_valor_total').AsCurrency;
                Post;
              end;
            end;
          end
          else if (QueryRecebimentos.FieldByName('REC_ORIGEM')
            .AsString = 'CP.FISCAL') then
          begin
            Query.SQL.Add
              ('select                                                                                                                                                    ');
            Query.SQL.Add
              ('    tb_cupom_fiscal.cfi_dt_emissao,                                                                                                                       ');
            Query.SQL.Add
              ('    tb_cupom_fiscal_item.cfii_produto,                                                                                                                    ');
            Query.SQL.Add
              ('    tb_cupom_fiscal_item.cfii_quantidade,                                                                                                                 ');
            Query.SQL.Add
              ('    tb_cupom_fiscal_item.cfii_valor_unitario,                                                                                                             ');
            Query.SQL.Add
              ('    tb_cupom_fiscal_item.cfii_valor_total,                                                                                                                ');
            Query.SQL.Add
              ('    tb_produto.prd_descricao                                                                                                                              ');
            Query.SQL.Add
              ('from tb_cupom_fiscal_item                                                                                                                                 ');
            Query.SQL.Add
              ('   left outer join tb_produto on (tb_cupom_fiscal_item.cfii_empresa = tb_produto.prd_empresa) and (tb_cupom_fiscal_item.cfii_produto = tb_produto.prd_id) ');
            Query.SQL.Add
              ('   left outer join tb_cupom_fiscal on (tb_cupom_fiscal_item.cfii_empresa = tb_cupom_fiscal.cfi_empresa) and (tb_cupom_fiscal_item.cfii_cupom_fiscal = tb_cupom_fiscal.cfi_id) ');
            Query.SQL.Add
              ('where                                                                                                                                                     ');
            Query.SQL.Add
              ('   (                                                                                                                                                      ');
            Query.SQL.Add
              ('      (tb_cupom_fiscal_item.cfii_empresa = :empresa)                                                                                                      ');
            Query.SQL.Add
              ('   and                                                                                                                                                    ');
            Query.SQL.Add
              ('      (tb_cupom_fiscal_item.cfii_cupom_fiscal = :origem)                                                                                                  ');
            Query.SQL.Add
              ('   )                                                                                                                                                      ');
            Query.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
            if (QueryRecebimentos.FieldByName('REC_ID_ORIGEM')
              .AsString = EmptyStr) then
              Query.ParamByName('origem').AsInteger :=
                QueryRecebimentos.FieldByName('REC_ID').AsInteger
            else
              Query.ParamByName('origem').AsInteger :=
                QueryRecebimentos.FieldByName('REC_ID_ORIGEM').AsInteger;
            Query.Open;

            if (Query.RecordCount > 0) then
            begin
              // Pupular a tabela para imprimir
              Query.First;
              while not(Query.Eof) do
              begin
                with fdmmtImprimeItensComprasBordero do
                begin
                  Insert;
                  FieldByName('DT_EMISSAO').AsDateTime :=
                    Query.FieldByName('cfi_dt_emissao').AsDateTime;
                  FieldByName('ORIGEM').AsString :=
                    QueryRecebimentos.FieldByName('REC_ORIGEM').AsString;
                  FieldByName('ID_ORIGEM').AsInteger :=
                    QueryRecebimentos.FieldByName('REC_ID_ORIGEM').AsInteger;
                  FieldByName('CODIGO').AsInteger :=
                    Query.FieldByName('cfii_produto').AsInteger;
                  FieldByName('DESCRICAO').AsString :=
                    Query.FieldByName('prd_descricao').AsString;
                  FieldByName('QUANTIDADE').AsCurrency :=
                    Query.FieldByName('cfii_quantidade').AsCurrency;
                  { Se usar o valor unitário observa-se diferença no total do item devido a descontos }
                  FieldByName('VALOR_UNITARIO').AsCurrency :=
                    Query.FieldByName('cfii_valor_total').AsCurrency /
                    Query.FieldByName('cfii_quantidade').AsCurrency;
                  FieldByName('VALOR_TOTAL').AsCurrency :=
                    Query.FieldByName('cfii_valor_total').AsCurrency;
                  Post;
                end;
                Query.Next;
              end;
            end
            else
            begin
              UClassBorderoRecebimento.BuscaDadosRecebimento
                (QueryRecebimentos.FieldByName('REC_ID').AsInteger);
              with fdmmtImprimeItensComprasBordero do
              begin
                Insert;
                FieldByName('DT_EMISSAO').AsDateTime :=
                  QueryRecebimentos.FieldByName('REC_DT_EMISSAO').AsDateTime;
                FieldByName('ORIGEM').AsString := QueryRecebimentos.FieldByName
                  ('REC_ORIGEM').AsString;
                FieldByName('ID_ORIGEM').AsInteger :=
                  QueryRecebimentos.FieldByName('REC_ID').AsInteger;
                FieldByName('CODIGO').AsInteger := 9999;
                FieldByName('DESCRICAO').AsString := vDescRecebimento;
                FieldByName('QUANTIDADE').AsCurrency := 1;
                FieldByName('VALOR_UNITARIO').AsCurrency :=
                  Query.FieldByName('orci_valor_total').AsCurrency;
                FieldByName('VALOR_TOTAL').AsCurrency :=
                  Query.FieldByName('orci_valor_total').AsCurrency;
                Post;
              end;
            end;
          end
          else
          begin
            Query.SQL.Add
              ('select                                              ');
            Query.SQL.Add
              ('    tb_recebimento.rec_valor                        ');
            Query.SQL.Add
              ('from tb_recebimento                                 ');
            Query.SQL.Add
              ('where                                               ');
            Query.SQL.Add
              ('   (                                                ');
            Query.SQL.Add
              ('      (tb_recebimento.rec_empresa = :empresa)       ');
            Query.SQL.Add
              ('   and                                              ');
            Query.SQL.Add
              ('      (tb_recebimento.rec_id = :origem)             ');
            Query.SQL.Add
              ('   )                                                ');
            Query.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
            Query.ParamByName('origem').AsInteger :=
              QueryRecebimentos.FieldByName('REC_ID').AsInteger;
            Query.Open;
            if (Query.RecordCount > 0) then
            begin
              UClassBorderoRecebimento.BuscaDadosRecebimento
                (QueryRecebimentos.FieldByName('REC_ID').AsInteger);
              with fdmmtImprimeItensComprasBordero do
              begin
                Insert;
                FieldByName('DT_EMISSAO').AsDateTime :=
                  QueryRecebimentos.FieldByName('REC_DT_EMISSAO').AsDateTime;
                FieldByName('ORIGEM').AsString := QueryRecebimentos.FieldByName
                  ('REC_ORIGEM').AsString;
                FieldByName('ID_ORIGEM').AsInteger :=
                  QueryRecebimentos.FieldByName('REC_ID').AsInteger;
                FieldByName('CODIGO').AsInteger := 9999;
                FieldByName('DESCRICAO').AsString := vDescRecebimento;
                FieldByName('QUANTIDADE').AsCurrency := 1;
                FieldByName('VALOR_UNITARIO').AsCurrency :=
                  Query.FieldByName('rec_valor').AsCurrency;
                FieldByName('VALOR_TOTAL').AsCurrency :=
                  Query.FieldByName('rec_valor').AsCurrency;
                Post;
              end;
            end;
          end; { Criar nova condição aqui caso seja necessário incluir os itens dos pedidos de venda. }
        end;

        QueryRecebimentos.Next;
      end;
    end;
  finally
    Result := DMBorderoRecebimento.fdmmtImprimeItensComprasBordero.RecordCount;
    FreeAndNil(Query);
    FreeAndNil(QueryRecebimentos);
  end;
end;

procedure BuscaDadosRecebimento(pRecebimento: Integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBorderoRecebimento.fdtrnsBorderoRecebimento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                                                            ');
    Query.SQL.Add('     coalesce(tb_bordero_recebimento.bdr_valor_total_receber, 0) as bdr_valor_total_receber,       ');
    Query.SQL.Add('     coalesce(tb_bordero_recebimento.bdr_valor_recebido_total, 0) as bdr_valor_recebido_total,     ');
    Query.SQL.Add('     (coalesce(tb_bordero_recebimento.bdr_valor_total_receber, 0) - coalesce(tb_bordero_recebimento.bdr_valor_recebido_total, 0)) as bdr_valor_restante  ');
    Query.SQL.Add(' from tb_recebimento_item                                                                          ');
    Query.SQL.Add('    left outer join tb_bordero_recebimento on (tb_recebimento_item.rit_empresa = tb_bordero_recebimento.bdr_empresa) and (tb_recebimento_item.rit_origem_numero = tb_bordero_recebimento.bdr_id) ');
    Query.SQL.Add(' where                                                                                             ');
    Query.SQL.Add('    (                                                                                              ');
    Query.SQL.Add('       (tb_recebimento_item.rit_empresa = :rit_empresa)                                            ');
    Query.SQL.Add('    and                                                                                            ');
    Query.SQL.Add('       (tb_recebimento_item.rit_recebimento = :rit_recebimento)                                    ');
    Query.SQL.Add('    )                                                                                              ');
    Query.ParamByName('rit_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('rit_recebimento').AsInteger := pRecebimento;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vDescRecebimento := 'DEBITO: ' +
                          FormatCurr('#,##0.00', Query.FieldByName('bdr_valor_total_receber').AsCurrency) +
                          ' ' +
                          'PAGO: ' +
                          FormatCurr('#,##0.00', Query.FieldByName('bdr_valor_recebido_total').AsCurrency);
    end
    else  //Descrição do restante
    if not(DMBorderoRecebimento.fdqryBORDERO_RECEBIMENTO_CONFIGBRC_DESCRICAO_RESTANTE.AsString = EmptyStr) then
      vDescRecebimento := DMBorderoRecebimento.fdqryBORDERO_RECEBIMENTO_CONFIGBRC_DESCRICAO_RESTANTE.AsString
    else
      vDescRecebimento := 'COMPRA EFETUADA';
  finally
    FreeAndNil(Query);
  end;
end;

procedure ImprimirItensComprasRecebimentos(pRec, pID: Integer);
var
  vLinha, vQuebra: Integer;
  vTotalItens: Currency;
  objRepresentada: TRepresentada;
begin
//  try
//    try
//      // Preparo o relatório
//      vImpRel := TStringList.Create;
//      // Busco os dados do cliente
//      objRepresentada := UClassCliente.RetornarDadosCliente(pID);
//      // Abro as tabelas necessarias
//      UClassBorderoRecebimento.AbrirQueryReciboPagamento(pRec, pID);
//      // Imprimo os itens
//      if (DMBorderoRecebimento.fdqryReciboPagamento.RecordCount > 0) then
//      begin
//        with DMBorderoRecebimento do
//        begin
//          with ACBrPrinter do
//          begin
//            // Ativo o componente
//            UClassBorderoRecebimento.PreparaPosPrinter;
//            // Cabecalho
//            vImpRel.Add('</zera>');
//            vImpRel.Add('</ce>' + '<e><c>' +
//              copy(TGlobal.GetInstance.EmpFantasia, 1, 27) + '</e></c>');
//            vImpRel.Add(copy(TGlobal.GetInstance.EmpEndereco + ' ' +
//              TGlobal.GetInstance.EmpNumero, 1, 48));
//            vImpRel.Add(copy(TGlobal.GetInstance.CidNome + ' - ' +
//              TGlobal.GetInstance.EstSigla + ' - ' +
//              TGlobal.GetInstance.EmpCep, 1, 48));
//            vImpRel.Add(TGlobal.GetInstance.EmpTelefone + '</ae></fn>');
//            vImpRel.Add('------------------------------------------------');
//
//            vImpRel.Add('</ce>' + '<e><c>' + 'RELACAO ITENS COMPRADOS' +
//              '</e></c>' + '</ae></fn>');
//
//            vImpRel.Add('</zera>');
//            vImpRel.Add('------------------------------------------------');
//            vImpRel.Add('Data emissao: ' + FormatDateTime('DD/MM/YYYY',
//              UClassGlobal.getDate) + StringOfChar(' ', 2) +
//              FormatDateTime('HH:MM:SS', UClassGlobal.getNow));
//            vImpRel.Add('------------------------------------------------');
//            // Dados do Cliente
//            vImpRel.Add(copy('Cliente: ' + IntToStr(objCliente.CliId) + ' - ' +
//              objCliente.CliRSocialNome, 1, 47));
//            vImpRel.Add(copy(objCliente.CliEndereco + ' ' +
//              objCliente.CliNumero, 1, 60));
//            vImpRel.Add(copy(objCliente.CliBairro + ' - ' +
//              objCliente.CliCidade.CidNome, 1, 60));
//            vImpRel.Add(copy(objCliente.CliCidade.CidUF + ' - ' +
//              objCliente.CliCep + ' - ' + 'TEL: ' +
//              objCliente.CliTelefone, 1, 60));
//            vImpRel.Add('------------------------------------------------');
//            // Cabecalho dos itens
//            vImpRel.Add('DT EMISSAO' + StringOfChar(' ', 2) +
//              'DESCRICAO DO PRODUTO');
//            vImpRel.Add('CODIGO' + StringOfChar(' ', 10) + 'QTDE' +
//              StringOfChar(' ', 5) + 'UNITARIO' + StringOfChar(' ', 5) +
//              'TOTAL ITEM');
//            vImpRel.Add('------------------------------------------------');
//            // Itens
//            fdmmtImprimeItensComprasBordero.FetchAll;
//            fdmmtImprimeItensComprasBordero.First;
//            while not(fdmmtImprimeItensComprasBordero.Eof) do
//            begin
//              // 1ª Linha
//              vImpRel.Add(copy(FormatDateTime('DD/MM/YYYY',
//                fdmmtImprimeItensComprasBorderoDT_EMISSAO.AsDateTime) + '  ' +
//                fdmmtImprimeItensComprasBorderoDESCRICAO.AsString, 1, 48));
//
//              // 2ª Linha
//              vImpRel.Add(FormatFloat('000000',
//                fdmmtImprimeItensComprasBorderoCODIGO.AsInteger) +
//                StringOfChar(' ', 4) +
//                TGlobal.GetInstance.PreencherEspacoEsquerda
//                (FormatFloat('###,##0.00',
//                fdmmtImprimeItensComprasBorderoQUANTIDADE.AsCurrency), ' ', 10)
//                + StringOfChar(' ', 3) +
//                TGlobal.GetInstance.PreencherEspacoEsquerda
//                (FormatFloat('###,##0.00',
//                fdmmtImprimeItensComprasBorderoVALOR_UNITARIO.AsCurrency), ' ',
//                10) + StringOfChar(' ', 5) +
//                TGlobal.GetInstance.PreencherEspacoEsquerda
//                (FormatFloat('###,##0.00',
//                fdmmtImprimeItensComprasBorderoVALOR_TOTAL.AsCurrency),
//                ' ', 10));
//
//              // Proximo registro
//              fdmmtImprimeItensComprasBordero.Next;
//            end;
//            // Rodape
//            vImpRel.Add('------------------------------------------------');
//            vImpRel.Add('VALOR MARCADO ' + StringOfChar(' ', 24) +
//              TGlobal.GetInstance.PreencherEspacoEsquerda
//              (FormatFloat('###,##0.00',
//              DMBorderoRecebimento.fdqryReciboPagamentoBDR_VALOR_TOTAL_RECEBER.
//              AsCurrency), ' ', 10));
//
//            vImpRel.Add('VALOR RECEBIDO ' + StringOfChar(' ', 23) +
//              TGlobal.GetInstance.PreencherEspacoEsquerda
//              (FormatFloat('###,##0.00',
//              DMBorderoRecebimento.fdqryReciboPagamentoBDR_VALOR_RECEBIDO_TOTAL.
//              AsCurrency), ' ', 10));
//
//            If (DMBorderoRecebimento.fdqryReciboPagamentoBRD_TROCO.
//              AsCurrency > 0) then
//            begin
//              vImpRel.Add('TROCO ' + StringOfChar(' ', 32) +
//                TGlobal.GetInstance.PreencherEspacoEsquerda
//                (FormatFloat('###,##0.00',
//                DMBorderoRecebimento.
//                fdqryReciboPagamentoBDR_VALOR_RECEBIDO_TOTAL.AsCurrency -
//                DMBorderoRecebimento.
//                fdqryReciboPagamentoBDR_VALOR_TOTAL_RECEBER.AsCurrency),
//                ' ', 10));
//            end;
//
//            if (DMBorderoRecebimento.fdqryValorAbertoClienteVALOR_ABERTO.
//              AsCurrency > 0) then
//            begin
//              vImpRel.Add('RESTANTE ' + StringOfChar(' ', 29) +
//                TGlobal.GetInstance.PreencherEspacoEsquerda
//                (FormatFloat('###,##0.00',
//                DMBorderoRecebimento.fdqryValorAbertoClienteVALOR_ABERTO.
//                AsCurrency), ' ', 10));
//            end;
//
//            vImpRel.Add('------------------------------------------------');
//            vImpRel.Add('</ce>' + '*** OBRIGADO PELA PREFERENCIA ***');
//            vImpRel.Add('*** VOLTE SEMPRE! ***' + '</ae></fn>');
//            vImpRel.Add(' ');
//            vImpRel.Add(' ');
//            vImpRel.Add(' ');
//            Imprimir(vImpRel.Text, True);
//            CortarPapel(True);
//            DMBorderoRecebimento.fdqryItensReciboPagamento.Close;
//          end;
//        end;
//      end;
//    except
//      on E: Exception do
//      begin
//        raise Exception.Create('Erro Baixar Recebimento' + E.Message);
//      end;
//    end;
//  finally
//    FreeAndNil(vImpRel);
//    FreeAndNil(objCliente);
//  end;
end;

function SelecionaItensComprasRecebimentosFast(pIdBordero: Integer): Integer;
var
  Query, QueryRecebimentos: TFDQuery;
  vContador: Integer;
begin
  Result := 0;
  vContador := 0;

  Query := TFDQuery.Create(nil);
  Query.Connection := DMBase.fdconBase;
  Query.Transaction := DMBorderoRecebimento.fdtrnsBorderoRecebimento;

  QueryRecebimentos := TFDQuery.Create(nil);
  QueryRecebimentos.Connection := DMBase.fdconBase;
  QueryRecebimentos.Transaction :=
    DMBorderoRecebimento.fdtrnsBorderoRecebimento;

  // Liberando Memory table
  DMBorderoRecebimento.fdmmtImprimeItensComprasBordero.Close;
  DMBorderoRecebimento.fdmmtImprimeItensComprasBordero.Open;
  DMBorderoRecebimento.fdmmtImprimeItensComprasBordero.EmptyDataSet;

  try
    with QueryRecebimentos do
    begin
      Close;
      SQL.Clear;
      SQL.Add('select                                                                                                                                                                                                                ');
      SQL.Add('    tb_bordero_recebimento_item.bri_recebimento,                                                                                                                                                                      ');
      SQL.Add('    coalesce(tb_recebimento.rec_id_origem, 0) as rec_id_origem,                                                                                                                                                        ');
      SQL.Add('    tb_recebimento.rec_id,                                                                                                                                                                                            ');
      SQL.Add('    tb_recebimento.rec_valor,                                                                                                                                                                                         ');
      SQL.Add('    tb_bordero_recebimento_item.bri_valor_aberto,                                                                                                                                                                     ');
      SQL.Add('    tb_bordero_recebimento_item.bri_valor_recebido,                                                                                                                                                                   ');
      SQL.Add('    tb_recebimento.rec_dt_emissao,                                                                                                                                                                                    ');
      SQL.Add('    tb_recebimento.rec_origem,                                                                                                                                                                                        ');
      SQL.Add('    tb_cliente.cli_rsocial_nome,                                                                                                                                                                                      ');
      SQL.Add('    tb_bordero_recebimento.bdr_cliente,                                                                                                                                                                               ');
      SQL.Add('    cast(tb_recebimento.rec_observacao as varchar(1000)) as rec_observacao                                                                                                                                             ');
      SQL.Add('from tb_bordero_recebimento_item                                                                                                                                                                                      ');
      SQL.Add('   left outer join tb_recebimento on (tb_bordero_recebimento_item.bri_recebimento = tb_recebimento.rec_id) and (tb_bordero_recebimento_item.bri_empresa = tb_recebimento.rec_empresa)                                 ');
      SQL.Add('   left outer join tb_bordero_recebimento on (tb_bordero_recebimento_item.bri_empresa = tb_bordero_recebimento.bdr_empresa) and (tb_bordero_recebimento_item.bri_bordero_recebimento = tb_bordero_recebimento.bdr_id) ');
      SQL.Add('   left outer join tb_cliente on (tb_bordero_recebimento.bdr_empresa = tb_cliente.cli_empresa) and (tb_bordero_recebimento.bdr_cliente = tb_cliente.cli_id)                                                           ');
      SQL.Add('where                                                                                                                                                                                                                 ');
      SQL.Add('   (                                                                                                                                                                                                                  ');
      SQL.Add('      (tb_bordero_recebimento_item.bri_empresa = :bri_empresa)                                                                                                                                                              ');
      SQL.Add('   and                                                                                                                                                                                                                ');
      SQL.Add('      (tb_bordero_recebimento_item.bri_bordero_recebimento = :bri_bordero_recebimento)                                                                                                                                ');
//      SQL.Add('   and                                                                                                                                                                                                                ');
//      SQL.Add('      (tb_bordero_recebimento_item.bri_valor_recebido > 0)                                                                                                                                                            ');
      SQL.Add('   )                                                                                                                                                                                                                  ');
      ParamByName('bri_empresa').AsInteger := TGlobal.GetInstance.EmpId;
      ParamByName('bri_bordero_recebimento').AsInteger := pIdBordero;

//      SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqlrecitens.txt');

      Open;

      if (RecordCount > 0) then
      begin
        First;
        while not(Eof) do
        begin
          try
            vContador := vContador + 1;

            vHint := TGlobal.GetInstance.MensagemAviso('AGUARDE. FILTRANDO REGISTRO... ' +
                                                       FormatFloat('####0', vContador) +
                                                       ' de ' +
                                                       FormatFloat('####0', RecordCount)
                                                       , 0);

//            if (FieldByName('rec_valor').AsCurrency = FieldByName('bri_valor_aberto').AsCurrency) then
//            begin
              Query.Close;
              Query.SQL.Clear;
              Query.SQL.Add('select                                                                                                                               ');
              Query.SQL.Add('  pcc_dt_emissao,                                                                                                                    ');
              Query.SQL.Add('  pcc_produto,                                                                                                                       ');
              Query.SQL.Add('  pcc_descricao,                                                                                                                     ');
              Query.SQL.Add('  sum(coalesce(pcc_quantidade, 0)) as pcc_quantidade,                                                                                ');
              Query.SQL.Add('  sum(coalesce(pcc_vlr_unitario, 0)) as pcc_vlr_unitario,                                                                            ');
              Query.SQL.Add('  sum(coalesce(pcc_vlr_item, 0)) as pcc_vlr_item                                                                                     ');
              Query.SQL.Add('from sp_produto_comprado_cliente(:pEmpresa, :pCodigo, :pIdOrigem, :pFiltrarCP, :pFiltrarOR, :pFiltrarPV) ');
              Query.SQL.Add('group by pcc_dt_emissao,                                                                                                             ');
              Query.SQL.Add('         pcc_produto,                                                                                                                ');
              Query.SQL.Add('         pcc_descricao                                                                                                               ');
              Query.ParamByName('pEmpresa').AsInteger := TGlobal.GetInstance.EmpId;
              Query.ParamByName('pCodigo').AsInteger := FieldByName('bdr_cliente').AsInteger;
              Query.ParamByName('pIdOrigem').AsInteger := FieldByName('rec_id_origem').AsInteger;
              Query.ParamByName('pFiltrarCP').AsString := IfThen(FieldByName('rec_origem').AsString = 'CP.FISCAL', 'S', 'N');
              Query.ParamByName('pFiltrarOR').AsString := IfThen(FieldByName('rec_origem').AsString = 'ORCAMENTO', 'S', 'N');
              Query.ParamByName('pFiltrarPV').AsString := IfThen(FieldByName('rec_origem').AsString = 'VENDA', 'S', 'N');

//              Query.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sql.txt');

              Query.Open;

              if (Query.RecordCount > 0) then
              begin
                while not(Query.Eof) do
                begin
                  with DMBorderoRecebimento do
                  begin
                    if not fdmmtImprimeItensComprasBordero.Locate('DT_EMISSAO; ORIGEM; CODIGO', VarArrayOf([FieldByName('rec_dt_emissao').AsDateTime, FieldByName('rec_id_origem').AsString, Query.FieldByName('pcc_produto').AsInteger]), []) then
                    begin
                      fdmmtImprimeItensComprasBordero.Insert;
                      fdmmtImprimeItensComprasBorderoDT_EMISSAO.AsDateTime := FieldByName('rec_dt_emissao').AsDateTime;
                      fdmmtImprimeItensComprasBorderoORIGEM.AsString := FieldByName('rec_origem').AsString;
                      fdmmtImprimeItensComprasBorderoID_ORIGEM.AsInteger := FieldByName('rec_id').AsInteger;
                      fdmmtImprimeItensComprasBorderoOBSERVACAO.AsString := FieldByName('rec_observacao').AsString;
                      fdmmtImprimeItensComprasBorderoCODIGO.AsInteger := Query.FieldByName('pcc_produto').AsInteger;
                      fdmmtImprimeItensComprasBorderoDESCRICAO.AsString := Query.FieldByName('pcc_descricao').AsString;
                      fdmmtImprimeItensComprasBorderoQUANTIDADE.AsCurrency := Query.FieldByName('pcc_quantidade').AsCurrency;
                      { Se usar o valor unitário observa-se diferença no total do item devido a descontos }
                      fdmmtImprimeItensComprasBorderoVALOR_UNITARIO.AsCurrency := Query.FieldByName('pcc_vlr_item').AsCurrency / Query.FieldByName('pcc_quantidade').AsCurrency;
                      fdmmtImprimeItensComprasBorderoVALOR_TOTAL.AsCurrency :=  Query.FieldByName('pcc_vlr_item').AsCurrency;
                      fdmmtImprimeItensComprasBordero.Post;
                    end;
                  end;
                  Query.Next;
                end;
              end
              else
              begin
                with DMBorderoRecebimento do
                begin
                  fdmmtImprimeItensComprasBordero.Insert;
                  fdmmtImprimeItensComprasBorderoDT_EMISSAO.AsDateTime := FieldByName('REC_DT_EMISSAO').AsDateTime;
                  fdmmtImprimeItensComprasBorderoORIGEM.AsString := FieldByName('REC_ORIGEM').AsString;
                  fdmmtImprimeItensComprasBorderoID_ORIGEM.AsInteger := FieldByName('REC_ID').AsInteger;
                  fdmmtImprimeItensComprasBorderoCODIGO.AsInteger := 9999;
                  //Descrição do restante
                  if not(DMBorderoRecebimento.fdqryBORDERO_RECEBIMENTO_CONFIGBRC_DESCRICAO_RESTANTE.AsString = EmptyStr) then
                    fdmmtImprimeItensComprasBorderoDESCRICAO.AsString := DMBorderoRecebimento.fdqryBORDERO_RECEBIMENTO_CONFIGBRC_DESCRICAO_RESTANTE.AsString
                  else
                    fdmmtImprimeItensComprasBorderoDESCRICAO.AsString := 'COMPRA EFETUADA';
                  fdmmtImprimeItensComprasBorderoQUANTIDADE.AsCurrency := 1;
                  fdmmtImprimeItensComprasBorderoVALOR_UNITARIO.AsCurrency := FieldByName('rec_valor').AsCurrency;
                  fdmmtImprimeItensComprasBorderoVALOR_TOTAL.AsCurrency := FieldByName('rec_valor').AsCurrency;
                  fdmmtImprimeItensComprasBordero.Post;
                end;

              end;
//            end
//            else
//            begin
//              with DMBorderoRecebimento do
//              begin
//                fdmmtImprimeItensComprasBordero.Insert;
//                fdmmtImprimeItensComprasBorderoDT_EMISSAO.AsDateTime :=
//                  FieldByName('REC_DT_EMISSAO').AsDateTime;
//                fdmmtImprimeItensComprasBorderoORIGEM.AsString :=
//                  FieldByName('REC_ORIGEM').AsString;
//                fdmmtImprimeItensComprasBorderoID_ORIGEM.AsInteger :=
//                  FieldByName('REC_ID').AsInteger;
//                fdmmtImprimeItensComprasBorderoDESCRICAO.AsString :=
//                  'RESTANTE DO RECEBIMENTO ' + FieldByName('REC_ID').AsString;
//                fdmmtImprimeItensComprasBorderoVALOR_TOTAL.AsCurrency :=
//                  FieldByName('bri_valor_aberto').AsCurrency;
//                fdmmtImprimeItensComprasBordero.Post;
//              end;
//            end;
          finally
            FreeAndNil(vHint);
          end;

          Next;
        end;
      end;
    end;
  finally
    Result := DMBorderoRecebimento.fdmmtImprimeItensComprasBordero.RecordCount;
    FreeAndNil(Query);
    FreeAndNil(QueryRecebimentos);
  end;
end;

procedure ImprimirItensComprasRecebimentosFast(pIdBordero, pID: Integer);
begin
  // Abrir Query Filtrando
  UClassBorderoRecebimento.AbrirQueryReciboPagamento(pIdBordero, pID);
  if (DMBorderoRecebimento.fdqryReciboPagamento.RecordCount > 0) then
  begin
    try
      if FileExists
        (DMBorderoRecebimento.
        fdqryBORDERO_RECEBIMENTO_CONFIGBRC_ARQUIVO_IMPRESSAO_ITENS.AsString)
      then
      begin
        DMBorderoRecebimento.fdmmtImprimeItensComprasBordero.FetchAll;
        DMBorderoRecebimento.fdmmtImprimeItensComprasBordero.Refresh;

        // Abro o arquivo para impressão
        with DMBorderoRecebimento.frxItensComprados do
        begin
          Clear;
          LoadFromFile
            (DMBorderoRecebimento.
            fdqryBORDERO_RECEBIMENTO_CONFIGBRC_ARQUIVO_IMPRESSAO_ITENS.
            AsString);
          // PrintOptions.PrintMode := pmSplit;
          variables['vMostraDados'] := QuotedStr('S');
          variables['vEmpresa'] := QuotedStr(TGlobal.GetInstance.EmpFantasia);
          variables['vDadosEmpresa'] := TGlobal.GetInstance.EmpEndereco + ', ' +
            TGlobal.GetInstance.EmpNumero + sLineBreak +
            TGlobal.GetInstance.CidNome + ' - ' + TGlobal.GetInstance.EstSigla +
            ' - ' + TGlobal.GetInstance.FormatarCampo('CEP',
            TGlobal.GetInstance.EmpCep) + sLineBreak +
            TGlobal.GetInstance.FormataTelefone
            (TGlobal.GetInstance.EmpTelefone);

          // Mostrar opção para escolher a impressora
          if (DMBorderoRecebimento.
            fdqryBORDERO_RECEBIMENTO_CONFIGBRC_MOSTRAR_IMPRESSORA.AsString = 'N')
          then
            PrintOptions.ShowDialog := False
          else
            PrintOptions.ShowDialog := True;

          // Mostrar Preview
          if (DMBorderoRecebimento.
            fdqryBORDERO_RECEBIMENTO_CONFIGBRC_MOSTRAR_PREVIEW.AsString = 'N')
          then
          begin
            PrepareReport();
            Print;
          end
          else
            ShowReport();
        end;
      end
      else
      begin
        MessageDlg('Impressão não configurada. Faltando o arquivo (.fr3).',
          mtError, [mbOK], 0);
      end;
    finally
      UClassBorderoRecebimento.FecharQueryReciboPagamento;
    end;
  end;
end;

procedure PreparaPosPrinter;
begin
  DMBorderoRecebimento.ACBrPrinter.Desativar;
  DMBorderoRecebimento.ACBrPrinter.Modelo :=
    TACBrPosPrinterModelo(TGlobal.GetInstance.ImpModeloPosPrinter);
  DMBorderoRecebimento.ACBrPrinter.Porta :=
    TGlobal.GetInstance.ImpPadraoPosPrinter;
  DMBorderoRecebimento.ACBrPrinter.Ativar;
end;

function RetornaCaixaConfigurado(): Integer;
var
  vArquivoINI: TIniFile;
  vCaminhoINI: string;
  vECF, vSerieNFCe: Integer;
begin
  vCaminhoINI := ExtractFilePath(Application.ExeName) + 'ECF\' + TGlobal.GetInstance.EmpCnpj + '\ConfiguraORC.Ini';
  if not FileExists(vCaminhoINI) then
    Exit;
  vArquivoINI := TIniFile.Create(vCaminhoINI);
  try
    vECF := vArquivoINI.ReadInteger('ECF', 'Ecf_ID', vECF);
  finally
    FreeAndNil(vArquivoINI);
  end;

  Result := vECF;
end;

function RetornarValorAberto(pRecebimento: integer): Currency;
var
  Query: TFDQuery;
begin
  Result := 0;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBorderoRecebimento.fdtrnsBorderoRecebimento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                 ');
    Query.SQL.Add('    (select coalesce(valor_aberto, 0) from sp_recebimento_aberto(tb_recebimento.rec_empresa, tb_recebimento.rec_id, current_date)) as VALOR_ABERTO ');
    Query.SQL.Add('from tb_recebimento                                    ');
    Query.SQL.Add('where                                                  ');
    Query.SQL.Add('    (tb_recebimento.rec_empresa = :rec_empresa)        ');
    Query.SQL.Add('  and                                                  ');
    Query.SQL.Add('    (tb_recebimento.rec_id = :rec_id)                  ');

    Query.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('rec_id').AsInteger := pRecebimento;
    Query.Open;
    Result := Query.FieldByName('VALOR_ABERTO').AsCurrency;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AtualizarVencimentoRecebimento(pRecebimento: Integer; vVencimento: TDate);
var
  Query: TFDQuery;
begin
  // Gravar valor de Juros no Campo se Houver cobranca
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBorderoRecebimento.fdtrnsBorderoRecebimento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('update tb_recebimento                                   ');
    Query.SQL.Add('set tb_recebimento.rec_dt_vencimento = :dt_vcto         ');
    Query.SQL.Add('where                                                   ');
    Query.SQL.Add('  (tb_recebimento.rec_empresa = :rec_empresa)           ');
    Query.SQL.Add('  and (tb_recebimento.rec_id = :rec_id)                 ');
    Query.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('rec_id').AsInteger := pRecebimento;
    Query.ParamByName('dt_vcto').AsDate := vVencimento;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AtualizarCobrarJurosCliente(pRecebimento: integer; pValor: string);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBorderoRecebimento.fdtrnsBorderoRecebimento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update tb_recebimento                             ');
    Query.SQL.Add(' set tb_recebimento.rec_cobrar_juros = :pValor     ');
    Query.SQL.Add(' where                                             ');
    Query.SQL.Add('     (tb_recebimento.rec_empresa = :rec_empresa)   ');
    Query.SQL.Add('   and                                             ');
    Query.SQL.Add('     (tb_recebimento.rec_id = :rec_id)             ');
    Query.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('rec_id').AsInteger := pRecebimento;
    Query.ParamByName('pValor').AsString := pValor;
    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

procedure IncluirRecebimentosBordero(pRegistros: TCxGridDBTableView);
var
  Query: TFDQuery;
  vValue, vValorJuros, vMulta: Currency;
  vJuros: String;
  vRec, vDias, I: Integer;
begin
  // Incluir Recebimento no Borderô
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DmBase.fdconBase;
    Query.Transaction := DMBorderoRecebimento.fdtrnsBorderoRecebimento;

    for I := 0 to pRegistros.Controller.SelectedRecordCount - 1 do
    begin
      vValue := Currency(pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex,
        pRegistros.GetColumnByFieldName('VALOR_ABERTO').Index]);
      vRec := Integer(pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex,
        pRegistros.GetColumnByFieldName('REC_ID').Index]);
      try
      vJuros := String(pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex,
        pRegistros.GetColumnByFieldName('REC_COBRAR_JUROS').Index]);
      except
        vJuros := 'N';
      end;
      try
      vValorJuros := Currency(pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex,
        pRegistros.GetColumnByFieldName('JUROS_ABERTO').Index]);
      except
      vValorJuros := 0;
      end;
      try
      vMulta := Currency(pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex,
        pRegistros.GetColumnByFieldName('REC_VALOR_MULTA').Index]);
      except
      vMulta := 0;
      end;
      try
      vDias := Integer(pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex,
        pRegistros.GetColumnByFieldName('DIAS_ATRASO').Index]);
      except
      vDias := 0;
      end;
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add('insert into tb_bordero_recebimento_item (bri_empresa, bri_bordero_recebimento, bri_sequencial, bri_recebimento, ');
      Query.SQL.Add('  bri_valor_recebimento, bri_valor_aberto, bri_valor_recebido, bri_valor_juros, bri_valor_multa)                ');
      Query.SQL.Add('values (:bri_empresa, :bri_bordero_recebimento, :bri_sequencial, :bri_recebimento, :bri_valor_aberto,           ');
      Query.SQL.Add('        :bri_valor_recebimento, :bri_valor_recebido, :bri_valor_juros, :bri_valor_multa)                        ');
      Query.ParamByName('bri_empresa').AsInteger := TGlobal.GetInstance.EmpId;
      Query.ParamByName('bri_bordero_recebimento').AsInteger := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsInteger;
      Query.ParamByName('bri_sequencial').AsInteger := SequencialBorderoRecebimentoItem(DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsInteger);
      Query.ParamByName('bri_recebimento').AsInteger := vRec;
      Query.ParamByName('bri_valor_aberto').AsCurrency := vValue;
      Query.ParamByName('bri_valor_recebimento').AsCurrency := vValue;
      if (vJuros = 'S') then
      begin
        Query.ParamByName('bri_valor_juros').AsCurrency := vValorJuros;
        Query.ParamByName('bri_valor_multa').AsCurrency := iif(vDias > 0, vMulta, 0);
      end
      else
      begin
        Query.ParamByName('bri_valor_juros').AsCurrency := 0;
        Query.ParamByName('bri_valor_multa').AsCurrency := 0;
      end;
      Query.ParamByName('bri_valor_recebido').AsCurrency := 0;
      Query.ExecSQL;

    end;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;


end.
