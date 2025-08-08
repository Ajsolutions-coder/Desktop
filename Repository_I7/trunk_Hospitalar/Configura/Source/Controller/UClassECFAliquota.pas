unit UClassECFAliquota;

interface

uses UClassGlobal, System.SysUtils, FireDAC.Comp.Client, db;

  procedure AbrirQuery(pAbertura: TParametro);
  procedure AbrirQueryLista(pECF: Integer);
  procedure FecharQueryLista();
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);

  var
  QryAnterior, QryNovo: TFDQuery;

implementation

uses UDMECFAliquota, UDMBase, UClassAuditoria;

procedure AbrirQueryLista(pECF: Integer);
begin
  DMECFAliquota.fdqryLISTA_ECF_ALIQUOTA.Close;
  DMECFAliquota.fdqryLISTA_ECF_ALIQUOTA.ParamByName('ecfa_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMECFAliquota.fdqryLISTA_ECF_ALIQUOTA.ParamByName('ecfa_ecf').AsInteger := pECF;
  DMECFAliquota.fdqryLISTA_ECF_ALIQUOTA.Open();
end;

procedure FecharQueryLista;
begin
  DMECFAliquota.fdqryLISTA_ECF_ALIQUOTA.Close;
  if (DMECFAliquota.fdtrnsEcfAliquota.Active) then
    DMECFAliquota.fdtrnsEcfAliquota.Commit;
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMECFAliquota.fdqryTB_ECF_ALIQUOTA.Close;
  DMECFAliquota.fdqryTB_ECF_ALIQUOTA.ParamByName('ecfa_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMECFAliquota.fdqryTB_ECF_ALIQUOTA.ParamByName('ecfa_id').AsInteger := pAbertura.pInteger01;
  DMECFAliquota.fdqryTB_ECF_ALIQUOTA.ParamByName('ecfa_ecf').AsInteger := pAbertura.pInteger02;
  DMECFAliquota.fdqryTB_ECF_ALIQUOTA.Open;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMECFAliquota.fdtrnsEcfAliquota.StartTransaction;
  DMECFAliquota.fdqryTB_ECF_ALIQUOTA.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMECFAliquota.fdqryTB_ECF_ALIQUOTA.Insert;

    // 3 - Buscar o ultimo sequencial e empresa
    DMECFAliquota.fdqryTB_ECF_ALIQUOTAECFA_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMECFAliquota.fdqryTB_ECF_ALIQUOTAECFA_ID.AsInteger      := TGlobal.GetInstance.proximoID('TB_ECF_ALIQUOTA');
    DMECFAliquota.fdqryTB_ECF_ALIQUOTAECFA_ECF.AsInteger     := pAbertura.pInteger02;

    // 4 - Preecher os campos chave
    DMECFAliquota.fdqryTB_ECF_ALIQUOTAECFA_STATUS.AsString     := 'A';
    DMECFAliquota.fdqryTB_ECF_ALIQUOTAECFA_ICMS_ISS.AsCurrency := 0;

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);

    // Copiar Query para Auditar
    QryAnterior                                       := TFDQuery.Create(nil);
    QryAnterior.Connection                            := DMBase.fdconBase;
    QryAnterior.Transaction                           := DMECFAliquota.fdtrnsEcfAliquota;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text                              := DMECFAliquota.fdqryTB_ECF_ALIQUOTA.SQL.Text;
    QryAnterior.ParamByName('ecfa_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('ecfa_id').AsInteger      := pAbertura.pInteger01;
    QryAnterior.ParamByName('ecfa_ecf').AsInteger     := pAbertura.pInteger02;
    QryAnterior.Open;

     // 2 - Colocar o dataset em modo de edição
    DMECFAliquota.fdqryTB_ECF_ALIQUOTA.Edit;

  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vAliquotaID, vAliquotaNome: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vAliquotaID := DMECFAliquota.fdqryTB_ECF_ALIQUOTAECFA_ID.AsString;
    vAliquotaNome := ('ECF: ' + DMECFAliquota.fdqryTB_ECF_ALIQUOTAECFA_ECF.AsString + ' - ' + DMECFAliquota.fdqryTB_ECF_ALIQUOTAECFA_DESCRICAO.AsString);
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMECFAliquota.fdqryTB_ECF_ALIQUOTA.State in [dsEdit, dsInsert]) then
      begin
        // Gravar
        DMECFAliquota.fdqryTB_ECF_ALIQUOTA.Post;
      end;
    end
    else
    if (Acao = 'E') then
    begin
      DMECFAliquota.fdqryTB_ECF_ALIQUOTA.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMECFAliquota.fdqryTB_ECF_ALIQUOTA;
      UClassAuditoria.AuditarQuery('TB_ECF_ALIQUOTA', 'ECF ALIQUOTA', vAliquotaID, vAliquotaNome, Acao, Now, QryAnterior, QryNovo, DMECFAliquota.fdtrnsEcfAliquota, TGlobal.GetInstance.UsuId);
    end;
    // Comitar
    if (DMECFAliquota.fdtrnsEcfAliquota.Active) then
      DMECFAliquota.fdtrnsEcfAliquota.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMECFAliquota.fdqryTB_ECF_ALIQUOTA.State in [dsEdit]) then
      DMECFAliquota.fdqryTB_ECF_ALIQUOTA.Cancel;
    if (DMECFAliquota.fdtrnsEcfAliquota.Active) then
      DMECFAliquota.fdtrnsEcfAliquota.Rollback;
  end;
  DMECFAliquota.fdqryTB_ECF_ALIQUOTA.Close;
  // Fehar Query que mostra auditoria do registro
  UClassAuditoria.FecharQueryAuditoriaRegistro;
end;

end.
