unit UClassComplemento;

interface

uses UClassGlobal, UDMComplemento, DB, FireDAC.Comp.Client, UDMBase, SysUtils;

Type
  TComplemento = Class
  Protected
    FComId: Integer;
    FComStatus: String;
    FComDescricao: string;
    FComValor: Currency;
    FComFoto: string;
  Published
    property ComId : Integer read FComId write FComId;
    property ComStatus : String read FComStatus write FComStatus;
    property ComDescricao : String read FComDescricao write FComDescricao;
    property ComValor : Currency read FComValor write FComValor;
    property ComFoto : String read FComFoto write FComFoto;
  End;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  function RetornaDadosComplemento(pCompl: Integer): TComplemento;
  function RetornarQueryPesquisa : TFDQuery;
  procedure FecharQueryPesquisa;
  var
    QryAnterior, QryNovo: TFDQuery;

implementation

uses UClassAuditoria, UClassEmpresa, UDMEmpresa;

procedure AbrirQueryLista;
begin
  DMComplemento.fdqryLISTA_COMPLEMENTO.Close;
  DMComplemento.fdqryLISTA_COMPLEMENTO.ParamByName('com_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMComplemento.fdqryLISTA_COMPLEMENTO.Open();
end;

procedure FecharQueryLista;
begin
  DMComplemento.fdqryLISTA_COMPLEMENTO.Close;
  if (DMComplemento.fdtrnsComplemento.Active) then
    DMComplemento.fdtrnsComplemento.Commit;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMComplemento.fdqryLISTA_COMPLEMENTO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMComplemento.fdqryLISTA_COMPLEMENTO);
  DMComplemento.fdqryLISTA_COMPLEMENTO.SQL.Clear;
  DMComplemento.fdqryLISTA_COMPLEMENTO.SQL.Add(SqlPadrao);
  DMComplemento.fdqryLISTA_COMPLEMENTO.SQL.Add(' where (tb_complemento.com_empresa = '+IntToStr(TGlobal.GetInstance.EmpId)+' )');
  if (pValor <> EmptyStr) then
    DMComplemento.fdqryLISTA_COMPLEMENTO.SQL.Add(' and (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');
  DMComplemento.fdqryLISTA_COMPLEMENTO.SQL.Add(' order by tb_complemento.com_descricao');
  DMComplemento.fdqryLISTA_COMPLEMENTO.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMComplemento.fdqryTB_COMPLEMENTO.Close;
  DMComplemento.fdqryTB_COMPLEMENTO.ParamByName('com_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMComplemento.fdqryTB_COMPLEMENTO.ParamByName('com_id').AsInteger := pAbertura.pInteger01;
  DMComplemento.fdqryTB_COMPLEMENTO.Open;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vMarcaID, vMarcaNome: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vMarcaID   := DMComplemento.fdqryTB_COMPLEMENTOCOM_ID.AsString;
    vMarcaNome := DMComplemento.fdqryTB_COMPLEMENTOCOM_DESCRICAO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMComplemento.fdqryTB_COMPLEMENTO.State in [dsEdit, dsInsert]) then
        DMComplemento.fdqryTB_COMPLEMENTO.Post;
    end
    else
    if (Acao = 'E') then
    begin
      DMComplemento.fdqryTB_COMPLEMENTO.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMComplemento.fdqryTB_COMPLEMENTO;
      UClassAuditoria.AuditarQuery('TB_COMPLEMENTO', 'COMPLEMENTOS', vMarcaID, vMarcaNome, Acao, getNow, QryAnterior, QryNovo, DMComplemento.fdtrnsComplemento, TGlobal.GetInstance.UsuId);
    end;
    if (DMComplemento.fdtrnsComplemento.Active) then
      DMComplemento.fdtrnsComplemento.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMComplemento.fdqryTB_COMPLEMENTO.State in [dsEdit]) then
      DMComplemento.fdqryTB_COMPLEMENTO.Cancel;
    if (DMComplemento.fdtrnsComplemento.Active) then
      DMComplemento.fdtrnsComplemento.Rollback;
  end;
  DMComplemento.fdqryTB_COMPLEMENTO.Close;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMComplemento.fdtrnsComplemento.StartTransaction;
  DMComplemento.fdqryTB_COMPLEMENTO.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMComplemento.fdqryTB_COMPLEMENTO.Insert;

    // 3 - Buscar o ultimo sequencial
    DMComplemento.fdqryTB_COMPLEMENTOCOM_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMComplemento.fdqryTB_COMPLEMENTOCOM_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_COMPLEMENTO');
    DMComplemento.fdqryTB_COMPLEMENTOCOM_STATUS.AsString := 'A';
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMComplemento.fdtrnsComplemento;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMComplemento.fdqryTB_COMPLEMENTO.SQL.Text;
    QryAnterior.ParamByName('com_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('com_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

    // 2 - Colocar o dataset em modo de edição
    DMComplemento.fdqryTB_COMPLEMENTO.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

function RetornaDadosComplemento(pCompl: Integer): TComplemento;
var
  Query: TFDQuery;
  vComplemento: TComplemento;
begin
  vComplemento := TComplemento.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMComplemento.fdtrnsComplemento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                              ');
    Query.SQL.Add('    tb_complemento.com_id,                           ');
    Query.SQL.Add('    tb_complemento.com_status,                       ');
    Query.SQL.Add('    tb_complemento.com_descricao,                    ');
    Query.SQL.Add('    tb_complemento.com_valor,                        ');
    Query.SQL.Add('    tb_complemento.com_foto                          ');
    Query.SQL.Add('from tb_complemento                                  ');
    Query.SQL.Add('where                                                ');
    Query.SQL.Add('      (tb_complemento.com_empresa  = :com_empresa)   ');
    Query.SQL.Add('   and (tb_complemento.com_id = :com_id)             ');
    Query.ParamByName('com_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('com_id').AsInteger      := pCompl;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vComplemento.ComId        := Query.FieldByName('com_id').AsInteger;
      vComplemento.ComStatus    := Query.FieldByName('com_status').AsString;
      vComplemento.ComDescricao := Query.FieldByName('com_descricao').AsString;
      vComplemento.ComValor     := Query.FieldByName('com_valor').AsCurrency;
      vComplemento.ComFoto      := Query.FieldByName('com_foto').AsString;
    end
    else
      vComplemento.ComId := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vComplemento;
end;

function RetornarQueryPesquisa : TFDQuery;
begin
  DMComplemento.fdqryPESQUISA_COMPLEMENTO.Close;
  DMComplemento.fdqryPESQUISA_COMPLEMENTO.ParamByName('com_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  Result := DMComplemento.fdqryPESQUISA_COMPLEMENTO;
end;

procedure FecharQueryPesquisa;
begin
  DMComplemento.fdqryPESQUISA_COMPLEMENTO.Close;
end;

end.
