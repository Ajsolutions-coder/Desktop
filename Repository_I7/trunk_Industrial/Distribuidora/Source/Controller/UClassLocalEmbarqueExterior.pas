unit UClassLocalEmbarqueExterior;

interface

uses UClassGlobal, UDMLocalEmbarqueExterior, DB, FireDAC.Comp.Client, UDMBase, SysUtils;

Type
  TLocalEmbarque = Class
  Protected
    FLocalEmbID: Integer;
    FLocalEmbUF: string;
    FLocalEmbSaida: string;

  Published
    property LocalEmbId : Integer read FLocalEmbId write FLocalEmbId;
    property LocalEmbUF : string read FLocalEmbUF write FLocalEmbUF;
    property LocalEmbSaida : string read FLocalEmbSaida write FLocalEmbSaida;
  End;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  function RetornaDadosLocalEmbarque(pId: Integer): TLocalEmbarque;
  function ProximoIdIntermediador(): Integer;

  var
    QryAnterior, QryNovo: TFDQuery;

implementation

uses UClassAuditoria, UDMCidade;

procedure AbrirQueryLista;
begin
  DMLocalEmbarqueExterior.fdqryLISTA_LOCAL_EMBARQUE.Close;
  DMLocalEmbarqueExterior.fdqryLISTA_LOCAL_EMBARQUE.Open();
end;

procedure FecharQueryLista;
begin
  DMLocalEmbarqueExterior.fdqryLISTA_LOCAL_EMBARQUE.Close;
  if (DMLocalEmbarqueExterior.fdtrnsLocalEmbarque.Active) then
    DMLocalEmbarqueExterior.fdtrnsLocalEmbarque.Commit;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMLocalEmbarqueExterior.fdqryLISTA_LOCAL_EMBARQUE.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMLocalEmbarqueExterior.fdqryLISTA_LOCAL_EMBARQUE);
  DMLocalEmbarqueExterior.fdqryLISTA_LOCAL_EMBARQUE.SQL.Clear;
  DMLocalEmbarqueExterior.fdqryLISTA_LOCAL_EMBARQUE.SQL.Add(SqlPadrao);
  DMLocalEmbarqueExterior.fdqryLISTA_LOCAL_EMBARQUE.SQL.Add(' where ( tb_intermediador.int_empresa = '+IntToStr(TGlobal.GetInstance.EmpId)+' )');

  if (pValor <> EmptyStr) then
    DMLocalEmbarqueExterior.fdqryLISTA_LOCAL_EMBARQUE.SQL.Add(' and (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');

  DMLocalEmbarqueExterior.fdqryLISTA_LOCAL_EMBARQUE.SQL.Add(' order by tb_intermediador.int_razao_social');
  DMLocalEmbarqueExterior.fdqryLISTA_LOCAL_EMBARQUE.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMCidade.fdqryLISTA_ESTADO.Open();

  DMLocalEmbarqueExterior.fdqryTB_LOCAL_EMBARQUE.Close;
  DMLocalEmbarqueExterior.fdqryTB_LOCAL_EMBARQUE.ParamByName('lem_id').AsInteger := pAbertura.pInteger01;
  DMLocalEmbarqueExterior.fdqryTB_LOCAL_EMBARQUE.Open;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vLemID, vLemNome: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vLemID := DMLocalEmbarqueExterior.fdqryTB_LOCAL_EMBARQUELEM_ID.AsString;
    vLemNome := DMLocalEmbarqueExterior.fdqryTB_LOCAL_EMBARQUELEM_LOCALEMBARQUE.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMLocalEmbarqueExterior.fdqryTB_LOCAL_EMBARQUE.State in [dsEdit, dsInsert]) then
        DMLocalEmbarqueExterior.fdqryTB_LOCAL_EMBARQUE.Post;
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir grupo das Empresas que herdam dessa
      DMLocalEmbarqueExterior.fdqryTB_LOCAL_EMBARQUE.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMLocalEmbarqueExterior.fdqryTB_LOCAL_EMBARQUE;
      UClassAuditoria.AuditarQuery('TB_LOCAL_EMBARQUE',
                                   'LOCAL EMBARQUE',
                                   vLemID,
                                   vLemNome,
                                   Acao,
                                   getNow,
                                   QryAnterior,
                                   QryNovo,
                                   DMLocalEmbarqueExterior.fdtrnsLocalEmbarque,
                                   TGlobal.GetInstance.UsuId);
    end;
    if (DMLocalEmbarqueExterior.fdtrnsLocalEmbarque.Active) then
      DMLocalEmbarqueExterior.fdtrnsLocalEmbarque.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMLocalEmbarqueExterior.fdqryTB_LOCAL_EMBARQUE.State in [dsEdit]) then
      DMLocalEmbarqueExterior.fdqryTB_LOCAL_EMBARQUE.Cancel;
    if (DMLocalEmbarqueExterior.fdtrnsLocalEmbarque.Active) then
      DMLocalEmbarqueExterior.fdtrnsLocalEmbarque.Rollback;
  end;
  DMLocalEmbarqueExterior.fdqryTB_LOCAL_EMBARQUE.Close;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMLocalEmbarqueExterior.fdtrnsLocalEmbarque.StartTransaction;
  DMLocalEmbarqueExterior.fdqryTB_LOCAL_EMBARQUE.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMLocalEmbarqueExterior.fdqryTB_LOCAL_EMBARQUE.Insert;

    // 3 - Buscar o ultimo sequencial
    DMLocalEmbarqueExterior.fdqryTB_LOCAL_EMBARQUELEM_ID.AsInteger := UClassLocalEmbarqueExterior.ProximoIdIntermediador;

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMLocalEmbarqueExterior.fdtrnsLocalEmbarque;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMLocalEmbarqueExterior.fdqryTB_LOCAL_EMBARQUE.SQL.Text;
    QryAnterior.ParamByName('lem_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

    // 2 - Colocar o dataset em modo de edição
    DMLocalEmbarqueExterior.fdqryTB_LOCAL_EMBARQUE.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

function RetornaDadosLocalEmbarque(pId: Integer): TLocalEmbarque;
var
  Query: TFDQuery;
  vLocalEmbarque: TLocalEmbarque;
begin
  vLocalEmbarque := TLocalEmbarque.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMLocalEmbarqueExterior.fdtrnsLocalEmbarque;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                  ');
    Query.SQL.Add('    tb_local_embarque.lem_id,                            ');
    Query.SQL.Add('    tb_local_embarque.lem_estado,                        ');
    Query.SQL.Add('    tb_local_embarque.lem_localembarque                  ');
    Query.SQL.Add('from tb_local_embarque                                   ');
    Query.SQL.Add('where                                                    ');
    Query.SQL.Add('    (tb_local_embarque.lem_id = :lem_id)                 ');
    Query.ParamByName('lem_id').AsInteger      := pId;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vLocalEmbarque.LocalEmbId := Query.FieldByName('lem_id').AsInteger;
      vLocalEmbarque.LocalEmbUF := Query.FieldByName('lem_estado').AsString;
      vLocalEmbarque.LocalEmbSaida := Query.FieldByName('lem_localembarque').AsString;
    end
    else
      vLocalEmbarque.LocalEmbId := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vLocalEmbarque;
end;

function ProximoIdIntermediador(): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMLocalEmbarqueExterior.fdtrnsLocalEmbarque;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_local_embarque.lem_id), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_local_embarque                                           ');
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;
end.
