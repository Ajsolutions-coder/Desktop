unit UClassBorderoBoleto;

interface

uses UClassGlobal, UDMBorderoBoleto, db, UClassAuditoria, System.StrUtils, System.SysUtils, FireDAC.Comp.Client;

  procedure AbrirQueryLista;
  procedure FecharQueryLista();
  procedure FiltrarQueryBorderoBoleto(pBordero, pConta, pAgencia, pBanco, pDocumento, pStatus :string; pDataInicial, pDataFinal: TDate);
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  procedure CalcularValorBordero();
  procedure CalcularValorDesconto();
  procedure CalcularPercDesconto();
  procedure LancarMovimentacaoContaBancaria();
  procedure LancarDescontoBanco();

  // Itens
  procedure AbrirQueryItens(pAberturaItem: TParametro);
  procedure FecharQueryItens();
  function SequencialBorderoBoletoItem(pBoleto: Integer): Integer;
  procedure IncluirBorderoBoletoItem();
  procedure AtualizarStatusBoletos(pAcao: string);
  procedure ExcluirBorderoBoletoItem(pBordero: integer);

  // Selecionar Recebimentos
  procedure AbrirQuerySelecionarBoletos(pAbertura: TParametro);
  procedure FecharQuerySelecionarBoletos;
  procedure MarcarBoletos(str: string);
  procedure FiltrarQuerySelecionarBoletos(pBorderoBoletos, pCliente, pRecebimento, pDocumento: string; pDataDoctoInicial, pDataDoctoFinal, pDataVenctoInicial, pDataVenctoFinal: TDate);

  // Cancelar Bordero Deposito
  function PodeCancelarBordero(var msg: string): Boolean;
  procedure CancelarBordero();

  procedure AbrirQueryRelatorioBordero(pCodigo: Integer);
  procedure FecharQueryRelatorioBordero;
  procedure GerarRelatorio;

  implementation

uses UDMBase, UClassContaBancaria;

