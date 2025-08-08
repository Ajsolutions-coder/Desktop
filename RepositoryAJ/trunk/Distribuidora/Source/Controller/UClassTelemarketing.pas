unit UClassTelemarketing;

interface

uses UClassGlobal, DB, FireDAC.Comp.Client, UDMBase, SysUtils;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure AbrirQuery(pAbertura: TParametro);
  procedure FiltrarQuery(pStatus, pUsuario, pCliente, pContato, pCategoria, pSoftware, pVersao, pFormulario, pLocal, pTipoData: string; pDtInicio, pDtFim: TDate);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure FinalizarCadastro(Botao, Acao: string);

  var
    QryAnterior, QryNovo: TFDQuery;

implementation

uses UClassAuditoria, UDMTelemarketing;

procedure AbrirQueryLista;
begin
  DMTelemarketing.fdqryLISTA_TELEMARKETING.Close();
  DMTelemarketing.fdqryLISTA_TELEMARKETING.ParamByName('tmk_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMTelemarketing.fdqryLISTA_TELEMARKETING.Open();
end;

procedure FecharQueryLista;
begin
  DMTelemarketing.fdqryLISTA_TELEMARKETING.Close;
end;

procedure FiltrarQuery(pStatus, pUsuario, pCliente, pContato, pCategoria, pSoftware, pVersao, pFormulario, pLocal, pTipoData: string; pDtInicio, pDtFim: TDate);
var
  SqlPadrao: String;
begin
  DMTelemarketing.fdqryLISTA_TELEMARKETING.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMTelemarketing.fdqryLISTA_TELEMARKETING);
  DMTelemarketing.fdqryLISTA_TELEMARKETING.SQL.Clear;
  DMTelemarketing.fdqryLISTA_TELEMARKETING.SQL.Add(SqlPadrao);
  DMTelemarketing.fdqryLISTA_TELEMARKETING.SQL.Add(' where (tb_telemarketing.tmk_empresa = :tmk_empresa )');

  if (pCliente <> EmptyStr) then
    DMTelemarketing.fdqryLISTA_TELEMARKETING.SQL.Add(' and (tb_telemarketing.tmk_cliente = ' + pCliente + ')' );

  DMTelemarketing.fdqryLISTA_TELEMARKETING.SQL.Add(' order by tb_telemarketing.tmk_id desc');
  DMTelemarketing.fdqryLISTA_TELEMARKETING.ParamByName('tmk_empresa').AsInteger := TGlobal.FInstance.GetInstance.EmpId;
  DMTelemarketing.fdqryLISTA_TELEMARKETING.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMTelemarketing.fdqryTB_TELEMARKETING.Close;
  DMTelemarketing.fdqryTB_TELEMARKETING.ParamByName('tmk_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMTelemarketing.fdqryTB_TELEMARKETING.ParamByName('tmk_id').AsInteger := pAbertura.pInteger01;
  DMTelemarketing.fdqryTB_TELEMARKETING.Open;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMTelemarketing.fdtrnsTelemarketing.StartTransaction;
  DMTelemarketing.fdqryTB_TELEMARKETING.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMTelemarketing.fdqryTB_TELEMARKETING.Insert;

    // 3 - Buscar o ultimo sequencial
    DMTelemarketing.fdqryTB_TELEMARKETINGTMK_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMTelemarketing.fdqryTB_TELEMARKETINGTMK_ID.AsInteger      := TGlobal.GetInstance.proximoID('TB_TELEMARKETING');

    // 4 - Preecher os campos chave
    //DMTelemarketing.fdqryTB_TELEMARKETINGTMK_STATUS.AsString          := 'A';
    //DMTelemarketing.fdqryTB_TELEMARKETINGTMK_USUARIO.AsInteger        := TGlobal.GetInstance.UsuId;
    //DMTelemarketing.fdqryTB_TELEMARKETINGTMK_DT_LANCAMENTO.AsDateTime := getNow;
    //DMTelemarketing.fdqryTB_TELEMARKETINGTMK_DT_INICIO.AsDateTime     := getDate;
    DMTelemarketing.fdqryTB_TELEMARKETINGTMK_HORA.AsDateTime            := getNow;

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMTelemarketing.fdtrnsTelemarketing;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMTelemarketing.fdqryTB_TELEMARKETING.SQL.Text;
    QryAnterior.ParamByName('tmk_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('tmk_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

    // 2 - Colocar o dataset em modo de edição
    DMTelemarketing.fdqryTB_TELEMARKETING.Edit;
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
  vCorID := DMTelemarketing.fdqryTB_TELEMARKETINGTMK_ID.AsString;
  vCorDesc := DMTelemarketing.fdqryTB_TELEMARKETINGTMK_ID.AsString;
  if (Botao = 'ESP') then
  begin
    //DMTelemarketing.fdqryTB_TELEMARKETINGSUP_STATUS.AsString := 'E';
    if (DMTelemarketing.fdqryTB_TELEMARKETING.State in [dsEdit, dsInsert]) then
      DMTelemarketing.fdqryTB_TELEMARKETING.Post;
    if (DMTelemarketing.fdtrnsTelemarketing.Active) then
      DMTelemarketing.fdtrnsTelemarketing.Commit;
  end
  else
  if (Botao = 'CON') then
  begin

    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (Acao = 'I') or (Acao = 'A') then
      begin
        DMTelemarketing.fdqryTB_TELEMARKETINGTMK_EMISSAO.AsDateTime := getDate;
        //DMTelemarketing.fdqryTB_TELEMARKETINGTMK_HR_TERMINO.AsDateTime := getNow;
        //DMTelemarketing.fdqryTB_TELEMARKETINGTMK_STATUS.AsString := 'F';
      end;
      if (DMTelemarketing.fdqryTB_TELEMARKETING.State in [dsEdit, dsInsert]) then
        DMTelemarketing.fdqryTB_TELEMARKETING.Post;
    end
    else
    if (Acao = 'E') then
    begin
      DMTelemarketing.fdqryTB_TELEMARKETING.Delete;
    end
    else
    if (Acao = 'C') then
    begin
      DMTelemarketing.fdqryTB_TELEMARKETING.Edit;
      //DMTelemarketing.fdqryTB_TELEMARKETINGTMK_STATUS.AsString := 'C';
      if (DMTelemarketing.fdqryTB_TELEMARKETING.State in [dsEdit, dsInsert]) then
        DMTelemarketing.fdqryTB_TELEMARKETING.Post;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMTelemarketing.fdqryTB_TELEMARKETING;
      UClassAuditoria.AuditarQuery('TB_TELEMARKETING', 'TELEMARKETING', vCorID, vCorDesc, Acao, getNow, QryAnterior, QryNovo, DMTelemarketing.fdtrnsTelemarketing, TGlobal.GetInstance.UsuId);
    end;
    if (DMTelemarketing.fdtrnsTelemarketing.Active) then
      DMTelemarketing.fdtrnsTelemarketing.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMTelemarketing.fdqryTB_TELEMARKETING.State in [dsEdit]) then
      DMTelemarketing.fdqryTB_TELEMARKETING.Cancel;
    if (DMTelemarketing.fdtrnsTelemarketing.Active) then
      DMTelemarketing.fdtrnsTelemarketing.Rollback;
  end;
  DMTelemarketing.fdqryTB_TELEMARKETING.Close;
end;


end.
