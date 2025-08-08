unit UClassColaboradorOcorrencia;

interface

uses UClassGlobal, DB, FireDAC.Comp.Client, UDMBase, SysUtils;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQueryVales(pStatus, pNumero, pColaborador:string; pDataInicial, pDataFinal: TDate);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  var
    QryAnterior, QryNovo: TFDQuery;

implementation

uses UClassAuditoria, UClassEmpresa, UDMEmpresa,
  UDMColaboradorOcorrencia, UClassColaborador;

procedure AbrirQueryLista;
begin
  DMColaboradorOcorrencia.fdqryLISTA_COL_OCOR.Close;
  DMColaboradorOcorrencia.fdqryLISTA_COL_OCOR.ParamByName('pval_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMColaboradorOcorrencia.fdqryLISTA_COL_OCOR.Open();
end;

procedure FecharQueryLista;
begin
  DMColaboradorOcorrencia.fdqryLISTA_COL_OCOR.Close;
  if (DMColaboradorOcorrencia.fdtrnsColaboradorOcorrencia.Active) then
    DMColaboradorOcorrencia.fdtrnsColaboradorOcorrencia.Commit;
end;

procedure FiltrarQueryVales(pStatus, pNumero, pColaborador:string; pDataInicial, pDataFinal: TDate);
var
  SqlPadrao: String;
begin
  DMColaboradorOcorrencia.fdqryLISTA_COL_OCOR.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMColaboradorOcorrencia.fdqryLISTA_COL_OCOR);
  DMColaboradorOcorrencia.fdqryLISTA_COL_OCOR.SQL.Clear;
  DMColaboradorOcorrencia.fdqryLISTA_COL_OCOR.SQL.Add(SqlPadrao);
  DMColaboradorOcorrencia.fdqryLISTA_COL_OCOR.SQL.Add(' where (tb_vales.val_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');

  if (pStatus <> EmptyStr) then
    DMColaboradorOcorrencia.fdqryLISTA_COL_OCOR.SQL.Add(' and (tb_vales.val_status = ''' + pStatus + ''')' );

  if (pNumero <> EmptyStr) then
    DMColaboradorOcorrencia.fdqryLISTA_COL_OCOR.SQL.Add(' and (tb_vales.val_id = ' + pNumero + ')' );

  if (pColaborador <> EmptyStr) then
    DMColaboradorOcorrencia.fdqryLISTA_COL_OCOR.SQL.Add(' and (tb_vales.val_colaborador = ' + pColaborador + ')' );

  if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial)) then
    DMColaboradorOcorrencia.fdqryLISTA_COL_OCOR.SQL.Add(' and (tb_vales.val_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );

  DMColaboradorOcorrencia.fdqryLISTA_COL_OCOR.SQL.Add(' order by tb_vales.val_id desc');
  DMColaboradorOcorrencia.fdqryLISTA_COL_OCOR.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMColaboradorOcorrencia.fdqryTB_COL_OCOR.Close;
  DMColaboradorOcorrencia.fdqryTB_COL_OCOR.ParamByName('pcoc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMColaboradorOcorrencia.fdqryTB_COL_OCOR.ParamByName('pcoc_id').AsInteger := pAbertura.pInteger01;
  DMColaboradorOcorrencia.fdqryTB_COL_OCOR.Open;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vValeID, vValeNome: string; // Variavel para armazenar ID e Nome para Auditoria
  vColaborador : TColaborador;
begin
  if (Botao = 'CON') then
  begin
    vColaborador := UClassColaborador.RetornarDadosColaborador(DMColaboradorOcorrencia.fdqryTB_COL_OCORCOC_COLABORADOR.AsInteger);
    vValeID   := DMColaboradorOcorrencia.fdqryTB_COL_OCORCOC_ID.AsString;
    vValeNome := vColaborador.ColNome;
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
      UClassAuditoria.AuditarQuery('TB_VALES', 'VALES COLABORADOR', vValeID, vValeNome, Acao, getNow, QryAnterior, QryNovo, DMColaboradorOcorrencia.fdtrnsColaboradorOcorrencia, TGlobal.GetInstance.UsuId);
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
    DMColaboradorOcorrencia.fdqryTB_COL_OCORCOC_STATUS.AsString       := 'A';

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
    QryAnterior.ParamByName('pval_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('pval_id').AsInteger := pAbertura.pInteger01;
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

end.
