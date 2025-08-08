unit UClassBorderoCompensarCartao;

interface

uses UClassGlobal, UDMBorderoCompCartao, System.SysUtils, DB, FireDAC.Comp.Client, UDMBase;

  procedure AbrirQueryLista;
  procedure FecharQueryLista();
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  procedure FiltrarQueryBorderoCompCartao(pBordero, pConta, pAgencia, pBanco, pDocumento, pStatus :string; pDataEmissaoInicial, pDataEmissaoFinal, pDataCompInicial, pDataCompFinal: TDate);
  procedure CalcularValorBordero(Acao: string);
  procedure BaixarRecebimentos();
  procedure AtualizarBorderoCompCartaoItem(ValorCompensado: Real; Empresa, BorderoCompCartao, Sequencial: Integer);
  procedure RecalcularValorDescCartao(); // Procedure usada para trocar a taxa cobrada pelo cartão de crédito atualizando o Campo Desc.Cartão do Recebimento
  procedure LancarMovimentacaoContaBancaria(pAcao: string);
  // Itens
  procedure AbrirQueryItens(pAberturaItem: TParametro);
  procedure FecharQueryItens();
  procedure IncluirBorderoCompCartaoItem();
  function SequencialBorderoCompCartaoItem(pBorderoPagamento: Integer): Integer;
  procedure ExcluirBorderoCompCartaoItem(pBorderoDeposito: integer);

  // Selecionar Recebimentos
  procedure AbrirQuerySelecionarRecebimentos(pAbertura: TParametro);
  procedure FecharQuerySelecionarRecebimentos;
  procedure MarcarRecebimentos(str: string);
  procedure FiltrarQuerySelecionarRecebimentos(pBorderoRecebimento: Integer; pDataVenctoInicial, pDataVenctoFinal: TDate);

  // Cancelar Bordero Deposito
  function PodeCancelarBordero(var msg: string): Boolean;
  procedure CancelarBordero();
  procedure CancelarBaixaRecebimentos();
  function ExisteMovimentacaoRecebimentoSelecionado(var msg: string): Boolean;


implementation

uses UClassRecebimento, UClassContaBancaria, UClassAuditoria;

