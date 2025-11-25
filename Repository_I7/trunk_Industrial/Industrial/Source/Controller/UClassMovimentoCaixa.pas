unit UClassMovimentoCaixa;

interface

uses UDMMovimentoCaixa, UClassGlobal, SysUtils, UDMBase, FireDAC.Comp.Client, DB, UClassAuditoria, Vcl.Controls,
  UClassMovContaRealizado, Vcl.Forms;

type
  TMovimentoCaixa = Class
  Protected
    FMovId             : Integer;
    FMovCaixa          : Integer;
    FMovDebitoCredito  : string;
    FMovDtEmissao      : TDate;
    FMovValor          : Currency;
    FMovCompensado     : string;
    FMovDtCompensado   : TDate;
    FMovDtAgendado     : TDate;
    FMovUsuario        : Integer;
    FMovDtLancamento   : TDateTime;
    FMovHistorico      : string;
    FMovObservacao     : string;
    FMovStatus         : string;
    FMovPlanoConta     : Integer;
    FMovOrigem         : string;
    FMovIdOrigem       : Integer;
    FMovCliente        : Integer;
    FMovFornecedor     : Integer;
    FMovEspecieMoeda   : string;

  Published
    property MovId             : Integer   read FMovId            write FMovId           ;
    property MovCaixa          : Integer   read FMovCaixa         write FMovCaixa        ;
    property MovDebitoCredito  : string    read FMovDebitoCredito write FMovDebitoCredito;
    property MovDtEmissao      : TDate     read FMovDtEmissao     write FMovDtEmissao    ;
    property MovValor          : Currency  read FMovValor         write FMovValor        ;
    property MovCompensado     : string    read FMovCompensado    write FMovCompensado   ;
    property MovDtCompensado   : TDate     read FMovDtCompensado  write FMovDtCompensado ;
    property MovDtAgendado     : TDate     read FMovDtAgendado    write FMovDtAgendado   ;
    property MovUsuario        : Integer   read FMovUsuario       write FMovUsuario      ;
    property MovDtLancamento   : TDateTime read FMovDtLancamento  write FMovDtLancamento ;
    property MovHistorico      : string    read FMovHistorico     write FMovHistorico    ;
    property MovObservacao     : string    read FMovObservacao    write FMovObservacao   ;
    property MovStatus         : string    read FMovStatus        write FMovStatus       ;
    property MovPlanoConta     : Integer   read FMovPlanoConta    write FMovPlanoConta   ;
    property MovOrigem         : string    read FMovOrigem        write FMovOrigem       ;
    property MovIdOrigem       : Integer   read FMovIdOrigem      write FMovIdOrigem     ;
    property MovCliente        : Integer   read FMovCliente       write FMovCliente      ;
    property MovFornecedor     : Integer   read FMovFornecedor    write FMovFornecedor   ;
    property MovEspecieMoeda   : string    read FMovEspecieMoeda  write FMovEspecieMoeda ;
  End;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure AbrirQueryFiltro(pStatus, pTipo, pCodigo, pPlano, pCaixa: string; pDtInicialEmissao, pDtFinalEmissao, pDtInicialAgendamento, pDtFinalAgendamento, pDtInicialCompensado, pDtFinalCompensado: TDate);
  procedure IncluirMovimentacaoCaixa(pCaixaMov: TMovimentoCaixa; pTransacao: TFDTransaction);
  procedure AtualizarMovimentacaoCaixa(pCaixaMov: TMovimentoCaixa; pTransacao: TFDTransaction);
  procedure CancelarMovimentacaoCaixa(pOrigem: string; pIdOrigem: Integer; pTransacao: TFDTransaction);
  procedure ExcluirMovimentacaoCaixa(pOrigem: string; pIdOrigem: Integer; pTransacao: TFDTransaction);
  procedure LancarMovimentacaoPlanoContas();
  procedure LancarMovContaRealizado();
  function RetornarIdMovimento(pOrigem: string; pIdOrigem: Integer; pTransacao: TFDTransaction): Integer;

  // Relatório
  procedure AbrirQueryRelSaldoContas(pDataBase: TDate; pSistema: string);
  procedure AbrirQueryRelSaldoContasDiario(pDataInicial, pDataFinal: TDate; pSaldoInicial: Currency; pSistema: string);

  var
    QryAnterior, QryNovo: TFDQuery;
    vHint: THintWindow;

implementation

uses UClassCaixa, UClassMovimentoConta;


