unit UClassMovimentoConta;

interface

uses UDMMovimentoConta, UClassGlobal, SysUtils, UDMBase, FireDAC.Comp.Client, DB, UClassAuditoria, Vcl.Controls;

type
  TMovimentoConta = Class
  Protected
    FMovId             : Integer;
    FMovDtEmissao      : TDate;
    FMovValor          : Currency;
    FMovContaCredito   : Integer;
    FMovContaDebito    : Integer;
    FMovCompensado     : string;
    FMovDtCompensado   : TDate;
    FMovDtAgendado     : TDate;
    FMovUsuario        : Integer;
    FMovDtLancamento   : TDateTime;
    FMovHistorico      : string;
    FMovObservacao     : string;
    FMovStatus         : string;
    FMovOrigem         : string;
    FMovIdOrigem       : Integer;

  Published
    property MovId             : Integer   read FMovId            write FMovId           ;
    property MovDtEmissao      : TDate     read FMovDtEmissao     write FMovDtEmissao    ;
    property MovValor          : Currency  read FMovValor         write FMovValor        ;
    property MovContaDebito    : Integer   read FMovContaDebito   write FMovContaDebito  ;
    property MovContaCredito   : Integer   read FMovContaCredito  write FMovContaCredito ;
    property MovCompensado     : string    read FMovCompensado    write FMovCompensado   ;
    property MovDtCompensado   : TDate     read FMovDtCompensado  write FMovDtCompensado ;
    property MovDtAgendado     : TDate     read FMovDtAgendado    write FMovDtAgendado   ;
    property MovUsuario        : Integer   read FMovUsuario       write FMovUsuario      ;
    property MovDtLancamento   : TDateTime read FMovDtLancamento  write FMovDtLancamento ;
    property MovHistorico      : string    read FMovHistorico     write FMovHistorico    ;
    property MovObservacao     : string    read FMovObservacao    write FMovObservacao   ;
    property MovStatus         : string    read FMovStatus        write FMovStatus       ;
    property MovOrigem         : string    read FMovOrigem        write FMovOrigem       ;
    property MovIdOrigem       : Integer   read FMovIdOrigem      write FMovIdOrigem     ;
  End;
  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure AbrirQueryFiltro(pStatus, pCodigo, pContaDebito, pContaCredito: string; pDtInicialEmissao, pDtFinalEmissao, pDtInicialAgendamento, pDtFinalAgendamento, pDtInicialCompensado, pDtFinalCompensado: TDate);
  function IncluirMovimentacaoConta(pCaixaMov: TMovimentoConta; pTransacao: TFDTransaction): integer;
  procedure AtualizarMovimentacaoConta(pCaixaMov: TMovimentoConta; pTransacao: TFDTransaction);
  procedure CancelarMovimentacaoConta(pOrigem: string; pIdOrigem: Integer; pTransacao: TFDTransaction);
  procedure ExcluirMovimentacaoConta(pOrigem: string; pIdOrigem: Integer; pTransacao: TFDTransaction);
  function RetornarIdMovimentoConta(pOrigem: string; pIdOrigem: Integer; pTransacao: TFDTransaction): Integer;

  // Realizado
  procedure AbrirQueryListaRealizado(pMovimento: Integer);
  procedure FecharrQueryListaRealizado;

//  procedure LancarMovimentoEstoqueDeposito(pAcao, pOrigem: string; pIDOrigem: Integer; pValor: Currency; pTransacao: TFDTransaction);
  procedure AbrirQueryEstratoConta(pAbertura: TParametro);
  procedure FecharQueryExtratoConta();
  procedure ImprimirExtratoPlanoContas(pConta: String; pDataInicial, pDataFinal: TDate);

  var
    QryAnterior, QryNovo: TFDQuery;
    vHint: THintWindow;

implementation


