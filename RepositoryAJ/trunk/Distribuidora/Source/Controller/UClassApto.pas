unit UClassApto;

interface

uses UClassGlobal, UDMApto, DB, FireDAC.Comp.Client, UDMBase, SysUtils;

Type
  TApto = Class
  Protected
    FPAptoId: Integer;
    FPAptoStatus: string;
    FPAptoDesc: string;
    FPAptoTipo: Integer;
    FPAptoValor: Currency;
    FPAptoRamal: string;

  Published
    property PAptoId : Integer read FPAptoId write FPAptoId;
    property PAptoStatus : string read FPAptoStatus write FPAptoStatus;
    property PAptoDesc : string read FPAptoDesc write FPAptoDesc;
    property PAptoTipo : integer read FPAptoTipo write FPAptoTipo;
    property PAptoValor : Currency read FPAptoValor write FPAptoValor;
    property PAptoRamal : string read FPAptoRamal write FPAptoRamal;
  End;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  function RetornaDadosApto(pApto: Integer): TApto;
  function RetornarQueryPesquisa(): TFDQuery;
  procedure FecharQueryPesquisa;

  procedure AbrirQueryRelatorioManutencao();

  procedure AbrirQueryLookup;

  var
    QryAnterior, QryNovo: TFDQuery;

implementation

uses UClassAuditoria, UClassBlocoApto;

procedure AbrirQueryLista;
begin
  DMApto.fdqryLISTA_APTO.Close;
  DMApto.fdqryLISTA_APTO.ParamByName('ap_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMApto.fdqryLISTA_APTO.Open();
end;

procedure FecharQueryLista;
begin
  DMApto.fdqryLISTA_APTO.Close;

  if (DMApto.fdtrnsApto.Active) then
    DMApto.fdtrnsApto.Commit;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMApto.fdqryLISTA_APTO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMApto.fdqryLISTA_APTO);
  DMApto.fdqryLISTA_APTO.SQL.Clear;
  DMApto.fdqryLISTA_APTO.SQL.Add(SqlPadrao);
  DMApto.fdqryLISTA_APTO.SQL.Add(' where ( tb_apartamento.ap_empresa = '+IntToStr(TGlobal.GetInstance.EmpId)+' )');
  if (pValor <> EmptyStr) then
    DMApto.fdqryLISTA_APTO.SQL.Add(' and (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');
  DMApto.fdqryLISTA_APTO.SQL.Add(' order by tb_apartamento.ap_descricao');
  DMApto.fdqryLISTA_APTO.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMApto.fdqryTB_APTO.Close;
  DMApto.fdqryTB_APTO.ParamByName('ap_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMApto.fdqryTB_APTO.ParamByName('ap_id').AsInteger := pAbertura.pInteger01;
  DMApto.fdqryTB_APTO.Open;

  AbrirQueryLookup;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vApID, vApNome: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vApID := DMApto.fdqryTB_APTOAP_ID.AsString;
    vApNome := DMApto.fdqryTB_APTOAP_DESCRICAO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMApto.fdqryTB_APTO.State in [dsEdit, dsInsert]) then
        DMApto.fdqryTB_APTO.Post;
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir grupo das Empresas que herdam dessa
      DMApto.fdqryTB_APTO.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMApto.fdqryTB_APTO;
      UClassAuditoria.AuditarQuery('TB_APARTAMENTO', 'APARTAMENTO', vApID, vApNome, Acao, getNow, QryAnterior, QryNovo, DMApto.fdtrnsApto, TGlobal.GetInstance.UsuId);
    end;
    if (DMApto.fdtrnsApto.Active) then
      DMApto.fdtrnsApto.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMApto.fdqryTB_APTO.State in [dsEdit]) then
      DMApto.fdqryTB_APTO.Cancel;
    if (DMApto.fdtrnsApto.Active) then
      DMApto.fdtrnsApto.Rollback;
  end;
  DMApto.fdqryTB_APTO.Close;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMApto.fdtrnsApto.StartTransaction;
  DMApto.fdqryTB_APTO.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMApto.fdqryTB_APTO.Insert;

    // 3 - Buscar o ultimo sequencial
    DMApto.fdqryTB_APTOAP_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMApto.fdqryTB_APTOAP_STATUS.AsString := 'L';
    // L - LIVRE
    // O - OCUPADO
    // I - INATIVO
    //DMApto.fdqryTB_APTOAP_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_APARTAMENTO');

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMApto.fdtrnsApto;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMApto.fdqryTB_APTO.SQL.Text;
    QryAnterior.ParamByName('ap_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('ap_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

    // 2 - Colocar o dataset em modo de edição
    DMApto.fdqryTB_APTO.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

function RetornaDadosApto(pApto: Integer): TApto;
var
  Query: TFDQuery;
  vApto: TApto;
begin
  vApto := TApto.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMApto.fdtrnsApto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                  ');
    Query.SQL.Add('    tb_apartamento.ap_id,                                ');
    Query.SQL.Add('    tb_apartamento.ap_descricao,                         ');
    Query.SQL.Add('    tb_apartamento.ap_status,                            ');
    Query.SQL.Add('    tb_apartamento.ap_tipo_ap,                           ');
    Query.SQL.Add('    tb_apartamento.ap_valor_diaria,                      ');
    Query.SQL.Add('    tb_apartamento.ap_ramal                              ');
    Query.SQL.Add('from tb_apartamento                                      ');
    Query.SQL.Add('where                                                    ');
    Query.SQL.Add('    (tb_apartamento.ap_empresa  = :ap_empresa)           ');
    Query.SQL.Add('  and                                                    ');
    Query.SQL.Add('    (tb_apartamento.ap_id = :ap_id)                      ');
    Query.ParamByName('ap_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('ap_id').AsInteger      := pApto;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vApto.PAptoId    := Query.FieldByName('ap_id').AsInteger;
      vApto.PAptoDesc    := Query.FieldByName('ap_descricao').AsString;
      vApto.PAptoStatus    := Query.FieldByName('ap_status').AsString;
      vApto.PAptoTipo    := Query.FieldByName('ap_tipo_ap').AsInteger;
      vApto.PAptoValor    := Query.FieldByName('ap_valor_diaria').AsCurrency;
      vApto.PAptoRamal    := Query.FieldByName('ap_ramal').AsString;
    end
    else
      vApto.PAptoId := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vApto;
end;

function RetornarQueryPesquisa(): TFDQuery;
begin
  DMApto.fdqryPESQUISA_APTO.ParamByName('ap_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  Result := DMApto.fdqryPESQUISA_APTO;
end;

procedure FecharQueryPesquisa;
begin
  DMApto.fdqryPESQUISA_APTO.Close;
  if (DMApto.fdtrnsApto.Active) then
    DMApto.fdtrnsApto.Commit;
end;

procedure AbrirQueryRelatorioManutencao();
begin
  DMApto.fdqryREL_MANUTENCAO.Close;
  DMApto.fdqryREL_MANUTENCAO.ParamByName('ap_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMApto.fdqryREL_MANUTENCAO.Open();
end;

procedure AbrirQueryLookup;
begin
  UClassBlocoApto.AbrirQueryLista;
end;

end.