procedure AbrirQueryLista;
begin
  DMMovimentoCaixa.fdqryLISTA_MOVIMENTO_CAIXA.Close;
  DMMovimentoCaixa.fdqryLISTA_MOVIMENTO_CAIXA.ParamByName('mov_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMMovimentoCaixa.fdqryLISTA_MOVIMENTO_CAIXA.ParamByName('mov_dt_emissao').AsDate := getDate;
  DMMovimentoCaixa.fdqryLISTA_MOVIMENTO_CAIXA.Open();
end;

procedure FecharQueryLista;
begin
  DMMovimentoCaixa.fdqryLISTA_MOVIMENTO_CAIXA.Close;
  if (DMMovimentoCaixa.fdtrnsMovimentoCaixa.Active) then
    DMMovimentoCaixa.fdtrnsMovimentoCaixa.Commit;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin

  DMMovimentoCaixa.fdqryLISTA_MOVIMENTO_CAIXA.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMMovimentoCaixa.fdqryLISTA_MOVIMENTO_CAIXA);
  DMMovimentoCaixa.fdqryLISTA_MOVIMENTO_CAIXA.SQL.Clear;
  DMMovimentoCaixa.fdqryLISTA_MOVIMENTO_CAIXA.SQL.Add(SqlPadrao);
  DMMovimentoCaixa.fdqryLISTA_MOVIMENTO_CAIXA.SQL.Add(' where ( tb_movimento_caixa.mov_empresa = '+IntToStr(TGlobal.GetInstance.EmpId)+' )');

  if (pValor <> EmptyStr) then
    DMMovimentoCaixa.fdqryLISTA_MOVIMENTO_CAIXA.SQL.Add(' and (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');

  DMMovimentoCaixa.fdqryLISTA_MOVIMENTO_CAIXA.SQL.Add(' order by tb_movimento_caixa.mov_id desc');
  DMMovimentoCaixa.fdqryLISTA_MOVIMENTO_CAIXA.Open();

end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
var
  vobjCaixa: TCaixa;
