unit UClassFolhaPagamento;

interface

uses UClassGlobal, DB, FireDAC.Comp.Client, UDMBase, SysUtils, DateUtils;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure FiltrarQueryFolhaPagto(pStatus, pColaborador, pTipoData: string; pDataInicial, pDataFinal: TDate);
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  procedure CalcularFolhaPagamento(pAcao: string);

  // Ocorrencias Folha de Pagamento
  procedure AbrirQueryListaOcorrencias(pAberturaOcorrencias: TParametro);
  procedure FecharQueryListaOcorrencias();
  procedure AtualizarStatusOcorrencia(pStatus: string);
  procedure IncluirOcorrenciaFolhaPagto();
  procedure ExcluirOcorrenciaFolhaPagto(pFolhaPagto: integer; pTransacao: TFDTransaction);
  procedure CarregarOcorrencias();

  // Configuração Folha Pagto
  procedure AbrirQueryListaConf();
  procedure FecharQueryListaConf();
  procedure FinalizarCadastroConf(Botao, Acao: string);
  procedure IniciarCadastroConf(Acao: string; pAbertura: TParametro);
  procedure AbrirQueryConf(pAbertura: TParametro);
  function RetornarQueryPesquisaConf(): TFDQuery;
  procedure FecharQueryPesquisaConf();

  var
    QryAnterior, QryNovo: TFDQuery;

implementation

uses UClassAuditoria, UDMFolhaPagamento, UClassColaboradorOcorrencia,
  UClassCidade;

