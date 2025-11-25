unit UClassBorderoResiduo;

interface

uses UClassGlobal, System.SysUtils, db, FireDAC.Comp.Client, UDMBase,
  UClassPlanoContas, UDMPlanoContas;

procedure AbrirQueryLista;
procedure FecharQueryLista();
procedure FiltrarQueryBorderoResiduo(pStatus, pTipo, pBordero, pDocumento, pCliente, pFornecedor :string; pDataInicial, pDataFinal: TDate);
procedure FinalizarCadastro(Botao, Acao: string);
procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
procedure AbrirQuery(pAbertura: TParametro);
procedure CalcularValorBordero(Acao: string);

// Recebimentos
procedure AbrirQueryRecebimentos(pAberturaItem: TParametro);
procedure FecharQueryRecebimentos();
procedure FiltrarQuerySelecionarRecebimentos(pBorderoResiduo: Integer; pValorInicial, pValorFinal: Currency);
procedure IncluirRecebimentosBorderoResiduo();
function SequencialBorderoRecebimentoRec(BorderoResiduo: Integer): Integer;
procedure MarcarRecebimentos(str: string);
procedure BaixarRecebimentos();
procedure ExcluiBaixaRecebimentosSelecionado(pOrigem: string; pOrigemNumero: Integer);
procedure AtualizarStatusRecebimentos();
procedure AtualizarJurosRecebimentos();

procedure MovimentarConta(pHistorico: String; pContaDebito, pContaCredito: Integer; pValor: Currency);
procedure LancarMovimentacaoPlanoContasRec;
procedure LancarMovimentacaoPlanoContasPag;

// Pagamentos
procedure AbrirQueryPagamentos(pAberturaItem: TParametro);
procedure FecharQueryPagamentos();
procedure FiltrarQuerySelecionarPagamentos(pBorderoResiduo: Integer; pValorInicial, pValorFinal: Currency);
procedure IncluirPagamentoBorderoResiduo();
function SequencialBorderoPagamentoPag(BorderoResiduo: Integer): Integer;
procedure MarcarPagamentos(str: string);
procedure BaixarPagamentos();
procedure ExcluiBaixaPagamentosSelecionado(pOrigem: string; pOrigemNumero: Integer);
procedure AtualizarStatusPagamentos();

//Relatório
procedure AbrirQueryRelatorioBorderoResiduo(pCodigo: Integer);
procedure AbrirQueryRelatorioBorderoResiduoRcbto(pStatus, pTipo: string; pDataInicial, pDataFinal: TDate);
procedure FecharQueryRelatorioBorderoResiduo;
procedure FecharQueryRelatorioBorderoResiduoRcbto;

// Plano de Contas
procedure AbrirQueryMovPlanoContas(pAbertura: TParametro);
procedure FecharQueryMovPlanoContas();

implementation

uses UDMBorderoResiduo, UClassAuditoria, UClassPagamento, UClassRecebimento,
  UClassMovimentoConta;