procedure AbrirQueryLista;
begin
  DMMovimentoConta.fdqryLISTA_MOVIMENTO_CONTA.Close;
  DMMovimentoConta.fdqryLISTA_MOVIMENTO_CONTA.ParamByName('mov_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMMovimentoConta.fdqryLISTA_MOVIMENTO_CONTA.ParamByName('mov_dt_emissao').AsDate := getDate;
  DMMovimentoConta.fdqryLISTA_MOVIMENTO_CONTA.Open();
end;

procedure FecharQueryLista;
begin
  DMMovimentoConta.fdqryLISTA_MOVIMENTO_CONTA.Close;
  if (DMMovimentoConta.fdtrnsMovimentoConta.Active) then
    DMMovimentoConta.fdtrnsMovimentoConta.Commit;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMMovimentoConta.fdqryLISTA_MOVIMENTO_CONTA.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMMovimentoConta.fdqryLISTA_MOVIMENTO_CONTA);
  DMMovimentoConta.fdqryLISTA_MOVIMENTO_CONTA.SQL.Clear;
  DMMovimentoConta.fdqryLISTA_MOVIMENTO_CONTA.SQL.Add(SqlPadrao);
  DMMovimentoConta.fdqryLISTA_MOVIMENTO_CONTA.SQL.Add(' where ( tb_movimento_conta.mov_empresa = '+IntToStr(TGlobal.GetInstance.EmpId)+' )');

  if (pValor <> EmptyStr) then
    DMMovimentoConta.fdqryLISTA_MOVIMENTO_CONTA.SQL.Add(' and (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');

  DMMovimentoConta.fdqryLISTA_MOVIMENTO_CONTA.SQL.Add(' order by tb_movimento_conta.mov_id desc');
  DMMovimentoConta.fdqryLISTA_MOVIMENTO_CONTA.Open();
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  if not(Assigned(pAbertura.pTransacao)) then
    DMMovimentoConta.fdtrnsMovimentoConta.StartTransaction;
  DMMovimentoConta.fdqryTB_MOVIMENTO_CONTA.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMMovimentoConta.fdqryTB_MOVIMENTO_CONTA.Insert;

    // 3 - Buscar o ultimo sequencial
    DMMovimentoConta.fdqryTB_MOVIMENTO_CONTAMOV_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMMovimentoConta.fdqryTB_MOVIMENTO_CONTAMOV_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_MOVIMENTO_CONTA');
    DMMovimentoConta.fdqryTB_MOVIMENTO_CONTAMOV_DT_EMISSAO.AsDateTime := getDate;
    DMMovimentoConta.fdqryTB_MOVIMENTO_CONTAMOV_DT_LANCAMENTO.AsDateTime := getNow;
    DMMovimentoConta.fdqryTB_MOVIMENTO_CONTAMOV_VALOR.AsCurrency := 0;
    DMMovimentoConta.fdqryTB_MOVIMENTO_CONTAMOV_USUARIO.AsInteger := TGlobal.GetInstance.UsuId;
    DMMovimentoConta.fdqryTB_MOVIMENTO_CONTAMOV_STATUS.AsString := 'P';
    DMMovimentoConta.fdqryTB_MOVIMENTO_CONTAMOV_COMPENSADO.AsString := 'S';
    DMMovimentoConta.fdqryTB_MOVIMENTO_CONTAMOV_DT_COMPENSADO.AsDateTime := getDate;
    if (pAbertura.pString01 > EmptyStr) then
    begin
      DMMovimentoConta.fdqryTB_MOVIMENTO_CONTAMOV_ORIGEM.AsString := pAbertura.pString01;
      DMMovimentoConta.fdqryTB_MOVIMENTO_CONTAMOV_ID_ORIGEM.AsInteger := pAbertura.pInteger02;
    end
    else
      DMMovimentoConta.fdqryTB_MOVIMENTO_CONTAMOV_ORIGEM.AsString := 'MANUAL';

    if (pAbertura.pString02 > EmptyStr) then
      DMMovimentoConta.fdqryTB_MOVIMENTO_CONTAMOV_HISTORICO.AsString := pAbertura.pString02;

    if (pAbertura.pInteger03 > 0) then
      DMMovimentoConta.fdqryTB_MOVIMENTO_CONTAMOV_CONTA_DEBITO.AsInteger := pAbertura.pInteger03;

    if (pAbertura.pInteger04 > 0) then
      DMMovimentoConta.fdqryTB_MOVIMENTO_CONTAMOV_CONTA_CREDITO.AsInteger := pAbertura.pInteger04;

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMMovimentoConta.fdtrnsMovimentoConta;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMMovimentoConta.fdqryTB_MOVIMENTO_CONTA.SQL.Text;
    QryAnterior.ParamByName('mov_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('mov_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

    // 2 - Colocar o dataset em modo de edição
    DMMovimentoConta.fdqryTB_MOVIMENTO_CONTA.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  if Assigned(pAbertura.pTransacao) then
    DMMovimentoConta.fdqryTB_MOVIMENTO_CONTA.Transaction := pAbertura.pTransacao
  else
    DMMovimentoConta.fdqryTB_MOVIMENTO_CONTA.Transaction := DMMovimentoConta.fdtrnsMovimentoConta;
  DMMovimentoConta.fdqryTB_MOVIMENTO_CONTA.Close;
  DMMovimentoConta.fdqryTB_MOVIMENTO_CONTA.ParamByName('mov_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMMovimentoConta.fdqryTB_MOVIMENTO_CONTA.ParamByName('mov_id').AsInteger := pAbertura.pInteger01;
  DMMovimentoConta.fdqryTB_MOVIMENTO_CONTA.Open;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vAuditoriaID, vAuditoriaDesricao: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vAuditoriaID := DMMovimentoConta.fdqryTB_MOVIMENTO_CONTAMOV_ID.AsString;
    vAuditoriaDesricao := DMMovimentoConta.fdqryTB_MOVIMENTO_CONTAMOV_HISTORICO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (Acao = 'I') and not(DMMovimentoConta.fdqryTB_MOVIMENTO_CONTAMOV_DT_AGENDADO.AsDateTime > 0) then
        DMMovimentoConta.fdqryTB_MOVIMENTO_CONTAMOV_DT_AGENDADO.AsDateTime := DMMovimentoConta.fdqryTB_MOVIMENTO_CONTAMOV_DT_COMPENSADO.AsDateTime;
      if (DMMovimentoConta.fdqryTB_MOVIMENTO_CONTA.State in [dsEdit, dsInsert]) then
        DMMovimentoConta.fdqryTB_MOVIMENTO_CONTA.Post;
    end
    else
    if (Acao = 'E') then
    begin
       // Excluir
      DMMovimentoConta.fdqryTB_MOVIMENTO_CONTA.Delete;
    end
    else
    if (Acao = 'C') then
    begin
      // Coloca Query em Edição e muda Status para CANCELADO
      DMMovimentoConta.fdqryTB_MOVIMENTO_CONTA.Edit;
      DMMovimentoConta.fdqryTB_MOVIMENTO_CONTAMOV_STATUS.AsString := 'C';
      if (DMMovimentoConta.fdqryTB_MOVIMENTO_CONTA.State in [dsEdit, dsInsert]) then
        DMMovimentoConta.fdqryTB_MOVIMENTO_CONTA.Post;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMMovimentoConta.fdqryTB_MOVIMENTO_CONTA;
      UClassAuditoria.AuditarQuery('TB_MOVIMENTO_CAIXA', 'MOVIMENTO DE CAIXA', vAuditoriaID, vAuditoriaDesricao, Acao, getNow, QryAnterior, QryNovo, TFDTransaction(DMMovimentoConta.fdqryTB_MOVIMENTO_CONTA.Transaction), TGlobal.GetInstance.UsuId);
    end;
    if (DMMovimentoConta.fdtrnsMovimentoConta.Active) then
      DMMovimentoConta.fdtrnsMovimentoConta.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMMovimentoConta.fdqryTB_MOVIMENTO_CONTA.State in [dsEdit]) then
      DMMovimentoConta.fdqryTB_MOVIMENTO_CONTA.Cancel;
    if (DMMovimentoConta.fdtrnsMovimentoConta.Active) then
      DMMovimentoConta.fdtrnsMovimentoConta.Rollback;
  end;
  DMMovimentoConta.fdqryTB_MOVIMENTO_CONTA.Close;
end;

//Query do filtro
procedure AbrirQueryFiltro(pStatus, pCodigo, pContaDebito, pContaCredito: string; pDtInicialEmissao, pDtFinalEmissao, pDtInicialAgendamento, pDtFinalAgendamento, pDtInicialCompensado, pDtFinalCompensado: TDate);
var
  SqlPadrao: String;
begin
  DMMovimentoConta.fdqryLISTA_MOVIMENTO_CONTA.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMMovimentoConta.fdqryLISTA_MOVIMENTO_CONTA);
  DMMovimentoConta.fdqryLISTA_MOVIMENTO_CONTA.SQL.Clear;
  DMMovimentoConta.fdqryLISTA_MOVIMENTO_CONTA.SQL.Add(SqlPadrao);
  DMMovimentoConta.fdqryLISTA_MOVIMENTO_CONTA.SQL.Add(' where                                                                                                     ');
  DMMovimentoConta.fdqryLISTA_MOVIMENTO_CONTA.SQL.Add('    (                                                                                                      ');
  DMMovimentoConta.fdqryLISTA_MOVIMENTO_CONTA.SQL.Add('      (tb_movimento_conta.mov_empresa = :mov_empresa) ');

 if (pStatus <> EmptyStr) then
   DMMovimentoConta.fdqryLISTA_MOVIMENTO_CONTA.SQL.Add(' and (tb_movimento_conta.mov_status = ' + QuotedStr(pStatus) + ' )');

 if (pCodigo <> EmptyStr) then
   DMMovimentoConta.fdqryLISTA_MOVIMENTO_CONTA.SQL.Add(' and (tb_movimento_conta.mov_id = ' + pCodigo + ' )');

 if (pContaDebito <> EmptyStr) then
   DMMovimentoConta.fdqryLISTA_MOVIMENTO_CONTA.SQL.Add(' and (tb_movimento_conta.mov_conta_debito = ' + pContaDebito + ' )');

 if (pContaCredito <> EmptyStr) then
   DMMovimentoConta.fdqryLISTA_MOVIMENTO_CONTA.SQL.Add(' and (tb_movimento_conta.mov_conta_credito = ' + pContaCredito + ' )');

 if ((pDtInicialEmissao  > 0) and (pDtFinalEmissao >= pDtInicialEmissao)) then
   DMMovimentoConta.fdqryLISTA_MOVIMENTO_CONTA.SQL.Add(' and (tb_movimento_conta.mov_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDtInicialEmissao) + ' and ' + TGlobal.GetInstance.DataSQL(pDtFinalEmissao) + ')' );

 if ((pDtInicialAgendamento  > 0) and (pDtFinalAgendamento >= pDtInicialAgendamento)) then
   DMMovimentoConta.fdqryLISTA_MOVIMENTO_CONTA.SQL.Add(' and (tb_movimento_conta.mov_dt_agendado between ' + TGlobal.GetInstance.DataSQL(pDtInicialAgendamento) + ' and ' + TGlobal.GetInstance.DataSQL(pDtFinalAgendamento) + ')' );

 if ((pDtInicialCompensado  > 0) and (pDtFinalCompensado >= pDtInicialCompensado)) then
   DMMovimentoConta.fdqryLISTA_MOVIMENTO_CONTA.SQL.Add(' and (tb_movimento_conta.mov_dt_compensado between ' + TGlobal.GetInstance.DataSQL(pDtInicialCompensado) + ' and ' + TGlobal.GetInstance.DataSQL(pDtFinalCompensado) + ')' );

  DMMovimentoConta.fdqryLISTA_MOVIMENTO_CONTA.SQL.Add('    )                                                                                                      ');
  DMMovimentoConta.fdqryLISTA_MOVIMENTO_CONTA.SQL.Add(' order by tb_movimento_conta.mov_id desc');
  DMMovimentoConta.fdqryLISTA_MOVIMENTO_CONTA.ParamByName('mov_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMMovimentoConta.fdqryLISTA_MOVIMENTO_CONTA.Open();
end;

function IncluirMovimentacaoConta(pCaixaMov: TMovimentoConta; pTransacao: TFDTransaction): integer;
var
  Query: TFDQuery;
  vIdMov: integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' insert into TB_MOVIMENTO_CONTA (MOV_EMPRESA,             ');
    Query.SQL.Add('                                 MOV_ID,                  ');
    Query.SQL.Add('                                 MOV_CONTA_DEBITO,        ');
    Query.SQL.Add('                                 MOV_CONTA_CREDITO,       ');
    Query.SQL.Add('                                 MOV_DT_EMISSAO,          ');
    Query.SQL.Add('                                 MOV_VALOR,               ');
    Query.SQL.Add('                                 MOV_COMPENSADO,          ');
    Query.SQL.Add('                                 MOV_DT_COMPENSADO,       ');
    Query.SQL.Add('                                 MOV_DT_AGENDADO,         ');
    Query.SQL.Add('                                 MOV_USUARIO,             ');
    Query.SQL.Add('                                 MOV_DT_LANCAMENTO,       ');
    Query.SQL.Add('                                 MOV_HISTORICO,           ');
    Query.SQL.Add('                                 MOV_OBSERVACAO,          ');
    Query.SQL.Add('                                 MOV_STATUS,              ');
    Query.SQL.Add('                                 MOV_ORIGEM,              ');
    Query.SQL.Add('                                 MOV_ID_ORIGEM )          ');
    Query.SQL.Add('                        values (:MOV_EMPRESA,             ');
    Query.SQL.Add('                                :MOV_ID,                  ');
    Query.SQL.Add('                                :MOV_CONTA_DEBITO,        ');
    Query.SQL.Add('                                :MOV_CONTA_CREDITO,       ');
    Query.SQL.Add('                                :MOV_DT_EMISSAO,          ');
    Query.SQL.Add('                                :MOV_VALOR,               ');
    Query.SQL.Add('                                :MOV_COMPENSADO,          ');
    Query.SQL.Add('                                :MOV_DT_COMPENSADO,       ');
    Query.SQL.Add('                                :MOV_DT_AGENDADO,         ');
    Query.SQL.Add('                                :MOV_USUARIO,             ');
    Query.SQL.Add('                                :MOV_DT_LANCAMENTO,       ');
    Query.SQL.Add('                                :MOV_HISTORICO,           ');
    Query.SQL.Add('                                :MOV_OBSERVACAO,          ');
    Query.SQL.Add('                                :MOV_STATUS,              ');
    Query.SQL.Add('                                :MOV_ORIGEM,              ');
    Query.SQL.Add('                                :MOV_ID_ORIGEM )          ');

    // Prencher Parametros
    vIdMov := TGlobal.GetInstance.proximoID('TB_MOVIMENTO_CONTA');
    Query.ParamByName('MOV_EMPRESA').AsInteger         := TGlobal.GetInstance.EmpId;
    Query.ParamByName('MOV_ID').AsInteger              := vIdMov;
    Query.ParamByName('MOV_CONTA_DEBITO').AsInteger    := pCaixaMov.MovContaDebito;
    Query.ParamByName('MOV_CONTA_CREDITO').AsInteger   := pCaixaMov.MovContaCredito;
    Query.ParamByName('MOV_DT_EMISSAO').AsDate         := pCaixaMov.MovDtEmissao;
    Query.ParamByName('MOV_VALOR').AsCurrency          := pCaixaMov.MovValor;
    Query.ParamByName('MOV_COMPENSADO').AsString       := pCaixaMov.MovCompensado;
    Query.ParamByName('MOV_DT_COMPENSADO').AsDate      := pCaixaMov.MovDtCompensado;
    Query.ParamByName('MOV_DT_AGENDADO').AsDate        := pCaixaMov.MovDtAgendado;
    Query.ParamByName('MOV_USUARIO').AsInteger         := pCaixaMov.MovUsuario;
    Query.ParamByName('MOV_DT_LANCAMENTO').AsDateTime  := pCaixaMov.MovDtLancamento;
    Query.ParamByName('MOV_HISTORICO').AsString        := pCaixaMov.MovHistorico;
    Query.ParamByName('MOV_STATUS').AsString           := pCaixaMov.MovStatus;
    Query.ParamByName('MOV_ORIGEM').AsString           := pCaixaMov.MovOrigem;

    if (pCaixaMov.MovIdOrigem > 0 ) then
      Query.ParamByName('MOV_ID_ORIGEM').AsInteger     := pCaixaMov.MovIdOrigem
    else
      Query.ParamByName('MOV_ID_ORIGEM').IsNull;

    if (pCaixaMov.MovObservacao <> EmptyStr ) then
      Query.ParamByName('MOV_OBSERVACAO').AsString     := pCaixaMov.MovObservacao
    else
      Query.ParamByName('MOV_OBSERVACAO').IsNull;

    Query.ExecSQL;
    Query.Close;

    Result := vIdMov;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AtualizarMovimentacaoConta(pCaixaMov: TMovimentoConta; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update or insert into TB_MOVIMENTO_CONTA (MOV_EMPRESA,   ');
    Query.SQL.Add('                                 MOV_CONTA_DEBITO,        ');
    Query.SQL.Add('                                 MOV_CONTA_CREDITO,       ');
    Query.SQL.Add('                                 MOV_DT_EMISSAO,          ');
    Query.SQL.Add('                                 MOV_VALOR,               ');
    Query.SQL.Add('                                 MOV_COMPENSADO,          ');
    Query.SQL.Add('                                 MOV_DT_COMPENSADO,       ');
    Query.SQL.Add('                                 MOV_DT_AGENDADO,         ');
    Query.SQL.Add('                                 MOV_USUARIO,             ');
    Query.SQL.Add('                                 MOV_DT_LANCAMENTO,       ');
    Query.SQL.Add('                                 MOV_HISTORICO,           ');
    Query.SQL.Add('                                 MOV_OBSERVACAO,          ');
    Query.SQL.Add('                                 MOV_STATUS,              ');
    Query.SQL.Add('                                 MOV_ORIGEM,              ');
    Query.SQL.Add('                                 MOV_ID_ORIGEM )          ');
    Query.SQL.Add('                        values (:MOV_EMPRESA,             ');
    Query.SQL.Add('                                :MOV_CONTA_DEBITO,        ');
    Query.SQL.Add('                                :MOV_CONTA_CREDITO,       ');
    Query.SQL.Add('                                :MOV_DT_EMISSAO,          ');
    Query.SQL.Add('                                :MOV_VALOR,               ');
    Query.SQL.Add('                                :MOV_COMPENSADO,          ');
    Query.SQL.Add('                                :MOV_DT_COMPENSADO,       ');
    Query.SQL.Add('                                :MOV_DT_AGENDADO,         ');
    Query.SQL.Add('                                :MOV_USUARIO,             ');
    Query.SQL.Add('                                :MOV_DT_LANCAMENTO,       ');
    Query.SQL.Add('                                :MOV_HISTORICO,           ');
    Query.SQL.Add('                                :MOV_OBSERVACAO,          ');
    Query.SQL.Add('                                :MOV_STATUS,              ');
    Query.SQL.Add('                                :MOV_ORIGEM,              ');
    Query.SQL.Add('                                :MOV_ID_ORIGEM )          ');
    Query.SQL.Add(' matching (MOV_EMPRESA, MOV_ORIGEM, MOV_ID_ORIGEM) ');

    // Prencher Parametros
    Query.ParamByName('MOV_EMPRESA').AsInteger         := TGlobal.GetInstance.EmpId;
    Query.ParamByName('MOV_CONTA_DEBITO').AsInteger    := pCaixaMov.MovContaDebito;
    Query.ParamByName('MOV_CONTA_CREDITO').AsInteger   := pCaixaMov.MovContaCredito;
    Query.ParamByName('MOV_DT_EMISSAO').AsDate         := pCaixaMov.MovDtEmissao;
    Query.ParamByName('MOV_VALOR').AsCurrency          := pCaixaMov.MovValor;
    Query.ParamByName('MOV_COMPENSADO').AsString       := pCaixaMov.MovCompensado;
    Query.ParamByName('MOV_DT_COMPENSADO').AsDate      := pCaixaMov.MovDtCompensado;
    Query.ParamByName('MOV_DT_AGENDADO').AsDate        := pCaixaMov.MovDtAgendado;
    Query.ParamByName('MOV_USUARIO').AsInteger         := pCaixaMov.MovUsuario;
    Query.ParamByName('MOV_DT_LANCAMENTO').AsDateTime  := pCaixaMov.MovDtLancamento;
    Query.ParamByName('MOV_HISTORICO').AsString        := pCaixaMov.MovHistorico;
    Query.ParamByName('MOV_STATUS').AsString           := pCaixaMov.MovStatus;
    Query.ParamByName('MOV_ORIGEM').AsString           := pCaixaMov.MovOrigem;

    if (pCaixaMov.MovIdOrigem > 0 ) then
      Query.ParamByName('MOV_ID_ORIGEM').AsInteger     := pCaixaMov.MovIdOrigem
    else
      Query.ParamByName('MOV_ID_ORIGEM').IsNull;

    if (pCaixaMov.MovObservacao <> EmptyStr ) then
      Query.ParamByName('MOV_OBSERVACAO').AsString     := pCaixaMov.MovObservacao
    else
      Query.ParamByName('MOV_OBSERVACAO').IsNull;

    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure CancelarMovimentacaoConta(pOrigem: string; pIdOrigem: Integer; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_MOVIMENTO_CONTA set          ');
    Query.SQL.Add('    MOV_STATUS = :MOV_STATUS            ');
    Query.SQL.Add(' where (MOV_EMPRESA = :MOV_EMPRESA) and ');
    Query.SQL.Add('      (MOV_ORIGEM = :MOV_ORIGEM) and    ');
    Query.SQL.Add('      (MOV_ID_ORIGEM = :MOV_ID_ORIGEM)  ');
    // Prencher Parametros
    Query.ParamByName('MOV_STATUS').AsString     := 'C';
    Query.ParamByName('MOV_EMPRESA').AsInteger   := TGlobal.GetInstance.EmpId;
    Query.ParamByName('MOV_ORIGEM').AsString     := pOrigem;
    Query.ParamByName('MOV_ID_ORIGEM').AsInteger := pIdOrigem;
    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

procedure ExcluirMovimentacaoConta(pOrigem: string; pIdOrigem: Integer; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from TB_MOVIMENTO_CONTA         ');
    Query.SQL.Add(' where (MOV_EMPRESA = :MOV_EMPRESA) and ');
    Query.SQL.Add('      (MOV_ORIGEM = :MOV_ORIGEM) and    ');
    Query.SQL.Add('      (MOV_ID_ORIGEM = :MOV_ID_ORIGEM)  ');
    // Prencher Parametros
    Query.ParamByName('MOV_EMPRESA').AsInteger   := TGlobal.GetInstance.EmpId;
    Query.ParamByName('MOV_ORIGEM').AsString     := pOrigem;
    Query.ParamByName('MOV_ID_ORIGEM').AsInteger := pIdOrigem;
    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

function RetornarIdMovimentoConta(pOrigem: string; pIdOrigem: Integer; pTransacao: TFDTransaction): Integer;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(tb_movimento_conta.mov_id, 0) as mov_id           ');
    Query.SQL.Add('from tb_movimento_conta                                           ');
    Query.SQL.Add('where                                                             ');
    Query.SQL.Add('  (tb_movimento_conta.mov_empresa = :mov_empresa)                 ');
    Query.SQL.Add('  and (tb_movimento_conta.mov_origem = :mov_origem)               ');
    Query.SQL.Add('  and (tb_movimento_conta.mov_id_origem = :mov_id_origem)         ');
    Query.ParamByName('mov_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('mov_origem').AsString := pOrigem;
    Query.ParamByName('mov_id_origem').AsInteger := pIdOrigem;
    Query.Open;
    Result := Query.FieldByName('mov_id').AsInteger;
  finally
    FreeAndNil(Query);
  end;
end;


procedure AbrirQueryListaRealizado(pMovimento: Integer);
begin
  DMMovimentoConta.fdqryLISTA_MOV_CONTA_REALIZADO.Close;
  DMMovimentoConta.fdqryLISTA_MOV_CONTA_REALIZADO.ParamByName('movr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMMovimentoConta.fdqryLISTA_MOV_CONTA_REALIZADO.ParamByName('movr_movimento_conta').AsInteger := pMovimento;
  DMMovimentoConta.fdqryLISTA_MOV_CONTA_REALIZADO.Open();
end;

procedure FecharrQueryListaRealizado;
begin
  DMMovimentoConta.fdqryLISTA_MOV_CONTA_REALIZADO.Close;
end;
//
//procedure LancarMovimentoEstoqueDeposito(pAcao, pOrigem: string; pIDOrigem: Integer; pValor: Currency; pTransacao: TFDTransaction);
//// pAcao = E - ENTRADA, S - SAIDA, C - CANCELAR
//var
//  ObjMovConta: TMovimentoConta;
//begin
//  // Lançar Movimentação Cancelando movimentação
//  if (pAcao = 'C') then
//  begin
//    UClassMovimentoConta.CancelarMovimentacaoConta(pOrigem, pIDOrigem, pTransacao);
//  end
//  else
//  begin
//    ObjMovConta := TMovimentoConta.Create;
//    try
//      // Alimentar Objeto para passar por parametro
//      if (pAcao = 'S') then
//      begin
//        ObjMovConta.MovContaDebito   := TGlobal.GetInstance.EmpcContaCustoDep;
//        ObjMovConta.MovContaCredito  := TGlobal.GetInstance.EmpcContaEstDep;
//      end
//      else
//      if (pAcao = 'E') then
//      begin
//        ObjMovConta.MovContaDebito   := TGlobal.GetInstance.EmpcContaEstDep;
//        ObjMovConta.MovContaCredito  := TGlobal.GetInstance.EmpcContaCustoDep;
//      end;
//      ObjMovConta.MovStatus        := 'P';
//      ObjMovConta.MovDtEmissao     := getDate;
//      ObjMovConta.MovDtCompensado  := getDate;
//      ObjMovConta.MovDtAgendado    := getDate;
//      ObjMovConta.MovDtLancamento  := getNow;
//      ObjMovConta.MovValor         := pValor;
//      ObjMovConta.MovCompensado    := 'S';
//      ObjMovConta.MovUsuario       := TGlobal.GetInstance.UsuId;
//      ObjMovConta.MovHistorico     := 'MOVIMENTO DE ESTOQUE REF ' + pOrigem + ': ' + IntToStr(pIDOrigem);
//      ObjMovConta.MovObservacao    := EmptyStr;
//      ObjMovConta.MovOrigem        := pOrigem;
//      ObjMovConta.MovIdOrigem      := pIDOrigem;
//
//      // Lançar movimentação conta bancária
//      UClassMovimentoConta.IncluirMovimentacaoConta(ObjMovConta, pTransacao);
//    finally
//      FreeAndnil(ObjMovConta);
//    end;
//  end;
//
//end;


procedure AbrirQueryEstratoConta(pAbertura: TParametro);
begin
  DMMovimentoConta.fdqryEXTRATO_CONTA.Close;
  DMMovimentoConta.fdqryEXTRATO_CONTA.ParamByName('mov_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMMovimentoConta.fdqryEXTRATO_CONTA.ParamByName('mov_conta').AsInteger   := pAbertura.pInteger01;
  DMMovimentoConta.fdqryEXTRATO_CONTA.ParamByName('data_inicial').AsDate   := pAbertura.pData01;
  DMMovimentoConta.fdqryEXTRATO_CONTA.ParamByName('data_final').AsDate     := pAbertura.pData02;
  DMMovimentoConta.fdqryEXTRATO_CONTA.Open();
end;

procedure FecharQueryExtratoConta();
begin
  DMMovimentoConta.fdqryEXTRATO_CONTA.Close;
end;

procedure ImprimirExtratoPlanoContas(pConta: String; pDataInicial, pDataFinal: TDate);
begin
  DMMovimentoConta.frxEXTRATO_CONTAS.variables['vDescFiltros'] := QuotedStr('Conta: ' + pConta);
  DMMovimentoConta.frxEXTRATO_CONTAS.variables['vDescPeriodo'] := QuotedStr('Período: ' + DateToStr(pDataInicial) + ' até ' + DateToStr(pDataFinal));

  DMMovimentoConta.frxEXTRATO_CONTAS.variables['vNomeEmpresa'] := TGlobal.GetInstance.EmpFantasia   + sLineBreak +
                                                                TGlobal.GetInstance.EmpEndereco + ', ' +
                                                                TGlobal.GetInstance.EmpNumero   + sLineBreak +
                                                                TGlobal.GetInstance.CidNome     + ' - ' +
                                                                TGlobal.GetInstance.EstSigla    + ' - ' +
                                                                TGlobal.GetInstance.FormatarCampo('CEP', TGlobal.GetInstance.EmpCep) + sLineBreak +
                                                                TGlobal.GetInstance.FormataTelefone(TGlobal.GetInstance.EmpTelefone);
  DMMovimentoConta.frxEXTRATO_CONTAS.ShowReport();
end;

end.
