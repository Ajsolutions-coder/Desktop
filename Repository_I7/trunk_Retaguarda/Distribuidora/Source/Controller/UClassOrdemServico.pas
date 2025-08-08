unit UClassOrdemServico;

interface

uses UClassGlobal, UDMBase, UDMOrdemServico, System.SysUtils, FireDAC.Comp.Client, db,
     Vcl.Dialogs, frxClass, frxPrinter, Vcl.Controls, Forms;

  procedure AbrirQueryLista;
  procedure FecharQueryLista();
  procedure FiltrarQueryOrdemServico(pStatus, pNumeroOs, pCliente, pTecnico, pQualData: string; pDataInicial, pDataFinal: TDate);
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  procedure AbrirQueryLookups();
  procedure FecharQueryLookups();
  procedure CalcularValorOrdemServico(Acao: string);
  procedure MovimentarEstoqueNormal(pAcao : string);

  // Itens
  procedure AbrirQueryListaItens(pAberturaItem: TParametro);
  procedure AtualizarQueryListaItens(pAberturaItem: TParametro);
  procedure FecharQueryListaItens();
  procedure FinalizarCadastroItem(Botao, Acao: string);
  procedure IniciarCadastroItem(Acao: string; pAbertura: TParametro);
  procedure AbrirQueryItem(pAbertura: TParametro);
  function SequencialOSItem(pOrdemServico: Integer): Integer;
  procedure ExcluirOrdemServicoItem(pOrdemServico: integer);
  procedure CalcularOrdemServicoItem(Acao: string);
  procedure ImprimirOS(pAbertura: TParametro);

  //Financeiro
  procedure AbrirQueryListaRecebimentos(pAberturaItem: TParametro);
  procedure AtualizarQueryListaRecebimentos(pAberturaItem: TParametro);
  procedure FecharQueryListaRecebimentos();
  procedure AbrirQueryValores();
  procedure FecharQueryValores();

  procedure AbrirQueryListaCheques(pAberturaItem: TParametro);
  procedure AtualizarQueryListaCheques(pAberturaItem: TParametro);
  procedure FecharQueryListaCheques();
  procedure GerarFinanceiro();
  procedure GerarRecebimentos(pFormaPagto, pIdOrigem, pCliente, pVendedor: integer; pOrigem, pDocumento, pObservacao, pSistema: string; pObjEspecieMoeda: array of TEspecieMoeda; pValorTotal, pValorEntrada, pValorComissao: Currency);
  procedure ExcluiFinanceiro();

  //Faturamento
  procedure MarcarOS(str: string);
  procedure AbrirQuerySelecionarOS(pAbertura: TParametro);
  procedure FecharQuerySelecionarOS;
  procedure FiltrarQuerySelecionarOS(pCliente: Integer; pDataInicial, pDataFinal: TDate);
  procedure FaturarOS(pIdOS : integer); //Criado para faturar lotes de OS.
  procedure MensagemFaturarOS(pIdOS : Integer; pMensagem : string);

  // CONFIGURAÇão
  procedure AbrirQueryConf();
  procedure FecharQueryConf();
  procedure IniciarCadastroConf();
  procedure FinalizarCadastroConf(Botao: string);

  procedure GerarPedidoVenda();

  //IMPRIMIR OS
  procedure AbrirQueryIMPRIMIR_OS(pOs: Integer);
  procedure FecharQueryIMPRIMIR_OS();

  //Relatório
  procedure AbrirQueryRelOS(pDataInicial, pDataFinal: TDate; pStatus, pTipoData, pVendedor, pCliente, pQuebra, pTipoServ, pFinanceiro: string);
  procedure AbrirQueryRelOSItens(pDataInicial, pDataFinal: TDate; pStatus, pTipoData, pVendedor, pCliente, pQuebra, pTipoServ, pFinanceiro: string);
  procedure AbrirQueryRelOSDetalhada(pDataInicial, pDataFinal: TDate; pStatus, pProduto, pTipoServico, pCliente: string);
  procedure FecharQueryRelOS;

  procedure AbrirQueryListaPreVenda(pAberturaItem: TParametro);
  function VerificaSeExistePreVenda(pCodigo: Integer): Boolean;
  procedure InserirTabelaPreVenda(pCodigo: integer);
  procedure DeletarRegistroTabelaPreVenda(pPreVenda: integer);
  procedure AbrirQueryListaSetorFaturar(pAberturaItem: TParametro);
  procedure CarregarSetorFaturar();
  procedure AlterarSelecaoSetorFaturar();
  procedure AlterarMedidasSetor(pSetor: Integer; pMedidas: string);
  procedure MarcarSetorFaturar(pValor: string);
  function RetornarUltimoSetor(pQualCampo: string): string;

  var
    // Querys para Lançar a Auditoria
    QryAnterior, QryNovo: TFDQuery;
    QryAnteriorConf, QryNovoConf: TFDQuery;
    QryItemAnterior, QryItemNovo: TFDQuery;
    vAcaoManutencao: string; // Variavel que vai controlar a Ação do formulario de Manutenção
                             // Importante para verificar se Manutenção Abriu como Edição grava Auditoria dos Itens

implementation

uses UClassCliente, UClassTecnico, UClassRecebimento, UClassChequeRecebido,
  UClassProduto, UClassAuditoria, UClassPedidoVenda,
  UClassNaturezaOperacao, UClassPecaCliente, UClassFormaPagto, UClassSetorMov, UManSetorMov;

