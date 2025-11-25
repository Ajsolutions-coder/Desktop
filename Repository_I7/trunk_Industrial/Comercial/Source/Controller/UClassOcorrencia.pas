unit UClassOcorrencia;

interface

uses UClassGlobal, System.SysUtils, FireDAC.Comp.Client, db;

procedure AbrirQueryLista();
procedure FecharQueryLista();
procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
procedure FinalizarCadastro(Botao, Acao: string);
procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);

implementation

uses UDMBase, UClassAuditoria, UDMOcorrencia;

var
  QryAnterior, QryNovo: TFDQuery;


procedure AbrirQueryLista;
begin
  DMOcorrencia.fdqryLISTA_OCORRENCIA.ParamByName('poco_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOcorrencia.fdqryLISTA_OCORRENCIA.Open();
end;

procedure FecharQueryLista;
begin
  DMOcorrencia.fdqryLISTA_OCORRENCIA.Close;
  if (DMOcorrencia.fdtrnsOcorrencia.Active) then
    DMOcorrencia.fdtrnsOcorrencia.Commit;
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMOcorrencia.fdqryTB_OCORRENCIA.Close;
  DMOcorrencia.fdqryTB_OCORRENCIA.ParamByName('poco_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOcorrencia.fdqryTB_OCORRENCIA.ParamByName('poco_id').AsInteger := pAbertura.pInteger01;
  DMOcorrencia.fdqryTB_OCORRENCIA.Open;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMOcorrencia.fdtrnsOcorrencia.StartTransaction;
  DMOcorrencia.fdqryTB_OCORRENCIA.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMOcorrencia.fdqryTB_OCORRENCIA.Insert;

    // 3 - Buscar o ultimo sequencial e empresa
    DMOcorrencia.fdqryTB_OCORRENCIAOCO_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMOcorrencia.fdqryTB_OCORRENCIAOCO_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_OCORRENCIA');

    // 4 - Preecher os campos chave
    DMOcorrencia.fdqryTB_OCORRENCIAOCO_STATUS.AsString := 'A';
    DMOcorrencia.fdqryTB_OCORRENCIAOCO_VALOR.AsInteger := 0;
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMOcorrencia.fdtrnsOcorrencia;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMOcorrencia.fdqryTB_OCORRENCIA.SQL.Text;
    QryAnterior.ParamByName('poco_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('poco_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

     // 2 - Colocar o dataset em modo de edição
    DMOcorrencia.fdqryTB_OCORRENCIA.Edit;

  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vOcorrenciaID, vOcorrenciaNome: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vOcorrenciaID := DMOcorrencia.fdqryTB_OCORRENCIAOCO_ID.AsString;
    vOcorrenciaNome := DMOcorrencia.fdqryTB_OCORRENCIAOCO_DESCRICAO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMOcorrencia.fdqryTB_OCORRENCIA.State in [dsEdit, dsInsert]) then
      begin
        // Gravar
        DMOcorrencia.fdqryTB_OCORRENCIA.Post;
      end;
    end
    else
    if (Acao = 'E') then
    begin
      DMOcorrencia.fdqryTB_OCORRENCIA.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMOcorrencia.fdqryTB_OCORRENCIA;
      UClassAuditoria.AuditarQuery('TB_OCORRENCIA', 'OCORRÊNCIA', vOcorrenciaID, vOcorrenciaNome, Acao, getNow, QryAnterior, QryNovo, DMOcorrencia.fdtrnsOcorrencia, TGlobal.GetInstance.UsuId);
    end;
    // Comitar
    if (DMOcorrencia.fdtrnsOcorrencia.Active) then
      DMOcorrencia.fdtrnsOcorrencia.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMOcorrencia.fdqryTB_OCORRENCIA.State in [dsEdit]) then
      DMOcorrencia.fdqryTB_OCORRENCIA.Cancel;
    if (DMOcorrencia.fdtrnsOcorrencia.Active) then
      DMOcorrencia.fdtrnsOcorrencia.Rollback;
  end;
  DMOcorrencia.fdqryTB_OCORRENCIA.Close;
  // Fehar Query que mostra auditoria do registro
  UClassAuditoria.FecharQueryAuditoriaRegistro;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMOcorrencia.fdqryLISTA_OCORRENCIA.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMOcorrencia.fdqryLISTA_OCORRENCIA);
  DMOcorrencia.fdqryLISTA_OCORRENCIA.SQL.Clear;
  DMOcorrencia.fdqryLISTA_OCORRENCIA.SQL.Add(SqlPadrao);
  DMOcorrencia.fdqryLISTA_OCORRENCIA.SQL.Add(' where (tb_ocorrencia.oco_empresa = '+IntToStr(TGlobal.GetInstance.EmpId)+' )');
  if (pValor <> EmptyStr) then
    DMOcorrencia.fdqryLISTA_OCORRENCIA.SQL.Add(' and (UPPER('+ pCampo +') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+ pValor, pValor))+ '%')+')');
  DMOcorrencia.fdqryLISTA_OCORRENCIA.SQL.Add(' order by tb_ocorrencia.coc_id desc ');
  DMOcorrencia.fdqryLISTA_OCORRENCIA.Open();
end;

end.
