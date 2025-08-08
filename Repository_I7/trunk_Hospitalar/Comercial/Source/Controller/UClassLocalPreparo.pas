unit UClassLocalPreparo;

interface

uses UClassGlobal, UDMLocalPreparo, DB, FireDAC.Comp.Client, UDMBase, SysUtils;

Type
  TLocalpreparo = Class
  Protected
    FLocId: Integer;
    FLocStatus: String;
    FLocDescricao: string;
    FLocImpressora: string;
  Published
    property LocId : Integer read FLocId write FLocId;
    property LocStatus : String read FLocStatus write FLocStatus;
    property LocDescricao : String read FLocDescricao write FLocDescricao;
    property LocImpressora : String read FLocImpressora write FLocImpressora;
  End;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  function RetornaQueryPesquisa : TFDQuery;
  procedure FecharQueryPesquisa;
  function RetornaDadosLocalPreparo(pCompl: Integer): TLocalpreparo;
  var
    QryAnterior, QryNovo: TFDQuery;

implementation

uses UClassAuditoria, UClassEmpresa, UDMEmpresa;

procedure AbrirQueryLista;
begin
  DMLocalPrepraro.fdqryLISTA_LOCAL_PREPARO.Close;
  DMLocalPrepraro.fdqryLISTA_LOCAL_PREPARO.ParamByName('loc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMLocalPrepraro.fdqryLISTA_LOCAL_PREPARO.Open();
end;

procedure FecharQueryLista;
begin
  DMLocalPrepraro.fdqryLISTA_LOCAL_PREPARO.Close;
  if (DMLocalPrepraro.fdtrnsLocalPreparo.Active) then
    DMLocalPrepraro.fdtrnsLocalPreparo.Commit;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMLocalPrepraro.fdqryLISTA_LOCAL_PREPARO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMLocalPrepraro.fdqryLISTA_LOCAL_PREPARO);
  DMLocalPrepraro.fdqryLISTA_LOCAL_PREPARO.SQL.Clear;
  DMLocalPrepraro.fdqryLISTA_LOCAL_PREPARO.SQL.Add(SqlPadrao);
  DMLocalPrepraro.fdqryLISTA_LOCAL_PREPARO.SQL.Add(' where (tb_local_preparo.loc_empresa = '+IntToStr(TGlobal.GetInstance.EmpId)+' )');
  if (pValor <> EmptyStr) then
    DMLocalPrepraro.fdqryLISTA_LOCAL_PREPARO.SQL.Add(' and (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');
  DMLocalPrepraro.fdqryLISTA_LOCAL_PREPARO.SQL.Add(' order by tb_local_preparo.loc_descricao');
  DMLocalPrepraro.fdqryLISTA_LOCAL_PREPARO.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMLocalPrepraro.fdqryTB_LOCAL_PREPARO.Close;
  DMLocalPrepraro.fdqryTB_LOCAL_PREPARO.ParamByName('loc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMLocalPrepraro.fdqryTB_LOCAL_PREPARO.ParamByName('loc_id').AsInteger := pAbertura.pInteger01;
  DMLocalPrepraro.fdqryTB_LOCAL_PREPARO.Open;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vMarcaID, vMarcaNome: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vMarcaID   := DMLocalPrepraro.fdqryTB_LOCAL_PREPAROLOC_ID.AsString;
    vMarcaNome := DMLocalPrepraro.fdqryTB_LOCAL_PREPAROLOC_DESCRICAO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMLocalPrepraro.fdqryTB_LOCAL_PREPARO.State in [dsEdit, dsInsert]) then
        DMLocalPrepraro.fdqryTB_LOCAL_PREPARO.Post;
    end
    else
    if (Acao = 'E') then
    begin
      DMLocalPrepraro.fdqryTB_LOCAL_PREPARO.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMLocalPrepraro.fdqryTB_LOCAL_PREPARO;
      UClassAuditoria.AuditarQuery('TB_LOCAL_PREPARO', 'LOCAL PREPARO', vMarcaID, vMarcaNome, Acao, getNow, QryAnterior, QryNovo, DMLocalPrepraro.fdtrnsLocalPreparo, TGlobal.GetInstance.UsuId);
    end;
    if (DMLocalPrepraro.fdtrnsLocalPreparo.Active) then
      DMLocalPrepraro.fdtrnsLocalPreparo.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMLocalPrepraro.fdqryTB_LOCAL_PREPARO.State in [dsEdit]) then
      DMLocalPrepraro.fdqryTB_LOCAL_PREPARO.Cancel;
    if (DMLocalPrepraro.fdtrnsLocalPreparo.Active) then
      DMLocalPrepraro.fdtrnsLocalPreparo.Rollback;
  end;
  DMLocalPrepraro.fdqryTB_LOCAL_PREPARO.Close;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMLocalPrepraro.fdtrnsLocalPreparo.StartTransaction;
  DMLocalPrepraro.fdqryTB_LOCAL_PREPARO.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMLocalPrepraro.fdqryTB_LOCAL_PREPARO.Insert;

    // 3 - Buscar o ultimo sequencial
    DMLocalPrepraro.fdqryTB_LOCAL_PREPAROLOC_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMLocalPrepraro.fdqryTB_LOCAL_PREPAROLOC_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_LOCAL_PREPARO');
    DMLocalPrepraro.fdqryTB_LOCAL_PREPAROLOC_STATUS.AsString := 'A';
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMLocalPrepraro.fdtrnsLocalPreparo;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMLocalPrepraro.fdqryTB_LOCAL_PREPARO.SQL.Text;
    QryAnterior.ParamByName('loc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('loc_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

    // 2 - Colocar o dataset em modo de edição
    DMLocalPrepraro.fdqryTB_LOCAL_PREPARO.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

function RetornaQueryPesquisa : TFDQuery;
begin
  DMLocalPrepraro.fdqryPESQUISA_LOCAL_PREPARO.Close;
  DMLocalPrepraro.fdqryPESQUISA_LOCAL_PREPARO.ParamByName('loc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  Result := DMLocalPrepraro.fdqryPESQUISA_LOCAL_PREPARO;
end;

procedure FecharQueryPesquisa;
begin
  DMLocalPrepraro.fdqryPESQUISA_LOCAL_PREPARO.Close;
end;

function RetornaDadosLocalPreparo(pCompl: Integer): TLocalPreparo;
var
  Query: TFDQuery;
  vComplemento: TLocalPreparo;
begin
  vComplemento := TLocalPreparo.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMLocalPrepraro.fdtrnsLocalPreparo;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                             ');
    Query.SQL.Add('    tb_local_preparo.loc_id,                           ');
    Query.SQL.Add('    tb_local_preparo.loc_status,                       ');
    Query.SQL.Add('    tb_local_preparo.loc_descricao,                    ');
    Query.SQL.Add('    tb_local_preparo.loc_impressora                         ');
    Query.SQL.Add('from tb_local_preparo                                        ');
    Query.SQL.Add('where                                               ');
    Query.SQL.Add('      (tb_local_preparo.loc_empresa  = :loc_empresa) ');
    Query.SQL.Add('   and (tb_local_preparo.loc_id = :loc_id)           ');
    Query.ParamByName('loc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('loc_id').AsInteger      := pCompl;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vComplemento.LocId         := Query.FieldByName('loc_id').AsInteger;
      vComplemento.LocStatus     := Query.FieldByName('loc_status').AsString;
      vComplemento.LocDescricao  := Query.FieldByName('loc_descricao').AsString;
      vComplemento.LocImpressora := Query.FieldByName('loc_impressora').AsString;
    end
    else
      vComplemento.LocId := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vComplemento;
end;

end.