procedure AbrirQueryLista;
begin
  DMFolhaPagamento.fdqryLISTA_FOLHA_PAG.Close;
  DMFolhaPagamento.fdqryLISTA_FOLHA_PAG.ParamByName('flp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMFolhaPagamento.fdqryLISTA_FOLHA_PAG.Open();
end;

procedure FecharQueryLista;
begin
  DMFolhaPagamento.fdqryLISTA_FOLHA_PAG.Close;
end;

procedure FiltrarQueryFolhaPagto(pStatus, pColaborador, pTipoData: string; pDataInicial, pDataFinal: TDate);
var
  SqlPadrao: String;
begin
  DMFolhaPagamento.fdqryLISTA_FOLHA_PAG.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMFolhaPagamento.fdqryLISTA_FOLHA_PAG);
  DMFolhaPagamento.fdqryLISTA_FOLHA_PAG.SQL.Clear;
  DMFolhaPagamento.fdqryLISTA_FOLHA_PAG.SQL.Add(SqlPadrao);
  DMFolhaPagamento.fdqryLISTA_FOLHA_PAG.SQL.Add(' where (tb_folha_pagamento.flp_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');

  if (pStatus <> EmptyStr) then
    DMFolhaPagamento.fdqryLISTA_FOLHA_PAG.SQL.Add(' and (tb_folha_pagamento.flp_status = ''' + pStatus + ''')' );

  if (pColaborador <> EmptyStr) then
    DMFolhaPagamento.fdqryLISTA_FOLHA_PAG.SQL.Add(' and (tb_folha_pagamento.flp_colaborador = ' + pColaborador + ')' );

  if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial)) then
  begin
    if (pTipoData = 'E') then
      DMFolhaPagamento.fdqryLISTA_FOLHA_PAG.SQL.Add(' and (tb_folha_pagamento.flp_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' )
    else
    if (pTipoData = 'P') then
      DMFolhaPagamento.fdqryLISTA_FOLHA_PAG.SQL.Add(' and (tb_folha_pagamento.flp_dt_pagamento between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );
  end;

  DMFolhaPagamento.fdqryLISTA_FOLHA_PAG.SQL.Add(' order by tb_folha_pagamento.flp_id desc');
  DMFolhaPagamento.fdqryLISTA_FOLHA_PAG.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  if Assigned(pAbertura.pTransacao) then
  begin
    DMFolhaPagamento.fdqryLISTA_FOLHA_PAG_OCORRENCIA.Transaction := pAbertura.pTransacao;
    DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTO.Transaction := pAbertura.pTransacao;
  end
  else
  begin
    DMFolhaPagamento.fdqryLISTA_FOLHA_PAG_OCORRENCIA.Transaction := DMFolhaPagamento.fdtrnsFolhaPagamento;
    DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTO.Transaction := DMFolhaPagamento.fdtrnsFolhaPagamento;
  end;

  UClassFolhaPagamento.AbrirQueryListaOcorrencias(pAbertura);

  DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTO.Close;
  DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTO.ParamByName('flp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTO.ParamByName('flp_id').AsInteger := pAbertura.pInteger01;
  DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTO.Open;
end;

procedure CalcularFolhaPagamento(pAcao: string);
begin
  if ((pAcao = 'I') or (pAcao = 'A')) then
  begin
    // Calcular Valor total do pedido.
    DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTO.OnCalcFields(DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTO);
    // Total
    DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTOFLP_VALOR_CREDITO.AsCurrency := DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTOFC_VALOR_CREDITO.AsCurrency;
    DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTOFLP_VALOR_DEBITO.AsCurrency  := DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTOFC_VALOR_DEBITO.AsCurrency;
    DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTOFLP_VALOR_TOTAL.AsCurrency   := DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTOFC_VALOR_TOTAL.AsCurrency;
  end;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vIDFolha, vDesc: string; // Variavel para armazenar ID e Nome para Auditoria
  vId: integer;
begin
  vId   := DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTOFLP_ID.AsInteger;
  if (Botao = 'CON') then
  begin
    vIDFolha   := DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTOFLP_ID.AsString;
    vDesc := DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTOFLP_MES.AsString + '/' + DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTOFLP_ANO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      // Atualizar status das ocorrências
      if (Acao <> 'V') then
      begin
        UClassFolhaPagamento.AtualizarStatusOcorrencia('B');

        if (DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTOFLP_STATUS.AsString <> 'C') then
          DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTOFLP_STATUS.AsString := TGlobal.GetInstance.iif(DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTOFLP_DT_PAGAMENTO.AsDateTime > 0, 'B', 'A');
      end;

      if (DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTO.State in [dsEdit, dsInsert]) then
        DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTO.Post;
    end
    else
    if (Acao = 'E') then
    begin
      UClassFolhaPagamento.AtualizarStatusOcorrencia('A');
      UClassFolhaPagamento.ExcluirOcorrenciaFolhaPagto(DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTOFLP_ID.AsInteger, TFDTransaction(DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTO.Transaction));
      DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTO.Delete;
    end;
    if (Acao = 'C') then
    begin
      UClassFolhaPagamento.AtualizarStatusOcorrencia('A');
      DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTO.Edit;
        DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTOFLP_STATUS.AsString := 'C';
      DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTO.Post;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTO;
      UClassAuditoria.AuditarQuery('TB_FOLHA_PAGAMENTO', 'FOLHA PAGAMENTO', vIDFolha, vDesc, Acao, getNow, QryAnterior, QryNovo, TFDTransaction(DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTO.Transaction), TGlobal.GetInstance.UsuId);
    end;
    if (DMFolhaPagamento.fdtrnsFolhaPagamento.Active) then
      DMFolhaPagamento.fdtrnsFolhaPagamento.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (Acao = 'I') then
    begin
      UClassFolhaPagamento.ExcluirOcorrenciaFolhaPagto(DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTOFLP_ID.AsInteger, TFDTransaction(DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTO.Transaction));
      DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTO.Delete;
    end;
    if (DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTO.State in [dsEdit]) then
      DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTO.Cancel;
    if (DMFolhaPagamento.fdtrnsFolhaPagamento.Active) then
      DMFolhaPagamento.fdtrnsFolhaPagamento.Rollback;
    if (Acao = 'I') then
      TGlobal.GetInstance.DeletarID('TB_FOLHA_PAGAMENTO', vId, False);
  end;
  DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTO.Close;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  if not(Assigned(pAbertura.pTransacao)) then
    DMFolhaPagamento.fdtrnsFolhaPagamento.StartTransaction;
  DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTO.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTO.Insert;
    // 3 - Buscar o ultimo sequencial
    DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTOFLP_EMPRESA.AsInteger     := TGlobal.GetInstance.EmpId;
    DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTOFLP_ID.AsInteger          := TGlobal.GetInstance.proximoID('TB_FOLHA_PAGAMENTO');
    pAbertura.pInteger01 := DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTOFLP_ID.AsInteger;
    DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTOFLP_STATUS.AsString       := 'A';
    DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTOFLP_DT_EMISSAO.AsDateTime := getDate;
    DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTOFLP_ANO.AsInteger :=  YearOf(getDate - 28);
    DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTOFLP_MES.AsInteger := MonthOf(getDate - 28);

    if (pAbertura.pInteger02 > 0) then
      DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTOFLP_COLABORADOR.AsInteger := pAbertura.pInteger02;

    DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTO.Post;

    AbrirQuery(pAbertura);
    DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTO.Edit;
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMFolhaPagamento.fdtrnsFolhaPagamento;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTO.SQL.Text;
    QryAnterior.ParamByName('flp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('flp_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

    // 2 - Colocar o dataset em modo de edição
    DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTO.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

// Ocorrencias Folha de Pagamento
procedure AbrirQueryListaOcorrencias(pAberturaOcorrencias: TParametro);
begin
  DMFolhaPagamento.fdqryLISTA_FOLHA_PAG_OCORRENCIA.Close;
  DMFolhaPagamento.fdqryLISTA_FOLHA_PAG_OCORRENCIA.ParamByName('flpc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMFolhaPagamento.fdqryLISTA_FOLHA_PAG_OCORRENCIA.ParamByName('flpc_folha_pag').AsInteger := pAberturaOcorrencias.pInteger01;
  DMFolhaPagamento.fdqryLISTA_FOLHA_PAG_OCORRENCIA.Open
end;

procedure FecharQueryListaOcorrencias();
begin
  DMFolhaPagamento.fdqryLISTA_FOLHA_PAG_OCORRENCIA.Close;
end;

procedure AtualizarStatusOcorrencia(pStatus: string);
var
  registro: TBookmark;
begin
  registro := DMFolhaPagamento.fdqryLISTA_FOLHA_PAG_OCORRENCIA.GetBookmark;
  DMFolhaPagamento.fdqryLISTA_FOLHA_PAG_OCORRENCIA.DisableControls;
  try
    DMFolhaPagamento.fdqryLISTA_FOLHA_PAG_OCORRENCIA.First;
    while not(DMFolhaPagamento.fdqryLISTA_FOLHA_PAG_OCORRENCIA.Eof) do
    begin
      if (DMFolhaPagamento.fdqryLISTA_FOLHA_PAG_OCORRENCIACOC_STATUS.AsString = 'A')
      or (DMFolhaPagamento.fdqryLISTA_FOLHA_PAG_OCORRENCIACOC_STATUS.AsString = 'B') then
        UClassColaboradorOcorrencia.AtualizarStatusOcorrencia(DMFolhaPagamento.fdqryLISTA_FOLHA_PAG_OCORRENCIAFLPC_COL_OCORRENCIA.AsInteger,
                                                              pStatus, TFDTransaction(DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTO.Transaction));
      DMFolhaPagamento.fdqryLISTA_FOLHA_PAG_OCORRENCIA.Next;
    end;
  finally
    if (Registro <> nil) and (DMFolhaPagamento.fdqryLISTA_FOLHA_PAG_OCORRENCIA.RecordCount > 0) then
    begin
      DMFolhaPagamento.fdqryLISTA_FOLHA_PAG_OCORRENCIA.GotoBookmark(Registro);
      DMFolhaPagamento.fdqryLISTA_FOLHA_PAG_OCORRENCIA.FreeBookmark(Registro);
    end;
    DMFolhaPagamento.fdqryLISTA_FOLHA_PAG_OCORRENCIA.EnableControls;
  end;

end;

procedure IncluirOcorrenciaFolhaPagto();
var
   Query : TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  Query.Connection := DMBase.fdconBase;
  Query.Transaction := DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTO.Transaction;
  try
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('     insert into TB_FOLHA_PAG_OCORRENCIA (FLPC_EMPRESA,   ');
    Query.SQL.Add('                                      FLPC_FOLHA_PAG,     ');
    Query.SQL.Add('                                      FLPC_COL_OCORRENCIA, ');
    Query.SQL.Add('                                      FLPC_DESCRICAO,      ');
    Query.SQL.Add('                                      FLPC_TIPO,           ');
    Query.SQL.Add('                                      FLPC_FATOR,          ');
    Query.SQL.Add('                                      FLPC_VALOR,          ');
    Query.SQL.Add('                                      FLPC_VALOR_TOTAL,    ');
    Query.SQL.Add('                                      FLPC_OCORRENCIA)     ');
    Query.SQL.Add('                             values (:FLPC_EMPRESA,       ');
    Query.SQL.Add('                                     :FLPC_FOLHA_PAG,     ');
    Query.SQL.Add('                                     :FLPC_COL_OCORRENCIA, ');
    Query.SQL.Add('                                     :FLPC_DESCRICAO,      ');
    Query.SQL.Add('                                     :FLPC_TIPO,           ');
    Query.SQL.Add('                                     :FLPC_FATOR,          ');
    Query.SQL.Add('                                     :FLPC_VALOR,          ');
    Query.SQL.Add('                                     :FLPC_VALOR_TOTAL,    ');
    Query.SQL.Add('                                     :FLPC_OCORRENCIA)     ');
    Query.ParamByName('FLPC_EMPRESA').AsInteger        := tglobal.GetInstance.EmpId;
    Query.ParamByName('FLPC_FOLHA_PAG').AsInteger      := DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTOFLP_ID.AsInteger;
    Query.ParamByName('FLPC_COL_OCORRENCIA').AsInteger  := DMFolhaPagamento.fdqryCARREGAR_OCORRENCIASCOC_ID.AsInteger;
    Query.ParamByName('FLPC_OCORRENCIA').AsInteger      := DMFolhaPagamento.fdqryCARREGAR_OCORRENCIASCOC_OCORRENCIA.AsInteger;
    Query.ParamByName('FLPC_DESCRICAO').AsString        := DMFolhaPagamento.fdqryCARREGAR_OCORRENCIASCOC_DESCRICAO.AsString;
    Query.ParamByName('FLPC_TIPO').AsString             := DMFolhaPagamento.fdqryCARREGAR_OCORRENCIASCOC_TIPO.AsString;
    Query.ParamByName('FLPC_FATOR').AsString            := DMFolhaPagamento.fdqryCARREGAR_OCORRENCIASCOC_FATOR.AsString;
    Query.ParamByName('FLPC_VALOR').AsCurrency          := DMFolhaPagamento.fdqryCARREGAR_OCORRENCIASCOC_VALOR.AsCurrency;
    if (DMFolhaPagamento.fdqryCARREGAR_OCORRENCIASCOC_FATOR.AsString = 'V') then
      Query.ParamByName('FLPC_VALOR_TOTAL').AsCurrency    := DMFolhaPagamento.fdqryCARREGAR_OCORRENCIASCOC_VALOR.AsCurrency
    else
    if (DMFolhaPagamento.fdqryCARREGAR_OCORRENCIASCOC_FATOR.AsString = 'P') then
      Query.ParamByName('FLPC_VALOR_TOTAL').AsCurrency    := (DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTOFLP_SALARIO_BASE.AsCurrency *
                                                             DMFolhaPagamento.fdqryCARREGAR_OCORRENCIASCOC_VALOR.AsCurrency / 100);

    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

procedure ExcluirOcorrenciaFolhaPagto(pFolhaPagto: integer; pTransacao: TFDTransaction);
var
   Query : TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  Query.Connection := DMBase.fdconBase;
  Query.Transaction := pTransacao;
  try
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from TB_FOLHA_PAG_OCORRENCIA                           ');
    Query.SQL.Add(' where                                                         ');
    Query.SQL.Add('    (tb_folha_pag_ocorrencia.flpc_empresa = :flpc_empresa)     ');
    Query.SQL.Add('  and                                                          ');
    Query.SQL.Add('    (tb_folha_pag_ocorrencia.flpc_folha_pag = :flpc_folha_pag) ');

    Query.ParamByName('flpc_empresa').AsInteger        := tglobal.GetInstance.EmpId;
    Query.ParamByName('flpc_folha_pag').AsInteger      := pFolhaPagto;
    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

procedure CarregarOcorrencias();
begin
  // Excluir Ocorrencias existentes na folha de pagamento
  UClassFolhaPagamento.ExcluirOcorrenciaFolhaPagto(DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTOFLP_ID.AsInteger, TFDTransaction(DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTO.Transaction));
  // Buscar Ocorrencias de Copetencia
  DMFolhaPagamento.fdqryCARREGAR_OCORRENCIAS.Close;
  DMFolhaPagamento.fdqryCARREGAR_OCORRENCIAS.Transaction := DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTO.Transaction;
  DMFolhaPagamento.fdqryCARREGAR_OCORRENCIAS.ParamByName('coc_empresa').AsInteger     := TGLobal.GetInstance.EmpId;
  DMFolhaPagamento.fdqryCARREGAR_OCORRENCIAS.ParamByName('coc_colaborador').AsInteger := DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTOFLP_COLABORADOR.AsInteger;
  DMFolhaPagamento.fdqryCARREGAR_OCORRENCIAS.ParamByName('mes').AsInteger             := DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTOFLP_MES.AsInteger;
  DMFolhaPagamento.fdqryCARREGAR_OCORRENCIAS.Open;
  DMFolhaPagamento.fdqryCARREGAR_OCORRENCIAS.FetchAll;
  DMFolhaPagamento.fdqryCARREGAR_OCORRENCIAS.First;
  while not(DMFolhaPagamento.fdqryCARREGAR_OCORRENCIAS.Eof) do
  begin
    UClassFolhaPagamento.IncluirOcorrenciaFolhaPagto;
    DMFolhaPagamento.fdqryCARREGAR_OCORRENCIAS.Next;
  end;
  DMFolhaPagamento.fdqryCARREGAR_OCORRENCIAS.Close;
  DMFolhaPagamento.fdqryLISTA_FOLHA_PAG_OCORRENCIA.Refresh;
  UClassFolhaPagamento.CalcularFolhaPagamento('A');
end;

// Configuração Folha Pagto
procedure AbrirQueryListaConf();
begin
  DMFolhaPagamento.fdqryLISTA_FOLHA_PAG_CONF.Close;
  DMFolhaPagamento.fdqryLISTA_FOLHA_PAG_CONF.ParamByName('flc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMFolhaPagamento.fdqryLISTA_FOLHA_PAG_CONF.Open();
end;

procedure FecharQueryListaConf();
begin
  DMFolhaPagamento.fdqryLISTA_FOLHA_PAG_CONF.Close;
end;

procedure FinalizarCadastroConf(Botao, Acao: string);
var
  vIDFolha, vDesc: string; // Variavel para armazenar ID e Nome para Auditoria
  vId: integer;
begin
  vId   := DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTOFLP_ID.AsInteger;
  if (Botao = 'CON') then
  begin
    vIDFolha   := DMFolhaPagamento.fdqryTB_FOLHA_PAG_CONFFLC_ID.AsString;
    vDesc := DMFolhaPagamento.fdqryTB_FOLHA_PAG_CONFFLC_ID.AsString + '-' + DMFolhaPagamento.fdqryTB_FOLHA_PAG_CONFFLC_EMPRESA.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMFolhaPagamento.fdqryTB_FOLHA_PAG_CONF.State in [dsEdit, dsInsert]) then
        DMFolhaPagamento.fdqryTB_FOLHA_PAG_CONF.Post;
    end
    else
    if (Acao = 'E') then
    begin
      DMFolhaPagamento.fdqryTB_FOLHA_PAG_CONF.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMFolhaPagamento.fdqryTB_FOLHA_PAG_CONF;
      UClassAuditoria.AuditarQuery('TB_FOLHA_PAG_CONF', 'FOLHA PAG CONF', vIDFolha, vDesc, Acao, getNow, QryAnterior, QryNovo, DMFolhaPagamento.fdtrnsFolhaPagamento, TGlobal.GetInstance.UsuId);
    end;
    if (DMFolhaPagamento.fdtrnsFolhaPagamento.Active) then
      DMFolhaPagamento.fdtrnsFolhaPagamento.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMFolhaPagamento.fdqryTB_FOLHA_PAG_CONF.State in [dsEdit]) then
      DMFolhaPagamento.fdqryTB_FOLHA_PAG_CONF.Cancel;
    if (DMFolhaPagamento.fdtrnsFolhaPagamento.Active) then
      DMFolhaPagamento.fdtrnsFolhaPagamento.Rollback;
    if (Acao = 'I') then
      TGlobal.GetInstance.DeletarID('TB_FOLHA_PAG_CONF', vId);
  end;
  DMFolhaPagamento.fdqryTB_FOLHA_PAG_CONF.Close;
end;

procedure IniciarCadastroConf(Acao: string; pAbertura: TParametro);
begin
  DMFolhaPagamento.fdtrnsFolhaPagamento.StartTransaction;
  DMFolhaPagamento.fdqryTB_FOLHA_PAG_CONF.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQueryConf(pAbertura);

    // 2 - Incluir o novo registro
    DMFolhaPagamento.fdqryTB_FOLHA_PAG_CONF.Insert;
    // 3 - Buscar o ultimo sequencial
    DMFolhaPagamento.fdqryTB_FOLHA_PAG_CONFFLC_EMPRESA.AsInteger    := TGlobal.GetInstance.EmpId;
    DMFolhaPagamento.fdqryTB_FOLHA_PAG_CONFFLC_ID.AsInteger         := TGlobal.GetInstance.proximoID('TB_FOLHA_PAG_CONF');
    pAbertura.pInteger01 := DMFolhaPagamento.fdqryTB_FOLHA_PAG_CONFFLC_ID.AsInteger;
    DMFolhaPagamento.fdqryTB_FOLHA_PAG_CONFFLC_EMP_NOME.AsString    := TGlobal.GetInstance.EmpRazao_social;
    DMFolhaPagamento.fdqryTB_FOLHA_PAG_CONFFLC_EMP_TIPO_INSC.AsString := '2';
    DMFolhaPagamento.fdqryTB_FOLHA_PAG_CONFFLC_EMP_NUMERO_INC.AsString := TGlobal.GetInstance.EmpCnpj;
    DMFolhaPagamento.fdqryTB_FOLHA_PAG_CONFFLC_ENDERECO.AsString    := TGlobal.GetInstance.EmpEndereco;
    DMFolhaPagamento.fdqryTB_FOLHA_PAG_CONFFLC_NUMERO.AsString      := TGlobal.GetInstance.EmpNumero;
    DMFolhaPagamento.fdqryTB_FOLHA_PAG_CONFFLC_COMPLEMENTO.AsString := TGlobal.GetInstance.EmpComplemento;
    DMFolhaPagamento.fdqryTB_FOLHA_PAG_CONFFLC_BAIRRO.AsString      := TGlobal.GetInstance.EmpBairro;
    DMFolhaPagamento.fdqryTB_FOLHA_PAG_CONFFLC_CIDADE.AsInteger     := TGlobal.GetInstance.EmpCidade;
    DMFolhaPagamento.fdqryTB_FOLHA_PAG_CONFFLC_CEP.AsString         := TGlobal.GetInstance.EmpCep;
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryConf(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMFolhaPagamento.fdtrnsFolhaPagamento;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMFolhaPagamento.fdqryTB_FOLHA_PAG_CONF.SQL.Text;
    QryAnterior.ParamByName('flc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('flc_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

    // 2 - Colocar o dataset em modo de edição
    DMFolhaPagamento.fdqryTB_FOLHA_PAG_CONF.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryConf(pAbertura);
  end;
end;

procedure AbrirQueryConf(pAbertura: TParametro);
begin
  UClassCidade.AbrirQueryLista;
  DMFolhaPagamento.fdqryTB_FOLHA_PAG_CONF.Close;
  DMFolhaPagamento.fdqryTB_FOLHA_PAG_CONF.ParamByName('flc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMFolhaPagamento.fdqryTB_FOLHA_PAG_CONF.ParamByName('flc_id').AsInteger := pAbertura.pInteger01;
  DMFolhaPagamento.fdqryTB_FOLHA_PAG_CONF.Open;
end;

function RetornarQueryPesquisaConf(): TFDQuery;
begin
  DMFolhaPagamento.fdqryPESQUISA_FOLHA_PAG_CONF.Close;
  DMFolhaPagamento.fdqryPESQUISA_FOLHA_PAG_CONF.ParamByName('flc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  result := DMFolhaPagamento.fdqryPESQUISA_FOLHA_PAG_CONF;
end;

procedure FecharQueryPesquisaConf();
begin
  DMFolhaPagamento.fdqryPESQUISA_FOLHA_PAG_CONF.Close;
end;

end.