procedure AbrirQueryLista;
begin
  DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO.Close;
  DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO.ParamByName('bds_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO.ParamByName('bds_dt_emissao').AsDate := getDate;
  DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO.Open();
end;

procedure FecharQueryLista();
begin
  DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO.Close;
  if (DMBorderoResiduo.fdtrnsBorderoResiduo.Active) then
    DMBorderoResiduo.fdtrnsBorderoResiduo.Commit;
end;

procedure FiltrarQueryBorderoResiduo(pStatus, pTipo, pBordero, pDocumento, pCliente, pFornecedor :string; pDataInicial, pDataFinal: TDate);
var
  SqlPadrao: String;
begin
  DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO);
  DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO.SQL.Clear;
  DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO.SQL.Add(SqlPadrao);
  DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO.SQL.Add(' where ( tb_bordero_residuo.bds_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');

  if (pBordero <> EmptyStr) then
    DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO.SQL.Add(' and ( tb_bordero_residuo.bds_id = ' + pBordero + ')' );

  if (pTipo <> EmptyStr) then
    DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO.SQL.Add(' and ( tb_bordero_residuo.bds_tipo = ' + QuotedStr(pTipo) + ')' );

  if (pStatus <> EmptyStr) then
    DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO.SQL.Add(' and ( tb_bordero_residuo.bds_status = ' + QuotedStr(pStatus) + ')' );

  if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial)) then
    DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO.SQL.Add(' and ( tb_bordero_residuo.bds_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );

  if (pTipo = 'R') then
  begin
    if (pDocumento <> EmptyStr) or (pCliente <> EmptyStr) then
    begin
      DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO.SQL.Add(' and (tb_bordero_residuo.bds_id in (select distinct(tb_bordero_residuo_rec.bdsr_bordero_residuo) ');
      DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO.SQL.Add('                                     from tb_bordero_residuo_rec ');
      DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO.SQL.Add('                                     left outer join tb_recebimento on (tb_bordero_residuo_rec.bdsr_recebimento = tb_recebimento.rec_id) ');
      DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO.SQL.Add('                                                                   and (tb_bordero_residuo_rec.bdsr_empresa = tb_recebimento.rec_empresa) ');
      DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO.SQL.Add('                                     where (tb_bordero_residuo_rec.bdsr_empresa = '+ IntToStr(TGlobal.GetInstance.EmpId) +') ');
      if (pDocumento <> EmptyStr) then
        DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO.SQL.Add('                                     and (tb_recebimento.rec_documento = '+ QuotedStr(pDocumento) +'))) ')
      else
      if (pCliente <> EmptyStr) then
        DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO.SQL.Add('                                     and (tb_recebimento.rec_cliente = '+ pCliente +'))) ');
    end;
  end;

  DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO.SQL.Add(' order by tb_bordero_residuo.bds_id desc');
  DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO.Open();
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMBorderoResiduo.fdtrnsBorderoResiduo.StartTransaction;
  DMBorderoResiduo.fdqryTB_BORDERO_RESIDUO.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMBorderoResiduo.fdqryTB_BORDERO_RESIDUO.Insert;

    // 3 - Buscar o ultimo sequencial
    DMBorderoResiduo.fdqryTB_BORDERO_RESIDUOBDS_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMBorderoResiduo.fdqryTB_BORDERO_RESIDUOBDS_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_BORDERO_RESIDUO');

    // 4 - Preecher os campos chave
    DMBorderoResiduo.fdqryTB_BORDERO_RESIDUOBDS_STATUS.AsString := 'A';
    DMBorderoResiduo.fdqryTB_BORDERO_RESIDUOBDS_TIPO.AsString := 'R';
    DMBorderoResiduo.fdqryTB_BORDERO_RESIDUOBDS_DT_LANCAMENTO.AsDateTime := getNow;
    DMBorderoResiduo.fdqryTB_BORDERO_RESIDUOBDS_DT_EMISSAO.AsDateTime := getDate;
    DMBorderoResiduo.fdqryTB_BORDERO_RESIDUOBDS_QTDE_REC.AsFloat := 0;
    DMBorderoResiduo.fdqryTB_BORDERO_RESIDUOBDS_VALOR_REC.AsFloat := 0;
    DMBorderoResiduo.fdqryTB_BORDERO_RESIDUOBDS_QTDE_CREDITO_REC.AsFloat := 0;
    DMBorderoResiduo.fdqryTB_BORDERO_RESIDUOBDS_VALOR_CREDITO_REC.AsFloat := 0;
    DMBorderoResiduo.fdqryTB_BORDERO_RESIDUOBDS_QTDE_PAG.AsFloat := 0;
    DMBorderoResiduo.fdqryTB_BORDERO_RESIDUOBDS_VALOR_PAG.AsFloat := 0;
    DMBorderoResiduo.fdqryTB_BORDERO_RESIDUOBDS_QTDE_CREDITO_PAG.AsFloat := 0;
    DMBorderoResiduo.fdqryTB_BORDERO_RESIDUOBDS_VALOR_CREDITO_PAG.AsFloat := 0;
    DMBorderoResiduo.fdqryTB_BORDERO_RESIDUOBDS_QTDE_REC.AsFloat := 0;

    DMBorderoResiduo.fdqryTB_BORDERO_RESIDUOBDS_USUARIO.AsInteger := TGlobal.GetInstance.UsuId;
    // 5 - Aplicar um commit não cíclico
    DMBorderoResiduo.fdqryTB_BORDERO_RESIDUO.Post;
    if (DMBorderoResiduo.fdtrnsBorderoResiduo.Active) then
      DMBorderoResiduo.fdtrnsBorderoResiduo.CommitRetaining;

    // 6 - Colocar o dataset em modo de edição
    DMBorderoResiduo.fdqryTB_BORDERO_RESIDUO.Edit;

  end
  else
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C')  then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;

end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  mensagem: string;
  vBorderoID, vBorderoDesc: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vBorderoID   := DMBorderoResiduo.fdqryTB_BORDERO_RESIDUOBDS_ID.AsString;
    vBorderoDesc := 'BORDERO DE RESIDUO: ' + DMBorderoResiduo.fdqryTB_BORDERO_RESIDUOBDS_ID.AsString;
    if (Acao = 'I') then
    begin
      // Calcular totais Bordero
      UClassBorderoResiduo.CalcularValorBordero(Acao);


      if (DMBorderoResiduo.fdqryTB_BORDERO_RESIDUOBDS_TIPO.AsString = 'R') then
      begin
        // Baixar Recebimentos
        UClassBorderoResiduo.BaixarRecebimentos();
        // Lançar Movimentação do Plano de Contas
        UClassBorderoResiduo.LancarMovimentacaoPlanoContasRec;
      end
      else
      if (DMBorderoResiduo.fdqryTB_BORDERO_RESIDUOBDS_TIPO.AsString = 'P') then
      begin
        // Baixar Recebimentos
        UClassBorderoResiduo.BaixarPagamentos();
        // Lançar Movimentação do Plano de Contas
        UClassBorderoResiduo.LancarMovimentacaoPlanoContasPag;
      end;

      // Gravar Bordero Recebimento
      if (DMBorderoResiduo.fdqryTB_BORDERO_RESIDUO.State in [dsEdit, dsInsert]) then
        DMBorderoResiduo.fdqryTB_BORDERO_RESIDUO.Post;
    end
    else
    if (Acao = 'V') then
    begin
      if (DMBorderoResiduo.fdqryTB_BORDERO_RESIDUO.State in [dsEdit, dsInsert]) then
        DMBorderoResiduo.fdqryTB_BORDERO_RESIDUO.Post;
    end
    else
    if (Acao = 'C') then
    begin
      //CancelarBordero();
      if (DMBorderoResiduo.fdqryTB_BORDERO_RESIDUOBDS_TIPO.AsString = 'R') then
      begin
        UClassBorderoResiduo.AtualizarJurosRecebimentos();
        UClassBorderoResiduo.ExcluiBaixaRecebimentosSelecionado('BD.RESIDUO', DMBorderoResiduo.fdqryTB_BORDERO_RESIDUOBDS_ID.AsInteger);
        UClassMovimentoConta.CancelarMovimentacaoConta('BD.RESIDUO', DMBorderoResiduo.fdqryTB_BORDERO_RESIDUOBDS_ID.AsInteger, DMBorderoResiduo.fdtrnsBorderoResiduo);
      end
      else
      if (DMBorderoResiduo.fdqryTB_BORDERO_RESIDUOBDS_TIPO.AsString = 'P') then
      begin
        UClassBorderoResiduo.ExcluiBaixaPagamentosSelecionado('BD.RESIDUO', DMBorderoResiduo.fdqryTB_BORDERO_RESIDUOBDS_ID.AsInteger);
        UClassMovimentoConta.CancelarMovimentacaoConta('BD.RESIDUO', DMBorderoResiduo.fdqryTB_BORDERO_RESIDUOBDS_ID.AsInteger, DMBorderoResiduo.fdtrnsBorderoResiduo);
      end;
      // Coloca Query em Edição e muda Status para CANCELADO
      if not(DMBorderoResiduo.fdqryTB_BORDERO_RESIDUO.State in [dsInsert, dsEdit]) then
        DMBorderoResiduo.fdqryTB_BORDERO_RESIDUO.Edit;
      DMBorderoResiduo.fdqryTB_BORDERO_RESIDUOBDS_STATUS.AsString := 'CN';
      DMBorderoResiduo.fdqryTB_BORDERO_RESIDUO.Post;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      UClassAuditoria.AuditarQuery('TB_BORDERO_RESIDUO', 'BODERÔ DE RESIDUO', vBorderoID, vBorderoDesc, Acao, getNow, Nil, Nil, DMBorderoResiduo.fdtrnsBorderoResiduo, TGlobal.GetInstance.UsuId);
    end;
    // Comitar e fechar Transação
    if (DMBorderoResiduo.fdtrnsBorderoResiduo.Active) then
      DMBorderoResiduo.fdtrnsBorderoResiduo.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (Acao = 'I') then
    begin
      if (not(DMBorderoResiduo.fdqryTB_BORDERO_RESIDUO.Active)) then
        Exit;
      // Excluir Bordero Recebimento Itens
      //UClassBorderoRecebimento.ExcluirBorderoRecebimentoItem(DMBorderoResiduo.fdqryTB_BORDERO_RESIDUOBDR_ID.AsInteger);

      // Excluir Usuairio
      DMBorderoResiduo.fdqryTB_BORDERO_RESIDUO.Delete;
      if (DMBorderoResiduo.fdtrnsBorderoResiduo.Active) then
        DMBorderoResiduo.fdtrnsBorderoResiduo.Commit;
    end
    else
    begin
      if (DMBorderoResiduo.fdqryTB_BORDERO_RESIDUO.State in [dsEdit]) then
        DMBorderoResiduo.fdqryTB_BORDERO_RESIDUO.Cancel;
      if (DMBorderoResiduo.fdtrnsBorderoResiduo.Active) then
        DMBorderoResiduo.fdtrnsBorderoResiduo.Rollback;
    end;
  end;
  // Fechar Query Lista Itens
  UClassBorderoResiduo.FecharQueryRecebimentos;
  UClassBorderoResiduo.FecharQueryPagamentos;
  // Fechar Query Manutenção Recebimento
  DMBorderoResiduo.fdqryTB_BORDERO_RESIDUO.Close;
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  UClassBorderoResiduo.AbrirQueryRecebimentos(pAbertura);
  UClassBorderoResiduo.AbrirQueryPagamentos(pAbertura);

  // Abrir Query Lista Mov. Conta Bancaria
  UClassBorderoResiduo.AbrirQueryMovPlanoContas(pAbertura);

  DMBorderoResiduo.fdqryTB_BORDERO_RESIDUO.Close;
  DMBorderoResiduo.fdqryTB_BORDERO_RESIDUO.ParamByName('bds_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBorderoResiduo.fdqryTB_BORDERO_RESIDUO.ParamByName('bds_id').AsInteger := pAbertura.pInteger01;
  DMBorderoResiduo.fdqryTB_BORDERO_RESIDUO.Open();
end;

procedure CalcularValorBordero(Acao: string);
begin
  if ((Acao = 'I') or (Acao = 'A')) then
  begin
    // CalcularValorBordero
    DMBorderoResiduo.fdqryTB_BORDERO_RESIDUO.OnCalcFields(DMBorderoResiduo.fdqryTB_BORDERO_RESIDUO);
    // Recebimentos
    // Débito
    DMBorderoResiduo.fdqryTB_BORDERO_RESIDUOBDS_QTDE_REC.AsInteger := DMBorderoResiduo.fdqryTB_BORDERO_RESIDUOFC_QTDE_REC.AsInteger;
    DMBorderoResiduo.fdqryTB_BORDERO_RESIDUOBDS_VALOR_REC.AsFloat := DMBorderoResiduo.fdqryTB_BORDERO_RESIDUOFC_VALOR_REC.AsFloat;
    // Crédito
    DMBorderoResiduo.fdqryTB_BORDERO_RESIDUOBDS_QTDE_CREDITO_REC.AsInteger := DMBorderoResiduo.fdqryTB_BORDERO_RESIDUOFC_QTDE_CREDITO_REC.AsInteger;
    DMBorderoResiduo.fdqryTB_BORDERO_RESIDUOBDS_VALOR_CREDITO_REC.AsFloat  := DMBorderoResiduo.fdqryTB_BORDERO_RESIDUOFC_VALOR_CREDITO_REC.AsFloat;
    // Pagamentos
    // Débito
    DMBorderoResiduo.fdqryTB_BORDERO_RESIDUOBDS_QTDE_PAG.AsInteger := DMBorderoResiduo.fdqryTB_BORDERO_RESIDUOFC_QTDE_PAG.AsInteger;
    DMBorderoResiduo.fdqryTB_BORDERO_RESIDUOBDS_VALOR_PAG.AsFloat := DMBorderoResiduo.fdqryTB_BORDERO_RESIDUOFC_VALOR_PAG.AsFloat;
    // Crédito
    DMBorderoResiduo.fdqryTB_BORDERO_RESIDUOBDS_QTDE_CREDITO_PAG.AsInteger := DMBorderoResiduo.fdqryTB_BORDERO_RESIDUOFC_QTDE_CREDITO_PAG.AsInteger;
    DMBorderoResiduo.fdqryTB_BORDERO_RESIDUOBDS_VALOR_CREDITO_PAG.AsFloat  := DMBorderoResiduo.fdqryTB_BORDERO_RESIDUOFC_VALOR_CREDITO_PAG.AsFloat;
  end;
end;

// Bordero Recebimento
procedure AbrirQueryRecebimentos(pAberturaItem: TParametro);
begin
  DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_REC.Close;
  DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_REC.ParamByName('bdsr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_REC.ParamByName('bdsr_bordero_residuo').AsInteger := pAberturaItem.pInteger01;
  DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_REC.Open();
end;

procedure FecharQueryRecebimentos();
begin
   DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_REC.Close;
end;

procedure FiltrarQuerySelecionarRecebimentos(pBorderoResiduo: Integer; pValorInicial, pValorFinal: Currency);
var
  SqlPadrao: String;
begin
  DMBorderoResiduo.fdqrySEL_RECEBIMENTOS.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMBorderoResiduo.fdqrySEL_RECEBIMENTOS);
  DMBorderoResiduo.fdqrySEL_RECEBIMENTOS.SQL.Clear;
  DMBorderoResiduo.fdqrySEL_RECEBIMENTOS.SQL.Add(SqlPadrao);
  DMBorderoResiduo.fdqrySEL_RECEBIMENTOS.SQL.Add(' where  (tb_recebimento.rec_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ') ');
  DMBorderoResiduo.fdqrySEL_RECEBIMENTOS.SQL.Add('    and (tb_recebimento.rec_aberto = ''S'')                                        ');
  DMBorderoResiduo.fdqrySEL_RECEBIMENTOS.SQL.Add('  and ((select coalesce(valor_aberto, 0) from sp_recebimento_aberto(tb_recebimento.rec_empresa, tb_recebimento.rec_id, current_date)) >= ' + StringReplace(CurrToStr(pValorInicial), ',', '.', []) + ' and ');
  DMBorderoResiduo.fdqrySEL_RECEBIMENTOS.SQL.Add('       (select coalesce(valor_aberto, 0) from sp_recebimento_aberto(tb_recebimento.rec_empresa, tb_recebimento.rec_id, current_date)) <= ' + StringReplace(CurrToStr(pValorFinal), ',', '.', []) + ' )     ');
  DMBorderoResiduo.fdqrySEL_RECEBIMENTOS.SQL.Add('    and(                                                                           ');
  DMBorderoResiduo.fdqrySEL_RECEBIMENTOS.SQL.Add('         not exists                                                                ');
  DMBorderoResiduo.fdqrySEL_RECEBIMENTOS.SQL.Add('            (select '''' from tb_bordero_residuo_rec                            ');
  DMBorderoResiduo.fdqrySEL_RECEBIMENTOS.SQL.Add('             where (tb_bordero_residuo_rec.bdsr_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ') and                ');
  DMBorderoResiduo.fdqrySEL_RECEBIMENTOS.SQL.Add('                   (tb_bordero_residuo_rec.bdsr_bordero_residuo = ' + IntToStr(pBorderoResiduo) + ') and      ');
  DMBorderoResiduo.fdqrySEL_RECEBIMENTOS.SQL.Add('                   (tb_bordero_residuo_rec.bdsr_recebimento = tb_recebimento.rec_id))                    ');
  DMBorderoResiduo.fdqrySEL_RECEBIMENTOS.SQL.Add('         )                                                                                                    ');

  DMBorderoResiduo.fdqrySEL_RECEBIMENTOS.SQL.Add('   order by tb_recebimento.rec_dt_vencimento  ');

  DMBorderoResiduo.fdqrySEL_RECEBIMENTOS.Open();
end;

// Incluir Recebimento no Borderô
procedure IncluirRecebimentosBorderoResiduo();
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DmBase.fdconBase;
    Query.Transaction := DMBorderoResiduo.fdtrnsBorderoResiduo;

    DMBorderoResiduo.fdqrySEL_RECEBIMENTOS.First;
    while (not(DMBorderoResiduo.fdqrySEL_RECEBIMENTOS.Eof)) do
    begin
      if (Trim(DMBorderoResiduo.fdqrySEL_RECEBIMENTOSREC_SELECIONADO.AsString) = 'S') then
      begin
        Query.Close;
        Query.SQL.Clear;
        Query.SQL.Add('insert into tb_bordero_residuo_rec (bdsr_empresa, bdsr_bordero_residuo, bdsr_sequecial, bdsr_recebimento, bdsr_valor, bdsr_valor_multa, bdsr_valor_juros) ');
        Query.SQL.Add('values (:bdsr_empresa, :bdsr_bordero_residuo, :bdsr_sequecial, :bdsr_recebimento, :bdsr_valor, :bdsr_valor_multa, :bdsr_valor_juros)                      ');
        Query.ParamByName('bdsr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
        Query.ParamByName('bdsr_bordero_residuo').AsInteger := DMBorderoResiduo.fdqryTB_BORDERO_RESIDUOBDS_ID.AsInteger;
        Query.ParamByName('bdsr_sequecial').AsInteger := SequencialBorderoRecebimentoRec(DMBorderoResiduo.fdqryTB_BORDERO_RESIDUOBDS_ID.AsInteger);
        Query.ParamByName('bdsr_recebimento').AsInteger := DMBorderoResiduo.fdqrySEL_RECEBIMENTOSREC_ID.AsInteger;
        Query.ParamByName('bdsr_valor').AsFloat := DMBorderoResiduo.fdqrySEL_RECEBIMENTOSVALOR_ABERTO.AsFloat;
        if (DMBorderoResiduo.fdqrySEL_RECEBIMENTOSREC_COBRAR_JUROS.AsString = 'S') then
        begin
          Query.ParamByName('bdsr_valor_juros').AsFloat := DMBorderoResiduo.fdqrySEL_RECEBIMENTOSJUROS_ABERTO.AsFloat;
          Query.ParamByName('bdsr_valor_multa').AsFloat := TGlobal.GetInstance.iif(DMBorderoResiduo.fdqrySEL_RECEBIMENTOSDIAS_ATRASO.AsInteger > 0, DMBorderoResiduo.fdqrySEL_RECEBIMENTOSREC_VALOR_MULTA.AsFloat, 0);
        end
        else
        begin
          Query.ParamByName('bdsr_valor_juros').AsFloat := 0;
          Query.ParamByName('bdsr_valor_multa').AsFloat := 0;
        end;
        Query.ExecSQL;
      end;
      DMBorderoResiduo.fdqrySEL_RECEBIMENTOS.Next
    end;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

function SequencialBorderoRecebimentoRec(BorderoResiduo: Integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBorderoResiduo.fdtrnsBorderoResiduo;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_bordero_residuo_rec.bdsr_sequecial), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_bordero_residuo_rec                                                   ');
    Query.SQL.Add('where                                                                              ');
    Query.SQL.Add('  (tb_bordero_residuo_rec.bdsr_empresa = :bdsr_empresa) and                     ');
    Query.SQL.Add('  (tb_bordero_residuo_rec.bdsr_bordero_residuo = :bdsr_bordero_residuo) ');
    Query.ParamByName('bdsr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('bdsr_bordero_residuo').AsInteger := BorderoResiduo;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

procedure MarcarRecebimentos(str: string);
var
  registro: TBookmark;
begin
  if not(DMBorderoResiduo.fdqrySEL_RECEBIMENTOS.Active) then
    Exit;
  registro := DMBorderoResiduo.fdqrySEL_RECEBIMENTOS.GetBookmark;
  DMBorderoResiduo.fdqrySEL_RECEBIMENTOS.DisableControls;
  try
    DMBorderoResiduo.fdqrySEL_RECEBIMENTOS.First;
    while not(DMBorderoResiduo.fdqrySEL_RECEBIMENTOS.Eof) do
    begin
      DMBorderoResiduo.fdqrySEL_RECEBIMENTOS.Edit;
      DMBorderoResiduo.fdqrySEL_RECEBIMENTOSREC_SELECIONADO.AsString := str;
      DMBorderoResiduo.fdqrySEL_RECEBIMENTOS.Post;
      DMBorderoResiduo.fdqrySEL_RECEBIMENTOS.Next
    end;
  finally
    if (Registro <> nil) and (DMBorderoResiduo.fdqrySEL_RECEBIMENTOS.RecordCount > 0) then
    begin
      DMBorderoResiduo.fdqrySEL_RECEBIMENTOS.GotoBookmark(Registro);
      DMBorderoResiduo.fdqrySEL_RECEBIMENTOS.FreeBookmark(Registro);
    end;
    DMBorderoResiduo.fdqrySEL_RECEBIMENTOS.EnableControls;
  end;
end;

procedure BaixarRecebimentos();
var
  registro: TBookmark;
  ObjRecebimentoItem: TRecebimentoItem;
begin
  registro := DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_REC.GetBookmark;
  DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_REC.DisableControls;
  try
    DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_REC.First;
    while not(DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_REC.Eof) do
    begin
      ObjRecebimentoItem := TRecebimentoItem.Create;
      try
        // Alimentar Objeto para passar por parametro
        ObjRecebimentoItem.RitRecebimento := DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_RECBDSR_RECEBIMENTO.AsInteger;
        ObjRecebimentoItem.RitAcao := 'RC';
        ObjRecebimentoItem.RitDtAcao := DMBorderoResiduo.fdqryTB_BORDERO_RESIDUOBDS_DT_EMISSAO.AsDateTime;
        ObjRecebimentoItem.RitDtLancamento := DMBorderoResiduo.fdqryTB_BORDERO_RESIDUOBDS_DT_LANCAMENTO.AsDateTime;
        ObjRecebimentoItem.RitValor := DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_RECBDSR_VALOR.AsFloat;
        ObjRecebimentoItem.RitHistorico := 'BAIXADO PELO BORDERÔ NR: '+DMBorderoResiduo.fdqryTB_BORDERO_RESIDUOBDS_ID.AsString;
        ObjRecebimentoItem.RitOrigemMovimento := 'BD.RESIDUO';
        ObjRecebimentoItem.RitEspecieMoeda := 'RS';
        ObjRecebimentoItem.RitOrigemNumero := DMBorderoResiduo.fdqryTB_BORDERO_RESIDUOBDS_ID.AsInteger;
        ObjRecebimentoItem.RitUsuario := TGlobal.GetInstance.UsuId;
        // Lançar Baixa no Recebimento
        UClassRecebimento.LancarBaixaRecebimento(ObjRecebimentoItem, DMBorderoResiduo.fdtrnsBorderoResiduo);
      finally
        FreeAndnil(ObjRecebimentoItem);
      end;
      // Gravar valor de Juros no Campo se Houver
      if (DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_RECBDSR_VALOR_JUROS.AsCurrency > 0) then
        UClassRecebimento.AtualizarJurosRecebimento('RC', DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_RECBDSR_RECEBIMENTO.AsInteger,
                                                    DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_RECBDSR_VALOR_JUROS.AsCurrency,
                                                    DMBorderoResiduo.fdtrnsBorderoResiduo);
      DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_REC.Next
    end;
  finally
    if (Registro <> nil) and (DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_REC.RecordCount > 0) then
    begin
      DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_REC.GotoBookmark(Registro);
      DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_REC.FreeBookmark(Registro);
    end;
    DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_REC.EnableControls;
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
    Query.Transaction := DMBorderoResiduo.fdtrnsBorderoResiduo;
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
  DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_REC.First;
  while not(DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_REC.Eof) do
  begin
    Query := TFDQuery.Create(nil);
    try
      vSituacao := UClassRecebimento.RetornaStatusRecebimento(DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_RECBDSR_RECEBIMENTO.AsInteger, getDate, DMBorderoResiduo.fdtrnsBorderoResiduo);

      Query.Connection := DMBase.fdconBase;
      Query.Transaction := DMBorderoResiduo.fdtrnsBorderoResiduo;
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add('update tb_recebimento                            ');
      Query.SQL.Add('set tb_recebimento.rec_status = :rec_status, ');
      Query.SQL.Add('    tb_recebimento.rec_aberto = :rec_aberto      ');
      Query.SQL.Add('where                                            ');
      Query.SQL.Add('  (tb_recebimento.rec_empresa = :rec_empresa)    ');
      Query.SQL.Add('  and (tb_recebimento.rec_id = :rec_id)          ');
      Query.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
      Query.ParamByName('rec_id').AsInteger := DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_RECBDSR_RECEBIMENTO.AsInteger;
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
    DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_REC.Next;
  end;
end;

procedure AtualizarJurosRecebimentos();
begin
  try
    if not(DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_REC.Active) then
      Exit;
    DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_REC.First;
    while not(DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_REC.Eof) do
    begin
      // Se tiver Recebido algum valor tirar Retirar valor de Juros do recebimento que gravou ao lançar o borderô
      if (DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_RECBDSR_VALOR_JUROS.AsCurrency > 0) then
        UClassRecebimento.AtualizarJurosRecebimento('CN', DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_RECBDSR_RECEBIMENTO.AsInteger,
                                                     DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_RECBDSR_VALOR_JUROS.AsCurrency,
                                                     DMBorderoResiduo.fdtrnsBorderoResiduo);

      DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_REC.Next;
    end;

  except
    on E : Exception do
    begin
      raise Exception.Create('Erro Atualiza Juros Recebimentos' + E.Message);
    end;
  end;
end;

procedure MovimentarConta(pHistorico: String; pContaDebito, pContaCredito: Integer; pValor: Currency);
var
  ObjMovConta : TMovimentoConta;
begin
  ObjMovConta := TMovimentoConta.Create;
  try
    // Alimentar Objeto para passar por parametro
    ObjMovConta.MovContaDebito   := pContaDebito;
    ObjMovConta.MovContaCredito  := pContaCredito;
    ObjMovConta.MovStatus        := 'P';
    ObjMovConta.MovDtEmissao     := DMBorderoResiduo.fdqryTB_BORDERO_RESIDUOBDS_DT_EMISSAO.AsDateTime;
    ObjMovConta.MovDtCompensado  := DMBorderoResiduo.fdqryTB_BORDERO_RESIDUOBDS_DT_EMISSAO.AsDateTime;
    ObjMovConta.MovDtAgendado    := DMBorderoResiduo.fdqryTB_BORDERO_RESIDUOBDS_DT_EMISSAO.AsDateTime;
    ObjMovConta.MovDtLancamento  := getNow;
    ObjMovConta.MovValor         := pValor;
    ObjMovConta.MovCompensado    := 'S';
    ObjMovConta.MovUsuario       := TGlobal.GetInstance.UsuId;
    ObjMovConta.MovHistorico     := 'MOVIMENTO REF ' + pHistorico + ' BD.RESIDUO: ' + DMBorderoResiduo.fdqryTB_BORDERO_RESIDUOBDS_ID.AsString;
    ObjMovConta.MovObservacao    := EmptyStr;
    ObjMovConta.MovOrigem        := 'BD.RESIDUO';
    ObjMovConta.MovIdOrigem      := DMBorderoResiduo.fdqryTB_BORDERO_RESIDUOBDS_ID.AsInteger;

    UClassMovimentoConta.IncluirMovimentacaoConta(ObjMovConta, DMBorderoResiduo.fdtrnsBorderoResiduo)
  finally
    FreeAndnil(ObjMovConta);
  end;
end;

procedure LancarMovimentacaoPlanoContasRec();
var
  registro: TBookmark;
  vValorDebito, vValorCredito, vValorJuros, vValorDesconto: Currency;
begin
  vValorDebito   := 0;
  vValorCredito  := 0;
  vValorJuros    := 0;
  vValorDesconto := 0;

  UClassPlanoContas.AbrirConfPlanoContas;
  try
    DMBorderoResiduo.fdqryTB_BORDERO_RESIDUOBDS_CONTA.AsInteger := DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_RESIDUO_RECEBIMENTO.AsInteger;

    if not(DMBorderoResiduo.fdqryTB_BORDERO_RESIDUOBDS_CONTA.AsInteger > 0) then
      Exit;

    DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_REC.DisableControls;
    try
      DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_REC.First;
      while not(DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_REC.Eof) do
      begin
        if (DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_RECREC_TIPO.AsString = 'CR') then
          vValorCredito := vValorCredito + DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_RECBDSR_VALOR.AsCurrency
        else
        if (DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_RECREC_TIPO.AsString = 'JR') then
          vValorJuros := vValorJuros + DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_RECBDSR_VALOR.AsCurrency
        else
        // Boleto não lança Residuo pois já Creditou o Valor do Boleto no momento que baixou, então o que esta sendo baixado é apenas juros e multa
        if (DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_RECREC_BOLETO.AsString <> 'S') then
        begin
          vValorDebito   := vValorDebito + DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_RECBDSR_VALOR.AsCurrency;
          vValorJuros    := vValorJuros + DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_RECBDSR_VALOR_JUROS.AsCurrency
                                        + DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_RECBDSR_VALOR_MULTA.AsCurrency
                                        + DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_RECREC_VALOR_ACRESCIMO.AsCurrency;
          vValorDesconto := vValorDesconto + DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_RECREC_VALOR_DESCONTO.AsCurrency;
        end;
        DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_REC.Next;
      end;
    finally
      DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_REC.EnableControls;
    end;

    // Débito
    if (DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CONTA_RECEBER.AsInteger > 0) and (DMBorderoResiduo.fdqryTB_BORDERO_RESIDUOBDS_CONTA.AsInteger > 0) and (vValorDebito > 0) then
      MovimentarConta('BX. DEBITO', DMBorderoResiduo.fdqryTB_BORDERO_RESIDUOBDS_CONTA.AsInteger, DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CONTA_RECEBER.AsInteger, vValorDebito);

    // Mora Juros
    if (DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CONTA_RECEBER.AsInteger > 0) and (DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_JUROS_RECEBIDOS.AsInteger > 0) and (vValorJuros > 0) then
      MovimentarConta('BX. JUROS', DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CONTA_RECEBER.AsInteger, DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_JUROS_RECEBIDOS.AsInteger, vValorJuros);

    // Crédito Baixado
    if (DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CREDITO_RECEBIMENTO.AsInteger > 0) and (DMBorderoResiduo.fdqryTB_BORDERO_RESIDUOBDS_CONTA.AsInteger > 0) and (vValorCredito > 0) then
      MovimentarConta('BX. CREDITO', DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CREDITO_RECEBIMENTO.AsInteger, DMBorderoResiduo.fdqryTB_BORDERO_RESIDUOBDS_CONTA.AsInteger, vValorCredito);

    // Desconto Baixado
    if (DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_DESCONTOS_CONCEDIDOS.AsInteger > 0) and (DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CONTA_RECEBER.AsInteger > 0) and (vValorDesconto > 0) then
      MovimentarConta('DESCONTO CONCEDIDO', DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_DESCONTOS_CONCEDIDOS.AsInteger, DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CONTA_RECEBER.AsInteger, vValorDesconto);

  finally
    UClassPlanoContas.FecharConfPlanoContas;
  end;
end;

procedure LancarMovimentacaoPlanoContasPag();
var
  registro: TBookmark;
  vValorDebito, vValorCredito, vValorJuros, vValorDesconto: Currency;
begin
  vValorDebito   := 0;
  vValorCredito  := 0;
  vValorJuros    := 0;
  vValorDesconto := 0;

  UClassPlanoContas.AbrirConfPlanoContas;
  try
    DMBorderoResiduo.fdqryTB_BORDERO_RESIDUOBDS_CONTA.AsInteger := DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_RESIDUO_PAGAMENTO.AsInteger;

    if not(DMBorderoResiduo.fdqryTB_BORDERO_RESIDUOBDS_CONTA.AsInteger > 0) then
      Exit;

    DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_PAG.DisableControls;
    try
      DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_PAG.First;
      while not(DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_PAG.Eof) do
      begin
        if (DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_PAGPAG_TIPO.AsString = 'CR') then
        begin
          vValorCredito := vValorCredito + DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_PAGBDSP_VALOR.AsCurrency;
          // Crédito Baixado
          if (DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CREDITO_PAGAMENTO.AsInteger > 0) and (DMBorderoResiduo.fdqryTB_BORDERO_RESIDUOBDS_CONTA.AsInteger > 0) then
            MovimentarConta('BX. CREDITO: ' + DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_PAGBDSP_PAGAMENTO.AsString, DMBorderoResiduo.fdqryTB_BORDERO_RESIDUOBDS_CONTA.AsInteger, DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CREDITO_PAGAMENTO.AsInteger, DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_PAGBDSP_VALOR.AsCurrency);
        end
        else
        begin
          // Débito Baixado
          if (DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_PAGPAG_CONTA_CREDITO.AsInteger > 0) and (DMBorderoResiduo.fdqryTB_BORDERO_RESIDUOBDS_CONTA.AsInteger > 0) then
            MovimentarConta('BX. DEBITO: ' + DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_PAGBDSP_PAGAMENTO.AsString, DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_PAGPAG_CONTA_CREDITO.AsInteger, DMBorderoResiduo.fdqryTB_BORDERO_RESIDUOBDS_CONTA.AsInteger, DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_PAGBDSP_VALOR.AsCurrency);

          // Mora Juros
          if (DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_PAGPAG_CONTA_CREDITO.AsInteger > 0) and (DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_JUROS_PAGOS.AsInteger > 0) and (DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_PAGPAG_VALOR_ACRESCIMO.AsCurrency > 0) then
            MovimentarConta('ACRESCIMO : ' + DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_PAGBDSP_PAGAMENTO.AsString, DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_JUROS_PAGOS.AsInteger, DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_PAGPAG_CONTA_CREDITO.AsInteger, DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_PAGPAG_VALOR_ACRESCIMO.AsCurrency);

          // Desconto Recebido
          if (DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_DESCONTOS_RECEBIDOS.AsInteger > 0) and (DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_PAGPAG_CONTA_CREDITO.AsInteger > 0) and (DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_PAGPAG_VALOR_DESCONTO.AsCurrency > 0) then
            MovimentarConta('DESCONTO RECEBIDO: ' + DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_PAGBDSP_PAGAMENTO.AsString, DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_PAGPAG_CONTA_CREDITO.AsInteger, DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_DESCONTOS_RECEBIDOS.AsInteger, DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_PAGPAG_VALOR_DESCONTO.AsCurrency );

          vValorDebito := vValorDebito + DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_PAGBDSP_VALOR.AsCurrency;
          vValorJuros    := vValorJuros + DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_PAGPAG_VALOR_ACRESCIMO.AsCurrency;
          vValorDesconto := vValorDesconto + DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_PAGPAG_VALOR_DESCONTO.AsCurrency;
        end;
        DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_PAG.Next;
      end;
    finally
      DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_PAG.EnableControls;
    end;
  finally
    UClassPlanoContas.FecharConfPlanoContas;
  end;
end;

// Pagamentos
procedure AbrirQueryPagamentos(pAberturaItem: TParametro);
begin
  DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_PAG.Close;
  DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_PAG.ParamByName('bdsp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_PAG.ParamByName('bdsp_bordero_residuo').AsInteger := pAberturaItem.pInteger01;
  DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_PAG.Open();
end;

procedure FecharQueryPagamentos();
begin
  DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_PAG.Close;
end;

// Incluir Pagamento no Borderô
procedure IncluirPagamentoBorderoResiduo();
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DmBase.fdconBase;
    Query.Transaction := DMBorderoResiduo.fdtrnsBorderoResiduo;

    DMBorderoResiduo.fdqrySEL_PAGAMENTOS.First;
    while (not(DMBorderoResiduo.fdqrySEL_PAGAMENTOS.Eof)) do
    begin
      if (Trim(DMBorderoResiduo.fdqrySEL_PAGAMENTOSPAG_SELECIONADO.AsString) = 'S') then
      begin
        Query.Close;
        Query.SQL.Clear;
        Query.SQL.Add('insert into tb_bordero_residuo_pag (bdsp_empresa, bdsp_bordero_residuo, bdsp_sequencial, bdsp_pagamento, bdsp_valor) ');
        Query.SQL.Add('values (:bdsp_empresa, :bdsp_bordero_residuo, :bdsp_sequencial, :bdsp_pagamento, :bdsp_valor)           ');
        Query.ParamByName('bdsp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
        Query.ParamByName('bdsp_bordero_residuo').AsInteger := DMBorderoResiduo.fdqryTB_BORDERO_RESIDUOBDS_ID.AsInteger;
        Query.ParamByName('bdsp_sequencial').AsInteger := SequencialBorderoPagamentoPag(DMBorderoResiduo.fdqryTB_BORDERO_RESIDUOBDS_ID.AsInteger);
        Query.ParamByName('bdsp_pagamento').AsInteger := DMBorderoResiduo.fdqrySEL_PAGAMENTOSPAG_ID.AsInteger;
        Query.ParamByName('bdsp_valor').AsFloat := DMBorderoResiduo.fdqrySEL_PAGAMENTOSVALOR_ABERTO.AsFloat;
        Query.ExecSQL;
      end;
      DMBorderoResiduo.fdqrySEL_PAGAMENTOS.Next
    end;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure FiltrarQuerySelecionarPagamentos(pBorderoResiduo: Integer; pValorInicial, pValorFinal: Currency);
var
  SqlPadrao: String;
begin
  DMBorderoResiduo.fdqrySEL_PAGAMENTOS.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMBorderoResiduo.fdqrySEL_PAGAMENTOS);
  DMBorderoResiduo.fdqrySEL_PAGAMENTOS.SQL.Clear;
  DMBorderoResiduo.fdqrySEL_PAGAMENTOS.SQL.Add(SqlPadrao);
  DMBorderoResiduo.fdqrySEL_PAGAMENTOS.SQL.Add(' where  (tb_pagamento.pag_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ') ');
  DMBorderoResiduo.fdqrySEL_PAGAMENTOS.SQL.Add('    and (tb_pagamento.pag_aberto = ''S'')                                        ');
  DMBorderoResiduo.fdqrySEL_PAGAMENTOS.SQL.Add('  and ((select coalesce(valor_aberto, 0) from sp_pagamento_aberto(tb_pagamento.pag_empresa, tb_pagamento.pag_id, current_date)) >= ' + StringReplace(CurrToStr(pValorInicial), ',', '.', []) + ' and ');
  DMBorderoResiduo.fdqrySEL_PAGAMENTOS.SQL.Add('       (select coalesce(valor_aberto, 0) from sp_pagamento_aberto(tb_pagamento.pag_empresa, tb_pagamento.pag_id, current_date)) <= ' + StringReplace(CurrToStr(pValorFinal), ',', '.', []) + ' )     ');
  DMBorderoResiduo.fdqrySEL_PAGAMENTOS.SQL.Add('    and(                                                                           ');
  DMBorderoResiduo.fdqrySEL_PAGAMENTOS.SQL.Add('         not exists                                                                ');
  DMBorderoResiduo.fdqrySEL_PAGAMENTOS.SQL.Add('            (select '''' from tb_bordero_residuo_pag                            ');
  DMBorderoResiduo.fdqrySEL_PAGAMENTOS.SQL.Add('             where (tb_bordero_residuo_pag.bdsp_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ') and                ');
  DMBorderoResiduo.fdqrySEL_PAGAMENTOS.SQL.Add('                   (tb_bordero_residuo_pag.bdsp_bordero_residuo = ' + IntToStr(pBorderoResiduo) + ') and      ');
  DMBorderoResiduo.fdqrySEL_PAGAMENTOS.SQL.Add('                   (tb_bordero_residuo_pag.bdsp_pagamento = tb_pagamento.pag_id))                    ');
  DMBorderoResiduo.fdqrySEL_PAGAMENTOS.SQL.Add('         )                                                                                                    ');

  DMBorderoResiduo.fdqrySEL_PAGAMENTOS.SQL.Add('   order by tb_pagamento.pag_dt_vencimento  ');

  DMBorderoResiduo.fdqrySEL_PAGAMENTOS.Open();
end;

function SequencialBorderoPagamentoPag(BorderoResiduo: Integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBorderoResiduo.fdtrnsBorderoResiduo;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_bordero_residuo_pag.bdsp_sequencial), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_bordero_residuo_pag                                                   ');
    Query.SQL.Add('where                                                                              ');
    Query.SQL.Add('  (tb_bordero_residuo_pag.bdsp_empresa = :bdsp_empresa) and                     ');
    Query.SQL.Add('  (tb_bordero_residuo_pag.bdsp_bordero_residuo = :bdsp_bordero_residuo) ');
    Query.ParamByName('bdsp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('bdsp_bordero_residuo').AsInteger := BorderoResiduo;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

procedure MarcarPagamentos(str: string);
var
  registro: TBookmark;
begin
  if not(DMBorderoResiduo.fdqrySEL_PAGAMENTOS.Active) then
    Exit;
  registro := DMBorderoResiduo.fdqrySEL_PAGAMENTOS.GetBookmark;
  DMBorderoResiduo.fdqrySEL_PAGAMENTOS.DisableControls;
  try
  DMBorderoResiduo.fdqrySEL_PAGAMENTOS.First;
  while not(DMBorderoResiduo.fdqrySEL_PAGAMENTOS.Eof) do
  begin
    DMBorderoResiduo.fdqrySEL_PAGAMENTOS.Edit;
    DMBorderoResiduo.fdqrySEL_PAGAMENTOSPAG_SELECIONADO.AsString := str;
    DMBorderoResiduo.fdqrySEL_PAGAMENTOS.Post;
    DMBorderoResiduo.fdqrySEL_PAGAMENTOS.Next
  end;
  finally
    if (Registro <> nil) and (DMBorderoResiduo.fdqrySEL_PAGAMENTOS.RecordCount > 0) then
    begin
      DMBorderoResiduo.fdqrySEL_PAGAMENTOS.GotoBookmark(Registro);
      DMBorderoResiduo.fdqrySEL_PAGAMENTOS.FreeBookmark(Registro);
    end;
    DMBorderoResiduo.fdqrySEL_PAGAMENTOS.EnableControls;
  end;
end;

procedure BaixarPagamentos();
var
  registro: TBookmark;
  ObjPagamentoItem: TPagamentoItem;
begin
  registro := DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_PAG.GetBookmark;
  DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_PAG.First;
  while not(DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_PAG.Eof) do
  begin
    ObjPagamentoItem := TPagamentoItem.Create;
    try
      // Alimentar Objeto para passar por parametro
      ObjPagamentoItem.PitPagamento := DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_PAGBDSP_PAGAMENTO.AsInteger;
      ObjPagamentoItem.PitAcao := 'PG';
      ObjPagamentoItem.PitDtAcao := DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUOBDS_DT_EMISSAO.AsDateTime;
      ObjPagamentoItem.PitDtLancamento := DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUOBDS_DT_LANCAMENTO.AsDateTime;
      ObjPagamentoItem.PitValor := DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_PAGBDSP_VALOR.AsFloat;
      ObjPagamentoItem.PitHistorico := 'BAIXADO PELO BORDERÔ NR: '+DMBorderoResiduo.fdqryTB_BORDERO_RESIDUOBDS_ID.AsString;
      ObjPagamentoItem.PitOrigemMovimento := 'BD.RESIDUO';
//      ObjPagamentoItem.pitEspecieMoeda := 'RS';
      ObjPagamentoItem.PitOrigemNumero := DMBorderoResiduo.fdqryTB_BORDERO_RESIDUOBDS_ID.AsInteger;
      ObjPagamentoItem.PitUsuario := TGlobal.GetInstance.UsuId;
      // Lançar Baixa no Recebimento
      UClassPagamento.LancarBaixaPagamento(ObjPagamentoItem, DMBorderoResiduo.fdtrnsBorderoResiduo);
    finally
      FreeAndnil(ObjPagamentoItem);
    end;
    DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_PAG.Next
  end;
  DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_PAG.EnableControls;
  if (Registro <> nil) and (DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_PAG.RecordCount > 0) then
  begin
    DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_PAG.GotoBookmark(Registro);
    DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_PAG.FreeBookmark(Registro);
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
    Query.Transaction := DMBorderoResiduo.fdtrnsBorderoResiduo;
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
  DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_PAG.First;
  while not(DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_PAG.Eof) do
  begin
    Query := TFDQuery.Create(nil);
    try
      vSituacao := UClassPagamento.RetornaStatusPagamento(DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_PAGBDSP_PAGAMENTO.AsInteger, DMBorderoResiduo.fdtrnsBorderoResiduo);

      Query.Connection := DMBase.fdconBase;
      Query.Transaction := DMBorderoResiduo.fdtrnsBorderoResiduo;
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add('update tb_pagamento                              ');
      Query.SQL.Add('set tb_pagamento.pag_status = :pag_status,       ');
      Query.SQL.Add('    tb_pagamento.pag_aberto = :pag_aberto        ');
      Query.SQL.Add('where                                            ');
      Query.SQL.Add('  (tb_pagamento.pag_empresa = :pag_empresa)      ');
      Query.SQL.Add('  and (tb_pagamento.pag_id = :pag_id)            ');
      Query.ParamByName('pag_empresa').AsInteger := TGlobal.GetInstance.EmpId;
      Query.ParamByName('pag_id').AsInteger := DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_PAGBDSP_PAGAMENTO.AsInteger;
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
    DMBorderoResiduo.fdqryLISTA_BORDERO_RESIDUO_PAG.Next;
  end;
end;

procedure AbrirQueryRelatorioBorderoResiduo(pCodigo: Integer);
begin
  //Fecho antes para garantir
  DMBorderoResiduo.fdqryREL_RESIDUO.Close;
  DMBorderoResiduo.fdqryREL_RESIDUO_REC.Close;
  DMBorderoResiduo.fdqryREL_RESIDUO_PAG.Close;
  //Cabeçalho
  DMBorderoResiduo.fdqryREL_RESIDUO.ParamByName('bds_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBorderoResiduo.fdqryREL_RESIDUO.ParamByName('bds_id').AsInteger := pCodigo;
  DMBorderoResiduo.fdqryREL_RESIDUO.Open();
  //Pagamento
  DMBorderoResiduo.fdqryREL_RESIDUO_PAG.ParamByName('bdsp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBorderoResiduo.fdqryREL_RESIDUO_PAG.ParamByName('bdsp_bordero').AsInteger := pCodigo;
  DMBorderoResiduo.fdqryREL_RESIDUO_PAG.Open();
  //Recebimento
  DMBorderoResiduo.fdqryREL_RESIDUO_REC.ParamByName('bdsr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBorderoResiduo.fdqryREL_RESIDUO_REC.ParamByName('bdsr_bordero').AsInteger := pCodigo;
  DMBorderoResiduo.fdqryREL_RESIDUO_REC.Open();
end;

procedure FecharQueryRelatorioBorderoResiduo;
begin
  DMBorderoResiduo.fdqryREL_RESIDUO.Close;
  DMBorderoResiduo.fdqryREL_RESIDUO_REC.Close;
  DMBorderoResiduo.fdqryREL_RESIDUO_PAG.Close;
  if (DMBorderoResiduo.fdtrnsBorderoResiduo.Active) then
    DMBorderoResiduo.fdtrnsBorderoResiduo.Commit;
end;

procedure AbrirQueryRelatorioBorderoResiduoRcbto(pStatus, pTipo: string; pDataInicial, pDataFinal: TDate);
var
  SqlPadrao: String;
begin
  DMBorderoResiduo.fdqryREL_RESIDUO_RECBTO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMBorderoResiduo.fdqryREL_RESIDUO_RECBTO);
  DMBorderoResiduo.fdqryREL_RESIDUO_RECBTO.SQL.Clear;
  DMBorderoResiduo.fdqryREL_RESIDUO_RECBTO.SQL.Add(SqlPadrao);
  DMBorderoResiduo.fdqryREL_RESIDUO_RECBTO.SQL.Add(' where                                                                             ');
  DMBorderoResiduo.fdqryREL_RESIDUO_RECBTO.SQL.Add('   (                                                                               ');
  DMBorderoResiduo.fdqryREL_RESIDUO_RECBTO.SQL.Add('      (tb_bordero_residuo_rec.bdsr_empresa = :bdsr_empresa)                        ');
  DMBorderoResiduo.fdqryREL_RESIDUO_RECBTO.SQL.Add('   and                                                                             ');
  DMBorderoResiduo.fdqryREL_RESIDUO_RECBTO.SQL.Add('      (tb_bordero_residuo.bds_dt_emissao between :data_inicial and :data_final)    ');

  DMBorderoResiduo.fdqryREL_RESIDUO_RECBTO.SQL.Add('   and                                                                             ');
  DMBorderoResiduo.fdqryREL_RESIDUO_RECBTO.SQL.Add('      (tb_bordero_residuo.bds_status = :bdsr_status)                               ');

  if (pTipo <> EmptyStr) then
  begin
    DMBorderoResiduo.fdqryREL_RESIDUO_RECBTO.SQL.Add('   and                                                                           ');
    DMBorderoResiduo.fdqryREL_RESIDUO_RECBTO.SQL.Add('      (tb_recebimento.rec_tipo = :rec_tipo)                                      ');
  end;

  DMBorderoResiduo.fdqryREL_RESIDUO_RECBTO.SQL.Add('   )                                                                               ');
  DMBorderoResiduo.fdqryREL_RESIDUO_RECBTO.SQL.Add('   ORDER BY tb_recebimento.rec_dt_vencimento                                       ');

  DMBorderoResiduo.fdqryREL_RESIDUO_RECBTO.ParamByName('bdsr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBorderoResiduo.fdqryREL_RESIDUO_RECBTO.ParamByName('Data_Inicial').AsDate := pDataInicial;
  DMBorderoResiduo.fdqryREL_RESIDUO_RECBTO.ParamByName('Data_Final').AsDate := pDataFinal;
  DMBorderoResiduo.fdqryREL_RESIDUO_RECBTO.ParamByName('bdsr_status').AsString := pStatus;

  if (pTipo <> EmptyStr) then
    DMBorderoResiduo.fdqryREL_RESIDUO_RECBTO.ParamByName('rec_tipo').AsString := pTipo;

  DMBorderoResiduo.fdqryREL_RESIDUO_RECBTO.Open();
end;

procedure FecharQueryRelatorioBorderoResiduoRcbto;
begin
  DMBorderoResiduo.fdqryREL_RESIDUO_RECBTO.Close;
  if (DMBorderoResiduo.fdtrnsBorderoResiduo.Active) then
    DMBorderoResiduo.fdtrnsBorderoResiduo.Commit;
end;

// Abrir Query Mov. Contas
procedure AbrirQueryMovPlanoContas(pAbertura: TParametro);
begin
  DMBorderoResiduo.fdqryLISTA_MOVIMENTO_CONTA.Close;
  DMBorderoResiduo.fdqryLISTA_MOVIMENTO_CONTA.ParamByName('mov_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBorderoResiduo.fdqryLISTA_MOVIMENTO_CONTA.ParamByName('mov_origem').AsString := 'BD.RESIDUO';
  DMBorderoResiduo.fdqryLISTA_MOVIMENTO_CONTA.ParamByName('mov_id_origem').AsInteger := pAbertura.pInteger01;
  DMBorderoResiduo.fdqryLISTA_MOVIMENTO_CONTA.Open();
end;

procedure FecharQueryMovPlanoContas();
begin
  DMBorderoResiduo.fdqryLISTA_MOVIMENTO_CONTA.Close;
end;

end.
