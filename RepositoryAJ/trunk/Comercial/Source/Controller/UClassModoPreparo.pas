unit UClassModoPreparo;

interface

uses UClassGlobal, DB, FireDAC.Comp.Client, UDMBase, SysUtils;

Type
  TModoPreparo = Class
  Protected
    FPModoId: Integer;
    FPModoNome: string;

  Published
    property PModoId : Integer read FPModoId write FPModoId;
    property PModoNome : string read FPModoNome write FPModoNome;
  End;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  function RetornaDadosModoPreparo(pMarca: Integer): TModoPreparo;
  function RetornarQueryPesquisa : TFDQuery;
  procedure FecharQueryPesquisa;


  var
    QryAnterior, QryNovo: TFDQuery;

implementation

uses UClassAuditoria, UClassEmpresa, UDMEmpresa, UClassExportarCadastro, UDMModoPreparo;

procedure AbrirQueryLista;
begin
  DMModoPreparo.fdqryLISTA_MODO_PREPARO.Close;
  DMModoPreparo.fdqryLISTA_MODO_PREPARO.ParamByName('mdp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMModoPreparo.fdqryLISTA_MODO_PREPARO.Open();
end;

procedure FecharQueryLista;
begin
  DMModoPreparo.fdqryLISTA_MODO_PREPARO.Close;
  if (DMModoPreparo.fdtrnsModoPreparo.Active) then
    DMModoPreparo.fdtrnsModoPreparo.Commit;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMModoPreparo.fdqryLISTA_MODO_PREPARO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMModoPreparo.fdqryLISTA_MODO_PREPARO);
  DMModoPreparo.fdqryLISTA_MODO_PREPARO.SQL.Clear;
  DMModoPreparo.fdqryLISTA_MODO_PREPARO.SQL.Add(SqlPadrao);
  DMModoPreparo.fdqryLISTA_MODO_PREPARO.SQL.Add(' where ( tb_modo_preparo.mdp_empresa = '+IntToStr(TGlobal.GetInstance.EmpId)+' )');
  if (pValor <> EmptyStr) then
    DMModoPreparo.fdqryLISTA_MODO_PREPARO.SQL.Add(' and (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');
  DMModoPreparo.fdqryLISTA_MODO_PREPARO.SQL.Add(' order by tb_modo_preparo.mdp_id desc');
  DMModoPreparo.fdqryLISTA_MODO_PREPARO.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMModoPreparo.fdqryTB_MODO_PREPARO.Close;
  DMModoPreparo.fdqryTB_MODO_PREPARO.ParamByName('mdp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMModoPreparo.fdqryTB_MODO_PREPARO.ParamByName('mdp_id').AsInteger := pAbertura.pInteger01;
  DMModoPreparo.fdqryTB_MODO_PREPARO.Open;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vModoID, vModoNome: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vModoID := DMModoPreparo.fdqryTB_MODO_PREPAROMDP_ID.AsString;
    vModoNome := DMModoPreparo.fdqryTB_MODO_PREPAROMDP_DESCRICAO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMModoPreparo.fdqryTB_MODO_PREPARO.State in [dsEdit, dsInsert]) then
        DMModoPreparo.fdqryTB_MODO_PREPARO.Post;
    end
    else
    if (Acao = 'E') then
    begin
      DMModoPreparo.fdqryTB_MODO_PREPARO.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMModoPreparo.fdqryTB_MODO_PREPARO;
      UClassAuditoria.AuditarQuery('TB_MODO_PREPARO', 'MODO PREPARO', vModoID, vModoNome, Acao, getNow, QryAnterior, QryNovo, DMModoPreparo.fdtrnsModoPreparo, TGlobal.GetInstance.UsuId);
    end;
    if (DMModoPreparo.fdtrnsModoPreparo.Active) then
      DMModoPreparo.fdtrnsModoPreparo.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMModoPreparo.fdqryTB_MODO_PREPARO.State in [dsEdit]) then
      DMModoPreparo.fdqryTB_MODO_PREPARO.Cancel;
    if (DMModoPreparo.fdtrnsModoPreparo.Active) then
      DMModoPreparo.fdtrnsModoPreparo.Rollback;
  end;
  DMModoPreparo.fdqryTB_MODO_PREPARO.Close;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMModoPreparo.fdtrnsModoPreparo.StartTransaction;
  DMModoPreparo.fdqryTB_MODO_PREPARO.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMModoPreparo.fdqryTB_MODO_PREPARO.Insert;

    // 3 - Buscar o ultimo sequencial
    DMModoPreparo.fdqryTB_MODO_PREPAROMDP_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMModoPreparo.fdqryTB_MODO_PREPAROMDP_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_MODO_PREPARO');

    // 4 - Preecher os campos chave

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMModoPreparo.fdtrnsModoPreparo;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMModoPreparo.fdqryTB_MODO_PREPARO.SQL.Text;
    QryAnterior.ParamByName('mdp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('mdp_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

    // 2 - Colocar o dataset em modo de edição
    DMModoPreparo.fdqryTB_MODO_PREPARO.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

function RetornaDadosModoPreparo(pMarca: Integer): TModoPreparo;
var
  Query: TFDQuery;
  vModoPreparo: TModoPreparo;
begin
  vModoPreparo := TModoPreparo.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMModoPreparo.fdtrnsModoPreparo;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                      ');
    Query.SQL.Add('    tb_modo_preparado.mdp_id,                               ');
    Query.SQL.Add('    tb_modo_preparado.mdp_descricao                         ');
    Query.SQL.Add('from tb_modo_preparado                                      ');
    Query.SQL.Add('where                                                       ');
    Query.SQL.Add('      (tb_modo_preparado.mdp_empresa = :mdp_empresa)        ');
    Query.SQL.Add('   and (tb_modo_preparado.mdp_id = :mdp_id)                 ');
    Query.ParamByName('mdp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('mdp_id').AsInteger      := pMarca;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vModoPreparo.PModoId := Query.FieldByName('mdp_id').AsInteger;
      vModoPreparo.PModoNome := Query.FieldByName('mdp_descricao').AsString;
    end
    else
      vModoPreparo.PModoId := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vModoPreparo;
end;

function RetornarQueryPesquisa : TFDQuery;
begin
  DMModoPreparo.fdqryPESQUISA_MODO_PREPARO.Close;
  DMModoPreparo.fdqryPESQUISA_MODO_PREPARO.ParamByName('mdp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  Result := DMModoPreparo.fdqryPESQUISA_MODO_PREPARO;
end;

procedure FecharQueryPesquisa;
begin
  DMModoPreparo.fdqryPESQUISA_MODO_PREPARO.Close;
end;

end.
