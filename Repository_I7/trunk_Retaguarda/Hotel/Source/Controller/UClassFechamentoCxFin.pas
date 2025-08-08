unit UClassFechamentoCxFin;

interface

uses UClassGlobal, UDMFechamentoCxFin, System.SysUtils, DB, FireDAC.Comp.Client, UDMBase, System.StrUtils, Vcl.Dialogs;

//
procedure AbrirQueryLista;
procedure FecharQueryLista();
procedure FiltrarQuery(pCodigo, pStatus, pCaixa, pUsuario: string; pDataInicial, pDataFinal: TDate);
procedure AbrirQuery(pAbertura: TParametro);
procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
procedure FinalizarCadastro(Botao, Acao: string);
procedure CalcularValoresFechamento(pFechamento: integer);
procedure FecharCaixa();
procedure CalcularFechamentoCaixa();

// Movimentos
procedure IncluirFechamentoMovimento(pFechamento, pCaixa: Integer; pData: TDate);
procedure CancelarFechamentoMovimento(pFechamento: integer);
procedure AbrirQueryListaMovimentos(pFechamento: integer);

// Cheques
procedure AbrirQueryListaCheques(pFechamento: Integer);
procedure IncluirFechamentoChequesRecebidos(pFechamento, pCaixa: Integer; pData: TDate);

// Cancelar Bordero Deposito
function PodeCancelarFechamento(var msg: string): Boolean;
function ExisteMovimentacaoChequeRecebidoSelecionado(var msg: string): Boolean;
function ExisteFechamentoMovimentosGerados(var msg: string): Boolean;
procedure CancelarMovChequesRecebidos(pFechamento: Integer);

// Caixa Destino
procedure IncluirMovCaixaDestino();
procedure CancelarMovimentosGerados(pFechamento: Integer);

// Itens
procedure IncluirFechamentoItem(pFechamento: Integer; pMoeda: string; pValorDebito, pValorCredito: Currency);
procedure AbrirQueryListaItens(pFechamento: Integer);
procedure ExcluirFechamentoItens(pFechamento: Integer);
procedure ExcluirFechamentoCheques(pFechamento: Integer);
procedure CalcularFechamentoItem();

// Borderos
procedure AbrirQueryListaBorderoRec(pFechamento: Integer);
procedure AbrirQueryListaBorderoPag(pFechamento: Integer);

procedure ImprimirFechamentoCxFin(pFechamento: integer);
procedure AbrirQueryImprimirCaixa(pFechamento: Integer);

//Finalizar caixa do dia
procedure FinalizaInicioDia(pCaixa: integer; pMovimento: TDate);

var
    QryAnterior, QryNovo: TFDQuery;
    mensagem: string;

implementation

uses UClassAuditoria, UClassCaixa, UClassMovimentoCaixa, UClassChequeRecebido;

procedure AbrirQueryLista;
begin
  DMFechamentoCxFin.fdqryLISTA_FECHAMENTO_CX_FIN.Close;
  DMFechamentoCxFin.fdqryLISTA_FECHAMENTO_CX_FIN.ParamByName('fcx_empresa').AsInteger := TGlobal.GetInstance.EmpId;
//  DMFechamentoCxFin.fdqryLISTA_FECHAMENTO_CX_FIN.ParamByName('bdr_dt_emissao').AsDate := getDate;
  DMFechamentoCxFin.fdqryLISTA_FECHAMENTO_CX_FIN.Open();
end;

procedure FecharQueryLista;
begin
  DMFechamentoCxFin.fdqryLISTA_FECHAMENTO_CX_FIN.Close;
  if (DMFechamentoCxFin.fdtrnsFechamentoCxFin.Active) then
    DMFechamentoCxFin.fdtrnsFechamentoCxFin.Commit;
end;

procedure FiltrarQuery(pCodigo, pStatus, pCaixa, pUsuario: string; pDataInicial, pDataFinal: TDate);
var
  SqlPadrao: String;
