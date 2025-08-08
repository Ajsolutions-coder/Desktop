unit UClassSetorMov;

interface

uses UClassGlobal, DB, FireDAC.Comp.Client, UDMBase, SysUtils;

Type
  TSetorMov = Class
  Protected
    FSetorId                 : Integer;
    FSetorDescricao          : string;
    FSetorStatus             : string;
    FSetorEmpCopia           : Integer;

  Published
    property SetorId            : Integer read FSetorId             write FSetorId;
    property SetorDescricao     : string  read FSetorDescricao      write FSetorDescricao;
    property SetorStatus        : string  read FSetorStatus         write FSetorStatus;
    property SetorEmpCopia      : Integer read FSetorEmpCopia       write FSetorEmpCopia;
  End;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  function RetornaQueryPesquisa : TFDQuery;
  function RetornarDadosSetorMov(pSetor: Integer): TSetorMov;
  procedure FecharQueryPesquisa;

  procedure AbrirQueryPesquisa(pEmpresa: Integer);

  var
    // Querys para Lançar a Auditoria
    QryAnterior, QryNovo: TFDQuery;

implementation

uses UClassAuditoria, UDMSetorMov;

procedure AbrirQueryLista;
begin
  DMSetorMov.fdqryLISTA_SETOR_MOV.Close();
  DMSetorMov.fdqryLISTA_SETOR_MOV.ParamByName('tipm_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSetorMov.fdqryLISTA_SETOR_MOV.Open();
end;

procedure FecharQueryLista;
begin
  DMSetorMov.fdqryLISTA_SETOR_MOV.Close;
  if (DMSetorMov.fdtrnsSetorMov.Active) then
    DMSetorMov.fdtrnsSetorMov.Commit;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMSetorMov.fdqryLISTA_SETOR_MOV.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMSetorMov.fdqryLISTA_SETOR_MOV);
  DMSetorMov.fdqryLISTA_SETOR_MOV.SQL.Clear;
  DMSetorMov.fdqryLISTA_SETOR_MOV.SQL.Add(SqlPadrao);

  DMSetorMov.fdqryLISTA_SETOR_MOV.SQL.Add(' where (tb_tipo_movimento.tipm_empresa = '+IntToStr(TGlobal.GetInstance.EmpId)+' )');
  if (pValor <> EmptyStr) then
    DMSetorMov.fdqryLISTA_SETOR_MOV.SQL.Add(' and (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');
  DMSetorMov.fdqryLISTA_SETOR_MOV.SQL.Add(' order by tb_tipo_movimento.tipm_descricao');
  DMSetorMov.fdqryLISTA_SETOR_MOV.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  UClassSetorMov.AbrirQueryPesquisa(TGlobal.GetInstance.EmpId);

  DMSetorMov.fdqryTB_SETOR_MOV.Close;
  DMSetorMov.fdqryTB_SETOR_MOV.ParamByName('tipm_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSetorMov.fdqryTB_SETOR_MOV.ParamByName('tipm_id').AsInteger := pAbertura.pInteger01;
  DMSetorMov.fdqryTB_SETOR_MOV.Open;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vGrupoID, vGrupoNome: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vGrupoID := DMSetorMov.fdqryTB_SETOR_MOVTIPM_ID.AsString;
    vGrupoNome := DMSetorMov.fdqryTB_SETOR_MOVTIPM_DESCRICAO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMSetorMov.fdqryTB_SETOR_MOV.State in [dsEdit, dsInsert]) then
        DMSetorMov.fdqryTB_SETOR_MOV.Post;

    end
    else
    if (Acao = 'E') then
    begin
      DMSetorMov.fdqryTB_SETOR_MOV.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMSetorMov.fdqryTB_SETOR_MOV;
      UClassAuditoria.AuditarQuery('TB_SETOR_MOV',
                                   'SETOR MOVIMENTO',
                                   vGrupoID,
                                   vGrupoNome,
                                   Acao,
                                   getNow,
                                   QryAnterior,
                                   QryNovo,
                                   DMSetorMov.fdtrnsSetorMov,
                                   TGlobal.GetInstance.UsuId);
    end;
    if (DMSetorMov.fdtrnsSetorMov.Active) then
      DMSetorMov.fdtrnsSetorMov.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMSetorMov.fdqryTB_SETOR_MOV.State in [dsEdit, dsInsert]) then
      DMSetorMov.fdqryTB_SETOR_MOV.Cancel;
    if (DMSetorMov.fdtrnsSetorMov.Active) then
      DMSetorMov.fdtrnsSetorMov.Rollback;
  end;
  DMSetorMov.fdqryTB_SETOR_MOV.Close;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMSetorMov.fdtrnsSetorMov.StartTransaction;
  DMSetorMov.fdqryTB_SETOR_MOV.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMSetorMov.fdqryTB_SETOR_MOV.Insert;

    // 3 - Buscar o ultimo sequencial
    DMSetorMov.fdqryTB_SETOR_MOVTIPM_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMSetorMov.fdqryTB_SETOR_MOVTIPM_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_SETOR_MOV');
    DMSetorMov.fdqryTB_SETOR_MOVTIPM_STATUS.AsString := 'A';

    // 4 - Preecher os campos chave

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMSetorMov.fdqryTB_SETOR_MOV.Edit;

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMSetorMov.fdtrnsSetorMov;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMSetorMov.fdqryTB_SETOR_MOV.SQL.Text;
    QryAnterior.ParamByName('tipm_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('tipm_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

function RetornaQueryPesquisa : TFDQuery;
begin
  DMSetorMov.fdqryPESQUISA_SETOR.ParamByName('tipm_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  Result := DMSetorMov.fdqryPESQUISA_SETOR;
end;

procedure FecharQueryPesquisa;
begin
  DMSetorMov.fdqryPESQUISA_SETOR.Close;
  if (DMSetorMov.fdtrnsSetorMov.Active) then
    DMSetorMov.fdtrnsSetorMov.Commit;
end;

function RetornarDadosSetorMov(pSetor: Integer): TSetorMov;
var
  Query: TFDQuery;
  vObjSetor: TSetorMov;
begin
  vObjSetor := TSetorMov.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMSetorMov.fdtrnsSetorMov;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                                ');
    Query.SQL.Add('    tb_tipo_movimento.tipm_id,                                        ');
    Query.SQL.Add('    tb_tipo_movimento.tipm_descricao,                                 ');
    Query.SQL.Add('    tb_tipo_movimento.tipm_status,                                    ');
    Query.SQL.Add('    tb_tipo_movimento.tipm_empresa_copia                              ');
    Query.SQL.Add('from tb_tipo_movimento                                                ');
    Query.SQL.Add('where                                                                 ');
    Query.SQL.Add('     (tb_tipo_movimento.tipm_empresa = :tipm_empresa)                 ');
    Query.SQL.Add('   and                                                                ');
    Query.SQL.Add('     (tb_tipo_movimento.tipm_id = :tipm_id)                           ');
    Query.ParamByName('tipm_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('tipm_id').AsInteger := pSetor;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vObjSetor.SetorId        :=   Query.FieldByName('tipm_id').AsInteger;
      vObjSetor.SetorDescricao :=   Trim(Query.FieldByName('tipm_descricao').AsString);
      vObjSetor.SetorStatus    :=   Trim(Query.FieldByName('tipm_status').AsString);
      vObjSetor.SetorEmpCopia  :=   Query.FieldByName('tipm_empresa_copia').AsInteger;
    end
    else
      vObjSetor.SetorId := 0;

    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vObjSetor;
end;

procedure AbrirQueryPesquisa(pEmpresa: integer);
begin
  DMSetorMov.fdqryPESQUISA_EMPRESA.Close;
  DMSetorMov.fdqryPESQUISA_EMPRESA.ParamByName('emp_id').AsInteger := pEmpresa;
  DMSetorMov.fdqryPESQUISA_EMPRESA.Open;
end;

end.
