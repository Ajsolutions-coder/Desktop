unit UClassAgendamento;

interface

uses UClassGlobal, DB, FireDAC.Comp.Client, UDMBase, SysUtils, DateUtils;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();

  procedure FinalizarCadastro(Botao, Acao: string);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);

  function RetornarUltimoHorarioDia(pData: TDate): TTime;

  procedure FinalizarCadastroConf(Botao, Acao: string);
  procedure IniciarCadastroConf(Acao: string; pAbertura: TParametro);
  procedure AbrirQueryConf();
  function RetornarTipoAcao(): string;

  procedure FiltrarQueryAgendamento(pStatus, pCliente, pCodigo: string; pDataInicial, pDataFinal: TDate);
  procedure AbrirQueryListaIni();
  procedure FecharQueryListaIni();

  var
    QryAnterior, QryNovo: TFDQuery;

implementation

uses
  UDMAgendamento, UClassAuditoria, UManOrcamento;

procedure AbrirQueryLista();
var
  SqlPadrao: String;
begin
  DMAgendamento.fdqryLISTA_AGENDAMENTO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMAgendamento.fdqryLISTA_AGENDAMENTO);
  DMAgendamento.fdqryLISTA_AGENDAMENTO.SQL.Clear;
  DMAgendamento.fdqryLISTA_AGENDAMENTO.SQL.Add(SqlPadrao);
  DMAgendamento.fdqryLISTA_AGENDAMENTO.SQL.Add(' where (tb_agendamento.agd_empresa  = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');

  if ((TGlobal.GetInstance.EmpTipoEmpresa <> 'B') and (TGlobal.GetInstance.EmpTipoEmpresa <> 'P')) then
    DMAgendamento.fdqryLISTA_AGENDAMENTO.SQL.Add(' and (tb_agendamento.agd_usuario = ' + IntToStr(TGlobal.GetInstance.UsuId) + ')' );

  DMAgendamento.fdqryLISTA_AGENDAMENTO.SQL.Add(' and (tb_agendamento.agd_status <> ''F'') ' );

  DMAgendamento.fdqryLISTA_AGENDAMENTO.SQL.Add(' order by tb_agendamento.agd_dt_agendamento ');
  DMAgendamento.fdqryLISTA_AGENDAMENTO.Open();
end;

procedure FecharQueryLista();
begin
  DMAgendamento.fdqryLISTA_AGENDAMENTO.Close;
  if (DMAgendamento.fdtrnsAgendamento.Active) then
    DMAgendamento.fdtrnsAgendamento.Commit;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vAgendaID, vAgendaNome: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vAgendaID := DMAgendamento.fdqryTB_AGENDAMENTOAGD_ID.AsString;
    vAgendaID := DMAgendamento.fdqryTB_AGENDAMENTOAGD_ACTUALSTART.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMAgendamento.fdqryTB_AGENDAMENTO.State in [dsEdit, dsInsert]) then
        DMAgendamento.fdqryTB_AGENDAMENTO.Post;
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir grupo das Empresas que herdam dessa
      DMAgendamento.fdqryTB_AGENDAMENTO.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMAgendamento.fdqryTB_AGENDAMENTO;
      UClassAuditoria.AuditarQuery('TB_AGENDAMENTO', 'AGENDAMENTO', vAgendaID, vAgendaNome, Acao, getNow, QryAnterior, QryNovo, DMAgendamento.fdtrnsAgendamento, TGlobal.GetInstance.UsuId);
    end;
    if (DMAgendamento.fdtrnsAgendamento.Active) then
      DMAgendamento.fdtrnsAgendamento.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMAgendamento.fdqryTB_AGENDAMENTO.State in [dsEdit]) then
      DMAgendamento.fdqryTB_AGENDAMENTO.Cancel;
    if (DMAgendamento.fdtrnsAgendamento.Active) then
      DMAgendamento.fdtrnsAgendamento.Rollback;
  end;
  DMAgendamento.fdqryTB_AGENDAMENTO.Close;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