begin
  DMFechamentoCxFin.fdqryLISTA_FECHAMENTO_CX_FIN.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMFechamentoCxFin.fdqryLISTA_FECHAMENTO_CX_FIN);
  DMFechamentoCxFin.fdqryLISTA_FECHAMENTO_CX_FIN.SQL.Clear;
  DMFechamentoCxFin.fdqryLISTA_FECHAMENTO_CX_FIN.SQL.Add(SqlPadrao);
  DMFechamentoCxFin.fdqryLISTA_FECHAMENTO_CX_FIN.SQL.Add(' where (tb_fechamento_cx_fin.fcx_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');

  if (pCodigo <> EmptyStr) then
    DMFechamentoCxFin.fdqryLISTA_FECHAMENTO_CX_FIN.SQL.Add(' and (tb_fechamento_cx_fin.fcx_id = ' + pCodigo + ')' );

  // Caixa
  if (pCaixa <> EmptyStr) then
    DMFechamentoCxFin.fdqryLISTA_FECHAMENTO_CX_FIN.SQL.Add(' and (tb_fechamento_cx_fin.fcx_caixa = ' + pCaixa + ')' );

  // Usuário
  if (pUsuario <> EmptyStr) then
    DMFechamentoCxFin.fdqryLISTA_FECHAMENTO_CX_FIN.SQL.Add(' and (tb_fechamento_cx_fin.fcx_usuario = ' + pUsuario + ')' );

  //Status venda
  if (pStatus <> EmptyStr) then
    DMFechamentoCxFin.fdqryLISTA_FECHAMENTO_CX_FIN.SQL.Add(' and (tb_fechamento_cx_fin.fcx_status = ' + QuotedStr(pStatus) + ')' );

  //Data Emissao
  if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial))  then
    DMFechamentoCxFin.fdqryLISTA_FECHAMENTO_CX_FIN.SQL.Add(' and (tb_fechamento_cx_fin.fcx_dt_fechamento between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );

  DMFechamentoCxFin.fdqryLISTA_FECHAMENTO_CX_FIN.SQL.Add(' order by tb_fechamento_cx_fin.fcx_id desc');
  DMFechamentoCxFin.fdqryLISTA_FECHAMENTO_CX_FIN.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  // Abrir Query Itens
  UClassFechamentoCxFin.AbrirQueryListaItens(pAbertura.pInteger01);
  DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FIN.Close;
  DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FIN.ParamByName('fcx_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FIN.ParamByName('fcx_id').AsInteger := pAbertura.pInteger01;
  DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FIN.Open();

  // Abrir Query Orcamentos
  UClassFechamentoCxFin.AbrirQueryListaMovimentos(DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFCX_ID.AsInteger);
  UClassFechamentoCxFin.AbrirQueryListaBorderoRec(DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFCX_ID.AsInteger);
  UClassFechamentoCxFin.AbrirQueryListaBorderoPag(DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFCX_ID.AsInteger);
  UClassFechamentoCxFin.AbrirQueryListaCheques(DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFCX_ID.AsInteger);

//  if (DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_SISTEMA.AsString = 'N') then
//  begin
//    // Abrir Query Orcamentos
//    UClassFechamentoCaixa.AbrirQueryListaOrcamentos(DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_ID.AsInteger);
//    // Abrir Query Suprimentos Sangria
//    UClassFechamentoCaixa.AbrirQueryListaSupSan(DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_ID.AsInteger);
//  end
//  else
//  begin
//    // Abrir Query Cupom Fiscal
//    UClassFechamentoCaixa.AbrirQueryListaCupomFiscal(DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_ID.AsInteger);
//    // Abrir Query Suprimentos Sangria
//    UClassFechamentoCaixa.AbrirQueryListaSupSanCupomFiscal(DMFechamentoCaixa.fdqryTB_FECHAMENTO_CAIXAFHC_ID.AsInteger);
//  end;
end;
//
procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
var
  vobjCaixa: TCaixa;
begin
  DMFechamentoCxFin.fdtrnsFechamentoCxFin.StartTransaction;
  DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FIN.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    UClassFechamentoCxFin.AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FIN.Insert;

    // 3 - Buscar o ultimo sequencial e empresa
    DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFCX_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFCX_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_FECHAMENTO_CX_FIN');

    // 4 - Preecher os campos chave
    DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFCX_DT_LANCAMENTO.AsDateTime := getNow;

    if (pAbertura.pData01 > 0) then
      DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFCX_DT_FECHAMENTO.AsDateTime := pAbertura.pData01
    else
      DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFCX_DT_FECHAMENTO.AsDateTime := getDate;

    DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFCX_STATUS.AsString  := 'A';
    DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFCX_USUARIO.AsInteger := TGlobal.GetInstance.UsuId;
    DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFCX_VALOR_TOTAL.AsCurrency := 0;
    DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFCX_VALOR_CAIXA.AsCurrency := 0;
    DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFCX_VALOR_DIFERENCA.AsCurrency := 0;

    if not(pAbertura.pInteger02 > 0) then
    begin
      // Buscar Caixa vinculado a Usuario
      vobjCaixa := UClassCaixa.RetornaDadosCaixa(0, DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFCX_USUARIO.AsInteger);
      try
        if (vobjCaixa.PCaxId > 0) then
          DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFCX_CAIXA.AsInteger := vobjCaixa.PCaxId;
      finally
        FreeAndNil(vobjCaixa);
      end;
    end
    else
      DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFCX_CAIXA.AsInteger := pAbertura.pInteger02;

    // 5 - Aplicar um commit não cíclico
    if (DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FIN.State in [dsEdit, dsInsert]) then
      DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FIN.Post;

    if (DMFechamentoCxFin.fdtrnsFechamentoCxFin.Active) then
      DMFechamentoCxFin.fdtrnsFechamentoCxFin.CommitRetaining;

    DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FIN.Edit;

    UClassFechamentoCxFin.FecharCaixa();

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMFechamentoCxFin.fdtrnsFechamentoCxFin;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FIN.SQL.Text;
    QryAnterior.ParamByName('fcx_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('fcx_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

     // 2 - Colocar o dataset em modo de edição
    DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FIN.Edit;

  end;
  if (Acao = 'C') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;
//
procedure FinalizarCadastro(Botao, Acao: string);
var
  vFechamentoID, vFechamentoNome: string; // Variavel para armazenar ID e Nome para Auditoria
  vCaixa: Integer;
  vDtCaixa: TDate;
begin
  if (Botao = 'CON') then
  begin
    vFechamentoID := DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFCX_ID.AsString;
    vFechamentoNome := Copy('CAIXA: ' + DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFCX_CAIXA.AsString, 01, 100);
    vCaixa := DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFCX_CAIXA.AsInteger;
    vDtCaixa := DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFCX_DT_FECHAMENTO.AsDateTime;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      // Gravar
      if (DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FIN.State in [dsEdit, dsInsert]) then
        DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FIN.Post;

      // Movimentar Caixa Destino
      if (Acao = 'I') or (Acao = 'A') then
        UClassFechamentoCxFin.IncluirMovCaixaDestino();

      if (Acao = 'I')then
        UClassFechamentoCxFin.FinalizaInicioDia(vCaixa, vDtCaixa);
    end
    else
    if (Acao = 'C') then
    begin
      if not(PodeCancelarFechamento(mensagem)) then
        raise Exception.Create(mensagem);

      // Limpar Fechamento de Caixa de todas as vendas que estavam nesse caixa
      UClassFechamentoCxFin.CancelarFechamentoMovimento(DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFCX_ID.AsInteger);
      UClassFechamentoCxFin.CancelarMovChequesRecebidos(DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFCX_ID.AsInteger);
      UClassFechamentoCxFin.CancelarMovimentosGerados(DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFCX_ID.AsInteger);

      DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FIN.Edit;
      DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFCX_STATUS.AsString := 'C';
      DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FIN.Post;
    end;

    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FIN;
      UClassAuditoria.AuditarQuery('TB_FECHAMENTO_CAIXA', 'FECHAMENTO CAIXA', vFechamentoID, vFechamentoNome, Acao, getNow, QryAnterior, QryNovo, DMFechamentoCxFin.fdtrnsFechamentoCxFin, TGlobal.GetInstance.UsuId);
    end;

    // Comitar
    if (DMFechamentoCxFin.fdtrnsFechamentoCxFin.Active) then
      DMFechamentoCxFin.fdtrnsFechamentoCxFin.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (Acao = 'I') then
    begin
      // Limpar Fechamento de Caixa de todas od movimentos que estavam nesse caixa
      UClassFechamentoCxFin.CancelarFechamentoMovimento(DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFCX_ID.AsInteger);
      UClassFechamentoCxFin.CancelarMovChequesRecebidos(DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFCX_ID.AsInteger);
      UClassFechamentoCxFin.ExcluirFechamentoItens(DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFCX_ID.AsInteger);
      DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FIN.Delete;
      if (DMFechamentoCxFin.fdtrnsFechamentoCxFin.Active) then
        DMFechamentoCxFin.fdtrnsFechamentoCxFin.Commit;
    end
    else
    begin
      if (DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FIN.State in [dsEdit]) then
        DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FIN.Cancel;
      if (DMFechamentoCxFin.fdtrnsFechamentoCxFin.Active) then
        DMFechamentoCxFin.fdtrnsFechamentoCxFin.Rollback;
    end;
  end;
  DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FIN.Close;
  DMFechamentoCxFin.fdqryLISTA_FECHAMENTO_CX_ITEM.Close;
  DMFechamentoCxFin.fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUE.Close;
  DMFechamentoCxFin.fdqryLISTA_BORDERO_PAG.Close;
  DMFechamentoCxFin.fdqryLISTA_BORDERO_REC.Close;
  // Fehar Query que mostra auditoria do registro
  UClassAuditoria.FecharQueryAuditoriaRegistro;
end;

procedure CalcularValoresFechamento(pFechamento: integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMFechamentoCxFin.fdtrnsFechamentoCxFin;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                                                                                     ');
    Query.SQL.Add('     coalesce(tb_movimento_caixa.mov_especie_moeda, '''') as mov_especie_moeda,                                               ');
    Query.SQL.Add('     (select coalesce(SUM(tb_movimento_caixa_debito.mov_valor), 0) from tb_movimento_caixa as tb_movimento_caixa_debito     ');
    Query.SQL.Add('      where                                                                                                                 ');
    Query.SQL.Add('      (tb_movimento_caixa_debito.mov_empresa = :mov_empresa)                                                                   ');
    Query.SQL.Add('      and                                                                                                                   ');
    Query.SQL.Add('      (tb_movimento_caixa_debito.mov_especie_moeda = tb_movimento_caixa.mov_especie_moeda)                                  ');
    Query.SQL.Add('      and                                                                                                                   ');
    Query.SQL.Add('      (tb_movimento_caixa_debito.mov_debito_credito = ''D'')                                                                ');
    Query.SQL.Add('      and                                                                                                                   ');
    Query.SQL.Add('      (tb_movimento_caixa_debito.mov_fechamento = :mov_fechamento)                                                          ');
    Query.SQL.Add('      ) as valor_debito,                                                                                                    ');
    Query.SQL.Add('      (select coalesce(SUM(tb_movimento_caixa_credito.mov_valor), 0) from tb_movimento_caixa as tb_movimento_caixa_credito  ');
    Query.SQL.Add('      where                                                                                                                 ');
    Query.SQL.Add('      (tb_movimento_caixa_credito.mov_empresa = :mov_empresa)                                                               ');
    Query.SQL.Add('      and                                                                                                                   ');
    Query.SQL.Add('      (tb_movimento_caixa_credito.mov_especie_moeda = tb_movimento_caixa.mov_especie_moeda)                                 ');
    Query.SQL.Add('      and                                                                                                                   ');
    Query.SQL.Add('      (tb_movimento_caixa_credito.mov_debito_credito = ''C'')                                                               ');
    Query.SQL.Add('      and                                                                                                                   ');
    Query.SQL.Add('      (tb_movimento_caixa_credito.mov_fechamento = :mov_fechamento)                                                         ');
    Query.SQL.Add('      ) as valor_credito                                                                                                    ');
    Query.SQL.Add(' from tb_movimento_caixa                                                                                                    ');
    Query.SQL.Add(' where                                                                                                                      ');
    Query.SQL.Add('  (tb_movimento_caixa.mov_empresa = :mov_empresa)                                                                           ');
    Query.SQL.Add('  and                                                                                                                       ');
    Query.SQL.Add('  (tb_movimento_caixa.mov_status = ''P'')                                                                                   ');
    Query.SQL.Add('  and                                                                                                                       ');
    Query.SQL.Add('  (tb_movimento_caixa.mov_fechamento = :mov_fechamento)                                                                     ');
    Query.SQL.Add('  group by tb_movimento_caixa.mov_especie_moeda                                                                             ');

    Query.ParamByName('mov_empresa').AsInteger    := TGlobal.GetInstance.EmpId;
    Query.ParamByName('mov_fechamento').AsInteger := pFechamento;
    Query.Open;
    Query.First;
    while not(Query.Eof) do
    begin
      UClassFechamentoCxFin.IncluirFechamentoItem(DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFCX_ID.AsInteger,
                                                  Query.FieldByName('mov_especie_moeda').AsString,
                                                  Query.FieldByName('valor_debito').AsCurrency,
                                                  Query.FieldByName('valor_credito').AsCurrency);
      Query.Next;
    end;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure FecharCaixa();
begin
  // Limpar Fechamento de Caixa de todas od movimentos que estavam nesse caixa
  UClassFechamentoCxFin.CancelarFechamentoMovimento(DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFCX_ID.AsInteger);
  UClassFechamentoCxFin.ExcluirFechamentoItens(DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFCX_ID.AsInteger);
  UClassFechamentoCxFin.ExcluirFechamentoCheques(DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFCX_ID.AsInteger);

  if not(DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFCX_CAIXA.AsInteger > 0) or not(DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFCX_DT_FECHAMENTO.AsDateTime > 0) then
    Exit;

  // Colocar todas Vendas desse caixa que ainda não pertencem a nenhum fechamento no Fechamento de Caixa Atual
  UClassFechamentoCxFin.IncluirFechamentoMovimento(DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFCX_ID.AsInteger,
                                                   DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFCX_CAIXA.AsInteger,
                                                   DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFCX_DT_FECHAMENTO.AsDateTime);

  UClassFechamentoCxFin.IncluirFechamentoChequesRecebidos(DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFCX_ID.AsInteger,
                                                   DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFCX_CAIXA.AsInteger,
                                                   DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFCX_DT_FECHAMENTO.AsDateTime);

  UClassFechamentoCxFin.CalcularValoresFechamento(DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFCX_ID.AsInteger);

  // Abrir Query Itens
  UClassFechamentoCxFin.AbrirQueryListaItens(DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFCX_ID.AsInteger);

  // Abrir Query Movimento
  UClassFechamentoCxFin.AbrirQueryListaMovimentos(DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFCX_ID.AsInteger);
  UClassFechamentoCxFin.AbrirQueryListaBorderoRec(DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFCX_ID.AsInteger);
  UClassFechamentoCxFin.AbrirQueryListaBorderoPag(DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFCX_ID.AsInteger);
  UClassFechamentoCxFin.AbrirQueryListaCheques(DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFCX_ID.AsInteger);

  // Calcular Total
  UClassFechamentoCxFin.CalcularFechamentoCaixa;
end;

procedure CalcularFechamentoCaixa();
begin
  // Calcular Valor total do pedido.
  DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FIN.OnCalcFields(DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FIN);
  // Total
  DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFCX_VALOR_TOTAL.AsCurrency     := DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFC_VALOR_TOTAL.AsCurrency;
  DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFCX_VALOR_CAIXA.AsCurrency     := DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFC_VALOR_CAIXA.AsCurrency;
  DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFCX_VALOR_DIFERENCA.AsCurrency := DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFC_VALOR_DIFERENCA.AsCurrency;
end;

// Movimentos
procedure IncluirFechamentoMovimento(pFechamento, pCaixa: Integer; pData: TDate);
var
  Query: TFDQuery;
begin
  // Movimentações
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMFechamentoCxFin.fdtrnsFechamentoCxFin;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' update TB_MOVIMENTO_CAIXA               ');
    Query.SQL.Add(' set                                     ');
    Query.SQL.Add('     MOV_FECHAMENTO = :MOV_FECHAMENTO    ');
    Query.SQL.Add(' where (MOV_EMPRESA = :MOV_EMPRESA) and  ');
    Query.SQL.Add('       (MOV_DT_COMPENSADO <= :DATA) and   ');
    Query.SQL.Add('       (MOV_CAIXA = :MOV_CAIXA) and          ');
    Query.SQL.Add('       (MOV_STATUS = ''P'') and          ');
    Query.SQL.Add('       (MOV_FECHAMENTO IS NULL)          ');

    Query.ParamByName('MOV_EMPRESA').AsInteger    := TGlobal.GetInstance.EmpId;
    Query.ParamByName('MOV_FECHAMENTO').AsInteger := pFechamento;
    Query.ParamByName('MOV_CAIXA').AsInteger      := pCaixa;
    Query.ParamByName('DATA').AsDate := pData;
    Query.ExecSQL;

    Query.Close;
  finally
    FreeAndNil(Query);
  end;

  // Borderos Recebimentos
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMFechamentoCxFin.fdtrnsFechamentoCxFin;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' update TB_BORDERO_RECEBIMENTO           ');
    Query.SQL.Add(' set BDR_FECHAMENTO = :BDR_FECHAMENTO    ');
    Query.SQL.Add(' where (BDR_EMPRESA = :BDR_EMPRESA) and  ');
    Query.SQL.Add('      (BDR_DT_EMISSAO <= :DATA) and      ');
    Query.SQL.Add('      (BDR_CAIXA = :BDR_CAIXA) and       ');
    Query.SQL.Add('      (BDR_STATUS = ''A'') and           ');
    Query.SQL.Add('      (BDR_FECHAMENTO IS NULL)           ');

    Query.ParamByName('BDR_EMPRESA').AsInteger    := TGlobal.GetInstance.EmpId;
    Query.ParamByName('BDR_FECHAMENTO').AsInteger := pFechamento;
    Query.ParamByName('BDR_CAIXA').AsInteger      := pCaixa;
    Query.ParamByName('DATA').AsDate := pData;
    Query.ExecSQL;

    Query.Close;
  finally
    FreeAndNil(Query);
  end;

  // Borderos Pagamentos
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMFechamentoCxFin.fdtrnsFechamentoCxFin;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' update TB_BORDERO_PAGAMENTO           ');
    Query.SQL.Add(' set BDP_FECHAMENTO = :BDP_FECHAMENTO    ');
    Query.SQL.Add(' where (BDP_EMPRESA = :BDP_EMPRESA) and  ');
    Query.SQL.Add('      (BDP_DT_EMISSAO <= :DATA) and      ');
    Query.SQL.Add('      (BDP_CAIXA = :BDP_CAIXA) and       ');
    Query.SQL.Add('      (BDP_STATUS = ''A'') and           ');
    Query.SQL.Add('      (BDP_FECHAMENTO IS NULL)           ');

    Query.ParamByName('BDP_EMPRESA').AsInteger    := TGlobal.GetInstance.EmpId;
    Query.ParamByName('BDP_FECHAMENTO').AsInteger := pFechamento;
    Query.ParamByName('BDP_CAIXA').AsInteger      := pCaixa;
    Query.ParamByName('DATA').AsDate := pData;
    Query.ExecSQL;

    Query.Close;
  finally
    FreeAndNil(Query);
  end;

end;

procedure IncluirFechamentoChequesRecebidos(pFechamento, pCaixa: Integer; pData: TDate);
var
  Query: TFDQuery;
  objChequeRecebidoItem: TChequeRecebidoItem;
  procedure IncluirChequeRecebido(pFech, pCheque: Integer);
  var
    QueryIncluir: TFDQuery;
  begin
    QueryIncluir := TFDQuery.Create(nil);
    try
      QueryIncluir.Connection := DMBase.fdconBase;
      QueryIncluir.Transaction := DMFechamentoCxFin.fdtrnsFechamentoCxFin;
      QueryIncluir.Close;
      QueryIncluir.SQL.Clear;
      QueryIncluir.SQL.Add(' insert into TB_FECHAMENTO_CX_FIN_CHEQUE (FCXC_EMPRESA,         ');
      QueryIncluir.SQL.Add('                                          FCXC_FECHAMENTO,      ');
      QueryIncluir.SQL.Add('                                          FCXC_CHEQUE_RECEBIDO) ');
      QueryIncluir.SQL.Add('                                 values (:FCXC_EMPRESA,         ');
      QueryIncluir.SQL.Add('                                         :FCXC_FECHAMENTO,      ');
      QueryIncluir.SQL.Add('                                         :FCXC_CHEQUE_RECEBIDO) ');

      QueryIncluir.ParamByName('FCXC_EMPRESA').AsInteger         := TGlobal.GetInstance.EmpId;
      QueryIncluir.ParamByName('FCXC_FECHAMENTO').AsInteger      := pFech;
      QueryIncluir.ParamByName('FCXC_CHEQUE_RECEBIDO').AsInteger := pCheque;
      QueryIncluir.ExecSQL();
    finally
      FreeAndNil(QueryIncluir);
    end;
  end;
begin
  // Movimentações
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMFechamentoCxFin.fdtrnsFechamentoCxFin;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' select distinct                                                                                     ');
    Query.SQL.Add('     tb_cheque_recebido.chr_id                                                                       ');
    Query.SQL.Add(' from tb_cheque_recebido                                                                             ');
    Query.SQL.Add(' where                                                                                               ');
    Query.SQL.Add('    (                                                                                                ');
    Query.SQL.Add('       (tb_cheque_recebido.chr_empresa = :chr_empresa)                                               ');
    Query.SQL.Add('       and                                                                                           ');
    Query.SQL.Add('       (tb_cheque_recebido.chr_caixa = :chr_caixa)                                                   ');
    Query.SQL.Add('       and                                                                                           ');
    Query.SQL.Add('       (tb_cheque_recebido.chr_fechamento is null)                                                   ');
    Query.SQL.Add('       and                                                                                           ');
    Query.SQL.Add('       (tb_cheque_recebido.chr_status = ''AB'')                                                       ');
    Query.SQL.Add('       and                                                                                           ');
    Query.SQL.Add('       ((select  first 1                                                                             ');
    Query.SQL.Add('                     tb_cheque_recebido_item.chri_dt_acao                                            ');
    Query.SQL.Add('                 from tb_cheque_recebido_item                                                        ');
    Query.SQL.Add('                 where                                                                               ');
    Query.SQL.Add('                    (                                                                                ');
    Query.SQL.Add('                       (tb_cheque_recebido_item.chri_empresa = :chr_empresa)                         ');
    Query.SQL.Add('                    and                                                                              ');
    Query.SQL.Add('                       (tb_cheque_recebido_item.chri_cheque_recebido = tb_cheque_recebido.chr_id)    ');
    Query.SQL.Add('                    )                                                                                ');
    Query.SQL.Add('                    order by tb_cheque_recebido_item.chri_dt_acao desc) <=  :Data                    ');
    Query.SQL.Add('       )                                                                                             ');
    Query.SQL.Add('    )                                                                                                ');

    Query.ParamByName('chr_empresa').AsInteger    := TGlobal.GetInstance.EmpId;
    Query.ParamByName('chr_caixa').AsInteger      := pCaixa;
    Query.ParamByName('Data').AsDate := pData;
    Query.Open();
    Query.First;
    while not(Query.Eof) do
    begin
      IncluirChequeRecebido(pFechamento, Query.FieldByName('chr_id').AsInteger);
      Query.Next;
    end;
    Query.Close;
  finally
    Query.Close;
    FreeAndNil(Query);
  end;
end;

procedure CancelarMovChequesRecebidos(pFechamento: Integer);
var
  Query: TFDQuery;
  objChequeRecebidoItem: TChequeRecebidoItem;
begin
  // Tirar Fechamento dos Cheques Recebidos
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMFechamentoCxFin.fdtrnsFechamentoCxFin;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' update TB_CHEQUE_RECEBIDO                     ');
    Query.SQL.Add(' set                                           ');
    Query.SQL.Add('     CHR_FECHAMENTO = NULL,                    ');
    Query.SQL.Add('     CHR_CAIXA = :CHR_CAIXA                    ');
    Query.SQL.Add(' where (CHR_EMPRESA    = :CHR_EMPRESA) and     ');
    Query.SQL.Add('       (CHR_ID = :CHR_ID)                      ');

    DMFechamentoCxFin.fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUE.First;
    while not(DMFechamentoCxFin.fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUE.Eof) do
    begin
      Query.ParamByName('CHR_EMPRESA').AsInteger    := TGlobal.GetInstance.EmpId;
      Query.ParamByName('CHR_ID').AsInteger         := DMFechamentoCxFin.fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUEFCXC_CHEQUE_RECEBIDO.AsInteger;
      Query.ParamByName('CHR_CAIXA').AsInteger      := DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFCX_CAIXA.AsInteger;
      Query.ExecSQL;
      DMFechamentoCxFin.fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUE.Next;
    end;
    Query.Close;

    Query.SQL.Clear;
    Query.SQL.Add(' delete from TB_CHEQUE_RECEBIDO_ITEM              ');
    Query.SQL.Add(' where (CHRI_EMPRESA    = :CHRI_EMPRESA) and      ');
    Query.SQL.Add('       (CHRI_ORIGEM_MOVIMENTO = ''FEC.CAIXA'') and                   ');
    Query.SQL.Add('       (CHRI_ORIGEM_NUMERO = :CHRI_ORIGEM_NUMERO) ');

    Query.ParamByName('CHRI_EMPRESA').AsInteger    := TGlobal.GetInstance.EmpId;
    Query.ParamByName('CHRI_ORIGEM_NUMERO').AsInteger := pFechamento;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

function ExisteMovimentacaoChequeRecebidoSelecionado(var msg: string): Boolean;
var
  ExisteMovimentacao: Boolean;
  Query: TFDQuery;
begin
  // - Verificar se existe alguma movimentação após o processamento do borderô
  // para os Cheques Recebidos selecionados.
  ExisteMovimentacao := False;
  if (DMFechamentoCxFin.fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUE.RecordCount > 0) then
  begin
    Query := TFDQuery.Create(nil);
    try
      Query.Connection := DMBase.fdconBase;
      Query.Transaction := DMFechamentoCxFin.fdtrnsFechamentoCxFin;
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add('select                                                         ');
      Query.SQL.Add('  tb_cheque_recebido_item.chri_cheque_recebido,                ');
      Query.SQL.Add('  tb_cheque_recebido_item.chri_sequencial,                     ');
      Query.SQL.Add('  (select max(tb_chr.chri_sequencial)                          ');
      Query.SQL.Add('   from tb_cheque_recebido_item tb_chr                         ');
      Query.SQL.Add('   where                                                       ');
      Query.SQL.Add('     (tb_chr.chri_empresa = tb_cheque_recebido_item.chri_empresa) and             ');
      Query.SQL.Add('     (tb_chr.chri_cheque_recebido = tb_cheque_recebido_item.chri_cheque_recebido) ');
      Query.SQL.Add('   ) ultimo_sequencial                                                            ');
      Query.SQL.Add('from tb_cheque_recebido_item                                                      ');
      Query.SQL.Add('where                                                                             ');
      Query.SQL.Add('  (tb_cheque_recebido_item.chri_empresa = :empresa) and                           ');
      Query.SQL.Add('  (tb_cheque_recebido_item.chri_origem_movimento = ''FEC.CAIXA'') and             ');
      Query.SQL.Add('  (tb_cheque_recebido_item.chri_origem_numero = :origem_numero)                   ');
      Query.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
      Query.ParamByName('origem_numero').AsInteger := DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFCX_ID.AsInteger;
      Query.Open;
      if (Query.RecordCount > 0) then
      begin
        Query.First;
        while not(Query.Eof) do
        begin
          if (Query.FieldByName('ultimo_sequencial').AsInteger > Query.FieldByName('chri_sequencial').AsInteger) then
          begin
            msg := 'Não podemos cancelar o Fechamento, existe outra movimentação para o Cheque Recebido: ' + Query.FieldByName('chri_cheque_recebido').AsString;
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

function ExisteFechamentoMovimentosGerados(var msg: string): Boolean;
var
  ExisteMovimentacao: Boolean;
  Query: TFDQuery;
begin
  // - Verificar se existe alguma movimentação após o processamento do borderô
  // para os Cheques Recebidos selecionados.
  ExisteMovimentacao := False;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMFechamentoCxFin.fdtrnsFechamentoCxFin;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                               ');
    Query.SQL.Add('     tb_movimento_caixa.mov_id,                                       ');
    Query.SQL.Add('     coalesce(tb_movimento_caixa.mov_fechamento, 0) as mov_fechamento ');
    Query.SQL.Add(' from tb_movimento_caixa                                              ');
    Query.SQL.Add(' where                                                                ');
    Query.SQL.Add('       (tb_movimento_caixa.mov_empresa = :mov_empresa)                ');
    Query.SQL.Add('    and                                                               ');
    Query.SQL.Add('       (tb_movimento_caixa.mov_origem = ''fec.caixa'')                ');
    Query.SQL.Add('    and                                                               ');
    Query.SQL.Add('       (tb_movimento_caixa.mov_id_origem = :origem_numero)            ');

    Query.ParamByName('mov_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('origem_numero').AsInteger := DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFCX_ID.AsInteger;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      Query.First;
      while not(Query.Eof) do
      begin
        if (Query.FieldByName('mov_id').AsInteger > 0) then
        begin
          msg := 'Não podemos cancelar o Fechamento, movimento: ' + Query.FieldByName('mov_id').AsString + ' possui Fechamento em outro caixa.';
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

// Cancelar Bordero Deposito
function PodeCancelarFechamento(var msg: string): Boolean;
var
  PodeCancelar: Boolean;
begin
  PodeCancelar := True;
  {
  ( 1°) - Verificar se o Fechamento pode ser cancelado
    (x) - O Fechamento tem cheques recebidos, os cheques recebidos tiveram movimentação posterior ao Fechamento
    (x) - O Movimento gerado no caixa destino já possui fechamento
  }
  if (PodeCancelar) then
  begin
    if (ExisteMovimentacaoChequeRecebidoSelecionado(msg)) then
    begin
      PodeCancelar := False;
    end;

    if (ExisteFechamentoMovimentosGerados(msg)) then
    begin
      PodeCancelar := False;
    end;
  end;
  Result := PodeCancelar;
end;

// Caixa Destino
procedure IncluirMovCaixaDestino();
var
  registro: TBookmark;
  Query: TFDQuery;
  objChequeRecebidoItem: TChequeRecebidoItem;
  procedure MovimentarCaixa(pMoeda, pOrigem: string; pValor: Currency; pIdOrigem: Integer);
  var
    ObjMovCaixa : TMovimentoCaixa;
    vDescMoeda: string;
  begin
    if (pMoeda = 'DN') then
      vDescMoeda := 'DINHEIRO'
    else
    if (pMoeda = 'CH') then
      vDescMoeda := 'CHEQUE';

    ObjMovCaixa := TMovimentoCaixa.Create;
    try
      // Alimentar Objeto para passar por parametro
      ObjMovCaixa.MovCaixa         := DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFCX_CAIXA_DESTINO.AsInteger;
      ObjMovCaixa.MovDebitoCredito := 'C';
      ObjMovCaixa.MovDtEmissao     := getDate;
      ObjMovCaixa.MovValor         := pValor;
      ObjMovCaixa.MovCompensado    := 'S';
      ObjMovCaixa.MovStatus        := 'P';
      ObjMovCaixa.MovDtCompensado  := DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFCX_DT_FECHAMENTO.AsDateTime;
      ObjMovCaixa.MovDtAgendado    := DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFCX_DT_FECHAMENTO.AsDateTime;
      ObjMovCaixa.MovUsuario       := TGlobal.GetInstance.UsuId;
      ObjMovCaixa.MovDtLancamento  := getNow;
      ObjMovCaixa.MovHistorico     := 'CREDITO REF ' + vDescMoeda + ' FEC: ' + DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFCX_ID.AsString + ' CAIXA: ' + DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFCX_CAIXA.AsString;
      ObjMovCaixa.MovObservacao    := EmptyStr;
      ObjMovCaixa.MovOrigem        := pOrigem;
      ObjMovCaixa.MovEspecieMoeda  := pMoeda;
      ObjMovCaixa.MovIdOrigem      := pIdOrigem;

      // Lançar movimentação conta bancária
      UClassMovimentoCaixa.IncluirMovimentacaoCaixa(ObjMovCaixa, DMFechamentoCxFin.fdtrnsFechamentoCxFin);
    finally
      FreeAndnil(ObjMovCaixa);
    end;
  end;
begin
  // Dinheiro
  //  if (DMFechamentoCxFin.fdqryTB_BORDERO_RECBDR_VALOR_RECEBIDO_DINHEIRO.AsCurrency > 0) then
  //    MovimentarCaixa('DN', DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_VALOR_RECEBIDO_DINHEIRO.AsCurrency);

  if (DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFCX_CAIXA_DESTINO.AsInteger > 0) then
  begin
    if ((DMFechamentoCxFin.fdqryLISTA_FECHAMENTO_CX_ITEM.Locate('fcxi_especie_moeda', 'DN')) and (DMFechamentoCxFin.fdqryLISTA_FECHAMENTO_CX_ITEMFCXI_VALOR_CAIXA.AsCurrency > 0)) then
      MovimentarCaixa('DN', 'FEC.CAIXA', DMFechamentoCxFin.fdqryLISTA_FECHAMENTO_CX_ITEMFCXI_VALOR_CAIXA.AsCurrency, DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFCX_ID.AsInteger);


    if ((DMFechamentoCxFin.fdqryLISTA_FECHAMENTO_CX_ITEM.Locate('fcxi_especie_moeda', 'CH')) and (DMFechamentoCxFin.fdqryLISTA_FECHAMENTO_CX_ITEMFCXI_VALOR_CAIXA.AsCurrency > 0)) then
      MovimentarCaixa('CH', 'FEC.CAIXA', DMFechamentoCxFin.fdqryLISTA_FECHAMENTO_CX_ITEMFCXI_VALOR_CAIXA.AsCurrency, DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFCX_ID.AsInteger);

    Query := TFDQuery.Create(nil);
    try
      Query.Connection := DMBase.fdconBase;
      Query.Transaction := DMFechamentoCxFin.fdtrnsFechamentoCxFin;
      Query.Close;
      Query.SQL.Clear;

      Query.SQL.Add(' update TB_CHEQUE_RECEBIDO                     ');
      Query.SQL.Add(' set                                           ');
      Query.SQL.Add('     CHR_FECHAMENTO = NULL,                    ');
      Query.SQL.Add('     CHR_CAIXA = :CHR_CAIXA                    ');
      Query.SQL.Add(' where (CHR_EMPRESA    = :CHR_EMPRESA) and     ');
      Query.SQL.Add('       (CHR_ID = :CHR_ID)      ');
      DMFechamentoCxFin.fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUE.First;
      while not(DMFechamentoCxFin.fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUE.Eof) do
      begin
        // Gerar uma movimentação de caixa para cada cheque desse fechamento
        // Gerar uma movimentação por cheque pois se cancelar o cheque cancela a linha do Movimento de Caixa
//        MovimentarCaixa('CH', 'CHQ.REC', DMFechamentoCxFin.fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUECHR_VALOR_CHEQUE.AsCurrency, DMFechamentoCxFin.fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUEFCXC_CHEQUE_RECEBIDO.AsInteger);

        // Transferir Cheque Recebido Caixa
        Query.ParamByName('CHR_EMPRESA').AsInteger    := TGlobal.GetInstance.EmpId;
        Query.ParamByName('CHR_ID').AsInteger         := DMFechamentoCxFin.fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUEFCXC_CHEQUE_RECEBIDO.AsInteger;
        Query.ParamByName('CHR_CAIXA').AsInteger      := DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFCX_CAIXA_DESTINO.AsInteger;
        Query.ExecSQL;
        Query.Close;

        // Alimentar Objeto RecebimentoItem para inclusão do registro de Movimentação
        objChequeRecebidoItem := TChequeRecebidoItem.Create;
        try
          objChequeRecebidoItem.ChriChequeRecebido     := DMFechamentoCxFin.fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUEFCXC_CHEQUE_RECEBIDO.AsInteger;
          objChequeRecebidoItem.ChriAcao               := 'FC';
          objChequeRecebidoItem.ChriDtAcao    := getDate;
          objChequeRecebidoItem.ChriHistorico          := 'FEC.CX: ' + DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFCX_ID.AsString + ' CX. DESTINO: ' + DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFCX_CAIXA_DESTINO.AsString;
          objChequeRecebidoItem.ChriDtLancamento    := getNow();
          objChequeRecebidoItem.ChriOrigemMovimento := 'FEC.CAIXA';
          objChequeRecebidoItem.ChriOrigemNumero    := DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFCX_ID.AsInteger;
          objChequeRecebidoItem.ChriUsuario         := TGlobal.GetInstance.UsuId;
          // Incluir Movimentação para o Recebimento
          UClassChequeRecebido.IncluirMovimentacaoChequeRecebidoItem(objChequeRecebidoItem, DMFechamentoCxFin.fdtrnsFechamentoCxFin);
        finally
          FreeAndNil(objChequeRecebidoItem);
        end;
        DMFechamentoCxFin.fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUE.Next;
      end;
    finally
      FreeAndNil(Query);
    end;
  end;
end;

procedure CancelarMovimentosGerados(pFechamento: Integer);
var
  Query: TFDQuery;
begin
  // Cancelar Fechamento dos Movimentos de Caixa
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMFechamentoCxFin.fdtrnsFechamentoCxFin;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' update TB_MOVIMENTO_CAIXA                    ');
    Query.SQL.Add(' set                                          ');
    Query.SQL.Add('      MOV_STATUS        = ''C''                ');
    Query.SQL.Add(' where (MOV_EMPRESA    = :MOV_EMPRESA)  and   ');
    Query.SQL.Add('       (MOV_ORIGEM     = ''FEC.CAIXA'') and   ');
    Query.SQL.Add('       (MOV_ID_ORIGEM = :MOV_ID_ORIGEM)     ');

    Query.ParamByName('MOV_EMPRESA').AsInteger    := TGlobal.GetInstance.EmpId;
    Query.ParamByName('MOV_ID_ORIGEM').AsInteger := pFechamento;
    Query.ExecSQL;

    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure CancelarFechamentoMovimento(pFechamento: integer);
var
  Query: TFDQuery;
begin
  // Tirar Fechamento dos Movimentos de Caixa
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMFechamentoCxFin.fdtrnsFechamentoCxFin;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' update TB_MOVIMENTO_CAIXA                ');
    Query.SQL.Add(' set                                      ');
    Query.SQL.Add('     MOV_FECHAMENTO = NULL                ');
    Query.SQL.Add(' where (MOV_EMPRESA = :MOV_EMPRESA) and   ');
    Query.SQL.Add('       (MOV_FECHAMENTO = :MOV_FECHAMENTO) ');

    Query.ParamByName('MOV_EMPRESA').AsInteger    := TGlobal.GetInstance.EmpId;
    Query.ParamByName('MOV_FECHAMENTO').AsInteger := pFechamento;
    Query.ExecSQL;

    Query.Close;
  finally
    FreeAndNil(Query);
  end;

  // Tirar Fechamento dos Borderos de Pagamento
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMFechamentoCxFin.fdtrnsFechamentoCxFin;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' update TB_BORDERO_PAGAMENTO                ');
    Query.SQL.Add(' set                                        ');
    Query.SQL.Add('     BDP_FECHAMENTO = NULL                  ');
    Query.SQL.Add(' where (BDP_EMPRESA = :BDP_EMPRESA) and     ');
    Query.SQL.Add('       (BDP_FECHAMENTO = :BDP_FECHAMENTO)   ');

    Query.ParamByName('BDP_EMPRESA').AsInteger    := TGlobal.GetInstance.EmpId;
    Query.ParamByName('BDP_FECHAMENTO').AsInteger := pFechamento;
    Query.ExecSQL;

    Query.Close;
  finally
    FreeAndNil(Query);
  end;

  // Tirar Fechamento dos Borderos de Recebimento
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMFechamentoCxFin.fdtrnsFechamentoCxFin;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' update TB_BORDERO_RECEBIMENTO              ');
    Query.SQL.Add(' set                                        ');
    Query.SQL.Add('     BDR_FECHAMENTO = NULL                  ');
    Query.SQL.Add(' where (BDR_EMPRESA = :BDR_EMPRESA) and     ');
    Query.SQL.Add('       (BDR_FECHAMENTO = :BDR_FECHAMENTO)   ');

    Query.ParamByName('BDR_EMPRESA').AsInteger    := TGlobal.GetInstance.EmpId;
    Query.ParamByName('BDR_FECHAMENTO').AsInteger := pFechamento;
    Query.ExecSQL;

    Query.Close;
  finally
    FreeAndNil(Query);
  end;

end;

procedure AbrirQueryListaMovimentos(pFechamento: integer);
begin
  DMFechamentoCxFin.fdqryLISTA_MOVIMENTO_CAIXA.Close;
  DMFechamentoCxFin.fdqryLISTA_MOVIMENTO_CAIXA.ParamByName('mov_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMFechamentoCxFin.fdqryLISTA_MOVIMENTO_CAIXA.ParamByName('mov_fechamento').AsInteger := pFechamento;
  DMFechamentoCxFin.fdqryLISTA_MOVIMENTO_CAIXA.Open;
end;

// Cheques
procedure AbrirQueryListaCheques(pFechamento: Integer);
begin
  DMFechamentoCxFin.fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUE.Close;
  DMFechamentoCxFin.fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUE.ParamByName('fcxc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMFechamentoCxFin.fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUE.ParamByName('fcxc_fechamento').AsInteger := pFechamento;
  DMFechamentoCxFin.fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUE.Open;
end;

// Fechamento Caixa Item
procedure IncluirFechamentoItem(pFechamento: Integer; pMoeda: string; pValorDebito, pValorCredito: Currency);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMFechamentoCxFin.fdtrnsFechamentoCxFin;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' insert into TB_FECHAMENTO_CX_FIN_ITEM (FCXI_EMPRESA,        ');
    Query.SQL.Add('                                        FCXI_FECHAMENTO,     ');
    Query.SQL.Add('                                        FCXI_ESPECIE_MOEDA,  ');
    Query.SQL.Add('                                        FCXI_VALOR_MOEDA,    ');
    Query.SQL.Add('                                        FCXI_VALOR_CAIXA,    ');
    Query.SQL.Add('                                        FCXI_DIFERENCA,      ');
    Query.SQL.Add('                                        FCXI_VALOR_DEBITO,   ');
    Query.SQL.Add('                                        FCXI_VALOR_CREDITO)  ');
    Query.SQL.Add('                                values (:FCXI_EMPRESA,       ');
    Query.SQL.Add('                                        :FCXI_FECHAMENTO,    ');
    Query.SQL.Add('                                        :FCXI_ESPECIE_MOEDA, ');
    Query.SQL.Add('                                        :FCXI_VALOR_MOEDA,   ');
    Query.SQL.Add('                                        :FCXI_VALOR_CAIXA,   ');
    Query.SQL.Add('                                        :FCXI_DIFERENCA,     ');
    Query.SQL.Add('                                        :FCXI_VALOR_DEBITO,  ');
    Query.SQL.Add('                                        :FCXI_VALOR_CREDITO) ');

    Query.ParamByName('FCXI_EMPRESA').AsInteger        := TGlobal.GetInstance.EmpId;
    Query.ParamByName('FCXI_FECHAMENTO').AsInteger     := pFechamento;
    Query.ParamByName('FCXI_ESPECIE_MOEDA').AsString   := pMoeda;
    Query.ParamByName('FCXI_VALOR_MOEDA').AsCurrency   := (pValorCredito - pValorDebito);
    Query.ParamByName('FCXI_VALOR_CAIXA').AsCurrency   := (pValorCredito - pValorDebito);
    Query.ParamByName('FCXI_DIFERENCA').AsCurrency     := 0;
    Query.ParamByName('FCXI_VALOR_DEBITO').AsCurrency  := pValorDebito;
    Query.ParamByName('FCXI_VALOR_CREDITO').AsCurrency := pValorCredito;
    Query.ExecSQL;

    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AbrirQueryListaItens(pFechamento: Integer);
begin
  DMFechamentoCxFin.fdqryLISTA_FECHAMENTO_CX_ITEM.Close;
  DMFechamentoCxFin.fdqryLISTA_FECHAMENTO_CX_ITEM.ParamByName('fcxi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMFechamentoCxFin.fdqryLISTA_FECHAMENTO_CX_ITEM.ParamByName('fcxi_fechamento').AsInteger := pFechamento;
  DMFechamentoCxFin.fdqryLISTA_FECHAMENTO_CX_ITEM.Open;
end;

procedure ExcluirFechamentoItens(pFechamento: Integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMFechamentoCxFin.fdtrnsFechamentoCxFin;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' delete from TB_FECHAMENTO_CX_FIN_ITEM       ');
    Query.SQL.Add(' where (FCXI_EMPRESA = :FCXI_EMPRESA) and   ');
    Query.SQL.Add('       (FCXI_FECHAMENTO = :FCXI_FECHAMENTO) ');
    Query.ParamByName('FCXI_EMPRESA').AsInteger           := TGlobal.GetInstance.EmpId;
    Query.ParamByName('FCXI_FECHAMENTO').AsInteger        := pFechamento;

    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure ExcluirFechamentoCheques(pFechamento: Integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMFechamentoCxFin.fdtrnsFechamentoCxFin;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' delete from TB_FECHAMENTO_CX_FIN_CHEQUE       ');
    Query.SQL.Add(' where (FCXC_EMPRESA = :FCXC_EMPRESA) and   ');
    Query.SQL.Add('       (FCXC_FECHAMENTO = :FCXC_FECHAMENTO) ');
    Query.ParamByName('FCXC_EMPRESA').AsInteger           := TGlobal.GetInstance.EmpId;
    Query.ParamByName('FCXC_FECHAMENTO').AsInteger        := pFechamento;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure CalcularFechamentoItem();
begin
  DMFechamentoCxFin.fdqryLISTA_FECHAMENTO_CX_ITEM.Post;
  DMFechamentoCxFin.fdqryLISTA_FECHAMENTO_CX_ITEM.Edit;
  DMFechamentoCxFin.fdqryLISTA_FECHAMENTO_CX_ITEMFCXI_DIFERENCA.AsCurrency := (DMFechamentoCxFin.fdqryLISTA_FECHAMENTO_CX_ITEMFCXI_VALOR_MOEDA.AsCurrency - DMFechamentoCxFin.fdqryLISTA_FECHAMENTO_CX_ITEMFCXI_VALOR_CAIXA.AsCurrency );
  DMFechamentoCxFin.fdqryLISTA_FECHAMENTO_CX_ITEM.Post;
  // Calcular Total
  UClassFechamentoCxFin.CalcularFechamentoCaixa;
end;

// Borderos
procedure AbrirQueryListaBorderoRec(pFechamento: Integer);
begin
  DMFechamentoCxFin.fdqryLISTA_BORDERO_REC.Close;
  DMFechamentoCxFin.fdqryLISTA_BORDERO_REC.ParamByName('bdr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMFechamentoCxFin.fdqryLISTA_BORDERO_REC.ParamByName('bdr_fechamento').AsInteger := pFechamento;
  DMFechamentoCxFin.fdqryLISTA_BORDERO_REC.Open;
end;

procedure AbrirQueryListaBorderoPag(pFechamento: Integer);
begin
  DMFechamentoCxFin.fdqryLISTA_BORDERO_PAG.Close;
  DMFechamentoCxFin.fdqryLISTA_BORDERO_PAG.ParamByName('bdp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMFechamentoCxFin.fdqryLISTA_BORDERO_PAG.ParamByName('bdp_fechamento').AsInteger := pFechamento;
  DMFechamentoCxFin.fdqryLISTA_BORDERO_PAG.Open;
end;

procedure AbrirQueryImprimirCaixa(pFechamento: Integer);
begin
  DMFechamentoCxFin.fdqryREL_FECHA_CX.Close;
  DMFechamentoCxFin.fdqryREL_FECHA_CX.ParamByName('fcx_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMFechamentoCxFin.fdqryREL_FECHA_CX.ParamByName('fcx_id').AsInteger := pFechamento;
  DMFechamentoCxFin.fdqryREL_FECHA_CX.Open;

  DMFechamentoCxFin.fdqryREL_FECHA_CX_ITEM.Close;
  DMFechamentoCxFin.fdqryREL_FECHA_CX_ITEM.ParamByName('fcxi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMFechamentoCxFin.fdqryREL_FECHA_CX_ITEM.ParamByName('fcxi_fechamento').AsInteger := pFechamento;
  DMFechamentoCxFin.fdqryREL_FECHA_CX_ITEM.Open;
end;

procedure ImprimirFechamentoCxFin(pFechamento: integer);
begin
  UClassFechamentoCxFin.AbrirQueryImprimirCaixa(pFechamento);
  if (DMFechamentoCxFin.fdqryREL_FECHA_CX.RecordCount > 0) then
  begin
    DMFechamentoCxFin.frxREL_FECHA_CAIXA.variables['vEmpresa'] := QuotedStr(TGlobal.GetInstance.EmpFantasia);
    DMFechamentoCxFin.frxREL_FECHA_CAIXA.variables['vDescOrigem'] := QuotedStr(DMFechamentoCxFin.fdqryREL_FECHA_CXFCX_DT_FECHAMENTO.AsString);
    DMFechamentoCxFin.frxREL_FECHA_CAIXA.ShowReport();
  end
  else
    MessageDlg('Nenhum registro encontrado.', mtInformation, [mbOK], 0);
end;

procedure FinalizaInicioDia(pCaixa: integer; pMovimento: TDate);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMFechamentoCxFin.fdtrnsFechamentoCxFin;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_FECHAMENTO_CAIXA_INICIAR             ');
    Query.SQL.Add(' set FCXI_FINALIZADO = :FCXI_FINALIZADO         ');
    Query.SQL.Add(' where (FCXI_EMPRESA = :FCXI_EMPRESA) and       ');
    Query.SQL.Add('       (FCXI_CAIXA = :FCXI_CAIXA) and           ');
    Query.SQL.Add('       (FCXI_DT_MOVIMENTO = :FCXI_DT_MOVIMENTO) ');
    Query.ParamByName('FCXI_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('FCXI_CAIXA').AsInteger     := pCaixa;
    Query.ParamByName('FCXI_DT_MOVIMENTO').AsDate  := pMovimento;
    Query.ParamByName('FCXI_FINALIZADO').AsString   := 'S';
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

end.