begin
  DMMovimentoCaixa.fdtrnsMovimentoCaixa.StartTransaction;
  DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXA.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXA.Insert;

    // 3 - Buscar o ultimo sequencial
    DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_MOVIMENTO_CAIXA');
    DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_DT_EMISSAO.AsDateTime := getDate;
    DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_DT_LANCAMENTO.AsDateTime := getNow;
    DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_VALOR.AsCurrency := 0;
    DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_USUARIO.AsInteger := TGlobal.GetInstance.UsuId;
    DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_STATUS.AsString := 'P';
    DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_DEBITO_CREDITO.AsString := 'D';
    DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_COMPENSADO.AsString := 'S';
    DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_DT_COMPENSADO.AsDateTime := getDate;
    DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_ORIGEM.AsString := 'MANUAL';
    DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_ESPECIE_MOEDA.AsString := 'DN';

    if (pAbertura.pString01 <> EmptyStr) then
      DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_ORIGEM.AsString := pAbertura.pString01;

    if (pAbertura.pInteger02 > 0) then
      DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_ID_ORIGEM.AsInteger := pAbertura.pInteger02;

    // Buscar Caxa Padrão
    if (TGlobal.GetInstance.EmpcCaixaPadrao > 0) then
      DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_CAIXA.AsInteger := TGlobal.GetInstance.EmpcCaixaPadrao;

    // Buscar Caixa vinculado a Usuario
    vobjCaixa := UClassCaixa.RetornaDadosCaixa(0, DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_USUARIO.AsInteger);
    try
      if (vobjCaixa.PCaxId > 0) then
        DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_CAIXA.AsInteger := vobjCaixa.PCaxId;
    finally
      FreeAndNil(vobjCaixa);
    end;
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMMovimentoCaixa.fdtrnsMovimentoCaixa;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXA.SQL.Text;
    QryAnterior.ParamByName('mov_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('mov_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

    // 2 - Colocar o dataset em modo de edição
    DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXA.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXA.Close;
  DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXA.ParamByName('mov_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXA.ParamByName('mov_id').AsInteger := pAbertura.pInteger01;
  DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXA.Open;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vAuditoriaID, vAuditoriaDesricao: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vAuditoriaID := DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_ID.AsString;
    vAuditoriaDesricao := DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_HISTORICO.AsString;
    if (Acao = 'V') then
    begin
      if (DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXA.State in [dsEdit, dsInsert]) then
        DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXA.Post;
    end
    else
    if (Acao = 'I') or (Acao = 'A') then
    begin

      if (Acao = 'I') and not(DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_DT_AGENDADO.AsDateTime > 0) then
        DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_DT_AGENDADO.AsDateTime := DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_DT_COMPENSADO.AsDateTime;

      if (DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXA.State in [dsEdit, dsInsert]) then
        DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXA.Post;

      if (DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_STATUS.AsString = 'P') and (DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_ORIGEM.AsString = 'MANUAL') then
      begin
        // Lançar Movimentação do Plano Contas
        UClassMovimentoCaixa.LancarMovimentacaoPlanoContas();
      end;
    end
    else
    if (Acao = 'E') then
    begin
       // Excluir
       UClassMovContaRealizado.ExcluirMovContaRealizado('MOV.CAIXA', DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_ID.AsInteger, DMMovimentoCaixa.fdtrnsMovimentoCaixa);
       UClassMovimentoConta.ExcluirMovimentacaoConta('MOV.CAIXA', DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_ID.AsInteger, DMMovimentoCaixa.fdtrnsMovimentoCaixa);
      DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXA.Delete;
    end
    else
    if (Acao = 'C') then
    begin
      // Coloca Query em Edição e muda Status para CANCELADO
      // Cancelar
      UClassMovContaRealizado.ExcluirMovContaRealizado('MOV.CAIXA', DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_ID.AsInteger, DMMovimentoCaixa.fdtrnsMovimentoCaixa);
      UClassMovimentoConta.CancelarMovimentacaoConta('MOV.CAIXA', DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_ID.AsInteger, DMMovimentoCaixa.fdtrnsMovimentoCaixa);
      DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXA.Edit;
      DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_STATUS.AsString := 'C';
      if (DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXA.State in [dsEdit, dsInsert]) then
        DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXA.Post;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXA;
      UClassAuditoria.AuditarQuery('TB_MOVIMENTO_CAIXA', 'MOVIMENTO DE CAIXA', vAuditoriaID, vAuditoriaDesricao, Acao, getNow, QryAnterior, QryNovo, DMMovimentoCaixa.fdtrnsMovimentoCaixa, TGlobal.GetInstance.UsuId);
    end;
    if (DMMovimentoCaixa.fdtrnsMovimentoCaixa.Active) then
      DMMovimentoCaixa.fdtrnsMovimentoCaixa.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXA.State in [dsEdit]) then
      DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXA.Cancel;
    if (DMMovimentoCaixa.fdtrnsMovimentoCaixa.Active) then
      DMMovimentoCaixa.fdtrnsMovimentoCaixa.Rollback;
  end;
  DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXA.Close;
end;

//Query do filtro
procedure AbrirQueryFiltro(pStatus, pTipo, pCodigo, pPlano, pCaixa: string; pDtInicialEmissao, pDtFinalEmissao, pDtInicialAgendamento, pDtFinalAgendamento, pDtInicialCompensado, pDtFinalCompensado: TDate);
var
  SqlPadrao: String;
begin

  DMMovimentoCaixa.fdqryLISTA_MOVIMENTO_CAIXA.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMMovimentoCaixa.fdqryLISTA_MOVIMENTO_CAIXA);
  DMMovimentoCaixa.fdqryLISTA_MOVIMENTO_CAIXA.SQL.Clear;
  DMMovimentoCaixa.fdqryLISTA_MOVIMENTO_CAIXA.SQL.Add(SqlPadrao);
  DMMovimentoCaixa.fdqryLISTA_MOVIMENTO_CAIXA.SQL.Add(' where                                                                                                     ');
  DMMovimentoCaixa.fdqryLISTA_MOVIMENTO_CAIXA.SQL.Add('    (                                                                                                      ');
  DMMovimentoCaixa.fdqryLISTA_MOVIMENTO_CAIXA.SQL.Add('      (tb_movimento_caixa.mov_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) +                       ') ');

 if (pStatus <> EmptyStr) then
   DMMovimentoCaixa.fdqryLISTA_MOVIMENTO_CAIXA.SQL.Add(' and (tb_movimento_caixa.mov_status = ' + QuotedStr(pStatus) + ' )');

 if (pTipo <> EmptyStr) then
   DMMovimentoCaixa.fdqryLISTA_MOVIMENTO_CAIXA.SQL.Add(' and (tb_movimento_caixa.mov_debito_credito = ' + QuotedStr(pTipo) + ' )');

 if (pCodigo <> EmptyStr) then
   DMMovimentoCaixa.fdqryLISTA_MOVIMENTO_CAIXA.SQL.Add(' and (tb_movimento_caixa.mov_id = ' + pCodigo + ' )');

 if (pPlano <> EmptyStr) then
   DMMovimentoCaixa.fdqryLISTA_MOVIMENTO_CAIXA.SQL.Add(' and (tb_movimento_caixa.mov_plano_conta = ' + pPlano + ' )');

 if (pCaixa <> EmptyStr) then
   DMMovimentoCaixa.fdqryLISTA_MOVIMENTO_CAIXA.SQL.Add(' and (tb_movimento_caixa.mov_caixa = ' + pCaixa + ' )');

 if ((pDtInicialEmissao  > 0) and (pDtFinalEmissao >= pDtInicialEmissao)) then
   DMMovimentoCaixa.fdqryLISTA_MOVIMENTO_CAIXA.SQL.Add(' and (tb_movimento_caixa.mov_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDtInicialEmissao) + ' and ' + TGlobal.GetInstance.DataSQL(pDtFinalEmissao) + ')' );

 if ((pDtInicialAgendamento  > 0) and (pDtFinalAgendamento >= pDtInicialAgendamento)) then
   DMMovimentoCaixa.fdqryLISTA_MOVIMENTO_CAIXA.SQL.Add(' and (tb_movimento_caixa.mov_dt_agendado between ' + TGlobal.GetInstance.DataSQL(pDtInicialAgendamento) + ' and ' + TGlobal.GetInstance.DataSQL(pDtFinalAgendamento) + ')' );

 if ((pDtInicialCompensado  > 0) and (pDtFinalCompensado >= pDtInicialCompensado)) then
   DMMovimentoCaixa.fdqryLISTA_MOVIMENTO_CAIXA.SQL.Add(' and (tb_movimento_caixa.mov_dt_compensado between ' + TGlobal.GetInstance.DataSQL(pDtInicialCompensado) + ' and ' + TGlobal.GetInstance.DataSQL(pDtFinalCompensado) + ')' );

  DMMovimentoCaixa.fdqryLISTA_MOVIMENTO_CAIXA.SQL.Add('    )                                                                                                      ');
  DMMovimentoCaixa.fdqryLISTA_MOVIMENTO_CAIXA.SQL.Add(' order by tb_movimento_caixa.mov_id desc');
  DMMovimentoCaixa.fdqryLISTA_MOVIMENTO_CAIXA.Open();