var
  pDataAgenda: TDate;
  pDiaSemana: Integer;
begin
  DMAgendamento.fdtrnsAgendamento.StartTransaction;
  DMAgendamento.fdqryTB_AGENDAMENTO.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMAgendamento.fdqryTB_AGENDAMENTO.Insert;

    // 3 - Buscar o ultimo sequencial
    DMAgendamento.fdqryTB_AGENDAMENTOAGD_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMAgendamento.fdqryTB_AGENDAMENTOAGD_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_AGENDAMENTO');
    DMAgendamento.fdqryTB_AGENDAMENTOAGD_STATUS.AsString := 'A';
    DMAgendamento.fdqryTB_AGENDAMENTOAGD_TEMPO_ESTIMADO.AsInteger := TGlobal.GetInstance.EmpHrIntervalo;
    DMAgendamento.fdqryTB_AGENDAMENTOAGD_USUARIO.AsInteger := TGlobal.GetInstance.UsuId;

//    if not(FrmManOrcamento = nil) then
//    begin
      if (TGlobal.GetInstance.EmpTipoEmpresa = 'P') then
      begin
        pDataAgenda := (getDate + pAbertura.pInteger02);
        pDiaSemana := DayOfWeek(pDataAgenda);

        if (pDiaSemana = 1) then
          pDataAgenda := pDataAgenda + 1;

        DMAgendamento.fdqryTB_AGENDAMENTOAGD_DT_AGENDAMENTO.AsDateTime := pDataAgenda;

        DMAgendamento.fdqryTB_AGENDAMENTOAGD_HR_AGENDAMENTO.AsDateTime := UClassAgendamento.RetornarUltimoHorarioDia(DMAgendamento.fdqryTB_AGENDAMENTOAGD_DT_AGENDAMENTO.AsDateTime);

        if (pAbertura.pString01 <> EmptyStr) then
          DMAgendamento.fdqryTB_AGENDAMENTOAGD_MESSAGE.AsString := pAbertura.pString01;

        if (pAbertura.pInteger03 > 0) then
          DMAgendamento.fdqryTB_AGENDAMENTOAGD_CLIENTE.AsInteger := pAbertura.pInteger03;

        if (pAbertura.pInteger04 > 0) then
        begin
          DMAgendamento.fdqryTB_AGENDAMENTOAGD_ORIGEM_AGENDAMENTO.AsString := 'PRODUTO';
          DMAgendamento.fdqryTB_AGENDAMENTOAGD_ORIGEM_ID.AsInteger := pAbertura.pInteger04;
        end;
      end;
