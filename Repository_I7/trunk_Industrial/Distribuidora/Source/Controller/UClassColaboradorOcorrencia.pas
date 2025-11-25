unit UClassColaboradorOcorrencia;

interface

uses UClassGlobal, DB, FireDAC.Comp.Client, UDMBase, SysUtils;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQueryVales(pStatus, pNumero, pColaborador:string; pDataInicial, pDataFinal: TDate);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  procedure AtualizarStatusOcorrencia(pEvento: integer; pStatus: string; pTransacao: TFDTransaction);
  procedure MarcarMesesOcorrencias(pMarcar: string);
  var
    QryAnterior, QryNovo: TFDQuery;

implementation

uses UClassAuditoria, UClassEmpresa, UDMEmpresa,
  UDMColaboradorOcorrencia, UClassColaborador;

procedure AbrirQueryLista;
begin
  DMColaboradorOcorrencia.fdqryLISTA_COL_OCOR.Close;
  DMColaboradorOcorrencia.fdqryLISTA_COL_OCOR.ParamByName('coc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMColaboradorOcorrencia.fdqryLISTA_COL_OCOR.Open();
end;

procedure FecharQueryLista;
begin
  DMColaboradorOcorrencia.fdqryLISTA_COL_OCOR.Close;
end;

procedure FiltrarQueryVales(pStatus, pNumero, pColaborador:string; pDataInicial, pDataFinal: TDate);
var
  SqlPadrao: String;
begin
  DMColaboradorOcorrencia.fdqryLISTA_COL_OCOR.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMColaboradorOcorrencia.fdqryLISTA_COL_OCOR);
  DMColaboradorOcorrencia.fdqryLISTA_COL_OCOR.SQL.Clear;
  DMColaboradorOcorrencia.fdqryLISTA_COL_OCOR.SQL.Add(SqlPadrao);
  DMColaboradorOcorrencia.fdqryLISTA_COL_OCOR.SQL.Add(' where (tb_colaborador_ocorrencia.coc_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');

  if (pStatus <> EmptyStr) then
    DMColaboradorOcorrencia.fdqryLISTA_COL_OCOR.SQL.Add(' and (tb_colaborador_ocorrencia.coc_status = ''' + pStatus + ''')' );

  if (pNumero <> EmptyStr) then
    DMColaboradorOcorrencia.fdqryLISTA_COL_OCOR.SQL.Add(' and (tb_colaborador_ocorrencia.coc_id = ' + pNumero + ')' );

  if (pColaborador <> EmptyStr) then
    DMColaboradorOcorrencia.fdqryLISTA_COL_OCOR.SQL.Add(' and (tb_colaborador_ocorrencia.coc_colaborador = ' + pColaborador + ')' );

  if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial)) then
    DMColaboradorOcorrencia.fdqryLISTA_COL_OCOR.SQL.Add(' and (tb_colaborador_ocorrencia.coc_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );

  DMColaboradorOcorrencia.fdqryLISTA_COL_OCOR.SQL.Add(' order by tb_colaborador_ocorrencia.coc_id desc');
  DMColaboradorOcorrencia.fdqryLISTA_COL_OCOR.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  if Assigned(pAbertura.pTransacao) then
    DMColaboradorOcorrencia.fdqryTB_COL_OCOR.Transaction := pAbertura.pTransacao
  else
    DMColaboradorOcorrencia.fdqryTB_COL_OCOR.Transaction := DMColaboradorOcorrencia.fdtrnsColaboradorOcorrencia;

  DMColaboradorOcorrencia.fdqryTB_COL_OCOR.Close;
  DMColaboradorOcorrencia.fdqryTB_COL_OCOR.ParamByName('coc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMColaboradorOcorrencia.fdqryTB_COL_OCOR.ParamByName('coc_id').AsInteger := pAbertura.pInteger01;
  DMColaboradorOcorrencia.fdqryTB_COL_OCOR.Open;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vID, vDesc: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vID   := DMColaboradorOcorrencia.fdqryTB_COL_OCORCOC_ID.AsString;
    vDesc := DMColaboradorOcorrencia.fdqryTB_COL_OCORCOC_DESCRICAO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMColaboradorOcorrencia.fdqryTB_COL_OCOR.State in [dsEdit, dsInsert]) then
        DMColaboradorOcorrencia.fdqryTB_COL_OCOR.Post;
    end
    else
    if (Acao = 'E') then
    begin
      DMColaboradorOcorrencia.fdqryTB_COL_OCOR.Delete;
    end;
    if (Acao = 'C') then
    begin
      DMColaboradorOcorrencia.fdqryTB_COL_OCOR.Edit;
        DMColaboradorOcorrencia.fdqryTB_COL_OCORCOC_STATUS.AsString := 'C';
      DMColaboradorOcorrencia.fdqryTB_COL_OCOR.Post;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMColaboradorOcorrencia.fdqryTB_COL_OCOR;
      UClassAuditoria.AuditarQuery('TB_COLABORADOR_OCORRENCIA', 'OCORRÊNCIA COLABORADOR', vID, vDesc, Acao, getNow, QryAnterior, QryNovo, DMColaboradorOcorrencia.fdtrnsColaboradorOcorrencia, TGlobal.GetInstance.UsuId);
    end;
    if (DMColaboradorOcorrencia.fdtrnsColaboradorOcorrencia.Active) then
      DMColaboradorOcorrencia.fdtrnsColaboradorOcorrencia.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMColaboradorOcorrencia.fdqryTB_COL_OCOR.State in [dsEdit]) then
      DMColaboradorOcorrencia.fdqryTB_COL_OCOR.Cancel;
    if (DMColaboradorOcorrencia.fdtrnsColaboradorOcorrencia.Active) then
      DMColaboradorOcorrencia.fdtrnsColaboradorOcorrencia.Rollback;
  end;
  DMColaboradorOcorrencia.fdqryTB_COL_OCOR.Close;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  if not(Assigned(pAbertura.pTransacao)) then
    DMColaboradorOcorrencia.fdtrnsColaboradorOcorrencia.StartTransaction;
  DMColaboradorOcorrencia.fdqryTB_COL_OCOR.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMColaboradorOcorrencia.fdqryTB_COL_OCOR.Insert;

    // 3 - Buscar o ultimo sequencial
    DMColaboradorOcorrencia.fdqryTB_COL_OCORCOC_EMPRESA.AsInteger     := TGlobal.GetInstance.EmpId;
    DMColaboradorOcorrencia.fdqryTB_COL_OCORCOC_ID.AsInteger          := TGlobal.GetInstance.proximoID('TB_COLABORADOR_OCORRENCIA');
    DMColaboradorOcorrencia.fdqryTB_COL_OCORCOC_USUARIO.AsInteger     := TGlobal.GetInstance.UsuId;
    DMColaboradorOcorrencia.fdqryTB_COL_OCORCOC_STATUS.AsString       := 'A';
    DMColaboradorOcorrencia.fdqryTB_COL_OCORCOC_DT_EMISSAO.AsDateTime := getDate;
    // Se informou Colaborador
    if (pAbertura.pInteger02 > 0) then
      DMColaboradorOcorrencia.fdqryTB_COL_OCORCOC_COLABORADOR.AsInteger := pAbertura.pInteger02;


    // 4 - Preecher os campos chave

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMColaboradorOcorrencia.fdtrnsColaboradorOcorrencia;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMColaboradorOcorrencia.fdqryTB_COL_OCOR.SQL.Text;
    QryAnterior.ParamByName('coc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('coc_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

    // 2 - Colocar o dataset em modo de edição
    DMColaboradorOcorrencia.fdqryTB_COL_OCOR.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

procedure AtualizarStatusOcorrencia(pEvento: integer; pStatus: string; pTransacao: TFDTransaction);
var
   Query : TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  Query.Connection := DMBase.fdconBase;
  Query.Transaction := pTransacao;
  try
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_COLABORADOR_OCORRENCIA       ');
    Query.SQL.Add(' set COC_STATUS = :COC_STATUS           ');
    Query.SQL.Add(' where (COC_EMPRESA = :COC_EMPRESA) and ');
    Query.SQL.Add('       (COC_ID = :COC_ID)               ');

    Query.ParamByName('coc_empresa').AsInteger := tglobal.GetInstance.EmpId;
    Query.ParamByName('coc_id').AsInteger      := pEvento;
    Query.ParamByName('coc_status').AsString   := pStatus;
    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

procedure MarcarMesesOcorrencias(pMarcar: string);
begin
  DMColaboradorOcorrencia.fdqryTB_COL_OCORCOC_JANEIRO.AsString   := pMarcar;
  DMColaboradorOcorrencia.fdqryTB_COL_OCORCOC_FEVEREIRO.AsString := pMarcar;
  DMColaboradorOcorrencia.fdqryTB_COL_OCORCOC_MARCO.AsString     := pMarcar;
  DMColaboradorOcorrencia.fdqryTB_COL_OCORCOC_ABRIL.AsString     := pMarcar;
  DMColaboradorOcorrencia.fdqryTB_COL_OCORCOC_MAIO.AsString      := pMarcar;
  DMColaboradorOcorrencia.fdqryTB_COL_OCORCOC_JUNHO.AsString     := pMarcar;
  DMColaboradorOcorrencia.fdqryTB_COL_OCORCOC_JULHO.AsString     := pMarcar;
  DMColaboradorOcorrencia.fdqryTB_COL_OCORCOC_AGOSTO.AsString    := pMarcar;
  DMColaboradorOcorrencia.fdqryTB_COL_OCORCOC_SETEMBRO.AsString  := pMarcar;
  DMColaboradorOcorrencia.fdqryTB_COL_OCORCOC_OUTUBRO.AsString   := pMarcar;
  DMColaboradorOcorrencia.fdqryTB_COL_OCORCOC_NOVEMBRO.AsString  := pMarcar;
  DMColaboradorOcorrencia.fdqryTB_COL_OCORCOC_DEZEMBRO.AsString  := pMarcar;
end;

end.
