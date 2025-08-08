unit UClassComanda;

interface

uses UClassGlobal, UDMComanda, DB, FireDAC.Comp.Client, UDMBase, SysUtils;

Type
  TComanda = Class
  Protected
    FComId: Integer;
    FComNumero: Integer;
    FComStatus: string;
  Published
    property ComId : Integer read FComId write FComId;
    property ComNumero : Integer read FComNumero write FComNumero;
    property ComStatus : String read FComStatus write FComStatus;
  End;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  function RetornaDadosComanda(pComanda: Integer): TComanda;
  var
    QryAnterior, QryNovo: TFDQuery;

implementation

uses UClassAuditoria, UClassEmpresa, UDMEmpresa, UClassExportarCadastro;

procedure AbrirQueryLista;
begin
  DMComanda.fdqryLISTA_Comanda.Close;
  DMComanda.fdqryLISTA_Comanda.ParamByName('com_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMComanda.fdqryLISTA_Comanda.Open();
end;

procedure FecharQueryLista;
begin
  DMComanda.fdqryLISTA_Comanda.Close;
  if (DMComanda.fdtrnsComanda.Active) then
    DMComanda.fdtrnsComanda.Commit;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMComanda.fdqryLISTA_Comanda.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMComanda.fdqryLISTA_Comanda);
  DMComanda.fdqryLISTA_Comanda.SQL.Clear;
  DMComanda.fdqryLISTA_Comanda.SQL.Add(SqlPadrao);
  DMComanda.fdqryLISTA_Comanda.SQL.Add(' where ( tb_Comanda.com_empresa = '+IntToStr(TGlobal.GetInstance.EmpId)+' )');
  if (pValor <> EmptyStr) then
    DMComanda.fdqryLISTA_Comanda.SQL.Add(' and (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');
  DMComanda.fdqryLISTA_Comanda.SQL.Add(' order by tb_Comanda.com_numero');
  DMComanda.fdqryLISTA_Comanda.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMComanda.fdqryTB_Comanda.Close;
  DMComanda.fdqryTB_Comanda.ParamByName('com_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMComanda.fdqryTB_Comanda.ParamByName('com_id').AsInteger := pAbertura.pInteger01;
  DMComanda.fdqryTB_Comanda.Open;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vComandaID, vComandaNome: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vComandaID   := DMComanda.fdqryTB_ComandaCOM_ID.AsString;
    vComandaNome := DMComanda.fdqryTB_ComandaCOM_NUMERO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMComanda.fdqryTB_Comanda.State in [dsEdit, dsInsert]) then
        DMComanda.fdqryTB_Comanda.Post;
    end
    else
    if (Acao = 'E') then
    begin
      DMComanda.fdqryTB_Comanda.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMComanda.fdqryTB_Comanda;
      UClassAuditoria.AuditarQuery('TB_Comanda', 'COMANDAS', vComandaID, vComandaNome, Acao, getNow, QryAnterior, QryNovo, DMComanda.fdtrnsComanda, TGlobal.GetInstance.UsuId);
    end;
    if (DMComanda.fdtrnsComanda.Active) then
      DMComanda.fdtrnsComanda.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMComanda.fdqryTB_Comanda.State in [dsEdit]) then
      DMComanda.fdqryTB_Comanda.Cancel;
    if (DMComanda.fdtrnsComanda.Active) then
      DMComanda.fdtrnsComanda.Rollback;
  end;
  DMComanda.fdqryTB_Comanda.Close;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMComanda.fdtrnsComanda.StartTransaction;
  DMComanda.fdqryTB_Comanda.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMComanda.fdqryTB_Comanda.Insert;

    // 3 - Buscar o ultimo sequencial
    DMComanda.fdqryTB_COMANDACOM_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMComanda.fdqryTB_COMANDACOM_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_COMANDA');
    DMComanda.fdqryTB_COMANDACOM_NUMERO.AsInteger := DMComanda.fdqryTB_COMANDACOM_ID.AsInteger;
    DMComanda.fdqryTB_COMANDACOM_STATUS.AsString := 'L';
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMComanda.fdtrnsComanda;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMComanda.fdqryTB_Comanda.SQL.Text;
    QryAnterior.ParamByName('com_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('com_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

    // 2 - Colocar o dataset em modo de edição
    DMComanda.fdqryTB_Comanda.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

function RetornaDadosComanda(pComanda: Integer): TComanda;
var
  Query: TFDQuery;
  vComanda: TComanda;
begin
  vComanda := TComanda.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMComanda.fdtrnsComanda;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                             ');
    Query.SQL.Add('    tb_Comanda.com_id,                                 ');
    Query.SQL.Add('    tb_Comanda.com_status,                             ');
    Query.SQL.Add('    tb_Comanda.com_numero                              ');
    Query.SQL.Add('from tb_Comanda                                        ');
    Query.SQL.Add('where                                               ');
    Query.SQL.Add('      (tb_Comanda.com_empresa  = :com_empresa) ');
    Query.SQL.Add('   and (tb_Comanda.com_numero = :com_numero)           ');
    Query.ParamByName('com_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('com_numero').AsInteger  := pComanda;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vComanda.ComId     := Query.FieldByName('com_id').AsInteger;
      vComanda.ComNumero := Query.FieldByName('com_numero').AsInteger;
      vComanda.ComStatus := Query.FieldByName('com_status').AsString;
    end
    else
      vComanda.ComId := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vComanda;
end;

end.