procedure AbrirQueryLista;
begin
  DMBorderoBoleto.fdqryLISTA_BORDERO_BOLETO.Close();
  DMBorderoBoleto.fdqryLISTA_BORDERO_BOLETO.ParamByName('bdb_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBorderoBoleto.fdqryLISTA_BORDERO_BOLETO.ParamByName('bdb_dt_emissao').AsDate := getDate;
  DMBorderoBoleto.fdqryLISTA_BORDERO_BOLETO.Open();
end;

procedure FecharQueryLista;
begin
  DMBorderoBoleto.fdqryLISTA_BORDERO_BOLETO.Close;
  if (DMBorderoBoleto.fdtrnsBorderoBoleto.Active) then
    DMBorderoBoleto.fdtrnsBorderoBoleto.Commit;
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  // Abrir Query Lista Itens
  UClassBorderoBoleto.AbrirQueryItens(pAbertura);

  // Abrir Query para manutenção do Pagamento
  DMBorderoBoleto.fdqryTB_BORDERO_BOLETO.Close;
  DMBorderoBoleto.fdqryTB_BORDERO_BOLETO.ParamByName('bdb_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBorderoBoleto.fdqryTB_BORDERO_BOLETO.ParamByName('bdb_id').AsInteger := pAbertura.pInteger01;
  DMBorderoBoleto.fdqryTB_BORDERO_BOLETO.Open;

end;

procedure FiltrarQueryBorderoBoleto(pBordero, pConta, pAgencia, pBanco, pDocumento, pStatus :string; pDataInicial, pDataFinal: TDate);
var
  SqlPadrao: String;
begin
  DMBorderoBoleto.fdqryLISTA_BORDERO_BOLETO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMBorderoBoleto.fdqryLISTA_BORDERO_BOLETO);
  DMBorderoBoleto.fdqryLISTA_BORDERO_BOLETO.SQL.Clear;
  DMBorderoBoleto.fdqryLISTA_BORDERO_BOLETO.SQL.Add(SqlPadrao);
  DMBorderoBoleto.fdqryLISTA_BORDERO_BOLETO.SQL.Add(' where (tb_bordero_boleto.bdb_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');

  if (pBordero <> EmptyStr) then
    DMBorderoBoleto.fdqryLISTA_BORDERO_BOLETO.SQL.Add(' and (tb_bordero_boleto.bdb_id = ' + pBordero + ')' );

  if (pConta <> EmptyStr) then
  begin
    DMBorderoBoleto.fdqryLISTA_BORDERO_BOLETO.SQL.Add(' and (tb_bordero_boleto.bdb_conta = ' + QuotedStr(pConta) + ')' );
    DMBorderoBoleto.fdqryLISTA_BORDERO_BOLETO.SQL.Add(' and (tb_bordero_boleto.bdb_banco_agencia = ' + QuotedStr(pAgencia) + ')' );
    DMBorderoBoleto.fdqryLISTA_BORDERO_BOLETO.SQL.Add(' and (tb_bordero_boleto.bdb_banco = ' + QuotedStr(pBanco) + ')' );
  end;

  if (pStatus <> 'TODOS') then
    DMBorderoBoleto.fdqryLISTA_BORDERO_BOLETO.SQL.Add(' and (tb_bordero_boleto.bdb_status = ''' + pStatus + ''')' );

  if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial)) then
    DMBorderoBoleto.fdqryLISTA_BORDERO_BOLETO.SQL.Add(' and (tb_bordero_boleto.bdb_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );

  if (pDocumento <> EmptyStr) then
  begin
    DMBorderoBoleto.fdqryLISTA_BORDERO_BOLETO.SQL.Add(' and (tb_bordero_boleto.bdb_id in (select  distinct(tb_bordero_boleto_item.bdbb_bordero_boleto)                            ');
    DMBorderoBoleto.fdqryLISTA_BORDERO_BOLETO.SQL.Add(' from tb_bordero_boleto_item                                                     ');
    DMBorderoBoleto.fdqryLISTA_BORDERO_BOLETO.SQL.Add('    left outer join tb_boleto on (tb_bordero_boleto_item.bdbb_empresa = tb_boleto.bol_empresa) and (tb_bordero_boleto_item.bdbb_boleto = tb_boleto.bol_id) ');
    DMBorderoBoleto.fdqryLISTA_BORDERO_BOLETO.SQL.Add('    left outer join tb_recebimento on (tb_boleto.bol_empresa = tb_recebimento.rec_empresa) and (tb_boleto.bol_recebimento = tb_recebimento.rec_id)         ');
    DMBorderoBoleto.fdqryLISTA_BORDERO_BOLETO.SQL.Add(' where (tb_bordero_boleto_item.bdbb_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ') ');
    DMBorderoBoleto.fdqryLISTA_BORDERO_BOLETO.SQL.Add('    and (tb_boleto.bol_documento =  ' + QuotedStr(pDocumento) + '))) ');
  end;
  DMBorderoBoleto.fdqryLISTA_BORDERO_BOLETO.SQL.Add(' order by tb_bordero_boleto.bdb_id desc');
  DMBorderoBoleto.fdqryLISTA_BORDERO_BOLETO.Open();

end;

procedure CalcularValorBordero();
begin
  // CalcularValorBordero
  DMBorderoBoleto.fdqryTB_BORDERO_BOLETO.OnCalcFields(DMBorderoBoleto.fdqryTB_BORDERO_BOLETO);
  // Total Borderô
  DMBorderoBoleto.fdqryTB_BORDERO_BOLETOBDB_QTDE_BOLETOS.AsInteger   :=  DMBorderoBoleto.fdqryTB_BORDERO_BOLETOFC_QTDE_BOLETO.AsInteger;
  DMBorderoBoleto.fdqryTB_BORDERO_BOLETOBDB_VALOR_BOLETOS.AsCurrency :=  DMBorderoBoleto.fdqryTB_BORDERO_BOLETOFC_VALOR_BOLETOS.AsCurrency;
  DMBorderoBoleto.fdqryTB_BORDERO_BOLETOBDB_VALOR_TOTAL.AsCurrency   :=  DMBorderoBoleto.fdqryTB_BORDERO_BOLETOBDB_VALOR_BOLETOS.AsCurrency
                                                                       - DMBorderoBoleto.fdqryTB_BORDERO_BOLETOBDB_VALOR_DESCONTO.AsCurrency;
end;

procedure CalcularValorDesconto();
begin
  DMBorderoBoleto.fdqryTB_BORDERO_BOLETOBDB_VALOR_DESCONTO.AsCurrency := TGlobal.GetInstance.Arredondar((DMBorderoBoleto.fdqryTB_BORDERO_BOLETOBDB_VALOR_BOLETOS.AsCurrency
                                                                           * DMBorderoBoleto.fdqryTB_BORDERO_BOLETOBDB_DESCONTO.AsCurrency / 100), 2);
end;

procedure CalcularPercDesconto();
begin
  DMBorderoBoleto.fdqryTB_BORDERO_BOLETOBDB_DESCONTO.AsCurrency := TGlobal.GetInstance.Arredondar((DMBorderoBoleto.fdqryTB_BORDERO_BOLETOBDB_VALOR_DESCONTO.AsCurrency * 100
                                                                           / DMBorderoBoleto.fdqryTB_BORDERO_BOLETOBDB_VALOR_BOLETOS.AsCurrency), 2);
end;

procedure LancarMovimentacaoContaBancaria();
var
  ObjContaBancariaMov : TContaBancariaMov;
begin
  ObjContaBancariaMov := TContaBancariaMov.Create;
  try
    // Alimentar Objeto para passar por parametro
    ObjContaBancariaMov.CbcmBanco         := DMBorderoBoleto.fdqryTB_BORDERO_BOLETOBDB_BANCO.AsString;
    ObjContaBancariaMov.CbcmBancoAgencia  := DMBorderoBoleto.fdqryTB_BORDERO_BOLETOBDB_BANCO_AGENCIA.AsString;
    ObjContaBancariaMov.CbcmNumeroConta   := DMBorderoBoleto.fdqryTB_BORDERO_BOLETOBDB_CONTA.AsString;
    ObjContaBancariaMov.CbcmDebitoCredito := 'C';
    ObjContaBancariaMov.CbcmDtEmissao     := getDate;
    ObjContaBancariaMov.CbcmValor         := DMBorderoBoleto.fdqryLISTA_BORDERO_BOLETOBDB_VALOR_TOTAL.AsCurrency;
    ObjContaBancariaMov.CbcmCompensado    := 'S';
    ObjContaBancariaMov.CbcmStatus        := 'P';
    ObjContaBancariaMov.CbcmDtCompensado  := getDate;
    ObjContaBancariaMov.CbcmDtAgendado    := getDate;
    ObjContaBancariaMov.CbcmUsuario       := TGlobal.GetInstance.UsuId;
    ObjContaBancariaMov.CbcmDtLancamento  := getNow;
    ObjContaBancariaMov.CbcmHistorico     := 'CREDITO REF ANTECIPACAO BOLETOS BD.BOL: ' + DMBorderoBoleto.fdqryTB_BORDERO_BOLETOBDB_ID.AsString;
    ObjContaBancariaMov.CbcmObservacao    := EmptyStr;
    ObjContaBancariaMov.CbcmOrigem        := 'BD.BOL';
    ObjContaBancariaMov.CbcmIdOrigem      := DMBorderoBoleto.fdqryLISTA_BORDERO_BOLETOBDB_ID.AsInteger;

    // Lançar movimentação conta bancária
    UClassContaBancaria.IncluirMovimentacaoContaBancaria('I', ObjContaBancariaMov, DMBorderoBoleto.fdtrnsBorderoBoleto);
  finally
    FreeAndnil(ObjContaBancariaMov);
  end;
end;

procedure LancarDescontoBanco();
var
  ObjContaBancariaMov : TContaBancariaMov;
begin
  if not(DMBorderoBoleto.fdqryTB_BORDERO_BOLETOBDB_VALOR_DESCONTO.AsCurrency > 0) then
    Exit;

  ObjContaBancariaMov := TContaBancariaMov.Create;
  try
    // Alimentar Objeto para passar por parametro
    ObjContaBancariaMov.CbcmBanco         := DMBorderoBoleto.fdqryTB_BORDERO_BOLETOBDB_BANCO.AsString;
    ObjContaBancariaMov.CbcmBancoAgencia  := DMBorderoBoleto.fdqryTB_BORDERO_BOLETOBDB_BANCO_AGENCIA.AsString;
    ObjContaBancariaMov.CbcmNumeroConta   := DMBorderoBoleto.fdqryTB_BORDERO_BOLETOBDB_CONTA.AsString;
    ObjContaBancariaMov.CbcmDebitoCredito := 'D';
    ObjContaBancariaMov.CbcmDtEmissao     := getDate;
    ObjContaBancariaMov.CbcmValor         := DMBorderoBoleto.fdqryTB_BORDERO_BOLETOBDB_VALOR_DESCONTO.AsCurrency;
    ObjContaBancariaMov.CbcmCompensado    := 'S';
    ObjContaBancariaMov.CbcmStatus        := 'P';
    ObjContaBancariaMov.CbcmDtCompensado  := getDate;
    ObjContaBancariaMov.CbcmDtAgendado    := getDate;
    ObjContaBancariaMov.CbcmUsuario       := TGlobal.GetInstance.UsuId;
    ObjContaBancariaMov.CbcmDtLancamento  := getNow;
    ObjContaBancariaMov.CbcmHistorico     := 'DEBITO REF ANTECIPACAO BOLETOS BD.BOL: ' + DMBorderoBoleto.fdqryTB_BORDERO_BOLETOBDB_ID.AsString;
    ObjContaBancariaMov.CbcmObservacao    := EmptyStr;
    ObjContaBancariaMov.CbcmOrigem        := 'BD.BOL';
    ObjContaBancariaMov.CbcmIdOrigem      := DMBorderoBoleto.fdqryTB_BORDERO_BOLETOBDB_ID.AsInteger;

    // Lançar movimentação conta bancária
    UClassContaBancaria.IncluirMovimentacaoContaBancaria('I', ObjContaBancariaMov, DMBorderoBoleto.fdtrnsBorderoBoleto);
  finally
    FreeAndnil(ObjContaBancariaMov);
  end;

end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  mensagem: string;
  vBorderoID, vBorderoDesc: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vBorderoID   := DMBorderoBoleto.fdqryTB_BORDERO_BOLETOBDB_ID.AsString;
    vBorderoDesc := 'CONTA: ' + DMBorderoBoleto.fdqryTB_BORDERO_BOLETOBDB_CONTA.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'N')then
    begin
      // Calcular totais Bordero
      UClassBorderoBoleto.CalcularValorBordero();

      // Mudar Status Boletos para Antecipado
      if (Acao = 'I') or (Acao = 'A') then
        UClassBorderoBoleto.AtualizarStatusBoletos('I');


      // Creditar na Conta Bancária se Acao for Negociado
      if (Acao = 'N') then
      begin
        UClassBorderoBoleto.LancarMovimentacaoContaBancaria();
        DMBorderoBoleto.fdqryTB_BORDERO_BOLETOBDB_STATUS.AsString := 'N';
      end;

      // Gravar Bordero Deposito
      if (DMBorderoBoleto.fdqryTB_BORDERO_BOLETO.State in [dsEdit, dsInsert]) then
        DMBorderoBoleto.fdqryTB_BORDERO_BOLETO.Post;
    end
    else
    if (Acao = 'D') then
    begin
      // Calcular totais Bordero
      UClassBorderoBoleto.CalcularValorBordero();

      // Debitar Desconto do banco se houver
      UClassBorderoBoleto.LancarDescontoBanco();

      // Gravar Bordero Deposito
      if (DMBorderoBoleto.fdqryTB_BORDERO_BOLETO.State in [dsEdit, dsInsert]) then
        DMBorderoBoleto.fdqryTB_BORDERO_BOLETO.Post;
    end
    else
    if (Acao = 'V') then
    begin
      if (DMBorderoBoleto.fdqryTB_BORDERO_BOLETO.State in [dsEdit, dsInsert]) then
        DMBorderoBoleto.fdqryTB_BORDERO_BOLETO.Post;
    end
    else
    if (Acao = 'E') then     // EXCLUSÃO DESABILITADO
    begin
      UClassBorderoBoleto.AtualizarStatusBoletos('C');
       // Excluir Bordero Deposito Itens
      UClassBorderoBoleto.ExcluirBorderoBoletoItem(DMBorderoBoleto.fdqryTB_BORDERO_BOLETOBDB_ID.AsInteger);
      // Excluir Pagamento
      DMBorderoBoleto.fdqryTB_BORDERO_BOLETO.Delete;
    end
    else
    if (Acao = 'C') then
    begin
     {
      ( 1°) - Verificar se o borderô pode ser cancelado
         ( ) - O Borderô tem cheques, os cheques foram utilizados em outro processamento
      }
//      if not(PodeCancelarBordero(mensagem)) then
//        raise Exception.Create(mensagem);
      {
       ( 2°) - Excutar os seguintes passos para cancelar o Borderô
         ( ) - Primeiro cancelar as baixas dos cheques lançados.
         ( ) - Cancelar o Boderô
      }
      CancelarBordero();
    end;
    if (Acao = 'N') or (Acao = 'D') then
      Acao := 'A';
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      UClassAuditoria.AuditarQuery('TB_BORDERO_BOLETO', 'BODERÔ DE BOLETOS', vBorderoID, vBorderoDesc, Acao, getNow, QryAnterior, QryNovo, DMBorderoBoleto.fdtrnsBorderoBoleto, TGlobal.GetInstance.UsuId);
    end;
    // Comitar e fechar Transação
    if (DMBorderoBoleto.fdtrnsBorderoBoleto.Active) then
      DMBorderoBoleto.fdtrnsBorderoBoleto.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (Acao = 'I') then
    begin
      if (not(DMBorderoBoleto.fdqryTB_BORDERO_BOLETO.Active)) then
        Exit;
      // Excluir Bordero Deposito Itens
      UClassBorderoBoleto.ExcluirBorderoBoletoItem(DMBorderoBoleto.fdqryTB_BORDERO_BOLETOBDB_ID.AsInteger);
      // Excluir Usuairio
      DMBorderoBoleto.fdqryTB_BORDERO_BOLETO.Delete;
      if (DMBorderoBoleto.fdtrnsBorderoBoleto.Active) then
        DMBorderoBoleto.fdtrnsBorderoBoleto.Commit;
    end
    else
    begin
      if (DMBorderoBoleto.fdqryTB_BORDERO_BOLETO.State in [dsEdit]) then
        DMBorderoBoleto.fdqryTB_BORDERO_BOLETO.Cancel;
      if (DMBorderoBoleto.fdtrnsBorderoBoleto.Active) then
        DMBorderoBoleto.fdtrnsBorderoBoleto.Rollback;
    end;
  end;
  // Fechar Query Manutenção Pagamento
  DMBorderoBoleto.fdqryTB_BORDERO_BOLETO.Close;
  // Fechar Query Lista Itens
//  UClassBorderoBoleto.FecharQueryItens;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMBorderoBoleto.fdtrnsBorderoBoleto.StartTransaction;
  DMBorderoBoleto.fdqryTB_BORDERO_BOLETO.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMBorderoBoleto.fdqryTB_BORDERO_BOLETO.Insert;

    // 3 - Buscar o ultimo sequencial
    DMBorderoBoleto.fdqryTB_BORDERO_BOLETOBDB_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMBorderoBoleto.fdqryTB_BORDERO_BOLETOBDB_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_BORDERO_BOLETO');

    // 4 - Preecher os campos chave
    DMBorderoBoleto.fdqryTB_BORDERO_BOLETOBDB_STATUS.AsString := 'A';
    DMBorderoBoleto.fdqryTB_BORDERO_BOLETOBDB_USUARIO.AsInteger := TGlobal.GetInstance.UsuId;
    DMBorderoBoleto.fdqryTB_BORDERO_BOLETOBDB_DT_LANCAMENTO.AsDateTime := getNow;
    DMBorderoBoleto.fdqryTB_BORDERO_BOLETOBDB_DT_EMISSAO.AsDateTime :=getDate;
    DMBorderoBoleto.fdqryTB_BORDERO_BOLETOBDB_QTDE_BOLETOS.AsInteger := 0;
    DMBorderoBoleto.fdqryTB_BORDERO_BOLETOBDB_VALOR_BOLETOS.AsCurrency := 0;
    DMBorderoBoleto.fdqryTB_BORDERO_BOLETOBDB_VALOR_DESCONTO.AsCurrency := 0;
    DMBorderoBoleto.fdqryTB_BORDERO_BOLETOBDB_DESCONTO.AsCurrency := 0;

       // 5 - Aplicar um commit não cíclico
    DMBorderoBoleto.fdqryTB_BORDERO_BOLETO.Post;
    if (DMBorderoBoleto.fdtrnsBorderoBoleto.Active) then
      DMBorderoBoleto.fdtrnsBorderoBoleto.CommitRetaining;

    // 6 - Colocar o dataset em modo de edição
    DMBorderoBoleto.fdqryTB_BORDERO_BOLETO.Edit;

  end;
  if (Acao = 'A') or (Acao = 'N') or (Acao = 'D') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMBorderoBoleto.fdtrnsBorderoBoleto;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMBorderoBoleto.fdqryTB_BORDERO_BOLETO.SQL.Text;
    QryAnterior.ParamByName('bdb_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('bdb_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;
    // 2 - Colocar o dataset em modo de edição
    DMBorderoBoleto.fdqryTB_BORDERO_BOLETO.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C')  then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

// Itens
procedure AbrirQueryItens(pAberturaItem: TParametro);
begin
  DMBorderoBoleto.fdqryLISTA_BORDERO_BOLETO_ITEM.Close;
  DMBorderoBoleto.fdqryLISTA_BORDERO_BOLETO_ITEM.ParamByName('bdbb_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBorderoBoleto.fdqryLISTA_BORDERO_BOLETO_ITEM.ParamByName('bdbb_bordero_boleto').AsInteger := pAberturaItem.pInteger01;
  DMBorderoBoleto.fdqryLISTA_BORDERO_BOLETO_ITEM.Open();
end;

procedure FecharQueryItens();
begin
  DMBorderoBoleto.fdqryLISTA_BORDERO_BOLETO_ITEM.Close;
end;

function SequencialBorderoBoletoItem(pBoleto: Integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBorderoBoleto.fdtrnsBorderoBoleto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_bordero_boleto_item.bdbb_sequencial), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_bordero_boleto_item                                                    ');
    Query.SQL.Add('where                                                                          ');
    Query.SQL.Add('  (tb_bordero_boleto_item.bdbb_empresa = :bdbb_empresa) and                     ');
    Query.SQL.Add('  (tb_bordero_boleto_item.bdbb_bordero_boleto = :bdbb_bordero_boleto)          ');
    Query.ParamByName('bdbb_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('bdbb_bordero_boleto').AsInteger := pBoleto;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

procedure IncluirBorderoBoletoItem();
var
  Query: TFDQuery;
begin
  // Incluir Recebimento no Borderô
  Query := TFDQuery.Create(nil);
  DMBorderoBoleto.fdqrySEL_BOLETO.DisableControls;
  try
    Query.Connection := DmBase.fdconBase;
    Query.Transaction := DMBorderoBoleto.fdtrnsBorderoBoleto;
    DMBorderoBoleto.fdqrySEL_BOLETO.First;
    while (not(DMBorderoBoleto.fdqrySEL_BOLETO.Eof)) do
    begin
      if (Trim(DMBorderoBoleto.fdqrySEL_BOLETOBOL_SELECIONADO.AsString) = 'S') then
      begin
        Query.Close;
        Query.SQL.Clear;

        Query.SQL.Add('  insert into TB_BORDERO_BOLETO_ITEM (BDBB_EMPRESA,        ');
        Query.SQL.Add('                                      BDBB_BORDERO_BOLETO, ');
        Query.SQL.Add('                                      BDBB_SEQUENCIAL,     ');
        Query.SQL.Add('                                      BDBB_BOLETO)         ');
        Query.SQL.Add('                             values (:BDBB_EMPRESA,        ');
        Query.SQL.Add('                                     :BDBB_BORDERO_BOLETO, ');
        Query.SQL.Add('                                     :BDBB_SEQUENCIAL,     ');
        Query.SQL.Add('                                     :BDBB_BOLETO)         ');

        Query.ParamByName('BDBB_EMPRESA').AsInteger        := TGlobal.GetInstance.EmpId;
        Query.ParamByName('BDBB_BORDERO_BOLETO').AsInteger := DMBorderoBoleto.fdqryTB_BORDERO_BOLETOBDB_ID.AsInteger;
        Query.ParamByName('BDBB_SEQUENCIAL').AsInteger     := UClassBorderoBoleto.SequencialBorderoBoletoItem(DMBorderoBoleto.fdqryTB_BORDERO_BOLETOBDB_ID.AsInteger);
        Query.ParamByName('BDBB_BOLETO').AsInteger         := DMBorderoBoleto.fdqrySEL_BOLETOBOL_ID.AsInteger;

        Query.ExecSQL;

      end;
      DMBorderoBoleto.fdqrySEL_BOLETO.Next
    end;
    Query.Close;
  finally
    FreeAndNil(Query);
    DMBorderoBoleto.fdqrySEL_BOLETO.EnableControls;
  end;
end;

procedure AtualizarStatusBoletos(pAcao: string);
var
  Query: TFDQuery;
begin
  // Incluir Recebimento no Borderô
  Query := TFDQuery.Create(nil);
  DMBorderoBoleto.fdqryLISTA_BORDERO_BOLETO_ITEM.DisableControls;
  try
    Query.Connection := DmBase.fdconBase;
    Query.Transaction := DMBorderoBoleto.fdtrnsBorderoBoleto;
    DMBorderoBoleto.fdqryLISTA_BORDERO_BOLETO_ITEM.First;
    while (not(DMBorderoBoleto.fdqryLISTA_BORDERO_BOLETO_ITEM.Eof)) do
    begin
      // Atualizar Status Boleto
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add(' update TB_BOLETO set                                ');
      if (pAcao = 'I') and (DMBorderoBoleto.fdqryLISTA_BORDERO_BOLETO_ITEMBOL_STATUS.AsString = 'E') then
        Query.SQL.Add('   BOL_DT_ANTECIPACAO = :bol_dt_antecipacao,       ')
      else
      if (pAcao = 'C') and (DMBorderoBoleto.fdqryLISTA_BORDERO_BOLETO_ITEMBOL_STATUS.AsString = 'T') then
        Query.SQL.Add('   BOL_DT_ANTECIPACAO = null,                     ');
      Query.SQL.Add('   BOL_STATUS = :bol_status                          ');
      Query.SQL.Add(' where (TB_BOLETO.bol_empresa = :bol_empresa) and    ');
      Query.SQL.Add('       (TB_BOLETO.bol_id = :bol_id)                  ');
      Query.ParamByName('bol_empresa').AsInteger     := TGlobal.GetInstance.EmpId;
      Query.ParamByName('bol_id').AsInteger := DMBorderoBoleto.fdqryLISTA_BORDERO_BOLETO_ITEMBDBB_BOLETO.AsInteger;
      if (pAcao = 'I') and (DMBorderoBoleto.fdqryLISTA_BORDERO_BOLETO_ITEMBOL_STATUS.AsString = 'E') then
      begin
        Query.ParamByName('bol_status').AsString     := 'T';
        Query.ParamByName('bol_dt_antecipacao').AsDate     := DMBorderoBoleto.fdqryTB_BORDERO_BOLETOBDB_DT_EMISSAO.AsDateTime;
        Query.ExecSQL;
      end
      else
      if (pAcao = 'C') and (DMBorderoBoleto.fdqryLISTA_BORDERO_BOLETO_ITEMBOL_STATUS.AsString = 'T') then
      begin
        Query.ParamByName('bol_status').AsString     := 'E';
        Query.ExecSQL;
      end;

      // Atualizar Campo do Recebimento
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add(' update TB_RECEBIMENTO                               ');
      Query.SQL.Add('  set REC_BOLETO_ANTECIPADO = :rec_boleto_antecipado ');
      Query.SQL.Add(' where (TB_RECEBIMENTO.rec_empresa = :rec_empresa) and    ');
      Query.SQL.Add('       (TB_RECEBIMENTO.rec_id = :rec_id)                  ');
      Query.ParamByName('rec_empresa').AsInteger     := TGlobal.GetInstance.EmpId;
      Query.ParamByName('rec_id').AsInteger := DMBorderoBoleto.fdqryLISTA_BORDERO_BOLETO_ITEMREC_ID.AsInteger;
      if (pAcao = 'I') and (DMBorderoBoleto.fdqryLISTA_BORDERO_BOLETO_ITEMBOL_STATUS.AsString = 'E') then
      begin
        Query.ParamByName('rec_boleto_antecipado').AsString := 'S';
        Query.ExecSQL;
      end
      else
      if (pAcao = 'C') and (DMBorderoBoleto.fdqryLISTA_BORDERO_BOLETO_ITEMBOL_STATUS.AsString = 'T') then
      begin
        Query.ParamByName('rec_boleto_antecipado').AsString := 'N';
        Query.ExecSQL;
      end;
      DMBorderoBoleto.fdqryLISTA_BORDERO_BOLETO_ITEM.Next
    end;
  finally
    Query.Close;
    FreeAndNil(Query);
    DMBorderoBoleto.fdqryLISTA_BORDERO_BOLETO_ITEM.EnableControls;
  end;
end;

procedure ExcluirBorderoBoletoItem(pBordero: integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBorderoBoleto.fdtrnsBorderoBoleto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_bordero_boleto_item    ');
    Query.SQL.Add(' where (bdbb_empresa = :bdbb_empresa) and     ');
    Query.SQL.Add('      (bdbb_bordero_boleto = :bdbb_bordero_boleto)  ');
    Query.ParamByName('bdbb_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('bdbb_bordero_boleto').AsInteger := pBordero;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

// Selecionar Recebimentos
procedure AbrirQuerySelecionarBoletos(pAbertura: TParametro);
begin
  DMBorderoBoleto.fdqrySEL_BOLETO.Close;
  DMBorderoBoleto.fdqrySEL_BOLETO.ParamByName('bol_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBorderoBoleto.fdqrySEL_BOLETO.ParamByName('bdbb_bordero_boleto').AsInteger := pAbertura.pInteger01;
  DMBorderoBoleto.fdqrySEL_BOLETO.Open();
end;

procedure FecharQuerySelecionarBoletos;
begin
  DMBorderoBoleto.fdqrySEL_BOLETO.Close;
end;

procedure MarcarBoletos(str: string);
var
  registro: TBookmark;
begin
  if not(DMBorderoBoleto.fdqrySEL_BOLETO.Active) then
    Exit;

  registro := DMBorderoBoleto.fdqrySEL_BOLETO.GetBookmark;
  DMBorderoBoleto.fdqrySEL_BOLETO.DisableControls;
  try
    DMBorderoBoleto.fdqrySEL_BOLETO.First;
    while not(DMBorderoBoleto.fdqrySEL_BOLETO.Eof) do
    begin
      DMBorderoBoleto.fdqrySEL_BOLETO.Edit;
      DMBorderoBoleto.fdqrySEL_BOLETOBOL_SELECIONADO.AsString := str;
      DMBorderoBoleto.fdqrySEL_BOLETO.Post;
      DMBorderoBoleto.fdqrySEL_BOLETO.Next
    end;
  finally
    if (Registro <> nil) and (DMBorderoBoleto.fdqrySEL_BOLETO.RecordCount > 0) then
    begin
      DMBorderoBoleto.fdqrySEL_BOLETO.GotoBookmark(Registro);
      DMBorderoBoleto.fdqrySEL_BOLETO.FreeBookmark(Registro);
    end;
    DMBorderoBoleto.fdqrySEL_BOLETO.EnableControls;
  end;

end;

procedure FiltrarQuerySelecionarBoletos(pBorderoBoletos, pCliente, pRecebimento, pDocumento: string; pDataDoctoInicial, pDataDoctoFinal, pDataVenctoInicial, pDataVenctoFinal: TDate);
var
  SqlPadrao: String;
begin
  DMBorderoBoleto.fdqrySEL_BOLETO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMBorderoBoleto.fdqrySEL_BOLETO);
  DMBorderoBoleto.fdqrySEL_BOLETO.SQL.Clear;
  DMBorderoBoleto.fdqrySEL_BOLETO.SQL.Add(SqlPadrao);
  DMBorderoBoleto.fdqrySEL_BOLETO.SQL.Add(' where  (tb_boleto.bol_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ') ');
  DMBorderoBoleto.fdqrySEL_BOLETO.SQL.Add('    and (tb_boleto.bol_status = ''E'') ');
  DMBorderoBoleto.fdqrySEL_BOLETO.SQL.Add('    and (tb_boleto.bol_dt_vencimento >= current_date) ');

  if (pCliente <> EmptyStr) then
    DMBorderoBoleto.fdqrySEL_BOLETO.SQL.Add(' and (tb_recebimento.rec_cliente = ' + pCliente + ')');

  if (pDocumento <> EmptyStr) then
    DMBorderoBoleto.fdqrySEL_BOLETO.SQL.Add(' and (tb_boleto.bol_documento = ' + QuotedStr(pDocumento) + ')');

  if (pRecebimento <> EmptyStr) then
    DMBorderoBoleto.fdqrySEL_BOLETO.SQL.Add(' and (tb_boleto.bol_recebimento = ' + pRecebimento + ')');

  if (pDataDoctoFinal  >= pDataDoctoInicial) and (pDataDoctoFinal > 0) then
    DMBorderoBoleto.fdqrySEL_BOLETO.SQL.Add(' and (tb_boleto.bol_dt_emisssao between ' + TGlobal.GetInstance.DataSQL(pDataVenctoInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataVenctoFinal) + ')' );

  if (pDataVenctoFinal  >= pDataVenctoInicial) and (pDataVenctoFinal > 0) then
    DMBorderoBoleto.fdqrySEL_BOLETO.SQL.Add(' and (tb_boleto.bol_dt_vencimento between ' + TGlobal.GetInstance.DataSQL(pDataVenctoInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataVenctoFinal) + ')' );

  DMBorderoBoleto.fdqrySEL_BOLETO.SQL.Add('    and                                                                                        ');
  DMBorderoBoleto.fdqrySEL_BOLETO.SQL.Add('         not(tb_boleto.bol_id in                                                               ');
  DMBorderoBoleto.fdqrySEL_BOLETO.SQL.Add('            (select tb_bordero_boleto_item.bdbb_boleto from tb_bordero_boleto_item                                           ');
  DMBorderoBoleto.fdqrySEL_BOLETO.SQL.Add('             where (tb_bordero_boleto_item.bdbb_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ') and                ');
  DMBorderoBoleto.fdqrySEL_BOLETO.SQL.Add('                   (tb_bordero_boleto_item.bdbb_bordero_boleto = ' + pBorderoBoletos + '))      ');
  DMBorderoBoleto.fdqrySEL_BOLETO.SQL.Add('         )                                                                                                    ');

  DMBorderoBoleto.fdqrySEL_BOLETO.SQL.Add('   order by tb_boleto.bol_dt_vencimento  ');

  DMBorderoBoleto.fdqrySEL_BOLETO.Open();
end;

function PodeCancelarBordero(var msg: string): Boolean;
var
  PodeCancelar: Boolean;
begin
  PodeCancelar := True;

  if (PodeCancelar) then
  begin
//    if (ExisteFechamentoMovCaixa(msg)) then
//    begin
//      PodeCancelar := False;
//    end;
//
//    if (ExisteMovimentacaoChequeRecebidoSelecionado(msg)) then
//    begin
//      PodeCancelar := False;
//    end;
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
  // Excluir Mov Bancaria do Bordero (Dinheiro por exemplo)
  UClassContaBancaria.ExcluirMovimentacaoContaBancaria('BD.BOL', DMBorderoBoleto.fdqryTB_BORDERO_BOLETOBDB_ID.AsInteger, DMBorderoBoleto.fdtrnsBorderoBoleto, False);
    // Coloca Query em Edição e muda Status para CANCELADO
  UClassBorderoBoleto.AtualizarStatusBoletos('C');
  if not(DMBorderoBoleto.fdqryTB_BORDERO_BOLETO.State in [dsInsert, dsEdit]) then
    DMBorderoBoleto.fdqryTB_BORDERO_BOLETO.Edit;
  DMBorderoBoleto.fdqryTB_BORDERO_BOLETOBDB_STATUS.AsString := 'C';
  DMBorderoBoleto.fdqryTB_BORDERO_BOLETO.Post;
end;

procedure AbrirQueryRelatorioBordero(pCodigo: Integer);
begin
  DMBorderoBoleto.fdqryREL_BORDERO_BOLETO.Close();
  DMBorderoBoleto.fdqryREL_BORDERO_BOLETO.ParamByName('bdb_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBorderoBoleto.fdqryREL_BORDERO_BOLETO.ParamByName('bdb_id').AsInteger := pCodigo;
  DMBorderoBoleto.fdqryREL_BORDERO_BOLETO.Open();

  DMBorderoBoleto.fdqryREL_BORDERO_BOLETO_ITEM.Close();
  DMBorderoBoleto.fdqryREL_BORDERO_BOLETO_ITEM.ParamByName('bdbb_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBorderoBoleto.fdqryREL_BORDERO_BOLETO_ITEM.ParamByName('bdbb_bordero_boleto').AsInteger := pCodigo;
  DMBorderoBoleto.fdqryREL_BORDERO_BOLETO_ITEM.Open();
end;

procedure FecharQueryRelatorioBordero;
begin
  DMBorderoBoleto.fdqryREL_BORDERO_BOLETO.Close;
  DMBorderoBoleto.fdqryREL_BORDERO_BOLETO_ITEM.Close;
end;

procedure GerarRelatorio;
begin
  DMBorderoBoleto.frxrprtBorderoBoleto.variables['vTituloRelatorio'] := QuotedStr('Listagem Borderô Boleto');
  DMBorderoBoleto.frxrprtBorderoBoleto.variables['vDescFiltros']     := QuotedStr('Borderô número: ' + DMBorderoBoleto.fdqryLISTA_BORDERO_BOLETOBDB_ID.AsString);
  DMBorderoBoleto.frxrprtBorderoBoleto.variables['vNomeEmpresa']     := QuotedStr(TGlobal.GetInstance.EmpFantasia);
  DMBorderoBoleto.frxrprtBorderoBoleto.variables['vEndEmpresa1']     := QuotedStr(TGlobal.GetInstance.EmpEndereco);
  DMBorderoBoleto.frxrprtBorderoBoleto.variables['vEndEmpresa2']     := QuotedStr(TGlobal.GetInstance.CidNome + ', ' + TGlobal.GetInstance.EstSigla +
                                                                                       '  ' + TGlobal.GetInstance.FormatarCampo('CEP', TGlobal.GetInstance.EmpCep) +
                                                                                       '  ' + TGlobal.GetInstance.FormataTelefone(TGlobal.GetInstance.EmpTelefone));
  DMBorderoBoleto.frxrprtBorderoBoleto.ShowReport();
end;

end.
