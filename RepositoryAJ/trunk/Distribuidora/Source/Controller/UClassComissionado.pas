unit UClassComissionado;

interface

uses UClassGlobal, UDMComissionado, DB, FireDAC.Comp.Client, UDMBase, SysUtils;

Type
  TComissionado = Class

  Protected
    FComId: Integer;
    FComNomeDescricao: string;

  Published
    property ComId : Integer read FComId write FComId;
    property ComNomeDescricao : string read FComNomeDescricao write FComNomeDescricao;
  End;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  function RetornaDadosComissionado(pComissionado: Integer): TComissionado;
  procedure AbrirQueryPesquisa;
  procedure FecharQueryPesquisa;

  procedure AbrirQueryRelComissionado(vDataInicial, vDataFinal : TDate);
  procedure FecharQueryRelComissionado;

  var
    // Querys para Lançar a Auditoria
    QryAnterior, QryNovo: TFDQuery;

implementation

uses UClassAuditoria, UClassEmpresa, UDMEmpresa;

procedure AbrirQueryLista;
begin
  DMComissionado.fdqryLISTA_COMISSIONADO.Close();
  DMComissionado.fdqryLISTA_COMISSIONADO.ParamByName('com_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMComissionado.fdqryLISTA_COMISSIONADO.Open();
end;

procedure FecharQueryLista;
begin
  DMComissionado.fdqryLISTA_COMISSIONADO.Close;
  if (DMComissionado.fdtrnsComissionado.Active) then
    DMComissionado.fdtrnsComissionado.Commit;
end;

procedure AbrirQueryPesquisa;
begin
  DMComissionado.fdqryPESQUISA_COMISSIONADO.Close();
  DMComissionado.fdqryPESQUISA_COMISSIONADO.ParamByName('com_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMComissionado.fdqryPESQUISA_COMISSIONADO.Open();
end;

procedure FecharQueryPesquisa;
begin
  DMComissionado.fdqryPESQUISA_COMISSIONADO.Close;
  if (DMComissionado.fdtrnsComissionado.Active) then
    DMComissionado.fdtrnsComissionado.Commit;
end;

procedure AbrirQueryRelComissionado(vDataInicial, vDataFinal : TDate);
begin
  DMComissionado.fdqryRelComissionado.Close();
  DMComissionado.fdqryRelComissionado.ParamByName('com_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMComissionado.fdqryRelComissionado.ParamByName('data_inicial').AsDate := vDataInicial;
  DMComissionado.fdqryRelComissionado.ParamByName('data_final').AsDate := vDataFinal;
  DMComissionado.fdqryRelComissionado.Open();
end;

procedure FecharQueryRelComissionado;
begin
  DMComissionado.fdqryRelComissionado.Close;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMComissionado.fdqryLISTA_COMISSIONADO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMComissionado.fdqryLISTA_COMISSIONADO);
  DMComissionado.fdqryLISTA_COMISSIONADO.SQL.Clear;
  DMComissionado.fdqryLISTA_COMISSIONADO.SQL.Add(SqlPadrao);

  DMComissionado.fdqryLISTA_COMISSIONADO.SQL.Add(' where (tb_comissionado.com_empresa = '+IntToStr(TGlobal.GetInstance.EmpId)+' )');
  if (pValor <> EmptyStr) then
    DMComissionado.fdqryLISTA_COMISSIONADO.SQL.Add(' and (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');
  DMComissionado.fdqryLISTA_COMISSIONADO.SQL.Add(' order by tb_comissionado.com_id');
  DMComissionado.fdqryLISTA_COMISSIONADO.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMComissionado.fdqryTB_COMISSIONADO.Close;
  DMComissionado.fdqryTB_COMISSIONADO.ParamByName('com_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMComissionado.fdqryTB_COMISSIONADO.ParamByName('com_id').AsInteger := pAbertura.pInteger01;
  DMComissionado.fdqryTB_COMISSIONADO.Open;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vComissionadoID, vComissionadoNomeDesc: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vComissionadoID := DMComissionado.fdqryTB_COMISSIONADOCOM_ID.AsString;
    vComissionadoNomeDesc := DMComissionado.fdqryTB_COMISSIONADOCOM_NOME_DESC.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMComissionado.fdqryTB_COMISSIONADO.State in [dsEdit, dsInsert]) then
        DMComissionado.fdqryTB_COMISSIONADO.Post;
    end
    else
    if (Acao = 'E') then
    begin
      DMComissionado.fdqryTB_COMISSIONADO.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMComissionado.fdqryTB_COMISSIONADO;
      UClassAuditoria.AuditarQuery('TB_COMISSIONADO', 'COMISSIONADOS', vComissionadoID, vComissionadoNomeDesc, Acao, getNow, QryAnterior, QryNovo, DMComissionado.fdtrnsComissionado, TGlobal.GetInstance.UsuId);
    end;
    if (DMComissionado.fdtrnsComissionado.Active) then
      DMComissionado.fdtrnsComissionado.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMComissionado.fdqryTB_COMISSIONADO.State in [dsEdit, dsInsert]) then
      DMComissionado.fdqryTB_COMISSIONADO.Cancel;
    if (DMComissionado.fdtrnsComissionado.Active) then
      DMComissionado.fdtrnsComissionado.Rollback;
  end;
  DMComissionado.fdqryTB_COMISSIONADO.Close;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMComissionado.fdtrnsComissionado.StartTransaction;
  DMComissionado.fdqryTB_COMISSIONADO.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMComissionado.fdqryTB_COMISSIONADO.Insert;

    // 3 - Buscar o ultimo sequencial
    DMComissionado.fdqryTB_COMISSIONADOCOM_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMComissionado.fdqryTB_COMISSIONADOCOM_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_COMISSIONADO');

    // 4 - Preecher os campos chave

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMComissionado.fdqryTB_COMISSIONADO.Edit;

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMComissionado.fdtrnsComissionado;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMComissionado.fdqryTB_COMISSIONADO.SQL.Text;
    QryAnterior.ParamByName('com_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('com_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

function RetornaDadosComissionado(pComissionado: Integer): TComissionado;
var
  Query: TFDQuery;
  vComissionado: TComissionado;
begin
  vComissionado := TComissionado.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMComissionado.fdtrnsComissionado;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                  ');
    Query.SQL.Add('    tb_comissionado.com_id,                              ');
    Query.SQL.Add('    tb_comissionado.com_nome_desc                        ');
    Query.SQL.Add('from tb_comissionado                                     ');
    Query.SQL.Add('where                                                    ');
    Query.SQL.Add('      (tb_comissionado.com_empresa = :com_empresa)       ');
    Query.SQL.Add('   and (tb_comissionado.com_id = :com_id)                ');
    Query.ParamByName('com_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('com_id').AsInteger := pComissionado;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vComissionado.ComId := Query.FieldByName('com_id').AsInteger;
      vComissionado.ComNomeDescricao := Query.FieldByName('com_nome_desc').AsString;
    end
    else
      vComissionado.ComId := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vComissionado;
end;

end.
