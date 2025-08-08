unit UClassVales;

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
  UDMVales, UClassColaborador;

procedure AbrirQueryLista;
begin
  DMVales.fdqryLISTA_VALES.Close;
  DMVales.fdqryLISTA_VALES.ParamByName('pval_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMVales.fdqryLISTA_VALES.Open();
end;

procedure FecharQueryLista;
begin
  DMVales.fdqryLISTA_VALES.Close;
  if (DMVales.fdtrnsVales.Active) then
    DMVales.fdtrnsVales.Commit;
end;

procedure FiltrarQueryVales(pStatus, pNumero, pColaborador:string; pDataInicial, pDataFinal: TDate);
var
  SqlPadrao: String;
begin
  DMVales.fdqryLISTA_VALES.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMVales.fdqryLISTA_VALES);
  DMVales.fdqryLISTA_VALES.SQL.Clear;
  DMVales.fdqryLISTA_VALES.SQL.Add(SqlPadrao);
  DMVales.fdqryLISTA_VALES.SQL.Add(' where (tb_vales.val_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');

  if (pStatus <> EmptyStr) then
    DMVales.fdqryLISTA_VALES.SQL.Add(' and (tb_vales.val_status = ''' + pStatus + ''')' );

  if (pNumero <> EmptyStr) then
    DMVales.fdqryLISTA_VALES.SQL.Add(' and (tb_vales.val_id = ' + pNumero + ')' );

  if (pColaborador <> EmptyStr) then
    DMVales.fdqryLISTA_VALES.SQL.Add(' and (tb_vales.val_colaborador = ' + pColaborador + ')' );

  if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial)) then
    DMVales.fdqryLISTA_VALES.SQL.Add(' and (tb_vales.val_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );

  DMVales.fdqryLISTA_VALES.SQL.Add(' order by tb_vales.val_id desc');
  DMVales.fdqryLISTA_VALES.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMVales.fdqryTB_VALES.Close;
  DMVales.fdqryTB_VALES.ParamByName('pval_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMVales.fdqryTB_VALES.ParamByName('pval_id').AsInteger := pAbertura.pInteger01;
  DMVales.fdqryTB_VALES.Open;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vValeID, vValeNome: string; // Variavel para armazenar ID e Nome para Auditoria
  vColaborador : TColaborador;
begin
  if (Botao = 'CON') then
  begin
    vColaborador := UClassColaborador.RetornarDadosColaborador(DMVales.fdqryTB_VALESVAL_COLABORADOR.AsInteger);
    vValeID   := DMVales.fdqryTB_VALESVAL_ID.AsString;
    vValeNome := vColaborador.ColNome;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMVales.fdqryTB_VALES.State in [dsEdit, dsInsert]) then
        DMVales.fdqryTB_VALES.Post;
    end
    else
    if (Acao = 'E') then
    begin
      DMVales.fdqryTB_VALES.Delete;
    end;
    if (Acao = 'C') then
    begin
      DMVales.fdqryTB_VALES.Edit;
        DMVales.fdqryTB_VALESVAL_STATUS.AsString := 'C';
      DMVales.fdqryTB_VALES.Post;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMVales.fdqryTB_VALES;
      UClassAuditoria.AuditarQuery('TB_VALES', 'VALES COLABORADOR', vValeID, vValeNome, Acao, getNow, QryAnterior, QryNovo, DMVales.fdtrnsVales, TGlobal.GetInstance.UsuId);
    end;
    if (DMVales.fdtrnsVales.Active) then
      DMVales.fdtrnsVales.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMVales.fdqryTB_VALES.State in [dsEdit]) then
      DMVales.fdqryTB_VALES.Cancel;
    if (DMVales.fdtrnsVales.Active) then
      DMVales.fdtrnsVales.Rollback;
  end;
  DMVales.fdqryTB_VALES.Close;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMVales.fdtrnsVales.StartTransaction;
  DMVales.fdqryTB_VALES.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMVales.fdqryTB_VALES.Insert;

    // 3 - Buscar o ultimo sequencial
    DMVales.fdqryTB_VALESVAL_EMPRESA.AsInteger     := TGlobal.GetInstance.EmpId;
    DMVales.fdqryTB_VALESVAL_ID.AsInteger          := TGlobal.GetInstance.proximoID('TB_VALES');
    DMVales.fdqryTB_VALESVAL_DT_EMISSAO.AsDateTime := getDate;
    DMVales.fdqryTB_VALESVAL_STATUS.AsString       := 'A';
    DMVales.fdqryTB_VALESVAL_USUARIO.AsInteger     := TGlobal.GetInstance.UsuId;

    // 4 - Preecher os campos chave

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMVales.fdtrnsVales;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMVales.fdqryTB_VALES.SQL.Text;
    QryAnterior.ParamByName('pval_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('pval_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

    // 2 - Colocar o dataset em modo de edição
    DMVales.fdqryTB_VALES.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

end.
