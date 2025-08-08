unit UClassConvenio;

interface

uses UClassGlobal, UDMConvenio, DB, FireDAC.Comp.Client, UDMBase, SysUtils;

Type
  TConvenio = Class
  Protected
    FPConId: Integer;
    FPConNome: string;

  Published
    property PConId : Integer read FPConId write FPConId;
    property PConNome : string read FPConNome write FPConNome;
  End;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  function RetornaDadosConvenio(pConvenio: Integer): TConvenio;
  function RetornarQueryPesquisa(): TFDQuery;
  procedure FecharQueryPesquisa;


  var
    QryAnterior, QryNovo: TFDQuery;

implementation

uses UClassAuditoria, UClassEmpresa, UDMEmpresa;

procedure AbrirQueryLista;
begin
  DMConvenio.fdqryLISTA_CONVENIO.Close;
  DMConvenio.fdqryLISTA_CONVENIO.ParamByName('con_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMConvenio.fdqryLISTA_CONVENIO.Open();
end;

procedure FecharQueryLista;
begin
  DMConvenio.fdqryLISTA_CONVENIO.Close;
  if (DMConvenio.fdtrnsConvenio.Active) then
    DMConvenio.fdtrnsConvenio.Commit;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMConvenio.fdqryLISTA_CONVENIO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMConvenio.fdqryLISTA_CONVENIO);
  DMConvenio.fdqryLISTA_CONVENIO.SQL.Clear;
  DMConvenio.fdqryLISTA_CONVENIO.SQL.Add(SqlPadrao);
  DMConvenio.fdqryLISTA_CONVENIO.SQL.Add(' where ( tb_convenio.con_empresa = '+IntToStr(TGlobal.GetInstance.EmpId)+' )');
  if (pValor <> EmptyStr) then
    DMConvenio.fdqryLISTA_CONVENIO.SQL.Add(' and (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');
  DMConvenio.fdqryLISTA_CONVENIO.SQL.Add(' order by tb_convenio.con_descricao');
  DMConvenio.fdqryLISTA_CONVENIO.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMConvenio.fdqryTB_CONVENIO.Close;
  DMConvenio.fdqryTB_CONVENIO.ParamByName('con_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMConvenio.fdqryTB_CONVENIO.ParamByName('con_id').AsInteger := pAbertura.pInteger01;
  DMConvenio.fdqryTB_CONVENIO.Open;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vConID, vConNome: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vConID := DMConvenio.fdqryTB_CONVENIOCON_ID.AsString;
    vConNome := DMConvenio.fdqryTB_CONVENIOCON_DESCRICAO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMConvenio.fdqryTB_CONVENIO.State in [dsEdit, dsInsert]) then
        DMConvenio.fdqryTB_CONVENIO.Post;
    end
    else
    if (Acao = 'E') then
    begin
      DMConvenio.fdqryTB_CONVENIO.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMConvenio.fdqryTB_CONVENIO;
      UClassAuditoria.AuditarQuery('TB_CONVENIO', 'CONVENIO', vConID, vConNome, Acao, getNow, QryAnterior, QryNovo, DMConvenio.fdtrnsConvenio, TGlobal.GetInstance.UsuId);
    end;
    if (DMConvenio.fdtrnsConvenio.Active) then
      DMConvenio.fdtrnsConvenio.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMConvenio.fdqryTB_CONVENIO.State in [dsEdit]) then
      DMConvenio.fdqryTB_CONVENIO.Cancel;
    if (DMConvenio.fdtrnsConvenio.Active) then
      DMConvenio.fdtrnsConvenio.Rollback;
  end;
  DMConvenio.fdqryTB_CONVENIO.Close;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMConvenio.fdtrnsConvenio.StartTransaction;
  DMConvenio.fdqryTB_CONVENIO.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMConvenio.fdqryTB_CONVENIO.Insert;

    // 3 - Buscar o ultimo sequencial
    DMConvenio.fdqryTB_CONVENIOCON_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMConvenio.fdqryTB_CONVENIOCON_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_CONVENIO');
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMConvenio.fdtrnsConvenio;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMConvenio.fdqryTB_CONVENIO.SQL.Text;
    QryAnterior.ParamByName('con_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('con_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

    // 2 - Colocar o dataset em modo de edição
    DMConvenio.fdqryTB_CONVENIO.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

function RetornaDadosConvenio(pConvenio: Integer): TConvenio;
var
  Query: TFDQuery;
  vConvenio: TConvenio;
begin
  vConvenio := TConvenio.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMConvenio.fdtrnsConvenio;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                   ');
    Query.SQL.Add('    tb_convenio.con_id,                                   ');
    Query.SQL.Add('    tb_convenio.con_descricao                             ');
    Query.SQL.Add('from tb_convenio                                          ');
    Query.SQL.Add('where                                                     ');
    Query.SQL.Add('      (tb_convenio.con_empresa = :con_empresa)            ');
    Query.SQL.Add('   and (tb_convenio.con_id = :con_id)                     ');
    Query.ParamByName('con_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('con_id').AsInteger      := pConvenio;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vConvenio.PConId := Query.FieldByName('con_id').AsInteger;
      vConvenio.PConNome := Query.FieldByName('con_descricao').AsString;
    end
    else
      vConvenio.PConId := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vConvenio;
end;

function RetornarQueryPesquisa(): TFDQuery;
begin
  DMConvenio.fdqryPESQUISA_CONVENIO.ParamByName('con_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  Result := DMConvenio.fdqryPESQUISA_CONVENIO;
end;

procedure FecharQueryPesquisa;
begin
  DMConvenio.fdqryPESQUISA_CONVENIO.Close;
  if (DMConvenio.fdtrnsConvenio.Active) then
    DMConvenio.fdtrnsConvenio.Commit;
end;

end.
