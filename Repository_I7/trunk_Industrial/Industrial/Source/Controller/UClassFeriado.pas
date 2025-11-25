unit UClassFeriado;

interface

uses UClassGlobal, DB, FireDAC.Comp.Client, UDMBase, SysUtils;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure AbrirQuery(pAbertura: TParametro);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure FinalizarCadastro(Botao, Acao: string);

  var
    QryAnterior, QryNovo: TFDQuery;

implementation

uses UDMFeriado, UClassAuditoria;

procedure AbrirQueryLista;
begin
  DMFeriado.fdqryLISTA_FERIADOS.Close;
  DMFeriado.fdqryLISTA_FERIADOS.Open();
end;

procedure FecharQueryLista;
begin
  DMFeriado.fdqryLISTA_FERIADOS.Close;
  if (DMFeriado.fdtrnsFeriado.Active) then
    DMFeriado.fdtrnsFeriado.Commit;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMFeriado.fdqryLISTA_FERIADOS.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMFeriado.fdqryLISTA_FERIADOS);
  DMFeriado.fdqryLISTA_FERIADOS.SQL.Clear;
  DMFeriado.fdqryLISTA_FERIADOS.SQL.Add(SqlPadrao);
  if (pValor <> EmptyStr) then
    DMFeriado.fdqryLISTA_FERIADOS.SQL.Add('WHERE (UPPER(' + pCampo + ') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%' + pValor, pValor))+ '%') + ')');
  DMFeriado.fdqryLISTA_FERIADOS.SQL.Add(' order by tb_feriados.fer_descricao');
//  raise Exception.Create(DMFeriado.fdqryLISTA_FERIADOS.SQL.Text);
  DMFeriado.fdqryLISTA_FERIADOS.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMFeriado.fdqryTB_FERIADOS.Close;
  DMFeriado.fdqryTB_FERIADOS.ParamByName('pfer_id').AsInteger := pAbertura.pInteger01;
  DMFeriado.fdqryTB_FERIADOS.Open;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMFeriado.fdtrnsFeriado.StartTransaction;
  DMFeriado.fdqryTB_FERIADOS.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMFeriado.fdqryTB_FERIADOS.Insert;

    // 3 - Buscar o ultimo sequencial
    DMFeriado.fdqryTB_FERIADOSFER_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_FERIADOS');

    // 4 - Preecher os campos chave
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMFeriado.fdtrnsFeriado;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMFeriado.fdqryTB_FERIADOS.SQL.Text;
    QryAnterior.ParamByName('pfer_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

    // 2 - Colocar o dataset em modo de edição
    DMFeriado.fdqryTB_FERIADOS.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vFerID, vFerDescricao: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vFerID := DMFeriado.fdqryTB_FERIADOSFER_ID.AsString;
    vFerDescricao := DMFeriado.fdqryTB_FERIADOSFER_DESCRICAO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMFeriado.fdqryTB_FERIADOS.State in [dsEdit, dsInsert]) then
        DMFeriado.fdqryTB_FERIADOS.Post;
    end
    else
    if (Acao = 'E') then
    begin
      DMFeriado.fdqryTB_FERIADOS.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMFeriado.fdqryTB_FERIADOS;
      UClassAuditoria.AuditarQuery('TB_FERIADOS', 'FERIADOS', vFerID, vFerDescricao, Acao, getNow, QryAnterior, QryNovo, DMFeriado.fdtrnsFeriado, TGlobal.GetInstance.UsuId);
    end;
    if (DMFeriado.fdtrnsFeriado.Active) then
      DMFeriado.fdtrnsFeriado.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMFeriado.fdqryTB_FERIADOS.State in [dsEdit]) then
      DMFeriado.fdqryTB_FERIADOS.Cancel;
    if (DMFeriado.fdtrnsFeriado.Active) then
      DMFeriado.fdtrnsFeriado.Rollback;
  end;
  DMFeriado.fdqryTB_FERIADOS.Close;
end;

end.