end;

procedure IncluirMovimentacaoCaixa(pCaixaMov: TMovimentoCaixa; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' insert into TB_MOVIMENTO_CAIXA (MOV_EMPRESA,             ');
    Query.SQL.Add('                                 MOV_ID,                  ');
    Query.SQL.Add('                                 MOV_CAIXA,               ');
    Query.SQL.Add('                                 MOV_DEBITO_CREDITO,      ');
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
    Query.SQL.Add('                                 MOV_PLANO_CONTA,         ');
    Query.SQL.Add('                                 MOV_ORIGEM,              ');
    Query.SQL.Add('                                 MOV_ID_ORIGEM,           ');
    Query.SQL.Add('                                 MOV_CLIENTE,             ');
    Query.SQL.Add('                                 MOV_FORNECEDOR,          ');
    Query.SQL.Add('                                 MOV_ESPECIE_MOEDA)       ');
    Query.SQL.Add('                        values (:MOV_EMPRESA,             ');
    Query.SQL.Add('                                :MOV_ID,                  ');
    Query.SQL.Add('                                :MOV_CAIXA,               ');
    Query.SQL.Add('                                :MOV_DEBITO_CREDITO,      ');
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
    Query.SQL.Add('                                :MOV_PLANO_CONTA,         ');
    Query.SQL.Add('                                :MOV_ORIGEM,              ');
    Query.SQL.Add('                                :MOV_ID_ORIGEM,           ');
    Query.SQL.Add('                                :MOV_CLIENTE,             ');
    Query.SQL.Add('                                :MOV_FORNECEDOR,          ');
    Query.SQL.Add('                                :MOV_ESPECIE_MOEDA)       ');

    // Prencher Parametros
    Query.ParamByName('MOV_EMPRESA').AsInteger         := TGlobal.GetInstance.EmpId;
    Query.ParamByName('MOV_ID').AsInteger              := TGlobal.GetInstance.proximoID('TB_MOVIMENTO_CAIXA');
    Query.ParamByName('MOV_CAIXA').AsInteger           := pCaixaMov.MovCaixa;
    Query.ParamByName('MOV_DEBITO_CREDITO').AsString   := pCaixaMov.MovDebitoCredito;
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
    Query.ParamByName('MOV_ESPECIE_MOEDA').AsString    := pCaixaMov.MovEspecieMoeda;

    if (pCaixaMov.MovIdOrigem > 0 ) then
      Query.ParamByName('MOV_ID_ORIGEM').AsInteger     := pCaixaMov.MovIdOrigem
    else
      Query.ParamByName('MOV_ID_ORIGEM').IsNull;

    if (pCaixaMov.MovCliente > 0 ) then
      Query.ParamByName('MOV_CLIENTE').AsInteger       := pCaixaMov.MovCliente
    else
      Query.ParamByName('MOV_CLIENTE').IsNull;

    if (pCaixaMov.MovFornecedor > 0) then
      Query.ParamByName('MOV_FORNECEDOR').AsInteger    := pCaixaMov.MovFornecedor
    else
      Query.ParamByName('MOV_FORNECEDOR').IsNull;

    if (pCaixaMov.MovObservacao <> EmptyStr ) then
      Query.ParamByName('MOV_OBSERVACAO').AsString     := pCaixaMov.MovObservacao
    else
      Query.ParamByName('MOV_OBSERVACAO').IsNull;

    if (pCaixaMov.MovPlanoConta > 0 ) then
      Query.ParamByName('MOV_PLANO_CONTA').AsInteger     := pCaixaMov.MovPlanoConta
    else
      Query.ParamByName('MOV_PLANO_CONTA').IsNull;

    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AtualizarMovimentacaoCaixa(pCaixaMov: TMovimentoCaixa; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' update TB_MOVIMENTO_CAIXA                         ');
    Query.SQL.Add(' set MOV_CAIXA = :MOV_CAIXA,                       ');
    Query.SQL.Add('     MOV_DEBITO_CREDITO = :MOV_DEBITO_CREDITO,     ');
    Query.SQL.Add('     MOV_DT_EMISSAO = :MOV_DT_EMISSAO,             ');
    Query.SQL.Add('     MOV_VALOR = :MOV_VALOR,                       ');
    Query.SQL.Add('     MOV_COMPENSADO = :MOV_COMPENSADO,             ');
    Query.SQL.Add('     MOV_DT_COMPENSADO = :MOV_DT_COMPENSADO,       ');
    Query.SQL.Add('     MOV_DT_AGENDADO = :MOV_DT_AGENDADO,           ');
    Query.SQL.Add('     MOV_USUARIO = :MOV_USUARIO,                   ');
    Query.SQL.Add('     MOV_DT_LANCAMENTO = :MOV_DT_LANCAMENTO,       ');
    Query.SQL.Add('     MOV_HISTORICO = :MOV_HISTORICO,               ');
    Query.SQL.Add('     MOV_OBSERVACAO = :MOV_OBSERVACAO,             ');
    Query.SQL.Add('     MOV_STATUS = :MOV_STATUS,                     ');
    Query.SQL.Add('     MOV_PLANO_CONTA = :MOV_PLANO_CONTA,           ');
    Query.SQL.Add('     MOV_ORIGEM = :MOV_ORIGEM,                     ');
    Query.SQL.Add('     MOV_ID_ORIGEM = :MOV_ID_ORIGEM,               ');
    Query.SQL.Add('     MOV_CLIENTE = :MOV_CLIENTE,                   ');
    Query.SQL.Add('     MOV_FORNECEDOR = :MOV_FORNECEDOR,             ');
    Query.SQL.Add('     MOV_ESPECIE_MOEDA = :MOV_ESPECIE_MOEDA,       ');
    Query.SQL.Add('     MOV_FECHAMENTO = :MOV_FECHAMENTO,             ');
    Query.SQL.Add('     MOV_CONTA_CAIXA = :MOV_CONTA_CAIXA            ');
    Query.SQL.Add(' where (MOV_EMPRESA = :MOV_EMPRESA) and            ');
    Query.SQL.Add('       (MOV_ID = :MOV_ID)                          ');


    // Prencher Parametros
    Query.ParamByName('MOV_EMPRESA').AsInteger         := TGlobal.GetInstance.EmpId;
    Query.ParamByName('MOV_ID').AsInteger              := pCaixaMov.MovId;
    Query.ParamByName('MOV_CAIXA').AsInteger           := pCaixaMov.MovCaixa;
    Query.ParamByName('MOV_DEBITO_CREDITO').AsString   := pCaixaMov.MovDebitoCredito;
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
    Query.ParamByName('MOV_ESPECIE_MOEDA').AsString    := pCaixaMov.MovEspecieMoeda;

    if (pCaixaMov.MovIdOrigem > 0 ) then
      Query.ParamByName('MOV_ID_ORIGEM').AsInteger     := pCaixaMov.MovIdOrigem
    else
      Query.ParamByName('MOV_ID_ORIGEM').IsNull;

    if (pCaixaMov.MovCliente > 0 ) then
      Query.ParamByName('MOV_CLIENTE').AsInteger       := pCaixaMov.MovCliente
    else
      Query.ParamByName('MOV_CLIENTE').IsNull;

    if (pCaixaMov.MovFornecedor > 0) then
      Query.ParamByName('MOV_FORNECEDOR').AsInteger    := pCaixaMov.MovFornecedor
    else
      Query.ParamByName('MOV_FORNECEDOR').IsNull;

    if (pCaixaMov.MovObservacao <> EmptyStr ) then
      Query.ParamByName('MOV_OBSERVACAO').AsString     := pCaixaMov.MovObservacao
    else
      Query.ParamByName('MOV_OBSERVACAO').IsNull;

    if (pCaixaMov.MovPlanoConta > 0 ) then
      Query.ParamByName('MOV_PLANO_CONTA').AsInteger     := pCaixaMov.MovPlanoConta
    else
      Query.ParamByName('MOV_PLANO_CONTA').IsNull;

    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure CancelarMovimentacaoCaixa(pOrigem: string; pIdOrigem: Integer; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_MOVIMENTO_CAIXA set          ');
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

procedure ExcluirMovimentacaoCaixa(pOrigem: string; pIdOrigem: Integer; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from TB_MOVIMENTO_CAIXA         ');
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

// Movimentar Plano de Contas
procedure LancarMovimentacaoPlanoContas();
var
  ObjMovConta : TMovimentoConta;
  vDescMoeda: string;
begin
  if not(DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_CONTA_CAIXA.AsInteger > 0)
     or not(DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_PLANO_CONTA.AsInteger > 0) then
    Exit;
  ObjMovConta := TMovimentoConta.Create;
  try
    // Alimentar Objeto para passar por parametro
    if (DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_DEBITO_CREDITO.AsString = 'C') then
    begin
      ObjMovConta.MovContaDebito   := DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_CONTA_CAIXA.AsInteger;
      ObjMovConta.MovContaCredito  := DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_PLANO_CONTA.AsInteger;
    end
    else
    if (DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_DEBITO_CREDITO.AsString = 'D') then
    begin
      ObjMovConta.MovContaDebito   := DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_PLANO_CONTA.AsInteger;
      ObjMovConta.MovContaCredito  := DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_CONTA_CAIXA.AsInteger;
    end;

    ObjMovConta.MovStatus        := 'P';
    ObjMovConta.MovDtEmissao     := DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_DT_COMPENSADO.AsDateTime;
    ObjMovConta.MovDtCompensado  := DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_DT_COMPENSADO.AsDateTime;
    ObjMovConta.MovDtAgendado    := DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_DT_COMPENSADO.AsDateTime;
    ObjMovConta.MovDtLancamento  := getNow;
    ObjMovConta.MovValor         := DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_VALOR.AsCurrency;
    ObjMovConta.MovCompensado    := 'S';
    ObjMovConta.MovUsuario       := TGlobal.GetInstance.UsuId;
    ObjMovConta.MovHistorico     := 'MOVIMENTO DE CAIXA NR.: ' + DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_ID.AsString + ' CAIXA: ' + DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_CAIXA.AsString;
    ObjMovConta.MovObservacao    := EmptyStr;
    ObjMovConta.MovOrigem        := 'MOV.CAIXA';
    ObjMovConta.MovIdOrigem      := DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_ID.AsInteger;

    ObjMovConta.MovId := UClassMovimentoConta.RetornarIdMovimentoConta('MOV.CAIXA', DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_ID.AsInteger, DMMovimentoCaixa.fdtrnsMovimentoCaixa);

    if (ObjMovConta.MovId > 0) then
      UClassMovimentoConta.AtualizarMovimentacaoConta(ObjMovConta, DMMovimentoCaixa.fdtrnsMovimentoCaixa)
    else
      UClassMovimentoConta.IncluirMovimentacaoConta(ObjMovConta, DMMovimentoCaixa.fdtrnsMovimentoCaixa);

    UClassMovimentoCaixa.LancarMovContaRealizado();
  finally
    FreeAndnil(ObjMovConta);
  end;
end;

procedure LancarMovContaRealizado();
var
  vMovContaRealizado: TMovContaRealizado;
begin
  UClassMovContaRealizado.ExcluirMovContaRealizado('MOV.CAIXA', DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_ID.AsInteger, DMMovimentoCaixa.fdtrnsMovimentoCaixa);

  vMovContaRealizado := TMovContaRealizado.Create;
  try
    vMovContaRealizado.MovrMovimentoConta := UClassMovimentoConta.RetornarIdMovimentoConta('MOV.CAIXA', DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_ID.AsInteger, DMMovimentoCaixa.fdtrnsMovimentoCaixa);;
    vMovContaRealizado.MovrDtEmissao      := DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_DT_COMPENSADO.AsDateTime;
    vMovContaRealizado.MovrPlanoContas    := DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_PLANO_CONTA.AsInteger;
    vMovContaRealizado.MovrValor          := DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_VALOR.AsCurrency;
    vMovContaRealizado.MovrUsuario        := TGlobal.GetInstance.UsuId;
    vMovContaRealizado.MovrDtLancamento   := getNow;
    vMovContaRealizado.MovrOrigem         := 'MOV.CAIXA';
    vMovContaRealizado.MovrIdOrigem       := DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_ID.AsInteger;
    vMovContaRealizado.MovrDocOrigem      := 'MOV.CAIXA';
    vMovContaRealizado.MovrDocIdOrigem    := DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_ID.AsInteger;

    if (DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_DEBITO_CREDITO.AsString = 'D') then
      vMovContaRealizado.MovrTipo := 'D'
    else
    if (DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_DEBITO_CREDITO.AsString = 'C') then
      vMovContaRealizado.MovrTipo := 'R';

    UClassMovContaRealizado.IncluirMovimentacaoContaRealizado(vMovContaRealizado, DMMovimentoCaixa.fdtrnsMovimentoCaixa);
  finally
    FreeAndNil(vMovContaRealizado);
  end;
end;

function RetornarIdMovimento(pOrigem: string; pIdOrigem: Integer; pTransacao: TFDTransaction): Integer;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBase.fdtrnsBase;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                    ');
    Query.SQL.Add('     tb_movimento_caixa.mov_id                             ');
    Query.SQL.Add(' from tb_movimento_caixa                                   ');
    Query.SQL.Add(' where                                                     ');
    Query.SQL.Add('    (                                                      ');
    Query.SQL.Add('       (tb_movimento_caixa.mov_empresa = :mov_empresa)     ');
    Query.SQL.Add('    and                                                    ');
    Query.SQL.Add('       (tb_movimento_caixa.mov_origem = :mov_origem)       ');
    Query.SQL.Add('    and                                                    ');
    Query.SQL.Add('       (tb_movimento_caixa.mov_id_origem = :mov_id_origem) ');
    Query.SQL.Add('    )                                                      ');

    Query.ParamByName('mov_empresa').AsInteger       := TGlobal.GetInstance.EmpId;
    Query.ParamByName('mov_origem').AsString         := pOrigem;
    Query.ParamByName('mov_id_origem').AsInteger     := pIdOrigem;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      Result := Query.FieldByName('mov_id').AsInteger
    end
    else
      Result := 0;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AbrirQueryRelSaldoContas(pDataBase: TDate; pSistema: string);
begin
  //Movimentação caixa
  DMMovimentoCaixa.fdqryREL_MOV_CAIXA.Close;
  DMMovimentoCaixa.fdqryREL_MOV_CAIXA.SQL.Clear;
  DMMovimentoCaixa.fdqryREL_MOV_CAIXA.SQL.Add(' select                                                      ');
  DMMovimentoCaixa.fdqryREL_MOV_CAIXA.SQL.Add('     tb_movimento_caixa.mov_empresa,                         ');
  DMMovimentoCaixa.fdqryREL_MOV_CAIXA.SQL.Add('     tb_movimento_caixa.mov_caixa,                           ');
  DMMovimentoCaixa.fdqryREL_MOV_CAIXA.SQL.Add('     tb_caixa.cax_descricao,                                 ');
  DMMovimentoCaixa.fdqryREL_MOV_CAIXA.SQL.Add('     ((select sp_saldo_previsao_caixa.valor_saldo from sp_saldo_previsao_caixa(:mov_empresa, tb_movimento_caixa.mov_caixa, :mov_base, ''P''))) as valor_realizado, ');
  DMMovimentoCaixa.fdqryREL_MOV_CAIXA.SQL.Add('     ((select sp_saldo_previsao_caixa.valor_saldo from sp_saldo_previsao_caixa(:mov_empresa, tb_movimento_caixa.mov_caixa, :mov_base, ''A''))) as valor_previsto   ');
  DMMovimentoCaixa.fdqryREL_MOV_CAIXA.SQL.Add('  from tb_movimento_caixa                                    ');
  DMMovimentoCaixa.fdqryREL_MOV_CAIXA.SQL.Add('    left outer join tb_caixa on (tb_movimento_caixa.mov_caixa = tb_caixa.cax_id) ');
  DMMovimentoCaixa.fdqryREL_MOV_CAIXA.SQL.Add(' where                                                       ');
  DMMovimentoCaixa.fdqryREL_MOV_CAIXA.SQL.Add('    (                                                        ');
  DMMovimentoCaixa.fdqryREL_MOV_CAIXA.SQL.Add('       (tb_movimento_caixa.mov_empresa = :mov_empresa)       ');
  DMMovimentoCaixa.fdqryREL_MOV_CAIXA.SQL.Add('     and                                                     ');
  DMMovimentoCaixa.fdqryREL_MOV_CAIXA.SQL.Add('       (tb_movimento_caixa.mov_caixa > 0)                    ');
  DMMovimentoCaixa.fdqryREL_MOV_CAIXA.SQL.Add('     and                                                     ');
  DMMovimentoCaixa.fdqryREL_MOV_CAIXA.SQL.Add('       (tb_caixa.cax_status = ''A'')                         ');

  if (pSistema <> 'T') then
  begin
    if (pSistema = 'S') then
    begin
      DMMovimentoCaixa.fdqryREL_MOV_CAIXA.SQL.Add('     and                                                     ');
      DMMovimentoCaixa.fdqryREL_MOV_CAIXA.SQL.Add('       (tb_caixa.cax_sistema = ''S'')               ');
    end
    else
    begin
      DMMovimentoCaixa.fdqryREL_MOV_CAIXA.SQL.Add('     and                                                     ');
      DMMovimentoCaixa.fdqryREL_MOV_CAIXA.SQL.Add('       ((tb_caixa.cax_sistema <> ''S'') or          ');
      DMMovimentoCaixa.fdqryREL_MOV_CAIXA.SQL.Add('        (tb_caixa.cax_sistema is null))             ');
    end;
  end;

  DMMovimentoCaixa.fdqryREL_MOV_CAIXA.SQL.Add('    )                                                        ');
  DMMovimentoCaixa.fdqryREL_MOV_CAIXA.SQL.Add(' group by tb_movimento_caixa.mov_empresa,                    ');
  DMMovimentoCaixa.fdqryREL_MOV_CAIXA.SQL.Add('          tb_movimento_caixa.mov_caixa,                      ');
  DMMovimentoCaixa.fdqryREL_MOV_CAIXA.SQL.Add('          tb_caixa.cax_descricao                             ');
  DMMovimentoCaixa.fdqryREL_MOV_CAIXA.SQL.Add('                                                             ');
  DMMovimentoCaixa.fdqryREL_MOV_CAIXA.SQL.Add(' order by tb_caixa.cax_descricao                             ');
  DMMovimentoCaixa.fdqryREL_MOV_CAIXA.ParamByName('mov_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMMovimentoCaixa.fdqryREL_MOV_CAIXA.ParamByName('mov_base').AsDate := pDataBase;

//  DMMovimentoCaixa.fdqryREL_MOV_CAIXA.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqlsaldocontas.txt');

  DMMovimentoCaixa.fdqryREL_MOV_CAIXA.Open();

  //Movimento conta
  DMMovimentoCaixa.fdqryREL_MOV_CONTA.Close;
  DMMovimentoCaixa.fdqryREL_MOV_CONTA.SQL.Clear;
  DMMovimentoCaixa.fdqryREL_MOV_CONTA.SQL.Add(' select                                                      ');
  DMMovimentoCaixa.fdqryREL_MOV_CONTA.SQL.Add('     tb_conta_bancaria.cbc_empresa,                          ');
  DMMovimentoCaixa.fdqryREL_MOV_CONTA.SQL.Add('     tb_conta_bancaria.cbc_banco_agencia,                    ');
  DMMovimentoCaixa.fdqryREL_MOV_CONTA.SQL.Add('     tb_conta_bancaria.cbc_numero_conta,                     ');
  DMMovimentoCaixa.fdqryREL_MOV_CONTA.SQL.Add('     tb_conta_bancaria.cbc_banco,                            ');
  DMMovimentoCaixa.fdqryREL_MOV_CONTA.SQL.Add('     tb_conta_bancaria.cbc_titular,                          ');
  DMMovimentoCaixa.fdqryREL_MOV_CONTA.SQL.Add('     ((select sp_saldo_previsao_conta.valor_saldo from sp_saldo_previsao_conta(:mov_empresa, tb_conta_bancaria.cbc_numero_conta, :mov_base, ''P''))) as valor_realizado_conta, ');
  DMMovimentoCaixa.fdqryREL_MOV_CONTA.SQL.Add('     ((select sp_saldo_previsao_conta.valor_saldo from sp_saldo_previsao_conta(:mov_empresa, tb_conta_bancaria.cbc_numero_conta, :mov_base, ''A''))) as valor_previsto_conta   ');
  DMMovimentoCaixa.fdqryREL_MOV_CONTA.SQL.Add('  from tb_conta_bancaria                                     ');
  DMMovimentoCaixa.fdqryREL_MOV_CONTA.SQL.Add(' where                                                       ');
  DMMovimentoCaixa.fdqryREL_MOV_CONTA.SQL.Add('    (                                                        ');
  DMMovimentoCaixa.fdqryREL_MOV_CONTA.SQL.Add('       (tb_conta_bancaria.cbc_empresa = :mov_empresa) ');
  DMMovimentoCaixa.fdqryREL_MOV_CONTA.SQL.Add('     and                                              ');
  DMMovimentoCaixa.fdqryREL_MOV_CONTA.SQL.Add('       (tb_conta_bancaria.cbc_status <> ''I'')         ');


  if (pSistema <> 'T') then
  begin
    if (pSistema = 'S') then
    begin
      DMMovimentoCaixa.fdqryREL_MOV_CONTA.SQL.Add('     and                                                     ');
      DMMovimentoCaixa.fdqryREL_MOV_CONTA.SQL.Add('       (tb_conta_bancaria.cbc_sistema = ''S'')               ');
    end
    else
    begin
      DMMovimentoCaixa.fdqryREL_MOV_CONTA.SQL.Add('     and                                                     ');
      DMMovimentoCaixa.fdqryREL_MOV_CONTA.SQL.Add('       ((tb_conta_bancaria.cbc_sistema <> ''S'') or          ');
      DMMovimentoCaixa.fdqryREL_MOV_CONTA.SQL.Add('        (tb_conta_bancaria.cbc_sistema is null))             ');
    end;
  end;

  DMMovimentoCaixa.fdqryREL_MOV_CONTA.SQL.Add('    )                                                        ');
  DMMovimentoCaixa.fdqryREL_MOV_CONTA.SQL.Add(' group by tb_conta_bancaria.cbc_empresa,                     ');
  DMMovimentoCaixa.fdqryREL_MOV_CONTA.SQL.Add('          tb_conta_bancaria.cbc_banco_agencia,               ');
  DMMovimentoCaixa.fdqryREL_MOV_CONTA.SQL.Add('          tb_conta_bancaria.cbc_numero_conta,                ');
  DMMovimentoCaixa.fdqryREL_MOV_CONTA.SQL.Add('          tb_conta_bancaria.cbc_banco,                       ');
  DMMovimentoCaixa.fdqryREL_MOV_CONTA.SQL.Add('          tb_conta_bancaria.cbc_titular                      ');
  DMMovimentoCaixa.fdqryREL_MOV_CONTA.SQL.Add('                                                             ');
  DMMovimentoCaixa.fdqryREL_MOV_CONTA.SQL.Add(' order by tb_conta_bancaria.cbc_titular                      ');

  DMMovimentoCaixa.fdqryREL_MOV_CONTA.ParamByName('mov_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMMovimentoCaixa.fdqryREL_MOV_CONTA.ParamByName('mov_base').AsDate := pDataBase;
//  DMMovimentoCaixa.fdqryREL_MOV_CONTA.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqlsaldocontasparte2.txt');
  DMMovimentoCaixa.fdqryREL_MOV_CONTA.Open();
end;

procedure AbrirQueryRelSaldoContasDiario(pDataInicial, pDataFinal: TDate; pSaldoInicial: Currency; pSistema: string);
begin
  DMMovimentoCaixa.fdqryREL_MOV_CX_DIARIO.Close;
  DMMovimentoCaixa.fdqryREL_MOV_CX_DIARIO.ParamByName('pempresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMMovimentoCaixa.fdqryREL_MOV_CX_DIARIO.ParamByName('pDataInicial').AsDate := pDataInicial;
  DMMovimentoCaixa.fdqryREL_MOV_CX_DIARIO.ParamByName('pDataFinal').AsDate := pDataFinal;
  DMMovimentoCaixa.fdqryREL_MOV_CX_DIARIO.ParamByName('pSaldoInicial').AsCurrency := pSaldoInicial;
  DMMovimentoCaixa.fdqryREL_MOV_CX_DIARIO.ParamByName('pSistema').AsString := pSistema;
  DMMovimentoCaixa.fdqryREL_MOV_CX_DIARIO.Open();
end;


end.