procedure AbrirQueryLista;
begin
  DMOrdemServico.fdqryLISTA_ORDEM_SERVICO.ParamByName('os_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrdemServico.fdqryLISTA_ORDEM_SERVICO.ParamByName('os_dt_emissao').AsDate := getDate;
  DMOrdemServico.fdqryLISTA_ORDEM_SERVICO.Open();
end;

procedure FecharQueryLista;
begin
  DMOrdemServico.fdqryLISTA_ORDEM_SERVICO.Close;
  if (DMOrdemServico.fdtrnsOrdemServico.Active) then
    DMOrdemServico.fdtrnsOrdemServico.Commit;
end;

procedure FiltrarQueryOrdemServico(pStatus, pNumeroOs, pCliente, pTecnico, pQualData: string; pDataInicial, pDataFinal: TDate);
var
  SqlPadrao: String;
begin
  DMOrdemServico.fdqryLISTA_ORDEM_SERVICO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMOrdemServico.fdqryLISTA_ORDEM_SERVICO);
  DMOrdemServico.fdqryLISTA_ORDEM_SERVICO.SQL.Clear;
  DMOrdemServico.fdqryLISTA_ORDEM_SERVICO.SQL.Add(SqlPadrao);
  DMOrdemServico.fdqryLISTA_ORDEM_SERVICO.SQL.Add(' where (tb_ordem_servico.os_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');

  if (pStatus <> EmptyStr) then
    DMOrdemServico.fdqryLISTA_ORDEM_SERVICO.SQL.Add(' and (tb_ordem_servico.os_status = ''' + pStatus + ''')' );

  if (pNumeroOs <> EmptyStr) then
    DMOrdemServico.fdqryLISTA_ORDEM_SERVICO.SQL.Add(' and (tb_ordem_servico.os_id = ' + pNumeroOs + ')' );

  if (pCliente <> EmptyStr) then
    DMOrdemServico.fdqryLISTA_ORDEM_SERVICO.SQL.Add(' and (tb_ordem_servico.os_cliente = ' + pCliente + ')' );

  if (pTecnico <> EmptyStr) then
    DMOrdemServico.fdqryLISTA_ORDEM_SERVICO.SQL.Add(' and (tb_ordem_servico.os_tecnico = ' + pTecnico  + ')' );

  if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial) and (pQualData = 'EMISSAO')) then
    DMOrdemServico.fdqryLISTA_ORDEM_SERVICO.SQL.Add(' and (tb_ordem_servico.os_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );

  if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial) and (pQualData = 'PREVISTA')) then
    DMOrdemServico.fdqryLISTA_ORDEM_SERVICO.SQL.Add(' and (tb_ordem_servico.os_dt_prevista between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );

  if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial) and (pQualData = 'ENTREGA')) then
    DMOrdemServico.fdqryLISTA_ORDEM_SERVICO.SQL.Add(' and (tb_ordem_servico.os_dt_entrega between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );

  if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial) and (pQualData = 'FATURAMENTO')) then
    DMOrdemServico.fdqryLISTA_ORDEM_SERVICO.SQL.Add(' and (tb_ordem_servico.os_dt_faturamento between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );

  DMOrdemServico.fdqryLISTA_ORDEM_SERVICO.SQL.Add(' order by tb_ordem_servico.os_id desc');
  DMOrdemServico.fdqryLISTA_ORDEM_SERVICO.Open();
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  mensagem: string;
  vOSID, vOSDesc: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vOSID   := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsString;
    vOSDesc := 'O.S P/: ' + UClassCliente.RetornarDadosCliente(DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_CLIENTE.AsInteger).CliRSocialNome;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') or (Acao = 'F') then
    begin
      // Calcular totais OS se em edição
      if (Acao <> 'V') then
        UClassOrdemServico.CalcularValorOrdemServico(Acao);

      // Gravar Estoque e Movimentações dos serviços
      if (Acao = 'I') or (Acao = 'A') then
      begin
        if (DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_STATUS.AsString = 'A') and
           (DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_DT_ENTREGA.AsDateTime > 0)
        then
          DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_STATUS.AsString := 'E'
        else
        if (DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_STATUS.AsString = 'E') and
           not(DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_DT_ENTREGA.AsDateTime > 0)
        then
          DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_STATUS.AsString := 'A';

        if (DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_DT_ENTREGA.AsDateTime > 0) then
          DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_STATUS.AsString := 'E';
      end
      else
      if (Acao = 'F') then
      begin
        UClassOrdemServico.MovimentarEstoqueNormal(Acao);

        if not(DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_DT_ENTREGA.AsDateTime > 0) then
          DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_DT_ENTREGA.AsDateTime := getDate;

        if not(DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_HR_ENTREGA.AsDateTime > 0) then
          DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_HR_ENTREGA.AsDateTime := Time;

        DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_DT_FATURAMENTO.AsDateTime := getDate;

        DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_STATUS.AsString := 'F';

        if (DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_DT_ENTREGA.AsDateTime > 0) then
          DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_STATUS.AsString := 'E'
      end;

      // Gravar OS
      if (DMOrdemServico.fdqryTB_ORDEM_SERVICO.State in [dsEdit, dsInsert]) then
        DMOrdemServico.fdqryTB_ORDEM_SERVICO.Post;
    end
    else
    if (Acao = 'C') then
    begin
      if (DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_STATUS.AsString <> 'F') then
      begin
        // Cancelando o pedido
        DMOrdemServico.fdqryTB_ORDEM_SERVICO.Edit;
        DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_STATUS.AsString := 'C';
        DMOrdemServico.fdqryTB_ORDEM_SERVICO.Post;
      end
      else
      begin
        // Excluir Financeiro Gerado
        UClassOrdemServico.ExcluiFinanceiro();

        // Excluir Movimentação de Estoque feita pela OS
        UClassOrdemServico.MovimentarEstoqueNormal(Acao);

        // Cancelando o pedido
        DMOrdemServico.fdqryTB_ORDEM_SERVICO.Edit;
        DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_STATUS.AsString := 'E';
        DMOrdemServico.fdqryTB_ORDEM_SERVICO.Post;
      end;
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir Financeiro Gerado
      UClassOrdemServico.ExcluiFinanceiro();

      // Excluir Movimentação de Estoque feita pela OS
      UClassOrdemServico.MovimentarEstoqueNormal(Acao);

       // Excluir OS Itens
      UClassOrdemServico.ExcluirOrdemServicoItem(DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsInteger);

      // Excluir OS
      DMOrdemServico.fdqryTB_ORDEM_SERVICO.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      if Acao = 'F' then Acao := 'A';
      QryNovo := DMOrdemServico.fdqryTB_ORDEM_SERVICO;
      UClassAuditoria.AuditarQuery('TB_ORDEM_SERVICO', 'ORDENS SERVIÇOS', vOSID, vOSDesc, Acao, getNow, QryAnterior, QryNovo, DMOrdemServico.fdtrnsOrdemServico, TGlobal.GetInstance.UsuId);
    end;
    // Comitar e fechar Transação
    if (DMOrdemServico.fdtrnsOrdemServico.Active) then
      DMOrdemServico.fdtrnsOrdemServico.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (Acao = 'I') then
    begin
      // Excluir Bordero Recebimento Itens
      UClassOrdemServico.ExcluirOrdemServicoItem(DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsInteger);
      // Excluir Financeiro que já foram gerados
      UClassOrdemServico.ExcluiFinanceiro();
      // Excluir OS
      DMOrdemServico.fdqryTB_ORDEM_SERVICO.Delete;
      if (DMOrdemServico.fdtrnsOrdemServico.Active) then
        DMOrdemServico.fdtrnsOrdemServico.Commit;
    end
    else
    begin
      // Excluir Financeiro que já foram gerados
      if (Acao = 'F') then
        UClassOrdemServico.ExcluiFinanceiro();
      if (DMOrdemServico.fdqryTB_ORDEM_SERVICO.State in [dsEdit]) then
        DMOrdemServico.fdqryTB_ORDEM_SERVICO.Cancel;
      if (DMOrdemServico.fdtrnsOrdemServico.Active) then
        DMOrdemServico.fdtrnsOrdemServico.Rollback;
    end;
  end;
  // Fechar Query Lista Itens
  UClassOrdemServico.FecharQueryListaItens;
  // Fechar Query Lista Cheques
  UClassOrdemServico.FecharQueryListaCheques;
  // Fechar Query Lista Recebimentos
  UClassOrdemServico.FecharQueryListaRecebimentos;
  // Fechar Query Manutenção Nota Fiscal
  DMOrdemServico.fdqryTB_ORDEM_SERVICO.Close;
  // Fechar Query Lookup
  UClassOrdemServico.FecharQueryLookups;
  // Fehar Query que mostra auditoria do registro
  UClassAuditoria.FecharQueryAuditoriaRegistro;
  //Fehar Query que mostra pre-venda
  DMOrdemServico.fdqryLISTA_PRE_VENDA.Close;
  //Fehar Query que mostra Setor Faturar
  DMOrdemServico.fdqryLISTA_SETOR_FAT.Close;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMOrdemServico.fdtrnsOrdemServico.StartTransaction;
  DMOrdemServico.fdqryTB_ORDEM_SERVICO.Close;
  vAcaoManutencao := Acao;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    UClassOrdemServico.AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMOrdemServico.fdqryTB_ORDEM_SERVICO.Insert;

    // 3 - Buscar o ultimo sequencial
    DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_ORDEM_SERVICO');

    // 4 - Preecher os campos chave
    DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_STATUS.AsString := 'A';
    DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_DT_LANCAMENTO.AsDateTime := getNow;
    DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_DT_EMISSAO.AsDateTime := getDate;

    DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_VALOR_ACRESCIMO.AsFloat := 0;
    DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_VALOR_DESCONTO.AsFloat := 0;
    DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_VALOR_TOTAL.AsFloat := 0;
    DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_USUARIO.AsFloat := TGlobal.GetInstance.UsuId;

    // Preencher Financeiro
    DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_VALOR_RECEBIDO_DINHEIRO.AsFloat := 0;
    DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_VALOR_RECEBIDO_CARTAO.AsFloat := 0;
    DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_VALOR_RECEBIDO_CHEQUE.AsFloat := 0;

    // 5 - Aplicar um commit não cíclico
    if (DMOrdemServico.fdqryTB_ORDEM_SERVICO.State in [dsEdit, dsInsert]) then
      DMOrdemServico.fdqryTB_ORDEM_SERVICO.Post;
    if (DMOrdemServico.fdtrnsOrdemServico.Active) then
      DMOrdemServico.fdtrnsOrdemServico.CommitRetaining;

    // 6 - Colocar o dataset em modo de edição
    DMOrdemServico.fdqryTB_ORDEM_SERVICO.Edit;
  end;
  if (Acao = 'A') or (Acao = 'F') then
  begin
    // 1 - Abrir o dataset
    UClassOrdemServico.AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMOrdemServico.fdqryTB_ORDEM_SERVICO.Edit;
     if (Acao = 'F') then
     begin
       DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_DT_ENTREGA.AsDateTime := getDate;
       DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_HR_ENTREGA.AsDateTime := Time;
     end;

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMOrdemServico.fdtrnsOrdemServico;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMOrdemServico.fdqryTB_ORDEM_SERVICO.SQL.Text;
    QryAnterior.ParamByName('os_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('os_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C') then
  begin
    // 1 - Abrir o dataset
    UClassOrdemServico.AbrirQuery(pAbertura);
  end;
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  // Abrir todas Querys Lookups Necessárias
  UClassOrdemServico.AbrirQueryLookups();
  // Abrir Query Lista Itens
  UClassOrdemServico.AbrirQueryListaItens(pAbertura);
  // Abrir Query Lista Recebimentos
  UClassOrdemServico.AbrirQueryListaRecebimentos(pAbertura);
  // Abrir Query Lista Cheques Recebidos
  UClassOrdemServico.AbrirQueryListaCheques(pAbertura);
  // Abrir Query Lista pré-venda
  UClassOrdemServico.AbrirQueryListaPreVenda(pAbertura);

  // Abrir Query Lista Setor Faturar
  if (DMOrdemServico.fdqryTB_ORDEM_SERVICO_CONFOSC_FATURAR_POR_SETOR.AsString = 'S') then
    UClassOrdemServico.AbrirQueryListaSetorFaturar(pAbertura);

  // Abrir Query para manutenção da Nota Fiscal
  DMOrdemServico.fdqryTB_ORDEM_SERVICO.Close;
  DMOrdemServico.fdqryTB_ORDEM_SERVICO.ParamByName('os_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrdemServico.fdqryTB_ORDEM_SERVICO.ParamByName('os_id').AsInteger := pAbertura.pInteger01;
  DMOrdemServico.fdqryTB_ORDEM_SERVICO.Open;
end;

procedure AbrirQueryLookups();
begin
  // Abrir Query para Lookup com Cliente
  UClassCliente.AbrirQueryPesquisa;
  // Abrir Query para Lookup com Tecnico
  UClassTecnico.AbrirQueryPesquisa;
end;

procedure FecharQueryLookups();
begin
  UClassCliente.FecharQueryPesquisa;
  UClassTecnico.FecharQueryPesquisa;
end;

procedure CalcularValorOrdemServico(Acao: string);
begin
  if ((Acao = 'I') or (Acao = 'A') or (Acao = 'F')) then
  begin
    // Calcular Valor OS
    DMOrdemServico.fdqryTB_ORDEM_SERVICO.OnCalcFields(DMOrdemServico.fdqryTB_ORDEM_SERVICO);

    // Total
    DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_VALOR_PROD_SERV.AsCurrency      := DMOrdemServico.fdqryTB_ORDEM_SERVICOFC_TOTAL_PROD_SERV.AsCurrency;
    DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_VALOR_TOTAL.AsCurrency          := DMOrdemServico.fdqryTB_ORDEM_SERVICOFC_TOTAL_OS.AsCurrency;
    DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_VALOR_PROD.AsCurrency           := DMOrdemServico.fdqryTB_ORDEM_SERVICOFC_TOTAL_PROD.AsCurrency;
    DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_VALOR_SERVICO.AsCurrency        := DMOrdemServico.fdqryTB_ORDEM_SERVICOFC_TOTAL_SERV.AsCurrency;
    DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_VALOR_COMISSAO.AsCurrency       := DMOrdemServico.fdqryTB_ORDEM_SERVICOFC_VALOR_COMISSAO_TEC.AsCurrency;
    DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_VALOR_COMISSAO_VEND.AsCurrency  := DMOrdemServico.fdqryTB_ORDEM_SERVICOFC_VALOR_COMISSAO_VEND.AsCurrency;
    DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ISS_VALOR.AsCurrency            := DMOrdemServico.fdqryTB_ORDEM_SERVICOFC_VALOR_ISS.AsCurrency;

    // Calcular Valor Financeiro Odem Serviço
    DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_VALOR_TOTAL_RECEBER.AsFloat     := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_VALOR_TOTAL.AsCurrency;
    DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_VALOR_RECEBIDO_CHEQUE.AsFloat   := DMOrdemServico.fdqryTB_ORDEM_SERVICOFC_VALOR_RECEBIDO_CHEQUE.AsFloat;
    DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_VALOR_TOTAL_RECEBIDO.AsFloat    := DMOrdemServico.fdqryTB_ORDEM_SERVICOFC_VALOR_TOTAL_RECEBIDO.AsFloat;
  end;
end;

procedure MovimentarEstoqueNormal(pAcao : string);
var
  objProdutoMov: TProdutoItem;
  vStatus, vSaida: string;
  vSaidaNumero: Integer;
begin
  // Se acao for INCLUIR ou ALTERAR ou EXCLUIR exclui toda movimentação existente para essa OS
  if (pAcao = 'I') or (pAcao = 'A') or (pAcao = 'E') or (pAcao = 'F')then
  begin
    UClassProduto.ExcluirMovimentacaoEstoque('O.S', DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsInteger, 0, DMOrdemServico.fdtrnsOrdemServico);
  end;

  // Se for igual a EXCLUI não processa
  if (pAcao <> 'E') then
  begin
    DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_ITEM.DisableConstraints;
    DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_ITEM.First;
    while not(DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_ITEM.Eof) do
    begin
      // Se não for Normal
      if (DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_ITEMOSI_TIPO_PRODUTO.AsString = 'N') then
      begin
        // Alimentar Objeto ProdutoItem para inclusão do registro de Movimentação
        objProdutoMov := TProdutoItem.Create;
        try
          objProdutoMov.PrdmProduto          := DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_ITEMOSI_PRODUTO.AsInteger;
          objProdutoMov.PrdmOrigemMovimento  := 'O.S';
          objProdutoMov.PrdmOrigemNumero     := DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_ITEMOSI_ORDEM_SERVICO.AsInteger;
          objProdutoMov.PrdmUsuario          := TGlobal.GetInstance.UsuId;
          objProdutoMov.PrdmQuantidade       := DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_ITEMOSI_QUANTIDADE.AsFloat;
          objProdutoMov.PrdmDtLancamento     := getNow();
          objProdutoMov.PrdmDtMovimento      := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_DT_EMISSAO.AsDateTime;
          objProdutoMov.PrdmTipo             := 'SAI';
          objProdutoMov.PrdmHistorico        := 'SAÍDA REFERENTE A ORDEM DE SERVIÇO: '+ DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_ITEMOSI_ORDEM_SERVICO.AsString;

          // Incluir Movimentação para o Produto
          UClassProduto.IncluirMovimentacaoProduto(objProdutoMov, DMOrdemServico.fdtrnsOrdemServico);
        finally
          FreeAndNil(objProdutoMov);
        end;
      end;
      // Se tiver peça lança ocorrencia
      if (DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_ITEMOSI_PECA_CLIENTE.AsInteger > 0) then
      begin
        UClassPecaCliente.GravarOcorrencia(DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_ITEMOSI_PECA_CLIENTE.AsInteger,
                                           pAcao, getDate, DMOrdemServico.fdtrnsOrdemServico);
      end;

      DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_ITEM.Next;
    end;
    DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_ITEM.EnableControls;
  end;
end;

// OS Itens
procedure AbrirQueryListaItens(pAberturaItem: TParametro);
begin
  DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_ITEM.Close;
  DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_ITEM.ParamByName('osi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_ITEM.ParamByName('osi_ordem_servico').AsInteger := pAberturaItem.pInteger01;
  DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_ITEM.Open();
end;

procedure AtualizarQueryListaItens(pAberturaItem: TParametro);
begin
  DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_ITEM.ParamByName('osi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_ITEM.ParamByName('osi_ordem_servico').AsInteger := pAberturaItem.pInteger01;
  DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_ITEM.Refresh();
end;

procedure FecharQueryListaItens();
begin
   DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_ITEM.Close;
  if (DMOrdemServico.fdtrnsOrdemServico.Active) then
    DMOrdemServico.fdtrnsOrdemServico.CommitRetaining;
end;

procedure FinalizarCadastroItem(Botao, Acao: string);
var
  mensagem: string;
  vOSID, vOSItem: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vOSID   := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsString;
    vOSItem := 'Item: ' + DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_PRODUTO.AsString + ' - ' + DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_DESCRICAO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      // Calcular totais Bordero
      if (Acao <> 'V') then
        UClassOrdemServico.CalcularOrdemServicoItem(Acao);

      // Gravar OS Item
      if (DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEM.State in [dsEdit, dsInsert]) then
        DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEM.Post;
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir OS
      DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEM.Delete;
    end;
    // Auditar se Estiver Alterando OS e Ação do Item for diferente de Visualizar
    if (vAcaoManutencao = 'A') and (Acao <> 'V') then
    begin
      QryItemNovo := DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEM;
      UClassAuditoria.AuditarQuery('TB_ORDEM_SERVICO', 'ORDEM SERVIÇO ITEM', vOSID, vOSItem, Acao, getNow, QryItemAnterior, QryItemNovo, DMOrdemServico.fdtrnsOrdemServico, TGlobal.GetInstance.UsuId);
    end;
    if (DMOrdemServico.fdtrnsOrdemServico.Active) then
      DMOrdemServico.fdtrnsOrdemServico.CommitRetaining;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEM.State in [dsEdit, dsInsert]) then
      DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEM.Cancel;

    if (DMOrdemServico.fdtrnsOrdemServico.Active) then
      DMOrdemServico.fdtrnsOrdemServico.Rollback;
  end;
  DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEM.Close;
end;

procedure IniciarCadastroItem(Acao: string; pAbertura: TParametro);
begin
  DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEM.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger02 := 0;
    AbrirQueryItem(pAbertura);

    // 2 - Incluir o novo registro
    DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEM.Insert;

    // 3 - Buscar o ultimo sequencial
    DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_ORDEM_SERVICO.AsInteger := pAbertura.pInteger01;
    DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_SEQUENCIA.AsInteger := UClassOrdemServico.SequencialOSItem(pAbertura.pInteger01);

    // 4 - Preecher os campos chave
    DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_QUANTIDADE.AsInteger := 0;
    DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_VALOR_UNITARIO.AsFloat := 0;
    DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_VALOR_DESCONTO.AsFloat := 0;
    DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_VALOR_ACRESCIMO.AsFloat := 0;
    DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_VALOR_TOTAL.AsFloat := 0;
    DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_SELECIONADO.AsString := 'S';

    if (DMOrdemServico.fdqryTB_ORDEM_SERVICO_CONFOSC_FATURAR_POR_SETOR.AsString = 'S') then
    begin
      DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_SETOR_MOV.AsInteger := pAbertura.pInteger03;
      DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_MEDIDAS_SETOR.AsString := pAbertura.pString01;
    end;
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryItem(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEM.Edit;

    // Copiar Query para Auditar
    QryItemAnterior := TFDQuery.Create(nil);
    QryItemAnterior.Connection := DMBase.fdconBase;
    QryItemAnterior.Transaction := DMOrdemServico.fdtrnsOrdemServico;
    QryItemAnterior.Close;
    QryItemAnterior.SQL.Clear;
    QryItemAnterior.SQL.Text := DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEM.SQL.Text;
    QryItemAnterior.ParamByName('osi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryItemAnterior.ParamByName('osi_ordem_servico').AsInteger := pAbertura.pInteger01;
    QryItemAnterior.ParamByName('osi_sequencia').AsInteger := pAbertura.pInteger02;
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
  //Abro os setores
  UClassSetorMov.AbrirQueryLista;

  // Abrir Query para manutenção do Item OS
  DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEM.Close;
  DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEM.ParamByName('osi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEM.ParamByName('osi_ordem_servico').AsInteger := pAbertura.pInteger01;
  DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEM.ParamByName('osi_sequencia').AsInteger := pAbertura.pInteger02;
  DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEM.Open;
end;

function SequencialOSItem(pOrdemServico: Integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrdemServico.fdtrnsOrdemServico;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_ordem_servico_item.osi_sequencia), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_ordem_servico_item                                                   ');
    Query.SQL.Add('where                                                                              ');
    Query.SQL.Add('  (tb_ordem_servico_item.osi_empresa = :osi_empresa) and                     ');
    Query.SQL.Add('  (tb_ordem_servico_item.osi_ordem_servico = :osi_ordem_servico) ');
    Query.ParamByName('osi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('osi_ordem_servico').AsInteger := pOrdemServico;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

procedure ExcluirOrdemServicoItem(pOrdemServico: integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrdemServico.fdtrnsOrdemServico;

    // Exclui todos os itens
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_ordem_servico_item              ');
    Query.SQL.Add(' where (osi_empresa = :osi_empresa) and         ');
    Query.SQL.Add('      (osi_ordem_servico = :osi_ordem_servico)  ');
    Query.ParamByName('osi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('osi_ordem_servico').AsInteger := pOrdemServico;
    Query.ExecSQL;
    if (DMOrdemServico.fdtrnsOrdemServico.Active) then
      DMOrdemServico.fdtrnsOrdemServico.CommitRetaining;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure CalcularOrdemServicoItem(Acao: string);
begin
if ((Acao = 'I') or (Acao = 'A')) then
  begin
    // Calcular Valor Produtos ou SubTotal (Qtde * Unitário)
    DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_VALOR_SUB_TOTAL.AsCurrency := (DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_QUANTIDADE.AsCurrency
                                                                              * DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_VALOR_UNITARIO.AsCurrency);
    // Total Item (SubItem  - Desconto + Acrescimo)
    DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_VALOR_TOTAL.AsFloat := (DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_VALOR_SUB_TOTAL.AsFloat
                                                                         - DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_VALOR_DESCONTO.AsFloat
                                                                         + DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_VALOR_ACRESCIMO.AsFloat);
    // Calcular Comissão Técnico
    DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_COMISSAO_VALOR.AsFloat := TGlobal.GetInstance.Arredondar((DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_VALOR_TOTAL.AsFloat
                                                                            * DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_COMISSAO_PERC.AsFloat/100), 2);
    // Calcular Comissão Vendedor
    DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_COMISSAO_VALOR_VEND.AsFloat := TGlobal.GetInstance.Arredondar((DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_VALOR_TOTAL.AsFloat
                                                                               * DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_COMISSAO_VEND.AsFloat/100) ,2);
  end;
end;

procedure ImprimirOS(pAbertura: TParametro);
var
  vValorTotal: Currency;
  vLinha: Integer;
  vCliente: TCliente;
  vTecnico: TTecnico;
  vObsInicio: Integer;
  procedure IncrementaLinha();
  begin
    if (vLinha = 65) then
//      DMOrdemServico.rdprntOrdemServico.Novapagina
    else
      vLinha := vLinha + 1;
  end;
  // Abrir Query OS
begin
  vLinha := 6;
  vValorTotal := 0;
  UClassOrdemServico.AbrirQuery(pAbertura);
//  DMOrdemServico.rdprntOrdemServico.Abrir;
//  try
//
//    // Buscar dados Tecnico
//    vTecnico := UClassTecnico.RetornarDadosTecnico(DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_TECNICO.AsInteger);
//    try
//      DMOrdemServico.rdprntOrdemServico.ImpF(vLinha, 02, 'TECNICO: ' + FormatFloat('0000', vTecnico.TecId) + ' - ' + Copy(vTecnico.TeclNome, 01 , 84), []);
//    finally
//      FreeAndNil(vTecnico);
//    end;
//    IncrementaLinha;
//    DMOrdemServico.rdprntOrdemServico.ImpF(vLinha, 02, 'DATA PREVISTA: ' + FormatDateTime('dd/mm/yyyy', DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_DT_PREVISTA.AsDateTime), []);
//    DMOrdemServico.rdprntOrdemServico.ImpF(vLinha, 31, 'HORA PREVISTA: ' + FormatDateTime('hh:mm', DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_HR_PREVISTA.AsDateTime), []);
//    // Se Status da os = ENTREGUE imprime Data e Hora de Entrega
//    if (DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_STATUS.AsString = 'E') then
//    begin
//      DMOrdemServico.rdprntOrdemServico.ImpF(vLinha, 53, 'DATA ENTREGA: ' + FormatDateTime('dd/mm/yyyy', DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_DT_ENTREGA.AsDateTime), []);
//      DMOrdemServico.rdprntOrdemServico.ImpF(vLinha, 77, 'HORA ENTREGA: ' + FormatDateTime('hh:mm', DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_HR_ENTREGA.AsDateTime), []);
//    end
//    else
//    begin
//      DMOrdemServico.rdprntOrdemServico.ImpF(vLinha, 53, 'DATA ENTREGA: __/__/__', []);
//      DMOrdemServico.rdprntOrdemServico.ImpF(vLinha, 77, 'HORA ENTREGA: __:__', []);
//    end;
//    IncrementaLinha;
//    DMOrdemServico.rdprntOrdemServico.LinhaH(vLinha, 01, 96, 0, false);
//    IncrementaLinha;
//    // Buscar dados Cliente
//    vCliente := UClassCliente.RetornarDadosCliente(DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_CLIENTE.AsInteger);
//    try
//      DMOrdemServico.rdprntOrdemServico.ImpF(vLinha, 02, 'CLIENTE: ' + FormatFloat('0000', vCliente.CliId) + ' - ' + Copy(vCliente.CliRSocialNome, 01 , 54), []);
//      if (vCliente.CliTipoPessoa = 'F') then
//        DMOrdemServico.rdprntOrdemServico.ImpF(vLinha, 77, 'CPF: ' + TGlobal.GetInstance.FormatarCampo('CPF', vCliente.CliCnpjCpf), [])
//      else
//      if (vCliente.CliTipoPessoa = 'J') then
//        DMOrdemServico.rdprntOrdemServico.ImpF(vLinha, 73, 'CNPJ: ' + TGlobal.GetInstance.FormatarCampo('CNPJ', vCliente.CliCnpjCpf), []);
//      IncrementaLinha;
//      DMOrdemServico.rdprntOrdemServico.ImpF(vLinha, 02, 'ENDERECO: ' + Copy(vCliente.CliEndereco,01, 41), []);
//      DMOrdemServico.rdprntOrdemServico.ImpF(vLinha, 54, 'Nr: ' + Copy(vCliente.CliNumero, 01, 07), []);
//      DMOrdemServico.rdprntOrdemServico.ImpF(vLinha, 65, 'COMPLEMENTO: ' + Copy(vCliente.CliComplemento, 01, 22), []);
//      IncrementaLinha;
//      DMOrdemServico.rdprntOrdemServico.ImpF(vLinha, 02, 'BAIRRO: ' + Copy(vCliente.CliBairro, 01, 41), []);
//      DMOrdemServico.rdprntOrdemServico.ImpF(vLinha, 54, 'TEL: ' + vCliente.CliTelefone, []);
//      DMOrdemServico.rdprntOrdemServico.ImpF(vLinha, 77, 'CEL: ' + vCliente.CliCelular, []);
//      IncrementaLinha;
//      DMOrdemServico.rdprntOrdemServico.ImpF(vLinha, 02, 'CIDADE: ' + Copy(vCliente.CliCidade.CidNome, 01, 43), []);
//      DMOrdemServico.rdprntOrdemServico.ImpF(vLinha, 54, 'UF: ' + vCliente.CliCidade.CidUF, []);
//      DMOrdemServico.rdprntOrdemServico.ImpF(vLinha, 65, 'CEP: ' + TGlobal.GetInstance.FormatarCampo('CEP', vCliente.CliCep), []);
//      IncrementaLinha;
//    finally
//      FreeAndNil(vCliente);
//    end;
//    DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_ITEM.FetchAll;
//    // Imprimir ITENS
//    DMOrdemServico.rdprntOrdemServico.LinhaH(vLinha, 01, 96, 0, false);
//    IncrementaLinha;
//    DMOrdemServico.rdprntOrdemServico.ImpF(vLinha, 01, 'CODIGO            DESCRICAO DO PRODUTO / SERVIÇO        LOCAL           QTDE    PREÇO  VLR TOTAL', [negrito]);
//    IncrementaLinha;
//    DMOrdemServico.rdprntOrdemServico.LinhaH(vLinha, 01, 96, 0, false);
//    IncrementaLinha;
//    DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_ITEM.First;
//    while not (DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_ITEM.Eof) do
//    begin
//      // Imprime Codigo produto
//      if (DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_ITEMPRD_COD_BARRAS.AsString <> EmptyStr) then
//        DMOrdemServico.rdprntOrdemServico.ImpF(vLinha, 01, DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_ITEMPRD_COD_BARRAS.AsString, [])
//      else
//        DMOrdemServico.rdprntOrdemServico.ImpVal(vLinha, 01, '0000000000000000', DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_ITEMOSI_PRODUTO.AsInteger, []);
//      // Imprime Descrição produto
//      DMOrdemServico.rdprntOrdemServico.ImpF(vLinha, 19, Copy(DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_ITEMOSI_DESCRICAO.AsString, 01, 37), []);
//      // Localização do produto
//      DMOrdemServico.rdprntOrdemServico.ImpF(vLinha, 57, Copy(DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_ITEMPRD_LOCAL.AsString, 01, 10), []);
//      // Imprime Quantidade do item
//      DMOrdemServico.rdprntOrdemServico.ImpVal(vLinha, 69, '#,##0.00', DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_ITEMOSI_QUANTIDADE.AsCurrency, []);
//      // Imprime Valor Unitario - Desconto do item  - Acrescimo do item
//      DMOrdemServico.rdprntOrdemServico.ImpVal(vLinha, 78, '#,##0.00', (DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_ITEMOSI_VALOR_UNITARIO.AsCurrency
//                                                                      - DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_ITEMOSI_VALOR_DESCONTO.AsCurrency
//                                                                      + DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_ITEMOSI_VALOR_ACRESCIMO.AsCurrency), []);
//      // Imprime Valor Total do item
//      DMOrdemServico.rdprntOrdemServico.ImpVal(vLinha, 87, '###,##0.00', (DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_ITEMOSI_VALOR_TOTAL.AsCurrency), []);
//      // Imprime Observação do Item da OS se existir
//      if (DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_ITEMOSI_OBSERVACAO.AsString <> EmptyStr) then
//      begin
//        IncrementaLinha;
//        vObsInicio := 1;
//        DMOrdemServico.rdprntOrdemServico.ImpF(vLinha, 07, 'OBSERVACAO: ', [negrito]);
//        while (vObsInicio <= Length(DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_ITEMOSI_OBSERVACAO.AsString)) do
//        begin
//          DMOrdemServico.rdprntOrdemServico.ImpF(vLinha, 19, Copy(DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_ITEMOSI_OBSERVACAO.AsString, vObsInicio, 77), []);
//          IncrementaLinha;
//          vObsInicio := vObsInicio + 77;
//        end;
//      end;
//      DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_ITEM.Next;
//      IncrementaLinha;
//    end;
//    // Imprimir Totalizador
//    DMOrdemServico.rdprntOrdemServico.LinhaH(vLinha, 01, 96, 0, false);
//    IncrementaLinha;
//    DMOrdemServico.rdprntOrdemServico.ImpF(vLinha, 04, 'TOTAL GERAL ->  VALOR ACRESCIMO:           VALOR DESCONTO:           VALOR TOTAL:', [negrito]);
//    DMOrdemServico.rdprntOrdemServico.ImpVal(vLinha, 36, '#,##0.00', DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_VALOR_ACRESCIMO.AsCurrency, []);
//    DMOrdemServico.rdprntOrdemServico.ImpVal(vLinha, 62, '#,##0.00', DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_VALOR_DESCONTO.AsCurrency, []);
//    DMOrdemServico.rdprntOrdemServico.ImpVal(vLinha, 85, '#,###,##0.00', DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_VALOR_TOTAL.AsCurrency, []);
//    IncrementaLinha;
//    DMOrdemServico.rdprntOrdemServico.LinhaH(vLinha, 01, 96, 0, false);
//    IncrementaLinha;
//    // Imprimir Observção da OS se Existir
//    if (DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_OBSERVACAO.AsString <> EmptyStr) then
//    begin
//      vObsInicio := 1;
//      DMOrdemServico.rdprntOrdemServico.ImpF(vLinha, 01, 'OBSERVACAO: ', [negrito]);
//      while (vObsInicio <= Length(DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_OBSERVACAO.AsString)) do
//      begin
//        DMOrdemServico.rdprntOrdemServico.ImpF(vLinha, 13, Copy(DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_OBSERVACAO.AsString, vObsInicio, 83), []);
//        IncrementaLinha;
//        vObsInicio := vObsInicio + 83;
//      end;                              //
//    end;
//    IncrementaLinha;
//    DMOrdemServico.rdprntOrdemServico.ImpF(vLinha, 01, ' __________________________________________          __________________________________________', [negrito]);
//    IncrementaLinha;
//    DMOrdemServico.rdprntOrdemServico.ImpF(vLinha, 13, 'ASSINATURA CLIENTE                                   ASSINATURA TECNICO       ', []);
//  finally
//    // Fechar Tabelas e rdprint
//    UClassOrdemServico.FecharQueryListaItens;
//    DMOrdemServico.fdqryTB_ORDEM_SERVICO.Close;
//    DMOrdemServico.rdprntOrdemServico.Fechar;
//  end;
end;

// Cheques
procedure AbrirQueryListaCheques(pAberturaItem: TParametro);
begin
  DMOrdemServico.fdqryLISTA_CHEQUE_RECEBIDO.ParamByName('chr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrdemServico.fdqryLISTA_CHEQUE_RECEBIDO.ParamByName('ordem_servico').AsInteger := pAberturaItem.pInteger01;
  DMOrdemServico.fdqryLISTA_CHEQUE_RECEBIDO.Open();
end;

procedure AtualizarQueryListaCheques(pAberturaItem: TParametro);
begin
  DMOrdemServico.fdqryLISTA_CHEQUE_RECEBIDO.ParamByName('chr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrdemServico.fdqryLISTA_CHEQUE_RECEBIDO.ParamByName('ordem_servico').AsInteger := pAberturaItem.pInteger01;
  DMOrdemServico.fdqryLISTA_CHEQUE_RECEBIDO.Refresh();
end;

procedure FecharQueryListaCheques();
begin
   DMOrdemServico.fdqryLISTA_CHEQUE_RECEBIDO.Close;
end;

// Recebimentos
procedure AbrirQueryListaRecebimentos(pAberturaItem: TParametro);
begin
  DMOrdemServico.fdqryLISTA_RECEBIMENTO.close;
  DMOrdemServico.fdqryLISTA_RECEBIMENTO.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrdemServico.fdqryLISTA_RECEBIMENTO.ParamByName('ordem_servico').AsInteger := pAberturaItem.pInteger01;
  DMOrdemServico.fdqryLISTA_RECEBIMENTO.Open();
end;

procedure AtualizarQueryListaRecebimentos(pAberturaItem: TParametro);
begin
  DMOrdemServico.fdqryLISTA_RECEBIMENTO.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrdemServico.fdqryLISTA_RECEBIMENTO.ParamByName('ordem_servico').AsInteger := pAberturaItem.pInteger01;
  DMOrdemServico.fdqryLISTA_RECEBIMENTO.Refresh();
end;

procedure FecharQueryListaRecebimentos();
begin
   DMOrdemServico.fdqryLISTA_RECEBIMENTO.Close;
end;

procedure AbrirQueryValores();
begin
  DMOrdemServico.fdqryVALORES_FATURAR.Close;
  DMOrdemServico.fdqryVALORES_FATURAR.ParamByName('os_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrdemServico.fdqryVALORES_FATURAR.Open();
end;

procedure FecharQueryValores();
begin
   DMOrdemServico.fdqryVALORES_FATURAR.Close;
end;

procedure GerarFinanceiro();
var
  vObjTipoMoedaSistemaS: Array of TEspecieMoeda;
  i : Integer;
begin
  // Separar o o valor a ser baixado em cada especie de pagamento DINHEIRO, CARTAO, CHEQUE  no recebimentos Sistema N
  i := 0;
  if (DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_VALOR_RECEBIDO_CREDITO.AsCurrency > 0) then
  begin
    SetLength(vObjTipoMoedaSistemaS, i + 1);
    vObjTipoMoedaSistemaS[i].EspMoeda := 'CR';
    vObjTipoMoedaSistemaS[i].EspValor := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_VALOR_RECEBIDO_CREDITO.AsCurrency;
    i := i + 1;
  end;
  if (DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_VALOR_RECEBIDO_DINHEIRO.AsCurrency > 0) then
  begin
    SetLength(vObjTipoMoedaSistemaS, i + 1);
    vObjTipoMoedaSistemaS[i].EspMoeda := 'DN';
    vObjTipoMoedaSistemaS[i].EspValor := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_VALOR_RECEBIDO_DINHEIRO.AsCurrency;
    i := i + 1;
  end;
  if (DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_VALOR_RECEBIDO_CARTAO.AsCurrency > 0) then
  begin
    SetLength(vObjTipoMoedaSistemaS, i + 1);
    vObjTipoMoedaSistemaS[i].EspMoeda   := 'CC';
    vObjTipoMoedaSistemaS[i].EspValor := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_VALOR_RECEBIDO_CARTAO.AsCurrency;
    i := i + 1;
  end;
  if (DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_VALOR_RECEBIDO_CHEQUE.AsCurrency > 0) then
  begin
    SetLength(vObjTipoMoedaSistemaS, i + 1);
    vObjTipoMoedaSistemaS[i].EspMoeda   := 'CH';
    vObjTipoMoedaSistemaS[i].EspValor := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_VALOR_RECEBIDO_CHEQUE.AsCurrency;
    i := i + 1;
  end;

  // Gerar Recebimentos
  UClassOrdemServico.GerarRecebimentos(DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_FORMA_PAGTO.AsInteger,
                                      DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsInteger,
                                      DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_CLIENTE.AsInteger,
                                      DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_VENDEDOR.AsInteger,
                                      'O.S',
                                      'OS'+ DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsString,
                                      'INCLUSÃO DO RECEBIMENTO PELA ORDEM DE SERVIÇO NÚMERO:' + DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsString,
                                      'S',
                                      vObjTipoMoedaSistemaS,
                                      DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_VALOR_TOTAL.AsCurrency,
                                      DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_VALOR_TOTAL_RECEBIDO.AsCurrency,
                                      DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_VALOR_COMISSAO.AsCurrency);
end;

procedure FaturarOS(pIdOS : integer);
var
  AberturaOS: TParametro;
begin
  // Abrir TB_ORDEM_SERVICO
  AberturaOS.pInteger01 := pIdOS;
  UClassOrdemServico.IniciarCadastro('F', AberturaOS);
  try
    // Verfica e gera financeiro
//    if (DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_GERA_FINANCEIRO.AsString = 'S') then
//      UClassOrdemServico.GerarFinanceiro;

    // Gravar Os
    UClassOrdemServico.FinalizarCadastro('CON', 'F');
  except
    on E: Exception do
    begin
      if (DMOrdemServico.fdtrnsOrdemServico.Active) then
        DMOrdemServico.fdtrnsOrdemServico.Rollback;

      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure MensagemFaturarOS(pIdOS : Integer; pMensagem : string);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrdemServico.fdtrnsOrdemServico;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('update TB_ORDEM_SERVICO                                  ');
    Query.SQL.Add('set OS_MENSAGEM_FATURAMENTO = :OS_MENSAGEM_FATURAMENTO   ');
    Query.SQL.Add('where (OS_EMPRESA = :OS_EMPRESA) and                     ');
    Query.SQL.Add('      (OS_ID = :OS_ID)                                   ');
    Query.ParamByName('OS_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('OS_ID').AsInteger := pIdOS;
    Query.ParamByName('OS_MENSAGEM_FATURAMENTO').AsString := pMensagem;
    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

procedure GerarRecebimentos(pFormaPagto, pIdOrigem, pCliente, pVendedor: integer; pOrigem, pDocumento, pObservacao, pSistema: string; pObjEspecieMoeda: array of TEspecieMoeda; pValorTotal, pValorEntrada, pValorComissao: Currency);
var
  QueryParcelas, Query: TFDQuery;
  objRecebimentoItem: TRecebimentoItem;
  objRecebimento: TRecebimento;
  vFormaPagto: TFormaPagto;
  vNrParcelas, vIndiceParcelas, vQtdeIndice: Integer;
  vValorParcela, vValorTotalParcelado, vValorDescCartao: Currency;
  procedure IncluirValoresEntrada();
  var
    vIndiceEspecieMoeda: Integer;
  begin
    Query := TFDQuery.Create(nil);
    try
      // Buscar ID do Recebimento que será baixado
      Query.Connection := DMBase.fdconBase;
      Query.Transaction := DMOrdemServico.fdtrnsOrdemServico;
      Query.SQL.Add(' select first 1 tb_recebimento.rec_id from tb_recebimento ');
      Query.SQL.Add(' where                                                    ');
      Query.SQL.Add('       (tb_recebimento.rec_empresa = :rec_empresa)        ');
      Query.SQL.Add('    and                                                   ');
      Query.SQL.Add('       (tb_recebimento.rec_origem = :rec_origem)          ');
      Query.SQL.Add('    and                                                   ');
      Query.SQL.Add('       (tb_recebimento.rec_id_origem = :rec_id_origem)    ');
      Query.SQL.Add('    and                                                   ');
      Query.SQL.Add('       (tb_recebimento.rec_sistema = :rec_sistema)    ');
      Query.SQL.Add(' order by tb_recebimento.rec_id                           ');
      Query.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
      Query.ParamByName('rec_origem').AsString := pOrigem;
      Query.ParamByName('rec_id_origem').AsInteger := pIdOrigem;
      Query.ParamByName('rec_sistema').AsString := pSistema;
      Query.Open();

      // Percorree Array de Especie de Moeda incluindo valores de entrada separados DINHEIRO, CARTAO, CHEQUE
      for vIndiceEspecieMoeda := Low(pObjEspecieMoeda) to High(pObjEspecieMoeda) do
      begin
        // Incluir Baixar Recebimento com Entrada
        objRecebimentoItem := TRecebimentoItem.Create;
        try
          if (Query.RecordCount > 0) then
          begin
            objRecebimentoItem.RitRecebimento     := Query.FieldByName('rec_id').AsInteger;
            objRecebimentoItem.RitAcao            := 'RC';
            objRecebimentoItem.RitDtAcao          := getDate;
            objRecebimentoItem.RitValor           := pObjEspecieMoeda[vIndiceEspecieMoeda].EspValor;
            objRecebimentoItem.RitHistorico       := 'BAIXA REFERENTE A RECEBIMENTO À VISTA';
            objRecebimentoItem.RitDtLancamento    := getNow;
            objRecebimentoItem.RitOrigemMovimento := pOrigem;
            objRecebimentoItem.RitOrigemNumero    := pIdOrigem;
            objRecebimentoItem.RitUsuario         := TGlobal.GetInstance.UsuId;
            objRecebimentoItem.RitEspecieMoeda    := pObjEspecieMoeda[vIndiceEspecieMoeda].EspMoeda;
            UClassRecebimento.LancarBaixaRecebimento(objRecebimentoItem, DMOrdemServico.fdtrnsOrdemServico);
          end
          else
            raise Exception.Create('Erro ao lançar Entrada do Recebimento.');
        finally
          FreeAndNil(objRecebimentoItem);
        end;
      end;
    finally
      FreeAndNil(Query);
    end;
  end;
begin
  // 1º - ABRIR FORMA PAGAMENTO
  vFormaPagto := UClassFormaPagto.RetornarDadosFormaPagto(pFormaPagto);
  try
    // 2º - LANÇAR ENTRADA
    // if (vFormaPagto.FpgEntrada = 'S') and (pValorEntrada > 0) then
    if (pValorEntrada > 0) then
    begin
      if (pValorEntrada <= 0) then
        raise Exception.Create('Erro Forma de Pagamento com Entrada e Valor da Entrada não informado. VERIFIQUE!');

      objRecebimento := TRecebimento.Create;
      try
        objRecebimento.RecTipo         := 'DP';
        objRecebimento.RecStatus       := 'AB';
        objRecebimento.RecCliente      := pCliente;
        objRecebimento.RecDtEmissao    := getDate;
        objRecebimento.RecDtVencimento := getDate; // Verificar Vencimento
        objRecebimento.RecDtLancamento := getNow();
        objRecebimento.RecDocumento    := pDocumento+'-E';
        objRecebimento.RecValor        :=  pValorEntrada;
        objRecebimento.RecAberto       := 'S';
        objRecebimento.RecUsuario      :=  TGlobal.GetInstance.UsuId;
        objRecebimento.RecOrigem       := pOrigem;
        objRecebimento.RecIdOrigem     := pIdOrigem;
        objRecebimento.RecObservacao   := pObservacao;
        objRecebimento.RecSistema      := pSistema;
        objRecebimento.RecCaixa        := TGlobal.GetInstance.EmpcRecCaixa;
        objRecebimento.RecPlanoContas  := TGlobal.GetInstance.EmpcRecPlanoContas;
        objRecebimento.RecPagoCartao   := 'N';
        objRecebimento.RecVendedor     := pVendedor;
        objRecebimento.RecValorComissao := pValorComissao;

        UClassRecebimento.IncluirRecebimento(objRecebimento, DMOrdemServico.fdtrnsOrdemServico);
      finally
        FreeAndNil(objRecebimento);
      end;
      IncluirValoresEntrada();
      // Diminui Valor de Entrada do Valor Total
      pValorTotal := pValorTotal - pValorEntrada;
    end;

    // 3º - BUSCAR PARCELAS DA FORMA DE PAGAMENTO
    try
      QueryParcelas := TFDQuery.Create(nil);
      try
        QueryParcelas.Connection := DMBase.fdconBase;
        QueryParcelas.Transaction := DMOrdemServico.fdtrnsOrdemServico;
        QueryParcelas.Close;
        QueryParcelas.SQL.Clear;
        QueryParcelas.SQL.Add('select                                                                 ');
        QueryParcelas.SQL.Add('    tb_forma_pagto_parcelas.fpgp_empresa,                              ');
        QueryParcelas.SQL.Add('    tb_forma_pagto_parcelas.fpgp_forma_pagto,                          ');
        QueryParcelas.SQL.Add('    tb_forma_pagto_parcelas.fpgp_sequencia,                            ');
        QueryParcelas.SQL.Add('    tb_forma_pagto_parcelas.fpgp_prazo_dias,                           ');
        QueryParcelas.SQL.Add('    tb_forma_pagto_parcelas.fpgp_especie_moeda                         ');
        QueryParcelas.SQL.Add('from tb_forma_pagto_parcelas                                           ');
        QueryParcelas.SQL.Add('where                                                                  ');
        QueryParcelas.SQL.Add('   (                                                                   ');
        QueryParcelas.SQL.Add('      (tb_forma_pagto_parcelas.fpgp_empresa = :fpgp_empresa)           ');
        QueryParcelas.SQL.Add('   and                                                                 ');
        QueryParcelas.SQL.Add('      (tb_forma_pagto_parcelas.fpgp_forma_pagto = :fpgp_forma_pagto)   ');
        QueryParcelas.SQL.Add('   )                                                                   ');
        QueryParcelas.SQL.Add('order by tb_forma_pagto_parcelas.fpgp_sequencia                        ');
        QueryParcelas.ParamByName('fpgp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
        QueryParcelas.ParamByName('fpgp_forma_pagto').AsInteger := pFormaPagto;
        QueryParcelas.Open();
        QueryParcelas.FetchAll;
        if (QueryParcelas.RecordCount <= 0) then
          raise Exception.Create('Forma de Pagamento sem Parcelas.');
        QueryParcelas.First;
        // Se Forma de Pagamento com Entrada Numero de Parcelas recebe menos 1 pois a entrada já foi lançada
        if (vFormaPagto.FpgEntrada = 'N') then
          vNrParcelas := QueryParcelas.RecordCount
        else
        if (vFormaPagto.FpgEntrada = 'S') then
        begin
          vNrParcelas := QueryParcelas.RecordCount - 1;
          QueryParcelas.Next;
        end;
        // Se Numero de Parcelas = 0 e Valor a ser Parcelado > 0 disparo erro
        if (vNrParcelas = 0 ) and (pValorTotal > 0) then
          raise Exception.Create('Forma de Pagamento não pode parcelar o Valor à Prazo. VERIFIQUE!');

        //4º -  SE EXISTIREM PARCELAS LANÇAR RECEBIMENTOS PARCELADOS
        if ((vNrParcelas > 0) and (pValorTotal > 0)) then
        begin
          vValorTotalParcelado := 0;
          vValorDescCartao := 0;
          vIndiceParcelas := 1;
          // Calcular   valor da parcela
          vValorParcela := TGlobal.GetInstance.Arredondar((pValorTotal / vNrParcelas),2);

          // Calcular Valor descontado pela operadora do cartão, se pagamento no Cartão
          if (QueryParcelas.FieldByName('fpgp_especie_moeda').AsString = 'CC') then
            vValorDescCartao := (vValorParcela * vFormaPagto.FpgTaxaCartao) / 100;

          while not(QueryParcelas.Eof) do
          begin
            // Se for a ultima parcela Valor da Parcela será Valor total - Total Parcelado
            if (vIndiceParcelas = vNrParcelas) then
              vValorParcela := pValorTotal - vValorTotalParcelado;
            // Alimenta Total Parcelado
            vValorTotalParcelado := vValorTotalParcelado + vValorParcela;
            Inc(vIndiceParcelas);
            objRecebimento := TRecebimento.Create;
            try
              objRecebimento.RecTipo         := 'DP';
              objRecebimento.RecStatus       := TGlobal.GetInstance.iif(QueryParcelas.FieldByName('fpgp_especie_moeda').AsString = 'CC', 'PC', 'AB');;
              objRecebimento.RecCliente      := pCliente;
              objRecebimento.RecDtEmissao    := getDate;
              objRecebimento.RecDtVencimento := getDate + QueryParcelas.FieldByName('fpgp_prazo_dias').AsInteger;
              objRecebimento.RecDtLancamento := getNow();
              objRecebimento.RecDocumento    := pDocumento+'-'+IntToStr(vIndiceParcelas - 1);
              objRecebimento.RecValor        :=  vValorParcela;
              objRecebimento.RecValorDescCartao :=  vValorDescCartao;
              objRecebimento.RecAberto       := 'S';
              objRecebimento.RecUsuario      :=  TGlobal.GetInstance.UsuId;
              objRecebimento.RecOrigem       := pOrigem;
              objRecebimento.RecIdOrigem     := pIdOrigem;
              objRecebimento.RecObservacao   := pObservacao;
              objRecebimento.RecSistema      := pSistema;
              objRecebimento.RecCaixa        := TGlobal.GetInstance.EmpcRecCaixa;
              objRecebimento.RecPlanoContas  := TGlobal.GetInstance.EmpcRecPlanoContas;
              objRecebimento.RecPagoCartao   := TGlobal.GetInstance.iif(QueryParcelas.FieldByName('fpgp_especie_moeda').AsString = 'CC', 'S', 'N');
              objRecebimento.RecVendedor     := pVendedor;
              objRecebimento.RecValorComissao := pValorComissao;
              UClassRecebimento.IncluirRecebimento(objRecebimento, DMOrdemServico.fdtrnsOrdemServico);
            finally
              FreeAndNil(objRecebimento);
            end;
            QueryParcelas.Next;
          end;
        end;
      finally
        FreeAndNil(QueryParcelas);
      end;
    finally
      FreeAndNil(vFormaPagto);
    end;
  except
    on E : Exception do
    begin
      UClassRecebimento.ExcluirRecebimentosGerados(pOrigem, pIdOrigem, DMOrdemServico.fdtrnsOrdemServico);
      raise Exception.Create('Erro ao Gerar Recebimentos: '+E.Message);
    end;
  end;
end;

procedure ExcluiFinanceiro();
var
  registro: TBookmark;
begin
  // Excluir Baixa dos Créditos
    if (DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_VALOR_RECEBIDO_CREDITO.AsCurrency > 0) then
      UClassRecebimento.ExcluirBaixaCredito('O.S', DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsInteger, DMOrdemServico.fdtrnsOrdemServico);
  // Excluir Recebimentos
  if (DMOrdemServico.fdqryLISTA_RECEBIMENTO.RecordCount > 0) then
    UClassRecebimento.ExcluirRecebimentosGerados('O.S',
                                                 DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsInteger,
                                                 DMOrdemServico.fdtrnsOrdemServico);

  // Excluir Cheques
  if (DMOrdemServico.fdqryLISTA_CHEQUE_RECEBIDO.RecordCount > 0) then
  begin
    registro := DMOrdemServico.fdqryLISTA_CHEQUE_RECEBIDO.GetBookmark;
    try
      DMOrdemServico.fdqryLISTA_CHEQUE_RECEBIDO.First;
      while not(DMOrdemServico.fdqryLISTA_CHEQUE_RECEBIDO.Eof) do
      begin
        UClassChequeRecebido.ExcluirChequeRecebidoItem(DMOrdemServico.fdqryLISTA_CHEQUE_RECEBIDOCHR_ID.AsInteger, DMOrdemServico.fdtrnsOrdemServico);
        DMOrdemServico.fdqryLISTA_CHEQUE_RECEBIDO.Delete;
      end;
    finally
      if (Registro <> nil) and (DMOrdemServico.fdqryLISTA_CHEQUE_RECEBIDO.RecordCount > 0) then
      begin
        DMOrdemServico.fdqryLISTA_CHEQUE_RECEBIDO.GotoBookmark(Registro);
        DMOrdemServico.fdqryLISTA_CHEQUE_RECEBIDO.FreeBookmark(Registro);
      end;
      DMOrdemServico.fdqryLISTA_CHEQUE_RECEBIDO.EnableControls;
    end;
  end;
  // Limpar Valor Recebido Dinheiro e Cartão se Query estiver em Edição ou inserção
  if (DMOrdemServico.fdqryTB_ORDEM_SERVICO.State in [dsEdit, dsInsert]) then
  begin
    DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_VALOR_RECEBIDO_DINHEIRO.AsFloat := 0;
    DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_VALOR_RECEBIDO_CARTAO.AsFloat := 0;
  end;
end;

procedure MarcarOS(str: string);
var
  registro: Integer;

  vHint: THintWindow;
begin
  if not(DMOrdemServico.fdqrySEL_OS_FATURAR.active) then
    exit;

  registro := DMOrdemServico.fdqrySEL_OS_FATURAROS_ID.AsInteger;
  DMOrdemServico.fdqrySEL_OS_FATURAR.DisableControls;
  vHint := TGlobal.GetInstance.MensagemAviso('AGUARDE... ATUALIZANDO REGISTROS.', 100);
  try
    DMOrdemServico.fdqrySEL_OS_FATURAR.First;
    while not(DMOrdemServico.fdqrySEL_OS_FATURAR.Eof) do
    begin
      if (DMOrdemServico.fdqrySEL_OS_FATURAROS_SELECIONADO.AsString <> str) then
      begin
        DMOrdemServico.fdqrySEL_OS_FATURAR.Edit;
        DMOrdemServico.fdqrySEL_OS_FATURAROS_SELECIONADO.AsString := str;
        DMOrdemServico.fdqrySEL_OS_FATURAR.Post;
      end;
      DMOrdemServico.fdqrySEL_OS_FATURAR.Next
    end;
  finally
    if (Registro > 0) and (DMOrdemServico.fdqrySEL_OS_FATURAR.RecordCount > 0) then
    begin
      DMOrdemServico.fdqrySEL_OS_FATURAR.Locate('OS_ID', registro, []);
    end;
    DMOrdemServico.fdqrySEL_OS_FATURAR.EnableControls;
    FreeAndNil(vHint);
  end;
end;

procedure AbrirQuerySelecionarOS(pAbertura: TParametro);
begin
  DMOrdemServico.fdqrySEL_OS_FATURAR.ParamByName('os_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrdemServico.fdqrySEL_OS_FATURAR.ParamByName('os_cliente').AsInteger := pAbertura.pInteger01;
  DMOrdemServico.fdqrySEL_OS_FATURAR.ParamByName('data_inicial').AsDate := pAbertura.pData01;
  DMOrdemServico.fdqrySEL_OS_FATURAR.ParamByName('data_final').AsDate := pAbertura.pData02;
  DMOrdemServico.fdqrySEL_OS_FATURAR.Open();
end;

procedure FecharQuerySelecionarOS;
begin
  DMOrdemServico.fdqrySEL_OS_FATURAR.Close;
end;

procedure FiltrarQuerySelecionarOS(pCliente: Integer; pDataInicial, pDataFinal: TDate);
var
  SqlPadrao: String;
begin
  DMOrdemServico.fdqrySEL_OS_FATURAR.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMOrdemServico.fdqrySEL_OS_FATURAR);
  DMOrdemServico.fdqrySEL_OS_FATURAR.SQL.Clear;
  DMOrdemServico.fdqrySEL_OS_FATURAR.SQL.Add(SqlPadrao);
  DMOrdemServico.fdqrySEL_OS_FATURAR.SQL.Add(' where  (tb_ordem_servico.os_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')    ');

  if (pCliente > 0) then
    DMOrdemServico.fdqrySEL_OS_FATURAR.SQL.Add('    and (tb_ordem_servico.os_cliente = ' + IntToStr(pCliente) + ')                   ');

  DMOrdemServico.fdqrySEL_OS_FATURAR.SQL.Add('    and (tb_ordem_servico.os_status = ''E'')                                           ');

  if (pDataFinal  >= pDataInicial) and (pDataFinal > 0) then
    DMOrdemServico.fdqrySEL_OS_FATURAR.SQL.Add(' and ( tb_ordem_servico.os_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );


   DMOrdemServico.fdqrySEL_OS_FATURAR.SQL.Add('   order by tb_ordem_servico.os_dt_emissao  ');

  DMOrdemServico.fdqrySEL_OS_FATURAR.Open();
end;
procedure GerarPedidoVenda();
var
  vAberturaPedVenda: TParametro;
  vProduto: TProduto;
  vRegistro: TBookmark;
begin
  // CAPA
//  UClassPedidoVenda.IniciarCadastro('I', vAberturaPedVenda);
//  try
//    vAberturaPedVenda.pInteger01 := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger;
//    UClassPedidoVenda.AbrirQuery(vAberturaPedVenda);
//    DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Edit;
//    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NATUREZA_OPERACAO.AsInteger := UClassNaturezaOperacao.RetornarNatOpPadrao.NopId;
//    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CLIENTE.AsInteger           := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_CLIENTE.AsInteger;
//    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_OBSERVACAO.AsString         := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_OBSERVACAO.AsString;
//    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_FORMA_PAGAMENTO.AsInteger   := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_FORMA_PAGTO.AsInteger;
//    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ORDEM_SERVICO.AsInteger     := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsInteger;
//
//    // ITENS
//    DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_ITEM.DisableControls;
//    vRegistro := DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_ITEM.GetBookmark;
//    try
//      DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_ITEM.First;
//      while not(DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_ITEM.Eof) do
//      begin
//        UClassPedidoVenda.IniciarCadastroItem('I', vAberturaPedVenda);
//        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PRODUTO.AsInteger         := DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_ITEMOSI_PRODUTO.AsInteger;
//        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsCurrency     := DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_ITEMOSI_QUANTIDADE.AsCurrency;
//        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_UN_VENDA.AsString         := DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_ITEMOSI_UNIDADE.AsString;
//        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO.AsCurrency := DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_ITEMOSI_VALOR_UNITARIO.AsCurrency;
//        // VERIFICAR COMO GERAR  O DESCONTO E ACRESCIMO
//        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCRICAO.AsString        := DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_ITEMOSI_DESCRICAO.AsString;
//        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_PRODUTO.AsString     := DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_ITEMOSI_TIPO_PRODUTO.AsString;
//
//        // Buscar informações do produto como PESO, METRAGEM e etc
//        vProduto := UClassProduto.RetornarDadosProduto(DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PRODUTO.AsInteger);
//        try
//          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PESO_BRUTO.AsCurrency     := vProduto.PrdPesoBruto;
//          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PESO_LIQUIDO.AsCurrency   := vProduto.PrdPesoLiquido;
//          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_METRAGEM.AsCurrency       := vProduto.PrdMetragemCubica;
//        finally
//          FreeAndNil(vProduto);
//        end;
//        UClassPedidoVenda.FinalizarCadastroItem('CON', 'I');
//        DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_ITEM.Next;
//      end;
//    finally
//      if (vRegistro <> nil) and (DMOrdemServico.fdqryLISTA_RECEBIMENTO.RecordCount > 0) then
//      begin
//        DMOrdemServico.fdqryLISTA_RECEBIMENTO.GotoBookmark(vRegistro);
//        DMOrdemServico.fdqryLISTA_RECEBIMENTO.FreeBookmark(vRegistro);
//      end;
//    end;
//
//    // Gravar numero do pedido na O.S
//    DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_PEDIDO_VENDA.AsInteger := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger;
//
//    // FINALIZAR GRAVAÇÃO DA CAPA DO PEDIDO
//    UClassPedidoVenda.FinalizarCadastro('CON', 'I');
//  except
//    on E : Exception do
//    begin
//      // se der qualquer erro FINALIZA o Pedido cancelando a inclusão
//      UClassPedidoVenda.FinalizarCadastro('CAN', 'I');
//      raise Exception.Create('Erro ao Gerar Pedido: ' + E.Message);
//    end;
//  end;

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

// Configuração impressão boleto
procedure IniciarCadastroConf();
begin
  // Se não encontrar registro inclui um registro de configuração
  UClassOrdemServico.AbrirQueryConf();
  if not(DMOrdemServico.fdqryTB_ORDEM_SERVICO_CONF.RecordCount > 0) then
  begin
    DMOrdemServico.fdqryTB_ORDEM_SERVICO_CONF.Insert;
    DMOrdemServico.fdqryTB_ORDEM_SERVICO_CONFOSC_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMOrdemServico.fdqryTB_ORDEM_SERVICO_CONFOSC_ESTOQUE_PROD_ACABADO.AsString := 'N';
    DMOrdemServico.fdqryTB_ORDEM_SERVICO_CONFOSC_ESTOQUE_PROD_COMPOSICAO.AsString := 'N';
    DMOrdemServico.fdqryTB_ORDEM_SERVICO_CONFOSC_ESTOQUE_PROD_NORMAL.AsString := 'N';

    DMOrdemServico.fdqryTB_ORDEM_SERVICO_CONFOSC_GERAR_FINANCEIRO.AsString := 'O';
    DMOrdemServico.fdqryTB_ORDEM_SERVICO_CONFOSC_GERAR_PEDIDO_VENDA.AsString := 'N';
  end
  else // Se encontrar coloca em edição
  begin
    UClassOrdemServico.AbrirQueryConf();
    DMOrdemServico.fdqryTB_ORDEM_SERVICO_CONF.Edit;
    // Copiar Query para Auditar
    QryAnteriorConf := TFDQuery.Create(nil);
    QryAnteriorConf.Connection := DMBase.fdconBase;
    QryAnteriorConf.Transaction := DMOrdemServico.fdtrnsOrdemServico;
    QryAnteriorConf.Close;
    QryAnteriorConf.SQL.Clear;
    QryAnteriorConf.SQL.Text := DMOrdemServico.fdqryTB_ORDEM_SERVICO_CONF.SQL.Text;
    QryAnteriorConf.ParamByName('osc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnteriorConf.Open;
  end;
end;

procedure FinalizarCadastroConf(Botao: string);
var
  vAudID, vAudNome: string;
begin
  if (Botao = 'CON') then
  begin
    vAudID   := DMOrdemServico.fdqryTB_ORDEM_SERVICO_CONFOSC_EMPRESA.AsString;
    vAudNome := 'CONF OS: ';
    // Gravar Auditoria
    QryNovoConf := DMOrdemServico.fdqryTB_ORDEM_SERVICO_CONF;
    if (DMOrdemServico.fdqryTB_ORDEM_SERVICO_CONF.State in [dsEdit, dsInsert]) then
      DMOrdemServico.fdqryTB_ORDEM_SERVICO_CONF.Post;
    UClassAuditoria.AuditarQuery('TB_BOLETO_CONF', 'BOLETO CONF', vAudID, vAudNome, 'A', getNow, QryAnterior, QryNovo, DMOrdemServico.fdtrnsOrdemServico, TGlobal.GetInstance.UsuId);
    if (DMOrdemServico.fdtrnsOrdemServico.Active) then
      DMOrdemServico.fdtrnsOrdemServico.Commit;
  end
  else
  if (Botao = 'CAN') then
  begin
    if (DMOrdemServico.fdqryTB_ORDEM_SERVICO_CONF.State in [dsEdit]) then
      DMOrdemServico.fdqryTB_ORDEM_SERVICO_CONF.Cancel;
    if (DMOrdemServico.fdtrnsOrdemServico.Active) then
      DMOrdemServico.fdtrnsOrdemServico.Rollback;
  end;
  DMOrdemServico.fdqryTB_ORDEM_SERVICO_CONF.Close;
  UClassAuditoria.FecharQueryAuditoriaRegistro;
end;

//IMPRIMIR OS
procedure AbrirQueryIMPRIMIR_OS(pOs: Integer);
begin
  DMOrdemServico.fdqryIMPRIMIR_OS.Close;
  DMOrdemServico.fdqryIMPRIMIR_OS.ParamByName('os_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrdemServico.fdqryIMPRIMIR_OS.ParamByName('os_id').AsInteger := pOs;
  DMOrdemServico.fdqryIMPRIMIR_OS.Open();

  DMOrdemServico.fdqryIMPRIMIR_OS_ITEM.Close;
  DMOrdemServico.fdqryIMPRIMIR_OS_ITEM.ParamByName('osi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrdemServico.fdqryIMPRIMIR_OS_ITEM.ParamByName('osi_ordem_servico').AsInteger := pOs;

  if (DMOrdemServico.fdqryTB_ORDEM_SERVICO_CONFOSC_FATURAR_POR_SETOR.AsString = 'S') then
    DMOrdemServico.fdqryIMPRIMIR_OS_ITEM.ParamByName('osi_selecionado').AsString := 'S'
  else
  if (DMOrdemServico.fdqryTB_ORDEM_SERVICO_CONFOSC_FATURAR_POR_SETOR.AsString = 'N') then
    DMOrdemServico.fdqryIMPRIMIR_OS_ITEM.ParamByName('osi_selecionado').AsString := 'S'
  else
    DMOrdemServico.fdqryIMPRIMIR_OS_ITEM.ParamByName('osi_selecionado').AsString := EmptyStr;

//  DMOrdemServico.fdqryIMPRIMIR_OS_ITEM.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sql.txt');

  DMOrdemServico.fdqryIMPRIMIR_OS_ITEM.Open();

  DMOrdemServico.fdqryIMPRIMIR_OS_RCBTO.Close;
  DMOrdemServico.fdqryIMPRIMIR_OS_RCBTO.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrdemServico.fdqryIMPRIMIR_OS_RCBTO.ParamByName('rec_id_origem').AsInteger := pOs;
  DMOrdemServico.fdqryIMPRIMIR_OS_RCBTO.Open();
end;

procedure FecharQueryIMPRIMIR_OS;
begin
  DMOrdemServico.fdqryIMPRIMIR_OS.Close;
  DMOrdemServico.fdqryIMPRIMIR_OS_ITEM.Close;
  DMOrdemServico.fdqryIMPRIMIR_OS_RCBTO.Close;
end;

//Relatório
procedure AbrirQueryRelOS(pDataInicial, pDataFinal: TDate; pStatus, pTipoData, pVendedor, pCliente, pQuebra, pTipoServ, pFinanceiro: string);
begin
  DMOrdemServico.fdqryREL_OS.Close;
  DMOrdemServico.fdqryREL_OS.SQL.Clear;
  DMOrdemServico.fdqryREL_OS.SQL.Add(' select                                                                                                                     ');
  DMOrdemServico.fdqryREL_OS.SQL.Add('   tb_ordem_servico.os_empresa,                                                                                             ');
  DMOrdemServico.fdqryREL_OS.SQL.Add('   case tb_ordem_servico.os_status when ''A'' then ''ABERTO''                                                               ');
  DMOrdemServico.fdqryREL_OS.SQL.Add('                                     when ''O'' then ''ORÇAMENTO''                                                          ');
  DMOrdemServico.fdqryREL_OS.SQL.Add('                                     when ''E'' then ''ENTREGUE''                                                           ');
  DMOrdemServico.fdqryREL_OS.SQL.Add('                                     when ''F'' then ''FATURADO''                                                           ');
  DMOrdemServico.fdqryREL_OS.SQL.Add('                                     when ''C'' then ''CANCELADO''                                                          ');
  DMOrdemServico.fdqryREL_OS.SQL.Add('     end as os_status,                                                                                                      ');
  DMOrdemServico.fdqryREL_OS.SQL.Add('   tb_ordem_servico.os_id,                                                                                                  ');
  DMOrdemServico.fdqryREL_OS.SQL.Add('   tb_ordem_servico.os_cliente,                                                                                             ');
  DMOrdemServico.fdqryREL_OS.SQL.Add('   tb_ordem_servico.os_tecnico,                                                                                             ');
  DMOrdemServico.fdqryREL_OS.SQL.Add('   tb_ordem_servico.os_dt_emissao,                                                                                          ');
  DMOrdemServico.fdqryREL_OS.SQL.Add('   tb_ordem_servico.os_dt_faturamento,                                                                                      ');
  DMOrdemServico.fdqryREL_OS.SQL.Add('   tb_ordem_servico.os_valor_total,                                                                                         ');
  DMOrdemServico.fdqryREL_OS.SQL.Add('   tb_ordem_servico.os_valor_comissao,                                                                                      ');
  DMOrdemServico.fdqryREL_OS.SQL.Add('   tb_cliente.cli_rsocial_nome,                                                                                             ');
  DMOrdemServico.fdqryREL_OS.SQL.Add('   tb_cliente.cli_valor_mensalidade,                                                                                        ');
  DMOrdemServico.fdqryREL_OS.SQL.Add('   tb_tecnico.tec_nome,                                                                                                     ');
  DMOrdemServico.fdqryREL_OS.SQL.Add('   tb_ordem_servico.os_vendedor,                                                                                            ');
  DMOrdemServico.fdqryREL_OS.SQL.Add('   tb_tipo_servico.tps_descricao,                                                                                           ');
  DMOrdemServico.fdqryREL_OS.SQL.Add('   tb_vendedor.vdr_rsocial_nome,                                                                                            ');
  DMOrdemServico.fdqryREL_OS.SQL.Add('   (select                                                                                                                  ');
  DMOrdemServico.fdqryREL_OS.SQL.Add('        count(tb_ordem_servico_item.osi_sequencia) as qtde_pecas                                                            ');
  DMOrdemServico.fdqryREL_OS.SQL.Add('    from tb_ordem_servico_item                                                                                              ');
  DMOrdemServico.fdqryREL_OS.SQL.Add('    where                                                                                                                   ');
  DMOrdemServico.fdqryREL_OS.SQL.Add('       (                                                                                                                    ');
  DMOrdemServico.fdqryREL_OS.SQL.Add('          (tb_ordem_servico_item.osi_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')                                 ');
  DMOrdemServico.fdqryREL_OS.SQL.Add('        and                                                                                                                 ');
  DMOrdemServico.fdqryREL_OS.SQL.Add('          (tb_ordem_servico_item.osi_ordem_servico = tb_ordem_servico.os_id)                                                ');
  DMOrdemServico.fdqryREL_OS.SQL.Add('       )                                                                                                                    ');
  DMOrdemServico.fdqryREL_OS.SQL.Add('   ) as os_qtde_pecas,                                                                                                      ');
  DMOrdemServico.fdqryREL_OS.SQL.Add('  case :pQuebra when ''V'' then ''Vendedor: '' || tb_ordem_servico.os_vendedor || '' - '' || tb_vendedor.vdr_rsocial_nome   ');
  DMOrdemServico.fdqryREL_OS.SQL.Add('                         else ''Cliente: '' || tb_ordem_servico.os_cliente || '' - '' || tb_cliente.cli_rsocial_nome        ');
  DMOrdemServico.fdqryREL_OS.SQL.Add('  end as pRelTitQuebra,                                                                                                     ');
  DMOrdemServico.fdqryREL_OS.SQL.Add('  case :pQuebra when ''V'' then tb_vendedor.vdr_rsocial_nome                                                                ');
  DMOrdemServico.fdqryREL_OS.SQL.Add('                         else tb_cliente.cli_rsocial_nome                                                                   ');
  DMOrdemServico.fdqryREL_OS.SQL.Add('  end as pRelQuebra,                                                                                                        ');
  DMOrdemServico.fdqryREL_OS.SQL.Add('  case :pQuebra when ''V'' then tb_ordem_servico.os_cliente || '' - '' || tb_cliente.cli_rsocial_nome                       ');
  DMOrdemServico.fdqryREL_OS.SQL.Add('                           else tb_ordem_servico.os_vendedor || '' - '' || tb_vendedor.vdr_rsocial_nome                     ');
  DMOrdemServico.fdqryREL_OS.SQL.Add('  end as pRelListaQuebra                                                                                                    ');
  DMOrdemServico.fdqryREL_OS.SQL.Add(' from tb_ordem_servico                                                                                                      ');
  DMOrdemServico.fdqryREL_OS.SQL.Add('  left outer join tb_tecnico on (tb_ordem_servico.os_empresa = tb_tecnico.tec_empresa) and (tb_ordem_servico.os_tecnico = tb_tecnico.tec_id) ');
  DMOrdemServico.fdqryREL_OS.SQL.Add('  left outer join tb_cliente on (tb_ordem_servico.os_empresa = tb_cliente.cli_empresa) and (tb_ordem_servico.os_cliente = tb_cliente.cli_id) ');
  DMOrdemServico.fdqryREL_OS.SQL.Add('  left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cidade.cid_id)                                                                    ');
  DMOrdemServico.fdqryREL_OS.SQL.Add('  left outer join tb_tipo_servico on (tb_ordem_servico.os_empresa = tb_tipo_servico.tps_empresa) and (tb_ordem_servico.os_tipo_servico = tb_tipo_servico.tps_id) ');
  DMOrdemServico.fdqryREL_OS.SQL.Add('  left outer join tb_vendedor on (tb_ordem_servico.os_empresa = tb_vendedor.vdr_empresa) and (tb_ordem_servico.os_vendedor = tb_vendedor.vdr_id) ');
  DMOrdemServico.fdqryREL_OS.SQL.Add(' where                                                                                                                      ');
  DMOrdemServico.fdqryREL_OS.SQL.Add('  (                                                                                                                         ');
  DMOrdemServico.fdqryREL_OS.SQL.Add('     (tb_ordem_servico.os_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')                                            ');

  if (pStatus <> EmptyStr) then
    DMOrdemServico.fdqryREL_OS.SQL.Add(' and (tb_ordem_servico.os_status = ''' + pStatus + ''')' )
  else
    DMOrdemServico.fdqryREL_OS.SQL.Add(' and (tb_ordem_servico.os_status <> ''C'') and (tb_ordem_servico.os_status <> ''O'')' );

  if (pVendedor <> EmptyStr) then
    DMOrdemServico.fdqryREL_OS.SQL.Add(' and (tb_ordem_servico.os_vendedor = ' + pVendedor + ')' );

  if (pTipoServ <> EmptyStr) then
    DMOrdemServico.fdqryREL_OS.SQL.Add(' and (tb_ordem_servico.os_tipo_servico = ' + pTipoServ + ')' );

  if (pFinanceiro <> EmptyStr) then
    DMOrdemServico.fdqryREL_OS.SQL.Add(' and (tb_ordem_servico.os_gera_financeiro = ' + QuotedStr(pFinanceiro) + ')' );

  if (pCliente <> EmptyStr) then
    DMOrdemServico.fdqryREL_OS.SQL.Add(' and (tb_ordem_servico.os_cliente = ' + pCliente + ')' );

  if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial) and (pTipoData = 'Emissão')) then
    DMOrdemServico.fdqryREL_OS.SQL.Add(' and (tb_ordem_servico.os_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );

  if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial) and (pTipoData = 'Previsão')) then
    DMOrdemServico.fdqryREL_OS.SQL.Add(' and (tb_ordem_servico.os_dt_prevista between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );

  if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial) and (pTipoData = 'Entrega')) then
    DMOrdemServico.fdqryREL_OS.SQL.Add(' and (tb_ordem_servico.os_dt_entrega between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );

  if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial) and (pTipoData = 'Faturamento')) then
    DMOrdemServico.fdqryREL_OS.SQL.Add(' and (tb_ordem_servico.os_dt_faturamento between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );

  DMOrdemServico.fdqryREL_OS.SQL.Add('  )                                                                                                                         ');
  DMOrdemServico.fdqryREL_OS.SQL.Add(' order by pRelQuebra, tb_cliente.cli_rsocial_nome                                                                       ');


//  raise Exception.Create(DMOrdemServico.fdqryREL_OS.SQL.Text);

  DMOrdemServico.fdqryREL_OS.ParamByName('pQuebra').AsString := pQuebra;
  DMOrdemServico.fdqryREL_OS.Open();
end;

procedure AbrirQueryRelOSItens(pDataInicial, pDataFinal: TDate; pStatus, pTipoData, pVendedor, pCliente, pQuebra, pTipoServ, pFinanceiro: string);
begin
  DMOrdemServico.fdqryREL_OS_ITENS.Close;
  DMOrdemServico.fdqryREL_OS_ITENS.SQL.Clear;
  DMOrdemServico.fdqryREL_OS_ITENS.SQL.Add('select                                                                                                                ');
  DMOrdemServico.fdqryREL_OS_ITENS.SQL.Add('    tb_ordem_servico_item.osi_empresa,                                                                                ');
  DMOrdemServico.fdqryREL_OS_ITENS.SQL.Add('    tb_ordem_servico_item.osi_ordem_servico,                                                                          ');
  DMOrdemServico.fdqryREL_OS_ITENS.SQL.Add('    tb_ordem_servico_item.osi_sequencia,                                                                              ');
  DMOrdemServico.fdqryREL_OS_ITENS.SQL.Add('    tb_ordem_servico_item.osi_produto,                                                                                ');
  DMOrdemServico.fdqryREL_OS_ITENS.SQL.Add('    tb_ordem_servico_item.osi_descricao,                                                                              ');
  DMOrdemServico.fdqryREL_OS_ITENS.SQL.Add('    tb_ordem_servico_item.osi_quantidade,                                                                             ');
  DMOrdemServico.fdqryREL_OS_ITENS.SQL.Add('    tb_ordem_servico_item.osi_unidade,                                                                                ');
  DMOrdemServico.fdqryREL_OS_ITENS.SQL.Add('    tb_ordem_servico_item.osi_valor_unitario,                                                                         ');
  DMOrdemServico.fdqryREL_OS_ITENS.SQL.Add('    tb_ordem_servico_item.osi_valor_desconto,                                                                         ');
  DMOrdemServico.fdqryREL_OS_ITENS.SQL.Add('    tb_ordem_servico_item.osi_valor_acrescimo,                                                                        ');
  DMOrdemServico.fdqryREL_OS_ITENS.SQL.Add('    tb_ordem_servico_item.osi_valor_total,                                                                            ');
  DMOrdemServico.fdqryREL_OS_ITENS.SQL.Add('    tb_ordem_servico_item.osi_valor_sub_total,                                                                        ');
  DMOrdemServico.fdqryREL_OS_ITENS.SQL.Add('    tb_ordem_servico_item.osi_tipo_produto,                                                                           ');
  DMOrdemServico.fdqryREL_OS_ITENS.SQL.Add('    tb_ordem_servico_item.osi_observacao,                                                                             ');
  DMOrdemServico.fdqryREL_OS_ITENS.SQL.Add('    tb_ordem_servico_item.osi_tecnico,                                                                                ');
  DMOrdemServico.fdqryREL_OS_ITENS.SQL.Add('    tb_ordem_servico_item.osi_vendedor,                                                                               ');
  DMOrdemServico.fdqryREL_OS_ITENS.SQL.Add('    tb_ordem_servico_item.osi_tipo_servico,                                                                           ');
  DMOrdemServico.fdqryREL_OS_ITENS.SQL.Add('    tb_ordem_servico_item.osi_peca_cliente,                                                                           ');
  DMOrdemServico.fdqryREL_OS_ITENS.SQL.Add('    tb_produto.prd_descricao,                                                                                         ');
  DMOrdemServico.fdqryREL_OS_ITENS.SQL.Add('    tb_produto.prd_cod_barras,                                                                                        ');
  DMOrdemServico.fdqryREL_OS_ITENS.SQL.Add('    tb_produto.prd_local,                                                                                             ');
  DMOrdemServico.fdqryREL_OS_ITENS.SQL.Add('    tb_peca_cliente.pca_descricao,                                                                                    ');
  DMOrdemServico.fdqryREL_OS_ITENS.SQL.Add('    tb_peca_cliente.pca_numero_serie,                                                                                 ');
  DMOrdemServico.fdqryREL_OS_ITENS.SQL.Add('    tb_tipo_servico.tps_descricao,                                                                                    ');
  DMOrdemServico.fdqryREL_OS_ITENS.SQL.Add('    tb_tecnico.tec_nome,                                                                                              ');
  DMOrdemServico.fdqryREL_OS_ITENS.SQL.Add('    tb_vendedor.vdr_fantasia_apelido                                                                                  ');
  DMOrdemServico.fdqryREL_OS_ITENS.SQL.Add('from tb_ordem_servico_item                                                                                            ');
  DMOrdemServico.fdqryREL_OS_ITENS.SQL.Add('   left outer join tb_ordem_servico on (tb_ordem_servico_item.osi_empresa = tb_ordem_servico.os_empresa) and (tb_ordem_servico_item.osi_ordem_servico = tb_ordem_servico.os_id) ');
  DMOrdemServico.fdqryREL_OS_ITENS.SQL.Add('   left outer join tb_produto on (tb_ordem_servico_item.osi_empresa = tb_produto.prd_empresa) and (tb_ordem_servico_item.osi_produto = tb_produto.prd_id)                       ');
  DMOrdemServico.fdqryREL_OS_ITENS.SQL.Add('   left outer join tb_peca_cliente on (tb_ordem_servico_item.osi_empresa = tb_peca_cliente.pca_empresa) and (tb_ordem_servico_item.osi_peca_cliente = tb_peca_cliente.pca_id)   ');
  DMOrdemServico.fdqryREL_OS_ITENS.SQL.Add('   left outer join tb_tipo_servico on (tb_ordem_servico_item.osi_empresa = tb_tipo_servico.tps_empresa) and (tb_ordem_servico_item.osi_tipo_servico = tb_tipo_servico.tps_id)   ');
  DMOrdemServico.fdqryREL_OS_ITENS.SQL.Add('   left outer join tb_tecnico on (tb_ordem_servico_item.osi_empresa = tb_tecnico.tec_empresa) and (tb_ordem_servico_item.osi_tecnico = tb_tecnico.tec_id)                       ');
  DMOrdemServico.fdqryREL_OS_ITENS.SQL.Add('   left outer join tb_vendedor on (tb_ordem_servico_item.osi_empresa = tb_vendedor.vdr_empresa) and (tb_ordem_servico_item.osi_tecnico = tb_vendedor.vdr_id)                    ');
  DMOrdemServico.fdqryREL_OS_ITENS.SQL.Add('   left outer join tb_cliente on (tb_ordem_servico.os_empresa = tb_cliente.cli_empresa) and (tb_ordem_servico.os_cliente = tb_cliente.cli_id)                                   ');
  DMOrdemServico.fdqryREL_OS_ITENS.SQL.Add('   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cidade.cid_id)                                                                                                      ');
  DMOrdemServico.fdqryREL_OS_ITENS.SQL.Add(' where                                                                                                                      ');
  DMOrdemServico.fdqryREL_OS_ITENS.SQL.Add('  (                                                                                                                         ');
  DMOrdemServico.fdqryREL_OS_ITENS.SQL.Add('     (tb_ordem_servico_item.osi_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')                                     ');

  if (pStatus <> EmptyStr) then
    DMOrdemServico.fdqryREL_OS_ITENS.SQL.Add(' and (tb_ordem_servico.os_status = ''' + pStatus + ''')' )
  else
    DMOrdemServico.fdqryREL_OS_ITENS.SQL.Add(' and (tb_ordem_servico.os_status <> ''C'') and (tb_ordem_servico.os_status <> ''O'')' );

  if (pVendedor <> EmptyStr) then
    DMOrdemServico.fdqryREL_OS_ITENS.SQL.Add(' and (tb_ordem_servico.os_vendedor = ' + pVendedor + ')' );

  if (pTipoServ <> EmptyStr) then
    DMOrdemServico.fdqryREL_OS_ITENS.SQL.Add(' and (tb_ordem_servico.os_tipo_servico = ' + pTipoServ + ')' );

  if (pFinanceiro <> EmptyStr) then
    DMOrdemServico.fdqryREL_OS_ITENS.SQL.Add(' and (tb_ordem_servico.os_gera_financeiro = ' + QuotedStr(pFinanceiro) + ')' );

  if (pCliente <> EmptyStr) then
    DMOrdemServico.fdqryREL_OS_ITENS.SQL.Add(' and (tb_ordem_servico.os_cliente = ' + pCliente + ')' );

  if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial) and (pTipoData = 'Emissão')) then
    DMOrdemServico.fdqryREL_OS_ITENS.SQL.Add(' and (tb_ordem_servico.os_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );

  if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial) and (pTipoData = 'Previsão')) then
    DMOrdemServico.fdqryREL_OS_ITENS.SQL.Add(' and (tb_ordem_servico.os_dt_prevista between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );

  if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial) and (pTipoData = 'Entrega')) then
    DMOrdemServico.fdqryREL_OS_ITENS.SQL.Add(' and (tb_ordem_servico.os_dt_entrega between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );

  if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial) and (pTipoData = 'Faturamento')) then
    DMOrdemServico.fdqryREL_OS_ITENS.SQL.Add(' and (tb_ordem_servico.os_dt_faturamento between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );

  DMOrdemServico.fdqryREL_OS_ITENS.SQL.Add('  )                                                                                                                         ');
  DMOrdemServico.fdqryREL_OS_ITENS.SQL.Add(' order by tb_ordem_servico_item.osi_sequencia                                                                                        ');

//  raise Exception.Create(DMOrdemServico.fdqryREL_OS_ITENS.SQL.Text);

  DMOrdemServico.fdqryREL_OS_ITENS.Open();
end;

procedure FecharQueryRelOS;
begin
  DMOrdemServico.fdqryREL_OS.Close;
  DMOrdemServico.fdqryREL_OS_ITENS.Close;
end;

procedure AbrirQueryRelOSDetalhada(pDataInicial, pDataFinal: TDate; pStatus, pProduto, pTipoServico, pCliente: string);
var
  SqlPadrao: String;
begin
  DMOrdemServico.fdqryREL_OS_DETALHADO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMOrdemServico.fdqryREL_OS_DETALHADO);
  DMOrdemServico.fdqryREL_OS_DETALHADO.SQL.Clear;
  DMOrdemServico.fdqryREL_OS_DETALHADO.SQL.Add(SqlPadrao);
  DMOrdemServico.fdqryREL_OS_DETALHADO.SQL.Add(' where  (tb_ordem_servico.os_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')    ');
  DMOrdemServico.fdqryREL_OS_DETALHADO.SQL.Add(' and (tb_ordem_servico.os_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );

  if (pStatus <> EmptyStr) then
    DMOrdemServico.fdqryREL_OS_DETALHADO.SQL.Add(' and (tb_ordem_servico.os_status = ''' + pStatus + ''')' )
  else
    DMOrdemServico.fdqryREL_OS_DETALHADO.SQL.Add(' and (tb_ordem_servico.os_status <> ''C'') and (tb_ordem_servico.os_status <> ''O'')' );

  if (pProduto <> EmptyStr) then
    DMOrdemServico.fdqryREL_OS_DETALHADO.SQL.Add(' and (tb_ordem_servico_item.osi_produto = ' + pProduto + ')' );

  if (pTipoServico <> EmptyStr) then
    DMOrdemServico.fdqryREL_OS_DETALHADO.SQL.Add(' and (tb_produto.prd_tipo_produto = ' + QuotedStr(pTipoServico) + ')' );

  if (pCliente <> EmptyStr) then
    DMOrdemServico.fdqryREL_OS_DETALHADO.SQL.Add(' and (tb_ordem_servico.os_cliente = ' + pCliente + ')' );

  DMOrdemServico.fdqryREL_OS_DETALHADO.SQL.Add(' group by tb_ordem_servico_item.osi_produto,        ');
  DMOrdemServico.fdqryREL_OS_DETALHADO.SQL.Add('          tb_ordem_servico_item.osi_ordem_servico,  ');
  DMOrdemServico.fdqryREL_OS_DETALHADO.SQL.Add('          tb_produto.prd_descricao,                 ');
  DMOrdemServico.fdqryREL_OS_DETALHADO.SQL.Add('          tb_produto.prd_tipo_produto,              ');
  DMOrdemServico.fdqryREL_OS_DETALHADO.SQL.Add('          tb_ordem_servico.os_cliente,              ');
  DMOrdemServico.fdqryREL_OS_DETALHADO.SQL.Add('          tb_cliente.cli_rsocial_nome,              ');
  DMOrdemServico.fdqryREL_OS_DETALHADO.SQL.Add('          tb_ordem_servico.os_dt_faturamento        ');

  DMOrdemServico.fdqryREL_OS_DETALHADO.SQL.Add(' order by tb_produto.prd_descricao, tb_cliente.cli_rsocial_nome ');

//  raise Exception.Create(DMOrdemServico.fdqryREL_OS_DETALHADO.SQL.Text);

  DMOrdemServico.fdqryREL_OS_DETALHADO.Open();
end;

procedure AbrirQueryListaPreVenda(pAberturaItem: TParametro);
begin
  DMOrdemServico.fdqryLISTA_PRE_VENDA.Close;
  DMOrdemServico.fdqryLISTA_PRE_VENDA.ParamByName('oso_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrdemServico.fdqryLISTA_PRE_VENDA.ParamByName('oso_ordem').AsInteger := pAberturaItem.pInteger01;
  DMOrdemServico.fdqryLISTA_PRE_VENDA.Open();
end;

function VerificaSeExistePreVenda(pCodigo: Integer): Boolean;
var
  Query: TFDQuery;
  existe: Boolean;
begin

  Query := TFDQuery.Create(nil);
  existe := False;
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrdemServico.fdtrnsOrdemServico;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select tb_ordem_servico_orc.oso_orcamento                  ');
    Query.SQL.Add(' from tb_ordem_servico_orc                                  ');
    Query.SQL.Add(' where                                                      ');
    Query.SQL.Add('     (tb_ordem_servico_orc.oso_empresa = :oso_empresa)      ');
    Query.SQL.Add('   and                                                      ');
    Query.SQL.Add('     (tb_ordem_servico_orc.oso_ordem = :oso_ordem)          ');
    Query.SQL.Add('   and                                                      ');
    Query.SQL.Add('     (tb_ordem_servico_orc.oso_orcamento = :oso_orcamento)  ');
    Query.ParamByName('oso_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('oso_ordem').AsInteger := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsInteger;
    Query.ParamByName('oso_orcamento').AsInteger := pCodigo;
    Query.Open;
    if (Query.RecordCount > 0) then
      existe := True;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := existe;
end;

procedure InserirTabelaPreVenda(pCodigo: integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrdemServico.fdtrnsOrdemServico;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' insert into TB_ORDEM_SERVICO_ORC (OSO_EMPRESA,     ');
    Query.SQL.Add('                                   OSO_ORDEM,       ');
    Query.SQL.Add('                                   OSO_ORCAMENTO)   ');
    Query.SQL.Add('                           values (:OSO_EMPRESA,    ');
    Query.SQL.Add('                                   :OSO_ORDEM,      ');
    Query.SQL.Add('                                   :OSO_ORCAMENTO)  ');
    Query.ParamByName('OSO_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('OSO_ORDEM').AsInteger := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsInteger;
    Query.ParamByName('OSO_ORCAMENTO').AsInteger := pCodigo;
    Query.ExecSQL();
    if (DMOrdemServico.fdtrnsOrdemServico.Active) then
      DMOrdemServico.fdtrnsOrdemServico.Commit;
  finally
    FreeAndNil(Query);
  end;
end;

procedure DeletarRegistroTabelaPreVenda(pPreVenda: integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrdemServico.fdtrnsOrdemServico;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_ordem_servico_orc                          ');
    Query.SQL.Add(' where                                                     ');
    Query.SQL.Add('     (tb_ordem_servico_orc.oso_empresa = :oso_empresa)     ');
    Query.SQL.Add('   and                                                     ');
    Query.SQL.Add('     (tb_ordem_servico_orc.oso_ordem = :oso_ordem)         ');
    Query.SQL.Add('   and                                                     ');
    Query.SQL.Add('     (tb_ordem_servico_orc.oso_orcamento = :oso_orcamento) ');
    Query.ParamByName('OSO_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('OSO_ORDEM').AsInteger := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsInteger;
    Query.ParamByName('OSO_ORCAMENTO').AsInteger := pPreVenda;
    Query.ExecSQL();
    if (DMOrdemServico.fdtrnsOrdemServico.Active) then
      DMOrdemServico.fdtrnsOrdemServico.Commit;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AbrirQueryListaSetorFaturar(pAberturaItem: TParametro);
begin
  DMOrdemServico.fdqryLISTA_SETOR_FAT.Close;
  DMOrdemServico.fdqryLISTA_SETOR_FAT.ParamByName('oss_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrdemServico.fdqryLISTA_SETOR_FAT.ParamByName('oss_ordem_servico').AsInteger := pAberturaItem.pInteger01;
  DMOrdemServico.fdqryLISTA_SETOR_FAT.Open();
end;

procedure CarregarSetorFaturar();
var
  Query, QuerySetor: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  QuerySetor := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrdemServico.fdtrnsOrdemServico;

    QuerySetor.Connection := Query.Connection;
    QuerySetor.Transaction := Query.Transaction;

    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                                      ');
    Query.SQL.Add('     tb_ordem_servico_item.osi_ordem_servico,                                ');
    Query.SQL.Add('     tb_ordem_servico_item.osi_setor_mov,                                    ');
    Query.SQL.Add('     tb_tipo_movimento.tipm_descricao                                        ');
    Query.SQL.Add(' from tb_ordem_servico_item                                                  ');
    Query.SQL.Add('    left outer join tb_tipo_movimento on (tb_ordem_servico_item.osi_empresa = tb_tipo_movimento.tipm_empresa) and (tb_ordem_servico_item.osi_setor_mov = tb_tipo_movimento.tipm_id) ');
    Query.SQL.Add(' where                                                                       ');
    Query.SQL.Add('    (                                                                        ');
    Query.SQL.Add('       (tb_ordem_servico_item.osi_empresa = :osi_empresa)                    ');
    Query.SQL.Add('    and                                                                      ');
    Query.SQL.Add('       (tb_ordem_servico_item.osi_ordem_servico = :osi_ordem_servico)        ');
    Query.SQL.Add('    and                                                                      ');
    Query.SQL.Add('       (tb_ordem_servico_item.osi_setor_mov > 0)                             ');
    Query.SQL.Add('    )                                                                        ');
    Query.SQL.Add(' group by tb_ordem_servico_item.osi_ordem_servico,                           ');
    Query.SQL.Add('          tb_ordem_servico_item.osi_setor_mov,                               ');
    Query.SQL.Add('          tb_tipo_movimento.tipm_descricao                                   ');
    Query.SQL.Add(' order by tb_tipo_movimento.tipm_descricao                                   ');
    Query.ParamByName('osi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('osi_ordem_servico').AsInteger := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsInteger;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      Query.First;
      while not(Query.Eof) do
      begin
        QuerySetor.Close;
        QuerySetor.SQL.Clear;
        QuerySetor.SQL.Add(' update or insert into TB_ORDEM_SERVICO_SETOR (OSS_EMPRESA,           ');
        QuerySetor.SQL.Add('                                               OSS_ORDEM_SERVICO,     ');
        QuerySetor.SQL.Add('                                               OSS_SETOR)             ');
        QuerySetor.SQL.Add('                                      values (:OSS_EMPRESA,           ');
        QuerySetor.SQL.Add('                                              :OSS_ORDEM_SERVICO,     ');
        QuerySetor.SQL.Add('                                              :OSS_SETOR)             ');
        QuerySetor.SQL.Add('                                     matching (OSS_EMPRESA,           ');
        QuerySetor.SQL.Add('                                               OSS_ORDEM_SERVICO,     ');
        QuerySetor.SQL.Add('                                               OSS_SETOR)             ');
        QuerySetor.ParamByName('OSS_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
        QuerySetor.ParamByName('OSS_ORDEM_SERVICO').AsInteger := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsInteger;
        QuerySetor.ParamByName('OSS_SETOR').AsInteger := Query.FieldByName('osi_setor_mov').AsInteger;
        QuerySetor.ExecSQL();

        Query.Next;
      end;
    end;
    Query.Close;
  finally
    if (DMOrdemServico.fdtrnsOrdemServico.Active) then
      DMOrdemServico.fdtrnsOrdemServico.Commit;

    FreeAndNil(Query);
    FreeAndNil(QuerySetor);
  end;
end;

procedure AlterarSelecaoSetorFaturar();
var
  Query, QuerySetor: TFDQuery;
  registro: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrdemServico.fdtrnsOrdemServico;

    registro := DMOrdemServico.fdqryLISTA_SETOR_FATOSS_SETOR.AsInteger;
    DMOrdemServico.fdqryLISTA_SETOR_FAT.DisableControls;
    DMOrdemServico.fdqryLISTA_SETOR_FAT.First;
    while not(DMOrdemServico.fdqryLISTA_SETOR_FAT.Eof) do
    begin
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add(' update tb_ordem_servico_item                                               ');
      Query.SQL.Add(' set                                                                        ');
      Query.SQL.Add('     tb_ordem_servico_item.osi_selecionado = :osi_selecionado               ');
      Query.SQL.Add(' where (tb_ordem_servico_item.osi_empresa = :osi_empresa) and               ');
      Query.SQL.Add('       (tb_ordem_servico_item.osi_ordem_servico = :osi_ordem_servico) and   ');
      Query.SQL.Add('       (tb_ordem_servico_item.osi_setor_mov = :osi_setor_mov)               ');
      Query.ParamByName('osi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
      Query.ParamByName('osi_ordem_servico').AsInteger := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsInteger;
      Query.ParamByName('osi_setor_mov').AsInteger := DMOrdemServico.fdqryLISTA_SETOR_FATOSS_SETOR.AsInteger;
      Query.ParamByName('osi_selecionado').AsString := DMOrdemServico.fdqryLISTA_SETOR_FATOSS_SELECIONADO.AsString;
      Query.ExecSQL();

      DMOrdemServico.fdqryLISTA_SETOR_FAT.Next
    end;
  finally
    if (DMOrdemServico.fdtrnsOrdemServico.Active) then
      DMOrdemServico.fdtrnsOrdemServico.Commit;

    if (Registro > 0) and (DMOrdemServico.fdqryLISTA_SETOR_FAT.RecordCount > 0) then
      DMOrdemServico.fdqryLISTA_SETOR_FAT.Locate('OSS_SETOR', registro, []);

    DMOrdemServico.fdqryLISTA_SETOR_FAT.EnableControls;

    FreeAndNil(Query);

    DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_ITEM.Refresh();

    UClassOrdemServico.CalcularValorOrdemServico('A');
  end;
end;

procedure AlterarMedidasSetor(pSetor: Integer; pMedidas: string);
var
  Query, QuerySetor: TFDQuery;
  registro: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrdemServico.fdtrnsOrdemServico;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update tb_ordem_servico_item                                               ');
    Query.SQL.Add(' set                                                                        ');
    Query.SQL.Add('     tb_ordem_servico_item.osi_medidas_setor = :osi_medidas_setor           ');
    Query.SQL.Add(' where (tb_ordem_servico_item.osi_empresa = :osi_empresa) and               ');
    Query.SQL.Add('       (tb_ordem_servico_item.osi_ordem_servico = :osi_ordem_servico) and   ');
    Query.SQL.Add('       (tb_ordem_servico_item.osi_setor_mov = :osi_setor_mov)               ');
    Query.ParamByName('osi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('osi_ordem_servico').AsInteger := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsInteger;
    Query.ParamByName('osi_setor_mov').AsInteger := pSetor;
    Query.ParamByName('osi_medidas_setor').AsString := pMedidas;
    Query.ExecSQL();
  finally
    FreeAndNil(Query);
    DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_ITEM.Refresh();
  end;
end;

procedure MarcarSetorFaturar(pValor: string);
var
  registro: TBookmark;
  ParametroAbertura: TParametro;
begin
  if not(DMOrdemServico.fdqryLISTA_SETOR_FAT.Active) then
    Exit;
  registro := DMOrdemServico.fdqryLISTA_SETOR_FAT.GetBookmark;
  DMOrdemServico.fdqryLISTA_SETOR_FAT.DisableControls;
  try
    DMOrdemServico.fdqryLISTA_SETOR_FAT.First;
    while not(DMOrdemServico.fdqryLISTA_SETOR_FAT.Eof) do
    begin
      DMOrdemServico.fdqryLISTA_SETOR_FAT.Edit;
        DMOrdemServico.fdqryLISTA_SETOR_FATOSS_SELECIONADO.AsString := pValor;
      DMOrdemServico.fdqryLISTA_SETOR_FAT.Post;

      DMOrdemServico.fdqryLISTA_SETOR_FAT.Next;
    end;
  finally
    if (registro <> nil) and (DMOrdemServico.fdqryLISTA_SETOR_FAT.RecordCount > 0) then
    begin
      DMOrdemServico.fdqryLISTA_SETOR_FAT.GotoBookmark(registro);
      DMOrdemServico.fdqryLISTA_SETOR_FAT.FreeBookmark(registro);
    end;
    DMOrdemServico.fdqryLISTA_SETOR_FAT.EnableControls;
  end;
end;

function RetornarUltimoSetor(pQualCampo: string): string;
var
   Query : TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  Query.Connection := DMBase.fdconBase;
  Query.Transaction := DMOrdemServico.fdtrnsOrdemServico;
  try
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select first 1                                                         ');
    Query.SQL.Add('    tb_ordem_servico_item.osi_setor_mov,                                ');
    Query.SQL.Add('    tb_ordem_servico_item.osi_medidas_setor                             ');
    Query.SQL.Add(' from tb_ordem_servico_item                                             ');
    Query.SQL.Add(' where                                                                  ');
    Query.SQL.Add('    (                                                                   ');
    Query.SQL.Add('       (tb_ordem_servico_item.osi_empresa = :osi_empresa)               ');
    Query.SQL.Add('    and                                                                 ');
    Query.SQL.Add('       (tb_ordem_servico_item.osi_ordem_servico = :osi_ordem_servico)   ');
    Query.SQL.Add('    )                                                                   ');
    Query.SQL.Add(' order by tb_ordem_servico_item.osi_sequencia desc                      ');
    Query.ParamByName('osi_empresa').AsInteger := tglobal.GetInstance.EmpId;
    Query.ParamByName('osi_ordem_servico').AsInteger := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsInteger;
    Query.Open;
    if Query.RecordCount > 0 then
    begin
      if (pQualCampo = 'SETOR') then
        Result := query.FieldByName('osi_setor_mov').AsString
      else
        Result := query.FieldByName('osi_medidas_setor').AsString
    end
    else
      Result := EmptyStr;
  finally
    FreeAndNil(Query);
  end;
end;
end.

