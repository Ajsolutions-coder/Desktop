unit UClassHospedagemValor;

interface

uses UClassGlobal, DB, FireDAC.Comp.Client, UDMBase, SysUtils;

  procedure AbrirQueryLista(pAbertura: TParametro);
  procedure FecharQueryLista();
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);

  var
    // Querys para Lançar a Auditoria
    QryAnterior, QryNovo: TFDQuery;

implementation

uses UClassAuditoria, UDMHospedagemValores;

procedure AbrirQueryLista(pAbertura: TParametro);
begin
  DMHospedagemValores.fdqryLISTA_HOSP_VALORES.ParamByName('hosv_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMHospedagemValores.fdqryLISTA_HOSP_VALORES.ParamByName('hosv_hospedagem').AsInteger := pAbertura.pInteger01;
  DMHospedagemValores.fdqryLISTA_HOSP_VALORES.Open();
end;

procedure FecharQueryLista;
begin
  DMHospedagemValores.fdqryLISTA_HOSP_VALORES.Close;
  if (DMHospedagemValores.fdtrnsHospValores.Active) then
    DMHospedagemValores.fdtrnsHospValores.Commit;
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMHospedagemValores.fdqryTB_HOSP_VALORES.Close;
  DMHospedagemValores.fdqryTB_HOSP_VALORES.ParamByName('hosv_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMHospedagemValores.fdqryTB_HOSP_VALORES.ParamByName('hosv_hospedagem').AsInteger := pAbertura.pInteger01;
  DMHospedagemValores.fdqryTB_HOSP_VALORES.ParamByName('hosv_data_valor').AsDate := pAbertura.pData01;
  DMHospedagemValores.fdqryTB_HOSP_VALORES.Open;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vHospID, vHospData: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vHospID := DMHospedagemValores.fdqryTB_HOSP_VALORESHOSV_HOSPEDAGEM.AsString;
    vHospData := DMHospedagemValores.fdqryTB_HOSP_VALORESHOSV_DATA_VALOR.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMHospedagemValores.fdqryTB_HOSP_VALORES.State in [dsEdit, dsInsert]) then
        DMHospedagemValores.fdqryTB_HOSP_VALORES.Post;
    end
    else
    if (Acao = 'E') then
    begin
      DMHospedagemValores.fdqryTB_HOSP_VALORES.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMHospedagemValores.fdqryTB_HOSP_VALORES;
      UClassAuditoria.AuditarQuery('TB_HOSP_VALORES', 'HOSPEGAGEM VALORES', vHospID, vHospData, Acao, getNow, QryAnterior, QryNovo, DMHospedagemValores.fdtrnsHospValores, TGlobal.GetInstance.UsuId);
    end;
    if (DMHospedagemValores.fdtrnsHospValores.Active) then
      DMHospedagemValores.fdtrnsHospValores.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMHospedagemValores.fdqryTB_HOSP_VALORES.State in [dsEdit]) then
      DMHospedagemValores.fdqryTB_HOSP_VALORES.Cancel;
    if (DMHospedagemValores.fdtrnsHospValores.Active) then
      DMHospedagemValores.fdtrnsHospValores.Rollback;
  end;
  DMHospedagemValores.fdqryTB_HOSP_VALORES.Close;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMHospedagemValores.fdtrnsHospValores.StartTransaction;
  DMHospedagemValores.fdqryTB_HOSP_VALORES.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMHospedagemValores.fdqryTB_HOSP_VALORES.Insert;

    // 3 - Buscar o ultimo sequencial
    DMHospedagemValores.fdqryTB_HOSP_VALORESHOSV_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMHospedagemValores.fdqryTB_HOSP_VALORESHOSV_HOSPEDAGEM.AsInteger := pAbertura.pInteger01;
    DMHospedagemValores.fdqryTB_HOSP_VALORESHOSV_DATA_VALOR.AsDateTime := getNow;

    // 4 - Preecher os campos chave

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMHospedagemValores.fdqryTB_HOSP_VALORES.Edit;

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMHospedagemValores.fdtrnsHospValores;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMHospedagemValores.fdqryTB_HOSP_VALORES.SQL.Text;
    QryAnterior.ParamByName('hosv_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('hosv_hospedagem').AsInteger := pAbertura.pInteger01;
    QryAnterior.ParamByName('hosv_data_valor').AsDate := pAbertura.pData01;
    QryAnterior.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

end.