//    end;

    // 4 - Preecher os campos chave

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMAgendamento.fdtrnsAgendamento;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMAgendamento.fdqryTB_AGENDAMENTO.SQL.Text;
    QryAnterior.ParamByName('agd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('agd_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

    // 2 - Colocar o dataset em modo de edição
    DMAgendamento.fdqryTB_AGENDAMENTO.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMAgendamento.fdqryTB_AGENDAMENTO.Close;
  DMAgendamento.fdqryTB_AGENDAMENTO.ParamByName('agd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMAgendamento.fdqryTB_AGENDAMENTO.ParamByName('agd_id').AsInteger := pAbertura.pInteger01;
  DMAgendamento.fdqryTB_AGENDAMENTO.Open;
end;

function RetornarUltimoHorarioDia(pData: TDate): TTime;
var
   Query : TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  Query.Connection := DMBase.fdconBase;
  Query.Transaction := DMAgendamento.fdtrnsAgendamento;
  try
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select first 1                                                     ');
    Query.SQL.Add('    tb_agendamento.agd_hr_agendamento                               ');
    Query.SQL.Add(' from tb_agendamento                                                ');
    Query.SQL.Add(' where                                                              ');
    Query.SQL.Add('    (                                                               ');
    Query.SQL.Add('       (tb_agendamento.agd_empresa = :agd_empresa)                  ');
    Query.SQL.Add('    and                                                             ');
    Query.SQL.Add('       (tb_agendamento.agd_dt_agendamento = :agd_dt_agendamento)    ');
    Query.SQL.Add('    )                                                               ');
    Query.SQL.Add(' order by tb_agendamento.agd_hr_agendamento desc                    ');
    Query.ParamByName('agd_empresa').AsInteger := tglobal.GetInstance.EmpId;
    Query.ParamByName('agd_dt_agendamento').AsDate := pData;
    Query.Open;
    if Query.RecordCount > 0 then
      Result := IncMinute(query.FieldByName('agd_hr_agendamento').AsDateTime, TGlobal.GetInstance.EmpHrIntervalo)
    else
      Result := TGlobal.GetInstance.EmpHrAbertura;
  finally
    FreeAndNil(Query);
  end;
end;

//Configuração
procedure FinalizarCadastroConf(Botao, Acao: string);
begin
  if (Botao = 'CON') then
  begin
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMAgendamento.fdqryTB_AGENDAMENTO_CONF.State in [dsEdit, dsInsert]) then
        DMAgendamento.fdqryTB_AGENDAMENTO_CONF.Post;
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir grupo das Empresas que herdam dessa
      DMAgendamento.fdqryTB_AGENDAMENTO_CONF.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMAgendamento.fdqryTB_AGENDAMENTO_CONF;
    end;
    if (DMAgendamento.fdtrnsAgendamento.Active) then
      DMAgendamento.fdtrnsAgendamento.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMAgendamento.fdqryTB_AGENDAMENTO_CONF.State in [dsEdit]) then
      DMAgendamento.fdqryTB_AGENDAMENTO_CONF.Cancel;
    if (DMAgendamento.fdtrnsAgendamento.Active) then
      DMAgendamento.fdtrnsAgendamento.Rollback;
  end;
  DMAgendamento.fdqryTB_AGENDAMENTO_CONF.Close;
end;

procedure IniciarCadastroConf(Acao: string; pAbertura: TParametro);
var
  pDataAgenda: TDate;
  pDiaSemana: Integer;
begin
  DMAgendamento.fdtrnsAgendamento.StartTransaction;
  DMAgendamento.fdqryTB_AGENDAMENTO_CONF.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQueryConf();

    // 2 - Incluir o novo registro
    DMAgendamento.fdqryTB_AGENDAMENTO_CONF.Insert;

    // 3 - Buscar o ultimo sequencial
    DMAgendamento.fdqryTB_AGENDAMENTO_CONFAGC_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMAgendamento.fdqryTB_AGENDAMENTO_CONFAGC_USUARIO.AsInteger := TGlobal.GetInstance.UsuId;

    // 4 - Preecher os campos chave

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryConf();

    // 2 - Colocar o dataset em modo de edição
    DMAgendamento.fdqryTB_AGENDAMENTO_CONF.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryConf();
  end;
end;

