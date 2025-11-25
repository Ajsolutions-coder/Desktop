unit UClassEstado;

interface

uses UClassGlobal, DB, FireDAC.Comp.Client, UDMBase, SysUtils;

  procedure AbrirQuery(pAbertura: TParametro);
  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  function ProximoID: Integer;


  var
    QryAnterior, QryNovo: TFDQuery;

implementation

uses UDMEstado, UClassAuditoria;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMEstado.fdqryTB_ESTADO.Close;
  DMEstado.fdqryTB_ESTADO.ParamByName('est_id').AsInteger := pAbertura.pInteger01;
  DMEstado.fdqryTB_ESTADO.Open;

  DMEstado.fdqryLISTA_PAIS.Close;
  DMEstado.fdqryLISTA_PAIS.Open();
end;

procedure AbrirQueryLista;
begin
  DMEstado.fdqryLISTA_ESTADO.Close;
  DMEstado.fdqryLISTA_ESTADO.Open();
end;

procedure FecharQueryLista;
begin
  DMEstado.fdqryLISTA_ESTADO.Close;
  if (DMEstado.fdtrnsEstado.Active) then
    DMEstado.fdtrnsEstado.Commit;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMEstado.fdqryLISTA_ESTADO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMEstado.fdqryLISTA_ESTADO);
  DMEstado.fdqryLISTA_ESTADO.SQL.Clear;
  DMEstado.fdqryLISTA_ESTADO.SQL.Add(SqlPadrao);
  if (pValor <> EmptyStr) then
    DMEstado.fdqryLISTA_ESTADO.SQL.Add(' where (UPPER(' + pCampo + ') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%' + pValor, pValor))+ '%') + ')');
  DMEstado.fdqryLISTA_ESTADO.SQL.Add(' order by tb_estado.est_nome');
  DMEstado.fdqryLISTA_ESTADO.Open();
end;

function ProximoID: Integer;
var
  Query: TFDQuery;
  proximo_id: Integer;
begin
  proximo_id := 1;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMEstado.fdtrnsEstado;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select max(tb_estado.est_id) + 1 PROXIMO_ID from tb_estado ');
    Query.Open;
    if (Query.RecordCount > 0)and(Query.FieldByName('PROXIMO_ID').AsInteger <>0) then
      proximo_id := Query.FieldByName('PROXIMO_ID').AsInteger;
    if (DMEstado.fdtrnsEstado.Active) then
      DMEstado.fdtrnsEstado.Commit;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := proximo_id;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMEstado.fdtrnsEstado.StartTransaction;
  DMEstado.fdqryTB_ESTADO.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMEstado.fdqryTB_ESTADO.Insert;

    // 3 - Buscar o ultimo sequencial
    DMEstado.fdqryTB_ESTADOEST_ID.AsInteger := ProximoID();

    // 4 - Preecher os campos chave

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMEstado.fdtrnsEstado;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMEstado.fdqryTB_ESTADO.SQL.Text;
    QryAnterior.ParamByName('est_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

    // 2 - Colocar o dataset em modo de edição
    DMEstado.fdqryTB_ESTADO.Edit;
  end;
  if (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

procedure FinalizarCadastro(Botao, Acao: string);

var
  vEstadoID, vEstadoNome: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vEstadoID   := DMEstado.fdqryTB_ESTADOEST_ID.AsString;
    vEstadoNome := DMEstado.fdqryTB_ESTADOEST_NOME.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMEstado.fdqryTB_ESTADO.State in [dsEdit, dsInsert]) then
        DMEstado.fdqryTB_ESTADO.Post;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMEstado.fdqryTB_ESTADO;
      UClassAuditoria.AuditarQuery('TB_ESTADO', 'ESTADO', vEstadoID, vEstadoNome, Acao, getNow, QryAnterior, QryNovo, DMEstado.fdtrnsEstado, TGlobal.GetInstance.UsuId);
    end;
    if (DMEstado.fdtrnsEstado.Active) then
      DMEstado.fdtrnsEstado.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMEstado.fdqryTB_ESTADO.State in [dsEdit]) then
      DMEstado.fdqryTB_ESTADO.Cancel;
    if (DMEstado.fdtrnsEstado.Active) then
      DMEstado.fdtrnsEstado.Rollback;
  end;
  DMEstado.fdqryTB_ESTADO.Close;
  DMEstado.fdqryLISTA_PAIS.Close;
end;


end.
