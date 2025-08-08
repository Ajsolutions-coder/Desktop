unit UClassSuporteTecnico;

interface

uses UClassGlobal, UDMSuporteTecnico, DB, FireDAC.Comp.Client, UDMBase, SysUtils;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure AbrirQuery(pAbertura: TParametro);
  procedure FiltrarQuery(pStatus, pUsuario, pCliente, pContato, pCategoria, pSoftware, pVersao, pFormulario, pLocal, pTipoData: string; pDtInicio, pDtFim: TDate);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure FinalizarCadastro(Botao, Acao: string);

  var
    QryAnterior, QryNovo: TFDQuery;

implementation

uses UClassAuditoria;

procedure AbrirQueryLista;
begin
  DMSuporteTecnico.fdqryLISTA_SUPORTE_TECNICO.Close();
  DMSuporteTecnico.fdqryLISTA_SUPORTE_TECNICO.ParamByName('sup_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSuporteTecnico.fdqryLISTA_SUPORTE_TECNICO.ParamByName('sup_usuario').AsInteger := TGlobal.GetInstance.UsuId;
  DMSuporteTecnico.fdqryLISTA_SUPORTE_TECNICO.ParamByName('sup_dt_inicio').AsDate  := getDate;
  DMSuporteTecnico.fdqryLISTA_SUPORTE_TECNICO.Open();
end;

procedure FecharQueryLista;
begin
  DMSuporteTecnico.fdqryLISTA_SUPORTE_TECNICO.Close;
end;

procedure FiltrarQuery(pStatus, pUsuario, pCliente, pContato, pCategoria, pSoftware, pVersao, pFormulario, pLocal, pTipoData: string; pDtInicio, pDtFim: TDate);
var
  SqlPadrao: String;
begin
  DMSuporteTecnico.fdqryLISTA_SUPORTE_TECNICO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMSuporteTecnico.fdqryLISTA_SUPORTE_TECNICO);
  DMSuporteTecnico.fdqryLISTA_SUPORTE_TECNICO.SQL.Clear;
  DMSuporteTecnico.fdqryLISTA_SUPORTE_TECNICO.SQL.Add(SqlPadrao);
  DMSuporteTecnico.fdqryLISTA_SUPORTE_TECNICO.SQL.Add(' where (tb_suporte_tecnico.sup_empresa = :sup_empresa )');
  //Status venda
  if (pStatus <> EmptyStr) then
    DMSuporteTecnico.fdqryLISTA_SUPORTE_TECNICO.SQL.Add(' and (tb_suporte_tecnico.sup_status = ' + QuotedStr(pStatus) + ')' );
  //Código pedido do cliente
  if (pUsuario <> EmptyStr) then
    DMSuporteTecnico.fdqryLISTA_SUPORTE_TECNICO.SQL.Add(' and (tb_suporte_tecnico.sup_usuario = ' + pUsuario + ')' );
    //Cliente
  if (pCliente <> EmptyStr) then
    DMSuporteTecnico.fdqryLISTA_SUPORTE_TECNICO.SQL.Add(' and (tb_suporte_tecnico.sup_cliente = ' + pCliente + ')' );
    //Contato
  if (pContato <> EmptyStr) then
    DMSuporteTecnico.fdqryLISTA_SUPORTE_TECNICO.SQL.Add(' and (tb_suporte_tecnico.sup_contato = ' + pContato + ')' );
    //Categoria
  if (pCategoria <> EmptyStr) then
    DMSuporteTecnico.fdqryLISTA_SUPORTE_TECNICO.SQL.Add(' and (tb_suporte_tecnico.sup_categoria = ' + QuotedStr(pCategoria) + ')' );
    //software
  if (pSoftware <> EmptyStr) then
    DMSuporteTecnico.fdqryLISTA_SUPORTE_TECNICO.SQL.Add(' and (tb_suporte_tecnico.sup_software = ' + QuotedStr(pSoftware) + ')' );
    //Versao
  if (pVersao <> EmptyStr) then
    DMSuporteTecnico.fdqryLISTA_SUPORTE_TECNICO.SQL.Add(' and (tb_suporte_tecnico.sup_versao = ' + QuotedStr(pVersao) + ')' );
    //Formulario
  if (pFormulario <> EmptyStr) then
    DMSuporteTecnico.fdqryLISTA_SUPORTE_TECNICO.SQL.Add(' and (tb_suporte_tecnico.sup_formulario = ' + pFormulario + ')' );
    //Local
  if (pLocal <> EmptyStr) then
    DMSuporteTecnico.fdqryLISTA_SUPORTE_TECNICO.SQL.Add(' and (tb_suporte_tecnico.sup_local = ' + QuotedStr(pLocal) + ')' );

  if ((pDtInicio  > 0) and (pDtFim >= pDtInicio)) then
  begin
    // Data de inicio do Suporte
    if (pTipoData = 'INICIO') then
      DMSuporteTecnico.fdqryLISTA_SUPORTE_TECNICO.SQL.Add(' and (tb_suporte_tecnico.sup_dt_inicio between ' + TGlobal.GetInstance.DataSQL(pDtInicio) + ' and ' + TGlobal.GetInstance.DataSQL(pDtFim) + ')' )
    else
    //Data de termino do Suporte
    if (pTipoData = 'TERMINO') then
      DMSuporteTecnico.fdqryLISTA_SUPORTE_TECNICO.SQL.Add(' and (tb_suporte_tecnico.sup_dt_termino between ' + TGlobal.GetInstance.DataSQL(pDtInicio) + ' and ' + TGlobal.GetInstance.DataSQL(pDtFim) + ')' );

  end;
  DMSuporteTecnico.fdqryLISTA_SUPORTE_TECNICO.SQL.Add(' order by tb_suporte_tecnico.sup_id desc');
  DMSuporteTecnico.fdqryLISTA_SUPORTE_TECNICO.ParamByName('sup_empresa').AsInteger := TGlobal.FInstance.GetInstance.EmpId;
  DMSuporteTecnico.fdqryLISTA_SUPORTE_TECNICO.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMSuporteTecnico.fdqryTB_SUPORTE_TECNICO.Close;
  DMSuporteTecnico.fdqryTB_SUPORTE_TECNICO.ParamByName('sup_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSuporteTecnico.fdqryTB_SUPORTE_TECNICO.ParamByName('sup_id').AsInteger := pAbertura.pInteger01;
  DMSuporteTecnico.fdqryTB_SUPORTE_TECNICO.Open;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMSuporteTecnico.fdtrnsSuporteTecnico.StartTransaction;
  DMSuporteTecnico.fdqryTB_SUPORTE_TECNICO.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMSuporteTecnico.fdqryTB_SUPORTE_TECNICO.Insert;

    // 3 - Buscar o ultimo sequencial
    DMSuporteTecnico.fdqryTB_SUPORTE_TECNICOSUP_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMSuporteTecnico.fdqryTB_SUPORTE_TECNICOSUP_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_SUPORTE_TECNICO');

    // 4 - Preecher os campos chave
    DMSuporteTecnico.fdqryTB_SUPORTE_TECNICOSUP_STATUS.AsString := 'A';
    DMSuporteTecnico.fdqryTB_SUPORTE_TECNICOSUP_USUARIO.AsInteger := TGlobal.GetInstance.UsuId;
    DMSuporteTecnico.fdqryTB_SUPORTE_TECNICOSUP_DT_LANCAMENTO.AsDateTime := getNow;
    DMSuporteTecnico.fdqryTB_SUPORTE_TECNICOSUP_DT_INICIO.AsDateTime := getDate;
    DMSuporteTecnico.fdqryTB_SUPORTE_TECNICOSUP_HR_INICIO.AsDateTime := getNow;


  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMSuporteTecnico.fdtrnsSuporteTecnico;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMSuporteTecnico.fdqryTB_SUPORTE_TECNICO.SQL.Text;
    QryAnterior.ParamByName('sup_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('sup_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

    // 2 - Colocar o dataset em modo de edição
    DMSuporteTecnico.fdqryTB_SUPORTE_TECNICO.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vCorID, vCorDesc: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  vCorID := DMSuporteTecnico.fdqryTB_SUPORTE_TECNICOSUP_ID.AsString;
  vCorDesc := DMSuporteTecnico.fdqryTB_SUPORTE_TECNICOSUP_ID.AsString;
  if (Botao = 'ESP') then
  begin
    DMSuporteTecnico.fdqryTB_SUPORTE_TECNICOSUP_STATUS.AsString := 'E';
    if (DMSuporteTecnico.fdqryTB_SUPORTE_TECNICO.State in [dsEdit, dsInsert]) then
      DMSuporteTecnico.fdqryTB_SUPORTE_TECNICO.Post;
    if (DMSuporteTecnico.fdtrnsSuporteTecnico.Active) then
      DMSuporteTecnico.fdtrnsSuporteTecnico.Commit;
  end
  else
  if (Botao = 'CON') then
  begin

    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (Acao = 'I') or (Acao = 'A') then
      begin
        DMSuporteTecnico.fdqryTB_SUPORTE_TECNICOSUP_DT_TERMINO.AsDateTime := getDate;
        DMSuporteTecnico.fdqryTB_SUPORTE_TECNICOSUP_HR_TERMINO.AsDateTime := getNow;
        DMSuporteTecnico.fdqryTB_SUPORTE_TECNICOSUP_STATUS.AsString := 'F';
      end;
      if (DMSuporteTecnico.fdqryTB_SUPORTE_TECNICO.State in [dsEdit, dsInsert]) then
        DMSuporteTecnico.fdqryTB_SUPORTE_TECNICO.Post;
    end
    else
    if (Acao = 'E') then
    begin
      DMSuporteTecnico.fdqryTB_SUPORTE_TECNICO.Delete;
    end
    else
    if (Acao = 'C') then
    begin
      DMSuporteTecnico.fdqryTB_SUPORTE_TECNICO.Edit;
      DMSuporteTecnico.fdqryTB_SUPORTE_TECNICOSUP_STATUS.AsString := 'C';
      if (DMSuporteTecnico.fdqryTB_SUPORTE_TECNICO.State in [dsEdit, dsInsert]) then
        DMSuporteTecnico.fdqryTB_SUPORTE_TECNICO.Post;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMSuporteTecnico.fdqryTB_SUPORTE_TECNICO;
      UClassAuditoria.AuditarQuery('TB_SUPORTE_TECNICO', 'SUPORTE TECNICO', vCorID, vCorDesc, Acao, getNow, QryAnterior, QryNovo, DMSuporteTecnico.fdtrnsSuporteTecnico, TGlobal.GetInstance.UsuId);
    end;
    if (DMSuporteTecnico.fdtrnsSuporteTecnico.Active) then
      DMSuporteTecnico.fdtrnsSuporteTecnico.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMSuporteTecnico.fdqryTB_SUPORTE_TECNICO.State in [dsEdit]) then
      DMSuporteTecnico.fdqryTB_SUPORTE_TECNICO.Cancel;
    if (DMSuporteTecnico.fdtrnsSuporteTecnico.Active) then
      DMSuporteTecnico.fdtrnsSuporteTecnico.Rollback;
  end;
  DMSuporteTecnico.fdqryTB_SUPORTE_TECNICO.Close;
end;




end.