procedure AbrirQueryConf();
begin
  DMAgendamento.fdqryTB_AGENDAMENTO_CONF.Close;
  DMAgendamento.fdqryTB_AGENDAMENTO_CONF.ParamByName('AGC_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
  DMAgendamento.fdqryTB_AGENDAMENTO_CONF.ParamByName('AGC_USUARIO').AsInteger := TGlobal.GetInstance.UsuId;
  DMAgendamento.fdqryTB_AGENDAMENTO_CONF.Open;
end;

function RetornarTipoAcao(): string;
var
   Query : TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  Query.Connection := DMBase.fdconBase;
  Query.Transaction := DMAgendamento.fdtrnsAgendamento;
  try
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select *                                                    ');
    Query.SQL.Add(' from tb_agendamento_config                                  ');
    Query.SQL.Add(' where                                                       ');
    Query.SQL.Add('    (                                                        ');
    Query.SQL.Add('       (tb_agendamento_config.agc_empresa = :agc_empresa)    ');
    Query.SQL.Add('    and                                                      ');
    Query.SQL.Add('       (tb_agendamento_config.agc_usuario = :agc_usuario)    ');
    Query.SQL.Add('    )                                                        ');
    Query.ParamByName('agc_empresa').AsInteger := tglobal.GetInstance.EmpId;
    Query.ParamByName('agc_usuario').AsInteger := tglobal.GetInstance.UsuId;
    Query.Open;
    if Query.RecordCount > 0 then
      Result := 'A'
    else
      Result := 'I';
  finally
    FreeAndNil(Query);
  end;
end;

procedure FiltrarQueryAgendamento(pStatus, pCliente, pCodigo: string; pDataInicial, pDataFinal: TDate);
var
  SqlPadrao: String;
begin
  DMAgendamento.fdqryLISTA_AGENDAMENTO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMAgendamento.fdqryLISTA_AGENDAMENTO);
  DMAgendamento.fdqryLISTA_AGENDAMENTO.SQL.Clear;
  DMAgendamento.fdqryLISTA_AGENDAMENTO.SQL.Add(SqlPadrao);
  DMAgendamento.fdqryLISTA_AGENDAMENTO.SQL.Add(' where (tb_agendamento.agd_empresa  = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');

  if ((TGlobal.GetInstance.EmpTipoEmpresa <> 'B') and (TGlobal.GetInstance.EmpTipoEmpresa <> 'P')) then
    DMAgendamento.fdqryLISTA_AGENDAMENTO.SQL.Add(' and (tb_agendamento.agd_usuario = ' + IntToStr(TGlobal.GetInstance.UsuId) + ')' );

  if (pStatus <> EmptyStr) then
    DMAgendamento.fdqryLISTA_AGENDAMENTO.SQL.Add(' and (tb_agendamento.agd_status = ' + QuotedStr(pStatus) + ')' );

  if (pCliente <> EmptyStr) then
    DMAgendamento.fdqryLISTA_AGENDAMENTO.SQL.Add(' and (tb_agendamento.agd_cliente = ' + QuotedStr(pCliente) + ')' );

  if (pCodigo <> EmptyStr) then
    DMAgendamento.fdqryLISTA_AGENDAMENTO.SQL.Add(' and (tb_agendamento.agd_id = ' + QuotedStr(pCodigo) + ')' );

  if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial)) then
    DMAgendamento.fdqryLISTA_AGENDAMENTO.SQL.Add(' and (tb_agendamento.agd_dt_agendamento between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );

  DMAgendamento.fdqryLISTA_AGENDAMENTO.SQL.Add(' order by tb_agendamento.agd_dt_agendamento ');
  DMAgendamento.fdqryLISTA_AGENDAMENTO.Open();

end;

procedure AbrirQueryListaIni();
var
  SqlPadrao: String;
begin
  DMAgendamento.fdqryLISTA_AGENDA_INI.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMAgendamento.fdqryLISTA_AGENDA_INI);
  DMAgendamento.fdqryLISTA_AGENDA_INI.SQL.Clear;
  DMAgendamento.fdqryLISTA_AGENDA_INI.SQL.Add(SqlPadrao);
  DMAgendamento.fdqryLISTA_AGENDA_INI.SQL.Add(' where (tb_agendamento.agd_empresa  = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');

  if ((TGlobal.GetInstance.EmpTipoEmpresa <> 'B') and (TGlobal.GetInstance.EmpTipoEmpresa <> 'P')) then
    DMAgendamento.fdqryLISTA_AGENDA_INI.SQL.Add(' and (tb_agendamento.agd_usuario = ' + IntToStr(TGlobal.GetInstance.UsuId) + ')' );

  DMAgendamento.fdqryLISTA_AGENDA_INI.SQL.Add(' and (tb_agendamento.agd_status <> ''F'') ' );

  DMAgendamento.fdqryLISTA_AGENDA_INI.SQL.Add(' order by tb_agendamento.agd_dt_agendamento ');
  DMAgendamento.fdqryLISTA_AGENDA_INI.Open();
end;

procedure FecharQueryListaIni();
begin
  DMAgendamento.fdqryLISTA_AGENDA_INI.Close;
end;

end.
