unit UClassMesa;

interface

uses UClassGlobal, UDMMesa, DB, FireDAC.Comp.Client, UDMBase, SysUtils;

Type
  TMesa = Class
  Protected
    FMesId: Integer;
    FMesNumero: Integer;
    FMesStatus: string;
  Published
    property MesId : Integer read FMesId write FMesId;
    property MesNumero : Integer read FMesNumero write FMesNumero;
    property MesStatus : String read FMesStatus write FMesStatus;
  End;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  function RetornaDadosMesa(pMesa: Integer): TMesa;
  var
    QryAnterior, QryNovo: TFDQuery;

implementation

uses UClassAuditoria, UClassEmpresa, UDMEmpresa, UClassExportarCadastro;

procedure AbrirQueryLista;
begin
  DMMesa.fdqryLISTA_MESA.Close;
  DMMesa.fdqryLISTA_MESA.ParamByName('mes_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMMesa.fdqryLISTA_MESA.Open();
end;

procedure FecharQueryLista;
begin
  DMMesa.fdqryLISTA_MESA.Close;
  if (DMMesa.fdtrnsMesa.Active) then
    DMMesa.fdtrnsMesa.Commit;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMMesa.fdqryLISTA_MESA.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMMesa.fdqryLISTA_MESA);
  DMMesa.fdqryLISTA_MESA.SQL.Clear;
  DMMesa.fdqryLISTA_MESA.SQL.Add(SqlPadrao);
  DMMesa.fdqryLISTA_MESA.SQL.Add(' where ( tb_mesa.mes_empresa = '+IntToStr(TGlobal.GetInstance.EmpId)+' )');
  if (pValor <> EmptyStr) then
    DMMesa.fdqryLISTA_MESA.SQL.Add(' and (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');
  DMMesa.fdqryLISTA_MESA.SQL.Add(' order by tb_mesa.mes_numero');
  DMMesa.fdqryLISTA_MESA.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMMesa.fdqryTB_MESA.Close;
  DMMesa.fdqryTB_MESA.ParamByName('mes_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMMesa.fdqryTB_MESA.ParamByName('mes_id').AsInteger := pAbertura.pInteger01;
  DMMesa.fdqryTB_MESA.Open;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vMarcaID, vMarcaNome: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vMarcaID   := DMMesa.fdqryTB_MESAMES_ID.AsString;
    vMarcaNome := DMMesa.fdqryTB_MESAMES_NUMERO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMMesa.fdqryTB_MESA.State in [dsEdit, dsInsert]) then
        DMMesa.fdqryTB_MESA.Post;
    end
    else
    if (Acao = 'E') then
    begin
      DMMesa.fdqryTB_MESA.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMMesa.fdqryTB_MESA;
      UClassAuditoria.AuditarQuery('TB_MESA', 'MESAS', vMarcaID, vMarcaNome, Acao, getNow, QryAnterior, QryNovo, DMMesa.fdtrnsMesa, TGlobal.GetInstance.UsuId);
    end;
    if (DMMesa.fdtrnsMesa.Active) then
      DMMesa.fdtrnsMesa.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMMesa.fdqryTB_MESA.State in [dsEdit]) then
      DMMesa.fdqryTB_MESA.Cancel;
    if (DMMesa.fdtrnsMesa.Active) then
      DMMesa.fdtrnsMesa.Rollback;
  end;
  DMMesa.fdqryTB_MESA.Close;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMMesa.fdtrnsMesa.StartTransaction;
  DMMesa.fdqryTB_MESA.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMMesa.fdqryTB_MESA.Insert;

    // 3 - Buscar o ultimo sequencial
    DMMesa.fdqryTB_MESAMES_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMMesa.fdqryTB_MESAMES_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_MESA');
    DMMesa.fdqryTB_MESAMES_NUMERO.AsInteger := DMMesa.fdqryTB_MESAMES_ID.AsInteger;
    DMMesa.fdqryTB_MESAMES_STATUS.AsString := 'L';
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMMesa.fdtrnsMesa;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMMesa.fdqryTB_MESA.SQL.Text;
    QryAnterior.ParamByName('mes_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('mes_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

    // 2 - Colocar o dataset em modo de edição
    DMMesa.fdqryTB_MESA.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

function RetornaDadosMesa(pMesa: Integer): TMesa;
var
  Query: TFDQuery;
  vMarca: TMesa;
begin
  vMarca := TMesa.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMMesa.fdtrnsMesa;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                             ');
    Query.SQL.Add('    tb_mesa.mes_id,                                 ');
    Query.SQL.Add('    tb_mesa.mes_status,                             ');
    Query.SQL.Add('    tb_mesa.mes_numero                              ');
    Query.SQL.Add('from tb_mesa                                        ');
    Query.SQL.Add('where                                               ');
    Query.SQL.Add('      (tb_mesa.mes_empresa  = :mes_empresa) ');
    Query.SQL.Add('   and (tb_mesa.mes_numero = :mes_numero)           ');
    Query.ParamByName('mes_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('mes_numero').AsInteger  := pMesa;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vMarca.MesId     := Query.FieldByName('mes_id').AsInteger;
      vMarca.MesNumero := Query.FieldByName('mes_numero').AsInteger;
      vMarca.MesStatus := Query.FieldByName('mes_status').AsString;
    end
    else
      vMarca.MesId := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vMarca;
end;

end.