procedure AbrirQueryLista;
begin
  DMBorderoCompCartao.fdqryLISTA_BD_COMP_CARTAO.ParamByName('bdc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  //DMBorderoCompCartao.fdqryLISTA_BD_COMP_CARTAO.ParamByName('bdc_dt_emissao').AsDate := getDate;
  DMBorderoCompCartao.fdqryLISTA_BD_COMP_CARTAO.Open();
end;

procedure FecharQueryLista;
begin
  DMBorderoCompCartao.fdqryLISTA_BD_COMP_CARTAO.Close;
  if (DMBorderoCompCartao.fdtrnsBorderoCompCartao.Active) then
    DMBorderoCompCartao.fdtrnsBorderoCompCartao.Commit;
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  // Abrir Query Lista Itens
  UClassBorderoCompensarCartao.AbrirQueryItens(pAbertura);

  // Abrir Query para manutenção do Pagamento
  DMBorderoCompCartao.fdqryTB_BD_COMP_CARTAO.Close;
  DMBorderoCompCartao.fdqryTB_BD_COMP_CARTAO.ParamByName('bdc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBorderoCompCartao.fdqryTB_BD_COMP_CARTAO.ParamByName('bdc_id').AsInteger := pAbertura.pInteger01;
  DMBorderoCompCartao.fdqryTB_BD_COMP_CARTAO.Open;

end;

procedure FiltrarQueryBorderoCompCartao(pBordero, pConta, pAgencia, pBanco, pDocumento, pStatus :string; pDataEmissaoInicial, pDataEmissaoFinal, pDataCompInicial, pDataCompFinal: TDate);
var
  SqlPadrao: String;
begin
  DMBorderoCompCartao.fdqryLISTA_BD_COMP_CARTAO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMBorderoCompCartao.fdqryLISTA_BD_COMP_CARTAO);
  DMBorderoCompCartao.fdqryLISTA_BD_COMP_CARTAO.SQL.Clear;
  DMBorderoCompCartao.fdqryLISTA_BD_COMP_CARTAO.SQL.Add(SqlPadrao);
  DMBorderoCompCartao.fdqryLISTA_BD_COMP_CARTAO.SQL.Add(' where ( tb_bordero_compensar_cartao.bdc_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');

  if (pBordero <> EmptyStr) then
    DMBorderoCompCartao.fdqryLISTA_BD_COMP_CARTAO.SQL.Add(' and ( tb_bordero_compensar_cartao.bdc_id = ' + pBordero + ')' );

  if (pConta <> EmptyStr) then
  begin
    DMBorderoCompCartao.fdqryLISTA_BD_COMP_CARTAO.SQL.Add(' and ( tb_bordero_compensar_cartao.bdc_conta = ' + QuotedStr(pConta) + ')' );
    DMBorderoCompCartao.fdqryLISTA_BD_COMP_CARTAO.SQL.Add(' and ( tb_bordero_compensar_cartao.bdc_banco_agencia = ' + QuotedStr(pAgencia) + ')' );
    DMBorderoCompCartao.fdqryLISTA_BD_COMP_CARTAO.SQL.Add(' and ( tb_bordero_compensar_cartao.bdc_banco = ' + QuotedStr(pBanco) + ')' );
  end;

  if (pStatus <> 'TODOS') then
    DMBorderoCompCartao.fdqryLISTA_BD_COMP_CARTAO.SQL.Add(' and ( tb_bordero_compensar_cartao.bdc_status = ''' + pStatus + ''')' );

  if ((pDataEmissaoInicial  > 0) and (pDataEmissaoFinal >= pDataEmissaoInicial)) then
    DMBorderoCompCartao.fdqryLISTA_BD_COMP_CARTAO.SQL.Add(' and ( tb_bordero_compensar_cartao.bdc_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataEmissaoInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataEmissaoFinal) + ')' );

  if ((pDataCompInicial  > 0) and (pDataCompFinal >= pDataCompInicial)) then
    DMBorderoCompCartao.fdqryLISTA_BD_COMP_CARTAO.SQL.Add(' and ( tb_bordero_compensar_cartao.bdc_dt_compensado between ' + TGlobal.GetInstance.DataSQL(pDataCompInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataCompFinal) + ')' );

  if (pDocumento <> EmptyStr) then
  begin
    DMBorderoCompCartao.fdqryLISTA_BD_COMP_CARTAO.SQL.Add(' and ( tb_bordero_compensar_cartao.bdc_id in(select tb_bordero_comp_cartao_rec.bdcr_bordero_comp_cartao    ');
    DMBorderoCompCartao.fdqryLISTA_BD_COMP_CARTAO.SQL.Add('                                              from tb_bordero_comp_cartao_rec                              ');
    DMBorderoCompCartao.fdqryLISTA_BD_COMP_CARTAO.SQL.Add('                                             left outer join tb_recebimento on (tb_bordero_comp_cartao_rec.bdcr_recebimento = tb_recebimento.rec_id) and (tb_bordero_comp_cartao_rec.bdcr_empresa = tb_recebimento.rec_empresa) ');
    DMBorderoCompCartao.fdqryLISTA_BD_COMP_CARTAO.SQL.Add('                                             where (tb_bordero_comp_cartao_rec.bdcr_empresa = tb_bordero_compensar_cartao.bdc_empresa)              ');
    DMBorderoCompCartao.fdqryLISTA_BD_COMP_CARTAO.SQL.Add('                                              and (tb_recebimento.rec_documento = '+QuotedStr(pDocumento)+')     ))                ');
  end;

  DMBorderoCompCartao.fdqryLISTA_BD_COMP_CARTAO.SQL.Add(' order by tb_bordero_compensar_cartao.bdc_id desc');
  DMBorderoCompCartao.fdqryLISTA_BD_COMP_CARTAO.Open();

end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  mensagem: string;
  vBorderoID, vBorderoDesc: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vBorderoID   := DMBorderoCompCartao.fdqryTB_BD_COMP_CARTAOBDC_ID.AsString;
    vBorderoDesc := 'CONTA: ' + DMBorderoCompCartao.fdqryTB_BD_COMP_CARTAOBDC_CONTA.AsString;
    if (Acao = 'I') then
    begin
       // Baixar Recebimentos
      UClassBorderoCompensarCartao.BaixarRecebimentos();

      // Calcular totais Bordero
      UClassBorderoCompensarCartao.CalcularValorBordero(Acao);

      // Gravar Bordero Deposito
      if (DMBorderoCompCartao.fdqryTB_BD_COMP_CARTAO.State in [dsEdit, dsInsert]) then
        DMBorderoCompCartao.fdqryTB_BD_COMP_CARTAO.Post;
      // Comitar e fechar Transação
      if (DMBorderoCompCartao.fdtrnsBorderoCompCartao.Active) then
        DMBorderoCompCartao.fdtrnsBorderoCompCartao.Commit;

    end
    else
    if (Acao = 'V') then
    begin
      if (DMBorderoCompCartao.fdqryTB_BD_COMP_CARTAO.State in [dsEdit, dsInsert]) then
        DMBorderoCompCartao.fdqryTB_BD_COMP_CARTAO.Post;
      // Comitar e fechar Transação
      if (DMBorderoCompCartao.fdtrnsBorderoCompCartao.Active) then
        DMBorderoCompCartao.fdtrnsBorderoCompCartao.Commit;
    end
    else
    if (Acao = 'E') then     // EXCLUSÃO DESABILITADO
    begin
       // Excluir Bordero Deposito Itens
      //UClassBorderoPagamento.ExcluirBorderoPagamentoItem(DMBorderoCompCartao.fdqryTB_BORDERO_RECBDR_ID.AsInteger);
      // Excluir Baixa Cheques Recebidos do Borderô
      //UClassBorderoPagamento.ExcluirChequesBorderoRecebimento(DMBorderoCompCartao.fdqryTB_BORDERO_RECBDR_ID.AsInteger);
      // Excluir Pagamento
      DMBorderoCompCartao.fdqryTB_BD_COMP_CARTAO.Delete;
      if (DMBorderoCompCartao.fdtrnsBorderoCompCartao.Active) then
        DMBorderoCompCartao.fdtrnsBorderoCompCartao.Commit;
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
      UClassAuditoria.AuditarQuery('TB_BORDERO_DEPOSITO', 'BODERÔ DE DEPOSITO', vBorderoID, vBorderoDesc, Acao, getNow, Nil, Nil, DMBorderoCompCartao.fdtrnsBorderoCompCartao, TGlobal.GetInstance.UsuId);
    end;
    // Comitar e fechar Transação
    if (DMBorderoCompCartao.fdtrnsBorderoCompCartao.Active) then
      DMBorderoCompCartao.fdtrnsBorderoCompCartao.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (Acao = 'I') then
    begin
      if (not(DMBorderoCompCartao.fdqryTB_BD_COMP_CARTAO.Active)) then
        Exit;
      // Excluir Bordero Deposito Itens
       UClassBorderoCompensarCartao.ExcluirBorderoCompCartaoItem(DMBorderoCompCartao.fdqryTB_BD_COMP_CARTAOBDC_ID.AsInteger);
      // Excluir Usuairio
      DMBorderoCompCartao.fdqryTB_BD_COMP_CARTAO.Delete;
      if (DMBorderoCompCartao.fdtrnsBorderoCompCartao.Active) then
        DMBorderoCompCartao.fdtrnsBorderoCompCartao.Commit;
    end
    else
    begin
      if (DMBorderoCompCartao.fdqryTB_BD_COMP_CARTAO.State in [dsEdit]) then
        DMBorderoCompCartao.fdqryTB_BD_COMP_CARTAO.Cancel;
      if (DMBorderoCompCartao.fdtrnsBorderoCompCartao.Active) then
        DMBorderoCompCartao.fdtrnsBorderoCompCartao.Rollback;
    end;
  end;
  // Fechar Query Lista Itens
  UClassBorderoCompensarCartao.FecharQueryItens;
  // Fechar Query Manutenção Pagamento
  DMBorderoCompCartao.fdqryTB_BD_COMP_CARTAO.Close;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMBorderoCompCartao.fdtrnsBorderoCompCartao.StartTransaction;
  DMBorderoCompCartao.fdqryTB_BD_COMP_CARTAO.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMBorderoCompCartao.fdqryTB_BD_COMP_CARTAO.Insert;

    // 3 - Buscar o ultimo sequencial
    DMBorderoCompCartao.fdqryTB_BD_COMP_CARTAOBDC_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMBorderoCompCartao.fdqryTB_BD_COMP_CARTAOBDC_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_BORDERO_COMPENSAR_CARTAO');

    // 4 - Preecher os campos chave
    DMBorderoCompCartao.fdqryTB_BD_COMP_CARTAOBDC_STATUS.AsString := 'A';
    DMBorderoCompCartao.fdqryTB_BD_COMP_CARTAOBDC_DT_LANCAMENTO.AsDateTime := getNow;
    DMBorderoCompCartao.fdqryTB_BD_COMP_CARTAOBDC_DT_EMISSAO.AsDateTime := getDate;
    DMBorderoCompCartao.fdqryTB_BD_COMP_CARTAOBDC_QUANTIDADE_RECEBIMENTO.AsInteger := 0;
    DMBorderoCompCartao.fdqryTB_BD_COMP_CARTAOBDC_VALOR_RECEBIMENTO.AsFloat := 0;

    // 5 - Aplicar um commit não cíclico
    DMBorderoCompCartao.fdqryTB_BD_COMP_CARTAO.Post;
    if (DMBorderoCompCartao.fdtrnsBorderoCompCartao.Active) then
      DMBorderoCompCartao.fdtrnsBorderoCompCartao.CommitRetaining;

    // 6 - Colocar o dataset em modo de edição
    DMBorderoCompCartao.fdqryTB_BD_COMP_CARTAO.Edit;

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMBorderoCompCartao.fdqryTB_BD_COMP_CARTAO.Edit;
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
    DMBorderoCompCartao.fdqryTB_BD_COMP_CARTAO.OnCalcFields(DMBorderoCompCartao.fdqryTB_BD_COMP_CARTAO);
    // Total Borderô
    DMBorderoCompCartao.fdqryTB_BD_COMP_CARTAOBDC_QUANTIDADE_RECEBIMENTO.AsInteger :=  DMBorderoCompCartao.fdqryTB_BD_COMP_CARTAOFC_QTDE_RECEBIMENTO.AsInteger;
    DMBorderoCompCartao.fdqryTB_BD_COMP_CARTAOBDC_VALOR_RECEBIMENTO.AsFloat :=  DMBorderoCompCartao.fdqryTB_BD_COMP_CARTAOFC_VALOR_RECEBIMENTO.AsFloat;
    DMBorderoCompCartao.fdqryTB_BD_COMP_CARTAOBDC_VALOR_COMPENSADO.AsFloat :=  DMBorderoCompCartao.fdqryTB_BD_COMP_CARTAOFC_VALOR_COMPENSADO.AsFloat;
  end;
end;

procedure BaixarRecebimentos();
var
  ObjRecebimentoItem: TRecebimentoItem;
  registro: TBookmark;
begin
  try
    registro := DMBorderoCompCartao.fdqryLISTA_BD_COMP_CARTAO_REC.GetBookmark;
    DMBorderoCompCartao.fdqryLISTA_BD_COMP_CARTAO_REC.DisableControls;
    DMBorderoCompCartao.fdqryLISTA_BD_COMP_CARTAO_REC.First;
    while not(DMBorderoCompCartao.fdqryLISTA_BD_COMP_CARTAO_REC.Eof) do
    begin
      ObjRecebimentoItem := TRecebimentoItem.Create;
      try
        // Alimentar Objeto para passar por parametro
        ObjRecebimentoItem.RitRecebimento := DMBorderoCompCartao.fdqryLISTA_BD_COMP_CARTAO_RECBDCR_RECEBIMENTO.AsInteger;
        ObjRecebimentoItem.RitAcao := 'RC';
        ObjRecebimentoItem.RitEspecieMoeda := 'CC';
        ObjRecebimentoItem.RitDtAcao := DMBorderoCompCartao.fdqryLISTA_BD_COMP_CARTAO_RECBDCR_DT_COMPENSADO.AsDateTime;
        ObjRecebimentoItem.RitDtLancamento := DMBorderoCompCartao.fdqryTB_BD_COMP_CARTAOBDC_DT_LANCAMENTO.AsDateTime;
        ObjRecebimentoItem.RitValor := DMBorderoCompCartao.fdqryLISTA_BD_COMP_CARTAO_RECVALOR_ABERTO.AsFloat;
        ObjRecebimentoItem.RitHistorico := 'BAIXADO PELO BORDERÔ COMP CARTÃO NR: '+DMBorderoCompCartao.fdqryTB_BD_COMP_CARTAOBDC_ID.AsString;
        ObjRecebimentoItem.RitOrigemMovimento := 'BD.COMP.CARTAO';
        ObjRecebimentoItem.RitOrigemNumero := DMBorderoCompCartao.fdqryTB_BD_COMP_CARTAOBDC_ID.AsInteger;
        ObjRecebimentoItem.RitUsuario := TGlobal.GetInstance.UsuId;
        // Lançar Baixa no Recebimento
        UClassRecebimento.LancarBaixaRecebimento(ObjRecebimentoItem, DMBorderoCompCartao.fdtrnsBorderoCompCartao);
      finally
        FreeAndnil(ObjRecebimentoItem);
      end;
      UClassBorderoCompensarCartao.AtualizarBorderoCompCartaoItem(DMBorderoCompCartao.fdqryLISTA_BD_COMP_CARTAO_RECVALOR_ABERTO.AsFloat,
                                                                  DMBorderoCompCartao.fdqryLISTA_BD_COMP_CARTAO_RECBDCR_EMPRESA.AsInteger,
                                                                  DMBorderoCompCartao.fdqryLISTA_BD_COMP_CARTAO_RECBDCR_BORDERO_COMP_CARTAO.AsInteger,
                                                                  DMBorderoCompCartao.fdqryLISTA_BD_COMP_CARTAO_RECBDCR_SEQUENCIAL.AsInteger);

      // Lançar Movimentação na conta bancária
      UClassBorderoCompensarCartao.LancarMovimentacaoContaBancaria('C');


      DMBorderoCompCartao.fdqryLISTA_BD_COMP_CARTAO_REC.Next;
    end;
    DMBorderoCompCartao.fdqryLISTA_BD_COMP_CARTAO_REC.EnableControls;
    if (Registro <> nil) and (DMBorderoCompCartao.fdqryLISTA_BD_COMP_CARTAO_REC.RecordCount > 0) then
    begin
      DMBorderoCompCartao.fdqryLISTA_BD_COMP_CARTAO_REC.GotoBookmark(Registro);
      DMBorderoCompCartao.fdqryLISTA_BD_COMP_CARTAO_REC.FreeBookmark(Registro);
    end;
    DMBorderoCompCartao.fdqryLISTA_BD_COMP_CARTAO_REC.Refresh;
  except
    on E : Exception do
    begin
      raise Exception.Create('Erro Baixar Recebimentos' + E.Message);
    end;
  end;
end;

procedure AtualizarBorderoCompCartaoItem(ValorCompensado: Real; Empresa, BorderoCompCartao, Sequencial: Integer);
var
  Query: TFDQuery;
begin
  // Atualizar Bordero Recebimento Item
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBorderoCompCartao.fdtrnsBorderoCompCartao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('update tb_bordero_comp_cartao_rec ');
    Query.SQL.Add('set tb_bordero_comp_cartao_rec.bdcr_valor_compensado = :bdcr_valor_compensado ');
    Query.SQL.Add('where (tb_bordero_comp_cartao_rec.bdcr_empresa = :bdcr_empresa) and ');
    Query.SQL.Add('      (tb_bordero_comp_cartao_rec.bdcr_bordero_comp_cartao = :bdcr_bordero_comp_cartao) and ');
    Query.SQL.Add('      (tb_bordero_comp_cartao_rec.bdcr_sequencial = :bdcr_sequencial) ');
    Query.ParamByName('bdcr_valor_compensado').AsFloat := ValorCompensado;
    Query.ParamByName('bdcr_empresa').AsInteger := empresa;
    Query.ParamByName('bdcr_bordero_comp_cartao').AsInteger := BorderoCompCartao;
    Query.ParamByName('bdcr_sequencial').AsInteger := sequencial;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure RecalcularValorDescCartao();
var
  registro: TBookmark;
  vValorDescCartao: Currency;
  // Roda Query que atualiza o Valor Descontado pelo cartão
  procedure AtualizarValorDescCartao(pRecebimento: Integer; pValorDescontadoCartao: Currency);
  var
    Query: TFDQuery;
  begin
    // Atualizar Bordero Recebimento Item
    Query := TFDQuery.Create(nil);
    try
      Query.Connection := DMBase.fdconBase;
      Query.Transaction := DMBorderoCompCartao.fdtrnsBorderoCompCartao;
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add('update tb_recebimento ');
      Query.SQL.Add('set rec_valor_desc_cartao = :rec_valor_desc_cartao ');
      Query.SQL.Add('where (rec_empresa = :rec_empresa) and ');
      Query.SQL.Add('      (rec_id = :rec_id) ');
      Query.ParamByName('rec_valor_desc_cartao').AsCurrency := pValorDescontadoCartao;
      Query.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
      Query.ParamByName('rec_id').AsInteger := pRecebimento;
      Query.ExecSQL;
    finally
      FreeAndNil(Query);
    end;
  end;

begin
  // percorre registros e calcula novo valor de desconto do cartão
  try
    registro := DMBorderoCompCartao.fdqryLISTA_BD_COMP_CARTAO_REC.GetBookmark;
    DMBorderoCompCartao.fdqryLISTA_BD_COMP_CARTAO_REC.DisableControls;
    DMBorderoCompCartao.fdqryLISTA_BD_COMP_CARTAO_REC.First;
    while not(DMBorderoCompCartao.fdqryLISTA_BD_COMP_CARTAO_REC.Eof) do
    begin
      // Calcula novo Desconto
      vValorDescCartao := ((DMBorderoCompCartao.fdqryLISTA_BD_COMP_CARTAO_RECREC_VALOR.AsCurrency
                          * DMBorderoCompCartao.fdqryTB_BD_COMP_CARTAOBDC_TAXA_CARTAO.AsCurrency) / 100);

      // Chama Função que atualiza
      AtualizarValorDescCartao(DMBorderoCompCartao.fdqryLISTA_BD_COMP_CARTAO_RECREC_ID.AsInteger, vValorDescCartao);

      DMBorderoCompCartao.fdqryLISTA_BD_COMP_CARTAO_REC.Next;
    end;
    DMBorderoCompCartao.fdqryLISTA_BD_COMP_CARTAO_REC.EnableControls;
    if (Registro <> nil) and (DMBorderoCompCartao.fdqryLISTA_BD_COMP_CARTAO_REC.RecordCount > 0) then
    begin
      DMBorderoCompCartao.fdqryLISTA_BD_COMP_CARTAO_REC.GotoBookmark(Registro);
      DMBorderoCompCartao.fdqryLISTA_BD_COMP_CARTAO_REC.FreeBookmark(Registro);
    end;
    if (DMBorderoCompCartao.fdtrnsBorderoCompCartao.Active) then
      DMBorderoCompCartao.fdtrnsBorderoCompCartao.CommitRetaining;
  except
    on E : Exception do
    begin
      raise Exception.Create('Erro Baixar Recebimentos' + E.Message);
    end;
  end;
end;

procedure LancarMovimentacaoContaBancaria(pAcao: string);
var
  ObjContaBancariaMov : TContaBancariaMov;
begin
  ObjContaBancariaMov := TContaBancariaMov.Create;
  try
    // Alimentar Objeto para passar por parametro
    ObjContaBancariaMov.CbcmBanco         := DMBorderoCompCartao.fdqryTB_BD_COMP_CARTAOBDC_BANCO.AsString;
    ObjContaBancariaMov.CbcmBancoAgencia  := DMBorderoCompCartao.fdqryTB_BD_COMP_CARTAOBDC_BANCO_AGENCIA.AsString;
    ObjContaBancariaMov.CbcmNumeroConta   := DMBorderoCompCartao.fdqryTB_BD_COMP_CARTAOBDC_CONTA.AsString;
    ObjContaBancariaMov.CbcmDebitoCredito := pAcao;
    ObjContaBancariaMov.CbcmDtEmissao     := getDate;
    ObjContaBancariaMov.CbcmValor         := DMBorderoCompCartao.fdqryLISTA_BD_COMP_CARTAO_RECVALOR_ABERTO.AsCurrency;
    ObjContaBancariaMov.CbcmCompensado    := 'S';
    ObjContaBancariaMov.CbcmStatus        := 'P';
    ObjContaBancariaMov.CbcmDtCompensado  := DMBorderoCompCartao.fdqryLISTA_BD_COMP_CARTAO_RECBDCR_DT_COMPENSADO.AsDateTime;
    ObjContaBancariaMov.CbcmDtAgendado    := DMBorderoCompCartao.fdqryLISTA_BD_COMP_CARTAO_RECBDCR_DT_COMPENSADO.AsDateTime;
    ObjContaBancariaMov.CbcmUsuario       := TGlobal.GetInstance.UsuId;
    ObjContaBancariaMov.CbcmDtLancamento  := getNow;
    ObjContaBancariaMov.CbcmHistorico     := 'CREDITO REF COMP.CARTAO DOC: ' + DMBorderoCompCartao.fdqryLISTA_BD_COMP_CARTAO_RECREC_DOCUMENTO.AsString + ' BD.COMP: ' + DMBorderoCompCartao.fdqryLISTA_BD_COMP_CARTAO_RECBDCR_BORDERO_COMP_CARTAO.AsString;
    ObjContaBancariaMov.CbcmObservacao    := EmptyStr;
    ObjContaBancariaMov.CbcmOrigem        := 'RECEBIMENTO';
    ObjContaBancariaMov.CbcmIdOrigem      := DMBorderoCompCartao.fdqryLISTA_BD_COMP_CARTAO_RECBDCR_RECEBIMENTO.AsInteger;

    // Lançar movimentação conta bancária
    UClassContaBancaria.IncluirMovimentacaoContaBancaria('I', ObjContaBancariaMov, DMBorderoCompCartao.fdtrnsBorderoCompCartao);
  finally
    FreeAndnil(ObjContaBancariaMov);
  end;
end;

// Itens
procedure AbrirQueryItens(pAberturaItem: TParametro);
begin
  DMBorderoCompCartao.fdqryLISTA_BD_COMP_CARTAO_REC.Close;
  DMBorderoCompCartao.fdqryLISTA_BD_COMP_CARTAO_REC.ParamByName('bdcr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBorderoCompCartao.fdqryLISTA_BD_COMP_CARTAO_REC.ParamByName('bdcr_bordero_comp_cartao').AsInteger := pAberturaItem.pInteger01;
  DMBorderoCompCartao.fdqryLISTA_BD_COMP_CARTAO_REC.Open();
end;

procedure FecharQueryItens();
begin
  DMBorderoCompCartao.fdqryLISTA_BD_COMP_CARTAO_REC.Close;
  if (DMBorderoCompCartao.fdtrnsBorderoCompCartao.Active) then
    DMBorderoCompCartao.fdtrnsBorderoCompCartao.CommitRetaining;
end;

procedure IncluirBorderoCompCartaoItem();
var
  Query: TFDQuery;
begin
  // Incluir Recebimento no Borderô
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DmBase.fdconBase;
    Query.Transaction := DMBorderoCompCartao.fdtrnsBorderoCompCartao;

    DMBorderoCompCartao.fdqrySEL_RECEBIMENTOS.First;
    while (not(DMBorderoCompCartao.fdqrySEL_RECEBIMENTOS.Eof)) do
    begin
      if (Trim(DMBorderoCompCartao.fdqrySEL_RECEBIMENTOSREC_SELECIONADO.AsString) = 'S') then
      begin
        Query.Close;
        Query.SQL.Clear;
        Query.SQL.Add('insert into tb_bordero_comp_cartao_rec (bdcr_empresa,                       ');
        Query.SQL.Add('                                        bdcr_bordero_comp_cartao,           ');
        Query.SQL.Add('                                        bdcr_sequencial,                    ');
        Query.SQL.Add('                                        bdcr_dt_compensado,                 ');
        Query.SQL.Add('                                        bdcr_valor_compensado,              ');
        Query.SQL.Add('                                        bdcr_recebimento)                   ');
        Query.SQL.Add('                               values (:bdcr_empresa,                       ');
        Query.SQL.Add('                                       :bdcr_bordero_comp_cartao,           ');
        Query.SQL.Add('                                       :bdcr_sequencial,                    ');
        Query.SQL.Add('                                       :bdcr_dt_compensado,                 ');
        Query.SQL.Add('                                       :bdcr_valor_compensado,              ');
        Query.SQL.Add('                                       :bdcr_recebimento)                   ');
        Query.ParamByName('bdcr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
        Query.ParamByName('bdcr_bordero_comp_cartao').AsInteger := DMBorderoCompCartao.fdqryTB_BD_COMP_CARTAOBDC_ID.AsInteger;
        Query.ParamByName('bdcr_sequencial').AsInteger := SequencialBorderoCompCartaoItem(DMBorderoCompCartao.fdqryTB_BD_COMP_CARTAOBDC_ID.AsInteger);
        Query.ParamByName('bdcr_dt_compensado').AsDateTime := DMBorderoCompCartao.fdqryTB_BD_COMP_CARTAOBDC_DT_COMPENSADO.AsDateTime;
        Query.ParamByName('bdcr_valor_compensado').AsCurrency := 0;
        Query.ParamByName('bdcr_recebimento').AsInteger := DMBorderoCompCartao.fdqrySEL_RECEBIMENTOSREC_ID.AsInteger;
        Query.ExecSQL;
        if (DMBorderoCompCartao.fdtrnsBorderoCompCartao.Active) then
          DMBorderoCompCartao.fdtrnsBorderoCompCartao.CommitRetaining;
      end;
      DMBorderoCompCartao.fdqrySEL_RECEBIMENTOS.Next
    end;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

function SequencialBorderoCompCartaoItem(pBorderoPagamento: Integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBorderoCompCartao.fdtrnsBorderoCompCartao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_bordero_comp_cartao_rec.bdcr_sequencial), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_bordero_comp_cartao_rec                                                   ');
    Query.SQL.Add('where                                                                              ');
    Query.SQL.Add('  (tb_bordero_comp_cartao_rec.bdcr_empresa = :bdcr_empresa) and                     ');
    Query.SQL.Add('  (tb_bordero_comp_cartao_rec.bdcr_bordero_comp_cartao = :bdcr_bordero_comp_cartao) ');
    Query.ParamByName('bdcr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('bdcr_bordero_comp_cartao').AsInteger := pBorderoPagamento;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

procedure ExcluirBorderoCompCartaoItem(pBorderoDeposito: integer);
var
  Query: TFDQuery;
  proximo_id: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBorderoCompCartao.fdtrnsBorderoCompCartao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_bordero_comp_cartao_rec    ');
    Query.SQL.Add(' where (bdcr_empresa = :bdcr_empresa) and     ');
    Query.SQL.Add('      (bdcr_bordero_comp_cartao = :bdcr_bordero_comp_cartao)  ');
    Query.ParamByName('bdcr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('bdcr_bordero_comp_cartao').AsInteger := pBorderoDeposito;
    Query.ExecSQL;
    if (DMBorderoCompCartao.fdtrnsBorderoCompCartao.Active) then
      DMBorderoCompCartao.fdtrnsBorderoCompCartao.CommitRetaining;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

// Selecionar Recebimentos

procedure AbrirQuerySelecionarRecebimentos(pAbertura: TParametro);
begin
  DMBorderoCompCartao.fdqrySEL_RECEBIMENTOS.Close;
  DMBorderoCompCartao.fdqrySEL_RECEBIMENTOS.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBorderoCompCartao.fdqrySEL_RECEBIMENTOS.ParamByName('bdcr_bordero_comp_cartao').AsInteger := pAbertura.pInteger01;
  DMBorderoCompCartao.fdqrySEL_RECEBIMENTOS.Open();
end;

procedure FecharQuerySelecionarRecebimentos;
begin
  DMBorderoCompCartao.fdqrySEL_RECEBIMENTOS.Close;
end;

procedure MarcarRecebimentos(str: string);
var
  registro: TBookmark;
begin
  if not(DMBorderoCompCartao.fdqrySEL_RECEBIMENTOS.Active) then
    Exit;
  registro := DMBorderoCompCartao.fdqrySEL_RECEBIMENTOS.GetBookmark;
  DMBorderoCompCartao.fdqrySEL_RECEBIMENTOS.DisableControls;
  try
    DMBorderoCompCartao.fdqrySEL_RECEBIMENTOS.First;
    while not(DMBorderoCompCartao.fdqrySEL_RECEBIMENTOS.Eof) do
    begin
      DMBorderoCompCartao.fdqrySEL_RECEBIMENTOS.Edit;
      DMBorderoCompCartao.fdqrySEL_RECEBIMENTOSREC_SELECIONADO.AsString := str;
      DMBorderoCompCartao.fdqrySEL_RECEBIMENTOS.Post;
      DMBorderoCompCartao.fdqrySEL_RECEBIMENTOS.Next
    end;
  finally
    if (Registro <> nil) and (DMBorderoCompCartao.fdqrySEL_RECEBIMENTOS.RecordCount > 0) then
    begin
      DMBorderoCompCartao.fdqrySEL_RECEBIMENTOS.GotoBookmark(Registro);
      DMBorderoCompCartao.fdqrySEL_RECEBIMENTOS.FreeBookmark(Registro);
    end;
    DMBorderoCompCartao.fdqrySEL_RECEBIMENTOS.EnableControls;
  end;
end;

procedure FiltrarQuerySelecionarRecebimentos(pBorderoRecebimento: Integer; pDataVenctoInicial, pDataVenctoFinal: TDate);
var
  SqlPadrao: String;
begin
  DMBorderoCompCartao.fdqrySEL_RECEBIMENTOS.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMBorderoCompCartao.fdqrySEL_RECEBIMENTOS);
  DMBorderoCompCartao.fdqrySEL_RECEBIMENTOS.SQL.Clear;
  DMBorderoCompCartao.fdqrySEL_RECEBIMENTOS.SQL.Add(SqlPadrao);
  DMBorderoCompCartao.fdqrySEL_RECEBIMENTOS.SQL.Add(' where  (tb_recebimento.rec_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ') ');
  DMBorderoCompCartao.fdqrySEL_RECEBIMENTOS.SQL.Add('    and (tb_recebimento.rec_aberto = ''S'')                                        ');
  DMBorderoCompCartao.fdqrySEL_RECEBIMENTOS.SQL.Add('    and (tb_recebimento.rec_status = ''PC'')                                        ');
  if (pDataVenctoFinal  >= pDataVenctoInicial) and (pDataVenctoFinal > 0) then
    DMBorderoCompCartao.fdqrySEL_RECEBIMENTOS.SQL.Add(' and ( tb_recebimento.rec_dt_vencimento between ' + TGlobal.GetInstance.DataSQL(pDataVenctoInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataVenctoFinal) + ')' );

  DMBorderoCompCartao.fdqrySEL_RECEBIMENTOS.SQL.Add('    and(                                                                           ');
  DMBorderoCompCartao.fdqrySEL_RECEBIMENTOS.SQL.Add('         not exists                                                                ');
  DMBorderoCompCartao.fdqrySEL_RECEBIMENTOS.SQL.Add('            (select '''' from tb_bordero_comp_cartao_rec                            ');
  DMBorderoCompCartao.fdqrySEL_RECEBIMENTOS.SQL.Add('             where (tb_bordero_comp_cartao_rec.bdcr_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ') and                ');
  DMBorderoCompCartao.fdqrySEL_RECEBIMENTOS.SQL.Add('                   (tb_bordero_comp_cartao_rec.bdcr_bordero_comp_cartao = ' + IntToStr(pBorderoRecebimento) + ') and      ');
  DMBorderoCompCartao.fdqrySEL_RECEBIMENTOS.SQL.Add('                   (tb_bordero_comp_cartao_rec.bdcr_recebimento = tb_recebimento.rec_id))                    ');
  DMBorderoCompCartao.fdqrySEL_RECEBIMENTOS.SQL.Add('         )                                                                                                    ');

  DMBorderoCompCartao.fdqrySEL_RECEBIMENTOS.SQL.Add('   order by tb_recebimento.rec_dt_vencimento  ');

  DMBorderoCompCartao.fdqrySEL_RECEBIMENTOS.Open();
end;



// Cancelar Bordero

function PodeCancelarBordero(var msg: string): Boolean;
var
  PodeCancelar: Boolean;
begin
  PodeCancelar := True;
  {
  ( 1°) - Verificar se o borderô pode ser cancelado
    (x) - O Borderô tem cheques recebidos, os cheques recebidos tiveram movimentação posterior ao borderô
  }
  if (PodeCancelar) then
  begin
    if (ExisteMovimentacaoRecebimentoSelecionado(msg)) then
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
  CancelarBaixaRecebimentos();
    // Coloca Query em Edição e muda Status para CANCELADO
  if not(DMBorderoCompCartao.fdqryTB_BD_COMP_CARTAO.State in [dsInsert, dsEdit]) then
    DMBorderoCompCartao.fdqryTB_BD_COMP_CARTAO.Edit;
  DMBorderoCompCartao.fdqryTB_BD_COMP_CARTAOBDC_STATUS.AsString := 'C';
  DMBorderoCompCartao.fdqryTB_BD_COMP_CARTAO.Post;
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
    Query.Transaction := DMBorderoCompCartao.fdtrnsBorderoCompCartao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select ');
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
    Query.SQL.Add('  (tb_recebimento_item.rit_origem_movimento = ''BD.COMP.CARTAO'') and ');
    Query.SQL.Add('  (tb_recebimento_item.rit_origem_numero = :origem_numero) ');
    Query.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('origem_numero').AsInteger := DMBorderoCompCartao.fdqryTB_BD_COMP_CARTAOBDC_ID.AsInteger;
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

procedure CancelarBaixaRecebimentos();
var
  Query: TFDQuery;
  situacao: string;
  ObjRecebimentoItem: TRecebimentoItem;
begin
  // CANCELAR AS BAIXAS DOS RECEBIMENTOS SELECIONADOS
  if (DMBorderoCompCartao.fdqryLISTA_BD_COMP_CARTAO_REC.RecordCount > 0) then
  begin
    DMBorderoCompCartao.fdqryLISTA_BD_COMP_CARTAO_REC.First;
    while not(DMBorderoCompCartao.fdqryLISTA_BD_COMP_CARTAO_REC.Eof) do
    begin
      // (1) - Inseri registro de cancelamento de recebimento no tb_recebimento_item
      ObjRecebimentoItem := TRecebimentoItem.Create;
      try
        // Alimentar Objeto para passar por parametro
        ObjRecebimentoItem.RitRecebimento := DMBorderoCompCartao.fdqryLISTA_BD_COMP_CARTAO_RECBDCR_RECEBIMENTO.AsInteger;
        ObjRecebimentoItem.RitAcao := 'CN';
        ObjRecebimentoItem.RitDtAcao := getDate;
        ObjRecebimentoItem.RitDtLancamento := getNow();
        ObjRecebimentoItem.RitValor := DMBorderoCompCartao.fdqryLISTA_BD_COMP_CARTAO_RECBDCR_VALOR_COMPENSADO.AsFloat;
        ObjRecebimentoItem.RitHistorico := 'CANCELADO PELO BORDERÔ COMP CARTÃO NR: '+DMBorderoCompCartao.fdqryTB_BD_COMP_CARTAOBDC_ID.AsString;
        ObjRecebimentoItem.RitOrigemMovimento := 'BD.COMP.CARTAO';
        ObjRecebimentoItem.RitOrigemNumero := DMBorderoCompCartao.fdqryTB_BD_COMP_CARTAOBDC_ID.AsInteger;
        ObjRecebimentoItem.RitUsuario := TGlobal.GetInstance.UsuId;
        // Lançar Baixa no Recebimento
        UClassRecebimento.LancarBaixaRecebimento(ObjRecebimentoItem, DMBorderoCompCartao.fdtrnsBorderoCompCartao);

        // Lançar Movimentação na conta bancária
        UClassContaBancaria.ExcluirMovimentacaoContaBancaria('RECEBIMENTO', DMBorderoCompCartao.fdqryLISTA_BD_COMP_CARTAO_RECBDCR_RECEBIMENTO.AsInteger, DMBorderoCompCartao.fdtrnsBorderoCompCartao);
      finally
        FreeAndnil(ObjRecebimentoItem);
      end;
      DMBorderoCompCartao.fdqryLISTA_BD_COMP_CARTAO_REC.Next;
    end;
  end;
end;

end.
